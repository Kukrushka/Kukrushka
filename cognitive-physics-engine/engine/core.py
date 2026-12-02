"""Cognitive Physics Engine: discover new tool combinations and test them on tasks with known answers.

Loop (run.py):
  1. DISCOVER  take untried combinations that type-check, ask a model to write each one up as a tool
               (question, procedure, test), drop duplicates.
  2. VERIFY    run every tool as an instruction to a model on a benchmark with ground truth, paired
               against the same model without the tool. Count wins/losses on the same items.
  3. RECORD    every proposal and every result goes to an append-only ledger, failures included.
  4. NOTIFY    only when a tool beats the baseline with a significant paired test and does not miss
               more of the items that matter (e.g. real vulnerabilities).
  5. REPEAT    forever; when the catalog changes (new tool added), already-tried combinations that
               involve the changed tool are queued again.

Everything model-related goes through an OpenAI-compatible endpoint, so the same code runs against
Ollama or vLLM on the GX10, or any cloud endpoint.
"""
import hashlib, itertools, json, math, os, random, time, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


# ------------------------------------------------------------------ model client
class LLM:
    def __init__(self, base_url, model, api_key="none", temperature=0.0, timeout=600):
        self.base_url, self.model, self.api_key = base_url.rstrip("/"), model, api_key
        self.temperature, self.timeout = temperature, timeout

    def chat(self, system, user, max_tokens=800):
        body = json.dumps({"model": self.model, "temperature": self.temperature, "max_tokens": max_tokens,
                           "messages": [{"role": "system", "content": system}, {"role": "user", "content": user}]})
        req = urllib.request.Request(self.base_url + "/chat/completions", data=body.encode(),
                                     headers={"Content-Type": "application/json",
                                              "Authorization": f"Bearer {self.api_key}"})
        with urllib.request.urlopen(req, timeout=self.timeout) as r:
            return json.load(r)["choices"][0]["message"]["content"]


# ------------------------------------------------------------------ catalog
def load_catalog():
    cat = json.load(open(os.path.join(ROOT, "catalog", "catalog.json")))
    fixes = json.load(open(os.path.join(ROOT, "catalog", "fixes_check.json")))
    return cat, fixes


def catalog_hash(cat):
    return hashlib.sha256(json.dumps(cat["tools"], sort_keys=True).encode()).hexdigest()[:12]


def candidates(cat, max_len=3):
    """Untried ordered pairs and short chains of base tools that type-check and end in a check."""
    tools, testable = cat["tools"], set(cat["testable"])
    bases = [n for n, t in tools.items() if t["kind"] == "base" and n != "EVIDENCE"]
    used = {tuple(t["components"]) for t in tools.values() if t["kind"] == "composite"}
    used |= {tuple(p["steps"]) for p in cat["pipelines"]}
    out = []
    for k in range(2, max_len + 1):
        for chain in itertools.permutations(bases, k):
            if chain in used:
                continue
            carried, ok = set(tools[chain[0]]["outputs"]), True
            for b in chain[1:]:
                if not carried & set(tools[b]["inputs"]):
                    ok = False
                    break
                carried = set(tools[b]["outputs"])
            if ok and carried & testable:
                out.append(list(chain))
    return out


# ------------------------------------------------------------------ discovery
PROPOSE_SYS = ("You design analysis tools from building blocks. Be concrete and testable. "
               "Answer with one JSON object only.")

def propose(llm, cat, chain):
    tools = cat["tools"]
    parts = "\n".join(f"- {n}: {tools[n]['question']} (in: {tools[n]['inputs']}, out: {tools[n]['outputs']})"
                      for n in chain)
    user = (f"Combine these steps, in this order, into one tool:\n{parts}\n\n"
            "Return JSON with keys: name (2-3 words, upper case), question (one sentence), "
            "procedure (3-6 numbered steps), test (how to check the tool's output is right, with a pass/fail rule), "
            "instruction (2-4 sentences telling an analyst how to apply the tool to a single case), "
            "closest_known_method (name an existing method this resembles, or 'none').")
    raw = llm.chat(PROPOSE_SYS, user)
    try:
        spec = json.loads(raw[raw.index("{"): raw.rindex("}") + 1])
    except ValueError:
        return None
    spec["chain"] = chain
    return spec


# ------------------------------------------------------------------ verification
def mcnemar_exact(b, c):
    """Two-sided exact McNemar test: b = items only the tool got right, c = only the baseline got right."""
    n = b + c
    if n == 0:
        return 1.0
    k = min(b, c)
    p = sum(math.comb(n, i) for i in range(k + 1)) / 2 ** n
    return min(1.0, 2 * p)


def verify(llm, bench, instruction, n_items=None, seed=0):
    """Paired comparison on the same items: baseline prompt vs baseline + tool instruction."""
    items = bench.items()
    if n_items and n_items < len(items):
        items = random.Random(seed).sample(items, n_items)
    rows = []
    for it in items:
        base = bench.predict(llm, it, None)
        tool = bench.predict(llm, it, instruction)
        rows.append(dict(id=it["id"], truth=it["label"], base=base, tool=tool))
    b = sum(r["tool"] == r["truth"] != r["base"] for r in rows)
    c = sum(r["base"] == r["truth"] != r["tool"] for r in rows)
    crit = bench.critical_label
    miss = lambda k: sum(r["truth"] == crit and r[k] != crit for r in rows)
    return dict(n=len(rows), base_acc=sum(r["base"] == r["truth"] for r in rows) / len(rows),
                tool_acc=sum(r["tool"] == r["truth"] for r in rows) / len(rows),
                tool_only_right=b, base_only_right=c, p_value=mcnemar_exact(b, c),
                base_missed_critical=miss("base"), tool_missed_critical=miss("tool"), rows=rows)


def is_finding(res, alpha=0.05):
    return (res["tool_only_right"] > res["base_only_right"] and res["p_value"] < alpha
            and res["tool_missed_critical"] <= res["base_missed_critical"])


# ------------------------------------------------------------------ ledger and notifications
class Ledger:
    def __init__(self, path):
        self.path = path
        os.makedirs(os.path.dirname(path), exist_ok=True)

    def add(self, kind, **data):
        with open(self.path, "a") as f:
            f.write(json.dumps(dict(t=time.strftime("%Y-%m-%dT%H:%M:%S"), kind=kind, **data)) + "\n")

    def entries(self, kind=None):
        if not os.path.exists(self.path):
            return []
        rows = [json.loads(l) for l in open(self.path)]
        return [r for r in rows if kind is None or r["kind"] == kind]


def notify(cfg, title, text):
    """ntfy.sh-style push if configured, else print."""
    url = cfg.get("ntfy_url")
    if url:
        try:
            urllib.request.urlopen(urllib.request.Request(url, data=text.encode(), headers={"Title": title}), timeout=20)
            return
        except Exception as e:
            print("notify failed:", e)
    print(f"[NOTIFY] {title}\n{text}")

"""Cognitive Physics Engine: propose tool combinations and test them on tasks with known answers.

Evidence levels (never mixed in reports or notifications):
  L1 catalog   the combination type-checks                         (catalog/validate.py)
  L2 code      the engine runs end to end with a fake model          (tests/)
  L3 dev       a tool beats the baseline on the DEV split            -> "candidate", exploratory only
  L4 holdout   a candidate beats the baseline on the sealed HOLDOUT  -> "confirmed", Bonferroni over a
               pre-registered budget of confirmations; the holdout is spent when the budget is used
Rules are fixed in PROTOCOL.md before any real run.
"""
import hashlib, itertools, json, math, os, random, subprocess, time, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def sha(obj):
    return hashlib.sha256(json.dumps(obj, sort_keys=True, ensure_ascii=False).encode()).hexdigest()[:12]


def code_version():
    try:
        return subprocess.run(["git", "-C", ROOT, "rev-parse", "--short", "HEAD"], capture_output=True,
                              text=True).stdout.strip() or "unknown"
    except OSError:
        return "unknown"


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
    return json.load(open(os.path.join(ROOT, "catalog", "catalog.json")))


def tool_hashes(cat):
    return {n: sha(t) for n, t in cat["tools"].items()}


def candidates(cat, max_len=3):
    """Ordered chains of 2..max_len distinct base tools (EVIDENCE excluded: it records, it does not analyse)
    that are not already a composite or pipeline, where each step accepts an output of the previous one,
    and whose last step outputs a check type. With max_len=3 this gives 28 pairs and 150 triples."""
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


def propose_prompt(cat, chain):
    tools = cat["tools"]
    parts = "\n".join(f"- {n}: {tools[n]['question']} (in: {tools[n]['inputs']}, out: {tools[n]['outputs']})"
                      for n in chain)
    return (f"Combine these steps, in this order, into one tool:\n{parts}\n\n"
            "Return JSON with keys: name (2-3 words, upper case), question (one sentence), "
            "procedure (3-6 numbered steps; each step must state what it takes from the previous step), "
            "output_schema (fields the final step returns), not_applicable_when (one sentence), "
            "test (how to check the output, with a pass/fail rule), "
            "instruction (2-4 sentences telling an analyst how to apply the tool to a single case), "
            "closest_known_method (an existing method this resembles, or 'none').")


def propose(llm, cat, chain):
    raw = llm.chat(PROPOSE_SYS, propose_prompt(cat, chain))
    try:
        spec = json.loads(raw[raw.index("{"): raw.rindex("}") + 1])
    except ValueError:
        return None, raw
    if not isinstance(spec, dict) or not str(spec.get("instruction", "")).strip():
        return None, raw
    spec["chain"] = chain
    return spec, raw


# ------------------------------------------------------------------ data splits
def split(items, holdout_frac, seed, groups=()):
    """Stratified by label; items in the same group always land in the same split. Deterministic."""
    gid = {}
    for g in groups:
        for i in g:
            gid[i] = min(g)
    units = {}
    for it in items:
        units.setdefault((it["label"], gid.get(it["id"], it["id"])), []).append(it)
    dev, hold = [], []
    for label in sorted({it["label"] for it in items}):
        keys = sorted(k for k in units if k[0] == label)
        random.Random(f"{seed}-{label}").shuffle(keys)
        n_hold = round(len(keys) * holdout_frac)
        for i, k in enumerate(keys):
            (hold if i < n_hold else dev).extend(units[k])
    return dev, hold


# ------------------------------------------------------------------ statistics
def mcnemar_exact(b, c):
    """Two-sided exact McNemar: b = items only the tool got right, c = only the baseline got right."""
    n = b + c
    if n == 0:
        return 1.0
    return min(1.0, 2 * sum(math.comb(n, i) for i in range(min(b, c) + 1)) / 2 ** n)


def bootstrap_upper(rows, stat, reps=2000, q=0.95, seed=0):
    rng = random.Random(seed)
    vals = sorted(stat([rows[rng.randrange(len(rows))] for _ in rows]) for _ in range(reps))
    return vals[min(reps - 1, int(q * reps))]


def summarize(rows, critical):
    ok = lambda r, k: r[k] == r["truth"]
    pos = [r for r in rows if r["truth"] == critical]
    miss_rate_diff = lambda rs: ((sum(r["truth"] == critical and r["tool"] != critical for r in rs)
                                  - sum(r["truth"] == critical and r["base"] != critical for r in rs))
                                 / max(1, sum(r["truth"] == critical for r in rs)))
    b = sum(ok(r, "tool") and not ok(r, "base") for r in rows)
    c = sum(ok(r, "base") and not ok(r, "tool") for r in rows)
    by_year = {}
    for r in rows:
        y = by_year.setdefault(r.get("year", "?"), dict(n=0, base=0, tool=0))
        y["n"] += 1; y["base"] += ok(r, "base"); y["tool"] += ok(r, "tool")
    return dict(n=len(rows), n_critical=len(pos),
                base_acc=sum(ok(r, "base") for r in rows) / len(rows),
                tool_acc=sum(ok(r, "tool") for r in rows) / len(rows),
                tool_only_right=b, base_only_right=c, p_value=mcnemar_exact(b, c),
                base_missed_critical=sum(r["base"] != critical for r in pos),
                tool_missed_critical=sum(r["tool"] != critical for r in pos),
                miss_rate_increase_upper95=bootstrap_upper(rows, miss_rate_diff),
                unparsed=sum(r["base"] == "unparsed" for r in rows) + sum(r["tool"] == "unparsed" for r in rows),
                by_year=by_year)


def decide(res, rules, stage):
    """stage 'dev' -> candidate (exploratory); stage 'holdout' -> confirmed (Bonferroni over the budget)."""
    alpha = rules["alpha_dev"] if stage == "dev" else rules["alpha_holdout"] / rules["holdout_budget"]
    better = res["tool_only_right"] > res["base_only_right"] and res["p_value"] < alpha
    noninferior = res["miss_rate_increase_upper95"] <= rules["miss_margin"]
    clean = res["unparsed"] <= rules["max_unparsed_frac"] * 2 * res["n"]
    return dict(alpha=alpha, better=better, noninferior_on_critical=noninferior, parse_ok=clean,
                passed=better and noninferior and clean)


# ------------------------------------------------------------------ evaluation
def predict_repeated(bench, llm, item, instruction, repeats):
    votes, raws = [], []
    for _ in range(repeats):
        label, raw = bench.predict(llm, item, instruction)
        votes.append(label); raws.append(raw[-1500:])
    top = max(set(votes), key=votes.count)
    return top, raws


def evaluate(llm, bench, items, instruction, repeats=1):
    rows = []
    for it in items:
        base, base_raw = predict_repeated(bench, llm, it, None, repeats)
        tool, tool_raw = predict_repeated(bench, llm, it, instruction, repeats)
        rows.append(dict(id=it["id"], truth=it["label"], year=it.get("year", "?"), base=base, tool=tool,
                         base_raw=base_raw, tool_raw=tool_raw))
    return rows


# ------------------------------------------------------------------ ledger and notifications
class Ledger:
    def __init__(self, path):
        self.path = path
        os.makedirs(os.path.dirname(path), exist_ok=True)

    def add(self, kind, **data):
        with open(self.path, "a") as f:
            f.write(json.dumps(dict(t=time.strftime("%Y-%m-%dT%H:%M:%S"), kind=kind, **data),
                               ensure_ascii=False) + "\n")

    def entries(self, kind=None):
        if not os.path.exists(self.path):
            return []
        rows = [json.loads(l) for l in open(self.path) if l.strip()]
        return [r for r in rows if kind is None or r["kind"] == kind]


def notify(cfg, title, text):
    """Push aggregate numbers only (never report text). URL comes from an environment variable."""
    url = os.environ.get(cfg.get("ntfy_url_env", ""), "")
    if url:
        try:
            urllib.request.urlopen(urllib.request.Request(url, data=text.encode(), headers={"Title": title}),
                                   timeout=20)
            return True
        except Exception as e:
            print("notify failed:", type(e).__name__)
    print(f"[NOTIFY] {title}\n{text}")
    return False

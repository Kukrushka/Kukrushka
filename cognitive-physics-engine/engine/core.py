"""Cognitive Physics Engine: propose tool combinations and test them on tasks with known answers.

Evidence levels (never mixed in reports or notifications):
  L1 catalog     the combination type-checks                                  catalog/validate.py
  L2a code       unit tests of statistics, splits and bookkeeping               tests/
  L2b simulated  the whole loop runs with a fake model                          tests/
  L3a smoke      a real model answers in the expected format, repeatably        run.py smoke
  L3b dev        tool vs checklist vs no tool on the DEV split -> "candidate", exploratory
  L4 holdout     a frozen candidate on the sealed HOLDOUT -> "confirmed" (Bonferroni over a budget)
The rules are in PROTOCOL.md and config [rules]; their hash is stored with every result.
"""
import collections, hashlib, itertools, json, math, os, random, re, subprocess, time, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
Z975 = 1.959964


def sha(obj):
    return hashlib.sha256(json.dumps(obj, sort_keys=True, ensure_ascii=False).encode()).hexdigest()[:12]


def code_version():
    try:
        out = subprocess.run(["git", "-C", ROOT, "status", "--porcelain", "--", "engine", "catalog"],
                             capture_output=True, text=True).stdout.strip()
        head = subprocess.run(["git", "-C", ROOT, "rev-parse", "--short", "HEAD"], capture_output=True,
                              text=True).stdout.strip()
        return (head or "unknown") + ("+dirty" if out else "")
    except OSError:
        return "unknown"


# ------------------------------------------------------------------ model client
class LLM:
    def __init__(self, base_url, model, api_key="none", gen=None, timeout=600):
        self.base_url, self.model, self.api_key, self.timeout = base_url.rstrip("/"), model, api_key, timeout
        self.gen = dict(temperature=0.0, top_p=1.0, seed=0, max_tokens=700) | (gen or {})

    def chat(self, system, user, max_tokens=None):
        body = dict(model=self.model, messages=[{"role": "system", "content": system},
                                                {"role": "user", "content": user}], **self.gen)
        if max_tokens:
            body["max_tokens"] = max_tokens
        req = urllib.request.Request(self.base_url + "/chat/completions", data=json.dumps(body).encode(),
                                     headers={"Content-Type": "application/json",
                                              "Authorization": f"Bearer {self.api_key}"})
        with urllib.request.urlopen(req, timeout=self.timeout) as r:
            return json.load(r)["choices"][0]["message"]["content"]


# ------------------------------------------------------------------ catalog and candidates
def load_catalog():
    return json.load(open(os.path.join(ROOT, "catalog", "catalog.json")))


def tool_hashes(cat):
    return {n: sha(t) for n, t in cat["tools"].items()}


def classify_chain(cat, chain):
    """Return (status, reason). Single source of truth for candidate counts (validate.py uses it too)."""
    tools, testable = cat["tools"], set(cat["testable"])
    comps = {tuple(t["components"]) for t in tools.values() if t["kind"] == "composite"}
    pipes = {tuple(p["steps"]) for p in cat["pipelines"]}
    ch = tuple(chain)
    if ch in comps or ch in pipes:
        return "excluded", "already a composite or pipeline"
    carried = set(tools[ch[0]]["outputs"])
    for a, b in zip(ch, ch[1:]):
        if not carried & set(tools[b]["inputs"]):
            return "excluded", f"no type link {a}->{b}"
        carried = set(tools[b]["outputs"])
    if not carried & testable:
        return "excluded", f"ends with {ch[-1]} whose outputs {sorted(carried)} are not a check"
    if len(ch) == 2 and ch[::-1] in comps:
        return "new", "reversal of an existing composite"
    return "new", "type-checks and ends in a check"


def search_bases(cat):
    return [n for n, t in cat["tools"].items() if t["kind"] == "base" and n != "EVIDENCE"]


def candidates(cat, max_len=3):
    """Ordered chains of 2..max_len distinct base tools, EVIDENCE excluded (it records, it does not
    analyse), whose status is 'new'. With max_len=3: 28 pairs (24 + 4 reversals) and 150 triples."""
    bases = search_bases(cat)
    return [list(c) for k in range(2, max_len + 1) for c in itertools.permutations(bases, k)
            if classify_chain(cat, c)[0] == "new"]


# ------------------------------------------------------------------ discovery
PROPOSE_SYS = ("You design analysis tools from building blocks. Be concrete and testable. "
               "Answer with one JSON object only.")


def propose_prompt(cat, chain):
    tools = cat["tools"]
    parts = "\n".join(f"- {n}: {tools[n]['question']} (in: {tools[n]['inputs']}, out: {tools[n]['outputs']})"
                      for n in chain)
    return (f"Combine these steps, in this order, into one tool:\n{parts}\n\n"
            "Return JSON with keys: name (2-3 words, upper case), question (one sentence), "
            "steps (list; each has 'does', 'uses_from_previous', 'output_fields'), "
            "not_applicable_when (one sentence), test (pass/fail rule for the output), "
            "closest_known_method (an existing method this resembles, or 'none').")


def propose(llm, cat, chain):
    raw = llm.chat(PROPOSE_SYS, propose_prompt(cat, chain), max_tokens=900)
    try:
        spec = json.loads(raw[raw.index("{"): raw.rindex("}") + 1])
    except ValueError:
        return None, raw
    if not isinstance(spec, dict) or not isinstance(spec.get("steps"), list) or not spec["steps"]:
        return None, raw
    spec["chain"] = chain
    return spec, raw


# ------------------------------------------------------------------ groups and splits
def shingles(t, k=5):
    w = re.findall(r"\w+", t.lower())
    return {" ".join(w[i:i + k]) for i in range(len(w) - k + 1)}


def find_groups(items, jaccard_min=0.30):
    """Items that must share a split: text Jaccard >= jaccard_min on 5-word shingles, the same
    original_report_id, or the same reporter. Returns list of (ids, reasons)."""
    parent = {i["id"]: i["id"] for i in items}
    def find(a):
        while parent[a] != a:
            parent[a] = parent[parent[a]]; a = parent[a]
        return a
    reasons = collections.defaultdict(list)
    S = {i["id"]: shingles(i["text"]) for i in items}
    for a, b in itertools.combinations(parent, 2):
        if S[a] and S[b]:
            j = len(S[a] & S[b]) / len(S[a] | S[b])
            if j >= jaccard_min:
                parent[find(a)] = find(b); reasons[(a, b)].append(f"text Jaccard {j:.2f}")
    for it in items:
        o = str(it.get("original_report_id") or "")
        if o in parent:
            parent[find(it["id"])] = find(o); reasons[(it["id"], o)].append("original_report_id")
    by_rep = collections.defaultdict(list)
    for it in items:
        by_rep[it.get("reporter") or it["id"]].append(it["id"])
    for r, m in by_rep.items():
        for x in m[1:]:
            parent[find(x)] = find(m[0])
    comp = collections.defaultdict(list)
    for i in parent:
        comp[find(i)].append(i)
    return [sorted(m) for m in comp.values() if len(m) > 1], dict(reasons)


def split(items, holdout_frac, seed, groups=(), max_group_in_holdout=3):
    """Whole groups stay together; groups larger than max_group_in_holdout always go to DEV (so the
    holdout is not dominated by one author); labels balanced greedily in a seeded order."""
    gid = {i: min(g) for g in groups for i in g}
    units = collections.defaultdict(list)
    for it in items:
        units[gid.get(it["id"], it["id"])].append(it)
    keys = sorted(units)
    random.Random(seed).shuffle(keys)
    keys.sort(key=lambda k: -len(units[k]))
    tot = collections.Counter(i["label"] for i in items)
    target = {l: holdout_frac * n for l, n in tot.items()}
    held, dev, hold = collections.Counter(), [], []
    for k in keys:
        c = collections.Counter(i["label"] for i in units[k])
        if (len(units[k]) <= max_group_in_holdout and sum(held.values()) < holdout_frac * len(items)
                and all(held[l] + c[l] <= target[l] + 0.5 for l in c)):
            hold += units[k]; held.update(c)
        else:
            dev += units[k]
    return dev, hold


def year_matched(items, seed):
    """Equal numbers of each label within every year: label carries no information about year."""
    by = collections.defaultdict(lambda: collections.defaultdict(list))
    for it in items:
        by[it.get("year", "?")][it["label"]].append(it)
    out, rng = [], random.Random(seed)
    for y in sorted(by):
        labs = by[y]
        if len(labs) < 2:
            continue
        m = min(len(v) for v in labs.values())
        for l in sorted(labs):
            out += rng.sample(sorted(labs[l], key=lambda x: x["id"]), m)
    return out


# ------------------------------------------------------------------ statistics
def mcnemar_exact(b, c):
    n = b + c
    if n == 0:
        return 1.0
    return min(1.0, 2 * sum(math.comb(n, i) for i in range(min(b, c) + 1)) / 2 ** n)


def wilson(x, n, z=Z975):
    if n == 0:
        return (float("nan"), float("nan"))
    p = x / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return (max(0.0, c - h), min(1.0, c + h))


def newcombe_paired(a, b, c, d):
    """95% CI for p1-p2 with paired data (Newcombe 1998, method 10). p1 = (a+b)/n, p2 = (a+c)/n."""
    n = a + b + c + d
    p1, p2 = (a + b) / n, (a + c) / n
    l1, u1 = wilson(a + b, n)
    l2, u2 = wilson(a + c, n)
    den = (a + b) * (c + d) * (a + c) * (b + d)
    phi = (a * d - b * c) / math.sqrt(den) if den else 0.0
    delta = p1 - p2
    lo = delta - math.sqrt(max(0.0, (p1 - l1) ** 2 - 2 * phi * (p1 - l1) * (u2 - p2) + (u2 - p2) ** 2))
    hi = delta + math.sqrt(max(0.0, (u1 - p1) ** 2 - 2 * phi * (u1 - p1) * (p2 - l2) + (p2 - l2) ** 2))
    return (lo, hi)


def cp_upper(x, n, conf=0.975):
    """One-sided Clopper-Pearson upper bound for a binomial proportion."""
    if n == 0:
        return 1.0
    if x >= n:
        return 1.0
    lo, hi = x / n, 1.0
    for _ in range(80):
        mid = (lo + hi) / 2
        tail = sum(math.comb(n, k) * mid ** k * (1 - mid) ** (n - k) for k in range(x + 1))
        lo, hi = (mid, hi) if tail > 1 - conf else (lo, mid)
    return hi


def compare(rows, cond, ref, critical):
    """Paired comparison of condition `cond` against `ref` on the same items."""
    ok = lambda r, k: r[k] == r["truth"]
    a = sum(ok(r, cond) and ok(r, ref) for r in rows)
    b = sum(ok(r, cond) and not ok(r, ref) for r in rows)
    c = sum(not ok(r, cond) and ok(r, ref) for r in rows)
    d = len(rows) - a - b - c
    pos = [r for r in rows if r["truth"] == critical]
    newly_missed = sum(r[cond] != critical and r[ref] == critical for r in pos)
    newly_caught = sum(r[cond] == critical and r[ref] != critical for r in pos)
    if b + c == 0:   # Newcombe collapses with no discordant pairs; use the exact bound on discordance instead
        u = cp_upper(0, len(rows)); lo, hi = -u, u
    else:
        lo, hi = newcombe_paired(a, b, c, d)
    return dict(cond=cond, ref=ref, both_right=a, only_cond_right=b, only_ref_right=c, both_wrong=d,
                acc_diff=(b - c) / len(rows), acc_diff_ci95=(lo, hi), p_value=mcnemar_exact(b, c),
                n_critical=len(pos), newly_missed=newly_missed, newly_caught=newly_caught,
                miss_increase_upper=cp_upper(newly_missed, len(pos)),
                best_possible_upper=cp_upper(0, len(pos)))


def summarize(rows, critical, conditions):
    out = dict(n=len(rows), counts={}, by_year={})
    for k in conditions:
        x = sum(r[k] == r["truth"] for r in rows)
        out["counts"][k] = dict(correct=x, acc=x / len(rows), acc_ci95=wilson(x, len(rows)),
                                missed_critical=sum(r["truth"] == critical and r[k] != critical for r in rows),
                                unparsed=sum(r[k] == "unparsed" for r in rows))
    for r in rows:
        y = out["by_year"].setdefault(r.get("year", "?"), dict(n=0, real=0, **{k: 0 for k in conditions}))
        y["n"] += 1; y["real"] += r["truth"] == critical
        for k in conditions:
            y[k] += r[k] == r["truth"]
    return out


def decide(cmp, summary, rules, stage):
    """'dev' -> candidate (exploratory); 'holdout' -> confirmed, alpha = alpha_holdout / holdout_budget.
    Non-inferiority on the critical class is claimed only if the bound can reach the margin at this n."""
    alpha = rules["alpha_dev"] if stage == "dev" else rules["alpha_holdout"] / rules["holdout_budget"]
    better = cmp["only_cond_right"] > cmp["only_ref_right"] and cmp["p_value"] < alpha
    claimable = cmp["best_possible_upper"] <= rules["miss_margin"]
    noninferior = claimable and cmp["miss_increase_upper"] <= rules["miss_margin"]
    no_net_increase = cmp["newly_missed"] <= cmp["newly_caught"]
    unp = summary["counts"][cmp["cond"]]["unparsed"] + summary["counts"][cmp["ref"]]["unparsed"]
    parse_ok = unp <= rules["max_unparsed_frac"] * 2 * summary["n"]
    recall_status = ("non-inferior (bound <= margin)" if noninferior else
                     "UNKNOWN: sample too small to show non-inferiority" if not claimable else "not shown")
    return dict(alpha=alpha, better=better, parse_ok=parse_ok, no_net_increase_in_misses=no_net_increase,
                recall_noninferiority=recall_status,
                passed=better and parse_ok and no_net_increase and (noninferior or not claimable))


# ------------------------------------------------------------------ evaluation
def evaluate(llm, bench, items, instructions, repeats=1, seed=0):
    """instructions: {condition_name: instruction or None}. Condition order is shuffled per item
    (seeded) so no condition always runs first; every call is independent (no shared context)."""
    rng = random.Random(seed)
    rows = []
    for it in items:
        order = sorted(instructions); rng.shuffle(order)
        row = dict(id=it["id"], truth=it["label"], year=it.get("year", "?"), order=order)
        for cond in order:
            votes, raws, checks = [], [], []
            for _ in range(repeats):
                label, raw, check = bench.predict(llm, it, instructions[cond])
                votes.append(label); raws.append(raw[-1500:]); checks.append(check)
            row[cond] = max(sorted(set(votes)), key=votes.count)
            row[cond + "_raw"], row[cond + "_contract"] = raws, checks
        rows.append(row)
    return rows


# ------------------------------------------------------------------ ledger and notifications
class Ledger:
    def __init__(self, path):
        self.path = path
        os.makedirs(os.path.dirname(path), exist_ok=True)

    def add(self, kind, **data):
        new = not os.path.exists(self.path)
        with open(self.path, "a") as f:
            f.write(json.dumps(dict(t=time.strftime("%Y-%m-%dT%H:%M:%S"), kind=kind, **data),
                               ensure_ascii=False) + "\n")
        if new:
            os.chmod(self.path, 0o600)       # raw model outputs: owner only

    def entries(self, kind=None):
        if not os.path.exists(self.path):
            return []
        rows = [json.loads(l) for l in open(self.path) if l.strip()]
        return [r for r in rows if kind is None or r["kind"] == kind]


def notify(cfg, title, text):
    """Aggregate numbers only (never report text). The URL is read from an environment variable."""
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

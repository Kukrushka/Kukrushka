"""Cognitive Physics Engine: propose tool combinations and test them on tasks with known answers.

Evidence levels (never mixed in reports or notifications):
  L1 catalog     the combination type-checks                                  catalog/validate.py
  L2a code       unit tests of statistics, splits and bookkeeping               tests/
  L2b simulated  the whole loop runs with a fake model                          tests/
  L3a smoke      a real model answers in the expected format, repeatably        run.py smoke
  L3b dev        tool vs checklist vs no tool on the DEV split -> "candidate", exploratory
  L4 holdout     a frozen candidate on the HOLDOUT not used by any model (seen by people: labels, groups, year rule) -> "confirmed" (Bonferroni over a budget)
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


def typed_groups(items, jaccard_min=0.30, manual_links=()):
    """Three separate relations, each with its own rule:
      duplicate_group  same text: Jaccard >= jaccard_min on 5-word shingles, or HackerOne original_report_id
      issue_group      same underlying issue: shared fix commit, shared HackerOne cve_ids, or a manual link
      author_group     same reporter (NOT a duplicate; used only so the holdout has unseen authors)
    Returns {kind: {item_id: group_id}} (only items in a group of 2+) and the reasons per linked pair."""
    ids = [i["id"] for i in items]
    reasons = collections.defaultdict(list)

    def components(pairs):
        parent = {i: i for i in ids}
        def find(a):
            while parent[a] != a:
                parent[a] = parent[parent[a]]; a = parent[a]
            return a
        for a, b in pairs:
            parent[find(a)] = find(b)
        comp = collections.defaultdict(list)
        for i in ids:
            comp[find(i)].append(i)
        return {i: f"{min(m)}" for m in comp.values() if len(m) > 1 for i in m}

    dup, iss, auth = [], [], []
    S = {i["id"]: shingles(i["text"]) for i in items}
    for a, b in itertools.combinations(ids, 2):
        if S[a] and S[b]:
            j = len(S[a] & S[b]) / len(S[a] | S[b])
            if j >= jaccard_min:
                dup.append((a, b)); reasons[(a, b)].append(f"duplicate: text Jaccard {j:.2f}")
    for it in items:
        o = str(it.get("original_report_id") or "")
        if o in S:
            dup.append((it["id"], o)); reasons[(it["id"], o)].append("duplicate: original_report_id")
    for field, label in (("fix_commits", "issue: same fix commit"), ("cve_ids", "issue: same HackerOne cve_ids")):
        by = collections.defaultdict(list)
        for it in items:
            for v in it.get(field, ()) or ():
                by[v].append(it["id"])
        for v, m in by.items():
            for x in m[1:]:
                iss.append((m[0], x)); reasons[(m[0], x)].append(f"{label} {str(v)[:14]}")
    for a, b, why in manual_links:
        if a in S and b in S:
            iss.append((a, b)); reasons[(a, b)].append("issue (manual): " + why)
    by_rep = collections.defaultdict(list)
    for it in items:
        if it.get("reporter"):
            by_rep[it["reporter"]].append(it["id"])
    for m in by_rep.values():
        auth += [(m[0], x) for x in m[1:]]
    return dict(duplicate_group=components(dup), issue_group=components(iss), author_group=components(auth),
                split_group=components(dup + iss + auth)), dict(reasons)


def find_groups(items, jaccard_min=0.30, manual_links=()):
    """Groups that must stay within one split = union of duplicate, issue and author relations."""
    tg, reasons = typed_groups(items, jaccard_min, manual_links)
    comp = collections.defaultdict(list)
    for i, g in tg["split_group"].items():
        comp[g].append(i)
    return [sorted(m) for m in comp.values()], reasons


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


def compare_recall(rows, cond, ref, critical):
    """Paired 2x2 on critical items only (e.g. the real reports): who found it.
    Recall difference = recall(cond) - recall(ref), two-sided 95% Newcombe interval (method 10),
    exact McNemar on the discordant cells; with no discordant cells the interval is +-CP(0, n)."""
    pos = [r for r in rows if r["truth"] == critical]
    both = sum(r[cond] == critical and r[ref] == critical for r in pos)
    only_c = sum(r[cond] == critical and r[ref] != critical for r in pos)
    only_r = sum(r[cond] != critical and r[ref] == critical for r in pos)
    none_ = len(pos) - both - only_c - only_r
    n = len(pos)
    if n == 0:
        return None
    if only_c + only_r == 0:
        u = cp_upper(0, n); ci = (-u, u)
    else:
        ci = newcombe_paired(both, only_c, only_r, none_)
    return dict(n_critical=n, table={"both_found": both, "only_" + cond: only_c, "only_" + ref: only_r,
                                     "both_missed": none_},
                recall_cond=(both + only_c) / n, recall_ref=(both + only_r) / n,
                recall_diff=(only_c - only_r) / n, recall_diff_ci95_two_sided=ci,
                p_value_exact_mcnemar=mcnemar_exact(only_c, only_r),
                newly_missed_share_upper_one_sided_97_5=cp_upper(only_r, n))


def summarize(rows, critical, conditions):
    out = dict(n=len(rows), counts={}, by_year={}, by_category={})
    for k in conditions:
        x = sum(r[k] == r["truth"] for r in rows)
        tp = sum(r["truth"] == critical and r[k] == critical for r in rows)
        fn = sum(r["truth"] == critical and r[k] != critical for r in rows)
        fp = sum(r["truth"] != critical and r[k] == critical for r in rows)
        out["counts"][k] = dict(correct=x, acc=x / len(rows), acc_ci95=wilson(x, len(rows)),
                                confusion=dict(tp=tp, fn=fn, fp=fp, tn=len(rows) - tp - fn - fp),
                                missed_critical=fn, unparsed=sum(r[k] == "unparsed" for r in rows))
    for r in rows:
        g = out["by_category"].setdefault(r.get("category", "?"), dict(n=0, **{k: 0 for k in conditions}))
        g["n"] += 1
        for k in conditions:
            g[k] += r[k] == r["truth"]
        y = out["by_year"].setdefault(r.get("year", "?"), dict(n=0, real=0, **{k: 0 for k in conditions}))
        y["n"] += 1; y["real"] += r["truth"] == critical
        for k in conditions:
            y[k] += r[k] == r["truth"]
    return out


def year_rule(train):
    """Diagnostic metadata baseline: most frequent label of the item's year in the training (DEV) part."""
    by = collections.defaultdict(collections.Counter)
    for i in train:
        by[i.get("year", "?")][i["label"]] += 1
    overall = collections.Counter(i["label"] for i in train).most_common(1)[0][0]
    return lambda y: by[y].most_common(1)[0][0] if by.get(y) else overall


def decide(cmp, rec, summary, rules, stage, fixed_strongest=None):
    """Superiority on accuracy and non-inferiority on recall of the critical class, kept separate.
      significance: exact McNemar p < alpha_dev (DEV) or alpha_family / holdout_budget (HOLDOUT)
      minimal effect: accuracy difference >= min_effect (pre-registered practical threshold)
      recall: non-inferior only if the lower end of the two-sided 95% interval of the paired recall
              difference is >= -miss_margin; if that is impossible at this n even with no
              discordant pairs, the status is UNKNOWN and no claim is made"""
    alpha = rules["alpha_dev"] if stage == "dev" else rules["alpha_family"] / rules["holdout_budget"]
    significant = cmp["only_cond_right"] > cmp["only_ref_right"] and cmp["p_value"] < alpha
    big_enough = cmp["acc_diff"] >= rules["min_effect"]
    best_lower = -cp_upper(0, rec["n_critical"]) if rec else -1.0
    claimable = best_lower >= -rules["miss_margin"]
    lower = rec["recall_diff_ci95_two_sided"][0] if rec else -1.0
    noninf = claimable and lower >= -rules["miss_margin"]
    no_net_loss = rec is None or rec["table"]["only_" + cmp["ref"]] <= rec["table"]["only_" + cmp["cond"]]
    unp = summary["counts"][cmp["cond"]]["unparsed"] + summary["counts"][cmp["ref"]]["unparsed"]
    parse_ok = unp <= rules["max_unparsed_frac"] * 2 * summary["n"]
    accs = {k: v["acc"] for k, v in summary["counts"].items()}
    baselines = {k: accs[k] for k in rules["baselines"] if k in accs}
    if stage == "holdout":
        # on the holdout the strongest baseline is NOT chosen from holdout results: it was fixed on DEV
        if fixed_strongest not in baselines:
            raise ValueError("holdout decision needs the strongest baseline fixed on DEV (ADDENDUM.json)")
        strongest = fixed_strongest
    else:
        strongest = max(baselines, key=baselines.get) if baselines else None
    beats_strongest = strongest is not None and accs[cmp["cond"]] - baselines[strongest] >= rules["min_effect"]
    recall_status = ("non-inferior" if noninf else
                     f"UNKNOWN: n={rec['n_critical'] if rec else 0} cannot reach -{rules['miss_margin']}"
                     if not claimable else "non-inferiority not shown")
    return dict(alpha_per_test=alpha, significant=significant, min_effect_met=big_enough, parse_ok=parse_ok,
                recall_status=recall_status, no_net_loss_of_critical=no_net_loss,
                strongest_baseline=strongest, strongest_baseline_acc=baselines.get(strongest),
                beats_strongest_baseline_by_min_effect=beats_strongest,
                passed=significant and big_enough and beats_strongest and parse_ok and no_net_loss
                and (noninf or not claimable))


# ------------------------------------------------------------------ evaluation
def evaluate(llm, bench, items, instructions, repeats=1, seed=0, journal=None, done=None, lost=()):
    """instructions: {condition: instruction or None}. Condition order shuffled per item (seeded); every
    call is independent. journal(entry) is called after EACH model call; `done` maps
    (item_id, condition, repeat) -> (label, raw, check) from an interrupted run, and those calls are
    not repeated. Delivery is AT-LEAST-ONCE: a 'started' record is written before each call; if a run
    stopped after a call began but before its answer was saved, the call is made again and the new record
    carries retry_after_lost_answer=True (`lost` holds those keys). The repeat may answer differently."""
    rng = random.Random(seed)
    done = done or {}
    rows = []
    for it in items:
        order = sorted(instructions); rng.shuffle(order)
        row = dict(id=it["id"], truth=it["label"], year=it.get("year", "?"), order=order,
                   category=it.get("category", "?"), disputed=it.get("disputed", False))
        for cond in order:
            votes, raws, checks = [], [], []
            for rep in range(repeats):
                key = (it["id"], cond, rep)
                if key in done:
                    label, raw, check = done[key]
                else:
                    t0 = time.time()
                    if journal:
                        journal(dict(item=it["id"], condition=cond, repeat=rep, status="started"))
                    try:
                        label, raw, check = bench.predict(llm, it, instructions[cond])
                        status = "ok"
                    except Exception as e:
                        label, raw, check, status = "error", f"{type(e).__name__}: {e}"[:300], None, "error"
                    if journal:
                        journal(dict(item=it["id"], condition=cond, repeat=rep, status=status, label=label,
                                     raw=raw, check=check, seconds=round(time.time() - t0, 2),
                                     retry_after_lost_answer=key in lost))
                    if key in lost:
                        row.setdefault("retried_after_lost_answer", []).append(cond)
                    if status == "error":
                        raise RuntimeError(f"model call failed for {key}: {raw}")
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

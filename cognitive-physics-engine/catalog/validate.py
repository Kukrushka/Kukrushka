"""Build catalog.json and check every junction of every composite and pipeline.

Checks
  J  junction: some output type of step i is an accepted input type of step i+1
  T  testable end: the last step produces a type that is a check (see TESTABLE)
  R  reversed: when J fails, would the opposite order connect? (hint for a fix)

The audit flags from the master document are compared with these checks, so
the type model itself is tested: agreement is evidence the types are sensible,
disagreements are listed for a human to look at.
"""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from catalog_data import SEMANTIC_FIELDS, SEMANTICS, TYPES, TESTABLE, GATES, BASE, COMPOSITES, COMPOSITE_PRIOR_ART, PIPELINES, PROPOSED

HERE = os.path.dirname(os.path.abspath(__file__))


def build():
    tools = {}
    for name, (q, ins, outs, prior) in BASE.items():
        tools[name] = dict(kind="base", name=name, question=q, inputs=ins, outputs=outs,
                           prior_art=prior, status="unverified")
    for n, name, parts, does, test, flag, note in COMPOSITES:
        a, b = (tools[p] for p in parts)
        tools[name] = dict(kind="composite", number=n, name=name, components=parts, does=does, test=test,
                           inputs=a["inputs"], outputs=b["outputs"], audit_flag=flag, audit_note=note,
                           prior_art=COMPOSITE_PRIOR_ART.get(name, ""), status="unverified")
    pipelines = [dict(kind="pipeline", number=n, name=name, steps=steps, purpose=p, audit_flag=f, audit_note=note,
                      status="unverified") for n, name, steps, p, f, note in PIPELINES]
    proposed = [dict(kind="proposed", name=name, steps=steps, purpose=p, status="proposal")
                for name, steps, p in PROPOSED]
    for t in tools.values():
        for ty in t["inputs"] + t["outputs"]:
            assert ty == "*" or ty in TYPES, (t["name"], ty)
    return tools, pipelines, proposed


def link(tools, a, b):
    if "*" in tools[b]["inputs"]:
        return True
    return bool(set(tools[a]["outputs"]) & set(tools[b]["inputs"]))


def check_chain(tools, steps, rule="pipeline", test="", note=""):
    """rule='composite': strict two-step coupling, the check comes from the test field.
    rule='pipeline': gates pass their input through; the end must be a check or
    the pipeline must state a stop condition."""
    problems = []
    carried = set(tools[steps[0]]["outputs"]) | (set(tools[steps[0]]["inputs"]) if rule == "pipeline" and steps[0] in GATES else set())
    for a, b in zip(steps, steps[1:]):
        ok = "*" in tools[b]["inputs"] or bool(carried & set(tools[b]["inputs"]))
        if not ok:
            hint = " (reverse order connects)" if link(tools, b, a) else ""
            problems.append(f"J: {a} -> {b} does not connect{hint}")
        carried = (carried | set(tools[b]["outputs"])) if (rule == "pipeline" and b in GATES) else set(tools[b]["outputs"])
    if rule == "composite":
        if not test or test.startswith("(none"):
            problems.append("T: no test is stated")
    elif not (carried & TESTABLE) and "stop:" not in note:
        problems.append(f"T: ends with {steps[-1]} ({sorted(carried)}), no check and no stop condition")
    return problems


def main():
    tools, pipelines, proposed = build()
    report = {"composites": [], "pipelines": [], "proposed": []}
    for t in (x for x in tools.values() if x["kind"] == "composite"):
        p = check_chain(tools, t["components"], "composite", t["test"])
        report["composites"].append(dict(name=t["name"], audit_flag=t["audit_flag"], type_problems=p))
    for pl in pipelines:
        p = check_chain(tools, pl["steps"], "pipeline", note=pl["audit_note"])
        report["pipelines"].append(dict(name=pl["name"], audit_flag=pl["audit_flag"], type_problems=p))
    for pr in proposed:
        steps = [s for s in pr["steps"] if s != "EVIDENCE"] or pr["steps"]
        report["proposed"].append(dict(name=pr["name"], type_problems=check_chain(tools, steps)))

    # candidate counts come from the engine's single classifier (engine/core.py: classify_chain)
    sys.path.insert(0, os.path.join(HERE, "..", "engine"))
    import itertools, core
    cat_obj = dict(tools=tools, pipelines=pipelines, testable=sorted(TESTABLE))
    bases = core.search_bases(cat_obj)
    pair_status = [core.classify_chain(cat_obj, c) for c in itertools.permutations(bases, 2)]
    free = [list(c) for c in itertools.permutations(bases, 2) if core.classify_chain(cat_obj, c)[0] == "new"]
    report["search_space"] = dict(
        base_tools_in_search=len(bases), excluded_from_search=["EVIDENCE"],
        unordered_pairs=len(bases) * (len(bases) - 1) // 2,
        unordered_pairs_used_by_composites=len({frozenset(t["components"]) for t in tools.values() if t["kind"] == "composite"}),
        ordered_pairs=len(pair_status),
        ordered_pairs_new=sum(s == "new" for s, _ in pair_status),
        of_which_reversals_of_existing=sum(r == "reversal of an existing composite" for _, r in pair_status))
    json.dump(dict(types=TYPES, testable=sorted(TESTABLE), tools=tools, pipelines=pipelines, proposed=proposed),
              open(os.path.join(HERE, "catalog.json"), "w"), indent=1, ensure_ascii=False)
    json.dump(report, open(os.path.join(HERE, "validation.json"), "w"), indent=1, ensure_ascii=False)
    json.dump(free, open(os.path.join(HERE, "candidate_pairs.json"), "w"))

    def table(rows, label):
        agree = sum((r["audit_flag"] == bool(r["type_problems"])) for r in rows)
        print(f"\n== {label}: type check agrees with auditor on {agree}/{len(rows)}")
        for r in rows:
            got = bool(r["type_problems"])
            if got or r["audit_flag"]:
                mark = "both" if got and r["audit_flag"] else ("audit only" if r["audit_flag"] else "types only")
                print(f"  [{mark:10}] {r['name']}: {'; '.join(r['type_problems']) or '-'}")
    table(report["composites"], "composites")
    table(report["pipelines"], "pipelines")
    print("\n== proposed")
    for r in report["proposed"]:
        print(f"  {r['name']}: {'; '.join(r['type_problems']) or 'OK'}")
    print("\n== search space", report["search_space"])
    filled = sum(all(SEMANTICS.get(n, {}).get(f) for f in SEMANTIC_FIELDS) for n in BASE)
    report["semantic_fields_complete"] = f"{filled}/{len(BASE)}"
    print(f"== semantic fields complete for {filled}/{len(BASE)} base tools (types alone do not check meaning)")
    return report


if __name__ == "__main__":
    main()


def check_fixes():
    """Re-check every proposed fix with the extra types it declares."""
    from fixes import FIXES, TYPE_ADDITIONS
    tools, _, _ = build()
    for name, extra in TYPE_ADDITIONS.items():
        tools[name]["inputs"] = tools[name]["inputs"] + extra
    for t in tools.values():   # composites inherit their first base's inputs
        if t["kind"] == "composite":
            t["inputs"] = tools[t["components"][0]]["inputs"]
    out = {}
    for name, f in FIXES.items():
        if f["kind"] == "composite":
            p = check_chain(tools, f["steps"], "composite", f["test"])
        elif f["kind"] == "pipeline":
            p = check_chain(tools, f["steps"], "pipeline", note=f["test"])
        elif f["kind"] == "battery":
            p = [f"member {m} has no test" for m in f["steps"]
                 if tools[m]["kind"] == "composite" and not tools[m].get("test")]
            p += [f"member {m} cannot start from SYSTEM" for m in f["steps"] if "SYSTEM" not in tools[m]["inputs"]]
        else:
            p = []
        out[name] = dict(kind=f["kind"], steps=f["steps"], problems=p)
    print("\n== fixes re-checked")
    for name, r in out.items():
        print(f"  {'OK ' if not r['problems'] else 'BAD'} {name} [{r['kind']}] {' -> '.join(r['steps'])}"
              f"{'  ' + '; '.join(r['problems']) if r['problems'] else ''}")
    json.dump(out, open(os.path.join(HERE, "fixes_check.json"), "w"), indent=1)
    return out


if __name__ == "__main__" and "--fixes" in sys.argv:
    check_fixes()

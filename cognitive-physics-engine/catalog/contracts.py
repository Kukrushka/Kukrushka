"""Semantic contracts for the pilot tools (FALSIFIER = PRESSURE + PARADOX, MINIATURE = SCALE + FLIP;
every step names the base component it implements and the field of the previous step it uses), applied to one task: triage of one curl security report.

A pilot may only run a tool that has a contract here. The instruction given to the model is built
from the contract (not written ad hoc), the model must return the step outputs as a JSON block, and
bench_curl checks that block against the contract. A failed check is logged per item; it does not
change the verdict, so contract adherence and accuracy are measured separately.
"""

CHECKLIST = dict(
    name="CHECKLIST",
    purpose="control condition: an ordinary structured triage checklist with no Cognitive Physics tool",
    steps=[
        dict(id="checklist", does="answer each item yes/no with a quote from the report",
             output={"affected_component": "str", "reproduction_steps_given": "bool",
                     "code_location_cited": "bool", "impact_stated": "bool", "version_stated": "bool"}),
    ],
)

CONTRACTS = {
    "PARADOX": dict(
        input="the report text only",
        required_params={"claim": "the report's central vulnerability claim, one sentence, quoted or close"},
        assumptions=["the claim can be refuted by an observation about curl's code or behaviour"],
        not_applicable_when="the report makes no specific claim about curl (empty, off-topic, or a question)",
        steps=[
            dict(id="claim", component="PARADOX", does="state the central claim in one sentence",
                 output={"claim": "str"}),
            dict(id="refuter", component="PARADOX", does="name one concrete observation that would refute the claim "
                                    "(a code fact, a command and its expected output, or a documented behaviour)",
                 uses="claim", output={"refuting_observation": "str", "kind": "code|command|documentation"}),
            dict(id="status", component="PARADOX", does="say whether the report itself already rules out that observation",
                 uses="refuting_observation", output={"report_rules_it_out": "yes|no|unclear"}),
        ],
        error_format={"not_applicable": "true", "reason": "str"},
        step_check="claim non-empty; refuting_observation non-empty and not a restatement of the claim; "
                   "kind in the allowed set; report_rules_it_out in the allowed set",
    ),
    "FALSIFIER": dict(       # composite PRESSURE + PARADOX
        input="the report text only",
        required_params={"weak_point": "the code path or input the report says fails"},
        assumptions=["an extreme or boundary input exists for the weak point"],
        not_applicable_when="the report names no code path, input or protocol step",
        steps=[
            dict(id="weak_point", component="PRESSURE", does="name the code path or input the report says fails",
                 output={"weak_point": "str"}),
            dict(id="extreme_case", component="PRESSURE", does="give the most extreme input that should trigger the claimed failure",
                 uses="weak_point", output={"extreme_input": "str"}),
            dict(id="contradiction", component="PARADOX", does="say whether the claimed failure must occur on that input, or whether "
                                          "something in the report contradicts it",
                 uses="extreme_input", output={"must_fail": "yes|no|unclear", "contradiction": "str|null"}),
        ],
        error_format={"not_applicable": "true", "reason": "str"},
        step_check="weak_point non-empty; extreme_input non-empty; must_fail in the allowed set",
    ),
    "MINIATURE": dict(       # composite SCALE + FLIP
        input="the report text only",
        required_params={"reproducer": "the report's reproduction steps or PoC, if any"},
        assumptions=["a real bug has a small reproducer that also fails on a minimal input"],
        not_applicable_when="the report gives no reproduction steps at all (then say so; that is itself a finding)",
        steps=[
            dict(id="reproducer", component="SCALE", does="extract the reproduction as a minimal list of commands or code lines",
                 output={"minimal_steps": "list[str]", "uses_only_curl": "yes|no"}),
            dict(id="edge", component="FLIP", does="state what the minimal steps should print or do if the claim is true, and what "
                                 "they would print if the claim is false",
                 uses="minimal_steps", output={"if_true": "str", "if_false": "str"}),
        ],
        error_format={"not_applicable": "true", "reason": "str"},
        step_check="minimal_steps is a list (may be empty only with not_applicable); if_true differs from if_false",
    ),
}


def instruction(name):
    """Deterministic instruction text built from a contract."""
    c = CONTRACTS[name] if name in CONTRACTS else CHECKLIST
    lines = [f"Tool {name}: {c.get('purpose', '')}".strip()]
    if name in CONTRACTS:
        lines.append(f"Not applicable when: {c['not_applicable_when']}. If so, output {c['error_format']} as the JSON.")
    for s in c["steps"]:
        use = (f" Uses: {s['uses']}. Copy the exact value of '{s['uses']}' into 'ref_{s['uses']}'."
               if s.get("uses") else "")
        out = dict(s["output"], **({f"ref_{s['uses']}": "exact copy"} if s.get("uses") else {}))
        lines.append(f"Step {s['id']}: {s['does']}.{use} Output fields: {out}.")
    lines.append("Before the verdict line, output all step fields as one JSON object between <steps> and </steps>.")
    return "\n".join(lines)


def required_fields(name):
    c = CONTRACTS[name] if name in CONTRACTS else CHECKLIST
    return [f for s in c["steps"] for f in list(s["output"]) + ([f"ref_{s['uses']}"] if s.get("uses") else [])]


ENUMS = {"kind": {"code", "command", "documentation"}, "report_rules_it_out": {"yes", "no", "unclear"},
         "must_fail": {"yes", "no", "unclear"}, "uses_only_curl": {"yes", "no"}}


def static_junctions(name):
    """Each step's 'uses' must be an output field of an earlier step; composites must use both components."""
    c = CONTRACTS[name]
    seen, problems = set(), []
    for s in c["steps"]:
        if s.get("uses") and s["uses"] not in seen:
            problems.append(f"step {s['id']} uses '{s['uses']}' which no earlier step outputs")
        seen |= set(s["output"])
    return problems


def tokens(v):
    import re
    return {w for w in re.findall(r"[a-z_][a-z0-9_]{3,}", str(v).lower())}


def norm(v):
    import re
    return re.sub(r"\s+", " ", str(v)).strip().lower()


def check_output(name, data, report_text):
    """Separate diagnostics; none of them is accuracy or semantic correctness.
      schema_ok        every contract field present; enum fields take allowed values
      reference_integrity  each step's ref_<field> equals (whitespace/case-normalised) the value the earlier
                       step produced for <field>: the hand-over reference is intact. It does NOT show the step
                       used the value meaningfully or reasoned well.
      content_overlap  weaker: the step's free-text output shares a content word with the field it uses
      grounded         share of free-text fields with a content word found in the report
    Semantic correctness of the steps is UNKNOWN unless checked by a person."""
    c = CONTRACTS[name] if name in CONTRACTS else CHECKLIST
    fields = required_fields(name)
    nullable = {f for st in c["steps"] for f, t in st["output"].items() if "null" in t}
    missing = [f for f in fields if f not in data or (data[f] in ("", None) and f not in nullable)]
    bad_enum = [f for f, allowed in ENUMS.items() if f in fields and f in data and str(data[f]).lower() not in allowed]
    junction, overlap = [], []
    for s in c["steps"]:
        u = s.get("uses")
        if not u:
            continue
        junction.append(u in data and f"ref_{u}" in data and norm(data[f"ref_{u}"]) == norm(data[u]) and norm(data[u]) != "")
        free_out = [f for f in s["output"] if f not in ENUMS and data.get(f) not in (None, "")]
        if u in data and free_out:
            overlap.append(bool(tokens(data[u]) & tokens(" ".join(str(data[f]) for f in free_out))))
    text_tokens = tokens(report_text)
    free = [f for f in fields if f not in ENUMS and not f.startswith("ref_") and isinstance(data.get(f), (str, list))]
    grounded = (sum(bool(tokens(data[f]) & text_tokens) for f in free) / len(free)) if free else None
    return dict(schema_ok=not missing and not bad_enum, missing=missing, bad_enum=bad_enum,
                reference_integrity=all(junction) if junction else None,
                content_overlap=all(overlap) if overlap else None, grounded=grounded)

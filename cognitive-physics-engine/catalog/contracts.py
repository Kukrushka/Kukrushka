"""Semantic contracts for the pilot tools, applied to one task: triage of one curl security report.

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
            dict(id="claim", does="state the central claim in one sentence",
                 output={"claim": "str"}),
            dict(id="refuter", does="name one concrete observation that would refute the claim "
                                    "(a code fact, a command and its expected output, or a documented behaviour)",
                 uses="claim", output={"refuting_observation": "str", "kind": "code|command|documentation"}),
            dict(id="status", does="say whether the report itself already rules out that observation",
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
            dict(id="weak_point", does="name the code path or input the report says fails",
                 output={"weak_point": "str"}),
            dict(id="extreme_case", does="give the most extreme input that should trigger the claimed failure",
                 uses="weak_point", output={"extreme_input": "str"}),
            dict(id="contradiction", does="say whether the claimed failure must occur on that input, or whether "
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
            dict(id="reproducer", does="extract the reproduction as a minimal list of commands or code lines",
                 output={"minimal_steps": "list[str]", "uses_only_curl": "yes|no"}),
            dict(id="edge", does="state what the minimal steps should print or do if the claim is true, and what "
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
        use = f" Uses: {s['uses']}." if s.get("uses") else ""
        lines.append(f"Step {s['id']}: {s['does']}.{use} Output fields: {s['output']}.")
    lines.append("Before the verdict line, output all step fields as one JSON object between <steps> and </steps>.")
    return "\n".join(lines)


def required_fields(name):
    c = CONTRACTS[name] if name in CONTRACTS else CHECKLIST
    return [f for s in c["steps"] for f in s["output"]]

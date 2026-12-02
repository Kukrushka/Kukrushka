"""Proposed corrections. Each one is re-checked by validate.py.

kind: "composite" (2 base tools), "pipeline" (a chain), "battery" (parallel
checks that all start from the same input), "explanation" (no test of truth).
These are proposals; the owner of the toolbox decides.
"""

# Extra accepted inputs needed by the fixes (added to BASE at validation time).
TYPE_ADDITIONS = {
    "PROJECTION": ["DEGRADATION_FORECAST"],   # build an explicit wear model from a decay mechanism
    "FILTER": ["DOMINANT_FACTOR", "LOOP"],     # remove a factor; keep a pre-registered band
    "GRAVITY": ["SCALE_VIEWS"],                # dominant factor at each scale
}

FIXES = {
    # ------------------------------------------------ composites flagged by the auditor
    "BASELINE SHIFT": dict(kind="composite", steps=["SCALE", "EQUILIBRIUM"],
        test="sweep the base parameter (-50%, -10%, +10%, +50%) and recompute the equilibrium each time; "
             "run CALIBRATION first to know the smallest change that can be detected",
        why="CALIBRATION does not produce a changed parameter; the change is SCALE's job, "
            "calibration becomes a precondition (sensitivity analysis)"),
    "SLOW-BURN FAILURE": dict(kind="composite", steps=["FRICTION", "EROSION"],
        test="measure per-period losses, then simulate their accumulation over the horizon against reserves",
        why="order reversed, as the auditor said; the type check finds the same reversal on its own"),
    "PERISCOPE": dict(kind="composite", steps=["MIRROR", "LENS"],
        test="backtest: does the scale-tagged threat map contain past incidents at the scale they occurred?",
        why="output is now a scale-tagged threat map; PoCs are left to ADVERSARIAL FUZZING, so no duplicate"),
    "PRISM": dict(kind="composite", steps=["REFRACTION", "PARADOX"],
        test="for each domain write one refutable prediction; keep only the domains whose prediction survives",
        why="FILTER needs data; turning analogies into refutable predictions is PARADOX's job"),
    "HEAT DEATH": dict(kind="composite", steps=["ENTROPY", "EROSION"],
        test="fix one disorder measure; forecast its value and the cost of reducing it at an early checkpoint "
             "(e.g. 2 weeks), then compare",
        why="makes it a real chain: the ENTROPY measure is the quantity EROSION forecasts"),
    "HOLOGRAM": dict(kind="explanation", steps=["PROJECTION", "REFRACTION"],
        test="(not evidential) to test, extend to PROJECTION -> REFRACTION -> PARADOX: each view must make a "
             "prediction the others do not",
        why="explanatory views are useful but do not show a model is true; label them so"),
    "WEAR FLOOR": dict(kind="pipeline", steps=["EROSION", "PROJECTION", "OMEGA", "PARADOX"],
        test="derive the floor from an explicit wear model, then search for a case below it",
        why="a historical minimum is not a bound; the bound must come from a model, so it becomes a pipeline"),
    "GRAVITATIONAL LENS": dict(kind="composite", steps=["LENS", "GRAVITY"],
        test="find the dominant factor at each scale; does the same factor dominate at every scale?",
        why="the original test belongs to a different tool, split off as DOMINANCE ABLATION"),
    "DOMINANCE ABLATION": dict(kind="composite", steps=["GRAVITY", "FILTER"],
        test="remove the dominant factor from the data and redo the analysis; does the conclusion change?",
        why="new: the test the auditor said was really GRAVITY + FILTER"),
    "TUNED FILTER": dict(kind="composite", steps=["RESONANCE", "FILTER"],
        test="estimate the period on a training split only, band-pass at it, compare a held-out forecast "
             "with the unfiltered version",
        why="the frequency must be fixed numerically before filtering, so RESONANCE comes first"),

    # ------------------------------------------------ pipelines
    "SMART CONTRACT AUDITOR": dict(kind="pipeline", steps=["MIRROR", "PRESSURE", "VALVE", "EQUILIBRIUM", "PARADOX"],
        test="stop: an exploit PoC on a local fork, or a recorded failure to find one; FRICTION (gas/fees) "
             "runs as a side branch off PRESSURE; add INVARIANT FUZZ for every stated invariant",
        why="FRICTION moved to a branch as the auditor said; the chain must end in a PoC attempt"),
    "TIME MACHINE": dict(kind="pipeline", steps=["EROSION", "ENTROPY", "SCALE", "EQUILIBRIUM", "PARADOX"],
        test="stop: walk-forward backtest (fit on data up to T-k, forecast T, compare now) plus one live "
             "checkpoint within 2 weeks",
        why="an early check date, and a backtest so the forecast can be judged today"),
    "INSIGHT PRISM": dict(kind="pipeline", steps=["REFRACTION", "PROJECTION", "INTERFERENCE", "PARADOX"],
        test="stop: the selected conclusion must survive its falsifier",
        why="ends with a test of the conclusion; selection is 'what survives PARADOX'"),
    "DECISION BALANCE": dict(kind="pipeline", steps=["CALIBRATION", "TENSION", "FLIP", "EQUILIBRIUM", "CATALYST"],
        test="stop: the goal metric fixed by CALIBRATION is re-measured on a set recheck date",
        why="measurable goal and recheck date, as the auditor said"),
    "LEVERAGE FINDER": dict(kind="pipeline", steps=["GRAVITY", "VALVE", "CATALYST", "CALIBRATION"],
        test="stop: compare with a control; the cycle counts as started only if the metric keeps rising after "
             "the action stops (then hand over to INDUCTION)",
        why="the original end, INDUCTION, produces a plan not a measurement"),
    "PROOF FORGE": dict(kind="pipeline", steps=["PROJECTION", "SCALE", "OMEGA", "PARADOX"],
        test="stop: a counterexample, or a recorded search up to size N",
        why="new finding: FRICTION has no defined meaning inside a proof and does not feed PARADOX; "
            "replaced by OMEGA (how tight the bound is)"),
    "CONSERVATION AUDIT": dict(kind="battery",
        steps=["SYMMETRY BREAK", "PRECISION FRACTURE", "SLOW LEAK", "VALUE EXTRACTION", "INVARIANT FUZZ"],
        test="each member checks the same invariant list on its own; report a verdict per invariant per member",
        why="new finding: the steps do not feed each other, each restarts from the invariant"),

    # ------------------------------------------------ proposed (section 4)
    "LEAK-TO-BOUND": dict(kind="pipeline", steps=["SLOW LEAK", "SCALE", "OMEGA", "PARADOX"],
        test="stop: falsifier for the bound on leak growth",
        why="leading CONSERVATION removed: SLOW LEAK already contains it"),
    "CLAIM ROBUSTNESS": dict(kind="battery", steps=["TRUE ZERO", "PRECISION FRACTURE", "STRESS FRACTURE", "FALSIFIER"],
        test="each member returns pass/fail for the same claim; the claim is robust only if all pass",
        why="parallel checks of one claim, not a chain"),
}

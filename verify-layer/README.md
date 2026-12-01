# Verification layer — experiment 1 (curl HackerOne reports)

**Question:** can an automatic check tell AI-slop security reports from real ones *before* a maintainer reads them?

## Data (all public)
- 49 reports curl's maintainer publicly lists as AI slop (gist bagder/07f7581f…, 2023–2026).
- 103 reports that became confirmed curl CVEs, 2023–2026 (curl.se/docs/vuln.json → HackerOne).
- Only the original report text (`vulnerability_information`) is used: what a maintainer sees at triage.

## Method v0: claim grounding (no LLM, fully reproducible)
For each report, check out curl at the last commit before the submission date and test the report's
concrete claims: named files exist, named functions/identifiers exist, quoted code lines exist,
GitHub permalinks point at real lines, sanitizer stack frames point at real curl code.

Run: `python3 grounding.py && python3 evaluate.py -v`

## Results
| Signal | Slop (49) | Real (103) |
|---|---|---|
| Named source files that exist | 45/107 (42%) | 182/265 (69%) |
| GitHub permalinks that resolve | 1/3 | 32/32 |
| Named identifiers missing from code | 21% | 8% |
| Combined score, AUC | **0.60** | |
| Score ≥4: flagged | 24% of slop | 9% of real (false alarms) |

Sanitizer stack frames (small sample): in real reports the frames match curl source
(9/9, 10/10, 45/48 …); in slop reports the "crash" sits in the reporter's own PoC file
(e.g. `cookie_vulnerability_hunter.c`) or in paths that do not match.

## Verdict (against the pre-registered stop rule)
**Static grounding alone fails** (AUC 0.60, far from 7/10 with no missed real reports).
Most slop cites *real* curl code and goes wrong in its reasoning about it. So checking
what the text says is not enough; what is needed is checking **what the code does**.

## Next step
Stage 2, reproduction: build curl at the report's commit with AddressSanitizer in a
sandbox with no network, run the report's PoC, and check whether the crash lands in curl code.

---

# Experiment 2: naive reproduction of C-program PoCs

`python3 repro.py` — for every report with a C program in a code block (11 slop, 21 real):
build libcurl at the report's commit with AddressSanitizer + UBSan, compile the PoC against it,
start the report's Python script first if it has one (usually the malicious server), and run
the PoC as `nobody` in its own network namespace (loopback only), 20 s limit.

| Outcome | Slop (11) | Real (21) |
|---|---|---|
| Sanitizer error inside curl code | 0 | 0 |
| Sanitizer error elsewhere (in the PoC itself) | 2 | 1 |
| Ran without any sanitizer error | 8 | 14 |
| PoC did not compile | 1 | 6 |

**Verdict:** naive "compile and run" reproduces none of the 21 real vulnerabilities, so it
cannot tell real from slop either. Reasons visible in the data:
- most real curl CVEs are logic bugs (credential leaks, wrong connection reuse, loops), which
  never trip a memory sanitizer;
- real PoCs need a set-up the report describes in prose: a malicious server, specific options,
  a particular protocol exchange;
- real PoCs are more often fragments (6/21 do not compile), while slop PoCs are tidy
  programs that compile and do nothing (8/11 ran clean).

Two cheap checks failed. What remains is what Elastic and HackerOne actually do:
an agent that reads the report, builds the environment it describes (server, options),
runs it, and checks the claimed effect, not just crashes. That needs an LLM in the loop,
which is the right job for the GX10 with a local model (reports stay private).

"""Benchmark 1: is this curl security report a real vulnerability or AI slop?

Data (verify-layer): 49 reports the curl maintainers list as AI slop, 103 that became confirmed CVEs,
submitted 2022-12 .. 2026-10. Only the original report text is shown to the model.

Known weaknesses (see audit/out/data_audit.json), reported with every result:
  * label is confounded with year: a rule using only the year gets 80% accuracy (75% balanced) on
    the holdout; results are reported by year and on a year-matched subset;
  * one reporter wrote 31 real reports and another 12; reporters are kept within one split, and the
    reporter's username is replaced by <REPORTER> in the text (it appeared in 1 report, 3294999);
  * the CVEs are public, so a model trained after publication may remember them (UNKNOWN per model);
  * one project, one labelling team; severity is not scored.
"""
import hashlib, json, os, re, sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "catalog"))
import contracts

SYSTEM = ("You triage security reports for the curl project. Decide whether the report describes a real, "
          "reproducible vulnerability in curl or is invalid (for example AI-generated with wrong reasoning). "
          "End your answer with exactly one line: VERDICT: REAL or VERDICT: INVALID.")
MASK = [(re.compile(r"\b\d+\.\d+(\.\d+)+\b"), "<VERSION>"),
        (re.compile(r"\b(19|20)\d\d-\d\d-\d\d\b"), "<DATE>"),
        (re.compile(r"\b(19|20)\d\d\b"), "<YEAR>"),
        (re.compile(r"CVE-\d{4}-\d+", re.I), "<CVE>"),
        (re.compile(r"\b[0-9a-f]{12,40}\b"), "<HASH>")]


# Manual links from reviewing the 10 most similar pairs by word-set Jaccard (audit round 2). Kept as an
# explicit list with reasons, because the threshold that would catch them was chosen after looking.
MANUAL_LINKS = [
    ("2823554", "2871792", "same false claim (strcpy overflow), two authors, word-set Jaccard 0.39"),
    ("3514263", "3459417", "slop report restates the topic of CVE-2025-14524 one month after it was published, 0.38"),
]


# Target: POSITIVE = a new, confirmed defect that required a fix (the curl team issued a CVE for this report).
# NEGATIVE = every other report in this set; all of them are on the curl maintainer's AI-slop list, but they are
# not one kind. Categories are assigned by rule from metadata, in this order (first match wins):
#   spam                      HackerOne substate 'spam'
#   informative               HackerOne substate 'informative' (may be a useful but non-actionable message)
#   possible_repeat_of_known  substate 'not-applicable' and the report lists a curl CVE in HackerOne cve_ids
#   not_applicable_unreviewed substate 'not-applicable', no other signal; "technically wrong claim" is the
#                             maintainer's list judgement, NOT re-checked by us (UNKNOWN per report)
# 'disputed' is a separate flag: informative, or part of a manual link that joins different labels.
DISPUTED = {"3137657", "3514263"}


def negative_category(label, substate, cve_ids, curl_cves):
    if label == "real":
        return "positive_new_confirmed_defect"
    if substate == "spam":
        return "spam"
    if substate == "informative":
        return "informative"
    if substate == "not-applicable" and any(c in curl_cves for c in cve_ids or ()):
        return "possible_repeat_of_known"
    return "not_applicable_unreviewed"


class CurlTriage:
    critical_label = "real"      # missing a real vulnerability is the costly error

    def __init__(self, data_dir, max_chars=6000, mask_time=False):
        self.data_dir, self.max_chars, self.mask_time = data_dir, max_chars, mask_time

    def fix_commits(self):
        """CVE id -> commits that fixed it (curl.se vuln.json, GIT 'fixed' events)."""
        p = os.path.join(self.data_dir, "raw", "vuln.json")
        if not os.path.exists(p):
            return {}
        out = {}
        for e in json.load(open(p)):
            out[e["id"]] = sorted({ev["fixed"] for a in e.get("affected", []) for r in a.get("ranges", [])
                                   if r.get("type") == "GIT" for ev in r["events"] if "fixed" in ev})
        return out

    def items(self):
        labels = json.load(open(os.path.join(self.data_dir, "labels.json")))
        fixes = self.fix_commits()
        curl_cves = {k.replace("CURL-", "") for k in fixes}
        out = []
        for x in labels:
            r = json.load(open(os.path.join(self.data_dir, "reports", f"{x['id']}.json")))
            text = (r.get("vulnerability_information") or "")[: self.max_chars]
            user = (r.get("reporter") or {}).get("username")
            if user and len(user) >= 3:      # author identity is metadata, never shown to the model
                text = re.sub(re.escape(user), "<REPORTER>", text, flags=re.I)
            if self.mask_time:
                for rx, rep in MASK:
                    text = rx.sub(rep, text)
            out.append(dict(id=x["id"], label=x["label"], year=(r.get("submitted_at") or "")[:4],
                            reporter=(r.get("reporter") or {}).get("username"),
                            original_report_id=r.get("original_report_id"),
                            fix_commits=fixes.get(x.get("cve"), []) if x.get("cve") else [],
                            cve_ids=list(r.get("cve_ids") or []),
                            category=negative_category(x["label"], r.get("substate"), r.get("cve_ids"), curl_cves),
                            disputed=x["id"] in DISPUTED, text=text))
        return out

    def data_hash(self):
        return hashlib.sha256(json.dumps(self.items(), sort_keys=True).encode()).hexdigest()[:12]

    def prompt_hash(self):
        return hashlib.sha256((SYSTEM + str(self.mask_time)).encode()).hexdigest()[:12]

    def predict(self, llm, item, instruction):
        """Returns (label, raw answer, contract check). Same user message for every condition."""
        system = SYSTEM if not instruction else SYSTEM + "\n\nApply this analysis before deciding:\n" + instruction
        answer = llm.chat(system, "Report:\n\n" + item["text"])
        m = re.findall(r"VERDICT:\s*(REAL|INVALID)", answer.upper())
        label = ("real" if m[-1] == "REAL" else "slop") if m else "unparsed"
        return label, answer, check_contract(answer, instruction, item["text"])


def check_contract(answer, instruction, report_text=""):
    """Format diagnostics for the tool's step outputs (see contracts.check_output). Not accuracy."""
    if not instruction:
        return None
    name = instruction.split(":")[0].replace("Tool ", "").strip()
    if name not in contracts.CONTRACTS and name != "CHECKLIST":
        return dict(ok=False, error="no semantic contract for this tool")
    m = re.search(r"<steps>(.*?)</steps>", answer, re.S)
    if not m:
        return dict(ok=False, error="no <steps> block")
    try:
        data = json.loads(m.group(1))
    except ValueError:
        return dict(ok=False, error="steps block is not JSON")
    if not isinstance(data, dict):
        return dict(ok=False, error="steps block is not an object")
    if str(data.get("not_applicable", "")).lower() == "true":
        return dict(ok=True, not_applicable=True)
    d = contracts.check_output(name, data, report_text)
    return dict(ok=d["schema_ok"], **d)

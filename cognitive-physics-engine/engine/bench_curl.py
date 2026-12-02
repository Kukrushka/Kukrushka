"""Benchmark 1: is this curl security report a real vulnerability or AI slop?

Data (verify-layer): 49 reports the curl maintainers list as AI slop, 103 that became confirmed CVEs,
submitted 2022-12 .. 2026-10. Only the original report text is shown to the model.

Known weaknesses (see audit/out/data_audit.json), reported with every result:
  * label is confounded with year: a rule using only the year gets 80% accuracy (75% balanced) on
    the holdout; results are reported by year and on a year-matched subset;
  * one reporter wrote 31 real reports and another 12; reporters are kept within one split;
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


class CurlTriage:
    critical_label = "real"      # missing a real vulnerability is the costly error

    def __init__(self, data_dir, max_chars=6000, mask_time=False):
        self.data_dir, self.max_chars, self.mask_time = data_dir, max_chars, mask_time

    def items(self):
        labels = json.load(open(os.path.join(self.data_dir, "labels.json")))
        out = []
        for x in labels:
            r = json.load(open(os.path.join(self.data_dir, "reports", f"{x['id']}.json")))
            text = (r.get("vulnerability_information") or "")[: self.max_chars]
            if self.mask_time:
                for rx, rep in MASK:
                    text = rx.sub(rep, text)
            out.append(dict(id=x["id"], label=x["label"], year=(r.get("submitted_at") or "")[:4],
                            reporter=(r.get("reporter") or {}).get("username"),
                            original_report_id=r.get("original_report_id"), text=text))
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
        return label, answer, check_contract(answer, instruction)


def check_contract(answer, instruction):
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
    if str(data.get("not_applicable", "")).lower() == "true":
        return dict(ok=True, not_applicable=True)
    missing = [f for f in contracts.required_fields(name) if f not in data or data[f] in ("", None)]
    return dict(ok=not missing, missing=missing)

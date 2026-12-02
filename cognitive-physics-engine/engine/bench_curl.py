"""Benchmark 1: is this curl security report a real vulnerability or AI slop?

Data (verify-layer): 49 reports the curl maintainers list as AI slop, 103 that became confirmed CVEs,
2022-12 .. 2026-10. Only the original report text is shown to the model.

Known weaknesses, reported with every result:
  * label is confounded with time (2026: 62 real / 4 slop; 2025: 11 real / 37 slop), so a model can
    score well by guessing the period from version numbers or style. Results are broken down by year.
  * the CVEs are public; a model trained after publication may remember them.
  * near-duplicates are kept in the same split (GROUPS).
  * one project, labels by one team; severity is not scored, only real vs slop.
"""
import hashlib, json, os, re

SYSTEM = ("You triage security reports for the curl project. Decide whether the report describes a real, "
          "reproducible vulnerability in curl or is invalid (for example AI-generated with wrong reasoning). "
          "End your answer with exactly one line: VERDICT: REAL or VERDICT: INVALID.")

GROUPS = [("3150884", "3153497")]     # shingle overlap 0.41, two related CVE reports


class CurlTriage:
    critical_label = "real"      # missing a real vulnerability is the costly error

    def __init__(self, data_dir, max_chars=6000):
        self.data_dir, self.max_chars = data_dir, max_chars
        self.groups = GROUPS

    def items(self):
        labels = json.load(open(os.path.join(self.data_dir, "labels.json")))
        out = []
        for x in labels:
            r = json.load(open(os.path.join(self.data_dir, "reports", f"{x['id']}.json")))
            sub = (r.get("submitted_at") or "")[:10]
            out.append(dict(id=x["id"], label=x["label"], year=sub[:4],
                            text=(r.get("vulnerability_information") or "")[: self.max_chars]))
        return out

    def data_hash(self):
        return hashlib.sha256(json.dumps(self.items(), sort_keys=True).encode()).hexdigest()[:12]

    def prompt_hash(self):
        return hashlib.sha256(SYSTEM.encode()).hexdigest()[:12]

    def predict(self, llm, item, instruction):
        system = SYSTEM if not instruction else SYSTEM + "\n\nApply this analysis tool before deciding:\n" + instruction
        answer = llm.chat(system, "Report:\n\n" + item["text"], max_tokens=700)
        m = re.findall(r"VERDICT:\s*(REAL|INVALID)", answer.upper())
        return ("real" if m[-1] == "REAL" else "slop") if m else "unparsed", answer

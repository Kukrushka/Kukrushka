"""Benchmark 1: is this security report real or AI slop? Ground truth from the curl project.

Data comes from the verify-layer experiment: 49 reports curl lists as AI slop and 103 that became
confirmed CVEs (2023-2026). Only the original report text is shown to the model.

Caveat: the confirmed CVEs are public, so a model trained after their publication may remember them.
Prefer reports published after the model's training cut-off, and report results per period.
"""
import json, os, re

SYSTEM = ("You triage security reports for the curl project. Decide whether the report describes a real, "
          "reproducible vulnerability in curl or is invalid (for example AI-generated with wrong reasoning). "
          "End your answer with exactly one line: VERDICT: REAL or VERDICT: INVALID.")


class CurlTriage:
    critical_label = "real"     # missing a real vulnerability is the costly error

    def __init__(self, data_dir, max_chars=6000):
        self.data_dir, self.max_chars = data_dir, max_chars

    def items(self):
        labels = json.load(open(os.path.join(self.data_dir, "labels.json")))
        out = []
        for x in labels:
            r = json.load(open(os.path.join(self.data_dir, "reports", f"{x['id']}.json")))
            out.append(dict(id=x["id"], label=x["label"], submitted=(r.get("submitted_at") or "")[:10],
                            text=(r.get("vulnerability_information") or "")[: self.max_chars]))
        return out

    def predict(self, llm, item, instruction):
        system = SYSTEM if not instruction else SYSTEM + "\n\nApply this analysis tool before deciding:\n" + instruction
        answer = llm.chat(system, "Report:\n\n" + item["text"], max_tokens=700)
        m = re.findall(r"VERDICT:\s*(REAL|INVALID)", answer.upper())
        return "real" if m and m[-1] == "REAL" else ("slop" if m else "unparsed")

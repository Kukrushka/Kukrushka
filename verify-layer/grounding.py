"""Claim-grounding check for security reports (v0).

For each report, find the curl commit that was current when the report was
submitted, then test the concrete claims the report makes about the code:
- source files it names exist at that commit;
- functions/identifiers it names exist in the source at that commit;
- code lines it quotes appear in the source at that commit;
- GitHub permalinks (#Lnn) point to lines that exist.

Only the original report text (vulnerability_information) is used: that is all
a maintainer has at triage time. No LLM is involved, so the result is fully
reproducible.
"""
import json, os, re, subprocess, sys
from functools import lru_cache

ROOT = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.join(ROOT, "curl-src")

def git(*args):
    return subprocess.run(["git", "-C", REPO, *args], capture_output=True, text=True).stdout

@lru_cache(None)
def commit_at(date):
    return git("rev-list", "-1", f"--before={date}", "master").strip()

@lru_cache(None)
def files_at(commit):
    return set(git("ls-tree", "-r", "--name-only", commit).split("\n"))

@lru_cache(None)
def source_at(commit):
    """All C/C++ headers+sources concatenated, plus a set of identifiers."""
    names = [f for f in files_at(commit) if f.endswith((".c", ".h")) and not f.startswith("tests/data/")]
    blobs = {}
    # batch read
    p = subprocess.run(["git", "-C", REPO, "cat-file", "--batch"], input="".join(f"{commit}:{n}\n" for n in names).encode(),
                       capture_output=True)
    data = p.stdout
    i = 0
    for n in names:
        nl = data.index(b"\n", i)
        header = data[i:nl].decode()
        size = int(header.split()[2])
        blobs[n] = data[nl + 1: nl + 1 + size].decode("utf-8", "replace")
        i = nl + 1 + size + 1
    idents = set(re.findall(r"[A-Za-z_][A-Za-z0-9_]{2,}", "\n".join(blobs.values())))
    norm_lines = set()
    for t in blobs.values():
        for line in t.split("\n"):
            s = norm(line)
            if len(s) >= 12:
                norm_lines.add(s)
    return blobs, idents, norm_lines

def norm(s):
    return re.sub(r"\s+", "", s)

C_KEYWORDS = set("""if for while return sizeof switch case else do int char void long unsigned size_t const static struct
main printf malloc free strcpy strncpy memcpy strlen sprintf snprintf strcat strcmp exit include define""".split())

PATH_RE = re.compile(r"\b((?:lib|src|include|tests|packages|docs|projects|scripts)/[\w./-]+\.(?:c|h))\b")
BARE_FILE_RE = re.compile(r"(?<![\w/])([a-z][\w-]*\.(?:c|h))\b")
FUNC_RE = re.compile(r"\b([A-Za-z_][A-Za-z0-9_]{3,})\s*\(")
TICK_RE = re.compile(r"`([A-Za-z_][A-Za-z0-9_]{3,})(?:\(\))?`")
PERMALINK_RE = re.compile(r"github\.com/curl/curl/blob/([0-9a-f]{7,40}|master|main)/([\w./-]+)#L(\d+)")
CODEBLOCK_RE = re.compile(r"```[^\n]*\n(.*?)```", re.S)

def analyse(report):
    text = report.get("vulnerability_information") or ""
    date = report.get("submitted_at") or report.get("created_at")
    commit = commit_at(date)
    files = files_at(commit)
    basenames = {os.path.basename(f) for f in files}
    blobs, idents, lines = source_at(commit)

    paths = set(PATH_RE.findall(text))
    bare = set(BARE_FILE_RE.findall(text)) - {os.path.basename(p) for p in paths}
    path_ok = sum(p in files for p in paths) + sum(b in basenames for b in bare)
    path_n = len(paths) + len(bare)

    code = "\n".join(CODEBLOCK_RE.findall(text))
    prose = CODEBLOCK_RE.sub(" ", text)
    # identifiers the report attributes to curl: curl-style names anywhere, plus backticked/called names in prose
    cand = set(TICK_RE.findall(prose)) | set(FUNC_RE.findall(prose))
    cand |= {w for w in re.findall(r"\b((?:Curl|curl|CURL|curlx|Curl_\w+)\w*)\b", text) if len(w) > 5}
    cand = {c for c in cand if c not in C_KEYWORDS and not c.isupper() or c.startswith("CURL")}
    cand = {c for c in cand if c not in C_KEYWORDS}
    ident_ok = sum(c in idents for c in cand)

    # quoted code lines that look like C (not shell/PoC output)
    qlines = [l for l in code.split("\n") if len(norm(l)) >= 12 and re.search(r"[;{}()]", l)
              and not l.strip().startswith(("$", "#", "//", "curl ", "./", "gcc", "==", "    #"))]
    qline_ok = sum(norm(l) in lines for l in qlines)

    perm_ok = perm_n = 0
    for sha, path, ln in PERMALINK_RE.findall(text):
        perm_n += 1
        c = git("rev-parse", "--verify", "-q", sha + "^{commit}").strip() or commit
        content = git("show", f"{c}:{path}")
        if content and int(ln) <= content.count("\n") + 1:
            perm_ok += 1

    asan = bool(re.search(r"AddressSanitizer|==\d+==ERROR|SUMMARY: \w+Sanitizer|valgrind", text))
    return {
        "commit": commit[:10], "len": len(text),
        "path_n": path_n, "path_ok": path_ok,
        "ident_n": len(cand), "ident_ok": ident_ok,
        "missing_idents": sorted(c for c in cand if c not in idents)[:15],
        "qline_n": len(qlines), "qline_ok": qline_ok,
        "perm_n": perm_n, "perm_ok": perm_ok,
        "sanitizer_output": asan,
    }

def main():
    labels = json.load(open(os.path.join(ROOT, "data/labels.json")))
    out = []
    for i, x in enumerate(labels):
        r = json.load(open(os.path.join(ROOT, "data/reports", f"{x['id']}.json")))
        a = analyse(r)
        a.update(id=x["id"], label=x["label"], title=r.get("title"), submitted=(r.get("submitted_at") or "")[:10])
        out.append(a)
        print(i, x["label"], a["ident_n"], a["ident_ok"], a["qline_n"], a["qline_ok"], file=sys.stderr)
    json.dump(out, open(os.path.join(ROOT, "results/grounding.json"), "w"), indent=1)

if __name__ == "__main__":
    os.makedirs(os.path.join(ROOT, "results"), exist_ok=True)
    main()

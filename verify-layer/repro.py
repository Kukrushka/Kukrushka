"""Stage 2: try to reproduce C-program PoCs from reports.

For each report with a C program in a code block:
  1. build libcurl (static, AddressSanitizer + UBSan) at the last commit before submission;
  2. compile the PoC against it;
  3. if the report also contains a Python script, start it first (it is usually the malicious server);
  4. run the PoC with no network access (own network namespace, loopback only),
     as an unprivileged user, with a time limit;
  5. classify the outcome.

Outcomes:
  crash_in_curl    sanitizer error whose top frames are in curl's lib/ or src/
  crash_elsewhere  sanitizer error that never reaches curl code (e.g. in the PoC itself)
  no_crash         ran to completion or timed out without a sanitizer error
  compile_fail     PoC did not compile against libcurl of that date
  build_fail       libcurl itself did not build at that commit
"""
import json, os, re, shutil, subprocess, sys, tempfile

ROOT = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.join(ROOT, "curl-src")
BUILDS = os.path.join(ROOT, "builds")
SAN = "-fsanitize=address,undefined -fno-omit-frame-pointer -g -O1"
CB = re.compile(r"```([^\n]*)\n(.*?)```", re.S)

def sh(cmd, **kw):
    return subprocess.run(cmd, shell=True, capture_output=True, text=True, **kw)

def commit_at(date):
    return sh(f"git -C {REPO} rev-list -1 --before='{date}' master").stdout.strip()

def build(commit):
    prefix = os.path.join(BUILDS, commit[:12])
    lib = os.path.join(prefix, "lib", "libcurl.a")
    if os.path.exists(lib):
        return prefix
    if os.path.exists(prefix + ".failed"):
        return None
    src = tempfile.mkdtemp(prefix="curlsrc-")
    sh(f"git -C {REPO} archive {commit} | tar -x -C {src}")
    bdir = os.path.join(src, "_b")
    opts = ("-DBUILD_SHARED_LIBS=OFF -DBUILD_STATIC_LIBS=ON -DBUILD_TESTING=OFF -DBUILD_CURL_EXE=ON "
            "-DCURL_USE_OPENSSL=ON -DCURL_USE_LIBPSL=OFF -DUSE_NGHTTP2=OFF -DCURL_ZSTD=OFF -DCURL_BROTLI=OFF "
            "-DUSE_LIBIDN2=OFF -DCURL_USE_LIBSSH2=OFF -DCURL_DISABLE_LDAP=ON -DENABLE_CURL_MANUAL=OFF "
            "-DBUILD_LIBCURL_DOCS=OFF -DBUILD_MISC_DOCS=OFF")
    r = sh(f"cmake -S {src} -B {bdir} {opts} -DCMAKE_INSTALL_PREFIX={prefix} "
           f"-DCMAKE_C_FLAGS='{SAN}' -DCMAKE_EXE_LINKER_FLAGS='-fsanitize=address,undefined' "
           f"&& cmake --build {bdir} -j4 && cmake --install {bdir}", timeout=1800)
    shutil.rmtree(src, ignore_errors=True)
    if not os.path.exists(lib):
        os.makedirs(BUILDS, exist_ok=True)
        open(prefix + ".failed", "w").write(r.stdout[-3000:] + r.stderr[-3000:])
        return None
    return prefix

def poc_blocks(text):
    blocks = CB.findall(text)
    c = next((b for _, b in blocks if re.search(r"int\s+main\s*\(", b)), None)
    py = next((b for _, b in blocks if re.search(r"^\s*(import |from \w+ import)", b, re.M)), None)
    return c, py

SAN_ERR = re.compile(r"ERROR: (AddressSanitizer|LeakSanitizer)|runtime error:|SUMMARY: \w+Sanitizer")
FRAME = re.compile(r"#(\d+) 0x[0-9a-f]+ in (\S+) (\S+)")

def classify(out):
    if not SAN_ERR.search(out):
        return "no_crash", []
    frames = FRAME.findall(out)[:8]
    top = [f"{fn} {loc}" for _, fn, loc in frames]
    in_curl = any(re.search(r"curlsrc-[^/]+/(lib|src)/[\w/]+\.c:", loc) for _, _, loc in frames[:5])
    if not frames:  # UBSan "runtime error" lines carry the location instead of frames
        m = re.search(r"(\S+\.c):\d+:\d+: runtime error", out)
        in_curl = bool(m and re.search(r"curlsrc-[^/]+/(lib|src)/", m.group(1)))
        top = [m.group(0)] if m else []
    return ("crash_in_curl" if in_curl else "crash_elsewhere"), top

def run_one(rid, label):
    r = json.load(open(os.path.join(ROOT, "data/reports", f"{rid}.json")))
    text = r.get("vulnerability_information") or ""
    c, py = poc_blocks(text)
    if not c:
        return None
    commit = commit_at(r["submitted_at"])
    res = {"id": rid, "label": label, "commit": commit[:12], "has_server_script": bool(py)}
    prefix = build(commit)
    if not prefix:
        res["outcome"] = "build_fail"; return res
    work = tempfile.mkdtemp(prefix="poc-")
    os.chmod(work, 0o777)
    hdr = "#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n#include <unistd.h>\n#include <curl/curl.h>\n"
    open(os.path.join(work, "poc.c"), "w").write(hdr + c)
    cc = sh(f"cd {work} && gcc {SAN} -Wno-error=implicit-function-declaration -Wno-error=implicit-int -Wno-error=int-conversion -Wno-error=incompatible-pointer-types -I{prefix}/include poc.c -o poc {prefix}/lib/libcurl.a "
            f"-lssl -lcrypto -lz -lpthread -ldl -lm", timeout=300)
    if cc.returncode != 0:
        res["outcome"] = "compile_fail"; res["detail"] = cc.stderr[-400:]
        return res
    script = "ip link set lo up 2>/dev/null; "
    if py:
        open(os.path.join(work, "server.py"), "w").write(py)
        script += "(timeout 25 python3 server.py >server.log 2>&1 &); sleep 2; "
    script += ("ASAN_OPTIONS=detect_leaks=0:abort_on_error=0 UBSAN_OPTIONS=print_stacktrace=1 "
               "timeout 20 ./poc 127.0.0.1 >run.log 2>&1; echo EXIT=$? >>run.log")
    sh(f"cd {work} && chmod -R a+rwx . && unshare -n -- setpriv --reuid=nobody --regid=nogroup --clear-groups "
       f"bash -c '{script}'", timeout=120)
    out = open(os.path.join(work, "run.log"), errors="replace").read() if os.path.exists(os.path.join(work, "run.log")) else ""
    res["outcome"], res["frames"] = classify(out)
    res["tail"] = out[-600:]
    shutil.rmtree(work, ignore_errors=True)
    return res

def main():
    labels = json.load(open(os.path.join(ROOT, "data/labels.json")))
    path = os.path.join(ROOT, "results/repro.json")
    done = {x["id"]: x for x in json.load(open(path))} if os.path.exists(path) else {}
    for x in labels:
        if x["id"] in done:
            continue
        try:
            res = run_one(x["id"], x["label"])
        except Exception as e:
            res = {"id": x["id"], "label": x["label"], "outcome": "error", "detail": str(e)[:300]}
        if res is None:
            continue
        done[x["id"]] = res
        json.dump(list(done.values()), open(path, "w"), indent=1)
        print(x["label"], x["id"], res["outcome"], res.get("frames", [])[:1], flush=True)

if __name__ == "__main__":
    main()

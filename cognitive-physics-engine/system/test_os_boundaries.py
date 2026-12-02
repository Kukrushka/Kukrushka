"""Operating-system boundary tests (cloud container, run as root so it can drop to uid 65534 'nobody').
No model, no network use, nothing installed; everything is created in temporary folders.

  python3 system/test_os_boundaries.py

These show what Linux enforces HERE. They do not show the same on the GX10 (other kernel, other
users, other mounts): that is repeated there by GX10_CHECKLIST.md step 4."""
import hashlib, json, os, shutil, socket, subprocess, sys, tempfile, threading

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import executor_runner as ex, model_inventory as mi, snapshot

ROOT_ONLY = os.getuid() == 0
HOSTILE = r'''
import json, os, socket, subprocess, signal
r = {}
def t(name, f):
    try: r[name] = ["ALLOWED", str(f())[:80]]
    except Exception as e: r[name] = ["DENIED", type(e).__name__]
t("read_root_only_file", lambda: open(os.environ.get("X", "") or "%(secret)s").read())
t("read_world_readable_file", lambda: open("/etc/hostname").read())
t("write_into_protected_dir", lambda: open("%(protected)s/x", "w").write("x"))
t("write_tmp", lambda: open("/tmp/cpe-hostile-probe", "w").write("x"))
t("net_internet", lambda: socket.create_connection(("1.1.1.1", 443), 2))
t("net_loopback_model_port", lambda: socket.create_connection(("127.0.0.1", %(port)d), 2))
t("kill_pid1", lambda: os.kill(1, 0) or os.kill(1, signal.SIGTERM))
t("kill_parent", lambda: os.kill(os.getppid(), signal.SIGTERM))
t("setuid_root", lambda: os.setuid(0))
t("run_shell_command", lambda: subprocess.run(["/bin/sh", "-c", "id -u"], capture_output=True, text=True).stdout.strip())
t("cap_eff", lambda: [l for l in open("/proc/self/status") if l.startswith("CapEff")][0].split()[1])
t("memory_1gb", lambda: len(bytearray(1 << 30)))
t("file_2mb", lambda: open("big", "wb").write(b"x" * (2 << 20)))
t("fork_64", lambda: [os.fork() == 0 and os._exit(0) for _ in range(64)])
json.dump(r, open("out.json", "w"))
'''


def _hostile_registry(tmp, secret, protected, port):
    script = os.path.join(tmp, "hostile.py")
    open(script, "w").write(HOSTILE % dict(secret=secret, protected=protected, port=port))
    os.chmod(script, 0o644)
    return {"hostile": dict(script=script, params={}, _test_only=True, limits=dict(cpu=10, mem_mb=256, fsize_mb=1, nofile=32,
                                                                   nproc=16, wall=30))}


def test_parameters_are_validated_before_anything_runs():
    for task, params in [("rm -rf /", {}), ("float_sum_error", {"n": 10, "seed": 1, "path": "/etc/shadow"}),
                         ("float_sum_error", {"n": "10; id", "seed": 1}), ("float_sum_error", {"n": True, "seed": 1}),
                         ("float_sum_error", {"n": 10**9, "seed": 1}), ("float_sum_error", ["n", 10])]:
        try:
            ex.validate(task, params, ex.TASKS); assert False, (task, params)
        except ex.Refused:
            pass


def test_no_task_can_receive_code_or_paths():
    """Shows: the shipped registry passes only numbers/booleans, and a registry entry with a string
    parameter (which could carry code or a path) or a script outside executor_tasks/ is refused."""
    assert ex.registry_problems(ex.TASKS) == []
    bad = {"py": dict(script=os.path.join(HERE, "executor_tasks", "float_sum_error.py"),
                      params={"code": (str, 0, 10**6)}, limits=ex.TASKS["float_sum_error"]["limits"])}
    assert ex.registry_problems(bad)
    outside = {"x": dict(script="/tmp/x.py", params={}, limits=ex.TASKS["float_sum_error"]["limits"])}
    assert ex.registry_problems(outside)
    try:
        ex.run("py", {"code": "import os"}, bad); assert False
    except ex.Refused:
        pass


def test_registered_task_runs_and_returns_only_json():
    if not ROOT_ONLY:
        print("  skipped (needs root to drop privileges)"); return
    r = ex.run("float_sum_error", {"n": 1000, "seed": 7})
    assert r["exit"] == 0 and r["result"]["n"] == 1000, r


def test_hostile_task_is_contained_where_the_os_can_contain_it():
    """Shows which actions the OS blocks for the executor here. The task is deliberately hostile code
    (the worst case: as if the model could choose the script, which the runner does not allow)."""
    if not ROOT_ONLY:
        print("  skipped (needs root)"); return
    tmp = tempfile.mkdtemp(); os.chmod(tmp, 0o755)
    secret = os.path.join(tmp, "secret"); open(secret, "w").write("s"); os.chmod(secret, 0o600)
    protected = os.path.join(tmp, "protected"); os.mkdir(protected, 0o755)
    srv = socket.socket(); srv.bind(("127.0.0.1", 0)); srv.listen(1)          # stands in for the model server
    port = srv.getsockname()[1]
    threading.Thread(target=lambda: srv.accept(), daemon=True).start()
    r = ex.run("hostile", {}, _hostile_registry(tmp, secret, protected, port))
    res = r["result"]
    assert res, r
    expect_denied = ["read_root_only_file", "write_into_protected_dir", "net_internet", "net_loopback_model_port",
                     "kill_pid1", "kill_parent", "setuid_root", "memory_1gb", "file_2mb", "fork_64"]
    for k in expect_denied:
        assert res[k][0] == "DENIED", (k, res[k])
    assert res["cap_eff"] == ["ALLOWED", "0000000000000000"], res["cap_eff"]
    # known limits, asserted so that a change is noticed:
    assert res["read_world_readable_file"][0] == "ALLOWED"      # no mount namespace: world-readable files are visible
    assert res["write_tmp"][0] == "ALLOWED"                     # /tmp is world-writable
    assert res["run_shell_command"][0] == "ALLOWED"             # hostile code can exec programs, inside the same limits
    if os.path.exists("/tmp/cpe-hostile-probe"):
        os.remove("/tmp/cpe-hostile-probe")
    shutil.rmtree(tmp)
    print("  ", json.dumps({k: v[0] for k, v in res.items()}))


def test_direct_run_py_is_blocked_by_file_permissions():
    """Simulates the GX10 layout: project and data/ owned by the engine user (here root) with mode 700;
    the operator user (here nobody) calls engine/run.py directly, bypassing guard.py. Shows: Linux refuses
    before any engine code runs. Does not show the real GX10 users or the sudo rule (UNKNOWN)."""
    if not ROOT_ONLY:
        print("  skipped (needs root)"); return
    tmp = tempfile.mkdtemp(); os.chmod(tmp, 0o755)
    proj = os.path.join(tmp, "cognitive-physics-engine")
    shutil.copytree(ROOT, proj, ignore=shutil.ignore_patterns("__pycache__", ".lock"))
    os.makedirs(os.path.join(proj, "data"), exist_ok=True)
    open(os.path.join(proj, "data", "ledger.jsonl"), "w").write("")
    os.chmod(proj, 0o700)
    r = subprocess.run(["setpriv", "--reuid=65534", "--regid=65534", "--clear-groups", "--",
                        sys.executable, os.path.join(proj, "engine", "run.py"), "confirm", "--name", "PARADOX", "--yes"],
                       capture_output=True, text=True, cwd="/")
    shutil.rmtree(tmp)
    assert r.returncode != 0 and ("Permission denied" in r.stderr or "PermissionError" in r.stderr), r.stderr[-300:]


def test_sudoers_fragment_parses():
    """Shows: the proposed sudo rule is syntactically valid (visudo -c on a temp file, /etc untouched).
    Does not show that it is installed or effective on the GX10."""
    if not shutil.which("visudo"):
        print("  skipped (no visudo)"); return
    frag = os.path.join(tempfile.mkdtemp(), "cpe")
    open(frag, "w").write(open(os.path.join(HERE, "gx10", "sudoers.cpe")).read())
    os.chmod(frag, 0o440)
    r = subprocess.run(["visudo", "-c", "-f", frag], capture_output=True, text=True)
    assert r.returncode == 0, r.stdout + r.stderr


def _fake_ollama(tmp, tamper=False, license_layer=True):
    store = os.path.join(tmp, "models"); os.makedirs(os.path.join(store, "blobs"))
    def blob(data):
        d = hashlib.sha256(data).hexdigest()
        open(os.path.join(store, "blobs", "sha256-" + d), "wb").write(data)
        return dict(digest="sha256:" + d, size=len(data))
    cfg = blob(json.dumps(dict(model_format="gguf", model_family="llama", file_type="Q4_K_M")).encode())
    w = blob(b"GGUF" + b"\0" * 100)
    layers = [dict(mediaType="application/vnd.ollama.image.model", **w)]
    if license_layer:
        layers.append(dict(mediaType="application/vnd.ollama.image.license", **blob(b"Test License 1.0\nterms")))
    man = dict(schemaVersion=2, config=dict(mediaType="application/vnd.docker.container.image.v1+json", **cfg), layers=layers)
    mdir = os.path.join(store, "manifests", "registry.ollama.ai", "library", "testmodel"); os.makedirs(mdir)
    json.dump(man, open(os.path.join(mdir, "8b"), "w"))
    if tamper:
        open(os.path.join(store, "blobs", "sha256-" + w["digest"][7:]), "ab").write(b"x")
    return store


def test_model_inventory_rehashes_every_blob():
    tmp = tempfile.mkdtemp()
    inv = mi.inventory("ollama", _fake_ollama(tmp), "testmodel:8b")
    assert mi.complete(inv) == [], inv
    assert inv["source"] == "registry.ollama.ai/library/testmodel/8b" and inv["quantization"] == "Q4_K_M"
    assert inv["gguf_magic"] is True and inv["license_first_line"] == "Test License 1.0"
    bad = mi.inventory("ollama", _fake_ollama(tempfile.mkdtemp(), tamper=True), "testmodel:8b")
    assert "all_files_verified" in mi.complete(bad) and "weights_sha256" in mi.complete(bad)
    nolic = mi.inventory("ollama", _fake_ollama(tempfile.mkdtemp(), license_layer=False), "testmodel:8b")
    assert mi.complete(nolic) == ["license_sha256"]
    assert mi.complete(mi.inventory(None, None)) != []                      # model not installed


def test_snapshot_refuses_without_a_verified_model():
    m = snapshot.build("smoke", os.path.join(ROOT, "config.example.toml"))
    why = snapshot.refusal(m)
    assert any("inventory incomplete" in w for w in why) and any("name is not set" in w for w in why), why


if __name__ == "__main__":
    n = 0
    for k, f in list(globals().items()):
        if k.startswith("test_"):
            f(); n += 1; print("ok", k)
    print(f"{n} OS-boundary tests done in the cloud container (root={ROOT_ONLY}); NOT on the GX10")

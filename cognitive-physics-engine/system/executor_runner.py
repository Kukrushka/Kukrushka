"""Run one registered executor task with operating-system limits. The model never calls this directly and
never supplies code, a command or a path: it may only supply JSON parameters, which are validated against
the task's declared schema before anything starts.

Limits applied to the child process:
  - fixed script from the task registry; unknown task names are refused;
  - parameters: only declared keys, declared types and ranges; strings never become paths or commands;
  - fresh work folder (mode 700) holding only params.json; cwd = that folder; environment cleared;
  - runs as an unprivileged user (setpriv, when started as root; on the GX10: sudo -u cpe-exec), no new
    privileges, all capabilities dropped;
  - own network namespace (unshare --map-current-user -n; same uid inside, no capabilities): no interface is up, not even loopback, so neither the internet
    nor the local model server is reachable;
  - prlimit: CPU seconds, address space, file size, open files, processes; wall-clock timeout;
  - output: only work/out.json, size-capped, parsed as JSON.

NOT limited here (no mount namespace without bubblewrap or similar, which is not installed): the child can
READ any file that is world-readable and WRITE to world-writable folders such as /tmp. The project, data/
and model folders must therefore not be world-readable on the GX10 (SYSTEM_PLAN.md section 7). Until a
mount sandbox is verified on the GX10, executors that run model-written code stay disallowed.
"""
import json, os, shutil, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
TASKS = {
    # name: script, params schema {key: (type, min, max)}, limits
    "float_sum_error": dict(script=os.path.join(HERE, "executor_tasks", "float_sum_error.py"),
                            params={"n": (int, 1, 10_000_000), "seed": (int, 0, 2**31 - 1)},
                            limits=dict(cpu=20, mem_mb=512, fsize_mb=1, nofile=32, nproc=16, wall=30)),
}
MAX_OUT = 64 * 1024


class Refused(Exception):
    pass


# Model-written code is not allowed: a registered task may take only numbers and booleans, so no
# parameter can carry code, a command, a path or a file name. Changing this needs a verified file-system
# sandbox on the GX10 first (SYSTEM_PLAN.md section 7) and a separate decision.
ALLOWED_PARAM_TYPES = (int, float, bool)


def registry_problems(registry):
    out = []
    for name, spec in registry.items():
        for k, (typ, *_rest) in spec["params"].items():
            if typ not in ALLOWED_PARAM_TYPES:
                out.append(f"{name}.{k}: type {typ.__name__} not allowed (only numbers/booleans)")
        if not os.path.realpath(spec["script"]).startswith(os.path.join(HERE, "executor_tasks") + os.sep) \
                and not spec.get("_test_only"):
            out.append(f"{name}: script outside executor_tasks/")
    return out


def validate(task, params, registry):
    if task not in registry:
        raise Refused(f"unknown task {task!r}")
    schema = registry[task]["params"]
    if not isinstance(params, dict):
        raise Refused("params must be a JSON object")
    extra = set(params) - set(schema)
    if extra:
        raise Refused(f"undeclared parameters {sorted(extra)}")
    for k, (typ, lo, hi) in schema.items():
        if k not in params:
            raise Refused(f"missing parameter {k}")
        v = params[k]
        if type(v) is not typ:                                   # bool is not int, str is not path
            raise Refused(f"{k} must be {typ.__name__}")
        if not lo <= v <= hi:
            raise Refused(f"{k}={v} outside [{lo}, {hi}]")


def run(task, params, registry=TASKS, uid=65534, gid=65534):
    bad = registry_problems(registry)
    if bad:
        raise Refused("task registry not allowed: " + "; ".join(bad))
    validate(task, params, registry)
    spec = registry[task]
    lim = spec["limits"]
    work = tempfile.mkdtemp(prefix="cpe-exec-")
    os.chmod(work, 0o700)
    with open(os.path.join(work, "params.json"), "w") as f:
        json.dump(params, f)
    shutil.copy(spec["script"], os.path.join(work, "task.py"))
    drop = []
    if os.getuid() == 0:
        os.chown(work, uid, gid)
        for p in os.listdir(work):
            os.chown(os.path.join(work, p), uid, gid)
        drop = ["setpriv", f"--reuid={uid}", f"--regid={gid}", "--clear-groups", "--no-new-privs",
                "--inh-caps=-all", "--bounding-set=-all", "--"]
    cmd = drop + ["unshare", "--map-current-user", "-n", "--",
                  "prlimit", f"--cpu={lim['cpu']}", f"--as={lim['mem_mb'] << 20}", f"--fsize={lim['fsize_mb'] << 20}",
                  f"--nofile={lim['nofile']}", f"--nproc={lim['nproc']}", "--",
                  sys.executable, "-I", "-S", "task.py"]
    env = {"PATH": "/usr/bin:/bin", "LANG": "C.UTF-8"}
    try:
        r = subprocess.run(cmd, cwd=work, env=env, capture_output=True, text=True, timeout=lim["wall"])
        rc, err = r.returncode, r.stderr[-2000:]
    except subprocess.TimeoutExpired:
        rc, err = "TIMEOUT", ""
    out_path = os.path.join(work, "out.json")
    result = None
    if os.path.exists(out_path) and os.path.getsize(out_path) <= MAX_OUT:
        try:
            result = json.load(open(out_path))
        except json.JSONDecodeError:
            result = None
    shutil.rmtree(work, ignore_errors=True)
    return dict(task=task, exit=rc, result=result, stderr=err)


if __name__ == "__main__":
    print(json.dumps(run(sys.argv[1], json.loads(sys.argv[2])), indent=1))

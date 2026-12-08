#!/usr/bin/env python3
"""Лаборатория Project Hole: одна точка входа для всего, что мы делаем.

  python3 lab/lab.py status                 сводка: что проверено, что ждёт, когда срок
  python3 lab/lab.py audit                  пересчитать все печати и сверить с git и опубликованными хешами
  python3 lab/lab.py due [ГГГГ-ММ-ДД]       какие проверки пора запускать
  python3 lab/lab.py run <id>               запустить проверку из реестра (старый кэш сохраняется рядом)
  python3 lab/lab.py check2029 <id>         итог прогнозов на 2027–2028 (ring_2027, next_medicine)
  python3 lab/lab.py lean <репо> <задание.json> [--work DIR]
                                            независимая проверка Lean-доказательства (как Comparator, без песочницы)
  python3 lab/lab.py seal <файл.json>       напечатать печать файла (sha256 канонического JSON)

Принципы: правила и списки запечатаны (sha256 + коммит) до того, как виден исход; проверка — по заранее
записанной команде; всё, что придумано после исхода, помечается как разведка.
"""
import datetime, glob, json, os, re, shutil, subprocess, sys
HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))  # project-hole/
sys.path.insert(0, HERE)
from hole import API, get, jload, jsave, sha, span, hyper_p

LEDGER = os.path.join(HERE, "lab", "ledger.json")
R = os.path.join(HERE, "results")


def ledger(): return jload(LEDGER)["записи"]
def entry(i):
    for e in ledger():
        if e["id"] == i: return e
    sys.exit(f"нет записи {i} в реестре")
def git(*a): return subprocess.run(["git", "-C", HERE, *a], capture_output=True, text=True).stdout.strip()


# ---------- реестр ----------
def status():
    today = datetime.date.today().isoformat()
    for e in ledger():
        s = e["статус"]; d = e.get("срок", "")
        mark = "✓" if s == "проверено" else ("⏰ ПОРА" if d and d <= today else "…")
        print(f"{mark:7} {e['id']:20} {s:10} {d:11} {e.get('итог', e.get('зачем', ''))[:80]}")


def published():
    txt = []
    for p in glob.glob(os.path.join(R, "*.md")) + [os.path.join(HERE, "README.md")] + glob.glob(os.path.join(HERE, "microchim", "*")):
        try: txt.append(open(p, encoding="utf-8").read())
        except (UnicodeDecodeError, IsADirectoryError): pass
    t = "\n".join(txt) + "\n" + git("log", "--all", "--format=%B")
    return set(re.findall(r"[0-9a-f]{64}", t)) | set(re.findall(r"\b[0-9a-f]{8}\b", t))


def audit():
    pub = published(); out = ["# Аудит печатей (lab.py audit)\n", f"Дата: {datetime.date.today()}\n",
                              "| запись | файл | печать | опубликована | коммит фиксации | менялся после |", "|---|---|---|---|---|---|"]
    bad = 0
    for e in ledger():
        for f in e.get("файлы", []):
            p = os.path.join(HERE, f)
            if not os.path.exists(p): out.append(f"| {e['id']} | {f} | — | — | — | ФАЙЛА НЕТ |"); bad += 1; continue
            h = sha(jload(p)); log = git("log", "--format=%h %ad", "--date=short", "--", f).splitlines()
            first = log[-1] if log else "не в git"; changed = "да" if len(log) > 1 else ("нет" if log else "—")
            dirty = git("status", "--short", "--", f)
            if dirty: changed = "НЕ ЗАКОММИЧЕН"
            ok = "да" if (h in pub or h[:8] in pub) else "нет"
            if changed in ("да", "НЕ ЗАКОММИЧЕН"): bad += 1
            out.append(f"| {e['id']} | `{f}` | `{h[:12]}` | {ok} | {first} | {changed} |")
    out.append(f"\nПроблем (файл пропал, изменён после фиксации или не закоммичен): {bad}")
    print("\n".join(out)); open(os.path.join(R, "ledger_audit.md"), "w").write("\n".join(out) + "\n")


def due(day=None):
    day = day or datetime.date.today().isoformat()
    for e in ledger():
        if e["статус"] != "проверено" and e.get("срок", "9999") <= day:
            print(f"{e['id']}: срок {e['срок']} — {e['зачем']}\n  запуск: python3 lab/lab.py run {e['id']}")


def run(i):
    e = entry(i); stamp = datetime.date.today().isoformat()
    for c in e.get("кэш", []):
        p = os.path.join(HERE, c)
        if os.path.exists(p):
            keep = p.replace(".json", f".до_{stamp}.json"); shutil.move(p, keep); print(f"кэш сохранён: {keep}")
    for cmd in e.get("команды", []):
        print(f"$ {cmd}", flush=True)
        r = subprocess.run(cmd, shell=True, cwd=HERE)
        if r.returncode: sys.exit(f"команда упала ({r.returncode}): {cmd}")


# ---------- прогнозы на 2027–2028 ----------
def count(ids, y0=2027, y1=2028):
    f = ",".join(f"concepts.id:{z}" for z in ids)
    d = get(f"{API}/works?filter={f},publication_year:{y0}-{y1}&group_by=publication_year&per_page=200")
    return span({g["key"]: g["count"] for g in d["group_by"]}, y0, y1)


def check2029(i):
    from concurrent.futures import ThreadPoolExecutor
    if datetime.date.today() < datetime.date(2029, 1, 1): print("ВНИМАНИЕ: 2028 год ещё не закончился — итог предварительный.")
    if i == "ring_2027":
        f = jload(os.path.join(HERE, "data/iceberg/ring_2027.json")); thr = 3
        lst = [[r["a"], r["b"]] for r in f["список"]]; ctl = f["остальные_пустые"]
    elif i == "next_medicine":
        f = jload(os.path.join(HERE, "data/kdim/next_medicine_forecast.json"))
        g = jload(os.path.join(HERE, "data/kdim/next_medicine_control.json")); thr = 3
        assert g["к_прогнозу"] == sha(f), "контроль запечатан к другой версии прогноза"
        lst = [r["ids"] for r in f["список"]]; ctl = [r["ids"] for r in g["контроль"]]
    else: sys.exit("check2029 знает только ring_2027 и next_medicine")
    with ThreadPoolExecutor(8) as ex:
        a = list(ex.map(count, lst)); b = list(ex.map(count, ctl))
    k = sum(x >= thr for x in a); K = len(a); m = sum(x >= thr for x in b); N = K + len(b); M = k + m
    p = hyper_p(k, K, M, N)
    s = (f"# Итог {i} (событие >= {thr} статей за 2027–2028)\n\nСписок: {k}/{K} = {k / K:.1%}; контроль: {m}/{len(b)} = {m / max(1, len(b)):.1%}; "
         f"во сколько раз чаще: {(k / K) / max(1e-9, M / N):.2f}; гипергеометрический p = {p:.3g}\n\n"
         f"Гипотеза подтверждена, если p < 0.01: {'ДА' if p < 0.01 else 'НЕТ'}\n")
    print(s); open(os.path.join(R, f"check2029_{i}.md"), "w").write(s)


# ---------- независимая проверка Lean ----------
FORBID = r"^\s*axiom\b|\bsorry\b|\badmit\b|implemented_by|@\[extern|native_decide|ofReduceBool|skipKernelTC|addDeclWithoutChecking|debug\.skip"


def lean_closure(root, start):
    seen, ext, st = set(), set(), list(start)
    while st:
        m = st.pop()
        if m in seen: continue
        seen.add(m); p = os.path.join(root, m.replace(".", "/") + ".lean")
        if not os.path.exists(p): ext.add(m.split(".")[0]); continue
        for line in open(p, encoding="utf-8"):
            mm = re.match(r"\s*(?:public\s+)?(?:meta\s+)?import\s+(?:all\s+)?(.+)", line)
            if mm:
                for x in mm.group(1).split():
                    if os.path.exists(os.path.join(root, x.replace(".", "/") + ".lean")): st.append(x)
                    else: ext.add(x.split(".")[0])
    own = sorted(m for m in seen if os.path.exists(os.path.join(root, m.replace(".", "/") + ".lean")))
    return own, sorted(ext - {""})


COMPARE = r'''
section LabTools
open Lean Meta Elab Command

/-- `LabCheck.X` → `X`: имена задания, переложенные в пространство LabCheck, возвращаются к именам решения. -/
def labName (k : Name) : Name := if (`LabCheck).isPrefixOf k then k.replacePrefix `LabCheck .anonymous else k

partial def labRen (e : Expr) : Expr := e.replace fun
  | .const k ls => some (.const (labName k) ls)
  | .proj s i b => some (.proj (labName s) i (labRen b))
  | _ => none

def labSame (a b : Expr) : MetaM Bool := do
  if a == b then return true else isDefEq a b

elab "#lab_compare " a:ident b:ident : command => liftTermElabM do
  let ca ← getConstInfo a.getId
  let cb ← getConstInfo b.getId
  unless ca.levelParams.length == cb.levelParams.length do throwError "LAB_FAIL universes {a.getId}"
  let ta := (labRen ca.type).instantiateLevelParams ca.levelParams (cb.levelParams.map Level.param)
  if ← labSame ta cb.type then logInfo m!"LAB_OK {a.getId}" else throwError "LAB_FAIL type mismatch {a.getId}"

/-- Как Comparator: каждое объявление задания должно иметь в решении одноимённое с тем же типом,
а определения — с тем же значением (теоремы задания со `sorry` сравниваются только по типу). -/
elab "#lab_compare_all" : command => liftTermElabM do
  let env ← getEnv
  let mut ok : Nat := 0
  let mut bad : Array String := #[]
  for (n, ci) in env.constants.map₂.toList do
    unless (`LabCheck).isPrefixOf n do continue
    let m := n.replacePrefix `LabCheck .anonymous
    match env.find? m with
    | none => bad := bad.push s!"нет в решении: {m}"
    | some cj =>
      if ci.levelParams.length != cj.levelParams.length then
        bad := bad.push s!"универсумы: {m}"
      else
        let inst := fun (e : Expr) => (labRen e).instantiateLevelParams ci.levelParams (cj.levelParams.map Level.param)
        let tyOk ← try labSame (inst ci.type) cj.type catch _ => pure false
        let valOk ← try (match ci, cj with
          | .defnInfo d, .defnInfo d' => labSame (inst d.value) d'.value
          | .defnInfo _, _ => pure false
          | _, _ => pure true) catch _ => pure false
        if tyOk && valOk then ok := ok + 1 else bad := bad.push s!"{if tyOk then "значение" else "тип"} не совпал: {m}"
  logInfo m!"LAB_ALL ok={ok} bad={bad.size}"
  for b in bad do logInfo m!"LAB_BAD {b}"
end LabTools
'''


def open_scopes(body):
    # незакрытые namespace/section задания (например, `noncomputable section` до конца файла)
    st = []
    for l in re.sub(r"/-.*?-/", "", body, flags=re.S).splitlines():
        s = re.sub(r"--.*", "", l).strip()
        mn = re.match(r"namespace\s+(\S+)", s); ms = re.match(r"(?:noncomputable\s+)?(?:public\s+)?section\b\s*(\S*)", s)
        if mn: st.append(mn.group(1))
        elif ms: st.append(ms.group(1))
        elif re.match(r"end\b", s) and st: st.pop()
    return st



def lean(repo, cfgpath, work=None):
    leanroot = os.path.join(repo, "lean"); cfg = json.load(open(os.path.join(leanroot, cfgpath)))
    commit = subprocess.run(["git", "-C", repo, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
    name = os.path.splitext(os.path.basename(cfgpath))[0]; work = work or os.path.expanduser(f"~/lab-lean/{name}")
    os.makedirs(work, exist_ok=True); rep = [f"# Lean-проверка: {name}\n", f"Репозиторий: {repo} @ `{commit}`; задание `{cfgpath}`\n"]
    own, ext = lean_closure(leanroot, [cfg["solution_module"], cfg["challenge_module"]])
    rep.append(f"Замыкание импортов: {len(own)} файлов; внешние пакеты: {', '.join(ext)}")
    core = {"Mathlib", "Lean", "Init", "Std", "Batteries", "Lake"}
    reqs = re.findall(r'require\s+«?([\w\-]+)»?\s+from\s+git\s*\n?\s*"([^"]+)"\s*@\s*"([0-9a-f]+)"(?:\s*/\s*"([^"]+)")?', open(os.path.join(leanroot, "lakefile.lean")).read())
    norm = lambda x: re.sub(r'[^a-z0-9]', '', x.lower())  # пакет `lemmata` импортируется как `Lemmata`; `fixed-point-theorems` как `FixedPointTheorems`
    need = {norm(x) for x in set(ext) - core}
    extra = [(n, u, r, sub) for n, u, r, sub in reqs if norm(n) in need]
    if set(ext) - core: rep.append(f"Нужны пакеты кроме Mathlib: {', '.join(sorted(set(ext) - core))}; подключаю напрямую: {', '.join(e[0] for e in extra) or 'нет'} (остальные — транзитивно)")
    for m in own:
        f = m.replace(".", "/") + ".lean"; os.makedirs(os.path.join(work, os.path.dirname(f)), exist_ok=True)
        shutil.copy(os.path.join(leanroot, f), os.path.join(work, f))
    shutil.copy(os.path.join(leanroot, "lean-toolchain"), work)
    man = json.load(open(os.path.join(leanroot, "lake-manifest.json")))
    rev = next(p["rev"] for p in man["packages"] if p["name"] == "mathlib")
    libs = sorted({m.split(".")[0] for m in own})
    lf = ["import Lake", "open Lake DSL", "", "package LabCheck where", "  leanOptions := #[⟨`autoImplicit, false⟩]", "",
          *(f'require «{n}» from git\n  "{u}" @ "{r}"' + (f' / "{sub}"' if sub else '') for n, u, r, sub in extra),
          f'require mathlib from git\n  "https://github.com/leanprover-community/mathlib4.git" @ "{rev}"', ""]
    lf += [f"lean_lib {l} where globs := #[`{l}.+]" for l in libs] + ["lean_lib LabCheck where globs := #[`LabCheck.+]"]
    open(os.path.join(work, "lakefile.lean"), "w").write("\n".join(lf) + "\n")
    # статический поиск опасного (файл задания с sorry исключён)
    hits = []
    for m in own:
        if m == cfg["challenge_module"]: continue
        for n, line in enumerate(open(os.path.join(work, m.replace(".", "/") + ".lean"), encoding="utf-8"), 1):
            if re.search(FORBID, line) and not line.strip().startswith("--"): hits.append(f"{m}:{n}: {line.strip()[:100]}")
    rep.append(f"Опасные конструкции (axiom/sorry/native_decide/…): {len(hits)}" + "".join(f"\n  - {h}" for h in hits[:20]))
    # контрольный файл: задание целиком в пространстве LabCheck + сравнение типов с решением
    ch = open(os.path.join(work, cfg["challenge_module"].replace(".", "/") + ".lean"), encoding="utf-8").read()
    imps = [l for l in ch.splitlines() if re.match(r"\s*(public\s+)?import\s", l)]
    body = "\n".join(l for l in ch.splitlines() if not re.match(r"\s*(public\s+)?import\s", l) and l.strip() != "module")
    chk = "\n".join([*(re.sub(r"^\s*public\s+", "", l) for l in imps), f"import {cfg['solution_module']}", COMPARE,
                     "namespace LabCheck", body, *(f"end {x}".rstrip() for x in reversed(open_scopes(body))), "end LabCheck", "#lab_compare_all", ""])
    for t in cfg["theorem_names"]: chk += f"#lab_compare LabCheck.{t} {t}\n#print axioms {t}\n"
    os.makedirs(os.path.join(work, "LabCheck"), exist_ok=True); open(os.path.join(work, "LabCheck", "Check.lean"), "w").write(chk)
    env = dict(os.environ); tc = open(os.path.join(work, "lean-toolchain")).read().strip()
    try: subprocess.run(["sysctl", "-w", "vm.max_map_count=1048576"], capture_output=True)
    except FileNotFoundError: pass
    sh = lambda c: subprocess.run(c, shell=True, cwd=work, env=env, capture_output=True, text=True)
    print("lake update (кэш Mathlib)…", flush=True); u = sh("lake update")
    if u.returncode: rep.append("lake update упал:\n" + u.stderr[-2000:]); return finish(rep, name)
    # версии пакетов должны совпасть с манифестом автора
    ours = {p["name"].strip("«»"): p["rev"] for p in json.load(open(os.path.join(work, "lake-manifest.json")))["packages"]}
    theirs = {p["name"].strip("«»"): p["rev"] for p in man["packages"]}
    diff = [f"{k}: у нас {v[:10]}, у автора {theirs[k][:10]}" for k, v in ours.items() if k in theirs and theirs[k] != v]
    rep.append(f"Версии пакетов совпадают с манифестом автора: {'да' if not diff else 'НЕТ'}" + "".join(f"\n  - {d}" for d in diff))
    for n, *_ in extra:  # патчи совместимости автора
        pf = os.path.join(leanroot, "patches", f"{n}-lean4341.patch")
        if os.path.exists(pf):
            r = subprocess.run(["git", "-C", os.path.join(work, ".lake", "packages", n), "apply", pf], capture_output=True, text=True)
            rep.append(f"Патч {os.path.basename(pf)}: {'применён' if r.returncode == 0 else 'НЕ применён: ' + r.stderr[:200]}")
    print(f"сборка {len(own)} файлов…", flush=True)
    b = sh(f"taskset -c 0-1 lake build {cfg['solution_module']} {cfg['challenge_module']}")
    errs = [l for l in (b.stdout + b.stderr).splitlines() if l.startswith("error")]
    rep.append(f"Сборка решения: {'УСПЕХ' if b.returncode == 0 else 'ОШИБКА'}" + "".join(f"\n  - {e}" for e in errs[:15]))
    if b.returncode: return finish(rep, name)
    c = sh("taskset -c 0-1 lake build LabCheck.Check"); txt = c.stdout + c.stderr
    for t in cfg["theorem_names"]:
        okt = f"LAB_OK LabCheck.{t}" in txt
        ax = re.search(rf"'{re.escape(t)}' depends on axioms: \[(.*?)\]", txt)
        axs = [a.strip() for a in ax.group(1).split(",")] if ax else None
        extra = sorted(set(axs or []) - set(cfg["permitted_axioms"])) if axs is not None else ["?"]
        rep.append(f"Теорема `{t}`: формулировка задания {'СОВПАДАЕТ (defeq)' if okt else 'НЕ СОВПАЛА'}; аксиомы {axs}; лишние: {extra or 'нет'}")
    al = re.search(r"LAB_ALL ok=(\d+) bad=(\d+)", txt); bads = re.findall(r"LAB_BAD (.*)", txt)
    rep.append(f"Все объявления задания против решения (как Comparator): " + (f"совпало {al.group(1)}, расхождений {al.group(2)}" if al else "не выполнено")
               + "".join(f"\n  - {b}" for b in bads[:30]))
    if c.returncode: rep.append("Контрольный файл упал:\n" + "\n".join(l for l in txt.splitlines() if "error" in l)[:2000])
    # повторная проверка ядром каждого модуля
    lp = sh("lake env printenv LEAN_PATH").stdout.strip(); bindir = os.path.expanduser(f"~/.elan/toolchains/{tc.replace('/', '--').replace(':', '---')}/bin")
    env2 = dict(env, LEAN_PATH=lp); env2["PATH"] = bindir + ":" + env2.get("PATH", "")
    lc = os.path.join(bindir, "leanchecker")
    if not os.path.exists(lc): lc = shutil.which("leanchecker", path=env2["PATH"]) or "leanchecker"
    print(f"leanchecker по {len(own)} модулям…", flush=True)
    from concurrent.futures import ThreadPoolExecutor
    def chk1(m): return m, subprocess.run([lc, m], cwd=work, env=env2, capture_output=True, text=True).returncode
    with ThreadPoolExecutor(os.cpu_count() or 4) as ex: res = list(ex.map(chk1, own))
    bad = [m for m, rc in res if rc]
    rep.append(f"Повторная проверка ядром (leanchecker): {len(own) - len(bad)}/{len(own)} модулей OK" + "".join(f"\n  - FAIL {m}" for m in bad[:15]))
    rep.append("\nНе покрыто: песочница Comparator (landrun), доверие к кэшу Mathlib, соответствие формулировки смыслу задачи.")
    return finish(rep, name)


def finish(rep, name):
    s = "\n".join(rep) + "\n"; print(s); open(os.path.join(R, f"lean_{name}.md"), "w").write(s)


if __name__ == "__main__":
    a = sys.argv[1:] or ["status"]
    if a[0] == "lean":
        w = a[a.index("--work") + 1] if "--work" in a else None; lean(a[1], a[2], w)
    elif a[0] == "seal": print(sha(jload(a[1])))
    else: {"status": status, "audit": audit, "due": due, "run": run, "check2029": check2029}[a[0]](*a[1:])

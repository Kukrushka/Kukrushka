#!/usr/bin/env bash
# Независимая проверка сокращённого Lean-доказательства гипотезы Римана (github.com/lsernau/grh-lean, grh-compact).
#   bash lean_check/grh_check.sh <папка-копия grh-compact>
# Шаги: сборка → задание целиком в LabCheck и сравнение всех объявлений (как Comparator) → аксиомы →
#       leanchecker по каждому модулю → независимые ядра из toolchain (nanoda, con-leche) на экспорте теорем.
set -u
W=${1:-$HOME/lab-lean/GRH}; HERE=$(cd "$(dirname "$0")/.." && pwd)
TC=$HOME/lean-tc/lean-4.35.0-linux/bin; export PATH=$TC:$HOME/.elan/bin:$PATH
LOG=$W/lab_grh.log; : > "$LOG"; say() { echo "$*" | tee -a "$LOG"; }
cd "$W" || exit 1
sysctl -w vm.max_map_count=1048576 >/dev/null 2>&1; ulimit -s unlimited 2>/dev/null
say "коммит: $(git -C /home/user/grh/grh-lean rev-parse HEAD 2>/dev/null)"
say "== 1. сборка ($(date))"
lake build > build.out 2>&1; rc=$?; grep -E "^error" build.out | head -20 | tee -a "$LOG"; say "сборка: код $rc ($(date))"
[ $rc -eq 0 ] || exit 1

say "== 2. сравнение с заданием"
grep -q 'name = "LabCheck"' lakefile.toml || printf '\n[[lean_lib]]\nname = "LabCheck"\nglobs = ["LabCheck.+"]\n' >> lakefile.toml
mkdir -p src/LabCheck
python3 - "$HERE" <<'EOF'
import importlib.util, sys, re
spec = importlib.util.spec_from_file_location("lab", sys.argv[1] + "/lab/lab.py"); lab = importlib.util.module_from_spec(spec); spec.loader.exec_module(lab)
ch = open("Challenge.lean", encoding="utf-8").read()
imps = [l for l in ch.splitlines() if re.match(r"\s*import\s", l)]
body = "\n".join(l for l in ch.splitlines() if not re.match(r"\s*import\s", l))
names = ["riemannHypothesis", "riemannZeta_eq_zero_re", "LFunction_ne_zero_of_half_lt_re", "LFunction_eq_zero_re", "LFunction_eq_zero_re_of_isPrimitive"]
out = "\n".join(imps + ["import Main", lab.COMPARE, "namespace LabCheck", body,
                        *(f"end {x}".rstrip() for x in reversed(lab.open_scopes(body))), "end LabCheck", "#lab_compare_all"])
out += "\n" + "".join(f"#lab_compare LabCheck.{t} {t}\n#print axioms {t}\n" for t in names)
open("src/LabCheck/Check.lean", "w", encoding="utf-8").write(out + "\n")
EOF
lake build LabCheck.Check > check.out 2>&1; say "контрольный файл: код $?"
grep -E "LAB_|depends on axioms|error" check.out | sed 's/^info: //' | tee -a "$LOG"

say "== 3. leanchecker по каждому модулю ($(date))"
export LEAN_PATH=$(lake env printenv LEAN_PATH)
find src -name "*.lean" ! -path "src/LabCheck/*" | sed 's|^src/||; s|\.lean$||; s|/|.|g' | sort > modules.txt
xargs -P 4 -I{} sh -c 'leanchecker {} >/dev/null 2>lc.err.{} && echo "OK {}" || echo "FAIL {}"' < modules.txt > leanchecker.out 2>&1
say "leanchecker: OK $(grep -c '^OK' leanchecker.out), FAIL $(grep -c '^FAIL' leanchecker.out) из $(wc -l < modules.txt) ($(date))"

say "== 4. независимые ядра"
leanexport Main > export.ndjson 2> export.err; say "экспорт Main: код $?, $(wc -l < export.ndjson) строк"
cat > nanoda.json <<EOF
{"export_file_path": "export.ndjson", "use_stdin": false, "permitted_axioms": ["propext", "Classical.choice", "Quot.sound", "Lean.trustCompiler"],
 "unpermitted_axiom_hard_error": false, "nat_extension": true, "string_extension": true, "print_success_message": true}
EOF
timeout 6h nanoda_bin nanoda.json > nanoda.out 2>&1; say "nanoda: код $? — $(tail -2 nanoda.out | tr '\n' ' ')"
timeout 6h con-leche --jobs=4 export.ndjson > conleche.out 2>&1; say "con-leche: код $? — $(tail -2 conleche.out | tr '\n' ' ')"
say "== готово ($(date))"

#!/bin/sh
# Воспроизведение проверки. Нужны elan, git и доступ к github.com и cache.mathlib.org.
set -e
M=${1:-$HOME/openai-math}   # клон https://github.com/openai/math на коммите 231fff3d84657fd4e36282e32c099d048bbe6b68
P=${2:-$HOME/poincare-check}
mkdir -p "$P/Check" "$P/ComparatorChallenges"
HERE=$(cd "$(dirname "$0")" && pwd)
while IFS= read -r m || [ -n "$m" ]; do
  [ -z "$m" ] && continue
  f=$(echo "$m" | tr . /).lean; mkdir -p "$P/$(dirname "$f")"; cp "$M/lean/$f" "$P/$f"
done < "$HERE/closure.txt"
cp "$M/lean/ComparatorChallenges/SmoothPoincare.lean" "$P/ComparatorChallenges/"
cp "$HERE/lakefile.lean" "$HERE/lean-toolchain" "$P/"; cp "$HERE/Poincare.lean" "$HERE/PoincareFull.lean" "$P/Check/"
cd "$P" && lake update && lake build OAI.Geometry.SmoothPoincare Check.Poincare Check.PoincareFull   # PoincareFull: нужен vm.max_map_count >= 262144

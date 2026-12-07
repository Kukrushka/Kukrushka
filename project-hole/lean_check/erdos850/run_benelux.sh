#!/usr/bin/env bash
# Search for Benelux pairs (both kinds) up to N, split over SHARDS parallel processes.
# usage: ./run_benelux.sh N SHARDS      e.g.  ./run_benelux.sh 1e16 16
set -euo pipefail
N=$(python3 -c "print(int(float('$1')))"); S=${2:-4}
cd "$(dirname "$0")"
cc -O2 -o benelux benelux.c -lm
mkdir -p out; start=$(date +%s)
for ((i=0; i<S; i++)); do ./benelux "$N" out/s$i "$i" "$S" > out/s$i.log 2>&1 & done; wait
files=(); for ((i=0; i<S; i++)); do files+=(out/s$i.census.txt); done
./benelux "$N" out/all merge "${files[@]}" > out/all.out 2>&1
echo "seconds $(( $(date +%s) - start ))" >> out/all.out
cat out/all.out; echo "pairs: out/all.pairs.txt"

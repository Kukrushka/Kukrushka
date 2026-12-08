# Rerunning the Erdős 850 / Benelux checks on your own machine (Mac or GX10)

Everything here runs offline after the first download. Mac (Apple Silicon or Intel) and
Linux aarch64 (GX10) work the same way. No API keys are needed.

## 0. Get the code

```bash
git clone https://github.com/kukrushka/kukrushka.git
cd kukrushka && git checkout claude/wonderful-knuth-whm4ax
cd project-hole/lean_check/erdos850
```

## 1. Lean proofs (kernel-checked bounds)

Install the Lean version manager once:

```bash
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh -s -- -y   # Mac: or `brew install elan-init`
source ~/.elan/env
```

Get Mathlib (pinned to the same commit we used; the cache download is a few GB):

```bash
lake exe cache get        # downloads prebuilt Mathlib; takes a few minutes
```

Build and check. Each line prints `depends on axioms: [propext, Classical.choice, Quot.sound]`
on success; anything with `sorryAx` or an `error:` line is a failure.

| What | Command | Time here (4 busy CPUs) |
|---|---|---|
| bound 2^20, brute force | `lake build Erdos850Bound` | ~10 min |
| bound 10^7, brute force | `lake build Erdos850Bound7` | ~2 h |
| smart library | `lake build Erdos850SmartLib` | ~20 min |
| bound 10^10, smart certificate | `lake build Smart10` | see results/erdos850_lean.md |
| bound 10^12, smart certificate | `lake build Smart12` (already generated and committed: `Smart12.lean` + `Smart12P/`, 42 modules; `-j` uses all cores) | ~1.5 h here; peak ~7 GB per module |

Independent replay (re-checks every declaration of the compiled file from scratch, without trusting
the elaborator):

```bash
lake env leanchecker Erdos850Bound7      # exit code 0 = passed
lake env leanchecker Erdos850SmartLib    # the library that Smart10 and Smart12 import
lake env leanchecker Smart10
# 10^12: one module at a time (each needs ~6.5 GB). Do NOT run `leanchecker Smart12P` or a bare
# prefix: leanchecker replays every module whose name starts with the given name, all at once.
for m in Smart12P.Defs $(seq -f 'Smart12P.Part%g' 0 39) Smart12; do
  lake env leanchecker $m > /dev/null; echo "$m exit $?"
done
```

`leanchecker` replays only the declarations of the named module; its imports are trusted, which is
why every module is named in turn (Mathlib itself is not replayed).

## 2. Benelux pair search (C, no Lean needed)

Needs only a C compiler (`xcode-select --install` on Mac; `gcc` on GX10) and python3.

```bash
./run_benelux.sh 1.4e12 8     # ~1 min on 8 cores; must print the 20 kind-1 + 22 kind-2 known pairs
./run_benelux.sh 1e14 16      # compare out/all.pairs.txt with results/benelux_1e14/pairs.txt
./run_benelux.sh 1e15 20      # our largest run (3 h on 3 cores here); compare with results/benelux_1e15/
./run_benelux.sh 1e16 20      # new territory for kind 2 (GX10: all 20 cores)
```

The second number is how many parallel processes to use (one per CPU core is right).
`out/all.pairs.txt` lists every pair found; lines `kind1 x=… y=…` and `kind2 x=… y=…`.
Any pair **not** of the forms below would be new:

- kind 1: x = 2^k − 2, y = 2^k(2^k − 2), plus the sporadic (75, 1215) and the others from OEIS A343101;
- kind 2: x = 2^k + 1, y = 2^k(2^k + 2), plus the sporadic (35, 4374).

Send me `out/all.out` and `out/all.pairs.txt` and I will compare them.

## Disk tip for big `lake build` runs (found 2026-12-08)
`.lake/build/ir/**/*.setup.json` are per-module inputs for the `lean` call (6–7 MB each, ~31 GB for a 7000-module closure) and carry no trace
of their own. Once a module's `.olean` exists they can be deleted without a rebuild:
`find .lake/build/ir -name '*.setup.json' -mmin +15 -delete` (only for modules already built; not while that module is compiling).

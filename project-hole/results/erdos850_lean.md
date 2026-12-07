# Erdős №850 (Erdős–Woods): bound checked by the Lean kernel

**Result (2026-12-07, checked).** There are no distinct x, y ≤ 2²⁰ = 1 048 576 such that x and y,
x+1 and y+1, x+2 and y+2 have the same prime factors. The statement uses the same predicate as
Formal Conjectures `Erdos850.erdos_850` (`Nat.primeFactors`). The proof is
`lean_check/erdos850/Erdos850Bound.lean`: only `decide +kernel` (the Lean kernel itself), no `native_decide`,
no `sorry`; axioms — the standard three.

## How this differs from what came before (checked 2026-12-07)

| Who | Bound | Kind |
|---|---|---|
| Hercher, JIS 28 (2025), arXiv:2506.01099 | pairs to 1.4·10¹², so triples too | GPU program, no certificate |
| erdosproblemaday.com, report on №850 (July 2026) | y ≤ 10⁹ | Python/NumPy program, not checked by the Lean kernel |
| **we** | x, y ≤ 2²⁰ | **checked by the Lean kernel** |

The bound is a million times smaller than the published ones. What is new is that **no program has to be trusted**:
we found no other Lean proof of a bound for №850.

## Proof structure

1. **Key lemma** (`key`, a general proof). If x < y is a solution and p ∣ y+i is prime, then p ∣ x+i, so p ∣ y−x.
   So every squarefree divisor of y+i divides y−x, and so does the lcm of such divisors for i = 0, 1, 2.
   For x ≥ 1 this gives lcm < y.
2. **The case x = 0** is handled separately: then y = 1, but rad(1) ≠ rad(2).
   *Lean found this hole in my first version of the proof: the inequality lcm ≤ y − x < y needs x ≥ 1.*
3. **Certificate for each y** (`okN`, `okY`, `checkRange`). For n = y+i the kernel computes:
   - g = gcd(n, M), where M is the product of the 173 primes ≤ 1031;
   - D = n / gcd(n, M²¹);
   - and checks that gcd(D, 1031!) = 1, D < 1031², and g·D ∣ n.
   From this it is proved (`rough_squarefree`, `okN_sound`) that g·D is squarefree.
   Then the kernel checks lcm(b₀, b₁, b₂) ≥ y for every y ≤ 2²⁰ (binary splitting, recursion depth 20).
4. **M is squarefree**: each listed p is shown prime inside the kernel via gcd(p, (p−1)!) = 1 (`prime_of_gcd_fact`),
   and no p divides the product of the rest (`sqf_of_list`).
   The soundness of the check does not depend on the list of primes being complete: a missing prime would only make the check fail.

## Run

- Compiles without errors; `#print axioms erdos_850_le_two_pow_20` → [propext, Classical.choice, Quot.sound].
- The first attempt, one `decide` over all 2²⁰ values, was **killed for lack of memory**.
  The final version checks 64 blocks of 2¹⁴ as separate theorems and glues them with the lemma `cr_glue`.
  Peak memory 2.2 GB.
- **Independent replay:** the `.olean` was rebuilt and re-checked from scratch with `leanchecker`.
  It took 24 minutes and exited with code 0. Earlier the same tool correctly failed, with code 1, when the `.olean` was missing,
  so a pass from it means something.
- The theorem's statement, as Lean prints it:
  `∀ (x y : ℕ), x ≠ y → x ≤ 2 ^ 20 → y ≤ 2 ^ 20 → ¬(x.primeFactors = y.primeFactors ∧
  (x + 1).primeFactors = (y + 1).primeFactors ∧ (x + 2).primeFactors = (y + 2).primeFactors)`.

## Self-checks

- **Negative controls in the same file.**
  - The stronger requirement lcm ≥ 4y is correctly rejected at y = 2.
  - The number 1033² is rejected.
  - The prime 1062977 > 1031² is rejected.
  - The formula gives rad(1215) = 15 and rad(1216) = 38.
  - *My own error:* the first candidate for this control (1062997 = 13·81769) was unsuitable. I noticed and replaced it before the run.
- **Independent Python check** (`lean_check/erdos850/crosscheck.py`, does not use the lemma):
  - direct search over triples of radicals, x, y ≤ 200 000: no solutions;
  - control — the same search for *pairs* reproduces exactly the known Benelux pairs from OEIS A343101:
    (2, 8), (6, 48), (14, 224), (30, 960), (62, 3968), (75, 1215), (126, 16128), (254, 65024);
  - the kernel formula equals rad(n) for all n ≤ 2²⁰+2;
  - rad(y(y+1)(y+2)) ≥ y for all y ≤ 2²⁰; the minimum ratio is 3 at y = 2 (agrees with the erdosproblemaday report).
- Test version with N = 256 (`Erdos850Test256.lean`): compiles, axioms [propext, Classical.choice, Quot.sound].

## How to reproduce

`cd <project with Mathlib> && lake env lean …/Erdos850Bound.lean` (Lean 4.34.1, Mathlib d13f23b).

## Limits and next step

- This is a finite bound, not a solution of the problem.
- Raising it is a matter of computation time: kernel time grows linearly, ~0.6 ms per y here.
  - Going past 2²⁰ needs a larger B (y+2 < B²): B = 3163 gives 10⁷, at ~2 hours of kernel time.
  - Going further needs a smarter certificate, enumerating only the "powerful" candidates instead of every y.

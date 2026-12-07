# Benelux pairs of both kinds: complete search to 10¹⁴ (2026-12-07)

**Result.** For every y ≤ 10¹⁴ we found all x < y with

- kind 1: rad(x) = rad(y) and rad(x+1) = rad(y+1)  (OEIS A343101 / A087914, Erdős №850 with two steps);
- kind 2: rad(x) = rad(y+1) and rad(x+1) = rad(y)  (OEIS A088966, k = y, m = x).

There are **no new pairs**. All 48 pairs found are the known ones:

| kind | pairs to 10¹⁴ | of which family | sporadic |
|---|---|---|---|
| 1 | 23 | x = 2ᵏ − 2, y = 2ᵏ(2ᵏ − 2), k = 2…23 | (75, 1215) |
| 2 | 25 | x = 2ᵏ + 1, y = 2ᵏ(2ᵏ + 2) = 4ᵏ + 2ᵏ⁺¹, k = 1…23 | (2, 3), (35, 4374) |

No pair extends to three steps (no solution of №850 to 10¹⁴; already known much further).

## What is new here

- **Kind 2 to 10¹⁴ is, as far as we found, the furthest search.**
  - Hercher (arXiv:2506.01099, 2025) searched to 1.4·10¹². OEIS A088966, read live on 2026-12-07, lists 22 terms, the last being 1099513724928 < 1.4·10¹², and carries the keyword "more".
  - research.muzz.in/erdos-woods (2026) went to 10¹⁶ for kind 1 only. It says its method "does not carry over directly" to kind 2.
- **So A088966 can be extended:** a(23) = 4398050705408, a(24) = 17592194433024, a(25) = 70368760954880. All three are of the family form 4ᵏ + 2ᵏ⁺¹ (k = 21, 22, 23). The list is complete below 10¹⁴: there is no second sporadic term after 4374.
  - This is a negative result. Marcus's question in A088966, "Are there other terms like 4374?", now has the answer "none below 10¹⁴".
  - The work is computation, not a proof, and it is not checked by Lean.
- **The reduction that makes kind 2 tractable.** P = rad(x) = rad(y+1) and Q = rad(x+1) = rad(y) are coprime. P divides x and y+1, and Q divides x+1 and y, so **PQ ∣ x + y + 1**, giving rad(y)·rad(y+1) ≤ 2y.
  - So the same census, the y with a small radical product, covers both kinds.
  - The smaller member is then forced. Either x is itself in the census with the swapped key, or x = (−y−1) mod PQ.
  - This is a three-line argument, so "does not carry over" is too strong. We have not seen it written down elsewhere, but it is elementary and may well be known.

## Method (`lean_check/erdos850/benelux.c`)

1. **Census** C = {y ≤ N : rad(y)·rad(y+1) ≤ 2y}. One of n = y, y+1 has rad(n)² ≤ 2n. A DFS enumerates every such n, built from a squarefree r and an r-supported cofactor. The neighbour's radical is computed with a bound: trial division, then a perfect-power reduction and a primality cut.
2. **Pairs.**
   - kind 1: x is in C with the same key (rad x, rad(x+1)), or x = y mod PQ.
   - kind 2: x is in C with the swapped key, or x = (−y−1) mod PQ.
   - Each candidate x is then checked exactly.
3. 10¹⁴: 3 processes, 52 min wall time on a loaded 4-CPU machine. Census 17 639 numbers; 9 255 with rad(y)rad(y+1) < y ("HP"); 48 pairs.

## Checks

- **Brute force:** the census and pairs equal an independent Python brute force at 3·10⁶ (378 census numbers, 22 pairs).
- **Published counts:**
  - HP counts match muzz.in at 2³⁰ (859) and at 1.4·10¹² (4 113).
  - The pairs at 1.4·10¹² match Hercher (20 of kind 1, 22 of kind 2) and A088966.
- **Sharding:** sharded and merged equals a single run at 2³⁰ and 10⁷.
- **Overlap:** the 10¹⁴ census restricted to y ≤ 1.4·10¹² is byte-identical to the separate 1.4·10¹² run (7 871 lines).
- **Spot check:** 45 random and largest census entries, re-factored by plain trial division in Python, all agree.
- **Families:** the formulas are algebraic identities, e.g. y + 1 = (2ᵏ + 1)², so they really are pairs.

## Files

`results/benelux_1e14/`:

| File | Contents | SHA-256 |
|---|---|---|
| `pairs.txt` | all 48 pairs | 910631ad… |
| `run.out` | run log | 737e88e1… |
| `census.txt.gz` | census lines `y rad(y) rad(y+1)` | 07c002e0… (gz) |

To rerun: `lean_check/erdos850/run_benelux.sh 1e14 <cores>` (see `lean_check/erdos850/RERUN.md`). 10¹⁶ is feasible on a 20-core machine in a few hours.

## Not done (needs your consent)

Submitting a(23)–a(25) and the bound 10¹⁴ to OEIS A088966. That is an outward action.

"""Independent check for the Lean bound on Erdős #850 (does not use the Lean code).
1) direct search: x != y <= N0 with rad equal at offsets 0,1,2 (grouping by radical triples);
2) the kernel's formula bval(n) = gcd(n, M) * (n / gcd(n, M^21)) equals rad(n) and passes okN for all n <= LIM+2;
3) rad(y(y+1)(y+2)) >= y for all 1 <= y <= LIM (what the kernel must confirm).
"""
import math, sys
from collections import defaultdict
LIM = 2**20; N0 = 200000; B = 1031
rad = list(range(LIM + 3))
for p in range(2, LIM + 3):
    if rad[p] == p and all(p % q for q in range(2, int(p**.5) + 1)):
        pe = p * p
        while pe <= LIM + 2:
            for m in range(pe, LIM + 3, pe): rad[m] //= p
            pe *= p
# trial-division spot check of the sieve
def rad_td(n):
    r, d = 1, 2
    while d * d <= n:
        if n % d == 0:
            r *= d
            while n % d == 0: n //= d
        d += 1
    return r * (n if n > 1 else 1)
assert all(rad[n] == rad_td(n) for n in list(range(1, 5000)) + list(range(LIM - 5000, LIM + 3)))
# 1) direct search
g = defaultdict(list)
for x in range(1, N0 + 1): g[(rad[x], rad[x+1], rad[x+2])].append(x)
sols = [v for v in g.values() if len(v) > 1]
print("direct search x,y <=", N0, ": solutions", sols)
# sanity: the same search for PAIRS finds the known Benelux pairs (75,1215) and (2^k-2, 2^k(2^k-2))
g2 = defaultdict(list)
for x in range(1, N0 + 1): g2[(rad[x], rad[x+1])].append(x)
print("pair search (control): ", sorted(tuple(v) for v in g2.values() if len(v) > 1)[:8])
# 2) kernel formula
ps = [p for p in range(2, B + 1) if all(p % q for q in range(2, int(p**.5) + 1))]
M = math.prod(ps); MK = M**21; F = math.factorial(B)
bad = 0
for n in range(1, LIM + 3):
    A = math.gcd(n, MK); D = n // A; b = math.gcd(n, M) * D
    if not (math.gcd(D, F) == 1 and D < B * B and n % b == 0 and b == rad[n]): bad += 1
print("formula mismatches:", bad)
# 3) the inequality
worst = min((math.lcm(rad[y], rad[y+1], rad[y+2]) / y, y) for y in range(1, LIM + 1))
viol = [y for y in range(1, LIM + 1) if math.lcm(rad[y], rad[y+1], rad[y+2]) < y]
print("violations of rad(y(y+1)(y+2)) >= y up to", LIM, ":", viol[:5], " min ratio", worst)

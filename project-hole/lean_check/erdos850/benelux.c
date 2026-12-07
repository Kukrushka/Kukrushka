/*
 * Search for Benelux pairs of both kinds up to y <= N.
 *   kind 1:  rad(x) = rad(y),   rad(x+1) = rad(y+1),   x < y   (OEIS A343101, Erdős #850 for two steps)
 *   kind 2:  rad(x) = rad(y+1), rad(x+1) = rad(y),     x < y   (OEIS A088966: k = y, m = x)
 *
 * Reduction.  kind 1: rad(y)·rad(y+1) divides y − x, so rad(y)·rad(y+1) ≤ y − 1.
 *             kind 2: P = rad(x) = rad(y+1), Q = rad(x+1) = rad(y) are coprime, P | x + (y+1),
 *                     Q | (x+1) + y, so PQ | x + y + 1 and rad(y)·rad(y+1) ≤ x + y + 1 ≤ 2y.
 * So y lies in the census  C = { y ≤ N : rad(y)·rad(y+1) ≤ 2y }.  For y in C, one of n = y, y+1
 * has rad(n)² ≤ 2y ≤ 2n; we enumerate all n ≤ N+1 with rad(n)² ≤ 2n directly (squarefree r and
 * r-supported cofactors), and for each test the neighbour with a bounded radical.
 * The smaller member x: kind 1: if PQ ≤ x then x ∈ C with the same key (rad x, rad(x+1));
 * otherwise x = y mod PQ.  kind 2: if PQ ≤ 2x then x ∈ C with the swapped key; otherwise
 * x = (−y−1) mod PQ.
 *
 * Usage: benelux N out_prefix
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>

typedef unsigned long long u64;
typedef unsigned __int128 u128;

static uint32_t *P; static size_t NP;
static u64 N, LIM;   /* LIM = N + 1 */
static u64 RMAX;     /* r*r <= 2*LIM  =>  r <= RMAX */

static void sieve(u64 M) {
  uint8_t *c = calloc(M + 1, 1);
  size_t cap = 1 << 20; P = malloc(cap * 4); NP = 0;
  for (u64 i = 2; i <= M; i++) {
    if (c[i]) continue;
    if (NP == cap) { cap *= 2; P = realloc(P, cap * 4); }
    P[NP++] = (uint32_t)i;
    for (u64 j = i * i; j <= M; j += i) c[j] = 1;
  }
  free(c);
}

static u64 ipow_cap(u64 t, int k, u64 cap) { /* t^k, or cap+1 if > cap */
  u128 r = 1;
  for (int i = 0; i < k; i++) { r *= t; if (r > cap) return cap + 1; }
  return (u64)r;
}

static u64 iroot(u64 c, int k) { /* floor(c^(1/k)) */
  u64 t = (u64)pow((double)c, 1.0 / k);
  while (t > 0 && ipow_cap(t, k, c) > c) t--;
  while (ipow_cap(t + 1, k, c) <= c) t++;
  return t;
}

/* rad(m) if rad(m) <= R, else 0. */
static u64 radB(u64 m, u64 R) {
  if (m == 0) return 0;
  u64 s = 1;
  size_t i = 0;
  for (; i < NP; i++) {
    u64 p = P[i];
    if (m == 1) return s;
    if ((u128)p * p > m) {               /* m is prime */
      return ((u128)s * m <= R) ? s * m : 0;
    }
    if ((u128)p * p > R / s) break;      /* remaining primes of m are >= p, p^2 > R/s */
    if (m % p == 0) {
      s *= p; if (s > R) return 0;
      do m /= p; while (m % p == 0);
    }
  }
  if (i == NP && m > 1) { fprintf(stderr, "prime table too small for m\n"); exit(2); }
  if (m == 1) return s;
  /* all primes of m are >= p with p^2 > R/s; reduce perfect powers */
  int changed = 1;
  while (changed && m > 1) {
    changed = 0;
    for (int k = 2; k <= 63; k++) {
      if ((m >> k) == 0) break;           /* 2^k > m: no k-th power > 1 */
      u64 t = iroot(m, k);
      if (t > 1 && ipow_cap(t, k, m) == m) { m = t; changed = 1; break; }
    }
  }
  /* m not a perfect power; if s*m <= R then m < p^2 with primes >= p, so m is prime */
  return ((u128)s * m <= R) ? s * m : 0;
}

/* census entries */
typedef struct { u64 y, ry, ry1; } Ent;
static Ent *E; static size_t NE, CE;
static u64 nodes, cands;

static void add(u64 y, u64 ry, u64 ry1) {
  if (NE == CE) { CE = CE ? 2 * CE : 1 << 16; E = realloc(E, CE * sizeof(Ent)); }
  E[NE].y = y; E[NE].ry = ry; E[NE].ry1 = ry1; NE++;
}

static void process(u64 n, u64 r) {
  cands++;
  /* n = y */
  if (n >= 1 && n <= N) {
    u64 y = n, R = (2 * y) / r;
    u64 q = radB(y + 1, R);
    if (q) add(y, r, q);
  }
  /* n = y + 1 */
  if (n >= 2) {
    u64 y = n - 1, R = (2 * y) / r;
    if (R >= 1) { u64 q = radB(y, R); if (q) add(y, q, r); }
  }
}

static int SH = 0, NSH = 1; static u64 ctr = 0;
static void dfs(size_t i, u64 v, u64 r, int depth) {
  if (depth == 2) { u64 c = ctr++; if ((int)(c % NSH) != SH) return; }
  nodes++;
  if ((depth >= 2 || SH == 0) && (u128)r * r <= (u128)2 * v) process(v, r);
  for (size_t j = i; j < NP; j++) {
    u64 p = P[j];
    if ((u128)r * p > RMAX || (u128)v * p > LIM) break;
    u64 w = v * p, rp = r * p;
    while (1) {
      dfs(j + 1, w, rp, depth + 1);
      if ((u128)w * p > LIM) break;
      w *= p;
    }
  }
}

static int cmp_y(const void *a, const void *b) {
  u64 x = ((const Ent *)a)->y, y = ((const Ent *)b)->y; return x < y ? -1 : x > y;
}
static int cmp_key(const void *a, const void *b) {
  const Ent *p = a, *q = b;
  if (p->ry != q->ry) return p->ry < q->ry ? -1 : 1;
  if (p->ry1 != q->ry1) return p->ry1 < q->ry1 ? -1 : 1;
  return p->y < q->y ? -1 : p->y > q->y;
}
/* exact radical (bounded by limit) */
static u64 radExact(u64 m) { return radB(m, (u64)-1 / 2); }

typedef struct { u64 x, y; int kind; int three; } Pair;
static Pair *PR; static size_t NPR, CPR;
static void addpair(u64 x, u64 y, int kind) {
  for (size_t i = 0; i < NPR; i++) if (PR[i].x == x && PR[i].y == y && PR[i].kind == kind) return;
  if (NPR == CPR) { CPR = CPR ? 2 * CPR : 256; PR = realloc(PR, CPR * sizeof(Pair)); }
  PR[NPR].x = x; PR[NPR].y = y; PR[NPR].kind = kind;
  PR[NPR].three = (kind == 1) && radExact(x + 2) == radExact(y + 2);
  NPR++;
}

static Ent *findkey(Ent *S, size_t n, u64 a, u64 b, size_t *cnt) {
  size_t lo = 0, hi = n;
  while (lo < hi) { size_t mid = (lo + hi) / 2;
    if (S[mid].ry < a || (S[mid].ry == a && S[mid].ry1 < b)) lo = mid + 1; else hi = mid; }
  size_t k = lo; while (k < n && S[k].ry == a && S[k].ry1 == b) k++;
  *cnt = k - lo; return S + lo;
}

int main(int argc, char **argv) {
  if (argc < 3) { fprintf(stderr, "usage: %s N out_prefix [shard nshards | merge census...]\n", argv[0]); return 1; }
  int merge = (argc >= 4 && strcmp(argv[3], "merge") == 0);
  if (!merge && argc >= 5) { SH = atoi(argv[3]); NSH = atoi(argv[4]); }
  N = strtoull(argv[1], 0, 10); LIM = N + 1;
  RMAX = (u64)sqrtl((long double)2 * LIM); while ((u128)(RMAX + 1) * (RMAX + 1) <= (u128)2 * LIM) RMAX++;
  while ((u128)RMAX * RMAX > (u128)2 * LIM) RMAX--;
  u64 PM = RMAX + 2; /* primes for r and for trial division up to sqrt(R), R <= 2N */
  sieve(PM);
  fprintf(stderr, "N=%llu RMAX=%llu primes=%zu (max %u)\n", N, RMAX, NP, P[NP - 1]);
  if (merge) {
    for (int a = 4; a < argc; a++) {
      FILE *g = fopen(argv[a], "r"); u64 y, ry, ry1;
      if (!g) { fprintf(stderr, "cannot open %s\n", argv[a]); return 4; }
      while (fscanf(g, "%llu %llu %llu", &y, &ry, &ry1) == 3) add(y, ry, ry1);
      fclose(g);
    }
  } else dfs(0, 1, 1, 0);
  qsort(E, NE, sizeof(Ent), cmp_y);
  size_t k = 0;
  for (size_t i = 0; i < NE; i++) if (k == 0 || E[i].y != E[k - 1].y) E[k++] = E[i];
  NE = k;
  fprintf(stderr, "nodes=%llu candidates_n=%llu census=%zu\n", nodes, cands, NE);
  /* sanity: recompute radicals of census exactly (small N only: trial division to sqrt) */
  for (size_t i = 0; i < NE; i++) {
    if (radB(E[i].y, E[i].ry) != E[i].ry || radB(E[i].y + 1, E[i].ry1) != E[i].ry1) {
      fprintf(stderr, "radical mismatch at y=%llu\n", E[i].y); return 3; }
  }
  if (NSH > 1) {
    char fn0[512]; snprintf(fn0, sizeof fn0, "%s.census.txt", argv[2]);
    FILE *g = fopen(fn0, "w");
    for (size_t i = 0; i < NE; i++) fprintf(g, "%llu %llu %llu\n", E[i].y, E[i].ry, E[i].ry1);
    fclose(g); printf("shard %d/%d nodes=%llu census=%zu\n", SH, NSH, nodes, NE); return 0;
  }
  Ent *S = malloc(NE * sizeof(Ent)); memcpy(S, E, NE * sizeof(Ent));
  qsort(S, NE, sizeof(Ent), cmp_key);
  size_t hp1 = 0;
  for (size_t i = 0; i < NE; i++) {
    u64 y = E[i].y, a = E[i].ry, b = E[i].ry1; u128 PQ = (u128)a * b;
    /* kind 1 */
    if (PQ <= y - 1) {
      hp1++;
      u64 x0 = (u64)(y % PQ);
      if (x0 >= 1 && radB(x0, a) == a && radB(x0 + 1, b) == b) addpair(x0, y, 1);
      size_t c; Ent *q = findkey(S, NE, a, b, &c);
      for (size_t j = 0; j < c; j++) if (q[j].y < y && (y - q[j].y) % PQ == 0) addpair(q[j].y, y, 1);
    }
    /* kind 2: x key (rad x, rad x+1) = (b, a) */
    if (PQ <= 2 * y) {
      u64 x0 = (u64)((PQ - ((u128)y + 1) % PQ) % PQ);
      if (x0 >= 1 && x0 < y && radB(x0, b) == b && radB(x0 + 1, a) == a) addpair(x0, y, 2);
      size_t c; Ent *q = findkey(S, NE, b, a, &c);
      for (size_t j = 0; j < c; j++) if (q[j].y < y) addpair(q[j].y, y, 2);
    }
  }
  char fn[512];
  snprintf(fn, sizeof fn, "%s.census.txt", argv[2]);
  FILE *f = fopen(fn, "w");
  for (size_t i = 0; i < NE; i++) fprintf(f, "%llu %llu %llu\n", E[i].y, E[i].ry, E[i].ry1);
  fclose(f);
  snprintf(fn, sizeof fn, "%s.pairs.txt", argv[2]);
  f = fopen(fn, "w");
  for (size_t i = 0; i < NPR; i++)
    fprintf(f, "kind%d x=%llu y=%llu%s\n", PR[i].kind, PR[i].x, PR[i].y, PR[i].three ? " THREE-STEP" : "");
  fclose(f);
  printf("N=%llu census=%zu hp1=%zu pairs=%zu\n", N, NE, hp1, NPR);
  for (size_t i = 0; i < NPR; i++)
    printf("kind%d x=%llu y=%llu%s\n", PR[i].kind, PR[i].x, PR[i].y, PR[i].three ? " THREE-STEP" : "");
  return 0;
}

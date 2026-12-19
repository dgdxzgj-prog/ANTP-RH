#!/usr/bin/env python3
"""Month 07 Week 02 numeric cross-check (not evidence). Standard library only.

1. G_12: cover edges a -> b (b/a prime) and reachability = divisibility.
2. Quotient maps r_{a<-12}: fibres, functoriality along all chains, gcd shared indices.
3. CRT 12 = 4 * 3: Q_{4<-12} equals id (x) <1| reindexed by the CRT.
4. Proposition B: R rho R^dagger versus Tr_c rho for random states on Z/a x Z/c,
   the product-state formulas |sum chi|^2 and <chi|chi>, and the c = 2 counterexample.
5. Obstruction: Z/4 has no ring isomorphism to Z/2 x Z/2 (2 = 0 there, 2 != 0 in Z/4).
"""
import itertools
import math
import random

random.seed(20261219)
N = 12


def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, int(n ** 0.5) + 1))


# 1. G_12
edges = [(a, b) for a in range(1, N + 1) for b in range(1, N + 1)
         if b % a == 0 and is_prime(b // a)]
print("G_12 cover edges (%d):" % len(edges), edges)
reach = {a: {a} for a in range(1, N + 1)}
changed = True
while changed:
    changed = False
    for a, b in edges:
        for s in range(1, N + 1):
            if a in reach[s] and b not in reach[s]:
                reach[s].add(b)
                changed = True
ok = all((b in reach[a]) == (b % a == 0) for a in range(1, N + 1) for b in range(1, N + 1))
print("reachability == divisibility on [1,12]:", ok)

# 2. quotient maps
def quot(a, b):
    """matrix of r_{a<-b} as list of rows (a x b)."""
    return [[1 if x % a == y else 0 for x in range(b)] for y in range(a)]


def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))]
            for i in range(len(A))]


divs = [d for d in range(1, N + 1) if N % d == 0]
print("fibres of r_{a<-12}:")
for a in divs:
    print("  a=%2d:" % a, [[x for x in range(N) if x % a == y] for y in range(a)])


def chains(b):
    if b == 1:
        return [[1]]
    return [[b] + c for (a, bb) in edges if bb == b for c in chains(a)]


cs = chains(12)
print("maximal chains 12 -> 1:", cs)
for a in divs:
    ref = quot(a, N)
    for c in [c for c in itertools.chain.from_iterable(
            [[ch[:i + 1] for i in range(len(ch))] for ch in cs]) if c[-1] == a]:
        M = [[1 if i == j else 0 for j in range(N)] for i in range(N)]
        for u, v in zip(c, c[1:]):
            M = matmul(quot(v, u), M)
        assert M == ref, (a, c)
print("every chain from 12 to a composes to r_{a<-12}: True")
for a, b in [(4, 6), (4, 9)]:
    g = math.gcd(a, b)
    L = a * b // g
    lhs = matmul(quot(g, a), quot(a, L))
    rhs = matmul(quot(g, b), quot(b, L))
    print("shared index of %d,%d: Z/%d, square commutes (L=%d): %s" % (a, b, g, L, lhs == rhs))

# 3. CRT 12 = 4 * 3
a, c = 4, 3
pairs = [(y, z) for y in range(a) for z in range(c)]
crt = {x: (x % a, x % c) for x in range(a * c)}
Q = quot(a, a * c)
ones = [[1 if p[0] == y else 0 for p in pairs] for y in range(a)]
reidx = [[ones[y][pairs.index(crt[x])] for x in range(a * c)] for y in range(a)]
print("CRT 12 = 4*3: Q_{4<-12} == (id (x) <1|) o CRT:", Q == reidx)


# 4. Proposition B
def rand_state(dim):
    v = [complex(random.gauss(0, 1), random.gauss(0, 1)) for _ in range(dim)]
    n = math.sqrt(sum(abs(t) ** 2 for t in v))
    return [t / n for t in v]


def conj_reduce(rho, a, c):
    return [[sum(rho[y * c + z][y2 * c + z2] for z in range(c) for z2 in range(c))
             for y2 in range(a)] for y in range(a)]


def ptrace(rho, a, c):
    return [[sum(rho[y * c + z][y2 * c + z] for z in range(c)) for y2 in range(a)]
            for y in range(a)]


def tr(m):
    return sum(m[i][i] for i in range(len(m)))


def maxdiff(A, B):
    return max(abs(A[i][j] - B[i][j]) for i in range(len(A)) for j in range(len(A)))


for (a, c) in [(2, 3), (3, 2), (4, 3)]:
    psi = rand_state(a * c)
    rho = [[psi[i] * psi[j].conjugate() for j in range(a * c)] for i in range(a * c)]
    R, P = conj_reduce(rho, a, c), ptrace(rho, a, c)
    off = [[sum(rho[y * c + z][y2 * c + z2] for z in range(c) for z2 in range(c) if z != z2)
            for y2 in range(a)] for y in range(a)]
    rec = [[P[i][j] + off[i][j] for j in range(a)] for i in range(a)]
    print("a=%d c=%d random pure: Tr(R rho R^+)=%.4f, Tr(Tr_c rho)=%.4f, "
          "|R rho R^+ - Tr_c rho|_max=%.4f, identity R=Tr_c+off holds: %s"
          % (a, c, tr(R).real, tr(P).real, maxdiff(R, P), maxdiff(R, rec) < 1e-12))
    # diagonal in the c factor: dephase
    rhod = [[rho[i][j] if i % c == j % c else 0 for j in range(a * c)] for i in range(a * c)]
    print("   c-diagonal state: R rho R^+ == Tr_c rho:",
          maxdiff(conj_reduce(rhod, a, c), ptrace(rhod, a, c)) < 1e-12)

for chi in [[1 / math.sqrt(2), -1 / math.sqrt(2)], [1 / math.sqrt(2), 1 / math.sqrt(2)],
            [1, 0]]:
    phi = [1, 0, 0]
    v = [phi[y] * chi[z] for y in range(3) for z in range(2)]
    rho = [[v[i] * v[j] for j in range(6)] for i in range(6)]
    print("product phi(x)chi, chi=%s: Tr R rho R^+ = %.4f (|sum chi|^2 = %.4f), "
          "Tr Tr_2 rho = %.4f (<chi|chi> = %.4f)"
          % ([round(t, 4) for t in chi], tr(conj_reduce(rho, 3, 2)), abs(sum(chi)) ** 2,
             tr(ptrace(rho, 3, 2)), sum(t * t for t in chi)))

# 5. obstruction
print("Z/4: 2 != 0 =", (2 % 4) != 0, "; Z/2 x Z/2: 2 = (0,0) =", (2 % 2, 2 % 2) == (0, 0))
img = [(k % 2, k % 2) for k in range(4)]
print("the only unital ring map Z/4 -> Z/2 x Z/2 is k |-> (k mod 2, k mod 2); image", img,
      "injective:", len(set(img)) == 4)
print("but the fibres of r_{2<-4} still have equal size 2:",
      [[x for x in range(4) if x % 2 == y] for y in range(2)])

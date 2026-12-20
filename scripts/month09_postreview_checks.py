"""Month 09 post-review numerical checks (finite samples, NOT proofs).

Check 1 narrows the Month 09 wording "field ranks are invariant under Frobenius":
that statement is a Lean theorem only for the family `frobPair`
(ATNP/Tensor/LocalGlobalGain.lean :: flatRank₁_castT_rat_frobPair, flatRank₁_castT_zmod_frobPair).
For the Hadamard powers A_ij = (1 + x_i y_j)^k the Q-rank is k + 1 (n large enough) for EVERY
exponent k, while the F_p-rank is at most p and depends only on k mod (p - 1).  So the
deficiency rk_Q - rk_Fp grows with r for k = p^r, but exponents k = 1 + m(p - 1) that are not
powers of p behave identically: the growth is a degree / finite-field-size effect, not a
Frobenius-specific one.

Check 2 tests, on random small integer matrices, the formula
    G(M ⊗ N) = G(M)^{rk N} * G(N)^{rk M},
where G(M) is the gcd of the rk(M)-minors (= saturation index [L^sat : L] of the row lattice).
This supports the Month 10 proposal (direction B, saturation slope); it is not a proof.

Check 3 tests the saturation slope iota = log G / rk: divisibility G(M) | G(AMB) when the rank is
preserved (iota can only grow under restriction), the height bound 0 <= iota <= h + log(n)/2,
and, on frobPair, global iota / h -> 1/2 while the p-part / h -> 0.  Check 3d shows that any
prescribed set of local divisibilities can be bought by a CRT construction with
(sum over S of iota_p) / h near 1/2, so a lower bound of that size carries no information.

Run: python3 scripts/month09_postreview_checks.py
"""
import itertools
import random
from fractions import Fraction
from math import gcd


def rank_mod(A, p=None):
    A = [[(Fraction(x) if p is None else x % p) for x in row] for row in A]
    m, n = len(A), len(A[0])
    r = 0
    for c in range(n):
        piv = next((i for i in range(r, m) if A[i][c] != 0), None)
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv = (1 / A[r][c]) if p is None else pow(A[r][c], -1, p)
        A[r] = [(x * inv) if p is None else (x * inv) % p for x in A[r]]
        for i in range(m):
            if i != r and A[i][c] != 0:
                f = A[i][c]
                A[i] = [(a - f * b) if p is None else (a - f * b) % p
                        for a, b in zip(A[i], A[r])]
        r += 1
    return r


def hadamard(k, n):
    xs = list(range(1, n + 1))
    ys = list(range(2, n + 2))
    return [[(1 + x * y) ** k for y in ys] for x in xs]


print("check 1: Hadamard powers A_ij = (1 + x_i y_j)^k, n = k + 3")
for p, ks in [(2, [1, 2, 3, 4, 5, 8]), (3, [1, 3, 5, 7, 9, 2, 4, 6]), (5, [1, 5, 9, 13, 6, 7, 8])]:
    for k in ks:
        n = k + 3
        A = hadamard(k, n)
        rq, rp = rank_mod(A), rank_mod(A, p)
        tag = "p-power" if any(k == p ** r for r in range(6)) else (
            "k≡1 mod p-1" if (k - 1) % (p - 1) == 0 else "other")
        print(f"  p={p} k={k:2d} ({tag:11s}): rank_Q={rq:2d} rank_Fp={rp} deficiency={rq - rp}")


def det(A):
    n = len(A)
    if n == 0:
        return 1
    return sum((-1) ** j * A[0][j] * det([row[:j] + row[j + 1:] for row in A[1:]])
               for j in range(n) if A[0][j] != 0)


def G(M, t):
    g = 0
    for R in itertools.combinations(range(len(M)), t):
        for C in itertools.combinations(range(len(M[0])), t):
            g = gcd(g, det([[M[i][j] for j in C] for i in R]))
    return g


def kron(M, N):
    a, b = len(M), len(M[0])
    c, d = len(N), len(N[0])
    return [[M[i // c][j // d] * N[i % c][j % d] for j in range(b * d)] for i in range(a * c)]


random.seed(3)
bad = tot = 0
for _ in range(300):
    sM = random.choice([(1, 2), (2, 2), (2, 3)])
    sN = random.choice([(1, 2), (2, 2), (2, 1)])
    M = [[random.randint(-6, 6) for _ in range(sM[1])] for _ in range(sM[0])]
    N = [[random.randint(-6, 6) for _ in range(sN[1])] for _ in range(sN[0])]
    rM, rN = rank_mod(M), rank_mod(N)
    if rM == 0 or rN == 0:
        continue
    lhs = G(kron(M, N), rM * rN)
    rhs = G(M, rM) ** rN * G(N, rN) ** rM
    tot += 1
    bad += lhs != rhs
print(f"check 2: G(M⊗N) = G(M)^rk(N) * G(N)^rk(M): {tot} cases, {bad} mismatches")

# Check 3: saturation slope iota(M) = log G(M) / rk(M).
#  (a) restriction S = A M B with rk S = rk M  =>  G(M) | G(S)   (iota can only grow: NOT a spectral point)
#  (b) 0 <= iota(M) <= h(M) + log(n)/2,  h = max log of the entries' absolute values
#  (c) frobPair rows (a^{p^r}, 1), (b^{p^r}, 1): global iota / h stays near 1/2, p-part / h -> 0
from math import log

random.seed(5)
bad_a = tot_a = 0
for _ in range(400):
    M = [[random.randint(-5, 5) for _ in range(3)] for _ in range(2)]
    A = [[random.randint(-3, 3) for _ in range(2)] for _ in range(2)]
    B = [[random.randint(-3, 3) for _ in range(3)] for _ in range(3)]
    rM = rank_mod(M)
    if rM == 0:
        continue
    AM = [[sum(A[i][k] * M[k][j] for k in range(2)) for j in range(3)] for i in range(2)]
    S = [[sum(AM[i][k] * B[k][j] for k in range(3)) for j in range(3)] for i in range(2)]
    if rank_mod(S) != rM:
        continue
    tot_a += 1
    bad_a += G(S, rM) % G(M, rM) != 0
print(f"check 3a: rk preserved => G(M) | G(AMB): {tot_a} cases, {bad_a} failures")

random.seed(7)
bad_b = tot_b = 0
for _ in range(400):
    M = [[random.randint(-9, 9) for _ in range(3)] for _ in range(2)]
    rM = rank_mod(M)
    if rM == 0:
        continue
    iota = log(G(M, rM)) / rM
    h = log(max(abs(x) for row in M for x in row))
    tot_b += 1
    bad_b += not (0 <= iota <= h + log(3) / 2 + 1e-12)
print(f"check 3b: 0 <= iota <= h + log(n)/2: {tot_b} cases, {bad_b} failures")


def vp(x, p):
    k = 0
    while x % p == 0:
        x //= p
        k += 1
    return k


print("check 3c: frobPair p=3, a=4, b=1 (p || a-b):  rows (a^q, 1), (b^q, 1), q = p^r")
p, a, b = 3, 4, 1
for r in range(5):
    q = p ** r
    g = abs(a ** q - b ** q)
    h = q * log(a)
    print(f"  r={r}: iota/h={log(g) / 2 / h:.3f}  p-part/h={vp(g, p) * log(p) / 2 / h:.4f}  (v_p = {vp(g, p)} = j + r)")

# Check 3d: prescribed local divisibility is cheap (CRT baseline).  Rows (1, N), (N, 1) with
# N = P + 1, P = product of the primes in S: row content 1, G = N^2 - 1 = P (P + 2), and the
# S-part of iota divided by h stays near 1/2 however large S is.
print("check 3d: CRT baseline rows (1, N), (N, 1), N = prod(S) + 1")
primes = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]
for m in [3, 6, 9, 12, 15]:
    S = primes[:m]
    P = 1
    for q in S:
        P *= q
    N = P + 1
    g = N * N - 1
    iota_S = sum(vp(g, q) * log(q) for q in S) / 2
    print(f"  |S|={m:2d}: (sum_S iota_p)/h = {iota_S / log(N):.3f}   iota/h = {log(g) / 2 / log(N):.3f}")

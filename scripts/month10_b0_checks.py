"""Month 10 Week 01 (B-0): numerical checks for the saturated slope (finite samples, NOT proofs).

Notation (Research/Definitions/Month10_SaturatedSlope.md):
  M integer m x n, rho = rank over Q, L = row lattice, L^sat = (Q L) ∩ Z^n,
  G(M) = gcd of the rho x rho minors, iota = log G / rho, h = log max(1, max |M_ij|),
  g2(M) = iota - h - (1/2) log n   ("excess over the Hadamard budget").

The saturation index is computed independently of minors: an integer column reduction gives a
basis B of L, an integer kernel K of B, and a basis S of L^sat = {x : K^T x = 0}; then B = W S
with W integral and |det W| = [L^sat : L].  Only the standard library is used; arithmetic is exact
except for logarithms.

Run: python3 scripts/month10_b0_checks.py
"""
import itertools
import random
from fractions import Fraction
from math import gcd, log, isclose


def det(A):
    A = [[Fraction(x) for x in row] for row in A]
    n = len(A)
    d = Fraction(1)
    for c in range(n):
        piv = next((i for i in range(c, n) if A[i][c] != 0), None)
        if piv is None:
            return Fraction(0)
        if piv != c:
            A[c], A[piv] = A[piv], A[c]
            d = -d
        d *= A[c][c]
        for i in range(c + 1, n):
            f = A[i][c] / A[c][c]
            if f:
                A[i] = [a - f * b for a, b in zip(A[i], A[c])]
    return d


def rank(A):
    A = [[Fraction(x) for x in row] for row in A]
    if not A:
        return 0
    m, n = len(A), len(A[0])
    r = 0
    for c in range(n):
        piv = next((i for i in range(r, m) if A[i][c] != 0), None)
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        for i in range(m):
            if i != r and A[i][c] != 0:
                f = A[i][c] / A[r][c]
                A[i] = [a - f * b for a, b in zip(A[i], A[r])]
        r += 1
    return r


def minors_gcd(M, t):
    g = 0
    for R in itertools.combinations(range(len(M)), t):
        for C in itertools.combinations(range(len(M[0])), t):
            g = gcd(g, int(det([[M[i][j] for j in C] for i in R])))
    return g


def egcd(a, b):
    if b == 0:
        return (abs(a), (1 if a >= 0 else -1), 0)
    g, x, y = egcd(b, a % b)
    return (g, y, x - (a // b) * y)


def column_reduce(A, n):
    """Return (k, U): A U has its first k columns in echelon form and columns k.. zero; U unimodular."""
    A = [row[:] for row in A]
    U = [[int(i == j) for j in range(n)] for i in range(n)]

    def colop(k, j, x, y, u, v):
        for R in (A, U):
            for row in R:
                a, b = row[k], row[j]
                row[k], row[j] = x * a + y * b, u * a + v * b

    k = 0
    for i in range(len(A)):
        if k >= n:
            break
        for j in range(k + 1, n):
            a, b = A[i][k], A[i][j]
            if b == 0:
                continue
            g, x, y = egcd(a, b)
            colop(k, j, x, y, -b // g, a // g)
        if A[i][k] != 0:
            k += 1
    return k, U


def transpose(A):
    return [list(r) for r in zip(*A)]


def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))]
            for i in range(len(A))]


def lattice_data(M):
    """Basis B of the row lattice, basis S of its saturation, and W with B = W S."""
    n = len(M[0])
    rho, U = column_reduce(transpose(M), len(M))
    BT = matmul(transpose(M), U)
    B = [[BT[i][j] for i in range(n)] for j in range(rho)]
    k, V = column_reduce(B, n)
    assert k == rho
    K = [[V[i][j] for i in range(n)] for j in range(rho, n)]
    if K:
        k2, V2 = column_reduce(K, n)
        S = [[V2[i][j] for i in range(n)] for j in range(k2, n)]
    else:
        S = [[int(i == j) for j in range(n)] for i in range(n)]
    assert len(S) == rho
    SST = matmul(S, transpose(S))
    inv = invert(SST)
    W = matmul(matmul(B, transpose(S)), inv)
    return B, S, W


def invert(A):
    n = len(A)
    M = [[Fraction(x) for x in row] + [Fraction(int(i == j)) for j in range(n)] for i, row in enumerate(A)]
    for c in range(n):
        piv = next(i for i in range(c, n) if M[i][c] != 0)
        M[c], M[piv] = M[piv], M[c]
        p = M[c][c]
        M[c] = [x / p for x in M[c]]
        for i in range(n):
            if i != c and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[c])]
    return [row[n:] for row in M]


def G(M):
    return minors_gcd(M, rank(M))


def iota(M):
    return log(G(M)) / rank(M)


def height(M):
    return log(max(1, max(abs(x) for row in M for x in row)))


def g2(M):
    return iota(M) - height(M) - 0.5 * log(len(M[0]))


def kron(M, N):
    a, b, c, d = len(M), len(M[0]), len(N), len(N[0])
    return [[M[i // c][j // d] * N[i % c][j % d] for j in range(b * d)] for i in range(a * c)]


def dsum(M, N):
    b, d = len(M[0]), len(N[0])
    return [row + [0] * d for row in M] + [[0] * b + row for row in N]


def rand_matrix(rng, m, n, lo=-6, hi=6, dependent=False):
    M = [[rng.randint(lo, hi) for _ in range(n)] for _ in range(m)]
    if dependent and m >= 2:
        c1, c2 = rng.randint(-3, 3), rng.randint(-3, 3)
        M.append([c1 * x + c2 * y for x, y in zip(M[0], M[1])])
    return M


rng = random.Random(10)

# Check 1: G = [L^sat : L] and covol(L)^2 = G^2 covol(L^sat)^2 (independent computation).
tot = bad = 0
for _ in range(400):
    m, n = rng.randint(1, 4), rng.randint(1, 5)
    M = rand_matrix(rng, m, n, dependent=rng.random() < 0.4)
    if rank(M) == 0:
        continue
    B, S, W = lattice_data(M)
    integral = all(x.denominator == 1 for row in W for x in row)
    idx = abs(det(W))
    covol_ok = det(matmul(B, transpose(B))) == idx * idx * det(matmul(S, transpose(S)))
    tot += 1
    bad += not (integral and idx == G(M) and covol_ok)
print(f"check 1: G(M) = [L^sat:L] = |det W|, covol identity: {tot} cases, {bad} failures")

# Check 2: tensor product.
tot = bad = 0
for _ in range(300):
    M = rand_matrix(rng, rng.randint(1, 2), rng.randint(1, 3), dependent=rng.random() < 0.3)
    N = rand_matrix(rng, rng.randint(1, 2), rng.randint(1, 3), dependent=rng.random() < 0.3)
    rM, rN = rank(M), rank(N)
    if rM == 0 or rN == 0:
        continue
    K = kron(M, N)
    ok = rank(K) == rM * rN and G(K) == G(M) ** rN * G(N) ** rM
    ok = ok and isclose(iota(K), iota(M) + iota(N), abs_tol=1e-9)
    ok = ok and isclose(height(K), height(M) + height(N), abs_tol=1e-9)
    ok = ok and isclose(g2(K), g2(M) + g2(N), abs_tol=1e-9)
    tot += 1
    bad += not ok
print(f"check 2: G(M⊗N) = G(M)^rk N G(N)^rk M, iota/h/g2 additive: {tot} cases, {bad} failures")

# Check 3: direct sum.
tot = bad = 0
for _ in range(300):
    M = rand_matrix(rng, rng.randint(1, 3), rng.randint(1, 3), dependent=rng.random() < 0.3)
    N = rand_matrix(rng, rng.randint(1, 3), rng.randint(1, 3), dependent=rng.random() < 0.3)
    rM, rN = rank(M), rank(N)
    if rM == 0 or rN == 0:
        continue
    D = dsum(M, N)
    ok = rank(D) == rM + rN and G(D) == G(M) * G(N)
    ok = ok and isclose(iota(D), (rM * iota(M) + rN * iota(N)) / (rM + rN), abs_tol=1e-9)
    tot += 1
    bad += not ok
print(f"check 3: G(M⊕N) = G(M) G(N), rank-weighted iota: {tot} cases, {bad} failures")

# Check 4: restriction with rank preserved => G(M) | G(AMB); rank drop can lower iota.
tot = bad = 0
for _ in range(400):
    M = rand_matrix(rng, 2, 3, -5, 5)
    A = rand_matrix(rng, rng.randint(2, 3), 2, -3, 3)
    Bm = rand_matrix(rng, 3, rng.randint(2, 4), -3, 3)
    rM = rank(M)
    S_ = matmul(matmul(A, M), Bm)
    if rM == 0 or rank(S_) != rM:
        continue
    tot += 1
    bad += G(S_) % G(M) != 0
p = 7
Mdiag = [[1, 0], [0, p]]
print(f"check 4: rank preserved => G(M) | G(AMB): {tot} cases, {bad} failures; "
      f"rank drop: iota(diag(1,{p})) = {iota(Mdiag):.4f} > iota(first row) = {iota([[1, 0]]):.4f}")

# Check 5: upper bounds and their sharpness.
tot = bad_n = bad_rho = 0
for _ in range(400):
    M = rand_matrix(rng, rng.randint(1, 4), rng.randint(1, 5), -9, 9, dependent=rng.random() < 0.3)
    rM = rank(M)
    if rM == 0:
        continue
    tot += 1
    bad_n += not (0 <= iota(M) <= height(M) + 0.5 * log(len(M[0])) + 1e-12)
    bad_rho += not (iota(M) <= height(M) + 0.5 * log(rM) + 1e-12)
print(f"check 5: 0 <= iota <= h + log(n)/2 and <= h + log(rho)/2: {tot} cases, "
      f"{bad_n} and {bad_rho} failures")
H = [[1]]
for k in range(1, 4):
    H = kron([[1, 1], [1, -1]], H)
    print(f"  Sylvester Hadamard 2^{k}: G = {G(H)}, iota = {iota(H):.4f}, h = {height(H):.1f}, "
          f"g2 = {g2(H):+.2e}")

# Check 6: g2 is invariant under integer scaling.
tot = bad = 0
for _ in range(200):
    M = rand_matrix(rng, rng.randint(1, 3), rng.randint(1, 4))
    if rank(M) == 0:
        continue
    c = rng.choice([2, 3, 5, 6, 10, -7])
    cM = [[c * x for x in row] for row in M]
    tot += 1
    bad += not isclose(g2(cM), g2(M), abs_tol=1e-9)
print(f"check 6: g2(cM) = g2(M): {tot} cases, {bad} failures")

# Check 7: CRT baseline rows (1, N), (N, 1), N = prod(S) + 1.
print("check 7: CRT baseline")
primes = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29]
for m in [2, 4, 6, 8, 10]:
    P = 1
    for q in primes[:m]:
        P *= q
    Nn = P + 1
    Mc = [[1, Nn], [Nn, 1]]
    Gc = G(Mc)
    iS = sum(log(q) * next(e for e in range(200) if Gc % q ** (e + 1)) for q in primes[:m]) / 2
    print(f"  |S|={m:2d}: sum_S iota_p / h = {iS / height(Mc):.3f}, g2 = {g2(Mc):+.4f}")

# Check 8: iota is not invariant under Q-equivalence.
H2 = [[1, 1], [1, -1]]
print(f"check 8: iota([[1,1],[1,-1]]) = {iota(H2):.4f}; Q-equivalent to I_2 with iota = {iota([[1, 0], [0, 1]]):.4f}")

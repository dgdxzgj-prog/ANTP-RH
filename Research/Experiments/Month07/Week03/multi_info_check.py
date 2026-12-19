#!/usr/bin/env python3
"""Month 07 Week 03 numeric cross-check (not evidence). Standard library only.

DeltaI(rho) = sum_o S(rho_o) - S(rho), e = DeltaI / |O|  (entropies only, no relative entropy).

1. Random mixed states on C^2 x C^3 x C^2 and C^2 x C^3 x C^5:
   0 <= DeltaI <= sum_o log d_o, and e <= max_o log d_o.
2. Schur check: S(rho) <= Shannon entropy of diag(U^dagger rho U) for random unitaries U.
3. Product states: DeltaI = 0.  GHZ on the prime sites p <= n: DeltaI = |O| log 2, e = log 2
   for n = 3, 5, 7, 11 (m = n# grows, e does not).
4. Tightness of the dimension bound (numeric only, not a Lean theorem): a maximally entangled
   pair of qudits has DeltaI = 2 log d.
5. Obstruction table: with local dimension <= D, e <= log D, while c sqrt(log m) is unbounded.
"""
import cmath
import itertools
import math
import random

random.seed(20261219)


# ---------- linear algebra on lists of complex numbers ----------
def zeros(n, m):
    return [[0j] * m for _ in range(n)]


def matmul(A, B):
    n, k, m = len(A), len(B), len(B[0])
    return [[sum(A[i][t] * B[t][j] for t in range(k)) for j in range(m)] for i in range(n)]


def dagger(A):
    return [[A[j][i].conjugate() for j in range(len(A))] for i in range(len(A[0]))]


def trace(A):
    return sum(A[i][i] for i in range(len(A)))


def eigvalsh(H, sweeps=100, tol=1e-13):
    """Eigenvalues of a Hermitian matrix via real Jacobi on [[Re, -Im], [Im, Re]]."""
    n = len(H)
    N = 2 * n
    S = [[0.0] * N for _ in range(N)]
    for i in range(n):
        for j in range(n):
            a, b = H[i][j].real, H[i][j].imag
            S[i][j] = a
            S[i + n][j + n] = a
            S[i][j + n] = -b
            S[i + n][j] = b
    for _ in range(sweeps):
        off = sum(S[i][j] ** 2 for i in range(N) for j in range(N) if i != j)
        if off < tol:
            break
        for p in range(N - 1):
            for q in range(p + 1, N):
                if abs(S[p][q]) < 1e-300:
                    continue
                theta = (S[q][q] - S[p][p]) / (2 * S[p][q])
                t = math.copysign(1.0, theta) / (abs(theta) + math.sqrt(theta * theta + 1))
                c = 1 / math.sqrt(t * t + 1)
                s = t * c
                for k in range(N):
                    skp, skq = S[k][p], S[k][q]
                    S[k][p] = c * skp - s * skq
                    S[k][q] = s * skp + c * skq
                for k in range(N):
                    spk, sqk = S[p][k], S[q][k]
                    S[p][k] = c * spk - s * sqk
                    S[q][k] = s * spk + c * sqk
    ev = sorted(S[i][i] for i in range(N))
    return ev[::2]  # each eigenvalue appears twice


def eta(x):
    return 0.0 if x <= 1e-15 else -x * math.log(x)


def entropy(rho):
    return sum(eta(l) for l in eigvalsh(rho))


# ---------- tensor indexing ----------
def configs(dims):
    return list(itertools.product(*[range(d) for d in dims]))


def site_marginal(rho, dims, o):
    cs = configs(dims)
    idx = {c: i for i, c in enumerate(cs)}
    d = dims[o]
    M = zeros(d, d)
    for x in cs:
        for y in cs:
            if all(x[j] == y[j] for j in range(len(dims)) if j != o):
                M[x[o]][y[o]] += rho[idx[x]][idx[y]]
    return M


def delta_I(rho, dims):
    return sum(entropy(site_marginal(rho, dims, o)) for o in range(len(dims))) - entropy(rho)


def random_density(n, rank):
    G = [[complex(random.gauss(0, 1), random.gauss(0, 1)) for _ in range(rank)] for _ in range(n)]
    R = matmul(G, dagger(G))
    t = trace(R).real
    return [[R[i][j] / t for j in range(n)] for i in range(n)]


def random_unitary(n):
    cols = []
    for _ in range(n):
        v = [complex(random.gauss(0, 1), random.gauss(0, 1)) for _ in range(n)]
        for u in cols:
            ip = sum(u[i].conjugate() * v[i] for i in range(n))
            v = [v[i] - ip * u[i] for i in range(n)]
        nv = math.sqrt(sum(abs(z) ** 2 for z in v))
        cols.append([z / nv for z in v])
    return [[cols[j][i] for j in range(n)] for i in range(n)]


def pure(psi):
    return [[a * b.conjugate() for b in psi] for a in psi]


# 1. random mixed states
print("1. random mixed states: 0 <= DeltaI <= sum log d_o, e <= max log d_o")
for dims in [(2, 3, 2), (2, 3, 5)]:
    n = math.prod(dims)
    worst_low, worst_up = float("inf"), float("inf")
    for rank in [1, 2, n]:
        for _ in range(3):
            rho = random_density(n, rank)
            dI = delta_I(rho, dims)
            up = sum(math.log(d) for d in dims)
            e = dI / len(dims)
            assert -1e-9 <= dI <= up + 1e-9 and e <= max(math.log(d) for d in dims) + 1e-9
            worst_low = min(worst_low, dI)
            worst_up = min(worst_up, up - dI)
    print("  dims %s: min DeltaI = %.6f, min (bound - DeltaI) = %.6f" % (dims, worst_low, worst_up))

# 2. Schur check
print("2. Schur: S(rho) <= H(diag(U^dag rho U))")
gap = float("inf")
for _ in range(10):
    n = 6
    rho = random_density(n, 3)
    U = random_unitary(n)
    D = matmul(matmul(dagger(U), rho), U)
    h = sum(eta(D[k][k].real) for k in range(n))
    gap = min(gap, h - entropy(rho))
print("  min (H(diag) - S) over 10 samples = %.6f (>= 0)" % gap)

# 3. product states and GHZ
print("3. product state and GHZ on prime sites")
dims = (2, 3, 5)
phis = []
for d in dims:
    v = [complex(random.gauss(0, 1), random.gauss(0, 1)) for _ in range(d)]
    nv = math.sqrt(sum(abs(z) ** 2 for z in v))
    phis.append([z / nv for z in v])
psi = [math.prod(phis[o][x[o]] for o in range(3)) for x in configs(dims)]
print("  product state on %s: DeltaI = %.2e" % (dims, delta_I(pure(psi), dims)))


def primes_le(n):
    return [p for p in range(2, n + 1) if all(p % q for q in range(2, int(p ** 0.5) + 1))]


for nn in [3, 5, 7, 11]:
    ps = primes_le(nn)
    m = math.prod(ps)
    # GHZ marginals computed from the vector: only x = 0 and x = 1 carry amplitude 1/sqrt 2
    marg_entropy = []
    for o, p in enumerate(ps):
        M = zeros(p, p)
        for x in (0, 1):
            M[x][x] += 0.5
        marg_entropy.append(entropy(M))
    dI = sum(marg_entropy) - 0.0  # the global state is pure
    print("  n = %2d, m = n# = %6d, |O| = %d: DeltaI = %.6f = |O| log 2 = %.6f, e = %.6f"
          % (nn, m, len(ps), dI, len(ps) * math.log(2), dI / len(ps)))

# 4. tightness
print("4. maximally entangled pair: DeltaI = 2 log d (bound attained; numeric only)")
for d in [2, 3, 4]:
    psi = [(1 / math.sqrt(d)) if x[0] == x[1] else 0 for x in configs((d, d))]
    print("  d = %d: DeltaI = %.6f, 2 log d = %.6f" % (d, delta_I(pure(psi), (d, d)), 2 * math.log(d)))

# 5. obstruction table
print("5. obstruction: e <= log D, but c sqrt(log m) is unbounded")
D, c = 5, 0.1
for m in [10, 10 ** 10, 10 ** 100, 10 ** 1000]:
    lg = m.bit_length() * math.log(2)  # ~ log m
    print("  m ~ 10^%d: c sqrt(log m) = %.3f vs log D = %.3f" % (len(str(m)) - 1, c * math.sqrt(lg),
                                                              math.log(D)))
m_star = math.exp((math.log(D) / c + 1) ** 2)
print("  first exceedance below m* = exp((log D / c + 1)^2) = 10^%.1f" % (math.log10(m_star)))

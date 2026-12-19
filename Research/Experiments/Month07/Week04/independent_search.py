#!/usr/bin/env python3
"""Month 07 Week 04: independent finite-dimensional counterexample search (not evidence).

Standard library only. Re-implemented from the mathematical statements, not from the Lean code
or from the Week 01-03 scripts. For every headline theorem of Month 07 a random search for a
counterexample is run; finding none is consistent with the Lean proofs and proves nothing.
For the upper-bound statements an extremal search estimates sup e under bounded local dimension.

Week 01  CRT isometry; product vectors have pure reductions; GHZ reductions have entropy log 2.
Week 02  quotient maps compose; r_{a<-ac} = id (x) <1| under the CRT; R rho R^dag = Tr_c rho
         iff the off-diagonal sums vanish; cover-graph reachability = divisibility; gcd
         factorisation.
Week 03  0 <= DeltaI <= sum log d_o; e <= log sup_o d_o; Frobenius x -> x^(p^r) is trivial on
         Z/p.
Week 04  main model: e <= log n; theta(n) >= n log 2 / 2; log n <= eps sqrt n; the first n at
         which c sqrt(log n#) exceeds log n.
"""
import cmath
import itertools
import math
import random

random.seed(20261219 + 4)
TOL = 1e-9
failures = []


def check(cond, label):
    if not cond:
        failures.append(label)


# ---------- linear algebra ----------
def matmul(A, B):
    k, m = len(B), len(B[0])
    return [[sum(A[i][t] * B[t][j] for t in range(k)) for j in range(m)] for i in range(len(A))]


def dagger(A):
    return [[A[j][i].conjugate() for j in range(len(A))] for i in range(len(A[0]))]


def eigvalsh(H, sweeps=100, tol=1e-14):
    """Hermitian eigenvalues via cyclic Jacobi on the real symmetric embedding."""
    n = len(H)
    N = 2 * n
    S = [[0.0] * N for _ in range(N)]
    for i in range(n):
        for j in range(n):
            a, b = H[i][j].real, H[i][j].imag
            S[i][j] = S[i + n][j + n] = a
            S[i][j + n] = -b
            S[i + n][j] = b
    for _ in range(sweeps):
        if sum(S[i][j] ** 2 for i in range(N) for j in range(N) if i != j) < tol:
            break
        for p in range(N - 1):
            for q in range(p + 1, N):
                if abs(S[p][q]) < 1e-300:
                    continue
                th = (S[q][q] - S[p][p]) / (2 * S[p][q])
                t = math.copysign(1.0, th) / (abs(th) + math.sqrt(th * th + 1))
                c = 1 / math.sqrt(t * t + 1)
                s = t * c
                for k in range(N):
                    a, b = S[k][p], S[k][q]
                    S[k][p], S[k][q] = c * a - s * b, s * a + c * b
                for k in range(N):
                    a, b = S[p][k], S[q][k]
                    S[p][k], S[q][k] = c * a - s * b, s * a + c * b
    return sorted(S[i][i] for i in range(N))[::2]


def vn_entropy(rho):
    return sum(-x * math.log(x) for x in eigvalsh(rho) if x > 1e-15)


def rand_c():
    return complex(random.gauss(0, 1), random.gauss(0, 1))


def rand_unit(n):
    v = [rand_c() for _ in range(n)]
    nv = math.sqrt(sum(abs(z) ** 2 for z in v))
    return [z / nv for z in v]


def rand_density(n, rank):
    G = [[rand_c() for _ in range(rank)] for _ in range(n)]
    R = matmul(G, dagger(G))
    t = sum(R[i][i] for i in range(n)).real
    return [[R[i][j] / t for j in range(n)] for i in range(n)]


def outer(psi):
    return [[a * b.conjugate() for b in psi] for a in psi]


# ---------- multi-site states ----------
def configs(dims):
    return list(itertools.product(*[range(d) for d in dims]))


def site_marg(rho, dims, o):
    cs = configs(dims)
    M = [[0j] * dims[o] for _ in range(dims[o])]
    for i, x in enumerate(cs):
        for j, y in enumerate(cs):
            if all(x[k] == y[k] for k in range(len(dims)) if k != o):
                M[x[o]][y[o]] += rho[i][j]
    return M


def site_marg_pure(psi, dims, o):
    """Marginal of |psi><psi| on site o, computed from the vector (cheaper)."""
    cs = configs(dims)
    groups = {}
    for i, x in enumerate(cs):
        groups.setdefault(x[:o] + x[o + 1:], []).append((x[o], psi[i]))
    M = [[0j] * dims[o] for _ in range(dims[o])]
    for entries in groups.values():
        for s, a in entries:
            for t, b in entries:
                M[s][t] += a * b.conjugate()
    return M


def multi_info(rho, dims):
    return sum(vn_entropy(site_marg(rho, dims, o)) for o in range(len(dims))) - vn_entropy(rho)


def multi_info_pure(psi, dims):
    return sum(vn_entropy(site_marg_pure(psi, dims, o)) for o in range(len(dims)))


def primes_le(n):
    return [p for p in range(2, n + 1) if all(p % q for q in range(2, int(p ** 0.5) + 1))]


def crt(k, mods):
    return tuple(k % a for a in mods)


# =====================================================================================
print("Week 01")
# CRT isometry <crt phi, crt chi> = <phi, chi>, and the CRT is a bijection
for mods in [(2, 3, 5), (3, 4, 5), (4, 9, 5, 7)]:
    m = math.prod(mods)
    images = {crt(k, mods) for k in range(m)}
    check(len(images) == m, "CRT bijection %s" % (mods,))
    worst = 0.0
    for _ in range(20):
        phi = [rand_c() for _ in range(m)]
        chi = [rand_c() for _ in range(m)]
        lhs = sum(phi[k].conjugate() * chi[k] for k in range(m))
        # transport to the tensor-product index set and take the inner product there
        idx = {crt(k, mods): k for k in range(m)}
        rhs = sum(phi[idx[x]].conjugate() * chi[idx[x]] for x in configs(mods))
        worst = max(worst, abs(lhs - rhs))
    check(worst < TOL, "CRT isometry %s" % (mods,))
    print("  CRT %s (m = %d): bijective, max |<phi,chi> - <U phi,U chi>| = %.1e" % (mods, m, worst))

# product vectors: every site marginal is pure; GHZ: every site marginal has entropy log 2
dims = (2, 3, 5)
worst_prod = 0.0
for _ in range(10):
    phis = [rand_unit(d) for d in dims]
    psi = [math.prod(phis[o][x[o]] for o in range(3)) for x in configs(dims)]
    worst_prod = max(worst_prod, multi_info_pure(psi, dims))
check(worst_prod < 1e-7, "product vector DeltaI = 0")
print("  product vectors on %s: max DeltaI = %.1e (claim 0)" % (dims, worst_prod))
for n in [3, 5, 7]:
    ps = primes_le(n)
    psi = [(1 / math.sqrt(2)) if (all(v == 0 for v in x) or all(v == 1 for v in x)) else 0
           for x in configs(ps)]
    ents = [vn_entropy(site_marg_pure(psi, ps, o)) for o in range(len(ps))]
    dev = max(abs(s - math.log(2)) for s in ents)
    check(dev < 1e-7, "GHZ marginals n=%d" % n)
    print("  GHZ on primes <= %d: max |S(rho_p) - log 2| = %.1e, e = %.6f (log 2 = %.6f)"
          % (n, dev, sum(ents) / len(ps), math.log(2)))

# =====================================================================================
print("Week 02")


def quot(psi, a, b):
    """(r_{a<-b} psi)(y) = sum over x = y mod a."""
    out = [0j] * a
    for x in range(b):
        out[x % a] += psi[x]
    return out


worst = 0.0
for a, b, c in [(2, 4, 12), (3, 6, 30), (2, 6, 36), (5, 10, 20)]:
    for _ in range(5):
        psi = [rand_c() for _ in range(c)]
        lhs = quot(quot(psi, b, c), a, b)
        rhs = quot(psi, a, c)
        worst = max(worst, max(abs(u - v) for u, v in zip(lhs, rhs)))
check(worst < TOL, "quotMap_comp")
print("  quotMap_comp: max deviation %.1e" % worst)

worst = 0.0
for a, c in [(2, 3), (3, 5), (4, 9), (5, 7)]:
    idx = {crt(k, (a, c)): k for k in range(a * c)}
    for _ in range(5):
        psi = [rand_c() for _ in range(a * c)]
        lhs = quot(psi, a, a * c)
        rhs = [sum(psi[idx[(y, z)]] for z in range(c)) for y in range(a)]
        worst = max(worst, max(abs(u - v) for u, v in zip(lhs, rhs)))
check(worst < TOL, "quotMap_eq_sum_crt")
print("  quotMap = id (x) <1| under CRT: max deviation %.1e" % worst)


def conj_reduce(rho, a, c):
    return [[sum(rho[y * c + z][yp * c + zp] for z in range(c) for zp in range(c))
             for yp in range(a)] for y in range(a)]


def ptrace(rho, a, c):
    return [[sum(rho[y * c + z][yp * c + z] for z in range(c)) for yp in range(a)]
            for y in range(a)]


agree = disagree_ok = 0
for a, c in [(2, 2), (2, 3), (3, 2)]:
    for trial in range(40):
        if trial % 2 == 0:
            rho = rand_density(a * c, 1 + trial % (a * c))
        else:
            # diagonal in the second factor: zero every entry with z != z'
            r = rand_density(a * c, a * c)
            rho = [[r[i][j] if i % c == j % c else 0j for j in range(a * c)] for i in range(a * c)]
        R, P = conj_reduce(rho, a, c), ptrace(rho, a, c)
        eq = max(abs(R[y][yp] - P[y][yp]) for y in range(a) for yp in range(a)) < 1e-10
        offs = [abs(sum(rho[y * c + z][yp * c + zp] for z in range(c) for zp in range(c)
                        if z != zp)) for y in range(a) for yp in range(a)]
        cond = max(offs) < 1e-10
        check(eq == cond, "conjReduce_eq_ptrace_iff")
        agree += eq == cond
        if not eq:
            disagree_ok += 1
print("  conjReduce = ptrace <=> off-diagonal sums vanish: %d/%d consistent, %d strict cases"
      % (agree, 120, disagree_ok))

# cover graph: edges a -> a p (p prime, a p <= N); reachability = divisibility
for N in [30, 60]:
    reach = {a: {a} for a in range(1, N + 1)}
    changed = True
    while changed:
        changed = False
        for a in range(1, N + 1):
            new = set(reach[a])
            for b in reach[a]:
                for p in primes_le(N):
                    if b * p <= N:
                        new.add(b * p)
            if new != reach[a]:
                reach[a], changed = new, True
    bad = [(a, b) for a in range(1, N + 1) for b in range(1, N + 1)
           if (b in reach[a]) != (b % a == 0)]
    check(not bad, "dvd_iff_reflTransGen N=%d" % N)
    print("  cover graph N = %d: reachability = divisibility on all %d pairs (mismatches %d)"
          % (N, N * N, len(bad)))

worst = 0.0
for a, b, L in [(4, 6, 12), (4, 9, 36), (6, 10, 30), (8, 12, 24)]:
    g = math.gcd(a, b)
    for _ in range(5):
        psi = [rand_c() for _ in range(L)]
        lhs = quot(quot(psi, a, L), g, a)
        rhs = quot(quot(psi, b, L), g, b)
        worst = max(worst, max(abs(u - v) for u, v in zip(lhs, rhs)))
check(worst < TOL, "quotMap_gcd_comm")
print("  gcd factorisation r_{g<-a} r_{a<-L} = r_{g<-b} r_{b<-L}: max deviation %.1e" % worst)

# =====================================================================================
print("Week 03")
for dims in [(2, 2), (2, 3), (2, 2, 2), (2, 3, 2), (3, 3)]:
    n = math.prod(dims)
    lo, up_gap, e_gap = float("inf"), float("inf"), float("inf")
    for trial in range(30):
        rank = [1, 2, n][trial % 3]
        rho = rand_density(n, rank)
        dI = multi_info(rho, dims)
        e = dI / len(dims)
        lo = min(lo, dI)
        up_gap = min(up_gap, sum(math.log(d) for d in dims) - dI)
        e_gap = min(e_gap, math.log(max(dims)) - e)
    check(lo > -TOL and up_gap > -TOL and e_gap > -TOL, "DeltaI bounds %s" % (dims,))
    print("  %-10s min DeltaI = %.4f, min(sum log d - DeltaI) = %.4f, min(log max d - e) = %.4f"
          % (dims, lo, up_gap, e_gap))

bad = 0
for p in [2, 3, 5, 7, 11, 13]:
    for r in range(0, 4):
        if any(pow(x, p ** r, p) != x for x in range(p)):
            bad += 1
check(bad == 0, "frobenius")
print("  Frobenius x -> x^(p^r) is the identity on Z/p for p <= 13, r <= 3: violations %d" % bad)

# =====================================================================================
print("Week 04: extremal search for sup e with local dimension <= D")


def hill_climb(dims, steps):
    n = math.prod(dims)
    psi = rand_unit(n)
    best = multi_info_pure(psi, dims) / len(dims)
    scale = 0.5
    for _ in range(steps):
        cand = [z + scale * rand_c() for z in psi]
        nv = math.sqrt(sum(abs(z) ** 2 for z in cand))
        cand = [z / nv for z in cand]
        val = multi_info_pure(cand, dims) / len(dims)
        if val > best:
            psi, best = cand, val
        else:
            scale *= 0.97
            if scale < 1e-3:
                scale = 0.3
    return best


for dims in [(2, 2), (2, 2, 2), (3, 3), (2, 3), (2, 2, 3)]:
    D = max(dims)
    best = max(hill_climb(dims, 250) for _ in range(2))
    check(best <= math.log(D) + 1e-9, "sup e <= log D %s" % (dims,))
    print("  %-10s pure-state search: max e = %.6f, log D = %.6f, gap %.2e"
          % (dims, best, math.log(D), math.log(D) - best))
print("  (search restricted to pure states, heuristic only; GHZ_D attains e = log D exactly for "
      "equal dimensions D, so the bound e <= log D is attained there)")

print("Week 04: main model m = n#, local dimensions p <= n")
LIMIT = 2 * 10 ** 6
sieve = bytearray([1]) * (LIMIT + 1)
sieve[0] = sieve[1] = 0
for i in range(2, int(LIMIT ** 0.5) + 1):
    if sieve[i]:
        sieve[i * i::i] = bytearray(len(range(i * i, LIMIT + 1, i)))
ps = sieve
theta = 0.0
first_fail_theta = None
eps_list = [0.5, 0.1]
last_bad_log = {eps: None for eps in eps_list}
for n in range(1, 200001):
    if ps[n]:
        theta += math.log(n)
    if n >= 2 and theta < n * math.log(2) / 2 and first_fail_theta is None:
        first_fail_theta = n
    for eps in eps_list:
        if n >= 1 and math.log(n) > eps * math.sqrt(n):
            last_bad_log[eps] = n
check(first_fail_theta is None, "theta(n) >= n log2 / 2 on [2, 2e5]")
print("  theta(n) >= n log 2 / 2 for every 2 <= n <= 200000: %s (theta(200000)/200000 = %.4f)"
      % (first_fail_theta is None, theta / 200000))
for eps in eps_list:
    print("  log n <= %.1f sqrt n holds for all n in (%s, 200000]" % (eps, last_bad_log[eps]))

print("  first n with c sqrt(log n#) > log n (so e(rho_n) <= log n < c sqrt(log n#)):")
for c in [1.0, 0.3, 0.1, 0.03]:
    th, hit = 0.0, None
    for n in range(2, LIMIT + 1):
        if ps[n]:
            th += math.log(n)
        if c * math.sqrt(th) > math.log(n):
            hit = n
            break
    print("    c = %-5s n = %s" % (c, hit))

print("  GHZ on the main model, e = log 2 (bounded) while log n# grows:")
for n in [3, 5, 7, 11]:
    pl = primes_le(n)
    # GHZ marginals from the support {0...0, 1...1}: diag(1/2, 1/2, 0, ...)
    M = [[0j] * pl[0] for _ in range(pl[0])]
    M[0][0] = M[1][1] = 0.5
    e = vn_entropy(M)
    print("    n = %2d: |O| = %d, log n# = %.3f, e = %.6f, log n = %.3f"
          % (n, len(pl), sum(math.log(p) for p in pl), e, math.log(n)))

print()
print("counterexamples found: %d" % len(failures))
for f in failures:
    print("  FAIL", f)

#!/usr/bin/env python3
"""Month 07 Week 01 numeric cross-check (not evidence): CRT tensor model for M = 6 and M = 30.

For M = p_1 ... p_r squarefree, k <-> (k mod p_i)_i identifies l^2(Z/M) with (x)_i l^2(Z/p_i).
For a few vectors psi on Z/M we compute, for every single-site cut {p} | rest, the reduced state
rho_p = Psi Psi^T (Psi the d_p x (M/d_p) reshaping), its eigenvalues (Jacobi), its entropy
S = -sum l log l and its rank. A pure state is a product over all sites iff every single-site
cut has rank 1. Standard library only.
"""
import math

def crt(k, primes):
    return tuple(k % p for p in primes)

def jacobi_eigenvalues(a, tol=1e-14, sweeps=100):
    n = len(a)
    a = [row[:] for row in a]
    for _ in range(sweeps):
        off = sum(a[i][j] ** 2 for i in range(n) for j in range(n) if i != j)
        if off < tol:
            break
        for p in range(n):
            for q in range(p + 1, n):
                if abs(a[p][q]) < 1e-300:
                    continue
                theta = (a[q][q] - a[p][p]) / (2 * a[p][q])
                t = (1 if theta >= 0 else -1) / (abs(theta) + math.sqrt(theta * theta + 1))
                c = 1 / math.sqrt(t * t + 1)
                s = t * c
                for k in range(n):
                    akp, akq = a[k][p], a[k][q]
                    a[k][p], a[k][q] = c * akp - s * akq, s * akp + c * akq
                for k in range(n):
                    apk, aqk = a[p][k], a[q][k]
                    a[p][k], a[q][k] = c * apk - s * aqk, s * apk + c * aqk
    return sorted((a[i][i] for i in range(n)), reverse=True)

def single_site_marginal(psi, primes, idx):
    """rho_p for the site primes[idx]; psi indexed by k in Z/M (real amplitudes)."""
    d = primes[idx]
    rho = [[0.0] * d for _ in range(d)]
    M = len(psi)
    rest = {}
    for k in range(M):
        x = crt(k, primes)
        key = x[:idx] + x[idx + 1:]
        rest.setdefault(key, {})[x[idx]] = psi[k]
    for col in rest.values():
        for u, cu in col.items():
            for v, cv in col.items():
                rho[u][v] += cu * cv
    return rho

def entropy(eigs):
    return -sum(l * math.log(l) for l in eigs if l > 1e-15)

def normalise(v):
    n = math.sqrt(sum(x * x for x in v))
    return [x / n for x in v]

def report(name, psi, primes):
    print(f"  state {name}: support {[k for k, x in enumerate(psi) if abs(x) > 1e-15]}")
    product = True
    for i, p in enumerate(primes):
        eigs = jacobi_eigenvalues(single_site_marginal(psi, primes, i))
        rank = sum(1 for l in eigs if l > 1e-12)
        product &= rank == 1
        print(f"    site p={p}: eigenvalues {[round(l, 6) for l in eigs]}, rank {rank}, "
              f"S = {entropy(eigs):.6f} (log 2 = {math.log(2):.6f})")
    print(f"    product over all sites: {product}")

for primes in ([2, 3], [2, 3, 5]):
    M = math.prod(primes)
    print(f"M = {M} = {' * '.join(map(str, primes))}")
    table = [crt(k, primes) for k in range(M)]
    if M <= 6:
        print("  CRT table:", ", ".join(f"{k}->{t}" for k, t in enumerate(table)))
    print(f"  CRT bijective: {len(set(table)) == M}")
    coprime = normalise([1.0 if math.gcd(k, M) == 1 else 0.0 for k in range(M)])
    report("coprime indicator", coprime, primes)
    ghz = normalise([1.0 if k in (0, 1) else 0.0 for k in range(M)])
    report("(|0>+|1>)/sqrt2 (interval L=2)", ghz, primes)
    interval3 = normalise([1.0 if k < 3 else 0.0 for k in range(M)])
    report("interval L=3", interval3, primes)
    print()

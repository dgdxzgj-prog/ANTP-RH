#!/usr/bin/env python3
"""Finite prime tensor network, three qubits.

Local factors are C^2 for primes 2, 3 and 5. The basis index is
a + 2*b + 4*c with a, b, c in {0, 1}. States in the search are the
equal superpositions of every nonempty subset of this basis (255 states).

Entanglement entropy is the von Neumann entropy in bits of a reduced
density matrix. Pairwise mutual information is S(i)+S(j)-S(ij).
An edge is a pair whose mutual information exceeds 1e-8.
"""

import math

TOL = 1e-8


def basis_index(a, b, c):
    return a + 2 * b + 4 * c


def equal_superposition(mask):
    bits = [i for i in range(8) if mask & (1 << i)]
    amp = 1.0 / math.sqrt(len(bits))
    return [amp if i in bits else 0.0 for i in range(8)], bits


def psi_at(psi, a, b, c):
    return psi[basis_index(a, b, c)]


def reduced_one(psi, which):
    rho = [[0.0, 0.0], [0.0, 0.0]]
    for a in (0, 1):
        for ap in (0, 1):
            acc = 0.0
            for b in (0, 1):
                for c in (0, 1):
                    left = (a, b, c)
                    right = (ap, b, c)
                    if which == 1:
                        left = (b, a, c)
                        right = (b, ap, c)
                    elif which == 2:
                        left = (b, c, a)
                        right = (b, c, ap)
                    acc += psi_at(psi, *left) * psi_at(psi, *right)
            rho[a][ap] = acc
    return rho


def reduced_pair(psi, drop):
    rho = [[0.0] * 4 for _ in range(4)]
    for i in range(4):
        for j in range(4):
            acc = 0.0
            for t in (0, 1):
                if drop == 2:
                    left = (i % 2, i // 2, t)
                    right = (j % 2, j // 2, t)
                elif drop == 1:
                    left = (i % 2, t, i // 2)
                    right = (j % 2, t, j // 2)
                else:
                    left = (t, i % 2, i // 2)
                    right = (t, j % 2, j // 2)
                acc += psi_at(psi, *left) * psi_at(psi, *right)
            rho[i][j] = acc
    return rho


def eigvals_2(rho):
    p, q = rho[0][0], rho[0][1]
    r = rho[1][1]
    tr = p + r
    det = p * r - q * q
    disc = max(tr * tr - 4 * det, 0.0)
    root = math.sqrt(disc)
    return (tr + root) / 2, (tr - root) / 2


def jacobi_eigvals(matrix):
    a = [row[:] for row in matrix]
    n = len(a)
    for _ in range(80):
        p, q, best = 0, 1, 0.0
        for i in range(n):
            for j in range(i + 1, n):
                if abs(a[i][j]) > best:
                    best = abs(a[i][j])
                    p, q = i, j
        if best < 1e-15:
            break
        if abs(a[p][p] - a[q][q]) < 1e-15:
            angle = math.pi / 4
        else:
            angle = 0.5 * math.atan2(2 * a[p][q], a[q][q] - a[p][p])
        c, s = math.cos(angle), math.sin(angle)
        for k in range(n):
            if k != p and k != q:
                aik, aqk = a[p][k], a[q][k]
                a[p][k] = c * aik - s * aqk
                a[k][p] = a[p][k]
                a[q][k] = s * aik + c * aqk
                a[k][q] = a[q][k]
        app, aqq, apq = a[p][p], a[q][q], a[p][q]
        a[p][p] = c * c * app - 2 * s * c * apq + s * s * aqq
        a[q][q] = s * s * app + 2 * s * c * apq + c * c * aqq
        a[p][q] = 0.0
        a[q][p] = 0.0
    return [a[i][i] for i in range(n)]


def entropy(eigs):
    total = 0.0
    for lam in eigs:
        if lam > 1e-12:
            total -= lam * math.log2(lam)
    return total


def analyze(psi):
    singles = []
    for which in range(3):
        eigs = eigvals_2(reduced_one(psi, which))
        singles.append(entropy(eigs))
    pairs = {}
    pair_of_drop = {2: (0, 1), 1: (0, 2), 0: (1, 2)}
    for drop, pair in pair_of_drop.items():
        eigs = jacobi_eigvals(reduced_pair(psi, drop))
        pairs[pair] = entropy(eigs)
    mis = {}
    for i, j in ((0, 1), (0, 2), (1, 2)):
        mis[(i, j)] = singles[i] + singles[j] - pairs[(i, j)]
    edges = frozenset(pair for pair, value in mis.items() if value > TOL)
    return singles, pairs, mis, edges, sum(mis.values())


def report_state(name, mask):
    psi, bits = equal_superposition(mask)
    singles, pairs, mis, edges, total = analyze(psi)
    print(f"{name} basis={bits}")
    print(f"  S={[round(s, 10) for s in singles]}")
    print(f"  Sij={[round(pairs[p], 10) for p in ((0, 1), (0, 2), (1, 2))]}")
    print(f"  I={[round(mis[p], 10) for p in ((0, 1), (0, 2), (1, 2))]}")
    print(f"  edges={sorted(edges)} sumI={round(total, 10)}")
    return edges, total


def main():
    report_state("product |000>", 1 << 0)
    report_state("Bell_23 |000>+|110>", (1 << 0) | (1 << basis_index(1, 1, 0)))
    report_state("GHZ |000>+|111>", (1 << 0) | (1 << basis_index(1, 1, 1)))
    report_state("W |100>+|010>+|001>", (1 << 1) | (1 << 2) | (1 << 4))

    records = []
    for mask in range(1, 256):
        psi, bits = equal_superposition(mask)
        _, _, _, edges, total = analyze(psi)
        records.append((mask, tuple(bits), edges, total))

    counterexamples = []
    for i, a in enumerate(records):
        for b in records[i + 1 :]:
            if a[2] < b[2] and a[3] > b[3] + 1e-6:
                counterexamples.append((a, b, a[3] - b[3]))
            elif b[2] < a[2] and b[3] > a[3] + 1e-6:
                counterexamples.append((b, a, b[3] - a[3]))
    counterexamples.sort(key=lambda item: -item[2])
    print(f"states={len(records)} counterexamples={len(counterexamples)}")
    for item in counterexamples[:5]:
        low, high, gap = item
        print(
            f"  fewer edges basis={low[1]} edges={sorted(low[2])} sumI={low[3]:.6f}"
        )
        print(
            f"  more edges  basis={high[1]} edges={sorted(high[2])} sumI={high[3]:.6f} gap={gap:.6f}"
        )


if __name__ == "__main__":
    main()

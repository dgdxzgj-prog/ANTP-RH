#!/usr/bin/env python3
"""Numerical sanity checks for Research/MonthlyPlans/Month12/R8_Intake.md.

Finite samples only; none of these checks is a proof.

(a) Lemma A.1: distinct primes p, p' <= N have |log p' - log p - k log q| > 1/(4N) for all k.
(b) Mertens window: sum_{Y < p <= Y b^2} log p / p >= 2 log b - 4.
(c) Proposition B: int_I F(tau) dtau = int_C rho_I(c) dc on a random fragmented fundamental band.
(d) Proposition A (toy scale): the slot construction gives a fundamental band and captures every
    prime of P* for every shift |tau - tau0| <= eps0.
(e) S-1 (b): det(p_i^{k_j}) = prod p_i^{k_1} * V(p) * S with S a positive integer, and the factors
    p_j - p_i of V that involve the node p_i are prime to p_i (other factors of V may be divisible
    by p_i, e.g. nodes 3, 5, 103: 5 | 103 - 3).
"""

import bisect
import math
import random
from fractions import Fraction

random.seed(20261221)
FAIL = []


def check(name, ok, detail=""):
    print(("ok   " if ok else "FAIL ") + name + (("  " + detail) if detail else ""))
    if not ok:
        FAIL.append(name)


def primes_upto(n):
    s = bytearray([1]) * (n + 1)
    s[0] = s[1] = 0
    for i in range(2, int(n ** 0.5) + 1):
        if s[i]:
            s[i * i :: i] = bytearray(len(s[i * i :: i]))
    return [i for i in range(n + 1) if s[i]]


PR = primes_upto(10 ** 7)


# (a) separation of log p modulo log q
def min_circular_gap(N, q):
    B = math.log(q)
    r = sorted(math.log(p) % B for p in PR if p <= N)
    gaps = [r[i + 1] - r[i] for i in range(len(r) - 1)] + [r[0] + B - r[-1]]
    return min(gaps)


for q in (2, 3, 5, 10, 1009):
    for N in (10 ** 4, 10 ** 5, 10 ** 6):
        g = min_circular_gap(N, q)
        check("(a) q=%d N=%d" % (q, N), g > 1 / (4 * N), "min gap * N = %.3f" % (g * N))


# (b) Mertens window lower bound
def theta_sum(lo, hi):
    return sum(math.log(p) / p for p in PR if lo < p <= hi)


for Y in (2, 10, 100, 1000, 10 ** 4, 10 ** 5):
    for b in (2, 3, 5, 10, 30):
        if Y * b * b > 10 ** 7:
            continue
        s = theta_sum(Y, Y * b * b)
        check("(b) Y=%d b=%d" % (Y, b), s >= 2 * math.log(b) - 4, "sum=%.4f, 2log b-4=%.4f" % (s, 2 * math.log(b) - 4))


# (c) Proposition B: averaging identity on a random fragmented band
def overlap(a1, b1, a2, b2):
    return max(0.0, min(b1, b2) - max(a1, a2))


def prop_b_trial(q, X, logb, nslots, I):
    B = math.log(q)
    cuts = sorted(random.uniform(0, B) for _ in range(nslots - 1))
    edges = [0.0] + cuts + [B]
    kmax = int(math.floor(logb / B)) - 1
    pieces = []
    for j in range(nslots):
        k = random.randint(-kmax - 1, kmax)
        a, c = edges[j] + k * B, edges[j + 1] + k * B
        if a < -logb or c > logb:
            a, c = edges[j], edges[j + 1]
        trim = 0.1 * (c - a)
        pieces.append((a + trim, c - trim))
    t1, t2 = I
    lo, hi = -logb - t2, logb - t1
    xs = [(math.log(p) - math.log(X), math.log(p) / p) for p in PR
          if lo <= math.log(p) - math.log(X) <= hi]
    rhs = 0.0
    for x, w in xs:
        for a, c in pieces:
            rhs += w * overlap(a, c, x + t1, x + t2)
    pieces.sort()
    starts = [a for a, _ in pieces]
    steps = 20000
    h = (t2 - t1) / steps
    lhs = 0.0
    for i in range(steps):
        tau = t1 + (i + 0.5) * h
        Fv = 0.0
        for x, w in xs:
            y = x + tau
            k = bisect.bisect_right(starts, y) - 1
            if k >= 0 and y <= pieces[k][1]:
                Fv += w
        lhs += Fv * h
    return lhs, rhs, len(xs)


for q, X, logb, ns, I in ((2, 300, 2.2, 40, (-0.3, 0.4)), (3, 500, 2.4, 25, (0.1, 0.9))):
    lhs, rhs, npr = prop_b_trial(q, X, logb, ns, I)
    check("(c) q=%d X=%d (%d primes)" % (q, X, npr), abs(lhs - rhs) <= 0.01 * max(1.0, abs(rhs)),
          "int F = %.5f, int rho = %.5f" % (lhs, rhs))


# (d) Proposition A at toy scale
def prop_a_toy(q, X, b, s0):
    B = math.log(q)
    logb = math.log(b)
    U = X * b * b
    g0 = 1.0 / (4 * U)
    eps0 = g0 / 4
    tau0 = math.log(s0)
    Pstar = [p for p in PR if p <= U and -logb + g0 <= math.log(p) - math.log(X) + tau0 <= logb - g0]
    slots = [(math.log(p) - math.log(X) + tau0 - g0 / 2, math.log(p) - math.log(X) + tau0 + g0 / 2) for p in Pstar]
    res = sorted(((a % B), (a % B) + g0) for a, _ in slots)
    disjoint = all(res[i][1] < res[i + 1][0] for i in range(len(res) - 1)) and (res[-1][1] - B < res[0][0])
    covered = sum(c - a for a, c in slots)
    filler = B - covered
    ok_inside = all(-logb <= a and c <= logb for a, c in slots)
    captured = True
    for t in (-eps0, -eps0 / 2, 0.0, eps0 / 2, eps0):
        for p, (a, c) in zip(Pstar, slots):
            y = math.log(p) - math.log(X) + tau0 + t
            if not (a + g0 / 4 <= y + 1e-15 and y <= c - g0 / 4 + 1e-15):
                captured = False
    total = sum((1 - 1 / p) * math.log(p) / p for p in Pstar)
    return disjoint, ok_inside, filler > 0, captured, total, len(Pstar)


for q, X, b, s0 in ((2, 1000, 8, 1.0), (3, 2000, 10, 0.5), (5, 500, 12, 3.0)):
    disjoint, inside, fill, captured, total, n = prop_a_toy(q, X, b, s0)
    check("(d) q=%d X=%d b=%d" % (q, X, b), disjoint and inside and fill and captured,
          "|P*|=%d, sum w0 over P* = %.3f, log q = %.3f" % (n, total, math.log(q)))


# (e) generalized Vandermonde with prime nodes
def det_int(M):
    M = [[Fraction(x) for x in row] for row in M]
    n = len(M)
    d = Fraction(1)
    for i in range(n):
        piv = next((r for r in range(i, n) if M[r][i] != 0), None)
        if piv is None:
            return 0
        if piv != i:
            M[i], M[piv] = M[piv], M[i]
            d = -d
        d *= M[i][i]
        for r in range(i + 1, n):
            f = M[r][i] / M[i][i]
            for c in range(i, n):
                M[r][c] -= f * M[i][c]
    assert d.denominator == 1
    return int(d)


def vp(n, p):
    n = abs(n)
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


small = PR[:30]
for trial in range(40):
    D = random.randint(2, 5)
    nodes = sorted(random.sample(small, D))
    ks = sorted(random.sample(range(0, 9), D))
    Delta = det_int([[p ** k for k in ks] for p in nodes])
    V = 1
    for i in range(D):
        for j in range(i + 1, D):
            V *= nodes[j] - nodes[i]
    row = 1
    for p in nodes:
        row *= p ** ks[0]
    S, r = divmod(Delta, row * V)
    own = all(vp(nodes[j] - nodes[i], nodes[i]) == 0 for i in range(D) for j in range(D) if j != i)
    ok = r == 0 and S >= 1 and own
    if not ok:
        check("(e) nodes=%s ks=%s" % (nodes, ks), False)
        break
else:
    check("(e) 40 random prime-node generalized Vandermonde determinants", True)

print()
print("failures:", len(FAIL))

"""Numeric checks for Research/MonthlyPlans/Month12/R8_Reductions.md (week 2).

Not a proof.  Finite samples only, except item (a), which evaluates the finite
sum and the closed-form tail bound used in Lemma M (Python decimal,
50 digits).

(a) Lemma M constant: c = sum_p log p / (p(p-1)) < 1 via primes <= 13 plus the
    integral tail bound log(13)/12 + log(13/12).
(b) Lemma M: |sum_{p<=x} log p/p - log x| <= 2 for x in [2, 2*10^6]
    (checked at every integer and just below every prime).
(c) Prop 7(a) correction: phi_1 = 1, phi_2 = x^2 gives S = x1 + x2.
(d) Lemma 7.1 (Descartes / generalized Vandermonde nonzero) and integrality of
    Delta / (prod p_i^{k_1} * V): random prime nodes and exponents.
(e) Lemma 8.1 (pigeonhole Siegel): for random index-Q sublattices of Z^M given by
    F(n0) = 0 mod Q, a nonzero vector with sup-norm <= Q^{1/M} exists (search).
(f) Legendre formula vs. direct valuation of n!.
(g) Lemma M step 5' (added after week-2 review): exact rational recomputation
    (fractions.Fraction, no rounding) of the six series upper bounds
    Sigma_K(u) + R_K(u) for log((1+u)/(1-u)), the rational upper bounds
    l_2..l_13, c^+ = 2120355253/2145000000 < 0.9886, and 1 + c^+ + 2 l_2 < 3.38.
    This mechanically re-checks the hand rational computation; it does not
    replace it.  Item (a) is kept as a cross-check only.
"""

import bisect
import itertools
import math
import random

from decimal import Decimal, getcontext

getcontext().prec = 50


def mlog(x):
    return Decimal(x).ln()


def primes_upto(n):
    sieve = bytearray([1]) * (n + 1)
    sieve[0] = sieve[1] = 0
    for i in range(2, int(n ** 0.5) + 1):
        if sieve[i]:
            sieve[i * i :: i] = bytearray(len(sieve[i * i :: i]))
    return [i for i in range(n + 1) if sieve[i]]


failures = 0


def report(ok, msg):
    global failures
    print(("ok   " if ok else "FAIL ") + msg)
    if not ok:
        failures += 1


# (a)
small = [2, 3, 5, 7, 11, 13]
head = sum(mlog(p) / Decimal(p * (p - 1)) for p in small)
tail = mlog(13) / 12 + (Decimal(13) / 12).ln()
c_bound = head + tail
report(c_bound < 1, f"(a) head={f'{head:.12f}'} tail<={f'{tail:.12f}'} c<={f'{c_bound:.12f}'} < 1")
P_all = primes_upto(10 ** 6)
c_partial = sum(mlog(p) / Decimal(p * (p - 1)) for p in P_all[:2000])
report(c_partial < c_bound, f"(a) partial sum over first 2000 primes = {f'{c_partial:.10f}'} (consistent)")

# (b)
# On [n, n+1) the prime sum is constant S(n), so sup(S - log x) = S(n) - log n
# and inf(S - log x) = S(n) - log(n+1).
N = 2 * 10 ** 6
is_p = bytearray(N + 2)
for p in primes_upto(N + 1):
    is_p[p] = 1
S = 0.0
worst_hi = -1e9
worst_lo = 1e9
for n in range(2, N + 1):
    if is_p[n]:
        S += math.log(n) / n
    worst_hi = max(worst_hi, S - math.log(n))
    worst_lo = min(worst_lo, S - math.log(n + 1))
report(worst_hi <= 2 and worst_lo >= -2,
       f"(b) x in [2,{N}]: max(S-log x)={worst_hi:.4f}, min(S-log x)={worst_lo:.4f}")

# (c)
x1, x2 = 3, 7
delta = x2 ** 2 - x1 ** 2
V = x2 - x1
report(delta % V == 0 and delta // V == x1 + x2,
       f"(c) det[[1,x1^2],[1,x2^2]] / (x2-x1) = {delta // V} = x1+x2 (not a product of leading coefficients)")


# (d)
def det_int(M):
    M = [row[:] for row in M]
    n = len(M)
    sign = 1
    prev = 1
    for k in range(n - 1):
        if M[k][k] == 0:
            for r in range(k + 1, n):
                if M[r][k] != 0:
                    M[k], M[r] = M[r], M[k]
                    sign = -sign
                    break
            else:
                return 0
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                M[i][j] = (M[i][j] * M[k][k] - M[i][k] * M[k][j]) // prev
        prev = M[k][k]
    return sign * M[n - 1][n - 1]


rng = random.Random(20261221)
plist = primes_upto(400)
bad = 0
for t in range(60):
    D = rng.randint(2, 5)
    nodes = sorted(rng.sample(plist, D))
    ks = sorted(rng.sample(range(0, 9), D))
    M = [[p ** k for k in ks] for p in nodes]
    dlt = det_int(M)
    Vp = 1
    for i in range(D):
        for j in range(i + 1, D):
            Vp *= nodes[j] - nodes[i]
    pref = 1
    for p in nodes:
        pref *= p ** ks[0]
    if dlt == 0 or dlt % (pref * Vp) != 0 or dlt // (pref * Vp) <= 0:
        bad += 1
report(bad == 0, f"(d) 60 generalized Vandermonde: nonzero, divisible by prod p^k1 * V, positive quotient ({bad} bad)")

# (e)
bad = 0
for t in range(40):
    Mdim = rng.randint(2, 4)
    Q = rng.choice([30, 77, 210, 101, 1009, 2310])
    n0 = rng.randint(1, Q - 1)
    bound = int(math.floor(Q ** (1.0 / Mdim) + 1e-12))
    found = False
    for coeffs in itertools.product(range(-bound, bound + 1), repeat=Mdim):
        if any(coeffs) and sum(c * pow(n0, i, Q) for i, c in enumerate(coeffs)) % Q == 0:
            found = True
            break
    if not found:
        bad += 1
report(bad == 0, f"(e) 40 lattices F(n0)=0 mod Q: nonzero F with |coeff|<=floor(Q^(1/M)) found ({bad} bad)")


# (f)
def vp(n, p):
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


bad = 0
for n in range(1, 300):
    f = math.factorial(n)
    for p in [2, 3, 5, 7, 11, 13, 97, 293]:
        leg = 0
        pk = p
        while pk <= n:
            leg += n // pk
            pk *= p
        if leg != vp(f, p):
            bad += 1
report(bad == 0, f"(f) Legendre formula for n<300, 8 primes ({bad} bad)")

# (g)
from fractions import Fraction as Fr


def series_up(u, K):
    head = sum(2 * u ** (2 * k + 1) / (2 * k + 1) for k in range(K))
    return head + 2 * u ** (2 * K + 1) / ((2 * K + 1) * (1 - u * u))


rows = [  # (u, K, claimed decimal upper bound) for log((1+u)/(1-u))
    (Fr(1, 3), 4, Fr("0.693148")),   # log 2
    (Fr(1, 5), 2, Fr("0.405469")),   # log 3/2
    (Fr(1, 9), 2, Fr("0.223144")),   # log 5/4
    (Fr(1, 13), 2, Fr("0.154151")),  # log 7/6
    (Fr(1, 21), 1, Fr("0.095311")),  # log 11/10
    (Fr(1, 25), 1, Fr("0.080043")),  # log 13/12
]
ok_rows = all(series_up(u, K) <= d for u, K, d in rows)
print("    (g) exact Sigma_K(u)+R_K(u) = p/q vs claimed bound r/s (reduced); check p*s <= r*q:")
for u, K, d in rows:
    v = series_up(u, K)
    lhs = v.numerator * d.denominator
    rhs = d.numerator * v.denominator
    print(f"      u={u}, K={K}: {v.numerator}/{v.denominator} <= {d.numerator}/{d.denominator}"
          f"  [{lhs} <= {rhs}: {lhs <= rhs}]")
# the series bound really is an upper bound of the true log (cross-check, float)
ok_true = all(math.log((1 + u) / (1 - u)) < float(series_up(u, K)) for u, K, _ in rows)
a2, a32, a54, a76, a1110, a1312 = (d for _, _, d in rows)
l2 = a2
l3 = l2 + a32
l5 = 2 * l2 + a54
l7 = l2 + l3 + a76
l11 = l2 + l5 + a1110
l13 = 2 * l2 + l3 + a1312
claimed = [Fr("1.098617"), Fr("1.609440"), Fr("1.945916"), Fr("2.397899"), Fr("2.564956")]
ok_l = [l3, l5, l7, l11, l13] == claimed
cplus = l2 / 2 + l3 / 6 + l5 / 20 + l7 / 42 + l11 / 110 + l13 / 156 + l13 / 12 + a1312
ok_c = cplus == Fr(2120355253, 2145000000) and cplus < Fr("0.9886")
win = 1 + cplus + 2 * l2
ok_w = win == Fr(7238960173, 2145000000) and win < Fr("3.38")
report(ok_rows and ok_true and ok_l and ok_c and ok_w,
       f"(g) Lemma M step 5' exact rationals: c+ = {cplus} = {float(cplus):.8f} < 0.9886, "
       f"window {float(win):.6f} < 3.38")

print()
print(f"failures: {failures}")

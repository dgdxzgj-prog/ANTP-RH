#!/usr/bin/env python3
"""Month 10 Week 2 (B-1): numerical checks for the three candidate families.

Standard library only, exact integer / Fraction arithmetic.  Finite samples:
these checks support or refute the handwritten statements in
Research/Definitions/Month10_B1_Excess.md; they are not proofs.

Notation (Month10_SaturatedSlope.md): for a nonsingular square integer matrix
M of size n, G = |det M|, iota = log G / n, h = log max(1, max |M_ij|),
g2 = iota - h - (1/2) log n <= 0 (Hadamard), and g2^S = g2 - (1/n) log
(prime-to-S part of det M).
"""

from fractions import Fraction
from math import comb, log, gcd
import random


def det_exact(M):
    """Determinant of a square matrix over Q (Fraction-safe Gaussian elimination)."""
    A = [[Fraction(x) for x in row] for row in M]
    n = len(A)
    d = Fraction(1)
    for c in range(n):
        piv = next((r for r in range(c, n) if A[r][c] != 0), None)
        if piv is None:
            return Fraction(0)
        if piv != c:
            A[c], A[piv] = A[piv], A[c]
            d = -d
        d *= A[c][c]
        for r in range(c + 1, n):
            if A[r][c] != 0:
                f = A[r][c] / A[c][c]
                for k in range(c, n):
                    A[r][k] -= f * A[c][k]
    return d


def vp(x, p):
    """p-adic valuation of a nonzero integer or Fraction."""
    x = Fraction(x)
    assert x != 0
    a, b, v = abs(x.numerator), x.denominator, 0
    while a % p == 0:
        a //= p
        v += 1
    while b % p == 0:
        b //= p
        v -= 1
    return v


def height(M):
    return log(max(1, max(abs(x) for row in M for x in row)))


def slopes(M, S):
    """(iota, iota_S, h, g2, g2S) for a nonsingular square integer matrix."""
    n = len(M)
    D = det_exact(M)
    assert D != 0 and D.denominator == 1
    D = abs(D.numerator)
    iota = log(D) / n
    iota_S = sum(vp(D, p) * log(p) for p in S) / n
    h = height(M)
    return iota, iota_S, h, iota - h - 0.5 * log(n), iota_S - h - 0.5 * log(n)


# ---------------------------------------------------------------- check 1
def check_decomposition():
    """g2^S = -(Hadamard defect)/n - (prime-to-S part)/n for square nonsingular M."""
    rnd = random.Random(1)
    cases = fails = 0
    for _ in range(300):
        n = rnd.randint(1, 5)
        M = [[rnd.randint(-9, 9) for _ in range(n)] for _ in range(n)]
        D = det_exact(M)
        if D == 0:
            continue
        D = abs(D.numerator)
        S = [p for p in (2, 3, 5, 7) if rnd.random() < 0.5]
        _, _, h, g2, g2S = slopes(M, S)
        X = max(1, max(abs(x) for row in M for x in row))
        had_defect = n * log(X) + 0.5 * n * log(n) - log(D)
        rest = D
        for p in S:
            while rest % p == 0:
                rest //= p
        cases += 1
        if had_defect < -1e-9 or abs(g2S - (-had_defect / n - log(rest) / n)) > 1e-9:
            fails += 1
    print(f"check 1: g2^S = -(Hadamard defect + log prime-to-S part)/n, both terms >= 0: "
          f"{cases} cases, {fails} failures")


# ---------------------------------------------------------------- check 2
def kummer_matrix(p, k, r):
    return [[comb(i * p ** k, j) for j in range(1, r + 1)] for i in range(1, r + 1)]


def check_kummer():
    """det (C(i p^k, j))_{1<=i,j<=r} = p^{k r(r+1)/2}; g2^{p} = g2."""
    cases = fails = 0
    rows = []
    for p in (2, 3, 5, 7):
        for k in range(0, 5):
            for r in range(1, 7):
                M = kummer_matrix(p, k, r)
                D = det_exact(M)
                cases += 1
                if D != p ** (k * r * (r + 1) // 2):
                    fails += 1
                if p in (2, 3) and k in (1, 3) and r in (1, 2, 4, 6):
                    iota, iota_S, h, g2, g2S = slopes(M, [p])
                    rows.append((p, k, r, iota_S, h, g2, g2S))
    print(f"check 2: det(C(i p^k, j)) = p^(k r(r+1)/2): {cases} cases, {fails} failures")
    for p, k, r, iS, h, g2, g2S in rows:
        print(f"  p={p} k={k} r={r}: iota_p={iS:8.3f} h={h:8.3f} g2={g2:+8.3f} g2^S={g2S:+8.3f}")


# ---------------------------------------------------------------- check 3
def frob_vandermonde(p, k, xs):
    return [[x ** (p ** j) for j in range(k)] for x in xs]


def check_frobenius_vandermonde():
    """v_p det (x_i^{p^j}) >= k(k-1)/2; det > 0 for 0<x_1<...<x_k; g2 values."""
    cases = fails = 0
    rows = []
    for p in (2, 3, 5):
        for k in range(1, 5):
            if p ** (k - 1) > 30:
                continue
            for start in (1, 2):
                xs = list(range(start, start + k))
                M = frob_vandermonde(p, k, xs)
                D = det_exact(M)
                cases += 1
                if D <= 0 or vp(D, p) < k * (k - 1) // 2:
                    fails += 1
                if start == 1:
                    iota, iota_S, h, g2, g2S = slopes(M, [p])
                    rows.append((p, k, vp(D, p), k * (k - 1) // 2, iota, iota_S, h, g2, g2S))
    print(f"check 3: Frobenius-twisted Vandermonde, det>0 and v_p(det) >= k(k-1)/2: "
          f"{cases} cases, {fails} failures")
    for p, k, v, lb, iota, iS, h, g2, g2S in rows:
        print(f"  p={p} k={k}: v_p(det)={v:3d} (bound {lb:2d})  iota={iota:9.3f} iota_p={iS:7.3f} "
              f"h={h:9.3f} g2={g2:+9.3f} g2^S={g2S:+9.3f}")


# ---------------------------------------------------------------- check 4
def artin_hasse(p, N):
    """Coefficients a_0..a_N of E_p(x) = exp(sum_k x^{p^k}/p^k): n a_n = sum_{p^k<=n} a_{n-p^k}."""
    a = [Fraction(1)]
    for n in range(1, N + 1):
        s = Fraction(0)
        q = 1
        while q <= n:
            s += a[n - q]
            q *= p
        a.append(s / n)
    return a


def lcm(a, b):
    return a // gcd(a, b) * b


def check_artin_hasse_hankel():
    """Hankel matrices (a_{i+j}) of Artin-Hasse coefficients: p-integrality,
    nonvanishing, v_p of the determinant, and the integer normalisation."""
    print("check 4: Artin-Hasse Hankel H_n = (a_{i+j})_{0<=i,j<n}")
    fails = 0
    for p in (2, 3, 5):
        N = 2 * 12
        a = artin_hasse(p, N)
        for m, x in enumerate(a):
            if x != 0 and vp(x, p) < 0:
                fails += 1
        line = []
        for n in range(1, 13):
            H = [[a[i + j] for j in range(n)] for i in range(n)]
            D = det_exact(H)
            if D == 0:
                line.append(f"n={n}: det=0")
                continue
            # integer normalisation: row i scaled by the lcm of its denominators
            Mi = []
            for row in H:
                L = 1
                for x in row:
                    L = lcm(L, x.denominator)
                Mi.append([int(x * L) for x in row])
            _, iS, h, g2, g2S = slopes(Mi, [p])
            line.append((n, vp(D, p), log(abs(D)), iS, h, g2S))
        print(f"  p={p}: all a_m (m<={N}) p-integral: {fails == 0}")
        for item in line:
            if isinstance(item, str):
                print("   ", item)
                continue
            n, v, logabs, iS, h, g2S = item
            if n in (2, 4, 6, 8, 10, 12):
                print(f"    n={n:2d}: v_p(det H_n)={v:3d}  log|det H_n|={logabs:10.2f}  "
                      f"[row-normalised integer matrix] iota_p={iS:7.3f} h={h:7.2f} g2^S={g2S:+8.2f}")
    print(f"  p-integrality failures: {fails}")


def check_artin_hasse_denominators():
    """m! a_m in Z; 0 < a_m <= e^{p/(p-1)}; prime-to-p denominator mass of det H_n."""
    from math import factorial, exp
    print("check 6: Artin-Hasse Hankel denominators (the obstruction for the local-entry hypothesis)")
    for p in (2, 3, 5):
        a = artin_hasse(p, 40)
        integral = all((factorial(m) * a[m]).denominator == 1 for m in range(41))
        bounded = all(0 < x <= exp(p / (p - 1)) for x in a)
        print(f"  p={p}: m! a_m integral (m<=40): {integral};  0 < a_m <= e^(p/(p-1)): {bounded}")
        for n in (4, 8, 12, 16, 20):
            D = det_exact([[a[i + j] for j in range(n)] for i in range(n)])
            den = D.denominator
            assert den % p != 0
            print(f"    n={n:2d}: log den(det H_n)={log(den):8.2f}  ratio to n^2 log n={log(den)/(n*n*log(n)):5.3f}  "
                  f"v_p(det H_n)={vp(D, p)}  log|det H_n|={log(abs(D)):8.2f}")


# ---------------------------------------------------------------- check 5
def check_baselines():
    """Values of g2^S for the reference families (the threshold is the sign, not -log2/2)."""
    print("check 5: reference values of g2^S")
    P = 2 * 3 * 5 * 7
    N = P + 1
    _, _, _, g2, g2S = slopes([[1, N], [N, 1]], [2, 3, 5, 7])
    print(f"  CRT (S={{2,3,5,7}}): g2 = {g2:+.4f} (limit -log2/2 = {-0.5*log(2):+.4f}),  g2^S = {g2S:+.4f}")
    H = [[1]]
    for _ in range(3):
        H = [r + r for r in H] + [r + [-x for x in r] for r in H]
    _, _, _, _, g2S = slopes(H, [2])
    print(f"  Sylvester H_8 (S={{2}}): g2^S = {g2S:+.4f}")
    _, _, _, _, g2S = slopes([[3 ** 5]], [3])
    print(f"  1x1 matrix (3^5) (S={{3}}): g2^S = {g2S:+.4f}")


if __name__ == "__main__":
    check_decomposition()
    check_kummer()
    check_frobenius_vandermonde()
    check_artin_hasse_hankel()
    check_baselines()
    check_artin_hasse_denominators()

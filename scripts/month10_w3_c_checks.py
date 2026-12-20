#!/usr/bin/env python3
"""Month 10 Week 3: numerical checks for the direction-C gate review.

Standard library only (Fraction, Decimal).  Finite samples; not proofs.
The Apery facts used as the prototype in Research/Definitions/Month10_DirectionC_Gate.md
are external results (Apery 1978; van der Poorten 1979); here they are only
checked numerically for small n.
"""

from fractions import Fraction
from decimal import Decimal, getcontext
from math import comb, log, gcd, sqrt

getcontext().prec = 150


def lcm_upto(n):
    L = 1
    for m in range(2, n + 1):
        L = L // gcd(L, m) * m
    return L


def apery(n):
    """Apery's a_n (integer) and b_n (rational) for zeta(3)."""
    a = 0
    b = Fraction(0)
    H3 = sum(Fraction(1, m ** 3) for m in range(1, n + 1))
    for k in range(n + 1):
        w = comb(n, k) ** 2 * comb(n + k, k) ** 2
        c = H3 + sum(Fraction((-1) ** (m - 1), 2 * m ** 3 * comb(n, m) * comb(n + m, m))
                     for m in range(1, k + 1))
        a += w
        b += w * c
    return a, b


def zeta3():
    """zeta(3) = (5/2) sum_{k>=1} (-1)^{k+1} / (k^3 C(2k,k)), to ~140 digits."""
    s = Decimal(0)
    for k in range(1, 500):
        t = Decimal(1) / (Decimal(k) ** 3 * Decimal(comb(2 * k, k)))
        s += t if k % 2 == 1 else -t
    return Decimal(5) / 2 * s


def check_apery():
    z = zeta3()
    print("check 1: Apery prototype (external facts, numerical check only)")
    fails = 0
    prev = None
    rows = []
    for n in range(1, 41):
        a, b = apery(n)
        dn = lcm_upto(n)
        if (2 * dn ** 3 * b).denominator != 1:
            fails += 1
        if prev is not None:
            a0, b0 = prev
            cas = a0 * b - a * b0
            if cas != Fraction(6, n ** 3):
                fails += 1
        prev = (a, b)
        err = abs(Decimal(a) * z - Decimal(b.numerator) / Decimal(b.denominator))
        rows.append((n, a, dn, err))
    print(f"  2 d_n^3 b_n in Z and a_(n-1) b_n - a_n b_(n-1) = 6/n^3 for n<=40: failures {fails}")
    for n, a, dn, err in rows:
        if n in (10, 20, 30, 40):
            lin = float(err.ln()) / n
            print(f"  n={n:2d}: (1/n)log a_n={log(a)/n:.4f} [4log(1+sqrt2)={4*log(1+sqrt(2)):.4f}]  "
                  f"(1/n)log|a_n z3-b_n|={lin:+.4f} [-4log(1+sqrt2)]  "
                  f"(1/n)log d_n={log(dn)/n:.4f} [psi(n)/n -> 1]")
    margin = 3 - 4 * log(1 + sqrt(2))
    print(f"  contradiction margin per n (3 + log((sqrt2-1)^4)) = {margin:+.4f}  (negative => Apery closes)")


def chebyshev_psi(n):
    psi = 0.0
    for q in range(2, n + 1):
        m = q
        p = None
        for d in range(2, int(sqrt(m)) + 1):
            if m % d == 0:
                p = d
                break
        p = p or m
        while m % p == 0:
            m //= p
        if m == 1:
            psi += log(p)
    return psi


def check_scale():
    """log d_n = psi(n); the deviation psi(n)-n is o(n) and, at sizes reached here,
    small compared with the linear margin |0.5258 n|."""
    print("check 2: scale of psi(n) - n versus the linear margin of the Apery contradiction")
    margin = abs(3 - 4 * log(1 + sqrt(2)))
    for n in (100, 1000, 10000, 100000):
        psi = chebyshev_psi(n)
        dev = psi - n
        print(f"  n={n:6d}: psi(n)-n={dev:+10.2f}  sqrt(n)*log(n)^2={sqrt(n)*log(n)**2:10.1f}  "
              f"3|psi(n)-n| / (margin*n)={3*abs(dev)/(margin*n):.4f}")


if __name__ == "__main__":
    check_apery()
    check_scale()

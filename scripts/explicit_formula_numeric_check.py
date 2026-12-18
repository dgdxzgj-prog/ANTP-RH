#!/usr/bin/env python3
"""Numerical sanity check of the explicit-formula normalisation used in
ATNP/Weil/ExplicitFormula.lean (Bombieri 2000).

NOT a proof. It checks that the transcribed signs/constants are consistent:

  sum_rho g^(rho) = g^(0) + g^(1) - sum_n Lambda(n) (g(n) + g(1/n)/n)
                    - (log 4pi + gamma) g(1)
                    - int_1^oo (g(x) + g(1/x)/x - 2 g(1)/x) dx / (x - 1/x)

for log-Gaussian test functions g(x) = exp(-(log x - c)^2 / (2 s^2)), whose Mellin
transform is s sqrt(2 pi) exp(z c + s^2 z^2 / 2). (Not compactly supported, but of
Gaussian decay in log x, so the formula applies.) Zero side: first 15 zeros, assumed
on the critical line (numerically verified classical values, no RH assumption in Lean).
Pure Python, no dependencies.
"""
import cmath
import math

GAMMAS = [14.134725142, 21.022039639, 25.010857580, 30.424876126, 32.935061588,
          37.586178159, 40.918719012, 43.327073281, 48.005150881, 49.773832478,
          52.970321478, 56.446247697, 59.347044003, 60.831778525, 65.112544048]
EULER_GAMMA = 0.5772156649015329


def von_mangoldt(n):
    for p in range(2, n + 1):
        if n % p == 0:
            m = n
            while m % p == 0:
                m //= p
            return math.log(p) if m == 1 else 0.0
    return 0.0


def check(c, s=0.12, u_max=40.0, steps=1_000_000):
    g = lambda x: math.exp(-(math.log(x) - c) ** 2 / (2 * s * s))
    gh = lambda z: s * math.sqrt(2 * math.pi) * cmath.exp(z * c + s * s * z * z / 2)
    zeros = sum(2 * gh(complex(0.5, t)).real for t in GAMMAS)
    prime = sum(von_mangoldt(n) * (g(n) + g(1 / n) / n) for n in range(2, 500))
    arch_const = (math.log(4 * math.pi) + EULER_GAMMA) * g(1)
    f = lambda x: (g(x) + g(1 / x) / x - 2 * g(1) / x) / (x - 1 / x)
    a, h = 1e-7, (u_max - 1e-7) / steps
    tot = 0.0
    for i in range(steps + 1):
        u = a + i * h
        x = math.exp(u)
        w = 1 if i in (0, steps) else (4 if i % 2 else 2)
        tot += w * f(x) * x
    integral = tot * h / 3
    rhs = gh(0).real + gh(1).real - prime - arch_const - integral
    return zeros, rhs


if __name__ == "__main__":
    worst = 0.0
    for label, c in [("center x=2", math.log(2)), ("center x=1", 0.0),
                     ("center x=1/2", -math.log(2))]:
        z, r = check(c)
        worst = max(worst, abs(z - r))
        print(f"{label:14s} zeros={z:+.12f} rhs={r:+.12f} diff={z - r:+.2e}")
    print("OK" if worst < 1e-6 else "MISMATCH", f"(max |diff| = {worst:.2e})")

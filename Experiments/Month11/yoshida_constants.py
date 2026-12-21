"""Spot-check of the scalar constants printed in Yoshida (1992), §6 (k = Q, a = log 2 / 2).

Month 11, week 1, item Y4. Recomputes only the printed scalar constants; it does not
reproduce the 10x10 / 200x200 matrix verification. Numerical evidence, not a proof.

Run: uv run --no-project --with mpmath python3 Experiments/Month11/yoshida_constants.py
"""

from mpmath import mp, mpf, log, pi, sqrt, exp, sin, digamma, findroot, quad, nsum, inf, re, mpc

mp.dps = 30
a = log(2) / 2


def re_psi(t):
    return re(digamma(mpc(mpf(1) / 4, t / 2)))


def tail(N, x):
    return nsum(lambda n: (1 / n**2) * (1 + pi * n / (pi * n - x)) ** 2, [N + 1, inf])


def rhs_67(t1, N, t0, int_t0):
    C = re_psi(t1)
    first = C - log(pi) - (1 / sqrt(2) - log(2))
    second = (a * C / (2 * pi**3)) * (t1 - sin(2 * a * t1) / (2 * a)) * tail(N, a * t1)
    third = mpf("2.77") * (a / pi**3) * tail(N, a * t0)  # (6.7) uses 2.77 >= 2.7626...
    return C, first - second - third


t0 = findroot(re_psi, 2)
int_t0 = quad(re_psi, [0, t0])
C1 = 2 * a / pi**2 * (exp(a / 2) - exp(-a / 2)) ** 2 + 2 * a / pi**2 * exp(-a) / (1 - exp(-4 * a)) + (mpf(1) / 2 + a / (2 * pi**2))
C2 = 2 * a / pi**2 * (exp(a / 2) - exp(-a / 2)) ** 2 + 2 * a / pi**2 * exp(-a) / (1 - exp(-4 * a)) + (mpf(1) / 2 + (2 * a) ** 2 / (10 * pi**3))

rows = [
    ("t0 (Re psi(1/4+it/2)=0)", t0, "2.0320..."),
    ("int_0^t0 Re psi", int_t0, "-2.7626..."),
]
# The paper prints t1 = 700 with C = 5.9914...; Re psi(1/4 + 350i) = 5.8579..., while
# Re psi(1/4 + 400i) = 5.9914..., so both t1 = 700 and t1 = 800 are evaluated.
for t1, N, printed_C, printed_mu in [
    (50, 10, "3.2188...", "1.52"),
    (700, 199, "5.9914...", "4.08"),
    (800, 199, "(5.9914...)", "4.08"),
]:
    C, mu = rhs_67(t1, N, t0, int_t0)
    rows.append((f"C at t1={t1}", C, printed_C))
    rows.append((f"(6.7) RHS, t1={t1}, N={N}", mu, f">= {printed_mu}"))
rows += [
    ("C1^2 (6.19)", C1**2, "0.3508..."),
    ("C1^2/10 vs 1.52/40=0.038", C1**2 / 10, "0.03508..."),
    ("C2^2 (6.27)", C2**2, "0.3321..."),
    ("C2^2/199 vs 4.08/2000=0.00204", C2**2 / 199, "0.001668..."),
]
for name, val, printed in rows:
    print(f"{name:48s} {mp.nstr(val, 8):>14s}   printed {printed}")

"""Month 10 Week 01, track B (P62): numerical checks for the small-support Weil form.

Finite-precision numerics, NOT proofs.  Conventions follow the Lean definitions:
  ATNP/Weil/ExplicitFormula.lean :: PoleCorrection, ArchimedeanContribution, archimedeanIntegrand
  ATNP/Weil/MulConvolution.lean  :: mulConv (additive convolution in u = log x), invol
  ATNP/Weil/RestrictedGram.lean  :: weilGram_self_of_small_support (b < 2a: no prime term)
For supp g ⊂ [a, a e^l], G(t) = g(e^t), f = g * invol g, F(u) = f(e^u), Phi(u) = e^{u/2} F(u).

Check 1 compares W computed directly from the Lean formulas (x-domain archimedean integrand)
with the log-coordinate form derived in TrackB-Week01.md §2, and with the lower bound
lambda(l) ||g||^2 of §3.  Check 2 discretizes the Hermitian form on step functions and reports
the smallest Rayleigh quotient for several support lengths l < log 2.

Run: python3 scripts/month10_trackB_p62.py
"""
from math import exp, log, pi, sinh, tanh, cosh

GAMMA = 0.5772156649015329
C = log(4 * pi) + GAMMA


def coth(x):
    return 1 / tanh(x)


def midpoint(fn, lo, hi, n):
    h = (hi - lo) / n
    return h * sum(fn(lo + (i + 0.5) * h) for i in range(n))


def K(l, n=2000):
    return midpoint(lambda u: (exp(u / 2) - 1) / sinh(u), 0.0, l, n)


def lam(l):
    return log(coth(l / 2)) - C - K(l) + l - 2 * sinh(l / 2)


def lam_lo(l):
    """Elementary lower bound for l <= 0.1 (TrackB-Week01.md §3)."""
    return log(2 / l) - 3.1084 - 0.526 * l - l ** 3 / 20


# ---------------------------------------------------------------- check 1
def bump(x):
    return exp(-1 / (x * (1 - x))) if 0 < x < 1 else 0.0


def check1(l, alpha, nt=400, nx=3000):
    G = lambda t: bump((t - alpha) / l)

    def F(u):  # F(u) = ∫ G(t) e^{-(u-t)} G(t-u) dt
        lo, hi = max(alpha, alpha + u), min(alpha + l, alpha + l + u)
        if hi <= lo:
            return 0.0
        return midpoint(lambda t: G(t) * exp(-(u - t)) * G(t - u), lo, hi, nt)

    F0 = F(0.0)
    pole = midpoint(lambda u: F(u) * (1 + exp(u)), -l, l, nx // 3)
    X = exp(l)
    f = lambda x: F(log(x))
    integrand = lambda x: (f(x) + f(1 / x) / x - 2 * F0 / x) / (x - 1 / x)
    arch_direct = -C * F0 - (midpoint(integrand, 1.0, X, nx) - F0 * log((X + 1) / (X - 1)))
    Phi = lambda u: exp(u / 2) * F(u)
    arch_log = (-C + log(coth(l / 2))) * F0 + midpoint(
        lambda u: (F0 - exp(u / 2) * (Phi(u) + Phi(-u)) / 2) / sinh(u), 0.0, l, nx // 3)
    W = pole + arch_direct
    return F0, pole, arch_direct, arch_log, W


print("check 1: smooth bump g, W from the Lean formulas vs the log-coordinate form")
for l, alpha in [(0.05, 0.0), (0.05, 0.53), (0.08, 0.0), (0.3, 0.0), (0.6, 0.0)]:
    F0, pole, ad, al, W = check1(l, alpha)
    bound = f"lambda*||g||^2 = {lam(l) * F0:.3e}" if lam(l) > 0 else f"lambda(l) = {lam(l):+.3f} <= 0"
    print(f"  l={l:.2f} a=e^{alpha:.2f}: ||g||^2={F0:.3e}  pole={pole:+.3e}  arch(direct)={ad:+.6e}"
          f"  arch(log form)={al:+.6e}  W={W:+.3e}  {bound}")


# ---------------------------------------------------------------- check 2
def jacobi_min_eig(A, sweeps=60):
    n = len(A)
    A = [row[:] for row in A]
    for _ in range(sweeps):
        off = sum(A[i][j] ** 2 for i in range(n) for j in range(n) if i != j)
        if off < 1e-22:
            break
        for p in range(n):
            for q in range(p + 1, n):
                if abs(A[p][q]) < 1e-15:
                    continue
                theta = (A[q][q] - A[p][p]) / (2 * A[p][q])
                t = (1 if theta >= 0 else -1) / (abs(theta) + (theta * theta + 1) ** 0.5)
                c = 1 / (t * t + 1) ** 0.5
                s = t * c
                for k in range(n):
                    akp, akq = A[k][p], A[k][q]
                    A[k][p], A[k][q] = c * akp - s * akq, s * akp + c * akq
                for k in range(n):
                    apk, aqk = A[p][k], A[q][k]
                    A[p][k], A[q][k] = c * apk - s * aqk, s * apk + c * aqk
    return min(A[i][i] for i in range(n))


def form_matrix(l, N, m=80):
    d = l / N
    T = lambda x: max(0.0, d - abs(x))
    I = [0.0] * N
    I[0] = midpoint(lambda u: (d - exp(u / 2) * T(u)) / sinh(u), 0.0, d, m) \
        + d * (log(tanh(l / 2)) - log(tanh(d / 2)))
    for k in range(1, N):
        lo, hi = (k - 1) * d, min((k + 1) * d, l)
        I[k] = -0.5 * midpoint(lambda u: exp(u / 2) * T(u - k * d) / sinh(u), lo, hi, 2 * m)
    a = [2 * (exp(-j * d / 2) - exp(-(j + 1) * d / 2)) for j in range(N)]
    b = [2 * (exp((j + 1) * d / 2) - exp(j * d / 2)) for j in range(N)]
    diag = (-C + log(coth(l / 2))) * d
    Q = [[(diag if j == k else 0.0) + I[abs(j - k)] + a[j] * b[k] + b[j] * a[k]
          for k in range(N)] for j in range(N)]
    return [[x / d for x in row] for row in Q]


print("check 2: smallest Rayleigh quotient W(g*g~)/||g||^2 on N step functions (supp length l)")
for l in [0.05, 0.08, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.69]:
    mins = [jacobi_min_eig(form_matrix(l, N)) for N in (8, 16, 24)]
    print(f"  l={l:.2f}: N=8,16,24 -> {mins[0]:+.4f} {mins[1]:+.4f} {mins[2]:+.4f}"
          f"   lambda(l)={lam(l):+.4f}" + (f"  lambda_lo={lam_lo(l):+.4f}" if l <= 0.1 else ""))
for l in [0.3, 0.5, 0.69]:
    print(f"  l={l:.2f}: N=32,48 -> " + " ".join(f"{jacobi_min_eig(form_matrix(l, N)):+.5f}" for N in (32, 48)))

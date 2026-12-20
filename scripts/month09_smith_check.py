"""Month 09 Week 04: numerical check of the Kronecker minor-weight formula (P60).

Finite random sample, NOT a proof.  This script is the only reproducible record of the check:
it produces the 7920-case count cited in Research/WeeklyReports/Month09/Week04.md and
Audit/Month09.md §4.1.  The figure 2056 that appeared in the Week 04 task sheet came from an
earlier exploratory run whose script was not saved; it is not reproducible and is not evidence.

P60 stays open until all four of the following exist:
  1. a complete handwritten mathematical proof of the Smith-exponent minimal-sum formula;
  2. a Lean formalization of Smith normal form over Z (or Z_(p)) usable here;
  3. a proof that invariant factors combine under the Kronecker product as the formula states;
  4. a Lean formalization of the exact minor-weight formula itself.

Run: python3 scripts/month09_smith_check.py
"""
import itertools, random
from fractions import Fraction

def det(A):
    n = len(A)
    if n == 0:
        return 1
    s = 0
    for j in range(n):
        if A[0][j] == 0:
            continue
        sub = [row[:j] + row[j+1:] for row in A[1:]]
        s += (-1) ** j * A[0][j] * det(sub)
    return s

INF = 10 ** 9

def v(x, p):
    if x == 0:
        return INF
    k = 0
    while x % p == 0:
        x //= p
        k += 1
    return k

def w(M, t, p):
    best = INF
    for R in itertools.combinations(range(len(M)), t):
        for C in itertools.combinations(range(len(M[0])), t):
            best = min(best, v(det([[M[i][j] for j in C] for i in R]), p))
    return best

def smith_exps(M, p):
    # exponents a_1 <= ... <= a_rho via determinantal divisors: d_t = w^{(t)}, a_t = d_t - d_{t-1}
    out, prev = [], 0
    for t in range(1, min(len(M), len(M[0])) + 1):
        d = w(M, t, p)
        if d >= INF:
            break
        out.append(d - prev)
        prev = d
    return out

def kron(M, N):
    a, b = len(M), len(M[0]); c, d = len(N), len(N[0])
    return [[M[i // c][j // d] * N[i % c][j % d] for j in range(b * d)] for i in range(a * c)]

random.seed(7)
shapes = [(1, 2), (2, 1), (2, 2), (2, 3), (3, 2)]
cases = mism = 0
for p in [2, 3, 5]:
    vals = [0, 1, -1, p, -p, p * p, 1 + p, 2 * p + 1, p * p * p]
    for sM in shapes:
        for sN in shapes:
            if sM[0] * sN[0] > 6 or sM[1] * sN[1] > 6:
                continue
            for _ in range(40):
                M = [[random.choice(vals) for _ in range(sM[1])] for _ in range(sM[0])]
                N = [[random.choice(vals) for _ in range(sN[1])] for _ in range(sN[0])]
                a, b = smith_exps(M, p), smith_exps(N, p)
                sums = sorted(x + y for x in a for y in b)
                K = kron(M, N)
                for t in range(1, min(len(K), len(K[0])) + 1):
                    lhs = w(K, t, p)
                    rhs = sum(sums[:t]) if t <= len(sums) else INF
                    cases += 1
                    if lhs != rhs:
                        mism += 1
                        print("MISMATCH", p, M, N, t, lhs, rhs)
print("cases", cases, "mismatches", mism)

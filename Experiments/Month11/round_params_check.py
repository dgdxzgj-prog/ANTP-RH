"""Month 11 week 3: numerical spot check of the parameter conditions (P) in
Research/External/OpenAIMath/Month11_RoundStatement.md section 2.

All quantities are compared in log form (the real numbers are astronomically
large). U = X b^2, M = b^3 / X, n = X b^4, delta' = m^-32, X = m^2 b^100,
m = b^J, B = log q. A finite list of (q, J, b) is not a proof; the proof is the
monomial comparison in section 6 of that document.

Usage: python3 Experiments/Month11/round_params_check.py
"""

import math


def conditions(q, J, b):
    B = math.log(q)
    l = math.log(b)
    lm = J * l
    lU = 2 * lm + 102 * l
    lM = -(2 * lm + 97 * l)
    ln = 2 * lm + 104 * l
    ld = -32 * lm
    out = {}
    out["F5  log U <= b"] = lU <= b
    out["F6  4B <= log b"] = 4 * B <= l
    out["F7  2B/n < 1/U"] = math.log(2 * B) - ln < -lU
    out["F8' 4d' < 1/U"] = math.log(4) + ld < -lU
    lhs = math.log(288) + 2 * ln + 2 * lU + ld + math.log(l) + math.log(1 + ln)
    out["F9' 288 n^2 U^2 d' log b (1+log n) < B^2"] = lhs < 2 * math.log(B)
    lnet = math.log(2 * l) - ld + math.log1p(math.exp(ld - math.log(2 * l)))
    out["F11' (2 log b/d' + 1) e^{-b^92/2} < 1"] = lnet > 0 and math.log(lnet) < 92 * l - math.log(2)
    t1 = math.log(2 * l / B) + lM
    t2 = lU + lM + math.log(2 * B) - ln
    half = l - math.log(2) - lm
    big = max(t1, t2)
    out["F12 errors <= b/(2m)"] = big + math.log1p(math.exp(min(t1, t2) - big)) <= half
    out["F13 n <= m^100"] = ln <= 100 * lm
    out["F14 4d' < B/(2n)"] = math.log(4) + ld < math.log(B / 2) - ln
    out["F15 2b m^-100 < d'"] = math.log(2) + l - 100 * lm < ld
    out["F15b m^-100 <= 1/(2b)"] = -100 * lm <= -l - math.log(2)
    out["F16 2 n d' <= m^-3"] = math.log(2) + ln + ld <= -3 * lm
    out["D1  k-count: 6 log b/B + 2/B + 5 <= 9 log b/B"] = 6 * l / B + 2 / B + 5 <= 9 * l / B
    out["D'  log b/B + 2 <= 2 log b/B"] = l / B + 2 <= 2 * l / B
    out["Hoeffding exponent: n M^2 = b^-90 m^-2"] = abs((ln + 2 * lM) - (-90 * l - 2 * lm)) < 1e-6 * max(1.0, abs(ln))
    return out


def main():
    cases = []
    for q in (2, 3, 1009, 10**6):
        for J in (100000, 10**7):
            b0 = max(q ** 4, 3 * (2 * J + 102) * 50)
            cases.append((q, J, b0))
            cases.append((q, J, b0 * 1000))
    fails = 0
    for q, J, b in cases:
        res = conditions(q, J, b)
        bad = [k for k, v in res.items() if not v]
        fails += len(bad)
        print(f"q={q} J={J} b={b}: {len(res) - len(bad)}/{len(res)} hold" + (f"; FAIL {bad}" if bad else ""))
    print(f"total failures: {fails} (numerical spot check, not a proof)")


if __name__ == "__main__":
    main()

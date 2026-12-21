"""R8-A numeric cross-checks for the Vandermonde family F1 (not a proof).

Checks the three inequalities used in Research/MonthlyPlans/Month11/R8A_MainTerm.md:
  (a) sum_{k<D} log k! >= ((D-1)^2/2)(log(D-1) - 3/2) + 3/4, and the sorted-node bound
      log|Delta| >= sum_{k<D} log k! on random integer node sets;
  (b) sum_{y <= p <= z} log p / p <= log 4 * (1 + log(z/y)) for y >= 1;
  (c) v_p(Delta) >= sum_r C(n_r, 2) >= D^2/(2p) - D/2 on random integer node sets;
  (d) the uniform pigeonhole value m_p(D) (balanced residue counts) is 0 iff D <= p and
      lies in [D^2/(2p) - D/2, D^2/(2p) + D/2].
Reads and writes no repository files.
"""

import math
import random


def primes_upto(n):
    sieve = bytearray([1]) * (n + 1)
    sieve[0:2] = b"\x00\x00"
    for i in range(2, int(n ** 0.5) + 1):
        if sieve[i]:
            sieve[i * i :: i] = bytearray(len(sieve[i * i :: i]))
    return [i for i in range(n + 1) if sieve[i]]


def vp(n, p):
    n = abs(n)
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


def check_a(failures):
    s = 0.0
    for D in range(2, 3001):
        s += math.lgamma(D)  # log (D-1)!
        lower = ((D - 1) ** 2 / 2) * (math.log(D - 1) - 1.5) + 0.75
        if s < lower - 1e-9:
            failures.append(("a-superfactorial", D, s, lower))
    rng = random.Random(1)
    for _ in range(200):
        D = rng.randint(2, 40)
        xs = rng.sample(range(-10 ** 6, 10 ** 6), D)
        log_delta = sum(
            math.log(abs(xs[j] - xs[i])) for i in range(D) for j in range(i + 1, D)
        )
        sf = sum(math.lgamma(k + 1) for k in range(1, D))
        if log_delta < sf - 1e-9:
            failures.append(("a-sorted", D, log_delta, sf))


def check_b(failures, ps):
    log4 = math.log(4)
    for y in [1, 2, 10, 100, 1000, 10 ** 4, 10 ** 5]:
        for ratio in [2, 16, 81, 256, 10 ** 4]:
            z = y * ratio
            if z > ps[-1]:
                continue
            total = sum(math.log(p) / p for p in ps if y <= p <= z)
            bound = log4 * (1 + math.log(z / y))
            if total > bound:
                failures.append(("b-chebyshev", y, z, total, bound))


def check_c(failures, ps):
    rng = random.Random(2)
    small = [p for p in ps if p < 60]
    for _ in range(300):
        D = rng.randint(2, 60)
        xs = rng.sample(range(0, 5000), D)
        for p in small:
            counts = {}
            for x in xs:
                counts[x % p] = counts.get(x % p, 0) + 1
            pairs = sum(c * (c - 1) // 2 for c in counts.values())
            v = sum(vp(xs[j] - xs[i], p) for i in range(D) for j in range(i + 1, D))
            if v < pairs or pairs < D * D / (2 * p) - D / 2 - 1e-9:
                failures.append(("c-pigeonhole", D, p, v, pairs))


def check_d(failures, ps):
    for p in [q for q in ps if q < 300]:
        for D in range(2, 301):
            base, extra = divmod(D, p)
            m = extra * (base + 1) * base // 2 + (p - extra) * base * (base - 1) // 2
            lo = D * D / (2 * p) - D / 2
            hi = D * D / (2 * p) + D / 2
            if (m == 0) != (D <= p) or m < lo - 1e-9 or m > hi + 1e-9:
                failures.append(("d-uniform", D, p, m, lo, hi))


def main():
    ps = primes_upto(2 * 10 ** 6)
    failures = []
    check_a(failures)
    check_b(failures, ps)
    check_c(failures, ps)
    check_d(failures, ps)
    print("checks: (a) D=2..3000 and 200 random node sets; (b) Chebyshev bound grid; "
          "(c) 300 random node sets x primes < 60; (d) uniform pigeonhole D, p < 300")
    print("failures:", len(failures))
    for f in failures[:10]:
        print(f)


if __name__ == "__main__":
    main()

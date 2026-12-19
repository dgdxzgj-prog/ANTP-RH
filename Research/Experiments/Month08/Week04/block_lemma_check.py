"""Numerical sanity check for Lemma 3.3 (block lemma) of PrimeExcess.md.

Standard library only. Written from the statement of Lemma 3.3; reuses no earlier script.
This is not a proof: sampling cannot certify a uniform lower bound over the compact set
{max b = 1} x torus. It checks that the sampled minimum of max_[0,L] f stays positive for the
admissible frequency sets, and that it collapses to <= 0 when a hypothesis is dropped.

f_{b,theta}(v) = sum_j b_j exp(lambda_j v) cos(gamma_j v - theta_j),  b in [0,1]^n, max b = 1.
"""

import math
import random

GRID = 2000


def f(pairs, b, theta, v):
    return sum(bj * math.exp(lam * v) * math.cos(gam * v - th)
               for (lam, gam), bj, th in zip(pairs, b, theta))


def max_on(pairs, b, theta, length):
    return max(f(pairs, b, theta, length * k / GRID) for k in range(GRID + 1))


def random_point(n, rng):
    b = [rng.random() for _ in range(n)]
    b[rng.randrange(n)] = 1.0
    theta = [rng.uniform(0, 2 * math.pi) for _ in range(n)]
    return b, theta


def adversarial_min(pairs, length, rng, starts=40, steps=60):
    """Random search (with local perturbation) for min over (b, theta) of max_[0,L] f."""
    n = len(pairs)
    best = math.inf
    for _ in range(starts):
        b, theta = random_point(n, rng)
        val = max_on(pairs, b, theta, length)
        scale = 0.5
        for _ in range(steps):
            nb = [min(1.0, max(0.0, x + rng.gauss(0, scale))) for x in b]
            nb[max(range(n), key=lambda j: nb[j])] = 1.0
            nt = [t + rng.gauss(0, scale) for t in theta]
            nv = max_on(pairs, nb, nt, length)
            if nv < val:
                b, theta, val = nb, nt, nv
            scale *= 0.95
        best = min(best, val)
    return best


def main():
    rng = random.Random(20261219)
    cases = {
        "admissible: distinct pairs, gamma > 0": [(0.30, 14.13), (0.25, 21.02), (0.25, 25.01)],
        "admissible: equal lambda, close gammas": [(0.2, 1.0), (0.2, 1.1)],
        "dropped gamma > 0 (gamma_1 = 0)": [(0.3, 0.0)],
        "dropped distinctness (repeated pair)": [(0.2, 3.0), (0.2, 3.0)],
    }
    lengths = [1.0, 5.0, 20.0]
    print("min over sampled (b, theta) of max_[0,L] f")
    for name, pairs in cases.items():
        row = []
        for length in lengths:
            row.append(adversarial_min(pairs, length, rng))
        print(f"{name}: " + ", ".join(f"L={L:g}: {v:+.4f}" for L, v in zip(lengths, row)))
    # Explicit witnesses for the two dropped hypotheses.
    w1 = max_on([(0.3, 0.0)], [1.0], [math.pi], 20.0)
    w2 = max_on([(0.2, 3.0), (0.2, 3.0)], [1.0, 1.0], [0.0, math.pi], 20.0)
    print(f"witness gamma = 0, theta = pi: max_[0,20] f = {w1:+.4f}")
    print(f"witness repeated pair, theta = (0, pi): max_[0,20] f = {w2:+.4f}")


if __name__ == "__main__":
    main()

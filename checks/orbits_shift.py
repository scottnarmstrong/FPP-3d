"""Finite checks for the pair of shifted minimization problems in Orbits.

The same offset b must be used at both origins. Integer potentials make
the sign and the quadratic remainder in equation (4.4) testable exactly.
The second example checks the need to average the logarithm in (7.4).
"""

from itertools import product
from math import isclose, log2


def shifted_minima():
    locations = tuple(product(range(-1, 2), repeat=2))
    origins = tuple(product(range(-1, 1), repeat=2))

    def plus(x, y):
        return tuple(a + b for a, b in zip(x, y))

    def minus(x, y):
        return tuple(a - b for a, b in zip(x, y))

    def dot(x, y):
        return sum(a * b for a, b in zip(x, y))

    def norm2(x):
        return dot(x, x)

    tested = bad_sign = sharp = 0
    for costs in product((0, 3), repeat=len(locations)):
        cost = dict(zip(locations, costs))
        low = {x: min(cost[z] + norm2(minus(z, x)) for z in locations)
               for x in origins}
        for b in product((0, 1), repeat=2):
            for x, y in product(origins, repeat=2):
                if x == y:
                    continue
                left, right = plus(b, x), plus(b, y)
                tol = max(cost[left] + norm2(b) - low[x],
                          cost[right] + norm2(b) - low[y])
                diff = cost[left] - cost[right]
                d = minus(y, x)
                limit = tol + norm2(d)
                assert abs(diff - 2 * dot(b, d)) <= limit
                sharp += abs(diff - 2 * dot(b, d)) == limit
                bad_sign += abs(diff + 2 * dot(b, d)) > limit
                tested += 1
    assert 0 < min(sharp, bad_sign) < tested
    return tested, sharp, bad_sign


def changing_units():
    # A periodic sequence of cost multipliers. The changes of mean
    # relative to the cost unit cancel in the logarithmic average.
    factors = (1.10, 1.21, 1.13, 1.25, 1.18)
    means = (0.50, 0.72, 0.65, 0.54, 0.67)
    n = len(factors)
    ratios = [a * means[(i + 1) % n] / means[i] for i, a in enumerate(factors)]
    assert min(ratios) > 0 and max(ratios) < 2
    expected = sum(map(log2, factors)) / n
    assert isclose(sum(map(log2, ratios)) / n, expected, abs_tol=1e-14)
    assert log2(sum(ratios) / n) > expected + 0.01


if __name__ == "__main__":
    total, sharp, failures = shifted_minima()
    changing_units()
    print(f"{total} pairs, {sharp} equalities, {failures} failures with reversed sign")
    print("Logarithmic average under a periodic change of units passed")

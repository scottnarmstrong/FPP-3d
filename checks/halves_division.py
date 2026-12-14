"""Exact finite checks of the simultaneous position and cost division.

Enumerate placements of three cuts on an interpolated simple lattice path.
Solve the resulting three equations over the rationals. A whole edge is
retained only when its entire interior belongs to a single group.
"""
from fractions import Fraction
from itertools import combinations, permutations
from math import ceil, floor

PATHS = ([(0, 0), (0, 1), (1, 1), (2, 1), (2, 2), (3, 2), (4, 2)],
         [(0, 0), (0, 1), (0, 2), (1, 2), (2, 2), (3, 2), (4, 2)])
ZERO = (0, 0, 0)


def plus(a, b):
    return tuple(x + y for x, y in zip(a, b))


def times(r, a):
    return tuple(r * x for x in a)


def determinant(a, b, c):
    x, y, z = a
    u, v, w = b
    r, s, t = c
    return x * (v * t - w * s) + y * (w * r - u * t) + z * (u * s - v * r)


def solve(path, costs):
    delta = [(u - x, v - y, c)
             for (x, y), (u, v), c in zip(path, path[1:], costs)]
    prefix = [ZERO]
    for v in delta:
        prefix.append(plus(prefix[-1], v))
    target = times(Fraction(1, 2), prefix[-1])
    for i, j, k in combinations(range(len(delta)), 3):
        a, b, c = delta[i], times(-1, delta[j]), delta[k]
        d = determinant(a, b, c)
        if not d:
            continue
        rhs = plus(plus(target, prefix[j]), times(-1, plus(prefix[i], prefix[k])))
        s = Fraction(determinant(rhs, b, c), d)
        t = Fraction(determinant(a, rhs, c), d)
        u = Fraction(determinant(a, b, rhs), d)
        if min(s, t, u) < 0 or max(s, t, u) > 1:
            continue
        cuts = (0, i + s, j + t, k + u, len(delta))
        retained = set()
        for parity in (0, 1):
            exact = rounded = ZERO
            for index in (parity, parity + 2):
                start, stop = cuts[index:index + 2]
                for ell, step in enumerate(delta):
                    length = max(0, min(stop, ell + 1) - max(start, ell))
                    exact = plus(exact, times(length, step))
                for ell in range(ceil(start), floor(stop)):
                    assert ell not in retained
                    retained.add(ell)
                    rounded = plus(rounded, delta[ell])
            assert exact == target
            assert rounded[2] <= target[2]
            assert sum(abs(rounded[h] - target[h]) for h in (0, 1)) <= 3
        assert len(retained) >= len(delta) - 3
        return sum(floor(z) != ceil(z) for z in cuts)
    raise AssertionError(costs)


if __name__ == "__main__":
    counts = [0] * 4
    for path in PATHS:
        for weights in ((1, 2, 3, 7, 11, 1000), (0, 1, 2, 3, 4, 6)):
            for sample in permutations(weights):
                counts[solve(path, sample)] += 1
    # In a nonsingular triple both axes occur. The singleton axis
    # has an integer target, hence that cut is at a vertex.
    assert sum(counts) == 2880 and counts[2] > 0 and counts[3] == 0
    print(f"Checked {sum(counts)} assignments. Counts by number of fractional cuts {counts}.")

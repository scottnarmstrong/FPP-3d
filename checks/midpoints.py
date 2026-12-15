"""Exact finite tests of the shear and small-target arguments in Midpoints."""

from fractions import Fraction
from itertools import product


def ordering():
    # Allow arbitrary endpoints. For paths that meet on both sides, the
    # minimization on the common portion only sees the interior node.
    count = 0
    ties = 0
    space = range(-2, 3)
    for costs in product(range(4), repeat=5):
        prices = dict(zip(space, costs))
        last = 9
        for parameter in (Fraction(i, 2) for i in range(-10, 11)):
            values = {z: prices[z] + parameter*z for z in space}
            best = min(values.values())
            chosen = [z for z in space if values[z] == best]
            assert max(chosen) <= last
            last = min(chosen)
            count += 1
            ties += int(len(chosen) > 1)
    assert ties > 0
    print(count, "slope tests including", ties, "ties")


def bend():
    # Unit step length, 128 units per length. A hat of height h changes
    # the kinetic cost by h*(2y-x-z)+h*h in the integer representation.
    count = 0
    for x, z in product((-192, -64, 0, 64, 192), repeat=2):
        paths = [-128, -96, -32, 0, 32, 96, 128]
        for profile in product((0, 6400), repeat=len(paths)):
            def value(j, h):
                y = paths[j] + h
                return profile[j] + ((y-x)**2 + (z-y)**2)//2

            js = range(len(paths))
            lows = [min(value(j, h) for j in js) for h in range(129)]
            for threshold in range(min(lows), max(lows)+1, 1501):
                images = set()
                for h in range(65):
                    if not (threshold-32 <= lows[h] <= threshold):
                        continue
                    if not any(value(j, h) == lows[h] and
                               2*(paths[j]+h)-x-z <= -64 for j in js):
                        continue
                    for shift in range(2, 33, 2):
                        assert h+shift not in images
                        images.add(h+shift)
                        assert lows[h+shift] < threshold-32
                    count += 1
    assert count > 0
    print(count, "regular sublevel tests with disjoint downward shifts")


def tiny_target():
    # Average the common displacement of both endpoint pairs, keeping
    # the field fixed. An arbitrary tie rule can select the winning point
    # in a manner depending on the displacement.
    cells = [(x, y) for x in range(13) for y in range(11)]
    targets = ((2, 1), (10, 8), (6, 6), (0, 9))
    trials = 0
    for used in product((False, True), repeat=len(targets)):
        active = [p for p, ok in zip(targets, used) if ok]
        for radius in range(5):
            size = sum(x*x+y*y <= radius**2 for x, y in
                       product(range(-radius, radius+1), repeat=2))
            hits = sum(any((u-x)**2+(v-y)**2 <= radius**2
                           for u, v in active) for x, y in cells)
            assert hits <= size*len(active)
            trials += 1
    print(trials, "common translation tests")


if __name__ == "__main__":
    ordering()
    bend()
    tiny_target()

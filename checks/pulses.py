"""Finite algebra tests for Pulses v1, Sections 4, 5 and 9.

These exercise the change of slope, information cancellation with selection
and the joining of marked strips. They do not test any infinite limit.
"""

from fractions import Fraction as F
from itertools import product
from random import Random


def tilts():
    """Compute each cost from its three positions before taking differences."""
    rng = Random(91927)
    for count in range(1, 2001):
        mroot = rng.randrange(1, 40)
        s = F(rng.randrange(1, 100), rng.randrange(1, 100))
        left, mid, right, x, v = [
            [F(rng.randrange(-40, 41), 7) for _ in range(2)] for _ in range(5)
        ]
        d = s / mroot

        def cost(z):
            return sum(
                (mid[i] + d*z[i] - endpoint[i])**2
                for endpoint in [left, right]
                for i in range(2)
            ) / (2*s*s)

        def difference(z, h):
            return sum(
                ((2*(mid[i]+d*z[i])-left[i]-right[i]) * h[i] / (s*mroot)
                 + h[i]**2 / mroot**2)
                for i in range(2)
            )

        zero = [0, 0]
        assert cost(x) - cost(zero) == difference(zero, x)
        assert cost([a+b for a, b in zip(x, v)]) - cost(x) == difference(x, v)
    return count


def records():
    """Past and future on a 2 by 3 product. Every nonempty selection is allowed.

    The record consists of a position, a price and a bit for an irregular
    plane. In particular selection and this bit can depend on both times.
    Sum the likelihood numerator at the realized label. Compare its mass
    to the unconditional position collision sum, multiplying out 2*3**2.
    """
    count = 0
    for positions in product(range(2), repeat=6):
        for selected in range(1, 64):
            joint = {}
            total = 0
            by_position = {}
            for j, y in enumerate(positions):
                a, b = divmod(j, 3)
                by_position[a, y] = by_position.get((a, y), 0) + 1
                if selected & (1 << j):
                    r = (y, (a+b) % 2, int(a == b))
                    joint[a, r] = joint.get((a, r), 0) + 1
                    total += 1
            assert sum(joint.values()) == total
            assert sum(v*v for v in joint.values()) <= sum(
                v*v for v in by_position.values()
            )
            count += 1
    return count


def intervals():
    """Check all marks on 12 positions, moving a strip and joining two.

    The mask contains physical positions, independent of the observing
    plane. The array uses ages measured backwards from the plane.
    """
    count = 0
    for regular in range(1 << 12):
        def mask(i, a, b):
            assert 0 <= a < b <= i
            return ((1 << (b-a)) - 1) << (i-b)

        def marked(i, a, b):
            return int(bool(regular & mask(i, a, b)))

        for r in [1, 2]:
            for i in range(4*r, 13-2*r):
                for h in (r, 2*r):
                    assert mask(i, r, 2*r) == mask(i+h, r+h, 2*r+h)
                    assert marked(i, r, 2*r) == marked(i+h, r+h, 2*r+h)
                assert mask(i, 2*r, 4*r) == mask(i, 2*r, 3*r) | mask(i, 3*r, 4*r)
                assert marked(i, 2*r, 4*r) == max(
                    marked(i, 2*r, 3*r), marked(i, 3*r, 4*r)
                )
                count += 1
    return count


def inequalities():
    """Test the parent comparison at the worst signs of the allowable errors.

    Twice the corrected parent moment is at least the sum of the corrected
    child moments minus twice the unit error. Either child may be negative
    by a unit. The final absolute constant allows both sources of error.
    """
    count = 0
    for x, y, a, b in product(range(-1, 50), range(-1, 50), (0, 1), (0, 1)):
        parent = x + y - 2
        assert max(a, b)*parent >= a*x + b*y - 3
        count += 1
    return count


if __name__ == "__main__":
    for check in [tilts, records, intervals, inequalities]:
        print(check.__name__, check())

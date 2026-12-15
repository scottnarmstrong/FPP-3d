"""Exact checks for Fluctuations and wandering at record distances.

Check exponents and the deterministic selection argument on finite lists.
These examples cannot verify the probabilistic estimates.
"""
from fractions import Fraction as Q
from itertools import product


def require(ok):
    if not ok:
        raise ArithmeticError("Identity failed")


def records():
    # log2 A in eighths, rho=1/8, chi*=3/8, and a bounded
    # additive error in the upper envelope of the record values.
    count = 0
    for changes in product((-1, 0, 1, 3, 5, 8), repeat=6):
        x = i = j = 0
        y = 0
        for step in changes:
            j += 1
            x += step
            if step > 1:
                i = j
                y = x
            require(x <= y + j - i)
            gap = max(0, y - 3*i)
            require(2*(j - i) <= 3*j - x + gap)
        count += 1
    return count


def lower_plus(b, power, area):
    return (b - 1 + area) / (power + 2 + area)


def lower_minus(b, power, area, upper):
    return (b - 1 + area * (1 - upper)) / (power + 2)


def exponents():
    pairs = [(1, Q(39, 2)), (Q(3, 2), 33), (3, 92)]
    require(lower_plus(*pairs[0], Q(1)) == Q(2, 45))
    require(lower_minus(*pairs[1], 1, Q(1, 3)) == Q(1, 30))
    for k in range(1, 101):
        kap = Q(k, 200)
        d = Q(1, 2) + kap
        one = lower_plus(*pairs[1], d)
        require(one == (1 + kap)/(Q(71, 2) + kap) > Q(2, 71))
        require(lower_minus(*pairs[2], d, Q(1, 3)) == (7 + 2*kap)/282)
        require(lower_plus(*pairs[2], 2*kap) == (2+2*kap)/(94+2*kap))
        for b, power in pairs:
            for area in (2*kap, d, Q(1)):
                x = lower_plus(b, power, area)
                require(lower_minus(b, power, area, x) == x)
    return k


if __name__ == "__main__":
    print(records(), "lists of scale increments")
    print(exponents(), "sets of exponents")

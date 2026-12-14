"""Exact finite checks for Sheets, not tests of convergence.

A random cost on a finite cyclic group is stationary and reversal exchanges
input and output after spatial reflection. The distribution is deliberately
asymmetric in the displacement. Verify (5.1) before taking logarithms,
including the reflection, and enclose the target gains by integer arithmetic.
"""
from fractions import Fraction
from itertools import product


def min_compose(a, b):
    return tuple(tuple(min(a[x][z] + b[z][y] for z in range(len(a)))
                       for y in range(len(a))) for x in range(len(a)))


def normalized_gain(sheets, reflect):
    rows = [s[0] for s in sheets]
    saved = sum(r[0] + q[0] - min(r[j] + q[-j if reflect else j]
                                    for j in range(len(r)))
                for r, q in product(rows, repeat=2))
    return Fraction(saved, len(rows) * sum(r[0] for r in rows))


def target_interval(p, q, digits=12):
    """Bracket 2 - 2**(p/q) to within 10**(-digits)."""
    unit = 10**digits
    lo, hi = unit, 2 * unit
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid**q < (2**p) * unit**q:
            lo = mid
        else:
            hi = mid
    assert lo**q < (2**p) * unit**q <= hi**q
    return f"0.{2*unit-hi:0{digits}d}", f"0.{2*unit-lo:0{digits}d}"


def main():
    n = 5
    noise = [1, 0, 3, 5, 2]
    base = [5, 1, 8, 3, 6]
    sheets = [tuple(tuple(base[(y - x) % n] + noise[(x - a) % n]
                          + noise[(b - y) % n] for y in range(n))
                    for x in range(n)) for a, b in product(range(n), repeat=2)]
    rev = [tuple(tuple(k[-y][-x] for y in range(n)) for x in range(n)) for k in sheets]
    assert sorted(rev) == sorted(sheets)
    for t in range(n):
        shifts = [tuple(tuple(k[(x + t) % n][(y + t) % n] for y in range(n))
                        for x in range(n)) for k in sheets]
        assert sorted(shifts) == sorted(sheets)
    total = sum(min_compose(s, u)[0][0] for s, u in product(sheets, repeat=2))
    ratio = Fraction(total, len(sheets)*sum(s[0][0] for s in sheets))
    gain = normalized_gain(sheets, True)
    assert 2 - gain == ratio
    assert 2 - normalized_gain(sheets, False) != ratio
    print(len(sheets)**2, "ordered pairs. Mean ratio", ratio,
          "reflected gain", gain, "unreflected gain", normalized_gain(sheets, False))
    for p, q in ((23, 100), (7, 29), (2414, 10000), (1, 4)):
        print(Fraction(p, q), target_interval(p, q))


if __name__ == "__main__":
    main()

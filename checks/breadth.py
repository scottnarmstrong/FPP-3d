"""Finite checks for Uniform convexity of the first-passage limit shape.

Only the identities for product spaces, the spacing law and the arithmetic
of the exponents are tested. The slab estimates are mathematical arguments.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import comb


def require(test):
    if not test:
        raise ArithmeticError("Finite identity failed")


def spacing_counts():
    count = 0
    for k in range(2, 14):
        for size in range(2, k + 1):
            freq = [Counter() for _ in range(size)]
            for cuts in combinations(range(1, k), size - 1):
                ends = (0,) + cuts + (k,)
                for i in range(size):
                    freq[i][ends[i + 1] - ends[i]] += 1
            for hist in freq:
                for r in range(1, k + 1):
                    observed = sum(n for x, n in hist.items() if x >= r)
                    require(observed == comb(k - r, size - 1))
                    count += 1
    return count


def cells(n, cuts):
    start = 0
    for i in range(1, n + 1):
        if i == n or cuts & (1 << (i - 1)):
            yield (1 << i) - (1 << start)
            start = i


def variance_identities(n, f):
    # Uniform law on n bits. Compute squared norms in units of 2^(-2n).
    grid = range(2**n)
    bits = [2**i for i in range(n)]
    mass = [sum((-1)**((x & s).bit_count()) * f[x] for x in grid)**2
            for s in grid]
    variance = len(grid) * sum(v*v for v in f) - sum(f)**2
    require(variance == sum(mass[1:]))
    increases = 0
    for i in bits:
        # A fresh fair bit differs from the original with probability 1/2.
        increases += sum((f[x] - f[x ^ i])**2 for x in grid) * len(grid) // 4
    require(increases == sum(s.bit_count() * mass[s] for s in grid))
    for cuts in range(2**(n - 1)):
        coarse = singleton = 0
        for parent in cells(n, cuts):
            sums = Counter()
            for x in grid:
                sums[x & ~parent] += f[x]
            size = 2**parent.bit_count()
            coarse += sum((size*f[x] - sums[x & ~parent])**2
                          for x in grid) * len(grid) // size**2
            projection = 0
            for i in bits:
                if i & parent:
                    parts = Counter()
                    for x in grid:
                        parts[x & (~parent | i)] += f[x]
                    projection += sum((2*parts[x & (~parent | i)] -
                                       sums[x & ~parent])**2 for x in grid)
            singleton_here = Q(projection * len(grid), size**2)
            require(singleton_here == sum(mass[s] for s in grid
                                          if (s & parent).bit_count() == 1))
            singleton += singleton_here
        require(increases - coarse >= variance - singleton)
    return 2**(n - 1)


def exponents():
    for k in range(1, 101):
        kap = Q(k, 200)
        zeta = kap / (2 - kap)
        theta = (1 - zeta) / 2
        require(theta == (1 - kap) / (2 - kap))
        require(kap * (1 - theta) == zeta)
        vol = 3 - 2*zeta
        require((5 - vol) / 94 == (2 + 2*zeta) / 94 > Q(1, 47))
        require((Q(7, 2) - vol) / 35 == (Q(1, 2) + 2*zeta) / 35)
        require((5 - vol) / 99 == (2 + 2*zeta) / 99 > Q(2, 99))
        one = Q(8, 3) - 2*kap/3
        require((5 - one) / 94 == (7 + 2*kap) / 282 > Q(7, 282))
        require((Q(7, 2) - one) / 35 == (5 + 4*kap) / 210)
        require(45 / (43 - 2*kap) - 1 == (2 + 2*kap) / (43 - 2*kap))
        require(1 / (1 - kap/4) - 1 == kap / (4 - kap))
    return k


if __name__ == "__main__":
    total = 0
    for n in range(2, 8):
        for price in range(1, 5):
            f = [min(31, price*x.bit_count() + ((11*x + x*x) % 17))
                 for x in range(2**n)]
            total += variance_identities(n, f)
    print(total, "nested partitions and observables")
    print(spacing_counts(), "spacing counts")
    print(exponents(), "sets of exponents")

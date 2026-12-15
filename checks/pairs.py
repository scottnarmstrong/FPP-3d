"""Finite algebra tests for Pairs. No scaling limit is checked here."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product


def transition():
    # The two one-step laws have disjoint support. The output law is
    # piecewise affine in g2-g1 with integer breakpoints in [-4,4].
    matrices = [[], []]
    for a, b, c, d in product((0, 1), repeat=4):
        matrices[(a+b+c+d) % 2].append((a, 3+b, 3+c, d))
    assert set(matrices[0]).isdisjoint(matrices[1])

    def evolve(prices, tag):
        return Counter(
            (min(x+a, y+c), min(x+b, y+d))
            for x, y in prices
            for a, b, c, d in matrices[tag]
            for _ in range(prices[x, y])
        )

    cases = 0
    for dy in [Q(i, 2) for i in range(-10, 11)]:
        prices = Counter([(0, dy)])
        for _ in range(3):
            p, q = (evolve(prices, i) for i in range(2))
            assert p == q
            prices = p
            cases += 1
    return cases


def product_derivative():
    # A nonlinear test of four simultaneous costs as layers are switched.
    cases = 0
    for n in range(1, 9):
        def evaluate(tags):
            m = ((0, 1000), (1000, 0))
            for j, b in enumerate(tags):
                step = ((2+b, 4-b+j), (5+b, 3-b))
                m = tuple(tuple(min(row[l]+step[l][y] for l in (0, 1))
                                for y in (0, 1)) for row in m)
            return m[0][0]*m[1][1] - m[0][1]*m[1][0]

        obs = {z: evaluate(z) for z in product((0, 1), repeat=n)}
        for p in (Q(1, 8), Q(1, 3), Q(1, 2), Q(3, 5), Q(15, 16)):
            rhs = lhs = 0
            for z, value in obs.items():
                k = sum(z)
                prob = p**k*(1-p)**(n-k)
                lhs += prob * value * (k/p-(n-k)/(1-p))
                rhs += prob * sum(obs[z[:i]+(1,)+z[i+1:]] -
                                  obs[z[:i]+(0,)+z[i+1:]] for i in range(n))
            assert lhs == rhs
            cases += 1
    return cases


def disjoint():
    # Two distinct initial sites, two intermediate layers of two
    # vertices, and two different terminal sites. Whenever the strict
    # ordering holds all choices of optimizers must be disjoint.
    strict = 0
    for costs in product((0, 1), repeat=12):
        def shortest(x, y):
            options = {(a, b): costs[2*x+a] + costs[4+2*a+b] + costs[8+2*b+y]
                       for a, b in product((0, 1), repeat=2)}
            v = min(options.values())
            return v, [z for z in options if options[z] == v]

        (u, a), (v, b), (w, c), (z, d) = (
            shortest(x, y) for x, y in product((0, 1), repeat=2))
        if u+z == v+w:
            continue
        first, second = (a, d) if u+z < v+w else (b, c)
        strict += 1
        for (x1, y1), (x2, y2) in product(first, second):
            assert x1 != x2 and y1 != y2
    assert strict
    return strict


def scales():
    # Shell ranges, number of sites per center and final losses.
    cases = 0
    for i in range(1, 100):
        a = Q(i, 300)
        b = (a+Q(1, 3))/2
        nu = a/100
        assert 0 < 1-20*nu < 1-5*nu < 1-4*nu < 1-nu < 1-nu/2 < 1
        assert 5*nu*(2+b) < a/2
        assert 20*nu < a
        cases += 1
    assert 1/(1-Q(7, 29)) == Q(29, 22)
    return cases


if __name__ == "__main__":
    print("Pairs of profile laws compared", transition())
    print("Product derivative identities", product_derivative())
    print("Strict assignments with disjoint paths", disjoint())
    print("Scale comparisons", scales())

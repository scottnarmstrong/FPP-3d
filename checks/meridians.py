"""Finite checks for Meridians. Run with Python 3, without external packages.

These examples exercise the probability comparisons and the final balance.
They do not test the asymptotic passage estimates or prove the theorems.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product


def equality_test(times):
    # A three-step detour parallel to one edge, followed by two exit
    # offers with different prices. The third
    # path is a direct shortcut for the first three steps of the first.
    routes = [(0, 1, 2, 4), (0, 1, 2, 5), (3, 4), (3, 5)]
    # Include two distinct exterior prices to test constrained minima.
    costs = (2, 0, 2, 0)

    def evaluate(w):
        prices = [fee + sum(w[i] for i in p) for fee, p in zip(costs, routes)]
        k = min(range(len(routes)), key=prices.__getitem__)
        return prices[k], routes[k]

    states = list(product(times, repeat=6))
    minima = {w: evaluate(w) for w in states}
    rich = Counter()
    marginal = Counter()
    changes = 0
    for w in states:
        v, _ = minima[w]
        marginal[v] += 1
        sites = set()
        for i, t in product(range(6), times):
            u = w[:i] + (t,) + w[i + 1:]
            if minima[u][0] < v:
                assert i in minima[u][1]
                sites.add(i)
                changes += 1
        if len(sites) >= 2:
            rich[v] += 1
    # At least 2 edges and success probability 1/len(times) on each.
    # An output route uses at most 4 edges.
    c = 2 * len(times)
    for v in marginal:
        lower = sum(cnt for z, cnt in marginal.items() if z < v)
        assert rich[v] <= c * lower
        # The conditional one-variable exponential moment used in (2.2).
        assert len(states) - lower + Q(rich[v], c) <= len(states)
    assert rich and changes
    return len(states), changes


def check_pivot():
    # Exhaust finite distributions of independently marked costs, with two
    # finite values and one infinite value. At a tie, some marks can fail.
    distributions = []
    for a, b, d, e in product(range(6), repeat=4):
        if a + b + d + e == 5 and b <= 2 * a:
            distributions.append([(0, False)] * a + [(1, True)] * b +
                                 [(1, False)] * d + [(2, False)] * e)
    moments = 0
    for law in distributions:
        # Exact eighth power for the independent copies after fixing a pivot.
        probabilities = [Q(law.count(s), 5) for s in
                         [(0, False), (1, True), (1, False), (2, False)]]
        a, b, d, e = probabilities
        poly = [Q(1)]
        for _ in range(8):
            poly = [x * (d + e) + y * b for x, y in
                    zip(poly + [0], [0] + poly)]
        for k in range(9):
            assert sum(poly[k:]) <= Q(2, 3) ** k
            moments += 1
    return moments


def check_splitting():
    # All deterministic pair relations on the three two-edge routes on
    # each side, restricted to edge-disjoint pairs. The route tests are
    # decreasing, with different thresholds on either side.
    routes = [(0, 1), (2, 3), (0, 2), (1, 3), (0, 3), (1, 2)]
    pairs = [(r, s) for r in range(6) for s in range(6)
             if set(routes[r]).isdisjoint(routes[s])]
    assert len(pairs) == 6
    cases = 0
    for mask in range(1, 64):
        relation = [p for i, p in enumerate(pairs) if mask >> i & 1]
        previous = Q(0)
        for k in range(5):
            good = 0
            for row in product((0, 1), repeat=4 + k):
                left, right = row[:4], row[4:] + row[k:4]
                good += any(sum(left[l] for l in routes[r]) <= r % 2 and
                            sum(right[l] for l in routes[s]) <= (s // 2) % 2
                            for r, s in relation)
            prob = Q(good, 2 ** (4 + k))
            assert previous <= prob
            previous = prob
            cases += 1
    return cases


def check_swaps():
    # On a matched node list all exchange patterns preserve the sum exactly.
    a = (2, -1, 7, 0, -4, 8, 2, -3, 9)
    b = (-2, -4, -1, 1, 0, 6, 8, 0, 1)
    for select in product((0, 1), repeat=len(a)):
        c = [u if i else v for u, v, i in zip(a, b, select)]
        d = [v if i else u for u, v, i in zip(a, b, select)]
        assert sum(c) + sum(d) == sum(a) + sum(b)
    return 2 ** len(a)


def balance():
    p = Q(21) - Q(1, 40000)
    chi = 1 / (1 + p)
    assert 2 * chi == Q(80000, 879999) > Q(1, 11)
    assert -2 * chi == -2 + 2 * p * chi
    grid = [Q(i, 1000) for i in range(501)] + [chi]
    for x in grid:
        assert min(-2 * x, -2 + 2 * p * x) <= -2 * chi
    return len(grid)


if __name__ == "__main__":
    for weights in ((1, 12), (0, 1, 4)):
        print("Weights, then (states, improving changes)",
              weights, equality_test(weights))
    print("Pivot tail checks", check_pivot())
    print("Single-coordinate splits", check_splitting())
    print("Layer swaps", check_swaps())
    print("Power comparisons", balance())

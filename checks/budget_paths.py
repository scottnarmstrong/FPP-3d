"""Exhaustive small tests for Sections 2, 5 and 6 of Budget.

These are illustrations of individual inequalities. They use no asymptotic
localization or regularity assumption. Run with Python 3 and asserts enabled.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product


if not __debug__:
    raise RuntimeError("Run without -O to enable the exact checks.")


def grid():
    vertices = list(product(range(4), range(2)))
    edges = [(p, q) for p in vertices for q in vertices
             if p < q and sum(abs(x-y) for x, y in zip(p, q)) == 1]
    edges.sort(key=lambda e: (max(p[0] for p in e), e))
    adj = defaultdict(list)
    for i, (p, q) in enumerate(edges):
        adj[p].append((i, q))
        adj[q].append((i, p))

    def paths(p=(0, 0), seen=(), steps=()):
        if p == (3, 1):
            yield seen+(p,), steps
            return
        for i, q in adj[p]:
            if q not in seen:
                yield from paths(q, seen+(p,), steps+(i,))

    return edges, list(paths())


def test_grid(base):
    edges, paths = grid()
    n = len(edges)
    deltas = [1+i % 3 for i in range(n)]
    masks = [sum(1 << i for i in steps) for _, steps in paths]
    # The first edge in lexicographic order is the most significant.
    lex = [tuple((m >> i) & 1 for i in range(n)) for m in masks]
    winner, value = {}, {}
    tied = 0
    for b in range(1 << n):
        weights = [base+(b >> i & 1)*deltas[i] for i in range(n)]
        costs = [sum(weights[i] for i in s) for _, s in paths]
        p = min(range(len(paths)), key=lambda j: (costs[j], lex[j]))
        winner[b], value[b] = p, costs[p]
        tied += costs.count(costs[p]) > 1

    flips, recovered, projections = 0, 0, 0
    for b, p in winner.items():
        h = b & masks[p]
        while h:
            assert winner[b ^ h] == p
            assert value[b]-value[b ^ h] == sum(deltas[i] for i in range(n) if h >> i & 1)
            flips += 1
            h = (h-1) & b & masks[p]

    for cut in range(1, 4):
        m = sum(q[0] <= cut for _, q in edges)
        history, groups = {}, defaultdict(list)
        for b, p in winner.items():
            early = b & ((1 << m)-1)
            groups[early].append(b)
            vertices, steps = paths[p]
            for j, w in enumerate(vertices):
                if all(i < m for i in steps[:j]):
                    key = (early, w)
                    assert history.setdefault(key, steps[:j]) == steps[:j]
                    recovered += 1
        for center in range(0, 9):
            for r in range(3):
                clip = {b: max(center-r-max(deltas), min(center+r+max(deltas), v))
                        for b, v in value.items()}
                for trials in groups.values():
                    ss = 0
                    for i in range(m, n):
                        corr = sum((2*(b >> i & 1)-1)*clip[b] for b in trials)
                        event = sum(1 for b in trials if b & masks[winner[b]] & (1 << i)
                                    and abs(value[b]-center) <= r)
                        assert corr >= deltas[i]*event
                        ss += corr**2
                        projections += 1
                    assert ss <= len(trials)*sum(clip[b]**2 for b in trials) - sum(
                        clip[b] for b in trials)**2
    return tied, flips, recovered, projections


def stopped():
    # The three prefix projections on {0,1}^3. Group widths are fractional.
    lengths = [Q(1, 3), Q(1), Q(5, 6)]
    family = [[Q((a+2*x+(x >> 1)*a) % 7, 6) for x in range(8)] for a in range(7)]

    def sums(g):
        return [sum(width*sum(g[y] for y in range(8) if x >> j == y >> j)/2**j
                    for j, width in zip([2, 1, 0], lengths)) for x in range(8)]

    count = 0
    for f, g in product(family, repeat=2):
        B = sum(a*b for a, b in zip(f, sums(f)))
        Z = sums(g)
        for d in [Q(i, 8) for i in range(1, 19)]:
            left = sum(a*min(z, d) for a, z in zip(f, Z))
            right = sum(a*min(z, d) for a, z in zip(g, Z))
            assert left**2 <= B*right
            count += 1
    return count


if __name__ == "__main__":
    print("base, ties, lowered subsets, recovered prefixes, signed projections")
    for base in (0, 1):
        print(base, *test_grid(base))
    print("truncated comparisons", stopped())

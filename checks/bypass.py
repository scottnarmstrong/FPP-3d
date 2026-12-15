"""Finite checks for Bypass, Section 3.

For each state of a four-rung ladder with two disjoint squares, test
the metric, canonical expansion, ties, and every subset of changes.
Separately check the corridor for every translation of the anchor grid.
Python 3.10+ without dependencies. These examples do not prove the
probabilistic or asymptotic statements.
"""
from functools import lru_cache
from itertools import combinations, pairwise, product
from math import inf

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def ladder():
    vertices = list(range(8))
    edges = [(i, i + 1) for i in [0, 1, 2, 4, 5, 6]] + [(i, i + 4) for i in range(4)]
    index = {frozenset(e): i for i, e in enumerate(edges)}
    neighbors = [[sum(e) - v for e in edges if v in e] for v in vertices]
    detours = {0: (6, 3, 7), 2: (8, 5, 9)}

    def trace(v, w, visited):
        if v == w:
            yield ()
        else:
            for t in neighbors[v]:
                if t not in visited:
                    first = index[frozenset((v, t))]
                    for part in trace(t, w, visited | {t}):
                        yield (first,) + part

    paths = {}
    for pair in combinations(vertices, 2):
        paths[pair] = sorted(
            trace(*pair, {pair[0]}), key=lambda p: (len(p), tuple(int(i in p) for i in range(10)))
        )

    @lru_cache(maxsize=2000)
    def opt(weights, pair):
        scores = [sum(weights[i] for i in row) for row in paths[pair]]
        best = min(scores)
        return best, paths[pair][scores.index(best)], scores.count(best)

    n_pairs = flips = tied = both = 0
    for cap in (9, inf):
        for physical in product((1, cap), repeat=len(edges)):
            compressed = list(physical)
            for i, bypass in detours.items():
                if physical[i] > 1 and all(physical[k] == 1 for k in bypass):
                    compressed[i] = 3
            for pair in paths:
                value, path, _ = opt(tuple(compressed), pair)
                old, _, ties = opt(physical, pair)
                assert value == old
                if value == inf:
                    continue
                n_pairs += 1
                tied += ties > 1
                changes = set(path) & {i for i in detours if compressed[i] == 3}
                expanded = []
                sites = [pair[0]]
                for i in path:
                    if i in changes:
                        detour = detours[i]
                        steps = detour if sites[-1] == edges[i][0] else reversed(detour)
                    else:
                        steps = [i]
                    for k in steps:
                        assert sites[-1] in edges[k]
                        sites.append(sum(edges[k]) - sites[-1])
                        expanded.append(k)
                assert sites[-1] == pair[1] and len(set(sites)) == len(sites)
                assert sum(physical[k] for k in expanded) == value
                for i, detour in detours.items():
                    if compressed[i] == 3:
                        assert (set(detour) <= set(expanded)) == (i in changes)
                for k in range(1, len(changes) + 1):
                    for chosen in combinations(changes, k):
                        lower = tuple(1 if i in chosen else w for i, w in enumerate(compressed))
                        new = tuple(1 if i in chosen else w for i, w in enumerate(physical))
                        best, after, _ = opt(lower, pair)
                        assert best == value - 2 * k and after == path
                        assert opt(new, pair)[0] == best
                        flips += 1
                        both += k == 2
    assert min(n_pairs, tied, flips, both) > 0
    print(n_pairs, "finite endpoint cases,", tied, "with ties,", flips, "changes,", both, "doubles")


def corridor(d):
    phase = list(product(range(4), repeat=d))
    start = [0] + [4] * (d - 1)
    points = [tuple(start)]
    anchors = []

    def advance(i, end):
        while start[i] != end:
            start[i] += 1 if start[i] < end else -1
            points.append(tuple(start))

    for i, r in enumerate(phase):
        advance(0, 16 * i + 4 + r[0])
        anchors.append(tuple(start))
        advance(1, start[1] + 1)
        advance(0, start[0] + 1)
        advance(1, start[1] - 1)
        advance(0, 16 * i + 12)
        if i + 1 < len(phase):
            for j in range(1, d):
                advance(j, 4 + phase[i + 1][j])
    assert len(set(points)) == len(points)
    assert all(sum(abs(x - y) for x, y in zip(v, w)) == 1 for v, w in pairwise(points))
    assert all(0 <= x <= 10 for v in points for x in v[1:])
    for r in phase:
        assert sum(all((x + y) % 4 == 0 for x, y in zip(r, a)) for a in anchors) == 1
    print("Dimension", d, "checked all", len(phase), "grid offsets.")


if __name__ == "__main__":
    ladder()
    for dimension in (2, 3, 4):
        corridor(dimension)

"""Exhaustive examples for the mixed-path injection in Cuts, Section 4.

Every bit string occurs, including deterministic zero weights between
some pairs of vertices. Exact path costs have a primary integer time
and a secondary vector of edge counts in lexicographic order.
"""

from collections import defaultdict
from functools import lru_cache
from itertools import product


def check_graph(edges, base, increments, target, fixed):
    n = len(edges)
    adj = defaultdict(list)
    for i, (x, y) in enumerate(edges):
        adj[x].append((y, i))
        adj[y].append((x, i))

    @lru_cache(None)
    def paths(x, y, used=frozenset()):
        if x == y:
            return ((),)
        return tuple((i,) + r for z, i in adj[x] if z not in used
                     for r in paths(z, y, used | {x}))

    @lru_cache(None)
    def best(x, y, bits):
        def price(path):
            time = sum(base[i] + increments[i] * bits[i] for i in path)
            return time, tuple(int(i in path) for i in range(n))
        return min(paths(x, y), key=price)

    classes = defaultdict(list)
    for bits in product(range(2), repeat=n):
        path = best(0, target, bits)
        labels = tuple(b if i not in path or i in fixed else None
                       for i, b in enumerate(bits))
        classes[(path, labels)].append(bits)
        high = [i for i in path if bits[i]]
        for choices in product(range(2), repeat=len(high)):
            lowered = list(bits)
            for i, b in zip(high, choices):
                lowered[i] = b
            assert best(0, target, tuple(lowered)) == path

    mixtures = set()
    changed = 0
    for (path, labels), rows in classes.items():
        w = 0
        for k, i in enumerate(path, 1):
            u, v = edges[i]
            w = v if w == u else u
            p, q = path[:k], path[k:]
            left = {tuple(row[j] for j in p) for row in rows}
            right = {tuple(row[j] for j in q) for row in rows}
            for a, b in product(left, right):
                bits = list(labels)
                for j, val in zip(path, a + b):
                    bits[j] = val
                bits = tuple(bits)
                assert best(0, w, bits) == p
                assert best(w, target, bits) == q
                assert (w, bits) not in mixtures
                mixtures.add((w, bits))
                changed += best(0, target, bits) != path
    assert len(mixtures) <= len(adj) * 2 ** n
    print(len(classes), "classes,", len(mixtures), "mixtures,", changed,
          "with a different global path")
    return changed


if __name__ == "__main__":
    graph = [(0, 1), (0, 2), (1, 2), (1, 3), (2, 4), (3, 4), (3, 5), (4, 5), (1, 4)]
    total = 0
    for fixed in [set(), {0, 3, 6}, {2, 4, 7}]:
        total += check_graph(graph, [0] * 9, [1] * 9, 5, fixed)
        total += check_graph(graph, [i % 3 for i in range(9)],
                             [i % 4 + 1 for i in range(9)], 5, fixed)
    assert total > 0

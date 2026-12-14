"""Exhaustive examples for Tilts, including zero weights, ties and inactive edges.

Use h = log(2), measure the mass in units of 2**(-sum_i max_cost[i]),
and exhaust all choices of marks inside each class. No random samples.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import product


def graph_test(edges, base, increments, target):
    size = len(edges)
    adj = defaultdict(list)
    for i, (x, y) in enumerate(edges):
        adj[x].append((y, i))
        adj[y].append((x, i))

    @lru_cache(None)
    def paths(x, used=frozenset()):
        if x == target:
            return ((),)
        return tuple((i,) + r for z, i in adj[x] if z not in used
                     for r in paths(z, used | {x}))

    def cost(path, bits):
        return sum(base[i] + increments[i] * bits[i] for i in path)

    @lru_cache(None)
    def best(bits):
        def price(path):
            return cost(path, bits), tuple(int(i in path) for i in range(size))
        return min(paths(0), key=price)

    power = sum(base) + sum(increments)

    def weight(bits):
        return 2 ** (power - cost(best(bits), bits))

    classes = defaultdict(list)
    for bits in product(*(range(1 + int(bool(val))) for val in increments)):
        path = best(bits)
        labels = tuple(b if i not in path else None for i, b in enumerate(bits))
        classes[(path, labels)].append(bits)

    mix = defaultdict(int)
    names = {}
    actual = {}
    recovered = defaultdict(int)
    for (path, labels), rows in classes.items():
        factor = 2 ** (power - sum(base[i] + increments[i] for i in path))
        for bits in rows:
            actual[bits] = weight(bits)
        for mask in product(*(range(1 + int(bool(increments[i]))) for i in path)):
            count = factor
            marks = set()
            for i, marked in zip(path, mask):
                if marked:
                    count *= 2 ** increments[i] - 1
                    marks.add(i)
            pool = [row for row in rows if all(not row[i] for i in marks)]
            for bits in pool:
                recovered[bits] += count
            w = 0
            for j, i in enumerate(path, 1):
                x, y = edges[i]
                w = x if w == y else y
                left = {tuple(b[t] for t in path[:j]) for b in pool}
                right = {tuple(b[t] for t in path[j:]) for b in pool}
                for l, r in product(left, right):
                    row = list(labels)
                    for t, val in zip(path, l + r):
                        row[t] = val
                    key = (w, tuple(row))
                    name = (path, labels, j, l, r)
                    assert names.setdefault(key, name) == name
                    mix[key] += count

    assert recovered == actual
    strict = 0
    for (w, bits), value in mix.items():
        assert value <= actual[bits]
        strict += int(value < actual[bits])
    assert sum(mix.values()) <= len(adj) * sum(actual.values())
    print(len(actual), "inputs,", len(names), "mixtures,", strict, "strict inequalities")
    return strict


def powers():
    gamma, tau = Fraction(3, 217), Fraction(6, 217)
    p = 1 / gamma
    q = p * (tau + Fraction(1, 2)) - 1
    assert (p, q) == (Fraction(217, 3), Fraction(223, 6))
    assert p / (p - 1) == Fraction(217, 214)
    assert q / (p - 1) == Fraction(223, 428)
    assert ((Fraction(1, 2) - tau) * p + q) / (p - 1) == 1
    for b in (12, 14):
        assert Fraction(99, 100) * Fraction(135, 100) ** (5*b) > 4**b
        assert Fraction(11, 8) ** (5*b) > 2 * 4**b
        assert Fraction(35, 100) < Fraction(99, 100)*Fraction(36, 100)
        assert Fraction(11, 8)*Fraction(36, 100) < Fraction(1, 2)
        assert (2**(7*b+16))**(5*b)*4*4**b == 2**(2+2*b+5*b*(7*b+16))
    print("Power and logarithm identities verified")


if __name__ == "__main__":
    powers()
    graph = [(0, 1), (0, 2), (1, 2), (1, 3), (2, 4), (3, 4), (3, 5), (4, 5), (1, 4)]
    total = graph_test(graph, [0] * 9, [1] * 9, 5)
    total += graph_test(graph, [i % 3 for i in range(9)], [1 + (i % 4) for i in range(9)], 5)
    total += graph_test(graph, [0] * 9, [i % 4 for i in range(9)], 5)
    assert total > 0

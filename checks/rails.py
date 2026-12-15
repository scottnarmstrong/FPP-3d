"""Finite checks for Sections 2 and 4 of Rails.

On the ordinary six-site ladder enumerate weights and every finite simple path.
Use an exact three-point law to check the ordered conditional sampling step.
These checks do not address any large-distance estimates.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import inf


sites = tuple(product(range(3), range(2)))
edges = tuple(sorted(
    (a, b) for a, b in combinations(sites, 2)
    if sum(abs(x - y) for x, y in zip(a, b)) == 1
))
pairs = tuple(combinations(sites, 2))
values = (0, 1, inf)


def paths(a, b, seen=()):
    if a == b:
        yield (a,)
        return
    for v in sites:
        if v not in seen and tuple(sorted((a, v))) in edges:
            for tail in paths(v, b, seen + (a,)):
                yield (a,) + tail


def steps(path):
    return [edges.index(tuple(sorted(e))) for e in zip(path, path[1:])]


options = {
    pair: [(p, steps(p), tuple(int(i in steps(p)) for i in range(len(edges))))
           for p in paths(*pair)]
    for pair in pairs
}


def chosen(times):
    result = {}
    for pair, choices in options.items():
        key, path = min(((sum(times[i] for i in s), len(s), vector), p)
                        for p, s, vector in choices)
        if key[0] != inf:
            result[pair] = path
            result[pair[::-1]] = path[::-1]
    return result


def selection():
    cases = unchanged = between = 0
    for old in product(values, repeat=len(edges)):
        new = (0,) + old[1:-1] + (0,)
        first, second = chosen(old), chosen(new)
        for (x, y), path in second.items():
            cases += 1
            es = steps(path)
            changed = [i for i, e in enumerate(es) if old[e] > new[e]]
            for a, b in combinations(range(len(path)), 2):
                segment = path[a:b + 1]
                endpoints = path[a], path[b]
                assert second[endpoints] == segment
                if not any(a <= j < b for j in changed):
                    assert first[endpoints] == segment
                    unchanged += 1
            if len(changed) == 2:
                # The two changed edges are on opposite ends of the graph.
                a, b = changed[0] + 1, changed[1]
                assert first[path[a], path[b]] == path[a:b + 1]
                between += 1
    assert between > 0
    print(cases, "oriented selections,", unchanged, "unchanged segments,",
          between, "paths using both changes")


def coupling():
    # Two parallel two-edge routes. The fast event allows either one.
    event = [x for x in product(values, repeat=4)
             if min(sum(x[:2]), sum(x[2:])) <= 1]
    common = Counter({((), ()): Fraction(1)})
    for k in range(4):
        nxt = Counter()
        for (old, new), mass in common.items():
            c = Counter(x[k] for x in event if x[:k] == new)
            left = Fraction(0)
            for v in values:
                right = left + Fraction(c[v], sum(c.values()))
                for i, w in enumerate(values):
                    overlap = min(right, Fraction(i + 1, 3)) - max(left, Fraction(i, 3))
                    if overlap > 0:
                        assert v <= w
                        nxt[old + (w,), new + (v,)] += mass * overlap
                left = right
        common = nxt
    p, q = Counter(), Counter()
    for (x, y), mass in common.items():
        p[x] += mass
        q[y] += mass
    assert p == Counter({x: Fraction(1, 81) for x in product(values, repeat=4)})
    assert q == Counter({x: Fraction(1, len(event)) for x in event})
    print(len(common), "ordered pairs in the coupling, both marginals checked")


if __name__ == "__main__":
    selection()
    coupling()

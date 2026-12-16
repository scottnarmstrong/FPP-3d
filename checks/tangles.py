"""Exhaustive small graph checks for Tangles, Sections 2 and 3.

No random input. Each path is represented by its sequence of edge numbers.
This checks finite graph implications only, not the FPP estimates.
"""
from functools import lru_cache
from itertools import combinations, product
from math import inf


edges = [(0, 1), (1, 2), (3, 4), (4, 5), (0, 3), (1, 4), (2, 5)]
pairs = [(0, 5), (0, 2), (0, 3), (1, 4), (1, 5)]
all_edges = set(range(len(edges)))


def paths(u, end, seen=(), walk=()):
    if u == end:
        yield walk
        return
    for i, (a, b) in enumerate(edges):
        if u != a and u != b:
            continue
        v = a + b - u
        if v not in seen:
            yield from paths(v, end, seen + (u,), walk + (i,))


def endpoints(arc):
    result = set()
    for i in arc:
        result.symmetric_difference_update(edges[i])
    return result


def changes(p, times):
    for j, i in enumerate(p):
        for weight in (0, 1):
            if weight < times[i]:
                yield j, j + 1, i, weight
    if set(times) <= {1, inf}:
        for j in range(len(p) - 2):
            ends = endpoints(p[j:j + 3])
            for i, e in enumerate(edges):
                if times[i] == inf and ends == set(e):
                    yield j, j + 3, i, 1


def test(pair):
    paths_xy = list(paths(*pair))

    @lru_cache(maxsize=None)
    def opt(times):
        costs = [sum(times[i] for i in p) for p in paths_xy]
        best = min(costs)
        fam = [p for p, c in zip(paths_xy, costs) if c == best < inf]
        return best, fam

    tied = edits = cuts = shortcuts = 0
    families = set()
    for times in product((0, 1, 2, inf), repeat=len(edges)):
        best, fam = opt(times)
        if not fam:
            continue
        common = set.intersection(*map(set, fam))
        tied += len(fam) > 1
        if tuple(fam) not in families:
            families.add(tuple(fam))
            # The largest zone avoiding all common edges already suffices.
            assert any(set(p) & set(q) == common for p in fam for q in fam)
            # Check every possible smaller zone as well.
            for k in range(len(edges) + 1):
                for zone in combinations(all_edges, k):
                    assert (not common.intersection(zone)) == any(
                        not (set(p) & set(q)).intersection(zone)
                        for p in fam for q in fam
                    )
                    cuts += 1
        for p in fam:
            order = tuple(i for i in p if i in common)
            assert all(tuple(i for i in q if i in common) == order for q in fam)
            for a, b, i, weight in changes(p, times):
                new = times[:i] + (weight,) + times[i + 1:]
                best2, fam2 = opt(new)
                assert best2 == best - sum(times[j] for j in p[a:b]) + weight
                assert best2 < best and all(i in q for q in fam2)
                left = next((f for f in reversed(p[:a]) if f in common), None)
                right = next((f for f in p[b:] if f in common), None)
                l = p.index(left) + 1 if left is not None else 0
                r = p.index(right) if right is not None else len(p)
                mid = p[l:a] + (i,) + p[b:r]
                for q in fam:
                    first = q.index(left) + 1 if left is not None else 0
                    last = q.index(right) if right is not None else len(q)
                    assert q[:first] + mid + q[last:] in fam2
                edits += 1
                shortcuts += b - a == 3
    return tied, cuts, edits, shortcuts


if __name__ == "__main__":
    counts = tuple(map(sum, zip(*(test(pair) for pair in pairs))))
    print("tied cases, cut checks, edits, shortcut edits", counts)
    assert all(c > 0 for c in counts)

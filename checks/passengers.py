"""Finite checks for Passengers.

Check all binary time assignments on a small cyclic graph with zero edges.
Check the two optimal boundary routes and the full rectangle distance for
equal sums of short integer words. These tests are separate from the
probabilistic estimates in the manuscript.
"""
from functools import lru_cache
from heapq import heappop, heappush
from itertools import combinations, product


def edge(x, y):
    return min(x, y), max(x, y)


def check_insertions():
    # A ladder with two end leaves. These leaves give compulsory edges
    # even when every time vanishes.
    graph_edges = [(i, i+1) for i in [0, 1, 3, 4]] + [
        (0, 3), (1, 4), (2, 5), (0, 6), (5, 7)]
    nbr = {x: [] for x in range(8)}
    for x, y in graph_edges:
        nbr[x].append(y)
        nbr[y].append(x)

    @lru_cache(maxsize=None)
    def paths(x, y):
        def extend(p):
            if p[-1] == y:
                yield p
            else:
                for z in nbr[p[-1]]:
                    if z not in p:
                        yield from extend(p + (z,))
        return tuple(extend((x,)))

    @lru_cache(maxsize=None)
    def edges(p):
        return tuple(edge(x, y) for x, y in zip(p, p[1:]))

    @lru_cache(maxsize=None)
    def scores(p):
        # Include a signed score sensitive to the orientation of a step.
        return (sum(((2*x+3*y) % 7)-3 for x, y in zip(p, p[1:])),
                1-len(p), len(p)-1)

    n = 0
    for bits in product(range(2), repeat=len(graph_edges)):
        times = dict(zip(graph_edges, bits))

        @lru_cache(maxsize=None)
        def winners(u, v):
            cost = {p: sum(times[b] for b in edges(p)) for p in paths(u, v)}
            best = min(cost.values())
            return [p for p in cost if cost[p] == best]

        for x, y in combinations(nbr, 2):
            family = winners(x, y)
            common = set.intersection(*(set(edges(p)) for p in family))
            # If no edge outside the compulsory set can be avoided in
            # pairs, the integral capacity argument would fail.
            assert any(set(edges(p)).intersection(edges(q)) == common
                       for p, q in product(family, repeat=2))
            order = {tuple((u, v) for u, v in zip(p, p[1:]) if edge(u, v) in common)
                     for p in family}
            assert len(order) == 1
            for (_, left), (right, _) in combinations(order.pop(), 2):
                arcs = winners(left, right)
                for p in family:
                    i, j = p.index(left), p.index(right)
                    assert i <= j
                    for arc in arcs:
                        assert (p[:i]+arc+p[j+1:]) in family
                        n += 1
                for a in range(3):
                    p = max(family, key=lambda route: scores(route)[a])
                    i, j = p.index(left), p.index(right)
                    assert scores(p[i:j+1])[a] == max(scores(q)[a] for q in arcs)
    return n


def check_pattern(A, B):
    m, b = len(A), len(B)
    assert m <= b and sum(A) == sum(B)
    K = max(1, *A, *B)
    w = min(A+B)
    assert w < K
    H0 = (b*K+K-w-1)//(K-w)
    if m == b:
        height = H0+1
        k = 1
    else:
        k = 2*(H0//(b-m)+1)
        height = k*(b-m)//2
    width = b*k
    bottom, top = (A+(w,)*(b-m))*k, B*k
    left, right = (-1, 0), (width+1, 0 if m < b else height)
    costs = {edge(left, (0, 0)): K, edge((width, right[1]), right): K}
    for j in range(height):
        for i in (0, width):
            costs[edge((i, j), (i, j+1))] = w
    for i in range(width):
        costs[edge((i, 0), (i+1, 0))] = bottom[i]
        costs[edge((i, height), (i+1, height))] = top[i]
    lower = sum(bottom)+(height*w if m == b else 0)+2*K
    upper = sum(top)+(height*w if m == b else 2*height*w)+2*K
    assert lower == upper
    assert lower == k*sum(B)+(height*w if m == b else 2*height*w)+2*K
    # All unspecified bonds take their smallest allowed value.
    d = {left: 0}
    queue = [(0, left)]
    while queue:
        s, v = heappop(queue)
        if s != d[v]:
            continue
        if v == right:
            assert s == lower
            return
        i, j = v
        for z in [(i+1, j), (i-1, j), (i, j+1), (i, j-1)]:
            if not (-1 <= z[0] <= width+1 and 0 <= z[1] <= height):
                continue
            t = s+costs.get(edge(v, z), K)
            if t < d.get(z, t+1):
                d[z] = t
                heappush(queue, (t, z))
    raise AssertionError("disconnected rectangle")


if __name__ == "__main__":
    print(f"{check_insertions()} compulsory-edge insertions checked")
    # Include the empty word, repeated atoms, zero, opposite orders
    # and a largest atom at the prescribed off-route bound.
    words = [a for m in range(4) for a in product(range(4), repeat=m)]
    count = 0
    for A, B in combinations(words, 2):
        if sum(A) == sum(B):
            check_pattern(A, B)
            count += 1
    print(f"{count} equal-sum rectangles checked")

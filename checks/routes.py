"""Finite checks for The probability of fast passage on the lattice.

The examples test the exact transfer with returns, the path exchange, the
two-edge detour and the arithmetic correction. None test a limiting estimate.
"""
from heapq import heappop, heappush
from itertools import product
from math import gcd
from random import Random


def grid(length, width):
    return [((x, y), (x + dx, y + dy))
            for x in range(length + 1) for y in range(width)
            for dx, dy in [(1, 0), (0, 1)]
            if x + dx <= length and y + dy < width]


def graph(costs, lo, hi):
    edges = {}
    for (x, y), cost in costs.items():
        if x[0] >= lo and y[0] <= hi:
            edges.setdefault(x, []).append((y, cost))
            edges.setdefault(y, []).append((x, cost))
    return edges


def best(edges, start):
    queue = [(0, (start,))]
    table = {}
    while queue:
        d, path = heappop(queue)
        u = path[-1]
        if u in table:
            continue
        table[u] = (d, path)
        for v, c in edges[u]:
            if v not in table:
                heappush(queue, (d + c, path + (v,)))
    return table


def transfer():
    rng = Random(6479)
    edges = grid(4, 3)
    start = (0, 0)
    # This corridor comes back to layer 1 after reaching layer 3.
    line = [(0, 0), (1, 0), (2, 0), (3, 0), (3, 1), (2, 1), (1, 1), (1, 2), (2, 2), (3, 2), (4, 2)]
    route = {tuple(sorted(pair)) for pair in zip(line, line[1:])}
    varied = [e for e in edges if e not in route][:7]
    examples = []
    for bits in product([1, 17], repeat=len(varied)):
        costs = {e: 1 if e in route else 17 for e in edges}
        costs.update(dict(zip(varied, bits)))
        examples.append(costs)
    for _ in range(600):
        examples.append({e: rng.choice([1, 3, 7, 17]) for e in edges})

    need_old = 0
    exchanges = 0
    checked = 0
    for costs in examples:
        full = graph(costs, 0, 4)
        left = graph(costs, 0, 2)
        right = graph(costs, 2, 4)
        starts = [(0, i) for i in range(3)]
        mid = [(2, i) for i in range(3)]
        end = [(4, i) for i in range(3)]
        kernel = {x: best(full, x) for x in starts + mid}
        suffix = {x: best(right, x) for x in mid}
        prefix = best(left, start)
        for y in end:
            t = kernel[start][y][0]
            transfer_cost = min(prefix[x][0] + kernel[x][y][0] for x in mid)
            no_return = min(prefix[x][0] + suffix[x][y][0] for x in mid)
            assert t == transfer_cost <= no_return
            need_old += int(t < no_return)
        # Initial costs give initial weights 2**(-cost).
        for u, v in [((0, 6, 8), (9, 3, 1)), ((0, 0, 0), (1, 3, 2))]:
            def output(w, y):
                return min((w[i] + kernel[a][y][0], i, kernel[a][y][1])
                           for i, a in enumerate(starts))
            for y, z in product(end, end):
                uy, i, one = output(u, y)
                vz, j, two = output(v, z)
                uz = output(u, z)[0]
                vy = output(v, y)[0]
                checked += 1
                if uy + vz < uz + vy:
                    assert set(one).isdisjoint(two)
                    assert uz + vy <= uy + vz + u[j] + v[i] - u[i] - v[j]
                    exchanges += 1
    assert exchanges > 0 and need_old > 0
    print(len(examples), "environments,", need_old, "strict returns,",
          exchanges, "positive determinants among", checked, "tests")


def local_change():
    edges = grid(20, 5)
    count = 0
    for a, b in [(1, 2), (3, 5), (3, 7), (5, 7), (1, 17)]:
        for mode in ("edge", "detour"):
            def route(changed):
                costs = {e: b for e in edges}
                path = [(x, 2) for x in range(21)]
                if mode == "detour" and changed:
                    path = path[:7] + [(x, 3) for x in range(6, 15)] + path[14:]
                for x, y in zip(path, path[1:]):
                    costs[tuple(sorted((x, y)))] = a
                if mode == "edge" and changed:
                    costs[((9, 2), (10, 2))] = b
                return graph(costs, 0, 20)
            old, changed = route(False), route(True)
            for i in range(6):
                d0, d1 = best(old, (i, 2)), best(changed, (i, 2))
                for j in range(15, 21):
                    x, y = d0[(j, 2)][0], d1[(j, 2)][0]
                    assert x == (j-i) * a
                    assert y - x == (b-a if mode == "edge" else 2*a)
                    assert (y - (j-i)*a) % gcd(2*a, b-a) == 0
                    count += 1
    print(count, "changes of route cost and congruences verified")


if __name__ == "__main__":
    transfer()
    local_change()

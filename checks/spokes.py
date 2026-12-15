"""Exact finite checks for the four-visit argument in Spokes, Section 9.

The graph metric is only an illustration of the deterministic comparison.
There are unit gaps, so a vertical bridge pays its actual edge weight.
"""
from itertools import product
from random import Random

from routes import best, graph, grid


def compare():
    rng = Random(39741)
    sides = range(7)
    edges = grid(10, len(sides))
    checked = returns = forced = tied = 0

    def examples():
        # This low-cost path first reaches 4, goes back to 1, crosses
        # the middle and returns from 9 to 6 before the last visit to 8.
        corridor = ([(i, 1) for i in range(5)] + [(4, 2)] +
                    [(i, 3) for i in range(4, 0, -1)] + [(1, 4)] +
                    [(i, 5) for i in range(1, 10)] + [(9, 4)] +
                    [(i, 3) for i in range(9, 5, -1)] + [(6, 2)] +
                    [(i, 1) for i in range(6, 11)])
        cheap = {tuple(sorted(pair)) for pair in zip(corridor, corridor[1:])}
        yield {e: (1 if e in cheap else 80) for e in edges}
        for _ in range(80):
            yield {e: rng.choice([1, 1, 2, 5, 15, 25]) for e in edges}
        for _ in range(12):
            yield {e: (1 if e[0][1] == e[1][1] == 3 else rng.choice([3, 5, 8]))
                   for e in edges}

    for weights in examples():
        full = graph(weights, 0, 10)
        right = graph(weights, 8, 10)
        left = graph(weights, 0, 2)
        central = graph(weights, 3, 7)
        middle = {a: best(central, (3, a)) for a in sides}
        suffix = {y: best(right, (10, y)) for y in sides}
        for x in sides:
            total = best(full, (0, x))
            start = best(left, (0, x))
            for y in sides:
                cost, path = total[10, y]
                times = [p[0] for p in path]
                i, l = times.index(2), len(path)-1-times[::-1].index(8)
                k = times.index(7)
                j = max(t for t in range(k) if times[t] == 3)
                assert i < j < k < l
                assert max(times[:i+1]) == 2 and min(times[l:]) == 8
                assert min(times[j:k+1]) == 3 and max(times[j:k+1]) == 7
                z, a, b, v = (path[t][1] for t in (i, j, k, l))
                inner = sum(weights[tuple(sorted(pair))]
                            for pair in zip(path[j:k], path[j+1:k+1]))
                assert inner == middle[a][7, b][0]
                lower = (start[2, z][0] + abs(z-a) + inner +
                         abs(v-b) + suffix[y][8, v][0])
                trials = sorted(start[2, u][0] + weights[(2, u), (3, u)]
                                + middle[u][7, t][0] + weights[(7, t), (8, t)]
                                + suffix[y][8, t][0] for u, t in product(sides, repeat=2))
                assert lower <= cost <= trials[0]
                tied += int(trials[0] == trials[1])
                # Minimize over the two free outer visit points first.
                L = [min(start[2, u][0] + abs(u-c) for u in sides) for c in sides]
                R = [min(suffix[y][8, u][0] + abs(u-c) for u in sides) for c in sides]
                far = min(L[c] + middle[c][7, d][0] + R[d]
                          for c, d in product(sides, repeat=2)
                          if max(abs(c-3), abs(d-3)) >= 2)
                if far > trials[0]:
                    assert max(abs(a-3), abs(b-3)) < 2
                    forced += 1
                returns += int(min(times[i:j+1]) < 2 and max(times[k:l+1]) > 8)
                checked += 1
    assert min(returns, forced, tied) > 0
    print(checked, "four-visit bounds,", returns, "returns on both sides,",
          forced, "strict barriers,", tied, "ties in the trial minimum")


if __name__ == "__main__":
    compare()

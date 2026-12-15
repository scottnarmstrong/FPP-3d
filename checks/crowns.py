"""Finite checks for the formulas in Crowns, using the Python standard library.

The graph has three infinite rails of unit longitudinal cost. Every level has
the same triangle of lateral costs. The distance between two sites is the
sum of the change in depth in absolute value and the lateral distance.
This tests the deterministic identities and permits zero costs and ties.
It cannot test the probability estimates for an independent random field.
"""

from itertools import product, permutations

R = range(3)


def run():
    triangles = detours = duplicates = profiles = triples = 0
    for a, b, c in product(range(5), repeat=3):
        d = [[0, a, b], [a, 0, c], [b, c, 0]]
        for k, i, j in product(R, repeat=3):
            d[i][j] = min(d[i][j], d[i][k] + d[k][j])
        triangles += 1
        # The base site is on rail 0. Remove the common depth term.
        ray = [tuple(d[0][i]-d[x][i] for x in R) for i in R]
        for i, j in permutations(R, 2):
            detour = 2*d[i][j]
            gaps = [ray[i][x]-ray[j][x] for x in R]
            assert max(gaps)-min(gaps) == detour
            assert (ray[i] == ray[j]) == (detour == 0)
            detours += 1
            duplicates += int(ray[i] == ray[j])
        for r, s in product(range(-4, 5), repeat=2):
            f = (0, r, s)
            if any(f[i]-f[j] > d[i][j] for i, j in permutations(R, 2)):
                continue
            coeff = [min(f[x]-row[x] for x in R) for row in ray]
            assert max(coeff) == 0
            active = [set(i for i in R if ray[i][x]+coeff[i] == f[x])
                      for x in R]
            assert all(active)
            assert bool(set.intersection(*active)) == (f in ray)
            assert tuple(max(row[x]+v for row, v in zip(ray, coeff))
                         for x in R) == f
            profiles += 1
        # Delays 0, 1/4, 1/2. Work in units of 1/16.
        delay = (0, 4, 8)
        winners = [max(R, key=lambda x: 16*row[x]-delay[x]) for row in ray]
        for row, w in zip(ray, winners):
            assert all(16*row[w]-delay[w] > 16*row[x]-delay[x]
                       for x in R if x != w)
        if len(set(winners)) == 3:
            triples += 1
            for u, v in product((-1, 0, 1), repeat=2):
                adjust = (0, u, v)
                shift = [delay[w]-16*row[w]+adjust[w]
                         for row, w in zip(ray, winners)]
                h = [max(16*row[x]+t for row, t in zip(ray, shift)) for x in R]
                assert h == [delay[x]+adjust[x] for x in R]
    assert triples and duplicates
    return triangles, detours, duplicates, profiles, triples


if __name__ == "__main__":
    print("Triangles, detours, equal profiles, heights, triples", run())

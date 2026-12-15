"""Finite examples for Lenses. Run with Python 3 and the standard library.

Check the last-visit comparison in an undirected strip and the centered
third moment formula for a finite exponential family. The examples cannot
test the estimates at diverging scales.
"""
from itertools import product, combinations
from math import exp, inf, log


def last_visits():
    # 0,1,2 are the interface. Its edges are part of the past.
    # The second row and the three vertical edges are fresh.
    edges = [(0, 1), (1, 2), (0, 3), (1, 4), (2, 5), (3, 4), (4, 5)]
    routes = {v: [] for v in range(3, 6)}

    def extend(path, ids):
        u = path[-1]
        if u >= 3:
            j = max(j for j, v in enumerate(path) if v <= 2)
            routes[u].append((path, ids, frozenset(path[j:]), j))
        for i, (a, b) in enumerate(edges):
            if u in (a, b) and (v := a+b-u) not in path:
                extend(path+(v,), ids+(i,))

    for v in range(3):
        extend((v,), ())
    pasts = [((a, b), (min(a, 2), 0, min(b, 2)))
             for a, b in product((0, 1, inf), repeat=2)]
    # Include two initial profiles not closed under the old distances.
    pasts.extend([((0, 1), (0, 3, 3)), ((1, 0), (3, 3, 0))])
    orientations = returns = earlier = ties = 0

    for fresh in product((0, 1, inf), repeat=5):
        scenarios = []
        for field, initial in pasts:
            w = field+fresh
            out = {}
            for v, choices in routes.items():
                values = [(initial[path[0]]+sum(w[i] for i in ids),
                           path, suffix, j)
                          for path, ids, suffix, j in choices]
                cost = min(val[0] for val in values)
                out[v] = cost, [z[1:] for z in values if z[0] == cost < inf]
            scenarios.append((field, initial, out))
        for a, b in combinations(scenarios, 2):
            for v, z in product(routes, repeat=2):
                c, xs = a[2][v]
                d, ys = b[2][z]
                if c+d >= a[2][z][0]+b[2][v][0]:
                    continue
                ties += max(len(xs), len(ys)) > 1
                for (p, s, j), (q, t, k) in product(xs, ys):
                    assert s.isdisjoint(t)
                    orientations += 1
                    returns += (max(p[:j+1]) >= 3 or max(q[:k+1]) >= 3)
                    earlier += not set(p).isdisjoint(q)
                    if a[0] == b[0]:
                        assert (a[1][p[0]] + b[1][q[0]] <
                                a[1][q[0]] + b[1][p[0]])
    assert all((orientations, returns, earlier, ties))
    return orientations, returns, earlier, ties


# The next three routines use two-dimensional transverse coordinates.
def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def solve(m, v):
    a, b = m[0]
    c, d = m[1]
    det = a*d-b*c
    assert det > 0
    return ((d*v[0]-b*v[1])/det, (a*v[1]-c*v[0])/det)


def tilt(h):
    levels = [(1., 1., 0.), (0., -1., 0.), (2., 0., 1.),
              (-1., 0., -1.), (2., 1., -1.), (0., -2., 1.),
              (0., 1., 2.), (-1., -1., -1.)]
    k = (0., 0.)
    for _ in range(18):
        w = [exp(dot((h, *k), row)) for row in levels]
        p = [a/sum(w) for a in w]
        mean = [dot(p, x) for x in zip(*levels)]
        centered = [tuple(x-y for x, y in zip(row, mean)) for row in levels]
        cov = [[sum(a*r[i]*r[j] for a, r in zip(p, centered))
                for j in range(3)] for i in range(3)]
        m = [row[1:] for row in cov[1:]]
        if max(map(abs, mean[1:])) < 1.e-13:
            b = solve(m, cov[0][1:])
            return list(zip(p, centered)), m, b
        delta = solve(m, mean[1:])
        k = tuple(x-y for x, y in zip(k, delta))
    raise AssertionError("centering failed")


def test_curvature():
    def log_hessian(t, v):
        _, matrix, _ = tilt(exp(t))
        return log(dot(v, solve(matrix, v)))-t

    checks = missed = 0
    for i, j in product(range(1, 10), range(-4, 5)):
        v = (1., j/3)
        h = i/10
        rows, m, b = tilt(h)
        u = solve(m, v)
        residual = uncorrected = 0.
        for p, r in rows:
            vv = p * dot(u, r[1:])**2
            residual += vv*(r[0]-dot(b, r[1:]))
            uncorrected += vv*r[0]
        dt = 0.0001
        target = (log_hessian(log(h)-dt, v) -
                  log_hessian(log(h)+dt, v))/(2*dt)
        assert abs(1+h*residual/dot(u, v)-target) < 1.e-7
        missed += abs(1+h*uncorrected/dot(u, v)-target) > 1.e-4
        checks += 1
    assert missed > 0
    return checks, missed


if __name__ == "__main__":
    print("Strict pairs, returns, early overlaps, tied cases", last_visits())
    print("Curvature tests, failures without centering adjustment", test_curvature())

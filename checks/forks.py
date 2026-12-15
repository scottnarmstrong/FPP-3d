"""Finite checks for Forks. No limiting or probabilistic assertion is inferred."""
from fractions import Fraction as Q
from itertools import product
from math import isclose, log, sqrt


def check_graph(n, edges):
    # With h = log(2), all weights and expectations are dyadic.
    means = [[[Q(0) for _ in range(n)] for _ in range(n)] for _ in range(3)]
    joint = [[[Q(0) for _ in range(n)] for _ in range(n)] for _ in range(n)]
    for costs in product((0, 1), repeat=len(edges)):
        path = [[n for _ in range(n)] for _ in range(n)]
        for i in range(n):
            path[i][i] = 0
        for (i, j), c in zip(edges, costs):
            path[i][j] = path[j][i] = c
        for k, i, j in product(range(n), repeat=3):
            path[i][j] = min(path[i][j], path[i][k]+path[k][j])
        mass = Q(1, 2**len(edges))
        for i, j in product(range(n), repeat=2):
            assert path[i][j] < n
            for b in (1, 2):
                means[b][i][j] += mass / 2**(b*path[i][j])
            for o in range(n):
                joint[o][i][j] += mass / 2**(path[o][i]+path[o][j])
    for o, x, y in product(range(n), repeat=3):
        terms = [means[2][o][j]*means[1][j][x]*means[1][j][y] for j in range(n)]
        assert max(terms) <= joint[o][x][y] <= sum(terms)
    return n**3


def check_saddles():
    # Choose the slope and tilt independently. The linear part of p is immaterial.
    tests = 0
    for T, v, d, lam in product((8, 11, 37), (Q(3, 5), Q(1), Q(4, 3)),
                                (Q(3, 5), Q(1), Q(3)), (Q(3, 2), Q(1, 2))):
        for k in range(T):
            m = T-k
            rate = -lam*d*d*m-lam*v*v*T*T/m
            assert rate == -2*lam*d*v*T-lam*d*d*(k-T*(1-v/d))**2/m
            assert rate == -lam*(d*d+v*v)*T-lam*(v*v-d*d)*k-lam*v*v*k*k/m
            tests += 1
    return tests


def check_ratio():
    for b in (3, 4, 29/7, 25/6, 5):
        c = (2**b-2)/b
        rate = b+2/c
        assert log(2) > 1/rate
        assert isclose(2**(1-b)*rate/(rate-(b-1)), 2/(2+c))
        if b == 29/7:
            assert 1.3750111 < sqrt(c/2) < 1.3750112
        if b == 25/6:
            assert 1.3838811 < sqrt(c/2) < 1.3838812


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions by running Python without -O.")
    graphs = check_graph(4, [(0, 1), (1, 2), (2, 3), (3, 0), (0, 2)])
    graphs += check_graph(6, [(0, 1), (1, 2), (3, 4), (4, 5), (0, 3), (1, 4), (2, 5)])
    checks = check_saddles()
    check_ratio()
    print(graphs, "finite junction bounds,", checks, "saddle identities, 5 angle tests")

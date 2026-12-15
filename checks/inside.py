"""Exact finite tests for Local reconstruction of directed random metrics.

Exercise the order of the conditional projections and the splicing estimate
in a small directed graph. The infinite-field arguments are in the paper.
"""

from fractions import Fraction as Q
from itertools import product
from math import prod


def check(condition):
    if not condition:
        raise AssertionError("finite comparison failed")


def projection_test():
    # Three letters with nonuniform probabilities. The observation partitions
    # at later times depend on the *original* letters read at earlier times.
    prior = (Q(1, 2), Q(1, 3), Q(1, 6))
    states = list(product(range(3), repeat=3))
    mass = {x: prod(prior[a] for a in x) for x in states}

    def observe(x, i):
        wanted = (1 + sum((j + 1) * a for j, a in enumerate(x[:i]))) % 3
        return x[i] == wanted

    def kernel(x, i):
        alternatives = []
        for a in range(3):
            y = x[:i] + (a,) + x[i + 1:]
            if observe(x, i) == observe(y, i):
                alternatives.append((y, prior[a]))
        total = sum(p for _, p in alternatives)
        return [(y, p / total) for y, p in alternatives]

    kernels = {(x, i): kernel(x, i) for x in states for i in range(3)}

    def project(f, i):
        return {x: sum(p * f[y] for y, p in kernels[x, i]) for x in states}

    def error(f, g):
        return sum(mass[x] * (f[x] - g[x]) ** 2 for x in states)

    differences = 0
    cases = 0
    for target in states:
        f = {x: Q(x == target) for x in states}
        forward, backward = f, f
        cost = 0
        for i in range(3):
            forward = project(forward, i)
            backward = project(backward, 2 - i)
            cost += error(f, project(f, i))
        check(error(f, forward) <= cost)
        differences += int(forward != backward)
        for x in states:
            # One kernel per coordinate, evaluated at the same original x.
            value = prod(sum(p for y, p in kernels[x, i] if y[i] == target[i])
                         for i in range(3))
            check(forward[x] == value)
            cases += 1
    check(differences > 0)
    return cases, differences


def splice_test():
    # Three steps on two sites. A history starts from either site for free.
    # The trip runs from 0 to 1. Its added penalty is one per visit to site 1.
    matrices = tuple(product((0, 3), repeat=4))
    trips = [(0, x, y, 1) for x, y in product(range(2), repeat=2)]

    def price(env, path, start, end):
        return sum(env[i][2 * path[i] + path[i + 1]] for i in range(start, end))

    def histories(env):
        h = [[(0, (0,)), (0, (1,))]]
        for layer in env:
            h.append([min((score + layer[2 * x + y], path + (y,))
                          for x, (score, path) in enumerate(h[-1])) for y in range(2)])
        return h

    def trip(env):
        return min((price(env, p, 0, 3) + sum(p[1:]), p) for p in trips)

    tests = meetings = increases = lag_tests = 0
    for env in product(matrices, repeat=3):
        value, x = trip(env)
        old = histories(env)
        lag = [price(env, x, 0, i) - old[i][x[i]][0] for i in range(4)]
        check(lag == sorted(lag))
        for i in range(3):
            for layer in matrices:
                new = env[:i] + (layer,) + env[i + 1:]
                h = histories(new)
                if [v for v, _ in h[i + 1]] != [v for v, _ in old[i + 1]]:
                    continue
                tests += 1
                _, path = h[i + 1][x[i + 1]]
                # The old chord followed by x has exactly the lag cost.
                defect = price(env, path, 0, i + 1) - old[i + 1][x[i + 1]][0]
                for j in range(i + 1, 4):
                    trial = path + x[i + 2:j + 1]
                    check(price(env, trial, 0, j) - old[j][x[j]][0]
                          == defect + lag[j] - lag[i + 1])
                    lag_tests += 1
                hits = [j for j in range(i + 1) if path[j] == x[j]]
                if not hits:
                    continue
                meetings += 1
                v = hits[-1]
                check(price(new, path, v, i + 1) <= price(env, x, v, i + 1))
                new_value, _ = trip(new)
                check(new_value - value <= sum(path[v + 1:]) - sum(x[v + 1:i + 2]))
                increases += int(new_value > value)
    check(increases > 0 and meetings < tests)
    return tests, meetings, increases, lag_tests


if __name__ == "__main__":
    print("Projection entries, functions sensitive to order", projection_test())
    print("Equal outputs, meetings, increases at meetings, lag identities", splice_test())

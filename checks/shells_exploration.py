"""An exact Bernoulli example of the exploration test, including ties,
zero edges and randomized distances. Uses only python standard library."""

from fractions import Fraction as F
from itertools import combinations, product


def run(V, edges, weights, z):
    best = {z: 0}
    done = {}
    order = []
    while best:
        u = min(best, key=lambda u: (best[u], u))
        done[u] = best.pop(u)
        for i, (a, b) in enumerate(edges):
            if a != u and b != u:
                continue
            v = b if a == u else a
            if v in done:
                continue
            order.append((i, u, done[u]))
            best[v] = min(best.get(v, 10**9), done[u] + weights[i])
    return done, {i: (u, t) for i, u, t in order}


def check(V, edges):
    arr = {}
    nm = len(edges)
    for w in product((0, 2), repeat=nm):
        arr[w] = [run(V, edges, w, z) for z in [0, V - 1]]
    h = [
        [sum(F(a[z][0][u], len(arr)) for a in arr.values()) for u in range(V)]
        for z in (0, 1)
    ]
    f = lambda w: min(2, arr[w][0][0][V - 1])
    counts = 0
    for z in (0, 1):
        for level in [[F(0)] * nm, [F(j - 2, 3) for j in range(nm)], [F(-3)] * nm]:
            terms = [[] for _ in edges]
            lhs = [0] * nm
            rhs = [0] * nm
            for w, a in arr.items():
                for j, (u, d) in a[z][1].items():
                    low = w[:j] + (0,) + w[j + 1 :]
                    assert arr[low][z][1][j] == (u, d)
                    high = w[:j] + (2,) + w[j + 1 :]
                    assert arr[high][z][1][j] == (u, d)
                    if (
                        w[j] == 2
                        and a[0][0][V - 1]
                        == a[0][0][u] + 2 + a[1][0][sum(edges[j]) - u]
                    ):
                        assert z == 0
                    test = int(h[z][u] - d >= level[j])
                    s = test * (1 - w[j])
                    terms[j].append(s)
                    lhs[j] -= f(w) * s
                    rhs[j] += test * (f(w) - f(low))
                    counts += 1
            assert lhs == rhs
            for x in terms:
                assert sum(x) == 0
            for x, y in combinations(terms, 2):
                assert sum(a * b for a, b in zip(x, y)) == 0
    print(
        len(edges),
        "edges",
        len(arr),
        "configurations",
        counts,
        "coordinate tests",
        "pass",
    )


check(6, [(0, 1), (1, 2), (3, 4), (4, 5), (0, 3), (1, 4), (2, 5)])
check(5, list(combinations(range(5), 2)))

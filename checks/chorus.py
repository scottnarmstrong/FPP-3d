"""Exact checks for the finite identities in Chorus.

Use two shortest travel times with a common start on a small network.
These checks do not test the localization or asymptotic estimates.
"""
from fractions import Fraction as Q
from itertools import permutations, product


states = tuple(product((0, 1), repeat=5))
edges = tuple(range(5))


def coordinates(x, indices):
    return tuple(x[j] for j in indices)


def project(f, indices, mass):
    acc, weight = {}, {}
    for x in states:
        z = coordinates(x, indices)
        acc[z] = acc.get(z, 0) + f[x]*mass[x]
        weight[z] = weight.get(z, 0) + mass[x]
    return {x: acc[coordinates(x, indices)]/weight[coordinates(x, indices)]
            for x in states}


def check(q, weights):
    mass = {x: q**sum(x)*(1-q)**(5-sum(x)) for x in states}
    assert sum(mass.values()) == 1
    F, G = {}, {}
    for x in states:
        a, b, c, d, e = (weights[bit] for bit in x)
        # Edges from the root to A, B and between A,B, then a leaf at each.
        F[x], G[x] = min(a, b+c)+d, min(b, a+c)+e

    def inner(f, g):
        return sum(mass[x]*f[x]*g[x] for x in states)

    def difference(f, g):
        return {x: f[x]-g[x] for x in states}

    def projection_table(f):
        return {subset: project(f, subset, mass) for subset in
                (tuple(i for i, flag in enumerate(flags) if flag) for flags in states)}

    f, g = projection_table(F), projection_table(G)
    values = {s: inner(f[s], g[s]) for s in f}
    for order in permutations(edges):
        prev = ()
        total = values[prev]
        for j in range(1, 6):
            curr = tuple(sorted(order[:j]))
            assert values[curr] >= values[prev]
            total += inner(difference(f[curr], f[prev]), difference(g[curr], g[prev]))
            prev = curr
        assert total == inner(F, G)

    # The leaf coordinates are independent given the first three edges.
    base = (0, 1, 2)
    assert inner(difference(F, f[base]), difference(G, g[base])) == 0
    # Conditional projection controls a part of the full change.
    for block in f:
        other = tuple(j for j in edges if j not in block)
        p = difference(f[block], f[()])
        r = difference(F, f[other])
        assert inner(p, p) <= inner(r, r)


def mixture(levels):
    p = tuple(Q(j+1, levels*(levels+1)//2) for j in range(levels))
    costs = tuple(Q(5, 4)**i for i in range(levels))
    kernel = tuple(sum(c*c for c in costs[:k+1]) for k in range(levels))
    lhs = sum(p[i]*p[j]*kernel[min(i, j)] for i, j in product(range(levels), repeat=2))
    rhs = sum(c*c*sum(p[k:])**2 for k, c in enumerate(costs))
    assert lhs == rhs


if __name__ == "__main__":
    for q, w in product((Q(1, 4), Q(1, 2), Q(2, 3)), ((0, 1), (1, 5))):
        check(q, w)
    for n in range(1, 21):
        mixture(n)
    chi = Q(7, 29)
    assert 2*chi/(1-chi) == Q(7, 11)
    assert (2+Q(7, 11))*chi-Q(7, 11) == 0
    print("720 reveal orders, 20 mixtures and the critical power passed.")

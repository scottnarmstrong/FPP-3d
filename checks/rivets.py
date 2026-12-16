"""Finite checks for the lattice response identities of Rivets.

Test graph isomorphisms on a cylinder, including walks that return across
cuts. Test the order and signs in three polynomial difference identities.
The estimates in the manuscript are asymptotic and are not verified here.
"""
from fractions import Fraction as Q
from collections import Counter
from itertools import product
from math import comb


def derivative_rule(k, f):
    return sum(Q((-1)**(j-1)*comb(k, j), j)*(f(j)-f(0)) for j in range(1, k+1))


def delta(k, f):
    return sum((-1)**(k-j)*comb(k, j)*f(j) for j in range(k+1))


def route_values(k, signed):
    totals = Counter({(0, 0): 1})
    for j in range(k):
        new = Counter()
        for (u, v), weight in totals.items():
            for a, b in ((0, 2), (2, j % 3), (1, 1)):
                new[u+a, v+b] += weight*(-1 if signed else 1)
                if signed:
                    new[u+a+1, v+b+1] += weight
        totals = new
    return totals


def polynomial_identities():
    credit = products = signed = 0
    for k in range(1, 10):
        for r in range(k+1):
            for m in range(k+1-r):
                for a in (Q(-3, 5), Q(4, 7)):
                    for z in (Q(0), Q(1, 7), Q(9, 8)):
                        # F_b(z)=binom(b,r) z^m. A nontrivial credit a
                        # contributes a*d_z only for the zero binomial.
                        vertical = a*m*z**(m-1) if r == 0 and m else Q(0)
                        horiz = derivative_rule(k, lambda b: comb(b, r)*z**m)
                        together = derivative_rule(k, lambda b: comb(b, r)*(z+a*b)**m)
                        assert together == horiz+vertical
                        credit += 1
        for r, s, t in product(range(k+1), repeat=3):
            if r+s+t > k:
                continue
            def factor(b, j):
                return 3+comb(b, j)

            def prod(b):
                return factor(b, r)*factor(b, s)*factor(b, t)

            target = 0
            js = (r, s, t)
            for i, j in enumerate(js):
                target += (derivative_rule(k, lambda b: factor(b, j))
                           *factor(0, js[(i+1) % 3])*factor(0, js[(i+2) % 3]))
            assert derivative_rule(k, prod) == target
            products += 1
        # The difference of laws is tested after a nonlinear minimum.
        # Each chosen slot contributes exactly one to every moving route.
        ordinary = route_values(k, False)
        differences = route_values(k, True)
        for base in range(3):
            for win in range(3):
                def indicator(u, v):
                    scores = [u+base, v+2-base, k+base]
                    return int(scores.index(min(scores)) == win)

                def totals(jump):
                    return sum(weight*indicator(u+jump, v+jump)
                               for (u, v), weight in ordinary.items())

                expected = delta(k, totals)
                assert expected == sum(weight*indicator(u, v)
                                       for (u, v), weight in differences.items())
                signed += 1
    # Deliberately exceed the degree available to one forward difference.
    assert derivative_rule(1, lambda b: b*b) == 1
    assert derivative_rule(2, lambda b: b*b) == 0
    return credit, products, signed


def shifted_edges(weights, jumps, width):
    graph = {}
    for (t, x, direction), value in weights.items():
        u = (t, x)
        if direction == 0:
            v = (t, (x+1) % width)
        else:
            v = (t+1, (x+jumps[t]) % width)
        graph[frozenset((u, v))] = value
    return graph


def graph_check():
    width, length = 5, 5
    identifiers = [(t, x, direction)
                   for t in range(length+1) for x in range(width)
                   for direction in (0, 1) if not (t == length and direction)]
    weights = {edge: i+1 for i, edge in enumerate(identifiers)}
    maps = 0
    returns = 0
    for b in product((-1, 0, 1), repeat=3):
        jumps = (0,)+b+(0,)
        concentrated = (0, 0, sum(b), 0, 0)
        old = shifted_edges(weights, jumps, width)
        for target in ((0,)*length, concentrated):
            offsets = [sum(target[:t])-sum(jumps[:t]) for t in range(length+1)]

            def translate(u):
                t, x = u
                return t, (x+offsets[t]) % width

            permuted = {(*translate((t, x)), direction): v
                        for (t, x, direction), v in weights.items()}
            assert sorted(permuted.values()) == sorted(weights.values())
            if target == concentrated:
                assert offsets[-1] == 0
                assert all(permuted[z] == weights[z] for z in weights if z[0] in (0, 1, 4, 5))
            new = shifted_edges(permuted, target, width)
            assert all(new[frozenset(map(translate, edge))] == w for edge, w in old.items())
            maps += 1
            for t, x in product(range(1, 4), range(width)):
                f = (t, x)
                g = (t+1, (x+jumps[t]) % width)
                z = (t+1, (g[1]+1) % width)
                q = (t, (x+1) % width)
                assert len({f, g, z, q}) == 4
                for a, b1 in zip((f, g, z), (g, z, q)):
                    assert old[frozenset((a, b1))] == new[frozenset((translate(a), translate(b1)))]
                returns += 1
    return maps, returns


def thinning():
    # A two-point source. With probability 3/4 the mark carries no
    # information, otherwise it reports the value.  rho^2 = 1/4.
    # Values are squares so the p=3/2 norm comparison is rational.
    n = 4
    states = list(product((0, 1), repeat=n))
    patterns = list(product((-1, 0, 1), repeat=n))
    reports = []
    for pattern in patterns:
        p = Q(1)
        for t in pattern:
            p *= Q(3, 4) if t == -1 else Q(1, 8)
        supported = [i for i, z in enumerate(states)
                     if all(t in (-1, u) for t, u in zip(pattern, z))]
        reports.append((p, supported))
    assert sum(p for p, _ in reports) == 1
    count = 0
    for seed in range(1, 42):
        w = [100+(seed*(i+3)**2+5*i) % 17 for i in range(len(states))]
        assert (max(w)/min(w))**2 <= 1.5
        square = sum(p*(Q(sum(w[i]**2 for i in inds), len(inds)))**2
                     for p, inds in reports)
        assert square**3 <= Q(sum(t**3 for t in w), len(w))**4
        count += 1
    return count


if __name__ == "__main__":
    print("Graph maps and returns", graph_check())
    print("Credit, product and signed-sum cases", polynomial_identities())
    print("Conditional moment cases", thinning())

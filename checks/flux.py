"""Exact finite checks for the signs and exponents in Flux.

The finite kinetic minimizations and independent Bernoulli layers below
do not establish the analytic estimates or the continuum limit.
"""
from fractions import Fraction as Q
from itertools import product

if not __debug__:
    raise RuntimeError("Run without -O to keep the arithmetic checks.")


def envelope():
    sites = range(-2, 3)
    count = 0
    for g in product((-2, 0, 1), repeat=5):
        h = Q(3, 2)

        def at(pos, s, tilt=0):
            return min((v + tilt*y + (y-pos)**2 / (2*s), y)
                       for y, v in zip(sites, g))

        times = {Q(0), h}
        for (x, a), (y, b) in product(zip(sites, g), repeat=2):
            if a != b:
                t = Q(y*y-x*x, 2*(a-b))
                if 0 < t < h:
                    times.add(t)
        edges = sorted(times)
        integral = 0
        for l, r in zip(edges, edges[1:]):
            _, y = at(0, (l+r)/2)
            if l == 0:
                assert y == 0
            else:
                integral += Q(y*y, 2) * (1/l-1/r)
        assert integral == g[2] - at(0, h)[0]
        for slope in (Q(-3, 5), Q(0), Q(4, 7)):
            assert at(0, h, slope)[0] == at(-h*slope, h)[0] - h*slope**2/2
            count += 1
    return count


def innovations():
    # A finite metric with two sites. Each layer has two cost digits.
    # Start with height 0 on both sites. Use overlapping two-layer
    # prediction windows at starts 0,...,3.
    paths = list(product(range(4), repeat=5))
    obs = {}
    groups = {}
    for path in paths:
        f = [(0, 0)]
        for a in path:
            g = f[-1]
            f.append(tuple(min(g[x]+(x-y)**2 for x in range(2))
                           + 3*((a >> y) & 1) for y in range(2)))
        changes = []
        for t, y in product(range(4), range(2)):
            value = f[t+2][y]-f[t][y]
            groups.setdefault((path[:t], y), []).append(value)
            changes.append(value)
        obs[path] = changes
    means = {k: Q(sum(z), len(z)) for k, z in groups.items()}
    for path, values in obs.items():
        for i in range(len(values)):
            values[i] -= means[path[:(i//2)], i % 2]
    off, overlap, positive = 0, 0, 0
    for i, j in product(range(8), repeat=2):
        cov = sum(v[i]*v[j] for v in obs.values()) / len(obs)
        if abs(i//2 - j//2) >= 2:
            assert cov == 0
            off += 1
        else:
            assert cov >= 0
            if i == j:
                assert cov > 0
            positive += int(cov > 0)
            overlap += 1
    return off, overlap, positive


def powers():
    count = 0
    for k in range(1, 200):
        chi = Q(k, 600)
        xi = (1+chi)/2
        critical = (1-2*chi)/xi

        def variance(d):
            return d*xi+2*chi-1

        assert variance(critical) == 0
        assert variance(2) == 3*chi
        assert variance(1) == (5*chi-1)/2
        assert variance(Q(5, 6)) == (29*chi-7)/12
        for d in (0, Q(5, 6), 1, 2):
            assert variance(d) == d/Q(2)-1+(2+d/Q(2))*chi
        count += 1
    assert (2-Q(5, 6))/(4+Q(5, 6)) == Q(7, 29)
    return count


if __name__ == "__main__":
    print("Kinetic comparisons", envelope())
    print("Disjoint, overlapping and strictly positive pairs", innovations())
    print("Trial powers", powers())

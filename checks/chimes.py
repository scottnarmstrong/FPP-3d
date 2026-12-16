"""Finite identities for Chimes. These do not test the probability estimates."""
from cmath import exp
from itertools import product
from math import cos
from random import Random


def cheapest(layers, reverse=False):
    """Two vertices per layer. Choose from tied paths by their vertex lists."""
    price = [(0, (0,)), (10**5, (1,))]
    def order(item):
        cost, path = item
        return cost, tuple(-x for x in path) if reverse else path

    for row in layers:
        price = [min(((p + row[2 * i + j], path + (j,))
                      for i, (p, path) in enumerate(price)), key=order)
                 for j in (0, 1)]
    return price[0]


def guards():
    rng = Random(7833)
    probes = (3, 10, 17)
    cases = changed = splits = 0

    def layer():
        return tuple(rng.randrange(4) for _ in range(4))

    for _ in range(650):
        graph = [layer() for _ in range(21)]
        fresh = [layer() for _ in probes]

        def trial(mask):
            layers = graph.copy()
            for i, use in enumerate(mask):
                if use:
                    layers[probes[i]] = fresh[i]
            # Vary tie resolution to test that only costs have to agree.
            return cheapest(layers, reverse=sum(mask) > 1)

        price, old = cheapest(graph)
        one = [trial(tuple(j == i for j in range(3))) for i in range(3)]
        for mask in product((False, True), repeat=3):
            if sum(mask) < 2:
                continue
            cost, new = trial(mask)
            active = [i for i in range(3) if mask[i]]
            if all(new[t] == old[t] for i in active
                   for t in (probes[i]-2, probes[i]+3)) and all(
                       one[i][1][t] == old[t] for i in active
                       for t in (probes[i]-1, probes[i]+2)):
                assert cost - price == sum(one[i][0] - price for i in active)
                cases += 1
                changed += cost != price
                splits += any(new[probes[i]] != one[i][1][probes[i]]
                              for i in active)
    assert changed > 0 and splits > 0
    return cases, changed, splits


def fourier():
    rng = Random(621)
    for _ in range(500):
        v = [rng.randrange(-7, 8) for _ in range(6)]
        w = sum(v)
        z = [rng.random() - .5 for _ in v]
        lhs = sum(x*y for x, y in zip(v, z))
        assert abs(lhs - (w*z[0]+sum(v[i]*(z[i]-z[0]) for i in range(1, 6)))) < 1e-12
        zmin = min(0, *(x-z[0] for x in z[1:]))
        # Integrate the indicator product in the anchored formula in closed form.
        lower = -2
        integral = ((exp(1j*w*zmin) - exp(1j*w*lower))/(1j*w)
                    if w else zmin-lower)
        result = exp(1j*w*z[0])*(exp(1j*w*lower)+1j*w*integral)
        assert abs(result-exp(1j*w*min(z))) < 1e-12
        avg = sum(exp(1j*sum(t*x for t, x in zip(mask, z)))
                  for mask in product((0, 1), repeat=6)) / 64
        modulus = 1.
        for x in z:
            modulus *= abs(cos(x/2))
        assert abs(abs(avg)-modulus) < 1e-12
    return 500


if __name__ == "__main__":
    print("Guarded cases, cost changes, different winners", guards())
    print("Frequency and coin identities", fourier())

"""Exact algebraic checks for Edge. The probabilistic estimates are separate."""
from fractions import Fraction as Q
from random import Random


def sub(x, y):
    return tuple(a-b for a, b in zip(x, y))


def scale(a, x):
    return tuple(a*b for b in x)


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def kinetic(t, x, y):
    d = sub(y, x)
    return dot(d, d)/(2*t)


def trials():
    rng = Random(1589)

    def number():
        return Q(rng.randrange(1, 100), rng.randrange(1, 20))

    def vec():
        return number()-number(), number()-number()

    for _ in range(250):
        a, b, d, m, c = (number() for _ in range(5))
        x, y, z, w = (vec() for _ in range(4))
        v = scale(1/(a+b), sub(z, x))
        drift = dot(v, v)/2-m
        # Depart either at time 0 from x or at a from y. Cost increment c.
        left = c+kinetic(b, y, z)-kinetic(a+b, x, z)
        dx = sub(y, x)
        right = c+m*a-dot(v, dx)+drift*a+kinetic(b, scale(a, v), dx)
        assert left == right
        # Excess through w on a two-step trip with first flight time a.
        chord = sub(w, scale(a, v))
        loss = kinetic(a, x, w)+kinetic(b, w, z)-kinetic(a+b, x, z)
        assert loss == (a+b)/b*kinetic(a, x, chord)
        # Diagonal shifts in a product of pieces whose displacements sum to zero.
        l = (a, b, d)
        g = (number(), number(), number())
        lin = (w, vec(), vec())
        path = (x, y, scale(-1, sub(x, scale(-1, y))))
        weights = [t/j for t, j in zip(l, g)]
        A = sum(weights)
        average = tuple(sum(r*v[i] for r, v in zip(weights, lin))/A for i in range(2))
        shift = [scale(r, sub(v, average)) for r, v in zip(weights, lin)]
        assert all(sum(col) == 0 for col in zip(*shift))
        origin = (0, 0)
        L = sum(dot(bi, p)-kinetic(r, origin, p)
                for bi, p, r in zip(lin, path, weights))
        R = sum(r*dot(bi, bi)/2-kinetic(r, u, p)
                for bi, r, u, p in zip(lin, weights, shift, path))-A*dot(average, average)/2
        assert L == R


def scales():
    # Powers of the two error terms in the spacing lemma, before the log factors.
    for i in range(1, 100):
        chi = Q(i, 300)
        W, L = (1+chi)/2, Q(2, 3)
        eta = (L-W)/4
        d = W-eta
        assert L+chi-Q(3, 2)*d == (W-L)/2+Q(3, 2)*eta < 0
        assert L+W-1-d/2 == (W-L)/2+eta/2 < 0
    for chi, R in [(Q(1, 5), Q(1, 3)), (Q(7, 29), Q(2, 9)), (Q(1, 4), Q(1, 5))]:
        r = 1/chi-1
        assert (r-2)/(r+2) == R == (1-3*chi)/(1+chi)
        assert 2*(1+R)/(1-R) == r


if __name__ == "__main__":
    trials()
    scales()
    print("Edge algebra checks passed.")

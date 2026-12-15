"""Exact identities for Ordinary fluctuations from one early arrival.

The tests cover the normalizations and changes of cost. They do not prove
the probability estimates or theorems.
"""
from fractions import Fraction as F
from itertools import product


def scale(t, x):
    return tuple(t * v for v in x)


def dot(x, y):
    return sum(a * b for a, b in zip(x, y, strict=True))


def add(x, y):
    return tuple(a + b for a, b in zip(x, y, strict=True))


def diff(x, y):
    return add(x, scale(-1, y))


def k(l, x):
    return dot(x, x) / (2 * F(l))


for m, j in product(map(F, (2, 5, 9)), (F(1, 2), F(2), F(7, 3))):
    N, n, A, T, Wn, q, W, L = (m**i for i in (24, 15, 3, 9, 9, 1, 5, 6))
    J = A * j**3
    assert n * T == N and n / A == m**12 and Wn**2 == n * A
    assert Wn * T == m**18 and Wn**2 * W**2 == N * q * A
    assert (Wn * L * j)**3 == m**54 * J / m**12
    assert L**3 == T**2 and W**2 == T * q and Wn == A * m**6
    # Four rays. In the chosen basis u e and u w have integer coordinates.
    ue, uw = (1, 1), (-1, 1)
    theta, X, M = F(2, 5), (j, -m), 3 * j
    s0 = theta * T
    U = {}
    for d in (ue, scale(-1, ue), uw, scale(-1, uw)):
        y = scale(T - s0, d)
        U[d] = A * (M - s0 + k(T - s0, diff(y, X)) - (1 - 2 * theta) * T)
        assert U[d] == A * (M - dot(d, X) + k(T - s0, X))
    assert sum(U.values()) / 4 == A * (M + k(T - s0, X))
    for d in (ue, uw):
        assert (U[scale(-1, d)] - U[d]) * m**6 / 2 == dot(d, scale(Wn, X))
    # Completion of the square and cost of extension.
    h, Xh, C = s0 / 3, scale(j, X), -2 * m
    Y = add(scale(T, ue), scale(j * L, uw))
    v0 = scale(1 / (T - s0), diff(Y, X))
    dX, ds = diff(Xh, X), h - s0
    lhs = C + k(T - h, diff(Y, Xh)) - (M - s0 + k(T - s0, diff(Y, X)))
    rhs = C + h - M - dot(v0, dX) + (k(1, v0) - 1) * ds
    assert lhs == rhs + k(T - h, diff(dX, scale(ds, v0)))
    for t in (F(1, 3), F(3, 5), F(1)):
        y = diff(Y, scale((1 - t) * T, v0))
        left = k(t * T - h, diff(y, Xh)) + (1 - t) * T * k(1, v0)
        left -= k(T - h, diff(Y, Xh))
        vec = diff(diff(Y, Xh), scale(T - h, v0))
        assert left == (1 - t) * T * k((t * T - h) * (T - h), vec)
    # Subtracting the early height preserves the quadratic profile.
    s, t0, z = F(1, 17), F(1, 8), (2 * j, m)
    V, delta, What = (j, 1 - m), (2 / m, -j / N), Wn * W * j
    p = scale(Wn, X)
    dest = add(p, scale((1 - s) * N, V))
    estimate = add(V, delta)

    def cost(t, z):
        center = diff(dest, scale((1 - t) * N, estimate))
        return k(N * (t - s), diff(add(center, scale(What, z)), p))

    for t in (F(1, 3), F(3, 5), F(1)):
        left = cost(t, z) - cost(t0, (0, 0))
        left -= (t - t0) * N * k(1, estimate) + What * dot(estimate, z)
        dz = scale((1 - s) * N, delta)
        right = k(N * (t - s), diff(scale(What, z), dz)) - k(N * (t0 - s), dz)
        assert left == right

# Logarithmic powers are harmless in the strict inequalities.
for beta in (F(1, 24), F(7, 29), F(1, 4), F(1, 3) - F(1, 10**8)):
    width, length = (1 + beta) / 2, F(2, 3)
    eps, eta = (length - width) / 3, (length - width) / 5
    gap = width - eta
    assert gap >= F(2, 5) and width < length - eps
    assert length + beta - F(3, 2) * gap < 0
    assert length + width - 1 - gap / 2 < 0
    assert 4 * F(1, 20) < 1 - 2 * F(1, 3)
assert F(7, 22) / (1 + F(7, 22)) == F(7, 29)
print("Aperture identities and sample scale inequalities passed.")

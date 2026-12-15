"""Finite identities for An Airy correction for a large spatial increment.

All tests use exact rationals. These check formulae appearing in the proof,
not the existence of limiting fields, probability estimates or asymptotics.
"""
from fractions import Fraction as Q
from itertools import product


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def add(x, y):
    return tuple(a + b for a, b in zip(x, y))


def mul(a, x):
    return tuple(a * b for b in x)


def sub(x, y):
    return add(x, mul(-1, y))


def kin(t, x):
    return dot(x, x) / (2 * t)


def test_chords():
    """Moving frames, endpoint errors and the two angle Jacobians."""
    e = (Q(3, 5), Q(4, 5))
    a, R = Q(13, 9), Q(73)
    E = mul(R, e)
    h = Q(11, 5)
    points = [(Q(i, 3), Q(3 - 2 * i, 7)) for i in range(-2, 3)]
    total = 0
    for t, L, i, j, z0, z1 in product(
            map(Q, (3, 11)), (Q(7, 3), Q(4)), points, points, points, points):
        t1 = t + L
        w = mul(1 / L, sub(j, i))
        D = add(sub(E, i), mul(t, w))
        x, y = add(i, z0), add(j, z1)
        Y0, Y1 = mul(1 / t, sub(E, x)), mul(1 / t1, sub(E, y))
        S = Q(47, 21)
        V = S - dot(w, sub(z1, z0)) - L * dot(w, w) / 2
        B = V + kin(t1, sub(E, y)) - kin(t, sub(E, x))
        delta = 1 / t - 1 / t1
        z = sub(mul(1 / t1, z1), mul(1 / t, z0))
        assert B == S - dot(D, D) * delta / 2 - dot(D, z) + kin(t1, z1) - kin(t, z0)
        assert sub(Y0, Y1) == add(mul(delta, D), z)
        c = Q(9, 8)
        d = sub(D, mul(a / c, E))
        rem = -c * dot(d, z) + c * (kin(t1, z1) - kin(t, z0))
        assert c * B + a * dot(E, sub(Y0, Y1)) == (
            c * S - c * delta * dot(d, d) / 2 + delta * (a * R)**2 / (2 * c) + rem
        )

        def angle(p, q):
            d0 = add(sub(E, p), mul(t / L, sub(q, p)))
            return mul(h / t, sub(d0, mul(a / c, E)))

        assert sub(angle(x, j), angle(i, j)) == mul(-h * t1 / (L * t), z0)
        assert sub(angle(i, y), angle(i, j)) == mul(h / L, z1)
        total += 1
    return total


def test_weights():
    """Telescope with independent symbolic terms and a nonzero end error."""
    a, R, b = Q(5), Q(13), Q(7)
    s = Q(3, 4)
    t0 = R * s
    initial = Q(15)
    p = Q(19, 3)
    y0 = Q(12, 5)
    e0 = (Q(2, 7), Q(4, 13))
    B0 = initial + R * y0 - R**2 / (2 * t0)
    total = 0
    for n in range(1, 21):
        c = [a / (j + 1) for j in range(n + 1)]
        B = [B0] + [Q(17 * j + 4, j + 2) for j in range(n)]
        Y = [y0] + [Q(4 * j - 1, 9 * j + 2) for j in range(n)]
        C = [Q(2 + j * j, 3 + j) for j in range(n)]
        log_product = a * (initial - kin(t0, e0)) - t0 * p
        increments = []
        mins = []
        for j in range(n):
            lower = c[j+1] * (B[j+1] - R * b) - c[j] * (B[j] - R * b)
            lower += a * R * (Y[j] - Y[j+1]) - C[j]
            log_product += lower
            m = min(B[j], B[j+1]) - Q(j + 1, 8)
            upper = c[j+1] * (B[j+1] - B[j]) + (c[j] - c[j+1]) * (m - B[j])
            upper += a * R * (Y[j] - Y[j+1]) - C[j]
            assert upper - lower == (c[j] - c[j+1]) * (m - R * b)
            increments.append(upper)
            mins.append(m)
        assert log_product == (
            R * a * b - t0 * p + a * R**2 / (2 * t0) - sum(C) - a * R * Y[-1]
            + c[-1] * (B[-1] - R * b) - a * kin(t0, e0)
        )
        assert sum((c[i] - c[i+1]) * mins[i] for i in range(n)) + c[-1] * B[-1] == (
            sum(increments) + sum(C) + a * initial - a * R**2 / (2*t0) + a * R * Y[-1]
        )
        total += 1
    return total


def integrate(poly, upper):
    return sum(a * upper**(j+1) / Q(j+1) for j, a in enumerate(poly))


def test_gaussian():
    """Gaussian area transform and conditional covariance."""
    total = 0
    for p2, c, u, s, M in product([Q(3, 8), Q(11, 6), Q(1)], repeat=5):
        v = p2 + u**2 / c
        d = u**2 / (s * v)
        assert v * d == u**2 / s
        rho = p2 / v
        assert Q(1) / c - (u / c)**2 / v == rho / c
        area_norm = v * d**2 * integrate([M**2 / 4, -M, 1], M) / 2
        drift_area = v * d**2 * integrate([0, M, -1], M) / 2
        mismatch = v * d**2 * integrate([M**2 / 4, -M, 1], M) / 2
        assert mismatch == v * d**2 * M**3 / 24
        assert area_norm - drift_area + mismatch == 0
        for j in range(9):
            x = M * j / 8
            cov = integrate([M / 2, -1], x)
            assert v * d * cov == u**2 * x * (M - x) / (2 * s)
            assert u * d * cov / c == u * d * x * (M - x) / (2*c)
            for i in range(9):
                y = M * i / 8
                bridge = (min(x, y) - x * y / M) / c
                assert bridge + x * y / (c * M) == min(x, y) / c
            total += 1
    return total


def test_powers():
    for chi in (Q(7, 29), Q(1, 4), Q(40000, 879999)):
        alpha = 2 * chi / (1 + chi)
        r = (1 / chi - 1) / 2
        rho = r / (r + 1)
        assert rho == 1 - alpha == (1 - chi) / (1 + chi)
        assert (r + 1) / 3 == (1 + chi) / (6 * chi)
        assert 1 / (1 / rho - 1) == r
        for c, u, a in product((Q(2, 7), Q(8, 3)), repeat=3):
            s = a / (c * u)
            v = (1 + r) * u**2 / c
            d = c / (s * (1 + r))
            assert v * d**2 * (1 / d)**3 == a * u * (1 + r)**2 / c**3
        if chi == Q(7, 29):
            assert rho == Q(11, 18)
            assert (1 + chi) / (6 * chi) == Q(6, 7)
        if chi == Q(1, 4):
            assert rho == Q(3, 5)
            assert (1 + chi) / (6 * chi) == Q(5, 6)
    assert Q(7, 10) * Q(3, 7) < Q(1, 3)
    assert Q(7, 10) * Q(2, 3) > Q(3, 7)
    assert sum(i*i for i in (1, -2, 1)) == 6
    for p in (0, 1, 2):
        assert sum(x * j**p for j, x in enumerate((-1, 3, -3, 1))) == 0


if __name__ == "__main__":
    print(test_chords(), "moving chords checked")
    print(test_weights(), "finite schedules checked")
    print(test_gaussian(), "Brownian covariance and area identities checked")
    test_powers()
    print("Power and third-difference checks passed.")

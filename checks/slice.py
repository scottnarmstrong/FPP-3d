"""Finite checks for One spatial profile determines the directed metric.

Check the geometry, shear identity, regression, area and localization
calculations. No stochastic limit or Brownian path theorem is tested.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import cos, sin


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def sub(x, y):
    return tuple(a - b for a, b in zip(x, y))


def scale(a, x):
    return tuple(a * b for b in x)


def norm2(x):
    return dot(x, x)


def test_geometry():
    # The base construction uses the sign of one perpendicular component.
    # Radial steps use only the strict sign of the radial component.
    total = 0
    for n in range(2, 15):
        angles = [0.98 * i / (n - 1) for i in range(n)]
        rays = [(cos(t), sin(t)) for t in angles]
        for j in range(1, n):
            v = sub(rays[j], rays[j-1])
            w = (v[1], -v[0])
            for x in rays[: j - 1]:
                d = sub(x, rays[j-1])
                assert dot(v, d) < 0 and dot(w, d) < 0
        h = 0.9 * (1 - cos(angles[1]))
        goals = [1.01 + (11 * i % 13) / 40 for i in range(n)]
        radii = [1.] * n
        while radii != goals:
            for i, g in enumerate(goals):
                if radii[i] == g:
                    continue
                assert all(j == i or dot(rays[i], scale(r, rays[j])) < radii[i]
                           for j, r in enumerate(radii))
                radii[i] = min(radii[i] + h, g)
                total += 1
    return total


def test_shear():
    for s, a, x, X in product((Q(1, 4), Q(2, 3)), (4, 17, 103),
                               ((-1, 2), (-4, -7)), ((2, -3), (0, 0), (1, 1))):
        y = (X[0] + a * s, X[1])
        C = Q(-2, 3)
        J = C + a * X[0] + a * a * s / 2
        assert norm2(sub(x, y)) / (2*s) - J == norm2(sub(x, X)) / (2*s) - a*x[0] - C
        g = Q(1, 3)
        y = (5, 6)
        z = (3, 5)
        v = tuple(b + g*(c-b) for b, c in zip(x, y))
        excess = norm2(sub(x, z))/(2*g) + norm2(sub(y, z))/(2*(1-g)) - Q(norm2(sub(y, x)), 2)
        assert excess == norm2(sub(v, z))/(2*g*(1-g))


def test_fit():
    for n in (2, 8, 24):
        H = 31
        ts = [H * (1 + (j % 2)*Q(5, 4) + Q(j, 4*n)) for j in range(n)]
        center = sum(ts)/n
        denom = sum((x-center)**2 for x in ts)
        slope = [(center-x)/denom for x in ts]
        intercept = [Q(1, n) + center*c for c in slope]
        assert sum(intercept) == 1 and sum(slope) == 0
        assert all(abs(c)*H*n <= 8 for c in slope)
        assert all(abs(c)*n <= 25 for c in intercept)
        v = [Q(31, 7) - t*Q(5, 4) for t in ts]
        assert dot(intercept, v) == Q(31, 7) and dot(slope, v) == Q(5, 4)


def test_area_and_width():
    total = 0
    b = 100
    delta = Q(1, 10)
    r = list(range(8))
    # Piecewise linear minima. Allow many ties and a small slope error.
    eps = Q(1, 100)
    for p in (0, 1, 2, 3):
        for offsets in product((-1, 0, 1), repeat=4):
            scores = [(i-p)**2 + 5*offsets[i % 4] - Q(3, 2)*b*i for i in r]
            slopes = [b*(i + eps*(-1)**i) for i in r]
            def U(t):
                return [a + s*t for a, s in zip(scores, slopes)]
            def gap(t):
                v = U(t)
                return min(v[5:]) - min(v[:3])
            ts = [1 + i*delta for i in range(11)]
            for a, c in combinations(ts, 2):
                change = (gap(c)-gap(a))/(b*(c-a))
                assert 3-2*eps <= change <= 7+2*eps
            for c in ts[1:-1]:
                A, V, B = U(c-delta), U(c), U(c+delta)
                left, right = B.index(min(B)), A.index(min(A))
                eta = 2*eps + 1/(b*delta)
                assert all(left-eta <= i <= right+eta
                           for i, v in enumerate(V) if v <= min(V)+1)
                total += 1
    return total


def test_support():
    # Two-point centered correction with a finite symmetric law, at
    # every point of a grid. Test support and separation inequalities.
    radii = [Q(i, 2) for i in range(9)]
    f = [Q(2*i*i-13*i, 9) for i in range(9)]
    for t in range(-20, 21):
        vals = [price-t*r for price, r in zip(f, radii)]
        mean = sum(min(a+sigma*((j % 3)-1) for j, a in enumerate(vals))
                   for sigma in (-1, 1))/2
        assert all(price >= mean+t*r for price, r in zip(f, radii))
    for sign, d in ((-1, 1), (1, 3)):
        for L, z, r in product((3, 5, 20), (-2, 0, 5), radii):
            lower = max(z+t*(r-d)-3 for t in (L*sign, 4*L*sign))
            assert lower-2*sign*L*r >= z-2*sign*L*d+L*abs(r-d)-3


if __name__ == "__main__":
    steps = test_geometry()
    test_shear()
    test_fit()
    width = test_area_and_width()
    test_support()
    print(f"Passed {steps} radial moves and {width} width tests.")
    print("Shear, kinetic cost, regression, parameter area and support checks passed.")

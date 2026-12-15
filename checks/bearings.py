"""Exact algebra and scaling checks for Bearings. No probabilistic claims."""
from fractions import Fraction as F


def square(v):
    return sum(x * x for x in v)


def dot(x, y):
    return sum(a * b for a, b in zip(x, y, strict=True))


def plus(x, y):
    return tuple(a + b for a, b in zip(x, y, strict=True))


# If P(lambda) = c lambda^b then p'/(lambda p'') = 1/(b-1).
# Test both the statistic and the logarithmic summation with n^chi fluctuations.
for chi in [F(1, 24), F(7, 29), F(1, 4), F(1, 3)]:
    power = 1 / chi
    ratio = power / (power * (power - 1))
    assert ratio / (1 + ratio) == chi
    logn, loga = F(1), chi
    logN = 2 * (logn - loga)
    logT = logN - logn
    assert 2 * (-loga) == -ratio * logN
    assert logT >= F(1, 3)
    assert logT - logN / 20 >= logT / 2
assert F(7, 29) / (1 - F(7, 29)) == F(7, 22)
assert F(1, 4) / (1 - F(1, 4)) == F(1, 3)

# Project interval tests onto the orthogonal complement of the total.
roots = [F(1), F(2), F(4), F(7)]
T = square(roots)
theta = [F(-5), F(3), F(2), F(1)]
coef = dot(theta, roots) / T
perp = [x - y * coef for x, y in zip(theta, roots, strict=True)]
assert dot(roots, perp) == 0
assert square(perp) == square(theta) - dot(theta, roots) ** 2 / T
lam, var = F(5, 3), F(4, 7)
center_sq = (lam * var * dot(theta, roots)) ** 2 / T
assert var * square(theta) - center_sq / (lam**2 * var) == var * square(perp)

# The spatial isometry and the Gaussian likelihood identity in the last step.
for i in range(-10, 11):
    for j in range(-10, 11):
        a, b = F(i, 17), F(j, 17)
        t = a * a + b * b
        q, x, y = (1 - t) / (1 + t), 2 * a / (1 + t), 2 * b / (1 + t)
        matrix = [(q, -x, -y), (x, 1 - x*x/(1+q), -x*y/(1+q)),
                  (y, -x*y/(1+q), 1 - y*y/(1+q))]
        for k, u in enumerate(matrix):
            for l, v in enumerate(matrix):
                assert dot(u, v) == int(k == l)
        profile = (x, y, -x, -y)
        shift = (a, b, -a, -b)
        shifted = plus(profile, shift)
        delta = dot(profile, shift) + square(shift) / 2
        assert -delta - square(profile) / 2 + square(shifted) / 2 == 0
        assert 1 - q == (x*x + y*y) / (1+q)

# Smoothing bands cover log_T window exponents down to a.
for a in [F(1, 20), F(1, 100), F(1, 200)]:
    zeta = a / 12
    t = F(1)
    while t > a:
        new_t = max(a, t - zeta / 2)
        assert new_t / 2 - zeta / 2 >= t / 2 - zeta
        t = new_t
    assert t / 2 - zeta / 2 < a < F(1, 2) - zeta

print("Power-law arithmetic, bridge projections, rotations and smoothing bands checked.")

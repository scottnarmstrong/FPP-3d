"""Finite identities for Brownian bridges for unusually fast trips.

Check the mesh covariance, the two log weights after a shift,
and the volume and radial integrals in dimension 2a. All computations
are rational. They do not test the estimates for the random metric.
"""

from fractions import Fraction as F
from random import Random
from math import comb, factorial

rng = Random(77810)


def covariance(mesh, tilt):
    """The inverse precision matrix on an arbitrary one-coordinate mesh."""
    t = mesh[-1]

    def cov(i, j):
        return (min(mesh[i], mesh[j]) - mesh[i]*mesh[j]/t) / tilt

    for j in range(1, len(mesh)-1):
        for i in range(1, len(mesh)-1):
            entry = tilt * ((cov(i, j)-cov(i-1, j))/(mesh[i]-mesh[i-1])
                            + (cov(i, j)-cov(i+1, j))/(mesh[i+1]-mesh[i]))
            assert entry == (i == j)


def trial(dim):
    x, b, d = [[F(rng.randrange(-100, 101), 20) for _ in range(dim)]
               for _ in range(3)]
    d = [u / 1000 for u in d]
    g = F(rng.randrange(-100, 101), 13)
    w = [u + v for u, v in zip(x, b)]

    def dot(u, v):
        return sum(a*c for a, c in zip(u, v))

    def half(u):
        return dot(u, u) / 2

    delta = dot(b, x) + half(b)
    height = half(x) - g
    assert -delta - half(x) == -half(w)
    assert g + delta == half(w) - height
    # A displacement error d and a cost error e appear in the log density.
    e = F(rng.randrange(-100, 101), 4000)
    xb = [v + u for v, u in zip(w, d)]
    log_ratio = -(delta + e) - half([u-v for u, v in zip(xb, b)]) + half(w)
    assert log_ratio == -e - dot(x, d) - half(d)
    reverse_error = -delta - e + dot(b, xb) - half(b)
    assert reverse_error == dot(b, d) - e


def radial(a):
    # Squared radius divided by two has density u^(a-1)/(a-1)!
    # after cancelling the Gaussian weight and dropping exp(-h).
    h = F(3*a+1, 3)
    mass = h**a / factorial(a)
    for j in range(8):
        integral = sum((-1)**i * comb(j, i) * h**(a+j) /
                       ((a+i)*factorial(a-1)) for i in range(j+1))
        expected = F(factorial(a)*factorial(j), factorial(a+j)) * h**j
        assert integral == mass * expected
        # The representation with E exponential uses E exp(-i E/a)=a/(a+i).
        via_exponential = h**j * sum((-1)**i * comb(j, i) * F(a, a+i)
                                    for i in range(j+1))
        assert via_exponential == expected


if __name__ == "__main__":
    for k in range(2, 30):
        mesh = [F(0)]
        for _ in range(k):
            mesh.append(mesh[-1] + F(rng.randrange(1, 100), 37))
        covariance(mesh, F(11, 5))
    for j in range(300):
        trial(2 * (1+j % 23))
    for a in range(1, 130):
        radial(a)
    print("28 mesh inversions, 300 forward and inverse shifts, 1032 radial moments passed.")

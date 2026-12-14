"""Exact finite checks for An early arrival in a three-dimensional random metric.

The rotations, costs, unit changes and exponent calculations are checked with
rational inputs. These tests do not check probability estimates or convergence.
"""
from fractions import Fraction as F
from random import Random

rng = Random(26519)


def add(x, y):
    return tuple(u + v for u, v in zip(x, y))


def scale(a, x):
    return tuple(a * u for u in x)


def dot(x, y):
    return sum(u * v for u, v in zip(x, y))


def turn(x, d, q):
    a, y = x[0], x[1:]
    return (q*a-dot(d, y), *add(y, scale(a-dot(d, y)/(1+q), d)))


def check_arc(t):
    # Stereographic coordinates give exact unit first columns.
    w = tuple(F(rng.randint(-6, 6), 13) for _ in range(2))
    q = (1-dot(w, w))/(1+dot(w, w))
    d = scale(2/(1+dot(w, w)), w)
    arc = (F(t), F(rng.randint(-100, 100), 7), F(rng.randint(-50, 50), 11))
    after = turn(arc, d, q)
    assert q > 0 and q*q+dot(d, d) == 1
    assert dot(after, after) == dot(arc, arc)
    assert turn(after, scale(-1, d), q) == arc
    assert arc[0] - after[0] == (1-q)*t + dot(d, arc[1:])
    assert after[0] - arc[0] == (1-q)*after[0] - dot(d, after[1:])
    assert (1-q)-dot(d, d)/2 == dot(d, d)**2/(2*(1+q)**2)
    ell, depth, transverse = F(40), F(5), arc[1:]
    shift = (F(15), F(-7))
    trans_end = add(shift, scale(ell, d))
    image = turn((ell-depth, *transverse), d, q)
    mismatch = add(add(image[1:], shift), scale(-1, trans_end))
    assert mismatch == add(transverse, scale(-depth-dot(d, transverse)/(1+q), d))


def check_change(k):
    # Test the discrete kinetic energy in physical and bridge units.
    tilt, length, cost = F(7, 11), F(31*k), F(29, 13)
    zero = (F(0), F(0))

    def polygon():
        return [zero] + [(F(rng.randrange(-40, 40), 13),
                          F(rng.randrange(-40, 40), 17)) for _ in range(k-1)] + [zero]

    def increments(x):
        return [add(b, scale(-1, a)) for a, b in zip(x, x[1:])]

    def energy(x, y):
        return sum(dot(p, q) for p, q in zip(increments(x), increments(y))) * tilt*k/(length*cost)

    x, u = polygon(), polygon()
    xu = [add(p, q) for p, q in zip(x, u)]
    du, dx = increments(u), increments(x)
    change = sum((dot(p, p)/2 + dot(p, z))*k/length for p, z in zip(du, dx))
    assert change*tilt/cost == energy(u, x) + energy(u, u)/2
    assert change*tilt/cost == (energy(xu, xu) - energy(x, x))/2
    assert change*tilt/cost == energy(u, xu) - energy(u, u)/2


def check_exponent(chi):
    n = 1/(2*(1-chi))
    a = n*chi
    duration = 1-n
    assert duration == (F(1, 2)-chi)/(1-chi)
    assert a + duration == F(1, 2)
    assert (1+a)/2 == (2-chi)/(4*(1-chi))
    assert 2*a/(1+2*a) == chi
    return n, a, duration, (1+a)/2, 1-chi


if __name__ == "__main__":
    for j in range(500):
        check_arc(j+1)
    for k in range(2, 52):
        check_change(k)
    for j in range(1, 200):
        check_exponent(F(j, 600))
    assert check_exponent(F(7, 29)) == (F(29, 44), F(7, 44), F(15, 44), F(51, 88), F(22, 29))
    print("500 exact rotations, 50 polygonal shifts and 200 exponent identities passed.")

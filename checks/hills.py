"""Finite deterministic checks for Hills. Does not verify probability bounds."""
from fractions import Fraction as Q
from itertools import product
from math import hypot, isclose
from random import Random


def vec(x, y, a=1):
    return tuple(i-a*j for i, j in zip(x, y))


def square(x):
    return sum(a*a for a in x)


def kinetic(rng, n):
    # Terminate at e. For the continuation X=e the two tail terms
    # after square completion cancel term by term.
    times = [Q(0)]
    points = [(Q(0), Q(0))]
    e = (Q(1), Q(0))
    c = [Q(0)]+[Q(rng.randint(1, 200), 7) for _ in range(n)]
    c[1:] = sorted(c[1:], reverse=True)
    for i in range(n):
        times.append(times[-1]+Q(rng.randint(1, 20), rng.randint(1, 20)))
        points.append(tuple(Q(rng.randint(-9, 9), 4) for _ in range(2)))
    points[-1] = e
    c.append(c[-1]/2)
    a = c[1]
    direct = Q(0)
    upper = -a/(2*times[1])
    loss = Q(0)
    for j in range(1, n+1):
        s = times[j]
        r = times[j-1]
        direct -= c[j]*square(vec(points[j], points[j-1]))/(2*(s-r))
        direct += (c[j]-c[j+1])*square(vec(e, points[j]))/(2*s)
        y = tuple(v/s for v in vec(e, points[j]))
        if j >= 2:
            delta = 1/r-1/s
            upper += a*a*delta/(2*c[j])
            loss += c[j]*square(vec(vec(old, y), e, a*delta/c[j]))/(2*delta)
        old = y
    assert loss >= 0 and direct == upper-loss


def profile(power, x, y):
    # p(c)=c^(2*power+1)/(2*(2*power+1)) so u_1=1 and s_*=1.
    k = 1/power
    b = 1+k
    d = hypot(x, y)
    if d <= 1:
        target = d+k*x
        t = d
    elif x >= 1:
        target = b
        t = None
    else:
        c = 2*(1-x)/((1-x)**2+y*y)
        target = b-(1-x)*k*c**power
        t = c**(-1-power)

    def evaluate(s):
        if s <= 1:
            w = -k*s
            value = (1-k*k)*s/2
        else:
            w = 1-b*s**(1/(1+power))
            value = b-(1-w)**2/(2*s)
        return value+((x-w)**2+y*y)/(2*s)

    if t:
        assert isclose(evaluate(t), target, rel_tol=1.e-9, abs_tol=1.e-9)
    for i in range(-40, 61):
        assert evaluate(2**(i/4)) >= target-1.e-8
    assert b >= target-1.e-8


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions by running Python without -O.")
    rng = Random(90201)
    for _ in range(180):
        kinetic(rng, rng.randint(2, 20))
    tests = 0
    for p, i, j in product((1.5, 11/7, 2), range(-10, 11), range(-10, 11)):
        profile(p, i/4, j/4)
        tests += 1
    assert (1-Q(7, 11))/(1+Q(7, 11)) == Q(2, 9)
    print("180 exact kinetic identities,", tests, "profile tests at 101 depths")

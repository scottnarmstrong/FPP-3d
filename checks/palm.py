"""Finite calculations in From stationary heights to the directed metric.

Check the changes of units, the sign of the compensating slope, a finite
kernel identity and the boundary count. No random metric limit is tested.
"""
from fractions import Fraction as Q
from itertools import product


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def add(x, y):
    return tuple(a + b for a, b in zip(x, y))


def scale(t, x):
    return tuple(t * a for a in x)


def norm2(x):
    return dot(x, x)


def kinetic(v, t):
    return norm2(v) / (2 * Q(t))


def changes():
    # The exponents in the moment and probability tests.
    rates = [Q(7, 29), Q(40000, 879999), Q(1, 24), Q(1, 3), Q(1, 5)]
    for h in rates:
        k = (1+h)/(2*h)
        assert k*h == (1+h)/2 and 1/(2*k-1) == h
        assert k/(k-1) == (1+h)/(1-h)
        if h == Q(7, 29):
            assert k == Q(18, 7) and k/(k-1) == Q(18, 11)
    tests = 0
    points = ((0, 0), (3, 5), (1, -3), (-7, 11), (Q(4, 9), Q(-13, 6)))
    for t, v, x, y in product([Q(4, 5), Q(11, 3), Q(111)], points, points, points):
        d = add(y, scale(-1, x))
        assert kinetic(d, t) - dot(v, x) == (
            kinetic(add(d, scale(t, v)), t) - dot(v, y) - t*norm2(v)/2)
        assert kinetic(add(x, y), t) - kinetic(y, t) == kinetic(x, t) + dot(x, y)/t
        tests += 1
    # In small units spatial coordinates multiply by sqrt(r * lambda).
    # All checks are done with squares to avoid any rounding.
    for r, lam, M, qM, du in product([4, 32, 500], [2, 5], [2, 4, 27],
                                    [Q(7, 4), Q(4)], [Q(3, 2), Q(16, 5)]):
        T = r*M
        u2 = 2*du*r/lam
        qstar = lam*qM
        Wstar2 = T*qstar
        assert u2*r*lam == 2*du*r*r
        assert Wstar2/(M*qM) == r*lam
        assert (r*lam) / (2*Q(T, M)*lam) == Q(1, 2)
        assert qstar/lam/qM == 1
        tests += 1
    return tests


def push(k, f):
    return tuple(max(a * b for a, b in zip(f, row)) for row in k)


def layer(n):
    ks = (((1, 3, 2), (2, 2, 1), (3, 1, 2)),
          ((2, 4, 3), (3, 2, 1), (1, 3, 1)))
    for word in product(ks, repeat=n):
        yield word


def mass(f, n):
    total = Q(0)
    cost = Q(0)
    for word in layer(n):
        v = f
        for k in word:
            v = push(k, v)
        for i, t in enumerate(v):
            # A bounded function of the shifted ratios.
            j, l = (i+1) % 3, (i+2) % 3
            phi = v[j] / (t + v[j] + v[l])
            cost += t*phi
            total += t
    return total / 2**n, cost / 2**n


def transfer():
    tests = 0
    for a, b, t, s in product(range(4), range(3), range(1, 4), range(1, 4)):
        f = (Q(1), Q(a), Q(b))
        denom, numer = mass(f, t+s)
        prob = Q(0)
        value = Q(0)
        for word in layer(s):
            v = f
            for k in word:
                v = push(k, v)
            d, _ = mass(v, t)
            u = scale(1/sum(v), v)
            F, C = mass(u, t)
            p = d / (2**s * denom)
            prob += p
            value += p*C/F
        assert prob == 1 and value == numer/denom
        tests += 1
    return tests


def boundary():
    # Count intersections and losses of shifted integer squares exactly.
    tests = 0
    for L, x1, x2, m1, m2 in product([1, 4, 37, 800], [0, -2, 7], [1, -3],
                                    range(-11, 12), range(-9, 10)):
        b = 1+abs(x1)+abs(x2)
        m = abs(m1)+abs(m2)
        def intersection(u, v, h):
            return max(0, min(u, v+h)-max(-u, -v+h)+1)
        # Shifted arrival cell in the observation square and start outside.
        inner = (2*L+1)**2 - (intersection(L, L, x1-m1) *
                             intersection(L, L, x2-m2))
        # Start in the enlarged square and arrival outside the original.
        outer = (2*L+3)**2 - (intersection(L+1, L, -m1) *
                              intersection(L+1, L, -m2))
        assert 0 <= inner <= 32*L*(b+m)**2
        assert 0 <= outer <= 32*L*(b+m)**2
        tests += 1
    return tests


if __name__ == "__main__":
    print(changes(), "changes of slope and scale")
    print(transfer(), "normalized transfer identities")
    print(boundary(), "pairwise boundary counts")

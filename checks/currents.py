"""Small independent calculations for Currents.

Check a change of variables, signed density transport, the near-tie
normalization, record projection and the grouping rule. All arithmetic
is exact. These tests do not establish the probabilistic estimates.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product
from math import comb, factorial, prod


class Jet:
    """A value with its two first partial derivatives."""
    def __init__(self, value, x=0, y=0):
        self.v, self.x, self.y = value, x, y

    def __add__(self, b):
        if not isinstance(b, Jet):
            b = Jet(b)
        return Jet(self.v+b.v, self.x+b.x, self.y+b.y)

    __radd__ = __add__

    def __mul__(self, b):
        if not isinstance(b, Jet):
            b = Jet(b)
        return Jet(self.v*b.v, self.x*b.v+self.v*b.x, self.y*b.v+self.v*b.y)

    __rmul__ = __mul__

    def __neg__(self):
        return self * (-1)

    def __sub__(self, b):
        return self + (-b)

    def __rsub__(self, b):
        return (-self) + b


def apply(a, x):
    return [sum(t*u for t, u in zip(row, x)) for row in a]


def multiply(a, b):
    return list(zip(*(apply(a, col) for col in zip(*b))))


def current(x, y):
    # Rotate gradients of x^2 y^3 + xy and x^3 y - xy^2.
    return [[-3*x*x*y*y-x, -x*x*x+2*x*y], [2*x*y*y*y+y, 3*x*x*y-y*y]]


def divergence(z):
    return z[0].x+z[1].y


def translate():
    # Physical and normalized coordinates have very different aspect ratios.
    changes = [([[1, 0], [0, 1]], [[1, 0], [0, 1]]),
               ([[12, 2], [1, 1]], [[Q(1, 10), Q(-1, 5)], [Q(-1, 10), Q(6, 5)]])]
    n = 0
    wrong = 0
    for e, inv in changes:
        def matrix(z):
            return multiply(multiply(e, current(*apply(inv, z))), inv)
        for i, j, h in product(range(-2, 3), repeat=3):
            x0, y0 = Q(i, 3), Q(j, 5)
            x, y = Jet(x0, 1, 0), Jet(y0, 0, 1)
            phase = Q(h, 7), Q(1+h, 9)
            # Incoming vector has a nonconstant density and two earlier factors.
            v = apply(matrix((1-x, 2-y)), [1, -3])
            a = apply(matrix((2-x, 1-y)), v)
            psi = 2+x*y+x*x
            a = [psi*t for t in a]
            before = matrix(phase)
            after = matrix((phase[0]+x0-x, phase[1]+y0-y))
            assert divergence(apply(before, a)) == divergence(apply(after, a))
            # The transposed rule need not have solenoidal columns.
            wrong += (divergence(apply(zip(*before), a)) !=
                      divergence(apply(zip(*after), a)))
            n += 1
    assert wrong > n//2
    return n, wrong


def density_transport():
    # p_b(x) = 1 + b (2x - 1) on [0,1]. Signed weights have sum zero.
    law = [(Q(1, 2), 3), (Q(-1, 3), -4), (Q(1, 6), 1)]
    n = 0
    for m in range(1, 6):
        base = [Q(i+1, 10) for i in range(m)]
        for z in product([Q(0), Q(1, 5), Q(3, 5), Q(1)], repeat=m):
            def p(b, i):
                return 1+(b+base[i])*(2*z[i]-1)
            mixed = sum(k*prod(p(b, i) for i in range(m)) for b, k in law)
            derivative = 0
            for c in range(m):
                x = Jet(z[c], 1, 0)
                h = -sum(k*b*(x*x-x)*prod(p(b, i) for i in range(c))
                         * prod(p(0, i) for i in range(c+1, m)) for b, k in law)
                derivative -= h.x
                if z[c] in (0, 1):
                    assert h.v == 0
            assert mixed == derivative
            n += 1
    return n


def mixed_faces():
    # z and w independent uniforms. Velocity z(1-z), signed density 2z-1.
    # Integrate directly on z+w <= 1, and separately on z <= w.
    low = lambda i, j: Q(factorial(i)*factorial(j), factorial(i+j+2))
    order = lambda i, j: Q(1, (i+1)*(i+j+2))
    q = [(0, -1), (1, 2)]
    same = opposite = 0
    for (i, a), (j, b) in product(q, repeat=2):
        same += a*b*(low(i+1, j)+low(i, j+1)-low(i, j))
        opposite += 2*a*b*order(i+1, j)
    # min(0,z+w-1) and min(z,w) have opposite signs.
    assert -same == opposite == Q(1, 30)
    # For |z-w| <= t integrate in u=|z-w|, x=min(z,w).
    # At u the integral is int_0^(1-u) x(1-x)(x+u)(1-x-u) dx.
    def near(t):
        result = 0
        for (i, a), (j, b) in product([(1, 1), (2, -1)], repeat=2):
            for l in range(j+1):
                k = i+l+1
                for r in range(k+1):
                    exponent = j-l+r
                    result += (Q(a*b*comb(j, l)*comb(k, r)*(-1)**r, k*(exponent+1))
                               * t**exponent)
        return result
    assert near(0) == opposite
    for n in range(11):
        t = Q(1, 2**n)
        assert 0 < opposite-near(t) < t*t
    return 11


def rank_and_records():
    n = 0
    for x, y, z in combinations(product(range(3), repeat=3), 3):
        pair = next((i, j) for i, j in combinations(range(3), 2)
                    if len({(p[i], p[j]) for p in (x, y, z)}) == 3)
        def vec(p):
            return [int(p[i] == h) for i in pair for h in (1, 2)]
        a, b, c = map(vec, (x, y, z))
        assert any(abs((b[i]-a[i])*(c[j]-a[j])-(c[i]-a[i])*(b[j]-a[j])) == 1
                   for i, j in combinations(range(4), 2))
        n += 1
    return n


@lru_cache(None)
def terminal_partitions(groups):
    options = set()
    for a, b in combinations(groups, 2):
        if min(abs(i-j) for i in a for j in b) <= 2*max(1, max(a)-min(a), max(b)-min(b)):
            nxt = tuple(sorted([g for g in groups if g not in (a, b)]+[tuple(sorted(a+b))]))
            options.update(terminal_partitions(nxt))
    return frozenset(options or {groups})


def grouping():
    n = 0
    for k in range(2, 7):
        for points in combinations((0, 1, 3, 6, 8, 12, 17, 28, 29, 65), k):
            assert len(terminal_partitions(tuple((i,) for i in points))) == 1
            n += 1
    return n


if __name__ == "__main__":
    print("displacement transfers, transposed controls rejected", *translate())
    print("signed density identities", density_transport())
    print("two signs checked, interval widths", mixed_faces())
    print("rank-two projections", rank_and_records())
    print("grouping examples, all merge orders", grouping())

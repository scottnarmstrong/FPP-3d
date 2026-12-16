"""Finite probability identities used in Echoes, with exact arithmetic.

Check the block estimate against both endpoint approximation and the
integrated edge contributions. Also check the two-visit volume count.
These are tests of identities, not of large-scale passage estimates.
"""
from fractions import Fraction as Q
from itertools import product


def block_test(q, a):
    """Two parallel paths of length two, with resampling retention a**2."""
    states = list(product((0, 1), repeat=4))
    mass = {x: q**sum(x)*(1-q)**(4-sum(x)) for x in states}
    assert sum(mass.values()) == 1
    f = {x: min(sum(x[:2]), sum(x[2:])) for x in states}

    def transition(i, j, b):
        return b*(i == j) + (1-b)*(q if j else (1-q))

    def apply(b, fixed):
        def kernel(x, y):
            p = 1
            for i, (u, v) in enumerate(zip(x, y)):
                p *= transition(u, v, b if i in fixed else 0)
            return p
        return {x: sum(kernel(x, y)*f[y] for y in states) for x in states}

    basis = {s: {x: product_centered(x, s, q) for x in states} for s in states}
    coeff = {s: sum(mass[x]*f[x]*b[x] for x in states) for s, b in basis.items()}
    terms = {s: c**2*(a*a/(q*(1-q)))**sum(s) for s, c in coeff.items()}
    smoothed = apply(a, set(range(4)))

    def exterior_loss(exterior):
        pred = apply(a, set(range(4))-exterior)
        return sum(mass[x]*(smoothed[x]-pred[x])**2 for x in states)

    exterior = {1, 3}
    true_loss = exterior_loss(exterior)
    exact = sum(v for s, v in terms.items() if s[1] or s[3])
    integrated = sum(v*Q(s[1]+s[3], sum(s)) for s, v in terms.items() if sum(s))
    assert integrated < true_loss == exact
    assert exact < sum(exterior_loss({b}) for b in exterior)
    paired = apply(a*a, range(4))
    renewed = apply(a*a, {0, 2})
    assert exact == sum(mass[x]*f[x]*(paired[x]-renewed[x]) for x in states)


def product_centered(x, s, q):
    v = 1
    for bit, use in zip(x, s):
        if use:
            v *= bit-q
    return v


def two_meetings(h, s, r, w):
    one = Q(r, h)*Q(w(h), w(r))
    count = Q(r, h)*Q(w(r), w(h))*Q(s, h)*Q(w(s), w(h))
    tests = Q(w(h), w(s))**4*Q(w(s), w(r))**2
    assert count*tests == one*Q(s, h)*Q(w(h), w(s))


if __name__ == "__main__":
    for q, a in product((Q(1, 5), Q(1, 2), Q(2, 3)), (Q(1, 2), Q(3, 5), Q(1))):
        block_test(q, a)
    for h, s, r in product(range(1, 10), range(10, 20), range(20, 30)):
        two_meetings(h, s, r, lambda t: 1+t*t+t**3)
    print("9 exact block tests and 900 two-meeting counts passed.")

"""Exact finite checks for Spectrum. Run with Python 3 without -O.

All samples are independent fair bits. Time is divided into equal layers.
We test the algebra separately from the estimates on random metrics.
"""
from fractions import Fraction as Q
from itertools import product

if not __debug__:
    raise RuntimeError("Run without -O to enable the exact checks.")


def transform(v):
    """Unnormalized Walsh transform."""
    out = list(v)
    k = 1
    while k < len(out):
        for j in range(len(out)):
            if not j & k:
                a, b = out[j], out[j+k]
                out[j], out[j+k] = a+b, a-b
        k *= 2
    return out


def projection(v, i):
    """Average over fair bits at indices >= i."""
    b = 1 << i
    values = [Q(sum(v[j::b]), len(v)//b) for j in range(b)]
    return [values[j % b] for j in range(len(v))]


def retain(v, m, rho):
    """Independent replacements on the layers specified by the mask m."""
    result = list(v)
    for i in range(m.bit_length()):
        if m >> i & 1:
            result = [(1+rho)*a/2 + (1-rho)*result[j ^ (1 << i)]/2
                      for j, a in enumerate(result)]
    return result


def scalar(v, w):
    return sum(a*b for a, b in zip(v, w))/len(v)


def subtract(v, w):
    return [a-b for a, b in zip(v, w)]


def square(v):
    return scalar(v, v)


def trip(bits, layers, perturb=0):
    """Minimizing path in a strip with three possible positions at each cut."""
    paths = {1: (0, (1,))}
    for t in range(layers):
        a = bits >> t & 1
        b = perturb >> t & 1
        price = {(x, y): (x-y)**2 + (x+1)*(a+2*b)
                 + (y-2*a)**2 + (x+2*y+t*t+5*b) % 4 for x in range(3)
                 for y in range(3)}
        paths = {y: min((cost+price[x, y], path+(y,))
                        for x, (cost, path) in paths.items()) for y in range(3)}
    return paths[1]


def counting():
    checked = 0
    for n in (4, 6, 8):
        v = [Q(trip(b, n, 73)[0]) for b in range(1 << n)]
        v = subtract(v, projection(v, 0))
        c = [Q(s, len(v))**2 for s in transform(v)]
        assert c[0] == 0 and sum(c) == square(v)
        for k in (1, 2):
            for rho, theta in product((Q(0), Q(2, 5), Q(1)), repeat=2):
                predicted = following = Q(0)
                for i in range(0, n, k):
                    past = (1 << i)-1
                    step = ((1 << k)-1) << i
                    w = subtract(projection(v, i+k), projection(v, i))
                    predicted += square(retain(w, past, rho))
                    if i:
                        g = retain(w, past >> k, rho)
                        following += scalar(g, subtract(g, retain(g, step, theta)))
                    for j in range(i, i+k):
                        # E_i denotes independent averaging on bit j only.
                        # The difference F - E_i F has occupied norm squared.
                        bit = 1 << j
                        d = subtract(v, retain(v, bit, Q(0)))
                        left = scalar(d, subtract(d, retain(d, step ^ bit, theta)))
                        right = sum(p*(1-theta**((a & step).bit_count()-1))
                                    for a, p in enumerate(c) if a & bit)
                        assert left == right
                        checked += 1
                first = second = Q(0)
                for a, p in enumerate(c):
                    if not a:
                        continue
                    i = ((a.bit_length()-1)//k)*k
                    first += p*rho**(2*(a % (1 << i)).bit_count())
                    if i:
                        x = (a % (1 << (i-k))).bit_count()
                        second += p*rho**(2*x)*(1-theta**(a >> i).bit_count())
                assert first == predicted and second == following
                checked += 2
    return checked


def rings():
    checked = 0
    for d in range(1, 9):
        n = 1 << d
        for i in range(n):
            outer = set(range(n))
            for l in reversed(range(d)):
                s = 1 << l
                mid = (i//s)*s
                core = set(range(max(0, mid-s), min(n, mid+2*s)))
                assert core <= outer
                ring = outer - core
                assert len(ring) <= 3*s and i not in ring
                if any(x < i for x in ring):
                    assert set(range(mid-s, mid)) <= core
                if any(x > i for x in ring):
                    assert set(range(mid+s, mid+2*s)) <= core
                outer = core
                checked += 1
            assert len(outer) <= 3
    return checked


def swap():
    checked = 0
    n = 6
    for x in range(1 << n):
        for i in range(1, n-1):
            for ring in (1, 32, 33):
                if (i == 1 and ring & 1) or (i == 4 and ring & 32):
                    continue
                for a, b in product((1, 2), repeat=2):
                    v = [trip(x ^ ((1 << i) if u else 0), n, (a*5+b) ^ (ring if z else 0))
                         for u, z in product((0, 1), repeat=2)]
                    def meet(pair):
                        p, q = (v[j][1] for j in pair)
                        left = range(1, i+1) if ring & 1 else [0]
                        right = range(i+1, n) if ring & 32 else [n]
                        return all(any(p[t] == q[t] for t in side) for side in (left, right))
                    if meet((0, 3)) and meet((1, 2)):
                        assert v[0][0]+v[3][0] == v[1][0]+v[2][0]
                        checked += 1
    assert checked > 100
    return checked


if __name__ == "__main__":
    print("Walsh and prediction identities", counting())
    print("Nested rings", rings())
    print("Diagonal pairs with both meetings", swap())

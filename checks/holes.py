"""Exact finite checks for the projection and scale arguments of Holes.

The finite examples are algebra checks. They do not address convergence
of geodesics, the spatial trace estimate or the dimension claims.
"""
from fractions import Fraction as Q
from itertools import product

if not __debug__:
    raise RuntimeError("Run without -O to enable the exact checks.")


def transform(values):
    out = list(values)
    i = 1
    while i < len(out):
        for j in range(len(out)):
            if not (i & j):
                x, y = out[j], out[i+j]
                out[j], out[i+j] = x+y, x-y
        i *= 2
    return out


def projection_cases():
    # Three time layers, three spatial sites. A layer projection has
    # a constant, three single-site spaces and a multi-site remainder.
    n = 9
    N = 2**n
    heights = []
    for marks in range(N):
        v = (0, 3, 5)
        for t in range(3):
            v = tuple(min(v[x]+(x-y)**2 for x in range(3)) +
                      (1+t+y)*(marks >> (3*t+y) & 1)
                      for y in range(3))
        heights.append(v[1])
    c = transform(heights)

    def label(mask, t):
        b = mask >> (3*t) & 7
        return -1 if b & (b-1) else b

    mass = lambda a: sum(c[m]**2 for m in range(N) if a(m))
    assert mass(lambda m: True) == N*sum(z*z for z in heights)
    assert mass(lambda m: any(label(m, t) < 0 for t in range(3))) > 0
    strict = checks = 0
    for tiles in product(range(8), repeat=3):
        deleted = sum(tile << (3*t) for t, tile in enumerate(tiles))
        sums = {}
        for m, z in enumerate(heights):
            visible = m & ~deleted
            sums[visible] = sums.get(visible, 0) + z
        lost = N*sum(z*z for z in heights) - (N >> deleted.bit_count())*sum(
            v*v for v in sums.values())
        detected = mass(lambda m: any(label(m, t) > 0 and
                                      label(m, t) & tiles[t] for t in range(3)))
        assert lost == mass(lambda m: m & deleted)
        assert detected <= lost
        strict += detected < lost
        checks += 1
    assert 0 < strict < checks

    # Shifting all site labels on one layer permutes the corresponding
    # squared coefficients, including the terms in the remainder.
    rotations = 0
    for t, k in product(range(3), (1, 2)):
        def rot(m):
            b = m >> (3*t) & 7
            return (m & ~(7 << (3*t))) | (((b << k | b >> (3-k)) & 7) << (3*t))
        rotated = transform([heights[rot(m)] for m in range(N)])
        for m in range(N):
            assert rotated[m] == c[rot(m)]
            rotations += 1
    return checks, strict, rotations


def scales():
    checked_pairs = 0
    for level in range(3, 10):
        n = 1 << level
        for i, j in product(range(n//4, 3*n//4), repeat=2):
            if abs(i-j) <= 1:
                continue
            r = 1
            while abs(i//(2*r)-j//(2*r)) >= 2:
                r *= 2
            a, b = i//r, j//r
            assert 2 <= abs(a-b) <= 3
            assert r <= n//8 and 1 <= a < n//r-1
            assert abs(a//2-b//2) == 1
            checked_pairs += 1
    return checked_pairs


def powers():
    for kappa in [Q(j, 600) for j in range(1, 201)]+[Q(7, 29)]:
        xi = (1+kappa)/2
        a = 6*kappa/(1+kappa)
        assert 1-2*kappa == xi*(2-a)
        assert (a > 1) == (kappa > Q(1, 5))
        assert (a > Q(6, 5)) == (kappa > Q(1, 4))
        for dim in (0, 1, Q(1, 2), Q(7, 6), a, 2):
            assert 3*kappa-dim*xi == (a-dim)*xi
    assert a == Q(7, 6)
    return 201*6


if __name__ == "__main__":
    print("Projection inequalities, strict inequalities, relabelings",
          *projection_cases())
    print("Nonadjacent ordered pairs", scales())
    print("Power identities", powers())

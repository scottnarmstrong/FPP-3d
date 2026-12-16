"""Finite checks for Islands.

Check the Sperner count on triangles, transfer of an odd count, the
resampling inequality for a dependent event, and the index recursion.
These tests do not check the probabilistic inputs for geodesics.
"""
from fractions import Fraction
from itertools import product
from math import isqrt, prod
from random import Random


def sperner(n):
    vertices = [(i, j) for i in range(n+1) for j in range(n+1-i)]
    allowed = [[k for k, x in enumerate((i, j, n-i-j)) if x > 0]
               for i, j in vertices]
    faces = []
    for i, j in vertices:
        if i+j < n:
            faces.append(((i, j), (i+1, j), (i, j+1)))
        if i+j+1 < n:
            faces.append(((i+1, j+1), (i+1, j), (i, j+1)))
    assert len(faces) == n*n
    for data in product(*allowed):
        colors = dict(zip(vertices, data))
        count = sum(len({colors[v] for v in face}) == 3 for face in faces)
        assert count % 2 == 1
    return prod(map(len, allowed))


def components(masks):
    out = []
    for a in masks:
        if not a:
            continue
        new = []
        for b in out:
            if a & b:
                a |= b
            else:
                new.append(b)
        out = new + [a]
    return out


def propagation():
    # An old component is formed by three intersecting intervals.
    # After the middle interval is removed, insert two arbitrary subsets.
    left, middle, right = 0b000011, 0b011110, 0b110000
    old = left | middle | right
    assert components([left, middle, right]) == [old]
    cases = 0
    for a, b in product(range(0, 32, 2), repeat=2):
        groups = components([left, a, b, right])
        occupied = left | a | b | right
        assert occupied <= old and sum(groups) == occupied
        for dots in range(old+1):
            if dots.bit_count() % 2 == 0:
                continue
            for change in range(0, 32, 2):
                if change.bit_count() % 2:
                    continue
                new = dots ^ change
                if new & ~occupied:
                    assert new & ~occupied & ~middle == 0
                else:
                    assert any((x & new).bit_count() % 2 for x in groups)
                cases += 1
    return cases


def distortion():
    # The event depends on one bit off the region as well as both renewed bits.
    p = [(Fraction(a, 7), 1-Fraction(a, 7)) for a in range(1, 5)]
    law = {x: prod(q[b] for q, b in zip(p, x))
           for x in product((0, 1), repeat=4)}
    out = law
    bound = 1
    for a, b, c in [(0, 1, 2), (1, 3, 0), (0, 3, 2), (2, 0, 1)]:
        cap = p[a][0] * max(p[b])
        moved = dict.fromkeys(law, 0)
        for x, weight in out.items():
            if x[a] or x[b] != x[c]:
                continue
            for i, j in product(range(2), repeat=2):
                y = list(x)
                y[a], y[b] = i, j
                moved[tuple(y)] += weight*p[a][i]*p[b][j]
        bound *= cap
        assert 0 < sum(moved.values()) <= bound
        assert all(moved[x] <= bound*law[x] for x in law)
        out = moved


def root(n):
    return isqrt(n-1)+1


def index(rng):
    # The worst index in (7.5) can be carried forward in one integer.
    checked = 0
    for _ in range(250):
        c0, c1 = rng.randint(1, 20), rng.randint(1, 20)
        d = 8*(c0+c1+3)
        levels = [rng.randint(10**6, 10**7)]
        worst = 0
        for t in range(3000):
            j = levels[t]
            m = root(j)
            if t >= m and j <= levels[t-m]+2*c1*m:
                assert all(j-(2*c1+c0)*m <= x <= j+c0*m
                           for x in levels[t-m:t])
                break
            worst = max(worst+c1, j-root(d*d*j))
            assert worst <= j-3*root(j)
            delta = -c0 if t % 61 < 27 else rng.randint(-c0, c0+10*c1)
            u = j+delta
            assert max(worst+c1, u-root(d*d*u)) <= u-root(u)
            levels.append(u)
            checked += 1
    return checked


if __name__ == "__main__":
    print("Sperner colorings:", sum(sperner(n) for n in range(1, 4)))
    print("Local changes of the odd count:", propagation())
    distortion()
    print("Resampling on four bits passed with exact rational arithmetic.")
    print("Index steps:", index(Random(79)))

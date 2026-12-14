"""Exact finite checks for the two planar estimates in Boxes v1.

The first check uses convex polyhedral support functions with an
asymmetric section. The second uses a nonsmooth dual norm with
ties among contact points. Neither test checks an asymptotic claim.
"""
from fractions import Fraction as Q
from itertools import combinations, product


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def det(a, b):
    return a[0] * b[1] - a[1] * b[0]


def check_sections():
    # The gauge of K is max_p p(z). The gauge of the symmetric
    # intersection is max_p |p(z)|.
    tests = 0
    for extra in product(range(-4, 5), repeat=2):
        forms = [(1, 0), (0, 1), (-1, -1), extra]
        a, b = max(combinations(forms, 2), key=lambda k: abs(det(*k)))
        for v in forms:
            u, w = Q(det(v, b), det(a, b)), Q(det(a, v), det(a, b))
            assert abs(u) <= 1 and abs(w) <= 1
            assert tuple(u*x + w*y for x, y in zip(a, b)) == v
        for z in product(range(-6, 7), repeat=2):
            sym = max(abs(dot(v, z)) for v in forms)
            norm = max(abs(dot(v, z)) for v in (a, b))
            assert norm <= sym <= 2 * norm
            tests += 1
    return tests


def check_tilts():
    # Vertices of a centrally symmetric polytope spanning R^3.
    base = [(4, 0, 2), (0, 6, 1), (2, 1, 7), (0, 3, 5), (1, -2, 0)]
    vertices = base + [tuple(-x for x in v) for v in base]

    def support(q):
        return max(dot((*q, 1), v) for v in vertices)

    tests = ties = 0
    for q in product([Q(i, 2) for i in range(-2, 3)], repeat=2):
        a = support(q)
        contacts = [y for y in vertices if dot((*q, 1), y) == a]
        ties += int(len(contacts) > 1)
        for y in contacts:
            for z in product(range(-1, 2), repeat=3):
                h = dot((*q, 1), z) / a
                v = tuple(z[i] - h*y[i] for i in range(3))
                assert dot((*q, 1), v) == 0
                for u in product([Q(-1, 8), Q(0), Q(1, 8)], repeat=2):
                    t = tuple(q[i] + u[i] for i in range(2))
                    d = support(t) - a - dot(y[:2], u)
                    assert d >= 0
                    assert dot((*t, 1), z) == h*support(t) + dot(u, v[:2]) - h*d
                    assert dot((*t, 1), y) == support(t) - d
                    tests += 1
    assert ties
    return tests, ties


if __name__ == "__main__":
    print(check_sections(), "section checks")
    n, t = check_tilts()
    print(n, "tilt checks including", t, "base normals with multiple contacts")

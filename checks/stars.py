"""Exact finite checks of the signed volume identity in Stars.

For integer score vectors the walls have the form b_i-b_j = k with k
integral. In every price unit cube their positions are among the walls
of the triangulation by coordinate order. We integrate by counting the
open simplices. Prices are compared in units of 1/(m+1).
"""
from fractions import Fraction
from itertools import permutations, product
from math import factorial
from random import Random


def sign(order):
    return (-1) ** sum(a > b for j, a in enumerate(order) for b in order[j + 1:])


def determinant(matrix):
    n = len(matrix)
    if n == 1:
        return matrix[0][0]
    return sum(
        (-1)**j * v * determinant([r[:j] + r[j+1:] for r in matrix[1:]])
        for j, v in enumerate(matrix[0])
    )


def signed_volume(vertices):
    """Integrate the sign of a bijective coloring on the price space."""
    m = len(vertices) - 1
    assert all(len(v) == m for v in vertices)
    # Color zero winning somewhere puts each price above the minimum
    # of its scores. Every other color must win against zero somewhere.
    prices = [range(min(col), max(col)) for col in zip(*vertices)]
    scores = [[0] + [(m + 1) * a for a in v] for v in vertices]
    count = 0
    signs = set()
    for z in product(*prices):
        for order in permutations(range(1, m + 1)):
            b = [0] + [(m + 1) * a + j for a, j in zip(z, order)]
            colors = [max(range(m + 1), key=lambda i: row[i] - b[i]) for row in scores]
            if len(set(colors)) == m + 1:
                parity = sign(colors)
                signs.add(parity)
                count += parity
    # All bijective colorings must realize the same assignment.
    assert len(signs) <= 1
    return Fraction(count, factorial(m))


def oriented_sum(field, root):
    value = Fraction(0)
    for order in permutations(range(len(root))):
        x = list(root)
        vertices = [field(tuple(x))]
        for i in order:
            x[i] += 1
            vertices.append(field(tuple(x)))
        value += sign(order) * signed_volume(vertices)
    return value


def check(matrix, period, rng):
    n = len(matrix)
    points = list(product(range(period), repeat=n))
    offset = {x: [rng.randrange(2) for _ in range(n)] for x in points}

    def field(z):
        f = offset[tuple(x % period for x in z)]
        return [sum(a*b for a, b in zip(row, z)) + t for row, t in zip(matrix, f)]

    average = sum(oriented_sum(field, x) for x in points) / len(points)
    assert average == determinant(matrix), (matrix, average)
    return average


def test_prices(m, rng):
    n = m + 1
    a = [[rng.randrange(4) for _ in range(n)] for _ in range(n)]

    def normal(rows):
        return [tuple(x - row[0] for x in row[1:]) for row in rows]

    u = normal(a)
    volume = signed_volume(u)
    assert volume == signed_volume(normal(zip(*a)))
    assignments = sorted(
        ((sum(a[j][i] for j, i in enumerate(order)), order)
         for order in permutations(range(n))), reverse=True
    )
    gap = assignments[0][0] - assignments[1][0]
    assert (gap == 0) == (volume == 0)
    if volume:
        assert sign(assignments[0][1]) * volume > 0
    bound = 1
    for v, w in zip(u, u[1:]):
        bound *= 2 * max(abs(x - y) for x, y in zip(v, w))
    assert abs(volume) <= bound
    if m == 2:
        diameter = max(max(col) - min(col) for col in zip(*u))
        assert abs(volume) <= 2 * diameter * min(diameter * 2, gap)
    u.append(tuple(rng.randrange(-1, 2) for _ in range(m)))
    assert sum((-1)**j * signed_volume(u[:j] + u[j + 1:])
               for j in range(len(u))) == 0


def main():
    rng = Random(839074)
    total = 0
    counts = {1: 0, -1: 0, 0: 0}
    for m in (1, 2, 3):
        for k in range({1: 10, 2: 40, 3: 16}[m]):
            matrix = [[rng.randrange(-1, 2) for _ in range(m)] for _ in range(m)]
            v = check(matrix, 1 + (k % 2), rng)
            counts[int(v > 0) - int(v < 0)] += 1
            total += 1
    # This square has two nonzero contributions of opposite signs.
    example = {(0, 0): (0, 0), (1, 0): (2, 0), (0, 1): (2, 0), (1, 1): (0, 2)}
    assert signed_volume([(0, 0), (2, 0), (0, 2)]) > 0
    assert oriented_sum(example.get, (0, 0)) == 0
    assert min(counts.values()) > 0
    print(f"{total} affine and periodic examples passed, by determinant sign {counts}")
    print("Oppositely oriented contributions canceled exactly.")
    cases = 0
    for m, n in [(1, 30), (2, 60), (3, 10)]:
        for _ in range(n):
            test_prices(m, rng)
            cases += 1
    print(f"{cases} score matrices passed transpose, margin and cancellation tests.")


if __name__ == "__main__":
    main()

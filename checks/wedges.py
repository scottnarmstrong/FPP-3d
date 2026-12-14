"""Finite checks for Sharp probabilities of early arrival.

The integer examples include ties and zero entries in the initial profiles.
This tests algebra and the path exchanges, not the limiting random field.
"""

from fractions import Fraction
from itertools import product
from random import Random


def propagate(profile, layers):
    """Keep every active predecessor to recover all maximizing paths."""
    values = [profile]
    predecessors = []
    for layer in layers:
        columns = list(zip(*layer))
        candidates = [
            [x * y for x, y in zip(values[-1], column)] for column in columns
        ]
        values.append([max(row) for row in candidates])
        predecessors.append([
            {i for i, a in enumerate(row) if a == best}
            for row, best in zip(candidates, values[-1])
        ])
    active = []
    for endpoint in range(len(values[-1])):
        current = {endpoint}
        nodes = [current]
        for stage in reversed(predecessors):
            current = set().union(*(stage[j] for j in current))
            nodes.append(current)
        active.append(nodes[::-1])
    return values, active


def test_exchange():
    rng = Random(10729)
    crossing = splitting = ties = 0
    for _ in range(500):
        n = rng.randint(2, 5)
        indices = range(n)
        depth = rng.randint(1, 5)
        layers = [
            [[rng.randint(1, 4) for _ in indices] for _ in indices]
            for _ in range(depth)
        ]
        u = [rng.randint(0, 4) for _ in indices]
        v = [rng.randint(0, 4) for _ in indices]
        u[0] = v[-1] = 2
        heat = []
        for i in indices:
            delta = [int(j == i) for j in indices]
            heat.append(propagate(delta, layers)[0][-1])
        full_u, upaths = propagate(u, layers)
        full_v, vpaths = propagate(v, layers)
        U, V = full_u[-1], full_v[-1]
        for y, z in product(indices, repeat=2):
            determinant = U[y] * V[z] - U[z] * V[y]
            if determinant > 0:
                crossing += 1
                assert not any(a & b for a, b in zip(upaths[y], vpaths[z]))
                for i, j in product(upaths[y][0], vpaths[z][0]):
                    start = u[i] * v[j] - v[i] * u[j]
                    assert determinant <= start * heat[i][y] * heat[j][z]
            if determinant == 0 and y != z:
                ties += 1
            if y != z and any(a & b for a, b in zip(upaths[y], upaths[z])):
                splitting += 1
                assert upaths[y][0] & upaths[z][0]
                assert U[y] * U[z] == max(
                    u[i] ** 2 * heat[i][y] * heat[i][z] for i in indices
                )
        # Singleton cells give H. Here the determinant sum is bounded by W^2.
        d = sum(abs(a * sum(v) - b * sum(u)) for a, b in zip(u, v))
        assert d <= sum(
            abs(u[i] * v[j] - u[j] * v[i]) for i, j in product(indices, repeat=2)
        )
    assert min(crossing, splitting, ties) > 0
    print(crossing, "positive determinants,", splitting, "meeting pairs,", ties, "ties")


def test_doubling():
    for t in range(1, 30):
        for x, y, error in product(range(-2, 3), repeat=3):
            z = 3 * y - 2 * x + error
            assert Fraction(z - y, 2 * t) - Fraction(y - x, t) == Fraction(error, 2 * t)
            assert (2 * y - z) - (2 * x - y) == -error
        # Coefficients of p, lambda p', log amplitude, its logarithmic
        # derivative, log t and log 2 in the entropy at the two durations.
        once = (-t, t, -1, 1, 1, 0)
        twice = (-2 * t, 2 * t, -1, 1, 1, 1)
        assert tuple(a - b for a, b in zip(twice, once)) == (-t, t, 0, 0, 0, 1)


def test_powers():
    chi = Fraction(7, 29)
    q = 1 / (1 - chi)
    assert q == Fraction(29, 22)
    assert 3 * q / 2 == Fraction(87, 44)
    assert q / (q - 1) == 1 / chi
    k, window = Fraction(2, 7), Fraction(1, 14)
    assert (3 * k - 1) / 2 == window - k / 2 == -window


if __name__ == "__main__":
    test_exchange()
    test_doubling()
    test_powers()
    print("Doubling, entropy correction and powers passed.")

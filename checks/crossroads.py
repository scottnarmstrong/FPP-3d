"""Finite checks for Crossroads. No asymptotic probability estimate is tested."""
from itertools import product
from random import Random


def competitors():
    """Strict winners against far competitors and a pair near the minimum."""
    count = matched = 0
    sites = range(7)
    for radius in (0, 1, 2):
        others = [tuple(j for j in sites if abs(i - j) > radius) for i in sites]
        for values in product(range(4), repeat=len(sites)):
            best = min(values)
            distant = [min(values[j] for j in others[i]) for i in sites]
            for error in (0, 1):
                count += 1
                winners = [i for i in sites if values[i] < distant[i] - error]
                assert len(winners) <= 2 * radius + 1
                assert all(abs(values.index(best) - i) <= radius for i in winners)
                for i in sites:
                    if values[i] <= best + error and distant[i] <= best + error:
                        matched += 1
                        assert abs(values[i] - distant[i]) <= error
    return count, matched


def splices():
    """Compare two edits between common sites using an actual finite graph."""
    # A short layered directed graph has two choices at each interior plane.
    paths = [(0,) + z + (0,) for z in product((0, 1), repeat=5)]

    def cost(path, weights, a=0, b=6):
        return sum(weights[t][2 * path[t] + path[t + 1]] for t in range(a, b))

    def optimum(weights):
        return min(paths, key=lambda x: (cost(x, weights), x))

    rng = Random(457)
    cases = changed = 0
    for _ in range(5000):
        old = [[rng.randrange(6) for _ in range(4)] for _ in range(6)]
        new = [[rng.randrange(6) for _ in range(4)] if t in (0, 2, 3, 5)
               else old[t] for t in range(6)]
        p = optimum(old)
        q = optimum(new)
        if p[1] != q[1] or p[5] != q[5]:
            continue
        cases += 1
        changed += p[3] != q[3]
        edit = q[:1] + p[1:6] + q[6:]
        increase = cost(p, new, 2, 4) - cost(p, old, 2, 4)
        reverse = cost(q, old, 2, 4) - cost(q, new, 2, 4)
        assert 0 <= cost(edit, new) - cost(q, new) <= increase + reverse
    return cases, changed


def positions():
    """Translations of a target tile and nonempty sets of possible crossings."""
    grid = tuple(product(range(-1, 2), repeat=2))
    tile = tuple(product(range(3), range(2)))
    shifts = tuple(product(range(-3, 6), repeat=2))
    count = 0
    for bits in product((0, 1), repeat=len(grid)):
        cand = [p for p, bit in zip(grid, bits) if bit]
        shifted = sum(any((u + i, v + j) in tile for i, j in cand) for u, v in shifts)
        assert shifted == len({(a - i, b - j) for a, b in tile for i, j in cand})
        count += 1
    return count


if __name__ == "__main__":
    print("minimum configurations and near comparisons", competitors())
    print("meeting pairs and changes of crossing", splices())
    print("translation identities", positions())

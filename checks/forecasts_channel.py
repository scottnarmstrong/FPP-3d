"""Exact finite tests for the predictions used in Forecasts.

Run with Python 3.10+ without -O. This checks an auxiliary directed ladder
only. The geometric and asymptotic arguments in the paper require proof.
"""

from fractions import Fraction as F
from functools import lru_cache
from itertools import product


# There is one random toll per level, on alternating sides of the ladder.
# Switching sides costs one. The initial and final points are on side zero.
@lru_cache(None)
def paths(bits):
    row = ((0, (0,)), (100, (1,)))
    rows = [row]
    for j, b in enumerate(bits):
        row = tuple(
            min((q + (s != t) + 1 + 3 * b * (t == j % 2), route + (t,))
                for s, (q, route) in enumerate(row))
            for t in (0, 1)
        )
        rows.append(row)
    return rows


def labels(bits):
    rows = paths(bits)
    sides = rows[-1][0][1]
    return tuple((s, row[s][0]) for s, row in zip(sides, rows))


def V(g):
    return F(2) ** (-max(g, -3)) + F(1, 1000)


def states(size, p):
    # A minus (0), hidden plus (1), or revealed plus (2).
    weights = (F(1, 2), p / 2, (1 - p) / 2)
    for mask in product(range(3), repeat=size):
        mass = F(1)
        for t in mask:
            mass *= weights[t]
        if mass:
            yield mask, mass


def data(mask, cut):
    return tuple(int(t > 0) if j >= cut or t == 2 else -1
                 for j, t in enumerate(mask))


def fresh(values, theta):
    holes = [i for i, t in enumerate(values) if t == -1]
    for choices in product((0, 1), repeat=len(holes)):
        bits = list(values)
        for i, b in zip(holes, choices):
            bits[i] = b
        yield tuple(bits), theta**sum(choices) * (1-theta)**choices.count(0)


@lru_cache(None)
def Z(obs, label, theta):
    # Use the exponential of the negative prediction, with base two.
    s, price = label
    return sum(w * V(paths(bits)[-1][s][0] - price)
               for bits, w in fresh(obs, theta))


def check(p):
    theta = p / (1 + p)
    total = strict = wrong_side = 0
    mass = F(0)
    actual_ratio = F(0)
    reference_ratio = F(0)
    conditional_check = {}
    for mask, w in states(6, p):
        bits = tuple(int(t > 0) for t in mask)
        lab = labels(bits)
        total += 1
        mass += w
        # The same remote information is used at the two observations.
        for cut in (1, 2, 3):
            values = data(mask, cut)
            old = Z(values[:4], lab[4], theta)
            later = Z(values[:5], lab[5], theta)
            assert later >= old
            strict += later > old
        # This is deliberately wrong. Refreshing a bit inside the
        # retained prefix can invalidate its prediction.
        if mask[2] == 1:
            altered = list(data(mask, 2)[:4])
            altered[2] = 0
            wrong_side += Z(tuple(altered), lab[4], theta) != Z(data(mask, 2)[:4], lab[4], theta)
        # At time 5, expose the strip with array indices 2 and 3.
        # The left observation cut moves from 4 to 2.
        obs = data(mask, 4)[:5]
        z0 = Z(obs, lab[5], theta)
        z1 = Z(data(mask, 2)[:5], lab[5], theta)
        actual_ratio += w * z1 / z0
        key = (obs, lab[5])
        if key not in conditional_check:
            value = F(0)
            for strip, pstrip in fresh(obs[2:4], theta):
                newer = obs[:2] + strip + obs[4:]
                value += pstrip * Z(newer, lab[5], theta) / z0
            assert value == 1
            conditional_check[key] = value
        reference_ratio += w * conditional_check[key]
    assert mass == reference_ratio == 1
    assert actual_ratio != 1 and strict and wrong_side
    print(f"p={p}  states={total}  conditional towers={len(conditional_check)}"
          f"  strict comparisons={strict}  earlier prediction changes={wrong_side}")
    print(f"reference mean ratio={reference_ratio}  actual={float(actual_ratio):.8f}")


if __name__ == "__main__":
    for prob in (F(1, 4), F(1, 2), F(3, 4)):
        check(prob)

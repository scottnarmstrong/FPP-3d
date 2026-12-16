"""Finite checks for the translations and switches in Positions and costs.

These are checks of exact combinatorial identities. They cannot verify
regularity, limiting arguments or positive probability in a random field.
"""

from collections import Counter
from itertools import product


def minimizers(slices, start, end, size):
    records = []
    best = None
    for interior in product(range(size), repeat=len(slices) - 1):
        nodes = (start,) + interior + (end,)
        costs = tuple(step[nodes[i]][nodes[i+1]] for i, step in enumerate(slices))
        price = sum(costs)
        if best is None or price < best:
            records.clear()
            best = price
        if price == best:
            records.append((interior, costs))
    return set(records)


# Translate observation positions and costs in the full minimizing set,
# including all ties. The endpoints stay fixed.
size = 3
face = range(size)
slices = [
    [[(i*j + 2*i - j + a*(i-j)) % 4 for j in face] for i in face]
    for a in range(3)
]
tested = tied = 0
for a, b in product(face, repeat=2):
    base = minimizers(slices, a, b, size)
    tied += int(len(base) > 1)
    for shift in product(face, repeat=2):
        jumps = (0,) + shift + (0,)
        for cost in product((-1, 0, 1), repeat=3):
            moved = [
                [[step[(i-jumps[k]) % size][(j-jumps[k+1]) % size] + cost[k]
                  for j in face] for i in face]
                for k, step in enumerate(slices)
            ]
            expected = {
                (tuple((u+v) % size for u, v in zip(points, shift)),
                 tuple(u+v for u, v in zip(values, cost)))
                for points, values in base
            }
            assert minimizers(moved, a, b, size) == expected
            if sum(cost) == 0:
                assert sum(next(iter(base))[1]) == sum(next(iter(expected))[1])
            tested += 1
assert tied > 0

# A fixed time switch preserves the whole law. Each step uses one
# common edge and one of the two independent inner edges.
steps = 4
laws = [Counter() for _ in range(steps+1)]
for bits in product(range(2), repeat=3*steps):
    for cut in range(steps+1):
        selected = tuple((bits[3*i], bits[3*i+1+(i >= cut)]) for i in range(steps))
        laws[cut][selected] += 1
assert all(law == laws[0] for law in laws)
assert all(count == 2**steps for count in laws[0].values())

# No monotonicity of the switching cost is needed. Use the last low
# crossing before the first high one, on a discretized walk.
walks = 0
for signs in product((-1, 1), repeat=14):
    walk = [-1]
    for sign in signs:
        walk.append(walk[-1]+sign)
    if walk[-1] <= 4:
        continue
    end = walk.index(4)
    start = max(i for i, v in enumerate(walk[:end]) if v == 0)
    assert all(0 < x < 4 for x in walk[start+1:end])
    assert set(walk[start:end+1]) == set(range(5))
    walks += 1
assert walks > 0
print("translations", tested, "endpoint pairs with ties", tied)
print("coupled samples", 2**(3*steps), "switch locations", len(laws))
print("first and last level tests", walks)

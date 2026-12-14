"""A finite check of the exchange in Lemma 4.2 of Switches.

Each layer is a matrix of integer costs. Inside each slot the upper
and lower matrices can be unordered. The short reference trip uses
fixed endpoints that the long trip need not visit. For every subset
of switches compare entry, exit and total cost. Also try this without
the two meeting hypotheses, so a failed exchange can be detected.
These examples do not test any claim about continuous random fields.
"""

from itertools import product
from random import Random


states = range(4)
slots = range(4)
slot_length = 5
rng = Random(15483)


def trip(layers, start, end):
    prev = {start: (0, (start,))}
    for layer in layers:
        prev = {y: min((cost + layer[x][y], path + (y,))
                       for x, (cost, path) in prev.items())
                for y in states}
    return prev[end]


def make_slot(reward):
    top = [[[rng.randrange(100_000) for _ in states] for _ in states]
           for _ in range(slot_length)]
    # The guard vertices are at local times 1 and 4.
    for layer in (top[0], top[3]):
        for row in layer:
            row[0] -= reward
    bottom = [[row[:] for row in matrix] for matrix in top]
    # At local time 2, only an arc from vertex 0 can feel a change.
    bottom[2][0][0] -= 300_000
    for v in (1, 2, 3):
        bottom[2][0][v] += rng.randrange(200_000)
    return (top, bottom)


def check(reward):
    pairs = [make_slot(reward) for _ in slots]
    starts = [rng.choice(states) for _ in slots]
    ends = [rng.choice(states) for _ in slots]
    refs = [[trip(layer, a, b) for layer in pair]
            for a, b, pair in zip(starts, ends, pairs)]
    delta = [u[0] - l[0] for u, l in refs]

    def full(mask):
        layers = [step for i in slots for step in pairs[i][mask[i]]]
        return trip(layers, 1, 3)

    old_cost, old = full([0] * len(slots))
    tested = missed = rejected = counter = 0
    for mask in product((0, 1), repeat=len(slots)):
        new_cost, new = full(mask)
        active = [i for i in slots if mask[i]]
        valid = True
        protected = set()
        for i in active:
            j = i * slot_length
            upper, lower = refs[i][0][1], refs[i][1][1]
            valid &= delta[i] > 0
            valid &= all(old[j+t] == lower[t] for t in (1, 4))
            if new[j+2] == 0:
                valid &= all(new[j+t] == upper[t] for t in (1, 4))
            protected.update([j+2, j+3])
        exact = old_cost - new_cost == sum(delta[i] for i in active)
        if valid:
            tested += 1
            assert exact
            assert all(old[t] == new[t] for t in range(len(old)) if t not in protected)
            assert all(new[i * slot_length + 2] == 0 for i in active)
            missed += any(old[i * slot_length + 2] != 0 for i in active)
        else:
            rejected += 1
            counter += not exact
    return tested, missed, rejected, counter


if __name__ == "__main__":
    counts = [check(reward) for reward in (0, 30_000, 210_000) for _ in range(160)]
    verified, old_missed, excluded, failures = map(sum, zip(*counts))
    assert verified + excluded == 480 * 16
    assert old_missed > 100 and failures > 100
    print(verified, "valid exchanges,", old_missed, "with an old miss,",
          failures, "failed cost identities among", excluded, "excluded cases.")

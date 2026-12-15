"""Finite checks for the strip choices and the dyadic energy in Facets."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product


def strips():
    # Two positions per strip, two possible exits at each position.
    # An exit determines the position in the next strip.
    states = list(product(range(2), repeat=4))
    conditional = defaultdict(Counter)
    conditioned_on_bridge = defaultdict(Counter)
    fixed_cost = Counter()
    chosen_cost = Counter()
    pairs = Counter()
    for data in product(states, repeat=3):
        x = 0
        for j, state in enumerate(data):
            try0, try1 = state[2*x:2*x+2]
            conditional[data[:j]][try0, try1] += 1
            take = int(try1 < try0)
            if j < 2:
                # The connector sees weights in both adjacent strips,
                # including one used in the decision.
                costs = [2 - state[2*x+i] - data[j+1][2*(x ^ i)] for i in range(2)]
                cost = costs[take]
                fixed_cost[costs[0]] += 1
                chosen_cost[cost] += 1
                assert cost <= sum(costs)
                next_pair = data[j+1][2*(x ^ take):2*(x ^ take)+2]
                conditioned_on_bridge[cost][next_pair] += 1
                pairs[cost, next_pair] += 1
            x ^= take
    assert all(len(c) == 4 and len(set(c.values())) == 1 for c in conditional.values())
    assert sum(chosen_cost.values()) == 2*len(states)**3
    assert sum(pairs.values()) == sum(chosen_cost.values())
    assert sum(i*f for i, f in fixed_cost.items()) == 8192
    assert sum(i*f for i, f in chosen_cost.items()) == 10240
    assert conditioned_on_bridge[2][1, 0] == 0
    assert conditioned_on_bridge[2][0, 0] > 0
    print(len(states)**3, "environments,", len(conditional),
          "prefixes, mean connector cost 1 at fixed exit and 5/4 at selected exit")


def energy():
    total = 0
    for increments in product((-1, 0, 1), repeat=8):
        v = list(map(Fraction, increments))
        squares = sum(x*x for x in v)/len(v)
        errors = 0
        while len(v) > 1:
            parents = [(a+b)/2 for a, b in zip(v[::2], v[1::2])]
            errors += sum((x-parents[i//2])**2 for i, x in enumerate(v))/len(v)
            v = parents
        assert squares == errors + v[0]**2
        total += 1
    print(total, "dyadic slope arrays")


if __name__ == "__main__":
    strips()
    energy()

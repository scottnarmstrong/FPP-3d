"""Exact finite illustrations for Arbors.

Check interlaced digits, vertical differences of a minimum of route costs,
and the two-meeting identity. No verification of asymptotic estimates.
"""
from collections import Counter
from itertools import product
from math import comb, prod


def digits(k):
    first = [sum(b*4**j for j, b in enumerate(word))
             for word in product((0, 1), repeat=k)]
    assert len(set(first)) == 2**k
    assert {x+2*y for x in first for y in first} == set(range(4**k))
    return 4**k


def diagonal(k):
    # Integer masses need not be normalized in the product identity.
    law = Counter({(0, 1): 3, (1, 2): 5, (2, 0): 2})
    signed = Counter(law)
    for (x, y), mass in law.items():
        signed[x+1, y+1] -= mass

    def minimum(steps):
        return min(sum(u[0] for u in steps), 1+sum(u[1] for u in steps))

    direct, expanded = Counter(), Counter()
    for steps in product(law, repeat=k):
        mass = prod(law[u] for u in steps)
        for i in range(k+1):
            direct[minimum(steps)+i] += mass*(-1)**i*comb(k, i)
    for steps in product(signed, repeat=k):
        expanded[minimum(steps)] += prod(signed[u] for u in steps)
    assert direct == expanded
    assert sum(map(abs, direct.values())) <= sum(map(abs, signed.values()))**k
    return sum(map(abs, direct.values()))


def bridge():
    # Costs for two parts of the medium with different pair prices on
    # their outside endpoints. When winners meet at the two interfaces,
    # their price difference is exactly the change between the meetings.
    choices = list(product(range(2), repeat=3))  # pair, left site, right site
    cases = 0
    switches = 0
    for data in product(range(2), repeat=12):
        def cost(i, j, l, version):
            return data[2*i+j] + data[2*i+l] + data[4+4*version+2*j+l]

        minima = [min(cost(*choice, v) for choice in choices) for v in (0, 1)]
        for j, l, i, other in product(range(2), repeat=4):
            if (cost(i, j, l, 0) != minima[0] or
                    cost(other, j, l, 1) != minima[1]):
                continue
            assert minima[1]-minima[0] == data[8+2*j+l]-data[4+2*j+l]
            assert cost(i, j, l, 1) == minima[1]
            assert cost(other, j, l, 0) == minima[0]
            cases += 1
            switches += int(i != other)
    assert switches > 0
    return cases, switches


if __name__ == "__main__":
    print("Distinct interlaced digits", digits(9))
    print("Variation of signed masses", [diagonal(k) for k in range(1, 6)])
    print("Two-meeting cases and changes of pair", bridge())

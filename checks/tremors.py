"""Exact finite checks of the noise identities in Tremors.

The example has two direct routes and a connecting edge. All simple
start-to-finish paths are enumerated. These tests do not check the
large-scale estimates in the manuscript.
"""

from fractions import Fraction as Q
from itertools import product


paths = ((0, 1), (2, 3), (0, 4, 3), (2, 4, 1))
states = tuple(product((0, 1), repeat=5))
subsets = tuple(tuple(i for i, x in enumerate(s) if x) for s in states)


def features(x):
    costs = [sum(x[b] for b in path) for path in paths]
    winners = [set(p) for p, c in zip(paths, costs) if c == min(costs)]
    selected = min(winners, key=lambda p: (len(p), [int(i in p) for i in range(5)]))
    return min(costs), selected, set.intersection(*winners)


def xor(x, s):
    return tuple(i ^ (j in s) for j, i in enumerate(x))


def sign(x, s):
    return (-1) ** sum(x[b] for b in s)


def check(values, rho):
    table = {x: features([values[i] for i in x]) for x in states}
    fourier = {s: Q(sum(sign(x, s)*table[x][0] for x in states), len(states))
               for s in subsets}
    direct = derivative = overlap = common = mixed = 0
    prob = {j: (1-rho)**j * (1+rho)**(5-j) / 4**5 for j in range(6)}
    for x, y in product(states, repeat=2):
        p = prob[sum(u != v for u, v in zip(x, y))]
        f, path, mandatory = table[x]
        g, path2, mandatory2 = table[y]
        direct += p*(f-fourier[()])*(g-fourier[()])
        derivative += p*rho*Q(sum((table[xor(x, (b,))][0]-f)
                                   * (table[xor(y, (b,))][0]-g)
                                   * (-1 if x[b] != y[b] else 1)
                                   for b in range(5)), 4)
        overlap += p*len(path & path2)
        common += p*len(mandatory & mandatory2)
        mixed += p*len(mandatory & path2)
    assert mixed*mixed <= common*overlap
    terms = {s: rho**len(s) * fourier[s]**2 for s in subsets if s}
    assert direct == sum(terms.values())
    assert derivative == sum(len(s)*v for s, v in terms.items())
    blocks = ({0, 2}, {1, 3}, {4})
    total = sum(v for s, v in terms.items() for b in blocks if b.intersection(s))
    assert 0 <= direct <= total <= derivative


if __name__ == "__main__":
    for values, k in product(((0, 1), (1, 2), (1, 3), (1, 8)), range(9)):
        check(values, Q(k, 8))
    print("36 exact checks of covariance, co-influence and overlap passed.")

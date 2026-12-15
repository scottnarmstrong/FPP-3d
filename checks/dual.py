"""Finite checks for Tangent sections at fluctuation records.

Check the record selection, ordering of two scale sequences, area exponents
and the increment count used for strips. The probabilistic arguments on the
infinite lattice require separate proofs.
"""

from fractions import Fraction as Q
from itertools import product
from math import comb


def require(condition):
    if not condition:
        raise ArithmeticError("finite check failed")


def records(word, p, q):
    # Left-to-right scan in Section 8, kappa = p/q.
    kept = []
    start = 0
    while start < len(word):
        mass = 0
        for end in range(start, len(word)):
            mass += word[end]
            if q * mass < p * (end + 1 - start):
                start = end + 1
                break
        else:
            require(word[start])
            kept.append(start)
            start += 1
    require(q * (sum(word) - len(kept)) <= p * len(word))
    for i in kept:
        balance = 0
        for item in word[i:]:
            balance += q * item - p
            require(balance >= 0)
    return kept


def check_selection():
    tests = 0
    for length in range(1, 13):
        for word in product((0, 1), repeat=length):
            for p, q in ((1, 5), (1, 3), (2, 5), (5, 6)):
                records(word, p, q)
                tests += 1
    return tests


def check_scales():
    tests = 0
    for p, q in ((1, 16), (1, 8), (1, 4), (1, 2)):
        for beta in (Q(1, 2), Q(3, 4), Q(15, 16)):
            theta = (1 - beta) / 3
            lam = (1 + beta / (1 - theta)) / 2
            require(beta < lam * (1 - theta) < 1)
            kappa = Q(p, q)
            slope = kappa * theta / 2
            # At the smallest possible number of records in each prefix,
            # the a-th record after the first one is at most floor(a/kappa).
            for parent in range(3000, 45000, 103):
                child = int(lam * parent)
                a, b = int(slope * child), int(slope * parent)
                require(a > 0 and int(a / kappa) <= theta * child)
                require(b - a >= slope * (1 - lam) * parent - 1)
                require((1 - theta) * child > beta * parent - 1)
                tests += 1
    return tests


def check_lists():
    # Number of signed increments in m coordinates with l1 mass <= n.
    tests = 0
    for m in range(1, 12):
        for n in range(1, 24):
            exact = sum((2 ** i) * comb(m, i) * comb(n, i)
                        for i in range(min(m, n) + 1))
            require(exact <= (2 ** m) * comb(m + n, n) <= 2 ** (2 * m + n))
            tests += 1
    return tests


def check_powers():
    rows = [(1, 19), (Q(3, 2), Q(191, 6)), (Q(19, 10), Q(89, 2)),
            (Q(17, 8), Q(5023, 96)), (Q(14, 5), Q(799, 10))]
    for delta, idx, old in [(0, 4, Q(2, 91)), (Q(1, 2), 2, Q(7, 235)),
                            (1, 0, Q(1, 22))]:
        def value(pair, saving):
            b, length = pair
            return Q(b - 1 + delta) / (length + 2 + delta - saving)
        require(value(rows[idx], 0) == old)
        new = [value(pair, Q(1, 40000)) for pair in rows]
        require(new[idx] == max(new) and new[idx] > old)
        print(f"Area exponent {delta} gives {new[idx]} > {old}")


if __name__ == "__main__":
    print(f"{check_selection()} record selections")
    print(f"{check_scales()} pairs of descent levels")
    print(f"{check_lists()} signed increment counts")
    check_powers()

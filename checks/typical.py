"""Finite checks for Fluctuations for almost every direction and normal.

The calculations test inequalities used in the proof. They do not prove
the compactness, lattice estimates, or conclusions for an infinite model.
"""

from fractions import Fraction as Q
from itertools import product

from dual import records, require


def double_scan():
    tests = 0
    for length in range(1, 10):
        for points in product(range(3), repeat=length):
            # Zero is ordinary, one an available record and two a bad record.
            word = [int(x != 0) for x in points]
            first = records(word, 1, 4)
            marked = [int(i in first and points[i] == 1) for i in range(length)]
            second = records(marked, 1, 4)
            require(sum(word) - len(second) <= points.count(2) + Q(length, 2))
            tests += 1
    return tests


def residue_test():
    tests = 0
    for n in range(1, 14):
        for digits in product((0, 1), repeat=n):
            mass = sum(digits)
            for k in range(1, 6):
                classes = [digits[i::k] for i in range(k)]
                require(k * max(map(sum, classes)) >= mass)
                require(k * max(map(len, classes)) <= k + n)
                tests += 1
    return tests


def cost_test():
    # Scaling the projection units cancels the number of smaller cells.
    tests = 0
    for m in range(1, 9):
        for d in (Q(1, 16), Q(1, 101), Q(1, 4096)):
            for gap in (1, 7, 201):
                for xi in (Q(1, 2), Q(1, 10), Q(1, 64)):
                    factor = Q(1, 4) ** int(1 / xi)
                    require(d ** m * (factor / d ** m) * d ** m == factor * d ** m)
                    # In 1/xi blocks of length gap, the count contributes
                    # 2^(1/xi) and at least one selected height costs factor.
                    require(2 ** int(1 / xi) * factor < 1)
                    require(Q(1, 2 * gap) < Q(1, gap))
                    tests += 1
    return tests


def exponents():
    exact = Q(40000, 879999)
    gap = exact - Q(1, 22)
    require(gap > 0)
    for lam in (Q(0), Q(1, 10), Q(1, 10000), Q(1, 10**8)):
        p = (2 - lam) / (1 - lam)
        delta = Q(2, 1) / p
        upper = (p - 1) / (2 * p - 1)
        require(upper == Q(1, 1) / (3 - lam))
        eta = lam / 10
        rho = eta / 16
        lower = delta * (1 - eta - rho) / (21 - Q(1, 40000) + delta)
        if lam == 0:
            require(lower == exact)
        if lam == Q(1, 10**8):
            require(lower - eta > Q(1, 22))
        print(f"lambda = {lam}, lower {float(lower):.11f}, upper {float(upper):.11f}")


if __name__ == "__main__":
    print(f"{double_scan()} double record scans")
    print(f"{residue_test()} selections in residue classes")
    print(f"{cost_test()} covering cost computations")
    exponents()

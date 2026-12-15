"""Verify the finite inequalities for Counting changes at several prices.

Python 3 without dependencies. The price tables are numerical witnesses.
No optimization code or floating point operations are used to verify them.
The proof that the inequalities suffice is in the manuscript.
"""
from fractions import Fraction as F
from math import isqrt
from pathlib import Path


TABLES = Path(__file__).with_name("prices")
SCALE = 10**28
GAP = F(1, 10000)


def require(ok):
    if not ok:
        raise ValueError("Certificate inequality failed")


def floor_root(n, k):
    """Integer floor of n ** (1/k)."""
    if k == 1 or n <= 1:
        return n
    if k == 2:
        return isqrt(n)
    a = 1 << ((n.bit_length() + k - 1) // k)
    while True:
        t = ((k - 1) * a + n // a**(k - 1)) // k
        if t >= a:
            return a
        a = t


def lower(x, p):
    """Round x ** p down to an integer multiple of 1/SCALE."""
    require(x >= 0 and p > 0)
    z = F(x) ** p.numerator * SCALE**p.denominator
    n = z.numerator // z.denominator
    a = floor_root(n, p.denominator)
    require(a**p.denominator <= n < (a + 1)**p.denominator)
    return F(a, SCALE)


def upper(x, p):
    return lower(x, p) + F(1, SCALE)


def weighted_cost(price, rho, a, end, q, d):
    """Upper bound on the weighted sum of the left costs.

    The largest slope is at index a. Traverse prices in decreasing order
    so slopes increase. The exact x values are square roots of x2.
    """
    top = q * price[d] - price[a]
    require(top > 0 and a <= end)
    x2 = [(q * price[d] - price[j]) / top
          for j in range(end, a - 1, -1)]
    require(0 < x2[0] and x2[-1] == 1)
    require(all(x < y for x, y in zip(x2, x2[1:])))
    lo = [F(0)] + [lower(x, F(1, 2)) for x in x2]
    hi = [F(0)] + [upper(x, F(1, 2)) for x in x2]
    bound = 0
    for j, v in enumerate(x2, 1):
        # omega = x_j^2 (1/(x_j+x_{j-1}) - 1/(x_j+x_{j+1}))
        require(lo[j] > 0)
        first = 1 / (lo[j] + lo[j - 1])
        second = 1 / (hi[j] + hi[j + 1]) if j < len(x2) else 0
        bound += upper(v * (first - second) * rho[end + 1 - j], F(1))
    return bound, 4 * top / q**2


def verify(name, b, exponent, den, start, size):
    rows = [line.split() for line in (TABLES / (name + ".txt")).read_text().splitlines()]
    require(len(rows) == size)
    power = F(2) / (b + 2)
    ell = exponent / (b + 2)
    price = [F(den + 1, den) ** (start + i) for i in range(size)]
    weight = [F(row[0]) for row in rows]
    require(all(x > 0 for x in weight))
    rho = [upper(w, 1 / power) for w in weight]
    minimum = F(1)
    split = 0
    for i, row in enumerate(rows):
        if len(row) == 3:
            # Divide the number of changes, using the same dyadic bound
            # for the two smaller numbers.
            a, d = map(int, row[1:])
            require(0 <= a < size and 0 <= d < size)
            require(price[a] * price[d] <= price[i])
            cost = (weight[a] + weight[d]) / lower(2, ell)
            split += 1
        else:
            require(len(row) == 6)
            a, j, d, k, end = map(int, row[1:])
            require(0 <= a <= end < size and 0 <= j < size and 0 <= d < size)
            if k:
                require(j == i == d and k > 0)
                q = (1 + F(k, 12)) * price[a] / price[i]
            else:
                require(j < i < d)
                q = (price[i] - price[j]) / (price[d] - price[i])
            require(q > 0 and price[j] + q * price[d] <= (1 + q) * price[i])
            left, top = weighted_cost(price, rho, a, end, q, d)
            cost = (upper(left, power) + upper(q, power) * weight[d]
                    + upper(1 / top, power / 2) * weight[j]) / lower(1 + q, power)
            if i == 0:
                # The same row starts the proof for one change at any
                # price above the minimum by a uniform rescaling.
                require(j == d == i and a > 0)
        if i == 0:
            require(len(row) == 6)
        gap = 1 - cost / weight[i]
        require(gap >= GAP)
        minimum = min(gap, minimum)
    print(name, size, "prices,", split, "splits, minimum relative slack at least",
          minimum * 10**7 // 1, "parts in ten million")
    return size


if __name__ == "__main__":
    total = verify("one", F(1), F(39, 2), 18, 74, 249)
    total += verify("threehalves", F(3, 2), F(33), 9, 47, 153)
    total += verify("three", F(3), F(92), 9, 85, 229)
    print(total, "price inequalities passed.")

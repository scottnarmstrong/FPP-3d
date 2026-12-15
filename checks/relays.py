"""Verify the recursions for A second use of the last interval.

All input decimals are exact rationals. Root bounds use integer arithmetic
from prices.py. No floating-point operations or optimization are needed.
"""
from bisect import bisect_right
from fractions import Fraction as F
from pathlib import Path

from prices import lower, upper, require

TABLES = Path(__file__).with_name("relays")
GAP = F(1, 100000)


def verify(name, b, exponent, den, start, size, pieces):
    path = TABLES / (name + ".txt")
    rows = [line.split() for line in path.read_text().splitlines()]
    require(len(rows) == size)
    r = F(2) / (b + 2)
    reduction = upper(F(1, 2), exponent / 2)
    price = [F(den + 1, den) ** (start + i) for i in range(size)]
    weight = [F(row[0]) for row in rows]
    require(all(x > 0 for x in weight))
    rho = [upper(w, 1 / r) for w in weight]

    def value(x):
        """Upper bound for the piecewise linear interpolation in price."""
        require(x >= price[0])
        k = bisect_right(price, x) - 1
        if k == size - 1:
            return rho[k]
        v = (x - price[k]) / (price[k + 1] - price[k])
        require(0 <= v < 1)
        return upper((1 - v) * rho[k] + v * rho[k + 1], F(1))

    slopes = []
    for t in range(1, pieces + 1):
        x = F(t, pieces)
        w = x**2 * (F(pieces, 2*t - 1)
                    - (F(pieces, 2*t + 1) if t < pieces else 0))
        require(w > 0)
        slopes.append((x**2, w))
    require(sum(w for _, w in slopes) == 1)
    count = [0, 0, 0]
    minimum = F(1)
    for i, row in enumerate(rows):
        mode = int(row[1])
        require(mode in (0, 1, 2))
        count[mode] += 1
        if i == 0:
            require(mode == 1)
        if mode == 0:
            require(len(row) == 4)
            a, c = map(int, row[2:])
            require(0 <= a < size and 0 <= c < size)
            require(price[a] * price[c] <= price[i])
            cost = (weight[a] + weight[c]) / lower(2, exponent / (b + 2))
        else:
            require(len(row) == 6)
            a, j = map(int, row[2:4])
            q, delta = map(F, row[4:])
            require(0 <= a < size and 0 <= j < size)
            require(q > 0 and 0 < delta < 1)
            if mode == 1:
                require(a == 0)
                theta, earlier, later = F(1), F(1), F(0)
            else:
                theta, earlier, later = price[a], reduction, reduction
            gamma = price[j]
            beta = price[i] + (price[i] - theta * gamma) / q
            require(beta >= price[0])
            require(theta * gamma + q * beta == (1 + q) * price[i])
            top = 4 * beta * delta / (q * theta)
            left = F(0)
            for x2, omega in slopes:
                alpha = q * beta * (1 - delta * x2) / theta
                require(4 * (q * beta / theta - alpha) == q**2 * top * x2)
                if i == 0:
                    require(j == 0 and beta == price[0] and alpha > price[0])
                left += omega * value(alpha)
            middle = earlier * rho[j] * upper(1 / top, F(1, 2))
            right = later * rho[a] + q * value(beta)
            cost = (upper(earlier * left, r) + upper(middle, r)
                    + upper(right, r)) / lower(1 + q, r)
        gap = 1 - cost / weight[i]
        if gap < GAP:
            raise ValueError(f"{name}, row {i} has insufficient slack.")
        minimum = min(gap, minimum)
    print(name, size, "prices, row counts", *count,
          "minimum relative slack at least", minimum * 10**7 // 1,
          "parts in ten million")
    return size


if __name__ == "__main__":
    total = verify("one", F(1), F(19), 12, 50, 185, 8)
    total += verify("threehalves", F(3, 2), F(191, 6), 15, 81, 291, 12)
    total += verify("nineteentenths", F(19, 10), F(89, 2), 10, 68, 216, 8)
    total += verify("seventeeneighths", F(17, 8), F(5023, 96), 10, 68, 216, 16)
    total += verify("fourteenfifths", F(14, 5), F(799, 10), 9, 81, 214, 12)
    print(total, "price inequalities passed.")

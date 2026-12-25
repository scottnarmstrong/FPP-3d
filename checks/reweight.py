"""Reproduce the original 185 weights for the 50/1099 comparison.

Run with Python 3 and the standard library. The iteration is a search method.
The final checks use the resulting inequalities directly. The original Lean proof
checked these integers in the kernel. See tariff.py for the current table.
"""
from fractions import Fraction
from math import isqrt
from pathlib import Path
import re


HERE = Path(__file__).resolve().parent
DATA = HERE / "relays/tariff185.lean.txt"
G = 10**9
S = 1390800
WEIGHTS = (15015, 12012, 11583, 11440, 11375, 11340, 11319, 96096)


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def arrays(src):
    """Read the plain integer lists and the three-interval recipes."""
    def read(name):
        seq = src.split("private def " + name, 1)[1].split("[", 1)[1].split("]", 1)[0]
        return [int(x) for x in seq.split(",")]

    prices = read("tariffPrices")
    costs = read("tariffCosts")
    rows = []
    for half, row in re.findall(r"\.inr ⟨(true|false), ([^⟩]+)⟩", src):
        fields = [int(x) for x in row.replace("![", "").replace("]", "").split(",")]
        require(len(fields) == 17, "Expected eight addresses on the left")
        rows.append((half == "true", *fields))
    require(len(prices) == len(costs) == 185 and len(rows) == 184, "Bad table size")
    require(re.findall(r"\.inl (\d+)", src) == ["67"], "Bad division row")
    return prices, costs, rows


def blend(values, address):
    i, r = divmod(address, G)
    return (G - r) * values[i] + r * values[min(i + 1, len(values) - 1)]


def price_checks(prices, rows):
    require(min(prices) >= 50 * G and sum(WEIGHTS) == 180180, "Grid")
    for i, (half, u, g, q, b, t, a, j, r, *addresses) in enumerate(rows):
        theta = prices[u] if half else G
        require(min(q, b, t, a, j, r) > 0 and a + j + r == G, i)
        require(20 * max(a, j, r) <= 19 * G, i)
        require(blend(prices, addresses[-1]) <= G * b, i)
        for k, v in enumerate(addresses[:-1], 1):
            require(theta * (256 * G**2 * blend(prices, v) + (q*t*k)**2) <=
                    256 * G**3 * q * b, (i, k))
        require(theta * prices[g] + q * b <= (G + q) * prices[i], i)
    require(prices[67]**2 <= G * prices[184], 184)


def costs_at(weights, rows):
    """Yield the exact squared costs as pairs of numerator and denominator."""
    for half, u, g, q, _, t, a, j, r, *addresses in rows:
        s = S if half else G
        late = S if half else 0
        total = sum(w * blend(weights, v) for w, v in zip(WEIGHTS, addresses[:-1]))
        left = s * total // (180180 * a * G) + 1
        middle = s * G * weights[g] // (j * t) + 1
        right = (late * G * weights[u] + q * blend(weights, addresses[-1])) // (r * G) + 1
        yield G**2 * (left**2 + middle**2 + right**2), (G + q)**2
    yield 8 * (S * weights[67])**2, G**2


def reproduce(source, table):
    prices, stored, rows = arrays(source)
    price_checks(prices, rows)
    # Start with floor(10^9 times the three-halves power of each old weight).
    seeds = [Fraction(line.split()[0]) for line in table.splitlines()]
    require(len(seeds) == 185 and min(seeds) > 0, "Original table")
    w = [isqrt(int(G**2 * x**3)) for x in seeds]
    for _ in range(44):
        w = [isqrt(x // y) + 1 for x, y in costs_at(w, rows)]
    require(w == stored and min(w) > 0, "Stored weights differ from the iteration")
    for i, ((x, y), z) in enumerate(zip(costs_at(w, rows), w)):
        require(x <= y * z**2, f"Coefficient inequality at row {i}")
    require(G**100 < 2**949 * S**100, "Insufficient saving in the exponent")
    print("All 185 weights reproduced and all 185 rows checked by integer arithmetic.")
    print("The 100th power of the doubling factor is less than 2^949.")


if __name__ == "__main__":
    reproduce(DATA.read_text(), (HERE / "relays/one.txt").read_text())

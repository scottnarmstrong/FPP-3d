"""Verify the integer table for 25/549 with Python's standard library.

The numbers are read directly from the Lean source. The Lean proof checks
the extracted digits and every indexed choice independently in the kernel.
"""

from math import isqrt
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
TARIFF = ROOT / "lean/FPP3/Tariff"
G, S, N = 10**9, 1400500, 488
WEIGHTS = (15015, 12012, 11583, 11440, 11375, 11340, 11319, 96096)


def require(ok, message):
    if not ok:
        raise ValueError(message)


def table(src):
    def digits(name):
        seq = src.split("private def " + name, 1)[1].split("[", 1)[1].split("]", 1)[0]
        values = [int(x) for x in seq.split(",")]
        require(len(values) == N and all(0 < x < 10**18 for x in values), name)
        return values

    prices = digits("tariffPrices")
    costs = digits("tariffCosts")
    rows = []
    for part in range(5):
        seq = src.split(f"private noncomputable def tariffRows{part} ", 1)[1]
        seq = seq.split(":=\n  [", 1)[1].split("]\n\n", 1)[0]
        block = seq.split(",\n   .")
        require(len(rows) == 100 * part and len(block) == min(N - len(rows), 100),
                f"Bad row count in block {part}")
        for raw in block:
            item = raw.removeprefix(".")
            if item.startswith("inl "):
                rows.append(int(item[4:]))
                continue
            match = re.fullmatch(r"inr ⟨(true|false), ([^⟩]+)⟩", item)
            require(match, f"Bad row at {len(rows)}")
            fields = match[2].replace("![", "").replace("]", "").split(",")
            require(len(fields) == 17, f"Wrong column count at {len(rows)}")
            rows.append((match[1] == "true", *map(int, fields)))

    require(len(rows) == N, "Bad table length")
    return prices, costs, rows


def blend(values, address):
    i, r = divmod(address, G)
    return (G - r) * values[i] + r * values[min(i + 1, N - 1)]


def verify(prices, costs, rows):
    """Check all inequalities, then report a lower bound for relative slack."""
    require(min(prices) >= 50 * G and sum(WEIGHTS) == 180180, "Grid")
    slack = 10**9
    for i, row in enumerate(rows):
        if isinstance(row, int):
            require(0 <= row < N and prices[row]**2 <= G * prices[i], (i, "division"))
            demand = 8 * (S * costs[row])**2
            bound = (G * costs[i])**2
        else:
            half, u, g, q, b, t, a, j, r, *addresses = row
            require(0 <= u < N and 0 <= g < N, (i, "indices"))
            require(all(0 <= v < G * N for v in addresses), (i, "addresses"))
            require(min(q, b, t, a, j, r) > 0 and a + j + r == G, (i, "lengths"))
            require(20 * max(a, j, r) <= 19 * G, (i, "length cap"))
            theta = prices[u] if half else G
            require(blend(prices, addresses[-1]) <= G * b, (i, "right price"))
            for k, v in enumerate(addresses[:-1], 1):
                require(theta * (256 * G**2 * blend(prices, v) + (q*t*k)**2) <=
                        256 * G**3 * q * b, (i, "left price", k))
            require(theta * prices[g] + q * b <= (G + q) * prices[i], (i, "price"))

            early, late = (S, S) if half else (G, 0)
            total = sum(w * blend(costs, v) for w, v in zip(WEIGHTS, addresses[:-1]))
            left = early * total // (180180 * a * G) + 1
            middle = early * G * costs[g] // (j * t) + 1
            right = (late * G * costs[u] + q * blend(costs, addresses[-1])) // (r * G) + 1
            demand = G**2 * (left**2 + middle**2 + right**2)
            bound = ((G + q) * costs[i])**2

        require(demand <= bound, (i, "cost"))
        slack = min(slack, 10**9 - 1 - isqrt(10**18 * demand // bound))

    require(G**50 < 2**474 * S**50, "Insufficient saving in the exponent")
    require(474 + 3 * 25 == 549 and 25 * 1099 > 50 * 549, "Exponent arithmetic")
    print(f"Checked all {N} prices, weights and choices.")
    print(f"Minimum relative cost slack at least {slack} parts per billion.")
    print("K^50 < 2^474 and 25/549 > 50/1099.")


if __name__ == "__main__":
    grid = (TARIFF / "Grid.lean").read_text()
    for name, value in (("Grid", G), ("Shrink", S)):
        require(f"abbrev tariff{name} : ℕ := {value}\n" in grid, name)
    verify(*table((TARIFF / "Data.lean").read_text()))

#!/usr/bin/env python3
"""Exhaust two finite directed models for the prediction argument in Delta.

Each of five layers has three independent fair binary costs on arrival.
At step i the optimal target is a function of all five layers. Averaging
over the future only is essential to the replacement bound. All sums use
integers or exact fractions. This checks finite identities and inequalities,
without testing the continuum passage to the limit.
"""
from fractions import Fraction
from itertools import product


def optimum(layers, amplitudes, start, end):
    """Minimum cost, with ties broken by the lexicographic position list."""
    rows = {start: (0, (start,))}
    for layer in layers:
        new = {}
        for j, b in enumerate(amplitudes):
            price = b * ((layer >> j) & 1)
            new[j] = min((value + (j - k) ** 2 + price, path + (j,))
                         for k, (value, path) in rows.items())
        rows = new
    return rows[end]


def check(amplitudes, start, end, n=5):
    m = 1 << len(amplitudes)
    samples = [optimum(layers, amplitudes, start, end)
               for layers in product(range(m), repeat=n)]
    size = len(samples)
    total = sum(v for v, _ in samples)
    variance = Fraction(sum(v * v for v, _ in samples), size) - Fraction(total, size) ** 2
    increments = Fraction()
    predictions = []
    violations = 0
    comparisons = 0
    for i in range(1, n + 1):
        nf = m ** (n - i)
        np = m ** (i - 1)
        step = Fraction()
        same = 0
        for p in range(np):
            costs, count = [], []
            for s in range(m):
                offset = (p * m + s) * nf
                future = samples[offset:offset + nf]
                costs.append(sum(v for v, _ in future))
                frequencies = [0] * len(amplitudes)
                for _, path in future:
                    frequencies[path[i]] += 1
                count.append(frequencies)
                same += sum(x * x for x in frequencies)
            # Conditional variance multiplied by m^2 nf^2.
            var = m * sum(x * x for x in costs) - sum(costs) ** 2
            step += Fraction(var, m * m * nf * nf * np)
            coordinate = 0
            for j, b in enumerate(amplitudes):
                bit = 1 << j
                all_visits = sum(row[j] for row in count)
                cov = 0
                forced = 0
                for s in range(m):
                    if s & bit:
                        continue
                    d = costs[s | bit] - costs[s]
                    # Raising the old price only matters on a visit.
                    assert 0 <= d <= b * count[s][j]
                    # Lowering it saves at least b on each visit in the dear layer.
                    assert d >= b * count[s | bit][j]
                    violations += int(m * d > b * all_visits)
                    comparisons += 1
                    coordinate += d * d
                    cov += d
                    forced += b * count[s | bit][j]
                # Test the cheap layer, after fixing only earlier layers.
                assert cov >= forced
            assert 0 <= 2 * var <= m * coordinate
        increments += step
        predictions.append(Fraction(same, np * m * nf * nf))
    assert increments == variance > 0
    assert predictions[-1] == 1
    assert all(Fraction(1, 3) <= x <= 1 for x in predictions)
    assert violations > 0
    return size, comparisons, violations, variance, predictions


if __name__ == "__main__":
    for parameters in [((5, 5, 5), 1, 1), ((3, 5, 7), 2, 0)]:
        size, checks, bad, var, collisions = check(*parameters)
        print(f"{size} environments, {checks} conditional comparisons, variance {var}")
        print("Shared-prefix collision probabilities", " ".join(map(str, collisions)))
        print(f"Conditioning one layer too early fails {bad} replacement bounds.")

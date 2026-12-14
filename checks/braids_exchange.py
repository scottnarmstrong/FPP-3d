"""Exact finite checks for the probability calculation in Braids, Section 11.

Finite example only. There are three bands. Each has a shared exterior
bit and two conditionally independent private symbols. Symbols 0 and 1
give two assignments of an arrival profile. Symbol 2 fails a bound on
an earlier shell if it lies in that shell. All quantities below use
integer counts or exact fractions. No passage-time estimates are assumed.
"""

from collections import Counter
from fractions import Fraction
from itertools import product

BANDS = 3
SYMBOLS = range(3)
PAIRS = tuple(product(SYMBOLS, repeat=2))
# Numerators over 4 for each private symbol conditional on the exterior.
LAW = ((1, 2, 1), (2, 1, 1))
P = Fraction(1, 8)  # mass of each prescribed ordered pair (0,1) or (1,0)
Q = 1 + P / 2


def replace(pairs, j, new_pair):
    return pairs[:j] + (new_pair,) + pairs[j + 1:]


def weight(exterior, pairs):
    result = 1
    for bit, (a, b) in zip(exterior, pairs):
        result *= LAW[bit][a] * LAW[bit][b]
    return result


def mass(exterior, pairs):
    return (1 + sum(exterior)) * (1 + sum(a == 2 for a, _ in pairs))


def signed(exterior, pairs):
    return (-1) ** sum(a == 1 for a, _ in pairs) * mass(exterior, pairs)


def outer(exterior, pairs, j):
    # Reads the previous bands but no later band.
    return j == 0 or exterior[j] == (sum(a for a, _ in pairs[:j]) % 2)


def inner(pairs, j, symmetric=True):
    # The affected part of the earlier test is checked on both assignments.
    return all(max(pair) < 2 if symmetric else pair[0] != 1
               for pair in pairs[j + 1:])


def success(exterior, pairs, j, symmetric=True):
    return (outer(exterior, pairs, j) and inner(pairs, j, symmetric)
            and sorted(pairs[j]) == [0, 1])


def available(exterior, pairs, j, guard=True):
    return (outer(exterior, pairs, j) and inner(pairs, j)
            and pairs[j][0] < 2 and (not guard or pairs[j][1] < 2))


def first(exterior, pairs, symmetric=True):
    return next((j for j in range(BANDS)
                 if success(exterior, pairs, j, symmetric)), BANDS)


def swap_first(exterior, pairs, symmetric=True):
    j = first(exterior, pairs, symmetric)
    return pairs if j == BANDS else replace(pairs, j, pairs[j][::-1])


def before(exterior, pairs, j):
    return tuple((success(exterior, pairs, i), available(exterior, pairs, i))
                 for i in range(j))


def main():
    states = successes = asymmetric_errors = guard_errors = direct_changes = 0
    inputs, outputs = Counter(), Counter()
    cancellation = coverage = 0
    base = moment = Fraction()
    left, right = [Fraction()] * BANDS, [Fraction()] * BANDS
    for exterior in product((0, 1), repeat=BANDS):
        for pairs in product(PAIRS, repeat=BANDS):
            states += 1
            w = weight(exterior, pairs)
            value = mass(exterior, pairs)
            amount = w * value
            base += amount
            j = first(exterior, pairs)
            swapped = swap_first(exterior, pairs)
            inputs[exterior, pairs] += w
            outputs[exterior, swapped] += w
            assert first(exterior, swapped) == j
            assert swap_first(exterior, swapped) == pairs
            if j < BANDS:
                assert signed(exterior, swapped) == -signed(exterior, pairs)
                cancellation += w * signed(exterior, pairs)
                successes += 1
            # Deliberately spoil the symmetry to test sensitivity.
            bad = swap_first(exterior, pairs, False)
            asymmetric_errors += swap_first(exterior, bad, False) != pairs
            count = 0
            for i in range(j):
                a, _ = pairs[i]
                if not available(exterior, pairs, i):
                    if available(exterior, pairs, i, guard=False):
                        bad = replace(pairs, i, (a, 1-a))
                        guard_errors += before(exterior, bad, i) != before(exterior, pairs, i)
                    continue
                left[i] += amount * Q ** count
                count += 1
                direct = replace(pairs, i, (a, 1-a))
                bit = exterior[i]
                conditional = Fraction(LAW[bit][a] * LAW[bit][1-a], 16)
                assert conditional == P
                assert before(exterior, direct, i) == before(exterior, pairs, i)
                assert first(exterior, direct) == i
                assert mass(exterior, direct) == value
                direct_changes += 1
            moment += amount * Q ** count
            if j < BANDS:
                right[j] += amount * Q ** count
                coverage += amount
    assert inputs == outputs
    assert sum(inputs.values()) == 2 ** BANDS * 4 ** (2 * BANDS)
    assert cancellation == 0 and 0 < coverage < base
    assert all(P * x <= y for x, y in zip(left, right))
    assert moment - base == (Q-1) * sum(left)
    assert moment <= 2 * base
    assert asymmetric_errors > 0 and guard_errors > 0
    print(f"{states} states, {successes} with a first successful swap")
    print(f"{direct_changes} available changes before first success")
    print(f"signed sum on success = {cancellation}, moment ratio = {moment / base}")
    print(f"negative controls: {asymmetric_errors} failures of involution, "
          f"{guard_errors} changes of earlier decisions without the guard")


if __name__ == "__main__":
    main()

"""Check the chains of data in Section 3 of Observations. Run without -O.

A finite grid of all relevant cutoffs suffices for testing inclusions.
Larger numbers in a data profile mean more information. A number p
represents the partial observation at parameter 2**(-p).
"""
from collections import defaultdict
from math import inf


def known(k, j, h, start):
    """Known through start with extra depth, through k+j+2 at depth h."""
    current = k+h
    return (start, current+1 if h < j else inf, k+j+2, current, k)


def profile(data, age):
    a, d1, b, d2, default = data
    return d1 if a != -100 and age <= a else d2 if age <= b else default


def included(left, right):
    s = set((left[0], left[2], right[0], right[2], -100, 100))
    return all(profile(left, i) <= profile(right, i) for i in s)


def check(last=18):
    chains = defaultdict(list)
    skipped_classes = 0
    count = 0
    for k in range(10, 23):
        for j in range(last+1):
            b = k+j+2
            old = (-100, k, b, k, k)
            for h in range(j+1):
                start = k+h if h < j else 5
                for t in range(start, b+1):
                    before = known(k, j, h, -100 if t == start else t-1)
                    after = known(k, j, h, t)
                    assert included(old, before) and included(before, old)
                    assert included(before, after)
                    old = after
                    if h == j and t == start:
                        continue  # the only step estimated one entry at a time
                    if h == j:
                        chain = ("last", j, k+j-t+1)
                    elif t == start:
                        chain = ("first", j, h)
                    else:
                        chain = ("doubling", h, k+j-t+1, k % (h+1))
                    chains[chain].append((before, after))
                    count += 1
            assert profile(old, b) == inf and profile(old, b+1) == k

    for chain in chains.values():
        for (_, end), (start, _) in zip(chain, chain[1:]):
            assert included(end, start)

    # Without the residue classes, joining the end of one row to the
    # beginning of the next need not give an increasing data sequence.
    for h in range(1, last-1):
        for k in range(10, 22):
            end = known(k, last, h, k+last+1)
            start = known(k+1, h+1, h, k+1+h+1)
            skipped_classes += not included(end, start)
    assert skipped_classes
    print(f"{count} steps in {len(chains)} increasing sequences")
    print(f"{skipped_classes} failed inclusions without residue classes")


if __name__ == "__main__":
    check()

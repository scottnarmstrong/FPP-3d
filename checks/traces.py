"""Finite checks for Traces. Only the linear algebra and powers are tested.

The four time steps carry independent uniform ternary variables. A defect
projection misses the distinction between 0 and 1, while a test at a
tagged step misses the distinction between 1 and 2. At the same step
these projections fail to commute. No limiting assertion is tested.
"""
from fractions import Fraction as Q

if not __debug__:
    raise RuntimeError("Run without -O so the checks are enabled.")


def add(*xs):
    return tuple(map(sum, zip(*xs)))


def sub(x, y):
    return tuple(u-v for u, v in zip(x, y))


def dot(x, y):
    return sum(u*v for u, v in zip(x, y))


def sq(x):
    return dot(x, x)


n = 4
zero = (Q(0),)*(3**n)
steps = range(n)
masks = range(2**n)


def bit(mask, i):
    return (mask >> i) & 1


def defect(v, i, start=0):
    """I minus observing which part of the one-pair partition occurs."""
    y = list(zero)
    s = 3**i
    for j in range(len(v)):
        if (j//s) % 3 == start:
            y[j] = (v[j]-v[j+s])/2
            y[j+s] = -y[j]
    return tuple(y)


def tags(v, mask):
    for i in steps:
        if bit(mask, i):
            v = defect(v, i, 1)
    return v


def first(v, removed):
    out = []
    tail = v
    for i in steps:
        lost = zero if bit(removed, i) else defect(tail, i)
        out.append(lost)
        tail = sub(tail, lost)
    assert sq(v) == sq(tail) + sum(map(sq, out))
    return out


def checks():
    # A same-layer mistake in the coupling can give negative mass.
    v = tuple(Q((4, 2, 1)[i % 3]) for i in range(len(zero)))
    assert dot(defect(v, 0), defect(v, 0, 1)) < 0
    assert defect(defect(v, 0), 0, 1) != defect(defect(v, 0, 1), 0)
    count = 0
    for seed in range(3):
        v = tuple(Q((37*j**2 + (3+seed)*j**3 + j*7) % 67 - 31)
                  for j in range(len(zero)))
        full = first(v, 0)
        for mask in masks:
            part = first(v, mask)
            tv = tags(v, mask)
            tagged = first(tv, mask)
            cost = sum(sq(defect(v, i)) for i in steps if bit(mask, i))
            for i in steps:
                assert tags(part[i], mask) == tagged[i]
                assert sq(tagged[i]) == dot(tv, part[i])
            for test in masks:
                take = [i for i in steps if bit(test, i)]
                old = add(zero, *(full[i] for i in take))
                new = add(zero, *(part[i] for i in take))
                assert sq(sub(old, new)) <= cost
                assert 0 <= dot(tv, new) <= sq(tv)
                assert dot(tv, sub(old, new))**2 <= cost*sq(tv)
                count += 1
    return count


def powers():
    for m in (1, 2):
        for p in (Q(j, 60) for j in range(60*m)):
            a = 2-m+p
            chi = a/(6-a)
            w = (1+chi)/2
            b = 1-2*chi
            assert (m-p)*w == b
            assert 3*chi == a*w
    assert Q(1, 6-1) == Q(1, 5)
    assert Q(7, 6)/(6-Q(7, 6)) == Q(7, 29)


if __name__ == "__main__":
    powers()
    print(checks(), "masked projection checks and 180 critical power identities passed.")

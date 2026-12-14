"""Exact finite check of the insertion argument in Fixed, Section 7.

Space is the three-element cycle and a time step has three independent bits.
The move by +1 costs at most 3. After deleting a step we translate every
remaining spatial coordinate of the suffix. We also try omitting that move.
The denominators in all checks are powers of eight.
"""
from functools import lru_cache
from itertools import product
from fractions import Fraction


@lru_cache(None)
def cost(steps, goal, cut=None):
    v = [0, 1000, 1000]
    for j, mask in enumerate(steps):
        offset = int(cut is not None and j >= cut)
        # One bit per departure site. Three possible moves.
        w = [1000]*3
        for x in range(3):
            bit = (mask >> ((x+offset) % 3)) & 1
            for move, price in enumerate((5*bit, 2+bit, 4+2*bit)):
                y = (x+move) % 3
                w[y] = min(w[y], v[x]+price)
        v = w
    return v[goal % 3]


def check(k):
    cases = tuple(product(range(8), repeat=k))
    goal = k+1
    full = [cost(s, goal) for s in cases]
    n = len(cases)
    var = Fraction(sum(x*x for x in full), n)-Fraction(sum(full), n)**2
    first = second = gap = maximum = bad = 0
    for s, z in zip(cases, full):
        for i in range(k):
            deletion = s[:i]+s[i+1:]
            y = cost(deletion, goal-1, i)
            gap += y+3-z
            assert y+3 >= z
            bad += int(cost(deletion, goal-1)+3 < z)
            for fresh in range(8):
                trial = cost(s[:i]+(fresh,)+s[i+1:], goal)
                assert trial <= y+3
                diff = max(trial-z, 0)
                first += diff
                second += diff*diff
                maximum = max(maximum, diff)
    prev = sum(cost(s, goal-1) for s in product(range(8), repeat=k-1))
    assert gap == k*(8*prev + 3*n-sum(full))
    assert first <= 8*gap
    assert var <= Fraction(second, 8*n) <= maximum*Fraction(gap, n)
    print(f"k={k}  samples={n}  variance={var}  "
          f"positive square sum={Fraction(second, 8*n)}  "
          f"failures without translation={bad}")
    return bad


if __name__ == "__main__":
    assert sum(check(k) for k in range(2, 5)) > 0

"""Exact finite tests for three estimates used in Grips.

These are checks of normalizations and exponents on examples only.
The hypotheses and asymptotic arguments in the paper require proofs.
"""
from fractions import Fraction as Q
from itertools import product
from math import prod


def mark_test():
    # The hidden component is a fair bit of mass 1/3. The other
    # component is a Bernoulli(3/4) bit reported together with its value.
    # G(1)=2/3 and G <= (4/3) Lambda, so 1-rho^2=1/4 is admissible.
    bits = list(product((0, 1), repeat=3))
    rows = []
    for marks in product((-1, 0, 1), repeat=3):
        mass = prod({-1: Q(1, 3), 0: Q(1, 6), 1: Q(1, 2)}[m] for m in marks)
        agreed = [i for i, x in enumerate(bits)
                  if all(m < 0 or m == v for m, v in zip(marks, x))]
        rows.append((mass, agreed))
    count = 0
    for event in product((0, 1), repeat=len(bits)):
        f = sum(v*Q(2**sum(x), 27) for v, x in zip(event, bits))
        first = residual = 0
        for mass, agreed in rows:
            fm = Q(sum(event[i] for i in agreed), len(agreed))
            first += mass*fm
            residual += mass*fm*(1-fm)
        assert f == first and residual >= f*(1-f)/4
        count += 1
    return count


def charge_test():
    # Discrete version of the conditional L^4 estimate for p_A(Z_B+u).
    count = 0
    densities = [v for v in product(range(5), repeat=4) if sum(v) == 4]
    for a, b in product(densities, repeat=2):
        for u in range(-3, 4):
            moment = sum(b[j]*a[j+u]**2 for j in range(4) if 0 <= j+u < 4)
            assert moment**2 <= sum(x**4 for x in a)*sum(y**2 for y in b)
            count += 1
    return count


def tree_test():
    # Curvature density w=(k+1)x^k on [0,1] may vanish at x=0.
    # w_child >= 2^-k w_parent, w_Q' <= (k+1) w_Q on descendants.
    count = 0
    for k in (1, 2, 4, 6):
        def weight(i, n):
            return Q((i+1)**(k+1)-i**(k+1), n**k)
        for depth in range(10):
            n = 2**depth
            hist = [0]*(depth+1)
            for i in range(n):
                base = last = Q(1)
                stops = 0
                for level in range(1, depth+1):
                    w = weight(i >> (depth-level), 2**level)
                    assert w*2**k >= last and w <= (k+1)*base
                    if 2*w < base:
                        base = w
                        stops += 1
                    last = w
                assert last*2**((k+1)*stops+1) >= 1
                hist[stops] += 1
                count += 1
            for j in range(depth+1):
                assert Q(sum(hist[j:]), n) <= (1-Q(1, 2*(k+1)))**j
    return count


def powers():
    for k, b, p, expected in ((2, Q(1), Q(21), Q(40000, 879999)),
                              (1, Q(19, 10), Q(93, 2), Q(56000, 1879999))):
        assert (b-1+Q(k, 2))/(p-Q(1, 40000)+Q(k, 2)) == expected
    assert Q(40000, 879999) > Q(1, 22)
    assert Q(56000, 1879999) > Q(7, 235)


if __name__ == "__main__":
    powers()
    print("mark events", mark_test())
    print("density products", charge_test())
    print("dyadic cells", tree_test())

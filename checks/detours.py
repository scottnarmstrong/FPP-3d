"""Exact finite checks for the cost of passing through a point.

These computations test algebra and finite counting rules only. They
do not establish the random metric estimates in the manuscript.
"""
from fractions import Fraction as Q
from itertools import product
from math import prod

# Numerical optimization in the two parent bounds in dimension three.
P = 21-Q(1, 40000)
P2 = Q(191, 6)+2-Q(1, 40000)
gamma = 1/(P+1)
assert gamma == Q(40000, 879999)
r_power = 2*(P2-P)
assert r_power == Q(77, 3)
assert 0 < 2*gamma < Q(1, 2)
power = 2*gamma/(P+2*gamma*r_power)
assert power == 2/(P*(P+1)+Q(154, 3))
assert Q(1, 257) < power < Q(1, 256)
assert 2*gamma*r_power + P == (2*gamma-Q(1, 2))*r_power+P2
for i in range(1, 30):
    for j in range(1, 30):
        chi = Q(i, i+j)
        u = 2*chi**2/(1+chi)
        assert -chi+u*(1+chi)/(2*chi) == 0
        assert u < chi
        assert (chi < Q(1, 3)) == (u < Q(1, 6))
assert 2*Q(7, 29)**2/(1+Q(7, 29)) == Q(49, 522)

# The cell absorption count includes ties and the case of no distant cell.
examples = 0
for prices in product(range(4), repeat=6):
    best = min(prices)
    for tolerance in (0, 1, 2):
        for radius in (0, 1, 3, 5):
            outside = [
                min((cost for j, cost in enumerate(prices) if abs(j-i)>radius),
                    default=100)
                for i in range(len(prices))
            ]
            near = {i for i, x in enumerate(prices) if x <= best+tolerance}
            strict = {i for i, x in enumerate(prices) if x < outside[i]-tolerance}
            tied = {i for i, x in enumerate(prices) if abs(x-outside[i]) <= tolerance}
            assert near <= strict | tied
            assert len(strict) <= 2*radius+1
            assert all(abs(i-j) <= radius for i in strict
                       for j, x in enumerate(prices) if x == best)
            examples += 1

# Test every pattern of skipped levels in a short descent.
# If G is the number of skipped levels before k and theta=1/4,
# only distances strictly less than 4G can be disqualified by k.
patterns = 0
for bits in product([0, 1], repeat=13):
    marked = [j for j, flag in enumerate(bits) if flag]
    gaps = [(k, k-j-1) for j, k in zip(marked, marked[1:])]
    assert sum(g for _, g in gaps) <= bits.count(0)
    disqualified = {l for l in marked if any(k>l and 4*g > 4+k-l for k, g in gaps)}
    assert len(disqualified) <= 4*bits.count(0)
    patterns += 1

# Volume cancellation for all patterns of missing blocks, with guards.
for h in (1, 3, 7):
    blocks = [(k*(h+4), k*(h+4)+h) for k in range(9)]
    w = [Q(3, 2)**(j//2)*2**j for j in range(blocks[-1][1]+1)]
    for keep in product([0, 1], repeat=len(blocks)):
        ratio = prod(w[l]/w[k] for (l, k), flag in zip(blocks, keep) if flag)
        omitted = (len(blocks)-1)*4 + keep.count(0)*h
        assert ratio <= w[0]/w[-1] * 4**omitted
print("lower power", power, float(power))
print("conditional power at 7/29", Q(49, 522))
print("checked", examples, "price lists with tolerances and neighborhoods")
print("checked", patterns, "patterns of skipped indices")
print("checked", 3*2**9, "patterns of retained blocks")

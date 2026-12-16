"""Exact finite checks for the response and exponent calculations in Pivots.

A scalar has distribution x + a*x*(1-x) on [0,1] with a moving linearly
in b. The test compares differentiation of the winning probabilities
with the two sides of a near tie before and after grouping. It does
not verify the geometric or probabilistic estimates of the paper.
"""
from fractions import Fraction as Q
from itertools import permutations, product


def add(*xs):
    return [sum(t[i] for t in xs if len(t) > i) for i in range(max(map(len, xs)))]


def scale(a, p):
    return [a*t for t in p]


def mul(*ps):
    p = [Q(1)]
    for s in ps:
        z = [Q(0)]*(len(p) + len(s)-1)
        for i, t in enumerate(p):
            for j, u in enumerate(s):
                z[i+j] += t*u
        p = z
    return p


def diff(p):
    return [i * t for i, t in enumerate(p) if i]


def integral(p):
    return sum(Q(t, i+1) for i, t in enumerate(p))


def scalar(alpha, speed):
    # Survival probability and its parameter derivative.
    return ([1, -1-alpha, alpha], [0, -speed, speed])


def merge(laws):
    # Survival probability of a minimum of independent scalars.
    s = mul(*(r[0] for r in laws))
    ds = add(*(mul(*(r[int(i == k)] for i, r in enumerate(laws)))
               for k in range(len(laws))))
    return s, ds


def grouped_response(laws, labels, payoff):
    # Differentiate the winning probability of scalar i for jumps
    # affecting only the parents in the group g.
    def dprob(i, g):
        factors = [law[0] for law in laws]
        factors[i] = scale(-1, diff(factors[i]))
        total = 0
        for k, parent in enumerate(labels):
            if g is not None and g != parent:
                continue
            d = laws[k][1]
            if i == k:
                d = scale(-1, diff(d))
            total += integral(mul(*(factors[:k]+[d]+factors[k+1:])))
        return total

    answer = sum(payoff[g][p] * dprob(i, g)
                 for i, p in enumerate(labels) for g in set(labels))
    all_moving = [dprob(i, None) for i in range(len(laws))]
    assert sum(all_moving) == 0
    return answer, all_moving


def strip(laws, labels, payoff):
    # At z_i=x, z_j=x+h, h>=0, the integral is over x in [0,1-h].
    # The coefficient of tau in the integral up to h=tau is obtained
    # by putting h=0. Count both orientations and divide by two.
    answer = Q(0)
    for i, j in permutations(range(len(laws)), 2):
        aij = payoff[labels[i]][labels[j]]
        if not aij:
            continue
        others = mul(*(law[0] for l, law in enumerate(laws) if l != i and l != j))
        s, u = laws[i]
        t, w = laws[j]
        prod_velocity = add(mul(diff(s), w), scale(-1, mul(diff(t), u)))
        answer += aij * integral(mul(prod_velocity, others))/2
    return answer


def check_transport():
    laws = [scalar(Q(a, 7), Q(b, 5))
            for a, b in zip((-3, 5, 1, 0, -2, 4), (3, 1, -1, 4, 0, -2))]
    coords = [Q(-1, 3), Q(3, 2), Q(-2)]
    payoff = [[x-y for y in coords] for x in coords]
    # The second array is antisymmetric and has a nonzero circulation.
    circle = [[0, 3, 2], [-3, 0, 7], [-2, -7, 0]]
    nonzero = count = 0
    for extra in product(range(3), repeat=3):
        labels = (0, 1, 2)+extra
        merged = [merge([law for law, label in zip(laws, labels) if label == g])
                  for g in range(3)]
        for array in (payoff, circle):
            x, winning = grouped_response(laws, labels, array)
            y, _ = grouped_response(merged, (0, 1, 2), array)
            assert x == y == strip(laws, labels, array)
            assert y == strip(merged, (0, 1, 2), array)
            if array == payoff:
                assert x == -sum(coords[l]*w for l, w in zip(labels, winning))
            nonzero += int(x != 0)
            count += 1
    assert nonzero > count//2
    return count


def check_telescope():
    # Allow either filter decision throughout the transition region.
    checks = 0
    for d in range(128):
        r = (2, 4, 8, 16, 32, 64, 128)
        choices = [(0,) if 5*d < 4*h else (1,) if 5*d >= 6*h else (0, 1)
                   for h in r[:-1]]
        for filters in product(*choices):
            coeff = [1] + [0]*(len(r)-1)
            for i, f in enumerate(filters):
                coeff[i] -= f
                coeff[i+1] += f
            assert sum(coeff) == 1
            assert sum(abs(c) for c in coeff) == 1
            scale_used = r[coeff.index(1)]
            if scale_used != r[0]:
                assert 5*d >= 2*scale_used
            if scale_used != r[-1]:
                assert 5*d < 6*scale_used
            checks += 1
    return checks


def check_weights():
    # Exhaust depth-three binary trees of equal length intervals.
    # Terminal weights lie in [1,8], so one may use C*=8.
    drops = 0
    for leaves in product((1, 2, 8), repeat=8):
        levels = [[Q(t) for t in leaves]]
        while len(levels[0]) > 1:
            line = levels[0]
            levels.insert(0, [(a+b)/2 for a, b in zip(line[::2], line[1::2])])
        for start, line in enumerate(levels[:-1]):
            for k, base in enumerate(line):
                n = len(leaves)//len(line)
                survivors = []
                for i in range(n*k, n*(k+1)):
                    first = next((h for h in range(start+1, 4)
                                  if 2*levels[h][i >> (3-h)] < base), None)
                    if first is None:
                        survivors.append(i)
                    else:
                        drops += 1
                        assert 16*levels[first][i >> (3-first)] >= base
                assert len(survivors)*16 >= n
                assert 2*sum(leaves[i] for i in survivors) >= n*base
    assert drops > 0
    return drops


def exponents():
    for k, b, power, target in (
            (1, Q(19, 10), Q(93, 2), Q(56000, 1879999)),
            (2, Q(1), Q(21), Q(40000, 879999))):
        power -= Q(1, 40000)
        assert (b-1+Q(k, 2))/(power+Q(k, 2)) == target
        assert target > [None, Q(7, 235), Q(1, 22)][k]
        # At equality in (2.11), 2 log_H R = 3k log_H Y - k(1-2 delta).
        for delta, y in product((Q(1, 100), Q(1, 8)), (Q(1, 5), Q(1, 3))):
            z = k*(2*y+delta-1)
            r = z-Q(k, 2)*(y-1)
            assert 2*r+k*(1-2*delta) == 3*k*y
        print("slice", k, "lower power", target)


if __name__ == "__main__":
    print("transport and grouped shifts", check_transport())
    print("filter choices", check_telescope())
    print("first drops", check_weights())
    exponents()

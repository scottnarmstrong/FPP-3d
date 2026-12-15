"""Finite checks for Fluctuations at every distance along a lattice ray.

The four middle states are two independent bits, listed as 00,01,10,11.
All arithmetic is exact. These checks cover the conditional inequalities
and the exponent arithmetic, not the estimates for the infinite lattice.
"""
from fractions import Fraction as Q
from itertools import product


def require(test):
    if not test:
        raise ArithmeticError("Finite check failed")


def increasing(values):
    for a, b, c, d in product(values, repeat=4):
        if a <= min(b, c) and max(b, c) <= d:
            yield a, b, c, d


def tests():
    # Fix one exterior. A = 1 and Z + B = 0. For a given T and Yout,
    # take the interior price to equal T off H and 5 on H. This is the
    # smallest possible patch error when Yout <= 4 and H forces cost > 4.
    states = list(increasing(range(5)))
    events = [h for h in increasing(range(2)) if any(h)]
    count = 0
    for t in states:
        for out in states:
            if min(o - x for x, o in zip(t, out)) < 0:
                continue
            for h in events:
                for weights in [(1, 1, 1, 1), (2, 6, 1, 3)]:
                    w = sum(weights)
                    wh = sum(r*z for r, z in zip(weights, h))
                    data = list(zip(t, out, h, weights))
                    err = sum(r*z for x, o, z, r in data if o > x+1)
                    # Compare conditional expectations of Y and min(Yout,3).
                    ey = sum(r*(o if z else x) for x, o, z, r in data)
                    eyh = sum(r*z*o for x, o, z, r in data)
                    gain = sum(r*(min(o, 3)-min(x, 3))
                               for x, o, z, r in data if not z)
                    require(w*eyh - wh*ey >= wh*gain)
                    for c in range(-1, 5):
                        above = sum(r for x, o, z, r in data if x > c)
                        habove = sum(r*z for x, o, z, r in data if x > c)
                        cov = w*habove - wh*above
                        require(cov >= 0)
                        extra = sum(r for x, o, z, r in data
                                    if x <= c and o > c+1 and c <= 2)
                        lost = sum(r for x, o, z, r in data
                                   if x > c and o <= c+1)
                        require(cov >= wh*(extra - lost) - w*err)
                        count += 1
    return count


def orthogonality():
    # Test the Bessel inequality for every event on four independent bits.
    signs = list(product((-1, 1), repeat=4))
    n = len(signs)
    # Gray code changes the indicator at just one point at each step.
    size = code = 0
    coeff = [0]*4
    for j in range(1, 2**n):
        new = j ^ (j >> 1)
        i = (new ^ code).bit_length() - 1
        delta = 1 if new > code else -1
        size += delta
        for k in range(4):
            coeff[k] += delta*signs[i][k]
        require(sum(x*x for x in coeff) <= size*(n - size))
        code = new
    return 2**n - 1


def exponents():
    for k in range(1, 100):
        rho = Q(k, 1000)
        zeta = Q(k, 17)
        beta = max(Q(3, 4), (1 + rho*zeta)/(1 + zeta))
        delta = (beta - rho)/(1 - rho)
        require(0 < rho < beta < 1 and 0 < delta < 1)
        require(delta == 1 - (1 - beta)/(1 - rho))
        require(rho + (1 - rho)*delta == beta)
    pairs = [(1, Q(39, 2)), (Q(3, 2), 33), (3, 92)]
    def bound(area):
        return max((b-1+area)/(power+2+area) for b, power in pairs)
    require(bound(Q(1)) == Q(2, 45))
    require(bound(Q(1, 2)) == Q(2, 71))
    require(bound(Q(0)) == Q(1, 47))


if __name__ == "__main__":
    print(tests(), "conditional tests")
    print(orthogonality(), "nonempty events on four bits")
    exponents()
    print("Exponent identities passed")

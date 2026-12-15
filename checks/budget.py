"""Exact interval verification of the three lengths in Budget.

Run with Python 3, without -O. No floating point or third-party packages.
"""
from fractions import Fraction as Q


if not __debug__:
    raise RuntimeError("Run without -O to enable the exact checks.")

margin = Q(1, 2000)
grid = 10**12
# b, L, nu, P, initial, S, cut, cap
cases = [
    (1, 30, 7, 3000, Q(".84"), Q("12.1"), Q(".9"), Q(".915")),
    (2, 69, 9, 10000, Q(".82"), Q("9.9"), Q(".89"), Q(".9")),
    (3, 120, 11, 52000, Q(".81"), Q("9.05"), Q(".886"), Q(".8933")),
]


def floor_root(v, m):
    """Greatest grid point whose m-th power is at most v."""
    n = v.numerator * grid**m // v.denominator
    assert n >= 0
    x = 1 << ((n.bit_length() + m - 1) // m)
    while x**m > n:
        x = ((m-1)*x + n//x**(m-1))//m
    assert x**m <= n < (x+1)**m
    return Q(x, grid)


def upper_root(v, m):
    return floor_root(v, m) + Q(1, grid)


def series(z, nu):
    return sum(z**i for i in range(nu))


def parameters(b, s, last):
    if last:
        x, y, k = [
            (".98", ".46", ".03"), (".965", ".45", ".045"), (".955", ".445", ".05")
        ][b-1]
        return Q(x)/s, Q(y)/s, Q(k)
    if b == 1:
        return 3/(2+s*s), 1/(2+Q("2.35")*s), min(Q(1, 3), (1-s)/(2+Q("1.2")*s))
    if b == 2:
        return 1/(Q(".83")+Q(".33")*(s-Q(".33"))**2), 1/(2+Q("2.32")*s), (1-s)/(2+s)
    return 1/(Q(".9")+Q(".3")*(s-Q(".5"))**2), 1/(2+Q("2.25")*s), (1-s)/(Q("2.2")+s)


def bound(case, l, r, last):
    b, _, nu, P, _, S, _, _ = case
    dl, el, kl = parameters(b, l, last)
    dr, er, kr = parameters(b, r, last)
    x, y, yl = r*dr, r*er, l*el
    lo, hi = min(dl, dr), max(dl, dr)
    if not last:
        peak = [Q(0), Q(".33"), Q(".5")][b-1]
        if l < peak < r:
            hi = parameters(b, peak, False)[0]
    assert 0 < lo <= hi and 0 < er <= el
    assert 0 < kr <= kl <= Q(b, b+2) and 0 <= yl < 1 and x < 1
    amin, amax = lo/el, hi/er
    if amin <= 1:
        return Q(2)
    root_a = floor_root(amin, nu)
    root_c = floor_root(1-x, nu)
    root_d = upper_root((1-kr*y)/(1-y), nu)
    slope_c = 1 - hi/series(root_c, nu)
    slope_d = 1 + (1-kl)*er/((1-yl)*series(root_d, nu))
    if slope_c <= 0 or root_a <= 1:
        return Q(2)
    a = r**(nu*b-2)/lo**2 / min(l+root_a-1, S*(1-r))**(nu*b)
    c = amax*(1-l)**nu / (P * kr**2 * (1-x)**2 * slope_c**(nu*b))
    d = max(1/((1-kl*y)**2 * slope_d**(nu*b)), (r/(S*(1-r)))**(nu*b)/(1-kl)**2)
    return sum(upper_root(q, b) for q in (a, c, d))


def check(case, l, r, last, depth=0):
    v = bound(case, l, r, last)
    if v <= 1-margin:
        return 1, v
    assert depth < 24, (l, r)
    m = (l+r)/2
    n1, b1 = check(case, l, m, last, depth+1)
    n2, b2 = check(case, m, r, last, depth+1)
    return n1+n2, max(b1, b2)


def main():
    for case in cases:
        b, L, nu, P, initial, S, cut, cap = case
        assert 2*P*(1+initial)**(2*nu) * (1-cap)**nu < 1
        assert 4*(S/initial)**(nu*b) < Q(499, 1000)**b * 2**L
        for l, r, last in [(Q(0), cut, False), (cut, cap, True)]:
            n, v = check(case, l, r, last)
            print(b, l, r, n, "intervals, sum at most", Q(-(-v*10**7//1), 10**7))


if __name__ == "__main__":
    main()

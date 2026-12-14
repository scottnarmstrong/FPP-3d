"""Exact interval certificate for the numerical lemma in Cuts.

The only imports are from the standard library. The routine for roots
uses integer bisection. No floating point or symbolic packages are needed.
"""

from fractions import Fraction as F


def check(ok):
    if not ok:
        raise ArithmeticError("failed rational comparison")


def floor_root(a, n, grid):
    """Floor of grid times the positive n-th root of a."""
    check(a >= 0)
    t = (a.numerator * grid ** n) // a.denominator
    lo = 0
    hi = 1 << (t.bit_length() // n + 1)
    while hi - lo > 1:
        m = (lo + hi) // 2
        if m ** n <= t:
            lo = m
        else:
            hi = m
    check(lo ** n <= t < hi ** n)
    return lo


def root(a, n, up=False):
    grid = 10 ** 15
    return F(floor_root(a, n, grid) + int(up), grid)


def check_column(b, p, m, e, cap, loss):
    n = 2 * (b + 1)
    q = n * b
    check((1 - F(975, 1000) ** 3) ** n < F(3, 4) * F(1, 2 ** (p + 2*n)))
    check((1 + cap) ** n > F(4, 3) * 2 ** (p + 2*n) * (1 + m))
    check(4 * cap ** q * F(1000, 499) ** b < 2 ** loss)
    check(F(m + 1, m) ** b * F(e, e - 1) <= (m + 1) ** b)
    grid = 10 ** 6
    high = 0
    for i in range(1950):
        x, y = F(i, 2000), F(i + 1, 2000)
        l, r = x ** 3, y ** 3
        a = 1 + m*y*y
        Y = r/a
        k, K = (1 - r)/e, (1 - l)/e
        if y <= F(1, 10):
            A = (n*a/m) ** q * y ** (q - 3)
        else:
            g = (root(a, n) - 1)/r
            A = 1 / (l * (1 + g) ** q)
        h = (1 - root((1 - l) ** (n - 1), n, True))/l if i else F(n-1, n)
        C = F(e, 2 ** p) * (1 - l) ** b / h ** q
        z = root((1 - k*Y)/(1 - Y), n)
        f = (z - 1)/r * (1 - K)/(1 - k) * (a - r)/(a - l)
        D = 1 / ((1 - K*Y) * (1 + f) ** q)
        check(h > 0 and f >= 0)
        total = sum(floor_root(v, b, grid) + 1 for v in (A, C, D))
        high = max(total, high)
    check(high <= 999600)
    print(f"b = {b}, 1950 intervals, upper bound {high}/{grid}, loss below 2^{loss}")


if __name__ == "__main__":
    check_column(3, 12, 4, 4, F(1335, 100), 95)
    check_column(5, 17, 3, 5, F(1128, 100), 217)

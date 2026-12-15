"""Verify the lengths in the tangent argument using rational arithmetic.

Usage: python3 checks/tangent.py. No external dependencies.
"""
from fractions import Fraction as Q

if not __debug__:
    raise RuntimeError("Enable assertions by running Python without -O.")

# b, nu, L, P, M, S, m, c, left, right
rows = [
    (1, 6, 21, 205, "5.5", "8", ".1155", "1.97", ".795", ".204"),
    (2, 8, 51, 768, "5.4", "6.8", ".124", "1.46", ".593", ".406"),
    (3, 10, 94, 3800, "5.5", "6.5", ".125", "1.31", ".545", ".454"),
]
coefficients = [
    (".462", ".26", ".30", "1.15", "1.95", ".5", ".43"),
    (".72", "-.06", ".31", "1.22", "2.34", ".475", ".25"),
    (".84", "-.16", ".295", "1.32", "2.41", ".4", ".06"),
]
grid = 10**12
margin = Q(".0005")


def lower(v, m):
    """Round the m-th root down to the grid. Check the result directly."""
    assert v >= 0 and m >= 1
    n = v.numerator * grid**m // v.denominator
    x = 1 << ((n.bit_length() + m - 1) // m)
    while x**m > n:
        x = ((m-1)*x + n//x**(m-1))//m
    assert x**m <= n < (x+1)**m
    return Q(x, grid)


def upper(v, m):
    return lower(v, m) + Q(1, grid)


def geom(x, n):
    return sum(x**i for i in range(n))


def bound(b, n, P, S, l, h):
    """Enclose all quantities for l <= s <= h. Return False for a split."""
    q = n*b
    a, d, e, c, r, w, m = map(Q, coefficients[b-1])
    assert 0 <= l < h < 1 and e > 0 and min(c, r, w, m) > 0
    values = [a + d*s + e*s*s for s in (l, h)]
    if l < -d/(2*e) < h:
        values.append(a - d*d/(4*e))
    assert min(values) > 0
    X0, X1 = 1/max(values), 1/min(values)
    Y0, Y1 = 1/(c+r*h), 1/(c+r*l)
    k0, k1 = w*(1-h)/(1+m*h), w*(1-l)/(1+m*l)
    assert 0 < k0 <= k1 < 1
    if X0 <= Y1 or h*X1 >= 1:
        return False
    y0, y1 = l*Y0, h*Y1
    z0, z1 = k0*y0, k1*y1
    U0, U1 = lower(X0/Y1, n), upper(X1/Y0, n)
    if U0 <= 1:
        return False
    # (1-ky)/(1-y) is increasing in y and decreasing in k.
    R0, R1 = (1-k1*y0)/(1-y0), (1-k0*y1)/(1-y1)
    V0, V1 = lower(R0, n), upper(R1, n)
    p0 = Y0/X1 * (1+2*(1-(1-l)/U0)/b)
    p1 = Y1/X0 * (1+2*(1-(1-h)/U1)/b)
    r0 = R0 / (1+2*(1-(1-h)/V1)/b)
    r1 = R1 / (1+2*(1-(1-l)/V0)/b)
    d0, d1 = k0*(2*r0-k1)*p0, k1*(2*r1-k0)*p1
    if d0 <= 0:
        return False
    F0, F1 = X0-k1*k1*Y1/d0, X1-k0*k0*Y0/d1
    if F0 <= 0 or h*F1 >= 1:
        return False
    W = lower(1-h*F1, n)
    C = 1-F1/geom(W, n)
    if C <= 0:
        return False
    D0 = 1 + (1-k1)*Y0/((1-y0)*geom(V1, n))
    D1 = 1 + (1-k0)*Y1/((1-y1)*geom(V0, n))
    # Check the two caps, cancelling s^q from the first inequality.
    if (F0/X1)**2 * (S*(1-h))**q < (h+U1-1)**q:
        return False
    a0 = 1-(d1*(1-l*F0) + k1*k1)/(2*k0)
    if a0 <= 0 or a0**2 < (1-z0)**2 * (h*D1/(S*(1-h)))**q:
        return False
    A = h**(q-2)/(X0**2*(l+U0-1)**q)
    J = (1-l)**n/(P*d0*(1-h*F1)**2*C**q)
    D = 1/((1-z1)**2*D0**q)
    return sum(upper(v, b) for v in (A, J, D)) <= 1-margin


def count(b, n, P, S, l, h, depth=0):
    if bound(b, n, P, S, l, h):
        return 1, depth
    assert depth < 24, (b, l, h)
    t = (l+h)/2
    i, u = count(b, n, P, S, l, t, depth+1)
    j, v = count(b, n, P, S, t, h, depth+1)
    return i+j, max(u, v)


def main():
    for b, n, L, P, *rest in rows:
        M, S, m, c, left, right = map(Q, rest)
        q = n*b
        assert 0 < M < S and 0 < m < 1 and P >= 2
        for s in (M, S):
            assert P*(1+m*s)**(2*n) <= (1+s)**n
        assert c >= 1+2*m*S/(b*(1+m*S))
        assert (1-1/c)**2 >= m**q
        assert left > 0 and right > 0 and left+right < 1
        assert 2**L * m**q * min(left**b/c**2, right**b) >= 1
        # Halving R in the last step allows the restart at sigma = m*M.
        assert (1+M)**n >= 2*(1+m*M)**n
        total, depth = count(b, n, P, S, Q(0), M/(1+M))
        print(f"b = {b}, L = {L}, verified {total} intervals, maximum depth {depth}")


if __name__ == "__main__":
    main()

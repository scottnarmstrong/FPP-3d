"""Exact integer tests of the oblique projection in Ridges, Section 3.

Take the l1 norm, g(x,y,z)=x+y and e=(a,b,0)/5.  Use one depth slab
of width 1 containing at most two integer values of x+y.  Bound the
defect on the prefix and suffix by D.  The admissible projections are
checked individually against the exact section and the strip |z| <= D.
This is a test of the geometry alone.  The norm here is polyhedral.
"""
from math import isqrt


def defect(x, y, z):
    return abs(x)+abs(y)+abs(z)-x-y


def sites(n, a, b, d):
    assert a*a+b*b == 25 and n % 5 == 0
    x_end, y_end = n*a//5, n*b//5
    i = isqrt((x_end+y_end)**2//8)
    both = prefix = 0
    for m in range(2*i+2):
        if not (2*i*i <= m*m < 2*(i+1)**2):
            continue
        for x in range(-d, m+d+1):
            y = m-x
            for z in range(-d, d+1):
                if defect(x, y, z) > d:
                    continue
                prefix += 1
                if defect(x_end-x, y_end-y, -z) > d:
                    continue
                both += 1
                # nz_section = (q,-q,z), where q=x-am/(a+b).
                # For a dilation d, test the exact l1 second difference
                # at z_section/d.  Multiply by n*d*(a+b)/2.
                q_num = abs((a+b)*x-a*m)
                lhs = (max(0, q_num-d*(a+b)*x_end)
                       + max(0, q_num-d*(a+b)*y_end)
                       + (a+b)*abs(z))
                assert lhs <= (a+b)*d
    return both, prefix


if __name__ == "__main__":
    for d in (1, 3, 10):
        for n in (100, 1000, 10000):
            ridge, _ = sites(n, 3, 4, d)
            vertex, one = sites(n, 5, 0, d)
            assert ridge <= 8*n*d
            assert vertex <= 8*d*d
            assert one >= n*d//2
            print(f"N={n:5} D={d:2}  ridge={ridge:6}  "
                  f"vertex={vertex:4}  vertex prefix only={one:6}")

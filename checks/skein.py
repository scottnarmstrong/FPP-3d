"""Finite checks for Skein, Sections 2, 5 and 9.

These test algebra and the signed layer comparison on a finite torus.
They do not test the limiting probability estimates.
"""
from fractions import Fraction as Q
from itertools import product
from math import exp
from random import Random


def exponents():
    p = 21-Q(1, 40000)
    assert 1/p > Q(1, 21)
    for k, b, power, goal in [(1, Q(19, 10), Q(93, 2)-Q(1, 40000), Q(56000, 1879999)),
                              (2, 1, p, Q(40000, 879999))]:
        assert (b-1+Q(k, 2))/(power+Q(k, 2)) == goal
    for q, delta in product([2, 30, 40000], [Q(1, 100000), Q(1, 100)]):
        eps = delta/100
        rho = ((p+eps)*(1-delta)+(1+delta)*(eps-Q(1, q)))/(p+eps+1+delta)
        assert Q(1, 2) < rho < p/(p+1)
        # Interpolate z >= y^(1+delta) t^(1-delta) and
        # z >= y^(-p-eps) t^(eps-1/q) to cancel the power of y.
        r = (p+eps)/(p+eps+1+delta)
        assert (1+delta)*r == (1-r)*(p+eps)
        assert rho == r*(1-delta)+(1-r)*(eps-Q(1, q))
    for k in range(1, 7):
        # z >= (y^2 T^(delta-1))^k, t = y/T
        # produces y^(3k) T^(k(2delta-1)).
        for y, t0 in product(range(1, 6), range(1, 10)):
            t = Q(y, t0)
            for gain in (1, 2, 5):
                z = (y*t*gain)**k
                assert z*z/t**k == (y**3*Q(gain*gain, t0))**k


def delay_identity():
    radius = 20
    for a, b in product(range(-10, 11), repeat=2):
        integral = sum(min(a, b+Q(2*c+1, 2)) for c in range(-radius, radius))
        assert integral == radius*(a+b)-Q(radius**2+(a-b)**2, 2)


def weights():
    for delay in range(7):
        a = 1/(4*(delay+1))
        for theta in (0.02, 0.3, 1):
            for pairs in product([(0, 0), (1, 1), (0, 1), (1, 0), (0.5, 0.4)], repeat=5):
                w, v, r = [1], [1], 1
                for i, (p, q) in enumerate(pairs):
                    j = max(i-delay, 0)
                    w.append(w[-1]-a*w[j]*p)
                    v.append(v[-1]-a*v[j]*(p-theta*q))
                    r *= exp(a*theta*q/2)
                    assert 0 < w[-1] <= w[-2]
                    assert w[-1]*r <= v[-1]+1.0e-12


# Each entry has five independent costs, indexed by its one-step move.
nx, ny = 24, 5
space = list(product(range(nx), range(ny)))
moves = [(0, 0), (0, 1), (0, -1), (1, 0), (-1, 0)]


def plus(x, y):
    return ((x[0]+y[0]) % nx, (x[1]+y[1]) % ny)


def distance(x, y):
    return max(min(abs(x[0]-y[0]), nx-abs(x[0]-y[0])),
               min(abs(x[1]-y[1]), ny-abs(x[1]-y[1])))


def arrivals(a, k):
    out = {x: 100000 for x in space}
    for x in space:
        for i, move in enumerate(moves):
            y = plus(x, move)
            out[y] = min(out[y], a[x]+k[x][i])
    return out


def layer(prices, k, end, v):
    later = [arrivals(a, k) for a in prices]
    f, g = [min(a[x]+end[x] for x in space) for a in later]
    c = f-g+v  # v odd, all other data even
    near = {x: min((distance(x, y) for y in space if
                    (prices[0][x] < prices[1][x]+c) != (prices[0][y] < prices[1][y]+c)),
                   default=100) for x in space}
    u = {x: min(prices[0][x], prices[1][x]+c) for x in space}
    sign = {x: -1 if prices[0][x] < prices[1][x]+c else 1 for x in space}
    after = {x: min(later[0][x], later[1][x]+c) for x in space}
    tag = {x: -1 if later[0][x] < later[1][x]+c else 1 for x in space}
    far = [x for x in space if near[x] > 4]
    cap = min(u[x]+end[x] for x in space)+100
    parts = {}
    for rho in (-1, 1):
        jump = {x: plus(x, (rho*sign[x], 0)) for x in space}
        # In a separated region translation uses distinct layer data.
        assert len({jump[x] for x in far}) == len(far)
        moved = {jump[x]: k[x] for x in far}
        def enter(x, field):
            return min(u[x]+field[jump[x]][i]+end[plus(jump[x], m)]
                       for i, m in enumerate(moves))

        def leave(x):
            return min(u[x]+k[x][i]+end[plus(jump[x], m)]
                       for i, m in enumerate(moves))

        q0 = min([cap]+[enter(x, k) for x in far])
        q1 = min([cap]+[leave(x) for x in far])
        assert min([cap]+[enter(x, moved) for x in far]) == q1
        p0, at = min((enter(x, k), x) for x in space)
        p1, to = min((after[x]+end[plus(x, (rho*tag[x], 0))], x) for x in space)
        assert p0 <= q0 and p1 <= q1
        if p0 < q0:
            assert near[at] <= 4
        if p1 < q1:
            origins = [x for x in space for i, m in enumerate(moves)
                       if plus(x, m) == to and u[x]+k[x][i] == after[to]]
            assert origins and all(near[x] <= 4 and tag[to] == sign[x] for x in origins)
        for t, pos, mass in [(0, at, -rho*(p0-q0)), (1, to, rho*(p1-q1))]:
            if mass:
                parts[t, pos] = parts.get((t, pos), 0)+mass
    return {i: x for i, x in parts.items() if x}


def finite():
    rng = Random(9337)
    count = 0
    for _ in range(26):
        centers = [(0, 2), (nx//2, 1)]
        prices = [{x: 2*distance(z, x)+2*rng.randrange(3) for x in space} for z in centers]
        changed = [{x: a[x]+d for x in space} for a, d in zip(prices[::-1], [16, -24])]
        end = {x: 2*rng.randrange(9) for x in space}
        k = {x: [2*rng.randrange(8) for _ in moves] for x in space}
        for v in [-17, -7, -1, 1, 7, 17]:
            first = layer(prices, k, end, v)
            second = layer(changed, k, end, -v)
            assert first == {i: -x for i, x in second.items()}
            count += bool(first)
    assert count > 0
    return count


if __name__ == "__main__":
    exponents()
    delay_identity()
    weights()
    print("Skein identities passed, nonzero signed comparisons =", finite())

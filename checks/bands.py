"""Finite path and interval comparisons from Sections 3 and 4 of Bands.

Costs below are excesses, with a linear term already removed.
The calculations do not test large-distance probability bounds.
"""
from itertools import product


def exchanges():
    # A four-layer graph with two sites on each layer. The only modified
    # edge joins the two inner layers. Prices at either end can be negative.
    paths = list(product(range(2), repeat=4))
    total = ties = changed = 0
    for data in product((-1, 1), repeat=12):
        left, middle, right = data[:4], data[4:8], data[8:]
        for s, t in product((-1, 0, 1), repeat=2):
            prior = {(x, a, b, y): (s*x + left[2*x+a] + middle[2*a+b]
                                    + right[2*b+y] + t*y)
                     for x, a, b, y in paths}
            # Direct cross-links x -> b and a -> y bypass one inner
            # layer. They are also available to the original optimizer.
            skip = {(x, -1, b, y): s*x + 1 + right[2*b+y] + t*y
                    for x, b, y in product(range(2), repeat=3)}
            skip.update({(x, a, -1, y): s*x + left[2*x+a] + 1 + t*y
                         for x, a, y in product(range(2), repeat=3)})
            old, p = min((v, path) for path, v in (prior | skip).items())
            x, _, _, y = p
            p_segment = old - s*x - t*y
            assert -3 <= p_segment <= 3
            for z in range(4):
                # K=1, D1=3, H0=7, K1=7.
                new = {path: v - (7 + middle[z]) * (2*path[1]+path[2] == z)
                       for path, v in prior.items()}
                new.update(skip)
                cost = min(new.values())
                winners = [q for q, v in new.items() if v == cost]
                assert all(2*q[1]+q[2] == z for q in winners)
                u, a, b, v = winners[0]
                first, second = skip[x, -1, b, v], skip[u, a, -1, y]
                assert min(first, second) >= old
                assert first + second == old + cost - p_segment + 7 + 2
                assert 1 <= old - cost <= 12
                total += 1
                ties += len(winners) > 1
                changed += u != x and v != y
    assert min(ties, changed) > 0
    print(total, "exchanges,", ties, "tied outputs,", changed, "both endpoints moved")


def intervals():
    tested = 0
    for k in range(1, 21):
        for width in range(1, 51):
            total = width
            a = 4*width + 1
            for _ in range(20):
                enlarged = total + k*a
                # Reflect around the fixed upper endpoint.
                assert total < a <= total + k*a <= enlarged
                total = enlarged
                a *= 4*k + 4
                tested += 1
    print(tested, "interval extensions")


if __name__ == "__main__":
    exchanges()
    intervals()

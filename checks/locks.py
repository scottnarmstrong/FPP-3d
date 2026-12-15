"""Finite checks for sections 4--8 of Locks.

The graph test enumerates short directed examples with ties, guard meetings,
and middle replacements that make one edge cheaper and another dearer.  It
also lowers the cost of a side entrance to check sensitivity.  The examples
do not establish the probabilistic estimates or availability on the lattice.
"""

from fractions import Fraction as Q
from itertools import product


def need(ok):
    if not ok:
        raise ValueError("Check failed")


def plus(x, y):
    return tuple(a + b for a, b in zip(x, y))


def minus(x, y):
    return tuple(a - b for a, b in zip(x, y))


ZERO = (0, 0, 0)
K = 100
STATES = range(2)
N = 3
# Distinct bits represent the count vector on a simple path. Each edge can
# occur at most once in this directed acyclic example.
def edge(i, j, price, length=1):
    return price, length, ((1 << length) - 1) << (80 * i + j)


def slot(i, form, changed, side):
    # For each of the two guard meetings the fast paths go through a
    # common vertex. Lane 0 and lane 1 use different arcs between meetings.
    # A bypass skips both guards. A second route approaches the changed
    # edge in lane 1 from the side and may miss either guard.
    u = (2, -3) if changed else (0, 5)
    core = [plus(plus(edge(i, 1 + a, -K), edge(i, 3 + a, u[a])),
                 edge(i, 5 + a, -K)) for a in STATES]
    ref = min(core)
    matrix = {}
    for x, y in product(STATES, repeat=2):
        left = (form + x) % 3
        right = (form // 3 + y) % 3
        ingress, egress = edge(i, 8 + x, left), edge(i, 10 + y, right)
        choices = [(plus(plus(ingress, c), egress), a) for a, c in enumerate(core)]
        starts = [plus(ingress, edge(i, 2, -K)), edge(i, 12 + x, left - K + side)]
        ends = [plus(edge(i, 6, -K), egress), edge(i, 14 + y, right - K + 4)]
        for p, q in [(1, 0), (0, 1), (1, 1)]:
            choices.append((plus(plus(starts[p], edge(i, 4, u[1])), ends[q]), 2))
        cost = -2 * K + form % 3 + (3 * x + 2 * y + form) % 4
        choices.append((edge(i, 18 + 5 * (2 * x + y), cost, 5), 3))
        matrix[x, y] = min(choices)
    return ref, matrix


def trial(side):
    data = {(i, f, c): slot(i, f, c, side)
            for i, f, c in product(range(N), range(9), range(2))}
    tested = errors = tied = 0

    def journey(forms, mask):
        ways = {0: (ZERO, ())}
        for i, f in enumerate(forms):
            table = data[i, f, (mask >> i) & 1][1]
            new = {}
            for y in STATES:
                routes = [(plus(value, table[x, y][0]),
                           path + ((x, y, table[x, y][1]),))
                          for x, (value, path) in ways.items()]
                new[y] = min(routes)
            ways = new
        return ways[0]

    for forms in product(range(9), repeat=N):
        old, path = journey(forms, 0)
        allowed = sum(1 << i for i in range(N) if path[i][2] == 0)
        for mask in range(1, 1 << N):
            if mask & ~allowed:
                continue
            tested += 1
            predicted = old
            for i, f in enumerate(forms):
                if (mask >> i) & 1:
                    delta = minus(data[i, f, 0][0], data[i, f, 1][0])
                    need(delta[0] == 3)
                    predicted = minus(predicted, delta)
                    x, y, _ = path[i]
                    if (f % 3 + (3 * x + 2 * y + f) % 4 ==
                            (f + x) % 3 + (f // 3 + y) % 3):
                        tied += 1
            new, route = journey(forms, mask)
            correct = predicted == new and all(
                (x, y) == path[i][:2] and
                mode == (1 if (mask >> i) & 1 else path[i][2])
                for i, (x, y, mode) in enumerate(route))
            errors += int(not correct)
    return tested, errors, tied


def overlap():
    # State 0 is an unused change. State 1 is already exchanged.
    # Other states encode a failed left, right, or both guard tests.
    eps_k, u, m, h = 1000000, 1, 1000, 1000
    need(h <= m <= eps_k // 1000 and u == h // 1000)
    count = 0
    for status in product(range(5), repeat=6):
        bad = [i for i, s in enumerate(status) if s >= 2]
        margins = [0] * (len(bad) + 1)
        for j, i in enumerate(bad):
            margins[j] += -u + (eps_k // 2 if status[i] in (2, 4) else 0)
            margins[j + 1] += -u + (eps_k // 2 if status[i] in (3, 4) else 0)
        gap = sum(margins) - len(bad) * (u + m)
        need(gap >= len(bad) * (eps_k // 2 - 3 * u - m))
        if bad:
            need(gap > 0)
        # Exchanged slots cancel out, unused ones cost at least h/2.
        need((gap + status.count(0) * (h // 2) == 0) == all(s == 1 for s in status))
        count += 1
    return count


def powers():
    pairs = [(1, 19), (Q(3, 2), Q(191, 6)), (Q(19, 10), Q(89, 2)),
             (Q(17, 8), Q(5023, 96)), (Q(14, 5), Q(799, 10))]
    for b, l in pairs:
        for d in range(2, 8):
            # N^(b+1) <= H B k^(l-1/40000) up to constants.
            # H carries T^(d-1), B carries q^2, k is of order q.
            need((b + 1) - (d - 1) == b + 2 - d)
            power = l + 2 - Q(1, 40000)
            need(power > b + 2 - d)
    bound = lambda b, l, delta: (b - 1 + delta) / (l + 2 - Q(1, 40000) + delta)
    need(bound(*pairs[-1], 0) == Q(72000, 3275999) > Q(2, 91))
    need(bound(*pairs[0], 1) == Q(40000, 879999) > Q(1, 22))
    for k in range(1, 250):
        unit = 6 * k + 2
        # The extra cuts avoid all three central layers.
        need({j * unit % 6 for j in (-2, -1, 1, 2)} == {2, 4})


if __name__ == "__main__":
    powers()
    n, err, ties = trial(4)
    bad, failed, _ = trial(-3)
    need(n > 1000 and ties > 0 and err == 0)
    need(failed > 0 and failed <= bad)
    print(n, "joint changes checked,", ties, "selected ties with bypasses")
    print(failed, "failures after allowing a cheap side entrance")
    print(overlap(), "gap configurations and the exponent arithmetic passed")

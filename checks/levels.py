"""Finite checks for the level certificates and the exponents in Levels."""
from fractions import Fraction as Q
from itertools import product


def require(condition):
    if not condition:
        raise ValueError("Check failed")


# A chain with two diamonds and two possible sources and destinations.
# The step cost in either orientation can have either sign.
edges = [(i, i + 1) for i in range(14)]
edges += [(3, 15), (15, 5), (9, 16), (16, 11), (17, 0), (14, 18)]
pot = [i % 2 for i in range(15)] + [0, 0, -1, 1]
free = [i for i in range(len(edges)) if i not in (4, 10, 15, 17, 18, 19)]
sources, targets = (0, 17), (14, 18)
graph = [[] for _ in pot]
for i, (x, y) in enumerate(edges):
    require(abs(pot[x] - pot[y]) <= 1)
    graph[x].append((i, y))
    graph[y].append((i, x))


def simple_paths(vertices, path):
    x = vertices[-1]
    if x in targets:
        yield path
    for i, y in graph[x]:
        if y not in vertices:
            yield from simple_paths(vertices + (y,), path + ((i, x, y),))


paths = [p for x in sources for p in simple_paths((x,), ())]
require(len(paths) == 16)


def labels(times):
    h = [10**6] * len(pot)
    for x in sources:
        h[x] = 0
    # Bellman-Ford on both orientations. No negative cycles.
    for _ in range(len(h) - 1):
        changed = False
        for i, (x, y) in enumerate(edges):
            cost = times[i]
            delta = pot[x] - pot[y]
            if h[y] > h[x] + cost + delta:
                h[y] = h[x] + cost + delta
                changed = True
            if h[x] > h[y] + cost - delta:
                h[x] = h[y] + cost - delta
                changed = True
        if not changed:
            break
    return h


def minimum_rise(times):
    # Minimum over paths of the maximum excess on a subpath.
    best = 10**6
    for p in paths:
        total = low = peak = 0
        for i, x, y in p:
            total += times[i] + pot[x] - pot[y]
            low = min(low, total)
            peak = max(peak, total - low)
            if peak >= best:
                break
        best = min(peak, best)
    return best


def minimum_total(times):
    return min(sum(times[i] + pot[x] - pot[y] for i, x, y in p) for p in paths)


def certificates():
    cases = 2 ** len(free)
    prob_mass = high2 = high3 = forced = checked = exceptions = 0
    for flags in product(range(2), repeat=len(free)):
        times = [0] * len(edges)
        for i, b in zip(free, flags):
            times[i] = 4 * b
        h = labels(times)
        price = min(h[t] for t in targets)
        require(price == minimum_total(times))
        require(max(abs(h[x] - h[y]) for x, y in edges) <= 5)
        # Exact weights for independent Bernoulli(2/3) choices.
        weight = 2 ** sum(flags)
        prob_mass += weight
        high2 += weight * (price >= 20)
        high3 += weight * (price >= 30)
        forced += weight * (minimum_rise(times) >= 5)
        used = set()
        for a in range(0, min(30, price - 9), 10):
            band = {i for i, (x, y) in enumerate(edges)
                    if a < h[x] < a + 10 and a < h[y] < a + 10}
            require(used.isdisjoint(band))
            used.update(band)
            # Zero is the worst replacement outside the band by monotonicity.
            replaced = [v if i in band else 0 for i, v in enumerate(times)]
            require(minimum_rise(replaced) >= 5)
            exceptions += int(minimum_total(replaced) < 5)
            checked += 1
    require(prob_mass == 3 ** len(free))
    require(0 < high3 < high2 < forced < prob_mass)
    for k, mass in [(2, high2), (3, high3)]:
        require(Q(mass, prob_mass) <= Q(forced, prob_mass) ** k)
    require(exceptions > 0)  # A certificate need only force a subpath.
    print(f"{cases} configurations, {checked} band certificates, "
          f"{exceptions} without a corresponding bound on the whole path.")


def powers():
    rows = [(1, 19), (Q(3, 2), Q(191, 6)), (Q(19, 10), Q(89, 2)),
            (Q(17, 8), Q(5023, 96)), (Q(14, 5), Q(799, 10))]
    for delta, val, old in [(0, Q(72000, 3275999), Q(2, 91)),
                            (Q(1, 2), Q(56000, 1879999), Q(7, 235)),
                            (1, Q(40000, 879999), Q(1, 22))]:
        candidates = [(b - 1 + delta) / (length + 2 + delta - Q(1, 40000))
                      for b, length in rows]
        require(max(candidates) == val > old)
        print(f"Area index {delta} gives {val} > {old}.")


if __name__ == "__main__":
    certificates()
    powers()

"""Finite checks for Matching crossings in a tangent section.

Enumerate directed graphs with switches, stationary chains with marks, and
the exponent examples. This checks finite steps only.
"""

from fractions import Fraction as Q
from itertools import combinations, permutations, product


def require(condition):
    if not condition:
        raise ArithmeticError("finite check failed")


def directed_paths(edges):
    def extend(path):
        if path[-1] in (4, 5):
            yield path
        else:
            for a, b in edges:
                if a == path[-1] and b not in path:
                    yield from extend(path + (b,))

    for v in (0, 1):
        yield from extend((v,))


def packing(paths):
    if any(set(p).isdisjoint(q) for p, q in combinations(paths, 2)):
        return 2
    return int(bool(paths))


def first_cut(paths):
    for k in range(3):
        for cut in combinations(range(6), k):
            if all(set(p).intersection(cut) for p in paths):
                return cut
    raise ArithmeticError("entrance cut unavailable")


def graph_check(edges):
    paths = list(directed_paths(edges))
    cut = first_cut(paths)
    require(len(cut) == packing(paths))
    pairs = {(p[0], p[-1]) for p in paths}
    rectangles = set()
    for v in cut:
        colored = [p for p in paths if next(w for w in cut if w in p) == v]
        rectangles.update(product({p[0] for p in colored}, {p[-1] for p in colored}))
    require(pairs == rectangles)

    # Signed edge costs, including both orientations between the middle vertices.
    # The cost of a cycle is nonnegative by telescoping the vertex potentials.
    phi = (3, 5, -2, 0, -4, -5)
    costs = {(v, w): (v * 2 + w) % 4 + phi[w] - phi[v] for v, w in edges}
    h = [0] * 6
    for _ in range(5):
        for (v, w), price in costs.items():
            h[w] = min(h[w], h[v] + price)
    adjusted = {(v, w): p + h[v] - h[w] for (v, w), p in costs.items()}
    require(all(p >= 0 for p in adjusted.values()))

    def price(weights, path):
        return sum(weights[arc] for arc in zip(path, path[1:]))

    listed = [next(p for p in paths if (p[0], p[-1]) == pair) for pair in sorted(pairs)]
    union = {arc for p in listed for arc in zip(p, p[1:])}
    budget = sum(price(adjusted, p) for p in listed)
    splices = 0
    for path in directed_paths(union):
        require(price(adjusted, path) <= budget)
        require(price(costs, path) == price(adjusted, path) - h[path[0]] + h[path[-1]])
        splices += int(path not in listed)
    return splices


def marks(perms):
    # Uniform stationary law on three points, with possible distinct classes.
    vertices = range(3)
    arcs = {(i, p[i]) for p in perms for i in vertices}
    reach = set(arcs)
    for _ in range(3):
        reach.update({(x, z) for x, y in reach for w, z in arcs if w == y})
    for i, j in arcs:
        require((j, i) in reach)
        require({w for v, w in reach if i == v} == {w for v, w in reach if j == v})
    mean = tilted = 0
    for p in perms:
        for i in vertices:
            j = p[i]
            shifts = [2 * (j - i) + sign * (i + 1) for sign in (-1, 1)]
            avg = Q(sum(shifts), 2)
            # Replace tanh by another bounded, strictly increasing function.
            f = [Q(d, 1 + abs(d)) for d in shifts]
            weights = [(1 + (sum(f) / 2 - x) / 4) / 2 for x in f]
            require(sum(weights) == 1 and min(weights) > 0)
            gain = sum(x * y for x, y in zip(shifts, weights))
            require(gain < avg)
            mean += avg
            tilted += gain
    require(mean == 0 and tilted < 0)
    # A cycle uses one of the negative offsets at every step.
    for i, j in arcs:
        found = False
        for extra in range(3):
            for middle in product(vertices, repeat=extra):
                path = (i, j, *middle, i)
                chain = list(zip(path, path[1:]))
                if all(e in arcs for e in chain):
                    require(sum(2 * (v - u) - u - 1 for u, v in chain) < 0)
                    found = True
        require(found)


def exponents():
    def lower(b, L, delta):
        return (b - 1 + delta) / (L + 2 + delta - Q(1, 40000))

    require(lower(1, 19, 1) == Q(40000, 879999) > Q(1, 22))
    require(lower(Q(19, 10), Q(89, 2), Q(1, 2)) == Q(56000, 1879999) > Q(7, 235))
    for j in range(1, 101):
        theta = Q(j, 100)
        t = 1 / (2 - theta)
        require(1 - t == t * (1 - theta))
        if theta >= Q(1, 2):
            require(1 - t <= Q(1, 3))


if __name__ == "__main__":
    edges = [*product((0, 1), (2, 3)), (2, 3), (3, 2), *product((2, 3), (4, 5)),
             (0, 4), (1, 5)]
    extra = sum(graph_check([e for e, b in zip(edges, flags) if b])
                for flags in product((False, True), repeat=len(edges)))
    require(extra > 0)
    chains = list(product(permutations(range(3)), repeat=2))
    for p in chains:
        marks(p)
    exponents()
    print(f"Checked {2**len(edges)} graphs, {extra} additional spliced paths, "
          f"{len(chains)} stationary chains, and rational powers.")

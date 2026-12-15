"""Finite checks for Compass. Use Python 3 and the standard library.

These check deterministic comparisons in finite models, not the estimates for
a random lattice at large distances.
"""
from itertools import product, permutations


def completion():
    # Paths pass in turn through two anchor levels and two interior levels.
    # An additional diagonal edge bypasses both interior levels.
    # Costs below are excesses. The actual field has a single very fast
    # interior crossing. All distances on anchor connections are 0 or 1.
    paths = list(product(range(2), repeat=4))
    checked = ties = changed = sharp = 0
    for bits in product(range(2), repeat=8):
        left, right = bits[:4], bits[4:]
        for pa, pb, sa, sb in product((0, 3), repeat=4):
            prefix, suffix = (pa, pb), (sa, sb)
            before = (0, 1, 0, 1)
            after = (-12, 0, -11, -10)

            def cost(p, middle):
                u, a, b, v = p
                return (prefix[u] + left[2*u+a] + middle[2*a+b] +
                        right[2*b+v] + suffix[v])

            old = min(min(cost(p, before) for p in paths),
                      min(prefix) + 1 + min(suffix))
            new = min(cost(p, after) for p in paths)
            assert new <= old - 12 + 3
            assert new < min(prefix) + 1 + min(suffix)
            winners = [p for p in paths if cost(p, after) == new]
            ties += len(winners) > 1
            for u, a, b, v in winners:
                arc = after[2*a+b]
                assert new - arc >= old - 3
                assert arc <= -12 + 6
                checked += 1
                changed += arc > -12
                sharp += arc == -10
    assert min(ties, changed, sharp) > 0
    return checked, ties, changed


def colors(n):
    sites = [(i, j) for i in range(n+1) for j in range(n+1-i)]
    index = {x: j for j, x in enumerate(sites)}
    options = [[k for k, a in enumerate((i, j, n-i-j)) if a]
               for i, j in sites]
    triangles = []
    for i, j in sites:
        if i+j < n:
            triangles.append((index[i, j], index[i+1, j], index[i, j+1]))
        if i+j < n-1:
            triangles.append((index[i+1, j], index[i, j+1], index[i+1, j+1]))
    assert len(triangles) == n**2
    checks = 0
    for labels in product(*options):
        count = sum(len({labels[a], labels[b], labels[c]}) == 3
                    for a, b, c in triangles)
        assert count % 2 == 1
        checks += 1
    return checks


def merging():
    # Ladder. Signed sums of distinct powers of three encode the two
    # edge sets after cancellation. Positive unit costs supply a control.
    edges = [(0, 1), (1, 2), (3, 4), (4, 5), (0, 3), (1, 4), (2, 5)]
    sites = range(6)
    routes = {}

    def extend(path):
        routes.setdefault((path[0], path[-1]), []).append(path)
        for u, v in edges:
            if path[-1] in (u, v) and (z := u+v-path[-1]) not in path:
                extend(path + (z,))

    for x in sites:
        extend((x,))

    def test(weights):
        d = {e: w for e, w in zip(edges, weights)}
        def price(path):
            return sum(d[min(u, v), max(u, v)]
                       for u, v in zip(path, path[1:]))

        best = {k: min(v, key=lambda p: (price(p), p))
                for k, v in routes.items()}
        failures = repeats = 0
        for x, y in permutations(sites, 2):
            seen = {}
            for z in sites:
                p, q = best[x, z], best[y, z]
                merge = next(u for u in p if u in q)
                assert p[p.index(merge):] == q[q.index(merge):]
                diff = price(p)-price(q)
                if diff in seen:
                    repeats += 1
                    failures += seen[diff] != merge
                seen[diff] = merge
        return repeats, failures

    repeats = 0
    for w in permutations(3**k for k in range(len(edges))):
        n, errors = test(w)
        assert errors == 0
        repeats += n
    control = test([1]*len(edges))[1]
    assert repeats and control
    return repeats, control


if __name__ == "__main__":
    print("Minimizers, instances with ties, noncentral winners", completion())
    print("Sperner labelings on triangles", sum(colors(n) for n in range(1, 5)))
    print("Repeated differences and control failures", merging())

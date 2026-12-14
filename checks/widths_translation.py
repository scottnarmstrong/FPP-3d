"""Independent finite tests for Proposition 4.3 of widths.
Exact enumeration with nonnegative integer two-level weights,
two competing families, odd delay, and no tie assumption within a family.
A translate is a graph automorphism moving each vertex by one edge.
"""

from collections import Counter
from itertools import pairwise, product


def cycle(n):
    return (
        list(range(n)),
        [(i, (i + 1) % n) for i in range(n)],
        [(i + 1) % n for i in range(n)],
    )


def prism():
    V, E, D = cycle(3)
    return (
        list(range(6)),
        E + [(u + 3, v + 3) for u, v in E] + [(u, u + 3) for u in V],
        D + [j + 3 for j in D],
    )


def check(V, E, step, sizes, delay):
    src = [{0: 2, 1: 4}, {V[-1]: 0, V[len(V) // 2 - 1]: 2}]
    end = {v: 2 * abs(len(V) // 2 - v) for v in V}
    ends = {frozenset(e): i for i, e in enumerate(E)}
    neighbors = [{u + v - x for u, v in E if x in (u, v)} for x in V]
    close = [
        set.union({v}, neighbors[v], *(neighbors[u] for u in neighbors[v])) for v in V
    ]
    # Expand all first offers on the translated set by arbitrary fixed costs.
    g1 = {v: 2 * ((v + 1) % 3) for v in map(step.__getitem__, src[0])}
    g1.update(src[0])

    def explore(w, extended=False):
        tentative = {}
        for i, G in enumerate([g1 if extended else src[0], src[1]]):
            for v, h in G.items():
                a = (h + i * delay, i, (v,))
                if v not in tentative or a < tentative[v]:
                    tentative[v] = a
        done = {}
        assigned = {}
        read = []
        proposal = {}
        while tentative:
            v = min(tentative, key=lambda v: (tentative[v], v))
            h, i, path = tentative.pop(v)
            done[v] = h, i, path
            assigned[v] = i
            for u in sorted(neighbors[v] - done.keys()):
                j = ends[frozenset((v, u))]
                target = ends[frozenset((step[v], step[u]))] if i == 0 else j
                read.append((j, i, target))
                proposal.setdefault(target, w[j])
                a = (h + w[j], i, path + (u,))
                if u not in tentative or a < tentative[u]:
                    tentative[u] = a
        return (
            min((d + end[u], i, path) for u, (d, i, path) in done.items()),
            assigned,
            read,
            proposal,
        )

    fields = list(product(sizes, repeat=len(E)))
    lifted = {w: explore(w, True)[0][0] for w in fields}
    law = Counter()
    moved = coll = discards = costly = 0
    lhs = rhs = 0
    for w in fields:
        (val, t, path), tags, read, assigned = explore(w)
        assert all(tags[v] == t for v in path)
        assert len(read) == len(E)
        for j, i, k in read:
            alt = list(w)
            alt[j] = sum(sizes) - alt[j]
            assert (
                explore(alt)[2][: read.index((j, i, k)) + 1]
                == read[: read.index((j, i, k)) + 1]
            )
        open_sites = sorted(set(range(len(E))) - assigned.keys())
        count = sum(any(tags[v] != t for v in close[u]) for u in path[:-1])
        moved += int(t == 0)
        coll += bool(open_sites)
        dst = [step[v] if t == 0 else v for v in path]
        change = 0 if t else g1[dst[0]] - src[0][path[0]] + end[dst[-1]] - end[path[-1]]
        covered = {}
        hits = 0
        for j, i, k in read:
            covered.setdefault(k, j)
        for u, v, j, k in zip(path, path[1:], dst, dst[1:]):
            if covered[ends[frozenset((j, k))]] != ends[frozenset((u, v))]:
                assert any(tags[y] != t for y in close[u])
                hits += 1
        assert hits <= count
        discards += hits
        for fill in product(sizes, repeat=len(open_sites)):
            new = assigned | dict(zip(open_sites, fill))
            arr = tuple(new[i] for i in range(len(E)))
            copies = 2 ** (len(E) - len(open_sites))
            law[arr] += copies
            translated = sum(new[ends[frozenset((j, k))]] for j, k in pairwise(dst))
            old = sum(w[ends[frozenset((j, k))]] for j, k in pairwise(path))
            assert translated - old <= max(sizes) * hits
            costly += translated > old
            assert lifted[arr] - val <= change + max(sizes) * count
            lhs += (lifted[arr] - val) * copies
            rhs += (change + max(sizes) * count) * copies
    assert len(law) == len(fields) and set(law.values()) == {len(fields)}
    assert lhs <= rhs
    print(
        len(E),
        "edges, weights",
        sizes,
        "delay",
        delay,
        "fields",
        len(fields),
        "wins",
        moved,
        "collisions",
        coll,
        "lost path copies",
        discards,
        "path cost increases",
        costly,
        "PASS",
    )
    return costly


if __name__ == "__main__":
    assert (
        sum(
            check(*G, w, q)
            for G in [prism(), cycle(7)]
            for w in [(0, 4), (2, 6)]
            for q in (-1, 1, 3, 7)
        )
        > 0
    )

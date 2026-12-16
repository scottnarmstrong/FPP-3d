"""Finite checks for Changing the edge law. No infinite-volume claim is tested."""

from fractions import Fraction
from heapq import heappop, heappush
from itertools import product
from math import comb


def ladder_paths():
    vertices = list(product(range(3), range(2)))
    bonds = [(a, b) for a in vertices for b in vertices if a < b
             and sum(abs(i-j) for i, j in zip(a, b)) == 1]
    paths = []

    def walk(v, visited, used):
        if v == (2, 1):
            paths.append(used)
            return
        for i, (a, b) in enumerate(bonds):
            if v in (a, b):
                w = b if v == a else a
                if w not in visited:
                    walk(w, visited | {w}, used | {i})

    walk((0, 0), {(0, 0)}, set())
    return paths, len(bonds)


def check_switches():
    paths, n = ladder_paths()
    assert n == 7
    # F = (delta_0 + delta_2)/2, G = delta_1. Integrate in s exactly.
    difference = Fraction(0)
    integral = Fraction(0)
    tests = 0
    for times in product(range(3), repeat=n):
        costs = [sum(times[i] for i in p) for p in paths]
        opt = min(costs)
        winners = [p for p, c in zip(paths, costs) if c == opt]
        if 1 not in times:
            difference -= Fraction(opt, 2**n)
        if all(x == 1 for x in times):
            difference += opt
        for b in range(n):
            u = min(c-times[b] for p, c in zip(paths, costs) if b in p)
            v = min(c for p, c in zip(paths, costs) if b not in p)
            a = v-u
            assert (times[b] <= a) == any(b in p for p in winners)
            assert (times[b] < a) == all(b in p for p in winners)
            # H(alpha) = 1/2 for alpha = 1, zero for all other integers.
            # Sum once over all environments outside b.
            if times[b] == 0 and a == 1:
                k = times.count(1)
                integral += Fraction(1, 2 * 2**(n-1-k) * n * comb(n-1, k))
            tests += 1
    assert integral == difference > 0
    print(f"{tests} strict and weak price tests, exact integrated difference {difference}")


def edge(a, b):
    return min(a, b), max(a, b)


def rectangle(width, height, bottom, top):
    # Times given on the two monotone routes with the final bottom
    # edge omitted. Guards everywhere else, including outside the box
    # of the routes. Compare the free and forbidden prices by Dijkstra.
    first = [(i, 0) for i in range(width+1)] + [(width, j) for j in range(1, height+1)]
    second = [(0, j) for j in range(height+1)] + [(i, height) for i in range(1, width+1)]
    times = {}
    for route, values in ((first, bottom), (second, top)):
        for v, w, t in zip(route, route[1:], values):
            times[edge(v, w)] = t
    special = edge(first[-2], first[-1])
    left, right = (-3, 0), (width+3, height)
    for i in range(3):
        times[edge((-i-1, 0), (-i, 0))] = i+1
        times[edge((width+i, height), (width+i+1, height))] = i+1

    def shortest(charge):
        queue, dist = [(0, left)], {left: 0}
        while queue:
            s, site = heappop(queue)
            if s != dist[site]:
                continue
            if site == right:
                return s
            i, j = site
            for z in [(i+1, j), (i-1, j), (i, j+1), (i, j-1)]:
                if not (-4 <= z[0] <= width+4 and -1 <= z[1] <= height+1):
                    continue
                b = edge(site, z)
                if b == special and charge is None:
                    continue
                t = s+(charge if b == special else times.get(b, 7))
                if dist.get(z, t+1) > t:
                    dist[z] = t
                    heappush(queue, (t, z))
        raise AssertionError("no crossing")

    assert shortest(None) == 12+sum(top)
    assert shortest(0) == 12+sum(bottom)
    assert shortest(sum(top)-sum(bottom)) == shortest(None)


def check_rectangles():
    count = 0
    # Guard 7, ordinary costs 3 or 4, special price up to 8, including
    # prices on either side of the support and above the guard value.
    for width, height in ((2, 2), (3, 2), (3, 3)):
        l = width+height
        for row in product((3, 4), repeat=2*l-1):
            bottom, top = row[:l-1], row[l-1:]
            if 0 <= sum(top)-sum(bottom) <= 8:
                rectangle(width, height, bottom, top)
                count += 1
    print(f"{count} rectangular route comparisons")


if __name__ == "__main__":
    check_switches()
    check_rectangles()

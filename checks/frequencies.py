"""Finite checks for the local hidden changes in Frequencies.

All distances in this check are integers. The tests concern finite examples
and give no verification of the probabilistic inputs or the limiting claims.
"""
from heapq import heappush, heappop
from itertools import product
from math import gcd


def distances(graph, source):
    costs = {source: 0}
    todo = [(0, source)]
    while todo:
        cost, x = heappop(todo)
        if costs[x] != cost:
            continue
        for y, t in graph[x].items():
            if y not in costs or cost + t < costs[y]:
                costs[y] = cost+t
                heappush(todo, (cost+t, y))
    return costs


def box_test(d, a, b):
    diff = b-a
    k = (2*a+diff-1)//diff
    assert k >= 2 and 0 < k*diff-2*a < diff
    padding = 6+k
    origin = (0,)*(d-1)
    row = lambda j: (j,)+origin
    lane = lambda j: (j, 1)+(0,)*(d-2)
    lo, hi = -padding, padding+k
    left, right = row(lo), row(hi)
    vertices = list(product(range(lo, hi+1), *[range(-2, 3)]*(d-1)))
    old = {x: {} for x in vertices}
    new = {x: {} for x in vertices}
    switch = (k-1)//2
    lane_sites = {lane(j) for j in range(k+1)}
    ports = {(row(j), lane(j)) for j in (0, k)}
    for x in vertices:
        for i in range(d):
            y = x[:i] + (x[i]+1,) + x[i+1:]
            if y not in old:
                continue
            t = a
            if i == 0 and (x[0] == switch or
                           x[1:] == origin and 0 <= x[0] < k):
                t = b
            old[x][y] = old[y][x] = t
            if (x, y) == (lane(switch), lane(switch+1)):
                assert t == b
                t = a
            elif (x in lane_sites) != (y in lane_sites) and (x, y) not in ports:
                assert t == a
                t = b
            new[x][y] = new[y][x] = t
    row_time = (hi-lo)*a+k*diff
    assert distances(old, left)[right] == row_time
    assert distances(new, left)[right] == row_time-(k*diff-2*a)
    # Removal of the switch spoils every improvement.
    x, y = lane(switch), lane(switch+1)
    new[x].pop(y)
    new[y].pop(x)
    assert distances(new, left)[right] == row_time
    # A hypothetical competitor might start and finish anywhere. It
    # cannot gain more than the claimed amount from crossing the lane.
    new[x][y] = new[y][x] = a
    for u in [left, right, row(0), row(k), row(switch), lane(0), lane(k)]:
        before, after = distances(old, u), distances(new, u)
        if u not in lane_sites:
            assert max(before[v]-after[v] for v in vertices if v not in lane_sites) <= k*diff-2*a


def span_test():
    count = 0
    for a in range(1, 120):
        for b in range(a+1, 5*a+2):
            diff = b-a
            if 2*a % diff == 0:
                move = diff
            elif diff > 2*a:
                move = 2*a
            else:
                move = ((2*a+diff-1)//diff)*diff-2*a
            assert move > 0 and gcd(move, diff) == gcd(2*a, diff)
            count += 1
    return count


if __name__ == "__main__":
    cases = 0
    for d in (2, 3):
        for a in range(2, 11):
            for b in range(a+1, 3*a):
                if 2*a % (b-a):
                    box_test(d, a, b)
                    cases += 1
    print(cases, "rectangle tests and", span_test(), "span tests passed")

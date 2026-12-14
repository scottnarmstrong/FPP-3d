"""Finite path checks for Section 5 of Planes. Run without -O.

A 4 by 3 undirected grid, with depths 4x + 3y in units of 1/5,
models crossings perpendicular to a non-coordinate direction.
Checks admissibility after extension, including loop erasure.
Checks a failure if one allows arbitrary length in the added segment.
Only the path restriction is being tested.
"""
from functools import lru_cache


def depth(v):
    x, y = v
    return 4*x + 3*y


@lru_cache(None)
def paths(start, finish):
    if start == finish:
        return [(start,)]
    return list(extensions((start,), finish))


def extensions(path, finish):
    if path[-1] == finish:
        yield path
        return
    x, y = path[-1]
    for v in [(x+1, y), (x, y+1), (x-1, y), (x, y-1)]:
        if v not in path and 0 <= v[0] <= 3 and 0 <= v[1] <= 2:
            yield from extensions(path + (v,), finish)


def erase(path):
    stack = []
    for v in path:
        if v in stack:
            stack = stack[:stack.index(v) + 1]
        else:
            stack.append(v)
    return tuple(stack)


def admissible(path, level, buffer, multiplier):
    d = depth(path[-1])
    return max(map(depth, path)) <= level + 5 and all(
        5*(len(path)-1-j) <= multiplier*(d-depth(v)+buffer)
        for j, v in enumerate(path)
    )


def main():
    # A small buffer allows exhaustive enumeration of saturation examples.
    total = loops = failures = backsteps = 0
    for level in (4, 6, 8, 10):
        for later in (12, 14, 16, 18):
            for original in paths((0, 0), (3, 2)):
                a = next(j for j, v in enumerate(original) if depth(v) >= level)
                b = next(j for j, v in enumerate(original) if depth(v) >= later)
                if a >= b:
                    continue
                piece = original[a:b+1]
                for multiplier in (2, 3):
                    for buffer in (2, 5, 10):
                        if not admissible(piece, later, buffer, multiplier):
                            continue
                        for prefix in paths((0, 0), original[a]):
                            if not admissible(prefix, level, buffer, multiplier):
                                continue
                            joined = prefix + piece[1:]
                            result = erase(joined)
                            assert result[0] == original[0] and result[-1] == original[b]
                            assert len(set(result)) == len(result)
                            ok = admissible(result, later, buffer, multiplier)
                            if 5*(b-a) > multiplier*(depth(original[b])-depth(original[a])):
                                failures += not ok
                                continue
                            assert ok
                            total += 1
                            loops += len(result) != len(joined)
                            backsteps += any(depth(v) < depth(u) for u, v in zip(piece, piece[1:]))
    assert total and loops and failures and backsteps
    print(f"valid joins {total}, loop erasures {loops}, segments with backsteps {backsteps}")
    print(f"failures without the segment inequality {failures}")


if __name__ == "__main__":
    main()

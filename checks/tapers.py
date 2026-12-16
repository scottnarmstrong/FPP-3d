"""Finite checks for Tapers. These do not test the asymptotic probability estimates."""
from itertools import product


def height(argument):
    return 1 << (argument-1).bit_length()


def cap(position, full, floor, distance):
    if 6*position < full or 6*position > 5*full:
        return height(full)
    return height(min(full, max(floor, distance)))


def ordered_caps():
    # Use integer arguments to L, rounding upwards before taking logarithms.
    count = 0
    full = 12288
    for gap, h, k, mesh in product((528, 1072, 1984), (1, 4), (2, 7), (1, 2, 3)):
        left = full//2 - gap//2
        right = left + gap
        d = 2 ** (gap.bit_length()-1)
        cut = left + gap*mesh//4
        for z in range(full+1):
            a = cap(z, full, 20*h, abs(left-z))
            b = cap(z, full, 20*k, abs(right-z))
            common = cap(z, full, 1, max(abs(cut-z)-5*d, 0))
            assert common <= min(a, b) <= max(a, b) <= height(full)
            if abs(z-left) <= d//4:
                assert a <= b
            if abs(z-right) <= d//4:
                assert b <= a
            if abs(z-left) >= 40*h:
                assert a == cap(z, full, 40*h, abs(left-z))
            count += 1
    return count


def walks():
    # Four two-vertex layers, independent alternatives between layers.
    return [[x[i]*2+x[i+1]+4*i for i in range(3)]
            for x in product((0, 1), repeat=4)]


def lifting():
    paths = walks()
    count = 0
    for raw in product((1, 3), repeat=12):
        # A lower cap only on the middle four edges.
        low = [min(2, x) if 4 <= i < 8 else x for i, x in enumerate(raw)]
        u = [sum(low[e] for e in p) for p in paths]
        v = [sum(raw[e] for e in p) for p in paths]
        for k in (0, 1):
            a = [i for i in range(len(u)) if u[i] <= min(u)+k]
            if not all(u[i] == v[i] for i in a):
                continue
            assert min(u) == min(v)
            assert a == [i for i in range(len(v)) if v[i] <= min(v)+k]
            # Every large-slack test from above is still valid below.
            assert all(x-min(u) <= y-min(v) for x, y in zip(u, v))
            count += 1
    return count


if __name__ == "__main__":
    print(ordered_caps(), "position comparisons,", lifting(), "lifting tests.")

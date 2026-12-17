"""Small exact checks for Arcs. These do not test the probability bounds."""

from fractions import Fraction as Q
from itertools import product


def dot(x, y):
    return sum(a * b for a, b in zip(x, y, strict=True))


def changes(times, step):
    return [(times[(j + step) % len(times)] - t,
             times[(j - step) % len(times)] - t)
            for j, t in enumerate(times)]


def check_circle(times, step):
    # The doubled arc. This includes degenerate samples with zero variance.
    plus, minus = zip(*changes(times, step))
    doubled, _ = zip(*changes(times, 2 * step))
    var = dot(plus, plus)
    cov = dot(plus, minus)
    assert sum(plus) == sum(minus) == 0
    assert var == dot(minus, minus)
    assert dot(doubled, doubled) == 2 * var - 2 * cov


def check_junction(times, v):
    # Three independent uniform angles. Sum over the product space.
    coef = (sum(v), -v[0], -v[1])
    inc = changes(times, 1)
    plus, minus = zip(*inc)
    y = [tuple(dot(coef, col) for col in zip(*triple))
         for triple in product(inc, repeat=3)]
    p, m = zip(*y)
    assert sum(p) == sum(m) == 0
    factor = dot(coef, coef) * len(times) ** 2
    assert dot(p, p) == dot(m, m) == factor * dot(plus, plus)
    assert dot(p, m) == factor * dot(plus, minus)


def check_powers():
    # Compute in logarithms for the model power a(n) = n^chi.
    for chi in (Q(1, 22), Q(7, 29), Q(1, 4), Q(1, 3)):
        xi = (1 + chi) / 2
        alpha = chi / xi
        assert alpha / (2 - alpha) == chi
        doubled = 2 * alpha
        assert doubled / (4 - doubled) == chi
        power = 1 - alpha
        assert power == (1 - chi) / (1 + chi)
        for log_r, log_k in product(range(10, 21), range(9)):
            log_t = (log_r - log_k) / xi
            log_s = log_t + log_k
            log_height = log_k + chi * log_t
            assert 2 * log_r - log_s == log_height
            assert log_height - log_r * alpha == log_k * power
        if chi == Q(7, 29):
            assert doubled == Q(7, 9)
            assert 1 / power == Q(18, 11)
        if chi == Q(1, 4):
            assert doubled == Q(4, 5)
            assert 1 / power == Q(5, 3)
    assert Q(22, 23) < Q(47, 48) < Q(99, 100)
    assert Q(25, 36) < Q(7, 10)
    assert Q(25, 18) < Q(7, 5) < Q(17, 12) < Q(3, 2)


if __name__ == "__main__":
    check_powers()
    count = 0
    for n in range(3, 8):
        for times in product((-1, 0, 2), repeat=n):
            for step in range(1, n):
                check_circle(times, step)
                count += 1
    for times in ((0, 0, 0), (1, 3, 1, 0), (2, 1, 0, 3, 7)):
        for v in product(range(-2, 3), repeat=2):
            check_junction(times, v)
    print(f"Arcs passed {count} circle tests, 75 junction tests and the power checks.")

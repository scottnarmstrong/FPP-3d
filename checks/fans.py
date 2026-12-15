"""Check the profile normalizations and exponents in Slow passage and the cost of a slope.

Run with Python 3 and mpmath. These arithmetic checks do not test the
probabilistic hypotheses or estimate a fluctuation exponent from data.
"""
from fractions import Fraction
from mpmath import mp

mp.dps = 36


def close(x, y):
    assert mp.almosteq(x, y, abs_eps=mp.mpf('1e-27')), (x, y)


def constant(p):
    q = 1 / (p - 1)
    length = mp.sqrt(2 * q * (1 - q)) / mp.beta(p / 2, mp.mpf('0.5'))
    k = 2 * (1 - q) * length ** (2 * q)
    return mp.pi * length**2 * (1 - q) ** (p - 1) / (p + 1), length, k


def check_profile(p):
    # Integrate the increasing half in the variable R/L = sin(theta)^(p-1).
    # All endpoint singularities cancel before numerical integration.
    cost, length, k = constant(p)
    q = 1 / (p - 1)
    duration_factor = length ** (1 + q) / mp.sqrt(q * k)
    amplitude = k * length ** (-2 * q) / 2
    raw = lambda r, f: mp.quad(
        lambda t: mp.sin(t)**r * f(t), [0, mp.pi / 2])
    volume = 2 * duration_factor * raw(p - 1, lambda _: 1)
    mean = 2 * duration_factor * amplitude * raw(p - 3, lambda _: 1)
    action = duration_factor * k / q * length ** (-2*q) * raw(
        p - 3, lambda t: mp.cos(t)**2)
    close(volume, 1)
    close(action, 1)
    close(mean, 1)
    radial = mp.quad(lambda u: mp.pi * (1-u)**p, [0, 1])
    energy = 2 * duration_factor * length**2 * amplitude**p * radial * raw(
        p - 3, lambda _: 1)
    close(energy, cost)
    for i in range(6):
        z2 = mp.mpf(i) / 5
        close(z2 * action + (1 - z2) * mean, 1)
        close(p / mp.pi / length**2 * (1 - z2)**(p-1),
              p / (p+1) / cost * (amplitude * (1-z2))**(p-1))
    return cost


def main():
    chi = Fraction(7, 29)
    predicted = 3 / (1 - chi) - 1
    assert predicted == Fraction(65, 22)
    assert 3 - (predicted + 1) / 2 == Fraction(45, 44)
    assert 3 / (1 - Fraction(1, 4)) - 1 == 3
    target = mp.mpf(65) / 22
    # In the singular integral below choose p >= 5/2, or use a
    # power substitution at zero to obtain the desired accuracy.
    for p in (mp.mpf('2.8'), target, mp.mpf(3), mp.mpf('3.45')):
        c = check_profile(p)
        print(f"p = {mp.nstr(p, 14)}   C = {mp.nstr(c, 21)}")
    assert str(constant(target)[0]).startswith('0.03894991496')
    close(constant(mp.mpf(3))[0], 1 / (8 * mp.pi))
    values = [constant(2 + mp.mpf(k) / 1000)[0] for k in range(1, 1501)]
    assert all(x < y for x, y in zip(values, values[1:]))
    print("All checks passed.")


if __name__ == "__main__":
    main()

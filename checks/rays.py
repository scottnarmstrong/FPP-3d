"""Exact finite checks of deterministic steps in Stationary profiles.

The checks concern a minimum over a common site, the envelope at
calibrated sites, and the two time windows used in the density proof.
They do not construct a directed scaling limit.
"""
from fractions import Fraction
from itertools import product


def profiles():
    sites = range(2)
    matrices = list(product(range(3), repeat=4))
    trials = gates = ties = 0
    for A, B in product(matrices, repeat=2):
        price = {(x, z): [A[2*x+i]+B[2*i+z] for i in sites]
                 for x, z in product(sites, repeat=2)}
        d = {key: min(values) for key, values in price.items()}
        common = [i for i in sites if all(values[i] == d[key]
                                          for key, values in price.items())]
        for g in [(0, -2), (0, 0), (0, 3)]:
            # g is the price at the remote site z.
            f = [min(d[x, z]+g[z] for z in sites) for x in sites]
            h = [min(B[2*i+z]+g[z] for z in sites) for i in sites]
            assert all(f[x] == min(A[2*x+i]+h[i] for i in sites) for x in sites)
            active = [i for i in sites if any(f[x] == A[2*x+i]+h[i] for x in sites)]
            # Keep one remote endpoint for each active middle site.
            reps = {next(z for z in sites if h[i] == B[2*i+z]+g[z]) for i in active}
            assert f == [min(d[x, z]+g[z] for z in reps) for x in sites]
            if common:
                for i in common:
                    assert f[1]-f[0] == A[2+i]-A[i]
                    assert all(f[1]-f[0] == d[1, z]-d[0, z] for z in sites)
                gates += 1
            ties += int(any(u == v for u, v in price.values()))
            trials += 1
    assert 0 < gates < trials and ties > 0
    print(trials, "envelopes,", gates, "with a common site,", ties, "with ties")


def windows():
    count = 0
    previous = []
    for j in range(1, 21):
        s = Fraction(1, 8**j)
        cuts = [-1, -6*s, -4*s, -3*s, -s, 0]
        pieces = list(zip(cuts, cuts[1:]))
        current = [pieces[1], pieces[3]]
        def apart(left, right):
            return left[1] <= right[0] or right[1] <= left[0]
        assert all(apart(a, b) for a, b in product(current, previous))
        # Flags for the incoming profile and the five time pieces.
        for flags in product([0, 1], repeat=6):
            if any(flags):
                bad = [p for p, flag in zip(pieces, flags[1:]) if flag]
                assert flags[0] or any(apart(p, w) for p in bad for w in current)
                count += 1
        previous.extend(current)
    print(count, "nonempty sets of exceptions assigned an exterior window")


if __name__ == "__main__":
    profiles()
    windows()

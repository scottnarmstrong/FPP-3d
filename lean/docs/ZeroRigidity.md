# Zero-temperature pressure and rigidity of a nonnegative correction

For a nonnegative slice, dominated convergence in the jump weights gives pressure at zero cost. If the slice dominates the kinetic cost, a zero jump is a constant chord. Its displacement label lies in a fixed bounded set. The zero-pressure bound therefore gives a fixed positive lower bound for a zero chord in the starting cell.

Such a chord over a doubled interval forces a zero chord in each of two independent copies. Iterating and comparing with the fixed lower bound forces the single-step probability to be one. Shrinking the cell gives a zero origin cost almost surely. The proof uses only composition, translation and shear symmetries, independence of time intervals, and pressure, collected in `CompositionLaw`.

At the normalized unit step the zero law contradicts the exponential normalization. The resulting negative event propagates to all longer steps by concatenation and to shorter steps by repeated doubling. The theorem `FPP3.continuum_moment_limit` combines the resulting slice properties with all fixed exponential parameters on compact ranges of durations.

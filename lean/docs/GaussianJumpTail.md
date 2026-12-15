# Gaussian domination in the label

For a fixed rational time step, cell size and Laplace parameter,
`gaussian_jump_tail` gives positive constants `c,K` such that every late
record and every jump label `k` satisfy
`recordJumpWeight(k) ≤ K exp(-c |k|²)`.

On moderate jumps, curvature of the physical distance supplies a quadratic
penalty in the label. The free-endpoint exponential is bounded by the
resulting Gaussian factor times the exponential of the physical box error.
The exact translation transfers the latter random factor to a translated
environment, whose law is unchanged. The arbitrary-parameter uniform box
estimate controls its expectation. Outside the moderate range the weight
is zero.

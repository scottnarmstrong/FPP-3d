# Passing jump expectations to the weak limit

The general lemma `nonnegative_convergence` caps a nonnegative continuous
observable at height `1/ε`. If its square is dominated by a function
of expectation at most `K`, the truncation changes each expectation
by at most `εK`. Capped expectations converge by weak convergence.
For observations on the rational skeleton, the upper bound for the
dominating function passes to the limit by the nonnegative expectation
lemma.

At a fixed label, the jump reward with twice the parameter dominates
the square with equality. Its expected value is uniformly bounded,
so `jump_mean_convergence` proves that the finite-record pressure weight
tends to the expected free jump reward of the limiting field.

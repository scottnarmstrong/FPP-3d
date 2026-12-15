# A finite-chain pressure inequality

The generic theorem `row_pressure` concerns finitely many independent rows
and a finite set of candidate paths through the integer transverse lattice.
For each deterministic candidate the expected row weights are bounded by
a nonnegative summable function of the corresponding increment. Assume
that almost surely some candidate has product at least `exp A`, and that
the mean of `A` is at least `-Nδ` for `N` steps. Then the sum of the
increment weights is at least `exp(-δ)`.

An exponential tangent inequality gives the lower bound on the expected
product without preassuming an exponential moment. The upper bound sums
over all paths and factors the expectation by independence along each
deterministic candidate. The increment map is injective, so summing over
all increment lists gives the Nth power of a single sum. This is the
finite-chain part of the pressure argument. The geometric path witnesses
and the passage to the limit are separate steps.

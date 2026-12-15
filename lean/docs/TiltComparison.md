# Moving endpoints in probability

`moving_record` applies the scale-uniform endpoint modulus of the record
fields to any deterministic pair of converging endpoints with positive
limiting duration. The difference between the moving and fixed record values
converges to zero in probability.

For a measure-preserving change at each record, the same convergence holds
after precomposition. This uses the inequality for outer measures of
preimages, without assuming the full modulus event measurable. The moving
Euclidean excess converges deterministically. Combining the two estimates
with exact transport of the Euclidean errors proves `record_tilt_comparison`.
For every fixed time pair and spatial pair, the shifted kinetic correction
in the tilted environment differs from the original correction by a term
tending to zero in probability.

Passing jointly to the distributional limit requires identifying laws on
the continuous slice space from evaluation vectors.

# Compact minimizing windows in directed coordinates

`record_tubes` fixes a bounded range of positive durations and a spatial
endpoint bound $B$. For all sufficiently late records and each pair
of times in that range, a single nonnegative random variable $U$ on
a fixed exponential scale bounds $\|z\|^2$ for every minimizing crossing
$z$, simultaneously over all intermediate times and both endpoints
in the ball of radius $B$.

`record_confinement` gives the corresponding Gaussian tail bound.
`record_crossing_failure` combines this bound with exact composition.
Outside a set of outer measure at most $2\exp(-H^2/C)$, every such split
has a minimizing crossing in the closed ball of radius $H$.

The proof embeds each spatial ball into a rectangular box lying in its
time plane. It applies the physical estimate in an axially translated
frame, converts the width at the step length to the record width,
and uses the exact equivalence between a directed minimizing crossing
and equality in the physical triangle inequality.

# Uniform stability under arbitrary endpoint prices

Theorem `record_stability` proves the stability estimate in *Braids*
for the rational-time formalization. Fix $0<\rho\le 1/3$, a compact
range of positive lengths, a position bound $B$ strictly less than the
constraint radius $D$, an action upper bound $H$, and positive
$\delta,\ell,\varepsilon$. There is a common $\tau>0$ for all record
laws, all rational intervals in the length range and all continuous
joint endpoint prices. On the good event, any two paths of action at
most $H$ and slack at most $\tau$ inside the smaller ball have distance
less than $\delta$ at every rational time. Their closed graphs intersect
on every rational subinterval of length at least $\ell$.

The endpoint price is a continuous function on the ambient endpoint
space, tested only on the constrained ball. It may be measurable in
the joint exterior, which includes the data outside the time slab and
spatial action data beyond any larger concentric ball. The estimate
holds with this conditioning. For every exterior event $A$,

$$
\mathbb P(A\cap\{\text{failure}\})\le\varepsilon\mathbb P(A).
$$

### From the finite mesh to meetings

On a deterministic envelope event, `action_subinterval_bound` bounds
every subinterval action and `action_holder` gives a common square-root
modulus. A finite time mesh therefore suffices to extend agreement of
the chord residuals to the full interval. Once the tracks are close
modulo an affine function, the affine coincidence bound forces a
meeting in every interval from a fixed finite catalogue. Every long
enough subinterval contains one of these intervals. Every time is
near a meeting, so the same square-root modulus gives the desired
diameter. The catalogue precedes the choice of affine tolerance.
Translation gives uniformity in the time origin.

### Conditioning

Theorem `interior_independence` uses local lowering on each decreasing
interior event. These events are closed under finite intersection, so
the sigma algebra they generate is independent of the joint exterior.

The event `priceFailure` is measurable in the price and the interior
data and agrees almost surely with the variational failure. For each
path and action budget, near optimality is tested against every
rational level admitting a competitor. A compact exhaustion of the
path and budget spaces and the countable tests in
`CompactObservation.all` give measurable pair witnesses. Positive
rational graph gaps detect disjointness. Finally,
`independent_info_sections` integrates the deterministic-price bound
with the exterior fixed. No measurable choice of an optimizing path
is used.

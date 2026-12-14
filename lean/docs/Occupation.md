# Good occupation by near-minimizing paths

This proof supplies the good-field length needed by
[the Gaussian collision estimate](GaussianCollision.md).
It implements the separated-sample argument in the local estimates of
[Forecasts](../../papers/forecasts-v1/forecasts.tex) using a finite mesh.

## Uniform estimate

[UniformOccupation](../FPP3/Prism/UniformOccupation.lean) proves the
following statement on the actual three-dimensional white-noise space.
Fix $0<a\le b$ and a smooth kernel supported in the unit ball. There
exist $R\ge 0$, $\beta>0$ and $r_0\ge 1$ such that for every endpoint
$y$ and $r_0\le r\le \|y\|$, one measurable exceptional set has
probability at most

$$
\left\lceil 3\left(1+\frac{b\|y\|+1}{a}\right)\right\rceil^3
\,2^{-\lceil\beta r\rceil}.
$$

Off that set, simultaneously for every measurable density in $[a,b]$,
every $0\le\varepsilon\le1$ and every center $x$, a path from $0$ to
$y$ within $\varepsilon$ of optimal cost visiting $B(x,r/2)$ gives a
path within the same tolerance spending at least $\beta r$ arclength
in $B(x,r)$ with absolute field at most $R$. Balls here are closed.
The proof uses the very same path. The earlier theorem
[nearCurve_good_occupation](../FPP3/Prism/GoodOccupation.lean) applies
on arbitrary qualifying subarcs.

## Why the event is uniform

* [Cell](../FPP3/Prism/Cell.lean) proves regional measurability by a
  dense sequence, stationarity by transporting the distribution and a
  tail tending to zero by sample continuity on a compact ball.
* [ManyCells](../FPP3/Prism/ManyCells.lean) uses independent noise in
  disjoint balls, with a union bound over subsets of sample indices.
* [ChainNet](../FPP3/Prism/ChainNet.lean) codes each new sample using a
  fixed mesh relative to the preceding approximation. The first mesh
  has polynomial size in the endpoint distance.
* [UniformCells](../FPP3/Prism/UniformCells.lean) obtains a common
  event for all separated chains, by choosing the single-cell failure
  probability small enough for this finite enumeration.
* [Chord](../FPP3/Prism/Chord.lean) and
  [ArcSamples](../FPP3/Prism/ArcSamples.lean) prove separation by
  ellipticity and near optimality on subarcs. They supply disjoint
  measurable parameter intervals of unit arclength.

## Consequence for collisions

[CollisionLoss](../FPP3/Prism/CollisionLoss.lean) shows that restoring
discarded outcomes costs at most twice their probability.
[HitCollision](../FPP3/Prism/HitCollision.lean) therefore replaces the
field and occupation hypothesis in the grouped collision estimate by
a single near-minimizing visit to the inner ball. The additive cost is
at most twice the displayed bound per index. The geometry of the
observation regions, the group centers and the recorded crossing
positions still has to be supplied for that application.

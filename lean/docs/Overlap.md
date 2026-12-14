# Unrestricted quadratic crossing overlap

[Overlap](../FPP3/Prism/Overlap.lean) proves the position collision
estimate in [Forecasts](../../papers/forecasts-v1/forecasts.tex),
lines 254–277, in the formulation with countably selected near-minimizers
from [CrossingCap](CrossingCap.md). This is an L1–L2 estimate in
[the dependency map](Dependencies.md).

## Statement

Let $T_n$ be the time from the origin to $ne_1$ in the actual
three-dimensional convolution model, on canonical white noise. The
density lies between $a>0$ and $b$. There are model-dependent constants
$c,C,B>0$ such that for $n\ge1$ and

$$
r\ge B(1+\log(2+n))^3,
$$

any measurably indexed countable family of paths selected within
$\varepsilon\le c/\sqrt r$ of the optimum satisfies the following
bound. For $i\in J\subseteq\{0,\ldots,k-1\}$ take the first visit
to depth $A+i$, with $7r\le A$ and $A+k+7r\le n$. Let $D_i$ record
the two transverse coordinates rounded down to any mesh $0<u\le r$
with box half-width at least $(bn+\varepsilon)/a$.
For either observation through two radii beyond the crossing,

$$
\sum_{i\in J}\sum_g\mathbb E\left[
 \mathbb P(D_i=g\mid\mathcal F_i^\pm)^2\right]
 \le C r^2(1+\operatorname{Var}T_n).
$$

The result also permits earlier cutoffs. The conditional masses have
no restriction to a good event. [Selection](../FPP3/Prism/Selection.lean)
constructs qualifying paths for every strictly positive tolerance.
This formulation does not assert existence of a measurable exact
geodesic.

## Direction estimate

[Reverse](../FPP3/Prism/Reverse.lean) and
[Normalized](../FPP3/Prism/Normalized.lean) transfer the given path
to the normalized setting and reverse it while preserving its cost.
[ArcDirection](../FPP3/Prism/ArcDirection.lean) applies the direction
estimate from the pinned FPPVariance library twice. The reversed
interior chord is close in direction to the reversed prefix, and the
forward prefix is close to the full chord.
[Aligned](../FPP3/Prism/Aligned.lean) and
[AlignmentScale](../FPP3/Prism/AlignmentScale.lean) turn this into
uniform progress along the axis.

[Shape](../FPP3/Prism/Shape.lean) proves that for any fixed
$\alpha>0$, outside one measurable event of probability at most
$2\exp(-t^2)$, every subarc of every sufficiently accurate path to
$ne_1$ of subarc length $\ell\ge H(\log(2+n)t)^2$ has longitudinal
progress at least $a\ell/(4b)$ and transverse displacement at most
$\alpha\ell$. It uses the classical normalized metric estimate from
FPPVariance. [AlignedVisits](../FPP3/Prism/AlignedVisits.lean)
deduces a distance bound for any two visits, in either order.

## Moving the estimate between planes

[IncidenceEnergy](../FPP3/Prism/IncidenceEnergy.lean) proves that if
each fine value has at most $N$ possible coarse partners on a given
event, the restricted fine collision energy is bounded by $N$ times
the coarse energy. The proof splits into joint atoms before squaring.
No bound on the number of fine partners per coarse value is needed.

[AlignedGrid](../FPP3/Prism/AlignedGrid.lean) bounds this degree by a
model-dependent number at lag $\lceil6r\rceil$ and coarse mesh $r/4$.
[FineCollision](../FPP3/Prism/FineCollision.lean) then applies the
[coarse estimate](../FPP3/Prism/CoarseCollision.lean) and restores
the discarded event.
[ExceptionBounds](../FPP3/Prism/ExceptionBounds.lean) sums the
occupation and alignment errors using $t=\sqrt{\log(2+n)}$.
Both totals are bounded uniformly in $n$ and are absorbed into the
right-hand side above.

The rotation bound for the number of likely positions, the arrival
price bound and the later steps of Prism remain separate obligations.

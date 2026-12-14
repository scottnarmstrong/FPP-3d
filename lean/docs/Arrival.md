# Recording the arrival price

[LikelyRecord](../FPP3/Prism/LikelyRecord.lean) proves a quantitative
one-plane estimate for [Prism](../../papers/prism-v1/prism.tex),
lines 237–275. It uses independent observable events to compare prices.
This avoids conditioning two paths on a shared position and constructing
a new white noise on a product space.

## The estimate

Work with canonical three-dimensional convolution FPP. Fix a
measurably selected near-minimizer as in [CrossingCap](CrossingCap.md),
from $0$ to $y$, with tolerance $\varepsilon$. Let $T$ denote its
endpoint passage time. At depth $t$ at least two units from both
endpoints, write $Y$ for the first visit and $X=T(0,Y)$. The
[record](../FPP3/Prism/CrossingRecord.lean) consists of both transverse
coordinates of $Y$ and the price $X$, rounded down on a mesh $u$.
The position box contains the entire path. An arbitrary finite box
may clip the price. With half-width at least $b$ times the path
length bound, this clipping is inactive by
[arrival_bound](../FPP3/Prism/PriceConcentration.lean).

Take a measurable event $A$ on which the selected path is aligned
at scale $W$, with longitudinal progress rate $c>0$ as in
[Overlap](Overlap.md). Fix a transverse radius $H$, a cutoff $D>0$
and a cap $\alpha>0$. Choose $p\ge0$ with
$\operatorname{Var}T\le p^2 D^2$. Set

$$
\begin{aligned}
L&=4b\big(\max\{W,2/c\}+u\big)+3\varepsilon,\\
M_y&=\big(2\lceil2(H+u)/u\rceil+1\big)^2,\\
M_x&=\lceil(2D+L+1)/u\rceil+1.
\end{aligned}
$$

For either observation through $v\ge0$ beyond the plane, let
$I^\pm$ be the sum of the mean squares of the conditional
probabilities of the position labels, as in [Overlap](Overlap.md).
There is a list of at most $M_y M_x$ records and an event $E\subseteq A$
on which the record belongs to that list. For each observer and each
position label $g$, the conditional probability of $E$ and label $g$
is at most $\alpha$ almost surely. Moreover,

$$
\mathbb P(E^c)
\le \mathbb P(A^c)+p^2+\frac{I^++I^-}{\alpha}
+\mathbb P\big(A,\,\|Y_\perp\|>H\big)+2M_y\alpha p.
$$

## Why a short list of prices suffices

[ObservationCap](../FPP3/Prism/ObservationCap.lean) and
[PlaneCap](../FPP3/Prism/PlaneCap.lean) first restrict $A$ to an
event $F$ where $T\le\mathbb ET+D$ and both position caps hold.
The caps persist when restricting either observation to the exact
half-space at depth $t$.

Fix a position label $g$ and let $B$ be the event $F$ with that
label. For a real threshold $r$ consider the two probabilities

$$
q_-=\mathbb P(B,X\le r),\qquad
q_+=\mathbb P(B,X\ge r+2D+L).
$$

[PriceCuts](../FPP3/Prism/PriceCuts.lean) cuts the first path when
it first reaches $t-2$ and the second when it last visits $t+2$.
[PriceSplice](../FPP3/Prism/PriceSplice.lean) constructs two events
observable on opposite halves. Each asks for an inexpensive path
piece reaching a neighborhood of the grid center. The costs of the
two pieces and their straight connection sum to at most
$\mathbb ET-D$ if both events occur. The position cap bounds $q_-$
and $q_+$ by $\alpha$ times the respective observable probabilities.
[Independence](../FPP3/Prism/HalfSpace.lean) and
[Chebyshev's inequality](../FPP3/Prism/TailWindow.lean) therefore give

$$
q_-q_+\le \alpha^2\mathbb P(T\le\mathbb ET-D)\le (\alpha p)^2.
$$

[PriceWindow](../FPP3/Prism/PriceWindow.lean) takes the first integer
threshold with $q_->\alpha p$ if one exists. Outside mass
$2\alpha p$ on this label, the price lies in an interval of length
$2D+L+1$. [ArrivalList](../FPP3/Prism/ArrivalList.lean) counts its
rounded values and sums over likely positions.

The transverse probability in the displayed bound still needs a
rotation estimate. The one-plane result alone supplies neither the
averaged information bound nor the positive fluctuation exponent.

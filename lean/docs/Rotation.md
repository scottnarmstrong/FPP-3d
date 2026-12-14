# Locating the first crossing by rotation

[Rotation](../FPP3/Prism/Rotation.lean) proves the transverse tail
estimate for the continuum model in
[Forecasts](../../papers/forecasts-v1/forecasts.tex), lines 229–252.
It applies directly to the transverse term of
[the one-plane bound](Arrival.md).

## Scope

Let $T$ be passage time from the origin to $ne_1$ in the isotropic
convolution model with $a\le \sigma\le b$, $a>0$. Choose a path to
within $\varepsilon$ of optimality from any countable family. At
depth $t\in[n/3,n/2]$, $t\ge2$, let $Y$ be its first crossing.
On an event $A$ suppose each subarc of length $\ell\ge W$ makes
longitudinal progress at least $c\ell$ and has transverse displacement
at most $a\ell/(8b)$. [Shape](../FPP3/Prism/Shape.lean) supplies
such events. Set

$$
K=\max\{1,2/c,16b/a,3/a\},\qquad
\kappa=\min\{1/2,a/(64b)\}.
$$

For $\max\{1,W,\varepsilon\}\le D\le\kappa^2n$ and
$\operatorname{Var}T\le p^2D^2$, the theorem gives

$$
\mathbb P\big(A,\,\|Y_\perp\|>8K\sqrt{nD}\big)\le8p^2.
$$

## Geometry

One of the four signed coordinates $q$ is then at least
$4K\sqrt{nD}$. Use sine $s=\sqrt{D/n}$ for the rotation about the
origin and opposite sine $ts/(n-t)$ in magnitude about the other
endpoint. [MatchedTurns](../FPP3/Prism/MatchedTurns.lean) makes both
choices before observing the path. Write $G=sq/4$. The new depths
of the visit are at least $t+G$ and at most $t-G$ respectively.
Matching the two sines cancels the leading transverse displacement,
leaving at most $4sG$ between the transverse images.

[MotionCuts](../FPP3/Prism/MotionCuts.lean) stops the moved initial
arc at its first hit of $t-2$ and starts the moved final arc at its
last hit of $t+2$. Each removed length exceeds or equals $G\ge KD$.
The unit neighborhoods of the retained arcs thus stay on their
respective sides of the very same plane before and after rotation.

Write $L$ for the sum of the removed lengths.
[MotionBridge](../FPP3/Prism/MotionBridge.lean) bounds the cost of
a straight connection by

$$
b\left[4+\left(\frac{a}{8b}+8s\right)L\right].
$$

Charging this directly against the removed cost $aL$ leaves a
saving of at least $aG\ge 3D$. No upper estimate on $L$ is needed.

## Comparing laws

[MotionCosts](../FPP3/Prism/MotionCosts.lean) proves covariance of
the entire array of path costs under one rigid motion. For a fixed
choice of signed coordinate, retain one deterministic pair of cuts
per eligible path. The saving holds for every density in the stated
range. Hence the chosen cuts can be fixed without the noise.

By independence across the plane and
[PairLaw](../FPP3/Prism/PairLaw.lean), the two cost arrays before
rotation have the same joint law as the two arrays after rotation.
The existence of a pair of cheap pieces at a common index is a
countable union of measurable events.
[MotionTail](../FPP3/Prism/MotionTail.lean) compares this event to
an ordinary lower tail of the unmodified model. If the original time
is at most $\mathbb ET+D$, the saving and the tolerance imply a new
cost at most $\mathbb ET-D$. Two applications of Chebyshev's
inequality per sign and axis give the claimed bound.

The quantitative information estimate still requires combining this
tail bound with the price lists and the averaged overlap bound.

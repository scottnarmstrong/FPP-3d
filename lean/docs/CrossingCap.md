# Conditional probabilities of two-sided crossing records

This is progress on the position part of L2 in
[the dependency map](Dependencies.md). The argument follows
[Prism](../../papers/prism-v1/prism.tex), Section 2, using the
[Gaussian group estimate](GaussianCollision.md) and
[uniform occupation](Occupation.md). Two changes are useful in Lean.
Countably many near-minimizers supply the records. The average cost of
transferring between planes follows by telescoping first visits.

## The checked estimate

[TwoSides](../FPP3/Prism/TwoSides.lean) treats the actual canonical
three-dimensional convolution model with $a\le\sigma\le b$ and $a>0$.
Write $T$ for the time from $0$ to $y$. For all sufficiently large
$r\le\|y\|$, choose a path of excess cost at most
$0<\varepsilon\le c/\sqrt r$. The selected index is measurable.
Write $Y_i$ for the first visit to depth $A+i$, and round its two
transverse coordinates down to the mesh $u>0$ to obtain $D_i$.
The box radius for the mesh can be any $uM$ at least
$K=(b\|y\|+\varepsilon)/a$.

Take a finite set $J\subseteq\{0,\ldots,n-1\}$ with
$q\le A$ and $A+n+q\le y_1$. The observers see through depth
$A+i+v$ from the left and from depth $A+i-v$ onwards from the right.
Take the integer lag $q\ge v+4r$. For all $D,\alpha>0$ there is one
family of measurable events $G_i$ such that

$$
\sum_{i\in J}\mathbb P(G_i^c)
\le 2\left(\frac{qK}{D}+
 \frac{Cr^2\operatorname{Var}T+|J|\,e(r)}{\alpha}\right),
$$

where $e(r)=2\lceil 3(1+(b\|y\|+1)/a)\rceil^3\,2^{-\lceil\beta r\rceil}$.
Given either observed half-space, the conditional mass of $G_i$
intersected with any one fine position label is almost surely at most

$$
\left(2\left\lceil\frac{2(D+u+r/4)}{r/4}\right\rceil+1\right)^2\alpha.
$$

Thus one can take $D$ larger than $q$ and pay explicitly for the extra
candidate labels. This statement still leaves the localization and
arrival-price parts of the record estimate open.

## Why the transfer is possible

1. [PathCost](../FPP3/Prism/PathCost.lean),
   [CountablePaths](../FPP3/Prism/CountablePaths.lean) and
   [Selection](../FPP3/Prism/Selection.lean) prove Borel measurability and
   a pointwise choice of near-minimizer. Restrict a medium to a compact
   ball, append the real passage time, and take a countable dense subset
   of this range. Its construction requires no prior measurability of
   passage time. Approximating curves at these points give a countable
   representation of the infimum.
2. [FirstVisit](../FPP3/Prism/FirstVisit.lean) gives first and last
   visits and the corresponding prefix and suffix bounds.
   [Lag](../FPP3/Prism/Lag.lean) shows
   $\sum_{i\in J}\|Y_i-Y_{i+q}\|\le qK$ pathwise by summing
   cumulative lengths at the ordered first visits. The same bound
   holds for negative lag.
3. [Grid](../FPP3/Prism/Grid.lean) colors the mesh of width $r/4$ by
   transverse residues modulo 32. [PlaneWindow](../FPP3/Prism/PlaneWindow.lean)
   and [LaggedCollision](../FPP3/Prism/LaggedCollision.lean) apply the
   collision estimate in a window centered on the plane of the coarse
   position. [Oriented](../FPP3/Prism/Oriented.lean) and
   [CoarseCollision](../FPP3/Prism/CoarseCollision.lean) put the observers
   on the desired sides of the original plane.
4. [GridNeighborhood](../FPP3/Prism/GridNeighborhood.lean) counts the
   coarse candidates for each fine position within distance $D$.
   [Incidence](../FPP3/Prism/Incidence.lean) transfers the conditional
   mass bound from those labels. [PositionCap](../FPP3/Prism/PositionCap.lean)
   gives the result in one orientation, and intersecting the two events
   gives the displayed bounds.

# Geodesics, transverse fluctuations and the gain at a midpoint

The [scaling limits](Scaling.md) describe costs directed in time. Their structure has a consequence for the original undirected metric. A fluctuation of size $a(n)=\sqrt{\mathrm{Var}(T(x,x+ne))}$ in the passage time corresponds to a displacement of order $\sqrt{na(n)}$ transverse to the trip.

## Near minimizers in the original metric

The [transverse estimate](../FPP3/Directed/Transverse.lean) uses the **original** density and an arbitrary probability space carrying the noise. Write $y=x+ne$ with $\lVert e\rVert=1$. At a point $z$ put

$$
L=\langle z-x,e\rangle,\qquad
R=\lVert z-x-Le\rVert,\qquad
B(z)=T(x,z)+T(z,y)-T(x,y).
$$

Fix $0<\tau\le1/2$ and $\delta>0$. There are $d,C,N>0$, allowed to depend on these choices and the model, with the following properties for every real $n\ge N$, every $x$ and every unit $e$.

* For each $H\ge0$, outside a measurable event of probability at most $2\exp(-H^2/C)$, every $z$ with $B(z)\le\delta a(n)$ satisfies $R\le H\sqrt{na(n)}$.
* For every prescribed $s\in[\tau,1-\tau]$ there is a measurable event of probability at least $d$ on which **all** points in the cylinder $|L-sn|\le dn$, $R\le d\sqrt{na(n)}$ satisfy $B(z)>d a(n)$.

The event in the second assertion can depend on $s$. Both statements are simultaneous in the points $z$ on their respective events. This distinction permits the use of random paths without putting an uncountable intersection inside a probability.

The [annulus example](../../checks/lean/UseDirected.lean) takes $s=1/2$ and a fixed large $H$. Removing the exceptional event in the first assertion costs at most half the probability in the second. For some $r>0$, on the remaining event there exist rectifiable curves of cost at most $T(x,y)+ra(n)$. Every such curve stays in the outer tube, crosses the middle plane, and stays outside the inner cylinder of radius $r\sqrt{na(n)}$ throughout the middle slab of half-length $rn$. The [splitting inequality](../FPP3/Prism/SplitCost.lean) makes $B(z)$ a lower bound for the excess cost of any curve visiting $z$.

The [upper estimate](../FPP3/Directed/VarianceTube.lean) uses a common exponential bound for squared displacement. If a sequence of scales violated this estimate, the [variance envelope](../FPP3/Scaling/VarianceEnvelope.lean) on a subsequence would allow the [tube bound](../FPP3/Directed/AxisTube.lean) at those scales. Its allowance covers a fixed multiple of the fluctuations. The [Gaussian tail](../FPP3/Directed/TransverseUpper.lean) follows by taking square roots. The proof of the lower estimate uses strict subadditivity in every scaling limit, as explained below.

## Paths in every limit

Write $D$ for a field with one of the subsequential laws. With probability one, for **all** real $s<t<u$ and $x,y\in\mathbb R^2$,

$$
D_{s,u}(x,y)=\min_z\{D_{s,t}(x,z)+D_{t,u}(z,y)\}.
$$

[Composition](../FPP3/Directed/Composition.lean) follows by approximating the times by rationals. A [uniform bound on minimizing positions](../FPP3/Directed/BoundedSplit.lean) prevents escape to infinity in the minimum. On any bounded interval of times the [error relative to kinetic cost](../FPP3/Directed/RealEnvelope.lean) is bounded by

$$
\left|D_{s,t}(x,y)-\frac{\lVert x-y\rVert^2}{2(t-s)}\right|
\le K(1+\lVert x\rVert+\lVert y\rVert)
$$

for a finite random $K$. Pull an arbitrary interval back to $[0,1]$, construct [a rational path](../FPP3/Directed/RationalArc.lean), then [extend it continuously](../FPP3/Directed/ExtendPath.lean). This gives [a geodesic](../FPP3/Directed/RealGeodesic.lean) for every trip, optimal on every subinterval with a Hölder bound of exponent $1/2$.

The [law](../FPP3/Directed/DirectedLaw.lean) is stationary in time and space, invariant under the kinetic correction to a shear, and positively associated for decreasing events. The restrictions to any finite collection of time slabs with disjoint interiors are independent. The [continuum laws](../FPP3/Directed/Reversible.lean) also have time reversal and transverse orthogonal symmetry. Equality of real-field laws can be checked by [restriction to rational times](../FPP3/Directed/Restriction.lean).

### Why a fixed trip has a unique path

Fix the endpoints and one intermediate time. After subtracting the two kinetic costs, the sum of the two leg costs is a [stationary random function](../FPP3/Directed/MiddleNoise.lean) of the intermediate position. This uses independence of adjacent intervals and [translation invariance of each corrected sheet](../FPP3/Directed/ShiftSheet.lean) in its two arguments separately. The remaining deterministic term is a strictly positive quadratic penalty about the linearly interpolated position.

Move the center of the penalty along a fixed vector. The projections of minimizers are [ordered](../FPP3/Directed/QuadraticPenalty.lean) in the direction of the move. If two minimizers differ, a direction from a countable dense set separates them, with a rational gap between their projections. Restrict to a bounded ball. Infinitely many sufficiently small translations produce [disjoint events](../FPP3/Directed/SeparatedSites.lean) of equal probability, so that straddling a given gap has [probability zero](../FPP3/Directed/UniqueSite.lean). Taking countable unions gives uniqueness at the fixed split.

Apply this argument at all rational interior times. Continuity gives agreement of any two geodesics. [Optimal subpaths](../FPP3/Directed/UniquePath.lean) also have unique contacts, since replacing a subpath by another optimum would give a second whole geodesic. The [uniqueness theorem](../FPP3/Directed/UniqueGeodesic.lean) fixes the original endpoints **before** the probability-one assertion. The existence assertion holds for all endpoints on one event.

## Strict subadditivity and the missing cylinder

Let $m_D(t)=\mathbb E D_{0,t}(0,0)$. For every $s,t>0$,

$$
m_D(s+t)<m_D(s)+m_D(t).
$$

Here is the obstruction to equality. The nonnegative benefit of choosing an intermediate point would have zero expectation. The straight join at zero would then be optimal almost surely. For each fixed displacement $z$, the improvements in the two corrected leg costs would be independent and have mean zero. Their sum would be bounded above by a constant times $\lVert z\rVert^2$. [Integrate out one leg](../FPP3/Directed/PointMean.lean) to obtain the same upper bound for the other. Stationarity and exchange of the two durations give [quadratic bounds in both endpoints](../FPP3/Directed/QuadraticIncrements.lean).

[Bisection of the displacement](../FPP3/Directed/SheetBound.lean) halves the constant. Iteration and continuity force the entire corrected sheet at length $s$ to be spatially constant. [Doubling the duration](../FPP3/Directed/FlatDouble.lean) preserves that property and doubles the mean. Iteration contradicts positivity and sublinear growth of the mean. This proves [strict subadditivity](../FPP3/Directed/StrictBias.lean), hence [the finite-distance comparison](../FPP3/Directed/MeanSaving.lean) for fixed $s,t>0$,

$$
m(sn)+m(tn)-m((s+t)n)\asymp a(n).
$$

In particular the straight join pays a positive excess with positive probability. By continuity this remains true in a small cylinder, with a positive lower bound for the excess. The resulting [open event](../FPP3/Directed/InteriorLoss.lean) passes to large finite distances. A sequence of bad cuts would have a convergent subsequence in the compact interval of allowed fractions. [Shrinking the cylinder](../FPP3/Directed/UniformCylinder.lean) about the limiting cut rules this out. Finally [restore physical units](../FPP3/Directed/PhysicalCylinder.lean) and [move the endpoints](../FPP3/Directed/FrameBounds.lean). For the midpoint comparison in the manuscripts see [Orbits](../../papers/orbits-v1/orbits.tex#L550-L563).

## A finite test for a proposed exponent

Let $F(z)=D_{0,t}(0,z)-\lVert z\rVert^2/(2t)$ and let $F'$ be an independent copy. The midpoint identity of [Sheets](../../papers/sheets-v1/sheets.tex#L102-L111) and [Orbits](../../papers/orbits-v1/orbits.tex#L701-L715) becomes

$$
G_D(t)=\frac{1}{m_D(t)}\mathbb E\sup_z
\left(F(0)+F'(0)-F(z)-F'(z)-\frac{\lVert z\rVert^2}{t}\right)
=2-\frac{m_D(2t)}{m_D(t)}.
$$

[Time reversal and independence](../FPP3/Directed/IndependentCopies.lean) give the two copies. [Composition and integration](../FPP3/Directed/MiddleLaw.lean) give the second equality. Thus $0<G_D(t)<2$. The [logarithmic sum](../FPP3/Directed/GainSum.lean) telescopes,

$$
J_D(k)=\frac{1}{k\log 2}\sum_{j=0}^{k-1}\log(2-G_D(2^j))
=\frac{\log(m_D(2^k)/m_D(1))}{k\log 2}.
$$

The [dyadic tests](Indices.md) give the following [criterion](../FPP3/Directed/GainTests.lean). Both growth indices equal $\kappa$ if and only if, for every subsequential law $D$ and every $\eta>0$, there is **some finite** $k\ge1$ with $|J_D(k)-\kappa|<\eta$. The number of doublings may depend on the law and the tolerance. If the criterion holds, the original logarithmic exponent and the exponents at both ends of all limiting profiles equal $\kappa$.

The test does not identify a value of $\kappa$. In particular, proving it for $7/29$ remains open.

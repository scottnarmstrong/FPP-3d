# Three-dimensional first-passage percolation

Research archive. The [Lean project](lean/README.md) proves a comparison between arbitrary large distances in the smooth isotropic Gaussian model. The papers are AI-written research under review. The lattice estimates below are manuscript results.

## Current fluctuation bounds

<!-- When a manuscript improves a bound, update this section and its theorem links. Keep the Lean status separate. -->

**Equality of the indices remains open.** These bounds concern the standard deviation of passage time in the smooth isotropic Gaussian model in three dimensions.

| Result | Current interval | Verification |
| --- | --- | --- |
| [Latest manuscripts](#manuscript-bounds) | $\frac{19}{320} \lt \kappa_-\le\kappa_+ \lt \frac{1}{3}-2^{-350000000}$ | Conditional on the cited estimates, under review |
| [Lean theorem](lean/FPP3/Growth/CommonAxis.lean) | $\frac{25}{549} \lt \kappa_-\le\kappa_+ \lt \frac{1}{3}$ | Formal proof with unspecified strict improvements |

Updated 2026-12-25 20:43 UTC. Only the second row is verified in Lean. The [existence guide](research/gaussian-bounds/existence.md) tracks progress on $\kappa_-=\kappa_+$.

Let $a(n)=\sqrt{\mathrm{Var}(T(0,ne))}$ for a unit vector $e$. The lower and upper indices $\kappa_-,\kappa_+$ are the supremum of the powers $b$ and the infimum of the powers $d$ for which

$$
c(N/n)^b\le a(N)/a(n)\le C(N/n)^d
\qquad (N\ge n\gg1).
$$

Equality would imply convergence of $\log a(n)/\log n$ to their common value.

### Manuscript bounds

* [Lower bound, Theorem A](research/gaussian-bounds/repeated.pdf#page=1) ([source](research/gaussian-bounds/repeated.tex)). Section 5.1 permits a separate choice of slope on each piece of the first comparison. Revising the weights at the new prices gives $19/320=0.059375$. The [integer verifier](research/gaussian-bounds/check.py) checks all 340 rows of the [coefficient table](research/gaussian-bounds/coefficients.txt). Run `python3 research/gaussian-bounds/check.py` at the repository root.
* [Upper bound, Theorem 1](research/gaussian-bounds/offsets.pdf#page=1) ([source](research/gaussian-bounds/offsets.tex)). Section 2 tests disjoint time intervals of the same length. This reduces the count to at most three durations. The [numerical check](research/gaussian-bounds/offsets-parameters.py) verifies the moment sums with exact fractions and evaluates the margins. The proof uses the [selection argument](research/gaussian-bounds/cadence.pdf), [contact count](research/gaussian-bounds/levels.pdf) and [Gaussian quantile bound](research/gaussian-bounds/notes/push/lower/equality/quantiles.pdf). Without the Gaussian quantile input, [an earlier count](research/gaussian-bounds/refill.pdf) gives a saving of $2^{-10^{96}}$ in [the rotation argument](research/gaussian-bounds/second.pdf). The estimate applies to ratios between arbitrary large distances. It uses the two manuscripts on the upper bound in [the survey](AGENT-PAPERS.md). The [earlier argument](research/gaussian-bounds/upper.pdf#page=1) ([source](research/gaussian-bounds/upper.tex)) gives a smaller saving of $2^{-2^{2^{500}}}$ using the local companion manuscripts.

These proofs are under review. The integer check covers the numerical inequalities in the lower bound. Both arguments rely on results in the cited manuscripts.

### Lean theorem

The [Lean theorem](lean/FPP3/Growth/CommonAxis.lean) gives universal constants $c,\varepsilon>0$ such that in every model, for all sufficiently large real $N\ge n$,

$$
c(N/n)^{25/549+\varepsilon}
\le \frac{a(N)}{a(n)}
\le c^{-1}(N/n)^{1/3-\varepsilon}.
$$

The threshold may depend on the model. The two directions can be chosen independently. Fixing a reference distance and absorbing the constants gives [the absolute bounds](checks/lean/UseSharper.lean), for a possibly smaller universal $\delta>0$,

$$
n^{25/549+\delta}\le a(n)\le n^{1/3-\delta}.
$$

Here $25/549$ is about $0.045537$ and exceeds $1/22$ by $1/12078$. The [488-row estimate](lean/docs/Sharper.md) improves the [frozen lower endpoint](lean/Frozen/FluctuationGrowth.lean) of $50/1099$. The [replay and type checks](lean/docs/SharperCheck.md) and [two external kernel checks](lean/docs/external-fe8421f.txt) passed. The proof gives no explicit values for $\varepsilon$ or $\delta$. The [comparison proof](lean/docs/Growth.md) also bounds the mean correction by constant multiples of $a(n)$ and implements the choice of constants uniform over models in [Pulses](papers/pulses-v1/pulses.pdf).

The random metric integrates $\sigma(f*\mathcal W)$ against arclength. Here $\mathcal W$ is white noise, $f$ is a smooth nonnegative radial kernel supported in the unit ball with positive integral, and $\sigma$ is bounded, uniformly positive and $C^2$ with bounded first and second derivatives. Its first derivative has one strict sign. See [page 1 of Relays](papers/relays-v1/relays.pdf#page=1) for the precise hypotheses.

**Open questions.** Does $\log a(n)/\log n$ converge? Is the limit $7/29$? [Bearings, Theorem A](papers/bearings-v1/bearings.pdf) reduces that prediction to a logarithmic average of $7/22$ for a ratio measured along unusually fast trips. [Ramp, Theorem C](papers/ramp-v1/ramp.pdf#page=27) gives another test using the two components of displacement along a ray in a directed limit. The predicted average in that test is $11/18$. Both averages remain unknown.

### Does the exponent exist?

**The comparison of the two extremal laws remains open.** [Uniform agreement over lists of long trips](research/gaussian-bounds/strongtail.pdf) recovers each index from a single noisy field. At integer noise level $b$ draw two paths independently given the observation, favoring a fast trip in each. Let $R(F)$ be their conditional probability of agreeing at a uniform time. Almost surely under the respective stationary laws,

$$
 \frac{\log\log(1/R(F))}{\log b}\longrightarrow\frac{3\kappa_\pm}{1-2\kappa_\pm}
$$

uniformly over integer durations $T$ with $b^3\le\log T\le b^{10}$. The trip can be chosen from this list after seeing the field. Showing that the rates agree would prove existence. See the [existence guide](research/gaussian-bounds/existence.md) for the assumptions, the [single-trip estimate](research/gaussian-bounds/ordinary.pdf), the [two-destination test](research/gaussian-bounds/destination.pdf) and the [conditional path limit](research/gaussian-bounds/given.pdf).

[A rate at a typical decrease](research/gaussian-bounds/markrate.pdf) studies the difference between arrival costs from two starts along the winning path. Sample a time using the decrease of this difference. In a window of width $h$ around that time the field, prices and path approach their local law with a power error in total variation. Theorem 1 also gives a power error for averages on a single path under the continuum assumptions. This allows summation of the local errors over dyadic scales.

[Sums of overlapping observations](research/gaussian-bounds/windowsums.pdf) allows a measurement on each unit interval to use the whole random field there, in coordinates based at the winning path. Under the continuum assumptions, a square-integrable measurement whose sums on consecutive units have sublinear variance must equal a constant plus a multiple of that unit’s cost. Sliding windows also allow two end terms. Section 6 gives a uniform lower variance bound for certain observations that can change with the duration.

[Additive observations on a geodesic](research/gaussian-bounds/additiverecords.pdf) shows that a measurable quantity read on each part of the winning path, additive under cuts and with sublinear variance, must be cost times a constant plus deterministic drift. Theorem 1 assumes a short-time bound and square integrability. This rules out a logarithmic scaling term for such additive observations. Whether a change of limiting law can be represented in this way remains open.

[Local observations with sublinear variance](research/gaussian-bounds/localvariance.pdf) classifies continuous observations of position and cost increments over a sliding unit interval. In the stationary law at exact scaling, if the variance of the time integral is sublinear, then up to deterministic drift and two end terms it is a multiple of the running cost. This gives a positive variance per unit time for local observations that represent a proposed logarithmic response to a change in the exponent. Whether this response occurs is open.

[The Brownian bridge at a growing number of knots](research/gaussian-bounds/knotlaw.pdf) gives a sharp threshold for a fast trip. Weight a trip of duration $T$ by the exponential of its saving. Observe the winning path at $m-1$ equally spaced interior times, given the field and the path in the frame that subtracts the chords between observations. The conditional positions are close in total variation to a Brownian bridge below $m\asymp T^{1/3}$ and distinguishable above. For duration one with tilt $\theta\to\infty$ the critical powers of $\theta$ for the two extremal laws are $1/(3\kappa_-)$ and $1/(3\kappa_+)$. The proof uses the continuum estimates listed in Section 1.

[Counting paths of bounded excess cost](research/gaussian-bounds/sublevels.pdf) gives a different comparison. Fix the endpoints of a unit trip and allow one extra unit of cost. Let $H(r)$ be the logarithm of the largest number of paths at pairwise distance greater than $r$. In uniform distance, $H(r)=r^{-1+o(1)}$ for both extremal laws. In mean distance, the exponent is $(1+\kappa_-)/2$ for the lower law and $(1+\kappa_+)/2$ for the upper law. Comparing the counts in mean distance remains open.

**The [sign test](research/gaussian-bounds/weaksteps.pdf) uses two independent fields.** In the alternating grid below, let $C_n(L)$ be the minimum cost on $2n$ steps after changing the second field's units. If $\kappa_- \lt \kappa_+$, for every fixed $L>1$ the difference $C_n(L)-C_n(1)$ is eventually positive of size $n^{1-\kappa_++o(1)}$ almost surely. If the indices agree, for sufficiently large fixed $L$ it is negative infinitely often. Determining the sign for the extremal pair remains open.

[Alternating two fields on a fixed grid](research/gaussian-bounds/alternategrid.pdf) gives a test for existence under any coupling of samples from the two stationary extremal laws. Use the first field for odd steps and the second for even steps, with fixed endpoints. Multiply the second field's cost unit by $L$ and its space unit by $\sqrt L$. If the indices differ, the two minimum costs are asymptotic for each fixed $L>1$. If they agree, some fixed $L$ more than doubles the absolute cost on infinitely many dyadic grids.

[Changing laws during the trip](research/gaussian-bounds/switchcost.pdf) compares the two laws directly. Normalize both pressures to one. Before each unit step choose a law using the past. If the indices differ, allowing $\lfloor\sqrt n\rfloor$ changes increases the optimal log moment of the negative cost by $\gamma\sqrt n+o(\sqrt n)$ for some $\gamma>0$. The proof computes $\gamma$ from finite lists of starting prices. Proving that this increase is $o(\sqrt n)$ on a set of pairs of positive probability would settle existence.

[A finite list of trips](research/gaussian-bounds/sensitivity.pdf) of duration one would detect unequal indices under the directed limit assumptions. After normalizing the cost unit, some tests would have to favor each law at a positive fraction of scales. The proof gives existence of such a list by compactness. Finding it explicitly and controlling the frequency remain open.

Under the directed limit assumptions, sample the lower and upper extremal laws stationarily under changes of scale as in [Section 5 of the common minimum argument](research/gaussian-bounds/pinning.pdf). Each of the following would prove $\kappa_-=\kappa_+$.

* For independent cost profiles $f,g$ on $[-1,1]^2$, show that $\lambda\mapsto\min_x(f(x)+\lambda g(x))$ has a positive chance of [infinitely many corners](research/gaussian-bounds/switches.pdf) on $[1,2]$.
* Keep $f$ fixed and draw $g$ twice. Show that the two minima of $f+g$ almost surely [occur at different points](research/gaussian-bounds/oneface.pdf).
* Allow each trip an excess cost of $\epsilon$. Show that the [area of translations](research/gaussian-bounds/alignments.pdf) aligning their destinations at some common time in $[1,2]$ has exponent one. Its almost sure exponent is $\alpha_-/\alpha_+$ with $\alpha_\pm=2\kappa_\pm/(1+\kappa_\pm)$.

All three conclusions hold for two independent copies of one law.

[A fourth test](research/gaussian-bounds/twolayers.pdf) uses expected costs. Replace a deterministic middle crossing of duration $h$ by one random layer, then allow the better of two independent layers with the same exterior. Let $A_h$ and $B_h$ be the two successive decreases in expected cost. Equality is equivalent to showing that $\max(A_h,0)/B_h$ grows more slowly than $\log(1/h)$ uniformly over the exterior and middle laws. See the [guide to existence](research/gaussian-bounds/existence.md) for the proofs and further tests.

[Three observations at one site](research/gaussian-bounds/disks.pdf) give a comparison using only which profile wins a price competition. If the same profile wins at two distant times, its chance of winning halfway through gives a formula for the reciprocal index. With just the two endpoint observations, equality reduces to comparing how often random intervals cover the same segment. [The earlier test](research/gaussian-bounds/storms.pdf) uses observations at different sites.

[One fast trip](research/gaussian-bounds/turns.pdf) gives another way to measure the exponent. Under an exponential tilt, nearby rays follow the trip for almost the same time. The frequency of close departures determines a derivative of the pressure. Its averages over tilts recover both indices.

[Covariance rates](research/gaussian-bounds/rates.pdf) gives a strict increase for every nonzero signed combination of directions as the shared interval of two trips grows. [Averaging this increase over velocity differences](research/gaussian-bounds/shells.pdf) gives a quantity of order $q_t^4/t$, where $q_t$ is the standard deviation at duration $t$ in a directed limit. Its growth distinguishes exponents above and below $1/4$. Comparing the resulting averages across laws is still open.

[Stars](papers/stars-v1/stars.pdf) gives a signed volume identity for competing growths. Its application to directed limits uses [Midpoints](papers/midpoints-v1/midpoints.pdf) and [Rays](papers/rays-v1/rays.pdf). There are three geodesics disjoint until arrival at a common point at **every time**, and four such geodesics in **every open set of space and time**. The [small box estimates](papers/stars-v1/stars.pdf#page=15) give new tests for the upper growth index. The stronger estimates required for $1/4$ remain open.

[Arcs](papers/arcs-v1/arcs.pdf) studies short arcs on one large circle. At radius $N$, take arcs of length $(\log N)^2$. Divide the largest absolute change in arrival time by the root mean square change. Almost surely this ratio has the form $(\log N)^{\lambda+o(1)}$ if and only if the fluctuation exponent exists. Then $\lambda=(1-\chi)/(1+\chi)$. The [two tail exponents](papers/arcs-v1/arcs.pdf#page=16) of standardized increments at $N=R^2$ would both be $18/11$ for equal growth indices $7/29$. These are manuscript results. The convergence needed to identify $\chi$ remains open.

[Triangles](papers/triangles-v1/triangles.pdf) gives a finite-distance test in the original metric. For three sources on a sphere it finds three deterministic targets on a smaller sphere. The cost of the best alternative matching gives [a test using nine passage times](papers/triangles-v1/triangles.pdf#page=3). For a single common destination, [Theorem B](papers/triangles-v1/triangles.pdf#page=3) gives a lower bound on the probability that all nearly optimal curves from different sources stay apart outside twice the inner radius. These finite-distance results are manuscript proofs.

The [signed area formula](lean/docs/Area.md) is a new way to test an upper bound. In any subsequential directed limit take three geodesics from fixed starting points to the same destination at time one. Their mean signed area at time $1-h$ is $h^2$ times their starting area. This gives a lower bound on the chance of three disjoint paths. The corresponding [probability estimates that would give $1/4$ or $7/29$ as upper bounds](checks/lean/UseArea.lean) remain open.

**A test using mean times.** Let $b(n)=2\mathbb E T(0,ne)-\mathbb E T(0,2ne)$. The [Lean proof](lean/docs/Orbit.md) shows that the exponent exists exactly when the averages of $\log_2(b(2^{j+1})/b(2^j))$ converge, starting at any sufficiently large index. The limits then agree. The [examples](checks/lean/UseOrbit.lean) show which additional estimates would give $7/29$. They remain open.

**Scaling limit.** The [Lean construction](lean/docs/Scaling.md) gives subsequential laws of the cost field. They [compose by minimizing over a joining point](lean/docs/Directed.md), and between fixed endpoints they have almost surely unique geodesics. The [sharp lower and upper powers](lean/docs/Indices.md) are realized by possibly different limiting laws. A common exponent and uniqueness of the limiting law both remain open.

[Palm, Theorem A](papers/palm-v1/palm.pdf) proposes that convergence in law of a single normalized difference between two late arrivals would imply existence of the exponent. Under this hypothesis $7/29$ would give a limiting tail with power $18/11$ in its exponential decay. Joint convergence of these differences on any patch of positive area would imply convergence of the whole metric by [Palm, Theorems B and C](papers/palm-v1/palm.pdf#page=2). An alternative criterion in [Slice](papers/slice-v1/slice.pdf) uses observations on a plane at distance $n$. Both convergence hypotheses remain open.

**Cubic lattice.** Assume independent, identically distributed useful edge times with a supercritical proportion of finite edges. Write $\chi_-$ and $\chi_+$ for the lower and upper limits of $\log a(n)/\log n$ in a fixed direction. [Levels, Theorems A and B](papers/levels-v1/levels.pdf#page=2), [Locks, Theorem C](papers/locks-v1/locks.pdf#page=3), [Skein, Theorems A–C](papers/skein-v1/skein.pdf#page=2) and [Pivots, Theorem C](papers/pivots-v1/pivots.pdf#page=3) give the following proposed bounds with some uniform $\varepsilon>0$.

| Direction | Lower bound on $\chi_-$ | Upper bound on $\chi_+$ |
| --- | ---: | ---: |
| Any | $>72000/3275999>2/91$ | $<1/2$ |
| One quadratic lower bound, or $\theta\ge 1/2$ | $\ge 56000/1879999>7/235$ | $\le 1/3-\varepsilon$ |
| Full quadratic lower support, or $\Delta\ge 1$ | $\ge 40000/879999>1/22$ | $\le 1/3-\varepsilon$ |
| Two-sided quadratic growth | $\ge 40000/879999>1/22$ | $\le 1/3-\varepsilon$ |
| Contact direction of almost every normal | $\ge 40000/879999>1/22$ | $\le 1/3-\varepsilon$ |
| Almost every direction of travel | $\ge 40000/879999>1/22$ | $\le 1/3-\varepsilon$ |

**Growth between arbitrary distances.** [Locks, Theorem A](papers/locks-v1/locks.pdf#page=2) proposes the following comparison in **every lattice dimension at least two**, uniformly in direction and without a shape assumption. For some $0<\sigma\le\beta<1$ and all sufficiently large $N\ge n$,

$$
c(N/n)^\sigma\le \frac{a(N)}{a(n)}\le C(N/n)^\beta.
$$

On the cubic lattice the proposed lower power $\sigma$ is strictly above $72000/3275999$ uniformly. Under two-sided quadratic growth one can take every $\sigma<40000/879999$. Under the same two-sided hypothesis, [Skein](papers/skein-v1/skein.pdf#page=2) gives $\beta<1/3$. With only one quadratic lower bound the upper exponent in the table is measured from the origin. Whether there is quadratic lower support on an axis is open here.

Write $F(v)$ for the gap above the tangent plane at transverse displacement $v$. The symmetric section is given by $F(v)+F(-v)\le s$. The numbers $\theta$ and $\Delta$ are the lower limits of the logarithms of its inradius and area, respectively, divided by $\log s$ as $s$ decreases to zero. [Levels, Theorem C](papers/levels-v1/levels.pdf#page=3) controls the cost of a large turn in either direction at a fluctuation record. [Skein, Theorem B](papers/skein-v1/skein.pdf#page=2) sharpens [Ports](papers/ports-v1/ports.pdf#page=2) to $\chi_+\le (1-\theta-\delta)/(2-\theta)$ with a fixed $\delta>0$, even if the narrowest direction changes with scale.

**Shape regularity.** [Currents, Theorems A and B](papers/currents-v1/currents.pdf#page=2) propose $C^{1,\alpha}$ regularity for **every** $0<\alpha<1$ in all dimensions $d\ge 3$. For $0<h\le 1$ and small $v$ the proposed estimate is $F(hv)\le C_\epsilon h^{2-\epsilon}F(v)$ for every $\epsilon>0$. This strengthens the earlier powers of [Relays](papers/relays-v1/relays.pdf#page=12) and [Skein](papers/skein-v1/skein.pdf#page=2). It gives a wandering scale larger than $n^{1/2}$ by a fixed power in every transverse coordinate. The reverse bound $F(v)\ge c|v|^2$ remains open. [Breadth, Theorem A](papers/breadth-v1/breadth.pdf#page=2) proposes uniform convexity with a power modulus in every $d\ge2$. [Locks](papers/locks-v1/locks.pdf#page=2) also gives $F(-v)\le C F(v)$ for small $v$ and bounds $F(hv)/F(v)$ between powers of $h$ with exponents strictly larger than one. The proof gives no numerical value for the modulus exponent.

Use the regularized time for $a(n)$ or assume the [moment condition on page 2](papers/bypass-v1/bypass.pdf#page=2). When some edge times are infinite, the endpoints are projected onto the infinite cluster as specified in the paper. The lower bounds also hold for the spread of the distribution without a moment assumption. These results include graph distance on that cluster for $p_c<p<\vec p_c$.

**Almost every normal** refers to surface measure on the sphere of outward normals. The direction of travel is the ray from the origin through the contact point. The numerical interval in that row uses no additional hypothesis on the shape. [Skein, Theorem C](papers/skein-v1/skein.pdf#page=3) strengthens [Typical](papers/typical-v1/typical.pdf#page=2) to an estimate between scales with $N/n$ larger than a suitable power of $\log n$. [Currents, Corollary 1.1](papers/currents-v1/currents.pdf#page=2) gives a set of travel directions of Hausdorff dimension two in every open patch with the numerical interval in that row.

**Almost every direction of travel** uses ordinary solid angle. [Pivots, Theorems A–C](papers/pivots-v1/pivots.pdf#page=2) gives the same interval in this measure. The proposed estimate between scales applies for $N/n$ larger than a suitable power of $\log n$, with any lower power below $40000/879999$. For each fixed such power and a fixed upper power strictly below $1/3$, exceptions to the asymptotic bounds have Hausdorff dimension strictly less than two. The argument gives a locally Lipschitz gradient for every limit of normalized shrinking tangent sections, and $F(v)=|v|^{2+o(1)}$ in almost every direction of travel. It leaves the two-sided quadratic estimate in an arbitrary direction open.

**When a sum has a density component.** [Tapers, Theorems A and B](papers/tapers-v1/tapers.pdf#page=2) extend [Grips](papers/grips-v1/grips.pdf#page=2) and [Arbors](papers/arbors-v1/arbors.pdf#page=2) to useful laws with a supercritical proportion of finite times when some finite sum of independent copies has a nonzero absolutely continuous component. No moment assumption is needed on the edge times. Examples include exponential and uniform times, mixtures with atoms, certain singular laws, and heavy-tailed densities with independent edge closures above the threshold for open bonds. For the fluctuation bounds use endpoints projected onto the infinite cluster below a sufficiently large threshold. The manuscripts give a locally Lipschitz gradient away from zero and positive principal curvatures almost everywhere. For every $0<\gamma<40000/879999$, the powers $\gamma$ and $1/3-\varepsilon$ in the last two rows then apply simultaneously for all sufficiently large $N\ge n$ in almost every direction. The comparison constant has a positive moment over travel directions. Lower curvature at a prescribed coordinate axis remains open.

## Shape and geodesics on the lattice

[Stars, Theorem B](papers/stars-v1/stars.pdf#page=3) gives four vertex-disjoint infinite geodesics from four sites of a prescribed unit cube with positive probability. The hypotheses here are finite nonnegative independent identically distributed edge times, probability of zero below the bond percolation threshold, and a finite third moment for the minimum of six independent edge times. Each of four competing sources can win along its whole ray with suitable starting times. If the support contains a half-line, simultaneous starts work with positive probability. This manuscript result is independent of the continuum theory.

Under the useful-law hypotheses above, [Meridians, Theorem A](papers/meridians-v1/meridians.pdf#page=1) proposes that almost surely there is **no doubly infinite geodesic** in any dimension $d\ge 2$. On the cubic lattice the probability that any geodesic passes through the origin with both ends at distance at least $n$ is at most $n^{-80000/879999+o(1)}$. This includes graph distance for $p_c<p<\vec p_c$. A geodesic is simple and all its finite segments minimize passage time with finite cost.

[Theorem B](papers/meridians-v1/meridians.pdf#page=2) gives upper and lower bounds for one cone of directions. [Theorem C](papers/meridians-v1/meridians.pdf#page=2) accounts for ties by bounding the number of sites in the union of minimizing paths with the same endpoints. The proof uses the power modulus of convexity in [Breadth](papers/breadth-v1/breadth.pdf) and the shape and fluctuation comparisons in [Locks](papers/locks-v1/locks.pdf). Whether the boundary has uniformly positive and bounded curvature in three dimensions remains open here.

[Crossroads, Theorems A and B](papers/crossroads-v1/crossroads.pdf#page=2) give a matching estimate in terms of fluctuations. On the cubic lattice let $Z(n)$ be the mean reciprocal variance of the projected passage time over **supporting normals**. The probability of a geodesic through zero with both endpoints outside radius $n$ is comparable to $Z(n)$, between $n^{-2/3+c}$ and $n^{-80000/879999+o(1)}$ for some $c>0$ by [Skein, Theorem D](papers/skein-v1/skein.pdf#page=34). The typical distance to such a geodesic is comparable to $Z(n)^{-1/2}$. Its growth between arbitrary large distances has lower power strictly above $1/22$ and upper power strictly below $1/3$, without a curvature assumption.

[Detours, Theorems A and B](papers/detours-v1/detours.pdf#page=2) strengthen absence of bigeodesics. Almost surely **every two-sided path** pays at least a fixed fraction of the fluctuation scale on a positive fraction of the dyadic radii. Here we compare the path between its two first exits with the fastest route between those exits. If endpoints can be chosen anew at every radius, [Theorem C](papers/detours-v1/detours.pdf#page=3) places the least extra cost of a walk through a given site between $n^{1/257}$ and $n^{1/6-\delta}$ eventually in three dimensions. A common fluctuation exponent $\chi$ uniform in direction would give the exponent $2\chi^2/(1+\chi)$ for this cost.

[Compass, Theorem A](papers/compass-v1/compass.pdf#page=2) proposes that **any two rays in a prescribed deterministic direction meet infinitely often**, with coalescence for atomless finite edge times. Almost surely there are also directions with disjoint rays. In dimension three they are dense and have Hausdorff dimension at least one and strictly less than two. [Theorems B and C](papers/compass-v1/compass.pdf#page=2) give exact stabilization of passage-time differences in a cone and identify the order of the variance of projected Busemann increments. [Theorem E](papers/compass-v1/compass.pdf#page=18) gives an asymptotic slope for every limiting profile simultaneously.

[Chorus, Theorems A–C](papers/chorus-v1/chorus.pdf#page=2) give an unscaled limit in dimension at least three. Average the centered times to a distant copy of the limit shape **uniformly over outward normals**. The proposed limit is a stationary random height of positive finite variance whose differences are averages of centered Busemann increments. [Theorem E](papers/chorus-v1/chorus.pdf#page=19) also gives convergence in a negative Sobolev space of the angular variable. Neither result identifies the KPZ limit on shrinking patches.

[Crowns, Theorem A](papers/crowns-v1/crowns.pdf#page=2) proposes one deterministic upper bound on the number of disjoint rays in a direction, valid **simultaneously for all directions** with arbitrary starting sites. In three dimensions every open patch contains a direction with at least three rays with disjoint tails from a given start. [Islands, Theorems A and B](papers/islands-v1/islands.pdf#page=2) give directions in every patch with at least three different Busemann functions obtained by following rays, including for continuous laws. In every patch the directions with at least two such functions have Hausdorff dimension at least one, in both radial and outward normal coordinates.

[Rails, Theorems A and B](papers/rails-v1/rails.pdf#page=2) give the probability that a geodesic with **prescribed endpoints** on opposite sides visits zero. Up to constants, it is the reciprocal of the transverse volume at the wandering scale. The same estimate holds for a ray of prescribed direction and for the height tail of the subtree feeding zero. These statements use a consistent selection at ties. [Theorem C](papers/rails-v1/rails.pdf#page=3) counts the different prefixes of rays from one site.

[Tangles, Theorems A and B](papers/tangles-v1/tangles.pdf#page=2) propose that with probability at least $1-Cn^{-c}$, given connection, **all geodesics between two prescribed sites at distance $n$ share at least $cn$ edges** and their union has at most $Cn$ edges. In any one prescribed direction all rays from a finite set of starts share a positive density of edges far out, even with ties. [Theorem C](papers/tangles-v1/tangles.pdf#page=3) extends the midpoint estimates to all minimizers.

[Bands, Theorem A](papers/bands-v1/bands.pdf#page=2) gives a power bound for the mass in short intervals in units of $a(n)$. [Theorem D](papers/bands-v1/bands.pdf#page=13) proposes that **every calibrated height** in every direction has deviations from an affine fit of order $a(n)n^{o(1)}$ on segments of the corresponding scale. [Theorem E](papers/bands-v1/bands.pdf#page=16) applies to each subsequential limit of centered and rescaled Busemann heights. Almost surely the field has no finite directional derivative anywhere.

[Chimes, Theorems A and B](papers/chimes-v1/chimes.pdf#page=2) give a proposed **smooth density for every subsequential limit** of the normalized passage time and of a normalized Busemann increment. [Frequencies, Theorems A and B](papers/frequencies-v1/frequencies.pdf#page=2) extend the proposed local estimate to individual masses on the appropriate grid, or to every fixed interval length in the nonarithmetic case. If some convolution power of the finite part of the law has a nonzero density component, there is convergence in total variation along any weakly convergent subsequence. Uniqueness of the limit remains open.

[Orchards, Theorems A and B](papers/orchards-v1/orchards.pdf#page=2) propose that in every subsequential directed limit in $d\ge3$, the positions of a fixed geodesic at $k$ intermediate times and the $k+1$ intervening costs have a **smooth, everywhere positive joint density** in $dk+1$ coordinates. Even given all costs between the two endpoint neighborhoods, the positions and all but one of the intervening costs have a smooth conditional density. [Theorem D and Corollary 7.1](papers/orchards-v1/orchards.pdf#page=17) give lattice estimates at fixed rescaled resolution for the joint record, and down to lengths $n^\eta$ in the original units for a single cost.

[Rivets, Theorems A and B](papers/rivets-v1/rivets.pdf#page=2) give a proposed **locally Lipschitz gradient of the original time constant** off zero for the laws in (1.1), including exponential edge times. The expected maximum displacement in each transverse coordinate is at least $c\sqrt{n a(n)}$. This is an upper bound on curvature. A uniform positive lower bound remains open.

[Lenses, Theorem A](papers/lenses-v1/lenses.pdf#page=2) compares the shape with a family of smooth approximations obtained by giving time $T$ weight $\exp(-hT)$. If $A$ is the standard deviation at distance $r$, $hA$ is of order one and $W/r$ is the radial extent of the symmetric section at height $A/r$, the corresponding second derivative is comparable to $rA/W^2$. [Theorem D](papers/lenses-v1/lenses.pdf#page=22) reduces two-sided quadratic growth of the ordinary shape to a cancellation in a mixed third moment. This cancellation is open.

## Lean verification

The [growth comparison](lean/FPP3/Growth/CommonAxis.lean), [lower power of $1/22$](lean/Frozen/LowerOneTwentySecond.lean) and [original interval](lean/Frozen/FluctuationInterval.lean) use the same model assumptions. The [example](checks/lean/UseLower22.lean) verifies those assumptions together for a concrete kernel and response. The [approval record](lean/docs/Approval.md) and [verification history](lean/docs/ReplayHistory.md) document the frozen statements. The [stronger comparison checks](lean/docs/SharperCheck.md) cover the extension to $25/549$. See [the Lean README](lean/README.md#checking) to reproduce them.

The development also proves [tightness and nondegeneracy of subsequential scaling limits](lean/docs/Scaling.md), [tests for the two growth indices](lean/docs/Indices.md), and [matching transverse fluctuation scales for near minimizers](lean/docs/Directed.md). The limit law need not be unique for these results. The existence of a single growth exponent and the prediction $7/29$ remain open.

## Standalone papers

Two self-contained companion papers are archived here alongside the main fluctuation program (both are AI-written manuscripts under review).

* **[Defects v1](papers/defects-v1/defects.pdf)** ([TeX](papers/defects-v1/defects.tex)) — *Weak line defects do not bind in three-dimensional first-passage percolation.* Starting from the Lean-verified fluctuation bounds and directed scaling-limit inputs of this archive (while the paper's own proofs are not formalised), this manuscript proves that in three-dimensional smooth isotropic Gaussian FPP, any perturbation of the density of sufficiently small amplitude in the unit tube around a line changes the passage time along the line over distance $n$ by at most $C_\varepsilon n^\varepsilon$ in expectation for every $\varepsilon>0$ (far below the $n^{50/1099}$ fluctuations), leaving the time constant unchanged. For a multiplicative speed-up $(1-\lambda\mathbf 1_{\mathcal T})\rho$ in the unit tube, it establishes a sharp unbinding transition at a critical strength $\lambda_c\in(0,1)$ — a rigorous counterpart of the Balents–Kardar prediction — while showing that planar defects bind for every positive strength. It also proves finite-scale Krug–Meakin tube confinement cost bounds $\mathsf c(\sqrt{n\,a(n)})\asymp a(n)/n$, characterizes binding of radial traps up to constants against $\mathsf c(R)$, places the critical decay power for power-law traps $(1+r^2)^{-\theta/2}$ strictly in $(1,2098/1149)$ via $\theta_c=2(1-\kappa_*)/(1+\kappa_*)$, and establishes polarity of lines in every directed scaling limit by showing that two independent copies of a limit field almost surely have no common continuous path of finite action.

* **[Diamond v1](papers/diamond-v1/diamond.pdf)** ([TeX](papers/diamond-v1/diamond.tex)) — *The fluctuation exponent of first-passage percolation on diamond hierarchical lattices: existence, universality, strict bounds, and a scaling fixed point.* For FPP on the $(b,k)$ diamond hierarchical lattice ($b\ge2$ bonds in series, $k\ge1$ branches in parallel), where the level-$n$ passage-time law is the $n$-th iterate of a min-plus map $\mathcal T$, this manuscript proves that for every edge-weight law with a log-concave density the fluctuation exponent $\kappa(b,k)=\lim_{n\to\infty} n^{-1}\log_b\sigma_n$ exists, is independent of the weight law, satisfies strict bounds $0<\kappa(b,k)<1/2$ for $k\ge2$, and governs growth over any $n$ consecutive levels up to polynomial factors uniformly in the law and starting level. It further constructs an affine scaling fixed point of $\mathcal T$ with log-concave density and full support, derives explicit tail-exponent bounds, extends the universality class beyond log-concave laws up to a percolation threshold for lower atoms and arbitrary Pareto right tails, and analyses the obstructions to lifting this order-unit method to $\mathbb Z^d$.

## Context and comparisons

An exponent near $0.24$ is a numerical target suggested by related growth models, including [Kelling, Ódor and Gemming](https://arxiv.org/abs/1701.03638). Identifying exponents between models would require a universality result. The [KPZ literature notes](KPZ.md) explain the distinction between growth and roughness exponents and give a test using the mean saving at a midpoint.

The [comparison with related results in fpp-agents](AGENT-PAPERS.md) connects the two other research campaigns with the claims and open problems here.

## Reading guide

- [Dominoes](papers/dominoes-v1/dominoes.pdf#page=2) compares time constants under changes in the edge law. For a mean-preserving spread to a fixed bounded law of bounded density, the gain is comparable to the variance gained. The proof uses published inputs and no fluctuation estimates.
- [Passengers](papers/passengers-v1/passengers.pdf#page=2) gives an argument for convergence of the environment seen along lattice geodesics, including a criterion for all choices at ties to have one limiting empirical weight distribution.
- [Chorus v1](papers/chorus-v1/chorus.pdf#page=2) gives an unscaled limit for the centered passage time averaged uniformly over the normals of the limit shape. Its increments are angular averages of Busemann differences.
- [Echoes v1](papers/echoes-v1/echoes.pdf#page=2) estimates the number of shared edges of geodesics before and after independent resampling. For rays in a prescribed direction the mean is finite. At a quadratic direction in three dimensions the probability of a meeting beyond depth $r$ is $r^{o(1)}/A_e(r)$.
- [Tremors v1](papers/tremors-v1/tremors.pdf#page=2) studies independent resampling of edges in dimension at least three. Below the variance divided by distance the selected routes agree on almost all their edges. Above it the correlation of the passage times tends to zero.
- [Tapers v1](papers/tapers-v1/tapers.pdf) removes all moment conditions from Arbors and allows closed edges. The useful law must have a supercritical proportion of finite times, with a nonzero density component in some finite sum.
- [Arbors v1](papers/arbors-v1/arbors.pdf) extends the proposed curvature and fluctuation theorems of Grips to useful laws with moments of all orders when some sum of independent copies has a nonzero density component. The law of one edge can have atoms or be singular.
- [Frequencies v1](papers/frequencies-v1/frequencies.pdf) gives a proposed local limit theorem down to individual lattice masses or fixed intervals. When some sum of independent edge times has a nonzero density component, it also gives convergence in total variation along weakly convergent subsequences.
- [Grips v1](papers/grips-v1/grips.pdf) compares nested tangent sections at arbitrary heights. Under a density hypothesis it gives positive curvature almost everywhere and bounds between arbitrary distances in almost every direction.
- [Rivets v1](papers/rivets-v1/rivets.pdf#page=2) gives an argument for a locally Lipschitz gradient of the original time constant in $d\ge2$ under (1.1), including exponential edge times and densities bounded above and away from zero on a compact interval. The estimate controls bending from above.
- [Pivots v1](papers/pivots-v1/pivots.pdf) proposes locally Lipschitz gradients for all normalized limits of shrinking tangent sections. On the cubic lattice the strongest numerical interval now applies to almost every direction of travel. See the [finite checks](checks/pivots.py).
- [Orchards v1](papers/orchards-v1/orchards.pdf) studies the joint density of positions and costs along a geodesic in every directed limit of lattice first-passage percolation in dimension at least three.
- [Detours v1](papers/detours-v1/detours.pdf) measures the excess cost of a path through a point, distinguishing one walk observed on all scales from a fresh choice of endpoints at each distance.
- [Currents v1](papers/currents-v1/currents.pdf) proposes $C^{1,\alpha}$ for every $\alpha<1$ in all lattice dimensions at least three. In a directed limit, a comparison of almost minimizing paths gives a lower bound on transverse wandering in every coordinate. See the [finite checks](checks/currents.py).
- [Islands v1](papers/islands-v1/islands.pdf) finds directions with several distinct Busemann functions even for continuous edge times. Along the rays the functions separate at the fluctuation scale up to subpower factors.
- [Skein v1](papers/skein-v1/skein.pdf) compares variance with the growth of each transverse width in dimensions at least three. In dimension three it gives a strict upper power below $1/3$ at the contact direction of almost every normal and for the distance to a long geodesic.
- [Chimes v1](papers/chimes-v1/chimes.pdf) uses shared geodesic segments to give smooth densities of fluctuation limits and local estimates down to intervals of original length $n^\varepsilon$.
- [Crossroads v1](papers/crossroads-v1/crossroads.pdf) identifies the distance to the nearest geodesic with two long arms using the fluctuation sizes averaged over normals.
- [Tangles v1](papers/tangles-v1/tangles.pdf) counts edges common to all minimizers, including rays with the same direction. It gives sharp probabilities for a site to be compulsory.
- [Bands v1](papers/bands-v1/bands.pdf) bounds the probability that a passage time or several Busemann increments fall into short intervals. It studies roughness of calibrated heights and graphs of their rescaled limits.
- [Rails v1](papers/rails-v1/rails.pdf) treats a prescribed pair in the midpoint problem, the subtree feeding a single site, and counts of ray prefixes across all directions.
- [Crowns v1](papers/crowns-v1/crowns.pdf) bounds the number of disjoint rays in one direction, simultaneously over all directions. It describes the functions calibrated by those rays.
- [Lenses v1](papers/lenses-v1/lenses.pdf) compares the curvature of smooth approximations with tangent sections and gives a mixed moment test for quadratic growth.
- [Compass v1](papers/compass-v1/compass.pdf) studies rays and passage-time differences in a cone. It gives a variance comparison in longitudinal and transverse directions and bounds on the dimension of directions with disjoint rays.
- [Meridians v1](papers/meridians-v1/meridians.pdf) proposes that almost surely there are no doubly infinite geodesics in lattice first-passage percolation under the useful-law assumptions. It bounds the probability that a geodesic in a given cone hits a site and estimates the number of sites in the union of minimizing routes between two endpoints. See the [finite checks](checks/meridians.py).
- [Locks v1](papers/locks-v1/locks.pdf) proposes two-sided power growth of the square root of the variance between arbitrary distances, without a shape assumption, in every lattice dimension at least two. The same paper compares the two sides of every tangent section and gives two-sided estimates on geodesic wandering at the prescribed distance.
- [Levels v1](papers/levels-v1/levels.pdf) proposes comparison with the earlier maximum in every direction for useful lattice laws. It derives fast trips from slow ones using disjoint bands of passage levels. See the [finite graph checks](checks/levels.py).
- [Ramp v1](papers/ramp-v1/ramp.pdf) proposes an Airy correction of order $R^{1/3}$ to the log probability of a height difference of order $R$. On a path experiencing this rare event, the two directions of motion can be used to test the ordinary exponent. See the [finite checks](checks/ramp.py).
- [Palm v1](papers/palm-v1/palm.pdf) studies late arrivals. Convergence of one normalized difference between two arrival times would imply a fluctuation exponent. Joint convergence on a patch of positive area would determine the scaling limit.
- [Slice v1](papers/slice-v1/slice.pdf) proposes that the joint law of relative costs from one point to a single plane determines a subsequential directed limit in full. This reduces convergence of the whole metric to convergence of one spatial profile. See the [finite checks](checks/slice.py).
- [Ports v1](papers/ports-v1/ports.pdf) matches crossings of adjacent lattice slabs. The proposed comparison with earlier distances holds if the symmetric sections have bounded eccentricity, if the cost of turning satisfies a doubling bound, or if one transverse coordinate has matching upper and lower powers. The upper bound from the inradius needs none of these assumptions. See the [finite checks](checks/ports.py).
- [Inside v1](papers/inside-v1/inside.pdf) proposes a solution to [Rahman’s local reconstruction conjecture](https://arxiv.org/pdf/2612.22005#page=6) for the directed landscape. It also recovers a directed limit of three-dimensional passage times from spatial differences of one evolving height profile. [Theorem C](papers/inside-v1/inside.pdf#page=3) relates the times when geodesics meet to the two short-time exponents.
- [Typical v1](papers/typical-v1/typical.pdf) removes the bounded asymmetry assumption for almost every travel direction and separately for the contact direction of almost every normal. For the latter the proposed interval is $[40000/879999,1/3]$ in dimension three. See the [finite checks](checks/typical.py).
- [Dual v1](papers/dual-v1/dual.pdf) controls the growth of symmetric tangent sections at fluctuation records. Under bounded asymmetry alone, fluctuations at every distance match their earlier maximum up to an arbitrarily small power. This holds on a coordinate axis without a shape assumption. See the [finite checks](checks/dual.py).
- [Relays v1](papers/relays-v1/relays.pdf) reuses the last interval in two tests to count geodesic changes. The proposed lower growth power in the continuum is strictly above $1/22$. See the [rational check](checks/relays.py) and [five tables](checks/relays/).
- [Traces v1](papers/traces-v1/traces.pdf) gives reconstruction from the two sides of a line at the critical one-fifth power, assuming a bounded ratio along a sequence of short times.
- [Ladders v1](papers/ladders-v1/ladders.pdf) compares nearby lattice directions and tests a short interval of passage times in many independent slabs. Under two-sided quadratic growth the proposed lower exponent is $2/45$ at every large distance. See the [finite checks](checks/ladders.py).
- [Windows v1](papers/windows-v1/windows.pdf) compares the upper growth exponents of the mean error, the square root of the variance and a fixed quantile of spread. It gives the upper wandering exponent separately in each coordinate whose section width has a power law. See the [finite checks](checks/windows.py).
- [Breadth v1](papers/breadth-v1/breadth.pdf) proposes a power modulus of convexity in all lattice dimensions $d\ge2$ under the hypotheses of Bypass. It controls the largest width of symmetric sections. The [checks](checks/breadth.py) test the finite variance identities, spacing counts and exponents.
- [Sections](papers/sections-v1/sections.pdf) proves a power bound for the least width of symmetric sections of the limit shape. It gives proposed powers strictly below $1/2$ in every direction and strictly above $1/47$ on the lower side in three dimensions.
- [Bypass v1](papers/bypass-v1/bypass.pdf) extends the proposed lattice bounds to useful laws without moment assumptions, including infinite passage times with a supercritical proportion of finite edges. It treats graph distance on an infinite percolation cluster below the oriented threshold. The [checks](checks/bypass.py) test the shortcut construction.
- [Prices v1](papers/prices-v1/prices.pdf) proposes a lower growth index of $2/45$ in the smooth continuum model, a lower exponent of $1/47$ in every lattice direction and $C^{1,\alpha}$ regularity for $\alpha<2/43$ under a finite exponential moment. The [exact checks](checks/prices.py) verify 631 inequalities.
- [Aperture v1](papers/aperture-v1/aperture.pdf) proposes an estimate of ordinary variance from one early arrival, using heights along a tangent in the original metric. Four radii give the exponent test of Bearings without observing the path.
- [Bearings v1](papers/bearings-v1/bearings.pdf) uses one fast path in the original metric to test the ordinary exponent. For $7/29$, a ratio of sums of squares must average to $7/22$ over logarithmic distance scales. Its value remains unknown.
- [Edge](papers/edge-v1/edge.pdf) studies the boundary of the region affected by one unusually fast trip. The proposed reconstruction uses a single conditioned sample to recover ordinary fluctuations in two successive limits.
- [Hills v1](papers/hills-v1/hills.pdf) proposes an exact relation between the rate of a large stationary height difference and the pressure for fast trips. The predicted profile breaks sign symmetry even on a line. A three-point test distinguishes the powers $1/4$ and $7/29$.
- [Forks v1](papers/forks-v1/forks.pdf) finds a critical angle for two trips weighted toward early arrival. In the smooth isotropic model the conjecture $7/29$ is equivalent to an angular exponent of $11/7$. The paper proposes a law for the point where the paths separate in a directed limit.
- [Pairs v1](papers/pairs-v1/pairs.pdf) proposes that convergence of the standardized time on a single axis implies regular variation. Joint convergence of two relative height profiles at distances $n$ and $2n$ would give convergence of the full directed metric. Both hypotheses are open.
- [Flux v1](papers/flux-v1/flux.pdf) gives a proposed weak Hamilton–Jacobi equation in each directed limit. The rescaled prediction error tends to white noise independent of that limit. The regularization uses the distribution of costs to one destination.
- [Tangent v1](papers/tangent-v1/tangent.pdf) proposes a lower growth index of $1/24$ for the smooth isotropic Gaussian metric and a lower exponent $1/48$ in every direction for useful lattice laws with a finite exponential moment. It gives $C^{1,\alpha}$ regularity for $\alpha<1/23$. The [inequality checks](checks/tangent.py) use rational arithmetic.
- [Holes v1](papers/holes-v1/holes.pdf) proposes that the threshold dimension for reconstructing a directed limit from paths away from a spatial obstacle is $6\chi/(1+\chi)$. For a line this gives a test at $1/5$. The prediction for $7/29$ is a threshold of $7/6$.
- [Spectrum v1](papers/spectrum-v1/spectrum.pdf) proposes a sharp threshold for loss of correlation under resampling time layers of a directed limit. For a cost exponent $\chi$ at small times it gives time spectra of dimension $1-2\chi$. The value $15/29$ is a target, still open.
- [Budget v1](papers/budget-v1/budget.pdf) combines the collision estimate with the count of changes. It proposes a lower growth index of $1/33$ in the smooth isotropic Gaussian model, a lower exponent of $1/61$ on the cubic lattice with an exponential moment, and $C^{1,\alpha}$ regularity for $\alpha<1/32$.
- [Rays v1](papers/rays-v1/rays.pdf) constructs the stationary profiles of each proposed directed limit. It compares changes in position and direction, gives a conditional density bound and studies exceptional directions.
- [Spokes v1](papers/spokes-v1/spokes.pdf) estimates the chance of hitting a ball at the midpoint in the original isotropic Gaussian metric and excludes doubly infinite geodesics, using the proposed directed limit estimates.
- [Midpoints](papers/midpoints-v1/midpoints.pdf) counts which directions can send a geodesic through a small disk in a directed scaling limit. For a unit disk and all bounded slopes it gives the reciprocal variance up to constants, excluding doubly infinite geodesics in those limits.
- [Facets](papers/facets-v1/facets.pdf) proposes that inside any facet the fluctuations grow more slowly than every positive power. With the counting lower bound, this excludes two-dimensional flat patches on the cubic lattice. A flat segment remains possible under this argument.
- [Fans](papers/fans-v1/fans.pdf) proposes a variational formula for slow passage in the smooth isotropic model. It relates the probabilities of a delay and a saving of the same size, and gives a numerical test for the fluctuation exponent from the costs of delaying a point trip and imposing a slope.
- [Routes](papers/routes-v1/routes.pdf) proposes a sharp probability of early arrival, including the periodic factor for discrete times, and analyticity and positive curvature of the rate. It applies to useful lattice laws bounded away from zero in every dimension $d\ge2$.
- [Tilts](papers/tilts-v1/tilts.pdf) proposes a power saving below the time constant with inverse polynomial probability for every lattice endpoint under a useful edge law, and gives a lower bound on the spread under exponential tilts.
- [Wedges](papers/wedges-v1/wedges.pdf) proposes a sharp early-arrival probability and analytic pressure in each directed limit. Theorem C characterizes the exponent in the original metric by the variance and relative entropy of tilted finite trips. The numerical value is open.
- [Hinges](papers/hinges-v1/hinges.pdf) proposes a joint Brownian bridge and exponential limit for fast trips in the original metric, including a saving of $\sqrt N$ over distance $N$. Theorem B gives a uniform estimate on the Laplace transform.
- [Bridges](papers/bridges-v1/bridges.pdf) gives a proposed joint scaling limit for **unusually fast paths**. In each directed limit the minimizing path approaches a planar Brownian bridge and the extra time saved approaches an independent exponential variable. Corollary 7.1 gives an iterated limit in the original metric. The ordinary fluctuation law is still open.
- [Switches](papers/switches-v1/switches.pdf) proposes a lower growth index of $1/48$ in the smooth Gaussian model. It compares two arbitrary large distances. The proof uses local changes of the directed limit whose exact savings add.
- [Cuts](papers/cuts-v1/cuts.pdf) gives a proposed lower power exponent of at least $3/217$ for the square root of the variance at **every endpoint** in the cubic lattice with useful weights. Its interval estimate needs no moments. With [Widths](papers/widths-v1/widths.pdf) it gives $C^{1,\alpha}$ for $\alpha<2/93$ under an exponential moment assumption. This develops the [counting method in fpp-agents](AGENT-PAPERS.md).
- [Pulses](papers/pulses-v1/pulses.pdf) proposes power bounds on the **ratio** of the fluctuations at any two large distances, uniformly over the smooth Gaussian models. It gives subsequential directed limits at all scales and reduces the existence of an exponent to a comparison between two limiting fields.
- [Boxes](papers/boxes-v1/boxes.pdf) finds a polynomial chance of beating the time constant by a positive power on a fixed lattice ray, for almost every supporting normal. The estimate alone leaves the variance open.
- [Halves](papers/halves-v1/halves.pdf) bounds the error in the negative logarithm of a fast-passage probability by $C\log n$. On the lattice this argument is independent of the fluctuation papers. The isotropic application shows how to test the exponent by looking at trips arriving $\sqrt n$ early.
- [Orbits](papers/orbits-v1/orbits.pdf) selects a directed limit of the isotropic model with one exponent at both temporal ends. It computes the local oscillation exponents of all geodesics and endpoint costs in that limit. The exponent for the full sequence is still open.
- [Delta](papers/delta-v1/delta.pdf) compares the chance of two nearby crossings with the variance of a conditional prediction. For a self-similar directed limit the conjecture $\chi=7/29$ is equivalent to a collision exponent of $5/6$.
- [Sheets](papers/sheets-v1/sheets.pdf) bounds the two exponents by a midpoint test. A common sheet law along every sequence of record distances would give regular variation and convergence of the entire metric. The identification of that law is open.
- [Fixed](papers/fixed-v1/fixed.pdf) proposes a power lower bound at every large distance on a prescribed lattice ray under two-sided quadratic growth at that direction. It also compares the variance, bias, tails and wandering. There is a version for anisotropic sections.
- [Ridges](papers/ridges-v1/ridges.pdf) proposes global $C^{1,\alpha}$ regularity of the limit shape on the cubic lattice for useful laws with an exponential moment and a uniform component. This includes exponential weights. No geometric assumption is imposed.
- [Prism](papers/prism-v1/prism.pdf) proposes a positive power lower bound at every large distance in a smooth isotropic Gaussian model. For lattice laws with a uniform component, including exponential weights, it gives a positive power for the maximum in each large annulus near a ray. The endpoint may vary with the scale.
- [Braids](papers/braids-v1/braids.pdf) gives a proposed upper exponent strictly below $1/3$ for specific rotationally invariant continuum metrics, including monotone functions of smoothed white noise. The proof uses rotations and two transverse directions.
- [Widths](papers/widths-v1/widths.pdf) gives a proposed lattice upper bound of order $n^{1/3+o(1)}$ under a quadratic support condition in one transverse direction. There is always at least one such direction.
- [Observations](papers/layers-v1/layers.pdf) strengthens the lower estimates of [Forecasts](papers/forecasts-v1/forecasts.pdf) and [Planes](papers/planes-v1/planes.pdf). The lower bound grows faster than all powers of the logarithm. In the continuum it applies at every sufficiently large distance. On the lattice it applies to a maximum in each large annulus.
- [Shells](papers/shells-v1/shells.pdf) gives a shorter argument for a weaker lattice lower bound via exploration from the two ends.

The [detailed guide](THREE.md) explains the scope of each result and what the finite checks test.

## PDFs, sources and timestamps

| Manuscript | Files | Submitted in UTC | Bitcoin block |
|---|---|---|---|
| [Defects v1](papers/defects-v1/defects.pdf) | [TeX](papers/defects-v1/defects.tex) · [OTS](papers/defects-v1/defects.pdf.ots) · [Report](papers/defects-v1/report.json) | 2026-12-25 12:11:41 | Pending |
| [Diamond v1](papers/diamond-v1/diamond.pdf) | [TeX](papers/diamond-v1/diamond.tex) · [OTS](papers/diamond-v1/diamond.pdf.ots) · [Report](papers/diamond-v1/report.json) | 2026-12-20 19:59:40 | Pending |
| [Stars v1](papers/stars-v1/stars.pdf) | [TeX](papers/stars-v1/stars.tex) · [OTS](papers/stars-v1/stars.pdf.ots) · [Report](papers/stars-v1/report.json) | 2026-12-17 01:21:19 | Pending |
| [Arcs v1](papers/arcs-v1/arcs.pdf) | [TeX](papers/arcs-v1/arcs.tex) · [OTS](papers/arcs-v1/arcs.pdf.ots) · [Report](papers/arcs-v1/report.json) | 2026-12-17 00:59:19 | Pending |
| [Triangles v1](papers/triangles-v1/triangles.pdf) | [TeX](papers/triangles-v1/triangles.tex) · [OTS](papers/triangles-v1/triangles.pdf.ots) · [Report](papers/triangles-v1/report.json) | 2026-12-16 23:57:05 | 980482 |
| [Dominoes v1](papers/dominoes-v1/dominoes.pdf) | [TeX](papers/dominoes-v1/dominoes.tex) · [OTS](papers/dominoes-v1/dominoes.pdf.ots) · [Report](papers/dominoes-v1/report.json) | 2026-12-16 12:57:12 | 980415, 980420, 980421 |
| [Passengers v1](papers/passengers-v1/passengers.pdf) | [TeX](papers/passengers-v1/passengers.tex) · [OTS](papers/passengers-v1/passengers.pdf.ots) · [Report](papers/passengers-v1/report.json) | 2026-12-16 12:22:54 | 980410 |
| [Chorus v1](papers/chorus-v1/chorus.pdf) | [TeX](papers/chorus-v1/chorus.tex) · [OTS](papers/chorus-v1/chorus.pdf.ots) · [Report](papers/chorus-v1/report.json) | 2026-12-16 11:40:14 | 980407 |
| [Echoes v1](papers/echoes-v1/echoes.pdf) | [TeX](papers/echoes-v1/echoes.tex) · [OTS](papers/echoes-v1/echoes.pdf.ots) · [Report](papers/echoes-v1/report.json) | 2026-12-16 11:19:48 | 980400 |
| [Tremors v1](papers/tremors-v1/tremors.pdf) | [TeX](papers/tremors-v1/tremors.tex) · [OTS](papers/tremors-v1/tremors.pdf.ots) · [Report](papers/tremors-v1/report.json) | 2026-12-16 10:56:33 | 980398, 980400 |
| [Tapers v1](papers/tapers-v1/tapers.pdf) | [TeX](papers/tapers-v1/tapers.tex) · [OTS](papers/tapers-v1/tapers.pdf.ots) · [Report](papers/tapers-v1/report.json) | 2026-12-16 10:19:22 | 980398, 980400 |
| [Arbors v1](papers/arbors-v1/arbors.pdf) | [TeX](papers/arbors-v1/arbors.tex) · [OTS](papers/arbors-v1/arbors.pdf.ots) · [Report](papers/arbors-v1/report.json) | 2026-12-16 09:47:10 | 980398, 980400 |
| [Frequencies v1](papers/frequencies-v1/frequencies.pdf) | [TeX](papers/frequencies-v1/frequencies.tex) · [OTS](papers/frequencies-v1/frequencies.pdf.ots) · [Report](papers/frequencies-v1/report.json) | 2026-12-16 09:27:16 | 980392 |
| [Grips v1](papers/grips-v1/grips.pdf) | [TeX](papers/grips-v1/grips.tex) · [OTS](papers/grips-v1/grips.pdf.ots) · [Report](papers/grips-v1/report.json) | 2026-12-16 08:33:06 | 980390, 980392 |
| [Rivets v1](papers/rivets-v1/rivets.pdf) | [TeX](papers/rivets-v1/rivets.tex) · [OTS](papers/rivets-v1/rivets.pdf.ots) · [Report](papers/rivets-v1/report.json) | 2026-12-16 07:44:30 | 980384 |
| [Pivots v1](papers/pivots-v1/pivots.pdf) | [TeX](papers/pivots-v1/pivots.tex) · [OTS](papers/pivots-v1/pivots.pdf.ots) · [Report](papers/pivots-v1/report.json) | 2026-12-16 06:32:13 | 980379 |
| [Orchards v1](papers/orchards-v1/orchards.pdf) | [TeX](papers/orchards-v1/orchards.tex) · [OTS](papers/orchards-v1/orchards.pdf.ots) · [Report](papers/orchards-v1/report.json) | 2026-12-16 05:47:08 | 980373 |
| [Detours v1](papers/detours-v1/detours.pdf) | [TeX](papers/detours-v1/detours.tex) · [OTS](papers/detours-v1/detours.pdf.ots) · [Report](papers/detours-v1/report.json) | 2026-12-16 05:06:22 | 980373 |
| [Currents v1](papers/currents-v1/currents.pdf) | [TeX](papers/currents-v1/currents.tex) · [OTS](papers/currents-v1/currents.pdf.ots) · [Report](papers/currents-v1/report.json) | 2026-12-16 04:21:51 | 980366 |
| [Islands v1](papers/islands-v1/islands.pdf) | [TeX](papers/islands-v1/islands.tex) · [OTS](papers/islands-v1/islands.pdf.ots) · [Report](papers/islands-v1/report.json) | 2026-12-16 02:53:57 | 980359 |
| [Skein v1](papers/skein-v1/skein.pdf) | [TeX](papers/skein-v1/skein.tex) · [OTS](papers/skein-v1/skein.pdf.ots) · [Report](papers/skein-v1/report.json) | 2026-12-16 02:03:46 | 980354 |
| [Chimes v1](papers/chimes-v1/chimes.pdf) | [TeX](papers/chimes-v1/chimes.tex) · [OTS](papers/chimes-v1/chimes.pdf.ots) · [Report](papers/chimes-v1/report.json) | 2026-12-16 01:22:19 | 980348 |
| [Crossroads v1](papers/crossroads-v1/crossroads.pdf) | [TeX](papers/crossroads-v1/crossroads.tex) · [OTS](papers/crossroads-v1/crossroads.pdf.ots) · [Report](papers/crossroads-v1/report.json) | 2026-12-16 00:55:51 | 980345 |
| [Tangles v1](papers/tangles-v1/tangles.pdf) | [TeX](papers/tangles-v1/tangles.tex) · [OTS](papers/tangles-v1/tangles.pdf.ots) · [Report](papers/tangles-v1/report.json) | 2026-12-16 00:35:20 | 980345 |
| [Bands v1](papers/bands-v1/bands.pdf) | [TeX](papers/bands-v1/bands.tex) · [OTS](papers/bands-v1/bands.pdf.ots) · [Report](papers/bands-v1/report.json) | 2026-12-16 00:07:50 | 980342 |
| [Rails v1](papers/rails-v1/rails.pdf) | [TeX](papers/rails-v1/rails.tex) · [OTS](papers/rails-v1/rails.pdf.ots) · [Report](papers/rails-v1/report.json) | 2026-12-15 23:53:23 | 980339, 980340 |
| [Crowns v1](papers/crowns-v1/crowns.pdf) | [TeX](papers/crowns-v1/crowns.tex) · [OTS](papers/crowns-v1/crowns.pdf.ots) · [Report](papers/crowns-v1/report.json) | 2026-12-15 23:34:22 | 980339, 980340 |
| [Lenses v1](papers/lenses-v1/lenses.pdf) | [TeX](papers/lenses-v1/lenses.tex) · [OTS](papers/lenses-v1/lenses.pdf.ots) · [Report](papers/lenses-v1/report.json) | 2026-12-15 23:16:23 | 980339, 980340 |
| [Compass v1](papers/compass-v1/compass.pdf) | [TeX](papers/compass-v1/compass.tex) · [OTS](papers/compass-v1/compass.pdf.ots) · [Report](papers/compass-v1/report.json) | 2026-12-15 22:37:46 | 980334 |
| [Meridians v1](papers/meridians-v1/meridians.pdf) | [TeX](papers/meridians-v1/meridians.tex) · [OTS](papers/meridians-v1/meridians.pdf.ots) · [Report](papers/meridians-v1/report.json) | 2026-12-15 22:19:10 | 980333, 980334 |
| [Locks v1](papers/locks-v1/locks.pdf) | [TeX](papers/locks-v1/locks.tex) · [OTS](papers/locks-v1/locks.pdf.ots) · [Report](papers/locks-v1/report.json) | 2026-12-15 21:49:51 | 980330 |
| [Levels v1](papers/levels-v1/levels.pdf) | [TeX](papers/levels-v1/levels.tex) · [OTS](papers/levels-v1/levels.pdf.ots) · [Report](papers/levels-v1/report.json) | 2026-12-15 20:49:11 | 980323 |
| [Ramp v1](papers/ramp-v1/ramp.pdf) | [TeX](papers/ramp-v1/ramp.tex) · [OTS](papers/ramp-v1/ramp.pdf.ots) · [Report](papers/ramp-v1/report.json) | 2026-12-15 19:46:07 | 980319 |
| [Palm v1](papers/palm-v1/palm.pdf) | [TeX](papers/palm-v1/palm.tex) · [OTS](papers/palm-v1/palm.pdf.ots) · [Report](papers/palm-v1/report.json) | 2026-12-15 18:13:06 | 980313, 980314 |
| [Slice v1](papers/slice-v1/slice.pdf) | [TeX](papers/slice-v1/slice.tex) · [OTS](papers/slice-v1/slice.pdf.ots) · [Report](papers/slice-v1/report.json) | 2026-12-15 17:52:07 | 980307 |
| [Ports v1](papers/ports-v1/ports.pdf) | [TeX](papers/ports-v1/ports.tex) · [OTS](papers/ports-v1/ports.pdf.ots) · [Report](papers/ports-v1/report.json) | 2026-12-15 16:56:08 | 980300 |
| [Inside v1](papers/inside-v1/inside.pdf) | [TeX](papers/inside-v1/inside.tex) · [OTS](papers/inside-v1/inside.pdf.ots) · [Report](papers/inside-v1/report.json) | 2026-12-15 16:05:19 | 980298 |
| [Typical v1](papers/typical-v1/typical.pdf) | [TeX](papers/typical-v1/typical.tex) · [OTS](papers/typical-v1/typical.pdf.ots) · [Report](papers/typical-v1/report.json) | 2026-12-15 15:15:50 | 980292 |
| [Dual v1](papers/dual-v1/dual.pdf) | [TeX](papers/dual-v1/dual.tex) · [OTS](papers/dual-v1/dual.pdf.ots) · [Report](papers/dual-v1/report.json) | 2026-12-15 15:02:24 | 980292 |
| [Relays v1](papers/relays-v1/relays.pdf) | [TeX](papers/relays-v1/relays.tex) · [OTS](papers/relays-v1/relays.pdf.ots) · [Report](papers/relays-v1/report.json) | 2026-12-15 14:31:11 | 980292 |
| [Traces v1](papers/traces-v1/traces.pdf) | [TeX](papers/traces-v1/traces.tex) · [OTS](papers/traces-v1/traces.pdf.ots) · [Report](papers/traces-v1/report.json) | 2026-12-15 13:51:24 | 980284 |
| [Ladders v1](papers/ladders-v1/ladders.pdf) | [TeX](papers/ladders-v1/ladders.tex) · [OTS](papers/ladders-v1/ladders.pdf.ots) · [Report](papers/ladders-v1/report.json) | 2026-12-15 13:02:51 | 980284 |
| [Windows v1](papers/windows-v1/windows.pdf) | [TeX](papers/windows-v1/windows.tex) · [OTS](papers/windows-v1/windows.pdf.ots) · [Report](papers/windows-v1/report.json) | 2026-12-15 12:17:50 | 980275 |
| [Breadth v1](papers/breadth-v1/breadth.pdf) | [TeX](papers/breadth-v1/breadth.tex) · [OTS](papers/breadth-v1/breadth.pdf.ots) · [Report](papers/breadth-v1/report.json) | 2026-12-15 11:56:35 | 980275 |
| [Sections v1](papers/sections-v1/sections.pdf) | [TeX](papers/sections-v1/sections.tex) · [OTS](papers/sections-v1/sections.pdf.ots) · [Report](papers/sections-v1/report.json) | 2026-12-15 11:23:56 | 980275 |
| [Bypass v1](papers/bypass-v1/bypass.pdf) | [TeX](papers/bypass-v1/bypass.tex) · [OTS](papers/bypass-v1/bypass.pdf.ots) · [Report](papers/bypass-v1/report.json) | 2026-12-15 10:46:07 | 980275 |
| [Prices v1](papers/prices-v1/prices.pdf) | [TeX](papers/prices-v1/prices.tex) · [OTS](papers/prices-v1/prices.pdf.ots) · [Report](papers/prices-v1/report.json) | 2026-12-15 10:23:41 | 980269 |
| [Aperture v1](papers/aperture-v1/aperture.pdf) | [TeX](papers/aperture-v1/aperture.tex) · [OTS](papers/aperture-v1/aperture.pdf.ots) · [Report](papers/aperture-v1/report.json) | 2026-12-15 09:37:16 | 980264 |
| [Bearings v1](papers/bearings-v1/bearings.pdf) | [TeX](papers/bearings-v1/bearings.tex) · [OTS](papers/bearings-v1/bearings.pdf.ots) · [Report](papers/bearings-v1/report.json) | 2026-12-15 08:37:34 | 980259 |
| [Edge v1](papers/edge-v1/edge.pdf) | [TeX](papers/edge-v1/edge.tex) · [OTS](papers/edge-v1/edge.pdf.ots) · [Report](papers/edge-v1/report.json) | 2026-12-15 07:40:37 | 980250, 980251 |
| [Hills v1](papers/hills-v1/hills.pdf) | [TeX](papers/hills-v1/hills.tex) · [OTS](papers/hills-v1/hills.pdf.ots) · [Report](papers/hills-v1/report.json) | 2026-12-15 06:31:49 | 980245 |
| [Forks v1](papers/forks-v1/forks.pdf) | [TeX](papers/forks-v1/forks.tex) · [OTS](papers/forks-v1/forks.pdf.ots) · [Report](papers/forks-v1/report.json) | 2026-12-15 06:05:53 | 980245 |
| [Pairs v1](papers/pairs-v1/pairs.pdf) | [TeX](papers/pairs-v1/pairs.tex) · [OTS](papers/pairs-v1/pairs.pdf.ots) · [Report](papers/pairs-v1/report.json) | 2026-12-15 05:12:09 | 980238 |
| [Flux v1](papers/flux-v1/flux.pdf) | [TeX](papers/flux-v1/flux.tex) · [OTS](papers/flux-v1/flux.pdf.ots) · [Report](papers/flux-v1/report.json) | 2026-12-15 04:50:45 | 980236 |
| [Tangent v1](papers/tangent-v1/tangent.pdf) | [TeX](papers/tangent-v1/tangent.tex) · [OTS](papers/tangent-v1/tangent.pdf.ots) · [Report](papers/tangent-v1/report.json) | 2026-12-15 04:26:38 | 980236 |
| [Holes v1](papers/holes-v1/holes.pdf) | [TeX](papers/holes-v1/holes.tex) · [OTS](papers/holes-v1/holes.pdf.ots) · [Report](papers/holes-v1/report.json) | 2026-12-15 03:41:22 | 980230 |
| [Spectrum v1](papers/spectrum-v1/spectrum.pdf) | [TeX](papers/spectrum-v1/spectrum.tex) · [OTS](papers/spectrum-v1/spectrum.pdf.ots) · [Report](papers/spectrum-v1/report.json) | 2026-12-15 03:25:10 | 980230 |
| [Budget v1](papers/budget-v1/budget.pdf) | [TeX](papers/budget-v1/budget.tex) · [OTS](papers/budget-v1/budget.pdf.ots) · [Report](papers/budget-v1/report.json) | 2026-12-15 02:46:34 | 980223 |
| [Rays v1](papers/rays-v1/rays.pdf) | [TeX](papers/rays-v1/rays.tex) · [OTS](papers/rays-v1/rays.pdf.ots) · [Report](papers/rays-v1/report.json) | 2026-12-15 02:14:48 | 980216, 980221 |
| [Spokes v1](papers/spokes-v1/spokes.pdf) | [TeX](papers/spokes-v1/spokes.tex) · [OTS](papers/spokes-v1/spokes.pdf.ots) · [Report](papers/spokes-v1/report.json) | 2026-12-15 01:52:09 | 980211 |
| [Midpoints v1](papers/midpoints-v1/midpoints.pdf) | [TeX](papers/midpoints-v1/midpoints.tex) · [OTS](papers/midpoints-v1/midpoints.pdf.ots) · [Report](papers/midpoints-v1/report.json) | 2026-12-15 01:31:05 | 980211 |
| [Facets v1](papers/facets-v1/facets.pdf) | [TeX](papers/facets-v1/facets.tex) · [OTS](papers/facets-v1/facets.pdf.ots) · [Report](papers/facets-v1/report.json) | 2026-12-15 00:47:07 | 980211 |
| [Fans v1](papers/fans-v1/fans.pdf) | [TeX](papers/fans-v1/fans.tex) · [OTS](papers/fans-v1/fans.pdf.ots) · [Report](papers/fans-v1/report.json) | 2026-12-15 00:14:57 | 980206 |
| [Routes v1](papers/routes-v1/routes.pdf) | [TeX](papers/routes-v1/routes.tex) · [OTS](papers/routes-v1/routes.pdf.ots) · [Report](papers/routes-v1/report.json) | 2026-12-14 23:45:05 | 980204, 980206 |
| [Tilts v1](papers/tilts-v1/tilts.pdf) | [TeX](papers/tilts-v1/tilts.tex) · [OTS](papers/tilts-v1/tilts.pdf.ots) · [Report](papers/tilts-v1/report.json) | 2026-12-14 23:26:20 | 980202 |
| [Wedges v1](papers/wedges-v1/wedges.pdf) | [TeX](papers/wedges-v1/wedges.tex) · [OTS](papers/wedges-v1/wedges.pdf.ots) · [Report](papers/wedges-v1/report.json) | 2026-12-14 23:03:29 | 980199 |
| [Hinges v1](papers/hinges-v1/hinges.pdf) | [TeX](papers/hinges-v1/hinges.tex) · [OTS](papers/hinges-v1/hinges.pdf.ots) · [Report](papers/hinges-v1/report.json) | 2026-12-14 22:28:40 | 980199 |
| [Bridges v1](papers/bridges-v1/bridges.pdf) | [TeX](papers/bridges-v1/bridges.tex) · [OTS](papers/bridges-v1/bridges.pdf.ots) · [Report](papers/bridges-v1/report.json) | 2026-12-14 22:06:50 | 980194 |
| [Switches v1](papers/switches-v1/switches.pdf) | [TeX](papers/switches-v1/switches.tex) · [OTS](papers/switches-v1/switches.pdf.ots) · [Report](papers/switches-v1/report.json) | 2026-12-14 21:50:31 | 980194 |
| [Cuts v1](papers/cuts-v1/cuts.pdf) | [TeX](papers/cuts-v1/cuts.tex) · [OTS](papers/cuts-v1/cuts.pdf.ots) · [Report](papers/cuts-v1/report.json) | 2026-12-14 21:32:17 | 980194 |
| [Pulses v1](papers/pulses-v1/pulses.pdf) | [TeX](papers/pulses-v1/pulses.tex) · [OTS](papers/pulses-v1/pulses.pdf.ots) · [Report](papers/pulses-v1/report.json) | 2026-12-14 20:52:24 | 980192 |
| [Boxes v1](papers/boxes-v1/boxes.pdf) | [TeX](papers/boxes-v1/boxes.tex) · [OTS](papers/boxes-v1/boxes.pdf.ots) · [Report](papers/boxes-v1/report.json) | 2026-12-14 20:15:47 | 980184 |
| [Halves v1](papers/halves-v1/halves.pdf) | [TeX](papers/halves-v1/halves.tex) · [OTS](papers/halves-v1/halves.pdf.ots) · [Report](papers/halves-v1/report.json) | 2026-12-14 19:56:18 | 980181 |
| [Orbits v1](papers/orbits-v1/orbits.pdf) | [TeX](papers/orbits-v1/orbits.tex) · [OTS](papers/orbits-v1/orbits.pdf.ots) · [Report](papers/orbits-v1/report.json) | 2026-12-14 19:37:30 | 980181 |
| [Delta v1](papers/delta-v1/delta.pdf) | [TeX](papers/delta-v1/delta.tex) · [OTS](papers/delta-v1/delta.pdf.ots) · [Report](papers/delta-v1/report.json) | 2026-12-14 19:15:52 | 980181 |
| [Sheets v1](papers/sheets-v1/sheets.pdf) | [TeX](papers/sheets-v1/sheets.tex) · [OTS](papers/sheets-v1/sheets.pdf.ots) · [Report](papers/sheets-v1/report.json) | 2026-12-14 18:42:07 | 980181 |
| [Fixed v1](papers/fixed-v1/fixed.pdf) | [TeX](papers/fixed-v1/fixed.tex) · [OTS](papers/fixed-v1/fixed.pdf.ots) · [Report](papers/fixed-v1/report.json) | 2026-12-14 18:13:30 | 980175 |
| [Ridges v1](papers/ridges-v1/ridges.pdf) | [TeX](papers/ridges-v1/ridges.tex) · [OTS](papers/ridges-v1/ridges.pdf.ots) · [Report](papers/ridges-v1/report.json) | 2026-12-14 17:45:20 | 980169 |
| [Prism v1](papers/prism-v1/prism.pdf) | [TeX](papers/prism-v1/prism.tex) · [OTS](papers/prism-v1/prism.pdf.ots) · [Report](papers/prism-v1/report.json) | 2026-12-14 17:23:19 | 980169 |
| [Observations v1](papers/layers-v1/layers.pdf) | [TeX](papers/layers-v1/layers.tex) · [OTS](papers/layers-v1/layers.pdf.ots) · [Report](papers/layers-v1/report.json) | 2026-12-14 16:18:25 | 980165 |
| [Planes v1](papers/planes-v1/planes.pdf) | [TeX](papers/planes-v1/planes.tex) · [OTS](papers/planes-v1/planes.pdf.ots) · [Report](papers/planes-v1/report.json) | 2026-12-14 15:43:10 | 980159 |
| [Forecasts v1](papers/forecasts-v1/forecasts.pdf) | [TeX](papers/forecasts-v1/forecasts.tex) · [OTS](papers/forecasts-v1/forecasts.pdf.ots) · [Report](papers/forecasts-v1/report.json) | 2026-12-14 15:07:53 | 980155 |
| [Braids v1](papers/braids-v1/braids.pdf) | [TeX](papers/braids-v1/braids.tex) · [OTS](papers/braids-v1/braids.pdf.ots) · [Report](papers/braids-v1/report.json) | 2026-12-14 14:04:33 | 980149 |
| [Widths v1](papers/widths-v1/widths.pdf) | [TeX](papers/widths-v1/widths.tex) · [OTS](papers/widths-v1/widths.pdf.ots) · [Report](papers/widths-v1/report.json) | 2026-12-14 13:04:44 | 980137, 980138 |
| [Shells v1](papers/shells-v1/shells.pdf) | [TeX](papers/shells-v1/shells.tex) · [OTS](papers/shells-v1/shells.pdf.ots) · [Report](papers/shells-v1/report.json) | 2026-12-14 12:43:58 | 980137, 980138 |

### PDF digests

SHA-256 hashes are listed below. The [full index](index.json) gives matching source digests and reproducible build epochs.

```text
099b8216ba86a4e56b7fd3a9817002b6a6aa54fa0f60e906e070b825247bb8a9  papers/defects-v1/defects.pdf
879a1dc7eb16447b54d60399a1709b128bc4524d6a30eb83344bef7e8cf6d322  papers/diamond-v1/diamond.pdf
e80d711d5899195fa9f751efec511e49e68c49028e4dbb36ff4cca6e03706eff  papers/stars-v1/stars.pdf
408b9f4a20dc511539f1fb71e90038edbb4e6c9d409efd49bf16d86a80fc8d37  papers/arcs-v1/arcs.pdf
8b4d6dcf4b1cdf00de26e46d44ad4ecef1bd2d0c09e8c9cf7af2b879c04dc60e  papers/triangles-v1/triangles.pdf
1331cc92152ea1a3328b98e67c118cfc4a98071b6a87abdd23c79cb0e442e2ea  papers/dominoes-v1/dominoes.pdf
8d33b7d845c7d5d7c0a453a5925b6c7cd51ac6b4b4915c23be214976554e532b  papers/passengers-v1/passengers.pdf
1deb322cc3a4991d7cfc1b563872c843bbc8b20efd85c44d019c60f561a401ab  papers/chorus-v1/chorus.pdf
a3fafb0db75ffcf2e3069906c08c5c10b470f44d2a7b73b96f497a90956c5be6  papers/echoes-v1/echoes.pdf
22148c00734604886d964096a4089f5ed69d43549dbad37d2e26254c1b8fa101  papers/tremors-v1/tremors.pdf
547f2c73ce47012eeb76ab0ced9da182b163ccd2a8fc7c9f92d295ce99d6aeed  papers/tapers-v1/tapers.pdf
426bcce45b596cfccdb619201286cbbb3e65fa1b73ba00cc4b967e2ae0da10aa  papers/arbors-v1/arbors.pdf
5b3ee397694aada6b8b359cc1593438ccce867d24d841347e480d9c0cfc75b69  papers/frequencies-v1/frequencies.pdf
a506e5ba5806dbd145979141e3a1abf3f1a8dca6b768617d180b6d03f299af33  papers/grips-v1/grips.pdf
149a810f4aa4b26abed623414f17e265e29e7a8a40e290fc3de47004da43730d  papers/rivets-v1/rivets.pdf
08931f57781a1d8960566a2ba515e9fac0b30f72a3081bd41fafaf4d59fd0585  papers/pivots-v1/pivots.pdf
3f020f09e7fbbc4c69c3273e402868fe26c29a5af7141ba2775718e4b6d16adc  papers/orchards-v1/orchards.pdf
e1d265bdc257490de3ea0bea196cc2a82fd65e268cca8e104d1aa609ba0146bd  papers/detours-v1/detours.pdf
5c57ea5415f32fb0c5e85120e80edcdb93feec1484e9874ba70caa29de3c5689  papers/currents-v1/currents.pdf
7e13fda726d8d98f8961df2c27f85aab4ca53b0ab6c4909257a0f22356b7a1fb  papers/islands-v1/islands.pdf
5530d44928b332fd0c57c671391c2371b1aa48ace50d4a05236d8f12c6f36c51  papers/skein-v1/skein.pdf
8500cbc61da6e4e66d5fefe4cc8b1221c60254e5e2d9b32d87eb21a116295cbd  papers/chimes-v1/chimes.pdf
7ddb70e10480f48c2242c880d3bcfb30ff4da5fce1ca9fa24f83be190c6caa85  papers/crossroads-v1/crossroads.pdf
fa8ab03832f48f72df74d68981f875c103f5b35708bf62c41e7fc7ee15a09735  papers/tangles-v1/tangles.pdf
590af9258fe0a5221dd6fa63370710578401d44d2ce44dacf9779ea00fbc511c  papers/bands-v1/bands.pdf
c02111313276d97483b571ea98614699da70d5f855d655d61d1573d42097590e  papers/rails-v1/rails.pdf
acba1a17ed68ca289b8b803aeab08adc2d957aa7dc132219c90dbc1ebddb953b  papers/crowns-v1/crowns.pdf
110dc4139714c11e5f25ceb00b85a6291c373be802f3b80509f68307409eeff3  papers/lenses-v1/lenses.pdf
d013febfbcb04172002066cf5570750d7fc5ad9cf7a6796f615756f499013c84  papers/compass-v1/compass.pdf
ac8f9a54e0d0f3cfbde5a865c48128846ebc2f1a86f71a0a30ad4376bfc1d2f2  papers/meridians-v1/meridians.pdf
369e5cf5baa02a97e958c871f699016cf1c1fe0cdaea26b5406d12a6e10717b5  papers/locks-v1/locks.pdf
221d7617de7e819fa712b1cfee477e080618e9b81f92c63335a161c69992d74b  papers/levels-v1/levels.pdf
11efd7f4879ceedac3f3c686e0c5eede05d0c77d916d5aabc194dd96f9c625a8  papers/ramp-v1/ramp.pdf
ca12653f9d1d2d4defbf36e865ab65aa160392712d2ab51f7b3364c287b096c5  papers/palm-v1/palm.pdf
400bc39b3d203a2097a0e5f06f9163d83f0b27bafccd639d3246556f9242ea2b  papers/slice-v1/slice.pdf
4e46306c713585d33886221a44bb6672077e4f370cde01acc59c93c5bdb6d673  papers/ports-v1/ports.pdf
e06e04742271d37668816a6b8679acadca93fc03623a074c7dbff28644827ffd  papers/inside-v1/inside.pdf
5a0245f784f5fd9f146e4b8976aa0ceca5f3f898fb730990fc07736b9457d3a7  papers/typical-v1/typical.pdf
1322b366b10198dfc7bb383477c9714c13cac62628c4abe2a9d86166ebf8be94  papers/dual-v1/dual.pdf
8fb73b578cd5b3bb2ccd598d1d6f5a3a9ec911da42ad6d99e82196ecddcfff76  papers/relays-v1/relays.pdf
24603b8b39ac9326925ccde7f173e590789e8d4b2d36bca06f87f5e0114b8bc2  papers/traces-v1/traces.pdf
ad42a9df139214f608098e62459be62032fd594ba02dd12b1c6edb46c93c06fa  papers/ladders-v1/ladders.pdf
b7c666e2e7892f34914548f2ae6aac88f554f39806d1d1b94305559457feb845  papers/windows-v1/windows.pdf
8422f3e54ab221093501266fccfa55c79d25e6bfd5520ce5644261694b91f861  papers/breadth-v1/breadth.pdf
8de1f972980c405a9167baf22d04ca5552b7cd91d106138923197de17253ca46  papers/sections-v1/sections.pdf
4f416910335caba9576dceb6b87820b46f78b65dcba733b0793a36b91547ec88  papers/bypass-v1/bypass.pdf
3c0ccbc384b9c19df07a7eb69ebdfbc86b455408c042a2a8b32e1e020c00bdbd  papers/prices-v1/prices.pdf
dbf2f9ea237e23c8894ee3fe523933e506dbd5883317301f2973b72152995084  papers/aperture-v1/aperture.pdf
5a1c1272be18f0d620090495c4b5006e63b26f6cf3d02d1ec713716891c381a2  papers/bearings-v1/bearings.pdf
3087d9b66ad6bb87ec05d034e161c0f492bd7ad72ca9fa8032bfab9a65280651  papers/edge-v1/edge.pdf
e4376d9b83d927397bcc13f732b5e3ccc10da0add4f024be15bec8fc5ad2f123  papers/hills-v1/hills.pdf
77efbf7723648e0c95e364e8d8cad2f29f5eabed0ac2a7e10a93ec014ad0dbe1  papers/forks-v1/forks.pdf
0d07b7c242a807b81bf7452742bd0253c7bafc9f66b285a285094b4071c38249  papers/pairs-v1/pairs.pdf
47f85478829c685fd830e6d3ea5e0bb6a30b8f8492a5bc466e61e5b2a687223b  papers/flux-v1/flux.pdf
5bd87c2c2fa64e5ae8d22365ff15caf189cda12a11458be7fe3832fc9d924fc0  papers/tangent-v1/tangent.pdf
92179ab8823c11c97440acba5038494310f6817533b56be45de264dc0dee3bc1  papers/holes-v1/holes.pdf
6479980190123c9c08d59f1013fd20bfaeecebf72c31cbd96d1b3cb52dd2ec00  papers/spectrum-v1/spectrum.pdf
1fc71e1ddc2b2a2226b519ffc675d8b3eeb899e2178055abd9c5a72d0863d821  papers/budget-v1/budget.pdf
aaad35076f1eeea3e51ef53446b575faf802d3e2d1da78907585316d7e146ead  papers/rays-v1/rays.pdf
5bc810750f13f6f10d5d6d04c2c584be4465c6f070e95053abba77ee1554a525  papers/spokes-v1/spokes.pdf
3d04927da0dfca447b1cb8401ff124dc8db0e6ae7a69af30d5e08552c204371b  papers/midpoints-v1/midpoints.pdf
ca19e49a4468c08a591d12bee4ee9f80bdda1becaabc0188f855d2243ef8adf7  papers/facets-v1/facets.pdf
7dc4086177310c5a2ebf9d60ba185aaa0cbbacbe75072a716ec4d0b5dbcb9e27  papers/fans-v1/fans.pdf
5ec90077d2c7092022790c866b7ecdc1aaeaafb8be7211253a1bd76f036b18d6  papers/routes-v1/routes.pdf
188e6932c85f42a99bde7bd87ca9dabdf61822fc8da0ed23cce39e1aa6148662  papers/tilts-v1/tilts.pdf
f57801e0daa9116b80a0683a4b8802dbc4e872e92e74e985afed76b8626effed  papers/wedges-v1/wedges.pdf
83505410660394a21ea424ccdfc7cd23fbd199017e499d13aaee96763d16d356  papers/hinges-v1/hinges.pdf
4fba0b677ba84f657e6543e5c630eb9327bfc5281ff0d6778b3dafd5efb01e05  papers/bridges-v1/bridges.pdf
4880f1d0000904e24840e163e099909061cf3fc1a2e23085a7d537fb245fd8c2  papers/switches-v1/switches.pdf
b432a4e362e6081235a50d439f403673b52ec1f5a931e9e5c333eea8331c14bf  papers/cuts-v1/cuts.pdf
484b0944badcc86b66b8377aaf2a1a710e85b5799c80ac351bbb1e0e3884d4b2  papers/pulses-v1/pulses.pdf
9debbd76b0ab7d68499583647e6189808b34df8a21c4821cede34b54ac938838  papers/boxes-v1/boxes.pdf
efb8df6b1d8ead4a6d85875b28d67985687535bc4dd59f578982ccf1baf50ed8  papers/halves-v1/halves.pdf
e7ed1755326ed67b071eed0a692d39bb78e430a0a9241361f5a1ebf41847ec54  papers/orbits-v1/orbits.pdf
d560efcffe2c6529ecabe1ec2450f0a8f61c6057997d92cacac61e4bb4199b83  papers/delta-v1/delta.pdf
14181145d21023f107d654cf52a3cf06b3837f8d2dd598eca4f1864a604f56c8  papers/sheets-v1/sheets.pdf
fd9f41e8a0e4699b877dcf28f95ac7463a067dfc0bd631636a5c6ce75a4e9fa5  papers/fixed-v1/fixed.pdf
780428a10ccc71b1adb799395f60df68b9577b19dab2bf2973f51940b764ba81  papers/ridges-v1/ridges.pdf
57abbdb0531cf7ba5cdf5e6204e4318a95f798cf9c01c0da7904841f476d151a  papers/prism-v1/prism.pdf
9124b4ce4ddd4898de47cfc35e15acb3453e02efd0c9f019b437e6fb85132513  papers/layers-v1/layers.pdf
e1f87bf0522c2e6db70e210530d3f252a7bad679a59db6a44185254698a8ffb4  papers/planes-v1/planes.pdf
97d9d30d61192c01cdcd1aa43a26a290009941bb00e9ad31bf1e93a21d05e1d6  papers/forecasts-v1/forecasts.pdf
79f26f11a372e53ec7d7fb51bb3a576c0b5a8153212604ca828c5ce35a26a42a  papers/braids-v1/braids.pdf
4dec334df7434ebd4e504bcdc6d54c9209d3c43a1fec864dda4cf4a06021117f  papers/widths-v1/widths.pdf
bc0608a037818ec21d1057dbed58c22613bde953b12b419a311db0b90d621c29  papers/shells-v1/shells.pdf
```

## Verification

Each directory preserves one version of a PDF, its LaTeX source, a manifest and separate OpenTimestamps receipts for all three files. Submission times record the start of the corresponding timestamp submission. A pending receipt records calendar acknowledgments. A block number indicates that the PDF receipt was replayed against a Bitcoin header. Header hashes and heights were compared through Blockstream and mempool.space. Full-node chain validation is outside this check.

Run `python3 verify.py` for offline file, digest and header checks. With the Python OpenTimestamps client installed, `python3 verify.py --receipts` also replays the receipt operations. The [archive manifest](SHA256SUMS) covers the stored versions, including reports. For independent chain verification use `ots verify` with a local Bitcoin node.

The six original 3D manuscripts are preserved byte for byte. Older links inside them may refer to a former archive. Use the versions listed here by title. The [small calculations](checks/) test specific identities and finite examples. A hash, a timestamp and a finite calculation each serve a different purpose. None establishes a mathematical proof.

# Three-dimensional first-passage percolation

The dimension here counts all spatial coordinates in the original undirected passage model. The exponent near $0.24$ often discussed in connection with this problem concerns the standard deviation. For comparison, [Kelling, Ódor and Gemming](https://arxiv.org/abs/1701.03638) give a numerical estimate from a growth model with two spatial coordinates and one time coordinate. An identification of exponents between the models would require a universality result.

## Stars v1

[Disjoint geodesics and the volume of a set of prices](papers/stars-v1/stars.pdf) treats the lattice and directed limits separately.

* [Theorem A](papers/stars-v1/stars.pdf#page=2) computes the mean signed volume of prices that give different winners at neighboring sites. It uses stationary increments and convergence to linear slopes.
* [Theorem B](papers/stars-v1/stars.pdf#page=3) gives $d+1$ vertex-disjoint infinite geodesics starting on a path of $d$ coordinate steps in one unit cube, with positive probability. It uses the lattice shape theorem. It allows ties and needs no curvature condition. The comparison of all sources uses relative starting times. The proof removes them for laws whose support contains a half-line.
* [Theorems C and D](papers/stars-v1/stars.pdf#page=3) concern backward geodesics disjoint up to one common terminal point in a directed limit. The proofs use the local finiteness of middle restrictions in [Midpoints](papers/midpoints-v1/midpoints.pdf) and, for infinite rays, the stationary profiles of [Rays](papers/rays-v1/rays.pdf).
* [Section 7](papers/stars-v1/stars.pdf#page=14) gives lower bounds on the probabilities of three and four disjoint geodesics and identifies the upper bounds that would force an upper growth index of $1/4$ or $7/29$. Those upper bounds remain conjectural.

[Exact tests](checks/stars.py) check the formula on 66 periodic and affine cases in dimensions one to three. They check transposition, signs, cancellation and volume estimates on 100 further score matrices.

## Arcs v1

[Fluctuations on one circle in first-passage percolation](papers/arcs-v1/arcs.pdf) estimates angular moments of increments between destinations on a circle of radius $N$. The model is the smooth isotropic Gaussian metric in three dimensions.

* [Theorem A](papers/arcs-v1/arcs.pdf#page=2) gives the order of every absolute moment, including the maximum on one circle. To find the angular norm of order $p$ on arcs of length $R$, take $k$ to be the minimum of $p,R,\log N$. Multiply $k$ by the fluctuation scale at the distance whose transverse width is $R/k$. For bounded $R/k$ use a constant. This works almost surely at all large real radii and all arc lengths between a large constant and $4\sqrt N$.
* [Proposition 5.1 and Corollary 5.2](papers/arcs-v1/arcs.pdf#page=15) connect both growth indices with the distribution of an increment divided by its root mean square. The [numerical predictions](KPZ.md#testing-a-prediction-on-a-single-circle) remain unproved.
* [Theorem B](papers/arcs-v1/arcs.pdf#page=4) compares the movement of a junction of three growing regions with increments from three independent circles. [Theorem C](papers/arcs-v1/arcs.pdf#page=18) uses the stabilization result in [Rays](papers/rays-v1/rays.pdf) to recover a standardized probability law by averaging over one circle.

[Finite checks](checks/arcs.py) cover the variance identity on 18,036 cyclic samples with prescribed offsets, the covariance of 75 independent three-source examples and the conversion of powers. The probability estimates are manuscript arguments.

## Triangles v1

[Three disjoint geodesics in isotropic first-passage percolation](papers/triangles-v1/triangles.pdf) uses three starting points on a sphere. [Theorem A](papers/triangles-v1/triangles.pdf#page=3) finds three deterministic points on an inner sphere for which the cost of the best assignment can be separated from that of the next one. This is a question about nine passage times. Theorem B treats three trips to the center and gives a lower bound for disjointness of all near minimizers outside twice the inner radius. Both arguments are in the original metric. For a related formal proof in subsequential directed limits see [the signed area identity](lean/docs/Area.md).

## Dominoes v1

[Changing the edge law in first-passage percolation](papers/dominoes-v1/dominoes.pdf#page=2) is a standalone manuscript in all lattice dimensions at least two.

* Theorem A gives a quantitative version of the [van den Berg and Kesten comparison](https://ir.cwi.nl/pub/1540). Let $X$ have bounded support and bounded density. For any conditional mean $Y$ of $X$, the time constant increases by an amount comparable to $\mathbb E[(X-Y)^2]$ in every unit direction. The constants depend only on the dimension and the law of $X$. More generally a mean-preserving spread from any law to this fixed law decreases the time constant by an amount comparable to the variance gained. [Section 6.3](papers/dominoes-v1/dominoes.pdf#page=17) shows how a single atom can spoil the upper estimate.
* Theorem B proposes a local Lipschitz bound in the Wasserstein distance of order one after the change of variable $t\mapsto 1-\exp(-ct)$. This allows changes in the probability of infinity. It assumes usefulness and a supercritical proportion of finite edges, with no moment condition.
* [Theorem C](papers/dominoes-v1/dominoes.pdf#page=3) bounds the expected number of edges in a set of times even in the union of all geodesics. The estimate is linear in the original probability, including at the bottom of the support. The reverse bound on bounded sets counts edges common to all geodesics. The proof uses [Jacquet’s patterns](https://arxiv.org/abs/2310.04091) and a crossing estimate of [Can, Nakajima and Nguyen](https://arxiv.org/abs/2312.03550v2).
* [Finite checks](checks/dominoes.py) cover 15,309 price tests, an exact integral under interpolation and 2,674 rectangular route comparisons. The infinite-volume arguments have had author review only.

## Passengers v1

[The environment seen from a geodesic in first-passage percolation](papers/passengers-v1/passengers.pdf) treats useful independent identically distributed edge times with a supercritical proportion of finite edges, in every lattice dimension at least two.

* Theorems A and B propose a stationary ergodic law for the field and the oriented path seen from a typical step. The observer sees a doubly infinite geodesic. The field law is absolutely continuous on each finite set of edges and singular on the full lattice. At the first crossing of a prescribed level the law is different in general. Weighting each crossing by the number of steps to the next one relates the two laws.
* For every fixed score rule, the proposed empirical estimate holds with a power rate for a bounded local test and uniformly over distant connected pairs in polynomial balls. Scores include selecting a shortest or a longest simple geodesic. At zero times even a longest geodesic can be handled by using two edges compulsory for the entire family before replacing the part between them.
* [Theorem C](papers/passengers-v1/passengers.pdf#page=4) addresses [Hoffman's question as formulated by Bates](https://arxiv.org/abs/2006.12580). All choices of geodesic have the same limiting empirical weight distribution precisely when the finite atoms are linearly independent over the rationals. For positive weights alone, omit the zero atom in this test. All choices of length have the same limit precisely when every equality of two finite sums of atoms has equal numbers of terms on both sides. Section 7 implements unequal choices using a rectangular pattern and [Jacquet's theorem](https://arxiv.org/abs/2310.04091).
* Sections 3 and 4 are the main checks. Lemma 3.1 transfers a conditional estimate from a larger missing slab, Lemma 3.2 counts the exceptions using disjoint scale intervals, and Lemma 4.3 bounds the chance of discarding a coupling late. All decisions about whether to retain a translation use auxiliary fillings of the unobserved part.
* [Finite checks](checks/passengers.py) cover 23,148 insertions between compulsory edges and 440 rectangular patterns. They do not verify the probability estimates. This AI-written manuscript depends on the earlier proposed lattice arguments and has had author review only.

## Chorus v1

[Angular correlations and stationary heights in first-passage percolation](papers/chorus-v1/chorus.pdf#page=2) uses the estimates of Locks, Compass, Rails, Meridians and Skein. On the lattice with the useful-law assumptions and endpoint projections of Locks, each centered time has a size growing by a power. In dimension at least three, averaging over **outward normals** gives a proposed limit of positive finite variance without rescaling. As the start varies this limit is a stationary height. The convergence holds in every finite moment with a power rate, and almost surely. With the endpoint moment condition in Section 8, mean square convergence extends to the original times.

[Theorems B and C](papers/chorus-v1/chorus.pdf#page=3) describe which averages work. The covariance of trips from the same start is comparable up to bounded additive errors to the variance at the distance where their directions separate by a wandering width, cut off at the shorter trip length. Integrating gives an energy. For a finite positive measure on directions, finite energy is equivalent both to convergence in mean square and to tightness of the centered averaged Busemann increments over all displacements.

[Theorem D and Corollary 6.1](papers/chorus-v1/chorus.pdf#page=17) recover the upper fluctuation exponent from the singularity of an averaging density. At a quadratic direction the critical parameter is $2\chi_+/(1-\chi_+)$, which would be $7/11$ at $7/29$. [Theorem E](papers/chorus-v1/chorus.pdf#page=19) gives convergence of the angular field in a negative Sobolev space. This leaves convergence on shrinking angular patches open. [Finite checks](checks/chorus.py) cover conditional expectations, mixtures and exponent arithmetic.

## Echoes v1

[Overlap and passage-time covariance in noisy first-passage percolation](papers/echoes-v1/echoes.pdf#page=2) uses Tremors and the lower bound on transverse wandering in Currents. Assume the useful law and supercritical finite edges on the lattice in dimension at least three. Keep each time independently with probability $\exp(-t)$ and replace it by an independent sample otherwise. Project the endpoints in each environment.

For a prescribed direction $e$ and small $t>0$, take $h$ with $A_e(h)^2/h$ comparable to $t$. Use a fixed lower cutoff for large rates. The proposed estimate for the mean number of common edges on trips of length $n$ is comparable to $\min(h,n)$, also for rays when $n=\infty$. The bounds include the intersection of all routes and the union of all routes in each environment. For finite trips the covariance is comparable to $A_e(\min(h,n))^2$ for $0\le t\le 1$. Section 7.5 gives an estimate for the error in using just the edges close to the two endpoints.

If $w_e(r)$ is the volume of the transverse wandering section, the chance of any common visit on the rays beyond depth $r\ge h$ is
$$
(r/h)^{1+o(1)}\frac{w_e(h)}{w_e(r)}
$$
as $r/h$ tends to infinity. In three dimensions at a quadratic direction and fixed positive rate this gives $r^{o(1)}/A_e(r)$. The proof counts both one and two visits on disjoint intervals of depth. [Finite checks](checks/echoes.py) illustrate the block calculation and the volume factors. Existence of a fluctuation exponent remains open.

## Noise sensitivity and stability of the route

[Tremors v1](papers/tremors-v1/tremors.pdf) · [TeX](papers/tremors-v1/tremors.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

Replace each edge time independently with probability $1-\exp(-t)$. The proposed transition for a trip of length $n$ occurs at $t_n=a(n)^2/n$. The assumptions are usefulness and a supercritical proportion of finite times, in dimension at least three. This uses the shape, fluctuation and meeting arguments of the companion papers, with no density or curvature assumption.

* For $t/t_n$ tending to zero, the mean number of edges on just one of the two consistently selected paths is $o(n)$. Even at ties, the expected number of edges used by every minimizing path in both fields is of order $n$.
* For $t/t_n$ tending to infinity the correlation of the two passage times tends to zero. Both regimes come with power estimates. Use endpoints projected onto the infinite cluster below a large threshold, or ordinary finite times satisfying the second moment hypothesis on page 2.
* This addresses [Conjectures 4 and 5 of Ahlberg, Deijfen and Sfragara](https://arxiv.org/pdf/2302.11367#page=9) in the common range of assumptions. The two conjectures concern stability of the paths and decorrelation of the travel times, respectively.

### How to check the proof

* Section 4 compares routes after resampling a layer separated from the observation. The cost estimate is on a grid, while the conclusion is exact equality on a piece of path.
* Sections 5 and 6 compare block replacements to the derivative of the covariance using two fast crossings. Only the first field is conditioned on their occurrence. Errors for one cylinder are independent of the other crossing.
* In Section 7 the probability of failing to find a smaller scale is estimated conditionally on the exterior. Section 8 sums the resulting inequalities. Large excursions are charged to the same sum with a small coefficient.
* [Finite tests](checks/tremors.py) enumerate a network with ties and check the covariance formula, its derivative and the positive form on compulsory and selected edges. They do not verify the probability estimates for long trips.

## Curvature on a supercritical cluster

[Tapers v1](papers/tapers-v1/tapers.pdf) · [TeX](papers/tapers-v1/tapers.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

This extends [Arbors](papers/arbors-v1/arbors.pdf) to edge laws with arbitrarily heavy tails and possibly infinite times. The finite edges must percolate strictly above the threshold, the law must be useful, and the sum of some fixed number of independent edge times must have a nonzero density component on the real line. These hypotheses still exclude a constant time on the open edges.

The proposed regularity theorem covers every dimension at least two. The fluctuation bounds in three dimensions apply to passage times between projections onto the infinite cluster below a large threshold. There is no moment assumption on the original edge times. The lower curvature problem at a fixed axis remains open.

### How to check the proof

* Section 3 controls the motion of the paths when the cap on the weights varies with depth. A path spending a long time in a thin strip pays for moving in a direction separated from that of the trip.
* Section 4 checks that raising the cap preserves every walk within a fixed cost of the minimum. The estimate uses the original cost units. For larger slacks the proof only uses the implication from the more expensive field to the cheaper one.
* Sections 5 and 6 check the transfer of the independent crossing costs and of comparisons of nearly tied paths. A single lower cap for each window allows summation over the observation levels. For the smallest resolutions only the two actual paths need to pass to this common cap.
* [Finite tests](checks/tapers.py) check the cap order and the direction of the slack implications in finite examples. They do not verify the probability estimates.

## Curvature with ties and singular edge laws

[Arbors v1](papers/arbors-v1/arbors.pdf) · [TeX](papers/arbors-v1/arbors.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

This extends [Grips](papers/grips-v1/grips.pdf) under the hypotheses on page 1. In addition to usefulness, assume finite moments of every order and a nonzero density component in some finite sum of independent edge times. Page 1 gives an example where a single edge has a singular law and two independent samples suffice.

The proposed conclusion is a locally Lipschitz gradient away from zero and positive principal curvatures almost everywhere, in every dimension at least two. The quadratic upper bound holds in the units of any larger tangent section. In three dimensions the proposed fluctuation powers strictly above $1/22$ and strictly below $1/3$ apply between arbitrary large distances in almost every direction. The result leaves purely arithmetic laws and lower curvature at prescribed directions open.

### How to check the proof

* Section 2 distinguishes errors at the absolute travel distance from errors measured only in the ratio of two distances.
* Section 3 fixes two sites on a reference winner before the actual edges in a thin central layer are revealed. Two meetings transfer the change in the minimum to the crossing of that fixed pair. Its smoothing estimate uses [Frequencies](papers/frequencies-v1/frequencies.pdf).
* Section 5 conditions on differences of crossing costs. Translating one common level moves every route by the same amount. This step replaces the lower density estimate in Grips.
* Sections 6 and 7 restrict near ties to competing crossings each containing a block of edges with a controlled sum density. The cost of the omitted mass is paid in the product formula before dividing by the width of the tie interval. Bounds for triple ties only need to hold at a fixed perturbation.
* [Finite tests](checks/arbors.py) check the digit example, the product formula for differences and 9,604 examples of the two-meeting identity. They do not verify the probability estimates.

## Individual masses and short intervals

[Frequencies v1](papers/frequencies-v1/frequencies.pdf) · [TeX](papers/frequencies-v1/frequencies.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

For useful independent, identically distributed edge times with a supercritical proportion of finite edges, the manuscript gives a local description of every convergent subsequence in the units of [Chimes](papers/chimes-v1/chimes.pdf). It leaves convergence of the whole sequence open.

Let $a$ be the lowest price. The closed additive group generated by differences of possible finite prices and by $2a$ accounts for changes in path length. When this group is $b\mathbb Z$, Theorem A gives the individual masses with spacing $b$ and the appropriate parity. For chemical distance on a supercritical cluster strictly below the oriented threshold this spacing is two. When the group is dense, every fixed positive interval length is allowed. Under the additional assumption that a sum of finitely many independent edge times has a nonzero absolutely continuous component, the argument reaches every inverse polynomial length. This condition is also necessary for passage times to converge in total variation to a density. Theorem B treats Busemann increments and several sites.

### How to check the proof

* Section 3 constructs the missing change of length when switching a single price cannot detect the true spacing. It counts preimages using an optimizing path inherited from a single good input.
* In Section 4 only the sum of the frequencies of all routes matters. An argument for one fixed pair alone would fail on shared segments.
* Theorem C gives conditional smoothing across one region with prices on either side. Section 5 assigns one difference to each of several independent regions, since a common increase in all crossing costs adds the same amount to the minimum.
* Section 6 separates the parity of projected endpoints by replacing the edges used in local projection tests.
* The finite check in [checks/frequencies.py](checks/frequencies.py) tests the modified detours in 132 rectangles and the spacing identity in 28,679 pairs of prices. It does not check the probabilistic estimates.

## Curvature at almost every direction of travel

[Grips v1](papers/grips-v1/grips.pdf) · [TeX](papers/grips-v1/grips.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

Assume that the common edge density is comparable with a bounded density with log-concave survival. This includes exponential times and uniform times on a compact interval. Write $F(v)$ for the gap above a supporting plane and $E_s$ for the symmetric section $F(v)+F(-v)\le s$. In every lattice dimension at least two the proposed comparison is

$$
c\sqrt{u/s} E_s\subset E_u
\qquad (0<u\le s\le s_0).
$$

The constants are independent of the direction and of the ratio of heights. In coordinates normalizing any one small section the gradient is uniformly Lipschitz, and the least Hessian eigenvalue has a finite negative moment of some positive order. In particular curvature is positive almost everywhere. Travel directions and supporting normals have the same null sets. In three dimensions the proposed lower and upper powers strictly above $1/22$ and strictly below $1/3$ apply between all large distances in almost every travel direction. The comparison constant has a positive moment over directions. A positive lower bound for curvature at a prescribed lattice axis remains open.

### How to check the proof

* Section 2 derives all integrability results from the section comparison. Equation (2.5) uses the estimate once for a whole chain of descendants. The Sobolev argument for the inverse uses a regularization to exclude a singular derivative.
* Sections 3 to 5 use the transverse and cost scales at an arbitrary initial distance $n$. An error polynomial in $n$ here would lose the conclusion for short ranges of scales.
* Lemma 6.2 keeps the absolute length of the trip fixed as the initial distance changes. The successive smoothings use the same exterior.
* In Sections 8 and 9 check which of the two random tubes is missing from each test. This is what allows division by the near-tie tolerance. Equation (8.8) rules out repeated alternations between the two tubes at low cost.

### Status

This is an AI-written research manuscript under review. The authoring agent reviewed the argument and the rendered pages. [Exact finite checks](checks/grips.py) cover 256 events under partial information, 8,575 density products, 4,092 cells for test curvatures with a zero, and the two numerical exponents. These checks do not verify any probabilistic asymptotic. The lattice manuscripts used in the proof have no Lean verification here.

## A Lipschitz gradient on the original shape

[Rivets v1](papers/rivets-v1/rivets.pdf) · [TeX](papers/rivets-v1/rivets.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

In every lattice dimension at least two, assume the edge density lies between fixed positive multiples of a bounded density with log-concave survival function. This includes exponential times and arbitrary measurable densities bounded above and away from zero on a compact interval, with no mass elsewhere. The manuscript gives an argument for

$$
0\le \mu(e+x)-1-\nabla\mu(e)\cdot x \le C |x|^2
$$

uniformly for $\mu(e)=1$ and small $x$. This gives a locally Lipschitz gradient away from the origin. On a trip of length $n$, if $a(n)$ is the standard deviation of passage time, the manuscript gives a lower bound $c\sqrt{n a(n)}$ on expected maximum wandering in each transverse coordinate. The proof leaves open the opposite curvature inequality even at a prescribed lattice axis.

### How to check the proof

* Section 2 translates a half lattice by a whole number of steps. Every return across the cut reverses the displacement.
* Sections 3 and 4 count approaches between paths with positive slack. The constants for two observations must be uniform in the total length of the trip.
* Lemma 5.2 controls how much one can learn from a partial report on the weights. This allows conditional log-concavity in Proposition 5.1, even when the original survival function is far from log-concave.
* In Section 6, place successive differences in distinct slabs. Check the two signs used to move the distribution function in (6.7) and the multiplication of laws in (6.8).
* The test in (8.2) pays for an ordinary exceptional event after division by the near-tie tolerance. Lemma 9.1 is needed to evaluate a different observation from a common exterior. The two lists in (10.1) may use different slabs and retain different numbers of groups.

### Status

This is an AI-written research manuscript under review. The authoring agent reviewed the argument and the rendered pages. [Finite checks](checks/rivets.py) cover 54 graph translations, 810 returns across a cut, 1,314 polynomial identities for the two signs, 714 product rules, 81 signed sums and 41 conditional moment inequalities. These checks do not verify the asymptotic estimates. The manuscript depends on other unverified lattice manuscripts and has no independent audit or Lean verification.

## Pivots v1

[Quadratic upper bounds on rescaled limit shapes in first-passage percolation](papers/pivots-v1/pivots.pdf) · [source](papers/pivots-v1/pivots.tex) · [finite checks](checks/pivots.py)

At height $s$, normalize the symmetric tangent section to lie between fixed balls and divide the gap by $s$. [Theorem A](papers/pivots-v1/pivots.pdf#page=2) proposes that each limit as $s$ decreases to zero has locally Lipschitz gradient in every lattice dimension at least three. In the estimate $c\sqrt{u/s}E_s\subset E_u$ one can take the same $c$ over arbitrarily large fixed ranges of height ratios, once the initial height is small enough for that range. The dependence of the initial height on the range matters. This leaves a Lipschitz bound on the gradient of the original chart open.

[Theorem B](papers/pivots-v1/pivots.pdf#page=2) gives the power $2+o(1)$ for the tangent gap in almost every direction of travel, uniformly in the transverse displacement. It also works on every fixed affine slice of the slope chart with its own volume measure. [Theorem C](papers/pivots-v1/pivots.pdf#page=3) gives the numerical fluctuation interval for ordinary solid angle on the cubic lattice. For each fixed lower threshold smaller than $40000/879999$ and a fixed upper threshold strictly below $1/3$, the exceptional set has dimension strictly less than two. On a given one-dimensional slice the lower threshold is $56000/1879999$. [Corollary 2.2](papers/pivots-v1/pivots.pdf#page=7) covers angular power means of sufficiently small positive or negative orders, including the geometric mean.

The response calculation in [Currents](papers/currents-v1/currents.pdf) loses a small power of the trip length. Here [Orchards](papers/orchards-v1/orchards.pdf) lets us work with individual scalar crossing costs. The key is to use the same pair of competing paths for all the observations. The probability of a disjoint pair that comes close again has a summable bound after counting the possible observation times. This controls the errors when the spatial groups of competitors are changed.

## Orchards v1

[Positions and costs along geodesics in first-passage percolation](papers/orchards-v1/orchards.pdf) · [source](papers/orchards-v1/orchards.tex) · [finite checks](checks/orchards.py)

For the directed limits of [Skein](papers/skein-v1/skein.pdf), take fixed endpoints and $k$ distinct intermediate times. Theorem A proposes an everywhere positive smooth density on $\mathbb R^{dk+1}$ for the $k$ transverse positions together with the $k+1$ costs. Theorem B gives smoothness after conditioning on the differences of these records across a countable list of endpoint pairs. If the total cost is given too, one piece must be omitted. The positivity assertion concerns the unconditional law.

Theorem C uses [Currents](papers/currents-v1/currents.pdf) to differentiate the law of an entire compact array in total variation. To prove positivity, two meetings fix the position inside each observation interval. A separate change between intervals varies a cost through a prescribed range. Theorem D gives matching bounds of order $\delta^{dk+1}$ for a ball of radius $\delta$ in the rescaled lattice problem once $n$ is sufficiently large depending on $\delta$. For a single cost, Corollary 7.1 gives both bounds at every resolution at least $n^\eta$ in original units using [Chimes](papers/chimes-v1/chimes.pdf). The finite checks test translations including ties, the fixed switch law and nonmonotone level crossings.

## Detours v1

[The cost of passing through a point](papers/detours-v1/detours.pdf) · [source](papers/detours-v1/detours.tex) · [finite checks](checks/detours.py)

For each dyadic radius take the first exits of a marked two-sided walk on opposite sides in traversal order. Theorem A proposes that almost surely every such walk unbounded both ways saves at least a constant times the scale of fluctuations of its chord by taking a shortcut, on a positive fraction of the radii. For radius $n$ the probability of a walk avoiding this conclusion up to that radius is bounded by $C_\epsilon n^\epsilon Z(n)$ for suitably chosen constants. Here $Z(n)$ is the normal average in [Crossroads](papers/crossroads-v1/crossroads.pdf). Theorem B gives the corresponding upper order in logarithmic average for pairs of opposite rays.

Theorems C and D allow fresh choices at every distance. The controlling quantity averages the transverse volume at the distance where fluctuations reach the allowed cost, weighted by inverse powers of fluctuations at the large distance. In dimension three the least extra cost eventually lies between $n^{1/257}$ and $n^{1/6-\delta}$ almost surely. Under a common fluctuation power $\chi$ uniform in direction in dimensions at least three, its exponent is $2\chi^2/(1+\chi)$. The proof uses the upper curvature estimate of [Currents](papers/currents-v1/currents.pdf) and does not assume a quadratic lower bound. The checks concern exponents, the count of nearly minimal cells, and the dyadic counting arguments.

## An upper bound on the gap above the tangent plane

[Currents v1](papers/currents-v1/currents.pdf) proposes the following improvement of [Skein](papers/skein-v1/skein.pdf) under the same useful-law hypotheses in every dimension $d\ge 3$. Normalize a direction by $\mu(e)=1$ and write $F(v)=\mu(e+v)-1$ for $v$ in the kernel of $\nabla\mu(e)$. For every $\epsilon>0$ the proposed bound is

$$
F(hv)\le C_\epsilon h^{2-\epsilon} F(v)
\qquad (0<h\le 1,\ |v|\le c).
$$

[Theorem A](papers/currents-v1/currents.pdf#page=2) gives $C^{1,\alpha}$ for every $0<\alpha<1$. [Theorem B](papers/currents-v1/currents.pdf#page=2) compares the transverse width at two distances. Its square grows at least as fast as distance times the size of the fluctuations, up to arbitrarily small losses in the power. The inradius of the wandering section grows faster than $n^{1/2}$ by a fixed power. On the cubic lattice the contact directions of the full-measure set of normals in Skein give a set of travel directions of Hausdorff dimension two in every open patch.

The argument uses a translated terminal grid with random tolls in a directed limit. A free displacement at any interior time shifts the expected final position by exactly that displacement. To add the contributions from different times, the paper constructs a positive quadratic form using two paths with costs close to the minimum. The new use of two transverse coordinates is in [Lemma 6.1](papers/currents-v1/currents.pdf#page=20). A divergence-free vector field lets the proof change the time of a displacement when there are competing routes. The [checks](checks/currents.py) test the finite identities, including the two possible signs in the mixed response.

This addresses upper curvature. A uniform lower quadratic bound and the endpoint $\alpha=1$ are still open here. The proof relies on the earlier manuscript arguments for lattice passage times and their directed limits.

## Distinct Busemann functions in one direction

[Islands v1](papers/islands-v1/islands.pdf) gives a proposed proof for useful i.i.d. lattice edge times with a supercritical proportion of finite times, in every dimension $d\ge 2$. A ray $P$ determines a Busemann function by taking passage-time differences to vertices successively farther along $P$, normalized at a common origin. Two rays with disjoint tails could in principle determine the same function.

[Theorem A](papers/islands-v1/islands.pdf#page=2) gives Hausdorff dimension at least $d-k$ in every open patch for the directions with at least $k$ distinct such functions, for $2\le k\le d$. This holds in both radial and outward normal coordinates. In three dimensions it gives a set of dimension at least one with two functions, and a dense set with at least three. This extends the integer-time conclusion of [Crowns](papers/crowns-v1/crowns.pdf) to continuous laws and mixtures as well.

[Theorem B](papers/islands-v1/islands.pdf#page=2) constructs directions realizing these bounds where the limits stabilize exactly at each fixed site. For disjoint tails in one of these directions the difference of the functions along either ray has size $A_e(n)n^{o(1)}$, where $A_e(n)$ is the square root of the projected passage-time variance. The corresponding bound on transverse separation uses the wandering scale. At each of these directions the normalized calibrated functions form a closed simplex up to homeomorphism. The claim concerns a constructed set of directions and leaves open the behavior at other exceptional directions.

The proof detects a small detour on two transverse strips. [Sections 5–7](papers/islands-v1/islands.pdf#page=12) resample a local region while preserving an odd Sperner count. This gives a limiting direction with several rays that avoids the small-detour events at every sufficiently large scale. The [finite checks](checks/islands.py) exercise the parity argument, changes of labels, and the index bounds in the counting argument. The 20-page manuscript relies on the earlier lattice papers and has had self-review only.

## A strict comparison with each transverse width

[Skein v1](papers/skein-v1/skein.pdf) gives a proposed proof for useful edge laws with a supercritical proportion of finite times on $\mathbb Z^d$, $d\ge 3$. The variance in a direction is $A(n)^2$ for the projected passage time. Write $W_\ell(n)$ for $n$ times the width, measured by one transverse linear form $\ell$, of the symmetric tangent section of height $A(n)/n$.

[Theorem A](papers/skein-v1/skein.pdf#page=2) gives, uniformly in direction and $\ell$ and for all large $N\ge n$,

$$
\frac{A(N)^2}{A(n)^2}\le C(n/N)^\delta \frac{W_\ell(N)}{W_\ell(n)}
$$

for some $\delta>0$. The power saving is the contribution of the second transverse coordinate. [Section 5](papers/skein-v1/skein.pdf#page=16) uses a finite translation identity in a lattice scaling limit with a general convex cost. The signed exchange in [Sections 8 and 9](papers/skein-v1/skein.pdf#page=27) builds on [Braids](papers/braids-v1/braids.pdf) and the [delayed weights argument](lean/docs/DelayedCancellation.md). The lattice inputs include [Locks](papers/locks-v1/locks.pdf), [Compass](papers/compass-v1/compass.pdf) and [Chimes](papers/chimes-v1/chimes.pdf).

[Theorem B](papers/skein-v1/skein.pdf#page=2) gives an upper fluctuation exponent strictly below $1/3$ under quadratic lower support in even one coordinate. It also bounds the gap above a tangent plane between scales by a power strictly greater than $1+1/(21-1/40000)$ on the cubic lattice. Quadratic lower support at a specified axis remains open.

[Theorem C](papers/skein-v1/skein.pdf#page=3) averages over supporting normals, including the normals in any fixed two-dimensional section. In dimension three, at the contact of almost every normal in the full sphere, the growth of $A(N)/A(n)$ has lower power $40000/879999$ up to an arbitrarily small loss and upper power strictly below $1/3$ when $N/n$ exceeds a sufficiently large power of $\log n$. For the normals in a fixed planar section the corresponding lower power is $56000/1879999$.

[Theorem D](papers/skein-v1/skein.pdf#page=34) gives the full-sphere interval for all large $N\ge n$ for the power means of $A$ over supporting normals of orders from $-44+1/20000$ through $6$. By [Crossroads](papers/crossroads-v1/crossroads.pdf) the mean of order $-2$ is comparable to each fixed quantile of one plus the distance to a geodesic with both endpoints outside radius $n$. This gives the strict upper power for that distance with no curvature assumption.

The [finite checks](checks/skein.py) cover the exponents and delay identity, the delayed recurrence, and pairs of translations and exchanges on a finite torus. These lattice proofs have had self-review only. The continuum Lean proof does not verify them.

## Chimes v1

[Densities in first-passage percolation](papers/chimes-v1/chimes.pdf) gives a proposed proof for useful independent, identically distributed edge times with a supercritical proportion of finite edges, in all dimensions $d\ge2$. Every weak limit of the normalized distance would have a smooth density. For finite $n$, if $\rho$ is the law after dividing by $A_e(n)$ and centering, its mass in an interval $I$ is at most $C_\varepsilon (|I|+n^\varepsilon/A_e(n))$. Along a converging subsequence the mass per unit length approaches the limiting density even on shrinking intervals of original length at least $n^\varepsilon$. A single Busemann increment admits the same estimates. The vector version uses separated sites on a transverse plane. There is no claim of uniqueness of the limit or a formula for the density.

The argument decomposes the trip into a minimum over a bounded list of routes. Conditional on the exterior the contributions in disjoint windows are independent. In each window the paths can share edges, making individual Fourier modes of a vector of times uninformative. The estimate uses the **sum of the coefficients**. A set of paths which stays together receives one common cost change, multiplied by its total coefficient. Changes on separated layers add exactly when the optimizers meet on both sides. A Fourier expansion in differences of route costs preserves the coefficient sum. The estimates use [Bands](papers/bands-v1/bands.pdf), [Crowns](papers/crowns-v1/crowns.pdf), [Tangles](papers/tangles-v1/tangles.pdf) and [Crossroads](papers/crossroads-v1/crossroads.pdf). The [finite tests](checks/chimes.py) check the guard calculation with ties, coin averages and the frequency identity. They do not verify the probabilistic estimates.

## The distance to a long geodesic

[Crossroads v1](papers/crossroads-v1/crossroads.pdf) considers the nearest site $D_n$ units from the origin on a geodesic with both endpoints at least $n$ units away from the origin. Put $m=d-1$. At the point of the limit shape with outward unit normal $\omega$, take the standard deviation $A_{e(\omega)}(n)$ of the projected passage time. Define $Z(n)$ by averaging its inverse $m$th power over the sphere of normals. The direction in this average is the contact point of the supporting plane.

[Theorem A](papers/crossroads-v1/crossroads.pdf#page=2) gives $\mathbb P(D_n\le R)\asymp\min\{1,(1+R)^m Z(n)\}$ for all radii, with a power upper tail for $D_n Z(n)^{1/m}$. On the cubic lattice [Theorem B](papers/crossroads-v1/crossroads.pdf#page=2) puts the probability of a visit through zero between $n^{-2/3-o(1)}$ and $n^{-80000/879999+o(1)}$. If the fluctuation exponent exists uniformly, the distance has that same exponent almost surely. A value of $7/29$ would predict a site probability of $n^{-14/29+o(1)}$ in three dimensions. This implication is conditional.

[Theorem C](papers/crossroads-v1/crossroads.pdf#page=7) shows concentration of a weighted count of first crossings in a coordinate plane. [Proposition 4.1](papers/crossroads-v1/crossroads.pdf#page=10) controls what happens to a crossing when a short part of the trip and the environment beyond a tube are resampled. [Lemma 5.1](papers/crossroads-v1/crossroads.pdf#page=16) uses two common sites to isolate the part that may have changed near the crossing. The argument relies on the earlier lattice manuscripts, particularly [Bands](papers/bands-v1/bands.pdf) and [Tangles](papers/tangles-v1/tangles.pdf).

[Finite checks](checks/crossroads.py) cover 98,304 configurations of competing costs, 1,855 pairs of shortest paths with the required meetings, and 512 translation identities. They check finite counting and substitution steps only. The manuscript has no independent review or Lean proof.

## Edges common to all geodesics

[Tangles v1](papers/tangles-v1/tangles.pdf) concerns useful edge laws with a supercritical proportion of finite times. Fix two endpoints at distance $n$. Given that they are connected, [Theorem A](papers/tangles-v1/tangles.pdf#page=2) gives at least $cn$ edges in the intersection of all their geodesics and at most $Cn$ in the union, with probability at least $1-Cn^{-c}$. Both bounds hold locally on every longitudinal interval of length at least $n^{1-\delta}$. This includes the high probability conclusion proposed after [Nakajima’s Corollary 1](https://arxiv.org/pdf/1709.03647#page=3). The proof uses [Jacquet’s pattern theorem](https://arxiv.org/pdf/2310.04091#page=3).

[Theorem B](papers/tangles-v1/tangles.pdf#page=2) gives the same local bounds almost surely far out on all rays of any one prescribed direction from any finite set of starts. [Theorem C](papers/tangles-v1/tangles.pdf#page=3) compares the probabilities of a visit to zero by **every** geodesic in a family and by **some** geodesic. Both are of order $1/w(n)$ in the indicated boxes and cone.

The proof bounds gaps between compulsory edges by using the meeting tests of [Meridians](papers/meridians-v1/meridians.pdf) and the conditional interval estimate of [Bands](papers/bands-v1/bands.pdf). Changing one edge then leaves all choices outside a short part of a minimizing path available. The [finite graph checks](checks/tangles.py) cover 6,909 tied cases, 5,760 cut tests and 142,455 single changes, including 38 shortcuts across a closed edge. They only test finite implications. The manuscript depends on the earlier estimates, with no independent review or Lean proof.

## A short interval at the actual fluctuation scale

[Bands v1](papers/bands-v1/bands.pdf) proposes that under the assumptions of [Bypass](papers/bypass-v1/bypass.pdf), for $A$ the standard deviation of the regularized time, an interval of length $b$ has probability at most $C((1+b)/A)^c$ with $c>0$. [Theorem A](papers/bands-v1/bands.pdf#page=2) applies to both projections and to the finite values of the original passage time. [Theorem C](papers/bands-v1/bands.pdf#page=4) is conditional on the edges outside a thin region and allows separate arbitrary prices on the possible sites at each end. It counts changes using the boxes visited by one new minimizer.

[Theorem B](papers/bands-v1/bands.pdf#page=2) gives a joint bound for $k$ Busemann increments from a common reference site, with an exponent proportional to $k$. [Theorem D](papers/bands-v1/bands.pdf#page=13) applies simultaneously to every direction, every calibrated height and every lattice segment at the given scale. Even the best affine fit to the projected heights has uniform error $A n^{o(1)}$. [Theorem E](papers/bands-v1/bands.pdf#page=16) gives nowhere differentiability along every line in every subsequential limit of the centered, rescaled Busemann fields. It expresses the graph's box dimension through the size of its longitudinal increments. If $A(tn)/A(n)$ tends to $t^\chi$ for every fixed $t$ in $(0,1)$ along the converging sequence, the box dimension is $d+1-\chi$. The Hausdorff dimension bounds are weaker.

The paper uses the scale estimates of [Locks](papers/locks-v1/locks.pdf), the path counts of [Meridians](papers/meridians-v1/meridians.pdf), and the cone estimates of [Compass](papers/compass-v1/compass.pdf) and [Crowns](papers/crowns-v1/crowns.pdf). [Finite checks](checks/bands.py) test 147,456 comparisons with variable endpoint prices and 20,000 interval extensions. The paper has no independent review or Lean proof.

## A prescribed midpoint and the two geodesic trees

[Rails v1](papers/rails-v1/rails.pdf) uses a consistent choice of geodesics when there are ties. First minimize time, then length, then the vector of edge counts in a fixed order. In [Theorem A](papers/rails-v1/rails.pdf#page=2) the endpoints are prescribed on opposite sides of the origin at distances of order $n$ and transverse displacements within a fixed multiple of the expected wandering region. The probability of passing through zero is comparable to $1/w_e(n)$, where $w_e(n)$ is the volume of the transverse section at depth $n$. This holds also for the ray from a prescribed site toward $e$. Section 4 makes the middle portion common to all these selected paths while retaining access to the infinite cluster.

For the tree of sites whose rays toward $e$ pass through zero, [Theorem B](papers/rails-v1/rails.pdf#page=2) estimates the two tails at height $n$ and volume $n w_e(n)$. Both are comparable to $1/w_e(n)$. For the tree of rays from a given site on the infinite cluster, [Theorem C](papers/rails-v1/rails.pdf#page=3) compares the number of distinct prefixes of length $n$ with the integral of $n^{d-1}/w_e(n)$ over travel directions. The cubic lattice upper bound for the growth exponent of that count is $839999/879999$.

The proof uses [Meridians](papers/meridians-v1/meridians.pdf), [Compass](papers/compass-v1/compass.pdf) and [Locks](papers/locks-v1/locks.pdf). [Finite checks](checks/rails.py) cover 133,450 unchanged segments in six-site ladders and the two marginals of an ordered coupling with atoms. The estimates at large distances have no independent review or Lean proof.

## Multiplicity in exceptional directions

[Crowns v1](papers/crowns-v1/crowns.pdf) builds on the estimates in [Compass](papers/compass-v1/compass.pdf) and [Meridians](papers/meridians-v1/meridians.pdf). In every dimension $d\ge 2$ and under the useful-law assumptions of [Bypass](papers/bypass-v1/bypass.pdf), [Theorem A](papers/crowns-v1/crowns.pdf#page=2) proposes one deterministic bound on the number of rays with pairwise disjoint tails going in the same direction. It holds simultaneously for every direction, with arbitrary starts. For each starting site in the infinite cluster, the directions with $k$ such rays have Hausdorff dimension at least $d-k$ in every open patch for $2\le k\le d$. This works in the coordinates of the unit normal as well.

[Theorem B](papers/crowns-v1/crowns.pdf#page=3) expresses every height calibrated by rays in a given direction as the maximum of translates of a finite list of Busemann functions obtained by following rays. [Theorem C](papers/crowns-v1/crowns.pdf#page=3) gives additional conclusions when finite times are multiples of a common unit. Densely many directions have at least $d$ different ray limits. The normalized calibrated heights in the directions constructed there include a family of dimension $d-1$, though the actual limits of passage-time differences in each direction form an at most countable set.

[Theorem D](papers/crowns-v1/crowns.pdf#page=4) is the finite-distance estimate. A bounded list of intermediate sites suffices to realize all the distances between nearby starts and distant destinations in one cone. [Finite checks](checks/crowns.py) test 750 detour comparisons and 1,751 calibrated heights in three-rail graphs, including ties and zero times. They do not test the probability estimates. The manuscript has no independent review or Lean proof.

## Curvature and early arrival

[Lenses v1](papers/lenses-v1/lenses.pdf) weights an original trip of time $T$ by $\exp(-hT)$. The exponential decay rate of its expectation per unit distance, divided by $h$, approaches the time constant. [Theorem A](papers/lenses-v1/lenses.pdf#page=2) proposes estimates for the curvature of this approximation as $h$ decreases to zero under the useful-law assumptions of [Bypass](papers/bypass-v1/bypass.pdf). Choose a distance $r$ at which the standard deviation $A$ of the projected time is comparable to $1/h$. On a unit tangent vector, the second derivative of the approximation is comparable to $rA/W^2$, where $W/r$ is the **radial extent** in that direction of the symmetric section of height $A/r$. [Theorem B](papers/lenses-v1/lenses.pdf#page=3) estimates the joint second derivative of the rate for early arrival in direction and time.

[Theorem C](papers/lenses-v1/lenses.pdf#page=5) gives a positive definite covariance matrix for time and endpoint in the weighted law, in units of one section. It also gives analytic limits of the rescaled pressure. At finite scales the differentiability assertion is for each fixed order and sufficiently small $h$ depending on that order. [Theorem D](papers/lenses-v1/lenses.pdf#page=22) expresses the logarithmic derivative of the curvature by a centered third moment. Its integral in logarithmic scale must stay bounded to obtain two-sided quadratic growth of the ordinary shape. This cancellation remains open.

The argument uses [Locks](papers/locks-v1/locks.pdf), [Meridians](papers/meridians-v1/meridians.pdf) and [Compass](papers/compass-v1/compass.pdf). [Finite tests](checks/lenses.py) check the comparison after the last visit to an interface for 33,429 path pairs and the third moment formula for 81 choices of parameters. These tests do not address convergence. The paper has no independent review or Lean proof.

## Rays, passage-time differences and their directions

[Compass v1](papers/compass-v1/compass.pdf) uses [Locks](papers/locks-v1/locks.pdf) and the motion estimates in [Meridians](papers/meridians-v1/meridians.pdf). In every lattice dimension $d\ge 2$, for useful laws with a supercritical proportion of finite weights, [Theorem A](papers/compass-v1/compass.pdf#page=2) proposes that every ray has a direction and every site on the infinite cluster has a ray in every direction. For each fixed deterministic direction any two such rays meet infinitely often, with uniqueness and coalescence for atomless finite times. The random set of directions admitting disjoint rays is dense and has Hausdorff dimension between $d-2$ and $d-1-c$. From every starting point on the cluster, densely many directions have at least $d$ rays with disjoint tails.

[Theorem D](papers/compass-v1/compass.pdf#page=3) gives two strips in which all pairs of minimizing paths under consideration meet. Sections 3 and 4 localize paths in a comparison environment before using a rare fast crossing in the actual one. The savings needed in the comparison depend on the position bound. The probability of realizing a saving can be very small. No condition on that probability is used to get the position bound.

[Theorems B and C](papers/compass-v1/compass.pdf#page=2) give exact stabilization of passage-time differences throughout a cone about a fixed direction and identify the order of the variance of projected Busemann increments. The transverse displacement is measured in units of the section at the fluctuation scale. [Theorem E](papers/compass-v1/compass.pdf#page=18) identifies the asymptotic slope of every limiting profile, including when its direction depends on the weights. For atomless finite times, the existence of disjoint rays in a direction is equivalent to failure of exact stabilization there for some pair of starts. Whether each such direction admits different limiting profiles remains open here.

[Finite checks](checks/compass.py) cover 7,936 minimizing routes in a layered example, 14,025 Sperner labelings of a triangle and 424,800 repeated differences in a graph with distinct signed subset sums. Unit costs give 50 failures of the last comparison. The checks do not address convergence or prove the probability estimates. The manuscript has been checked by its authoring agent. It has no Lean proof or independent review.

## Geodesics through a site

[Meridians v1](papers/meridians-v1/meridians.pdf) proposes a proof of absence of doubly infinite geodesics in every lattice dimension at least two under the assumptions of [Bypass](papers/bypass-v1/bypass.pdf). Its [Theorem A](papers/meridians-v1/meridians.pdf#page=1) gives a probability at most $n^{-80000/879999+o(1)}$ in dimension three for any simple geodesic through the origin with both ends at Euclidean distance at least $n$. The count allows ties and arbitrary choices of endpoints after the edge times are observed.

For a cone with slopes in the section at height $a_e(n)/n$, [Theorem B](papers/meridians-v1/meridians.pdf#page=2) gives the reciprocal of the transverse volume up to logarithmic factors. For a pair of fixed sites, [Theorem C](papers/meridians-v1/meridians.pdf#page=2) bounds the number of sites in the union of all their minimizing paths. The proof uses the pattern theorem of [Jacquet](https://arxiv.org/abs/2310.04091) and an estimate for ties at the minimum of independent costs. The meeting argument in Section 4 exchanges layers in two copies of the lattice. Section 6 counts both travel directions and supporting normals, allowing sections of unbounded eccentricity. The estimates use the comparison and shape inputs of [Locks](papers/locks-v1/locks.pdf). [Finite checks](checks/meridians.py) cover resampling, ties, splitting independent coordinates and the exponent arithmetic.

## Locks v1

[Growth of fluctuations between arbitrary distances in lattice first-passage percolation](papers/locks-v1/locks.pdf) proposes a uniform lower power and a sublinear upper power for $a_e(N)/a_e(n)$ in terms of $N/n$. The model uses independent useful edge times with a supercritical proportion of finite edges, in any lattice dimension at least two. Fluctuations are measured by the square root of the variance between endpoints projected to the infinite cluster of edges with times below a large fixed cutoff. [Theorem A](papers/locks-v1/locks.pdf#page=2) also gives $F(-v)\le C F(v)$ for the cost above the tangent plane and bounds $F(hv)/F(v)$ between powers of $h$ with exponents strictly larger than one. [Theorem B](papers/locks-v1/locks.pdf#page=2) compares the error in the mean with $a_e(n)$, gives vanishing mass in intervals of length $o(a_e(n))$ and gives the scale of wandering in each transverse coordinate. [Theorem C](papers/locks-v1/locks.pdf#page=3) compares volumes of tangent sections at the two distances.

The new step is a lower power in the distance ratio. [Levels](papers/levels-v1/levels.pdf) gives unusually fast crossings at a smaller record distance. In [Section 3](papers/locks-v1/locks.pdf#page=8) a choice of threshold makes any two competing fast walks meet with high conditional probability. Two such regions on opposite sides protect a local change. [Section 5](papers/locks-v1/locks.pdf#page=12) shows that the savings add for simultaneous changes, including changes with some slower edges. A path arriving from the side can be diverted to a later site of the original path. [Section 7](papers/locks-v1/locks.pdf#page=18) uses the counting arguments of Bypass and Relays to bound gaps between records. The strict improvement on the upper exponent $1/3$ in the smooth continuum model is still open for the cubic lattice.

The [finite checks](checks/locks.py) test 2,974 choices of simultaneous changes on small directed graphs, with tied costs and a more expensive edge in the replacement. Making the side entrance too cheap breaks the identity in all 2,974 cases. The script also checks the overlap accounting for 15,625 lists and the rational powers. These examples do not test the probability estimates.

## Levels v1

[Passage levels and fluctuations in every lattice direction](papers/levels-v1/levels.pdf) proposes comparison with the maximum of the fluctuations up to the prescribed distance, with an arbitrarily small loss in the power. The comparison and the estimate on short intervals are uniform in the direction in every lattice dimension at least two. This removes the geometric hypotheses of Dual, Typical and Ports for the comparison. Theorem B gives the revised cubic lattice exponents on page 2. A strict saving below the upper power of one third on the cubic lattice is still open here, even with quadratic growth.

The finite graph argument is on page 4. After subtracting a deterministic potential, a long path can have negative increments. If the trip is expensive, several disjoint sets of edges individually force a positive rise somewhere on every crossing path. They can do this even if all other edges are set to zero. The [test](checks/levels.py) checks 25,909 of these certificates over 16,384 configurations of a graph with two diamonds. In 22,522 cases the whole path can be cheaper than the rise. The code also checks the probability inequalities on this graph and the rational powers in the table.

Applied at a record distance with the delay estimate of Windows, disjoint occurrence makes it unlikely that a long trip avoids costly segments. The total excess grows sublinearly, so the path has to save time elsewhere. Section 4 varies a linear price on the transverse displacement to combine these savings on a central trip. They imply a lower bound for either sign of a sufficiently large turn at a record, and hence the comparison by the descent of Dual. Theorem C gives quantitative control of the shape at those distances. Corollary 7.2 gives agreement of the two one-sided logarithmic powers if the fluctuation exponent exists. Its existence remains open.

## A correction to the cost of a rare height difference

[Ramp v1](papers/ramp-v1/ramp.pdf) takes the setting of [Hills](papers/hills-v1/hills.pdf). In a directed limit, consider a stationary height difference between points at distance $R$. For a difference of order $R$, [Theorem A](papers/ramp-v1/ramp.pdf#page=2) gives the same negative correction to its log probability and its log exponential moment at the corresponding tilt. The correction has order $R^{1/3}$. Its coefficient involves the first Airy zero and the pressure for fast trips. The proof uses the strict upper power below $1/3$ for ordinary fluctuations and the joint path limit in [Edge](papers/edge-v1/edge.pdf#page=4).

The ray reaching the lower endpoint has to win simultaneous comparisons with routes to the higher one. [Theorem B](papers/ramp-v1/ramp.pdf#page=4) proposes a Ferrari–Spohn diffusion for the resulting gap, observed over windows of length $R^{2/3}$ at a sampled depth. This gives an empirical law and leaves convergence at each prescribed depth open.

The two components of a third difference of the position have unequal limiting variances on long windows. [Theorem C](papers/ramp-v1/ramp.pdf#page=27) makes the prediction $7/29$ equivalent to a logarithmic average of $11/18$ for the resulting ratio, allowing different directed limits at different scales. Its value is unknown. The [checks](checks/ramp.py) verify the algebra of the changes of coordinates, the finite sums and the Gaussian cancellation. The stochastic estimates remain manuscript arguments.

## Two late arrivals and the stationary profile

[Palm v1](papers/palm-v1/palm.pdf) uses a source at distance $N$ with $N/n\to\infty$ and a transverse observation scale $\ell_n=\sqrt{na_n}$. In the smooth isotropic Gaussian model take the difference between arrival times at $(N,\ell_n x)$ and $(N,\ell_n y)$, divided by $a_n$. The proposed [Theorem A](papers/palm-v1/palm.pdf#page=1) says that convergence in law for just one pair of distinct fixed positions would give $a_{sn}/a_n\to s^\chi$ at every $s>0$. Under this convergence hypothesis, $7/29$ is equivalent to a limiting tail with negative log asymptotic to a positive constant times $u^{18/11}$. [Theorem D](papers/palm-v1/palm.pdf#page=7) gives a related test in terms of all subsequential laws, without a convergence assumption.

[Theorems B and C](papers/palm-v1/palm.pdf#page=2) concern the full metric. Joint convergence of these differences on any fixed set of positive area would give convergence of the directed field. The key step is to recover its law from a stationary profile at one time and one slope. Exponentially weighting an increase in height over a long distance gives access to the ratios of the weights at the end of one fast trip. The argument uses [Hills](papers/hills-v1/hills.pdf), [Wedges](papers/wedges-v1/wedges.pdf), [Edge](papers/edge-v1/edge.pdf) and [Slice](papers/slice-v1/slice.pdf). The [finite checks](checks/palm.py) cover changes of units, a normalized kernel identity and boundary counts. They do not prove the probability estimates. The convergence of the observations and the value of the exponent remain open.

## One spatial profile determines the directed metric

[Slice v1](papers/slice-v1/slice.pdf) gives a proposed reduction from two observation planes to one. In the smooth isotropic Gaussian model take the costs from the origin to points $(n,\ell_n y)$, with $\ell_n=\sqrt{na_n}$ and $a_n$ the square root of the axial variance. Subtract the cost to the center of the plane and divide by $a_n$. Theorem A says convergence of the joint laws at every finite list of $y$ is equivalent to convergence of the whole directed metric. Theorem B says even the law of an individual subsequential limit is determined by the law of that relative profile. These are assertions about distributions. One realization of the surface need not specify the rest of the metric.

The main step is to generate starting points by weighting the observed surface toward an unusually fast arrival. Two almost equally good places to leave the fast trip give two new sources. The proof uses a second spatial direction to measure their prices without learning which one wins in the observation window. It depends on the strict upper power in [Pulses](papers/pulses-v1/pulses.pdf), the analysis of [Edge](papers/edge-v1/edge.pdf) and the identification from arbitrary finite inputs in [Pairs](papers/pairs-v1/pairs.pdf). The [checks](checks/slice.py) cover finite steps involving geometry, changes of variables, linear fits and price inequalities. The stochastic estimates remain manuscript arguments. Convergence of the one profile and the prediction $7/29$ remain open.

## Matching crossings in a tangent section

[Ports v1](papers/ports-v1/ports.pdf) studies the cost $F(v)$ above a supporting plane. In dimensions at least three, [Theorem A](papers/ports-v1/ports.pdf#page=2) gives three sufficient conditions for comparing fluctuations with their earlier maximum. They all allow the ratio $F(-v)/F(v)$ to be unbounded. [Theorem B](papers/ports-v1/ports.pdf#page=2) bounds the upper fluctuation exponent by $(1-\theta)/(2-\theta)$, where $\theta$ is the lower logarithmic exponent of the inradius of the symmetric section. The estimate uses two supporting planes and the uniform bound in [Bypass](papers/bypass-v1/bypass.pdf#page=2).

At a fluctuation record, normalize the section to lie between two fixed balls and divide $F$ by its height. If a limiting cost vanishes along a ray, [Theorem C](papers/ports-v1/ports.pdf#page=4) says that no supporting plane of the zero set at the origin contains that ray. A [finite cut](papers/ports-v1/ports.pdf#page=10) lets us choose the exit of a crossing after we have chosen its entrance. [Sections 6–8](papers/ports-v1/ports.pdf#page=11) use this freedom to build a sequence of compatible crossings. The [example on page 5](papers/ports-v1/ports.pdf#page=5) shows why a parabolic zero set is still possible under this restriction.

The [finite checks](checks/ports.py) enumerate 4,096 directed graphs and 36 stationary chains. They also check the exponent calculations. The passage estimates and the arguments about weak limits are manuscript proofs.

## Reconstructing travel costs from one evolving profile

[Inside v1](papers/inside-v1/inside.pdf) asks what can be learned about a random metric by watching a single height profile evolve inside an open set. [Theorem A](papers/inside-v1/inside.pdf#page=2) gives a proposed proof of [Rahman’s Conjecture 9](https://arxiv.org/pdf/2612.22005#page=6) for the directed landscape. Even if the observer can compare heights only at equal times, the reconstruction gives the best length among paths staying inside the open set. This argument uses the directed landscape literature. The application to subsequential limits of the three-dimensional model in Theorem B also uses the proposed results of [Pulses](papers/pulses-v1/pulses.pdf) and [Midpoints](papers/midpoints-v1/midpoints.pdf).

[Theorem C](papers/inside-v1/inside.pdf#page=3) counts the times on a geodesic when another geodesic arrives without sharing a final segment. The proposed Hausdorff and packing dimensions are the lower and upper fluctuation exponents at short times for the limiting field. Identifying either exponent numerically in two transverse dimensions remains open. See [Bhatia](https://arxiv.org/abs/2211.05734) for the Hausdorff dimension along a geodesic between fixed points in the directed landscape.

The [finite checks](checks/inside.py) test the order of the conditional expectations and the cost of replacing part of a path when a layer changes. They do not test the estimates for infinitely many paths.

## Fluctuations for almost every direction and normal

[Typical v1](papers/typical-v1/typical.pdf) uses two parametrizations of the boundary. Choose a direction from the origin to the contact point, or choose the outward normal there. The proposed comparison with earlier distances holds almost everywhere in either choice, using ordinary surface measure on each unit sphere. The second choice also gives a quadratic lower bound on the tangent profile almost everywhere. In dimension three this gives $40000/879999\le\chi_-\le\chi_+\le1/3$ for the contact direction of almost every normal. For any fixed positive loss in both endpoints the exception has Hausdorff dimension strictly less than two.

The [covering argument](papers/typical-v1/typical.pdf#page=7) counts sections that are very asymmetric at too many record heights. In a limiting convex graph, the troublesome slopes give multiple contact points. The troublesome positions lie on the relative boundaries of exposed faces, where the proof uses [Larman’s theorem](https://arxiv.org/pdf/1005.1082#page=6). [Section 5](papers/typical-v1/typical.pdf#page=9) gives separate bounds for the sizes of these two exceptional sets. Run [the finite checks](checks/typical.py) with `python3 checks/typical.py` from the repository root.

## Tangent sections at fluctuation records

[Dual v1](papers/dual-v1/dual.pdf) removes the two power bounds on the tangent profile used in [Ladders](papers/ladders-v1/ladders.pdf). Theorem A assumes only that the costs $F(v)$ and $F(-v)$ above the tangent are comparable. Symmetry gives this on the coordinate axes. Theorem B upgrades the lower bounds on the upper exponent from [Relays](papers/relays-v1/relays.pdf) to lower bounds on the lower exponent, under the same comparison. It gives $40000/879999$ for full quadratic lower support and $56000/1879999$ with one quadratic lower bound.

[Theorem C](papers/dual-v1/dual.pdf#page=3) uses only the law assumptions. It gives two power bounds on how a symmetric tangent section widens from the height selected by a large fluctuation. [Sections 3 and 4](papers/dual-v1/dual.pdf#page=5) show that nearly linear widening would confine too many portions of a long path to arbitrarily thin strips. [Section 7](papers/dual-v1/dual.pdf#page=11) compares distant crossings using different scales for the depth and the tangent section. The [checks](checks/dual.py) test the selection of records, scale ordering, count of possible lists and numerical exponents. Whether the two sides of the tangent profile are always comparable is open.

## Counting changes along a geodesic by reusing the last interval

[Relays v1](papers/relays-v1/relays.pdf) improves the lower powers in [Prices](papers/prices-v1/prices.pdf). See the [table of current bounds](README.md#current-fluctuation-bounds). In Figure 1 the last interval supplies some of the changes for the earlier two intervals. A separate test makes every change in the last interval from the original inputs. Passing only the mass supported by the original records to the earlier intervals keeps the same collision estimate available in both tests.

The [rational verifier](checks/relays.py) checks 1,122 price inequalities in [five tables](checks/relays/). Run `python3 checks/relays.py` from the repository root. The strict inequalities allow the exponent of the number of changes to decrease by $1/40000$. The first table gives the continuum lower index $40000/879999>1/22$ by [Section 5.1](papers/relays-v1/relays.pdf#page=10). The [lattice deductions](papers/relays-v1/relays.pdf#page=11) include $C^{1,\alpha}$ regularity for some $\alpha>1/21$. The verification concerns the finite inequalities alone. The bridge to passage times uses the proposed proofs in the companion manuscripts.

## Reconstruction at the critical dimension

[Traces v1](papers/traces-v1/traces.pdf) considers a directed limit of the isotropic Gaussian metric. Let $q(t)$ be the square root of the variance of the cost of the axial trip of duration $t$. If $q(t)/t^{1/5}$ is bounded along some sequence tending to zero, Theorem A gives reconstruction of the field from the observed actions on the two sides of a fixed line. [Holes](papers/holes-v1/holes.pdf) proved this above the critical power and gave failure below it. Whether reconstruction holds for every such limit is open.

Theorem B treats regular obstacles of dimension $a$ at the critical power $a/(6-a)$. For instance, a two-sided power law with exponent $7/29$ would allow reconstruction at dimension $7/6$. The argument uses the measure of occupied time intervals from [Spectrum](papers/spectrum-v1/spectrum.pdf), assigns spatial positions to that measure and proves singularity of the distribution of offsets for each typical sample. The [finite checks](checks/traces.py) test the projection inequalities when the underlying measurements fail to commute and verify the relations between powers.

## Fluctuations at every distance along a lattice ray

[Ladders v1](papers/ladders-v1/ladders.pdf) treats the useful laws of Bypass. Write $a_e(n)$ for the square root of the variance of the regularized passage time along a ray and $Q_e(n)$ for the supremum of $1+a_e(t)$ over $1\le t\le n$. Under the growth condition (1.2) at the given direction, Theorem A gives

$$
\lim_{n\to\infty}\sup_c \mathbb P\bigl(|T_n-c|\le n^{-\eta} Q_e(n)\bigr)=0
\qquad(\eta>0).
$$

The result holds for either projection specified on page 1. The error in the mean for the regularized time has the same lower and upper growth exponents as $Q_e(n)$. In dimension three Theorem B gives $\chi_-\ge 2/45$ at directions with a two-sided quadratic estimate. More generally, if $F(v)$ is comparable to $|v_1|^{p_1}+|v_2|^{p_2}$ with $1<p_i<\infty$, one may use $\Delta=1/p_1+1/p_2$ in (1.6).

Theorem C needs no shape assumption. It gives a bound for the change in a weighted maximum of the fluctuations as the direction varies. Under (1.2) this permits localization at a small fraction of a long trip. If a short interval carried substantial probability, the event of exceeding its upper endpoint would then correlate with an event on each of many disjoint slabs. Orthogonality bounds the number of such correlations. The [finite checks](checks/ladders.py) exercise the conditional inequalities on 209,400 cases, orthogonality on all 65,535 nonempty events on four bits and the exponent identities.

## Fluctuations and wandering at record distances

[Windows v1](papers/windows-v1/windows.pdf) uses the hypotheses of Bypass. It compares costs in a fixed direction with the largest excess seen in a small cone about it. At a record distance a large cost is visible somewhere in the cone. Theorem D gives a positive probability that all trips of appreciable depth with endpoints in a fixed rescaled window are expensive. This extends the variance argument of Breadth. It uses two directions for inserting short trips and averages over transverse position as well as over depth.

Let $\chi_-,\chi_+$ be the lower and upper limits of the logarithm of the square root of the variance divided by the logarithm of the distance. Use the regularized time or the moment condition of Bypass. Theorem A identifies $\chi_+$ with the upper growth exponent of the error in the mean for the regularized time, and with that of the radius of a shortest interval carrying a fixed large probability. Theorem B gives the upper wandering exponent $1-\kappa_l(1-\chi_+)$ in one transverse coordinate if the half-width of the symmetric section there is $s^{\kappa_l+o(1)}$.

Theorem C uses the area exponent $\Delta$ of these sections in dimension three. The count from Prices and Bypass gives

$$
(L+2)\chi_-\ge b-1+\Delta(1-\chi_+)
$$

for $(b,L)=(1,39/2),(3/2,33),(3,92)$. With full quadratic lower support this yields $\chi_+\ge 2/45$ even without a quadratic upper bound or a uniform component. The bound on $\chi_-$ in this generality is $1/30$. The [finite checks](checks/windows.py) cover 46,656 lists of scale increments and 100 rational examples of the exponents. The paper does not prove that the two limits agree.

## Uniform convexity and transverse fluctuations

[Breadth v1](papers/breadth-v1/breadth.pdf) treats the useful laws of Bypass in every dimension $d\ge2$. Theorem A proposes that for some $c>0$ and finite $p\ge2$,

$$
\mu((x+y)/2)\le 1-c|x-y|^p\qquad\text{when }\mu(x)=\mu(y)=1.
$$

This rules out a line segment in any direction of the boundary. The argument bounds the largest radius $W_s$ of the symmetric sections in Sections by $C s^\kappa$, where $\kappa=1/p$. A long direction supplies a common projection at many distances. Straightness in that projection gives cheap trips along the central ray. The main new step is Proposition 6.1. Inserting a central trip bounds the sum of the effects of resampling slabs. To bound the effect of one very thin slab, the proof copies a crossing in pieces, with room to skip one rare piece. The probability of two rare pieces is summable under refinement. The two estimates force the variance of clipped costs to vanish after averaging in depth. This contradicts a fluctuation visible at the chosen distance.

For $d=3$ write $\zeta=\kappa/(2-\kappa)$. The upper power in Theorem B is $(1-\zeta)/2$, and the lower power for spread is at least $(2+2\zeta)/94$. The lower bound on the regularity of the normal improves to all $\alpha<(2+2\kappa)/(43-2\kappa)$. With quadratic lower support in one transverse coordinate, page 24 gives at least $(7+2\kappa)/282$ for spread. The proof gives no numerical $\kappa$. All endpoint and moment conventions are as in Bypass.

The [finite checks](checks/breadth.py) cover 504 choices of partition and observable, 4,459 spacing counts and 100 sets of exponents. They do not check the probabilistic estimates or replace review of the manuscripts.

## Uniform bounds in every lattice direction

[Sections v1](papers/sections-v1/sections.pdf) treats useful independent identically distributed edge times with a supercritical proportion of finite edges, as in Bypass. It uses no curvature hypothesis. For $\mu(e)=1$ and a supporting form $g$ at $e$, put

$$
E_s=\{v\in\ker g:\ \mu(e+v)+\mu(e-v)\le 2+s\}.
$$

Theorem B gives $w_s\le C s^\kappa$ uniformly for the least half-width $w_s$ of this section, with some $0<\kappa<1$. In dimension two this gives a power modulus of convexity. The higher-dimensional argument in Sections leaves individual line segments open. Breadth addresses them. The key step is Proposition 6.2. After rescaling the section, a geodesic may move across it at almost constant depth. Many independent copies of such moves fit into parallel slabs. A suitable supporting form forces enough of the moves to be expensive. The proof then samples short straight pieces to reach an endpoint where the cost would be too high.

Writing $\zeta=\kappa/(2-\kappa)$, Theorem A gives the upper power $(1-\zeta)/2$ up to an arbitrarily small loss for the error from the time constant in every direction. In three dimensions it gives a lower power $(2+\zeta)/94$ up to an arbitrarily small loss for spread, and $(2+\zeta)/99$ in the bound on the probability of a short interval. The parameter $\zeta$ is strictly positive in this argument but has no numerical evaluation. The upper moment statements use the endpoint and moment conventions on pages 1–2. The proofs use Bypass, including its inputs from Prices and Widths.

## Passage through a percolation cluster

[Bypass v1](papers/bypass-v1/bypass.pdf) treats independent useful edge laws with a supercritical probability of finite cost. Projection to the infinite cluster of edges below a large fixed cap gives a passage time with moments of every order. The proposed lower spread bound in dimension three has power $1/47$ up to logarithmic factors. It applies also with projection to the infinite cluster of all finite edges and, for finite edge laws, without projection. For the latter choices the statements about variance require finite moments as specified in the paper. The directional interval is $[1/30,1/3]$ under quadratic lower support in both transverse directions and $[7/282,1/3]$ under support in one. The manuscript also gives a qualitative positive lower exponent and a Hölder continuous normal in every dimension.

The argument uses the price inequalities to control the number of visits to a competing growth when the maximum edge weight grows with the distance. For Bernoulli graph distance it turns a shortcut into a decrease on a single edge with the same recorded path. The [finite tests](checks/bypass.py) check all 1,024 configurations of a ladder with two reserved squares, with and without a cap, and the prescribed pattern at all grid offsets in dimensions two through four. They do not verify the probability estimates.

## Counting changes at several prices

[Prices v1](papers/prices-v1/prices.pdf) compares the mass of environments before and after speeding up a geodesic. At a cut we can bound the mass set aside at several exchange rates. Taking the best bound at each level gives a convex function whose slopes determine which inputs to retain. The [rational check](checks/prices.py) verifies the three lists of coefficients in [the tables](checks/prices/). The passage-time applications use the path estimates of Budget and its predecessors.

Theorem A proposes $a(N)/a(n)\ge c_\gamma(N/n)^\gamma$ for every $\gamma<2/45$ in the smooth isotropic Gaussian model. For useful lattice laws with a finite exponential moment Theorem B gives a lower exponent of $1/47$ for the square root of the variance and a concentration function bound with exponent $2/99$, up to logarithmic factors. Theorem C gives $C^{1,\alpha}$ regularity for $\alpha<2/43$, lower exponent $1/30$ with full quadratic lower support and $2/45$ with matching upper support and a uniform component. These sharpen the earlier estimates in Tangent. The exact numerical exponents have not been checked in Lean.

## Ordinary fluctuations from one early arrival

[Aperture v1](papers/aperture-v1/aperture.pdf) takes the same conditioning as Bearings and uses heights from one source. In the terminal plane, take the tangent at radius $\sqrt 2 N^{3/4}$. Set the length of the observed segment using the extra time saved beyond $\sqrt N$. After subtracting a parabola, the empirical variance on this segment estimates the ordinary passage-time variance at $N$ in relative error. The proposed argument treats the original smooth isotropic Gaussian metric in a single limit. It needs no input power for the scale of the observations.

Intermediate planes, including an early reference plane at depth $N/\log N$, give the ordinary joint heights including their additive constant. In the terminal plane alone, measurements along four radii recover the criterion of Bearings for the exponent. The numerical value of this statistic remains open. The [checks](checks/aperture.py) test identities and sample scale inequalities. The proof uses the companion results in Pulses, Hinges, Wedges, Bearings, Edge and Pairs.

## Travel times and displacements on a fast path

[Bearings v1](papers/bearings-v1/bearings.pdf) considers a path of length $N$ in the axial direction in the smooth Gaussian model with time constant one, conditioned to arrive at least $\sqrt N$ early. Record cost and transverse position at the first crossings of equally spaced planes. Divide the sum of squared transverse steps by $2\sqrt N$ times the sum of squared deviations of the cost increments from their empirical mean. The proposed Theorem A gives concentration around the conditional median and identifies both limits of $\log a_N/\log N$ from the logarithmic averages of these medians. Averages tending to $7/22$ would prove $7/29$. An upper limit at most $1/3$ would imply an upper fluctuation exponent of at most $1/4$. Neither estimate is proved.

The path argument treats the distance and the required saving in one limit. It proposes independent Brownian bridges for the cost and transverse position along the path after scaling, with independent Brownian motions on shorter stretches, and an asymptotic equivalent for the probability of early arrival. It uses Pulses, Hinges and Wedges. The [exact checks](checks/bearings.py) cover algebra and scale choices.

## Fluctuations at the edge of a fast trip

[Edge v1](papers/edge-v1/edge.pdf) uses an event of early arrival in a directed limit of the isotropic smooth Gaussian model. At the boundary of the region influenced by the fast trip, the cost changes on two scales. The choice of when to leave the fast path contributes a Brownian minimum of order $T^{1/3}$. Its contribution is common along a tangent segment of length $T^{2/3}$ after subtraction of a deterministic parabola. The smaller fluctuations along this segment have the ordinary scale $q(T)$. The proof uses a spatial shift on two short intervals to bound near ties between departure times.

Theorem F returns to the original metric with time constant one. Point $nT$ must be reached by time $nT-Ta_n$, where $a_n$ is the unconditioned standard deviation at distance $n$. An empirical variance estimates $a_{nT}^2$ in relative error from one such sample and the known $a_n$. The empirical law of profiles along the estimated directions estimates the unconditioned joint law of relative profiles. The limit first sends $n$ to infinity for fixed $T$, then sends $T$ to infinity.

Theorem G gives a test for the conjectured exponent. For pressure $p$ and positive tilt $\lambda$, the two Brownian motions at opposite edges have correlation

$$
\frac{\lambda p''(\lambda)-2p'(\lambda)}
{\lambda p''(\lambda)+2p'(\lambda)}.
$$

Regular variation of the original pressure with index $29/7$ would give correlation $2/9$ in every limit. The converse holds too. A uniform lower bound of $1/5$ on this correlation would imply a fluctuation exponent at most $1/4$. The numerical bound and the conjecture remain open. The [checks](checks/edge.py) verify algebraic identities and powers only.

## A large spatial increment of a stationary profile

[Hills v1](papers/hills-v1/hills.pdf) uses the stationary profile $H$ of [Rays](papers/rays-v1/rays.pdf) in a directed subsequential limit $D$ of the smooth isotropic Gaussian model. Write $p(a)$ for the limiting log moment per unit time at the weight $\exp(-aD_{0,t}(0,0))$. Theorem A gives the proposed identity

$$
\lim_{R\to\infty} \frac1R\log \mathbb E\exp(a(H(Re)-H(0)))
=a\int_0^a\sqrt{2p'(c)}\,\frac{dc}{c},\qquad a>0.
$$

Thus knowing the stationary spatial law on one line would determine the pressure at every positive tilt. Theorem B computes the entire spatial profile conditional on a large rise, including a cone at the low point and a plateau beyond the high point. Figure 3 shows its level curves. Section 6 also identifies the limiting rays from neighboring points. The resulting sign asymmetry concerns the joint law of heights. Each individual height difference is symmetric.

For a three-point test, condition on $H(Re)-H(0)\ge R$ and let $r(D)$ be the limit in probability of $(H(-Re)-H(0))/R$. If $p$ is a power with exponent $1/\chi$, the prediction is $r(D)=(1-3\chi)/(1+\chi)$. This gives $1/5$ for $\chi=1/4$ and $2/9$ for $\chi=7/29$. Theorem D gives one-sided implications even without a presumed power law. In particular $r(D)\ge1/5$ in every limit would give an upper growth index at most $1/4$.

Theorem C relates a difference of two squared transverse slopes to $2p'(a)$ under an exponential weight. Its order at zero would be $22/7$ for a field with large-time exponent $7/29$. The measurements are macroscopic. The local expansion discussed by [Lässig in Section 4.6](https://arxiv.org/pdf/cond-mat/9806330#page=43) is a different hypothesis. The numerical size of either measurement remains open.

The [checks](checks/hills.py) verify 180 instances of the kinetic identity in rational arithmetic and compare 1,323 values of the predicted profile against 101 trial depths each. These checks cover deterministic calculations only.

## Where two fast paths separate

[Forks v1](papers/forks-v1/forks.pdf) weights two passage times from the origin to points at distance $N$ by the exponential of $-h$ times their sum. In the smooth isotropic model, Theorem A gives the limiting position of the last close approach on the scale $N$. A common segment of positive macroscopic length appears below a critical half-angle $\theta_h$. Proposition 3.1 gives the rate for the joint weight on the lattice for any independent identically distributed finite nonnegative edge times. This rate formula uses no regularity of the shape.

Theorem B uses the one-trip pressure of [Wedges](papers/wedges-v1/wedges.pdf). In the smooth isotropic model with time constant one, the estimate $a(n)=n^{7/29+o(1)}$ for the square root of the variance is equivalent to $\theta_h=h^{11/7+o(1)}$. If the pressure is regularly varying with index $29/7$, the ratio of this angle to the angle where one weighted trip takes unit mean time per unit of axial progress tends to

$$
\sqrt{\frac{2^{29/7}-2}{2(29/7)}}=1.3750111\ldots .
$$

The converse holds as well. A one-sided comparison of angles gives a uniform one-sided bound on the growth of $a(N)/a(n)$. **The numerical estimate for the angles is open.**

For a directed limit, Theorem C gives the joint weight and the limiting position and time of the last meeting in three regimes. At the critical transverse speed, the time divided by $\sqrt T$ tends to a half-normal variable. Conditional on that variable the limiting position in units of $T^{1/4}$ is Gaussian. Section 9 treats approach to the window and the joint fluctuations of both arrival times. These laws describe the exponentially weighted ensemble. They do not predict a $1/4$ exponent for ordinary trips.

The [finite checks](checks/forks.py) test 280 junction bounds for binary edges on two small graphs, 1,008 instances of the two algebraic identities for the saddle and five angle calculations. They do not test the asymptotic comparisons.

## When two profiles suffice

[Pairs v1](papers/pairs-v1/pairs.pdf) gives two proposed criteria for the smooth isotropic Gaussian metric. Theorem A starts with convergence in distribution of $(\tau_n-\mathbb E\tau_n)/a_n$, where $a_n$ is the standard deviation of the axial time $\tau_n$. It would imply $a_{tn}/a_n\to t^\chi$ at every fixed $t>0$, with the same conclusion for the mean excess. The fast tail of the limiting standardized variable would have negative logarithm regularly varying with index $1/(1-\chi)$. The value $7/29$ would give $29/22$ here.

Theorem B uses the two relative profiles in the same realization

$$
\mathcal H_n(x)=\frac{\tau(0,(n,\sqrt{na_n}\,x))-\tau_n}{a_n},
\qquad \mathcal H_{2n}(x).
$$

Their joint convergence in finite-dimensional distributions would be equivalent to convergence of the entire metric in the directed coordinates of [Pulses](papers/pulses-v1/pulses.pdf). No ratio between the two normalizations is given in advance. This still leaves open convergence of either input and the numerical value of the exponent.

Theorem C characterizes a limit by its transitions from one initial profile at a time. It follows the exchange method of [Dauvergne and Zhang](https://arxiv.org/abs/2412.13032) in one transverse dimension. With two transverse coordinates the proof uses independent random labels for the short time intervals. In this way incompatible pairs of incoming profiles can be counted in one common field using the first meeting argument of [Braids](papers/braids-v1/braids.pdf). Page 3 explains why the transition law alone can fail for a general cost matrix.

The [finite checks](checks/pairs.py) compare 63 pairs of output laws for the matrix example and check 40 derivative identities, 424 strict assignments and 99 scale choices. The probability estimates and limiting arguments are separate manuscript proofs.

## The error in the quadratic height equation

[Flux v1](papers/flux-v1/flux.pdf) studies the directed limits of [Pulses](papers/pulses-v1/pulses.pdf). Evolve the current height profile for a short time $h$ in an independent copy of the field and average the result. The predicted height decrease per unit time has a representation as a mean of squared gradients in the Hopf–Lax formula, with a deterministic subtraction. After adding a smooth function $\psi$ to the height $H$, its weak limit changes by $\nabla\psi\cdot\nabla H+|\nabla\psi|^2/2$.

Write $q_h$ for the square root of the variance of a trip of duration $h$ and $w_h=\sqrt{h q_h}$. For a fixed nonzero test integrated against time and spatial measure of dimension $d$, the proposed variance of the error in the weak equation is comparable to

$$
q_h^2 w_h^d/h.
$$

On the plane this is $q_h^3$, which vanishes. After normalization the error converges to white noise independent of the metric. The same noise occurs for all fixed point sources and the zero-slope stationary profile. Widely separated scales give independent noises. The proof uses the coalescence estimate in [Rays](papers/rays-v1/rays.pdf) and the absence of first chaos in [Spectrum](papers/spectrum-v1/spectrum.pdf). For the original undirected metric the result uses successive limits in distance and then in $h$.

On a Cantor set of dimension $5/6$ in a line, the proposed variance is comparable to $(q_h/h^{7/29})^{29/12}$. Its logarithmic order remains unknown. The equation requires the short-time law of costs from all starting locations to one destination. Proposition 3.2 recovers this entire column law from the regularization. This does not identify a unique KPZ fixed point.

The [finite checks](checks/flux.py) cover 729 kinetic comparisons, 24 pairs of disjoint prediction windows, 40 overlapping pairs and 199 trial exponents. The continuum convergence arguments remain manuscript proofs.

## Counting changes along a geodesic

[Tangent v1](papers/tangent-v1/tangent.pdf) gives a new count for the data in [Budget](papers/budget-v1/budget.pdf). Two tangent bounds for the outside intervals can be integrated using one stopped sum in the middle interval. When dividing the changes in half, the mass of all outputs on the right can be truncated over the last observation on the left. The loss in the first case of the count changes from $h^{30}$ to $h^{21}$. The [exact numerical verification](checks/tangent.py) checks 1,731 subintervals for all three cases.

The proposed smooth Gaussian result gives $a(N)/a(n)\ge c_\gamma (N/n)^\gamma$ for $\gamma<1/24$ at all sufficiently large $N\ge n$, with $a$ the square root of the variance. In the cubic lattice model with useful independent edge weights and a finite exponential moment, the proposed lower exponent is $1/48$ in every direction, $5/159$ under outward quadratic support and $1/24$ with the additional upper quadratic and interval density assumptions. The boundary of the unit ball is $C^{1,\alpha}$ for all $0<\alpha<1/23$. These numerical powers use the proposed manuscript proofs. The [Lean proof](lean/docs/ContinuumLower.md) of an unspecified positive power in the smooth model is separate.

## Reconstructing the field outside a spatial obstacle

[Holes v1](papers/holes-v1/holes.pdf) asks which costs can be recovered when only paths at positive distance from a closed spatial set are observed. In each of the directed limits of [Pulses](papers/pulses-v1/pulses.pdf), let $\chi$ be the upper logarithmic order of the square root of the variance as time shrinks to zero. The proposed threshold dimension is $a_*=6\chi/(1+\chi)$. Compact sets of upper box dimension below $a_*$ permit full reconstruction. Compact sets of Hausdorff dimension above it leave uncertainty. The proof does not settle equality.

For a line this compares $\chi$ to $1/5$. Proving that observations on the two open sides always determine the field would imply a lower growth index of at least $1/5$ for the original smooth isotropic Gaussian metric. For a segment times a regular Cantor set the predicted transition for the Cantor dimension is $1/6$ if $\chi=7/29$. Neither numerical test is decided in the paper.

The upper bound follows by resampling time layers while keeping all observations on that layer. For the reverse direction, [Spectrum](papers/spectrum-v1/spectrum.pdf) controls how much spectral mass fits inside a short time interval. Within each fine layer we project onto the actions in separate squares, allowing an orthogonal remainder. A translation on one short interval with two linear ramps controls concentration of the differences of two projected locations. For a disk of radius $\sqrt{h q(h)}$, the spatial integral of the expected conditional variance is comparable to $q(h)^3$, where $q(h)$ is the standard deviation of the duration-$h$ cost.

The [finite checks](checks/holes.py) cover 512 projection inequalities, including 496 where information in the remainder makes the inequality strict, 3,072 relabelings, 85,866 pairs of fine intervals and 1,206 power identities. These tests do not verify the probabilistic limit arguments.

## Noise sensitivity and the dimension of a time spectrum

[Spectrum v1](papers/spectrum-v1/spectrum.pdf) starts with any of the directed limits of [Pulses](papers/pulses-v1/pulses.pdf) for a fixed smooth isotropic Gaussian metric. Normalize the unit cost $Z_1$ to variance one. In a partition into intervals of length $h$, independently refresh each whole time layer with probability $p$. The proposed threshold is

$$
 b_h = h/\mathrm{Var}(Z_h).
$$

Below this scale the mean square cost change is of order $p/b_h$. When $p/b_h$ diverges the joint laws tend to independent copies along any converging sequence of marginals. The proof uses the last occupied interval of a spectral sample. If a substantial part of the cost remains predictable, the [collision argument](papers/delta-v1/delta.pdf) locates the prediction in space. Trips in the next time interval detect it by sharing a piece of the geodesic. This contradicts a bound on how much spectral mass fits inside two adjacent small intervals.

Every nonconstant square integrable function of the time noise has spectral sets of Hausdorff and packing dimensions given by the lower and upper logarithmic orders of $b_h$. If $\sqrt{\mathrm{Var}(Z_h)}=h^{\chi+o(1)}$, the two dimensions are $1-2\chi$. The two extremal laws in Pulses would both have dimension $15/29$ if both growth indices were $7/29$. Section 10 gives a further test by refreshing intervals meeting a randomly shifted and dilated compact set. With a second spectrum for that set, the effect persists for $\chi<1/4$ and vanishes for $\chi>1/4$. We have no estimate deciding that test. These results concern perturbations of directed limits. The analogous joint limit in the original metric at a microscopic refresh scale is open.

The [finite checks](checks/spectrum.py) verify 432 identities in a Walsh expansion, 3,586 nested ring comparisons, and 1,084 instances of the four-path exchange on finite cost arrays. The analytic estimates and the inputs from earlier papers require mathematical review.

## Lower bounds from a sum of collision probabilities

[Budget v1](papers/budget-v1/budget.pdf) · [TeX](papers/budget-v1/budget.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

Theorem A proposes that in the smooth isotropic Gaussian metric the ratio of the square roots of the variances at any two large distances $N\ge n$ is at least $c_\gamma (N/n)^\gamma$ for every $\gamma<1/33$. This improves on $1/48$ in [Switches](papers/switches-v1/switches.pdf). The upper bound and the question of existence of an exponent are unchanged.

Theorems B and C concern useful independent identically distributed edge times with an exponential moment on the cubic lattice. Their proposed lower exponents for the square root of the variance are as follows.

| Assumptions | Lower exponent |
|---|---|
| All directions, uniform in the endpoint | $1/61$ |
| A ray with outward quadratic support | $5/213$ |
| Local two-sided quadratic bounds and a law dominating uniform density on an interval | $1/33$ |

The bound on the concentration function has exponent $2/127$ up to logarithmic factors in general, and $1/61$ if the law has two atoms or a nonzero absolutely continuous component. The proposed global regularity of the limit shape improves from $\alpha<2/93$ in [Cuts](papers/cuts-v1/cuts.pdf) to $\alpha<1/32$ for the Hölder continuity of the normal.

### How to check the proof

* Theorem D gives a counting inequality using squared densities. In Lemma 2.1 the cutoff in a sum of densities can be applied inside the integral because earlier keys are determined by later keys. Lemma 2.2 assigns lengths according to where this sum is large.
* Section 4 uses the deterministic times in [Delta](papers/delta-v1/delta.pdf) before summing over the markers in Switches. The two paths have the same physical past through the end of the slot.
* Section 5 uses the earlier regularity result in Cuts. A short margin beyond the marked vertex suffices to recover the prefix. Clipping the time before comparing the two possible weights of a future edge bounds the sum of squares in terms of the interval radius.
* Section 6 counts the mass of all possible labels over both bins and positions. The last edge of the recovered prefix identifies its bin, even for an input changed earlier on the path.

The [rational check](checks/budget.py) covers 2,042 subintervals in Section 8. The [small examples](checks/budget_paths.py) test 4,355 simultaneous changes, 22,890 prefix recoveries, 25,920 signed projections and 882 stopped comparisons. These checks cover separate parts of the argument. There has been no independent review or Lean verification of the full proof.

## A stationary profile for each slope

[Rays v1](papers/rays-v1/rays.pdf) · [TeX](papers/rays-v1/rays.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

In a single directed limit from [Pulses](papers/pulses-v1/pulses.pdf), choose a slope $v$ before sampling. Theorem A proposes that there is a unique eternal solution of that slope, up to a constant. Starting from any profile of that asymptotic slope in the distant past gives eventual exact agreement on compact sets after adjusting the height origin. This identifies the invariant law separately for each limiting field. Uniqueness of the limiting field remains open.

Theorem B gives coalescence for each prescribed direction, while the exceptional directions in a single sample have Hausdorff dimension at least one and strictly below two. From a fixed point there are three distinct rays of the same direction for a dense set of directions.

Proposition 6.1 bounds the conditional density of the center height given the entire profile outside a disk and the field up to one earlier time. For a disk of radius $\sqrt{r q(r)}$, the natural height unit is $q(r)=\sqrt{\mathrm{Var}(D_{0,r}(0,0))}$. The bound on the density in these units has a stretched exponential tail.

Theorem C uses the probability of observing a nonconstant difference between profiles in a spatial disk as the slopes vary in a second disk. Shrinking just the first disk or just the second gives two rates. Their ratio, averaged as in Section 8, measures $(1-\kappa)/(1+\kappa)$ for each extremal growth index $\kappa$. The target ratio $11/18$ is equivalent in these tests to $7/29$. No numerical value is established.

### How to check the proof

* Section 3 controls the cost of excursions on both sides of two fast crossings. The saving cancels before the velocity is bounded at the selected depth.
* Section 4 uses a time slice strictly earlier than the compact set. A finite list of positions on that slice suffices for the representation there.
* Section 6 uses disjoint pairs of time windows. An exception on one scale can be detected outside one window on the next scale. This preserves the conditional short-interval estimate.
* Section 7 uses a finite closed cover of the direction disk. The overlapping sets can have arbitrarily complicated boundaries.

[Exact finite checks](checks/rays.py) exercise 19,683 envelope comparisons including ties, and 1,260 assignments of exceptions to windows. The proofs use [Midpoints](papers/midpoints-v1/midpoints.pdf) and the companion manuscripts there. They have not been independently reviewed or verified in Lean.

## A microscopic ball in the original metric

[Spokes v1](papers/spokes-v1/spokes.pdf) · [TeX](papers/spokes-v1/spokes.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

For the smooth Gaussian metric in [Pulses](papers/pulses-v1/pulses.pdf) put $a(n)=\sqrt{\mathrm{Var}(\tau(0,ne))}$ and $w(n)=\sqrt{na(n)}$. Fix any compact set of directions $E$ on the unit sphere. Let $N$ be its packing number at separation $w(n)/n$. For $1\le R\le w(n)$ the proposed estimate is

$$
 \mathbb P\bigl(\exists e\in E,\ \text{every minimizing path from } -ne \text{ to } ne
                \text{ meets } B_R(0)\bigr)
   = n^{o(1)}\min\left(1,\frac{N R^2}{n a(n)}\right).
$$

The upper bound includes all geodesics with both endpoints in the annulus from $n$ to $2n$ and with chord direction in $E$. Hence for a unit ball and all directions the probability is $n^{o(1)}/a(n)^2$. This gives the proposed exclusion of doubly infinite geodesics in the original metric. For a single direction the probability is $n^{o(1)}/(n a(n))$. The respective decay powers $14/29$ and $36/29$ would each be equivalent to the conjectured $7/29$. Neither numerical power has been established.

### How to check the proof

* Sections 3 and 4 extract necessary tests in separated pairs of strips. The error estimates need to hold on most of the scales simultaneously for all relevant geodesics.
* Sections 6 and 7 charge a near tie with a distant route to a strict win in the same neighborhood. A typical cut of the winning path supplies the local estimates without a union bound over its location.
* Sections 8 and 9 turn this into a sufficient test on the two outer strips. A single unknown saving cancels from the comparison with the middle. Four ordered visits allow the actual geodesic to cross a face repeatedly.

[Exact finite checks](checks/spokes.py) test 4,557 deterministic four-visit comparisons including returns on both sides, ties in the trial minimum and strict barriers. The proof uses [Midpoints](papers/midpoints-v1/midpoints.pdf) and the other manuscripts cited there. It has not been independently reviewed or verified in Lean.

## Where geodesics cross in a directed limit

[Midpoints v1](papers/midpoints-v1/midpoints.pdf) · [TeX](papers/midpoints-v1/midpoints.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

Use any directed subsequential limit from [Pulses](papers/pulses-v1/pulses.pdf) and write $q(T)=\sqrt{\mathrm{Var}(Z_T)}$ and $w(T)=\sqrt{Tq(T)}$. Let $M$ be the packing number of a compact set of slopes at spacing $w(T)/T$. Theorem A proposes that the chance of hitting a disk of radius $R$ at the center of the trip is comparable to

$$
\min\left(1,\frac{M R^2}{Tq(T)}\right).
$$

This holds with the chord centered at the origin and also when arbitrary spatial translates are allowed. For the unit disk of slopes and a target of radius one, the estimate gives $1/q(T)^2$ to within constants for $T\ge1$. The decay power would be $14/29$ if the growth power were $7/29$. Theorem B excludes bi-infinite geodesics in the directed field. Theorem C gives two-sided density estimates for a prescribed midpoint in terms of the early passage rate.

### How to check the proof

* Section 3 compares geodesics with different endpoints only after finding a common meeting on each side. The countable set of shift parameters comes from disjoint open intervals in the coordinate at a cut.
* Section 5 counts competing positions through a short central layer. Conditioning on its time exterior leaves the restricted costs independent. The finite lists of possible endpoints from the two outer intervals can be random. The high probability regularity event is used separately.
* Section 6 separates the two slopes outside a gap whose length changes with the comparison radius. For targets smaller than that gap's transverse resolution, integration over one common translation supplies the area factor, including on the exceptional event.

[Exact finite checks](checks/midpoints.py) exercise the slope ordering with ties, the disjoint shear images in Lemma 5.3, and the common translation bound. The proofs rely on companion manuscripts. They have not been independently reviewed or verified in Lean. Transferring this analysis to a fixed-size target in the unscaled metric requires another argument.

## Excluding facets of the lattice limit shape

[Facets v1](papers/facets-v1/facets.pdf) · [TeX](papers/facets-v1/facets.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

Let $\mu$ be the time constant on $\mathbb Z^d$, $d\ge 2$. With an exponential moment and $\mathbb P(\tau_e=0)<p_c(d)$, suppose some supporting plane contains a facet. Inside each compact subset of its relative interior, Theorem A proposes that for every $\epsilon>0$ the exponential norm of $T(0,[nu])-n$ is $o(n^\epsilon)$ uniformly in $u$ on that subset. Here $\mu(u)=1$.

Theorem B uses the lower bound of [Tilts](papers/tilts-v1/tilts.pdf) at zero tilt, based on the [counting method in fpp-agents](AGENT-PAPERS.md). It excludes facets for useful laws with an exponential moment. In three dimensions this leaves open a line segment in a supporting plane. There is no quantitative lower curvature bound.

### How to check the proof

* Lemma 2.2 needs an estimate on the negative part when doubling distance. It uses short portions of a geodesic, each in a fixed ball.
* Lemma 3.2 lets a path choose one of two endpoints. The choice can use the current strip. The next connecting path can also see the following strip. Its cost is kept out of the endpoint decision.
* In Section 4 check the two different counting estimates. For exceptional steps one records only their coarse positions. For almost straight blocks one records two more precise positions for a whole block. The number of records must tend to infinity before the straightness argument can be used.
* Section 5 reserves a small portion of the total depth for the last connection. It absorbs rounding the convex coefficients of the velocities that are cheap to travel.

### Checks and limitations

[Exact finite checks](checks/facets.py) cover 4,096 three-strip environments with two possible positions and 273 observed prefixes. A fixed exit gives mean connector cost $1$ in the example, and choosing the cheaper trip raises it to $5/4$. Conditioning on the connector can change the next strip's law. The script also checks the energy identity on 6,561 arrays. The checks concern these examples only. This is an AI-written research manuscript under review, with no independent referee report or Lean verification.

## Fans v1

[Paper](papers/fans-v1/fans.pdf) · [Source](papers/fans-v1/fans.tex) · [Checks of the constants](checks/fans.py)

In the smooth Gaussian model with time constant one, write $I(v)$ for the rate per length of saving a fraction $v$ and $J(v)$ for the rate per volume of a delay by that fraction. Write $j(|g|)$ for the rate per volume of requiring every trip in a cube from one boundary point to another to cost at least the increase in $x\mapsto g\cdot x$. Theorem A proposes an integral minimum for $J$ with integrand $j(|\nabla u|)$. Its proof is independent of the fluctuations results. Using the proposed estimates of Pulses and Hinges, Theorem B gives

$$
 -\log\mathbb P(\tau_N\ge N(1+v))\asymp (1+NI(v))^3,\qquad
 J(v)\asymp vj(1+v)\asymp I(v)^3
$$

for all large $N$ and sufficiently small $v>0$. The exponent $7/29$ is equivalent to $j(1+v)=v^{65/22+o(1)}$, or to the negative logarithm for a delay of $\sqrt N$ having order $N^{45/44+o(1)}$.

Theorem C gives an explicit increasing function $C_p$ for $2<p<7/2$. If $J(v)/(vj(1+v))$ has a limit, the two uniform growth indices for fluctuations coincide, with common value $\chi$, and the limit equals $C_{3/(1-\chi)-1}$. The target for $7/29$ is $C_{65/22}=0.03894991496\ldots$. The numerical checks evaluate the comparison profile. They do not measure the ratio in FPP and we do not know that it converges.

## Routes v1

[Paper](papers/routes-v1/routes.pdf) · [Source](papers/routes-v1/routes.tex) · [Finite checks](checks/routes.py)

Suppose the independent edge times have a common useful law with essential infimum $a>0$. For fixed $h>0$ define $\nu_h(x)=\lim_j -j^{-1}\log\mathbb E\exp(-hT_{jx})$. The paper proposes analyticity in $(h,x)$ for $x\ne0$, strictly negative second derivative in $h$, and positive curvature of the norm in $x$. For $a|z|_1<t<\mu(z)$ write $N=|z|$, $e=z/N$ and choose $h$ by $\partial_h\nu_h(z)=t$. If the closed group generated by the differences of possible edge times and $2a$ is $\mathbb R$, the proposed sharp probability is

$$
 \mathbb P(T_z\le t)\sim
 \frac{A(h,e)}{h\sqrt{-2\pi\partial_h^2\nu_h(e)}}N^{-d/2}
 \exp(-\nu_h(z)+ht).
$$

Theorem B also gives the arithmetic correction. The asymptotic is uniform on compact subsets of the indicated region in $(e,t/N)$. In particular it gives no estimate on the speed at which the prefactor changes as $t/N$ approaches the time constant.

The proof uses the strict gap of [Tilts](papers/tilts-v1/tilts.pdf), then adapts the method of [Wedges](papers/wedges-v1/wedges.pdf) by retaining every edge behind the current layer. Two different path histories can be compared by cutting twice at the middle layer. A short change of route detects which travel times are accessible. The finite checks cover configurations where later paths have to return to earlier layers, determinant inequalities and the effect of a two-edge detour. The proof of the limiting estimates remains a manuscript argument.

## Tilts v1

[Paper](papers/tilts-v1/tilts.pdf) · [Source](papers/tilts-v1/tilts.tex) · [Exact finite checks](checks/tilts.py)

Let $n=|z|_1$. For independent edge times of any useful law on $\mathbb Z^3$, with no moment or shape assumption, Theorem A proposes

$$
 \mathbb P\{T_z\le\mu(z)-n^{3/217}(\log(2+n))^{205/434}\}\ge n^{-C}
$$

for every sufficiently distant endpoint. Theorem B gives a uniform spread bound under a small exponential tilt toward low costs. This extends the count in [Cuts](papers/cuts-v1/cuts.pdf), building on [fpp-agents](AGENT-PAPERS.md). Freeze a random subset of bits on the selected path at zero. Averaging the resulting counts gives the exponential weights exactly. When two parts are spliced, the minimum in the mixture costs at most the sum of their costs.

With the finite-distance estimate of [Halves](papers/halves-v1/halves.pdf), this gives the upper bound $I_e(v)\le C v^{217/214}\log(2+1/v)^{223/428}$ for the lower large deviation rate near zero saving and a quantitative gap between two Laplace transforms in Theorem C. Dimension-dependent versions cover every $d\ge2$. The finite checks exhaust the marks and configurations on several small graphs. The bounds leave open the comparison between the scale of these savings and ordinary fluctuations.

## Wedges v1

[Paper](papers/wedges-v1/wedges.pdf) · [Source](papers/wedges-v1/wedges.tex) · [Finite checks](checks/wedges.py)

For each directed limit $D$ of the smooth Gaussian model in [Pulses](papers/pulses-v1/pulses.pdf), let $Z_T=D_{0,T}(0,0)$ and $p(\lambda)=\lim T^{-1}\log\mathbb E\exp(-\lambda Z_T)$. Theorem A proposes that $p$ and its dual $I$ are analytic with positive second derivatives on $(0,\infty)$. For $\lambda=I'(v)$ the proposed sharp estimates are

$$
\mathbb E\exp(-\lambda Z_T)\sim \frac{A(\lambda)}{T}\exp(Tp(\lambda)),\qquad
\mathbb P(Z_T\le -vT)\sim
\frac{A(\lambda)\exp(-TI(v))}{\lambda\sqrt{2\pi p''(\lambda)}\,T^{3/2}} .
$$

Propagate two weight profiles through a common time layer. If the determinant at two final positions is nonzero, the two optimal paths contributing to the larger product are disjoint. Together with [Bridges](papers/bridges-v1/bridges.pdf) this gives a contraction on profiles by the argument of [Hairer, Mattingly and Scheutzow](https://arxiv.org/abs/0902.4495). The finite checks use integer weights, including ties. They do not verify the probability estimates for the directed fields.

Theorem B tests the variance of a log density divided by its relative entropy at the single tilt $p(\lambda)=1$ in each limiting field. A common ratio of $29/7$ would imply an exponent $7/29$. Theorem C gives an averaged criterion equivalent to the exponent using finite trips in the original metric. Establishing either numerical statement remains open.

## Hinges v1

[Paper](papers/hinges-v1/hinges.pdf) · [Source](papers/hinges-v1/hinges.tex) · [Exact finite checks](checks/hinges.py)

For the smooth Gaussian model of [Pulses](papers/pulses-v1/pulses.pdf) take a trip of length $N$ along the axis. Write $a(N)=\sqrt{\mathrm{Var}(\tau_N)}$. Condition on $\tau_N\le N-r_N$ for any $a(N)\ll r_N\le N/(\log N)^K$ with $r_N/a(N)\to\infty$ and a sufficiently large fixed $K$. Write $L_N=N-r_N-\tau_N$, let $b_N$ be its conditional upper quantile at probability $\exp(-1)$ and use the physical transverse positions $P_N$ at first hits, linearly interpolated. The proposed limit in Theorem A is

$$
 \left(\frac{P_N}{\sqrt{N b_N}},\frac{L_N}{b_N}\right)
 \Longrightarrow (\mathbb B,E),
$$

where $\mathbb B$ is a standard planar Brownian bridge and $E$ is independent exponential of mean one. The distance and the required saving grow together. In particular at $r_N=\sqrt N$, either of the following asymptotics is equivalent to an ordinary fluctuation exponent of $7/29$.

* The quantile $b_N$ is $N^{7/44+o(1)}$.
* The conditional median of $|P_N(1/2)|$ is $N^{51/88+o(1)}$.

Neither numerical asymptotic is proved. A stronger sufficient test appears in (9.3). The proof of the limit uses the change of measure in [Bridges](papers/bridges-v1/bridges.pdf) with rotations in the original noise. Theorem B estimates both the probability of early arrival and the Laplace transform uniformly down to the ordinary fluctuation scale. For a related result in the directed landscape and the continuum polymer with one transverse coordinate, see [Ganguly, Hegde and Zhang](https://arxiv.org/abs/2311.12009v2). The exact computations check rotations, the discrete kinetic energy and exponent conversions. The random metric estimates are manuscript arguments.

## Bridges v1

[Paper](papers/bridges-v1/bridges.pdf) · [Source](papers/bridges-v1/bridges.tex) · [Exact finite checks](checks/bridges.py)

Let $D$ be any subsequential directed limit from the smooth Gaussian model of [Pulses](papers/pulses-v1/pulses.pdf). Put $Z_T=D_{0,T}(0,0)$ and let $Y$ minimize on this trip. For the rate $I$ in [Halves](papers/halves-v1/halves.pdf) the manuscript proposes $I\in C^{1,\alpha}_{\mathrm{loc}}(0,\infty)$ for every $\alpha<1/5$. For a fixed $v>0$ put $\lambda=I'(v)$. Under the condition $Z_T\le -vT$, the proposed joint limit as $T\to\infty$ is

$$
 \left(\sqrt{\lambda/T}\,Y_{T\,\cdot},\ \lambda(-Z_T-vT)\right)
 \Longrightarrow (\mathbb B,E),
$$

where $\mathbb B$ is a planar standard Brownian bridge and $E$ an independent exponential variable of mean one. Theorem C gives a version at duration one and a growing threshold. Corollary 7.1 uses only the original metric and an observable quantile. It takes the large-distance limit first and then sends the required saving in fluctuation units to infinity.

The method bounds the weight of competing paths after their last meeting. Shifting the positions on a growing mesh then gives uniform measure on a high-dimensional ball after imposing the cost constraint. The finite computations check covariance, weight identities and radial moments. The estimates for the random fields remain manuscript arguments. In one transverse dimension [Ganguly, Hegde and Zhang](https://arxiv.org/abs/2311.12009v2) prove a Brownian bridge limit for upper-tail paths in the directed landscape and the continuum polymer. The conditioning here is on a low cost in two transverse dimensions. The result does not identify the unconditioned limiting field or its exponent.

## Switches v1

[Paper](papers/switches-v1/switches.pdf) · [Source](papers/switches-v1/switches.tex) · [Finite examples](checks/switches.py)

For the smooth Gaussian metrics of [Prism](papers/prism-v1/prism.pdf), write $a(n)=\sqrt{\mathrm{Var}(T_n)}$. Theorem A proposes that for each $\gamma<1/48$ there is $c_\gamma>0$, independent of the model, with

$$
 \frac{a(N)}{a(n)}\ge c_\gamma \left(\frac{N}{n}\right)^\gamma
$$

for all $N\ge n$ above a model-dependent threshold. Theorem B has a logarithmic loss at $1/48$ in a directed limit normalized at a record. The result uses the starting positive power and compactness at records from earlier manuscripts. It gives a second route to the lower index in [Pulses](papers/pulses-v1/pulses.pdf).

The proof uses two fast crossings to force meetings on both sides of a change to the medium. This lets a short reference trip measure the saving exactly. The argument for counting continuations in [Cuts](papers/cuts-v1/cuts.pdf), building on [fpp-agents](AGENT-PAPERS.md), now applies to the actual law of the limiting field. The finite examples test the exchange identity for several changes on one path. They do not address the probability estimates for a continuous field. The existence and value of a single growth exponent remain open.

## Cuts v1

[Paper](papers/cuts-v1/cuts.pdf) · [Source](papers/cuts-v1/cuts.tex) · [Exact certificate](checks/cuts.py) · [Finite graph checks](checks/cuts_paths.py)

For any useful law of independent identically distributed finite nonnegative weights in three dimensions, with $n=|z|_1$, the proposed bound in Theorem A is

$$
\sup_v\mathbb P(|T_z-v|\le r)\le C(1+r)n^{-1/75}\qquad(r\ge 0).
$$

It gives $1/73$ in place of $1/75$ for a nonzero absolutely continuous component or two distinct atoms. For every $a<3/217$, a fixed positive mass lies outside every interval of radius $n^a$ for all large $n$. Thus the lower power exponent of $\sqrt{\mathrm{Var}(T_z)}$ is at least $3/217$ when variance is finite. No shape assumption enters. See Section 5 for other dimensions.

Section 2 builds on the [uniform paper](https://github.com/nitromannitol/fpp-agents/blob/71af6db7cdebf7cf1c3d4d9e746f5bc8e0b1cddb/agents/camp-program-fpp-ucd/results/uniform.pdf) in the upper critical dimension campaign, including the completion count, the three subintervals and the reduction of the number of changes. Cuts varies the lengths and uses fractional matching. The companion [edge laws manuscript](https://github.com/nitromannitol/fpp-agents/blob/71af6db7cdebf7cf1c3d4d9e746f5bc8e0b1cddb/agents/camp-program-fpp-ucd/results/edge-laws.pdf) gives positivity in all dimensions and the localization argument used here. Section 4 of Cuts counts all positions on the path together, uses independent control bits and groups different increments. The numerical certificate checks the full range of the length inequality by rational intervals. The separate finite examples test recovery of the two parts of the path even when another route wins in the mixture. There is no Lean verification of the quantitative result in Cuts.

Theorem B uses the upper estimates in [Widths](papers/widths-v1/widths.pdf). For useful laws with an exponential moment the boundary is $C^{1,\alpha}$ for every $\alpha<2/93$. The lower exponent improves to $1/57$ at any outward quadratic contact and to $1/48$ under the comparison hypotheses of [Fixed](papers/fixed-v1/fixed.pdf).

## Pulses v1

[Paper](papers/pulses-v1/pulses.pdf) · [Source](papers/pulses-v1/pulses.tex) · [Exact finite checks](checks/pulses.py)

Theorem A concerns the smooth Gaussian model of [Prism](papers/prism-v1/prism.pdf). Normalize the limiting time constant to one and put $a(n)=\sqrt{\mathrm{Var}(T_n)}$. The proposed estimate for all sufficiently large $N\ge n$ is

$$
C^{-1}(N/n)^\epsilon \le a(N)/a(n)\le C(N/n)^{1/3-\epsilon},
\qquad a(n)\asymp\mathbb E T_n-n\asymp\lVert T_n-n\rVert_{\psi_1}.
$$

Theorem B gives tightness on every sequence of scales, with a nondegenerate limiting random field along some subsequence. Theorem C makes the exponents and multiplicative constants uniform over the models. The starting scale can depend on the response and kernel. The paper uses the proposed results of [Braids](papers/braids-v1/braids.pdf), Prism, [Sheets](papers/sheets-v1/sheets.pdf), [Delta](papers/delta-v1/delta.pdf) and [Orbits](papers/orbits-v1/orbits.pdf). There is no independent or formal verification of this argument.

The proof treats the extra condition in Theorem D of Orbits. Section 3 fixes deterministic boundary prices for a typical segment of a much longer geodesic. Section 4 expresses the derivative under a Gaussian change of slope as the actual bend of the path. Sections 7–9 control the cost of the restrictions on earlier paths and sum the marked second moments. A physical interval is kept if it contains even one regular pair of steps. A larger interval stays marked if either half was marked. Section 10 passes the path comparisons to limits across models. The finite checks test the derivative and exact displacement, a conditional information estimate, the shifts and the sign of the joining inequality.

The lower and upper growth indices now both have directed limits exhibiting their exponents at short and long times. Equality of the two collision exponents in (1.4) would give a single growth exponent in the original metric. Getting $7/29$ by this method would require both collision exponents to be $5/6$. Neither that value nor convergence to a unique field is established.

## Boxes v1

[Paper](papers/boxes-v1/boxes.pdf) · [Source](papers/boxes-v1/boxes.tex) · [Finite checks](checks/boxes_geometry.py)

Theorem A concerns useful independent identically distributed edge times on the cubic lattice with an exponential moment and a uniform component on an interval. Let $e$ be the direction from the origin to a point where a plane of outward normal $\omega$ supports the limit shape. Outside a set of **normals** of Hausdorff dimension strictly below two, the proposed estimate is

$$
\mathbb P\big(T_{\lfloor Ne\rceil}\le N\mu(e)-N^c\big)\ge N^{-C}
$$

for every sufficiently large real $N$. The exponents are uniform. The threshold may depend on the normal. This leaves open a particular axis and a power lower bound on the variance under these hypotheses. For almost every normal the one-sided exponential norm of the saving has lower exponent strictly positive and upper exponent at most $1/3$.

Theorem B requires no moment hypothesis. It uses the convex function $F_n$ giving the cost at large deviation rate $100\log n$. For every $|x|=n$, either $F_n(x)\le\mu(x)-n^\lambda$ or there is a planar set of area at least $n^{1+\lambda}$ on which both $F_n(x+z)$ and $F_n(x-z)$ are at most $F_n(x)+1$. With quadratic support from below, Corollary 1.1 locates a fast lattice endpoint within $n^{1/2+\delta}$ of the requested endpoint, with a saving of $n^\delta$ relative to its own time constant.

The proof of Theorem B divides a very long trip into crossings between deterministic boxes. It applies the prediction argument of [Prism](papers/prism-v1/prism.pdf) under conditioning on a cheap crossing, keeping the original Gaussian law for the fresh observations. The covering in Section 3 converts opposite trips into an exceptional set estimate. The fixed endpoint conclusion also uses [Ridges](papers/ridges-v1/ridges.pdf) to control the cost of the remainder and [Halves](papers/halves-v1/halves.pdf) to convert rates into probabilities. The finite checks exercise the planar coordinate bounds and normal tilt identities with exact arithmetic, including nonsmooth support functions.

## Halves v1

[Paper](papers/halves-v1/halves.pdf) · [Source](papers/halves-v1/halves.tex) · [Exact finite checks](checks/halves_division.py)

Theorem A gives an estimate in every lattice dimension $d\ge2$ for independent finite nonnegative weights with the probability of zero below the bond percolation threshold. No moment or shape condition is used. Put $J(x,t)=-\log\mathbb P(T_x\le t)$ and let $\mathcal I(x,t)$ be the limit of $J(kx,kt)/k$. On compact subintervals of the interior range for $t/|x|_1$ above the minimum edge time,

$$
0\le J(x,t)-\mathcal I(x,t)\le C\log(2+|x|_1).
$$

The main step is to divide a path in space with one extra coordinate for its accumulated cost. Disjoint witnesses allow an upper bound by a product of probabilities, and positive association allows the translated pieces to be joined. The finite check uses exact rational arithmetic to divide two paths under 2,880 assignments of edge times and test the rounding error. It includes a path missing the midpoint and assignments with an edge of weight 1,000.

* Theorem B treats monotone finite-range Gaussian convolution densities. It uses a fixed gap on either side of each cut.
* Theorem C treats directed costs. In a self-similar law it gives a leading constant with logarithmic error in the negative logarithm of the fast tail.
* Theorem D uses the proposed results for smooth isotropic three-dimensional models. The fluctuation exponent exists if and only if the logarithmic exponent of $-\log\mathbb P(T_n\le n-\sqrt n)$ exists, with limiting rate normalized to one. The candidate $7/29$ corresponds to $15/44$ in this test. Proposition 5.1 gives a lattice version for the one-sided exponential norm of the saving below the time constant. It leaves comparison with the variance open.

## Orbits v1

[Paper](papers/orbits-v1/orbits.pdf) · [Source](papers/orbits-v1/orbits.tex) · [Finite checks](checks/orbits_shift.py)

This paper concerns the isotropic Gaussian model. It uses the proposed proofs in Prism, Braids, Sheets and Delta.

Theorem A gives one subsequential limit $D$ whose axial mean, square root of the variance and exponential norm have exponent $\kappa$ at both zero and infinity. To find the law, average over changes of units in logarithmic time and select a single law in the support of an extremizing measure. In Section 2 the upper growth index $\kappa$ of the running maximum bounds the original upper fluctuation exponent from above and is strictly below $1/3$.

* Proposition 4.1 compares two endpoints by forcing a saving near one of them. Proposition 4.2 shifts two quadratic penalties on the same pair of profiles. The estimate for the difference between profile values controls concentration of the crossing position.
* Theorem B computes the local oscillation of **every** geodesic and of the cost as one endpoint varies. The respective exponents are $(1+\kappa)/2$ for a path, $2\kappa/(1+\kappa)$ for a spatial cost profile and $\kappa$ for time. The lower bounds use many disjoint regions in the last time layer or many independent time steps.
* Theorem C identifies the collision exponent $(2-4\kappa)/(1+\kappa)$ in this law, without assuming self-similarity. Theorem D gives a condition on growth after a record that would allow the lower growth index to be realized as well. If the two measurements then agreed, the original exponent would exist.

The finite checks use 24,576 pairs of minimization problems with integer costs and verify the necessity of the sign in (4.4). They also illustrate why (7.4) averages a logarithm. They do not address compactness, the probabilistic estimates or uniqueness of the limiting law.

## A geometric test for the exponent

[Delta v1](papers/delta-v1/delta.pdf) · [TeX](papers/delta-v1/delta.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

Consider a directed limit of the isotropic Gaussian model in Sheets. Take two trips with the same endpoints. Keep the same medium up to a transverse plane and sample two independent futures. Let $P_T(\delta;I)$ be the chance of crossing within distance $\delta$ and of the cut lying in $TI$ when the cut is uniform on $[0,T]$. Here $I$ can be any fixed subinterval of positive length, for example the middle third.

* Theorem A assumes a self-similar limit of exponent $\chi$. It gives $P_1(\delta;I)\asymp\delta^{\Delta}$ with $\Delta=(2-4\chi)/(1+\chi)$. Up to constants independent of the interval, the limiting mass of $I$ after this rescaling is the variance gained in predicting the passage time from the layers revealed during $I$.
* Theorem B concerns subsequences chosen by the exponential norm of the cost above the time constant. It gives a pair of inequalities without the self-similarity hypothesis. In (1.10) it would suffice to bound the fine-scale collision exponent below by $5/6$ and the long-trip exponent above by $5/6$ to prove $\chi_-=\chi_+=7/29$. Neither numerical bound is proved.
* Equation (3.10) controls both sides of the fine-scale probability at record durations within a single limit. It loses powers of a logarithm. Sections 4 and 5 remove them under self-similarity.

### How to check the proof

In Lemma 2.3 the product structure belongs to the underlying white noise. The limiting resampling uses conditional laws given all actions outside a ball. In (4.8) only separate independence of old and new inner data from the old exterior is used. The small past and future cylinders are separated from the frozen exterior. In (5.4) the weight is a conditional probability measured just before the test.

An [exact enumeration](checks/delta_prediction.py) checks the prediction increments, replacement bound and cheap-step test in 65,536 finite environments. There are 112,344 conditional replacement comparisons. Replacing the conditional probabilities in the upper bound by those available one layer earlier fails in 4,034 cases. These finite checks provide no evidence for a particular infinite-volume exponent. The proofs rely on companion manuscripts under review. No independent review or Lean verification of the full argument has been performed.

## The midpoint and the scaling limit

[Sheets v1](papers/sheets-v1/sheets.pdf) · [TeX](papers/sheets-v1/sheets.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps) · [KPZ literature notes](KPZ.md)

The 19-page paper applies to the isotropic Gaussian length density and to the lattice in a direction with two-sided quadratic growth as in Fixed. It uses the continuum power lower bound of Prism or the lattice estimates of Fixed. These prerequisites remain under review.

With unit mean cost above the supporting plane, let $H(z)$ be the cost of a trip from a fixed point to a point on the terminal plane and let $H'$ be an independent copy. Then

$$
G(H)=\mathbb E\sup_z\{H(0)-H(z)+H'(0)-H'(-z)\}
$$

is the mean saving over two trips from optimizing the joining point. For a self-similar law of exponent $\chi$ the saving equals $2-2^\chi$. The value corresponding to $7/29$ is between $0.817877692809$ and $0.817877692810$. This is a target. Proving it for FPP remains open.

* Theorem A uses two such profiles, at the selected distance and at half that distance. It bounds both exponents without assuming that they coincide. Lemma 5.1 controls the error of a finite mesh, with unevaluated constants.
* Theorem B gives a criterion for regular variation of the mean excess using only expected costs of integer concatenations of independent sheets.
* Theorem C upgrades agreement of the entire unit sheet law at all records to convergence of the full field at all scales. The law of one sheet includes all starting and ending positions. The proofs leave its uniqueness and any identification with a universal fixed point open.

### How to check the proof

In Section 3 distinguish the two rotations at a visit early in a long trip. Section 4 transfers the lattice compactness estimates to records for the **mean on the axis**. Section 6 uses uncountably many ratios inside one limiting field. Restricting that argument to integer times throughout would leave open a periodic modulation on logarithmic scale.

[An exact finite check](checks/sheets_midpoint.py) confirms the reflection in (5.1) on 625 pairs of asymmetric cost matrices. Omitting reflection gives a different result. It also checks the numerical targets by integer powers. Neither calculation proves a statement about an infinite-volume limit. No independent review or Lean verification of the full argument has been performed.

## A prescribed lattice endpoint

[Fixed v1](papers/fixed-v1/fixed.pdf) · [TeX](papers/fixed-v1/fixed.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

The 25-page paper assumes a useful law on the cubic lattice with an exponential moment and a uniform component on an interval. Fix a direction $e$ and a supporting form $g$ at $e$. Under the **additional shape assumption**

$$
\mu(e+z)-g(e+z)\asymp |z|^2
\qquad (z\perp e,\ |z|\text{ small}),
$$

Theorem A proposes that for some $\sigma>0$ the maximal probability of an interval of length $n^\sigma$ tends to zero for the passage time to the nearest lattice point $x_n$ to $ne$. This gives, for some $\alpha>0$,

$$
n^\alpha\le\sqrt{\mathrm{Var}(T(0,x_n))}\le n^{1/3+o(1)} .
$$

The lower quadratic inequality holds at a minimizing direction of the norm on the Euclidean unit sphere. We do not know the upper quadratic inequality there. [Ridges](papers/ridges-v1/ridges.pdf) addresses differentiability. It leaves this curvature question open.

Theorems B and C compare the square root of the variance, the exponential norm of the error from the time constant and the bias of the mean to within factors $n^\eta$ for every $\eta>0$. They apply more generally under (1.4)–(1.5). For example, the defect can be comparable to $|z_1|^{p_1}+|z_2|^{p_2}$ with $p_i>1$ and $1/p_1+1/p_2\ge 1$. Theorem D relates the upper wandering exponent in coordinate $i$ to the upper passage-time exponent $\chi_+$ by $1-(1-\chi_+)/p_i$. If the fluctuation exponent exists, the corresponding wandering bounds hold for all simple geodesics with probability tending to one. The paper does not prove existence of that exponent.

### How to check the proof

* Section 2 uses Theorem B of [Ridges](papers/ridges-v1/ridges.pdf) for growth and the argument of Sections 5–7 of [Widths](papers/widths-v1/widths.pdf) for the tail parameter. Check how the maximization in (2.3) bounds other displacements.
* Sections 3–5 exclude an off-axis maximum. Look for uniformity of (5.5) on the random pieces, and the use of the same mesh after dividing the longer path in Figure 1.
* Section 6 takes a continuous limit with independent time intervals. Section 7 proves that every trip has unbounded upper support. The key is to delete one step, translating the rest of the trip in both time and space. The expected change in Section 7.3 can then be summed over lengths.
* Sections 8 and 9 localize every nearly optimal crossing. The exterior of the bounded region must be included in the positive association argument. Check that the constants in Lemma 9.2 are independent of the smaller records used after (9.8). The argument also covers finite sets of destinations with deterministic prices.
* Sections 10 and 11 use translated cylinders. In Section 10 the two rows are independent, with positive association within a row. In Section 11 compare translated trips using both end pieces, so that the linear costs cancel.

### Status

The authoring agent reviewed the proofs and compared two builds byte for byte. An [exact check](checks/fixed_insertion.py) enumerates 4,672 configurations of a directed model on a cycle of three sites. It checks the insertion comparison, the sum of the mean differences and the variance inequality. Omitting the spatial translation causes 1,744 failed comparisons. This tests the finite argument on that example. There has been no independent review or Lean verification of the full proof.

## Regularity of the limit shape

[Ridges v1](papers/ridges-v1/ridges.pdf) · [TeX](papers/ridges-v1/ridges.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

This six-page argument combines [Widths](papers/widths-v1/widths.pdf) and [Prism](papers/prism-v1/prism.pdf). On the cubic lattice assume a useful law with an exponential moment that dominates a positive constant times Lebesgue measure on an interval. Theorem A proposes that for all unit vectors $e,e'$ and all supporting forms $\ell,\ell'$ there,

$$
|\ell-\ell'|\le C |e-e'|^\alpha
$$

for some $\alpha>0$. This gives a unique supporting plane in every direction and Hölder continuity of the gradient. It allows line segments on the boundary. The argument does not give a lower curvature bound.

### How to check the proof

* Section 2 applies Widths, Theorem C, to the average of two nearly supporting forms at a common direction. Check that the bound on the strip width is uniform even when the transverse component of their difference is small.
* Section 3 uses both pieces of a geodesic to place its crossing in an oblique projection of a symmetric section. The depth is measured perpendicular to the average supporting plane. One transverse coordinate can range over a length of order $N$.
* Section 3.3 uses the variance at a single endpoint to bound the sum of squared conditional crossing probabilities. Section 3.4 checks which steps in Prism allow the changed orientation and endpoint. Theorem B gives a more general alternative between the section area and a bound on the deviations from the time constant.

### Status

The authoring agent compared two builds byte for byte and reviewed the proof and rendered pages. An [integer test](checks/ridges_sections.py) checks the projection for a polyhedral norm at a ridge and a vertex. In one slab at the vertex with $N=10000$ and defect tolerance one, the prefix allows 15,003 sites. Imposing the suffix condition too leaves three. This checks the geometry of the example. There has been no independent review or Lean verification of the full proof.

## A positive lower exponent

[Prism v1](papers/prism-v1/prism.pdf) · [TeX](papers/prism-v1/prism.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

This 27-page paper proposes a power lower bound in two settings.

* On the cubic lattice with independent identically distributed edge times, assume a useful law dominating a positive constant times Lebesgue measure on an interval and a finite second moment for the minimum of six weights. This includes exponential weights. Theorem A gives

$$
\max_{N/10\le |v|\le N}\sqrt{\mathrm{Var}(T(0,v))}\ge N^c
$$

for every sufficiently large $N$ and some $c>0$. The endpoint can vary with $N$. Theorem B restricts the directions and treats the early side of the distribution under a weaker moment assumption. For an exponential moment, one can take a region within $N^{2/3+o(1)}$ of a ray. On this region [Widths](papers/widths-v1/widths.pdf) gives the upper bound $N^{1/3+o(1)}$.

* In a continuum model the density is a smooth bounded function of white noise convolved with a nonnegative smooth radial kernel of compact support. The density is uniformly positive and the response has bounded first two derivatives with its first derivative everywhere positive or everywhere negative. Theorem C together with [Braids](papers/braids-v1/braids.pdf) gives, for some $c,\varepsilon>0$, all sufficiently large $n$ and every unit vector $e$,

$$
n^c\le\sqrt{\mathrm{Var}(T(0,ne))}\le Cn^{1/3-\varepsilon}.
$$

The exponents in these bounds are qualitative. Their proofs do not give convergence of a fluctuation exponent or a value near $0.24$.

### How to check the proof

* Section 2 uses the geometry and crossing estimates of [Planes](papers/planes-v1/planes.pdf) and [Forecasts](papers/forecasts-v1/forecasts.pdf). Check both the number of likely records and their conditional probabilities in Lemma 2.1.
* Sections 3 and 4 compare the prediction at two planes. The derivative in Lemma 4.1 is that of the cost of the chosen path with the path held fixed. The displacement can depend on the partial observations.
* Section 5 reduces the contradiction to three estimates. The two shorter strips have to be evaluated at the same plane to combine their second moments. Convexity of the correction in (5.5) gives a one-sided inequality.
* Sections 6–8 bound the error from changing planes. Check the entropy sum for the rectangles in Figure 2 and the martingale estimate (8.3) with the strip fixed as the observation varies.
* Section 9 estimates the part of each increment left after subtracting a linear function of fresh Gaussians. The square sum over the whole array in (9.10) is crucial. Section 10 uses the independence of the auxiliary Brownian bridges from the record to compare the cosine under two laws. In (10.11) the density of the observed Gaussian coordinates enters the second integration by parts.

### Status

This is an AI-written research manuscript under review. The authoring agent checked the proof and rendered pages and compared two builds byte for byte. [A quadrature test](checks/prism_normal.py) checks (10.8), the identity using (10.11) and the exponential normalization (5.2) with two Gaussian coordinates and a record depending on the terminal input. With 24 quadrature points per axis all three errors are below $3\cdot 10^{-16}$. Reversing the sign and omitting the density derivative cause errors of about $0.0093$ and $0.0017$ respectively. This tests those identities in a finite example. There has been no independent review or Lean verification of the full proof.

## A subpower lower bound for both settings

[Observations v1](papers/layers-v1/layers.pdf) · [TeX](papers/layers-v1/layers.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

This nine-page companion proposes the lower bound

$$
\exp\left(c\sqrt{\frac{\log n}{\log\log n}}\right).
$$

It applies to the variance at every sufficiently large distance in the two continuum models of Forecasts and to the maximum variance in the lattice annuli of Planes. It also improves the one-sided estimate and preserves the restriction on directions in Planes. The bound is still smaller than every fixed positive power of $n$.

### How to check the proof

* Section 2 identifies the inputs from Forecasts and Planes. The new estimate uses their local changes and the information in one crossing.
* In Lemma 3.1 the prediction is computed at a fixed record before evaluation at the chosen geodesic. This order matters when taking each conditional expectation.
* Check the observations in Figure 1. At stage $h$, group the indices $k$ modulo $h+1$ to make the data nested. The number of groups increases with $h$, but the effect of a change decreases geometrically.
* In Section 4 the two changes being added are measured at a common observation point under the same reference law. The proof explains the remaining losses after (4.3).

### Status

This is an AI-written research manuscript under review. The authoring agent checked the proof and rendered pages. [A finite test](checks/layers_nesting.py) checks 26,923 steps in 2,120 nested sequences on a grid of observation lengths and probabilities. Omitting the residue classes causes 180 failed inclusions in a separate test. These are checks on the order of the observations. There is no independent review or Lean verification of the full argument.

## A lower bound faster than every power of the logarithm

[Forecasts v1](papers/forecasts-v1/forecasts.pdf) · [TeX](papers/forecasts-v1/forecasts.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

Theorem A proposes that for all large $n$ in three dimensions,

$$
\mathrm{Var}(T(0,ne_1)) \ge \exp\left(c\,\frac{(\log n)^{1/3}}{(\log\log n)^{2/3}}\right).
$$

This applies to two continuum models. The first takes one positive density on Poisson balls and another outside them. The second uses a uniformly positive bounded strictly monotone function of white noise smoothed by a nonnegative smooth radial kernel of compact support. These are also examples in Braids. This estimate alone leaves the lower endpoint of the interval for a power exponent at zero. The $1/3$ here is a power of $\log n$ inside an exponential.

### How to check the proof

* Section 3 controls the joint information in the position and the arrival time at a plane. The proof splices two samples given the same rounded position.
* Section 4 hides some local choices. Check that the observations are nested when their length increases and the parameter $p$ decreases.
* Section 5 compares changes at different planes. The exponential of the negative prediction, with its scale factor, is a martingale under the reference law. The actual law allows the path comparison. The proof has to pass between them.
* Section 6 refreshes only the interval $[i-1.65r,i-1.45r]$, strictly beyond the earlier prediction. Equations (6.2)–(6.4) control the loss from clipping the exponential.
* Section 7 counts the changes over lengths and probabilities. Keeping the separate sums in this step accounts for the gap to a positive power.

### Status

This is an AI-written research manuscript under review. The authoring agent checked the proof and rendered pages. [A finite calculation](checks/forecasts_channel.py) checks the conditional expectation and path comparison with exact rational arithmetic in a directed example. At each of three mask parameters it visits 729 states and 73 conditional cases. The reference mean ratio is one. Using the actual selection law changes that value. Refreshing a bit inside the retained prefix changes the earlier prediction in 189 states. These checks cover only the finite example. There is no independent review or Lean verification of the full argument.

## A strict upper exponent for isotropic continuum passage

[Braids v1](papers/braids-v1/braids.pdf) · [TeX](papers/braids-v1/braids.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

Theorem A proposes that some $\varepsilon>0$ satisfies

$$
\lVert T(0,ne_1)-\mu n\rVert_{\psi_1}\le C n^{1/3-\varepsilon}
$$

in dimensions $d\ge3$ for a uniformly positive, bounded scalar length density. The model uses a monotone local rule on a homogeneous Poisson process that commutes with translations and rotations. For example, take one positive speed in a union of equal balls and another outside. The paper also treats monotone functions of white noise smoothed with a nonnegative radial kernel of compact support. The norm controls both the standard deviation and the error in the mean.

The gain is qualitative. The argument gives no value near $0.241$ and no matching lower bound. It uses small rotations to obtain shear invariance in a limiting metric. That step requires additional work for the cubic lattice. The dimension enters again in Figure 3. With two transverse coordinates the two incoming trajectories can exchange their order while remaining disjoint.

### How to check the proof

* Sections 2–4 derive the field estimates at scales where the proposed bound would fail. In Lemma 3.2 check how an ordered coupling leaves exterior path costs fixed. Lemma 3.3 retains a relation between two disjoint paths in the comparison to independent metrics.
* Proposition 5.1 gives a quantitative estimate for two disjoint paths following each other up to an affine offset. The powers in the estimate allow a net over offsets. Lemma 5.3 uses the result to control nearly optimal paths with arbitrary endpoint prices.
* Equation (6.7) decomposes a covariance derivative into signed terms. The relative delay is recentered at the difference of the two minima. In (6.8), check which profiles determine the sign, the restricted minima and their cap.
* Section 8 counts possible locations by arranging a first meeting of two paths in a prescribed interval. Equation (8.8) uses the conditional expectation of a **joint** event to count exceptional scales at sites selected by the paths.
* Sections 9–11 control the cost of each assigned crossing, then use an actual meeting to get exact profile agreement. A symmetric test chooses the first successful swap. A separate conditional resampling estimates the weight where every swap fails.
* The power saved in (11.7) must be independent of the small loss at the fine scales in (8.4). Only then can (12.1) give the strict improvement.

The arguments draw on the project papers [Growth v5](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261214T084948Z/growth.pdf), [Shears v2](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T021053Z/shears.pdf) and [Planar v6](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261214T084953Z/planar.pdf), the December 13 working notes on isotropic metrics and switching cited in the text, and the published and preprint sources there. The paper gives the arguments it needs from the working notes.

### Status

This is an AI-written research manuscript under review. The authoring agent checked the arguments and rendered pages. [An exact finite check](checks/braids_exchange.py) enumerates 5,832 weighted states of three paired bands. It verifies the first-success involution and the renewal count in that example. The signed sum on success is zero. Removing symmetry produces 128 failures of the involution, and removing the bound protecting earlier decisions changes them in 336 tests. This is a check on the probability calculation only. The analytic arguments have no independent referee report or Lean verification. No priority claim is intended.

## A lower bound in a shrinking cone on the cubic lattice

[Planes v1](papers/planes-v1/planes.pdf) · [TeX](papers/planes-v1/planes.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

For useful i.i.d. nonnegative edge weights on $\mathbb Z^3$, with a finite second moment for the minimum of six weights, Theorem A proposes that for all large $N$,

$$
\max_{N/10\le |v|\le N}\mathrm{Var}(T(0,v))
\ge \exp\left(c\,\frac{(\log N)^{1/3}}{(\log\log N)^{2/3}}\right).
$$

Theorem B localizes the maximum near any direction with the quadratic support in (1.2). There is at least one such direction. The theorem also gives a one-sided moment bound when the minimum of six weights is integrable. With an exponential moment for the edge law, Theorem C of Widths reduces the tube radius to $N^{2/3+o(1)}$ and bounds the square root of the variance by $N^{1/3+o(1)}$ throughout the specified set. The endpoint for the lower bound may vary. A positive lower power of $N$ and the corresponding conclusion on a prescribed ray remain open.

### How to check the proof

* Section 2 caps weights and uses paths on cube boundaries. For the expected cost on the exceptional event, check independence after excluding the edges of a local detour.
* Section 3 chooses a direction from finite-distance means and estimates the fraction of crossings with substantial backtracking.
* Section 4 uses two orders of observing the medium. In the splice the connecting edges are fresh, which matters for laws with infinite mean.
* In Sections 5 and 6 check that the suffix bound survives extending a path and erasing loops. Distinguish the conditional law used to compute a prediction from the actual law of the weights at a selected crossing.
* In Section 7 only the interior of a strip is refreshed. Section 8 uses the information bound separately at each offset on the list of scales.

### Status

This is an AI-written research manuscript under review. The authoring agent checked the proof and rendered pages. [A finite path test](checks/planes_prefix.py) checks 8,647 admissible joins on a small undirected grid, including 2,028 loop erasures. Removing the length inequality for the joining segment yields 112 failures. The test only checks the path restriction in the example. There is no independent review or Lean verification of the full argument.

## An upper bound from one transverse width

[Widths v1](papers/widths-v1/widths.pdf) · [TeX](papers/widths-v1/widths.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

For independent identically distributed nearest-neighbor weights with a useful law and a finite exponential moment, choose any direction $e$ minimizing the time constant $\mu$ on the Euclidean unit sphere. For $x$ a nearest lattice site to $ne$, Theorem A gives

$$
\sqrt{\mathrm{Var}(T_x)}+\mathbb E T_x-\mu(x)\le n^{1/3+o(1)}.
$$

The result applies more generally under (1.1), a quadratic lower bound on the defect from a supporting plane in **one** transverse coordinate. The proof works in every dimension $d\ge 2$. The minimizing direction need not be a coordinate axis. This is an upper bound and does not identify an exponent.

Theorem B treats symmetric sections at a single scale. Write $\sigma$ for any supporting linear form at $e$. In the plane $\ker \sigma$ take all displacements $v$ for which $\mu(e+v)+\mu(e-v)-2\mu(e)\le2t$. If its inner and outer radii are $w_1$ and $w_2$, then in dimension three

$$
w_1^4w_2\ge c_\varepsilon t^{4+\varepsilon}.
$$

In particular no point has a three-dimensional normal cone. When $w_2=O(\sqrt{t})$ at all small heights, the defect from the supporting plane is at most $C_\varepsilon |v|^{8/7-\varepsilon}$. The restriction by itself allows ridges and flat sides.

### How to check the proof

* Section 2 derives the geometry from Theorem C. Two nearly supporting forms give (2.4). A tube then contains enough heavy edges for the covariance lower bound (2.6).
* Lemma 4.2 integrates visits of one selected minimizing path over a delay. Check that lowering the chosen weights preserves that path, leaves the earlier visit visible and rules out any visit past the block. The lemma allows ties within each family.
* Equations (5.4) and (5.7) compare the cost of a lattice translation with the square of the putative fluctuation size. The grouping in Lemma 5.2 controls transverse motion even when the shape is asymmetric.
* Section 7 excludes failure at a diverging tail parameter before Section 9 uses compactness. In Proposition 9.1 the initial and final prices are split with opposite signs in the two applications of Proposition 4.3.
* Section 10 divides a longer path by the Borsuk–Ulam argument in [Tran and Yu, Lemma 2.1](https://arxiv.org/abs/2112.06896). The order of choosing the number of divisions, the gap lengths and the relocation error matters.
* The translation and endpoint price method draws on [Planar v6](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261214T084953Z/planar.pdf), Sections 3–8. The argument for a single chosen path and the use of curve division in higher dimensions build on the December 13 working notes cited in the paper. All needed arguments are given here.

### Status

This is an AI-written research note under review. The authoring agent checked the argument, the cited inputs and the rendered pages. [Exact finite tests](checks/widths_translation.py) enumerate 5,120 input cases on a triangular prism and a seven-cycle. They check product measure after copying, the pathwise charge for lost copies, and the inequality in Proposition 4.3. They include zero weights, ties and actual increases in path cost. They do not address convergence or prove the theorem. There is no independent referee report, Lean verification or claim of priority.


## A lower bound over a ball

[Shells v1](papers/shells-v1/shells.pdf) · [TeX](papers/shells-v1/shells.tex) · [Hashes and receipts](README.md#pdfs-sources-and-timestamps)

Let $T_v$ be the time from the origin to $v$ and $h(v)=\mathbb E T_v$. For independent identically distributed nonnegative edge weights of a useful law, with the minimum of six weights in $L^2$, Theorem A gives

$$
\max_{|v|\le N}\mathrm{Var}(T_v) \ge c(\log N)^{2/3}.
$$

The maximum allows the vertex and its direction to vary. The argument leaves open a positive power of $N$ and the divergence of the variance along a prescribed axis.

Theorem B uses only a finite first moment of the minimum of six weights. It compares the length of an interval containing three quarters of the law at one particular endpoint with the largest lower deviation in $L^p$ over the ball. That endpoint minimizes $h(x)/|x|$ and has $N/2\le |x|\le N$. It need not maximize the variance. Theorem C restricts the directions to a narrowing region around a ray with a quadratic supporting inequality, under a second moment condition on the minimum of three weights.

### How to check the proof

* Equation (1.3) uses minimization at finite distance. Section 4 chooses the shells by distance from the target so that the comparison stays inside the ball. In Lemma 4.1 the first arrival at a cube uses no edges internal to the cube.
* Lemma 2.1 reads an edge when its first endpoint is finalized. At that time the decision to retain the edge is already determined. Orthogonality is used separately in the two orders. The two explorations can be dependent.
* Section 3 compares the two observed distances on a heavy edge of a minimizing path. The lower tail estimate counts candidate edges in expectation. It does not impose a deterministic tube on every geodesic.
* [Jacquet, Theorem 1.5 and Lemma A.2](https://arxiv.org/abs/2310.04091v1) supply the heavy edges and a path length bound. The extra directional result uses [Damron and Kubota, Proposition 1.1 and Theorem 2.1](https://arxiv.org/abs/1406.3105v3). No planar exponent or regularity theorem is used.

### Status

This is an AI-written research note under review. The authoring agent checked the argument, cited inputs and rendered pages. As a separate check, [exact enumeration](checks/shells_exploration.py) on two finite graphs with independent weights zero or two tested the covariance identity (2.6) and orthogonality within each exploration. Finite examples do not check the asymptotic argument. The note has no Lean verification, independent referee report or claim of priority.

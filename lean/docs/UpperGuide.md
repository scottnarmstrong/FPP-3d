# Proof of a strict upper power

This guide follows the proof of [FPP3.continuum_fluctuation_upper](../FPP3/Braids/ContinuumUpper.lean). The limiting field appearing here is a consequence of a hypothetical failure of the upper bound. The contradiction excludes that field. The argument does not assert convergence of the rescaled passage times at the true fluctuation scale.

## A critical sequence and a limit on rational times

The proof begins with [critical records](CriticalRecords.md). If every upper power below $1/3$ fails, the normalized Gaussian metric has first crossings for a sequence of exponents tending to $1/3$. The spatial scale divided by the record distance tends to zero.

At the first crossing the [connection bound](CriticalTree.md) controls every endpoint in a box by one random variable. Its exponential tail estimate is uniform as the trial exponent approaches $1/3$.

The [two-box estimate](CanonicalBoxes.md) controls both endpoints uniformly, including boxes that extend farther along the line of centers than across it.

The [row estimate](CriticalRow.md) uses the independent slabs of Armstrong and Bou-Rabee to obtain an exponential bound for a longer chord from these box estimates.

At distances comparable to the record length, [point-to-point errors](PointMoments.md) in units of the record scale have bounded exponential moments for every fixed positive parameter.

The [rectangular supremum](OriginalMoments.md) has all fixed exponential moments in the same units. This controls the random error over every pair of points in two prescribed boxes.

The [quadratic penalty](TubeCurvature.md) bounds the cost of a path through a point away from the straight line between two extended endpoints.

The [confinement bound](TubeRadius.md) controls every intermediate point of every route within one unit of optimality, simultaneously across two endpoint boxes.

On the [critical record sequence](CanonicalConfinement.md), the probability of a transverse excursion of at least $H W_n$ is bounded above by $2\exp(-H^2/C)$ uniformly over the two endpoint boxes at all comparable distances.

The [directed coordinates](CriticalEuclidean.md) express the Euclidean excess as the kinetic cost up to an explicit vanishing error.

The [composition lemma](RecordCompose.md) splits a trip at a prescribed intermediate plane with an attained minimum at every finite record. It also gives continuity of the field and measurable evaluations.

The [confinement bound](RecordConfinement.md) puts every minimizing crossing for a fixed pair of times and bounded endpoints in a common ball with a Gaussian tail.

The [short-step estimate](RecordCells.md) bounds the kinetic correction on balls of radius $s^{2/3}$ at exponential scale $Cs^{1/3}$ along the hypothetical critical sequence.

The [mesh estimate](ShortFailure.md) makes the short-step error small in probability on a fixed spatial window as the duration goes to zero.

The [comparison for moving endpoints](MovingComparison.md) uses two common time planes to bound the change in cost when both endpoints move.

The [equicontinuity estimate](EndpointModulus.md) holds simultaneously over the spatial window for each deterministic pair of nearby time intervals.

The [compactness argument](SpatialAscoli.md) treats each pair of times as a random continuous function of both spatial endpoints.

The [tightness theorem](SliceTightness.md) gives a common compact set of spatial functions capturing arbitrarily high probability uniformly over records and deterministic times with duration in a compact subset of $(0,\infty)$.

The [joint limit](RationalLimit.md) extracts one subsequence for all rational time pairs at once. This step assumes the critical sequence used in the proof by contradiction.

The [composition theorem for the limit](RationalCompose.md) gives an attained minimum simultaneously for every rational triple of times and all spatial endpoint pairs.

The [cell moment bound](LimitCell.md) transfers the exponential estimate for the spatial maximum to the limit at every rational duration up to one.

A [uniform integrability argument](ExpectationTransfer.md) preserves the [two normalizations](RationalNormalization.md) on this same subsequence. In particular the unit axial cost cannot be zero almost surely.

The rational-time field has a [stationary law](LimitStationarity.md) under all rational time and all spatial translations. The [small rotations](RecordTilt.md) give exact formulas for the change of coordinates and the limiting kinetic cost.

The [comparison under rotation](TiltComparison.md) identifies the change in each random cost after removing the kinetic term, up to convergence in probability.

The [law of the corrected field](ShearInvariance.md) is invariant under every affine spatial shift at rational times. The proof transfers the [symmetry of the limit](LimitingSymmetry.md) from finite vectors of observations.

A [criterion for independence](ApproximateIndependence.md) reduces independence of restrictions of the limiting field to independent approximations for finite sets of observations.

The [noise slabs](ScaledSlabs.md) are independent even for adjacent time intervals. The record scale dominates the error in using the corresponding slab passage time for any fixed observation.

Every fixed cost has a [measurable approximation](SlabCoordinates.md) using only its own noise slab. Its error tends to zero in probability.

The [joint limit theorem](IndependentSkeleton.md) now constructs a single field with all these properties and independence of the restrictions to any finite family of real time windows with disjoint interiors. The time pairs kept in each window are rational.

## Pressure and spatial covariance

The [finite-chain inequality](RowPressure.md) controls a sum over possible transverse increments. The [choice of chain length](ChainAllowance.md) makes the mean error per step tend to zero in the record units.

A [minimizing chain](ChainWitness.md) supplies a candidate path whose product of grid weights dominates the exponential reward, including when a minimizing point lies on a cell boundary.

The [finite-record pressure inequality](CriticalPressure.md) applies to any summable upper bound for the expected free cell weights. Using the independent slab versions keeps the full exponent on each summand.

The [continuous free-endpoint weights](JumpReward.md) on scaled cubes correspond to the [physical grid pairs](GridPlacement.md) after a common translation at the two ends.

The [expected record weights](RecordWeights.md) now give concrete summands up to a cutoff on the angle between the two cells.

The [uniform moment estimate](JumpBoxMoments.md) on the underlying physical cubes and the Euclidean chord penalty give a [Gaussian upper bound](GaussianJumpTail.md) in the label, valid at all sufficiently late records.

The Gaussian estimate gives [summability](RecordSummability.md) at each late record. At each fixed label the [expectation converges](JumpMeanConvergence.md) to that of the corresponding jump in the limiting metric.

The [limiting pressure inequality](LimitPressure.md) holds simultaneously with independence and composition for the rational-time metric. It has constant one for every positive Laplace parameter and every positive cell size.

The pressure argument and the unit normalization give [strictly positive variance](UnitVariance.md) of the cost over the unit time interval in this limit.

A [flat endpoint condition](FlatRandom.md) also has positive variance whenever its infimum has a square-integrable representative.

Finiteness of the same sum confines [all terminal sublevel sets](CoerciveField.md) from bounded initial sets, simultaneously over rational steps and real cost thresholds.

The [free-endpoint price](FlatAttainment.md) is measurable. On the coercivity event the minimum is attained and the price is continuous in the starting point.

The random pressure series now bounds the negative exponential moment. The [actual minimum](FlatPositive.md) has finite second moment and strictly positive variance at each starting point.

The [spatial covariance](FlatCovariance.md) is continuous and positive at the origin.

At finite records the [regional approximation](RegionalProxy.md) agrees with passage time wherever near-minimizers have room to spare. The [translated tube estimate](ShiftedTube.md) controls this error for a [countable observation of the metric](TubeObservation.md). For [centers moving apart](IndependentTubes.md) the approximations are independent and the errors tend to zero in probability.

A [diagonal choice of records](ShiftedSamples.md) and the tube construction give [independent copies](SeparatedSubsequence.md) along a subsequence of any finite family of translations whose pairwise distances tend to infinity.

[Spatial mixing](SpatialMixing.md) and [convergence of product moments](PairLimit.md) give [decay of the covariance](FlatDecay.md). Consequently [continuum_critical_covariance](../FPP3/Braids/ContinuumMixing.lean) starts with failure of every upper power below $1/3$ in the original model and concludes a [strict covariance drop](CriticalCovariance.md) at two finite separations in every direction.

## Paths, disjoint occurrence and renewal

The [path constraints](BudgetPath.md) extend from any finite mesh to [all rational times](RationalPaths.md). They give [geodesics at rational times](RationalGeodesics.md) simultaneously for every endpoint pair, including a free terminal point.

The [partition sums](ActionMinimum.md) characterize point costs. A [cumulative cost bound](BudgetEquivalence.md) is equivalent to bounding every finite sum. Restricting trajectories to a compact window gives [closed, measurable action events](ActionEvents.md).

For [compact sets of paths](ActionExhaustion.md), the action test reduces to the [sum over consecutive steps](MeshAction.md) of increasingly fine [rational meshes](FactorialMesh.md). This includes equality at the threshold.

For [short steps](ShortTubes.md), the [noise near a prescribed region](SpatialRegion.md) suffices up to an explicit [error estimate](RegionalStepBound.md). It holds for [all admissible paths on a mesh](RegionalGrid.md) and gives a [measurable regional approximation to their minimum](RegionalCost.md).

The [covariance estimate](TestCovariance.md) transfers [local tests](LocalTests.md) to [independent information](LocalIndependence.md) via [continuous thresholds](LocalThreshold.md). The [action events](SpatialEvents.md) yield [spatial independence](SpatialIndependence.md) for compact rational path families in separated regions.

For [paired events](PairedEvents.md) a [coordinate splitting argument](PairSplit.md) gives [disjoint occurrence and association](PairedBound.md). [Compact separation](CompactSeparation.md) approximates [ordered observations](OrderedObservation.md) by [cylinders](CylinderConvergence.md). [Simultaneous approximation](PairedApproximation.md) and [positive expansions](PositiveExpansion.md) then give the [countable comparison](PositivePair.md).

A [smooth approximation on disjoint patches](PatchApproximation.md) transfers the [paired comparison and positive association to white noise](WhitePair.md) for lower events described by countably many nonnegative smooth tests.

The [regional prices](RegionalPair.md) compare passage times under
ordered local observations. A [uniform mesh estimate](RecordMeshPair.md)
transfers the two-path comparison to the critical field.
[ContinuumPairs](ContinuumPairs.md) proves
`FPP3.continuum_pair_limit` with countable families of separated pairs,
distinct time intervals and continuous trajectory-dependent budgets.

The [association proof](ContinuumAssociation.md) transfers the correlation
inequality to every Borel decreasing event of the rational field. The
[ordered coupling](OrderedCoupling.md) is constructed from finite Hall
matchings and tightness, including the case of conditioning on a decreasing
event.

A [local conditioning kernel](LocalLowering.md) now lowers the field
while preserving both the time exterior and separated spatial actions.
The conditional density bound uses the probability of the original event.

[Dyadic interpolation](DyadicInterpolation.md) bounds corrections on
all dyadic subintervals from consecutive steps. The argument controls the
excursions of the minimizing paths and pays one logarithmic factor in the
space and time scales.

The [interpolation argument](ContinuumInterpolation.md) now includes all
rational endpoint times. [Path confinement and compactness](PathCompactness.md)
give measurable crossings whose costs can be lowered locally. The [restoration
argument](Restoration.md) controls how much any passage time can change
and preserves the action of every path that stays outside the changed region.

The [comparison for two disjoint fast paths](FastClone.md) bounds their
joint probability by the square of a single crossing probability. The [rigidity
argument](ZeroRigidity.md) gives positive variance and a positive chance of
negative cost at every positive rational duration in the proposed critical limit.
[Rescaling](OriginGauge.md) preserves the pressure and composition estimates
at near records.

## New units and stability under endpoint prices

[Uniform cell moments](ScaledMoments.md) control the rescaled costs over both endpoint balls at every positive exponential order. The estimates hold for arbitrarily short rational intervals.

[Variance and changes of scale](GaugeBounds.md) gives the two-sided comparison for the fluctuation scale of the limiting rational fields. The lower estimate uses a uniform chance of negative cost at near records. The upper estimate uses resampling in disjoint time intervals.

[Fast paths and level selection](RecordLevels.md) gives a polynomial bound on the negative logarithm of the probability of a fast confined crossing. It also simplifies the choice of the level used in the meeting argument.

[Meeting of fast paths](FastMeeting.md) shows that, at a suitable level, two unusually fast paths must meet outside an event of small relative probability. The rational paths of finite action have unique continuous extensions.

[Records and lists of cubes](RecordsAndLists.md) chooses near records in both ranges of scales along one sequence. The path estimates control every admissible list of visited cubes.

The [slab exchange argument](RemoteExchange.md) protects the local cost under adaptive choices and proves a gain proportional to the number of short blocks in the distant region.

The [finite exchange lemma](UniformExchange.md) gives a common subdivision for the short steps and a gain uniform over every list of nodes in the ball. A direct kinetic estimate controls exits.

The [common exchange comparison](CommonExchange.md) uses one exchange pattern in all blocks for a pair of close paths. The bound involves the costs of discounted detours and a quantitative modulus of continuity.

The [affine coincidence estimate](ClosePairs.md) applies on each fixed rational interval to independent paths and to disjoint paths in one field. It also holds simultaneously on any fixed finite list of intervals.

The [path perturbation argument](PathPerturbation.md) gives uniform agreement at finitely many times, after subtracting the endpoint chords. It allows arbitrary continuous prices on the endpoints and requires a fixed margin inside the constraint ball.

[Stability with random endpoint prices](RecordStability.md) proves that two nearly optimal tracks stay close and meet on each long subinterval. The estimate holds after conditioning on exterior observations for the rational time model.

[The optimizer with a smooth starting price](FreeOptimizer.md) gives a measurable minimizing path, uniqueness on the interval and a quantitative bound on the diameter of all nearly minimizing paths.

## A positive signed response

[Covariance derivatives and the signed obstruction](SignedDerivative.md) shows that failure of every upper power strictly below one third would yield a limiting field with a nonzero signed sum on a sequence of meshes. The next step is to bound that sum by cancellation.

The [lag integral](SignedLag.md) represents that sum by comparing two unrestricted optimizers at a variable time lag. Capping the optimal cost proves conditional centering of its slope.

The [boundary profiles](BoundaryProfiles.md) define the cost of entering at a prescribed position. Lean checks disjointness of strictly preferred prefixes, measurability and attainment on the restricted entrance sets, and absence of ties for almost every lag.

The [restricted slopes](RestrictedTangents.md) agree almost surely
across all minimizers and are centered given the restricted minimum and
the invariant observations. Lean checks the signed cancellation for
conditionally independent interiors, and couples them to a single field
on fixed separated regions.

The [localization argument](GateLocalization.md) allows the exterior
to determine the separated regions. It transfers all restricted
minimizers and proves two cancellation estimates subject to explicit
hypotheses on the probabilities of large excursions.

The [motion and profile estimates](ProfileMotion.md) control the endpoints of minimizing paths at each mesh size. They give a bound for the restricted signed mean at every noninitial hat, uniformly outside a null set of lags for each test. The next step compares with the unrestricted response.

The [signed derivative decomposition](SignedSites.md) locates the remaining response at sites with two disjoint near-minimizing prefixes. Under the limit-law hypotheses a positive signed sum persists on every sufficiently fine mesh.

## How many sites need a match

[Matching through an earlier window](CutTransfer.md) proves the deterministic transfer and exchange identities. Exchanging the profiles reverses the signed contribution and preserves its absolute mass when both window hypotheses hold.

The [shell frequency estimate](ShellFrequency.md) proves the first lemma of §7 for renewal kernels satisfying the stated locality condition.

The [local correction estimate](LocalCorrection.md) sums the bounds on the shells and controls all chords on each certified scale, in the original field and with high conditional probability after renewal.

The [path displacement bounds](PathDisplacement.md) in Section 7 control the position and action of near minimizers on short intervals. The proof bounds a single supremum, including when a time boundary prevents a longer comparison.

The [boundary price estimates](SiteProfiles.md) control oscillation and continuity at a regular scale in both time directions. A comparison at a common cut gives the power $4/5$ for oscillation on large spatial windows under the local slope condition.

The [meeting count](MarkCount.md) identifies a Borel test for disjoint near optimizers. Lean bounds how many centers can pass the test and sums the resulting probabilities on the fine mesh. The sum estimate assumes a cover of the active sites.

The [count of nested failures](ChainCharge.md) now gives a factor $h^{1/(2P)}$ before paying for the fine mesh, for separation $P$. It assumes the conditional meeting and stability estimates.

The [conditional law of a cylinder](ExteriorRenewal.md) preserves every exterior path cost and time slice. Its law on a time interval depends only on the current field in that interval. This verifies the locality assumption used in the frequency estimate for the actual mesh centers.

The [conditional crossing estimate](ResampledLowering.md) gives a uniform positive probability for targets forced by a cheap confined crossing at a certified radius. The path argument showing that this forces a meeting is a separate step.

The [path comparison](MarkTransfer.md) transfers an entire path in either direction between the original and modified fields. It preserves the portions outside the time interval and gives a common bound for both the added cost and the displacement of the replacement.

The [meeting argument](ForcedMarks.md) forces the two competing
families to meet after a successful change. The resulting counting
estimate gives the total unsigned mass in Section 8 of Braids.

The [diameter and stability estimates](UnstableChain.md) gain
$h^{1/25}$ on the mass with excessive path diameter. The two conditional
tests turn a shortage of stable radii into a chain of joint marks.

The [site estimates](SiteScales.md) put both stability tests on
more than 99% of the chosen radii outside a set of small mass. The power
gain is fixed before the choice of the fine scale parameter.

## Matching and cancellation

The [adaptive lowering estimate](AdaptiveLowering.md) compares conditional probabilities when each local change has two strengths. The choice at a step can depend on the observed results of earlier changes.

The [two-tube construction](GuideTracking.md) tracks the targets at every anchor under the layout and cost hypotheses. It treats the two changes at each step in disjoint time intervals. The estimates for paths that move from one tube to the other are separate.

The [conditional adjustment theorem](ConditionalAdjustment.md) bounds the cost of competing routes, including paths that change tubes. Its probability comparison covers every allowed real offset. It takes scale inequalities and a probability estimate for the original field as hypotheses.

The [adjustment at nested records](AdjustmentScales.md) verifies those hypotheses and proves the comparison simultaneously for all admissible guides and offsets, with a single exceptional event for each band.

The [incoming shell estimates](IncomingBands.md) construct separated guides for either assignment, bound the probability of finding too few usable scales and prove the cost penalty for entering the other family's tube.

The [path return and matching proof](PathReturn.md) gives exact agreement of arrival differences throughout the window for either pairing, with positive conditional probability on one band. The proof uses two rational times approaching a possibly irrational meeting.

The [single-band exchange estimates](ReversibleMatching.md) integrate the two possible pairings under conditional resampling. The proof checks measurability on the exterior, the cancellation of signed terms and the persistence of earlier weights under later changes.

The [conditional trials at the occupied sites](SiteDecisions.md) put the signed quantities for all sites on one mesh. The formalized estimates count how many trials are available and bound the total error in the conditional comparisons.

The [delayed recurrence](DelayedCancellation.md) uses earlier conditional weights to cancel the signed response. Its exponential gain contradicts the positive signed sum in [MomentLimit.impossible](../FPP3/Braids/NoCriticalLaw.lean). Returning to the original passage times proves the [strict upper bound](../FPP3/Braids/ContinuumUpper.lean). The [joint theorem](ContinuumInterval.md) follows by taking the smaller of the two powers and a threshold at least one and at least as large as both original thresholds.

# Continuum FPP in three dimensions

**Lean checks a positive lower power** for the approved smooth isotropic Gaussian model. [ContinuumLower.lean](FPP3/Prism/ContinuumLower.lean) proves that for some $\varepsilon>0$ the square root of the passage-time variance is at least $n^\varepsilon$ for all sufficiently large **real** $n$ and all unit directions $e$. The proof gives no explicit value of $\varepsilon$.

[SubdiffusiveInterval.lean](FPP3/SubdiffusiveInterval.lean) combines this proof with the [Armstrong–Bou-Rabee formalization](https://github.com/nitromannitol/FPP-variance/tree/95ee324efc21343ba0149ef092418dffaf728ace). For one $\varepsilon>0$ and one threshold it gives

$$
n^\varepsilon \le \sqrt{\mathrm{Var}(T(0,ne))}
\le n^{1/2-\varepsilon}.
$$

The [approved theorem](Frozen/FluctuationInterval.lean) asks for $1/3-\varepsilon$ in the upper bound. That part remains open in Lean. The frozen statement is isolated from all production imports. Existence of a limiting exponent is a separate mathematical question.

## Guide to the proof

The model uses `IsotropicVariance.Pt 2`, the Euclidean product of a real line and a transverse plane. The noise has centered Gaussian test-function evaluations with the prescribed covariance. The kernel is smooth, radial, nonnegative, supported in the unit ball and of positive integral. The response is bounded above and bounded away from zero, twice continuously differentiable with bounded first and second derivatives, and has derivative everywhere positive or everywhere negative. The time is the infimum of the integrated density over rectifiable curves. [PassageLaw](FPP3/PassageLaw.lean) transfers the law across probability spaces.

The [proof of the lower bound](docs/ContinuumLower.md) ends in a contradiction on a sequence where the variance grows slower than every power.

1. The [crossing estimates](docs/TypicalRecords.md) show that the location and price of a near-minimizing path reveal vanishing information per scale on this sequence.
2. The [two endpoint estimates](docs/EndpointCharge.md) give different predictions at the extremes of an array of Gaussian observations. The [total error in moving the plane](docs/SubpowerRegret.md) tends to zero.
3. The [Taylor reduction](docs/ColumnTaylor.md) then forces a signed sum to stay positive after normalization, even for arbitrarily large fixed cutoff $T$.
4. The [weighted Gaussian estimate](docs/GaussianLinear.md) and its [application to each observation](docs/ProfileLinearTerm.md) bound the same sum by $C/T^2$. The [summation](FPP3/Prism/SubpowerLinearSum.lean) uses the same order of limits.

See the [detailed guide](docs/LowerGuide.md), [dependency map](docs/Dependencies.md) and [approval record](docs/Approval.md).

## Progress on the upper exponent

The [critical sequence](docs/CriticalRecords.md) is now formalized. If every upper power below $1/3$ fails, the normalized Gaussian metric has first crossings for a sequence of exponents tending to $1/3$. The spatial scale divided by the record distance tends to zero.

At the first crossing the [connection bound](docs/CriticalTree.md) controls every endpoint in a box by one random variable. Its exponential tail estimate is uniform as the trial exponent approaches $1/3$.

The [two-box estimate](docs/CanonicalBoxes.md) controls both endpoints uniformly, including boxes that extend farther along the line of centers than across it.

The [row estimate](docs/CriticalRow.md) uses the independent slabs of Armstrong and Bou-Rabee to obtain an exponential bound for a longer chord from these box estimates.

At distances comparable to the record length, [point-to-point errors](docs/PointMoments.md) in units of the record scale have bounded exponential moments for every fixed positive parameter.

The [rectangular supremum](docs/OriginalMoments.md) has all fixed exponential moments in the same units. This controls the random error over every pair of points in two prescribed boxes.

The [quadratic penalty](docs/TubeCurvature.md) bounds the cost of a path through a point away from the straight line between two extended endpoints.

The [confinement bound](docs/TubeRadius.md) controls every intermediate point of every route within one unit of optimality, simultaneously across two endpoint boxes.

On the [critical record sequence](docs/CanonicalConfinement.md), the probability of a transverse excursion of at least $H W_n$ is bounded above by $2\exp(-H^2/C)$ uniformly over the two endpoint boxes at all comparable distances.

The [directed coordinates](docs/CriticalEuclidean.md) express the Euclidean excess as the kinetic cost up to an explicit vanishing error.

The [composition lemma](docs/RecordCompose.md) splits a trip at a prescribed intermediate plane with an attained minimum at every finite record. It also gives continuity of the field and measurable evaluations.

The [confinement bound](docs/RecordConfinement.md) puts every minimizing crossing for a fixed pair of times and bounded endpoints in a common ball with a Gaussian tail.

The [short-step estimate](docs/RecordCells.md) bounds the kinetic correction on balls of radius $s^{2/3}$ at exponential scale $Cs^{1/3}$ along the hypothetical critical sequence.

The [mesh estimate](docs/ShortFailure.md) makes the short-step error small in probability on a fixed spatial window as the duration goes to zero.

The [comparison for moving endpoints](docs/MovingComparison.md) uses two common time planes to bound the change in cost when both endpoints move.

The [equicontinuity estimate](docs/EndpointModulus.md) holds simultaneously over the spatial window for each deterministic pair of nearby time intervals.

The [compactness argument](docs/SpatialAscoli.md) treats each pair of times as a random continuous function of both spatial endpoints.

The [tightness theorem](docs/SliceTightness.md) gives a common compact set of spatial functions capturing arbitrarily high probability uniformly over records and deterministic times with duration in a compact subset of $(0,\infty)$.

The [joint limit](docs/RationalLimit.md) extracts one subsequence for all rational time pairs at once. This step assumes the critical sequence used in the proof by contradiction.

The [composition theorem for the limit](docs/RationalCompose.md) gives an attained minimum simultaneously for every rational triple of times and all spatial endpoint pairs.

The [cell moment bound](docs/LimitCell.md) transfers the exponential estimate for the spatial maximum to the limit at every rational duration up to one.

A [uniform integrability argument](docs/ExpectationTransfer.md) preserves the [two normalizations](docs/RationalNormalization.md) on this same subsequence. In particular the unit axial cost cannot be zero almost surely.

The rational-time field has a [stationary law](docs/LimitStationarity.md) under all rational time and all spatial translations. The [small rotations](docs/RecordTilt.md) give exact formulas for the change of coordinates and the limiting kinetic cost.

The [comparison under rotation](docs/TiltComparison.md) identifies the change in each random cost after removing the kinetic term, up to convergence in probability.

The [law of the corrected field](docs/ShearInvariance.md) is invariant under every affine spatial shift at rational times. The proof transfers the [symmetry of the limit](docs/LimitingSymmetry.md) from finite vectors of observations.

A [criterion for independence](docs/ApproximateIndependence.md) reduces independence of restrictions of the limiting field to independent approximations for finite sets of observations.

The [noise slabs](docs/ScaledSlabs.md) are independent even for adjacent time intervals. The record scale dominates the error in using the corresponding slab passage time for any fixed observation.

Every fixed cost has a [measurable approximation](docs/SlabCoordinates.md) using only its own noise slab. Its error tends to zero in probability.

The [joint limit theorem](docs/IndependentSkeleton.md) now constructs a single field with all these properties and independence of the restrictions to any finite family of real time windows with disjoint interiors. The time pairs kept in each window are rational.

The [finite-chain inequality](docs/RowPressure.md) controls a sum over possible transverse increments. The [choice of chain length](docs/ChainAllowance.md) makes the mean error per step tend to zero in the record units.

A [minimizing chain](docs/ChainWitness.md) supplies a candidate path whose product of grid weights dominates the exponential reward, including when a minimizing point lies on a cell boundary.

The [finite-record pressure inequality](docs/CriticalPressure.md) applies to any summable upper bound for the expected free cell weights. Using the independent slab versions keeps the full exponent on each summand.

The [continuous free-endpoint weights](docs/JumpReward.md) on scaled cubes correspond to the [physical grid pairs](docs/GridPlacement.md) after a common translation at the two ends.

The [expected record weights](docs/RecordWeights.md) now give concrete summands up to a cutoff on the angle between the two cells.

The [uniform moment estimate](docs/JumpBoxMoments.md) on the underlying physical cubes and the Euclidean chord penalty give a [Gaussian upper bound](docs/GaussianJumpTail.md) in the label, valid at all sufficiently late records.

The Gaussian estimate gives [summability](docs/RecordSummability.md) at each late record. At each fixed label the [expectation converges](docs/JumpMeanConvergence.md) to that of the corresponding jump in the limiting metric.

The [limiting pressure inequality](docs/LimitPressure.md) holds simultaneously with independence and composition for the rational-time metric. It has constant one for every positive Laplace parameter and every positive cell size.

The pressure argument and the unit normalization give [strictly positive variance](docs/UnitVariance.md) of the cost over the unit time interval in this limit.

A [flat endpoint condition](docs/FlatRandom.md) also has positive variance whenever its infimum has a square-integrable representative.

Finiteness of the same sum confines [all terminal sublevel sets](docs/CoerciveField.md) from bounded initial sets, simultaneously over rational steps and real cost thresholds.

The [free-endpoint price](docs/FlatAttainment.md) is measurable. On the coercivity event the minimum is attained and the price is continuous in the starting point.

The random pressure series now bounds the negative exponential moment. The [actual minimum](docs/FlatPositive.md) has finite second moment and strictly positive variance at each starting point.

The [spatial covariance](docs/FlatCovariance.md) is continuous and positive at the origin.

At finite records the [regional approximation](docs/RegionalProxy.md) agrees with passage time wherever near-minimizers have room to spare. The [translated tube estimate](docs/ShiftedTube.md) controls this error for a [countable observation of the metric](docs/TubeObservation.md). For [centers moving apart](docs/IndependentTubes.md) the approximations are independent and the errors tend to zero in probability.

A [diagonal choice of records](docs/ShiftedSamples.md) and the tube construction give [independent copies](docs/SeparatedSubsequence.md) along a subsequence of any finite family of translations whose pairwise distances tend to infinity.

[Spatial mixing](docs/SpatialMixing.md) and [convergence of product moments](docs/PairLimit.md) give [decay of the covariance](docs/FlatDecay.md). Consequently [continuum_critical_covariance](FPP3/Braids/ContinuumMixing.lean) starts with failure of every upper power below $1/3$ in the original model and concludes a [strict covariance drop](docs/CriticalCovariance.md) at two finite separations in every direction. Ruling out this drop still requires the comparison and cancellation arguments.

The [path constraints](docs/BudgetPath.md) extend from any finite mesh to [all rational times](docs/RationalPaths.md). They give [geodesics at rational times](docs/RationalGeodesics.md) simultaneously for every endpoint pair, including a free terminal point.

The [partition sums](docs/ActionMinimum.md) characterize point costs. A [cumulative cost bound](docs/BudgetEquivalence.md) is equivalent to bounding every finite sum. Restricting trajectories to a compact window gives [closed, measurable action events](docs/ActionEvents.md).

For [compact sets of paths](docs/ActionExhaustion.md), the action test reduces to the [sum over consecutive steps](docs/MeshAction.md) of increasingly fine [rational meshes](docs/FactorialMesh.md). This includes equality at the threshold.

For [short steps](docs/ShortTubes.md), the [noise near a prescribed region](docs/SpatialRegion.md) suffices up to an explicit [error estimate](docs/RegionalStepBound.md). It holds for [all admissible paths on a mesh](docs/RegionalGrid.md) and gives a [measurable regional approximation to their minimum](docs/RegionalCost.md).

The [covariance estimate](docs/TestCovariance.md) transfers [local tests](docs/LocalTests.md) to [independent information](docs/LocalIndependence.md) via [continuous thresholds](docs/LocalThreshold.md). The [action events](docs/SpatialEvents.md) yield [spatial independence](docs/SpatialIndependence.md) for compact rational path families in separated regions.

For [paired events](docs/PairedEvents.md) a [coordinate splitting argument](docs/PairSplit.md) gives [disjoint occurrence and association](docs/PairedBound.md). [Compact separation](docs/CompactSeparation.md) approximates [ordered observations](docs/OrderedObservation.md) by [cylinders](docs/CylinderConvergence.md). [Simultaneous approximation](docs/PairedApproximation.md) and [positive expansions](docs/PositiveExpansion.md) then give the [countable comparison](docs/PositivePair.md).

A [smooth approximation on disjoint patches](docs/PatchApproximation.md) transfers the [paired comparison and positive association to white noise](docs/WhitePair.md) for lower events described by countably many nonnegative smooth tests.

The [regional prices](docs/RegionalPair.md) compare passage times under
ordered local observations. A [uniform mesh estimate](docs/RecordMeshPair.md)
transfers the two-path comparison to the critical field.
[ContinuumPairs](docs/ContinuumPairs.md) proves
`FPP3.continuum_pair_limit` with countable families of separated pairs,
distinct time intervals and continuous trajectory-dependent budgets.

The [association proof](docs/ContinuumAssociation.md) transfers the correlation
inequality to every Borel decreasing event of the rational field. The
[ordered coupling](docs/OrderedCoupling.md) is constructed from finite Hall
matchings and tightness, including the case of conditioning on a decreasing
event.

A [local conditioning kernel](docs/LocalLowering.md) now lowers the field
while preserving both the time exterior and separated spatial actions.
The conditional density bound uses the probability of the original event.

[Dyadic interpolation](docs/DyadicInterpolation.md) bounds corrections on
all dyadic subintervals from consecutive steps. The argument controls the
excursions of the minimizing paths and pays one logarithmic factor in the
space and time scales.

The [interpolation argument](docs/ContinuumInterpolation.md) now includes all
rational endpoint times. [Path confinement and compactness](docs/PathCompactness.md)
give measurable crossings whose costs can be lowered locally. The [restoration
argument](docs/Restoration.md) controls how much any passage time can change
and preserves the action of every path that stays outside the changed region.

The [comparison for two disjoint fast paths](docs/FastClone.md) bounds their
joint probability by the square of a single crossing probability. The [rigidity
argument](docs/ZeroRigidity.md) gives positive variance and a positive chance of
negative cost at every positive rational duration in the proposed critical limit.
[Rescaling](docs/OriginGauge.md) preserves the pressure and composition estimates
at near records.

[Uniform cell moments](docs/ScaledMoments.md) control the rescaled costs over both endpoint balls at every positive exponential order. The estimates hold for arbitrarily short rational intervals.

[Variance and changes of scale](docs/GaugeBounds.md) gives the two-sided comparison for the fluctuation scale of the limiting rational fields. The lower estimate uses a uniform chance of negative cost at near records. The upper estimate uses resampling in disjoint time intervals.

[Fast paths and level selection](docs/RecordLevels.md) gives a polynomial bound on the negative logarithm of the probability of a fast confined crossing. It also simplifies the choice of the level used in the meeting argument.

[Meeting of fast paths](docs/FastMeeting.md) shows that, at a suitable level, two unusually fast paths must meet outside an event of small relative probability. The rational paths of finite action have unique continuous extensions.

[Records and lists of cubes](docs/RecordsAndLists.md) chooses near records in both ranges of scales along one sequence. The path estimates control every admissible list of visited cubes.

The [slab exchange argument](docs/RemoteExchange.md) protects the local cost under adaptive choices and proves a gain proportional to the number of short blocks in the distant region.

The [finite exchange lemma](docs/UniformExchange.md) gives a common subdivision for the short steps and a gain uniform over every list of nodes in the ball. A direct kinetic estimate controls exits.

The [common exchange comparison](docs/CommonExchange.md) uses one exchange pattern in all blocks for a pair of close paths. The bound involves the costs of discounted detours and a quantitative modulus of continuity.

The [affine coincidence estimate](docs/ClosePairs.md) applies on each fixed rational interval to independent paths and to disjoint paths in one field. It also holds simultaneously on any fixed finite list of intervals.

The [path perturbation argument](docs/PathPerturbation.md) gives uniform agreement at finitely many times, after subtracting the endpoint chords. It allows arbitrary continuous prices on the endpoints and requires a fixed margin inside the constraint ball.

[Stability with random endpoint prices](docs/RecordStability.md) proves that two nearly optimal tracks stay close and meet on each long subinterval. The estimate holds after conditioning on exterior observations for the rational time model.

[The optimizer with a smooth starting price](docs/FreeOptimizer.md) gives a measurable minimizing path, uniqueness on the interval and a quantitative bound on the diameter of all nearly minimizing paths.

[Covariance derivatives and the signed obstruction](docs/SignedDerivative.md) shows that failure of every upper power strictly below one third would yield a limiting field with a nonzero signed sum on a sequence of meshes. The next step is to bound that sum by cancellation.

The [lag integral](docs/SignedLag.md) represents that sum by comparing two unrestricted optimizers at a variable time lag. Capping the optimal cost proves conditional centering of its slope. Extending the cancellation to restricted entrances remains open.

The [boundary profiles](docs/BoundaryProfiles.md) define the cost of entering at a prescribed position. Lean checks disjointness of strictly preferred prefixes, measurability and attainment on the restricted entrance sets, and absence of ties for almost every lag.

The [restricted slopes](docs/RestrictedTangents.md) agree almost surely
across all minimizers and are centered given the restricted minimum and
the invariant observations. Lean checks the signed cancellation for
conditionally independent interiors, and couples them to a single field
on fixed separated regions.

The [localization argument](docs/GateLocalization.md) allows the exterior
to determine the separated regions. It transfers all restricted
minimizers and proves two cancellation estimates subject to explicit
hypotheses on the probabilities of large excursions. Those motion
estimates remain to be proved.

The [motion and profile estimates](docs/ProfileMotion.md) control the endpoints of minimizing paths at each mesh size. They give a bound for the restricted signed mean at every noninitial hat, uniformly outside a null set of lags for each test. The next step compares with the unrestricted response.

The [signed derivative decomposition](docs/SignedSites.md) locates the remaining response at sites with two disjoint near-minimizing prefixes. Under the limit-law hypotheses a positive signed sum persists on every sufficiently fine mesh. The argument still needs an estimate in the opposite direction from exchanges of the two profiles.

[Matching through an earlier window](docs/CutTransfer.md) proves the deterministic transfer and exchange identities. Exchanging the profiles reverses the signed contribution and preserves its absolute mass when both window hypotheses hold. The probabilistic construction of the windows remains open.

The [shell frequency estimate](docs/ShellFrequency.md) proves the first lemma of §7 for renewal kernels satisfying the stated locality condition. Its use for individual cylinders will need verification of that condition.

The [local correction estimate](docs/LocalCorrection.md) sums the bounds on the shells and controls all chords on each certified scale, in the original field and with high conditional probability after renewal.

The [path displacement bounds](docs/PathDisplacement.md) in Section 7 control the position and action of near minimizers on short intervals. The proof bounds a single supremum, including when a time boundary prevents a longer comparison.

The [boundary price estimates](docs/SiteProfiles.md) control oscillation and continuity at a regular scale in both time directions. A comparison at a common cut gives the power $4/5$ for oscillation on large spatial windows under the local slope condition.

The [meeting count](docs/MarkCount.md) identifies a Borel test for disjoint near optimizers. Lean bounds how many centers can pass the test and sums the resulting probabilities on the fine mesh. The sum estimate assumes a cover of the active sites. The change of law that supplies the cover remains open.

The [count of nested failures](docs/ChainCharge.md) now gives a factor $h^{1/(2P)}$ before paying for the fine mesh, for separation $P$. It assumes the conditional meeting and stability estimates.

The [conditional law of a cylinder](docs/ExteriorRenewal.md) preserves every exterior path cost and time slice. Its law on a time interval depends only on the current field in that interval. This verifies the locality assumption used in the frequency estimate for the actual mesh centers.

The [conditional crossing estimate](docs/ResampledLowering.md) gives a uniform positive probability for targets forced by a cheap confined crossing at a certified radius. The path argument showing that this forces a meeting is a separate step.

The [path comparison](docs/MarkTransfer.md) transfers an entire path in either direction between the original and modified fields. It preserves the portions outside the time interval and gives a common bound for both the added cost and the displacement of the replacement.

The [meeting argument](docs/ForcedMarks.md) forces the two competing
families to meet after a successful change. The resulting counting
estimate gives the total unsigned mass in Section 8 of Braids.

The [diameter and stability estimates](docs/UnstableChain.md) gain
$h^{1/25}$ on the mass with excessive path diameter. The two conditional
tests turn a shortage of stable radii into a chain of joint marks.

The [site estimates](docs/SiteScales.md) put both stability tests on
more than 99% of the chosen radii outside a set of small mass. The power
gain is fixed before the choice of the fine scale parameter.

The [adaptive lowering estimate](docs/AdaptiveLowering.md) compares conditional probabilities when each local change has two strengths. The choice at a step can depend on the observed results of earlier changes. The geometric construction of the two trips and the upper bound in the frozen statement remain in progress.

The [two-tube construction](docs/GuideTracking.md) tracks the targets at every anchor under the layout and cost hypotheses. It treats the two changes at each step in disjoint time intervals. The estimates for paths that move from one tube to the other are separate.

The [conditional adjustment theorem](docs/ConditionalAdjustment.md) bounds the cost of competing routes, including paths that change tubes. Its probability comparison covers every allowed real offset. It takes scale inequalities and a probability estimate for the original field as hypotheses.

The [adjustment at nested records](docs/AdjustmentScales.md) verifies those hypotheses and proves the comparison simultaneously for all admissible guides and offsets, with a single exceptional event for each band. Matching and exchanging routes remain open in the formalization.

The [incoming shell estimates](docs/IncomingBands.md) construct separated guides for either assignment, bound the probability of finding too few usable scales and prove the cost penalty for entering the other family's tube. Matching the arrival profiles and proving cancellation remain open in Lean.

The [path return and matching proof](docs/PathReturn.md) gives exact agreement of arrival differences throughout the window for either pairing, with positive conditional probability on one band. The proof uses two rational times approaching a possibly irrational meeting. Cancellation across bands remains to be proved.

The [single-band exchange estimates](docs/ReversibleMatching.md) integrate the two possible pairings under conditional resampling. The proof checks measurability on the exterior, the cancellation of signed terms and the persistence of earlier weights under later changes. Application to the site observables and iteration remain open.

The [conditional trials at the occupied sites](docs/SiteDecisions.md) put the signed quantities for all sites on one mesh. The formalized estimates count how many trials are available and bound the total error in the conditional comparisons.

## Checking

The Lean version is pinned in [lean-toolchain](lean-toolchain). The
ordinary target of `lake build FPP3` covers the production directory
`FPP3/`. With the pinned dependencies already built in a separate cache,
the following commands run the static checks, compile the production
sources one at a time, check both proven statements against the types
derived from the approved declaration, replay in batches of at most 16
modules with Lean's kernel checker and inspect public axioms.

```sh
python3 scripts/check.py
python3 scripts/cached_build.py --deps /path/to/cached-packages --replay
```

The cache directory holds the pinned checkouts named `FPPVariance`,
`mathlib` and their transitive packages with their Lake builds.
The checks trust the installed toolchain and cached dependencies.
They do not amount to an independent audit of those packages.

The frozen statement has a single approved provisional body. It is
quarantined outside the production library. On 2026-12-15 a clean compile of the
production library at [6ba4961](https://github.com/scottnarmstrong/FPP-3d/tree/6ba4961bcb5538511e622fd877892427995a49c7/lean)
passed [full kernel replay](docs/replay-6ba4961.txt) of all 807 local
modules, including both completed bounds above. The log combines successful
batches of at most 16 modules. After interruptions by signal 15, unfinished
modules and batches were restarted in the same clean archive. All 892 source
and project files matched the pinned revision after replay. The 3,187
public declarations checked used at most `propext`, `Classical.choice`
and `Quot.sound`. Earlier replays covered [533 modules](docs/replay-67eaa1d.txt),
[222 modules](docs/replay-78eae73.txt) and [118 modules](docs/replay-98f0740.txt).
At [d14413b](https://github.com/scottnarmstrong/FPP-3d/tree/d14413bc2835f86bfab7ceea5f79643483edcfe8/lean)
the [joint check](docs/replay-d14413b.txt) imported 1,227 modules and
checked the axioms of 4,405 public declarations together. For the 807 modules
above, both the sources and the fingerprints of the compiled files matched
the earlier replay. All 420 additional modules compiled and passed kernel
replay, including the renamed declarations in the upper-bound branch.
The static check now rejects duplicate names across branches.

The next [joint check](docs/replay-de23b6e.txt) at
[de23b6e](https://github.com/scottnarmstrong/FPP-3d/tree/de23b6ea648a7670c5d915bab355baf90fed5144/lean)
covers the reduction to signed covariances. The 1,227 previous sources
and compiled fingerprints matched. All 365 additional modules compiled
and passed kernel replay. A single import of all 1,592 modules checked
the axiom dependencies of 6,326 declarations.

The [joint check](docs/replay-a2cf16c.txt) at
[a2cf16c](https://github.com/scottnarmstrong/FPP-3d/tree/a2cf16cd0046bd0ff74b25abfe7d3b49a0251f8a/lean)
covers conditional forcing of a confined crossing. It matched the 1,592
previous sources and compiled fingerprints, then compiled and replayed
379 additional modules. A single import of all 1,971 modules checked
the axiom dependencies of 7,757 declarations, including `FPP3.ready_rows`.

Targeted replay of 296 additional modules and axiom checks of their
1,062 public declarations bring the totals to 2,267 and 8,819.

```text
DRAFT_ANCHORS: 1 Frozen/FluctuationInterval.lean
UNREGISTERED_SORRIES: 0
DRAFT_IMPORT_VIOLATIONS: 0
SEALED_THIS_TURN: 0
```

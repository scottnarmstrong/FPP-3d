# Continuum FPP in three dimensions

**The desired interval remains unproved in Lean.** The
[author-approved statement](Frozen/FluctuationInterval.lean) asks for one
$\varepsilon>0$ and one threshold for which
$n^\varepsilon \le \sqrt{\operatorname{Var} T(0,ne)}
\le n^{1/3-\varepsilon}$ at all larger real distances and in every unit
direction. This is a pair of inequalities. An exponent need not converge.

The [current reduction](docs/ColumnTaylor.md) shows that failure of a
positive lower power would keep a signed sum of first-order Gaussian terms
bounded below for every sufficiently large fixed cutoff. Lean now checks
the estimate for each term in the observed white noise. Summing these
estimates along the sequence is the remaining step for the lower bound.
The strict upper bound needs a separate proof.

## What has been checked

[Baseline.lean](FPP3/Baseline.lean) proves that, for some $c,\eta>0$ and
all large $n$ in every direction,

$$
c \le \sqrt{\operatorname{Var} T(0,ne)} \le n^{1/2-\eta}.
$$

The upper bound uses the earlier
[Armstrong–Bou-Rabee formalization](https://github.com/nitromannitol/FPP-variance/tree/95ee324efc21343ba0149ef092418dffaf728ace).
The lower bound holds already from radius one. See
[Nondegenerate.lean](FPP3/Nondegenerate.lean) for the proof.
[Reflecting one coordinate](FPP3/Reflection.lean) preserves the white-noise
law and orders the two densities with a strict difference at the origin
when that coordinate is nonzero. An
[initial segment](FPP3/InitialSegment.lean) gives a common change in
cost for every path to a distant endpoint.
[A coupling inequality](FPP3/Coupling.lean) converts this into a variance
lower bound uniform over endpoints, using a countable sequence to avoid
a measurability assumption on an uncountable infimum.

The model uses `IsotropicVariance.Pt 2`, the Euclidean product of one real
coordinate with two real transverse coordinates. The noise is a random
distribution with centered Gaussian test-function evaluations of variance
$\int \varphi^2$. The density is the specified response to the convolution.
Passage time is the infimum of arclength costs over rectifiable curves.
[PassageLaw.lean](FPP3/PassageLaw.lean) proves measurability, moment
finiteness and equality of laws on arbitrary probability spaces.

[Progress on Prism](docs/Prism.md) and the [record estimates](docs/Record.md) include the reduction to an axial
sequence, the change in the observation plane and the final argument
for general arrays. The link to the continuum model is now formalized through the
[reduction to a single discrepancy](docs/SubpowerRegret.md).
The [Gaussian collision inequality](docs/GaussianCollision.md) now applies
to the specified metric. A [uniform occupation estimate](docs/Occupation.md)
reduces its geometric hypothesis to a visit to an inner ball, with an explicit
error. The [two-sided bound](docs/CrossingCap.md) now controls the
conditional probabilities of rounded positions after a small exception.
The new [overlap bound](docs/Overlap.md) removes that exception from
the sum of conditional squares. It holds for either direction of
observation, down to arbitrarily fine meshes. The [arrival price](docs/Arrival.md) estimate bounds the number of likely
price labels using two pieces of the path in independent half-spaces.
The [rotation estimate](docs/Rotation.md) controls its transverse displacement
term by the variance of the original passage time. The [information bound](docs/TypicalRecords.md)
combines all three estimates. If a positive lower power fails, the
average information in the crossing record per dyadic scale tends
to zero along a sequence. The remaining lower-bound argument has
to rule out this sequence.

The [restricted arrival price](docs/Cone.md) now has a single countable
family of competitors, measurable using local noise. Lean also checks
the comparison of two arrivals after a change of the density near a
cut. The [Gaussian observation](docs/Coordinates.md) now factors white
noise into finitely many independent normal coordinates and an independent
remainder. At any one observation level the probability of a denominator
below $B^{-960}$, averaged over the middle planes, is at most $B^{-50}$
under the hypotheses of
[trip_denominator](FPP3/Prism/TripDenominator.lean). The [estimates along a fixed path](docs/PathGradient.md) give the
Fréchet derivative, a quadratic remainder independent of the number of
coordinates, and an energy lower bound in a strip simultaneously for all
near minimizers. The proof uses smooth, disjoint test functions in the
formal white-noise model. The [coupling at a cut](docs/Redraw.md) compares the refreshed
arrivals and integrates the lower-tail exception with the original
record held fixed. The [logarithmic comparison](docs/FreshMean.md)
bounds the cost of translating a prediction. Under the scale hypotheses,
the mean square of the exceptional fraction is at most $B^{-40}$,
averaged over the middle planes. The threshold is uniform over the
finite observation grids. The [comparison along the selected path](docs/Contact.md)
now gives a one-sided bound on the change in prediction when the
noise in a strip is displaced. It includes a bound at zero displacement
and an error estimate uniform in the plane. The [saving estimate at a single plane](docs/RedrawSaving.md)
bounds the probability that a random change lowers the prediction.
It retains explicit costs for low energy, bad draws, alignment and
prediction errors. The [average over the middle planes](docs/TripSaving.md)
has a fixed positive lower bound on the probability of saving, assuming
the stated variance and numerical inequalities. The [explicit choices](docs/FirstScales.md) now verify these
inequalities for the first observation level throughout a band of
strip lengths and remaining variances, for a sufficiently large
distance and record budget satisfying the stated bounds. The [dyadic application](docs/SubpowerSaving.md) places the
saving at all first-row exposure levels on the same sequence of paths
as the information estimate.
The [prediction profile](docs/PriceProfile.md) now has Lipschitz
and midpoint curvature estimates for a fixed record and arbitrary
fresh amplitudes. The [Gaussian estimates](docs/GaussianBounds.md)
include a proof by rotation and a short argument using the exponential
remainder to keep the variance in the moment bound. The
[reference experiment](docs/ReferenceExperiment.md) has the exact
conditional exponential identity and the second moment inequality
for two adjacent strips. The actual change and its redraw are
expressed in the same coordinates. For one record, the [information estimate](docs/InformationTransport.md)
now controls the accumulated difference between the two experiments
over a row of dyadic levels. Its proof splits a Gaussian innovation
in half and sums the resulting entropy increments. The [row comparison](docs/ChangeRow.md)
now applies to the actual and redrawn price changes for the selected
record, even when the record depends on the future. Both changes
are compared to the same experiment with independent innovations.
The [row moments](docs/RowMoments.md) combine this comparison with
the information bound and control the terminal second moment by
a signed mean and two error terms. The [horizontal comparison](docs/TerminalRow.md)
now gives a vanishing terminal square along the hypothetical sequence
with subpower fluctuations. The [two endpoint estimates](docs/EndpointCharge.md)
hold on the same sequence. The [resulting obstruction](docs/Obstruction.md)
reduces the lower power to two estimates on one sequence. They concern
total regret and a signed sum of differences between the reference
squares and bounded cosine tests. The [discrete Gaussian calculation](docs/DiscreteDrift.md)
bounds the drift energy for the selected records by four times their
information budget. It uses successive independent Gaussian draws. The [discrete Hardy inequality](docs/Hardy.md)
then controls accumulated pairings with bounded marks on overlapping
blocks, allowing separate sets of observation times. The [information rectangle](docs/Rectangle.md)
charges the dyadic array for the selected records to a single information
budget, including the extended final strip. The [nested Gaussian observations](docs/NormalProjection.md)
give a transfer bound in terms of the variance revealed at each stage
and the remaining variance at the stopping level. For the [cone prices](docs/WindowPrice.md)
the entropy is a term from the rectangle and the residual variance
decays geometrically in the observation level. The [finite slope estimate](docs/FiniteSlope.md)
compares displacements of the cone price using midpoint concavity and
an exact Gaussian shift calculation. The [displacement variance estimate](docs/DisplacementDecay.md) gives geometric decay for the actual window price under arbitrary shifts of the tested block. The finite Gibbs sum is bounded uniformly in its length. The [infinite sum](docs/DisplacementGap.md) now controls the entropy cost of displacements chosen from observed data and sums this cost over the planes of the actual trip. A [regional conditional expectation](docs/RegionalMarks.md) of the path gradient now preserves every block bound. Its pairing with an observed displacement agrees with that of the original path. The [slope comparison](docs/SlopeComparison.md) bounds the squared error between the fresh and observed slopes by the information cost and a term evaluated on the actual path. The [cone gradient estimate](docs/FineGradient.md)
bounds this error on one window by the signed change in the cone price, contact and crossing errors, and weighted information. A [finite Gaussian interpolation](docs/CorrelationDerivative.md)
expresses a sum of discrepancies as a sum of derivative pairings at one common correlation. For the [selected prices](docs/ProfileCorrelation.md) Lean now identifies the discrepancy with a change in price, bounds the boundary term, and expresses the derivative as a sum over the exposed strip. The [sums at each plane](docs/PhysicalDrift.md)
control the path pairing, drift energy and weighted information over the observation scales.
The [slope estimate](docs/RegretAbsorption.md) absorbs half the loss
for the whole array with one common interpolation parameter. It bounds
the information terms uniformly in that parameter.
The [sum over the full trip](docs/SubpowerRegret.md) now tends to zero
on the hypothetical sequence. Consequently the [remaining obstruction](docs/Obstruction.md)
involves only the signed discrepancy between second moments and cosine tests.
The [change of measure for squared heat gradients](docs/WindowHeatTransfer.md)
uses conditional variance and the window information.
The [dyadic estimates](docs/HeatWindowDecay.md) turn an assumed bound on
the energy in each age strip into decay of the unexplained variance.
The [linear projection](docs/RemainderTransfer.md) of the actual price
increment leaves a remainder. A [bound for each crossing symbol](docs/AtomRemainder.md)
reduces its heat energy to errors in the slopes, changes of conditional
marks and information. Completing the signed
cosine comparison remains open. The [sum over the selected symbol](docs/TripRemainder.md)
is proved for each crossing. Variation of a fixed conditional mark is
also controlled when summed over the observation depths. The
[heat estimates for the selected experiment](docs/SubpowerHeat.md)
apply to all age pairs simultaneously along every subpower sequence.
They include the summed fresh variance and spatial decay for the
nonlinear price increment. The [moment estimates](docs/SubpowerMoments.md)
give second and fourth moment bounds for this remainder on the same
sequence. The [mixed tail bound](docs/SubpowerMixedTail.md) proves
uniform integrability in the linear direction. This completes the three
remainder estimates for the orthogonal projection. It still leaves the
signed comparison of the actual and fresh laws. The [nonlinear transfer estimate](docs/RecordTestRate.md) now gives [the cosine difference](docs/SubpowerCosineDifference.md) along the full subpower sequence. The [smoothed cosine estimate](docs/EntryComparisonSum.md) controls one change of slope under information and energy hypotheses, with a square root of the smoothing parameter in the bound. The [Gaussian bridge and dyadic sum](docs/EntrySlopeTelescope.md) now control the leading comparison for general slope fields satisfying the stated conditions. The [observed prefix gradient](docs/PrefixMarkCosine.md) satisfies those conditions by reversing the order of the two observations. The [linear comparison](docs/SubpowerLeadingCosine.md) now transfers the leading term along every such sequence. The [new reduction](docs/FreshObstruction.md) proves that a failure of the lower power forces a strictly positive signed sum in the fresh experiment, for every fixed cosine cutoff. The [Gaussian correction](docs/SubpowerCorrection.md) is controlled by summing along dyadic rows. The [Taylor estimate](docs/ColumnTaylor.md) eliminates all terms except the signed sum of the first-order contributions.

The [second Gaussian coefficient estimate](docs/PairRemainder.md) controls the squared derivatives of the slope by twice the second moment of the remainder. The [weighted divergence estimate](docs/WeightedDivergence.md) proves the integration by parts bound needed for the linear sum. The [centered cosine interpolation](docs/SteinCharge.md) now preserves orthogonality under every strip translation and bounds both integrands in the weighted identity. The [translation identity and its derivative](docs/SteinPotential.md) now give the required pointwise estimate, ready for integration against the observation law. The [integrated estimate](docs/GaussianLinear.md) gives a factor $T^{-2}$ times the sum of three explicit charges for a cutoff $T$. The [observed profiles](docs/ProfileLinearTerm.md) now satisfy this estimate for each entry of the experiment.

The [dependency map](docs/Dependencies.md) locates the remaining arguments
in the manuscripts. The [approval record](docs/Approval.md) explains the
frozen statement.

## Checking

The Lean version is pinned in [lean-toolchain](lean-toolchain). The
ordinary target of `lake build FPP3` covers the production directory
`FPP3/`. With the pinned dependencies already built in a separate cache,
the following commands run the static checks, compile the production
sources one at a time, replay these modules with Lean's kernel checker
and inspect public axioms.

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
production library at [67eaa1d](https://github.com/scottnarmstrong/FPP-3d/tree/67eaa1dc6b59f041474a8c6ae0d27573f94b76ac/lean)
passed [full kernel replay](docs/replay-67eaa1d.txt) of all 533 local
modules. After interruptions by signal 15, the replay ran in batches
of at most 25 modules on the same freshly compiled objects. The log
combines the compile list and the completed batches. All 589 project
files in the build snapshot matched the Git archive. The 2,150 public
declarations checked used at most `propext`, `Classical.choice`
and `Quot.sound`. Earlier replays covered [222 modules](docs/replay-78eae73.txt)
and [118 modules](docs/replay-98f0740.txt).
Targeted replay of 268 additional modules and axiom checks of their
1028 public declarations bring the totals to 801 and 3,178.

```text
DRAFT_ANCHORS: 1 Frozen/FluctuationInterval.lean
UNREGISTERED_SORRIES: 0
DRAFT_IMPORT_VIOLATIONS: 0
SEALED_THIS_TURN: 0
```

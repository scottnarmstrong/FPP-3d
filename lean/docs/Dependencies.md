# Source map for the continuum interval

The [midpoint and sheet tests](Orbit.md) use the limiting field and the two growth indices. They give conditional criteria for the value of the exponent and do not enter the proof of the interval.

The [signed area identity](Area.md) uses the reflection and shear symmetries, the law of the potential at a cut, and uniqueness of geodesics. The [test using three disjoint paths](../FPP3/Area/Index.lean) also uses the law that realizes the upper growth index at short times.

The [growth theorem](../Frozen/FluctuationGrowth.lean) extends the interval result to comparisons at two distances. See the [proof guide](Growth.md) for its uniform constants and the [numerical proof](Lower22.md) for the calculation of the lower power. The field results are organized by [compactness](Scaling.md), [composition and geodesics](Directed.md) and [growth indices](Indices.md).

The table below covers [FPP3.fluctuation_interval](../Frozen/FluctuationInterval.lean).
The [explicit lower power](Lower22.md) uses the positive lower bound below
and parts of the limiting field construction.
Its state is **SEALED**. The [manifest](../manifests/anchors.json)
records its identity. The table gives coarse dependencies, with proof obligations
listed after their inputs. Each ID denotes a mathematical task, regardless of
whether there is already any Lean code. No source result in the table has
been imported as an assumption.

The locations refer to the TeX files of [Prism v1](../../papers/prism-v1/prism.tex),
[Forecasts v1](../../papers/forecasts-v1/forecasts.tex) and
[Braids v1](../../papers/braids-v1/braids.tex) at revision
`df6092cbd09d2173e9f4f378c96f3b51f147008a`. The external white-noise and
passage-time definitions belong to
[FPPVariance at 95ee324](https://github.com/nitromannitol/FPP-variance/tree/95ee324efc21343ba0149ef092418dffaf728ace/IsotropicVariance/Statements).

## Shared model and preliminary bounds

| ID | Source | Task | Uses | State |
|---|---|---|---|---|
| M1 | Prism 145–152 | Convolution on test functions and passage times over rectifiable curves | FPPVariance definitions | Imported |
| M2 | Prism 145–152 | Measurability, integrability and transfer across sample spaces | M1, FPPVariance infrastructure | Checked in PassageLaw |
| M3 | Prism 145–161 | A uniform positive lower bound independent of distance | M2, initial segment, reflection, coupling | Checked in Nondegenerate |
| M4 | Braids 93–118 | A preliminary exponent strictly below one half | M2, FPPVariance Theorem 1.1 | Checked in Baseline |
| M5 | Prism 154–161 | Convert moments and combine exponents once available | FPPVariance exponential moment lemma | Checked in Moments |

M4 combined with the [positive lower power](ContinuumLower.md) gives
the [interval with upper power below one half](../FPP3/SubdiffusiveInterval.lean).

## Positive power

| ID | Source | Obligation | Uses |
|---|---|---|---|
| L1 | Forecasts 132–215 | Geodesics, direction estimates and local savings | M1, M2 |
| L2 | Forecasts 216–299, Prism 182–274 | Crossing positions and prices, splicing, information bound | L1 |
| L3 | Prism 276–343 | Gaussian coordinates and path derivatives, restricted predictions | L1, L2 |
| L4 | Prism 345–426 | Change of plane and saving after refreshing a strip | L3 |
| L5 | Prism 428–492 | Strip increments, exponential identity and Gaussian concentration | L3 |
| L6 | Prism 559–638 | Drift and entropy budget on observation rectangles | L2, L3 |
| L7 | Prism 658–754 | Directional variations and comparison to path derivatives | L4, L6 |
| L8 | Prism 756–801 | Summed drift and comparison error | L7 |
| L9 | Prism 639–656 | First and last rows | L4, L5, L6, L8 |
| L10 | Prism 802–929 | Gaussian linear projection, derivative variation and square sum | L5, L6, L7, L8 |
| L11 | Prism 931–1066 | Change of law in the cosine and recovery of the second moment | L6, L10 |
| L12 | Prism 493–557 | Dyadic telescoping contradiction and positive power | L5, L8, L9, L11 |

## Strict upper exponent

| ID | Source | Obligation | Uses |
|---|---|---|---|
| U1 | Braids 140–194 | Record scales and original metric bounds | M1, M2 |
| U2 | Braids 195–275 | Directed limit, action, independence and shears | U1 |
| U3 | Braids 276–349 | Localization, ordered couplings and disjoint occurrence | U2 |
| U4 | Braids 350–467 | New units, subrecords and forcing a meeting | U2, U3 |
| U5 | Braids 468–586 | Stability under endpoint prices | U2, U3, U4 |
| U6 | Braids 587–705 | Signed derivative, truncation and local transfer rule | U2, U3, U4 |
| U7 | Braids 706–780 | Control on nested intervals | U4, U6 |
| U8 | Braids 781–941 | Counted meetings and conditional failures | U4, U5, U6, U7 |
| U9 | Braids 942–1021 | Cost adjustment along two curves | U3, U4 |
| U10 | Braids 1022–1138 | Exact profile matching in either order | U5, U7, U8, U9 |
| U11 | Braids 1139–1280 | Selecting an exchange and cancellation | U6, U8, U10 |
| U12 | Braids 1281–1304 | Strict upper exponent from the contradiction | U1, U2, U4, U6, U11 |
| continuum.interval | Prism 154–161 and Braids 108–118 | Joint interval on all long real radii | M2, M5, L12, U12 |

[Typical records](TypicalRecords.md) gives the continuum information
estimate in L2, using countable measurable near-minimizers with tolerance
at most $1/n$. This version controls the whole record, including the price.
It suffices for the reduction to a sequence with vanishing information
per scale. In L1 the proof uses the same near-minimizers. See the
[occupation estimate](Occupation.md) and [crossing estimate](Rotation.md).

[The absolute regret estimate](SubpowerRegret.md) completes the L8 sum
on the same sequence as the [two endpoint estimates](EndpointCharge.md).
The [Gaussian estimates](GaussianLinear.md) and the [sum over the actual
records](ContinuumLower.md) control the signed discrepancy in L10–L11 and
close L12. The Lean proof uses discrete Gaussian observations.
The [upper proof guide](UpperGuide.md) follows U1 through U12. The [delayed recurrence](DelayedCancellation.md) replaces the selection argument in U11. The [provider](../Proofs/FluctuationInterval.lean) uses both bounds to give the common exponent and threshold.

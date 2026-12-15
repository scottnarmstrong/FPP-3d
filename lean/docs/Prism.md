# Prism proof progress

The [source map](Dependencies.md) gives the full list of obligations. The
files below are kernel-checked components of the lower-bound argument.
See the [complete lower-bound argument](ContinuumLower.md) for Theorem C.

## The actual continuum model

[Isotropy](../FPP3/Isotropy.lean) transfers the law at any pair of endpoints
to the first coordinate direction at exactly the same distance. The argument
works on an arbitrary probability space carrying white noise. The canonical
model and its isometries come from the pinned FPPVariance dependency.

[Axis](../FPP3/Prism/Axis.lean) proves the reduction at lines 182–201 of
[Prism](../../papers/prism-v1/prism.tex). If the uniform positive power
fails, there are real lengths tending to infinity along which
\(\log((2+\sqrt{\mathrm{Var}(T)})\log n)/\lfloor\log_2 n\rfloor\)
tends to zero. The choice of lengths, estimates for the floor, negligibility
of all fixed powers of the budget and the terminal error at lines 650–656
are in [Sequence](../FPP3/Prism/Sequence.lean) and
[Parameters](../FPP3/Prism/Parameters.lean).

## The strip array

The following lemmas prove implications for general arrays. Their inputs
still have to be established for the records of the passage-time model.

| Source lines | Checked implication |
|---|---|
| 428–463 | [Reference](../FPP3/Prism/Reference.lean) derives the unit exponential moment from successive averaging of positive weights. A bound on the centered moment generating function at a single point then controls the mean. Fubini gives the second moment comparison for two successive strips. The second change may depend on the first strip. |
| 512–532 | [Cosine](../FPP3/Prism/Cosine.lean) proves the Lipschitz and quadratic estimates and convexity of the correction. [GaussianTest](../FPP3/Prism/GaussianTest.lean) computes the Gaussian expectation of the discarded part of the square, including variance zero. |
| 534–555 | [Plane](../FPP3/Prism/Plane.lean) proves cancellation of the earlier prediction, the double-strip identities and the bound on the signed change of the cosine with the plane average shifted back. The two boundary costs are explicit. |
| 546–557 | [Telescope](../FPP3/Prism/Telescope.lean) proves a finite telescoping inequality for averaged rows, with absolute values only after summation. [FirstRow](../FPP3/Prism/FirstRow.lean) proves that the initial row tends to zero if the last row vanishes and the comparison, movement and test errors have the indicated limits. |

In `first_row_vanishes` row zero means the first row of the chosen array.
The measure includes the sum over columns divided by the dyadic scale
count. The array `Y` consists of normalized reference second moments.
The observed test uses the actual law of the changes `M`. The bound on
the correction loses only a term of order \(T^{-2}\) at the initial row.
One first fixes \(T\), then lets the trip length grow. This establishes
the final contradiction **conditional on the array estimates**, leaving
their probabilistic and geometric proofs to be formalized.

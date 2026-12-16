# Continuum first-passage percolation in three dimensions

The [Lean theorem](Frozen/FluctuationInterval.lean) `FPP3.fluctuation_interval` gives one $\varepsilon>0$ and one $N\ge1$ such that, for every real $n\ge N$ and every unit vector $e$,

$$
n^\varepsilon\le\sqrt{\mathrm{Var}(T(0,ne))}\le n^{1/3-\varepsilon}.
$$

It applies to the smooth isotropic Gaussian metric on $\mathbb R^3$. It leaves the numerical values of the powers and existence of a single limiting exponent open.

The [explicit lower power project](docs/Lower22.md) records progress toward a separate lower bound with exponent $1/22$. Its [approved target](Frozen/LowerOneTwentySecond.lean) has a provisional proof and is excluded from production.

## Model

The model uses `IsotropicVariance.Pt 2`, the Euclidean product of a real line and a transverse plane. The noise has centered Gaussian test-function evaluations with the prescribed covariance. The kernel is smooth, radial, nonnegative, supported in the unit ball and of positive integral. The response is bounded above and bounded away from zero, twice continuously differentiable with bounded first and second derivatives, and has derivative everywhere positive or everywhere negative. The time is the infimum of the integrated density over rectifiable curves. [PassageLaw](FPP3/PassageLaw.lean) transfers the law across probability spaces.

## Proof

The [proof map](docs/ContinuumInterval.md) follows the argument from the original metric to the two contradictions and the [final combination](Proofs/FluctuationInterval.lean).

* For the [lower bound](FPP3/Prism/ContinuumLower.lean), a sequence with subpower fluctuations would reveal too little information about the medium. This contradicts a signed sum of innovations. The [lower proof guide](docs/LowerGuide.md) describes the estimates.
* For the [upper bound](FPP3/Braids/ContinuumUpper.lean), failure of every power below one third would yield a limiting field with a positive signed response. [Cancellation using delayed conditional weights](docs/DelayedCancellation.md) rules out this field. The [upper proof guide](docs/UpperGuide.md) follows the construction.

See the [source map](docs/Dependencies.md), [approved statement and proof boundary](docs/Approval.md) and [model definitions](https://github.com/nitromannitol/FPP-variance/tree/95ee324efc21343ba0149ef092418dffaf728ace/IsotropicVariance/Statements).

## Checking

The sealed theorem compiled and passed targeted kernel replay at [5cdf7ac](https://github.com/scottnarmstrong/FPP-3d/tree/5cdf7ac1d9fdc8ada0e5bd74cfa726639cec8029/lean). The [type and axiom report](docs/interval-type.txt) lists `propext`, `Classical.choice` and `Quot.sound`. Both the proof and the sealed export matched the separately elaborated approved type. The [fresh build and replay log](docs/replay-5cdf7ac.txt) records successful compilation of all 2,292 local modules from that tree and kernel replay in 144 batches. The audit checked the axiom dependencies of 8,890 named declarations. This run used the pinned external packages from cache and rebuilt all project modules from source. The [earlier checks](docs/ReplayHistory.md) document previous milestones.

The [toolchain](lean-toolchain) and [dependency](lakefile.toml) are pinned. The default `lake build FPP3` includes the implementation and sealed export. With the pinned external packages already built in a separate cache, the following commands run the static checks, compile the local sources one at a time, compare the theorem types, replay the project modules in batches of at most 16 and inspect public axiom dependencies.

```sh
python3 scripts/check.py
python3 scripts/cached_build.py --deps /path/to/cached-packages --replay
```

The cache directory holds the pinned checkouts named `FPPVariance`, `mathlib` and their transitive packages with their Lake builds. The checks trust the installed toolchain and the cached dependencies. These results have not received an independent mathematical audit.

```text
DRAFT_ANCHORS: 1 Frozen/LowerOneTwentySecond.lean
UNREGISTERED_SORRIES: 0
DRAFT_IMPORT_VIOLATIONS: 0
SEALED_THIS_TURN: 0
```

# Continuum first-passage percolation in three dimensions

For a smooth isotropic Gaussian metric in $\mathbb R^3$, there are $\varepsilon>0$ and $N\ge1$ such that for every **real** $n\ge N$ and **every unit vector** $e$,

$$
n^{1/22}\le\sqrt{\mathrm{Var}(T(0,ne))}\le n^{1/3-\varepsilon}.
$$

The [lower theorem](Frozen/LowerOneTwentySecond.lean) gives $1/22$ with coefficient one. The [interval theorem](Frozen/FluctuationInterval.lean) supplies the strict upper power. The [example](../checks/lean/UseLower22.lean) takes the larger of the two thresholds and also proves $\mathrm{Var}(T(0,ne))\ge n^{1/11}$.

The upper improvement $\varepsilon$ has no numerical value in this proof. The bounds leave open whether the logarithmic growth exponent exists. They concern the continuum metric only.

## Model

The space `IsotropicVariance.Pt 2` is a line times a plane with the Euclidean norm. Passage time is the infimum over rectifiable curves of the arclength integral of $\sigma(f*\mathcal W)$, with $\mathcal W$ white noise. The kernel $f$ is smooth, radial, nonnegative, supported in the unit ball and of positive integral. The response $\sigma$ is bounded above and bounded away from zero, twice continuously differentiable with bounded first and second derivatives, and has derivative everywhere positive or everywhere negative.

[PassageLaw](FPP3/PassageLaw.lean) proves integrability and transfers the law across probability spaces. [Example3D.example_model](../checks/lean/UseLower22.lean) instantiates the assumptions together using a smooth function of $1-\lVert x\rVert^2$ and $\sigma(z)=1+\pi/2+\arctan z$.

## Proof

* **Positive lower power.** A sequence with subpower fluctuations would reveal too little information about the medium. A signed sum of innovations [rules this out](FPP3/Prism/ContinuumLower.lean). See the [lower proof guide](docs/LowerGuide.md).
* **Numerical lower power.** [Failure of the new bound](FPP3/Slow/ContinuumSlow.lean) would give a limiting law with slow growth. A [count of possible inputs](FPP3/Relay/Count.lean) for local changes of the minimizing path [excludes this law](FPP3/Slots/Exclusion.lean). The [guide to the exponent](docs/Lower22.md) explains the factor $2^{19}$ and its role in the [proof](Proofs/LowerOneTwentySecond.lean).
* **Upper power.** Failure of every power below one third would yield a limiting field with a positive signed response. [Cancellation using delayed conditional weights](docs/DelayedCancellation.md) rules out this field. The [upper proof guide](docs/UpperGuide.md) follows the [construction](FPP3/Braids/ContinuumUpper.lean).

See the [original interval proof](docs/ContinuumInterval.md), [source map](docs/Dependencies.md), [approved statements](docs/Approval.md) and [model definitions](https://github.com/nitromannitol/FPP-variance/tree/95ee324efc21343ba0149ef092418dffaf728ace/IsotropicVariance/Statements).

## Checking

The [clean build and kernel replay](docs/replay-b7a1e5d.txt) cover all 2,545 modules at [b7a1e5d](https://github.com/scottnarmstrong/FPP-3d/tree/b7a1e5dac171ef5dc299a5d12dfdf42d3bbe2418/lean). The axiom check covered 10,125 named public declarations. The [additional checks](docs/client-b7a1e5d.txt) inspected 13,759 compiled entries and replayed the example. The [elaborated lower theorem](docs/lower22-type.txt) depends on `propext`, `Classical.choice` and `Quot.sound`.

The [earlier checks](docs/ReplayHistory.md) document previous milestones. The [toolchain](lean-toolchain) and [dependency](lakefile.toml) are pinned. The default `lake build FPP3` includes both implementations and public theorems.

From the `lean` directory of the full checkout, run

```sh
python3 scripts/check.py
python3 scripts/test_checks.py
python3 scripts/cached_build.py --deps /path/to/cached-packages --replay
```

The cache holds the pinned checkouts named `FPPVariance`, `mathlib` and their transitive packages with their Lake builds. The scripts check the revisions and tracked files. They trust the installed Lean toolchain and external compiled dependencies.

The last command rebuilds project modules one at a time, compares both pairs of declarations with the approved propositions and replays the project modules in batches of at most 16. It checks named public declarations with `#print axioms`. The [object reader](../checks/lean/ReadModules.lean) inspects private declarations and imports, and the [dependency check](scripts/inspect_modules.py) traces the lower proof. Finally, the standalone example compiles and passes through the same kernel checker. The example and reader are outside the production library.

```text
DRAFT_ANCHORS: 0
UNREGISTERED_SORRIES: 0
DRAFT_IMPORT_VIOLATIONS: 0
SEALED_THIS_TURN: 1 FPP3.fluctuation_lower_one_twenty_second
```

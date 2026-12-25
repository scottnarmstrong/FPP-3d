# Continuum first-passage percolation in three dimensions

Let $a(n,e)=\sqrt{\mathrm{Var}(T(0,ne))}$. The [growth theorem `FPP3.sharper_growth`](FPP3/Growth/CommonAxis.lean) gives universal $c,\varepsilon>0$. In each smooth isotropic Gaussian model there is a threshold $M\ge1$ such that for every pair of real distances $n\ge m\ge M$ and every two unit vectors $g,e$, one has $a(m,e)>0$ and

$$
c(n/m)^{25/549+\varepsilon}
\le \frac{a(n,g)}{a(m,e)}
\le c^{-1}(n/m)^{1/3-\varepsilon}.
$$

The [absolute bounds](../checks/lean/UseSharper.lean) follow by fixing $m$ and absorbing the two prefactors. A universal $\delta>0$ works in

$$
n^{25/549+\delta}\le a(n,e)\le n^{1/3-\delta}
$$

for all sufficiently large $n$. The threshold can depend on the model. The number $25/549$ exceeds $1/22$ by $1/12078$. The proof supplies no numerical value for either further improvement.

The [sharper proof](docs/Sharper.md) strengthens the [frozen comparison](Frozen/FluctuationGrowth.lean) with lower endpoint $50/1099$. The estimates leave open whether $\log a(n,e)/\log n$ converges. The value $7/29$ remains conjectural. All theorems here concern the continuum metric.

The [midpoint test](docs/Orbit.md) gives an equivalent question using only mean times. Let $b(n)=2\mathbb E T(0,ne)-\mathbb E T(0,2ne)$. The average of $\log_2(b(2^{j+1})/b(2^j))$ has a limit exactly when the ordinary exponent exists. The [conditional examples](../checks/lean/UseOrbit.lean) show what would establish $7/29$. Both hypotheses remain open.

Three geodesics run from the vertices of a triangle to a common destination at time one. The [signed area identity](docs/Area.md) says that at time $1-h$ the mean signed area of their triangle is exactly $h^2$ times the original area. The [three-path test](FPP3/Area/Index.lean) connects the chance that the three paths remain disjoint to the upper growth index. The stronger powers in the [example](../checks/lean/UseArea.lean) are conditional.

## Model

The space `IsotropicVariance.Pt 2` is a line times a plane with the Euclidean norm. Passage time is the infimum over rectifiable curves of the arclength integral of $\sigma(f*\mathcal W)$, with $\mathcal W$ white noise. The kernel $f$ is smooth, radial, nonnegative, supported in the unit ball and of positive integral. The response $\sigma$ is bounded above and bounded away from zero, twice continuously differentiable with bounded first and second derivatives, and has derivative everywhere positive or everywhere negative.

[PassageLaw](FPP3/PassageLaw.lean) proves integrability and transfers the law across probability spaces. [Example3D.example_model](../checks/lean/UseLower22.lean) instantiates the assumptions together using a smooth function of $1-\lVert x\rVert^2$ and $\sigma(z)=1+\pi/2+\arctan z$.

## Proof

* **Positive lower power.** A sequence with subpower fluctuations would reveal too little information about the medium. A signed sum of innovations [rules this out](FPP3/Prism/ContinuumLower.lean). See the [lower proof guide](docs/LowerGuide.md).
* **Numerical lower power.** [Failure of the $1/22$ bound](FPP3/Slow/ContinuumSlow.lean) would give a limiting law with slow growth. A [count of possible inputs](FPP3/Relay/Count.lean) for local changes of the minimizing path [excludes this law](FPP3/Slots/Exclusion.lean). The [guide to the exponent](docs/Lower22.md) explains the factor $2^{19}$ and its role in the [proof](Proofs/LowerOneTwentySecond.lean).
* **Upper power.** Failure of every power below one third would yield a limiting field with a positive signed response. [Cancellation using delayed conditional weights](docs/DelayedCancellation.md) rules out this field. The [upper proof guide](docs/UpperGuide.md) follows the [construction](FPP3/Braids/ContinuumUpper.lean).

* **Comparison at two distances.** The [comparison proof](docs/Growth.md) rules out slow growth on a bounded range of larger distances and growth near the critical power on a bounded range of smaller ones. [CommonAxis](FPP3/Growth/CommonAxis.lean) makes both estimates uniform. The [implementation](Proofs/FluctuationGrowth.lean) transfers them to the probability space in the theorem.
* **Subsequential limits.** [Compactness](docs/Scaling.md) gives limits of the field of costs with both times and endpoints free. The [directed laws](docs/Directed.md) obey composition, have unique geodesics between each fixed pair of endpoints almost surely and quantify the expected saving from choosing the midpoint. The [growth indices](docs/Indices.md) are realized by possibly different limiting laws.

The [original interval](Frozen/FluctuationInterval.lean) and [separate bound with exponent $1/22$](Frozen/LowerOneTwentySecond.lean) remain available. A [first example](../checks/lean/UseLower22.lean) combines them and proves the corresponding lower bound $n^{1/11}$ on the variance. A [geometric example](../checks/lean/UseDirected.lean) concerns the transverse scale in the original metric.

See the [source map](docs/Dependencies.md), [approved statements](docs/Approval.md) and [model definitions](https://github.com/nitromannitol/FPP-variance/tree/95ee324efc21343ba0149ef092418dffaf728ace/IsotropicVariance/Statements).

## Checking

The [stronger comparison checks](docs/SharperCheck.md) cover 2,770 modules with 216,975 source lines and 10,960 named public declarations. All 201 modules affected by the new estimate were rebuilt and replayed. The remaining compiled modules came from the preceding verification. Both [external kernel checks](docs/external-fe8421f.txt) passed on the same export, including the stronger comparison at its separately elaborated type.

The [verification record](docs/ReplayHistory.md) explains the [clean baseline](docs/replay-b7a1e5d.txt), the [comparison build](docs/replay-fce5428.txt), the [existence criteria](docs/replay-0610c64.txt), the [area proof](docs/replay-94e248a.txt) and the [independent kernel checks](docs/external-94e248a.txt) of the exported proofs. At [94e248a](https://github.com/scottnarmstrong/FPP-3d/tree/94e248a0d58e4e985486acdd6ee32dcb6a825886/lean), 2,770 production modules contain 215,862 source lines, counting blanks and comments. The axiom audit checked 10,958 named public declarations. Their dependencies are contained in `propext`, `Classical.choice` and `Quot.sound`.

The [toolchain](lean-toolchain) and [dependency](lakefile.toml) are pinned. The default `lake build FPP3` includes all three public theorems and their implementations. From the `lean` directory of the full checkout, run

```sh
python3 scripts/check.py
python3 scripts/test_checks.py
python3 ../checks/tariff.py
python3 ../checks/reweight.py
python3 scripts/cached_build.py --deps /path/to/cached-packages --replay --cross-check
```

The cache holds the pinned checkouts named `FPPVariance`, `mathlib` and their transitive packages with their Lake builds. The scripts check the revisions and tracked files. They trust the installed Lean toolchain and external compiled dependencies.

The last command rebuilds project modules one at a time, compares the public theorems and their implementations with the separately elaborated approved propositions, audits axioms and replays local modules in batches of at most 16. The [object reader](../checks/lean/ReadModules.lean) inspects private declarations and imports. The [dependency check](scripts/inspect_modules.py) traces the lower, comparison and sheet proofs. All six standalone examples also pass through the kernel checker, including the [stronger absolute bounds](../checks/lean/UseSharper.lean).

The optional `--cross-check` step exports the public proofs, their statements and selected internal results. It requires `leanexport`, `con-ron` and `nanoda_bin` in the toolchain's binary directory. Both external checkers receive the same export, including all proof dependencies.

```text
DRAFT_ANCHORS: 0
UNREGISTERED_SORRIES: 0
DRAFT_IMPORT_VIOLATIONS: 0
SEALED_THIS_TURN: 2 FPP3.fluctuation_lower_one_twenty_second FPP3.fluctuation_growth
```

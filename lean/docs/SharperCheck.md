# Verification of the stronger comparison

The new result is [FPP3.sharper_growth](../FPP3/Growth/CommonAxis.lean), an ordinary theorem in the project. Its type changes only $50/1099$ to $25/549$ in [FPP3.fluctuation_growth](../Frozen/FluctuationGrowth.lean). The registered statement, its implementing file, the [manifest](../manifests/anchors.json) and the [approved source](GrowthSource.md) are unchanged. The stronger lower endpoint follows from the [488-row estimate](Sharper.md).

## Statement

The model is [Relays, lines 73–91](../../papers/relays-v1/relays.tex#L73-L91) at revision 4de481e83e514d4b7f264f87dbce093fdf7f633f. The [comparison statement](GrowthSource.md) specifies quantifiers and directions. The row numbers below refer to the order of the outer data and hypotheses in both the strengthened and the sealed comparisons.

| Position | Binder or premise | Role | Source |
|---|---|---|---|
| 1 | $\Omega$ at an arbitrary universe | Typing | Comparison, any probability space |
| 2 | Measurable space on $\Omega$ | Typing | Comparison, any probability space |
| 3 | Measure $P$ on $\Omega$ | Typing | Comparison, any probability space |
| 4 | $P$ is a probability measure | Source | Comparison, any probability space |
| 5 | $W$ maps into distributions on Euclidean three-space | Typing | Relays, model |
| 6 | $W$ is measurable and its evaluation at each test function has the prescribed centered Gaussian law | Source | Relays, white noise |
| 7 | $f$ is a smooth compactly supported real test function | Source | Relays, kernel |
| 8 | $f$ is nonnegative | Source | Relays, kernel |
| 9 | Equal norms give equal values of $f$ | Source | Relays, kernel |
| 10 | Support within the closed unit ball | Source | Relays, kernel |
| 11 | Strictly positive integral of $f$ | Source | Relays, kernel |
| 12 | $\sigma$ maps reals to reals | Typing | Relays, response |
| 13 | $\sigma$ is twice continuously differentiable | Source | Relays, response |
| 14 | A positive lower bound and finite upper bound hold everywhere | Source | Relays, response |
| 15 | One finite bound controls both absolute derivatives everywhere | Source | Relays, response |
| 16 | Either the derivative is everywhere positive or it is everywhere negative | Source | Relays, response |
| 17 | $m$ is real | Typing | Comparison, distances |
| 18 | $M\le m$ | Source | Comparison, distances |
| 19 | $n$ is real | Typing | Comparison, distances |
| 20 | $m\le n$ | Source | Comparison, distances |
| 21 | $e$ is a vector in three-space | Typing | Comparison, directions |
| 22 | $\lVert e\rVert=1$ | Source | Comparison, directions |
| 23 | $g$ is a vector in three-space | Typing | Comparison, directions |
| 24 | $\lVert g\rVert=1$ | Source | Comparison, directions |

There are 15 source and 9 typing entries, with zero standing, ruled or excess entries. The inequalities defining the bounds on the response include their own existential constants. The witnesses $\varepsilon,c>0$ precede all 24 entries. Only the threshold $M\ge1$ comes between entries 16 and 17. Both distances may equal it and the directions may differ. The result asserts strict positivity of the denominator and the two bounds on the ratio with the same $c,\varepsilon$.

All definitions of the random metric in these types are external and pinned. In [the variance library](https://github.com/nitromannitol/FPP-variance/tree/95ee324efc21343ba0149ef092418dffaf728ace/IsotropicVariance/Statements), `Pt 2` is the Euclidean product of a real line and a two-dimensional space. White noise has evaluation variance $\int\varphi^2$ and the density at $x$ is $\sigma(W(f(x-\cdot)))$. Passage time takes the infimum of integrals with respect to arclength over rectifiable curves with the prescribed endpoints. The positive lower bound and bounded response ensure the nonnegative integral and its real conversion have the stated meaning. Each fluctuation is the real square root of the variance under $P$.

## Checks on 24–25 December 2026

The proof used Lean 4.35.0-rc2, commit 11acb17ec6b07a8f9e9173e6845197929540936b. Relative to the [area build](ReplayHistory.md), 32 production sources changed. Compilation and kernel replay covered all 201 affected modules, including dependents. The other 2,569 bundles were reused. On recovery, all 2,770 object bundles matched their recorded digests. The changed sources matched the build records, and both the compilation and replay digests matched for the 201 modules.

* The [source checks](../scripts/check.py) and eight tests passed. The sealed declaration and implementation recovered their pinned hashes. The original 185 weights and all 488 new rows passed the separate integer tests.
* The [type check](../scripts/cached_build.py) elaborated both propositions from the pinned declaration with its original model imports, then checked the exact constants at a free universe variable. It checked the sealed theorem and provider against the original type, and the stronger theorem against the new type.
* The [object reader](../scripts/inspect_modules.py) matched imports to all 2,770 sources and inspected 14,949 entries. No logical references to the three compiler recursion helpers, new axioms or admitted proofs were found. Both comparisons use the stronger axis result. The check traces the stronger theorem through the tariff table, the two finite obstructions and the change to arbitrary directions.
* The axiom report covered all 10,960 named public declarations. The stronger comparison and its [single-distance application](../../checks/lean/UseSharper.lean) each use only `propext`, `Classical.choice` and `Quot.sound`. The application compiled and passed kernel replay again on recovery.

## Independent kernel checks on 25 December 2026

The [external verification log](external-fe8421f.txt) covers the Lean proof sources at [fe8421f](https://github.com/scottnarmstrong/FPP-3d/tree/fe8421fc7ecf6090c57b3408e768a68367aa4731/lean/FPP3), Git tree `37418e6cd319d3bd78bb9ceb94c8f24f2288f97b` for `lean/FPP3`. The [export check](../scripts/cross_check.py) includes the three registered theorems with their providers, the stronger theorem and the listed internal results with all transitive proof dependencies. The stronger theorem has a direct proof. The exported type check uses that constant alone as the proof of the separately elaborated proposition `FPP3.sharperGrowthType` at a free universe variable.

On the same 957,050,752-byte export, con-ron accepted 84,351 declarations in verified mode and NanoDa checked 86,674 declarations without errors. The log records the tool and export hashes, the three permitted axioms and the handling of the built-in `Lean.Syntax` block by con-ron. The export hash was checked again after each run. All 2,770 compiled fingerprints and all production sources were checked before and after the export and verification.

The [standard verification commands](../README.md#checking) include these checks on a fresh build. The recovery run used the existing checked objects and the project checker functions. It did not repeat the clean build.

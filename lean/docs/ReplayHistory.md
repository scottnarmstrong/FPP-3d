# Lean verification runs

## Stronger lower endpoint

The [stronger comparison](SharperCheck.md) uses the proof sources at [fe8421f](https://github.com/scottnarmstrong/FPP-3d/tree/fe8421fc7ecf6090c57b3408e768a68367aa4731/lean/FPP3). The incremental check covered all 201 affected modules by compilation and kernel replay and reused the other 2,569 bundles. The [external run](external-fe8421f.txt) checked the stronger theorem at its separately elaborated type alongside all three registered theorems and their implementations. On the same export, con-ron accepted 84,351 declarations and NanoDa checked 86,674 with no errors.

## Signed area and three disjoint paths

The [area results](Area.md) are internal theorems at [94e248a](https://github.com/scottnarmstrong/FPP-3d/tree/94e248a0d58e4e985486acdd6ee32dcb6a825886/lean), Git tree `8724921035ab194209d0f94fe68c8feaca704741`. The [verification log](replay-94e248a.txt) records compilation of the 17 new modules and kernel replay in two batches. All 2,753 earlier modules had unchanged sources, transitive sources and compiled fingerprints. The comparison covered 3,043 archived files.

* The axiom audit checked 10,958 named public declarations. Inspection of the compiled files covered 14,942 entries including private and generated declarations. The tests trace the proofs through the Borel choice, the tilted minima, the reflection, the agreement of paths and the choice of a limiting law with the upper index.
* All five clients passed kernel replay. The [path example](../../checks/lean/UseArea.lean) checks four conditional upper bounds. The three sealed statements are unchanged.
* The [external checks](external-94e248a.txt) include the continuum triangle theorem, the index test and the three sealed theorems with their implementations. On the same export, con-ron accepted 84,339 declarations and NanoDa checked 86,662 with no errors. The note below on the built-in treatment of `Lean.Syntax` applies here too. This run used the same toolchain and external compiled dependencies.

## Existence criteria

The [midpoint and sheet results](Orbit.md) are internal theorems at [0610c64](https://github.com/scottnarmstrong/FPP-3d/tree/0610c643b8d7e8bbca8bddb928f8784aad43e3bc/lean), Git tree `6f69da6f4d1d8a0747d46da486467400abf56231`. The [verification log](replay-0610c64.txt) records a rebuild of all 50 new modules and their kernel replay in four batches. All 2,703 earlier modules had unchanged sources, transitive sources and compiled fingerprints. The comparison covered 3,022 archived files.

* The axiom audit checked 10,886 named public declarations. Inspection of the compiled files covered 14,845 entries including private and generated declarations. The tests trace the new proofs through the independent joining operation, the change of scale, the test on a common finite grid and the extremal pair of laws.
* All four clients passed kernel replay. The [new client](../../checks/lean/UseOrbit.lean) displays the open assumptions for two predictions of $7/29$. No change was made to any of the three sealed theorems or their approved types.
* The [external checks](external-0610c64.txt) covered all three theorems and their implementations at the approved types, plus the [additional results](../scripts/cross_check.py) and their transitive proofs. On the same export, con-ron accepted 84,223 declarations and NanoDa checked 86,546 with no errors. The previous note on the built-in treatment of `Lean.Syntax` applies here too. This run used the same toolchain and external compiled dependencies.

## Comparison at two distances

The [growth theorem](../Frozen/FluctuationGrowth.lean) was sealed at [fce5428](https://github.com/scottnarmstrong/FPP-3d/tree/fce54285b5cf367e02f833b11d40772a2c90f77d/lean), Git tree `51393a6ac8df8bb7bbfc116c0238efe35f623f56`. The [verification log](replay-fce5428.txt) reports the incremental build over the previous clean run. At the end of replay, 2,966 archived files matched this tree.

* Of 2,703 local modules, 158 were new and 89 had changed. The 276 rebuilt modules include all transitively affected imports. All 276 passed kernel replay in 18 batches. For each of 2,427 reused modules the source, transitive sources and compiled fingerprints agreed with the fresh run of [b7a1e5d](replay-b7a1e5d.txt).
* All three public theorems and their implementations type-checked against the independently elaborated approved specifications. The [negative tests](../scripts/test_checks.py) passed, as did the [integer checks of all 185 weights](../../checks/reweight.py). The unused simplification rule from the previous build was removed.
* The joint check covered 10,676 named public declarations. Their axiom dependencies were contained in `propext`, `Classical.choice` and `Quot.sound`. Inspection of the compiled files covered 14,549 entries, including private and generated declarations. None of the logical declarations refer to the three compiler-generated recursion helpers. The compiled imports matched all sources and the required intermediate proofs occurred in the logical dependencies.
* The [example model](../../checks/lean/UseLower22.lean), [absolute power estimates](../../checks/lean/UseGrowth.lean) and [geometric example](../../checks/lean/UseDirected.lean) were compiled and replayed separately.

A separate reviewer checked the source, the specification and the recorded evidence. The run used the pinned Lean toolchain and external compiled dependencies.

### Checking the proof terms outside Lean

The [export log](external-fce5428.txt) gives the binary and export hashes and the checks by con-ron and NanoDa. The [export script](../scripts/cross_check.py) includes the approved types, all six public and provider proofs and selected internal results. Both external kernels receive the same file with their transitive proof dependencies. The exported declarations need only the three standard axioms above. Con-ron accepted 83,915 records. NanoDa accepted 86,234 declarations.

The statement check uses a witness whose entire proof is the original theorem instantiated at a free universe variable, with the separately elaborated proposition as its required type. This lets the kernels check definitional equality. An earlier check tried to compare export node numbers, which can differ even for definitionally equal expressions. In particular, anonymous instance names and auxiliary proofs introduced by elaboration can differ. These checks address the formal declarations. Whether the definitions and hypotheses capture the intended model is a separate question.

## The power 1/22

[Revision b7a1e5d](https://github.com/scottnarmstrong/FPP-3d/tree/b7a1e5dac171ef5dc299a5d12dfdf42d3bbe2418/lean) gives the separate $1/22$ result. The [clean build and replay](replay-b7a1e5d.txt) cover all 2,545 local modules in Git tree `6fca3c1bbc27e4b348c1b601c443ba9ded686823`. The build started from an archive of that tree with no previous project objects. After a restart at 21 modules, the driver checked the completed objects against their recorded digests and continued in the same archive. The driver checked all 2,785 archived files against Git again at the end. Kernel replay passed in 160 batches.

[The type report](lower22-type.txt) gives the precise lower-bound statement. The axiom audit checked 10,125 named public declarations. Their dependencies are contained in `propext`, `Classical.choice` and `Quot.sound`. The compiler emitted one warning about an unused simplification rule in `FPP3/Track/BlocksIndep.lean`. The [additional checks](client-b7a1e5d.txt) inspected 13,759 entries in the compiled modules, including generated and private declarations. The lower theorem imports 2,205 local modules transitively, counting its own module. Three partial recursion helpers generated by the compiler have no references from the logical declarations. Lean's kernel replay omits these helpers.

A separate reviewer compared the approved file and the mathematical source with the implementation and checked the recorded evidence. The review used the logs and archived files. The [standalone example](../../checks/lean/UseLower22.lean) also passed kernel replay on the newly built objects.

The [supplementary external checks](external-b7a1e5d.txt) exported both approved propositions and the four public and provider proofs with their dependencies. Con-ron accepted 83,146 records. The initial parser stopped on a notice about generated records for Lean syntax. After reviewing that notice, the checker accepts it explicitly. NanoDa ran separately on the identical export and accepted 85,461 declarations. The tools count generated records differently.

## The original interval

The [interval theorem](../Frozen/FluctuationInterval.lean) was first sealed at
[5cdf7ac](https://github.com/scottnarmstrong/FPP-3d/tree/5cdf7ac1d9fdc8ada0e5bd74cfa726639cec8029/lean).
The [fresh build and replay log](replay-5cdf7ac.txt) records compilation
of 2,292 local modules and kernel replay in 144 batches. The audit checked
the axioms of 8,890 named public declarations. The [type report](interval-type.txt)
lists the three standard axioms for the interval theorem.

On 2026-12-15 a clean compile of the
production library at [6ba4961](https://github.com/scottnarmstrong/FPP-3d/tree/6ba4961bcb5538511e622fd877892427995a49c7/lean)
passed [full kernel replay](replay-6ba4961.txt) of all 807 local
modules, including the positive lower power and the earlier subdiffusive upper power. The log combines successful
batches of at most 16 modules. After interruptions by signal 15, unfinished
modules and batches were restarted in the same clean archive. All 892 source
and project files matched the pinned revision after replay. The 3,187
public declarations checked used at most `propext`, `Classical.choice`
and `Quot.sound`. Earlier replays covered [533 modules](replay-67eaa1d.txt),
[222 modules](replay-78eae73.txt) and [118 modules](replay-98f0740.txt).
At [d14413b](https://github.com/scottnarmstrong/FPP-3d/tree/d14413bc2835f86bfab7ceea5f79643483edcfe8/lean)
the [joint check](replay-d14413b.txt) imported 1,227 modules and
checked the axioms of 4,405 public declarations together. For the 807 modules
above, both the sources and the fingerprints of the compiled files matched
the earlier replay. All 420 additional modules compiled and passed kernel
replay, including the renamed declarations in the upper-bound branch.
The static check now rejects duplicate names across branches.

The next [joint check](replay-de23b6e.txt) at
[de23b6e](https://github.com/scottnarmstrong/FPP-3d/tree/de23b6ea648a7670c5d915bab355baf90fed5144/lean)
covers the reduction to signed covariances. The 1,227 previous sources
and compiled fingerprints matched. All 365 additional modules compiled
and passed kernel replay. A single import of all 1,592 modules checked
the axiom dependencies of 6,326 declarations.

The [joint check](replay-a2cf16c.txt) at
[a2cf16c](https://github.com/scottnarmstrong/FPP-3d/tree/a2cf16cd0046bd0ff74b25abfe7d3b49a0251f8a/lean)
covers conditional forcing of a confined crossing. It matched the 1,592
previous sources and compiled fingerprints, then compiled and replayed
379 additional modules. A single import of all 1,971 modules checked
the axiom dependencies of 7,757 declarations, including `FPP3.ready_rows`.

# Approved statements

The author gave standing approval for all Lean statements on 16 December
2026 at 19:48:21 UTC. The project still records precise hypotheses and
conclusions, checks them against their mathematical sources, and verifies
the proof against a separately elaborated statement. The approvals below
predate that standing instruction.

## The original interval

The author approved the full type, carriers and imports of
`FPP3.fluctuation_interval` at 2026-12-14 17:34:51 UTC.
The coordinating agent compared the term independently against the two
source statements and the pinned definitions. This review concerns the
statement only.

The [manifest](../manifests/anchors.json) binds the proof boundary, the
exact export, the intended provider and the approved probe digest. The
`abi_sha256` here hashes every byte except the literal provisional body
`by sorry`. The two companion hashes separately bind the bytes preceding
and following that body. All meaning-carrying definitions in the
approved type are external to this package, pinned by the
[Lake configuration](../lakefile.toml) and the [toolchain](../lean-toolchain).

### Seal

The [sealed file](../Frozen/FluctuationInterval.lean) adds one private import for the registered provider and replaces the provisional body with `by exact FPP3.Proofs.fluctuation_interval`. The [guard](../scripts/check.py) pins both complete files. Reversing just these two edits must recover the [approved file](https://github.com/scottnarmstrong/FPP-3d/blob/eeccecc4cba361c3f624f49bd8965788c12c2d8e/lean/Frozen/FluctuationInterval.lean) byte for byte, including the original SHA-256 digest and all three hashes in the manifest.

The [type comparison](../scripts/cached_build.py) elaborates the approved proposition separately with just the original imports. It then checks the implementation and the sealed export against this proposition and checks the lower and upper theorems against the corresponding parts of the statement. The [axiom report](interval-type.txt) gives the elaborated theorem. No provisional proof is loaded during this process.

The approved file has SHA-256 `4d77bc0720df5e86b2637181a45a7e106e0ea6e92834b47123358f5ca40c4f8b`. The sealed file has SHA-256 `d4a8252e19e2312b8fe59770ca37470c069cac20f7b61e49f881eb09e69c725f`.

## Separate lower bound with exponent 1/22

The author approved the [exact declaration](../Frozen/LowerOneTwentySecond.lean) and proof route on 16 December 2026 at 14:01:58 UTC. The approved SHA-256 is `b04e563bdde69c4ff2a18e9cdd1f21100f73714f00cf8c94f2e2bafed24c5704`. Its target is the eventual lower inequality with coefficient one, a consequence of the stronger [two-scale assertion in Relays](../../papers/relays-v1/relays.tex#L73-L91). The numerical power has no bearing on the upper slack in the interval theorem.

The statement review checked the exact text against the source, the model definitions and the author's choice of conclusion. The sample space, measurable structure and measure are typing data. The probability law, white noise, smoothing kernel and response function have the same assumptions as in the original theorem. The threshold may depend on the model. It precedes the quantifiers over real lengths and directions. The assertion has no additional assumptions on moments, limiting fields or changes of paths.

The [public theorem](../Frozen/LowerOneTwentySecond.lean) adds one private import and replaces the provisional body with `by exact FPP3.Proofs.fluctuation_lower_one_twenty_second`. Reversing precisely these edits recovers the [approved file](https://github.com/scottnarmstrong/FPP-3d/blob/31b14c1f7dd491bdba2185b92b025e15dd4e0866/lean/Frozen/LowerOneTwentySecond.lean) byte for byte. The sealed SHA-256 is `46237edca003f292b83eb4cbee3f331775b8da83b3557b399b3ff41b27da2bee`.

The [implementation](../Proofs/LowerOneTwentySecond.lean) has SHA-256 `85d1e74bce9983eb8d0a6253fbf39c86f31ac7467c8f16ff33a427c562d8fb11`. The [type check](../scripts/cached_build.py) elaborates the approved proposition in isolation from the proof imports and checks the public theorem and implementation at an arbitrary universe level. The [proof map](Lower22.md) follows the argument from the original metric to the count.

## Uniform comparison at two distances

The author approved the [universal statement](GrowthSignature.txt) on 16 December 2026 at 18:50:34 UTC. It superseded the earlier proposal allowing the power gap and multiplier to vary with the model. The [mathematical statement and proof outline](GrowthSource.md) describe the extension of the argument of [Relays, lines 73–91](../../papers/relays-v1/relays.tex#L73-L91) to the stronger lower power and uniform constants. The time threshold alone depends on the model. The estimates hold for all real distances above the threshold and for the two directions chosen independently. The [growth guide](Growth.md) gives the arithmetic and the uniformity argument.

The SHA-256 of the [approved file](https://github.com/scottnarmstrong/FPP-3d/blob/1d85aaffa81fdedd9672cd4fdad4bca2788caef3/lean/Frozen/FluctuationGrowth.lean) is `acbc4252c51f599e30c9e8ac0042cde9f71284553e97ff8a4bcd4232223841b9`. The [public file](../Frozen/FluctuationGrowth.lean) adds one private import and replaces the provisional body with `by exact FPP3.Proofs.fluctuation_growth`. Reversing these edits recovers the approved file byte for byte.

The sealed SHA-256 is `c7c8aa5a08665f27bbe5926d07f31adfb3016060f4325976248a3d02f339e2aa`. The [provider](../Proofs/FluctuationGrowth.lean) has SHA-256 `ead91ff9352333193708deb6bb01158446f5bf2afb71853b8adad99e434d3102`. Both declarations passed the isolated type check. The [record of verification](ReplayHistory.md) gives the evidence and scope of the additional checks.

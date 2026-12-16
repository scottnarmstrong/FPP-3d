# Approved statement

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

## Seal

The [sealed file](../Frozen/FluctuationInterval.lean) adds one private import for the registered provider and replaces the provisional body with `by exact FPP3.Proofs.fluctuation_interval`. The [guard](../scripts/check.py) pins both complete files. Reversing just these two edits must recover the [approved file](https://github.com/scottnarmstrong/FPP-3d/blob/eeccecc4cba361c3f624f49bd8965788c12c2d8e/lean/Frozen/FluctuationInterval.lean) byte for byte, including the original SHA-256 digest and all three hashes in the manifest.

The [type comparison](../scripts/cached_build.py) elaborates the approved proposition separately with just the original imports. It then checks the implementation and the sealed export against this proposition and checks the lower and upper theorems against the corresponding parts of the statement. The [axiom report](interval-type.txt) gives the elaborated theorem. No provisional proof is loaded during this process.

The approved file has SHA-256 `4d77bc0720df5e86b2637181a45a7e106e0ea6e92834b47123358f5ca40c4f8b`. The sealed file has SHA-256 `d4a8252e19e2312b8fe59770ca37470c069cac20f7b61e49f881eb09e69c725f`.

## Separate lower bound with exponent 1/22

The author approved the [exact declaration](../Frozen/LowerOneTwentySecond.lean) and proof route on 16 December 2026 at 14:01:58 UTC. The approved SHA-256 is `b04e563bdde69c4ff2a18e9cdd1f21100f73714f00cf8c94f2e2bafed24c5704`. Its target is the eventual lower inequality with coefficient one, a consequence of the stronger [two-scale assertion in Relays](../../papers/relays-v1/relays.tex#L73-L91). The numerical power has no bearing on the upper slack in the interval theorem.

The statement review checked the exact text against the source, the model definitions and the author's choice of conclusion. The sample space, measurable structure and measure are typing data. The probability law, white noise, smoothing kernel and response function have the same assumptions as in the original theorem. The threshold may depend on the model. It precedes the quantifiers over real lengths and directions. The assertion has no additional assumptions on moments, limiting fields or changes of paths.

This file currently has one provisional proof recorded in the manifest. The default library build and the production audit exclude it. The import guard rejects references to the draft and to its designated provider. The [proof map](Lower22.md) records work on the separate lemmas.

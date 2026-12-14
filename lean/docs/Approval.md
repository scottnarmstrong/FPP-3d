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

The current [guard](../scripts/check.py) pins the whole file and
prohibits production imports from the frozen directory or the reserved
provider. The approved prefix contains only the original model and
calculus imports. A future seal must check any new private provider
import against the approved expression, replay the dependencies and
recheck the axiom closure. The provider has yet to be constructed.

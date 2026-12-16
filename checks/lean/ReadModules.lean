module

import Lean.Environment
import Lean.Util.FoldConsts

/-! Inspect the most private part of each local object without running its initializers. -/

open Lean

private def examine (file : System.FilePath) : IO Unit := do
  let parts ← readModuleDataParts #[file, OLeanLevel.server.adjustFileName file,
                                   OLeanLevel.private.adjustFileName file]
  let some (md, _) := parts[2]? | throw <| IO.userError "missing private data"
  let some (api, _) := parts[0]? | throw <| IO.userError "missing public data"
  unless md.isModule && md.constNames == md.constants.map (·.name) do
    throw <| IO.userError s!"malformed module data in {file}"
  IO.println s!"M\t{file}\t{md.constants.size}"
  for imp in api.imports do
    IO.println s!"I\t{imp}"
  for ci in md.constants do
    let used := ci.getUsedConstantsAsSet
    if ci.isAxiom then
      throw <| IO.userError s!"unexpected declaration {ci.name} in {file}"
    let mut names : Array String := #[]
    for n in used do
      if n == `sorryAx || n == `Lean.ofReduceBool || n == `Lean.ofReduceNat then
        throw <| IO.userError s!"{ci.name} uses {n}"
      if n.getRoot == `FPP3 || n.getRoot == `_private then
        names := names.push n.toString
    let kind := if ci.isUnsafe then "U" else if ci.isPartial then "P" else "C"
    IO.println s!"{kind}\t{ci.name}\t{String.intercalate "\t" names.toList}"

public def main (files : List String) : IO Unit := do
  for f in files do
    examine f
  IO.println s!"OK\t{files.length}"

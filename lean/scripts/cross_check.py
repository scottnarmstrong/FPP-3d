"""Check the exact theorem types and their full transitive proofs in an external format."""

import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

from check import GROW_EXPORT, LOWER_EXPORT, check


# Each ApprovedType module was compiled with the model imports alone.
ROOTS = {
    "fluctuation_interval": ("FluctuationInterval", "ApprovedType", "approvedType"),
    LOWER_EXPORT: ("LowerOneTwentySecond", "ApprovedLowerType", "approvedLowerType"),
    GROW_EXPORT: ("FluctuationGrowth", "ApprovedGrowthType", "approvedGrowthType"),
    # This additional theorem has a direct proof and no frozen/provider pair.
    "sharper_growth": (None, "ApprovedGrowthType", "sharperGrowthType"),
}
INTERNAL = {
    "FPP3.common_axis_limits": "FPP3.Scaling.CommonLimits",
    "FPP3.SpaceTimeLimits.fixed_ratio": "FPP3.Indices.FixedRatio",
    "FPP3.SpaceTimeLimits.variance_tests": "FPP3.Indices.PowerTests",
    "FPP3.SpaceTimeLimits.geodesics": "FPP3.Directed.RegularLimits",
    "FPP3.SpaceTimeLimits.bias_dyadic": "FPP3.Indices.DyadicBias",
    "FPP3.SpaceTimeLimits.variance_dyadic": "FPP3.Indices.DyadicBias",
    "FPP3.SpaceTimeLimits.directed": "FPP3.Directed.DirectedLaw",
    "FPP3.SpaceTimeLimits.unique_geodesic": "FPP3.Directed.UniqueGeodesic",
    "FPP3.SpaceTimeLimits.gain_criterion": "FPP3.Directed.GainTests",
    "FPP3.SpaceTimeLimits.gain_extremes": "FPP3.Directed.GainTests",
    "FPP3.SpaceTimeLimits.mean_saving": "FPP3.Directed.MeanSaving",
    "FPP3.DirectedLaw.independent_copies": "FPP3.Directed.IndependentCopies",
    "FPP3.DirectedLaw.middle_product": "FPP3.Directed.MiddleLaw",
    "FPP3.DirectedLaw.positive_gain": "FPP3.Directed.LimitDetour",
    "FPP3.continuum_reversible": "FPP3.Directed.Reversible",
    "FPP3.transverse_lower": "FPP3.Directed.TransverseLower",
    "FPP3.transverse_upper": "FPP3.Directed.TransverseUpper",
    "FPP3.transverse_fluctuations": "FPP3.Directed.Transverse",
    "FPP3.midpoint_exponent_iff": "FPP3.Orbit.OrdinaryExponent",
    "FPP3.midpoint_ratio_exponent": "FPP3.Orbit.RatioExponent",
    "FPP3.continuum_window_test": "FPP3.Orbit.ContinuumTest",
    "FPP3.SpaceTimeLimits.self_similar": "FPP3.Orbit.SelfSimilar",
    "FPP3.SpaceTimeLimits.correction_criterion": "FPP3.Orbit.Corrections",
    "FPP3.SpaceTimeLimits.sheet_windows": "FPP3.Orbit.SheetWindows",
    "FPP3.SpaceTimeLimits.pair_criterion": "FPP3.Orbit.PairCriterion",
    "FPP3.SpaceTimeLimits.grid_bracket": "FPP3.Orbit.GridBracket",
    "FPP3.SpaceTimeLimits.narrow_test": "FPP3.Orbit.AdjustedRatio",
    "FPP3.seven_of_eight_sheet_turn": "FPP3.Orbit.EightSheets",
    "FPP3.broad_bracket": "FPP3.Orbit.Rates",
    "FPP3.seven_of_power": "FPP3.Orbit.Rates",
    "FPP3.SheetAncestors.reduce": "FPP3.Orbit.Ancestors",
    "FPP3.DirectedLaw.sheet_step": "FPP3.Orbit.UnitZoom",
    "FPP3.continuum_triangles": "FPP3.Area.Continuum",
    "FPP3.DirectedLaw.cutPoint_cross": "FPP3.Area.CrossMean",
    "FPP3.SpaceTimeLimits.signed_area": "FPP3.Area.Triangle",
    "FPP3.SpaceTimeLimits.three_disjoint": "FPP3.Area.Positive",
    "FPP3.SpaceTimeLimits.disjoint_in_disk": "FPP3.Area.Disk",
    "FPP3.SpaceTimeLimits.triple_index": "FPP3.Area.Index",
}
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
AXIOM_TYPES = {
    "axiom Classical.choice.{u} {α : Sort u} : Nonempty α → α",
    "axiom Quot.sound.{u} {α : Sort u} {r : α → α → Prop} {a b : α} : "
    "r a b → Eq (Quot.mk r a) (Quot.mk r b)",
    "axiom propext {a b : Prop} : Iff a b → Eq a b",
}


def fingerprint(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def agreements(roots):
    for theorem, (frozen, _, prop) in roots.items():
        yield "FPP3.audit_" + theorem, "FPP3." + prop, "FPP3." + theorem
        if frozen is not None:
            yield "FPP3.audit_provider_" + theorem, "FPP3." + prop, "FPP3.Proofs." + theorem


def add_agreements(out, binary, env):
    """The kernel must accept each bare theorem constant at the isolated proposition."""
    modules = ["FPP3.Growth.CommonAxis"]
    for frozen, spec, _ in ROOTS.values():
        if spec not in modules:
            modules.append(spec)
        if frozen is not None:
            modules.extend(["Frozen." + frozen, "Proofs." + frozen])
    src = out / "ApprovedAgreement.lean"
    source = "module\n" + "".join("public import " + m + "\n" for m in modules)
    source += "\npublic section\nuniverse u\n"
    for witness, target, proof in agreements(ROOTS):
        source += f"theorem {witness} : {target}.{{u}} := @{proof}.{{u}}\n"
    src.write_text(source)
    subprocess.run(["nice", "-n", "19", binary / "lean", "-j1", "-DautoImplicit=false",
                    "-DrelaxedAutoImplicit=false", "-R", out, "-o", src.with_suffix(".olean"), src],
                   env=env, check=True)
    env = dict(env, LEAN_PATH=str(out) + os.pathsep + env["LEAN_PATH"])
    replay = subprocess.check_output(["nice", "-n", "19", binary / "leanchecker",
                                      "-v", "ApprovedAgreement"], env=env, text=True)
    check(replay.splitlines() == ["replaying ApprovedAgreement"], "Type agreement replay failed")
    print("ApprovedAgreement built and replayed", flush=True)
    return env


def compare(data, roots, internal=()):
    """Check that the type comparisons pass without wrappers, argument changes or casts."""
    constants = {}
    params = {}
    identifiers = {0: ""}
    found = {}
    axioms = set()
    expected = {name for row in agreements(roots) for name in row}
    expected.update(internal)
    with data.open("rb") as f:
        meta = json.loads(next(f))["meta"]
        check(meta["lean"]["githash"] == "11acb17ec6b07a8f9e9173e6845197929540936b",
              "Unexpected exporter toolchain")
        print("Export format", meta["format"]["version"])
        for line in f:
            if not line.startswith((b'{"in":', b'{"axiom":', b'{"def":', b'{"thm":',
                                    b'{"const":', b'{"il":')):
                continue
            row = json.loads(line)
            if "in" in row:
                token = row.get("str", row.get("num"))
                parent = identifiers[token["pre"]]
                leaf = str(token["str"] if "str" in token else token["i"])
                check(row["in"] not in identifiers, "Duplicate identifier", row["in"])
                identifiers[row["in"]] = leaf if not parent else parent + "." + leaf
                continue
            if "const" in row:
                ref = row["const"]
                name = identifiers[ref["name"]]
                if name in expected:
                    check(row["ie"] not in constants, "Duplicate constant expression")
                    constants[row["ie"]] = (name, ref["us"])
                continue
            if "il" in row:
                if "param" in row:
                    check(row["il"] not in params, "Duplicate parameter level")
                    params[row["il"]] = row["param"]
                continue
            [(kind, decl)] = row.items()
            name = identifiers[decl["name"]]
            if kind == "axiom":
                axioms.add(name)
            if name in expected:
                check(name not in found, "Repeated export", name)
                found[name] = (kind, decl)
    check(axioms == AXIOMS, "Unexpected axioms", axioms)
    check(found.keys() == expected, "Missing declarations", expected - found.keys())
    print("Axioms in export:", ", ".join(sorted(axioms)))
    for name in internal:
        kind, proof = found[name]
        check(kind == "thm" and proof.get("type") is not None and proof.get("value") is not None,
              "Missing internal theorem proof", name)
        print("Additional theorem in export", name)
    for theorem, (frozen, _, prop) in roots.items():
        kind, spec = found["FPP3." + prop]
        check(kind == "def" and spec["safety"] == "safe", "Expected a type definition", prop)
        check(spec.get("value") is not None and len(spec["levelParams"]) == 1,
              "Invalid isolated proposition", prop)
        for prefix in (("FPP3.", "FPP3.Proofs.") if frozen is not None else ("FPP3.",)):
            name = prefix + theorem
            kind, proof = found[name]
            check(kind == "thm" and proof.get("value") is not None, "Missing proof", name)
            check(proof.get("type") == found["FPP3." + theorem][1]["type"] and
                  proof["levelParams"] == spec["levelParams"], "Different theorem type or levels", name)

    # Exporter node numbers can differ for definitionally equal expressions.
    # Require each audited theorem to be *the entire proof term* for the independently
    # compiled proposition, at a free universe variable. Both external checkers then
    # verify the required definitional equality in their own kernels.
    for witness, target, theorem in agreements(roots):
        kind, agreement = found[witness]
        levels = agreement["levelParams"]
        check(kind == "thm" and len(levels) == 1, "Invalid type comparison", witness)
        for key, name in (("type", target), ("value", theorem)):
            ref, us = constants.get(agreement.get(key), (None, []))
            check(ref == name and len(us) == 1 and params.get(us[0]) == levels[0],
                  "Expected a direct constant at the declared universe", name, witness)
        print("Direct use of", theorem, "at isolated type", target)


def run(out, binary, env):
    """Export the seals and isolated specifications. Check the same file twice."""
    modules = ["ApprovedAgreement"]
    targets = [name for name, _, _ in agreements(ROOTS)]
    modules.extend(sorted(set(INTERNAL.values())))
    targets.extend(INTERNAL)
    env = dict(env, LEAN_NUM_THREADS="1", RAYON_NUM_THREADS="1")
    for tool in ("leanexport", "con-ron", "nanoda_bin"):
        print(tool, "SHA256", fingerprint(binary / tool), flush=True)
    with tempfile.TemporaryDirectory(dir=out) as directory:
        env = add_agreements(Path(directory), binary, env)
        data = Path(directory) / "proofs.ndjson"
        with data.open("xb") as f:
            subprocess.run(["nice", "-n", "19", binary / "leanexport", *modules, "--", *targets],
                           stdout=f, env=env, check=True)
        check_export(data, Path(directory), binary, env)


CONRON_SYNTAX = (
    "con-ron: 1 inductive blocks modelled in-process: Lean.Syntax "
    "(30 generated records, checked by the fold as declarations and not counted as records of the file)"
)


def check_messages(tool, output):
    """Allow only the documented Lean.Syntax expansion and the three printed axiom types."""
    lines = [s for s in output.splitlines() if s]
    if tool == "con-ron":
        check(lines and re.fullmatch(r"con-ron: accepted [1-9]\d* declarations \(--verified\)",
                                     lines.pop()), "Missing verified acceptance")
        check(lines in ([], [CONRON_SYNTAX]), "Unexpected con-ron diagnostics", lines)
    else:
        check(tool == "nanoda_bin" and lines and
              re.fullmatch(r"Checked [1-9]\d* declarations with no errors", lines.pop()),
              "Missing NanoDa acceptance")
        check(sorted(lines) == sorted(AXIOM_TYPES), "Unexpected diagnostics or axiom statements")


def check_export(data, directory, binary, env):
    """Trace the direct type witnesses and submit the same byte stream to both checkers."""
    digest = fingerprint(data)
    print("Exported", data.stat().st_size, "bytes. SHA256", digest, flush=True)
    compare(data, ROOTS, INTERNAL)
    config = Path(directory) / "nanoda.json"
    config.write_text(json.dumps({
        "export_file_path": str(data.resolve()), "use_stdin": False,
        "permitted_axioms": sorted(AXIOMS), "unpermitted_axiom_hard_error": True,
        "pp_declars": [], "pp_to_stdout": True,
        "nat_extension": True, "string_extension": True, "print_success_message": True,
    }))
    for cmd in ([binary / "con-ron", "--verified", "--jobs=1", data],
                [binary / "nanoda_bin", config]):
        print("Checking with", cmd[0].name, flush=True)
        response = subprocess.run(["nice", "-n", "19", *cmd], env=env, text=True,
                                  stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        print(response.stdout, end="", flush=True)
        response.check_returncode()
        check_messages(cmd[0].name, response.stdout)
        check(fingerprint(data) == digest, "Export contents changed")

#!/usr/bin/env python3
"""Check all production sources against previously built read-only Lean packages.

Run from lean/ after selecting the matching toolchain. This script never
downloads or rebuilds any dependency and serializes the local compiles.
"""
from argparse import ArgumentParser
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

sys.dont_write_bytecode = True
from check import (ROOT, LOWER_EXPORT, GROW_EXPORT, anchor, approved, approved_lower,
                   approved_growth, check, modules, public_names)
import inspect_modules


FPP_VARIANCE = "95ee324efc21343ba0149ef092418dffaf728ace"
MATHLIB = "065356127b1dc0016f66b7283ce0ce2c4055aa55"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def cache_paths(deps):
    source = deps / "FPPVariance"
    revision = {"FPPVariance": FPP_VARIANCE}
    for req in json.loads((source / "lake-manifest.json").read_text())["packages"]:
        revision[req["name"]] = req["rev"]
    check(revision["mathlib"] == MATHLIB, "Unexpected mathlib revision")
    paths = []
    for package, rev in revision.items():
        p = deps / package
        head = subprocess.check_output(["git", "-C", str(p), "rev-parse", "HEAD"], text=True).strip()
        check(head == rev, "Dependency mismatch", p, head)
        subprocess.run(["git", "-C", str(p), "diff", "--no-ext-diff", "--quiet", "HEAD", "--"],
                       check=True)
        build = (p / ".lake/build/lib/lean").resolve()
        if package == "Cli" and not build.is_dir():
            continue  # Lake command-line programs only
        check(build.is_dir(), "No cached build of", package)
        paths.append(str(build))
    return paths


def check_lower_type(out, lean, env):
    """Compare both numerical lower theorems with the exact original proposition."""
    header, rest = approved_lower().decode().split("theorem " + LOWER_EXPORT + " : ")
    statement, _ = rest.split(" := by sorry")
    check(statement.endswith("n ^ ((1 : ℝ) / 22) ≤ Real.sqrt (variance T P)"),
          "Unexpected numerical lower bound")
    spec = out / "ApprovedLowerType.lean"
    spec.write_text(header + "@[expose] def approvedLowerType : Prop := " + statement +
                    "\n\nend FPP3\n")
    subprocess.run([*lean, "-R", out, "-o", out / "ApprovedLowerType.olean", spec], env=env, check=True)
    probe = out / "LowerTypeCheck.lean"
    imports = ("import ApprovedLowerType\nimport Frozen.LowerOneTwentySecond\n"
               "import Proofs.LowerOneTwentySecond\n")
    probe.write_text(header.replace("module\n", "module\n" + imports, 1)
                     + "universe u\n"
                     + "example : approvedLowerType.{u} := @Proofs." + LOWER_EXPORT + ".{u}\n"
                     + "example : approvedLowerType.{u} := @" + LOWER_EXPORT + ".{u}\n\nend FPP3\n")
    subprocess.run([*lean, probe], env=env, check=True)
    print("Both 1/22 theorems match the separately elaborated approved type.")


def check_growth_type(out, lean, env):
    """Make sure both constants precede the model and both exponents share the same slack."""
    header, rest = approved_growth().decode().split("theorem " + GROW_EXPORT + " : ")
    statement, _ = rest.split(" := by sorry")
    check(statement.startswith("∃ ε c : ℝ, 0 < ε ∧ 0 < c ∧\n    ∀ {Ω : Type*}") and
          "0 < A ∧ c * (n / m) ^ ((50 : ℝ) / 1099 + ε) ≤ B / A ∧" in statement and
          statement.endswith("B / A ≤ c⁻¹ * (n / m) ^ ((1 : ℝ) / 3 - ε)"),
          "Unexpected power comparison")
    # Keep both the sealed type and the stronger, non-frozen type under test.
    # The latter differs only in the lower exponent.
    old_power = "(50 : ℝ) / 1099"
    check(statement.count(old_power) == 1, "Ambiguous lower exponent")
    sharper = statement.replace(old_power, "(25 : ℝ) / 549")
    spec = out / "ApprovedGrowthType.lean"
    spec.write_text(header + "@[expose] def approvedGrowthType : Prop := " + statement +
                    "\n\n@[expose] def sharperGrowthType : Prop := " + sharper +
                    "\n\nend FPP3\n")
    subprocess.run([*lean, "-R", out, "-o", out / "ApprovedGrowthType.olean", spec], env=env, check=True)
    probe = out / "GrowthTypeCheck.lean"
    imports = ("import ApprovedGrowthType\nimport Frozen.FluctuationGrowth\n"
               "import Proofs.FluctuationGrowth\nimport FPP3.Growth.CommonAxis\n")
    probe.write_text(header.replace("module\n", "module\n" + imports, 1)
                     + "universe u\n"
                     + "example : approvedGrowthType.{u} := @Proofs." + GROW_EXPORT + ".{u}\n"
                     + "example : approvedGrowthType.{u} := @" + GROW_EXPORT + ".{u}\n"
                     + "example : sharperGrowthType.{u} := @sharper_growth.{u}\n\nend FPP3\n")
    subprocess.run([*lean, probe], env=env, check=True)
    print("Both growth theorems match the separately elaborated approved type.")
    print("The stronger comparison matches that type with 25/549 replacing 50/1099.")


def check_types(out, lean, env):
    """Elaborate the inferred target parts directly from the pinned declaration."""
    raw = approved().decode()
    header, rest = raw.split("theorem fluctuation_interval : ")
    statement, _ = rest.split(" := by sorry")
    upper = " ∧ Real.sqrt (variance T P) ≤ n ^ ((1 : ℝ) / 3 - ε)"
    check(statement.endswith(upper), "Unexpected terminal inequality")
    lower = statement[:-len(upper)]
    both = lower + upper.replace("/ 3", "/ 2")
    # Elaborate the approved proposition in isolation from the entire proof.
    # It imports only the model and calculus modules approved by the author.
    spec = out / "ApprovedType.lean"
    spec.write_text(header + "@[expose] def approvedType : Prop := " + statement +
                    "\n\nend FPP3\n")
    subprocess.run([*lean, "-R", out, "-o", out / "ApprovedType.olean", spec], env=env, check=True)
    rhs = statement.replace("n ^ ε ≤ Real.sqrt (variance T P) ∧ ", "")
    check(rhs != statement, "Missing lower bound")
    probe = out / "IntervalTypeCheck.lean"
    imports = ("import ApprovedType\nimport Frozen.FluctuationInterval\n"
               "import Proofs.FluctuationInterval\nimport FPP3.SubdiffusiveInterval\n")
    probe.write_text(header.replace("module\n", "module\n" + imports, 1)
                     + "example : " + lower + " := @continuum_fluctuation_lower\n\n"
                     + "example : " + both + " := @continuum_subdiffusive_interval\n\n"
                     + "example : " + rhs + " := @continuum_fluctuation_upper\n\n"
                     + "universe u\n"
                     + "example : approvedType.{u} := @Proofs.fluctuation_interval.{u}\n"
                     + "example : approvedType.{u} := @fluctuation_interval.{u}\n\nend FPP3\n")
    subprocess.run([*lean, probe], env=env, check=True)
    print("Both endpoint bounds and the comparison bound match their types.")
    print("Both interval theorems have the original separately elaborated approved type.")
    check_lower_type(out, lean, env)
    check_growth_type(out, lean, env)


def check_axioms(exports, report):
    """Require one complete report in source order for each declared public name."""
    check(len(exports) == len(set(exports)) > 0, "Empty or nonunique declaration list")
    lines = report.splitlines()
    check(len(lines) == len(exports), "Unexpected number of axiom reports", len(lines))
    for name, line in zip(exports, lines):
        prefix = "'FPP3." + name + "' "
        check(line.startswith(prefix), "Unexpected axiom report for", name, line)
        body = line[len(prefix):]
        if body == "does not depend on any axioms":
            continue
        match = re.fullmatch(r"depends on axioms: \[([^\]]+)\]", body)
        check(match, "Unknown axiom report", line)
        extra = {a.strip() for a in match.group(1).split(",")} - ALLOWED
        check(not extra, "Unexpected axiom for", name, extra)


def audit_axioms(out, lean, env, names, exports):
    audit = out / "Audit.lean"
    audit.write_text("module\n" + "".join(f"import {m}\n" for m in names)
                     + "".join(f"#print axioms FPP3.{n}\n" for n in exports))
    report = subprocess.check_output([*lean, audit], env=env, text=True)
    check_axioms(exports, report)
    for line in report.splitlines():
        if line.startswith(("'FPP3.Proofs." + GROW_EXPORT + "' ",
                            "'FPP3." + GROW_EXPORT + "' ",
                            "'FPP3.Proofs." + LOWER_EXPORT + "' ",
                            "'FPP3." + LOWER_EXPORT + "' ",
                            "'FPP3.common_axis_growth' ",
                            "'FPP3.sharper_axis_growth' ",
                            "'FPP3.sharper_growth' ",
                            "'FPP3.common_axis_limits' ",
                            "'FPP3.all_scales_tight' ",
                            "'FPP3.real_limit_restriction' ",
                            "'FPP3.all_time_growth' ",
                            "'FPP3.SpaceTimeLimits.extremes' ",
                            "'FPP3.SpaceTimeLimits.squeeze' ",
                            "'FPP3.SpaceTimeLimits.fixed_ratio' ",
                            "'FPP3.SpaceTimeLimits.variance_tests' ",
                            "'FPP3.SpaceTimeLimits.bias_dyadic' ",
                            "'FPP3.SpaceTimeLimits.variance_dyadic' ",
                            "'FPP3.SpaceTimeLimits.directed' ",
                            "'FPP3.SpaceTimeLimits.unique_geodesic' ",
                            "'FPP3.SpaceTimeLimits.gain_criterion' ",
                            "'FPP3.SpaceTimeLimits.gain_extremes' ",
                            "'FPP3.SpaceTimeLimits.mean_saving' ",
                            "'FPP3.DirectedLaw.independent_copies' ",
                            "'FPP3.DirectedLaw.positive_gain' ",
                            "'FPP3.continuum_reversible' ",
                            "'FPP3.transverse_lower' ",
                            "'FPP3.transverse_upper' ",
                            "'FPP3.transverse_fluctuations' ",
                            "'FPP3.normalized_mean_comparison' ",
                            "'FPP3.finite_future_obstruction' ",
                            "'FPP3.finite_past_obstruction' ",
                            "'FPP3.continuum_slow_law' ",
                            "'FPP3.SlowLaw.impossible' ",
                            "'FPP3.continuum_fluctuation_lower' ",
                            "'FPP3.continuum_subdiffusive_interval' ",
                            "'FPP3.continuum_fluctuation_upper' ",
                            "'FPP3.Proofs.fluctuation_interval' ",
                            "'FPP3.fluctuation_interval' ")):
            print(line)
    print(len(names), "modules and", len(exports), "public declarations checked")


def validate(deps, replay, cross_check):
    os.chdir(ROOT)
    anchor()
    names = list(modules())
    paths = cache_paths(deps)
    binary = Path(subprocess.check_output(["lean", "--print-prefix"], text=True).strip()) / "bin"
    version = subprocess.check_output(["lean", "--version"], text=True).strip()
    check("version 4.35.0-rc2," in version and
          "11acb17ec6b07a8f9e9173e6845197929540936b" in version, "Toolchain mismatch", version)
    print(version)
    (ROOT / ".build").mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=ROOT / ".build") as tmp:
        out = Path(tmp)
        env = dict(os.environ, LEAN_NUM_THREADS="1", LEAN_PATH=os.pathsep.join([tmp] + paths))
        lean = ["nice", "-n", "19", "lean", "-j1", "-DautoImplicit=false", "-DrelaxedAutoImplicit=false"]
        exports = []
        for mod in names:
            src = Path(*mod.split(".")).with_suffix(".lean")
            target = out / src.with_suffix(".olean")
            target.parent.mkdir(exist_ok=True, parents=True)
            print("Checking", src, flush=True)
            subprocess.run([*lean, "-o", target, src], env=env, check=True)
            exports.extend(public_names(mod, src.read_text()))
        check(len(exports) == len(set(exports)), "Nonunique public names")
        check_types(out, lean, env)
        if replay:
            # Bound peak memory on shared machines and check the exact replay list.
            batch_size = 16
            for start in range(0, len(names), batch_size):
                batch = names[start:start + batch_size]
                result = subprocess.run(
                    ["nice", "-n", "19", binary / "leanchecker", "-v", *batch],
                    env=env, stdout=subprocess.PIPE, text=True, check=True)
                check(sorted(result.stdout.splitlines()) ==
                      sorted("replaying " + m for m in batch),
                      "Unexpected kernel replay list", start, result.stdout)
                print(result.stdout, end="", flush=True)
        audit_axioms(out, lean, env, names, exports)
        if replay:
            inspect_modules.inspect(out, names, inspect_modules.object_rows(out, lean, env, names))
            inspect_modules.example(out, lean, binary, env)
        if cross_check:
            from cross_check import run
            run(out, binary, env)
        cache_paths(deps)
        print("Kernel replay", "passed" if replay else "not requested")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--deps", type=Path, required=True, help="directory of cached package checkouts")
    parser.add_argument("--replay", action="store_true", help="replay all local modules with leanchecker")
    parser.add_argument("--cross-check", action="store_true",
                        help="also export proofs and check with con-ron and nanoda_bin")
    args = parser.parse_args()
    validate(args.deps.resolve(), args.replay, args.cross_check)

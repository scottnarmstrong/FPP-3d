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
from check import ROOT, anchor, check, modules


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
        build = (p / ".lake/build/lib/lean").resolve()
        if package == "Cli" and not build.is_dir():
            continue  # Lake command-line programs only
        check(build.is_dir(), "No cached build of", package)
        paths.append(str(build))
    return paths


def validate(deps, replay):
    os.chdir(ROOT)
    anchor()
    names = list(modules())
    paths = cache_paths(deps)
    binary = Path(subprocess.check_output(["lean", "--print-prefix"], text=True).strip()) / "bin"
    version = subprocess.check_output(["lean", "--version"], text=True).strip()
    check("version 4.35.0-rc2," in version, "Toolchain mismatch", version)
    print(version)
    (ROOT / ".build").mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=ROOT / ".build") as tmp:
        out = Path(tmp)
        env = dict(os.environ, LEAN_NUM_THREADS="1", LEAN_PATH=os.pathsep.join([tmp] + paths))
        lean = ["nice", "-n", "16", "lean", "-j1", "-DautoImplicit=false", "-DrelaxedAutoImplicit=false"]
        exports = []
        for mod in names:
            src = Path(*mod.split(".")).with_suffix(".lean")
            target = out / src.with_suffix(".olean")
            target.parent.mkdir(exist_ok=True, parents=True)
            print("Checking", src, flush=True)
            subprocess.run([*lean, "-o", target, src], env=env, check=True)
            exports.extend(re.findall(
                r"(?m)^(?:noncomputable )?(?:theorem|lemma|def|abbrev|instance) ([^\s(:]+)", src.read_text()))
        if replay:
            subprocess.run(["nice", "-n", "19", binary / "leanchecker", "-v", "FPP3"], env=env,
                           check=True)
        check(bool(exports), "No declarations to audit")
        audit = out / "Audit.lean"
        audit.write_text("module\n" + "".join(f"import {m}\n" for m in names)
                         + "".join(f"#print axioms FPP3.{n}\n" for n in exports))
        report = subprocess.check_output([*lean, audit], env=env, text=True)
        for decl in exports:
            prefix = re.escape("'FPP3." + decl + "' ")
            if re.search(prefix + r"does not depend on any axioms", report):
                continue
            match = re.search(prefix + r"depends on axioms:\s*\[([^\]]*)\]", report)
            check(match, "Missing axiom result for", decl)
            extra = {a.strip() for a in match.group(1).split(",")} - ALLOWED
            check(not extra, "Unexpected axiom for", decl, extra)
        print(len(names), "modules and", len(exports), "public declarations checked")
        print("Kernel replay", "passed" if replay else "not requested")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--deps", type=Path, required=True, help="directory of cached package checkouts")
    parser.add_argument("--replay", action="store_true", help="run leanchecker on FPP3 only")
    args = parser.parse_args()
    validate(args.deps.resolve(), args.replay)

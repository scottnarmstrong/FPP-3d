#!/usr/bin/env python3
"""Check both approved interfaces and project imports. No compiler, network, or writes."""
from hashlib import sha256
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
FROZEN = "Frozen/FluctuationInterval.lean"
DIGEST = "4d77bc0720df5e86b2637181a45a7e106e0ea6e92834b47123358f5ca40c4f8b"
SEALED = "d4a8252e19e2312b8fe59770ca37470c069cac20f7b61e49f881eb09e69c725f"
IMPLEMENTATION = "Proofs/FluctuationInterval.lean"
PROVIDER = "1b5f0db168703a66356aaccd94b1511e5bd5f7b3f549cffc8bf689b4ee5d6e43"
DRAFT = b"by sorry"
SEAL = b"by exact FPP3.Proofs.fluctuation_interval"
PRIVATE_IMPORT = b"import Proofs.FluctuationInterval\n"
LOWER_PATH = "Frozen/LowerOneTwentySecond.lean"
LOWER_EXPORT = "fluctuation_lower_one_twenty_second"
LOWER_DIGEST = "b04e563bdde69c4ff2a18e9cdd1f21100f73714f00cf8c94f2e2bafed24c5704"
LOWER_IMPL = "Proofs.LowerOneTwentySecond"
SOURCE = {
    "prism": "7c21285f18760bfab2b79bd9dc07ea03be6e7775d6cb1a9fd3ec8f93fe8540c6",
    "braids": "16dcc673bf010a48322c48bfaedb77118222c5b0d09b24af365c36673c7affe2",
    "forecasts": "fb0aaad5aadf786f4a80965b9f57593a0dabaa311beba367e8d6d289a85431e6",
    "relays": "eb8253f53f9225914367178bcdb2b8024a34b8c0a9ce72319f25f1f87fa940e1",
}
IMPORT = re.compile(r"^(?:(?:public|meta)\s+)*import\s+(?:all\s+)?([A-Za-z0-9_.]+)\s*$")
FORBIDDEN = re.compile(
    r"\b(?:sorry|sorryAx|admit|axiom|unsafe|partial|native_decide|run_tac|set_option|"
    r"fluctuation_interval|fluctuation_lower_one_twenty_second|Frozen|"
    r"Proofs\.FluctuationInterval|Proofs\.LowerOneTwentySecond)\b")


def check(ok, *message):
    if not ok:
        raise ValueError(" ".join(map(str, message)))


def digest(data):
    return sha256(data).hexdigest()


def approved():
    """Recover the approved bytes without loading or compiling a draft."""
    raw = (ROOT / FROZEN).read_bytes()
    check(digest(raw) == SEALED, "Sealed file drift")
    check(raw.count(SEAL) == raw.count(PRIVATE_IMPORT) == 1, "Invalid seal")
    original = raw.replace(PRIVATE_IMPORT, b"").replace(SEAL, DRAFT)
    check(digest(original) == DIGEST, "Approved statement drift")
    return original


def lower_anchor(entry):
    check(entry["path"] == LOWER_PATH and entry["export"] == "FPP3." + LOWER_EXPORT
          and entry["id"] == "continuum.lower22" and entry["state"] == "DRAFT_SORRY",
          "Incorrect 1/22 registration")
    check(entry["author_approval"]["approved_by"] == "user" and
          entry["source"]["revision"] == "4de481e83e514d4b7f264f87dbce093fdf7f633f" and
          entry["source"]["sha256"] == SOURCE["relays"], "Missing 1/22 source or approval")
    check(entry["implementation"] == {"module": LOWER_IMPL, "export": "FPP3.Proofs." + LOWER_EXPORT},
          "Incorrect 1/22 provider")
    check(entry["draft_allowlist"] == {"frozen_paths": [], "audit_paths": []}
          and entry["definition_closure"] == [], "Incorrect 1/22 quarantine")
    raw = (ROOT / LOWER_PATH).read_bytes()
    check(digest(raw) == entry["approved_sha256"] == LOWER_DIGEST, "1/22 declaration drift")
    check(DRAFT == entry["draft_body"].encode() and raw.count(DRAFT) == 1, "Invalid 1/22 body")
    prefix, suffix = raw.split(DRAFT)
    for k, data in [("prefix", prefix), ("suffix", suffix), ("abi", prefix + suffix)]:
        check(entry[k + "_sha256"] == digest(data), "Incorrect 1/22 hash", k)
    check('globs = ["FPP3.+", "Proofs.FluctuationInterval", "Frozen.FluctuationInterval"]'
          in (ROOT / "lakefile.toml").read_text(), "Draft included in default build")


def anchor():
    manifest = json.loads((ROOT / "manifests/anchors.json").read_text())
    check(manifest["manifest_state"] == "AUTHOR_APPROVED", "Missing statement approval")
    [entry, lower] = manifest["anchors"]
    lower_anchor(lower)
    check(entry["path"] == FROZEN and entry["export"] == "FPP3.fluctuation_interval"
          and entry["state"] == "SEALED", "Incorrect seal registration")
    check(entry["implementation"] == {"module": "Proofs.FluctuationInterval",
                                       "export": "FPP3.Proofs.fluctuation_interval"},
          "Incorrect designated implementation")
    check(entry["draft_allowlist"] == {"frozen_paths": [], "audit_paths": []},
          "Draft imports are not permitted")
    prefix, suffix = approved().split(DRAFT)
    proof = (ROOT / IMPLEMENTATION).read_bytes()
    check(digest(proof) == PROVIDER, "Provider drift")
    declaration = b"theorem fluctuation_interval : "
    check(proof.count(declaration) == 1 and
          proof.split(declaration)[1].split(b" := by\n")[0] + b" := " == prefix.split(declaration)[1],
          "Provider type differs from approved text")
    for term in (b"continuum_fluctuation_lower", b"continuum_fluctuation_upper", b"combine_power_bounds"):
        check(term in proof, "Missing proof input", term)
    for k, data in [("prefix", prefix), ("suffix", suffix), ("abi", prefix + suffix)]:
        check(entry[k + "_sha256"] == digest(data), "Incorrect anchor hash", k)
    for name, hexdigest in SOURCE.items():
        path = ROOT.parent / "papers" / (name + "-v1") / (name + ".tex")
        check(digest(path.read_bytes()) == hexdigest, "Source drift", name)


# The provider is in FPP3.Proofs. The other exports are in FPP3.
EXPORT = re.compile(r"(?m)^(?:noncomputable )?(?:theorem|lemma|def|abbrev|instance|inductive|structure) ([^\s(:]+)")


def public_names(mod, code):
    prefix = "Proofs." if mod == "Proofs.FluctuationInterval" else ""
    return [prefix + name for name in EXPORT.findall(code)]


def modules():
    found = {}
    exports = {}
    for path in sorted(ROOT.rglob("*.lean")):
        rel = path.relative_to(ROOT)
        if rel.parts[0] in {".lake", ".scratch", ".build"}:
            continue
        check(not path.is_symlink() and ROOT in path.resolve().parents, "External file", rel)
        if str(rel) == LOWER_PATH:
            check(digest(path.read_bytes()) == LOWER_DIGEST, "Unregistered draft")
            continue
        mod = ".".join(rel.with_suffix("").parts)
        check(rel.parts[0] == "FPP3" or str(rel) in (FROZEN, IMPLEMENTATION),
              "Unexpected Lean file", rel)
        code = path.read_text()
        # Deliberately conservative. The checks include comments and string literals.
        check(code.startswith("module\n"), "Missing module header", rel)
        check(not re.search(r"(?m)^[^/\n]*\bconstant\b", code), "Constant declaration", rel)
        reviewed = code
        if str(rel) == FROZEN:
            reviewed = reviewed.replace(PRIVATE_IMPORT.decode(), "").replace(SEAL.decode(), "")
        if str(rel) in (FROZEN, IMPLEMENTATION):
            reviewed = reviewed.replace("theorem fluctuation_interval :", "theorem checkedExport :", 1)
        match = FORBIDDEN.search(reviewed)
        check(match is None, "Quarantine or forbidden token", rel, match)
        for name in public_names(mod, code):
            check(name not in exports, "Duplicate FPP3 name", name, exports.get(name), rel)
            exports[name] = rel
        deps = []
        for line in code.splitlines():
            if not re.search(r"\bimport\b", line):
                continue
            match = IMPORT.fullmatch(line)
            check(match, "Nonstandard import", rel, line)
            dep = match.group(1)
            if str(rel) == FROZEN and dep == "Proofs.FluctuationInterval":
                deps.append(dep)
                continue
            check(dep.startswith(("Mathlib.", "IsotropicVariance.", "FPP3.")),
                  "Unapproved import", dep, rel)
            if dep.startswith("FPP3."):
                deps.append(dep)
        found[mod] = deps
    check("FPP3.Baseline" in found, "Missing baseline module")
    check(found.get("Frozen.FluctuationInterval") == ["Proofs.FluctuationInterval"],
          "Unexpected imports for the seal")
    check(set(found.get("Proofs.FluctuationInterval", [])) ==
          {"FPP3.Moments", "FPP3.Prism.ContinuumLower", "FPP3.Braids.ContinuumUpper"},
          "Missing provider inputs")
    seen = set()
    while len(seen) < len(found):
        ready = sorted(k for k, ds in found.items() if k not in seen and set(ds) <= seen)
        check(ready, "Unresolved or circular imports", sorted(found.keys() - seen))
        for k in ready:
            seen.add(k)
            yield k


if __name__ == "__main__":
    anchor()
    print("Production modules", len(list(modules())))
    print("DRAFT_ANCHORS: 1", LOWER_PATH)
    print("UNREGISTERED_SORRIES: 0")
    print("DRAFT_IMPORT_VIOLATIONS: 0")
    print("SEALED_THIS_TURN: 0")

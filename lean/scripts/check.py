#!/usr/bin/env python3
"""Check the frozen statement and the quarantine. No compiler, network, or writes."""
from hashlib import sha256
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
FROZEN = "Frozen/FluctuationInterval.lean"
DIGEST = "4d77bc0720df5e86b2637181a45a7e106e0ea6e92834b47123358f5ca40c4f8b"
DRAFT = b"by sorry"
SOURCE = {
    "prism": "7c21285f18760bfab2b79bd9dc07ea03be6e7775d6cb1a9fd3ec8f93fe8540c6",
    "braids": "16dcc673bf010a48322c48bfaedb77118222c5b0d09b24af365c36673c7affe2",
    "forecasts": "fb0aaad5aadf786f4a80965b9f57593a0dabaa311beba367e8d6d289a85431e6",
}
IMPORT = re.compile(r"^(?:(?:public|meta)\s+)*import\s+(?:all\s+)?([A-Za-z0-9_.]+)\s*$")
FORBIDDEN = re.compile(
    r"\b(?:sorry|sorryAx|admit|axiom|unsafe|partial|native_decide|run_tac|set_option|"
    r"fluctuation_interval|Frozen|Proofs\.FluctuationInterval)\b")


def check(ok, *message):
    if not ok:
        raise ValueError(" ".join(map(str, message)))


def digest(data):
    return sha256(data).hexdigest()


def anchor():
    manifest = json.loads((ROOT / "manifests/anchors.json").read_text())
    check(manifest["manifest_state"] == "AUTHOR_APPROVED", "Missing statement approval")
    [entry] = manifest["anchors"]
    check(entry["path"] == FROZEN and entry["export"] == "FPP3.fluctuation_interval"
          and entry["state"] == "DRAFT_SORRY", "Incorrect draft registration")
    check(entry["implementation"] == {"module": "Proofs.FluctuationInterval",
                                       "export": "FPP3.Proofs.fluctuation_interval"},
          "Incorrect designated implementation")
    check(entry["draft_allowlist"] == {"frozen_paths": [], "audit_paths": []},
          "Draft imports are not permitted")
    raw = (ROOT / FROZEN).read_bytes()
    check(digest(raw) == DIGEST, "Frozen file drift")
    prefix, suffix = raw.split(DRAFT)
    for k, data in [("prefix", prefix), ("suffix", suffix), ("abi", prefix + suffix)]:
        check(entry[k + "_sha256"] == digest(data), "Incorrect anchor hash", k)
    for name, hexdigest in SOURCE.items():
        path = ROOT.parent / "papers" / (name + "-v1") / (name + ".tex")
        check(digest(path.read_bytes()) == hexdigest, "Source drift", name)


# Production declarations currently all live in FPP3. Check joint imports,
# including branches that are compiled and replayed separately.
EXPORT = re.compile(r"(?m)^(?:noncomputable )?(?:theorem|lemma|def|abbrev|instance) ([^\s(:]+)")


def modules():
    found = {}
    exports = {}
    for path in sorted(ROOT.rglob("*.lean")):
        rel = path.relative_to(ROOT)
        if rel.parts[0] in {".lake", ".scratch", ".build"}:
            continue
        check(not path.is_symlink() and ROOT in path.resolve().parents, "External file", rel)
        if str(rel) == FROZEN:
            continue
        check(rel.parts[0] == "FPP3", "Unexpected Lean file", rel)
        code = path.read_text()
        # Deliberately conservative. The checks include comments and string literals.
        check(code.startswith("module\n"), "Missing module header", rel)
        check(not re.search(r"(?m)^[^/\n]*\bconstant\b", code), "Constant declaration", rel)
        match = FORBIDDEN.search(code)
        check(match is None, "Quarantine or forbidden token", rel, match)
        for name in EXPORT.findall(code):
            check(name not in exports, "Duplicate FPP3 name", name, exports.get(name), rel)
            exports[name] = rel
        deps = []
        for line in code.splitlines():
            if not re.search(r"\bimport\b", line):
                continue
            match = IMPORT.fullmatch(line)
            check(match, "Nonstandard import", rel, line)
            dep = match.group(1)
            check(dep.startswith(("Mathlib.", "IsotropicVariance.", "FPP3.")),
                  "Unapproved import", dep, rel)
            if dep.startswith("FPP3."):
                deps.append(dep)
        found[".".join(rel.with_suffix("").parts)] = deps
    check("FPP3.Baseline" in found, "Missing baseline module")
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
    print("DRAFT_ANCHORS: 1", FROZEN)
    print("UNREGISTERED_SORRIES: 0")
    print("DRAFT_IMPORT_VIOLATIONS: 0")
    print("SEALED_THIS_TURN: 0")

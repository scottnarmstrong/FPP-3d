#!/usr/bin/env python3
"""Exercise the source guards on small isolated copies. No Lake or Lean subprocesses."""
from contextlib import contextmanager, redirect_stdout
from io import StringIO
import json
from pathlib import Path
import shutil
import sys
import tempfile
import unittest
from unittest.mock import patch

sys.dont_write_bytecode = True
import check as guard
import cached_build
import cross_check
import inspect_modules


class GuardTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        # Keep the real approved files and only the direct imports needed for
        # the proof interfaces. Never modify the checkout.
        tmp = tempfile.TemporaryDirectory()
        cls.addClassCleanup(tmp.cleanup)
        cls.root = Path(tmp.name) / "lean"
        files = [guard.FROZEN, guard.IMPLEMENTATION, guard.LOWER_PATH, guard.LOWER_PROOF,
                 guard.GROW_PATH, guard.GROW_PROOF, *guard.PINS, *(f"../papers/{s}-v1/{s}.tex" for s in guard.SOURCE)]
        for f in files:
            path = cls.root / f
            path.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(guard.ROOT / f, path)
        for mod in ("Baseline", "Moments", "Prism/ContinuumLower", "Braids/ContinuumUpper",
                    "Slow/ContinuumSlow", "Slots/Exclusion", "Growth/CommonAxis"):
            path = cls.root / "FPP3" / (mod + ".lean")
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text("module\n")
        override = patch.object(guard, "ROOT", cls.root)
        override.start()
        cls.addClassCleanup(override.stop)
        guard.anchor()
        list(guard.modules())

    @contextmanager
    def change(self, file, old, new):
        path = self.root / file
        saved = path.read_text()
        self.assertIn(old, saved)
        try:
            path.write_text(saved.replace(old, new, 1))
            yield
        finally:
            path.write_text(saved)

    def test_approval(self):
        for file, old, new, why in [
            (guard.GROW_PATH, "/ 1099", "/ 1100", "Sealed growth file drift"),
            ("docs/GrowthSource.md", "50/1099", "1/22", "Pinned file changed"),
            ("manifests/anchors.json", "18:50:34", "18:49:34", "Pinned file changed"),
            (guard.GROW_PROOF, "∃ ε c", "True → ∃ ε c", "Growth provider drift"),
            (guard.LOWER_PATH, "import Proofs.", "public import Proofs.", "Sealed 1/22 file drift"),
            (guard.LOWER_PATH, " / 22", " / 23", "Sealed 1/22 file drift"),
            (guard.LOWER_PROOF, "∃ N", "True → ∃ N", "1/22 provider drift"),
            (guard.FROZEN, " / 3", " / 2", "Sealed file drift"),
            (guard.IMPLEMENTATION, "∃ ε", "True → ∃ ε", "Provider drift"),
            ("lakefile.toml", "728ace", "728acf", "Pinned file changed"),
            ("lakefile.toml", "[[lean_lib]]", '[[lean_lib]]\nname = "Extra"\n[[lean_lib]]', "Pinned file changed"),
            ("lean-toolchain", "rc2", "rc1", "Pinned file changed"),
            ("manifests/anchors.json", "73–91", "73–79", "Pinned file changed"),
            ("manifests/anchors.json", "14:01:58", "14:01:59", "Pinned file changed"),
            ("../papers/relays-v1/relays.tex", "1/22", "1/23", "Source drift"),
            ("../papers/pulses-v1/pulses.tex", "m(n)", "b(n)", "Source drift"),
        ]:
            with self.subTest(file=file, old=old), self.change(file, old, new):
                with self.assertRaisesRegex(ValueError, why):
                    guard.anchor()

    def test_isolation(self):
        for text, why in [
            ("import Frozen.FluctuationGrowth", "forbidden token"),
            ("import Proofs.FluctuationGrowth", "forbidden token"),
            ("theorem y := FPP3.fluctuation_growth", "forbidden token"),
            ("import Frozen.LowerOneTwentySecond", "forbidden token"),
            ("public import Proofs.FluctuationInterval", "forbidden token"),
            ("import Other.Project", "Unapproved import"),
            ("import FPP3.Moments Other.Project", "Nonstandard import"),
            ("import /- closed -/ Other.Project", "Nonstandard import"),
            ("import FPP3.Baseline", "Unresolved or circular imports"),
            ("import FPP3.Missing", "Unresolved or circular imports"),
            ("theorem x : True := by sorry", "forbidden token"),
            ("private axiom bad : False", "forbidden token"),
            ("/- ordinary /- nested -/ -/ constant bad : False", "Constant declaration"),
            ('open Lean Elab in elab "x" : term => Pure.pure default', "forbidden token"),
            ('local macro "x" : term => Pure.pure default', "forbidden token"),
            ("open Lean in run_cmd pure ()", "forbidden token"),
            ("attribute [command_elab foo] bar", "forbidden token"),
            ("set_option debug.skipKernelTC true", "forbidden token"),
            ("theorem a : True := by native_decide", "forbidden token"),
            ("open Nat in theorem missed : True := trivial", "Nonstandard declaration"),
            ("theorem a : True := trivial\n@[simp] theorem a : True := trivial", "Duplicate FPP3 name"),
        ]:
            with self.subTest(text=text), self.change("FPP3/Baseline.lean", "module", "module\n" + text):
                with self.assertRaisesRegex(ValueError, why):
                    list(guard.modules())

    def test_directory_link(self):
        link = self.root / "FPP3" / "Extra"
        link.symlink_to(self.root / "Proofs", target_is_directory=True)
        try:
            with self.assertRaisesRegex(ValueError, "Symbolic link in source tree"):
                list(guard.modules())
        finally:
            link.unlink()

    def test_declaration_list(self):
        text = ('/- /- -- -/ theorem a : True := trivial -/\n'
                'local notation "theorem b" => True\n'
                'private theorem c : True := trivial\n'
                '@[simp] theorem guardProbe : True := trivial\n')
        self.assertEqual(guard.public_names("FPP3.Probe", text), ["guardProbe"])

    def test_compiled_records(self):
        prefix = ["M\tout/FPP3/Baseline.olean\t1", "I\tpublic import Init", "I\tpublic meta import Init"]
        for rows, why in [
            (prefix[:-1] + ["I\timport Other"], "Compiled import drift"),
            (prefix + ["U\tFPP3.bad"], "Unexpected declaration"),
            (prefix + ["P\tFPP3.bad"], "Unexpected partial definition"),
            (prefix + ["C\tOther.bad"], "Outside project namespace"),
            (prefix + ["C\tFPP3.a\tFPP3.b"], "Unresolved project reference"),
            ([prefix[0][:-1] + "2", *prefix[1:], "P\tFPP3.changeWalk._unsafe_rec",
              "C\tFPP3.changeWalk\tFPP3.changeWalk._unsafe_rec"], "Logical use of compiled recursion"),
        ]:
            with self.subTest(why=why), patch.object(inspect_modules, "ROOT", self.root):
                with self.assertRaisesRegex(ValueError, why):
                    inspect_modules.inspect(Path("out"), ["FPP3.Baseline"], rows)

    def test_export_comparison(self):
        # Test the expression and universe checks on synthetic record fragments.
        path = self.root / "sample.ndjson"
        roots = {"result": ("Result", "Approved", "target")}
        rows = [{"meta": {"format": {"version": "3.1.0"},
                          "lean": {"githash": "11acb17ec6b07a8f9e9173e6845197929540936b"}}}]
        names = [(0, "FPP3"), (1, "target"), (1, "result"), (1, "Proofs"), (4, "result"),
                 (0, "Classical"), (6, "choice"), (0, "Quot"), (8, "sound"), (0, "propext")]
        rows += [{"in": i, "str": {"pre": pre, "str": name}}
                 for i, (pre, name) in enumerate(names, 1)]
        rows += [{"axiom": {"name": i}} for i in (7, 9, 10)]
        rows += [{"def": {"name": 2, "safety": "safe", "levelParams": [7], "value": 20}}]
        rows += [{"thm": {"name": i, "levelParams": [7], "type": 20, "value": 44}} for i in (3, 5)]

        rows += [{"in": 13, "str": {"pre": 1, "str": "audit_result"}},
                 {"in": 14, "str": {"pre": 1, "str": "audit_provider_result"}},
                 {"il": 2, "param": 7}]
        rows += [{"const": {"name": name, "us": [2]}, "ie": index}
                 for index, name in [(45, 2), (46, 3), (47, 5)]]
        rows += [{"thm": {"name": i, "levelParams": [7], "type": 45, "value": j}}
                 for i, j in [(13, 46), (14, 47)]]

        def verify(records, internal=(), requests=roots):
            path.write_text("".join(json.dumps(r) + "\n" for r in records))
            with redirect_stdout(StringIO()):
                cross_check.compare(path, requests, internal)

        verify(rows)
        direct = {"result": (None, "Approved", "target")}
        verify(rows[:-1], requests=direct)
        with self.assertRaisesRegex(ValueError, "Missing declarations"):
            verify(rows[:-2], requests=direct)
        with self.assertRaisesRegex(ValueError, "Expected a direct constant"):
            verify(rows[:-2] + [{"thm": dict(rows[-2]["thm"], value=47)}], requests=direct)
        # A requested internal theorem must also be present as a proof.
        extra = ["FPP3.SpaceTimeLimits.fixed_ratio"]
        self.assertIn(extra[0], cross_check.INTERNAL)
        ext = rows + [{"in": 11, "str": {"pre": 1, "str": "SpaceTimeLimits"}},
                      {"in": 12, "str": {"pre": 11, "str": "fixed_ratio"}},
                      {"thm": {"name": 12, "levelParams": [], "type": 25, "value": 55}}]
        verify(ext, extra)
        with self.assertRaisesRegex(ValueError, "Missing declarations"):
            verify(ext[:-1], extra)
        with self.assertRaisesRegex(ValueError, "Missing internal theorem proof"):
            verify(ext[:-1] + [{"thm": dict(ext[-1]["thm"], value=None)}], extra)
        alterations = [rows[:-1], rows + rows[-1:], rows + [{"axiom": {"name": 4}}]]
        for field, value in (("type", 21), ("levelParams", [8]), ("value", None),
                             ("value", 46), ("value", 44), ("type", 46)):
            alterations.append(rows[:-1] + [{"thm": dict(rows[-1]["thm"], **{field: value})}])
        for at, field, value in [(-9, "levelParams", []), (-10, "type", 21),
                                 (-3, "us", [3]), (-4, "name", 5)]:
            changed = list(rows)
            key = "thm" if "thm" in rows[at] else "const"
            changed[at] = {**rows[at], key: dict(rows[at][key], **{field: value})}
            alterations.append(changed)
        for i, case in enumerate(alterations):
            with self.subTest(case=i), self.assertRaises(ValueError):
                verify(case)

    def test_external_messages(self):
        accepted = "con-ron: accepted 83146 declarations (--verified)"
        normal = cross_check.CONRON_SYNTAX + "\n" + accepted
        nano = "\n".join(sorted(cross_check.AXIOM_TYPES)) + "\nChecked 91 declarations with no errors"
        cross_check.check_messages("con-ron", normal)
        cross_check.check_messages("con-ron", accepted)
        cross_check.check_messages("nanoda_bin", nano)
        for log in (normal.replace("Lean.Syntax", "Fake"), normal.replace("30", "29"),
                    accepted.replace("verified", "trusted"), "Skipped\n" + accepted):
            with self.assertRaises(ValueError):
                cross_check.check_messages("con-ron", log)
        for log in (nano.replace("Quot.sound", "Quot.unsound"), "warning\n" + nano, nano[:-1]):
            with self.assertRaises(ValueError):
                cross_check.check_messages("nanoda_bin", log)

    def test_axiom_report(self):
        names = ["left", "right"]
        row = "'FPP3.left' depends on axioms: [propext, Classical.choice, Quot.sound]"
        end = "'FPP3.right' does not depend on any axioms"
        cached_build.check_axioms(names, row + "\n" + end)
        for bad in [row, row + "\n" + row, row + "\n" + end + "\n" + end, end + "\n" + row,
                    row.replace("propext", "sorryAx") + "\n" + end,
                    row.replace("Quot.sound", "Lean.trustCompiler") + "\n" + end,
                    row + "\n" + end + " or axioms: [bad]"]:
            with self.subTest(case=bad), self.assertRaises(ValueError):
                cached_build.check_axioms(names, bad)


if __name__ == "__main__":
    unittest.main(verbosity=2)

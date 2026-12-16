"""Cross-check the source inventory against the private parts of rebuilt objects."""

from pathlib import Path
import re
import subprocess

from check import ROOT, LOWER_EXPORT, check, public_names


CLIENTS = ROOT.parent / "checks/lean"
# Compiler implementations generated for three ordinary recursive definitions.
# These have safety 'partial' and are omitted by Lean's kernel replay.
RECURSIVE = {"FPP3." + n + "._unsafe_rec" for n in ("changeWalk", "PathPartition", "chainSuffix")}


def object_rows(out, lean, env, names):
    # Bound the amount of compacted module data mapped in a single process.
    for start in range(0, len(names), 128):
        files = [out / Path(*n.split(".")).with_suffix(".olean") for n in names[start:start + 128]]
        result = subprocess.check_output(
            [*lean, "--run", CLIENTS / "ReadModules.lean", *files], text=True, env=env)
        rows = result.splitlines()
        check(rows and rows.pop() == f"OK\t{len(files)}", "Incomplete object reader", start)
        yield from rows


def reachable(graph, root):
    seen = set()
    todo = [root]
    while todo:
        n = todo.pop()
        if n not in seen:
            seen.add(n)
            todo.extend(graph[n] - seen)
    return seen


def inspect(out, names, rows):
    """Check all direct imports, read private declarations and trace the lower proof."""
    imports, graph, helpers = {}, {}, set()
    it = iter(rows)
    total = 0
    for mod in names:
        path = Path(*mod.split("."))
        src = (ROOT / path.with_suffix(".lean")).read_text()
        tag, obj, count = next(it).split("\t")
        check(tag == "M" and Path(obj) == out / path.with_suffix(".olean"), "Wrong module", mod)
        expected = ["public import Init", "public meta import Init"]
        expected += re.findall(r"^(?:public )?import .*$", src, re.M)
        for line in expected:
            check(next(it) == "I\t" + line, "Compiled import drift", mod, line)
        imports[mod] = {i.split()[-1] for i in expected if i.split()[-1].startswith(
            ("FPP3.", "Frozen.", "Proofs."))}
        local = set()
        for _ in range(int(count)):
            tag, decl, *deps = next(it).split("\t")
            check(tag in ("C", "P") and decl not in local, "Unexpected declaration", mod, decl)
            check(decl.startswith(("FPP3.", "_private.FPP3.", "_private.Proofs.")),
                  "Outside project namespace", mod, decl)
            if tag == "P":
                check(decl in RECURSIVE, "Unexpected partial definition", decl)
                helpers.add(decl)
            # Lean can generate equation and congruence lemmas in multiple files.
            # Keep the union of their edges, never discard an earlier version.
            check(decl not in graph or re.search(r"\.(?:eq_(?:def|\d+)|congr_simp)$", decl),
                  "Repeated declaration", decl)
            graph.setdefault(decl, set()).update(set(deps) - {""})
            local.add(decl)
        total += len(local)
        expected_names = {"FPP3." + n for n in public_names(mod, src)}
        check(expected_names <= local, "Missing named declarations", mod, expected_names - local)
    check(next(it, None) is None, "Trailing object data")
    for decl, deps in graph.items():
        check(deps <= graph.keys(), "Unresolved project reference", decl)
        if decl in helpers:
            check(decl.rsplit(".", 1)[0] in graph, "No logical definition", decl)
        else:
            check(deps.isdisjoint(helpers), "Logical use of compiled recursion", decl)
    proof = reachable(graph, "FPP3." + LOWER_EXPORT)
    for name in ("Proofs." + LOWER_EXPORT, "continuum_fluctuation_lower", "continuum_slow_law",
                 "slow_law_limit", "SlowLaw.impossible", "SlowLaw.slot_grid", "SlowLaw.fast_power",
                 "SlowLaw.grid_obstruction", "slot_stages", "marked_incompatible", "slots_incompatible",
                 "prediction_budget", "relay_count_dyadic", "exists_tariff_table", "scale_contradiction"):
        check("FPP3." + name in proof, "Missing proof dependency", name)
    lower = reachable(imports, "Frozen.LowerOneTwentySecond")
    check(lower.isdisjoint({"Frozen.FluctuationInterval", "Proofs.FluctuationInterval",
                             "FPP3.Braids.ContinuumUpper"}), "Unexpected upper dependency")
    print(f"Compiled imports match all {len(names)} sources. Lower import closure: {len(lower)} modules.")
    print(f"{total} constant entries inspected, including private and generated declarations.")
    print(f"{len(helpers)} compiler recursion helpers. No logical references to them.")
    print("All required proof dependencies found. No local axioms or direct uses of sorryAx.")


def example(out, lean, binary, env):
    """A standalone client importing only the two public results and external packages."""
    name = "UseLower22"
    src = CLIENTS / (name + ".lean")
    subprocess.run([*lean, "-R", CLIENTS, "-o", out / (name + ".olean"), src], env=env, check=True)
    replay = subprocess.check_output(["nice", "-n", "19", binary / "leanchecker", "-v", name],
                                     env=env, text=True)
    check(replay.splitlines() == ["replaying " + name], "Client replay failed")
    probe = out / "ClientCheck.lean"
    probe.write_text("module\nimport UseLower22\n#check @Example3D.bounds\n"
                     "#print axioms Example3D.bounds\n#print axioms Example3D.example_model\n")
    report = subprocess.check_output([*lean, probe], env=env, text=True)
    for decl in ("bounds", "example_model"):
        wanted = f"'Example3D.{decl}' depends on axioms: [propext, Classical.choice, Quot.sound]"
        check(wanted in report.splitlines(), "Unexpected client axioms", decl)
    print("Client compiled and passed kernel replay.")
    print(report, end="")

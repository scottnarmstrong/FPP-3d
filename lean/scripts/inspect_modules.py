"""Cross-check the source inventory against the private parts of rebuilt objects."""

from pathlib import Path
import re
import subprocess

from check import ROOT, LOWER_EXPORT, GROW_EXPORT, check, public_names
from cross_check import INTERNAL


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
    """Check all direct imports and trace the lower and two-scale proofs."""
    imports, graph, helpers, owners = {}, {}, set(), {}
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
            owners.setdefault(decl, set()).add(mod)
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
                 "prediction_budget", "relay_count_dyadic", "exists_tariff_table", "scale_contradiction",
                 "scale_floor_gap", "finite_future_obstruction", "continuum_slow_law_of_power"):
        check("FPP3." + name in proof, "Missing proof dependency", name)
    lower = reachable(imports, "Frozen.LowerOneTwentySecond")
    check(lower.isdisjoint({"Frozen.FluctuationInterval", "Proofs.FluctuationInterval",
                             "FPP3.Braids.ContinuumUpper"}), "Unexpected upper dependency")
    print(f"Compiled imports match all {len(names)} sources. Lower import closure: {len(lower)} modules.")
    growth = reachable(graph, "FPP3." + GROW_EXPORT)
    for name in ("Proofs." + GROW_EXPORT, "canonical_axisFluctuation", "common_axis_growth"):
        check("FPP3." + name in growth, "Missing growth export dependency", name)
    for name in ("common_power_maximum", "gain_twice", "common_record_tail", "finite_future_obstruction",
                 "scale_floor_gap", "exists_tariff_table", "SlowLaw.impossible", "continuum_slow_law",
                 "upper_of_origin_gap", "power_upper_from_record", "common_origin_gap", "no_power_peak",
                 "finite_past_obstruction", "ScaleLimit.slow_base", "ScaleLimit.pairs", "ScaleLimit.spatial",
                 "spatial_mixing", "SlowBase.exclude_critical", "MomentLimit.impossible",
                 "normalized_mean_comparison", "axial_error_lower", "laplace_mean_lower",
                 "single_trip_laplace", "axial_weight_power", "tripWeight_product",
                 "regional_harris", "layer_product_le"):
        check("FPP3." + name in growth, "Missing two-scale proof dependency", name)
    sharper = reachable(graph, "FPP3.sharper_growth")
    for name in ("sharper_axis_growth", "canonical_axisFluctuation", "exists_tariff_table",
                 "finite_future_obstruction", "finite_past_obstruction"):
        check("FPP3." + name in sharper, "Missing strengthened growth dependency", name)
    check("FPP3.sharper_axis_growth" in growth, "Original proof bypasses the stronger axis result")
    used = {m for n in growth for m in owners[n]}
    check({m for m in names if m.startswith("FPP3.Growth.")} <= used, "Unused growth module")
    closure = reachable(imports, "FPP3.Growth.CommonAxis")
    check(all(m.startswith("FPP3.") for m in closure), "Dependency on an export or provider")
    print(f"Common axis growth uses {len(closure)} internal modules in its import closure.")
    check(reachable(imports, "Frozen.FluctuationGrowth") ==
          closure | {"Proofs.FluctuationGrowth", "Frozen.FluctuationGrowth"},
          "Unexpected growth dependencies")
    scaling = reachable(graph, "FPP3.common_axis_limits")
    for name in ("common_axis_growth", "space_time_limits", "all_scales_tight",
                 "scale_windows", "uniform_window_control", "window_high_probability",
                 "early_scale_field", "variance_envelope", "real_law_subsequence",
                 "real_limit_restriction", "all_time_growth", "real_axis_profile",
                 "real_axis_radius", "real_unit_variance", "weak_two_moments"):
        check("FPP3." + name in scaling, "Missing scaling dependency", name)
    indices = (reachable(graph, "FPP3.SpaceTimeLimits.fixed_ratio") |
               reachable(graph, "FPP3.SpaceTimeLimits.variance_tests"))
    for name in ("SpaceTimeLimits.extremes", "SpaceTimeLimits.select", "AxisPowers.exponent",
                 "SharpSlope.centers", "common_origin", "count_drops", "count_reverse_drops",
                 "SlopeCenters.limit", "limit_sandwich", "SpaceTimeLimits.squeeze",
                 "SpaceTimeLimits.bias_tests", "LimitRatios.test", "LimitRatios.support",
                 "SharpSlope.forward_centers", "SharpSlope.forward_window"):
        check("FPP3." + name in indices, "Missing index dependency", name)
    directed = set()
    for name, module in INTERNAL.items():
        check(module in owners.get(name, ()), "Wrong internal declaration owner", name)
        directed.update(reachable(graph, name))
    for name in ("real_composes", "real_geodesics", "real_independent", "real_associated",
                 "real_stationary", "real_shear", "realFluctuationLaw_reversible",
                 "DirectedLaw.unique_split", "StationaryPotential.unique",
                 "DirectedLaw.split_stationary", "DirectedLaw.independent_sheets",
                 "DirectedLaw.unique_contacts", "DirectedLaw.gain_mean",
                 "DirectedLaw.gain_average", "DirectedLaw.middle_product",
                 "DirectedLaw.strict_bias", "DirectedLaw.not_flat", "FlatSheet.double",
                 "DirectedLaw.quadratic_increments", "SheetBound.is_flat", "independent_bound"):
        check("FPP3." + name in directed, "Missing directed field dependency", name)
    transverse = reachable(graph, "FPP3.transverse_fluctuations")
    for name in ("frame_amplitude", "TripFrame.avoid", "TripFrame.upper", "canonical_axis_gap",
                 "SpaceTimeLimits.cylinders", "SpaceTimeLimits.fixed_cylinder", "DirectedLaw.detour",
                 "DirectedLaw.strict_bias", "common_axis_limits", "physical_cylinder",
                 "variance_axis_tubes", "slow_axis_tubes", "slow_canonical_tubes", "AxisTube.gaussian"):
        check("FPP3." + name in transverse, "Missing transverse dependency", name)
    orbit = set()
    for name, module in INTERNAL.items():
        if module.startswith("FPP3.Orbit."):
            orbit.update(reachable(graph, name))
    for name in ("DirectedLaw.join_law", "DirectedLaw.four_sheet", "zoom_law_mul",
                 "SpaceTimeLimits.saving_window", "SharpSlope.transfer", "SheetDynamics.total",
                 "twoTest_best", "fourTest_best", "SpaceTimeLimits.saving_orbit",
                 "SheetDynamics.orbit", "SpaceTimeLimits.compact_observation",
                 "SpaceTimeLimits.turning_test", "SpaceTimeLimits.sheet_extremes",
                 "SpaceTimeLimits.width_test", "dyadic_exponent_iff"):
        check("FPP3." + name in orbit, "Missing sheet or exponent dependency", name)
    area = reachable(graph, "FPP3.continuum_triangles")
    for name in ("SpaceTimeLimits.signed_area", "SpaceTimeLimits.three_disjoint",
                 "SpaceTimeLimits.disjoint_in_disk", "SpaceTimeLimits.triple_index",
                 "SpaceTimeLimits.cut_test", "DirectedLaw.cutArea_local",
                 "DirectedLaw.siteFloor_shift", "DirectedLaw.cutOffset_tilt",
                 "DirectedLaw.cutOffset_move", "DirectedLaw.cutOffset_cross",
                 "DirectedLaw.cutArea_separate", "planarCross_reflection",
                 "isOffset_noise", "cutOffset_measurable", "DirectedLaw.unique_contacts"):
        check("FPP3." + name in area, "Missing signed area dependency", name)
    used = {m for n in scaling | indices | directed for m in owners[n]}
    missing = {m for m in names if m.startswith(("FPP3.Scaling.", "FPP3.Indices.",
                                                 "FPP3.Directed.", "FPP3.Orbit.", "FPP3.Area."))} - used
    check(not missing, "Unused scaling, index, directed, orbit or area module", sorted(missing))
    print(f"{total} constant entries inspected, including private and generated declarations.")
    print(f"{len(helpers)} compiler recursion helpers. No logical references to them.")
    print("All required proof dependencies found. No local axioms or direct uses of sorryAx.")


def check_client(out, lean, binary, env, name, declarations):
    """Rebuild and replay each example as a client outside the production package."""
    src = CLIENTS / (name + ".lean")
    subprocess.run([*lean, "-R", CLIENTS, "-o", out / (name + ".olean"), src], env=env, check=True)
    replay = subprocess.check_output(["nice", "-n", "19", binary / "leanchecker", "-v", name],
                                     env=env, text=True)
    check(replay.splitlines() == ["replaying " + name], "Client replay failed")
    probe = out / "ClientCheck.lean"
    probe.write_text(f"module\nimport {name}\n#check @Example3D.{declarations[0]}\n" +
                     "".join(f"#print axioms Example3D.{decl}\n" for decl in declarations))
    report = subprocess.check_output([*lean, probe], env=env, text=True)
    for decl in declarations:
        wanted = f"'Example3D.{decl}' depends on axioms: [propext, Classical.choice, Quot.sound]"
        check(wanted in report.splitlines(), "Unexpected client axioms", decl)
    print(name, "compiled and passed kernel replay.")
    print(report, end="")


def example(out, lean, binary, env):
    check_client(out, lean, binary, env, "UseLower22", ("bounds", "example_model"))
    check_client(out, lean, binary, env, "UseGrowth", ("uniform_absolute_power", "absorb"))
    check_client(out, lean, binary, env, "UseSharper", ("sharper_absolute_power", "absorb_sharper"))
    check_client(out, lean, binary, env, "UseDirected",
                 ("annulus", "keep_half_mass", "tube_height", "curve_crosses"))
    check_client(out, lean, binary, env, "UseOrbit",
                 ("doubling_prediction", "average_prediction"))
    check_client(out, lean, binary, env, "UseArea", ("path_tests",))

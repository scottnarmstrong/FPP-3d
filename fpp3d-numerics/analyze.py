#!/usr/bin/env python3
"""
analyze.py — Statistical analysis for the 3D FPP / 2+1D Parabolic Polymer numerics suite.

Analyzes CSV outputs from:
  1. parabolic_area.cpp      (Area.md: signed area E[A_h], braiding ratio E|A|/E[A], p3, p2, p4)
  2. parabolic_stars.cpp     (stars.tex: periodic stationary Busemann signed price-volume J_pi)
  3. parabolic_triangles.cpp (triangles.tex: 9-passage-time matching gap Gamma(x,y)_+/a(r))

Tests two key questions for rigorously beating chi < 1/4:
  Q1 (Sign-cancellation hypothesis):
     Does E[|A_h|]/E[A_h] (or sum|J|/det L) grow as a power law (N/h)^gamma with gamma > 0
     (Universe 2: braiding reverses orientation across scales), or saturate to O(1) (Universe 1)?
  Q2 (3-disjoint-path exponent j):
     Does p3(h) ~ q(h)^j satisfy j > 3 (the Area.md / Stars threshold for chi < 1/4)?
     Remember: if gamma > 1 - 4*chi (~0.035), then j_true = (1 - chi - gamma)/chi < 3,
     so p3 <= q^3 is FALSE without keeping sign cancellation — while keeping sign cancellation
     gives chi <= (1 - gamma)/(j + 1)!

Usage:
  python3 analyze.py --area area_512.csv --stars stars_128.csv --triangles tri_256.csv
"""

import argparse
import csv
import math
from collections import defaultdict


def load_csv(path):
    with open(path, "r") as f:
        return list(csv.DictReader(f))


def wls_log_slope(xs, ys, rel_ses=None):
    """Weighted linear regression of log(y) on log(x); returns (slope, se_slope, intercept, r2)."""
    pts = []
    for i, (x, y) in enumerate(zip(xs, ys)):
        if x > 0 and y > 0:
            w = 1.0
            if rel_ses is not None and rel_ses[i] > 0:
                w = 1.0 / (rel_ses[i] ** 2)
            pts.append((math.log(x), math.log(y), w))
    if len(pts) < 2:
        return float("nan"), float("nan"), float("nan"), float("nan")
    sw = sum(w for _, _, w in pts)
    sx = sum(w * lx for lx, _, w in pts) / sw
    sy = sum(w * ly for _, ly, w in pts) / sw
    sxx = sum(w * (lx - sx) ** 2 for lx, _, w in pts)
    sxy = sum(w * (lx - sx) * (ly - sy) for lx, ly, w in pts)
    syy = sum(w * (ly - sy) ** 2 for _, ly, w in pts)
    if sxx <= 0:
        return float("nan"), float("nan"), float("nan"), float("nan")
    slope = sxy / sxx
    intercept = sy - slope * sx
    # Residual variance scaled SE
    rss = sum(w * (ly - (intercept + slope * lx)) ** 2 for lx, ly, w in pts)
    dof = max(1, len(pts) - 2)
    se = math.sqrt((rss / dof) / sxx) if len(pts) > 2 else math.sqrt(1.0 / sxx)
    r2 = (sxy * sxy) / (sxx * syy) if syy > 0 else 1.0
    return slope, se, intercept, r2


def fit_saturation_vs_power(hs, ratios):
    """
    Compare Hypothesis 1 (power law: R(h) = C * (1/h)^gamma)
    vs Hypothesis 2 (saturation: R(h) = R_inf - B * h^p for p in {0.25, 0.5, 1.0})
    using RSS on log(R) and AIC-like comparison.
    """
    valid = [(h, r) for h, r in zip(hs, ratios) if h > 0 and r > 0]
    if len(valid) < 4:
        return None
    xs = [1.0 / h for h, _ in valid]
    ys = [r for _, r in valid]
    gamma, se_g, a_pow, r2_pow = wls_log_slope(xs, ys)
    rss_pow = sum((math.log(r) - (a_pow + gamma * math.log(1.0 / h))) ** 2 for h, r in valid)

    # Simple linear-in-h^p saturation fit R(h) = R_inf - B * h^p (with R_inf > max(R))
    best_sat = (float("inf"), None, None, None)
    for p in (0.25, 0.5, 0.75, 1.0):
        u = [h ** p for h, _ in valid]
        mu = sum(u) / len(u)
        mr = sum(ys) / len(ys)
        suu = sum((ui - mu) ** 2 for ui in u)
        sur = sum((ui - mu) * (ri - mr) for ui, ri in zip(u, ys))
        slope = sur / suu if suu > 0 else 0.0
        r_inf = mr - slope * mu
        if r_inf > 0 and slope < 0:
            preds = [max(1e-9, r_inf + slope * ui) for ui in u]
            rss_sat = sum((math.log(ri) - math.log(pi)) ** 2 for ri, pi in zip(ys, preds))
            if rss_sat < best_sat[0]:
                best_sat = (rss_sat, r_inf, -slope, p)
    return {
        "gamma": gamma,
        "se_gamma": se_g,
        "r2_pow": r2_pow,
        "rss_pow": rss_pow,
        "rss_sat": best_sat[0],
        "sat_Rinf": best_sat[1],
        "sat_p": best_sat[3],
    }


def analyze_area(paths):
    print("=" * 78)
    print("AREA.MD ANALYSIS (3 geodesics to 1 destination)")
    print("=" * 78)
    for path in paths:
        rows = load_csv(path)
        by_r0 = defaultdict(list)
        for row in rows:
            by_r0[int(row["r0"])].append(row)
        N = int(rows[0]["N"])
        samples = int(rows[0]["samples"])
        print(f"\nFile: {path}  (N={N}, samples={samples})")

        # Global chi from calibration (take h in [8, N/2] if available, else [4, N/2])
        first_r0 = sorted(by_r0.keys())[0]
        cal = sorted(by_r0[first_r0], key=lambda r: int(r["h"]))
        h_min_cal = 8 if N >= 128 else 4
        c_pts = [r for r in cal if h_min_cal <= int(r["h"]) <= N // 2]
        chi_fit, chi_se, _, _ = wls_log_slope([int(r["h"]) for r in c_pts], [float(r["a_h"]) for r in c_pts])
        xi_fit, xi_se, _, _ = wls_log_slope([int(r["h"]) for r in c_pts], [float(r["W_h"]) for r in c_pts])
        print(f"  Calibration (h in [{h_min_cal}, {N//2}]): chi = {chi_fit:.4f} ± {chi_se:.4f}, "
              f"xi = {xi_fit:.4f} ± {xi_se:.4f}  [(1+chi)/2 = {0.5*(1+chi_fit):.4f}]")

        for r0 in sorted(by_r0.keys()):
            sub = sorted(by_r0[r0], key=lambda r: int(r["h"]))
            r0_over_W = float(sub[0]["r0_over_WN"])
            # Scaling window: h >= 4 (or 8 for large N) and h/N <= 0.25 and p3 > 0
            h_lo = 8 if N >= 256 else 4
            win = [r for r in sub if h_lo <= int(r["h"]) <= N // 4 and float(r["p3"]) > 0 and float(r["E_absA_over_EA"]) > 0]
            if len(win) < 3:
                continue
            hs = [int(r["h"]) for r in win]
            qs = [float(r["q_h"]) for r in win]
            p3s = [float(r["p3"]) for r in win]
            se_p3s = [float(r["SE_p3"]) / max(1e-12, float(r["p3"])) for r in win]
            p2s = [float(r["p2"]) for r in win]
            ratios = [float(r["E_absA_over_EA"]) for r in win]
            ea_norm = [float(r["E_A_over_h2A"]) for r in win]
            pnegs = [float(r["p_neg_over_p3"]) for r in win]

            j3, se_j3, _, r2_j3 = wls_log_slope(qs, p3s, se_p3s)
            hp3, se_hp3, _, _ = wls_log_slope(hs, p3s, se_p3s)
            j2, se_j2, _, _ = wls_log_slope(qs, p2s)
            comp = fit_saturation_vs_power(hs, ratios)

            mean_EA = sum(ea_norm) / len(ea_norm)
            print(f"\n  r0={r0:3d} (r0/W(N)={r0_over_W:.2f}), window h in [{hs[0]}, {hs[-1]}], mean E[A]/(h2A)={mean_EA:.3f}:")
            print(f"    p3 ~ q^j3:  j3 = {j3:.3f} ± {se_j3:.3f} (R^2={r2_j3:.4f})  |  p3 ~ h^{hp3:.3f} ± {se_hp3:.3f}")
            print(f"    p2 ~ q^j2:  j2 = {j2:.3f} ± {se_j2:.3f}")
            print(f"    p_neg/p3 across window: {pnegs[-1]:.3f} (h={hs[-1]}) -> {pnegs[0]:.3f} (h={hs[0]})")
            if comp:
                g, sg = comp["gamma"], comp["se_gamma"]
                k_nobraid = 1.0 / (j3 + 1.0)
                k_braid = (1.0 - g) / (j3 + 1.0)
                verdict = "POWER-LAW (braiding gamma>0)" if comp["rss_pow"] < comp["rss_sat"] else f"SATURATION (R_inf≈{comp['sat_Rinf']:.2f})"
                print(f"    E|A|/E[A] ~ (N/h)^gamma: gamma = {g:.4f} ± {sg:.4f}  (RSS_pow={comp['rss_pow']:.2e} vs RSS_sat={comp['rss_sat']:.2e} -> {verdict})")
                print(f"    Implied bounds: 1/(j3+1) = {k_nobraid:.4f} [no-braid <0.25 iff j3>3]; "
                      f"(1-gamma)/(j3+1) = {k_braid:.4f}")


def analyze_stars(paths):
    print("\n" + "=" * 78)
    print("STARS.TEX ANALYSIS (Periodic Stationary Busemann 3-Stars)")
    print("=" * 78)
    for path in paths:
        rows = load_csv(path)
        S = int(rows[0]["S"])
        T = int(rows[0]["T_burn"])
        samples = int(rows[0]["samples"])
        max_chk = max(float(r["max_chk_err"]) for r in rows)
        print(f"\nFile: {path}  (S={S}, T_burn={T}, samples={samples}, max_checksum_err={max_chk:.2e})")

        # Scaling window: s in [2, S/8] (avoids finite-torus saturation at s ~ S/2 and lattice at s=1)
        win = [r for r in rows if 2 <= int(r["box_s"]) <= max(4, S // 8) and float(r["p_box"]) > 0]
        if len(win) < 3:
            win = [r for r in rows if 1 <= int(r["box_s"]) <= S // 4 and float(r["p_box"]) > 0]
        ss = [int(r["box_s"]) for r in win]
        qs = [float(r["q_stat"]) for r in win]
        ps = [float(r["p_box"]) for r in win]
        se_ps = [float(r["SE_p_box"]) / max(1e-12, float(r["p_box"])) for r in win]
        abs_rat = [float(r["abs_over_signed"]) for r in win]

        alpha, se_a, _, _ = wls_log_slope(ss, qs)
        chi_a = alpha / (2.0 - alpha)
        j_st, se_jst, _, r2_jst = wls_log_slope(qs, ps, se_ps)
        sp, se_sp, _, _ = wls_log_slope(ss, ps, se_ps)
        gam_s, se_gs, _, _ = wls_log_slope([1.0 / s for s in ss], abs_rat)
        gam_h = gam_s / (2.0 - alpha)

        print(f"  Window s in [{ss[0]}, {ss[-1]}]:")
        print(f"    Roughness q_stat ~ s^alpha: alpha = {alpha:.4f} ± {se_a:.4f}  => chi = {chi_a:.4f}")
        print(f"    3-star prob p_box ~ q^j:    j_stars = {j_st:.3f} ± {se_jst:.3f} (R^2={r2_jst:.4f})  |  p_box ~ s^{sp:.3f}")
        print(f"    Sign ratio |J|/sgn ~ s^-gs: gamma_s = {gam_s:.4f} ± {se_gs:.4f}  => gamma_h = {gam_h:.4f}")
        print(f"    Check: 1/(j_stars+1) = {1.0/(j_st+1.0):.4f}  |  (1-gamma_h)/(j_stars+1) = {(1.0-gam_h)/(j_st+1.0):.4f}")


def analyze_triangles(paths):
    print("\n" + "=" * 78)
    print("TRIANGLES.TEX ANALYSIS (9-Passage-Time Matching Gap)")
    print("=" * 78)
    for path in paths:
        rows = load_csv(path)
        N = int(rows[0]["N"])
        d_src = int(rows[0]["d_src"])
        samples = int(rows[0]["samples"])
        print(f"\nFile: {path}  (N={N}, d_src={d_src}, samples={samples})")

        win = [r for r in rows if int(r["ry"]) >= 2 and float(r["E_clip"]) > 0]
        if len(win) < 3:
            continue
        rys = [int(r["ry"]) for r in win]
        qs = [float(r["q_eff"]) for r in win]
        cls = [float(r["E_clip"]) for r in win]
        se_cls = [float(r["SE_E_clip"]) / max(1e-12, float(r["E_clip"])) for r in win]
        ps = [float(r["P_Gpos"]) for r in win]
        odds = [float(r["P_odd"]) for r in win]

        alpha, se_a, _, _ = wls_log_slope(rys, qs)
        j_cl, se_jcl, _, r2_cl = wls_log_slope(qs, cls, se_cls)
        j_p, se_jp, _, _ = wls_log_slope(qs, ps)
        print(f"  Window ry in [{rys[0]}, {rys[-1]}]: alpha_eff = {alpha:.4f} ± {se_a:.4f}")
        print(f"    E[min(1, Gamma_+/a_eff)] ~ q^j: j_clip = {j_cl:.3f} ± {se_jcl:.3f} (R^2={r2_cl:.4f})")
        print(f"    P(Gamma > 0) ~ q^j:             j_prob = {j_p:.3f} ± {se_jp:.3f}")
        print(f"    P(odd perm wins):               {odds[-1]:.4f} (ry={rys[-1]}) -> {odds[0]:.4f} (ry={rys[0]})")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--area", nargs="*", default=[])
    ap.add_argument("--stars", nargs="*", default=[])
    ap.add_argument("--triangles", nargs="*", default=[])
    args = ap.parse_args()
    if args.area:
        analyze_area(args.area)
    if args.stars:
        analyze_stars(args.stars)
    if args.triangles:
        analyze_triangles(args.triangles)


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""
analyze_v2.py: follow-up analysis per FOLLOWUP_PLAN.md (Track 28 forensic fixes).

Area.md (parabolic_area.cpp CSVs):
  * Calibration pooled across all --area files (weighted by samples); chi, xi fitted on
    h in [32, min(512, Nmax/2)], also [64, 512] and with h -> h-1 (UV noise-layer offset).
  * Braiding ratio with the exact theorem denominator:
        R_exact = E|A_h| / ((h/N)^2 A_0) = E_absA_over_EA * E_A_over_h2A
    and power-law vs saturation comparison on R_exact.
  * Bridge-pinning correction with pooled xi:
        bridge = (2 (1 - h/N))^(2 xi),  C_cond = cond_absA_over_W2 / bridge,
        p3_corr = p3 * bridge (same for p2, p4),
    fits of p3_corr ~ (h/N)^beta3 and ~ q_h^j3 on h >= 16, h/N <= 1/4, p3 < 0.25 (and < 0.05).
  * Pooled 2-variable WLS of log(p3/p_th) and log(R_exact) on (log(N/h), log(W(N)/r0)),
        p_th = 4 (r0/W(N))^2 (h/N)^(2-2xi) / (2(1-h/N))^(2xi).
  * Conditional 3rd-path survival p3/p2 vs h and q_h.

Triangles v2 (parabolic_triangles_v2.cpp CSVs):
  * Calibration-dependent fits (E_clip, E_vol, E_vol_half, E_vol_dbl, P_Gpos vs q_true) and
    calibration-independent fits (E_Gpos_over_aN, E_vol_unclip_over_aN2 vs rho = 2 ry / W(N)),
    on the continuum window rho in [0.10, 0.70]; Theorem A ceilings (1-chi)/chi (wide), 2/chi (narrow).

Usage:
  python3 analyze_v2.py --area out/area_N*.csv --triangles out/tri2_*.csv [--stars ...]
(--stars is passed through to analyze.py's unchanged stars analysis.)
"""
import argparse
import csv
import importlib.util
import math
import os
from collections import defaultdict

NAN = float("nan")


def load_csv(path):
    with open(path, "r") as f:
        return list(csv.DictReader(f))


def wls(xs, ys, ws=None):
    """Weighted least squares y = a + b x. Returns (b, se_b, a, n). SE scaled by residual variance."""
    pts = [(x, y, (1.0 if ws is None else ws[i])) for i, (x, y) in enumerate(zip(xs, ys))
           if math.isfinite(x) and math.isfinite(y) and (ws is None or (ws[i] > 0 and math.isfinite(ws[i])))]
    n = len(pts)
    if n < 2:
        return NAN, NAN, NAN, n
    sw = sum(w for _, _, w in pts)
    mx = sum(w * x for x, _, w in pts) / sw
    my = sum(w * y for _, y, w in pts) / sw
    sxx = sum(w * (x - mx) ** 2 for x, _, w in pts)
    sxy = sum(w * (x - mx) * (y - my) for x, y, w in pts)
    if sxx <= 0:
        return NAN, NAN, NAN, n
    b = sxy / sxx
    a = my - b * mx
    if n > 2:
        rss = sum(w * (y - a - b * x) ** 2 for x, y, w in pts)
        se = math.sqrt(rss / (n - 2) / sxx)
    else:
        se = NAN
    return b, se, a, n


def loglog(xs, ys, rel_ses=None):
    """WLS slope of log y on log x, weights 1/rel_se^2 when given."""
    lx, ly, ws = [], [], []
    for i, (x, y) in enumerate(zip(xs, ys)):
        if x > 0 and y > 0:
            lx.append(math.log(x))
            ly.append(math.log(y))
            ws.append(1.0 / rel_ses[i] ** 2 if rel_ses is not None and rel_ses[i] > 0 else 1.0)
    return wls(lx, ly, ws)


def wls2(rows, wkey="w"):
    """WLS y = c + g x1 + e x2 over dicts with x1, x2, y, w. Returns (g, se_g, e, se_e, n)."""
    pts = [r for r in rows if all(math.isfinite(r[k]) for k in ("x1", "x2", "y", wkey)) and r[wkey] > 0]
    n = len(pts)
    if n < 4:
        return NAN, NAN, NAN, NAN, n
    # Normal equations for [1, x1, x2]
    A = [[0.0] * 3 for _ in range(3)]
    bvec = [0.0] * 3
    for r in pts:
        v = (1.0, r["x1"], r["x2"])
        for i in range(3):
            bvec[i] += r[wkey] * v[i] * r["y"]
            for j in range(3):
                A[i][j] += r[wkey] * v[i] * v[j]
    inv = invert3(A)
    if inv is None:
        return NAN, NAN, NAN, NAN, n
    beta = [sum(inv[i][j] * bvec[j] for j in range(3)) for i in range(3)]
    rss = sum(r[wkey] * (r["y"] - beta[0] - beta[1] * r["x1"] - beta[2] * r["x2"]) ** 2 for r in pts)
    s2 = rss / (n - 3)
    return beta[1], math.sqrt(s2 * inv[1][1]), beta[2], math.sqrt(s2 * inv[2][2]), n


def invert3(m):
    a, b, c = m[0]
    d, e, f = m[1]
    g, h, i = m[2]
    det = a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)
    if abs(det) < 1e-300:
        return None
    return [[(e * i - f * h) / det, (c * h - b * i) / det, (b * f - c * e) / det],
            [(f * g - d * i) / det, (a * i - c * g) / det, (c * d - a * f) / det],
            [(d * h - e * g) / det, (b * g - a * h) / det, (a * e - b * d) / det]]


def fit_saturation_vs_power(hs, ratios):
    """Power law R = C (1/h)^gamma vs saturation R = R_inf - B h^p (p in {.25,.5,.75,1}); RSS on log R."""
    valid = [(h, r) for h, r in zip(hs, ratios) if h > 0 and r > 0]
    if len(valid) < 4:
        return None
    gamma, se_g, a_pow, _ = loglog([1.0 / h for h, _ in valid], [r for _, r in valid])
    rss_pow = sum((math.log(r) - (a_pow + gamma * math.log(1.0 / h))) ** 2 for h, r in valid)
    best = (float("inf"), None, None)
    ys = [r for _, r in valid]
    for p in (0.25, 0.5, 0.75, 1.0):
        u = [h ** p for h, _ in valid]
        mu, mr = sum(u) / len(u), sum(ys) / len(ys)
        suu = sum((x - mu) ** 2 for x in u)
        slope = sum((x - mu) * (y - mr) for x, y in zip(u, ys)) / suu if suu > 0 else 0.0
        r_inf = mr - slope * mu
        if r_inf > 0 and slope < 0:
            rss = sum((math.log(y) - math.log(max(1e-9, r_inf + slope * x))) ** 2 for x, y in zip(u, ys))
            if rss < best[0]:
                best = (rss, r_inf, p)
    return {"gamma": gamma, "se_gamma": se_g, "rss_pow": rss_pow, "rss_sat": best[0], "sat_Rinf": best[1]}


def fmt(x, nd=3):
    return "nan" if x is None or not math.isfinite(x) else f"{x:.{nd}f}"


# ----------------------------------------------------------------------------------------------
# Area.md
# ----------------------------------------------------------------------------------------------

def pooled_calibration(files):
    """Pool a_h^2 and W_h^2 over files weighted by samples (each file's first-r0 rows hold its calibration)."""
    acc = defaultdict(lambda: [0.0, 0.0, 0.0])  # h -> [n, sum n a^2, sum n W^2]
    for rows in files.values():
        n = int(rows[0]["samples"])
        r0min = min(int(r["r0"]) for r in rows)
        for r in rows:
            if int(r["r0"]) != r0min:
                continue
            h = int(r["h"])
            acc[h][0] += n
            acc[h][1] += n * float(r["a_h"]) ** 2
            acc[h][2] += n * float(r["W_h"]) ** 2
    cal = {}
    for h, (n, sa, sw) in sorted(acc.items()):
        cal[h] = {"n": n, "a": math.sqrt(sa / n), "W": math.sqrt(sw / n)}
    return cal


def fit_cal(cal, hlo, hhi, shift=0):
    hs = [h for h in cal if hlo <= h <= hhi]
    if len(hs) < 2:
        return NAN, NAN, NAN, NAN
    rel = [1.0 / math.sqrt(2.0 * cal[h]["n"]) for h in hs]
    x = [h - shift for h in hs]
    chi, se_chi, _, _ = loglog(x, [cal[h]["a"] for h in hs], rel)
    xi, se_xi, _, _ = loglog(x, [cal[h]["W"] for h in hs], rel)
    return chi, se_chi, xi, se_xi


def analyze_area(paths):
    print("=" * 90)
    print("AREA.MD v2 ANALYSIS (pooled calibration, exact denominator, bridge-pinning correction)")
    print("=" * 90)
    files = {p: load_csv(p) for p in paths}
    Nmax = max(int(rows[0]["N"]) for rows in files.values())
    cal = pooled_calibration(files)

    print("\n[1] Pooled calibration across files (a_h, W_h pooled as RMS weighted by samples)")
    print(f"  {'h':>5} {'n_tot':>6} {'a_pool':>8} {'W_pool':>8} {'W/sqrt(ha)':>10} {'chi_loc':>8} {'chi_loc(h-1)':>12} {'xi_loc':>7}")
    hs = sorted(cal)
    for h in hs:
        c = cal[h]
        line = f"  {h:5d} {c['n']:6.0f} {c['a']:8.4f} {c['W']:8.4f} {c['W'] / math.sqrt(h * c['a']):10.4f}"
        if 2 * h in cal:
            c2 = cal[2 * h]
            chi_l = math.log(c2["a"] / c["a"]) / math.log(2)
            chi_s = math.log(c2["a"] / c["a"]) / math.log((2 * h - 1) / (h - 1)) if h > 1 else NAN
            xi_l = math.log(c2["W"] / c["W"]) / math.log(2)
            line += f" {chi_l:8.4f} {fmt(chi_s, 4):>12} {xi_l:7.4f}"
        print(line)
    hhi = min(512, Nmax // 2)
    fits = {}
    for label, lo, hi, sh in (("h in [32, %d]" % hhi, 32, hhi, 0), ("h in [64, %d]" % hhi, 64, hhi, 0),
                              ("h-1 shifted, h in [32, %d]" % hhi, 32, hhi, 1), ("h in [8, %d] (v1 window)" % hhi, 8, hhi, 0)):
        chi, se_chi, xi, se_xi = fit_cal(cal, lo, hi, sh)
        fits[label] = (chi, xi)
        print(f"  Fit {label:28s}: chi = {fmt(chi, 4)} ± {fmt(se_chi, 4)}, xi = {fmt(xi, 4)} ± {fmt(se_xi, 4)}, "
              f"2xi-1 = {fmt(2 * xi - 1, 4)}")
    chi_p, xi_p = fits["h in [32, %d]" % hhi]
    alpha_p = chi_p / xi_p
    print(f"  => Using pooled chi = {chi_p:.4f}, xi = {xi_p:.4f} (alpha = chi/xi = {alpha_p:.4f}) below.")

    print("\n[2] Per-file, per-r0: R_exact, bridge-corrected p3, C_cond flatness")
    pooled_rows = []
    for path, rows in files.items():
        N = int(rows[0]["N"])
        n = int(rows[0]["samples"])
        print(f"\n File: {path}  (N={N}, samples={n})")
        by_r0 = defaultdict(list)
        for r in rows:
            by_r0[int(r["r0"])].append(r)
        for r0 in sorted(by_r0):
            sub = sorted(by_r0[r0], key=lambda r: int(r["h"]))
            r0W = float(sub[0]["r0_over_WN"])
            recs = []
            for r in sub:
                h = int(r["h"])
                f = h / N
                bridge = (2.0 * (1.0 - f)) ** (2.0 * xi_p)
                p3, p2, p4 = float(r["p3"]), float(r["p2"]), float(r["p4"])
                se_p3 = float(r["SE_p3"])
                R = float(r["E_absA_over_EA"]) * float(r["E_A_over_h2A"])
                se_R = float(r["SE_A_over_h2A"])
                rec = {"h": h, "f": f, "q": float(r["q_h"]), "bridge": bridge, "p3": p3, "p2": p2, "p4": p4,
                       "se_p3": se_p3, "p3c": p3 * bridge, "p2c": p2 * bridge, "p4c": p4 * bridge,
                       "R": R, "se_R": se_R, "C": float(r["cond_absA_over_W2"]) / bridge,
                       "AnAp": float(r["Aneg_over_Apos"])}
                recs.append(rec)
                if p3 > 0 and se_p3 > 0 and R > 0:
                    pth = 4.0 * r0W ** 2 * f ** (2.0 - 2.0 * xi_p) / (2.0 * (1.0 - f)) ** (2.0 * xi_p)
                    pooled_rows.append({"N": N, "h": h, "f": f, "p3": p3, "r0W": r0W,
                                        "x1": math.log(N / h), "x2": math.log(1.0 / r0W),
                                        "yp": math.log(p3 / pth), "wp": (p3 / se_p3) ** 2,
                                        "yR": math.log(R), "wR": (R / se_R) ** 2 if se_R > 0 else 0.0})
            print(f"\n  r0={r0:3d} (r0/W(N)={r0W:.2f})")
            print(f"    {'h':>4} {'h/N':>7} {'R_exact':>8} {'A-/A+':>6} {'C_cond':>7} {'p3':>8} {'p3_corr':>8} {'p3/p2':>7}")
            for rc in recs:
                if rc["h"] >= 4:
                    p3p2 = rc["p3"] / rc["p2"] if rc["p2"] > 0 else NAN
                    print(f"    {rc['h']:4d} {rc['f']:7.4f} {rc['R']:8.4f} {rc['AnAp']:6.3f} {rc['C']:7.3f} "
                          f"{rc['p3']:8.5f} {rc['p3c']:8.5f} {fmt(p3p2, 4):>7}")
            Cs = [rc["C"] for rc in recs if 4 <= rc["h"] <= N // 2 and rc["p3"] > 0]
            if Cs and r0W <= 0.95:
                m = sum(Cs) / len(Cs)
                sd = math.sqrt(sum((c - m) ** 2 for c in Cs) / max(1, len(Cs) - 1))
                flag = "OK (4.00 ± 0.15 expected)" if abs(m - 4.0) <= 0.15 else "CHECK: outside 4.00 ± 0.15"
                print(f"    C_cond over h in [4, N/2]: mean {m:.3f}, sd {sd:.3f}, range [{min(Cs):.3f}, {max(Cs):.3f}]  -> {flag}")
            for plim in (0.25, 0.05):
                win = [rc for rc in recs if rc["h"] >= 16 and rc["f"] <= 0.25 and 0 < rc["p3"] < plim]
                if len(win) < 3:
                    print(f"    window h>=16, h/N<=1/4, p3<{plim}: only {len(win)} points")
                    continue
                rel = [rc["se_p3"] / rc["p3"] for rc in win]
                b3, sb3, _, nn = loglog([rc["f"] for rc in win], [rc["p3c"] for rc in win], rel)
                j3, sj3, _, _ = loglog([rc["q"] for rc in win], [rc["p3c"] for rc in win], rel)
                j3raw, _, _, _ = loglog([rc["q"] for rc in win], [rc["p3"] for rc in win], rel)
                print(f"    window h>=16, h/N<=1/4, p3<{plim} ({nn} pts, h {win[0]['h']}..{win[-1]['h']}): "
                      f"p3_corr ~ (h/N)^{fmt(b3)} ± {fmt(sb3)}; p3_corr ~ q^{fmt(j3)} ± {fmt(sj3)} (raw p3: q^{fmt(j3raw)}); "
                      f"beta3/chi = {fmt(b3 / chi_p)}")
            win = [rc for rc in recs if rc["h"] >= 16 and rc["f"] <= 0.25 and rc["R"] > 0]
            comp = fit_saturation_vs_power([rc["h"] for rc in win], [rc["R"] for rc in win])
            if comp:
                verdict = ("POWER-LAW" if comp["rss_pow"] < comp["rss_sat"]
                           else f"SATURATION (R_inf≈{fmt(comp['sat_Rinf'], 2)})")
                print(f"    R_exact ~ (N/h)^gamma on h>=16, h/N<=1/4: gamma = {fmt(comp['gamma'], 4)} ± {fmt(comp['se_gamma'], 4)} "
                      f"(RSS_pow={comp['rss_pow']:.2e} vs RSS_sat={comp['rss_sat']:.2e} -> {verdict})")
            win = [rc for rc in recs if rc["h"] >= 16 and rc["f"] <= 0.25 and rc["p3"] > 0 and rc["p2"] > 0]
            if len(win) >= 3:
                sh, ssh, _, _ = loglog([rc["h"] for rc in win], [rc["p3"] / rc["p2"] for rc in win])
                sq, ssq, _, _ = loglog([rc["q"] for rc in win], [rc["p3"] / rc["p2"] for rc in win])
                print(f"    p3/p2 ~ h^{fmt(sh)} ± {fmt(ssh)}, ~ q^{fmt(sq)} ± {fmt(ssq)}")

    print("\n[3] Pooled 2-variable WLS: log(Y) = c + gamma_h log(N/h) + eta log(W(N)/r0)")
    print(f"    p_th = 4 (r0/W)^2 (h/N)^(2-2xi) / (2(1-h/N))^(2xi), xi = {xi_p:.4f}; implied j3 = (2 - 2xi - gamma_h)/chi")
    subsets = [
        ("all N, h>=16, h/N<=1/4, p3<0.25", lambda r: r["h"] >= 16 and r["f"] <= 0.25 and r["p3"] < 0.25),
        ("N<=512, h>=8, h/N<=1/4, p3<0.05", lambda r: r["N"] <= 512 and r["h"] >= 8 and r["f"] <= 0.25 and r["p3"] < 0.05),
        ("all N, h>=16, h/N<=1/4, p3<0.05", lambda r: r["h"] >= 16 and r["f"] <= 0.25 and r["p3"] < 0.05),
        ("N<=512, h>=8, h/N<=1/4, p3<0.02", lambda r: r["N"] <= 512 and r["h"] >= 8 and r["f"] <= 0.25 and r["p3"] < 0.02),
        ("N=1024 only, h>=16, h/N<=1/4, p3<0.25", lambda r: r["N"] == 1024 and r["h"] >= 16 and r["f"] <= 0.25 and r["p3"] < 0.25),
    ]
    print(f"    {'subset':40s} {'n':>4} {'gamma_h(p3/p_th)':>18} {'gamma_h(R_exact)':>18} {'eta(p3/p_th)':>14} "
          f"{'j3 (chi fit)':>13} {'j3 (2xi-1)':>11}")
    for label, cond in subsets:
        sel = [r for r in pooled_rows if cond(r)]
        gp, sgp, ep, sep, n = wls2([dict(r, y=r["yp"], w=r["wp"]) for r in sel])
        gR, sgR, _, _, _ = wls2([dict(r, y=r["yR"], w=r["wR"]) for r in sel])
        j3a = (2 - 2 * xi_p - gp) / chi_p if math.isfinite(gp) else NAN
        j3b = (2 - 2 * xi_p - gp) / (2 * xi_p - 1) if math.isfinite(gp) else NAN
        print(f"    {label:40s} {n:4d} {fmt(gp, 4):>8} ± {fmt(sgp, 4):<7} {fmt(gR, 4):>8} ± {fmt(sgR, 4):<7} "
              f"{fmt(ep, 4):>6} ± {fmt(sep, 4):<6} {fmt(j3a):>13} {fmt(j3b):>11}")
    print("    (R_exact weights use SE_A_over_h2A as the SE of R_exact; the CSV has no separate SE for E|A|.)")
    return chi_p, xi_p, cal


# ----------------------------------------------------------------------------------------------
# Triangles v2
# ----------------------------------------------------------------------------------------------

def analyze_triangles_v2(paths, chi, xi, cal):
    # chi-dependent quantities (Theorem A ceilings, unclipped-slope conversions) are reported both for the
    # pooled Area fit and for the 2+1D KPZ reference chi = 7/29 assumed in FOLLOWUP_PLAN.md.
    refs = [("pooled fit", chi, xi), ("KPZ 7/29", 7.0 / 29.0, 0.5 * (1 + 7.0 / 29.0))]
    print()
    print("=" * 90)
    print("TRIANGLES v2 ANALYSIS (self-calibrated q_true, Eq. (3.11) vol, calibration-free unclipped)")
    print("=" * 90)
    print("  j_X = slope of log E[X] on log q_true: independent of chi. Ceilings and unclipped conversions depend on chi:")
    for lab, c, x in refs:
        a = c / x
        print(f"  [{lab:10s}] chi = {c:.4f}, xi = {x:.4f}, alpha = {a:.4f}: ceilings wide (1-chi)/chi = {(1 - c) / c:.3f}, "
              f"narrow 2/chi = {2 / c:.3f}; s_G threshold 4 alpha = {4 * a:.3f} (ceiling 1/xi = {1 / x:.3f}); "
              f"s_vu threshold 5 alpha = {5 * a:.3f} (ceiling 2)")
    alpha = chi / xi
    summary = []
    for path in paths:
        rows = load_csv(path)
        if "E_vol" not in rows[0]:
            print(f"\n  {path}: not a parabolic_triangles_v2 CSV, skipped")
            continue
        N = int(rows[0]["N"])
        mode = rows[0]["mode"]
        aN = float(rows[0]["aN"])
        WN = float(rows[0]["WN"])
        n = int(rows[0]["samples"])
        d = rows[0]["d_src"] if mode != "narrow" else "ry"
        print(f"\n File: {path}  (N={N}, mode={mode}, d_src={d}, samples={n})")
        ref = cal.get(N, {}).get("a") if cal else None
        if ref:
            print(f"  a_cal(N) = {aN:.4f} vs pooled Area a({N}) = {ref:.4f} ({100 * (aN / ref - 1):+.2f}%), W_ref(N) = {WN:.3f}")
        else:
            print(f"  a_cal(N) = {aN:.4f} (no pooled Area a({N}) to compare), W_ref(N) = {WN:.3f}")
        R = []
        for r in rows:
            R.append({k: (float(v) if k != "mode" else v) for k, v in r.items()})
        bad = []
        for r in R:
            ok1 = 0 <= r["E_vol"] <= r["E_clip"] + 1e-12 <= r["P_Gpos"] + 2e-12 <= 1 + 1e-12
            ok2 = r["E_vol_dbl"] <= r["E_vol"] + 1e-12 <= r["E_vol_half"] + 2e-12
            if not (ok1 and ok2):
                bad.append(int(r["ry"]))
        print(f"  Ordering 0 <= vol <= clip <= P <= 1 and vol_dbl <= vol <= vol_half: "
              f"{'OK on all rows' if not bad else 'VIOLATED at ry=' + str(bad)}")
        print(f"  {'ry':>4} {'rho':>6} {'q_true':>7} {'P(G>0)':>8} {'E_clip':>9} {'E_vol':>9} {'EG+/aN':>9} {'Evu/aN2':>10} {'Evu/rho^2':>9} {'P_odd':>6}")
        for r in R:
            print(f"  {int(r['ry']):4d} {r['rho']:6.3f} {r['q_true']:7.4f} {r['P_Gpos']:8.5f} {r['E_clip']:9.6f} {r['E_vol']:9.6f} "
                  f"{r['E_Gpos_over_aN']:9.6f} {r['E_vol_unclip_over_aN2']:10.3e} {r['E_vol_unclip_over_aN2'] / r['rho'] ** 2:9.4f} "
                  f"{r['P_odd']:6.4f}{'  (rho>1)' if r['rho'] > 1 else ''}")
        thr = 3.0 if mode != "narrow" else 8.0
        res = {"path": os.path.basename(path), "N": N, "mode": mode}
        for wlabel, lo, hi in (("rho in [0.10, 0.70]", 0.10, 0.70), ("rho in [0.10, 1.00]", 0.10, 1.00)):
            win = [r for r in R if lo <= r["rho"] <= hi]
            if len(win) < 2:
                print(f"  Window {wlabel}: only {len(win)} rows")
                continue
            ry = [r["ry"] for r in win]
            q = [r["q_true"] for r in win]
            rho = [r["rho"] for r in win]
            a_t, sa_t, _, _ = loglog(ry, q)

            def jfit(key, sekey=None):
                rel = [r[sekey] / r[key] if sekey and r[key] > 0 else 0 for r in win] if sekey else None
                return loglog(q, [r[key] for r in win], rel)[:2]

            jc, sjc = jfit("E_clip", "SE_E_clip")
            jv, sjv = jfit("E_vol", "SE_E_vol")
            jvh, _ = jfit("E_vol_half")
            jvd, _ = jfit("E_vol_dbl")
            jp, sjp = jfit("P_Gpos", "SE_P_Gpos")
            sG, ssG, _, _ = loglog(rho, [r["E_Gpos_over_aN"] for r in win],
                                   [r["SE_Gpos_over_aN"] / r["E_Gpos_over_aN"] if r["E_Gpos_over_aN"] > 0 else 0 for r in win])
            sV, ssV, _, _ = loglog(rho, [r["E_vol_unclip_over_aN2"] for r in win],
                                   [r["SE_vol_unclip_over_aN2"] / r["E_vol_unclip_over_aN2"] if r["E_vol_unclip_over_aN2"] > 0 else 0 for r in win])
            a7 = refs[1][1] / refs[1][2]
            jG = (sG - a7) / a7
            jV = (sV - 2 * a7) / a7
            print(f"  Window {wlabel} ({len(win)} rows, ry {int(ry[0])}..{int(ry[-1])}):")
            print(f"    alpha_true = {fmt(a_t, 4)} ± {fmt(sa_t, 4)}  (expect 0.385-0.405)")

            def flag(j):
                if not math.isfinite(j):
                    return ""
                out = f"[{'>' if j > thr else '<'} {thr:g}]"
                over = [lab for lab, c, _ in refs if j > ((1 - c) / c if mode != "narrow" else 2 / c)]
                return out + (f" above ceiling ({', '.join(over)})" if over else "")
            print(f"    j_clip = {fmt(jc)} ± {fmt(sjc)} {flag(jc)}   j_vol = {fmt(jv)} ± {fmt(sjv)} {flag(jv)}")
            print(f"    j_vol_half = {fmt(jvh)} {flag(jvh)}   j_vol_dbl = {fmt(jvd)} {flag(jvd)}   j_prob = {fmt(jp)} ± {fmt(sjp)} {flag(jp)}")
            conv = []
            for lab, c, x in refs:
                a = c / x
                conv.append(f"{lab}: j_unclip = {fmt((sG - a) / a)}, j_vu = {fmt((sV - 2 * a) / a)}")
            print(f"    s_G  = dlog(E[G+]/aN)/dlog(rho)           = {fmt(sG)} ± {fmt(ssG)}")
            print(f"    s_vu = dlog(E[vol_unclip]/aN^2)/dlog(rho) = {fmt(sV)} ± {fmt(ssV)}")
            print(f"      -> {'; '.join(conv)}")
            if lo == 0.10 and hi == 0.70:
                res.update(alpha=a_t, jc=jc, sjc=sjc, jv=jv, sjv=sjv, jvh=jvh, jvd=jvd, jp=jp, sG=sG, ssG=ssG, jG=jG,
                           sV=sV, ssV=ssV, jV=jV, nwin=len(win))
        summary.append(res)

    if summary:
        print("\n  Summary (window rho in [0.10, 0.70]; j_unc and j_vu converted with the KPZ 7/29 alpha):")
        print(f"  {'file':28s} {'N':>4} {'mode':>6} {'n':>2} {'alpha':>6} {'j_clip':>7} {'j_vol':>7} {'j_v/2':>6} {'j_v*2':>6} "
              f"{'j_prob':>6} {'s_G':>6} {'j_unc':>6} {'s_vu':>6} {'j_vu':>6}")
        for s in summary:
            if "jc" not in s:
                print(f"  {s['path']:28s} {s['N']:4d} {s['mode']:>6}  (too few rows in window)")
                continue
            print(f"  {s['path']:28s} {s['N']:4d} {s['mode']:>6} {s['nwin']:2d} {fmt(s['alpha'], 3):>6} {fmt(s['jc']):>7} {fmt(s['jv']):>7} "
                  f"{fmt(s['jvh'], 2):>6} {fmt(s['jvd'], 2):>6} {fmt(s['jp'], 2):>6} {fmt(s['sG']):>6} {fmt(s['jG'], 2):>6} "
                  f"{fmt(s['sV']):>6} {fmt(s['jV'], 2):>6}")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--area", nargs="*", default=[])
    ap.add_argument("--triangles", nargs="*", default=[])
    ap.add_argument("--stars", nargs="*", default=[])
    ap.add_argument("--chi", type=float, default=None, help="override chi for triangles (default: pooled Area fit)")
    ap.add_argument("--xi", type=float, default=None, help="override xi (default: pooled Area fit)")
    args = ap.parse_args()

    chi, xi, cal = 0.2414, 0.6207, {}
    if args.area:
        chi, xi, cal = analyze_area(args.area)
    if args.chi is not None:
        chi = args.chi
    if args.xi is not None:
        xi = args.xi
    if args.triangles:
        analyze_triangles_v2(args.triangles, chi, xi, cal)
    if args.stars:
        spec = importlib.util.spec_from_file_location("analyze_v1", os.path.join(os.path.dirname(os.path.abspath(__file__)), "analyze.py"))
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        print()
        mod.analyze_stars(args.stars)


if __name__ == "__main__":
    main()

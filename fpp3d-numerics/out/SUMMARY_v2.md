# fpp3d-numerics v2: results of FOLLOWUP_PLAN.md (2026-12-18)

Machine: Apple M5 Max (18 cores), 64 GB; 16 OpenMP threads. Commands: `../run_plan.sh v2`
(Stages A+B exactly as in FOLLOWUP_PLAN.md) and Stage C below. Full analyzer output: `analysis_v2.txt`.

```
python3 analyze_v2.py \
  --area out/area_N128.csv out/area_N256.csv out/area_N512.csv out/area_N1024_s3000.csv \
  --triangles out/tri2_N128_wide.csv out/tri2_N256_wide.csv out/tri2_N256_wide_d11.csv \
              out/tri2_N512_wide.csv out/tri2_N128_narrow.csv out/tri2_N256_narrow.csv
```

## What was built

- `parabolic_triangles_v2.cpp`: Upgrades A (self-calibration a_cal(t), W_ref(t) = 0.750 sqrt(t a_cal(t)),
  a_true(ry) = a_cal(r_eff) with W_ref(r_eff) = 2 ry), B (all five raw gaps, Eq. (3.11) vol at
  lambda = 0.5, 1, 2, calibration-free unclipped observables, CSV columns as specified) and C
  (coupled narrow, d_src = ry, shared noise). Writes `<name>_cal.csv` with the full a_cal(t) table.
  Deviations from the plan: seeds depend only on the sample index (results independent of thread
  count); narrow ry list implemented as {2,3,4,6,8,12,16,...} with ry <= 0.85 w_est, which reproduces
  the plan's lists for N=128 and N=256.
- `analyze_v2.py`: all Priority 1 fixes (pooled calibration on h >= 32, R_exact, bridge correction,
  C_cond, p3_corr fits, pooled 2-variable WLS, p3/p2, Triangles v2 fits). Because the Theorem A
  ceilings and the unclipped-slope conversions depend on chi, they are reported both for the pooled
  Area fit (chi = 0.2543) and for the KPZ reference 7/29 assumed in the plan.
- Runtimes: 1.6, 6.0, 3.7, 16.7, 18.1 and 54.6 min. The coupled narrow runs evolve 3K DP grids per
  sample, so they took ~3x the plan's estimate.

## Sanity checks

| check | result |
|---|---|
| Ordering 0 <= vol <= clip <= P <= 1, vol_dbl <= vol <= vol_half | OK on every row of all six runs |
| a_cal(N) vs pooled Area a(N) | N=128: +0.28% (wide), +0.77% (narrow); N=256: +0.77%, +0.50% (d11), -0.21% (narrow); N=512: +2.20% (each ~1.3-1.4% statistical, ~1.5 sigma) |
| alpha_true in window rho in [0.10, 0.70], expected 0.385-0.405 | **Not met**: 0.471 (N=128), 0.416 (256), 0.424 (512); narrow 0.448, 0.433. The window sits at small r_eff, where local chi is still inflated by the h-1 UV transient, so q_true-based j's are likely biased low. |
| Theorem A ceiling (wide) | No window j exceeds 3.143 (7/29). j_vol = 3.06 at N=512 exceeds the pooled-fit ceiling (1-chi)/chi = 2.93; local j_vol_dbl reaches 3.37. |
| Theorem A ceiling (narrow) | All window j's below 8.286 and below 7.87 (pooled fit). |

Pooled calibration (Area, h in [32, 512], 12500 samples at h <= 64, 3000 at h = 512):
chi = 0.2543 +/- 0.0027, xi = 0.6201 +/- 0.0021 (2xi-1 = 0.2402); h in [64, 512]: chi = 0.2507 +/- 0.0043;
h-1 shifted: chi = 0.2514; v1 window h in [8, 512]: chi = 0.2745. W/sqrt(h a) = 0.74-0.76 for h >= 32.

## Decisive question 1: wide (theta=0) Eq. (3.11) j_vol across N

Window rho in [0.10, 0.70] (j = slope vs q_true; does not depend on chi):

| run | rows | j_vol | j_clip | j_vol_half | j_vol_dbl | j_prob |
|---|---|---|---|---|---|---|
| N=128 wide (d=14) | 4 | 2.47 +/- 0.19 | 2.44 +/- 0.16 | 2.39 | 2.29 | 2.26 |
| N=256 wide (d=22) | 4 | 2.83 +/- 0.14 | 2.75 +/- 0.14 | 2.79 | 2.81 | 2.32 |
| N=256 d_src=11 | 4 | 3.00 +/- 0.06 | 2.84 +/- 0.06 | 2.85 | 2.88 | 2.21 |
| N=512 wide (d=33) | 5 | **3.06 +/- 0.03** | 2.92 +/- 0.03 | 2.75 | 3.23 | 2.29 |

N=512 local doubling slopes (ry -> 2ry): j_vol = 3.03, 3.10, 3.05, 2.90, 2.60 at rho = 0.12-0.24,
0.18-0.36, 0.24-0.48, 0.36-0.72, 0.48-0.96; j_clip = 2.89, 2.97, 2.91, 2.83, 2.57.

Reading: j_vol and j_clip rise monotonically with N (2.47 -> 2.83 -> 3.06; 2.44 -> 2.75 -> 2.92).
j_vol first clears 3 at N=512 and is not converged. The answer depends on the clipping scale at the
~0.25 level (j_vol_half 2.75 vs j_vol_dbl 3.23 at N=512). d_src insensitivity holds to ~0.1-0.17
(about 1 sigma). P(Gamma > 0) stays at j_prob ~2.2-2.3, confirming the audit that the probability
alone does not give j > 3.

## Decisive question 2: calibration-free unclipped wide exponents (vs rho)

| run | s_G = dlog(E[G+]/aN)/dlog(rho) | s_vu = dlog(E[vol_unclip]/aN^2)/dlog(rho) |
|---|---|---|
| N=128 | 1.579 +/- 0.031 | 2.032 +/- 0.022 |
| N=256 | 1.564 +/- 0.043 | 2.002 +/- 0.029 |
| N=256 d=11 | 1.590 +/- 0.020 | 2.010 +/- 0.090 |
| N=512 | 1.660 +/- 0.032 | 2.210 +/- 0.048 |

Thresholds for j = 3: s_G = 4 alpha = 1.556 (7/29) or 1.640 (pooled fit); s_vu = 5 alpha = 1.944 or 2.050.
Ceilings: s_G <= 1/xi = 1.611; s_vu <= 2.

- s_G sits between the two thresholds at N=128/256 and above both at N=512. These observables are
  calibration-free, but the threshold is not: whether they clear j = 3 is the question chi < 1/4 itself.
- E[vol_unclip]/(aN^2 rho^2) is ~0.25-0.31 across rho = 0.1-3 at every N: E_vol_unclip tracks rho^2 up
  to a constant ~0.28.
- **s_vu = 2.21 +/- 0.05 at N=512 exceeds the plan's "exact universal ceiling 2"** (and s_G = 1.66 is
  ~1.5 sigma above 1/xi). In this window E_vol_unclip/rho^2 rises from 0.20 (rho=0.06) to 0.30
  (rho=0.48), then flattens. Either the ceiling holds only asymptotically, not for local slopes, or the
  small-rho rows are still pre-asymptotic. Worth checking the ceiling argument.

## Decisive question 3: true coupled narrow (theta=1, d_src = ry), threshold 8

| run | window | j_clip | j_vol | j_vol_half | j_vol_dbl | j_prob |
|---|---|---|---|---|---|---|
| N=128 narrow | rho in [0.10, 0.70], 3 rows | 7.23 +/- 0.19 | 7.64 +/- 0.32 | 7.61 | 8.04 | 4.57 |
| N=256 narrow | rho in [0.10, 0.70], 4 rows | 6.42 +/- 0.41 | 6.77 +/- 0.61 | 6.83 | 7.80 | 4.41 |
| N=128 narrow | rho in [0.10, 1.00], 4 rows | 6.76 +/- 0.17 | 7.25 +/- 0.16 | 7.17 | 7.75 | 4.81 |
| N=256 narrow | rho in [0.10, 1.00], 5 rows | 7.24 +/- 0.45 | 7.49 +/- 0.47 | 7.06 | 7.82 | 4.75 |

N=256 local slopes (uncapped): j_vol = 8.64 (ry 2->4), 6.48 (3->6), 7.04 (4->8).

Reading: the narrow route does **not** clear 8 at N = 128 or 256: j_vol ~6.8-7.6, j_clip ~6.4-7.2,
with no upward trend from N=128 to N=256. Statistics are thin at small ry (P(Gamma>0) = 0.95% at
ry=2, N=256: 57 positive samples of 6000), so the N=256 values carry +/-0.4-0.6.

## Decisive question 4: Area.md with analyze_v2.py (N=1024, 3000 samples)

R_exact = E|A_h| / ((h/N)^2 A_0) at N=1024:

| r0/W(N) | h/N = 1/4 | 1/16 | 1/64 | 1/128 | gamma on R_exact (h>=16, h/N<=1/4) | beta3/chi (bridge-corrected) |
|---|---|---|---|---|---|---|
| 0.16 | 1.48 | 1.86 | 2.03 | 1.94 | 0.117 +/- 0.013 | 2.80 |
| 0.29 | 1.33 | 1.43 | 1.20 | 1.14 | -0.025 +/- 0.024 | 3.07 |
| 0.55 | 1.23 | 1.39 | 1.45 | 1.64 | 0.070 +/- 0.013 | 2.89 |
| 0.90 | 1.16 | 1.27 | 1.40 | 1.59 | 0.077 +/- 0.008 | 2.69 |
| 1.41 | 1.10 | 1.20 | 1.36 | 1.46 | 0.081 +/- 0.005 | 2.65 |
| 2.01 | 1.05 | 1.16 | 1.31 | 1.38 | 0.080 +/- 0.002 | 2.55 |

Pooled 2-variable WLS (all four Area files):

| subset | n | gamma_h (p3/p_th) | gamma_h (R_exact) | eta | j3 = (2-2xi-gamma_h)/chi | same with chi = 2xi-1 |
|---|---|---|---|---|---|---|
| all N, h>=16, h/N<=1/4, p3<0.25 | 121 | 0.058 +/- 0.006 | 0.065 +/- 0.006 | 0.213 +/- 0.007 | 2.76 | 2.92 |
| N<=512, h>=8, p3<0.05 (audit's subset) | 64 | -0.001 +/- 0.012 | 0.048 +/- 0.013 | 0.146 +/- 0.015 | 2.99 | 3.17 |
| all N, h>=16, p3<0.05 | 71 | 0.011 +/- 0.010 | 0.055 +/- 0.013 | 0.141 +/- 0.013 | 2.94 | 3.12 |
| N<=512, h>=8, p3<0.02 | 44 | -0.001 +/- 0.019 | 0.044 +/- 0.024 | 0.123 +/- 0.030 | 2.99 | 3.17 |
| N=1024 only, h>=16, p3<0.25 | 48 | 0.063 +/- 0.006 | 0.079 +/- 0.006 | 0.195 +/- 0.008 | 2.74 | 2.90 |

Reading:
- On the audit's own subset this analysis reproduces the audit's numbers (gamma_h = -0.001 vs -0.0018,
  eta = 0.146 vs 0.146), so the implementations agree.
- **R_exact does not stay flat at 1.30-1.50 down to h/N = 0.0078.** With the 3000-sample N=1024 run,
  R_exact keeps rising as h/N decreases for every r0/W >= 0.55 (e.g. 1.16 -> 1.59 at r0 ~ 0.9 W(N)),
  gamma on R_exact is 0.07-0.08, and the pooled gamma_h on R_exact is 0.044-0.079 in every subset.
  Only r0 ~ 0.3 W(N) looks saturated. The audit's flat R_exact (1.30-1.36 at r0 ~ 0.93) used the
  600-sample N=1024 file.
- gamma_h on p3/p_th is ~0 only on the dilute subsets (p3 < 0.05, dominated by small r0 or small h);
  on the full clean window and on N=1024 alone it is 0.058-0.063.
- Bridge-corrected j3: beta3/chi = 2.55-3.07 at N=1024 with the pooled chi; pooled implied j3 = 2.74-2.99
  (chi fit) or 2.90-3.17 (chi = 2xi-1). Note that with gamma_h = 0 this formula gives
  j3 = (2-2xi)/chi, i.e. (1-chi)/chi under xi = (1+chi)/2, which exceeds 3 exactly when chi < 1/4.
  So "j3 = 3.14 > 3" restates chi ~ 0.2414; it is not an independent test.
- C_cond = cond_absA_over_W2 / bridge: mean 3.7-4.5 per (N, r0), with h-trends of +/-15%; many rows fall
  outside the plan's 4.00 +/- 0.15.

## Caveats

- Fit SEs treat rows as independent. Rows at different h (Area) or ry (Triangles) come from the same
  samples and are positively correlated, so all quoted SEs are optimistic.
- The pooled chi = 0.2543 (h in [32, 512]) is itself drifting (local doubling chi 0.23-0.26 over h = 64-512);
  chi-dependent ceilings and thresholds are shown under both the fit and 7/29.
- Narrow-mode statistics at ry = 2-3 rest on 57-451 positive samples (N=256: 57 and 114; N=128: 195 and 451).

# fpp3d-numerics: Stage 1 + Stage 2 results (2026-12-18)

Machine: Apple M5 Max, 18 cores (6P + 12E), 64 GB. Apple Clang 21 + Homebrew libomp,
16 OpenMP threads. Commands are exactly the README run plan (see `../run_plan.sh`).
Raw per-run output: `*.csv`, `*.log`. Full analyzer output: `analysis.txt`.

## Sanity checks

- `boundary_hits=0` on every area run.
- `clamp_hits`: the original `int8` step storage overflowed at N=256 (`clamp_hits=9288000`,
  exactly 3096 per sample, the outer 3-cell frame on the first backward step from the
  destination). Those cells are never read by traced geodesics (they coincide with the
  `boundary_hits` guard and `boundary_hits=0`), so N=128/256 results are unaffected.
  Step storage was switched to `int16` before Stage 2; N=512 and N=1024 have `clamp_hits=0`.
- Stars: `sgn/det = 1.000000`, `max_err <= 8.4e-13` on every run.
- Stars alpha: analyzer window fit (s in [2, ...]) gives 0.47-0.49 because it includes the
  lattice regime s <= 4 (local alpha ~0.6). Local doubling slopes for s = 12-32 give
  alpha = 0.38-0.40, matching the README's expected 0.38-0.39.

## Area.md: j3 (need > 3 for unsigned p3 <~ q^3)

| r0/W(N) | N=128 | N=256 | N=512 | N=1024 (600) | N=1024 (3000) |
|---|---|---|---|---|---|
| ~0.3  | 2.86 | 3.10 | 3.34 | 3.11 +/- 0.15 | 3.48 +/- 0.12 |
| ~0.55 | 2.78 | 3.20 | 3.10 | 3.10 +/- 0.08 | 3.19 +/- 0.15 |
| ~0.93 | 2.65 | 3.09 | 3.08 | 3.01 +/- 0.05 | 3.03 +/- 0.12 |
| ~1.45 | 2.46 | 2.77 | 2.91 | 2.85 | 2.85 +/- 0.09 |
| ~2.0  | 2.19 | 2.46 | 2.60 | 2.52 | 2.59 +/- 0.06 |

## Area.md: gamma (E|A|/E[A] ~ (N/h)^gamma)

N=1024 columns: the 600-sample Stage 2 run and an independent 3000-sample run (seed 46,
`area_N1024_s3000.*`, 18 threads, 39.5 min, boundary_hits=0, clamp_hits=0).

| r0/W(N) | N=128 | N=256 | N=512 | N=1024 (600) | N=1024 (3000) |
|---|---|---|---|---|---|
| ~0.3  | 0.164 | 0.113 | 0.046 | 0.51 +/- 0.15 (noise) | 0.026 +/- 0.016 |
| ~0.55 | 0.056 | 0.048 | 0.057 | 0.35 +/- 0.12 (noise) | 0.080 +/- 0.010 |
| ~0.93 | 0.074 | 0.055 | 0.069 | 0.101 +/- 0.027 | 0.072 +/- 0.005 |
| ~1.45 | 0.077 | 0.064 | 0.114 | 0.109 +/- 0.015 | 0.104 +/- 0.007 |
| ~2.0  | 0.073 | 0.071 | 0.086 | 0.058 +/- 0.005 | 0.088 +/- 0.004 |

The 600-sample N=1024 outliers at r0/W ~0.3 and ~0.55 were noise: in that run mean
E[A]/(h^2 A) was ~0.82-0.85 and E[A] was near 0 at small h. With 3000 samples
E[A]/(h^2 A) = 0.98-1.03 there and gamma = 0.026 and 0.080.

Combined braiding bound (1-gamma)/(j3+1) at r0 ~ W(N): 0.254 (N=128), 0.231, 0.228, 0.230 (N=1024, 3000).
At r0 ~ 2 W(N): 0.290, 0.269, 0.254, 0.254. Calibration chi at N=1024 (3000 samples): 0.2697 +/- 0.0058.

## Stars (periodic torus)

| run | j_stars | gamma_h | (1-gamma_h)/(j_stars+1) |
|---|---|---|---|
| S=128, v=0.04 | 1.63 | 0.325 | 0.257 |
| S=256, v=0.025 | 2.08 | 0.327 | 0.219 |
| S=256, v=0.015, T_burn=3000 | 2.10 | 0.401 | 0.194 |

## Triangles (9-passage-time matching gap)

| run | j_clip | threshold |
|---|---|---|
| N=128 wide (d_src ~ W(N)) | 4.19 +/- 0.21 | > 3 |
| N=256 wide (d_src ~ W(N)) | 3.96 +/- 0.12 | > 3 |
| N=128 narrow (d_src = 3) | 7.01 +/- 0.62 | > 8 |

## Reading

1. j3 rose from N=128 to N=256 and then plateaued at 3.0-3.1 for r0 <~ W(N) through N=1024;
   below 3 at every N for r0 >~ 1.4 W(N). The unsigned route p3 <~ q^3 is marginal at best.
2. gamma depends on the regime r0/W(N):
   - r0 >~ 0.5 W(N): gamma does not shrink toward 0. At r0 ~ 0.9 W(N) it is flat at ~0.07
     (0.074, 0.055, 0.069, 0.072 +/- 0.005); at r0 ~ 1.4-2 W(N) it drifts up to ~0.09-0.10.
     All above the README's 0.035 threshold, favouring "Universe 2" (power-law braiding).
   - r0 ~ 0.3 W(N): gamma decreases steadily with N (0.164, 0.113, 0.046, 0.026 +/- 0.016),
     consistent with saturation ("Universe 1") in that regime.
   The analyzer's saturation/power-law label still flips between r0 (RSS margins are small),
   so these are trends rather than clean model selections.
3. The combined braiding bound (1-gamma)/(j3+1) is ~0.22-0.23 at r0 <~ W(N) and stable across
   N = 256-1024 (0.230 at N=1024 with 3000 samples): the most stable sub-1/4 signal in the
   data. At r0 ~ 2 W(N) it stays above 1/4 (0.254).
4. Stars: j_stars ~2.1, far below 3 (unsigned route fails), but strong sign cancellation
   (gamma_h ~0.33-0.40) gives (1-gamma_h)/(j_stars+1) ~0.19-0.22.
5. Triangles wide passes (> 3, drifting down slightly with N); narrow is below 8.

## Caveat

The calibration chi plateaus at ~0.27 (N=512: 0.2732, N=1024: 0.2734 and 0.2697), not ~0.24. Either
corrections to scaling are still strong at N=1024 or all exponents above are effective
(pre-asymptotic) values.

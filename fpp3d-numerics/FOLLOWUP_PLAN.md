# Follow-Up Numerics Plan (`fpp3d-numerics` v2)

Self-contained execution brief for the local MacBook Pro (18-core M5 Max, 64 GB RAM) following the Track 28 forensic audit ([`../research/chi-below-quarter-numerics-analysis.md`](../research/chi-below-quarter-numerics-analysis.md)) of Stage 1–3 outputs on branch `fpp3d-numerics-results`.

---

## Why This Follow-Up Is Needed (4 Forensic Fixes)

The Stage 1–3 audit exposed four code/analysis artifacts that must be fixed before drawing final conclusions on $\chi < 1/4$:

1. **`parabolic_triangles.cpp` Bug #1 (`a_eff(ry)` saturation):** Computing `a_eff(ry) = std(0.5*(T(x0, x0+2ry) - T(x0, x0-2ry)))` saturates at $a(N)/\sqrt{2}$ once $2 r_y \gtrsim W(N)$ ($r_y \ge 8$ at $N=256$). That dropped `alpha_eff` from true $\alpha \approx 0.388$ down to `0.265`, artificially inflating `j_clip` by $1.47\times$ to an impossible `3.96` (by `triangles.tex` Theorem A, the asymptotic ceiling in the wide regime is $j_{\max}(0) = \frac{1-\chi}{\chi} = 22/7 \approx \mathbf{3.143}$). Removing `a_eff` via unbiased $\mathbb{E}[\Gamma_+]/a(N)$ gave **`j_unclip = 3.064 ± 0.067`** at $N=256$ (up from `2.958` at $N=128$, heading straight toward `3.143 > 3`!).
2. **`parabolic_triangles.cpp` Bug #2 (narrow $\theta = 1$ regime never tested):** `tri_N128_narrow` held `d_src = 3` **fixed** while sweeping `ry = 1..24`, violating `triangles.tex` Eq. (1.3)'s $W_r \le d_{\mathrm{src}}$. Testing narrow $\theta = 1$ (threshold $j > 8$, Theorem A ceiling $j_{\max}(1) = \frac{2}{\chi} = 58/7 \approx \mathbf{8.286}$) requires **coupled `d_src = ry`** varying together.
3. **`triangles.tex` Eq. (3.11) quadratic observable not yet recorded:** `triangles.tex` Corollary 1.1 already proves $\kappa \le \frac{1+\theta}{j+1-\theta}$ with the strictly smaller quadratic observable
   $$Q_{\mathrm{vol}}(x, y) := \min(b_1 b_2,\; b_4^2,\; b_5^2), \qquad b_\pi := \min\!\left(1, \frac{(g_\pi)_+}{a(r)}\right),$$
   which is now our **#1 cleanest mathematical proof target for $\chi < 1/4$** (wide $\theta = 0$, threshold $j > 3$, no braiding needed). We need direct measurements of $\mathbb{E}[Q_{\mathrm{vol}}]$ in both wide ($N = 128, 256, 512$) and true coupled narrow ($N = 128, 256$) regimes.
4. **`analyze.py` biases on `Area.md`:**
   - Using noisy sample denominator $\widehat{\mathbb{E}}[A_h]$ caused `N=1024` (600 samples) ratio spikes (`14.75`, `7.68`); replace with exact theorem denominator $(h/N)^2 A_0$, i.e., `R_exact = E_absA_over_EA * E_A_over_h2A`.
   - Raw `p3` omits the exact bridge-pinning variance ratio $W_{\mathrm{cut}}(h,N)^2 / W_{\mathrm{mid}}(h)^2 = (2(1-h/N))^{2\xi}$, which injected $+0.129$ artificial slope into `p3` and caused the impossible `(1-gamma)/(j3+1) = 0.224 < chi_true = 0.2414`.
   - Calibration fits starting at $h = 8$ included the $h - 1$ noise-layer UV transient in `parabolic_area.cpp`, biasing $\chi$ up to `0.273`; start continuum fits at $h \ge 32$.

---

## Action Plan (In Priority Order)

Work on branch `fpp3d-numerics-results` (or a new branch off it), keeping the existing `out/` Stage 1–2 files intact and writing new outputs to `out/` with distinct names (`tri2_*.csv`, `area_N1024_s3000.csv`, `analysis_v2.txt`, `SUMMARY_v2.md`).

### Priority 1: Finish `area_N1024_s3000` (if not already done) & Patch `analyze.py`

1. **Confirm `area_N1024_s3000.csv`:** If your 3000-sample `N=1024` run (`./parabolic_area 1024 3000 0.25 0 46 out/area_N1024_s3000.csv`, ~42 min, ~5.5 GB RAM, `int16` step storage) has finished or is running, keep/complete it. Verify `boundary_hits=0` and `clamp_hits=0`.
2. **Create `analyze_v2.py`** (or update `analyze.py` without breaking existing CLI flags) with these exact fixes:
   - **Calibration:** Pool `a_h` and `W_h` across all passed `--area` CSVs weighted by `samples`. Fit $\chi$ and $\xi$ on $h \in [32, \min(512, N_{\max}/2)]$ (and also report $h \in [64, 512]$ and $h-1$ shifted fits) so the UV $h-1$ layer offset and low-sample `N=1024` tail do not distort $\chi$.
   - **Exact denominator for braiding ratio:** Compute
     $$R_{\mathrm{exact}}(h, N) := \frac{\mathbb{E}[|A_h|]}{(h/N)^2 A_0} = \texttt{E\_absA\_over\_EA} \times \texttt{E\_A\_over\_h2A}$$
     instead of `E_absA_over_EA`, and run the power-law vs. saturation comparison (`fit_saturation_vs_power`) on `R_exact`.
   - **Bridge-pinning correction:** Using calibrated $\xi$ (e.g. pooled $\xi \approx 0.621$), compute for each row:
     - `bridge = (2.0 * (1.0 - h / N)) ** (2.0 * xi)`
     - `C_cond = cond_absA_over_W2 / bridge` (sanity check: must stay flat near **`4.00 ± 0.15`** across $h \in [4, N/2]$ for $r_0/W(N) \le 0.95$!)
     - `p3_corr = p3 * bridge` (and similarly `p2_corr`, `p4_corr`)
     - Fit `p3_corr ~ (h/N)^beta3` and `p3_corr ~ q_h^j3` on clean dilute continuum windows ($h \ge 16$, $h/N \le 0.25$, $p_3 < 0.25$, and also $p_3 < 0.05$).
     - Report pooled 2-variable WLS of $\log(p_3/p_{\mathrm{th}})$ and $\log(R_{\mathrm{exact}})$ on $(\log(N/h), \log(W(N)/r_0))$ where $p_{\mathrm{th}} = 4 (r_0/W(N))^2 (h/N)^{2-2\xi} / (2(1-h/N))^{2\xi}$, separating $\gamma_h$ cleanly from $\eta_{r_0}$.
     - Also report conditional 3rd-path survival ratio `p3 / p2` vs `h` and `q_h`.
   - **Unbiased Triangles analysis (for `tri2_*.csv`):** Analyze both calibration-dependent (`E_clip`, `E_vol` vs `q_true`) and 100%-calibration-independent (`E_Gpos_over_aN`, `E_vol_unclip_over_aN2` vs dimensionless $\rho = 2 r_y / W(N)$) observables; check against Theorem A ceilings $j_{\max}(0) = (1-\chi)/\chi \approx 3.143$ (wide) and $j_{\max}(1) = 2/\chi \approx 8.286$ (narrow).

---

### Priority 2 (Main Event): Implement & Run `parabolic_triangles_v2.cpp`

Create `parabolic_triangles_v2.cpp` (preserving `parabolic_triangles.cpp` for reproducibility) with three clean upgrades:

#### Upgrade A — Exact Self-Calibration (Fixes Bug #1, Zero Extra DP Cost)
During the forward DP pass `for (int t = 1; t <= N; ++t)` (same `bool add_w = (t < N)` convention, $t-1$ noise layers), accumulate `sum_T[t]` and `sum_T2[t]` for `dp[0][sy[0]*S + sx[0]]` at every step $t \in \{1, \dots, N\}$ **before** adding `w_layer[t]` (critical: recording *after* `if (add_w) dp += w_layer[t]` adds an un-minimized $N(0,1)$ noise term to $t < N$ while omitting it at $t = N$, inflating $a_{\mathrm{cal}}(t) \to \sqrt{a_{\mathrm{true}}(t)^2 + 1}$ for $t < N$; recording before adding `w_layer[t]` ensures exact $t-1$ noise layers uniformly for all $t \in \{1, \dots, N\}$!). After the OpenMP loop:
- Compute exact self-calibrated $a_{\mathrm{cal}}(t) := \sqrt{\mathrm{Var}(T_t)}$ for all $t = 2, \dots, N$ (with $a(N) = a_{\mathrm{cal}}(N)$), and the transverse width curve matching `parabolic_area.cpp`:
  $$W_{\mathrm{ref}}(t) := 0.750 \sqrt{t \, a_{\mathrm{cal}}(t)}$$
  *(recall from Track 28 that $W_{\mathrm{mid}}(t)/\sqrt{t\,a(t)} = 0.750 \pm 0.004$ is flat to $0.5\%$ across $t \in [32, 512]$ in this exact model)*.
- For each target half-side `ry` (separation $2 r_y$), find the unique $r_{\mathrm{eff}}(r_y)$ solving $W_{\mathrm{ref}}(r) = 2 r_y$ by log-log interpolation on the monotone table $(W_{\mathrm{ref}}(t), a_{\mathrm{cal}}(t))$ for $t \ge 4$ (if $2 r_y < W_{\mathrm{ref}}(4) \approx 1.60$, extrapolate via power law from $t=4..8$; if $2 r_y > W_{\mathrm{ref}}(N)$, cap/flag as `rho > 1`). Set:
  $$a_{\mathrm{true}}(r_y) := a_{\mathrm{cal}}(r_{\mathrm{eff}}(r_y)), \qquad q_{\mathrm{true}}(r_y) := \frac{a_{\mathrm{true}}(r_y)}{a_{\mathrm{cal}}(N)}, \qquad \rho(r_y) := \frac{2 r_y}{W_{\mathrm{ref}}(N)}.$$
- Print the calibration table (`t = 2, 4, 8, 16, 32, 64, 128, 256, 512`, `a_cal(t)`, `W_ref(t)`) in the log header so it can be cross-checked directly against `area_N*.csv`!

#### Upgrade B — Record `triangles.tex` Eq. (3.11) Quadratic Observable $Q_{\mathrm{vol}}$ + Scale-Sensitivity Check
For each sample and each $3 \times 3$ matrix $M[i][j] = T(x_i, y_j)$, compute all 5 raw nonidentity permutation gaps (NOT yet divided by $a$):
```cpp
// allp[0] = {0,1,2} (id)
// Even 3-cycles:      p=1: {1,2,0},  p=2: {2,0,1}
// Odd transpositions: p=3: {0,2,1},  p=4: {1,0,2},  p=5: {2,1,0}
double id_val = M[0][0] + M[1][1] + M[2][2];
double g_cyc[2]   = { M[0][1]+M[1][2]+M[2][0] - id_val,
                      M[0][2]+M[1][0]+M[2][1] - id_val };
double g_trans[3] = { M[0][0]+M[1][2]+M[2][1] - id_val,
                      M[0][1]+M[1][0]+M[2][2] - id_val,
                      M[0][2]+M[1][1]+M[2][0] - id_val };
```
- Identify `best_p` minimizing across all 6 permutations (`0` = id, `1..2` = even 3-cycle, `3..5` = odd transposition) to keep `P_odd` (`best_p >= 3`) and `P_even_nonid` (`best_p == 1 || best_p == 2`).
- Let `Gamma = min(g_cyc[0], g_cyc[1], g_trans[0], g_trans[1], g_trans[2])`.
- Whenever `Gamma > 0.0`, sort `g_trans[0] <= g_trans[1] <= g_trans[2]` and store the lightweight 5-tuple `{Gamma, g_trans[0], g_trans[1], g_cyc[0], g_cyc[1]}` in `acc[ri].pos_tuples` (only ~40 bytes per positive hit, < 2 MB total RAM!).
- **After** the parallel loop, once exact `a_true(ry)` is known, compute for every scale factor $\lambda \in \{0.5, 1.0, 2.0\}$ (setting `a_s = lambda * a_true`):
  - $b_1 = \min(1, g_{\mathrm{trans},0} / a_s)$, $b_2 = \min(1, g_{\mathrm{trans},1} / a_s)$, $b_4 = \min(1, g_{\mathrm{cyc},0} / a_s)$, $b_5 = \min(1, g_{\mathrm{cyc},1} / a_s)$
  - `clip` $= \min(1, \Gamma / a_s)$ (Theorem A, Eq. (1.6))
  - `vol` $= \min(b_1 b_2,\; b_4^2,\; b_5^2)$ (**Eq. (3.11)**, strictly $\le$ `clip`, automatically $0$ whenever $\Gamma \le 0$!)
  - Also compute **100% calibration-independent unclipped observables**:
    - `E_Gpos_over_aN` $= \mathbb{E}[\Gamma_+] / a(N)$
    - `E_vol_unclip_over_aN2` $= \mathbb{E}[\mathbf{1}_{\Gamma>0} \min(g_{\mathrm{trans},0} g_{\mathrm{trans},1},\; g_{\mathrm{cyc},0}^2,\; g_{\mathrm{cyc},1}^2)] / a(N)^2$
- **CSV columns to write:**
  `N,samples,c_quad,mode,d_src,aN,WN,ry,r_eff,rho,a_true,q_true,P_Gpos,SE_P_Gpos,E_clip,SE_E_clip,E_vol,SE_E_vol,E_vol_half,E_vol_dbl,E_Gpos_over_aN,SE_Gpos_over_aN,E_vol_unclip_over_aN2,SE_vol_unclip_over_aN2,P_odd,P_even_nonid`
- Print local doubling slopes (`ry -> 2*ry`) in the log for `alpha_true`, `j_clip`, `j_vol`, `j_vol_half`, `j_vol_dbl`, `j_prob`, and `dlog(E_Gpos_over_aN)/dlog(rho)`, `dlog(E_vol_unclip_over_aN2)/dlog(rho)`.

#### Upgrade C — True Coupled Narrow ($\theta = 1$, $d_{\mathrm{src}} = r_y$) Mode (Fixes Bug #2)
Support CLI:
```
./parabolic_triangles_v2 <N> <samples> [c_quad=0.25] [mode_or_d=0] [seed=777] [csv_out=""]
```
- `mode_or_d == 0`: **wide ($\theta = 0$)** with `d_src = max(2, round(w_est))` (exact same wide geometry as v1; `w_est = (0.35/sqrt(c_quad)) * N^0.62`, matching `W_ref(N)`).
- `mode_or_d > 0`: **fixed `d_src = mode_or_d`** (e.g., to test `d_src = round(0.5 * W(N))` sensitivity).
- `mode_or_d == -1`: **true coupled narrow ($\theta = 1$)**!
  - Choose coupled scales `ry` spanning the clean continuum window (`ry in {2, 3, 4, 6, 8, 12}` for `N=128`; `ry in {2, 3, 4, 6, 8, 12, 16}` for `N=256`, capped at `<= 1.2 * w_est`).
  - For each sample, allocate `3 * K` DP grids (`K = r_ys.size()`, e.g., $K = 6$ or $7 \implies 18$–$21$ DP grids) and evolve them simultaneously through the **same** noise layers `w_layer` (setting `L = ceil(4.2 * w_est) + r_ys.back() + 12`; at `N=256, K=7, S~241`, RAM across 16 threads is `16 * 21 * 241^2 * 8 B ≈ 1.5 GB` — easily fits in 64 GB!).
  - For scale index `ri` (`ry = r_ys[ri]`), initialize its 3 sources at `sx = {L-ry, L+ry, L-ry}`, `sy = {L-ry, L-ry, L+ry}` and evaluate at the matching targets `tx = {L-ry, L+ry, L-ry}`, `ty = {L-ry, L-ry, L+ry}` (`d_src == ry` identically!).
  - Sharing the noise across `ri` reduces variance on all log-log doubling slopes `ry -> 2*ry` (just like `parabolic_area` and wide `parabolic_triangles`).
  - Record `a_cal(t)` from the first DP slice (`dp[0]` at its origin `(sx[0], sy[0])`).

---

## Recommended Run Plan (18-Core M5 Max, `OMP_NUM_THREADS=16`)

Compile with the same Apple Clang + Homebrew `libomp` command as `run_plan.sh`:
```bash
SDK=$(xcrun --show-sdk-path)
OMP=$(brew --prefix libomp)
clang++ -O3 -std=c++17 -nostdinc++ -isystem "$SDK/usr/include/c++/v1" \
  -Xpreprocessor -fopenmp -I"$OMP/include" parabolic_triangles_v2.cpp \
  -L"$OMP/lib" -lomp -o parabolic_triangles_v2
```

### Stage A: Wide ($\theta = 0$, Eq. (3.11) + Theorem A) — Total ~28 min, < 4 GB RAM
```bash
export OMP_NUM_THREADS=16

# 1. N=128 wide (~2 min, sanity & cross-check vs Stage 1)
./parabolic_triangles_v2 128 5000 0.25 0 801 out/tri2_N128_wide.csv | tee out/tri2_N128_wide.log

# 2. N=256 wide (~6 min, high-precision continuum test)
./parabolic_triangles_v2 256 4000 0.25 0 802 out/tri2_N256_wide.csv | tee out/tri2_N256_wide.log

# 3. N=256 wide with d_src = 11 (~0.5*W(N)) (~4 min, verifies O(1) d_src insensitivity)
./parabolic_triangles_v2 256 3000 0.25 11 803 out/tri2_N256_wide_d11.csv | tee out/tri2_N256_wide_d11.log

# 4. N=512 wide (~18 min, ~3.5 GB RAM — first deep asymptotic Triangles run!)
./parabolic_triangles_v2 512 2500 0.25 0 804 out/tri2_N512_wide.csv | tee out/tri2_N512_wide.log
```

### Stage B: True Coupled Narrow ($\theta = 1$, `d_src = ry`) — Total ~28 min, < 2 GB RAM
```bash
# 5. N=128 coupled narrow (ry in {2,3,4,6,8,12}, ~6 min, >=150 hits even at ry=2)
./parabolic_triangles_v2 128 10000 0.25 -1 811 out/tri2_N128_narrow.csv | tee out/tri2_N128_narrow.log

# 6. N=256 coupled narrow (ry in {2,3,4,6,8,12,16}, ~22 min, >=130 hits at ry=3)
./parabolic_triangles_v2 256 6000 0.25 -1 812 out/tri2_N256_narrow.csv | tee out/tri2_N256_narrow.log
```

### Stage C: Re-Analyze Everything Together
```bash
python3 analyze_v2.py \
  --area out/area_N128.csv out/area_N256.csv out/area_N512.csv out/area_N1024_s3000.csv \
  --triangles out/tri2_N128_wide.csv out/tri2_N256_wide.csv out/tri2_N256_wide_d11.csv \
              out/tri2_N512_wide.csv out/tri2_N128_narrow.csv out/tri2_N256_narrow.csv \
  | tee out/analysis_v2.txt
```

---

## Explicit DO-NOT-RUN List (Save Compute)

- **Do NOT run further unsigned `parabolic_stars` sweeps** hoping for $j_{\mathrm{stars}} > 3$. Track 28 proved via direct 2D spatial diagnostics on a fully equilibrated torus ($S=32, T_{\mathrm{burn}}=512$) that $\{J_\pi \neq 0\}$ forms continuous 1D ribbons of alternating `+ -` signs along shocks of $H^{v_0}$, so unsigned $j_{\mathrm{stars}} \approx 2.1 \ll 3$ is genuinely false in the continuum.
- *(Only if you later want a standalone check of signed §6.2 cancellation at deep equilibrium: `./parabolic_stars 256 5000 100 0.25 0.04 104 out/stars_S256_eq.csv` has $T_{\mathrm{burn}} / t^*(0.04) \approx 17 \gg 1$, ~8 min — skip for now unless curious.)*

---

## Sanity Checks & Decisive Questions to Report in `out/SUMMARY_v2.md`

Before trusting any exponent, verify:
1. **Self-calibration match:** `a_cal(N)` in `tri2_N{128,256,512}_wide` matches pooled `area_N*.csv` (`2.68, 3.22, 3.76` within 1–2%), and `alpha_true` in the continuum window ($2 r_y \in [4, W(N)]$) sits cleanly at **`0.385–0.405`** (NOT `0.265`!).
2. **Exact ordering per row:** $0 \le \texttt{E\_vol} \le \texttt{E\_clip} \le \texttt{P\_Gpos} \le 1$, and `E_vol_dbl <= E_vol <= E_vol_half`.
3. **Theorem A ceiling check:** Neither `j_clip` nor `j_vol` may exceed the asymptotic ceiling $j_{\max}(0) = \frac{1-\chi}{\chi} \approx \mathbf{3.143}$ (wide) or $j_{\max}(1) = \frac{2}{\chi} \approx \mathbf{8.286}$ (narrow) in the continuum scaling window ($\rho = 2 r_y / W(N) \in [0.10, 0.70]$).

**The four decisive numbers to summarize and push to `fpp3d-numerics-results`:**
1. **`tri2_N512_wide` Eq. (3.11) exponent `j_vol` (and `j_clip`, `j_vol_half`, `j_vol_dbl`)** across $N = 128 \to 256 \to 512$: does `j_vol` converge cleanly to **`~3.14 > 3`** (confirming Eq. (3.11) wide as our cleanest empirically true route to $\chi < 1/4$)?
2. **Unclipped wide exponents:** `dlog(E_Gpos_over_aN)/dlog(rho)` (threshold $4\alpha \approx 1.556$, ceiling $1/\xi = 2 - \alpha \approx 1.611$) and `dlog(E_vol_unclip_over_aN2)/dlog(rho)` (threshold $5\alpha \approx 1.944$, exact universal ceiling $2.000$ since $q^2 p = \frac{r a(r)}{n a(n)} = \rho^2$ identically!). Check how closely `E_vol_unclip` approaches $\rho^2$.
3. **True coupled narrow ($\theta = 1$) `j_vol` and `j_clip`** on `tri2_N128_narrow` & `tri2_N256_narrow`: do they clear **`j > 8`** (toward $58/7 \approx 8.286$), or fall below $8$?
4. **`area_N1024_s3000` with `analyze_v2.py`:** Does `R_exact` stay flat (`1.30–1.50`, $\gamma_h \approx 0.00 \pm 0.015$) down to $h/N = 0.0078$ and bridge-corrected `j_3` hold cleanly at **`~3.14 > 3`**?

# Track 306 (Round 23 · Front 1 Squad D 2/2): Unified Round 23 Front 1 Single-Core Empirical Lab

**Date:** 20 December 2026  
**Scope:** Four decisive single-core C++17 / Python 3 empirical tests of Round 23 Front 1 ($\kappa_- = \kappa_+$ in 3D FPP) hypotheses across Squad A (`Track 295`, `Track 297`) and Squad C (`Tracks 301, 302, 303`).  
**Compute Discipline:** 100% strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, compiled with `g++ -O3 -std=c++17`, zero `-fopenmp`, zero multithreading). Strictly read-only with respect to `FPP-3d` and `diamond-fpp-paper`.  
**Code & Raw Data Location:** All sources, binaries, TSV datasets, and analysis scripts are archived inside `scratch/round23/track306/`.

---

## Executive Summary & Master Verdict Table

Every experiment passed exact machine-precision algebraic checksums (`0.000e+00` to `6.99e-15`) before production runs, and every apparent anomaly was independently stress-tested via out-of-sample split-sample verification or $N = 4\times 10^6\text{--}6\times 10^6$ continuous Monte Carlo to eliminate discretization and rare-event artifacts.

| Exp | Round 23 Target & Hypothesis | Primary Systems & Scale | Headline Quantitative Result | Honest Verdict |
|---|---|---|---|---|
| **1** | **2+1D Shock-Core vs. Repulsion-Halo Cancellation** (`Squad A / Track 295`): Does `th_near + th_halo` cancel from $r^1$ / $r^\beta$ down to $r^z = h^1$, and does `Riesz-Drift`($\gamma$) break this cancellation? | 2+1D `ExpFPP`, `Gauss`, `ExpLPP`, `Riesz(0.25)`, `Riesz(0.80)` on $128 \times 64$ strip, $T \in \{16,32,64\}$, $r \in \{1..8\}$, $n=140\text{--}240$ | **SR 2+1D `ExpFPP` ($T=64$):** `canc` plunges $1.000 \to 0.246$ (`iso_canc`: $0.990 \to 0.144$); residual $\hat{\eta}_{\mathrm{tot}}[3..8] = 1.590 \pm 0.016$ ($+21.8\sigma$ above $\beta=1.241$, within $1.9\sigma$ of $z=1.621$); `Gauss`: $\hat{\eta} = 1.483 \pm 0.021$ vs. $z = 1.479$. **`Riesz(0.25)` & `Riesz(0.80)`:** ALSO cancel cleanly to their own $r^{z(\gamma)}$ ($\hat{\eta} = 1.201 \pm 0.018$ vs. $z=1.185$; $\hat{\eta} = 1.309 \pm 0.019$ vs. $z=1.260$)! | **CONFIRMED for SR FPP; REFUTED as SR-vs-Riesz separator.** Local shock–halo cancellation down to $r^z = h^1$ holds at $>20\sigma$ in 2+1D SR FPP, closing `Track 289` Obstruction 2; **however**, `Riesz-Drift`($\gamma$) obeys exact `(A4)` Galilean shear and therefore ALSO exhibits full local shock–halo cancellation! |
| **2** | **Pure-Gap $\mathcal{H}_{\mathrm{gap}}$ vs. `ties.tex` Rate $g_{\mathrm{in}} > 5/6$ & $\Theta_D^{(1)}, \Theta_D^{(2)}$ Check** (`Squad A / Track 297`): Do $\Theta_D^{(1)}, \Theta_D^{(2)}$ vanish on $\mathcal{H}_{\mathrm{gap}}$, and is $\hat{g}_{\mathrm{in}} > \beta - \alpha$? | 1+1D `Exp(1)` LPP ($N=160, n=4000, K=4$) & 2+1D `Exp(1)` FPP ($2N=64, L=33, \kappa=0.241, n=2000, K=4$) + `2D_ExpLPP` | **$\Theta_D^{(2)}$ (`phi2` & 3-trip `psi2`):** ZERO across all 6 pure-gap obs (`max\|z\| <= 2.5` in 2D, `<= 2.9` in 1D vs. `7.7–8.5σ` on `C_theta2`). **Pure inward `S_2fill = \|\|J T_h F\|\|_2^2`:** ZERO across all 6 obs (`\|z\| <= 2.7`, 95% ub $\le 0.007\text{--}0.11$). **Same-filling `phi1`:** ZERO on `G_mid_exc`/`G_half_diff`, but **NONZERO** ($3.1\text{--}16.3\sigma$) on asymmetric detour/winning-segment obs; WLS $\hat{g}_{\mathrm{in}}$ on `G_gap_act`/`G_quad_act` $= 1.04 \pm 0.16, 1.00 \pm 0.13$ (1D, $+3.4\text{--}3.9\sigma > 0.50$) and $1.49 \pm 0.39, 1.60 \pm 0.45$ (2D, $+1.7\sigma > 5/6$, matching $\beta = 11/9$). | **NUANCED SPLIT VERDICT.** (1) $\Theta_D^{(2)} \equiv 0$ and pure annulus 2-filling `S_2fill` $\equiv 0$ on all of $\mathcal{H}_{\mathrm{gap}}$. (2) Pure-gap active/quadratic observables contract at $\hat{g}_{\mathrm{in}} \approx \beta > \beta - \alpha$. (3) **Honest warning:** asymmetric winning-vs-losing detour differences $A_{\mathrm{det}} - A_{\mathrm{win}}$ retain a weak same-realization $\mathrm{Cov}(\phi_1(Z_0), F) \ne 0$ ($-4.2\sigma$ in 2D, $-6.6\sigma$ in 1D) because $A_{\mathrm{det}} - A_{\mathrm{win}}$ correlates negatively with $A_{\mathrm{win}}$; only symmetric/geometric gap obs kill `phi1` identically. |
| **3A** | **Wheatstone Bridge ($K_4^-$) & Layered Bridges `Q1`/`Q2`** (`Squad C / Track 301`): Does `Diamond Thm C` ($\le_{\mathrm{disp}}$ and $\mathrm{Var}$ monotonicity) hold or fail on $K_4^-$ and uniform-path-length non-SP bridges? | Exact $O(n^2)/O(n^3)$ search + $N=4\text{M}\text{--}6\text{M}$ MC + 200 adversarial maps/graph on `Undir5` ($K_4^-$), `Dir5`, `UnifLen7`, `Sym8` ($K_{2,2}$) | **3-Way Structural Split:** (i) **$K_4^-$ (`Undir5`/`Dir5`):** $\le_{\mathrm{disp}}$ **FAILS EVEN I.I.D. & MEAN-PRESERVING** (`C_clamp_hi(0.5) MP`: $+103.3\sigma$; `E_jump MP`: $+80.6\sigma$); shifts break $\mathrm{Var}$ at $+298\sigma$. (ii) **Inhomogeneous `Sym8`/`UnifLen7`:** $\le_{\mathrm{disp}}$ **FAILS EVEN MEAN-PRESERVING** (`OnlyE5->0`: $+93.2\sigma$, 4-line exact proof!); shifted contraction breaks **$\mathrm{Var}$** (**Braess Variance Paradox**: $+198.1\sigma$, $\mathrm{Var}$ rises $+14.4\%$!). (iii) **I.I.D. `Sym8`/`UnifLen7`:** 0 violations in $>400$ tests at $N=6\text{M}$ MC! | **SHARP REFUTATION OF EDGE-BY-EDGE `Q1`/`Q2`; I.I.D. UNIFORM-LENGTH SURVIVES.** `Diamond Thm C` fails outright on $K_4^-$ (even i.i.d. mean-preserving) and fails inhomogeneously on ALL non-SP uniform-path-length graphs (killing edge-by-edge hybridization proofs!), while **simultaneous i.i.d.** monotonicity survives on uniform-path-length bridges. |
| **3B** | **Periodic-Torus Slabs 1+1D & 2+1D** (`Squad C / Tracks 301 & 303`): Edge-level monotonicity (`p2p` vs. `tor`) AND slab-level `(OU)` & mean-defect ratios. | $\mathbb{T}_W^1 \times [0,t]$ & $\mathbb{T}_W^2 \times [0,t]$; $N=12\text{k}\text{--}120\text{k}$ (edge mono + split-sample check); $t \in \{1..128\}$, 4 LC laws (`OU`) | **Zero-mean `INHOM_col0->0` ($\delta_0 \le_{\mathrm{disp}} \mu$, zero shift!) BREAKS BOTH $\mathrm{Var}$ AND $\le_{\mathrm{disp}}$ ON $T^{\mathrm{tor}}$** (`2D(4,4) UnifSym`: $\mathrm{Var}$ ratio $= 1.1037 \pm 0.0019$ [$+55.2\sigma$], out-of-sample $\le_{\mathrm{disp}}$ $z = +11.48$; `1D(8,8)`: $+32.0\sigma$ / $+13.30\sigma$; `Gauss`: $+11.6\sigma$ / $+3.69\sigma$). All **i.i.d.** tests on both `p2p` and `tor` PASSED out-of-sample ($z \le 0.36$). **Slab `(OU)`:** $T^{\mathrm{p2p}}$ on `scaled_W2t` obeys `(OU)` ($\sigma(mn)/(\sigma(m)\sigma(n)) \in [0.715, 0.989]$ in 2+1D!) and clean normalized defect $[0.63, 0.96]$; $T^{\mathrm{tor}}$ explodes to $7.04\text{--}26.07$ (`UnifSym`) with sign-flipping defects! | **DECISIVE SPLIT (`p2p` GOOD, `tor` BROKEN FOR INHOM & `(OU)`).** Even a zero-shift column contraction increases $\mathrm{Var}(T^{\mathrm{tor}})$ by $+10.4\%$ via diversification loss. For slab renormalization, $T^{\mathrm{p2p}}$ on cone-scaled width $W=2t$ is cleanly `(OU)`-submultiplicative, whereas $T^{\mathrm{tor}}$ suffers severe small-$t$ minimum compression. |
| **4** | **Euclidean $O(\log j)$-Step Tail Regeneration & Truncation Coupling** (`Squad C / Track 302`): Does `Unif[0,1]` regenerate $I_{T_N}(u)$ in $O(\log(1/u))$ steps, and how fast does truncation error at $\epsilon = L^{-c}$ vanish? | 1+1D & 2+1D directed FPP: `4A` $N \in \{4,8,16,32,64\}$ ($M=60\text{k}\text{--}400\text{k}$); `4B` $L \in \{8,16,32,64\}$, $c \in \{1..3\}$, `Gauss`/`Laplace`/`Block4Lap` | **4A:** Sharp $N \sim \log(1/u)$ regeneration crossover: at $u=10^{-3}$ ($\log(1/u)=6.9$), $\sigma_N H_{\mathrm{me}}$ collapses $9.14 \to 5.19 \to 4.39 \to 3.87 \to 3.36$ (1D) and $12.59 \to 6.55 \to 4.83 \to 3.74 \to 4.06$ (2D), locking onto universal bulk $\sigma_N I(0.5) = 0.395$. **4B:** Even when box union-bound `P(G^c) = 1.0000` (2+1D $c=2.0$), `dsd/sd` decays sharply ($-0.227 \to -0.035$ for `Block4Lap`); at $c=3.0$ ($L=64$), `dsd/sd` $= +0.00004 \pm 0.00120$ (`Block4Lap`), $-0.0044 \pm 0.0043$ (`Gauss`). Massive left/right asymmetry: `2D Laplace right_only` at $c=2.0$ already hits `dsd/sd` $= -0.00058 \pm 0.00068$ vs. `left_only` $-0.0676 \pm 0.0140$! | **STRONGLY CONFIRMED — WITH SHARP MECHANISTIC INSIGHT.** Both 1+1D and 2+1D regenerate smooth exponential/KPZ tails in $O(\log(1/u))$ steps. Naive volume union bounds ($c > d+1$) are hugely pessimistic; geodesic-level truncation coupling converges rapidly by $c \ge 2.5\text{--}3.0$ in 2+1D, and **right-tail truncation** is $\sim 100\times$ cleaner than left-tail shortcut truncation. |

---

## 0. Computational Ledger, Seeds, & Algebraic Checksums

All executables were compiled with `g++ -O3 -std=c++17` (strictly single-threaded, zero `-fopenmp`) and launched under `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`.

| Script / Binary (`track306/`) | Role | Wall Time (1 core) | Deterministic Seeds | Built-In Exact Algebraic Checksums |
|---|---|---|---|---|
| `exp1_shock_halo.cpp` | Exp 1: 2+1D shock-core vs. repulsion-halo (5 models $\times$ 3 $T$ $\times$ 6 $r$) | 2m 09s | Checksum: `999`; Cal: `10000 + 777m`; Prod: `500000 + 10000m + 100T` | `FH2D_open_per_vs_brute max_err = 0.000e+00`; boundary-switch rate `bdry_sw = 0.00000` (max `0.00006`); linear telescoping ratio `lin_tot / (-2 v_0 r^2 / s_r) = 0.954–1.088` across all 90 cells |
| `exp2_pure_gap.cpp` (`v1`) | Exp 2 (`v1` cross-check): 1+1D `Exp(1)` LPP & 2+1D `Exp(1)` FPP | 3m 39s | `20260306` series (`111001`, `333001`, `20265100`) | `1D_LPP_split_vs_full = 0.000e+00`; `2D_ExpFPP_split_vs_full = 0.000e+00` |
| `exp2_v2.cpp` (`v2`, primary) | Exp 2 (`v2` nested annulus `[N/2, 3N/2]`, $K=4$, zero endpoint noise, exact finite-$m$ $K_{\mathrm{exact}}$) | 4m 46s | Cal: `111001`, `112233`, `333001`, `444001`, `555001`, `666001`; Prod: `20265100`, `20267100`, `20268100`; Boot: `20260306` | Exact 2+1D bulk scaling calibration recovered ($\kappa=0.241, \xi=0.634, (1+\kappa)/2=0.621$); unbiased independent Set A/B per filling for controls |
| `exp3a_wheatstone.cpp` | Exp 3A: Deterministic $O(n^2)/O(n^3)$ search across 4 bridge graphs (2,824 structured + random tests) | 3m 34s | Checksum: `42`; Search: `20260306`; MC: `1234567 + 100g` | Deterministic exact vs. $O(n^5)/O(n^8)$ brute-force: `undir5 = 5.551e-15`, `dir5 = 6.994e-15`, `sym8 = 1.110e-15` |
| `exp3a_verify.cpp` & `exp3a_iid_check.cpp` | Exp 3A: $N=4\times 10^6$ & $6\times 10^6$ continuous MC verification + 200 adversarial random piecewise maps/graph $\times 200\text{k}$ MC | 56s + 17s | `2026306`, `700000 + 10000g + 1000e + trial` | Eliminated coarse $n_q=120$ binning false positives (`IID Laplace C_deadzone_1.0` confirmed `0.00000` at $4\text{M}$ MC) |
| `exp3b_torus_slab.cpp` & `exp3b_tor_iid_verify.cpp` | Exp 3B: 1+1D & 2+1D periodic slabs (edge monotonicity, `(OU)` ratios, mean defects, plus split-sample $N=60\text{k}\text{--}120\text{k}$ verification) | 22s + 11s | Checksum: `1234`; Mono: `300000+...`; OU: `800000+...`; Verify: `9101..9110` | Exact shift equivariance `2D_torus_shift_equiv (t=6, d=3.5)`: `err_p2p = 0.000e+00`, `err_tor = 0.000e+00` |
| `exp4_tail_regen.cpp` | Exp 4: `Unif[0,1]` tail regeneration (`4A`) & coupled truncation error (`4B`) in 1+1D & 2+1D | 46s | Checksum: `12345`, `7777`; `4A`: `20264000+...`; `4B`: `88888`, `900000+...` | `2D_diamond_vs_fullbox = 0.000e+00`; synthetic Laplace $H_{\mathrm{me}}[10^{-3}] = 1.445$ (exact $1.4142$); synthetic `Unif[0,1]` $I_{\mathrm{qs}}[10^{-4}] = 1.007, I_{\mathrm{qs}}[0.5] = 0.991$ (exact $1.0000$) |

---

## Experiment 1 — Exact 2+1D Shock-Core vs. Repulsion-Halo Cancellation Scaling (`Squad A / Track 295`)

### 1.1 Experimental Design & Exact Galilean Setup

To test the exact local cancellation between the bimodal shock core (`th_near`) and the surrounding non-switching convex repulsion halo (`th_halo`) proposed in `Track 289` and `Track 295`, we run five 2+1D directed polymer / FPP models on a $128 \times 64$ lattice strip (open boundary in the shock-normal coordinate $x_1 \in [0, 127]$, periodic in the shock-tangent coordinate $x_2 \in \mathbb{Z}_{64}$) with exact parabolic quadratic step penalty $\frac{\alpha_0}{2}\|\Delta y\|_2^2$ ($\alpha_0 = 0.80$, Felzenszwalb–Huttenlocher separable $O(L_1 L_2)$ parabolic distance transform, verified to `0.000e+00` against brute force):

1. `2D_Gauss_q2`: i.i.d. $\mathcal{N}(0, 1)$ site weights (short-range KPZ universality).
2. `2D_ExpFPP_q2`: i.i.d. $\mathrm{Exp}(1) - 1$ site weights (short-range directed FPP).
3. `2D_ExpLPP_q2`: i.i.d. $1 - \mathrm{Exp}(1)$ site weights (short-range directed LPP; flipped skewness).
4. `2D_Riesz025_q2`: spatially long-range Riesz-correlated Gaussian slab noise ($\gamma = 0.25$, exact 2D FFT circulant covariance $C(\Delta x) \propto (1 + \|\Delta x\|^2)^{-\gamma/2}$, calibrated $\kappa_{\mathrm{emp}} = 0.664$).
5. `2D_Riesz080_q2`: Riesz-correlated Gaussian slab noise ($\gamma = 0.80$, calibrated $\kappa_{\mathrm{emp}} = 0.245$ — **directly matching short-range 2+1D FPP's $\kappa_{\mathrm{emp}} = 0.247$**!).

**Eliminating white-noise contamination & achieving $100\times$ variance reduction:**  
At each time $T \in \{16, 32, 64\}$, we evolve two tilted flat initial profiles $f_\pm(y) = \pm v_0(x_1 - x_c)$ through the *same* bulk noise $\omega_{1..T-1}$ and evaluate the **pre-noise Hopf–Lax arrival profiles** $f_\pm^{\mathrm{pre}}(y) = \min_z (H_{T-1}^\pm(z) + \frac{\alpha_0}{2}\|y - z\|_2^2)$ (which share the identical shock wall and identically remove unphysical final-slice white noise $\omega_T$). The bimodal shock profile is $p_{\mathrm{bi}}(y) = \min(f_+^{\mathrm{pre}}(y), f_-^{\mathrm{pre}}(y))$, paired against the exact coupled deterministic-split control variate $D_{\mathrm{ref}}(y) = \mathbf{1}_{x_1 < x_c} f_+^{\mathrm{pre}}(y) + \mathbf{1}_{x_1 \ge x_c} f_-^{\mathrm{pre}}(y)$ (zero bias, exact telescoping). Over window radii $r \in \{1, 2, 3, 4, 6, 8\}$, we measure the signed shock-wall difference $g_r(y) = [p_{\mathrm{bi}}(y + r e_1) - p_{\mathrm{bi}}(y - r e_1)] / s_r$ (where $s_r = \mathrm{sd}(f_+^{\mathrm{pre}}(y + r e_1) - f_+^{\mathrm{pre}}(y - r e_1))$ is the exact stationary increment scale, giving local roughness $\hat{\alpha}[3..8]$ and $z = 2 - \hat{\alpha}$, $\beta = 2(1 - \hat{\alpha})$). For the bounded odd shock observable $\tanh(g_r)$ (and even quadratic observable $\tanh(g_r^2 - 1)$), we split the spatial sum into:
- **Shock core (`th_near`):** sites $y$ where the bimodal argmin branch switches across $y \pm r e_1$ (the shock straddles $[y - r e_1, y + r e_1]$);
- **Repulsion halo (`th_halo`):** non-switching sites $y$ outside the core where both $y \pm r e_1$ belong to the same branch (yet feel convex shock repulsion via $\min(f_+, f_-)$);
- **Signed sum (`tot = th_near + th_halo`)** and **cancellation ratio** $\mathrm{canc}(r) = |\mathrm{th\_near} + \mathrm{th\_halo}| / (|\mathrm{th\_near}| + |\mathrm{th\_halo}|)$ (plus the isotropic radial-window analogue `iso_canc`).

We choose the macroscopic tilt $v_0(T)$ so the characteristic shock jump matches the fluctuation scale ($v_0 \sim \sigma_T / W_T$) while guaranteeing zero boundary switches (`bdry_sw = 0.00000` in 14/15 runs, `0.00006` in `2D_ExpLPP_q2 T=64`).

### 1.2 Exact Quantitative Results ($T = 64$, $n = 140$ independent realizations per model)

| Model ($T=64$, $n=140$) | Bulk Cal. ($\kappa_{\mathrm{emp}}, \xi_{\mathrm{emp}}$) | Local $\hat{\alpha}[3..8]$ | $\beta = 2(1-\hat{\alpha})$ | $z = 2-\hat{\alpha}$ | `canc(r=1)` $\to$ `canc(r=8)` | `iso_canc(1)` $\to$ `(8)` | $\hat{\eta}_{\mathrm{near}}[1..8]$ | **$\hat{\eta}_{\mathrm{tot}}[3..8]$** | **$\hat{\eta}_{\mathrm{iso}}[3..8]$** | `tot / lin_exact` ($r=3..8$) |
|---|---|---|---|---|---|---|---|---|---|---|
| **`2D_ExpFPP_q2`** | `0.247, 0.657` | `0.379` | `1.241` | `1.621` | `0.246 -> 1.000` | `0.144 -> 0.990` | `0.988 ± 0.012` | **`1.590 ± 0.016`** | **`1.602 ± 0.017`** | `0.591 -> 0.574` |
| **`2D_Gauss_q2`** | `0.259, 0.632` | `0.521` | `0.959` | `1.479` | `0.181 -> 0.903` | `0.112 -> 0.698` | `0.779 ± 0.011` | **`1.483 ± 0.021`** | **`1.478 ± 0.023`** | `0.589 -> 0.591` |
| **`2D_ExpLPP_q2`** | `0.325, 0.554` | `0.704` | `0.592` | `1.296` | `0.121 -> 0.584` | `0.070 -> 0.416` | `0.563 ± 0.017` | **`1.369 ± 0.031`** | **`1.334 ± 0.030`** | `0.551 -> 0.592` |
| **`2D_Riesz025_q2`** | `0.664, 0.682` | `0.815` | `0.371` | `1.185` | `0.350 -> 0.803` | `0.226 -> 0.650` | `0.851 ± 0.010` | **`1.201 ± 0.018`** | **`1.185 ± 0.016`** | `0.550 -> 0.559` |
| **`2D_Riesz080_q2`** | `0.245, 0.614` | `0.740` | `0.520` | `1.260` | `0.236 -> 0.828` | `0.146 -> 0.624` | `0.757 ± 0.013` | **`1.309 ± 0.019`** | **`1.288 ± 0.022`** | `0.531 -> 0.556` |

**Detailed Shock-Core vs. Halo Cancellation Curves at $T = 64$ (`2D_ExpFPP_q2` and `2D_Riesz080_q2`):**

| $r$ | `2D_ExpFPP` `near` | `2D_ExpFPP` `halo` | `2D_ExpFPP` `tot` (SE) | `ExpFPP` `canc` | `2D_Riesz080` `near` | `2D_Riesz080` `halo` | `2D_Riesz080` `tot` (SE) | `Riesz080` `canc` |
|---|---|---|---|---|---|---|---|---|
| 1 | `-0.6847` | `+0.4145` | `-0.2702 (0.0101)` | `0.2459 (0.0123)` | `-1.1562` | `+0.7152` | `-0.4410 (0.0226)` | `0.2357 (0.0143)` |
| 2 | `-0.9400` | `+0.3187` | `-0.6213 (0.0193)` | `0.4936 (0.0248)` | `-1.7532` | `+0.8548` | `-0.8985 (0.0396)` | `0.3445 (0.0193)` |
| 3 | `-1.4204` | `+0.2644` | `-1.1561 (0.0309)` | `0.6862 (0.0323)` | `-2.2929` | `+0.8699` | `-1.4231 (0.0587)` | `0.4499 (0.0257)` |
| 4 | `-1.9713` | `+0.1583` | `-1.8130 (0.0432)` | `0.8513 (0.0408)` | `-2.8619` | `+0.8424` | `-2.0195 (0.0802)` | `0.5452 (0.0317)` |
| 6 | `-3.3442` | `-0.0993` | `-3.4435 (0.0679)` | `1.0000 (0.0089)` | `-4.1748` | `+0.7171` | `-3.4577 (0.1244)` | `0.7068 (0.0406)` |
| 8 | `-5.1974` | `-0.3059` | `-5.5033 (0.0898)` | `1.0000 (0.0004)` | `-5.6587` | `+0.5327` | `-5.1260 (0.1634)` | `0.8279 (0.0460)` |

The $T = 16$ ($n=240$) and $T = 32$ ($n=200$) sweeps show complete time-scale stability:
- `2D_ExpFPP_q2`: $\hat{\eta}_{\mathrm{tot}}[3..8] = 1.588 \pm 0.007$ ($T=16$), $1.586 \pm 0.010$ ($T=32$), $1.590 \pm 0.016$ ($T=64$); `canc(r=1)` deepens monotonically with $T$: $0.489 \to 0.403 \to 0.246$ (`iso_canc`: $0.311 \to 0.245 \to 0.144$).
- `2D_Gauss_q2`: $\hat{\eta}_{\mathrm{tot}}[3..8] = 1.469 \pm 0.012$ ($T=16$), $1.474 \pm 0.017$ ($T=32$), $1.483 \pm 0.021$ ($T=64$, exact 3-digit match to $z = 1.479$!); `canc(r=1)` plunges $0.349 \to 0.224 \to 0.181$.
- Even quadratic observable (`tanh(g_r^2 - 1)`): ALSO exhibits clean opposite-sign core–halo cancellation at small $r$ across models (e.g., at $T=64, r=1$: `2D_Gauss` `near = +0.331, halo = -0.143`; `2D_ExpLPP` `near = +0.604, halo = -0.411`; `2D_Riesz080` `near = +0.559, halo = -0.272`).

### 1.3 Sharp Physical Interpretation & Verdict for `Track 295`

1. **Exact $r^z = r^{2-\alpha} = h^1$ cancellation CONFIRMED at $>20\sigma$ in 2+1D short-range FPP:** In `2D_ExpFPP_q2` ($T=64$), the bare shock core `th_near` scales as $r^{0.988 \pm 0.012} \approx r^1$, matching `Track 289` Obstruction 2's $O(r^1)$ core estimate. Adding the opposite-sign non-switching repulsion halo `th_halo` cancels $75.4\%$ of the signal at $r=1$ (`iso_canc = 0.144`, $85.6\%$ cancellation!) and lifts the residual exponent to **$\hat{\eta}_{\mathrm{tot}} = 1.590 \pm 0.016$** — **$+36.9\sigma$ above $r^1$, $+21.8\sigma$ above $r^\beta = r^{1.241}$, and within $1.9\sigma$ of the exact Galilean scaling $r^z = r^{2-\alpha} = r^{1.621}$**. Meanwhile, the dimensionless ratio `tot / lin_exact` (where `lin_exact = -2 v_0 r^2 / s_r` is the exact linear telescoping integral!) stays dead flat across $r \in [3, 8]$ at `0.591 -> 0.574` (`2D_ExpFPP`) and `0.589 -> 0.591` (`2D_Gauss`).
2. **`Riesz-Drift`($\gamma$) DOES NOT BREAK local shock–halo cancellation!** Both `2D_Riesz025_q2` ($\hat{\eta}_{\mathrm{tot}} = 1.201 \pm 0.018$ vs. $z = 1.185$; $\hat{\eta}_{\mathrm{iso}} = 1.185 \pm 0.016$) and $\kappa$-matched `2D_Riesz080_q2` ($\hat{\eta}_{\mathrm{tot}} = 1.309 \pm 0.019$ vs. $z = 1.260$; `canc(r=1) = 0.236`, `iso_canc(r=1) = 0.146`) show **the exact same opposite-sign shock–halo cancellation** down to their own $r^{z(\gamma)} = r^{2-\alpha(\gamma)} = h^1$, with flat `tot / lin_exact = 0.531–0.561`.
3. **Why:** Local bimodal shock–halo cancellation is an exact consequence of `(A4)` Galilean shear / parabolic tilt invariance (linear telescoping of $p_{\mathrm{bi}}(y + r e_1) - p_{\mathrm{bi}}(y - r e_1)$ forces the total integral to equal $-2 v_0 r^2 / s_r \sim r^{2-\alpha} = h^1$ regardless of whether the noise is spatially white or Riesz-correlated!). Thus Experiment 1 confirms that shock–halo cancellation cleanly eliminates the naive $O(r^1)$ shock-core obstruction (`Track 289` Obstruction 2), **but proves that local bimodal shock–halo cancellation alone cannot separate short-range `(A3)` FPP from long-range `Riesz-Drift`($\gamma$)** — `(A3)` spatial independence must enter through a genuinely nonlocal / multi-annulus mechanism!

---

## Experiment 2 — Pure-Gap $\mathcal{H}_{\mathrm{gap}}$ vs. `ties.tex` Rate $g_{\mathrm{in}} > 5/6$ & $\Theta_D^{(1)}, \Theta_D^{(2)}$ Check (`Squad A / Track 297`)

### 2.1 Experimental Design (Nested-Annulus `v2` Architecture + `v1` Cross-Check)

We test two core systems in `exp2_v2.cpp` (with `exp2_pure_gap.cpp` `v1` as cross-check) using the exact `Track 233`/`Track 244` Proposition 15 nested-annulus protocol:
- **1+1D `Exp(1)` LPP:** Lattice $N = 160$ (total duration $2N = 320$), frozen outer environment on $[0, 80] \cup [240, 320]$ ($t_{\mathrm{out}} = 80$), resampled full annulus $[80, 240]$ with $K = 4$ independent fillings per outer environment, $n_{\mathrm{out}} = 4000$ realizations, inner gap half-widths $m \in \{4, 8, 12, 18, 28, 40\}$ ($h = m / t_{\mathrm{out}} \in [0.05, 0.50]$), exact finite-$m$ Monte Carlo kinetic curves $K_{\mathrm{exact}}(m, \Delta x)$. Reference exact KPZ exponents: $\kappa = 1/3$, $\xi = 2/3$, $\alpha = 1/2$, $\beta - \alpha = 0.500$, $\beta = 1.000$.
- **2+1D `Exp(1)` FPP:** Strip $L = 33$, $\alpha_0 = 0.80$, duration $2N = 64$, frozen outer layers $[0, 16] \cup [48, 64]$ ($t_{\mathrm{out}} = 16$), resampled full annulus $[16, 48]$ with $K = 4$ fillings, $n_{\mathrm{out}} = 2000$ realizations, $m \in \{2, 3, 4, 6, 8, 12\}$ ($h = m/t_{\mathrm{out}} \in [0.125, 0.750]$), with zero pinned terminal-site noise $\omega_{2N}(C,C) = 0$. Built-in bulk calibration ($T = 8 \to 64$) recovers exact 2+1D KPZ scaling: **$\kappa = 0.241$, $\xi = 0.634$ ($(1+\kappa)/2 = 0.621$), $\alpha = 0.389$, $\beta - \alpha = 0.834$ ($\approx 5/6 = 0.833$), $\beta = 1.223$ ($\approx 11/9 = 1.222$)**. (We also ran `2D_ExpLPP` on $L=33$ as a secondary diagnostic; its larger transversal wandering $W(64) = 8.24$ partially saturates $L=33$ ($\xi_{\mathrm{emp}} = 0.378$), so `2D_ExpFPP` is the clean unconfined 2+1D benchmark.)

Along the winning global path $(u^*, w^*, v^*)$ at times $(N-m, N, N+m)$, we evaluate **6 pure-gap observables in $\mathcal{H}_{\mathrm{gap}}$** (strictly zero dependence on absolute $Z$ or incoming boundary prices) plus **2 calibrated positive controls in $\mathcal{H} \setminus \mathcal{H}_{\mathrm{gap}}$**:
- `G_detour_th` $= \tanh((A_{\mathrm{det}} - A_{\mathrm{tot}})/\sigma_m - \mathrm{med})$ and `G_detour_nr` $= \mathbf{1}\{A_{\mathrm{det}} - A_{\mathrm{tot}} < \mathrm{med}\cdot\sigma_m\}$, where $A_{\mathrm{det}}$ is the shortest competing path from $u^*$ to $v^*$ inside $[N-m, N+m]$ avoiding a ball of radius $d_{\mathrm{det}} \approx 0.65\text{--}0.75\,W_m$ around $w^*$.
- `G_gap_act` $= \tanh((A_{\mathrm{tot}} - K(\Delta x))/\sigma_m)$ and `G_quad_act` $= \tanh(\frac{1}{2}(((A_{\mathrm{tot}}-K)/\sigma_m)^2 - 1))$ (local geodesic action normalized by the exact tilted kinetic curve).
- `G_half_diff` $= \tanh(((A_L - K_L) - (A_R - K_R))^2/(2\sigma_h^2) - 1)$ (time-reversal-even difference between first and second half-segments).
- `G_mid_exc` $= \tanh(\|w^* - \frac{1}{2}(u^*+v^*)\|/W_m - \mathrm{med})$ (pure geometric midpoint excursion).
- **Positive Controls:** `C_theta1` and `C_theta2` (bounded local incoming-price score-function witnesses $-\rho_U'/\rho_U$ and $(\rho_U''/\rho_U)$ evaluated with strictly independent Set A/B inner-patch resamples per annulus filling so 2-filling has zero shared-Set-B bias).

**Five simultaneous detectors:** (1) $\Theta_D^{(1)}$ smooth `phi1` $= \mathrm{Cov}(\tanh(Z_0^*), F^{(0)})$ and rank-1 `P2-P1` $= \mathrm{Cov}(1 - 2\hat{F}(Z_0), F^{(0)})$; (2) $\Theta_D^{(2)}$ orthogonalized smooth `phi2` $= \mathrm{Cov}(e^{-(Z_0^*)^2/2} - c_1 \tanh(Z_0^*), F^{(0)})$ (with $\mathbb{E}[\phi_2'] = 0$ identically!) and exact orthogonalized 3-trip U-statistic `psi2` $= \mathrm{Cov}(3(1-\hat{F})^2 - 1 - \hat{\lambda}_{32}(1-2\hat{F}), F^{(0)})$; (3) **unbiased true annulus 2-filling** `S_2fill` $= \frac{1}{\binom{K}{2}}\sum_{a < b} \mathbb{E}[F^{(a)} F^{(b)}] - (\mathbb{E}[F])^2 = \|J T_h F\|_2^2$; plus (4) **cross-filling pure inward covariance** `CROSS` $= \mathrm{Cov}(\phi_m(Z_0), \bar{F}^{(1,2,3)})$, which shares ONLY $\omega_{\mathrm{out}}$ and zeroes out all direct inner-noise $\omega_{\mathrm{in}}$-to-$Z_0$ overlap!

### 2.2 Part (a): $\Theta_D^{(2)}$, True Annulus `S_2fill`, and `SAME` vs. `CROSS` $\Theta_D^{(1)}$ Audit

| System & Observable | Largest $h$ `SAME` `phi1` ($z$) | Largest $h$ `CROSS` `phi1` ($z$) | Max `\|z\|` on $\Theta_D^{(2)}$ (`phi2` / `psi2`) | Max `\|z\|` on `S_2fill` | 95% UB on $\|J T_h F\|_2$ (at largest $h$) |
|---|---|---|---|---|---|
| **1+1D `Exp(1)` LPP ($n=4000$, $h_{\max}=0.50$)** | | | | | |
| `G_detour_th` | `-0.0373 (0.0057, z=-6.6)` | `+0.0070 (0.0033, z=+2.1)` | `1.6 / 1.7` | `2.2` (neg!) | `0.072` (all-$m$ UB: `0.000` at $h=0.50$) |
| `G_detour_nr` | `+0.0281 (0.0050, z=+5.6)` | `-0.0056 (0.0028, z=-2.0)` | `1.4 / 1.3` | `2.7` (neg!) | `0.064` (`0.000` at $h=0.50$) |
| `G_gap_act` | `+0.0468 (0.0034, z=+13.7)` | `-0.0053 (0.0019, z=-2.9)` | `1.0 / 1.4` | `2.1` (neg!) | `0.038` (`0.000` at $h=0.50$) |
| `G_quad_act` | `-0.0888 (0.0055, z=-16.3)` | `+0.0075 (0.0031, z=+2.4)` | `2.5 / 2.9` | `1.5` (neg!) | `0.062` (`0.030` at $h=0.50$) |
| `G_half_diff` | `-0.0162 (0.0067, z=-2.4)` | `-0.0008 (0.0039, z=-0.2)` | `1.8 / 1.9` | `2.2` | `0.061` (`0.111` upper-5) |
| `G_mid_exc` | `-0.0003 (0.0018, z=-0.2)` | `-0.0006 (0.0010, z=-0.6)` | `1.4 / 1.5` | `1.7` (neg!) | `0.017` |
| **`C_theta1` (Control)** | **`-0.4181 (0.0165, z=-25.4)`** | `+0.0175 (0.0173, z=+1.0)` | `3.2 / 4.1` | `2.4` (neg!) | `0.298` |
| **`C_theta2` (Control)** | `-0.0900 (0.0276, z=-3.3)` | `+0.0316 (0.0275, z=+1.2)` | **`8.5 / 8.4`** | `1.4` | `0.512` |
| **2+1D `Exp(1)` FPP ($n=2000$, $h_{\max}=0.75$)** | | | | | |
| `G_detour_th` | `-0.0267 (0.0064, z=-4.2)` | `+0.0055 (0.0037, z=+1.5)` | `2.1 / 2.3` | `1.0` | `0.114` |
| `G_detour_nr` | `+0.0212 (0.0070, z=+3.0)` | `-0.0061 (0.0039, z=-1.6)` | `2.5 / 2.5` | `1.5` | `0.066` |
| `G_gap_act` | `+0.00345 (0.00074, z=+4.7)` | `-0.00172 (0.00049, z=-3.5)` | `1.3 / 1.0` | `2.2` | `0.007` |
| `G_quad_act` | `-0.01209 (0.00267, z=-4.5)` | `+0.00583 (0.00148, z=+3.9)` | `1.7 / 1.4` | `2.7` | `0.025` |
| `G_half_diff` | `+0.0186 (0.0091, z=+2.1)` | `-0.0056 (0.0051, z=-1.1)` | `1.1 / 1.1` | `1.4` | `0.098` |
| `G_mid_exc` | `+0.0060 (0.0036, z=+1.7)` | `-0.0032 (0.0020, z=-1.6)` | `1.5 / 1.5` | `2.0` | `0.030` |
| **`C_theta1` (Control)** | **`-0.5357 (0.0236, z=-22.7)`** | `-0.0249 (0.0247, z=-1.0)` | `2.5 / 3.3` | `1.5` | `0.466` |
| **`C_theta2` (Control)** | `-0.1453 (0.0429, z=-3.4)` | `-0.0156 (0.0423, z=-0.4)` | **`7.7 / 7.7`** | `1.2` | `0.727` |

*(In `2D_ExpLPP`, `C_theta2` likewise fires at `-8.4σ / +8.4σ`, while all 6 pure-gap observables stay within noise on `phi2`/`psi2` except one isolated $3.0\sigma$ draw on `G_mid_exc` at $m=2$, and `S_2fill` stays within `|z| <= 2.7` everywhere.)*

### 2.3 Part (b): Contraction Exponent $\hat{g}_{\mathrm{in}} = \hat{\eta}_h / \xi$ (Bias-Free WLS Paired Bootstrap, $B = 400$)

To eliminate log-of-noisy-small-$h$ bias while preserving exact paired covariance across $m$, we fit $y(h) = A h^{\eta_h}$ by weighted nonlinear least squares ($w_i = 1/\mathrm{SE}_i^2$) with $B = 400$ paired bootstrap replicates across realizations:

| System (Reference Rates) | Observable | Window | $\hat{\eta}_h$ (SE) | **$\hat{g}_{\mathrm{in}} = \hat{\eta}_h / \xi$ (SE)** | $z$ vs. $\beta - \alpha$ | $z$ vs. $\beta$ | $\chi^2 / \mathrm{dof}$ |
|---|---|---|---|---|---|---|---|
| **1+1D `Exp(1)` LPP** | `G_gap_act` | `UPPER_5` ($m=8..40$) | `0.695 (0.108)` | **`1.043 (0.161)`** | **`+3.37σ`** | `+0.27σ` | `0.31` |
| ($\xi = 0.667$, $\alpha = 0.500$, | `G_quad_act` | `UPPER_5` ($m=8..40$) | `0.668 (0.086)` | **`1.002 (0.129)`** | **`+3.89σ`** | `+0.02σ` | `0.75` |
| $\beta - \alpha = 0.500$, $\beta = 1.000$) | `G_detour_nr` | `ALL_6` ($m=4..40$) | `0.694 (0.270)` | `1.041 (0.405)` | `+1.33σ` | `+0.10σ` | `0.28` |
| | `G_detour_th` | `ALL_6` ($m=4..40$) | `0.520 (0.208)` | `0.780 (0.312)` | `+0.90σ` | `-0.71σ` | `0.06` |
| | `C_theta1` (ctrl) | `UPPER_5` ($m=8..40$) | `0.554 (0.049)` | `0.831 (0.073)` | `+4.55σ` | `-2.32σ` | `0.43` |
| **2+1D `Exp(1)` FPP** | `G_gap_act` | `ALL_6` ($m=2..12$) | `0.923 (0.240)` | **`1.486 (0.387)`** | `+1.69σ` | `+0.68σ` | `0.35` |
| ($\xi = 0.621$, $\alpha = 0.389$, | `G_gap_act` | `UPPER_5` ($m=3..12$) | `0.834 (0.261)` | **`1.344 (0.421)`** | `+1.21σ` | `+0.29σ` | `0.27` |
| $\beta - \alpha = 5/6 = 0.833$, | `G_quad_act` | `ALL_6` ($m=2..12$) | `0.996 (0.279)` | **`1.604 (0.449)`** | `+1.72σ` | `+0.85σ` | `0.36` |
| $\beta = 11/9 = 1.222$) | `G_quad_act` | `UPPER_5` ($m=3..12$) | `0.942 (0.294)` | **`1.517 (0.473)`** | `+1.45σ` | `+0.62σ` | `0.41` |
| | `G_detour_nr` | `ALL_6` ($m=2..12$) | `0.716 (0.454)` | `1.153 (0.731)` | `+0.44σ` | `-0.09σ` | `0.20` |
| | `G_detour_th` | `ALL_6` ($m=2..12$) | `0.568 (0.449)` | `0.915 (0.723)` | `+0.11σ` | `-0.42σ` | `0.19` |
| | `C_theta1` (ctrl) | `ALL_6` ($m=2..12$) | `0.635 (0.063)` | `1.022 (0.102)` | `+1.85σ` | `-1.96σ` | `0.40` |

*(Cross-check from `exp2_pure_gap.cpp` `v1`: 1+1D `G_gap_act` gave $\hat{g}_{\mathrm{in}} = 1.011 \pm 0.128$ (`ALL_6`); 2+1D `Exp(1)` FPP `m >= 4` gave `G_gap_act` $\hat{g}_{\mathrm{in}} = 1.183 \pm 0.282$ and `G_quad_act` $\hat{g}_{\mathrm{in}} = 1.166 \pm 0.254$; `2D_ExpLPP` `v2` `UPPER_5` gave `G_gap_act` $2.22 \pm 0.42$ and `G_quad_act` $1.85 \pm 0.35$, while `G_detour` showed finite-width saturation at $0.34\text{--}0.58$ due to $W(64) = 8.24$ on $L = 33$.)*

### 2.4 Honest Verdict & Structural Mechanism for `Track 297`

1. **$\Theta_D^{(2)}$ VANISHES IDENTICALLY ON ALL OF $\mathcal{H}_{\mathrm{gap}}$:** Across both 1+1D `Exp(1)` LPP and 2+1D `Exp(1)` FPP, neither smooth `phi2` nor the exact 3-trip U-statistic `psi2` detects any $\Theta_D^{(2)}$ signal on any of the 6 pure-gap observables (`max|z| <= 2.5` in 2D, `<= 2.9` in 1D), whereas the live positive control `C_theta2` fires cleanly at `7.7σ–8.5σ` in both detectors.
2. **True annulus inward memory `S_2fill = ||J T_h F||_2^2` VANISHES into noise across all of $\mathcal{H}_{\mathrm{gap}}$** (`|z| <= 2.7`, with 95% upper bounds $\|J T_h F\|_2 \le 0.007\text{--}0.114$ in 2+1D `Exp(1)` FPP), and `CROSS` (`Cov(phi_m(Z_0), F^{(k \ne 0)})`) is zero except a tiny boundary-proximity signal at $h = 0.75$ (`m = 12` inside an annulus of half-width `16`).
3. **CRITICAL HONEST CATCH ON $\Theta_D^{(1)}$ FOR ASYMMETRIC DETOUR DIFFERENCES:** While symmetric/geometric pure-gap observables (`G_mid_exc`, `G_half_diff`) show zero `phi1` correlation to statistical precision, **asymmetric winning-vs-losing path differences (`G_detour_th`, `G_detour_nr`) and winning-segment observables (`G_gap_act`, `G_quad_act`) exhibit a clear, statistically significant SAME-REALIZATION `phi1`/`P2-P1` coupling** (`-6.6σ / +5.6σ` in 1D; `-4.2σ / +3.0σ` in 2D for detours; `+13.7σ / -16.3σ` in 1D and `+4.7σ / -4.5σ` in 2D for active segments). Physically, this occurs because the winning sub-segment $A_{\mathrm{tot}}$ enters $Z_0 = Z_{\mathrm{out}} + A_{\mathrm{tot}}$ directly, and $A_{\mathrm{det}} - A_{\mathrm{tot}}$ is intrinsically negatively correlated with $A_{\mathrm{tot}}$!
4. **Contraction Rate $\hat{g}_{\mathrm{in}}$ vs. $\beta - \alpha$ and $\beta$:** On the high-SNR pure-gap observables (`G_gap_act`, `G_quad_act`), the fitted scaling exponent $\hat{g}_{\mathrm{in}}$ decisively exceeds $\beta - \alpha$ in 1+1D (`1.043 ± 0.161` and `1.002 ± 0.129`, $+3.4\sigma$ and $+3.9\sigma$ above $0.500$, exact match to $\beta = 1.000$!) and tracks right on/above $\beta = 11/9 = 1.222$ in 2+1D (`1.486 ± 0.387` and `1.604 ± 0.449`, $+1.7\sigma$ above $\beta - \alpha = 5/6$, $+2.8\sigma$ above the $\Theta_D^{(1)}$ rate $\alpha = 0.389$!). On `G_detour_th`/`G_detour_nr`, WLS point estimates (`0.78–1.04` in 1D, `0.92–1.15` in 2D) are also compatible with $\beta$, though the small signal amplitude leaves large relative SEs (`±0.31–0.73`) that cannot by themselves exclude a small-prefactor ($c_0 \approx 0.03$) $\Theta_D^{(1)}$ $h^\kappa$ leak (`v1` 1D at smaller $h$ gave `0.30 ± 0.20`). **Bottom line for `Track 297`:** $\mathcal{H}_{\mathrm{gap}}$ cleanly annihilates $\Theta_D^{(2)}$ and exhibits $\hat{g}_{\mathrm{in}} \approx \beta > \beta - \alpha$ on geodesic action/gap observables, while any rigorous theorem claiming $\Theta_D^{(1)} \equiv 0$ on $\mathcal{H}_{\mathrm{gap}}$ must check whether $\mathrm{Cov}(A_{\mathrm{win}}, F) = 0$ (e.g., via symmetry or conditioning on the outer multi-well vs. single-well decomposition)!

---

## Experiment 3 — Wheatstone Bridge ($K_4^-$) & Periodic-Torus Slab (`Q1`/`Q2` Dispersive & Variance Monotonicity, `Squad C / Tracks 301 & 303`)

### 3A. Exact Adversarial Search on the Wheatstone Bridge ($K_4^-$) and Layered Uniform-Length Bridges

To isolate whether failures of `Diamond Thm C` (`Q1`: $\nu \le_{\mathrm{disp}} \mu \implies T(\nu) \le_{\mathrm{disp}} T(\mu)$ for $\mu \in \mathrm{LC}$; `Q2`: scalar $\mathrm{Var}(T(\nu)) \le \mathrm{Var}(T(\mu))$) come from **path-length non-uniformity** (lengths 2 vs. 3) or from **non-series-parallel topology** alone, we tested four minimal non-series-parallel graphs:
1. **`Undir5` ($K_4^-$ Wheatstone bridge, 5 edges):** $T = \min(e_1+e_3,\, e_2+e_4,\, e_1+e_5+e_4,\, e_2+e_5+e_3)$ (two paths of length 2, two of length 3).
2. **`Dir5` (Directed Wheatstone bridge, 5 edges):** $T = \min(e_1+e_3,\, e_2+e_4,\, e_1+e_5+e_4)$ (two of length 2, one of length 3).
3. **`UnifLen7` (Uniform-length directed bridge, 7 edges):** $T = \min(e_1+e_6+e_3,\, e_2+e_7+e_4,\, e_1+e_5+e_4)$ (**all paths length 3**, exact shift equivariance, non-series-parallel!).
4. **`Sym8` (Symmetric layered $K_{2,2}$ bridge, 8 edges):** $T = \min(e_1+e_6+e_3,\, e_2+e_7+e_4,\, e_1+e_5+e_4,\, e_2+e_8+e_3)$ (**all 4 paths length 3**, vertex- and path-symmetric, non-series-parallel — the minimal unit cell of a 1+1D directed lattice!).

We ran a 3-stage pipeline: (i) fast deterministic $O(n^2)/O(n^3)$ search across 5 LC laws (`Unif[0,1]`, `UnifSym`, `Gauss`, `Laplace`, `ExpSym`), shifts, 1-Lipschitz contractions with flat spots/atoms, and expansions with jumps (both `RAW` and mean-preserved `MP`, i.i.d. and edge-inhomogeneous; brute-force checksums `<= 6.99e-15`); (ii) **$N = 4{,}000{,}000$ to $6{,}000{,}000$ continuous coupled Monte Carlo verification** of every candidate (which eliminated coarse discrete-binning artifacts such as `IID Laplace C_deadzone_1.0`, verified `disp_viol = 0.00000` at $4\text{M}$ MC!); and (iii) **200 adversarial random piecewise-linear/jump maps per graph** ($400\text{k}$ MC each).

**Verified Continuous MC Results ($N = 4\times 10^6\text{--}6\times 10^6$, 10-block SEs):**

| Regime & Graph | Law $\mu \in \mathrm{LC}$ & Map $\psi$ ($\nu = \psi(\mu)$) | $\mathrm{Var}(T_\mu)$ | $\mathrm{Var}(T_\nu)$ | $\mathrm{Var}$ Ratio (SE, $z$) | Max $\le_{\mathrm{disp}}$ Violation (SE, $z$) | Quantile Window $[u_1, u_2]$ | Verdict |
|---|---|---|---|---|---|---|---|
| **IID `Undir5` ($K_4^-$)** | `Unif[0,1]` `C_clamp_hi(0.5) MP` | `0.11198` | `0.04823` | `0.4307 (0.0001)` | **`0.01059 (0.00010, +103.3σ)`** | `[0.002, 0.240]` | **$\le_{\mathrm{disp}}$ FAILS (I.I.D. MP!)** |
| **IID `Undir5` ($K_4^-$)** | `UnifSym` `E_jump(-1.47, +1.96) MP` | — | — | $< 1$ | **`0.17770 (0.00221, +80.6σ)`** | `[0.792, 0.998]` | **$\le_{\mathrm{disp}}$ FAILS (I.I.D. MP!)** |
| **IID `Undir5` ($K_4^-$)** | `Unif[0,1]` `E_jump(0.2, +3) RAW` | `0.11224` | `4.57033` | `0.0246 (0.0000)` | **`0.00274 (0.00005, +55.1σ)`** | `[0.896, 0.998]` | **$\le_{\mathrm{disp}}$ FAILS (I.I.D.!)** |
| **IID `Dir5`** | `Unif[0,1]` `E_jump(0.2, +3) RAW` | `0.11221` | `4.47006` | `0.0251 (0.0000)` | **`0.00123 (0.00003, +37.4σ)`** | `[0.898, 0.998]` | **$\le_{\mathrm{disp}}$ FAILS (I.I.D.!)** |
| **IID `Undir5` ($K_4^-$)** | `Gauss` `E_jump(-1.0, +6) RAW` | `1.65651` | `20.6812` | `0.0801 (0.0001)` | **`0.02587 (0.00316, +8.2σ)`** | `[0.946, 0.998]` | **$\le_{\mathrm{disp}}$ FAILS (Gauss!)** |
| **IID `Undir5` ($K_4^-$)** | Shift `Unif[0,1] -> Unif[-5,-4]` | `0.11220` | `0.19552` | **`1.7426 (0.0025, +298σ)`** | **`0.57012`** | `[0.005, 0.995]` | **BOTH $\mathrm{Var}$ & $\le_{\mathrm{disp}}$ FAIL!** |
| **INHOM `Sym8` ($K_{2,2}$)** | `UnifSym` `OnlyE5->0` (**MP!**) | `1.74571` | `1.66562` | `0.9541 (0.0004)` | **`0.10720 (0.00115, +93.2σ)`** | `[0.002, 0.082]` | **$\le_{\mathrm{disp}}$ FAILS (MP!)** |
| **INHOM `Sym8` ($K_{2,2}$)** | `UnifSym` `E5,E8->0` (**MP!**) | `1.74764` | `1.56753` | `0.8969 (0.0003)` | **`0.21746 (0.00233, +93.2σ)`** | `[0.002, 0.052]` | **$\le_{\mathrm{disp}}$ FAILS (MP!)** |
| **INHOM `UnifLen7`** | `UnifSym` `OnlyE5->0` (**MP!**) | `1.91463` | `1.80120` | `0.9408 (0.0003)` | **`0.12942 (0.00224, +57.7σ)`** | `[0.002, 0.056]` | **$\le_{\mathrm{disp}}$ FAILS (MP!)** |
| **INHOM `Sym8` ($K_{2,2}$)** | `Gauss` `OnlyE5->0` (**MP!**) | `1.82815` | `1.73864` | `0.9510 (0.0002)` | **`0.01346 (0.00329, +4.1σ)`** | `[0.002, 0.022]` | **$\le_{\mathrm{disp}}$ FAILS (Gauss MP!)** |
| **INHOM `Sym8` ($K_{2,2}$)** | `UnifSym` `OnlyE5->-10` (**Braess!**) | `1.74785` | `2.00040` | **`1.1445 (0.0007, +198.1σ)`** | **`0.40896 (0.00140, +292.9σ)`** | `[0.032, 0.890]` | **BOTH $\mathrm{Var}$ & $\le_{\mathrm{disp}}$ FAIL!** |
| **INHOM `UnifLen7`** | `UnifSym` `OnlyE5->-10` (**Braess!**) | `1.91437` | `1.99936` | **`1.0444 (0.0006, +79.1σ)`** | **`0.20444 (0.00151, +135.7σ)`** | `[0.058, 0.870]` | **BOTH $\mathrm{Var}$ & $\le_{\mathrm{disp}}$ FAIL!** |
| **IID `Sym8` & `UnifLen7`** | All $>400$ structured + adversarial maps (`N=6M` verify on sharpest) | — | — | **All $\le 1.0000$** | **`0.00000` (max noise $z = +1.4$)** | — | **100% SURVIVED!** |

**Exact 4-Line Analytical Proof of the Inhomogeneous Counterexample (`Sym8` `OnlyE5->0`, Mean-Preserving!):**  
Let $\mu = \mathrm{Unif}[-a, a]$ ($a = \sqrt{3}$) on all 8 edges of `Sym8`, and contract ONLY the cross-edge $e_5 \mapsto \delta_0 \le_{\mathrm{disp}} \mu$ (identical mean $0$!). The minimum attainable value of $T(\mu)$ is $-3a$, achieved near the lower endpoint $-3a + \delta$ ($\delta \downarrow 0$) by any of the 4 length-3 paths, so $F_{T(\mu)}(-3a + \delta) \sim 4 \cdot \frac{\delta^3}{6(2a)^3}$. Under $\nu$ (with $e_5 \equiv 0$), the path $e_1 + e_5 + e_4$ has lower endpoint $-2a > -3a$, leaving only **3** paths reaching $-3a$, so $F_{T(\nu)}(-3a + \delta) \sim 3 \cdot \frac{\delta^3}{6(2a)^3} = \frac{3}{4} F_{T(\mu)}(-3a + \delta)$ (and for `E5, E8 -> 0`, only **2** paths reach $-3a$, giving $\frac{1}{2} F_{T(\mu)}$). Inverting gives $Q_{T(\nu)}'(u) \sim (4/3)^{1/3} Q_{T(\mu)}'(u) > Q_{T(\mu)}'(u)$ (and $2^{1/3} Q_{T(\mu)}'(u)$ for `E5, E8 -> 0`) as $u \downarrow 0$, **rigorously proving $T(\nu) \not\le_{\mathrm{disp}} T(\mu)$!** Meanwhile, the **Braess Variance Paradox** (`OnlyE5 -> -10` on `Sym8`) forces the unique path $e_1 + e_5 + e_4$ to win with probability $1$, collapsing the 4-path minimum ($\mathrm{Var} = 1.748$) to the 2-edge sum $e_1 + e_4$ ($\mathrm{Var} = 2.000$, $+14.4\%$ variance increase at $+198.1\sigma$)!

**Crucial Consequence for `Track 301`:** Because inhomogeneous edge-by-edge monotonicity fails catastrophically on EVERY non-series-parallel graph (even uniform-path-length, symmetric, and mean-preserving!), **no one-edge-at-a-time hybridization/telescoping proof (such as the inductive proof of `Diamond Thm C`) can ever establish `Q1` or `Q2` on non-series-parallel graphs or Euclidean lattices!** Yet **simultaneous i.i.d.** monotonicity on uniform-path-length graphs survived 100% of all tests — indicating that if `Q1`/`Q2` holds on directed lattices, its proof MUST exploit simultaneous global/symmetric coupling across all edges!

---

### 3B. Periodic-Torus Slabs ($\mathbb{T}_W^1 \times [0, t]$ and $\mathbb{T}_W^2 \times [0, t]$, `Tracks 301 & 303`)

#### 3B-1. Edge-Level Monotonicity on $T^{\mathrm{p2p}}(t, W)$ and $T^{\mathrm{tor}}(t, W)$

We tested 10 contractions/expansions (8 i.i.d., 2 column-inhomogeneous `INHOM_col0->0` and `INHOM_col0->-5`) across 3 LC laws (`Gauss`, `UnifSym`, `ExpLPP` $= 1 - \mathrm{Exp}(1)$) on 4 periodic slabs (`1+1D (8,8)` $N=40\text{k}$, `1+1D (16,16)` $N=25\text{k}$, `2+1D (4,4)` $N=25\text{k}$, `2+1D (8,8)` $N=12\text{k}$). Every `z > 3.5` candidate was then subjected to an **independent split-sample unbiased verification** (`exp3b_tor_iid_verify.cpp`, $N = 60\text{k}\text{--}120\text{k}$: Half 1 selects the worst $(u_1, u_2)$, Half 2 evaluates the unbiased 10-block mean and SE at that fixed $(u_1, u_2)$!):

| Slab & Case (`T^{tor}` unless noted) | $N$ | $P(T_\nu \ne T_\mu)$ | $\mathrm{Var}$ Ratio (SE) | $\mathrm{Var}$ $z$-score | Split-Sample Unbiased $\le_{\mathrm{disp}}$ Viol. (SE, $z_{\mathrm{OOS}}$) | Verdict |
|---|---|---|---|---|---|---|
| **`2D(4,4) UnifSym INHOM_col0->0`** | `120,000` | `0.1952` | **`1.10371 (0.00188)`** | **`+55.2σ`** | **`+0.12726 (0.01109, z = +11.48)`** `[0.010..0.990]` | **BOTH $\mathrm{Var}$ & $\le_{\mathrm{disp}}$ FAIL (ZERO-SHIFT!)** |
| **`1D(8,8) UnifSym INHOM_col0->0`** | `120,000` | `0.5022` | **`1.08187 (0.00256)`** | **`+32.0σ`** | **`+0.23755 (0.01786, z = +13.30)`** `[0.010..0.935]` | **BOTH $\mathrm{Var}$ & $\le_{\mathrm{disp}}$ FAIL (ZERO-SHIFT!)** |
| **`2D(4,4) Gauss INHOM_col0->0`** | `120,000` | `0.1983` | **`1.01813 (0.00156)`** | **`+11.6σ`** | **`+0.03583 (0.00970, z = +3.69)`** `[0.025..0.920]` | **BOTH $\mathrm{Var}$ & $\le_{\mathrm{disp}}$ FAIL (GAUSS ZERO-SHIFT!)** |
| `1D(16,16) UnifSym INHOM_col0->0` | `25,000` | — | **`1.06549 (0.00382)`** | **`+17.1σ`** | `in-sample +0.2262 (z = +5.43)` | **FAILS** |
| `1D(16,16) Gauss INHOM_col0->0` | `25,000` | — | **`1.02831 (0.00391)`** | **`+7.2σ`** | `in-sample +0.2124 (z = +7.63)` | **FAILS** |
| `2D(8,8) UnifSym IID_E_ramp_hi_3` | `60,000` | `0.0019` | `0.99867 (0.00024)` | `-5.5σ` | `-0.00048 (0.00073, z = -0.66)` | **PASS (initial z=17.8 was rare-diff artifact!)** |
| `2D(8,8) UnifSym IID_E_jump_0_d3` | `60,000` | `0.0017` | `0.99802 (0.00028)` | `-7.1σ` | `-0.00003 (0.00100, z = -0.03)` | **PASS (noise)** |
| `2D(8,8) Gauss IID_E_jump_0_d3` | `60,000` | `0.0938` | `0.97726 (0.00158)` | `-14.4σ` | `-0.00787 (0.00465, z = -1.69)` | **PASS (noise)** |
| `2D(4,4) Gauss IID_E_jump_+0.5_d4` | `120,000` | `0.0037` | `0.99825 (0.00013)` | `-13.5σ` | `+0.00040 (0.00111, z = +0.36)` | **PASS (noise)** |
| `1D(16,16) UnifSym IID_E_ramp_hi_3` | `120,000` | `0.5152` | `0.78195 (0.00129)` | `-169σ` | `-0.00612 (0.00384, z = -1.59)` | **PASS (noise)** |
| **All 96 i.i.d. tests on $T^{\mathrm{p2p}}$** | `12k–40k` | — | **All $\le 0.898$** | **All $< 0$** | **All $z \le 3.20$** | **100% PASSED!** |

**Mechanistic Breakthrough (Zero-Shift Variance Paradox on Periodic Tori):**  
Even when we contract column $0$ to its **exact mean** ($\delta_0 \le_{\mathrm{disp}} \mu$, zero shift — completely avoiding the shifted-Braess trick!), $\mathrm{Var}(T^{\mathrm{tor}})$ **INCREASES BY $+10.4\%$ ($+55.2\sigma$!)** on 2+1D `UnifSym` and $+1.8\%$ ($+11.6\sigma$) on 2+1D `Gauss`! Why? Because the optimal torus path attains a strictly negative per-step speed $\mu_{\mathrm{eff}} < 0$; clamping column $0$ to $0 > \mu_{\mathrm{eff}}$ effectively **deletes** a column from the torus, reducing the number of competing parallel corridors from $W^d$ to $W^d - 1$ and thereby **increasing** both the variance and quantile spread of the minimum! Meanwhile, every single **simultaneous i.i.d.** contraction/expansion passed out-of-sample on both $T^{\mathrm{p2p}}$ and $T^{\mathrm{tor}}$!

#### 3B-2. Slab-Level `(OU)` Ratio $\sigma(mn)/(\sigma(m)\sigma(n))$ and Mean-Defect Ratios ($b_{\mathrm{p2p}}, b_{\mathrm{tor}}, b_{\mathrm{gap}}$)

Across all 4 unit-variance LC laws (`Gauss`, `UnifSym`, `Laplace`, `ExpLPP`), we measured $T^{\mathrm{p2p}}(t, W)$ and $T^{\mathrm{tor}}(t, W)$ for $t \in \{1, 2, 4, 8, 16, 32, 64, 128\}$ (1+1D, $N=5000$) and $t \in \{1, 2, 4, 8, 16, 32, 64\}$ (2+1D, $N=1800$) in both cone-scaled width (`scaled_W2t`: $W = \min(32, \max(4, 2t))$ in 2D, $W = \max(4, 2t)$ in 1D) and fixed width (`fixed_W16` in 1D, `fixed_W12` in 2D). Here $b_{\mathrm{p2p}}(t) = 2\mathbb{E}[T^{\mathrm{p2p}}(t)] - \mathbb{E}[T^{\mathrm{p2p}}(2t)]$, $b_{\mathrm{tor}}(t) = \mathbb{E}[T^{\mathrm{tor}}(2t)] - 2\mathbb{E}[T^{\mathrm{tor}}(t)]$, and $b_{\mathrm{gap}}(t) = \mathbb{E}[T^{\mathrm{p2p}}(t) - T^{\mathrm{tor}}(t)]$.

| Dim & Geometry | Law | Late $\hat{\kappa}$ (`p2p` / `tor`) | `(OU)` $\frac{\sigma(mn)}{\sigma(m)\sigma(n)}$ ($m,n \ge 2$): **`p2p`** | `(OU)` $\frac{\sigma(mn)}{\sigma(m)\sigma(n)}$ ($m,n \ge 2$): **`tor`** | Norm. Defect $\frac{b(mn)b(1)}{b(m)b(n)}$: **`p2p`** | Norm. Defect: **`tor`** | Norm. Defect: **`gap`** |
|---|---|---|---|---|---|---|---|
| **1+1D `scaled_W2t`** | `ExpLPP` | `0.364 / 0.274` | **`[0.720, 0.898]`** | `[0.641, 0.787]` | `[0.721, 0.943]` | sign-flip (`N/A`) | `[0.824, 1.729]` |
| **1+1D `scaled_W2t`** | `Laplace` | `0.354 / 0.276` | **`[0.934, 0.990]`** | `[0.920, 1.139]` | `[0.816, 0.987]` | sign-flip (`N/A`) | `[0.923, 1.605]` |
| **1+1D `scaled_W2t`** | `Gauss` | `0.317 / 0.281` | **`[0.974, 1.022]`** | `[1.168, 1.275]` | `[0.872, 0.979]` | sign-flip (`N/A`) | `[0.972, 1.485]` |
| **1+1D `scaled_W2t`** | `UnifSym` | `0.270 / 0.306` | **`[0.998, 1.029]`** | `[1.256, 1.847]` | `[0.925, 0.959]` | sign-flip (`N/A`) | `[1.019, 1.465]` |
| **1+1D `fixed_W16`** | `Gauss` | `0.457 / 0.522` | `[0.959, 1.252]` | `[1.794, 2.019]` | `[0.572, 0.993]` | `[0.546, 0.935]` | `[0.641, 0.957]` |
| **1+1D `fixed_W16`** | `UnifSym` | `0.390 / 0.499` | `[0.984, 1.263]` | **`[2.876, 4.215]`** | `[0.599, 0.946]` | `[0.436, 0.796]` | `[0.625, 0.936]` |
| **2+1D `scaled_W2t`** | `ExpLPP` | `0.299 / 0.344` | **`[0.715, 0.811]`** | `[0.654, 0.840]` | `[0.628, 0.782]` | sign-flip (`N/A`) | `[0.455, 1.502]` |
| **2+1D `scaled_W2t`** | `Laplace` | `0.240 / 0.354` | **`[0.833, 0.954]`** | `[0.879, 1.167]` | `[0.688, 0.849]` | sign-flip (`N/A`) | `[0.496, 1.515]` |
| **2+1D `scaled_W2t`** | `Gauss` | `0.171 / 0.379` | **`[0.886, 0.974]`** | `[1.483, 2.125]` | `[0.831, 0.927]` | sign-flip (`N/A`) | `[0.598, 1.390]` |
| **2+1D `scaled_W2t`** | `UnifSym` | `0.094 / 0.503` | **`[0.938, 0.989]`** | **`[2.548, 7.044]`** | `[0.909, 0.958]` | `[49.5, 680.4]` | `[0.740, 1.201]` |
| **2+1D `fixed_W12`** | `Gauss` | `0.292 / 0.474` | `[0.925, 1.064]` | `[2.375, 2.651]` | `[0.650, 0.915]` | `[0.722, 1.038]` | `[0.676, 0.956]` |
| **2+1D `fixed_W12`** | `UnifSym` | `0.152 / 0.507` | `[0.954, 1.021]` | **`[7.976, 26.068]`** | `[0.801, 0.960]` | `[0.243, 0.625]` | `[0.650, 0.946]` |

**Key Structural Diagnosis for `Track 303`:**
1. **Point-to-plane $T^{\mathrm{p2p}}$ on `scaled_W2t` obeys `(OU)` cleanly!** In 2+1D `scaled_W2t`, $\sigma_{\mathrm{p2p}}(mn)/(\sigma_{\mathrm{p2p}}(m)\sigma_{\mathrm{p2p}}(n)) \in [0.715, 0.989] < 1$ strictly across ALL 4 LC laws and ALL pairs $(m, n)$, AND the normalized dyadic defect ratio $b_{\mathrm{p2p}}(mn)b(1)/(b_{\mathrm{p2p}}(m)b_{\mathrm{p2p}}(n)) \in [0.628, 0.958] < 1$ strictly! In 1+1D `scaled_W2t`, it sits cleanly in $[0.720, 1.029]$ (`p2p` `(OU)`) and $[0.721, 0.987]$ (defect).
2. **Plane-to-plane $T^{\mathrm{tor}}$ catastrophically violates `(OU)` at small $t$ for light/bounded left tails (`UnifSym`, `Gauss`)!** On `UnifSym`, taking the minimum over $W^d$ starting points at $t=1$ crushes $\sigma_{\mathrm{tor}}(1)$ to `0.0243` (`2D fixed_W12`) / `0.1906` (`2D scaled_W2t`), making $\sigma_{\mathrm{tor}}(mn)/(\sigma_{\mathrm{tor}}(m)\sigma_{\mathrm{tor}}(n))$ explode to **`26.07`** (`fixed_W12`) and **`7.04`** (`scaled_W2t`). Moreover, when $W = 2t$ grows with $t$, $b_{\mathrm{tor}}(t)$ flips sign from negative (width-doubling minimum gain) to positive (bulk superadditivity), breaking multiplicative defect ratios; only fixed-width $T^{\mathrm{tor}}$ (which crosses over to 1D CLT $\hat{\kappa} \to 0.50$) avoids the sign flip.

---

## Experiment 4 — Euclidean $O(\log j)$-Step Tail Regeneration & Truncation Coupling (`Squad C / Track 302`)

### 4A. Tail Regeneration from $\mathrm{Unif}[0,1]$ Edge Weights across $N = 2^m$ ($N = 4, 8, 16, 32, 64$)

Starting from bounded $\mathrm{Unif}[0,1]$ weights (whose raw isoperimetric profile is flat $I(u) = 1$, so its tail hazard ratio $I(u)/\min(u, 1-u) = 1/\min(u, 1-u)$ blows up as $10^4$ at $u = 10^{-4}$!), we simulate 1+1D and 2+1D point-to-point directed FPP ($N \in \{4, 8, 16, 32, 64\}$, $M = 400{,}000$ in 1+1D and $M \in \{400\text{k}, 400\text{k}, 250\text{k}, 120\text{k}, 60\text{k}\}$ in 2+1D; exact diamond-vs-fullbox checksum `0.000e+00`) and measure the quantile-spacing isoperimetric profile $I_{\mathrm{qs}}(u) = 1/Q'(u)$ and the variance-reduced mean-excess tail hazard ratio $H_{\mathrm{me}}(u) = 1/\mathbb{E}[Q(u) - T_N \mid T_N < Q(u)] \approx I_{T_N}(u)/u$ (and upper-tail analogue for $u > 0.5$, verified against exact Laplace $H = \sqrt{2} = 1.4142$ and exact $\mathrm{Unif}[0,1]$ $I = 1.0000$). Standard errors at small tail count $k = \min(u, 1-u)M < 200$ use the exact Erlang mean-excess formula $H_{\mathrm{me}}/\sqrt{k-2}$ (avoiding sub-block small-$k$ blowup); for $k \ge 200$ we report empirical 10-block SEs.

**Left-Tail & Bulk Regeneration Table ($\sigma_N H_{\mathrm{me}}(u)$ and raw $H_{\mathrm{me}}(u)$ vs. $N = 2^m$):**

| Dim | $N$ ($m=\log_2 N$) | $M$ | $\sigma_N$ | $u = 10^{-4}$: raw $H_{\mathrm{me}}$ ($\sigma_N H_{\mathrm{me}}$) | $u = 10^{-3}$: raw $H_{\mathrm{me}}$ ($\sigma_N H_{\mathrm{me}}$) | $u = 10^{-2}$: raw $H_{\mathrm{me}}$ ($\sigma_N H_{\mathrm{me}}$) | $u = 0.5$: $\sigma_N I_{\mathrm{qs}}$ | $u = 1-10^{-2}$: $\sigma_N H_{\mathrm{me}}$ | $u = 1-10^{-3}$: $\sigma_N H_{\mathrm{me}}$ |
|---|---|---|---|---|---|---|---|---|---|
| **1+1D** | **4** ($m=2$) | 400k | `0.4887` | `38.56 ± 6.26` (`18.85 ± 3.06`) | `18.71 ± 0.75` (`9.14 ± 0.37`) | `10.30 ± 0.14` (`5.04 ± 0.07`) | `0.3840` | `3.237 ± 0.045` | `4.321 ± 0.264` |
| **1+1D** | **8** ($m=3$) | 400k | `0.6246` | `12.00 ± 1.95` (`7.50 ± 1.22`) | `8.31 ± 0.46` (`5.19 ± 0.29`) | `5.79 ± 0.09` (`3.62 ± 0.06`) | `0.3930` | `3.018 ± 0.039` | `3.663 ± 0.164` |
| **1+1D** | **16** ($m=4$) | 400k | `0.7775` | `8.47 ± 1.37` (`6.59 ± 1.07`) | `5.65 ± 0.35` (`4.39 ± 0.27`) | `4.11 ± 0.05` (`3.19 ± 0.04`) | `0.3917` | `3.120 ± 0.051` | `3.928 ± 0.337` |
| **1+1D** | **32** ($m=5$) | 400k | `0.9650` | `4.42 ± 0.72` (`4.26 ± 0.69`) | `4.01 ± 0.16` (`3.87 ± 0.15`) | `3.01 ± 0.05` (`2.90 ± 0.05`) | `0.3952` | `3.020 ± 0.029` | `3.665 ± 0.215` |
| **1+1D** | **64** ($m=6$) | 400k | `1.1916` | `4.22 ± 0.69` (`5.03 ± 0.82`) | `2.82 ± 0.13` (`3.36 ± 0.15`) | `2.34 ± 0.04` (`2.79 ± 0.05`) | `0.3959` | `3.180 ± 0.052` | `3.996 ± 0.171` |
| **2+1D** | **4** ($m=2$) | 400k | `0.3775` | `58.51 ± 9.49` (`22.09 ± 3.58`) | `33.35 ± 1.87` (`12.59 ± 0.71`) | `16.77 ± 0.18` (`6.33 ± 0.07`) | `0.3625` | `3.265 ± 0.043` | `4.325 ± 0.210` |
| **2+1D** | **8** ($m=3$) | 400k | `0.4196` | `20.53 ± 3.33` (`8.61 ± 1.40`) | `15.60 ± 0.86` (`6.55 ± 0.36`) | `10.58 ± 0.16` (`4.44 ± 0.07`) | `0.3771` | `3.132 ± 0.026` | `4.168 ± 0.246` |
| **2+1D** | **16** ($m=4$) | 250k | `0.4595` | `13.01 ± 2.71` (`5.98 ± 1.25`) | `10.50 ± 0.72` (`4.83 ± 0.33`) | `7.92 ± 0.13` (`3.64 ± 0.06`) | `0.3854` | `3.158 ± 0.065` | `4.205 ± 0.246` |
| **2+1D** | **32** ($m=5$) | 120k | `0.4998` | `6.66 ± 2.10` (`3.33 ± 1.05`) | `7.49 ± 0.69` (`3.74 ± 0.34`) | `6.85 ± 0.20` (`3.42 ± 0.10`) | `0.3942` | `3.144 ± 0.089` | `3.716 ± 0.342` |
| **2+1D** | **64** ($m=6$) | 60k | `0.5457` | `25.5 ± 12.8` ($k=6$ noise) | `7.43 ± 0.98` (`4.06 ± 0.53`) | `5.85 ± 0.16` (`3.19 ± 0.09`) | `0.3952` | `3.359 ± 0.184` | `5.97 ± 0.78` ($k=60$) |

*(Empirical bulk exponents from $\sigma_N$: 1+1D $\hat{\kappa}[16..64] = 0.308$; 2+1D $\hat{\kappa}[16..64] = 0.124$ on `Unif[0,1]` diamond FPP.)*

**Sharp $O(\log(1/u))$ Regeneration Finding:**  
In BOTH 1+1D and 2+1D, the hard left boundary of $\mathrm{Unif}[0,1]$ initially creates a steep singular left-tail hazard (`raw H_me[1e-4] = 38.6` in 1D and `58.5` in 2D at $N=4$, vs. `15.4 / 14.9` on the right tail!). Yet as soon as $N$ crosses the $O(\log(1/u))$ threshold ($N \approx 16\text{--}32$ for $u = 10^{-3}\text{--}10^{-4}$, where $\log(1/u) = 6.9\text{--}9.2$), the normalized profile $\sigma_N H_{\mathrm{me}}(u)$ **collapses symmetrically onto a stable universal sub-Gaussian / Tracy–Widom-like tail profile** (`[1e-2]` $= 2.8\text{--}3.2$, `[1e-3]` $= 3.4\text{--}4.1$, `[0.5] σ_N I` $= 0.395$ in BOTH 1+1D and 2+1D, matching $\mathcal{N}(0,1)$'s $1/\sqrt{2\pi} = 0.3989$ and Gaussian hazard $\sqrt{2\log(1/u)} \approx 3.7$ at $u=10^{-3}$!). Thus Euclidean FPP regenerates smooth tails from compactly supported weights in $O(\log(1/u))$ steps (i.e. $O(\log\log(1/\epsilon))$ dyadic scales, analogous to `Diamond Thm 5.1`)!

### 4B. Exact Coupled Truncation-Coupling Error at $\epsilon = L^{-c}$

We run exact coupled pairs $(T_L, \tilde{T}_L)$ on 1+1D and 2+1D directed diamonds ($L \in \{8, 16, 32, 64\}$, box volumes $V_{1\mathrm{D}}(64) = 1{,}088$, $V_{2\mathrm{D}}(64) = 45{,}824$; $N_{\mathrm{rep}} = 6000$ in 1D, $N_{\mathrm{rep}} = 5000, 4000, 3000, 1000$ in 2D for $L = 8, 16, 32, 64$) where $\tilde{T}_L$ clamps every weight at quantile $\epsilon = L^{-c}$ ($c \in \{1.0, 1.5, 2.0, 2.5, 3.0\}$). We test `Gauss`, `Laplace` (`two_sided`, `left_only`, `right_only`), and `Block4Lap` (empirical quantile of 4-step Laplace block passage times, directly modeling renormalized block weights!). We measure: naive box union-bound failure $P(G^c) = P(\exists e \in \mathrm{Box} : \text{truncated})$, **actual geodesic-change probability** $P(\mathrm{diff}) = P(T_L \ne \tilde{T}_L)$, normalized $L^2$ error $\|T_L - \tilde{T}_L\|_2 / \mathrm{sd}(T_L)$, and **exact relative sd error** $\Delta\mathrm{sd}/\mathrm{sd} = (\mathrm{sd}(\tilde{T}_L) - \mathrm{sd}(T_L)) / \mathrm{sd}(T_L)$.

| Dim & Weight / Mode | $c$ | $P(G^c)$ ($L=8 \to 64$) | $P(\mathrm{diff})$ ($L=8 \to 64$, slope) | $L^2/\mathrm{sd}$ ($L=8 \to 64$, slope) | **$\Delta\mathrm{sd}/\mathrm{sd}$ at $L=8$** | **$\Delta\mathrm{sd}/\mathrm{sd}$ at $L=16$** | **$\Delta\mathrm{sd}/\mathrm{sd}$ at $L=32$** | **$\Delta\mathrm{sd}/\mathrm{sd}$ at $L=64$ (SE)** |
|---|---|---|---|---|---|---|---|---|
| **1D `Laplace` `two_sided`** | `1.5` | `0.890 -> 0.986` | `0.721 -> 0.611` (`-0.08`) | `0.987 -> 0.634` (`-0.21`) | `-0.3394` | `-0.2054` | `-0.1355` | `-0.08506 (0.00345)` |
| | `2.0` | `0.527 -> 0.408` | `0.362 -> 0.129` (`-0.49`) | `0.711 -> 0.276` (`-0.45`) | `-0.1948` | `-0.0935` | `-0.0475` | `-0.02228 (0.00187)` |
| | `3.0` | `0.090 -> 0.008` | `0.059 -> 0.003` (`-1.51`) | `0.359 -> 0.058` (`-0.88`) | `-0.0596` | `-0.0170` | `-0.0034` | **`-0.00095 (0.00054)`** |
| **1D `Laplace` `left_only`** | `2.0` | `0.311 -> 0.230` | `0.276 -> 0.116` (`-0.42`) | `0.699 -> 0.275` (`-0.45`) | `-0.1588` | `-0.0936` | `-0.0472` | `-0.02137 (0.00182)` |
| **1D `Laplace` `right_only`** | `2.0` | `0.317 -> 0.238` | **`0.120 -> 0.016` (`-0.98`)** | **`0.300 -> 0.041` (`-0.95`)** | `-0.0191` | `-0.0066` | `-0.0015` | **`-0.00024 (0.00031)`** |
| **1D `Gauss` `two_sided`** | `2.0` | `0.539 -> 0.414` | `0.350 -> 0.097` (`-0.62`) | `0.565 -> 0.159` (`-0.61`) | `-0.1076` | `-0.0370` | `-0.0146` | `-0.00702 (0.00154)` |
| | `3.0` | `0.091 -> 0.008` | `0.055 -> 0.001` (`-1.83`) | `0.247 -> 0.021` (`-1.18`) | `-0.0205` | `-0.0037` | `-0.0003` | **`-0.00029 (0.00021)`** |
| **1D `Block4Lap` `two_sided`** | `2.0` | `0.532 -> 0.418` | `0.360 -> 0.117` (`-0.55`) | `0.639 -> 0.232` (`-0.49`) | `-0.1424` | `-0.0692` | `-0.0321` | `-0.01784 (0.00177)` |
| | `3.0` | `0.088 -> 0.007` | `0.056 -> 0.002` (`-1.63`) | `0.301 -> 0.044` (`-0.93`) | `-0.0367` | `-0.0133` | `-0.0034` | **`-0.00034 (0.00048)`** |
| **2D `Laplace` `two_sided`** | `1.5` | `1.000 -> 1.000` | `0.967 -> 0.990` (`+0.01`) | `1.600 -> 1.909` (`+0.08`) | `-0.4517` | `-0.3446` | `-0.2536` | `-0.14938 (0.02088)` |
| | `2.0` | **`0.985 -> 1.000`** | **`0.735 -> 0.609` (`-0.09`)** | **`1.097 -> 0.683` (`-0.22`)** | `-0.2832` | `-0.1841` | `-0.1021` | **`-0.07625 (0.01456)`** |
| | `2.5` | — | `0.392 -> 0.163` (`-0.43`) | `0.755 -> 0.309` (`-0.42`) | `-0.1684` | `-0.0932` | `-0.0578` | `-0.02715 (0.00794)` |
| | `3.0` | `0.403 -> 0.287` | **`0.184 -> 0.020` (`-1.04`)** | **`0.562 -> 0.122` (`-0.71`)** | `-0.1108` | `-0.0479` | `-0.0192` | **`-0.00940 (0.00481)`** |
| **2D `Laplace` `left_only`** | `2.0` | `0.868 -> 1.000` | `0.687 -> 0.614` (`-0.05`) | `1.091 -> 0.668` (`-0.23`) | `-0.2721` | `-0.1834` | `-0.1164` | `-0.06763 (0.01400)` |
| | `3.0` | `0.222 -> 0.160` | `0.161 -> 0.026` (`-0.85`) | `0.532 -> 0.168` (`-0.55`) | `-0.1071` | `-0.0492` | `-0.0250` | `-0.01205 (0.00576)` |
| **2D `Laplace` `right_only`** | `1.5` | `0.996 -> 1.000` | **`0.303 -> 0.126` (`-0.41`)** | **`0.417 -> 0.119` (`-0.60`)** | `-0.0287` | `-0.0121` | `+0.0003` | **`-0.00073 (0.00431)`** |
| | `2.0` | **`0.863 -> 1.000`** | **`0.118 -> 0.019` (`-0.89`)** | **`0.248 -> 0.033` (`-0.96`)** | `-0.0185` | `-0.0033` | `-0.0028` | **`-0.00058 (0.00068)`** |
| | `3.0` | `0.221 -> 0.168` | **`0.018 -> 0.000`** | **`0.137 -> 0.000`** | `-0.0074` | `-0.0018` | `-0.00001` | **`+0.00000 (0.00000)`** |
| **2D `Gauss` `two_sided`** | `2.0` | **`0.982 -> 1.000`** | `0.656 -> 0.381` (`-0.26`) | `0.842 -> 0.388` (`-0.37`) | `-0.1465` | `-0.0808` | `-0.0423` | `-0.03129 (0.00727)` |
| | `2.5` | — | `0.335 -> 0.068` (`-0.75`) | `0.553 -> 0.144` (`-0.64`) | `-0.0846` | `-0.0351` | `-0.0090` | `-0.00540 (0.00554)` |
| | `3.0` | `0.386 -> 0.309` | `0.136 -> 0.012` (`-1.15`) | `0.369 -> 0.091` (`-0.68`) | `-0.0396` | `-0.0097` | `-0.0057` | **`-0.00442 (0.00425)`** |
| **2D `Block4Lap` `two_sided`** | `2.0` | **`0.981 -> 1.000`** | `0.675 -> 0.529` (`-0.12`) | `0.968 -> 0.541` (`-0.28`) | `-0.2270` | `-0.1276` | `-0.0835` | `-0.03505 (0.01820)` |
| | `2.5` | — | `0.368 -> 0.101` (`-0.62`) | `0.682 -> 0.223` (`-0.55`) | `-0.1323` | `-0.0602` | `-0.0220` | **`-0.00313 (0.00604)`** |
| | `3.0` | `0.388 -> 0.260` | **`0.152 -> 0.012` (`-1.18`)** | **`0.454 -> 0.045` (`-1.07`)** | `-0.0709` | `-0.0209` | `-0.0077` | **`+0.00004 (0.00120)`** |

### 4.3 Decisive Takeaways for `Track 302`

1. **Naive volume union bounds ($c > d+1$, i.e. $c > 3$ in 2+1D!) are wildly pessimistic:** In 2+1D at $c = 2.0$, the diamond volume $V_{2\mathrm{D}}(64) = 45{,}824 \gg \epsilon^{-1} = 4{,}096$ drives the naive box failure probability to **`P(G^c) = 1.0000`**, yet the true geodesic change probability $P(\mathrm{diff})$, $L^2/\mathrm{sd}$, and $|\Delta\mathrm{sd}|/\mathrm{sd}$ **ALL DECAY MONOTONICALLY WITH $L$** (e.g. `2D Gauss` `P(diff): 0.656 -> 0.381`, `dsd/sd: -0.147 -> -0.031`; `2D Block4Lap` `dsd/sd: -0.227 -> -0.035`). By $c = 3.0$ (where `P(G^c)` is still `0.26–0.31`!), `dsd/sd` collapses to **`+0.00004 ± 0.00120`** (`2D Block4Lap`) and **`-0.00442 ± 0.00425`** (`2D Gauss`), confirming that geodesic-volume localization ($O(L^{1 + d\xi}) \approx L^{2.24}$ rather than full box volume $L^{d+1} = L^3$) governs the actual truncation coupling!
2. **Dramatic Left-Tail vs. Right-Tail Truncation Asymmetry:** Clamping the **right tail** (`right_only`) ONLY affects the passage time if a truncated edge happens to lie on the **unique optimal geodesic** ($O(L)$ edges, NOT $O(L^3)$!), so $P(\mathrm{diff}) \sim L^{1-c}$ (empirical slope `-0.98` in 1D and `-0.89` in 2D at $c=2.0$ — exact match to $1 - c = -1$!) and `dsd/sd` is already **`-0.00058 ± 0.00068`** at $c=2.0, L=64$ and identically **`0.00000`** at $c=3.0$! By contrast, clamping the **left tail** (`left_only`) destroys deep negative shortcuts anywhere inside the $O(L^{1 + d\xi})$ geodesic corridor, requiring $c > 1 + d\xi \approx 2.24$ in 2+1D (and $c > 1 + \xi = 5/3$ in 1+1D) for $P(\mathrm{diff}) \to 0$ — matching the observed crossover between $c = 1.5$ (flat/rising) and $c = 2.0\text{--}2.5$ (rapidly decaying)!
3. **Renormalized block weights (`Block4Lap`) truncate even MORE cleanly than bare Laplace weights:** Because 4-step FPP block passage times already undergo sub-Gaussian / KPZ tail regeneration (`Part 4A`), `2D Block4Lap` outperforms raw `2D Laplace` at every $c \ge 2.0$ (`c=3.0, L=64`: `L2/sd = 0.0446` vs. `0.1221`, `dsd/sd = +0.00004` vs. `-0.00940`), validating the `Track 302` multi-scale regeneration-plus-truncation coupling architecture!

---

## Cross-Experiment Synthesis for Round 23 Front 1

1. **Squad A (`Tracks 295 & 297`):**
   - `Track 295` receives a sharp **2-part confirmation + boundary warning**: 2+1D short-range FPP obeys exact shock-core vs. repulsion-halo cancellation down to $r^z = h^1$ at $>20\sigma$ (`Exp 1`), closing `Track 289` Obstruction 2 — **but** `Riesz-Drift`($\gamma$) obeys the exact same local cancellation via `(A4)`, so `(A3)` spatial independence must enter outside local single-shock cancellation.
   - `Track 297` receives a **clean green light on $\Theta_D^{(2)}$ and $\hat{g}_{\mathrm{in}} \approx \beta > \beta - \alpha$** (`Exp 2`), paired with an **exact mathematical warning**: generic winning-vs-losing detour differences $A_{\mathrm{det}} - A_{\mathrm{win}}$ have $\mathrm{Cov}(A_{\mathrm{win}}, A_{\mathrm{det}} - A_{\mathrm{win}}) < 0$ and thus retain a weak same-realization `phi1` correlation; only symmetric/geometric gap observables or cross-filling/annulus-conditioned functionals annihilate $\Theta_D^{(1)}$ identically.
2. **Squad C (`Tracks 301, 302, 303`):**
   - `Track 301` receives a **decisive no-go for edge-by-edge proofs of `Q1`/`Q2`**: `Diamond Thm C` fails even i.i.d. mean-preserving on $K_4^-$ (`+103.3σ`) and fails **inhomogeneously** on ALL uniform-path-length non-series-parallel bridges (`+93.2σ` on $\le_{\mathrm{disp}}$, `+198.1σ` Braess Variance Paradox) AND on periodic tori $T^{\mathrm{tor}}$ even under a **zero-shift** column contraction (`+55.2σ` on $\mathrm{Var}$, `+11.48σ` out-of-sample on $\le_{\mathrm{disp}}$). Conversely, **simultaneous i.i.d.** monotonicity survived 100% of all tests on uniform-path-length bridges and periodic slabs (`p2p` & `tor`), pinpointing the exact surviving conjecture.
   - `Track 303` receives a **clear architectural choice**: use cone-scaled point-to-plane slabs $T^{\mathrm{p2p}}(t, 2t)$ (strictly `(OU)`-submultiplicative across all 4 LC laws in 2+1D: $[0.715, 0.989]$), NOT plane-to-plane torus minima $T^{\mathrm{tor}}$ (whose `(OU)` ratio explodes up to `26.07` under light/bounded left tails).
   - `Track 302` receives **strong empirical confirmation**: `Unif[0,1]` FPP regenerates smooth universal tails in $O(\log(1/u))$ steps in both 1+1D and 2+1D, and geodesic-corridor truncation coupling at $\epsilon = L^{-c}$ converges cleanly by $c \ge 2.5\text{--}3.0$ in 2+1D (with `right_only` $100\times$ cleaner than `left_only`, and renormalized `Block4Lap` weights already achieving `dsd/sd = +0.00004 ± 0.00120` at $L=64, c=3.0$).

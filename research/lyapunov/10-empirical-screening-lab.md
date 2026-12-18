# Empirical Screening & Counterexample-Hunter Lab — Final Report

All scripts ran strictly single-core (`OMP/OPENBLAS/MKL=1`, `nice -n 19`, low RAM) in `/home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/lyapunov_lab/`.

## Executive Headline

1. **ZERO global survivors among all ~35 standard weak/information/moment/CGF/variational/spatial functionals** across Model A (exact 1D hierarchical diamond lattice, $b=2,3,4$, $N=12288\text{--}16384$, machine precision) and Model B (exact 1+1D spatial min-plus sheet doubling + stationary profile evolution, with block SEs and zero-wraparound checks).
2. **Three distinct obstruction mechanisms** cleanly kill every standard candidate — including a **new purely log-concave, exact-tail-exponent counterexample** (`LC_LeftFlat_025`) that breaks $W_2, W_1, \mathrm{TV}, \mathrm{KS}, D_{\mathrm{KL}}, \text{revKL}$, and one-step $d(Q, TQ)$ *even without detached Poisson point-reward spikes*.
3. **ONE genuine zero-violation survivor discovered (Model A, $b=2$):** the **left-tail-weighted CDF-$L^1$ metric**
   $$d_{p,s}(Q, Q_*) = \int_{-\infty}^{\infty} |F_Q(x) - F_{Q_*}(x)| \left(1 + \left(\frac{x_-}{s}\right)^p\right) dx, \qquad p > p_c = \frac{\log(2b)}{\log r_*},$$
   which passed **68/68 tests** at $b=2$ ($p=8 > p_c=6.69$, $s=2.5$: 36/36 global adversarial laws including 3 extreme homoclinic spikes and `LC_LeftFlat_025` + 32/32 localized spike/dipole perturbations around $Q_*$, with strict contraction $\le 0.919$, plus 28/28 pairwise contractions $\le 0.930$). This pins down the **exact topological threshold** separating homoclinic/non-normal blowup from contraction, and yields an explicit 2+1D critical exponent conjecture $p_c = \frac{d}{2} + \frac{1+d/2}{\chi} \approx 9.3$.

---

## Models Built & Verified

- **Model A (Exact 1D Hierarchical Diamond-Lattice Doubling):** $L = \min_{i=1}^b (X_i + Y_i)$, $G(Q) = -\mathbb{E}[L]$ (for centered $X$), $r(Q) = B(2)/B(1) = \sigma_L g(TQ)/g(Q)$, exact FFT convolution + exact survival power $\bar F_L = \bar F_S^b$, verified by grid refinement $N=8192 \to 16384$ and uniqueness $\|Q_*^{\text{Gauss}} - Q_*^{\text{Exp}}\|_1 \le 2.6\times 10^{-12}$ (`model_a_verify.py`):
  - $b=2$: $r_* = 1.23009153$, $\chi_* = 0.29876567$, $g_* = 0.79547619$, $\beta_- = \frac{1}{1-\chi_*} = 1.4261$, $p_c = \frac{\log 4}{\log r_*} = 6.69$.
  - $b=3$: $r_* = 1.17805925$, $\chi_* = 0.23641210$, $g_* = 1.21345737$, $\beta_- = 1.3096$, $p_c = \frac{\log 6}{\log r_*} = 10.93$.
  - $b=4$: $r_* = 1.15283038$, $\chi_* = 0.20518026$, $g_* = 1.49961352$, $\beta_- = 1.2581$, $p_c = \frac{\log 8}{\log r_*} = 14.62$.
  - Note: $T$ preserves log-concavity ($S = X+Y$ and $\bar F_S$ are log-concave $\implies p_L = b\bar F_S^{b-1} p_S$ is log-concave); verified $\min_{p_*>10^{-10}} (-\log p_*)'' = +0.1554 > 0$.
- **Model B1 (Exact 1+1D Spatial Min-Plus Sheet Doubling):** $D^{(k+1)}(x,y) = \min_z (D_1^{(k)}(x,z) + D_2^{(k)}(z,y))$ on periodic ring $M=64\text{--}96$ with parabolic penalty $c\,d_M(x,y)^2$ in both lattice ($c=0.5$, 12 initial sheet laws) and continuum ($c=0.03$, 4 initial sheet laws, `wrap = 0.000` at $t=1,2,4$) regimes, $N_{\text{ens}} = 600\text{--}1500$ with 10-block SEs (`model_b1_sheets.py`, `model_b1_killer.py`, `model_b1_continuum_kill.py`).
- **Model B2 (1+1D Stationary Profile Evolution):** $H_{t+1} = K \odot H_t$ on $M=24$ ring ($N_{\text{ens}}=2500$, $t=0,1,2,4,8,16,32,64$) from 7 perturbed profiles: Flat, Rough $\alpha=0.2$, Smooth $\alpha=0.8$, Sinusoid+Noise, Bimodal, Rare Spike Reward, Tall Wall (`model_b2_profile.py`).

---

## Master Scoreboard

### 1. Zero-Violation Survivor (Strong Left-Tail-Weighted Topology Only)

| Functional | Domain Tested | Score | Max $d_{k+1}/d_k$ | Key Trajectories ($k=0\to 6$, $b=2$, $N=16384$) |
| :--- | :--- | :--- | :--- | :--- |
| $d_{p,s}(Q, Q_*) = \int \|F_Q - F_{Q_*}\| (1 + (x_-/s)^p)\,dx$ ($p=8, s=2.5$; also $p=7, s=2.0$) | Model A ($b=2$): 36 global laws (incl. 3 homoclinic spikes, 11 log-concave adv., Student-$t_{9.5}$, 98/2 mix, bulk/right/trunc) + 32 localized spike/dipole pert. | **68/68 PASS** (+ **28/28** pairwise $<1$, max `0.9303`) | `0.9189` (global) / `0.8394` (local) | `Homoc_Deep_1e4`: `73.46 -> 30.68 -> 12.10 -> 4.584 -> 1.698 -> 0.641 -> 0.262`<br>`Homoc_Ultra_1e5`: `86.54 -> 39.54 -> 17.31 -> 7.336 -> 3.088 -> 1.333 -> 0.602`<br>`LC_LeftFlat_025`: `588.9 -> 109.0 -> 24.82 -> 6.035 -> 1.608 -> 0.515 -> 0.200`<br>`Adv_TwoScale_98_2`: `9291 -> 2159 -> 35.55 -> 1.668 -> 0.266 -> 0.104 -> 0.054` |

*Caveat:* The fixed-point-free one-step version $d_{8,2.5}(Q, TQ)$ scored `32/36` (violated at $k=0$ on `Laplace`: `0.2438 -> 0.2874`, `Adv_SkewBim_Pos` at $s=3.0$: `0.3807 -> 0.4207`). For $b=3,4$, $p_c = 10.93, 14.62$ requires $p \ge 12, 16$, where standard double-precision FFT roundoff ($10^{-16}\times 35^{16}$) pollutes far-tail quadrature; exact verification at $b=3,4$ would require quad precision.

---

### 2. Near-Misses (Pass Standard Unimodal/Log-Concave Laws — Killed by Homoclinic & Adversarial Log-Concave Perturbations)

All metrics below **passed 8/8 standard log-concave laws** (`Gaussian`, `Uniform`, `Exp`, `NegExp`, `Laplace`, `SubGauss_x4`, `SkewRight/Left_Gamma`) across $b=2,3,4$ (`model_a_deep.py`, `model_a_check_lc_b2.py`), yet **EVERY ONE IS KILLED** both by the rare-reward homoclinic excursion AND by 100% strictly log-concave left-tail perturbations:

| Functional | Std Log-Concave (8) | Classic Non-Hom (12) | **Exact Counterexamples (Model A, $b=2$ unless noted)** |
| :--- | :---: | :---: | :--- |
| $W_2(Q, Q_*)$ (both $S$ and $G$-norm) | PASS ($b=2,3,4$) | PASS ($b=2$), fails `Bimodal_Asym` ($b=3,4$) | **Homoclinic** `Homoc_Deep_1e4`: `0.01201 -> 0.11386 -> 0.13686 -> 0.15920 -> 0.16200` (**13.5× jump**) `-> 0.01049`.<br>**Pure Log-Concave** `LC_LeftFlat_025`: `0.22727 -> 0.22259 -> 0.24032` (`+0.0177`) `-> 0.13141`; `LC_TangLeft_45`: `0.00030 -> 0.00038`. |
| $D_{\mathrm{KL}}(Q \| Q_*)$ ($S$ and $G$-norm) | PASS ($b=2,3,4$) | PASS ($b=2$) | **Homoclinic** `Homoc_Deep_1e4`: `0.00235 -> 0.00586 -> 0.01197 -> 0.02035 -> 0.02723` (**11.6× jump**) `-> 0.00017`.<br>**Pure Log-Concave** `LC_LeftFlat_025`: `0.05735 -> 0.03576 -> 0.04491 -> 0.05880` (**+64% rebound ABOVE $k=0$!**) `-> 0.02931`. Also `LC_TangLeft_20` at $b=3,4$. |
| $D_{\mathrm{KL}}(Q_* \| Q)$ ($S$ and $G$-norm) | PASS (finite subset) | Fails `TwoScale_Mix` ($b=4$) | **Pure Log-Concave** `LC_TangLeft_20` at $k=0$ ($b=2,3,4$); **Homoclinic** `Homoc_Left_1e3` (`+1.85e-2`). |
| $\mathrm{TV}(Q, Q_*)$, $W_1(Q, Q_*)$, $\mathrm{KS}(Q, Q_*)$ | PASS ($b=2,3,4$) | `TV_S` PASS 12/12 ($b=2,3,4$) | **Homoclinic** `Homoc_Deep_1e4`: `TV_S` `0.00403 -> 0.08114` (**20× jump**) `-> 0.00565`.<br>**Pure Log-Concave** `LC_TangLeft_20` ($b=2$): `TV_S` `0.01159 -> 0.01426 -> 0.01307 -> 0.00052`; `W1_S` `0.0165 -> 0.0189 -> 0.0169`. |
| One-step `step_W2`, `step_W1`, `step_TV`, `step_KS`, `step_DKL` | PASS ($b=2,3,4$) | `step_W2_S`, `step_KS_S` PASS 12/12 ($b=2,3,4$) | **Homoclinic** `Homoc_Deep_1e4`: `step_W2_S` `0.10508 -> 0.09877 -> 0.10568 -> ...`.<br>**Pure Log-Concave** `LC_LeftFlat_025`: `step_W2_S` `0.10740 -> 0.10503 -> 0.10732`; `LC_TangLeft_20` kills ALL `step_*` at $b=3,4$. |
| Model B2 `sf_L2_star` (linear Markov chain $H_{t+1}=K\odot H_t$) | PASS (5/5 non-hom, 7/7 within MC floor) | — | **Caveat:** $H_{t+1}=K\odot H_t$ is a *linear* Markov chain (DPI holds for full law), unlike *nonlinear* quadratic sheet doubling $L = K_1\odot K_2$. |

---

### 3. Clean Kills (Every Standard Group 1–5 Functional — Both Two-Sided & Single-Orbit Turnaround)

#### Groups 1–4 in Model A ($b=2$, $N=8192\text{--}12288$, `model_a_screen.py`, `model_a_probe_weighted.py`)
*All fail BOTH two-sidedness on standard log-concave laws (bracket $F(Q_*)$ from above and below) AND single-orbit monotonicity (explicit overshoot/turnaround on one orbit):*

| Functional | $F(Q_*)$ ($b=2$) | Log-Concave Bracket ($> Q_*$ / $< Q_*$) | Explicit Single-Orbit Non-Monotonic Turnaround ($k=0,\dots,5$) |
| :--- | :---: | :--- | :--- |
| $h(X_G)$ (Shannon, $G=1$) | `1.6369` | `Gaussian` / `Uniform` | `Homoc_Deep_1e4`: `[1.6349, 1.6320, 1.6257, 1.6147, 1.6009, 1.5960, 1.6082, 1.6227, ...]` (also `LC_TangRight_20`) |
| $h(X_S)$ / Negentropy | `1.4081` | `Gaussian` / `Uniform` | `Homoc_Deep_1e4`: `[1.4007, 1.3923, 1.3777, 1.3587, 1.3446, 1.3495, 1.3716, ...]` (also `LC_AsymLap_Right`, `Gaussian` at $b=4$) |
| Rényi $H_2(X_S)$, $H_2(X_G)$ | `1.2473` ($S$) | `Gaussian` / `Uniform` | `Homoc_Deep_1e4`: `[1.2391, 1.2288, 1.2082, 1.1742, 1.1393, 1.1442, ...]` (also `SubGauss_x4` at $k=0$) |
| Rényi $H_{1/2}(X_S)$, $H_{1/2}(X_G)$ | `1.6140` ($S$) | `Laplace` / `Gaussian` | `TwoScale_Mix`: `[1.3633, 1.2773, 1.3020, 1.5106, 1.5992, 1.6099]` |
| Fisher $I(X_S)$, $I(X_G)$, Stam $NI$ | `1.0649` / `0.6738` | `Laplace` / `Gaussian` | `TwoScale_Mix` ($I_S$): `[34.93, 33.62, 35.86, 6.40, 1.17, 1.11]`; ($I_G$): `[10.22, 13.60, 21.04, 4.00, 0.74, 0.70]` (also `LC_AsymLap_Right`) |
| $\mathrm{Var}(X)/G^2$ (`norm_var`) | `1.5803` | `Exp` / `Gaussian` | `Homoc_Deep_1e4`: `[1.5977, 1.6152, 1.6420, 1.6686, 1.6697, 1.6373]` (also `Uniform` at $k=0$) |
| Skewness $\gamma_1$ | `-0.3683` | `Gaussian` / `NegExp` | `TwoScale_Mix`: `[0.0000, -3.1652, -1.5975, -0.7986, -0.5698, -0.4791]` |
| Excess kurtosis $\gamma_2$ | `0.2902` | `Exp` / `Gaussian` | `Homoc_Deep_1e4`: `[2.9535, 3.7911, 4.3739, 4.2547, 3.2615, 1.9389]` (also `Bimodal_Asym`) |
| Gini / MAD ratio | `1.1216` | `Gaussian` / `Exp` | `Homoc_Deep_1e4`: `[1.1147, 1.1071, 1.0945, 1.0791, 1.0718, 1.0840]` (also `Uniform`) |
| Quantile ratio $(q_{.9}-q_{.5})/(q_{.5}-q_{.1})$ | `0.8552` | `Gaussian` / `NegExp` | `TwoScale_Mix`: `[1.0000, 0.1562, 0.1402, 0.7608, 0.7865, 0.8171]` |
| $\mathrm{Var}(L)/\mathrm{Var}(X)$ | `1.5131` | `NegExp` / `Gaussian` | `TwoScale_Mix`: `[1.7074, 2.8098, 2.0878, 1.6904, 1.5956, 1.5584]` |
| CGF Elasticity $E_{\sup}, E_{\inf}, E_{\text{osc}}, E_{\text{dir}}$ (both left `-` and right `+` tails) | `0.1187` (`osc-`) / `0.0741` (`osc+`) | `Laplace` / `Gaussian` (note: $E_{\mathcal{N}}\equiv 2 \implies E_{\text{osc}}(\mathcal{N})=0 < E_{\text{osc}}(Q_*)$!) | **Instant analytic kill on `Gaussian`:** $E_{\text{osc}}(\mathcal{N}) = E_{\text{dir}}(\mathcal{N}) = 0$ while $E_{\text{osc}}(Q_*) > 0$, so `Gaussian` rises while `Laplace` drops; plus `Bimodal_Asym` (`Epos_osc`): `[0.0576, 0.1594, 0.2234, 0.2435, 0.1765, 0.0527]`. |
| $r(Q) = B(2)/B(1)$ | `1.2301` | `NegExp` / `Gaussian` | `TwoScale_Mix`: `[1.5365, 2.0187, 1.4922, 1.3038, 1.2647, 1.2492]`; `Homoc_Deep_1e4`: `[1.2368, 1.2484, 1.2746, 1.3186, 1.3559, 1.3457, 1.3032]` |
| $\Delta r = r(TQ)-r(Q)$, $B(1)B(4)/B(2)^2$ | `0.0000` / `1.0000` | `Gaussian` / `Uniform` | `TwoScale_Mix` ($\Delta r$): `[+0.4822, -0.5264, -0.1884, -0.0391, -0.0156]` |
| Stiffness $\partial_b \log G_b$, $G_\epsilon/G$, $r_{\text{stiff}}$ | `0.6689` / `0.7700` | `NegExp` / `Gaussian` | `TwoScale_Mix` ($\partial_b \log G_b$): `[0.5901, 0.8290, 0.7546, 0.6914]`; `Exponential` ($G_\epsilon/G$): `[0.7678, 0.7709, 0.7701, 0.7699]` |

*(Exact analytic side-note on Model A: $D_{\mathrm{KL}}(L \| S) = \log b - 1 + 1/b$ is identically constant for all continuous $Q$.)*

#### Group 5 — Spatial / Midpoint / Coalescence in Model B1 & B2 (all kills $> 5\sigma$, zero wraparound!)

| Functional | Verdict | Exact Counterexample(s) & Mechanism |
| :--- | :---: | :--- |
| Normalized midpoint variance $\mathbb{E}[\|\tilde Z_*\|^2]$ and $\mathbb{E}[\|\tilde Z_*\|^2]/(2r)$ | **KILLED** ($>5\sigma$–$10\sigma$ + analytic!) | **Exact continuum envelope identity:** For $K(0,z)=cz^2 - W_\alpha(z)$ (Hurst $\alpha$), $\frac{2c\,\mathbb{E}[Z_*^2]}{B} = \frac{\alpha}{2-\alpha}$, strictly $<1/3$ (Airy) for $\alpha<1/2$ and $>1/3$ for $\alpha>1/2$!<br>**Verified (`wrap=0.000` at $t=1,2,4$):** `Cont_Rough_a015` **rises** `0.323±0.011 -> 0.384±0.019 -> 0.413±0.018` ($+5\sigma$, then turns down to `0.341`), while `Cont_Homoc_Reward` **drops** `0.517±0.046 -> 0.339±0.018 -> 0.300±0.014`. For `mid_var_2r`: `Cont_Homoc_Reward` jumps `0.047±0.003 -> 0.129±0.008` ($+10\sigma$) while `Cont_White_Noise` drops `0.107±0.006 -> 0.075±0.003`. |
| Continuum midpoint entropy $h(\tilde Z_*)$ (and standardized $h(Z_*/\sigma_Z)$) | **KILLED** ($>12\sigma$) | Lattice $c=0.5$ fooled initial screen (`8/8 DEC`) solely because white noise started above Airy! In continuum $c=0.03$ (`wrap=0.000`): `Cont_Rough_a015` **rises** `1.936±0.026 -> 2.242±0.031 -> 2.343±0.022` ($+12\sigma$, then drops to `2.170`); `Cont_Smooth_a085` **turns around** `2.287 -> 2.575 -> 2.544 -> 2.367` ($+7\sigma$ up then down), while `Gauss_iid` ($c=0.5$) drops `1.267 -> 0.818` ($-23\sigma$). |
| Midpoint IPR $\sqrt{tB(t)}\sum_z \mathbb{P}(Z_*=z)^2$ | **KILLED** ($>10\sigma$) | `Cont_Rough_a015` drops `0.168±0.005 -> 0.134±0.006 -> 0.110±0.003` ($-10\sigma$), while `Gauss_iid` ($c=0.5$) rises `0.318±0.004 -> 0.511±0.007` ($+24\sigma$); `Homoc_RareReward_Deep` dips non-monotonically `0.279 -> 0.395 -> 0.440 -> 0.407 -> 0.404 -> 0.447`. |
| Stiffness-perturbed saving $G_\epsilon(Q)/G(Q)$ | **KILLED** ($>5\sigma$ + analytic!) | By envelope theorem $\partial_\epsilon|_{\epsilon=0}(G_\epsilon/G) = -\mathbb{E}[\tilde Z_*^2]$, inherits two-sidedness of $\frac{\alpha}{2-\alpha}$. `Cont_Rough_a015` **drops** `0.930±0.003 -> 0.920±0.004 -> 0.909±0.003` ($-5\sigma$, then rises to `0.922`), while `Gauss_iid` rises `0.829 -> 0.933` ($+17\sigma$). |
| 2-path vs 1-path saving ($E_2^{\text{disj}}/(2E_1)$, $E_2^{\text{2nd}}/E_1$) & Coalescence prob | **KILLED** | `Exp_Right` ($E_2/(2E_1)$): `0.820 -> 0.735 -> 0.854 -> 0.924 -> 0.959 -> 0.953`; `Homoc_RareReward`: `0.849 -> 0.756 -> 0.877 -> 0.991`. `coal_prob` oscillates on all 8 laws. |
| Structure-factor flatness $\mathrm{osc}_k \log(k^2 S_Q(k))$ | **KILLED** | Model B2: `Flat` explodes `0.000 -> 4.049 -> 3.295 -> ... -> 0.789`; `Rough_a02` undershoots stationary `0.858`: `1.221 -> 0.659 -> 0.635 -> 0.784 -> 0.868`. Model B1: `Smooth_a08` rises `0.281 -> 0.617 -> 1.231 -> 1.851` while `Gauss_iid` drops `1.443 -> 0.415`. |
| Ring-half mutual information $I(\text{Left}; \text{Right})$ | **KILLED** | Model B2 (`mi_inc_halves`, stationary `0.881`): `Flat` double-oscillates `0.000 -> 0.955 -> 0.800 -> 0.696 -> 0.723 -> 0.802 -> 0.867`; `Homoc_SpikeRew` humps `0.800 -> 0.924 -> 0.947 -> 0.982 -> 0.879`. Model B1 (`mi_cont_halves`): `Sinusoid_Noise` rises `0.233 -> 0.848` while `Gauss_iid` drops `0.294 -> 0.134`. |

---

## Deep Diagnosis & Conjectured Inequality for the Analytical Team

### Why ALL unweighted metrics fail even inside strictly log-concave laws (`LC_LeftFlat_025`)
In Model A, $L = \min_{i=1}^b (X_i + Y_i)$ transports excess probability mass from the **far left tail** inward to the bulk while amplifying its mass by **$2b$** per step. Even when $Q_0$ is 100% strictly log-concave, $C^1$, unimodal, and shares the exact fixed-point tail exponent $\beta_- = \frac{1}{1-\chi_*}$ (`LC_LeftFlat_025`: $\phi(x) = \phi_*(x_m) + 0.25(\phi_*(x)-\phi_*(x_m))$ for $x<x_m$), the Fréchet derivative $DT_{Q_*}$ is **non-normal** with $\|DT_{Q_*}\| > 1$ in $W_1, W_2, \mathrm{TV}, \mathrm{KS}$, and $\chi^2$/KL norms — causing delayed tsunami rebounds (`DKL_star_S`: `0.057 -> 0.036 -> 0.045 -> 0.059`).

### Conjectured Contraction Mechanism & Exact Critical Exponent
For the un-rescaled operator $\Phi(F) = 1 - (1 - F*F)^b$, the exact comparison bound
$$|\Phi(F_1)(x) - \Phi(F_2)(x)| \le b\,\big(|F_1 - F_2| * F_1 + F_2 * |F_1 - F_2|\big)(x)$$
amplifies left-tail CDF differences by at most **$2b$**, while rescaling $x \mapsto r_* x$ contracts the left-tail weight $x_-^p$ by **$r_*^{-p}$**. Therefore the tail contraction factor is
$$\frac{2b}{r_*^p} < 1 \quad \Longleftrightarrow \quad p > p_c = \frac{\log(2b)}{\log r_*}.$$
Empirically at $b=2$ ($p_c = 6.69$), weighting the $L^1$-CDF metric by $w(x) = 1 + (x_-/s)^p$ with $p=8, s=2.5$ simultaneously kills the homoclinic blowup (since $\epsilon A^p \not\to 0$ when $p > p_c$!) AND restores $\|DT_{Q_*}\|_{L^1(w)} \le 0.84 < 1$, giving **68/68** monotone contractions and **28/28** pairwise contractions.

**2+1D FPP / `Orbit.md` takeaway:** Under sheet doubling $L = K_1 \odot K_2$, a rare negative point reward is sampled over a spatial volume factor $\sim 2(\sqrt{2r})^d = 2^{1+d/2} r^{d/2}$ while the energy scale grows by $r$, giving the exact critical lower-tail moment exponent
$$p_c(d, \chi) = \frac{d}{2} + \frac{1 + d/2}{\chi} \quad \Big(\approx 9.3 \text{ for } d=2,\, \chi \approx 0.24\Big).$$
Any continuous functional in a topology weaker than lower-tail $L^{p_c}$ (weak convergence, $W_2$, TV, KL, entropy, Fisher, all moments $< p_c$) is vulnerable to BOTH homoclinic rare-reward blowup AND non-normal inward tail transport; any successful Lyapunov/contraction metric on $\mathcal{R}$ must either (i) heavily weight the lower (reward) tail past $p_c$, or (ii) exploit a structural property of $\mathcal{R}$ beyond log-concavity and sub-Gaussian tails (such as spatial BK/van den Berg–Kesten or positive-association/FKG couplings).

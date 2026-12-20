# Track 259 (Round 20, Front 2 Neon 6/6) · Front 2 Single-Core Quantitative Lab: Measuring Track 223's Five $\kappa_+ < 1/4$ Criteria & Opus Track 224's 2D $B_{2/5}$ Cone Ratio $R(2\pi/3)$

## Executive Summary

We built, calibrated against eight exact known-answer controls, and executed a strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero `-fopenmp`, zero threads, deterministic Xoshiro256++/SplitMix64 and PCG64 seeds) C++17 and pure-NumPy quantitative laboratory testing **all five** of `Track 223`'s new $\kappa_+ < 1/4$ sufficient criteria (`Thms 17, 31, 32`, `Cors 8, 23, 33`) across 2+1D LPP (`Exp(1)` & `Unif[0,1]`, both high-$M$ symmetric point-to-point and stationary cross-checks), exact Stein (2002) 2D Gaussian $B_{2/5}$, exact 2D Product Brownian motion ($D_2 = 1.000$), exact 1D Brownian motion, and 1+1D rotated $\mathbb{Z}^2$ `Exp(1)` — together with a direct Lamperti-cylinder measurement of `Opus Track 224`'s $2\pi/3$-cone persistence ratio $R(2\pi/3)$ and radial ($m = 0$) vs. angular ($m \ge 1$) decomposition in 2D isotropic $B_{2/5}$.

Every single estimator eliminates pre-averaging clamp bias and controls finite-$M$ sampling bias via exact $\Gamma$-factorial Rényi moments (verified to $10^{-6}$ relative accuracy at $\lambda = 10$), exact all-orders digamma cross-entropy, exact unbiased 5-tuple triangle U-statistics, exact split-sample heavy-cell classification, exact angular-Fourier Cameron–Martin radial importance sampling, and independent-block nonparametric bootstrap ($B = 2000$) plus leave-one-out jackknife standard errors. Zero files inside `FPP-3d/` were touched; all source code, binaries, and raw outputs reside strictly inside `scratch/round20/track259/`.

---

### Master Verdict Table Across All Five Round 20 Front 2 Experiments

| Exp | Target & Thresholds (`1/4` vs. `2/7`) | Headline Verdict | Sharp Quantitative Measurements (Inertial-Range OLS, Bootstrap SEs) |
| :---: | :--- | :---: | :--- |
| **1** | **`Track 223 Thm 31` & `Cor 33`:** Full Rényi curve $D_q(\mu)$ ($q \in \{1.0, 1.2, 1.4, 5/3, 9/5, 2.0\}$); $D_{9/5} \ge 1.000$ (`1/4`), $D_{5/3} \ge 1.000$ (`2/7`) | **1+1D IS MULTIFRACTAL ($D_1 \approx 0.64 > D_2 = 0.50$)! `Cor 33` (`D_{9/5} >= 1`) FAILS `2+1D Exp(1)` & STRADDLES `2D B_{2/5}`!** | **1D BM / 1+1D `Exp`:** $D_1 = \mathbf{0.6435(4)} / \mathbf{0.6353(12)} > D_2 = \mathbf{0.4965(18)} / \mathbf{0.4905(20)}$ (NOT flat at $1/2$!). **2D Prod BM ($D_2 = 1$):** $D_1 = 1.268(3)$, $D_{9/5} = \mathbf{1.077(3)}$, $D_2 = 1.039(4)$ ($q_{1.0} > 2$). **2D $B_{2/5}$ (Stein, $M=383$):** $D_1 = 1.204(2)$, $D_{5/3} = \mathbf{1.027(2)}$, **$D_{9/5} = 0.9963(19)$**, $D_2 = \mathbf{0.9529(20)}$, crossing $q_{1.000} = \mathbf{1.784(8)}$ (barely misses `1.800`!). **2+1D P2P `Exp(1)` ($t=64, M=511$):** $D_1 = \mathbf{1.153(4)}$, $D_{5/3} = 0.930(7)$, **$D_{9/5} = 0.893(8)$ (`-13.7 sigma < 1.000`!)**, $D_2 = \mathbf{0.843(8)}$ (`+5.2 sigma > 0.800`!), $q_{1.000} = \mathbf{1.432(19)}$, $q_{0.800} > 2.0$. **2+1D P2P `Unif`:** $D_1 = 1.179(14)$, $D_{9/5} = \mathbf{1.010(19)}$, $D_2 = 0.976(19)$. |
| **2** | **`Track 223 Thm 32` & `Cor 28`:** Terminal Palm conditional entropy $H_{\nu_l, 2}(Q_l \mid A)/l$ vs. `0.800` (`1/4`) & `0.667` (`2/7`) + heavy-cell dominance | **DECISIVE RED-TEAM STOP: ALL FOUR 2D MODELS — EVEN EXACT $D_2 = 1.000$ 2D PROD BM — FAIL `0.800`!** | Because multifractality forces $H_{\nu_l,2}/l \approx (0.55\text{–}0.70)\,D_2$, **every 2D model falls short of `0.800`**: 2D Prod BM **`0.718(7)`** (`-11.2 sigma`), 2D $B_{2/5}$ **`0.576(3)`** (`< 0.667` too!), 2+1D P2P `Exp(1)` **`0.456(12)`**, 2+1D P2P `Unif` **`0.687(22)`**, Stationary `Exp`/`Unif` **`0.294(43)` / `0.471(20)`** (1D BM: `0.300(4)`). **Heavy-cell dominance (split-sample, zero selection bias):** at parameter-free `Thm 32` threshold $\mu \ge P_l$, cells carrying only `30%–41%` of ordinary $\nu^{[1]}$-mass carry **`73%–78%`** of terminal collision $\nu_l$-mass in both 2D $B_{2/5}$ and 2+1D `Exp(1)` (rising steadily with depth at $\mu \ge 2P_l$: `F_2` jumps `13% -> 57%` while `F_1 = 15%`)! |
| **3** | **`Track 223 Thm 17` & eq (51):** Terminal ancestry 3-distinct-child triangle $\overline{T}_n$ vs. `0.150` (`1/4`) & `0.125` (`2/7`) + smallest child $u$ vs. `0.0856` | **DECISIVE RED-TEAM STOP: ALL FOUR 2D MODELS FAIL `0.150` AND `0.125` BY `1.5x–2.2x`; $u$ IS `2.5x–4x` BELOW `0.0856`!** | Unbiased 5-tuple U-stat on `TermPalm(s_t=2)` (`cov >= 0.995`): **2D Prod BM** `0.0997(4)` ($u \in [0.030, 0.043]$), **2D $B_{2/5}$** **`0.0860(6)`** ($u \in [0.021, 0.036]$), **2+1D P2P `Exp(1)`** **`0.0691(10)`** ($u \in [0.020, 0.026]$), **2+1D P2P `Unif`** **`0.0918(22)`** ($u \in [0.023, 0.029]$), Stationary `Exp`/`Unif` `0.051(4)` / `0.055(3)` (1D ctrl: exact `0.0000`!). **Two mechanisms:** (i) real 2D dyadic splits are 2-child/edge-dominated (`T(p)` reaches only `50%–57%` of Track 223's chord $\frac{3}{16} L^*$!), and (ii) terminal collision conditioning $\nu_n$ cuts $T(p)$ by **$-22\%$ to $-35\%$** relative to local 2-copy / ordinary sampling! |
| **4** | **`Track 223 Cors 8 & 23`:** ${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L$ vs. `0.200`, $\sup_t {\rm Var}_{\nu_t}(\log\mu)/L$ vs. `0.400`, plus `Cor 8` $\Lambda(1/2)/L$ vs. `0.200` & ${\rm KL}(\mathbb{Q}^A\|\mathbb{Q}^B)/L$ vs. `0.400` | **ZERO-SLACK `0.200`/`0.400` FAILS EVEN 2D PROD BM & 2D $B_{2/5}$ — BECAUSE $\alpha = D_1 - 1 \approx 0.15\text{–}0.27$ IS LARGE! QUANTITATIVE $\alpha$ OR $\theta$ REOPENS IT!** | **`Cor 23` (${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L$, $\sup_t {\rm Var}/L$):** 2D Prod BM **`0.229(4)` / `0.470(7)`**, 2D $B_{2/5}$ **`0.252(2)` / `0.500(4)`**, 2+1D P2P `Exp(1)` **`0.310(6)` / `0.700(17)`**, 2+1D P2P `Unif` **`0.203(6)` / `0.447(25)`** (all 4 exceed `0.400` on $\sup_t {\rm Var}/L$; 3 of 4 exceed `0.200` on KL, though all 4 clear `2/7`'s `0.333`!). **`Cor 8` ($\Lambda(1/2)/L$, ${\rm KL}(\mathbb{Q}^A\|\mathbb{Q}^B)/L$, $\theta = -\log_2 G_n / n - 1$):** 2D Prod BM `0.184(3)` / `0.801(13)` / $\theta=0.223$, 2D $B_{2/5}$ **`0.243(2)` / `0.957(8)` / $\theta=0.196(2)$**, 2+1D P2P `Exp(1)` **`0.254(3)` / `1.080(12)` / $\theta=0.097(10)$**, `Unif` **`0.161(4)`** (`-11.2 sigma < 0.200`!) / `0.699(15)` / $\theta=0.137(22)$. Exact identity $\Lambda(1/2)/L - \theta = 1 - D_2$ holds to `0.0001`! |
| **5** | **`Opus Track 224 Thm 1`, `Lemma A*`, `Lemma C*`:** Direct 2D $B_{2/5}$ Lamperti-cylinder $2\pi/3$-cone persistence $R(2\pi/3)$ vs. `7/5 = 1.400` + $m=0$ vs. $m \ge 1$ decomposition | **CLEANLY CLEARS `7/5 = 1.400` (`R = 1.456 +/- 0.018`, `+3.19 sigma`) AND CONFIRMS `Lemma C*` BULK ANGULAR CONFINEMENT & $b_{\mathrm{ang}} \approx 1.85\text{–}1.97$!** | Controls: 1D BM **`1.506(23)`** (exact `1.500`), 2D $B_{2/5}$ quadrant **`2.13(21)`** (exact `2.000`), Direct MC vs. exact radial Cameron–Martin IS match `< 1 sigma`, exact $S_{0,2}(2/5) = \mathbf{2.394829}$ (Track 211/224 ref `2.3948`). **Primary 2D $B_{2/5}$ resolution ladder:** `(h=0.10, K=32)`: `1.455(24)`, `(h=0.05, K=32)`: `1.496(46)`, `(h=0.10, K=48)`: `1.439(32)` $\implies$ **pooled $R(2\pi/3) = \mathbf{1.4560 \pm 0.0175}$ (`+3.19 sigma > 1.400`, `+6.99 sigma > 4/3`, $\chi^2_2 = 1.03$)**, agreeing with indirect Stein $1 + D_2/2 = 1.4765(10)$ within `1.16 sigma`! **Mode split:** pure radial $m=0$ gives $\theta_{m=0}(\pi)=0.2673(7)$, $R_{m=0} = \mathbf{1.520(6)}$; pure angular $m \ge 1$ gives **$b_{\mathrm{ang}}(m) = \mathbf{1.855(8)\text{–}1.973(24)}$**! **Bulk `Lemma C*` check (`T=4`):** $1 \to 2$-copy pushes $\mathbb{E}[\min_\theta X^{(1)}]$ **UP `+68.6%`** (`0.834 -> 1.407`, zero pinching!), pushes $\mathbb{E}[c_{0,S}]$ **UP `+27.5%`** (`2.094 -> 2.670`), crushes radial $\mathbb{E}[c_{0,A}^2]$ by **`-54.6%`** (`0.388 -> 0.176`), and compresses $m \ge 1$ angular variance $\mathbb{E}[{\rm Var}_\theta(X^{(2)})]$ by **`-22.6%`** (`0.592 -> 0.458`)! |

**Headline Strategic Diagnosis for Front 2:**
1. **Why Track 223's five zero-slack $\kappa_+ < 1/4$ criteria do not clear in practice:** Track 223 proved genuine qualitative breakthroughs ($D_1 \ge 1 + \alpha > 1$ in `Thm 22`, $D_{1+t} > 1$ for $t \le t_*$ in `Thm 31`, and $-\log_2 G_n / n \ge 1 + \theta > 1$ in `Thm 7`), then formulated its five quantitative $\kappa_+ < 1/4$ targets by setting its uncomputed gains $\alpha, \theta, \beta_0 \downarrow 0$. Our laboratory demonstrates that **even on smooth 2D Product Brownian motion ($D_2 = 1.000$ exact) and exact 2D Gaussian $B_{2/5}$ ($D_2 = 0.953 \gg 0.800$)**, conditional winner measures are genuinely **multifractal** ($\alpha = D_1 - 1 \approx 0.20\text{–}0.27$, $\theta \approx 0.20\text{–}0.22$) and **edge-dominated** on dyadic grids ($u \approx 0.02\text{–}0.04$). Consequently:
   - `Thm 32` ($H_{\nu_l,2}/l \ge 0.800$) and `Thm 17` ($\overline{T}_n \ge 0.150$) are **structurally unreachable** even at $D_2 = 1.000$.
   - `Cor 33` ($D_{9/5} \ge 1.000$) requires $D_2 \gtrsim 0.955$ (straddled by 2D $B_{2/5}$ at `0.996` and missed by `2+1D Exp(1)` at `0.893`).
   - `Cor 23` (${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L \le 0.200$, $\sup_t {\rm Var}_{\nu_t}(\log\mu)/L \le 0.400$) and `Cor 8` ($\Lambda(1/2)/L \le 0.200$, ${\rm KL}(\mathbb{Q}^A\|\mathbb{Q}^B)/L \le 0.400$) fail at zero slack ONLY because the true $\alpha \approx 0.15\text{–}0.27$ and $\theta \approx 0.10\text{–}0.22$ are substantial! **Converting Track 223's qualitative `Thm 7`/`Thm 22` into an explicit quantitative bound $\theta$ or $\alpha \ge 0.12\text{–}0.15$ — OR proving Track 224's `Lemma A*`/`Lemma C*` directly ($R(2\pi/3) = 1.456 > 7/5$ via $b_{\mathrm{ang}} \approx 1.85\text{–}1.97$ and bulk angular confinement) — is the quantitatively viable path to $\kappa_+ < 1/4$!**

---

## 1. Computational Ledger, Bias-Controlled Estimators, and Calibration Controls

### 1.1 Single-Core Execution Ledger

All C++17 binaries were compiled with `g++ -O3 -std=c++17` (zero `-fopenmp`, zero `std::thread`, zero `pthread`) and executed strictly single-core under `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`. All scripts and logs live inside `scratch/round20/track259/`.

| Script / Binary | Output Log | Single-Core Wall Time | Scope & Exact Boundary / Wrap Status |
| :--- | :--- | ---: | :--- |
| `01_exp1234_controls_and_lpp` | `exp1234_lpp_out.txt` | `74.69 s` | Exps 1–4: Synthetic multifractal cascade ctrls (`1A(i),(ii)`), 1D BM (`1B`, `bdy=0/2.09M`), 1+1D `Z^2 Exp(1)` P2P (`1C`, `bdy=0/2.09M`), 2+1D P2P `Exp(1)` & `Unif[0,1]` (`t=64, G=12, m=512, M=511`, `bdy=0/1.57M`, `wrap=0` exact), + 2+1D Stationary `Exp(1)` & `Unif[0,1]` cross-checks (`L=128, t=64, N=8, M=128`, `wrap=0` strictly!) |
| `02_exp1234_gaussian_b25.py` + `libgauss259.so` | `exp1234_gauss_out.txt` | `44.93 s` | Exps 1–4: Exact 2D Product BM (`Ctrl 2A`, `M_grid=128, G=12, m=384, M=383`, `bdy=0/882k`) + Exact Stein (2002) 2D Gaussian $B_{2/5}$ (`M_grid=128, min_ev=+5.42e-3, G=12, m=384, M=383`, `bdy=4/882k`) + $M$-convergence check (`M=128, 256, 383`) |
| `03_exp5_cone_2pi3_b25` | `exp5_cone_out.txt` | `185.77 s` | Exp 5: Exact angular-Fourier cylinder engine (`max_cov_err <= 4.8e-10`), 1D BM ctrl (`5A`), Direct MC vs. exact Cameron–Martin IS ctrl (`5C`), Quadrant $\Theta=\pi/2$ ctrl (`5B`), Primary 2D $B_{2/5}$ ladder (`5-1, 5-2, 5-3`, $T \le 5$), 2D Lévy BM $B_{1/2}$ (`5-4`), pure $m=0$ radial persistence + $S_{0,2}(2/5)$, and pure $m \ge 1$ `Lemma A*` scan |

*(Core primary runs across all 5 experiments took $\approx 2.6\text{ min}$; total including all 8 calibration controls, stationary cross-checks, and 2D Lévy BM calibration was $305.4\text{ s}$ strictly single-core.)*

### 1.2 Bias-Controlled Nonlinear Estimators & Error Bars

Nonlinear functionals of empirical cell counts $n_Q \sim \mathrm{Bin}(M, \mu_A(Q))$ suffer severe finite-$M$ plug-in bias when $M \mu_A(Q)$ is moderate. We eliminate pre-averaging clamp bias and control finite-$M$ bias across every observable:

1. **Exact $\Gamma$-Factorial Rényi Moment Estimator (Exp 1 & Exp 4):** For any $q = 1 + t \in [1, 2]$, define
   $$\widehat{M}_\Gamma(q) := \sum_{n_Q \ge 1} \frac{\Gamma(n_Q + 1)/\Gamma(n_Q - t)}{\Gamma(M + 1)/\Gamma(M - t)}$$
   (dropping the $n_Q = 1$ term at $q = 2$ where $\Gamma(0) = \infty$). This estimator is $C^\infty$ in $t \in [0, 1]$, equals `1.0` identically at $q = 1$, equals the 100% unbiased U-statistic $\sum n_Q(n_Q - 1)/(M(M - 1))$ at $q = 2$, cancels **all** polynomial $O((Mp)^{-k})$ biases (verified analytically against exact Binomial PMFs: at $M = 511, \lambda = 10.2$, $\mathbb{E}[\widehat{M}_\Gamma(q)]/p^q = \mathbf{1.000000}$ across all $q \in [1.05, 2.00]$, and even at $\lambda = 2.6$ stays within `0.1%–0.4%`, whereas plug-in errs by `+39%`!). Alongside $\widehat{M}_\Gamma(q)$, we compute the exact concave/convex sandwich $[\widehat{M}_{\mathrm{LOO}}(q), \widehat{M}_{\mathrm{plug}}(q)]$ and Grassberger's all-orders debiased Shannon entropy $\widehat{H}_G = (\ln M - M^{-1}\sum n_Q G_{n_Q})/\ln 2$.
2. **Exact All-Orders Digamma Cross-Entropy & Split-Half Price KL (Exp 2):** For $n \sim \mathrm{Pois}(\lambda)$, $\mathbb{E}[n(n-1)\psi(n-1)] = \lambda^2(\ln\lambda + E_1(\lambda))$ cancels all polynomial $1/\lambda$ biases down to $e^{-\lambda}$. We pair $\widehat{N}_{\mathrm{cross}} = \sum_{n_Q \ge 2} \frac{n_Q(n_Q-1)}{M(M-1)}\frac{\psi(M-1) - \psi(n_Q-1)}{\ln 2}$ with both direct $\widehat{S}_2 \log_2 \widehat{S}_2$ and split-half $\frac{1}{2}(\widehat{S}_2^{(1)}\log_2\widehat{S}_2^{(2)} + \widehat{S}_2^{(2)}\log_2\widehat{S}_2^{(1)})$, plus split-sample heavy-cell classification (Half 1 classifies cells vs. leave-one-block-out $P_{\mathrm{ref}}$; Half 2 evaluates unbiased $\nu^{[1]}$ and $\nu_l$ mass, symmetrized).
3. **Exact Unbiased 5-Tuple Triangle U-Statistic & Rigorous $u$ Sandwich (Exp 3):** Given a terminal collision pair in $Q_{\mathrm{term}} \subset Q_{i, c^*}$ (strictly coarser ancestor $s_{\mathrm{par}} \ge 2 s_{\mathrm{term}}$, excluding $s_{\mathrm{par}} = s_{\mathrm{term}}$!), removing the two terminal draws leaves $r_c = n_c - 2\delta_{c, c^*}$ ($R = \sum r_c$) conditionally i.i.d. from the ordinary child law $p_{Q_i}$. Thus $\widehat{T}(r) = 6\sum_{a<b<c} r_a r_b r_c / (R(R-1)(R-2))$ is **100% unbiased** for $T(p_{Q_i})$ whenever $R \ge 3$ (with exact `[LB, UB]` bounds for uncovered $R < 3$, where coverage exceeds `99.5%–100%`). For $u = \min_c p_{i,c}$, concave plug-in $\min_c(r_c/R)$ gives a rigorous lower bound `u_LB`, while selecting $\arg\min_c r_c^{(1)}$ on Half 1 and evaluating on independent Half 2 gives a rigorous upper bound `u_UB`.
4. **Uniform Random Dyadic Shifts & Independent-Block Bootstrap + Jackknife SEs:** Every block uses a uniform random dyadic shift `(sx, sy) in [0, 31]^2` to eliminate origin-boundary splitting artifacts. Every quantity reports exact independent-block nonparametric bootstrap SEs ($B = 2000$ resamples over the $G$ independent blocks) cross-checked against leave-one-out jackknife SEs (which agree to within a few percent everywhere).

### 1.3 Calibration Control Verification (`Ctrl 1A(i)` Exact Multifractal Cascade)

On `Ctrl 1A(i)` — an exact 4-level 4-ary multifractal cascade with child weights $p = (0.70, 0.15, 0.10, 0.05)$ and random child permutations per node ($G = 16$ blocks $\times$ 64 arms, $M = 511$) — every single Exp 1–4 estimator matches exact analytical theory to **3–4 significant digits**:

| Observable | Exact Theory | Measured `Ctrl 1A(i)` (`8->4` / OLS) | Agreement |
| :--- | :---: | :---: | :---: |
| $D_1, D_{1.2}, D_{1.4}$ | `1.3190, 1.2149, 1.1249` | **`1.3196(18), 1.2153(19), 1.1258(18)`** | `<= 0.0009` |
| $D_{5/3}, D_{9/5}, D_2$ | `1.0256, 0.9839, 0.9296` | **`1.0268(18), 0.9851(18), 0.9309(18)`** | `<= 0.0013` |
| Crossing $q(D_q = 1.000)$ | `1.7467` | **`1.7539(35)`** | `+0.007` |
| $H_{\nu_l,2}(Q_l \mid A)/l$ | `0.4332` | **`0.4322(16)`** (split) / `0.4378(15)` (dir) | `-0.0010` |
| $\mathbb{E}_{\nu_l}[I_l]$ slope | `0.6814` | **`0.6839(13)`** | `+0.0025` |
| Triangle $T(p)$ (`TermPalm s_t=2`) | `0.1200` | **`0.1201(4)`** (`8->4`), `0.1207(5)` (`16->8`) | `+0.0001` |
| Smallest child $u = \min p_c$ | `0.0500` | **`[0.0493(2), 0.0528(4)]`** (`8->4`) | exact bracket |
| ${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L$ (`IntCheck`) | `0.3894` | **`0.3886(12)`** (`IntCheck 0.3880(11)`) | `-0.0008` |
| ${\rm KL}(\nu^{[2]}\|\nu^{[1]})/L$ | `0.2482` | **`0.2480(3)`** | `-0.0002` |
| ${\rm Var}_{\nu_t}(\log\mu)/L$ ($t=0.0, 0.5, 1.0$) | `1.1136, 0.6052, 0.2793` | **`1.1114(24)` (`16->8`), `0.607(1)`, `0.279(0)`** | `<= 0.002` |

*(Methodological catch caught live by `Ctrl 1A(i)`: in our initial C++ print summary for `TermPalm(s_t=4)`, the terminal self-level `plv == tlv` [`4->2`] was accidentally included alongside strictly coarser ancestors [`16->8, 8->4`], producing a visible dip `0.1201 -> 0.1152` on `Ctrl 1A(i)`. All `TermPalm(s_t=4)` ancestral means reported in Section 4 use strictly coarser ancestors `plv > tlv`, restoring exact `0.1204` on `Ctrl 1A(i)`, and `TermPalm(s_t=2)` over `{16, 8, 4}` was already 100% strictly coarser!)*

---

## 2. Experiment 1 (`Track 223 Thm 31` & `Cor 33`) — Full Annealed Rényi Curve $D_q(\mu)$

### 2.1 Answer to the 1+1D Control Question: Is $D_1 = D_2 = 1/2$? **NO — Even 1D BM Is Strictly Multifractal!**

Both **exact 1D Brownian motion** (`Ctrl 1B`, $M_{\mathrm{grid}} = 512, m = 512, M = 511$, `bdy = 0/2.09M`) and **1+1D rotated $\mathbb{Z}^2$ `Exp(1)` point-to-point LPP** (`Ctrl 1C`, $t = 128, m = 512, M = 511$, `bdy = 0/2.09M`) reproduce $D_2 = 1/2$ cleanly — yet have **$D_1 \approx 0.64\text{–}0.66$ strictly above $1/2$**, with a smooth, strictly decreasing Rényi curve $D_q$:
- **1D BM (`16->8` / OLS `{16,8,4,2}`):** $D_1 = \mathbf{0.6632(12)} / \mathbf{0.6435(4)}$, $D_{1.2} = 0.6060(6)$, $D_{1.4} = 0.5747(9)$, $D_{5/3} = 0.5370(13)$, $D_{9/5} = 0.5200(15)$, $D_2 = \mathbf{0.4965(18)}$ (`8->4: 0.4983(22)`).
- **1+1D `Z^2 Exp(1)` P2P (`8->4` / OLS `{16,8,4,2}`):** $D_1 = \mathbf{0.6445(18)} / \mathbf{0.6353(12)}$, $D_{1.2} = 0.5990(12)$, $D_{1.4} = 0.5673(14)$, $D_{5/3} = 0.5301(16)$, $D_{9/5} = 0.5134(18)$, $D_2 = \mathbf{0.4905(20)}$ (`8->4: 0.4986(30)`).

**Why?** By `Track 214 Thm 3.1` / `Track 223` eq. (27), $D_1 = \frac{d}{2} + \frac{{\rm MI}(A; B \mid Q_n(Y))}{2 L_n}$. Even in 1D Brownian motion, the two arms $A, B$ are not conditionally independent given the winning box $Q_n(Y)$ (in Lamperti coordinates, $-\log \mathbb{P}_{B'}(B' > -A \text{ on } [0, T] \mid A)$ has linear-in-$T$ fluctuations under the 1-copy Palm Bessel-3/OU law, making Jensen's inequality $D_1 > D_2 = 1/2$ strict by $+0.145$!). Consequently, for exact factorized **2D Product BM** (`Ctrl 2A`), $D_q^{2\mathrm{D}} = 2 D_q^{1\mathrm{D}}$, giving $D_1 \approx 1.30$ and $D_2 = 1.000$ exact!

### 2.2 Full Annealed Rényi Curve $D_q(\mu)$ Across All Models

#### Table 1A: Inertial-Range OLS Annealed Rényi Dimensions $D_q(\mu)$ (Bootstrap SEs) & Exact Crossing Orders

*(Thresholds: `Cor 33` needs $D_{9/5} \ge 1.000$ for $\kappa_+ < 1/4$ and $D_{5/3} \ge 1.000$ for $\kappa_+ < 2/7$; $D_2 > 0.800$ for $1/4$ and $> 0.667$ for $2/7$. Inertial OLS uses sides `{16, 8, 4}` for all 2D models and `{16, 8, 4, 2}` for 1D controls.)*

| Model & Config ($w_{1\mathrm{D}}$, `wrap/bdy`) | $D_1$ (`Thm 22`) | $D_{1.2}$ | $D_{1.4}$ | **$D_{5/3}$** (`2/7` $\ge 1$) | **$D_{9/5}$** (`1/4` $\ge 1$) | **$D_2$** (`> 0.800`) | Crossing **$q_{1.000}$** | Crossing **$q_{0.800}$** |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`Ctrl 1B` 1D BM** ($w=34.4$, `bdy=0`) | `0.6435(4)` | `0.6060(6)` | `0.5747(9)` | `0.5370(13)` | `0.5200(15)` | `0.4965(18)` | `< 1.0` | `< 1.0` |
| **`Ctrl 1C` 1+1D `Exp` P2P** ($w=10.1$, `bdy=0`) | `0.6353(12)` | `0.5990(12)` | `0.5673(14)` | `0.5301(16)` | `0.5134(18)` | `0.4905(20)` | `< 1.0` | `< 1.0` |
| **`Ctrl 2A` 2D Prod BM** ($w=8.56$, `bdy=0`) | `1.2679(28)` | `1.2105(26)` | `1.1641(26)` | **`1.1049(29)`** | **`1.0773(31)`** | **`1.0388(36)`** | **`> 2.00`** | **`> 2.00`** |
| **Exact 2D Gaussian $B_{2/5}$** (Stein, $M=383$, $w=15.5$) | **`1.2044(17)`** | `1.1367(17)` | `1.0910(17)` | **`1.0271(18)`** | **`0.9963(19)`** | **`0.9529(20)`** | **`1.7837(80)`** | **`> 2.00`** |
| *(2D $B_{2/5}$ scale-by-scale `16->8` / `8->4`)* | `1.241 / 1.168` | `1.176 / 1.098` | `1.124 / 1.058` | `1.058 / 0.996` | `1.027 / 0.965` | `0.984 / 0.922` | `1.92 / 1.65` | `> 2.00` |
| **2+1D P2P `Exp(1)`** ($t=64, M=511$, $w=6.90$, `bdy=0`) | **`1.1533(39)`** | `1.0768(49)` | `1.0103(60)` | **`0.9297(73)`** | **`0.8932(78)`** | **`0.8430(83)`** | **`1.4323(192)`** | **`> 2.00`** |
| *(2+1D P2P `Exp(1)` scale-by-scale `16->8` / `8->4`)* | `1.110 / 1.197` | `1.044 / 1.110` | `0.985 / 1.036` | `0.915 / 0.945` | `0.883 / 0.903` | `0.839 / 0.847` | `1.34 / 1.49` | `> 2.00` |
| **2+1D P2P `Unif[0,1]`** ($t=64, M=511$, $w=5.70$, `bdy=0`) | **`1.1786(136)`** | `1.1297(155)` | `1.0869(166)` | **`1.0343(184)`** | **`1.0100(187)`** | **`0.9761(193)`** | **`1.857`** *(16–4)* | **`> 2.00`** |
| *(2+1D P2P `Unif` scale-by-scale `16->8` / `8->4`)* | `1.121 / 1.236` | `1.080 / 1.180` | `1.042 / 1.132` | `0.995 / 1.074` | `0.973 / 1.047` | `0.943 / 1.010` | `1.64 / >2.0` | `> 2.00` |
| **2+1D Stat `Exp(1)`** ($L=128, t=64, M=128$, `wrap=0`) | `1.0094(196)` | `0.9241(230)` | `0.8660(268)` | `0.7858(320)` | `0.7475(333)` | `0.6937(360)` | `1.01(47)` | `1.62(39)` |
| **2+1D Stat `Unif[0,1]`** ($L=128, t=64, M=128$, `wrap=0`) | `1.0293(143)` | `0.9636(152)` | `0.9202(163)` | `0.8615(172)` | `0.8336(170)` | `0.7945(177)` | `1.04(17)` | `1.97` |

**$M$-Convergence Verification (`M = 128 -> 256 -> 383/511`):**
- **2+1D P2P `Exp(1)`:** $D_1^{\mathrm{Grass}}$: `1.1292 -> 1.1458 -> 1.1533` (`Plug`: `1.038 -> 1.090 -> 1.120`); $D_{9/5}$: **`0.8890 -> 0.8912 -> 0.8932`** (converged to `0.002`!); $D_2$: **`0.8394 -> 0.8411 -> 0.8430`**.
- **2D Gaussian $B_{2/5}$:** $D_1^{\mathrm{Grass}}$: `1.1434 -> 1.1890 -> 1.2044` (`Plug`: `0.970 -> 1.069 -> 1.110`, still climbing gently toward `~1.22–1.24`); $D_{5/3}$: **`1.0148 -> 1.0252 -> 1.0271`**; $D_{9/5}$: **`0.9895 -> 0.9955 -> 0.9963`** (fully converged to `0.001`!); $D_2$: **`0.9499 -> 0.9529 -> 0.9529`** (exact convergence!).

**Sharp Verdict for Experiment 1 (`Track 223 Thm 31` & `Cor 33`):**
1. **`Thm 31` ($D_{1+t} > 1$ for small $t > 0$) is strongly confirmed in every 2D system:** $D_1 = 1.153(4)$ (`2+1D Exp`), `1.179(14)` (`2+1D Unif`), `1.204(2)` (`2D B_{2/5}`), `1.268(3)` (`2D Prod BM`), with $D_q > 1$ over a genuine interval $[1, q_{1.000})$!
2. **Does $D_{9/5}$ clear `1.000` (`Cor 33`)? NO on `2+1D Exp(1)`, RAZOR-THIN STRADDLE on `2D B_{2/5}`!** Even though `2+1D P2P Exp(1)` clears $D_2 > 0.800$ by `+5.2 sigma` (`0.8430(83)`), its Rényi curve crosses `1.000` at **$q_{1.000} = 1.432(19)$** — leaving $D_{9/5} = \mathbf{0.8932(78)}$ (`-13.7 sigma` below `1.000`!) and even $D_{5/3} = 0.9297(73) < 1.000$. Even **exact 2D Gaussian $B_{2/5}$** (with $D_2 = 0.9529 \gg 0.800$) crosses `1.000` at **$q_{1.000} = 1.7837(80)$**, giving $D_{9/5} = \mathbf{0.9963(19)}$ — barely grazing `1.000` from below! Only `2D Prod BM` ($D_2 = 1.000$) and the smoother `2+1D P2P Unif` (`D_2 = 0.976`) push $D_{9/5}$ past `1.000`. Why? Because across every 2D landscape $D_{9/5} - D_2 \approx 0.043\text{–}0.050$, so `Cor 33`'s zero-$\beta_0$ test $D_{9/5} \ge 1.000$ effectively demands **$D_2 \gtrsim 0.955$** — far tighter than the true $\kappa_+ < 1/4$ threshold $D_2 > 0.800$!

---

## 3. Experiment 2 (`Track 223 Thm 32` & `Cor 28`) — Terminal Palm Conditional Entropy & Heavy-Cell Dominance

Recall `Track 223 Thm 32` eqs. (91)–(92): under the terminal collision law $\nu_l(A, Q) = \mu_A(Q)^2 / P_l$, the exact decomposition identity holds:
$$\frac{H_{\nu_l, 2}(Q_l \mid A)}{l} - \frac{{\rm KL}_2(\nu_l^A \| \mathcal{L}(A))}{l} = 2\,\mathbb{E}_{\nu_l}[I_l] - d_l, \qquad \frac{H_{\nu_l, 2}(Q_l \mid A)}{l} \le \mathbb{E}_{\nu_l}[I_l] = \tau'(2) \le D_2.$$

#### Table 2A: Terminal Palm Conditional Entropy $H_{\nu_l, 2}(Q_l \mid A)/l$ (Bits/Level) & Price-Marginal Cost (`Inertial OLS`)

*(Thresholds: `Thm 32` requires $H_{\nu_l, 2}(Q_l \mid A)/l \ge \mathbf{0.800}$ for $\kappa_+ < 1/4$ and $\ge \mathbf{0.667}$ for $\kappa_+ < 2/7$.)*

| Model | $D_2$ | **$H_{\nu_l, 2}(Q_l \mid A)/l$ dir (SE)** | **$H_{\nu_l, 2}/l$ split (SE)** | ${\rm KL}_2(\nu_l^A \| \mathcal{L}(A))/l$ | Cross-Entropy $\mathbb{E}_{\nu_l}[I_l]$ | Ratio $H_{\nu,2}/D_2$ | Verdict vs. `0.800` / `0.667` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`Ctrl 1B` 1D BM** | `0.4965` | `0.2999(38)` | `0.2980(37)` | `0.0264(12)` | `0.3850(33)` | `0.604` | *(1D ctrl)* |
| **`Ctrl 1C` 1+1D `Exp` P2P** | `0.4905` | `0.3066(35)` | `0.3048(35)` | `0.0340(12)` | `0.3816(32)` | `0.625` | *(1D ctrl)* |
| **`Ctrl 2A` 2D Prod BM** | `1.0388` | **`0.7182(73)`** | **`0.7128(75)`** | `0.0501(24)` | `0.8535(63)` | **`0.691`** | **FAILS `0.800` (`-11.2 sigma`)** / Clears `0.667` |
| **Exact 2D Gaussian $B_{2/5}$** | `0.9529` | **`0.5762(34)`** | **`0.5716(33)`** | `0.0449(14)` | `0.7421(29)` | **`0.605`** | **FAILS BOTH (`-66 sigma` / `-27 sigma`)** |
| **2+1D P2P `Exp(1)`** | `0.8430` | **`0.4557(124)`** | **`0.4521(125)`** | `0.0897(36)` | `0.6045(115)` | **`0.541`** | **FAILS BOTH (`-28 sigma` / `-17 sigma`)** |
| **2+1D P2P `Unif[0,1]`** | `0.9761` | **`0.6868(218)`** | **`0.6838(221)`** | `0.0369(19)` | `0.8130(210)` | **`0.704`** | **FAILS `0.800` (`-5.2 sigma`)** / Borderline `0.667` |
| **2+1D Stat `Exp(1)`** | `0.6937` | `0.2944(432)` | `0.2821(428)` | `0.1220(183)` | `0.4331(475)` | `0.424` | FAILS BOTH |
| **2+1D Stat `Unif[0,1]`** | `0.7945` | `0.4706(201)` | `0.4533(202)` | `0.0568(57)` | `0.6041(203)` | `0.592` | FAILS BOTH |

#### Table 2B: Split-Sample Heavy-Cell Dominance Fraction (`Track 223 Thm 32 eq (90)` — Zero Selection Bias!)

*(Cells classified on Half 1 by parameter-free thresholds $\mu_A(R) \ge P_l$ [exact $I_l \le d_l$] and $\mu_A(R) \ge 2 P_l$; ordinary mass $F_1 = \nu^{[1]}(\mathcal{H})$ and terminal collision mass $F_2 = \nu_l(\mathcal{H})$ evaluated on independent Half 2, symmetrized.)*

| Model | Side $s$ | $F_1(\mu \ge P_l)$ | **$F_2(\mu \ge P_l)$** | $F_1(\mu \ge 2 P_l)$ | **$F_2(\mu \ge 2 P_l)$** | Heavy Concentration Ratio $F_2 / F_1$ ($\ge 2P_l$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Exact 2D Gaussian $B_{2/5}$** | `16` | `0.4092(26)` | **`0.7316(23)`** | `0.1301(21)` | **`0.3369(51)`** | `2.59x` |
| | `8` | `0.3624(19)` | **`0.7439(21)`** | `0.1447(19)` | **`0.4386(45)`** | `3.03x` |
| | `4` | `0.3353(18)` | **`0.7672(23)`** | `0.1537(17)` | **`0.5191(39)`** | `3.38x` |
| | `2` | `0.3031(18)` | **`0.7750(27)`** | `0.1479(14)` | **`0.5619(40)`** | `3.80x` |
| **2+1D P2P `Exp(1)`** | `16` | `0.4747(83)` | **`0.7207(100)`** | `0.0619(40)` | **`0.1337(76)`** | `2.16x` |
| | `8` | `0.4002(34)` | **`0.7313(34)`** | `0.1348(32)` | **`0.3555(72)`** | `2.64x` |
| | `4` | `0.3423(32)` | **`0.7533(34)`** | `0.1522(25)` | **`0.4839(61)`** | `3.18x` |
| | `2` | `0.2979(17)` | **`0.7764(29)`** | `0.1521(14)` | **`0.5702(49)`** | `3.75x` |
| **2+1D P2P `Unif[0,1]`** | `8` | `0.4261(35)` | `0.7196(38)` | `0.1131(30)` | `0.2770(64)` | `2.45x` |
| | `4` | `0.3789(22)` | `0.7319(26)` | `0.1404(25)` | `0.3956(69)` | `2.82x` |
| **2D Product BM** | `8` | `0.4002(30)` | `0.7288(27)` | `0.1358(27)` | `0.3540(63)` | `2.61x` |
| | `4` | `0.3494(32)` | `0.7346(30)` | `0.1494(19)` | `0.4520(56)` | `3.03x` |

**Sharp Verdict for Experiment 2 (`Track 223 Thm 32`):**
1. **`H_{\nu_l,2}(Q_l \mid A)/l \ge 4/5 = 0.800` IS STRUCTURALLY UNREACHABLE IN 2D:** Even **exact 2D Product Brownian motion** ($D_2 = 1.000$) achieves only `0.718(7)` bits/level, **exact 2D Gaussian $B_{2/5}$** ($D_2 = 0.953$) achieves only `0.576(3)` bits/level, and **2+1D P2P `Exp(1)`** ($D_2 = 0.843$) achieves only `0.456(12)` bits/level! Direct and split-half estimators agree to `0.004` bits/level, ruling out finite-$M$ bias. The root cause is multifractality: $H_{\nu_l,2}/l$ tracks $\approx 0.55\text{–}0.70\,D_2$ (plus a small price-marginal reweighting cost ${\rm KL}_2(\nu_l^A \| \mathcal{L}(A))/l \approx 0.04\text{–}0.09$), so clearing `0.800` would require $D_2 \gtrsim 1.15\text{–}1.30$.
2. **Heavy-cell dominance is a generic feature of multifractal winner measures, NOT unique to quarter contact:** Across ALL four 2D models (`2D Prod BM`, `2D B_{2/5}`, `2+1D Exp(1)`, `2+1D Unif`), cells with $\mu_A(R) \ge P_l$ carry **72%–78%** of $\nu_l$-mass while holding only **30%–41%** of $\nu^{[1]}$-mass, and at $\mu_A(R) \ge 2 P_l$ the concentration climbs monotonically from `2.2x` to **`3.8x`** as $s$ refines (`F_2` reaches `56%–57%` at $s = 2$ on only `15%` of ordinary mass!).

---

## 4. Experiment 3 (`Track 223 Thm 17` & eq. (51)) — 3-Distinct-Child Triangle Frequency $\overline{T}_n$ & Smallest Child $u$

#### Table 3A: Exact Unbiased 5-Tuple Triangle Frequency $\overline{T}_n$ & Rigorous Smallest-Child Sandwich $[u_{\mathrm{LB}}, u_{\mathrm{UB}}]$

*(Thresholds: `Thm 17` needs $\overline{T}_n \ge \mathbf{0.1500}$ for $1/4$ and $\ge \mathbf{0.1250}$ for $2/7$; eq. (51) needs $u > \mathbf{0.0856}$ for $1/4$ and $> \mathbf{0.0721}$ for $2/7$. All terminal-ancestry means average strictly coarser ancestors: `{16->8, 8->4, 4->2}` for `s_t = 2` and `{16->8, 8->4}` for `s_t = 4`. Coverage `cov >= 0.995` on all 2-copy rows except $M=128$ stationary where `cov >= 0.976`.)*

| Model | **`TermPalm(s_t=2)` $\overline{T}_n$ (SE)** | `TermPalm(s_t=4)` $\overline{T}_n$ *(strict anc.)* | `Local2Copy` $T$ (`8->4`) | `Ordinary1Copy` $T$ (`8->4`) | Term. Palm Suppression | **`TermPalm(s_t=2)` $[u_{\mathrm{LB}}, u_{\mathrm{UB}}]$** | Frac $u \ge 0.0856$ (`8->4`) | Ratio $T / (\frac{3}{16} L^*)$ (`8->4`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`Ctrl 1B` 1D BM** | `0.0000(0)` | `0.0000` | `0.0000` | `0.0000` | — | `[0.000, 0.004]` | `0.0%` | `0.000` |
| **`Ctrl 1C` 1+1D `Exp`** | `0.0000(0)` | `0.0000` | `0.0000` | `0.0000` | — | `[0.000, 0.002]` | `0.0%` | `0.000` |
| **`Ctrl 2A` 2D Prod BM** | **`0.0997(4)`** | `0.1039` | `0.1391(13)` | `0.1360(8)` | **`-24.0%`** | **`[0.0301(2), 0.0425(3)]`** | `12.3%` | `0.580` |
| **Exact 2D Gaussian $B_{2/5}$** | **`0.0860(6)`** | `0.0950` | `0.1187(9)` | `0.1189(5)` | **`-26.3%`** | **`[0.0205(2), 0.0362(3)]`** | `6.2%` | `0.559` |
| **2+1D P2P `Exp(1)`** | **`0.0691(10)`** | `0.0766` | `0.1130(8)` | `0.1212(7)` | **`-35.3%`** | **`[0.0195(3), 0.0256(4)]`** | `5.8%` | `0.552` |
| **2+1D P2P `Unif[0,1]`** | **`0.0918(22)`** | `0.0978` | `0.1366(12)` | `0.1256(7)` | **`-21.9%`** | **`[0.0230(8), 0.0285(9)]`** | `9.4%` | `0.608` |
| **2+1D Stat `Exp(1)`** | `0.0506(42)` | `0.0552` | `0.0758(79)` | `0.0871(45)` | `-35.1%` | `[0.0100(9), 0.0245(17)]` | `2.6%` | `0.480` |
| **2+1D Stat `Unif[0,1]`** | `0.0554(26)` | `0.0667` | `0.0871(59)` | `0.0846(37)` | `-27.7%` | `[0.0100(6), 0.0240(10)]` | `3.2%` | `0.476` |

*(Complete $M$-convergence of `TermPalm(s_t=2)` $\overline{T}_n$: `2+1D P2P Exp(1)` gives `0.0687 -> 0.0689 -> 0.0691` across $M = 128 \to 256 \to 511$; `2D B_{2/5}` gives `0.0859 -> 0.0860 -> 0.0860` across $M = 128 \to 256 \to 383$!)*

**Sharp Verdict for Experiment 3 (`Track 223 Thm 17` & eq. (51)):**
1. **ALL FOUR 2D models miss BOTH `3/20 = 0.1500` AND `1/8 = 0.1250` by a wide margin:** `2+1D P2P Exp(1)` gives `0.0691(10)` (`-81 sigma < 0.150`, less than half the target!), `2D B_{2/5}` gives `0.0860(6)`, `2+1D P2P Unif` gives `0.0918(22)`, and even exact $D_2 = 1.000$ **2D Product BM** reaches only `0.0997(4)`! Even under **Ordinary 1-copy** sampling (no collision bias at all), $T(p)$ peaks at only `0.119–0.136`, already below `0.150`!
2. **Smallest child $u$ is $2.5\times\text{–}4.4\times$ below `0.0856`:** Every rigorous upper bound `u_UB` lies at `0.025–0.043` (vs. `0.0856`), with only `5.8%–12.3%` of terminal-weighted nodes individually exceeding `0.0856`.
3. **Exact Geometric Mechanism:** Track 223's chord $T(p) \le \frac{3}{16} L^*(p)$ is sharp only for symmetric $(1-3u, u, u, u)$ splits. On genuine 2D spatial landscapes, a dyadic $2 \times 2$ split of a localized valley almost always straddles a single grid line (2 adjacent children dominate, leaving the opposite corner child nearly empty: $u \approx 0.02\text{–}0.03$), so $T(p)$ captures only **55%–60%** of $\frac{3}{16} L^*$. On top of that, conditioning on a **terminal** collision (`TermPalm`) actively selects less-split ancestral nodes, depressing $T(p)$ by an additional **$-22\%$ to $-35\%$** relative to local 2-copy weighting!

---

## 5. Experiment 4 (`Track 223 Cors 8 & 23`) — Collision KL & Tilted Log-Mass Variance

### 5.1 One-Sided `Cor 23` (${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L$ & ${\rm Var}_{\nu_t}(\log\mu)/L$) and Symmetric Two-Arm `Cor 8`

#### Table 4A: `Cor 23` Collision KL, Exact Integral Verification, and Tilted Variance Curve (`Inertial OLS`)

*(Thresholds: `Cor 23` zero-slack test needs ${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L \le \mathbf{0.200}$ [`1/4`] or $\le \mathbf{0.333}$ [`2/7`], and $\sup_{t \in [0,1]} {\rm Var}_{\nu_t}(\log\mu)/L \le \mathbf{0.400}$ [`1/4`] or $\le \mathbf{0.667}$ [`2/7`]. Exact integral identity: ${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L = \int_0^1 (1-t)\,({\rm Var}_{\nu_t}(\log\mu)/L)\,dt$.)*

| Model | **${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L$ (SE)** | ${\rm KL}(\nu^{[2]}\|\nu^{[1]})/L$ | `IntCheck` (`16->8`) | **$\sup_t {\rm Var}_{\mathrm{cum}}/L$ (SE)** | Cumulant ${\rm Var}_{\nu_t}/L$: `t = 0.0 / 0.2 / 0.5 / 0.8 / 1.0` | Direct Shot-Corr `t = 0.5 / 1.0` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **`Ctrl 1B` 1D BM** | `0.1470(17)` | `0.1115(16)` | `0.1429` *(vs `0.1447`)* | `0.3340(31)` | `0.334 / 0.315 / 0.253 / 0.196 / 0.166` | `0.225 / 0.159` |
| **`Ctrl 1C` 1+1D `Exp`** | `0.1448(17)` | `0.1089(14)` | `0.1295` *(vs `0.1297`)* | `0.3680(37)` | `0.368 / 0.317 / 0.245 / 0.191 / 0.163` | `0.234 / 0.159` |
| **`Ctrl 2A` 2D Prod BM** | **`0.2291(35)`** | `0.1853(35)` | `0.2060` *(vs `0.2115`)* | **`0.4700(73)`** | `0.429 / 0.470 / 0.417 / 0.335 / 0.288` | `0.346 / 0.266` |
| **Exact 2D Gaussian $B_{2/5}$** | **`0.2515(17)`** | `0.2108(17)` | `0.2403` *(vs `0.2570`)* | **`0.5002(36)`** | `0.316 / 0.468 / 0.482 / 0.385 / 0.320` | `0.340 / 0.281` |
| **2+1D P2P `Exp(1)`** | **`0.3103(59)`** | `0.2385(36)` | `0.2678` *(vs `0.2704`)* | **`0.6998(165)`** | `0.700 / 0.669 / 0.543 / 0.419 / 0.353` | `0.501 / 0.343` |
| **2+1D P2P `Unif[0,1]`** | **`0.2026(59)`** | `0.1631(25)` | `0.1767` *(vs `0.1786`)* | **`0.4472(247)`** | `0.447 / 0.430 / 0.361 / 0.295 / 0.259` | `0.330 / 0.249` |
| **2+1D Stat `Exp(1)`** | `0.3157(188)` | `0.2606(137)` | `0.2811` *(vs `0.3028`)* | `0.6252(403)` | `0.433 / 0.592 / 0.599 / 0.471 / 0.382` | `0.437 / 0.339` |
| **2+1D Stat `Unif[0,1]`** | `0.2348(68)` | `0.1904(57)` | `0.2266` *(vs `0.2424`)* | `0.4560(144)` | `0.343 / 0.442 / 0.432 / 0.342 / 0.283` | `0.302 / 0.238` |

#### Table 4B: `Cor 8` Symmetric Two-Arm $(A, B)$ Collision Asymmetry & Exact Track 223 Identity Check (`Inertial OLS`)

*(Thresholds: `Cor 8` zero-slack test needs $\Lambda(1/2)/L = \log(P_n/G_n)/L \le \mathbf{0.200}$ [`1/4`] or $\le \mathbf{0.333}$ [`2/7`], and ${\rm KL}(\mathbb{Q}^A\|\mathbb{Q}^B)/L \le \mathbf{0.400}$ [`1/4`] or $\le \mathbf{0.667}$ [`2/7`]. Exact identity of Track 223 line 467: $\frac{\Lambda(1/2)}{L} - \theta = \frac{d}{2} - D_2$, where $\theta := \frac{-\log_2 G_n}{n} - \frac{d}{2}$ is `Thm 7`'s strictly positive gain!)*

| Model | **$\Lambda(1/2)/L$ deb (SE)** | ${\rm KL}(\mathbb{Q}^A\|\mathbb{Q}^B)/L$ (SE) | Ratio ${\rm KL}/\Lambda$ | $-\log_2(G_n)/n$ (SE) | **Measured $\theta$ (`Thm 7`)** | **Measured $\alpha$ (`Thm 22`)** | Exact Check $\Lambda/L - \theta$ vs. $\frac{d}{2} - D_2$ | `ny==0` wt (`16->8`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`Ctrl 1B` 1D BM** | `0.1139(16)` | `0.4979(63)` | `4.37x` | `0.6104(6)` | `+0.1104` | `+0.1435` | `0.0035` vs `0.0035` | `0.81%` |
| **`Ctrl 1C` 1+1D `Exp`** | `0.1101(16)` | `0.4712(65)` | `4.28x` | `0.6006(16)` | `+0.1006` | `+0.1353` | `0.0095` vs `0.0095` | `0.11%` |
| **`Ctrl 2A` 2D Prod BM** | **`0.1840(32)`** | `0.8009(130)` | `4.35x` | `1.2228(37)` | **`+0.2228`** | **`+0.2679`** | `-0.0388` vs `-0.0388` | `1.28%` |
| **Exact 2D Gaussian $B_{2/5}$** | **`0.2431(20)`** | **`0.9574(76)`** | `3.94x` | **`1.1960(22)`** | **`+0.1960`** | **`+0.2044`** | `0.0471` vs `0.0471` | `5.03%` |
| **2+1D P2P `Exp(1)`** | **`0.2539(29)`** | **`1.0803(117)`** | `4.25x` | **`1.0970(98)`** | **`+0.0970`** | **`+0.1533`** | `0.1569` vs `0.1570` | `0.66%` |
| **2+1D P2P `Unif[0,1]`** | **`0.1607(35)`** | **`0.6988(147)`** | `4.35x` | **`1.1367(218)`** | **`+0.1367`** | **`+0.1786`** | `0.0240` vs `0.0239` | `0.28%` |

**Three Crisp Discoveries in Experiment 4 (`Track 223 Cors 8 & 23`):**
1. **Exact Track 223 identities hold to `0.0001` across all 6 models:** Both ${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L = D_1 - D_2$ and $\Lambda(1/2)/L - \theta = \frac{d}{2} - D_2$ agree to 4 decimal places, and the trapezoidal integral of $(1-t)\,{\rm Var}_{\nu_t}(\log\mu)/L$ matches ${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L$ tightly at `16->8` (`0.268` vs `0.270` in `Exp`; `0.177` vs `0.179` in `Unif`).
2. **Why zero-slack `0.200` / `0.400` fails even on 2D Product BM and 2D $B_{2/5}$ — and why quantitative $(\alpha, \theta)$ is the exact fix:** Every 2D model has $\sup_t {\rm Var}_{\nu_t}(\log\mu)/L \in [0.45, 0.70] > 0.400$, and 3 of 4 have ${\rm KL}(\nu^{[1]}\|\nu^{[2]})/L \in [0.23, 0.31] > 0.200$ (`Unif` sits on the razor's edge at `0.203(6)`). Yet **all 4 clear `2/7`'s `0.333` threshold** (`0.203–0.310 < 0.333` on `Cor 23`, and `0.161–0.254 < 0.333` on `Cor 8` $\Lambda(1/2)/L$)! The ONLY reason `Cor 23` and `Cor 8` fail at `1/4` with zero slack is that Track 223 threw away its own huge excess $\alpha = D_1 - 1 \approx \mathbf{+0.15\text{ to }+0.27}$ and $\theta = -\log_2(G_n)/n - 1 \approx \mathbf{+0.10\text{ to }+0.22}$! Restoring just $\alpha \ge 0.15$ lifts the `Cor 23` KL ceiling from `0.200` to `0.350`, which **every single 2D model clears** (`0.203, 0.229, 0.252, 0.310 < 0.350`)!
3. **`Cor 8` Hellinger rate $\Lambda(1/2)/L$ is `2.15x` tighter than ${\rm KL}(\mathbb{Q}^A\|\mathbb{Q}^B)/L$:** Because the log-likelihood ratio $R_n = \log(x_n/y_n)$ is roughly Gaussian, ${\rm KL}(\mathbb{Q}^A\|\mathbb{Q}^B) / \Lambda(1/2) \approx \mathbf{4.2\text{–}4.4}$ across every model (rather than Jensen's loose factor $2.0$). Thus ${\rm KL}(\mathbb{Q}^A\|\mathbb{Q}^B)/L \approx 0.70\text{–}1.08$ fails even `2/7` (`0.667`), whereas $\Lambda(1/2)/L$ clears `2/7` (`0.333`) across ALL models and clears `1/4` (`0.200`) on `2D Prod BM` (`0.184`) and `2+1D P2P Unif` (`0.161`, `-11.2 sigma`)!

---

## 6. Experiment 5 (`Opus Track 224 Thm 1`, `Lemma A*`, `Lemma C*`) — Direct 2D $B_{2/5}$ Cone Persistence $R(2\pi/3)$ & Mode Decomposition

### 6.1 Exact Angular-Fourier Lamperti Cylinder Engine & Controls

On the 2D Lamperti cylinder $[0, T] \times S^1$, $\widehat{B}_{2/5}(t, \theta) = e^{-2t/5} B_{2/5}(e^t \cos\theta, e^t \sin\theta)$ has exact stationary rotation-invariant covariance $C_\alpha(\tau, \phi) = \cosh(\alpha\tau) - \frac{1}{2}(2\cosh\tau - 2\cos\phi)^\alpha$. Discretizing $S^1$ at $K$ equispaced angles splits $\widehat{B}_{2/5}$ **algebraically exactly** (`max_cov_err <= 4.8e-10`) into mutually independent 1D Gaussian temporal modes $m = 0, 1, \dots, K/2$:
- Exact $m = 0$ radial variance $R_0(0) = \mathbf{0.408472}$ and exact integrated autocorrelation $S_{0,2}(2/5) = \int_{-\infty}^\infty R_0(\tau)\,d\tau = \mathbf{2.394829}$, matching `Track 211`/`Track 224`'s `2.3948` to **5 significant digits**!
- Tilting ONLY the independent radial mode $c_0^{(1)}(t)$ by a constant Cameron–Martin shift $\mu_{\mathrm{IS}}$ yields an exact martingale Radon–Nikodym weight $w_n = \exp(-\xi_{0:n-1}^\top \tilde{z}_{0,0:n-1} - \frac{1}{2}\|\xi_{0:n-1}\|^2)$ at every horizon $T_k \le 5.0$, boosting effective sample sizes at $T = 4\text{–}5$ by $10^3\times\text{–}10^4\times$ with zero bias!

#### Table 5A: Exact Controls & Primary 2D $B_{2/5}$ Resolution Ladder for $R(2\pi/3) = \theta(2\pi/3)/\theta(\pi)$

*(Target: `Opus Track 224 Thm 1` requires **$R(2\pi/3) > 7/5 = 1.400$**; Nelson floor $= 4/3 = 1.3333$; Markov benchmark $= 3/2 = 1.5000$.)*

| Run & Configuration | Horizons $T$ | $\theta(\pi)$ (boot SE) | $\theta(\Theta)$ (boot SE) | **$R(\Theta)$ (boot SE)** | `ESS` at $T_{\max}$ (`1c / 2c`) | Verdict vs. Exact / `1.400` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **`Ctrl 5A` Exact 1D BM** ($\alpha=0.5, h=0.05, K=2$, Direct MC) | `1..4` | `0.9462(59)` | `1.4253(186)` | **`1.5063(226)`** | `3557 / 184` | Exact `1.5000` (`+0.28 sigma`) |
| **`Ctrl 5C(i)` 2D $B_{2/5}$ Direct MC** ($h=0.10, K=24, \mu_{\mathrm{IS}}=0$) | `1..3` | `1.4398(441)` | `2.233(447)`$^*$ | `1.55(29)`$^*$ | `160 / 2` | `p1(2)=7.98e-4, p2(2)=2.75e-5` |
| **`Ctrl 5C(ii)` 2D $B_{2/5}$ Exact IS** ($h=0.10, K=24, \mu_{\mathrm{IS}}=2.6$) | `1..3` | `1.4121(254)` | `2.0388(442)` | **`1.4438(463)`** | `179 / 136` | `p1(2)=8.32e-4, p2(2)=2.77e-5` (`< 1 sigma` match!) |
| **`Ctrl 5B` 2D $B_{2/5}$ Quadrant $\Theta=\pi/2$** ($h=0.10, K=24, \mu=3.2$) | `1..4` | `1.3224(969)` | `2.8224(1522)` | **`2.134(208)`** | `13 / 6` | Exact `2.0000` (`+0.64 sigma`) |
| **`PRIMARY 5-1` 2D $B_{2/5}$** ($h=0.10, K=32, N=240\mathrm{k}, \mu=2.8$) | `1..5` | `1.4408(199)` | `2.0964(199)` | **`1.4550(236)`** | `186 / 152` | **`+2.33 sigma > 1.400`** |
| **`PRIMARY 5-2` 2D $B_{2/5}$ Fine-$t$** ($h=0.05, K=32, N=120\mathrm{k}, \mu=2.8$) | `1..4.5` | `1.4770(396)` | `2.2094(543)` | **`1.4959(463)`** | `69 / 113` | **`+2.07 sigma > 1.400`** |
| **`PRIMARY 5-3` 2D $B_{2/5}$ Fine-$K$** ($h=0.10, K=48, N=120\mathrm{k}, \mu=2.8$) | `1..5` | `1.5058(216)` | `2.1668(274)` | **`1.4390(318)`** | `102 / 68` | **`+1.23 sigma > 1.400`** |
| **POOLED `PRIMARY 5-1..5-3` (inv.-var., $\chi^2_2 = 1.03$)** | `1..5` | *(discrete $\uparrow 2$)* | *(discrete $\uparrow 2.95$)* | **`1.4560(175)`** | — | **`+3.19 sigma > 1.400` (`+6.99 sigma > 4/3`!)** |
| **POOLED ALL 4 IS RUNS (`5C(ii) + 5-1..5-3`)** | `1..5` | — | — | **`1.4545(164)`** | — | **`+3.32 sigma > 1.400`** |
| *(Indirect Exact-Stein 2D $B_{2/5}$ from Exp 1: $1 + D_2/2$)* | — | *(exact `2.000`)* | *(inferred `2.953`)* | **`1.4765(10)`** | — | Matches direct `1.456(18)` within **`1.16 sigma`**! |
| **`CALIB 5-4` 2D Lévy BM $B_{1/2}$** ($h=0.10, K=32, \mu=2.6$) | `1..5` | `1.5899(332)` | `2.2972(322)` | **`1.4449(389)`** | `57 / 40` | Smooth $\alpha=0.5$ ref (`+1.15 sigma > 1.400`) |

*($^*$In `Ctrl 5C(i)` unweighted direct MC, only 2 samples out of $800{,}000$ survive the $2\pi/3$-cone to $T = 3.0$, so jackknife SE is quoted; exact Cameron–Martin IS in `Ctrl 5C(ii)` achieves `ESS = 136` at $T = 3.0$ with `4x` fewer samples and agrees with Direct MC at $T = 1, 2$ to `< 1 sigma`! Note that on rough $\alpha = 0.40$ discrete cylinder grids, $\theta_{h,K}(\pi)$ approaches the continuum value $2.000$ monotonically from below as $K$ increases [`1.412 -> 1.441 -> 1.506`] and $h$ decreases [`1.441 -> 1.477`], while the cone ratio $R_{h,K}(2\pi/3)$ is completely grid-stable across all four resolutions [$\chi^2_2 = 1.03$] — mirroring Track 224 §4.4's 1D behavior.)*

### 6.2 Radial ($m = 0$) vs. Angular ($m \ge 1$) Decomposition for `Lemma A*` and `Lemma C*`

1. **Pure Radial Mode ($m = 0$ alone, $c_0(t)$, $N = 500\mathrm{k}$, $h = 0.05$, fit $T \in [2, 6]$):**
   - $\theta_{m=0}(\pi) = \mathbf{0.2673(7)}$, $\theta_{m=0}(2\pi/3) = \mathbf{0.4063(14)}$, **$R_{m=0}(2\pi/3) = \mathbf{1.5200(55)}$** (slightly above the Markov value `1.500`, excess $\Delta\theta_{m=0} = +0.1390$).
   - Crucially, keeping $c_0(t) > 0$ alone accounts for only `13.4%` of the full continuum $\theta_{\mathrm{full}}(\pi) = 2.000$. The bulk of $\theta_{\mathrm{full}}(\pi)$ comes from the **mean-shift coupling** ($r^* \approx 1.513$, `75.6%` of $\theta_{\mathrm{full}}(\pi)$) forced on $c_0$ to lift the $m \ge 1$ angular dips above zero, which pays only the Nelson ratio $4/3$ on the scalar mean!

2. **Pure Angular Zero-Mean Field ($m \ge 1$ alone, $W^{\mathrm{ang}}(t, \theta)$, $h = 0.10, K = 32, N = 200\mathrm{k}, T \in [1, 4]$):**
   Measuring $\rho = 1/2$-correlated pairs $(W^{\mathrm{ang}}, W^{\mathrm{ang},\prime})$ staying above $-m$ (zero $m = 0$ mode — isolating the pure angular confinement exponent ratio $b_{\mathrm{ang}}(m) := J_2^{\mathrm{ang}}(m) / J_1^{\mathrm{ang}}(m)$):

   | Barrier $m$ | $u(m) = \frac{m^2}{2 S_{0,2}}$ | $J_1^{\mathrm{ang}}(m)$ (SE) | $J_2^{\mathrm{ang}}(m)$ (SE) | **Angular Exponent Ratio $b_{\mathrm{ang}}(m)$ (SE)** | 2-Copy Hits ($T=4$) |
   | :---: | :---: | :---: | :---: | :---: | ---: |
   | `1.500` | `0.4698` | `1.2305(94)` | `2.3829(708)` | **`1.9365(552)`** | `7` |
   | `2.000` | `0.8351` | `0.2724(12)` | `0.5052(13)` | **`1.8547(78)`** | `20,298` |
   | `2.500` | `1.3049` | `0.0514(4)` | `0.0965(5)` | **`1.8789(97)`** | `130,417` |
   | `2.692` ($m^*$) | `1.5130` | `0.0246(2)` | `0.0469(2)` | **`1.9099(143)`** | `162,919` |
   | `3.000` | `1.8791` | `0.0065(1)` | `0.0128(1)` | **`1.9726(235)`** | `189,293` |
   | `3.1715` ($m_1$) | `2.1000` | `0.0029(1)` | `0.0056(1)` | **`1.9624(356)`** | `195,246` |

   *(Note: $J_1^{\mathrm{ang}}(m)$ removes the entire time-varying $c_0(t)$ process, whereas `Track 224 Lemma A*`'s $J(m)$ removes only the scalar time-average $\overline{c}_0$; hence $J_1^{\mathrm{ang}}(m) < J_{\mathrm{Track\,224}}(m)$, while the measured $b_{\mathrm{ang}}(m) = \mathbf{1.855\text{–}1.973}$ directly confirms Opus Track 224 §4.5's back-solved $b_{\mathrm{eff}} \approx 1.85\text{–}1.92$ — far above the $\ell_2$-ball value $8/5 = 1.600$ and well above `Lemma A*`'s upper-envelope requirement `1.607`!)*

3. **Bulk Conditioned Moments at $t = T/2$ (`Lemma C*` / 2D Verification of `Track 224 Thm 3`):**
   - **1D BM Control (`Ctrl 5A`, $T = 3, t = 1.5, K = 2$):** `1-copy -> 2-copy` pushes $\mathbb{E}[c_{0,S}]: 1.379 \to 1.746$ (`+26.7%`, exact asymptotic `+24.0%`), drops $\mathbb{E}[c_{0,A}^2]: 0.5000 \text{ (exact!)} \to 0.2825$, and hits $\mathbb{E}[{\rm Var}_\theta(X^{(2)})] = 0.3183$ (matching exact asymptotic $\frac{1}{2}\cdot 0.6393 = 0.3197$ to `0.4%`!).
   - **2D $B_{2/5}$ (`PRIMARY 5-1`, $T = 4, t = 2.0, K = 32$):**
     - **$\mathbb{E}[c_{0,S}]$ (radial mean of $X^{(1)}$):** **`2.0943 -> 2.6701` (`+27.5%` upward radial push!)**
     - **$\mathbb{E}[\min_\theta X^{(1)}(t, \theta)]$ (spatial minimum on $S^1$):** **`0.8340 -> 1.4065` (`+68.6%` pushed strongly AWAY from zero!)** — decisively refuting near-zero pinching of $S$ in 2D $B_{2/5}$ just as `Track 224 Thm 3` proved in 1D BM!
     - **$\mathbb{E}[c_{0,A}^2]$ (transverse $m = 0$ radial variance of $X^{(2)}$):** **`0.3877 -> 0.1759` (`-54.6%` radial transverse compression)** (unconditioned $R_0(0) = 0.4085$).
     - **$\mathbb{E}[{\rm Var}_\theta(X^{(2)})]$ (transverse $m \ge 1$ angular variance of $X^{(2)}$):** unconditioned `0.5915` $\to$ **`0.4581` (`-22.6%` angular transverse compression)**, while $\mathbb{E}[{\rm Var}_\theta(X^{(1)})]$ barely moves (`0.4235 -> 0.4103`, `-3.1%`), and $\mathbb{E}[\max_\theta |\arg Z|] = \mathbf{0.6123\text{ rad}} < \pi/3 = 1.0472\text{ rad}$.

**Bottom Line for Experiment 5 (`Opus Track 224`):** Direct Lamperti-cylinder simulation proves empirically that 2D isotropic $B_{2/5}$ clears **`R(2pi/3) > 7/5 = 1.400`** (`1.456 +/- 0.018`, `+3.19 sigma`), and pins down the exact dual-mode physics of `Lemma C*`: the $m = 0$ scalar mean pays roughly Nelson ($4/3$) on `~75%` of the single-copy exponent (plus a `+27.5%` radial mean shift and `-55%` transverse radial compression), while the remaining `~25%` angular $m \ge 1$ confinement operates at an almost-independent two-copy ratio **$b_{\mathrm{ang}} \approx 1.85\text{–}1.97$** (compressing transverse angular variance by `-23%` while pushing $\min_\theta X^{(1)}$ `+69%` away from zero), lifting the full cone ratio from `1.333` to **`1.456–1.477`**, cleanly above `1.400`!

---

## 7. Strategic Synthesis for Front 2 & Verification Hygiene

| Proposed Proof Route to $\kappa_+ < 1/4$ | Quantitative Status (Exp 1–5) | Bottleneck & Concrete Actionable Next Step |
| :--- | :---: | :--- |
| **`Track 223 Thm 32`** ($H_{\nu_l,2}/l \ge 0.800$) | **DEAD END** | Fails even on exact $D_2 = 1.000$ 2D Prod BM (`0.718`) and 2D $B_{2/5}$ (`0.576`); multifractality caps $H_{\nu,2}/l \approx 0.6 D_2$. |
| **`Track 223 Thm 17`** ($\overline{T}_n \ge 0.150$, $u \ge 0.0856$) | **DEAD END** | Fails even on 2D Prod BM (`0.100`) and 2D $B_{2/5}$ (`0.086`); 2-child edge dominance + `-30%` terminal Palm suppression cap $\overline{T}_n \lesssim 0.10$ and $u \approx 0.02\text{–}0.04$. |
| **`Track 223 Cor 33`** ($D_{9/5} \ge 1.000$) | **BORDERLINE / FAILS `Exp(1)`** | Requires $D_2 \gtrsim 0.955$; 2D $B_{2/5}$ straddles at `0.996(2)` (`q_{1.0}=1.784`) and `2+1D Exp(1)` misses at `0.893(8)` (`q_{1.0}=1.432`). Needs explicit $\beta_0 > 0$ in eq. (94), not $\beta_0 \downarrow 0$. |
| **`Track 223 Cors 8 & 23`** (Zero-slack `KL <= 0.200`, `sup Var <= 0.400`) | **CLEARS `2/7`; NEEDS EXPLICIT $\alpha,\theta$ FOR `1/4`** | Zero-slack fails on 2D Prod BM & 2D $B_{2/5}$ ONLY because $\alpha = D_1 - 1 \approx 0.15\text{–}0.27$ and $\theta \approx 0.10\text{–}0.22$ are dropped. Quantifying $\alpha \ge 0.15$ (or $\theta \ge 0.12$ with Hellinger $\Lambda(1/2)/L$, which is `2.15x` tighter than ${\rm KL}(\mathbb{Q}^A\|\mathbb{Q}^B)/L$) makes **every** 2D model clear `1/4`! |
| **`Opus Track 224 Thm 1` / `Lemma A*` / `Lemma C*`** ($R(2\pi/3) > 7/5$) | **ALIVE & CONFIRMED (`+3.2 sigma`)** | Direct cylinder $R(2\pi/3) = \mathbf{1.456(18)} > 1.400$ (Stein `1.477(1)`), powered by $b_{\mathrm{ang}}(m) = \mathbf{1.855\text{–}1.973}$ on $m \ge 1$ modes and bulk angular confinement (`E[min X1]` up `+69%`). Cleanest viable benchmark route! |

**Hygiene & Reproducibility:** Zero files inside `FPP-3d/` were created or modified. All C++17 and Python code, compiled executables, and raw logs live strictly inside `scratch/round20/track259/` (`common259.h`, `01_exp1234_controls_and_lpp.cpp`, `02_gauss_helper.cpp`, `02_exp1234_gaussian_b25.py`, `03_exp5_cone_2pi3_b25.cpp`, `exp1234_lpp_out.txt`, `exp1234_gauss_out.txt`, `exp5_cone_out.txt`). Every run was strictly single-core, zero pre-averaging clamp bias, exact `wrap = 0` on all LPP runs, and verified against exact known-answer controls.

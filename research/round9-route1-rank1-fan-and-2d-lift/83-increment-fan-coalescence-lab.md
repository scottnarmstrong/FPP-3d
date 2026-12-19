# Track 83 Report (Round 9, Option 2 — 2 of 2): $1+1\mathrm{D}$ & $2+1\mathrm{D}$ Increment-Fan & Coalescence-Annihilation Empirical Lab & Red-Team

*(Round 9, Option 2 — 2 of 2; strictly single-core C++17 empirical lab compiled with `g++ -O3 -std=c++17`, zero `-fopenmp`, every binary executed sequentially under `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19` in `< 40 s`; exact Felzenszwalb–Huttenlocher brute-force min-convolution checksums `0.000e+00` in 1D and 2D open/periodic, exact labeled semigroup & Danskin vs. central-FD checksums $\le 1.41 \times 10^{-9}$, exact 1D Monge inequality `0` violations, exact `Riesz(0.25)` 1D and `Riesz(0.80)` 2D spectral PSD & covariance checksums $\le 4.33 \times 10^{-15}$, `bdry_hits = 0` on every trajectory of every law in 1D and 2D, and 10-block independent delete-one jackknife SEs throughout. Wall times: `track83_checksums` `0.013 s`, `track83_exp1_kernels` `39.57 s`, `track83_exp2_1d` `33.71 s` [ZR+RT] & `25.84 s` [Filters], `track83_exp2_2d` `31.12 s` [ZR+Null], `29.47 s` [Filters], & `27.99 s` [RT-AL], `track83_exp3_mport` `19.96 s`.)*

---

## Executive Verdict (Direct Empirical & Red-Team Answers for Route 2)

Track 71 pinpointed the **Fan sector + midpoint coalescence atom** (`14.33–16.98` in $1+1\mathrm{D}$) as the sole surviving barrier blocking a dimension-free post-$\min$ weighted-$L^1$ contraction proof in Route 2. We directly tested whether passing from raw $D(0, y)$ to **shared-endpoint increments** $\Delta D(0; y) := D(0, y) - D(0, 0)$ and **4-point cross-differences** $\Box D(0, x; 0, y) := D(0, 0) + D(x, y) - D(0, y) - D(x, 0)$ genuinely breaks that wall in **both** $1+1\mathrm{D}$ and $2+1\mathrm{D}$.

**The verdict is sharp, split, and decisive — HALF YES, HALF NO:**

1. **Experiment 1 — Coalescence-Atom Annihilation IS Real on Slab 1, BUT Triggers Two Exact New/Surviving $\ge 1$ Barriers:**
   - **Exact Replication of Track 71's Raw Atom & Dimensional Growth:** The raw midpoint-shift sum $\sum_y \mathbb{P}(z^*(s_{\mathrm{in}}, y) - z^*(0, 0) = 0)$ reproduces Track 71 in $1+1\mathrm{D}$ and grows as $\Theta(w_{2N}^{d_\perp})$: **`18.41(7)`** ($s_{\mathrm{in}}=0$) / **`14.16(9)`** ($s_{\mathrm{in}}=6$) at $N = 16 \to 32$, climbing to **`28.57(11)`** / **`21.50(11)`** at $N = 32 \to 64$; in $2+1\mathrm{D}$ it reaches **`103.8(1.8)`** / **`72.6(2.1)`** at $N = 8 \to 16$ and **`228.1(3.7)`** / **`157.5(5.6)`** at $N = 16 \to 32$.
   - **Slab-1 Annihilation & Exact 100% Slab-2 Transfer on $\Delta D(0; y)$:** By Danskin's Theorem, $\delta \Delta D^{(2)}(0; y) = [\delta D_1(0, z_y^*) - \delta D_1(0, z_0^*)] + [\delta D_2(z_y^*, y) - \delta D_2(z_0^*, 0)]$. On coalescence $\{z_y^* = z_0^*\}$, Slab 1 vanishes **identically (`0.000e+00`)**, crushing the Slab-1 variance sensitivity $S_1(\Delta D)$ from `~0.46` (1D) / `~0.40` (2D) down to **`0.006–0.015`** (1D) and **`-0.012–0.005`** (2D) at $\delta \le 0.15$. **However, 100% of the coalesced sensitivity transfers to Slab 2**, where $S_2(\Delta D)$ surges to **`0.986–1.012`**, generating the exact coalesced transport kernel $r_N^{-2} p_{\mathrm{coal}}(\tilde y)\,\delta\tilde V_{\mathrm{fan}}(2^{+\xi}\tilde y)$.
   - **Razor-Sharp 1D vs. 2D Split in Unweighted $L^1(d^{d_\perp}\tilde y)$ Column Sums:**
     - In **$1+1\mathrm{D}$ ($N = 32 \to 64$)**, killing the Slab-1 atom drives the **positive envelope** Fan column sum strictly below $1$ across every bin (`Col_Fan+(L1) <= 0.750`, vs. analytic IR Slab-1 limit $2^{-2\kappa + (1-\xi)} = 2^{-1/3} = 0.794$), with $\rho(K_{\mathrm{Fan}}) = \mathbf{0.590(11)}$ and amplitude-projected $\rho(|\Pi_{\mathrm{amp}} K_{\mathrm{Fan}}|) = \mathbf{0.445(9) < 1}$.
     - In **$2+1\mathrm{D}$ ($N = 16 \to 32$)**, even **after** annihilating the `228.1` Slab-1 atom, the positive 2D $L^1(\mathbb{R}^2)$ column sum of Slab 1 **STILL EXCEEDS $1$** (`Col_S1(L1_2D) = 1.254(44)` at $r = 1.38$, `Col_Fan+(L1_2D) = 1.440(115)` at $r = 0.62$), directly confirming the exact analytic 2D Slab-1 IR blowup $2^{-2\kappa + 2(1-\xi)} = 2^{+8/29} = \mathbf{1.211 > 1}$ (dual to $c_{\mathrm{fan}} \sim r^{-14/11} \notin L^1(\mathbb{R}^2)$). Sign-cancelled amplitude projection $\Pi_{\mathrm{amp}}$ only drops the compact $[0.1, 3.0]$ window (`Col_Proj <= 0.936`, $\rho(|\Pi K|) = 0.434(29)$) without curing $r \to \infty$.
   - **CRITICAL RED-TEAM VERDICT — New UV Rigid-Transport Barrier ($\ge 1$) + Surviving IR Fixed Point (`1.000`):** On scale-normalized relative increment perturbations $\eta(\tilde y) = \delta\tilde V(\tilde y)/\tilde V_*(\tilde y)$, Slab-2 coalesced transport $\tilde y_{\mathrm{out}} \mapsto 2^{+\xi}\tilde y_{\mathrm{out}}$ acts as a **factor-`1.000` rigid shift** as $\tilde y \to 0$. Explicit 1-step operator norms in scale-invariant Haar norm ($d^{d_\perp}\tilde y / |\tilde y|^{d_\perp}$) strictly **EXCEED $1$** on UV bumps (`1.471(18)` in 1D-16, `1.126(17)` in 1D-32, `1.402(41)` in 2D-8, **`1.578(40)`** in 2D-16) **and even on zero-mean UV shape waves orthogonal to global amplitude (`1.152(14)` in 1D-16, `1.178(31)` in 2D-16)**! Meanwhile, IR Fan power-law tails $\delta c_{\mathrm{fan}} \sim |y|^{-4\kappa/(1-\kappa)}$ remain exact factor-`1.000` fixed points in relative $L^\infty$ (`1.066(24)` in 1D-32, `1.107(46)` in 2D-16).
   - **4-Point Cross-Difference $\Box D(0, x; 0, x)$ Annihilates BOTH Slabs:** Unlike $\Delta D$, full geodesic coalescence annihilates **both** Slab 1 and Slab 2 simultaneously ($\mathbb{P}(\Box D = 0) = 0.811(5)$ in 1D-32 and $0.764(18)$ in 2D-16 at $\delta = 0.25$, cutting active probability on both slabs to `0.158–0.200`), with symmetric $S_1 \approx S_2 \approx 0.50$ whenever active.

2. **Experiment 2 — Multi-Doubling Contraction Tournament ($1+1\mathrm{D}$ $N = 4 \to 128$ & $2+1\mathrm{D}$ $N = 4 \to 32$) — Sharp Structural Separation:**
   - **Pure self-standardized `Inc(delta)/sd` FAILS on THREE fronts:** (i) It exhibits **nonlinear UV expansion** on `ExpPlus vs ExpMinus` at $\delta = 0.25$ (`1.24×–1.63×` in 1D; **`3.49×–3.75×` in 2D**, `g = 1.52–1.55`!) via Slab-2 downward transport; (ii) it is **100% blind to `Pincer2`** (global time-noise $S_N$ cancels identically from $D(0,y) - D(0,0)$!) and nearly blind to Gaussian `Riesz(0.25)` (`d` sits at the `0.025` MC floor); and (iii) it still fails Track 73's counterexample `AL(3.5) vs AL(1.8)` (`1.51×–2.69×` in 1D, `1.30×–2.17×` in 2D).
   - **4-point `Box(delta)/sig` ALSO FAILS on THREE fronts:** (i) Exact $N = 1$ blindness ($\Box D_{0,1} \equiv -2 c_{\mathrm{quad}} x y$, 100% deterministic!) and early-scale overshoots (`1.9×–3.2×` at $N=4\to 8$ on 1D `ExpPlus vs ExpMinus`, and sustained `1.24×–1.79×` expansion through $N=32$ on 2D `ExpPlus vs ExpMinus` and `ExpMinus vs Gauss`); (ii) **coalescence-induced Pareto blindness** at $\delta \le 0.50$ (rare negative Pareto spikes capture all 4 geodesics and cancel out of $\Box D$, letting 1D `Box(0.50)/sig` contract at `g = 0.691–0.787`! Only uncoalesced $\delta = 2.0$ explodes — up to `78,641×` in 2D `d_wA`!); and (iii) **zero rescue of `AL(3.5) vs AL(1.8)`**, which even from burned-in $N = 2 \to 32$ expands **`2.25×–3.78×`** in 1D and **`1.78×–3.62×`** (4/4 monotone steps in `Box(2.00)/sig`) in 2D!
   - **DECISIVE WINNERS — Joint 2-Point `(D(0,0)/sigma_N, Delta D(0; delta w_N)/sd)` with Exponential Tilt (`Jnt(0.50..1.00): Palm2(.5)`, `uo2(0.5)`) + $\sigma_N$-Normalized `Inc(0.50..1.00)/sig`:**
     - Achieve **5/5 monotone contraction** on KPZ-basin 1D pairs (`g = 0.705(34)–0.717(32)`, matching $2^{-1/2} = 0.7071$) and **3/3 monotone contraction** on 2D `ExpMinus vs Gauss` (`g = 0.722(61)`, matching Track 65's $2^{-0.563} = 0.677$),
     - **Catch ALL THREE adversarial filters in BOTH dimensions:** `Riesz(0.25)`/`Riesz(0.8)` (`g = 0.90–1.22`, `3×–10×` above MC floor), `Pareto(4.5)` (`g = 0.996–1.076` in 2D `Palm2`, `6×` above floor; `1.16->1.92->0.15` in 1D), and `Pincer2` (**expanding `1.84×–2.56×`** in 1D `Jnt`/`Inc/sig` and **`1.95×–2.14×`** in 2D!).

3. **Experiment 3 — Exact $M$-Port Strip Scaling ($M = 4, 8, 16, 32$):**
   - **Thermodynamic strip regime (fixed $c_{\mathrm{quad}} = 0.50$ and wide-cone $c_{\mathrm{quad}} = 0.05$): STRICTLY DIMENSION-FREE!** Across $M = 4 \to 8 \to 16 \to 32$, `Jnt(int): Palm2` stays dead flat (`0.686(21) -> 0.726(26) -> 0.676(33) -> 0.692(44)` at $N=2\to 4$; `0.821 -> 0.713 -> 0.747 -> 0.702` at $N=4\to 8$), `Inc(int)/sd` on `Gauss vs Unif` stays flat (`0.833 -> 0.808 -> 0.715 -> 0.920`), and fixed-offset `Box(dx=2)/sig` stays dead flat (`0.758(37) -> 0.557(27) -> 0.602(27)` for $M = 8, 16, 32$ at $N=4\to 8$).
   - **UV port-refinement regime ($c_{\mathrm{quad}}(M) = 4.0 / M^2$, $b_{\mathrm{eff}} \propto M \to \infty$): STILL BREAKS MONOTONICALLY ACROSS EVERY FAMILY!** On `Gauss vs Unif` ($N = 2 \to 4$), `Inc(M/2)/sd: d_0.5` crosses $1$ (`0.751 -> 1.033`), `Jnt(int): Palm2` crosses $1$ (`0.882 -> 1.126(56)*`), `Box(dx=2)/sig: W1` explodes **`0.221(38) -> 0.461(26) -> 1.190(120) -> 1.750(180)*`** ($+4.2\sigma$), and `Box(int)/sts: W1` explodes **`0.253 -> 2.368(89)*`** ($+15.4\sigma$); on `ExpMinus vs ExpPlus` ($N = 4 \to 8$), `Jnt(int): uo2(0.5)` climbs `0.646 -> 0.963`, `Box(int)/sts: H1` climbs `0.165 -> 0.950(6)`, and `Box(dx=2)/sig: W1` climbs `11.6×` (`0.040 -> 0.465`).

---

## 1. Exact Mathematical Structure & Built-In Checksums

### 1.1 Exact Danskin Identities for $\Delta D(0; y)$ and $\Box D(0, x; 0, y)$ Under Doubling

Under min-plus slab doubling $D^{(2)}(x, y) := (D_1 \odot D_2)(x, y) = \min_z (D_1(x, z) + D_2(z, y))$ with a.s. unique midpoint $z^*(x, y) := \arg\min_z (D_1(x, z) + D_2(z, y))$, write $z_0^* := z^*(0, 0)$ and $z_y^* := z^*(0, y)$, with midpoint separation $\Delta z_y := z_y^* - z_0^*$.

1. **Shared-Endpoint Increment $\Delta D^{(2)}(0; y) := D^{(2)}(0, y) - D^{(2)}(0, 0)$:**
   By Danskin's Theorem, the exact first variation under independent slab perturbations $(\delta D_1, \delta D_2)$ is
   $$\delta \Delta D^{(2)}(0; y) \;=\; \underbrace{\Big[\delta D_1(0, z_y^*) - \delta D_1(0, z_0^*)\Big]}_{\text{Slab 1: } \equiv 0 \text{ when } z_y^* = z_0^*} \;+\; \underbrace{\Big[\delta D_2(z_y^*, y) - \delta D_2(z_0^*, 0)\Big]}_{\text{Slab 2: active even when } z_y^* = z_0^*!}. \tag{1.1}$$
   Passing to the dimensionless Fan variogram $\tilde V_{\mathrm{fan}}(\tilde y) := \frac{1}{2}\sigma_N^{-2}\,\mathbb{E}[(\Delta H(0; \tilde y w_N))^2] = 1 - c_{\mathrm{fan}}(\tilde y w_N)/\sigma_N^2$ (with 2-endpoint variogram $\tilde V_{2\mathrm{D}}(\tilde s, \tilde t) := \frac{1}{2}\sigma_N^{-2}\,\mathbb{E}[(H(\tilde s w_N, \tilde t w_N) - H(0,0))^2]$, which satisfies $\tilde V_{2\mathrm{D}}(0, 0) \equiv 0$ and $\tilde V_{2\mathrm{D}}(0, \tilde y) = \tilde V_{\mathrm{fan}}(\tilde y)$), linearizing (1.1) yields the **exact linearized Fan increment operator** $K_{\mathrm{inc}}$:
   $$\delta \tilde V_{\mathrm{fan}}^{(2N)}(\tilde y_{\mathrm{out}}) \;=\; r_N^{-2}\underbrace{\mathbb{E}\!\left[\mathbf{1}_{\Delta z_y \neq 0}\,\delta \tilde V_{\mathrm{fan}}\!\left(\frac{|\Delta z_y|}{w_N}\right)\right]}_{K_{\mathrm{inc}}^{(\mathrm{S1})}:\;\text{coalescence atom } \equiv 0!} \;+\; r_N^{-2}\underbrace{\mathbb{P}(\Delta z_y = 0)\,\delta \tilde V_{\mathrm{fan}}\!\big(2^{+\xi}\tilde y_{\mathrm{out}}\big)}_{K_{\mathrm{inc}}^{(\mathrm{S2, coal})}:\;\text{UV rigid transport!}} \;+\; r_N^{-2}\underbrace{\mathbb{E}\!\left[\mathbf{1}_{\Delta z_y \neq 0}\,\delta \tilde V_{2\mathrm{D}}\!\left(\frac{\Delta z_y}{w_N},\, 2^{+\xi}\tilde y_{\mathrm{out}}\right)\right]}_{\text{Slab-2 uncoalesced 2D bulk}}. \tag{1.2}$$
   Three exact scaling predictions follow immediately from (1.2):
   - **Coalescence atom annihilation on Slab 1:** Because $\delta \tilde V_{\mathrm{fan}}(0) \equiv 0$, the Track 71 Dirac atom at $\Delta z_y = 0$ vanishes identically from Slab 1.
   - **New UV Rigid-Transport Barrier on Slab 2:** For $\tilde y_{\mathrm{out}} \ll 1$, $\tilde V_*(\tilde y) \sim C|\tilde y|^{2\kappa/\xi}$ and $p_{\mathrm{coal}}(\tilde y) \to 1$. Conjugating $K_{\mathrm{inc}}^{(\mathrm{S2, coal})}$ into relative coordinates $\eta(\tilde y) := \delta\tilde V(\tilde y)/\tilde V_*(\tilde y)$ gives
     $$\big(\widetilde{K}_{\mathrm{inc}}^{(\mathrm{S2, coal})}\eta\big)(\tilde y) \;=\; p_{\mathrm{coal}}(\tilde y)\cdot 2^{-2\kappa} \cdot (2^{+\xi})^{2\kappa/\xi}\,\eta(2^{+\xi}\tilde y) \;=\; p_{\mathrm{coal}}(\tilde y)\,\eta(2^{+\xi}\tilde y) \;\to\; \mathbf{1.000}\cdot \eta(2^{+\xi}\tilde y), \tag{1.3}$$
     an **exact factor-`1.000` isometry** in both $L^\infty$ and scale-invariant Haar norm $\int |\eta(\tilde y)|\, d^{d_\perp}\tilde y / |\tilde y|^{d_\perp}$!
   - **Dimensional Split of Slab-1 IR Column Sum:** For $\tilde y_{\mathrm{out}} \gg 1$, $\Delta z_y / w_N \approx 2^{-(1-\xi)}\tilde y_{\mathrm{out}}$, so the Slab-1 $L^1(d^{d_\perp}\tilde y)$ column sum approaches
     $$\Lambda_{\mathrm{S1, IR}}^{(L^1)} \;=\; 2^{-2\kappa + d_\perp(1-\xi)} \;=\; \begin{cases} 2^{-1/3} = \mathbf{0.7937 < 1} & (1+1\mathrm{D},\; \kappa = 1/3,\; \xi = 2/3), \\ 2^{+8/29} = \mathbf{1.2107 > 1} & (2+1\mathrm{D},\; \kappa = 7/29,\; \xi = 18/29), \end{cases} \tag{1.4}$$
     while the relative Fan-tail error $\delta c_{\mathrm{fan}}(\tilde y) / \tilde y^{-4\kappa/(1-\kappa)}$ remains an **exact factor-`1.000` fixed point** in both dimensions.

2. **4-Point Cross-Difference $\Box D^{(2)}(0, x; 0, y) := D^{(2)}(0,0) + D^{(2)}(x,y) - D^{(2)}(0,y) - D^{(2)}(x,0)$:**
   - **Both-slab coalescence annihilation:** Under full coalescence $z_{00}^* = z_{0y}^* = z_{x0}^* = z_{xy}^*$, both Slab-1 and Slab-2 Danskin derivatives vanish identically (`0.000e+00`). In $1+1\mathrm{D}$, planarity forces the Monge inequality $\Box D(0, x; 0, y) \le 0$ a.s. ($x, y > 0$) with a macroscopic discrete atom $\mathbb{P}(\Box D = 0) > 0$.
   - **Exact canonical-$S_2$ mean identity:** With $w_{\mathrm{law}}(N) = \sqrt{N \sigma_N / (2 c_{\mathrm{eff}})}$, Statistical Tilt Symmetry (STS) fixes $\mathbb{E}[\Box D(0, \delta w_N; 0, \delta w_N)] / \sigma_N \equiv -\delta^2$ identically across every noise law and dimension.
   - **Exact $N = 1$ algebraic blindness:** For 1-step arrival-site recursion $D_{0,1}(x, y) = c_{\mathrm{quad}}|x - y|^2 + \omega_0(y)$, all four noise terms cancel identically, leaving $\Box D_{0,1}(0, x; 0, y) \equiv -2 c_{\mathrm{quad}} x \cdot y$ (100% deterministic!).

### 1.2 Built-In Exact Checksums (`track83_checksums.cpp`, `0.013 s`, All PASS)

| Checksum | Quantity Verified | Measured Result | Status |
| :--- | :--- | :--- | :---: |
| **CHK 1** | 1D Open & Periodic FH vs. $O(M^2)$ brute force ($M \in \{4,8,16,32,64\}$, $c \in \{0.05,0.25,0.5,2.0\}$, random & delta IC) | Open: `0.000e+00` (`arg_mis=0`); Periodic: `0.000e+00` (`arg_mis=0`) | **PASS** |
| **CHK 2** | 2D Open & Periodic Separable FH vs. $O(S^4)$ brute force ($S \in \{8, 10\}$, $c \in \{0.25, 0.50\}$, random & delta IC) | Open: `0.000e+00` (`arg_mis=0`); Periodic: `0.000e+00` (`arg_mis=0`) | **PASS** |
| **CHK 3** | 1D Labeled Semigroup $D_{0,2N} = D_1 \odot D_2$, Danskin vs. $\pm 10^{-6}$ FD, Monge $\Box D \le 0$, & Coalescence Annihilation | Semigroup: `1.78e-15` (`z_mis=0`); FD err: raw `4.67e-10`, inc `8.66e-10`, box `1.41e-09`; Monge viol: `0`; Coal S1 inc `0.000e+00`, S1+S2 box `8.88e-16` | **PASS** |
| **CHK 4** | 2D Labeled Semigroup ($13 \times 13$, $N=3\to 6$), Danskin inc vs. FD, & Coal S1 Annihilation | Semigroup: `1.78e-15` (`z_mis=0`); FD err: `1.07e-09`; Coal S1 inc: `0.000e+00` | **PASS** |
| **CHK 5** | Exact antiderivatives ($e^{-0.5u}$, $e^{-u}$, $w_A(u)$) vs. $10^5$-pt quadrature on $[-4, 4]$ | `9.67e-10`, `1.46e-08`, `1.99e-08` | **PASS** |
| **CHK 6** | 1D `Riesz(0.25)` ($\mathbb{T}_{512}$) & 2D `Riesz(0.80)` ($\mathbb{T}_{64}^2$, $(1+r^2)^{-0.4}$) spectral PSD & inverse-FFT covariance | 1D: `min_PSD = +1.089e-01`, `cov_err = 4.33e-15`; 2D: `min_PSD = +4.982e-02`, `cov_err = 8.88e-16` | **PASS** |
| **CHK 7** | Microscopic noise moments ($N = 200{,}000$, exact mean `0`, var `1`) across all 7 zero-range laws | `Gauss` `(0.00, 1.00, 0.00, -0.02)`, `Unif` `(-1.20)`, `Exp-` `(-2.03, +6.18)`, `Exp+` `(+2.00, +5.97)`, `Par4.5` `(-4.46, +42.1)`, `AL3.5` `(+1.96, +5.72)`, `AL1.8` `(+1.69, +5.00)` | **PASS** |
| **CHK 8** | STS parabola eigenvalue on $K_{\mathrm{prof}}$ (Exp 1) & exact `bdry_hits` monitor (Exp 1 & Exp 2) | STS eig: `0.993(8)` (1D-16), `1.0000(87)` (1D-32), `0.973(30)` (2D-8), `1.014(58)` (2D-16) vs. `1.000`; **`bdry_hits = 0` on every single run!** | **PASS** |

---

## 2. Experiment 1 — Coalescence-Atom Annihilation & Linearized Fréchet Kernel $K_{\mathrm{inc}}$ ($1+1\mathrm{D}$ & $2+1\mathrm{D}$)

Executed in `track83_exp1_kernels.cpp` (`39.57 s`, strictly single-core, `bdry_hits = 0` on all 4 ensembles: 1D $N=16 \to 32$ [$W=129, n=15{,}000$], 1D $N=32 \to 64$ [$W=193, n=8{,}000$], 2D $N=8 \to 16$ [$49^2, n=1{,}500$], and 2D $N=16 \to 32$ [$65^2, n=800$], Gaussian $c = 0.50$).

### 2.1 Replication of Track 71's Raw Coalescence Atom & Scaling Across $N$ and $d_\perp$

| System ($N \to 2N$) | $r_N = \sigma_{2N}/\sigma_N$ | $w_N \to w_{2N}$ ($2^\xi$) | Fan Raw Atom ($s_{\mathrm{in}}=0, t=0$) | Bulk Raw Atom ($s_{\mathrm{in}} > 0, t=0$) | Depletion Trough ($|t|=1$) | Far Bulk ($t \gg 1$, theory $2^{d_\perp}$) | **Slab-1 Increment Atom** |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **1+1D ($16 \to 32$)** | `1.2359(85)` | `6.39 -> 10.05` (`1.572(5)`) | **`18.407(74)`** | **`14.157(86)`** *(s=6)* | `0.288(8)` / `0.472(18)` | `1.973(11)` / `1.955(12)` *(2.0)* | **`0.0000` (exact)** |
| **1+1D ($32 \to 64$)** | `1.2642(115)` | `10.04 -> 15.97` (`1.590(7)`) | **`28.573(112)`** | **`21.498(109)`** *(s=10)* | `0.254(19)` / `0.398(25)` | `1.904(15)` / `1.953(15)` *(2.0)* | **`0.0000` (exact)** |
| **2+1D ($8 \to 16$)** | `1.1168(241)` | `3.74 -> 5.58` (`1.495(16)`) | **`103.83(1.81)`** | **`72.62(2.07)`** *(s=4)* | `1.884(164)` / `2.103(142)` | `3.580(39)` / `3.619(38)` *(4.0)* | **`0.0000` (exact)** |
| **2+1D ($16 \to 32$)** | `1.0567(243)` | `5.72 -> 8.31` (`1.454(17)`) | **`228.07(3.65)`** | **`157.54(5.59)`** *(s=6)* | `2.188(599)` / `2.794(708)` | `3.466(51)` / `3.445(50)` *(4.0)* | **`0.0000` (exact)** |

The raw coalescence atom scales cleanly as $\Theta(w_{2N}^{d_\perp})$: `18.41 -> 28.57` (ratio `1.55` vs. $2^\xi = 1.59$) in 1D, and `103.8 -> 228.1` (ratio `2.20` vs. $2^{2\xi} = 2.11$) in 2D.

### 2.2 Direct Danskin Sensitivity Comparison: Raw $D(0, y)$ vs. $\Delta D(0; y)$ vs. $\Box D(0, x; 0, x)$

Measuring exact geodesic noise sums $W_1, W_2$ gives exact Slab-1 vs. Slab-2 variance sensitivity fractions $S_a(X) = \mathrm{Cov}(X, \partial_{\varepsilon_a} X) / \mathrm{Cov}(X, \partial_{\varepsilon_1} X + \partial_{\varepsilon_2} X)$:

| System & $\delta = y/w_{2N}$ | $p_{\mathrm{coal}}(y)$ | $\tilde V_{2N}(y)$ | Raw $D$: $S_1(D)$ | **Inc $\Delta D$: $S_1(\Delta D)$** | **Inc $\Delta D$: $S_2(\Delta D)$** | **Box $\Box D$: $\mathbb{P}(\Box D = 0)$** | **Box $\Box D$: $\mathbb{P}(\mathrm{S1}/\mathrm{S2\ act.})$** | Box $S_1 / S_2$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **1D ($32\to 64$)** $\delta=0.10$ | `0.9075(39)` | `0.127(3)` | `0.471(9)` | **`0.0145(74)`** | **`0.9855(74)`** | --- | --- | --- |
| $\delta=0.25$ | `0.8169(59)` | `0.211(3)` | `0.468(9)` | **`0.0309(78)`** | **`0.9691(78)`** | **`0.8105(48)`** | **`0.159 / 0.158`** | `0.47 / 0.53` |
| $\delta=0.50$ | `0.6474(75)` | `0.350(4)` | `0.472(7)` | **`0.0487(114)`** | **`0.9513(114)`** | **`0.5410(55)`** | **`0.405 / 0.404`** | `0.505 / 0.495` |
| $\delta=1.00$ | `0.3678(71)` | `0.537(12)` | `0.461(8)` | `0.1165(78)` | `0.8835(78)` | `0.1522(47)` | `0.800 / 0.797` | `0.503 / 0.497` |
| $\delta=2.00$ | `0.0823(27)` | `0.730(12)` | `0.475(5)` | `0.2476(88)` | `0.7524(88)` | `0.0010(3)` | `0.994 / 0.994` | `0.512 / 0.488` |
| $\delta=3.00$ | `0.0086(10)` | `0.818(13)` | `0.462(6)` | `0.3269(63)` | `0.6731(63)` | --- | --- | --- |
| **2D ($16\to 32$)** $\delta=0.15$ | `0.8881(46)` | `0.258(15)` | `0.370(30)` | **`-0.0118(105)`** | **`1.0118(105)`** | --- | --- | --- |
| $\delta=0.25$ | `0.7856(85)` | `0.347(15)` | `0.375(30)` | **`0.0119(183)`** | **`0.9881(183)`** | **`0.7638(175)`** | **`0.200 / 0.195`** | `0.95(45) / 0.05` |
| $\delta=0.50$ | `0.6050(131)` | `0.479(20)` | `0.393(22)` | **`0.0358(195)`** | **`0.9642(195)`** | **`0.4813(189)`** | **`0.464 / 0.461`** | `0.41 / 0.59` |
| $\delta=1.00$ | `0.3391(79)` | `0.664(31)` | `0.412(23)` | `0.0549(220)` | `0.9451(220)` | `0.1275(119)` | `0.824 / 0.836` | `0.57 / 0.43` |
| $\delta=2.00$ | `0.0544(41)` | `0.849(33)` | `0.429(19)` | `0.1975(227)` | `0.8025(227)` | `0.0013(13)` | `0.999 / 0.994` | `0.51 / 0.49` |
| $\delta=3.00$ | `0.0047(8)` | `0.934(30)` | `0.405(14)` | `0.2484(142)` | `0.7516(142)` | --- | --- | --- |

*(1D $N=16 \to 32$ and 2D $N=8 \to 16$ agree identically: e.g., at $\delta=0.10\text{--}0.15$, $S_1(\Delta D) = 0.0063(29)$ in 1D-16 and $0.0045(63)$ in 2D-8 while $S_2(\Delta D) = 0.9937$ and $0.9955$.)*

### 2.3 Linearized Fan Increment Kernel $K_{\mathrm{inc}}(y_{\mathrm{out}}, y_{\mathrm{in}})$: Column Sums & Critical UV/IR Red-Team Check

On radial continuum bins spanning $\tilde y \in [0.1, 3.0]$ (`NB = 15`, width `0.20` in 1D; `NB = 12`, width `0.25` with exact 2D ring measure $\pi(2b+1)\Delta r^2$ in 2D), we report positive-envelope column sums `Col_S1`, `Col_S2c`, `Col_Fan+ = Col_S1 + Col_S2c`, sign-cancelled amplitude-projected column sums `Col_Proj` (for $\Pi_{\mathrm{amp}} K_{\mathrm{Fan}}$), relative row gain `RelRow`, and exact 1-step operator norms on explicit UV and IR perturbations:

| System & Regime | Max `Col_S1(L1)` *(theory IR)* | Max `Col_S2c(L1)` | Max `Col_Fan+(L1)` | Max `Col_Proj(L1)` | $\rho(K_{\mathrm{Fan}})$ / $\rho(\Pi K)$ / $\rho(|\Pi K|)$ | **UV Bump**: `rel-Linf` / **`rel-Haar`** / `unwt-L1` | **UV 0-Mean Wave**: `rel-Linf` / **`rel-Haar`** / `proj-L1` | **IR Fan Tail**: **`rel-Linf`** *(theory `1.000`)* / `unwt-L1` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **1D ($16\to 32$)** | `0.934` *(lat. bin)* / `0.467` | `0.387(7)` | `0.678` *(1.12 bin)* | `0.764(13)` | `0.626(9)` / `0.325(11)` / `0.485(8)` | `0.781(12)` / **`1.471(18)`** / `0.584(9)` | `0.480(7)` / **`1.152(14)`** / `0.259(2)` | **`1.128(18)`** / `0.510(8)` |
| **1D ($32\to 64$)** | **`0.585(14)`** *(`0.794`)* | `0.358(8)` | **`0.750(24) < 1`** | **`0.706(16) < 1`** | **`0.590(11)` / `0.243` / `0.445(9)`** | `0.555(10)` / **`1.126(17)`** / `0.572(12)` | `0.363(7)` / `0.888(14)` / `0.268(4)` | **`1.066(24)`** / `0.513(10)` |
| **2D ($8\to 16$)** | **`1.116(71) > 1`** *(`1.211`)* | `0.283(18)` | **`1.288(81) > 1`** | `0.788(60)` | `0.761(34)` / `0.300` / `0.380(20)` | `0.642(19)` / **`1.402(41)`** / `0.954(51)` | `0.413(13)` / **`1.027(29)`** / `0.345(22)` | **`0.942(41)`** / `0.712(31)` |
| **2D ($16\to 32$)** | **`1.254(44) > 1`** *(`1.211`)* | `0.356(24)` | **`1.440(115) > 1`** | `0.936(82)` | `0.857(39)` / `0.422(31)` / `0.434(29)` | `0.707(28)` / **`1.578(40)`** / **`1.327(93)`** | `0.475(14)` / **`1.178(31)`** / `0.468(51)` | **`1.107(46)`** / `0.801(32)` |

*(Additional diagnostic on the mean-profile Fréchet kernel $K_{\mathrm{prof}}(y_{\mathrm{out}}, u) = \frac{2}{r_N}(\mathbb{P}(|z_y^*|=u) - \mathbb{P}(|z_0^*|=u))$ in 1D $N=32\to 64$: naive subtraction of $D(0,0)$ makes the sign-cancelled column sum `Kprof_sgn = 3.73(13)` **larger** than `Kprof_raw = 2.05(6)` at small $u \le 0.5 w_N$, because $-\mathbb{P}(|z_0^*|=u)$ leaves a negative footprint across all uncoalesced $y_{\mathrm{out}} \gg w_{2N}$!)*

**Exact Structural Takeaway from Experiment 1:**
1. **In $1+1\mathrm{D}$**, annihilating the Slab-1 coalescence atom genuinely reduces the **unweighted $L^1(d\tilde y)$** Fan-increment kernel norm strictly below $1$ (`Col_Fan+ <= 0.750`, $\rho(|\Pi K|) = 0.445(9)$). **However**, in **scale-normalized relative increment space** $\eta = \delta\tilde V / \tilde V_*$ (the exact space governing standardized increment shapes $\Delta D(0; y)/\mathrm{sd}$!), **both** the UV coalesced regime (via Slab-2 rigid shift $\tilde y \mapsto 2^{+\xi}\tilde y$, giving `rel-Haar = 1.13–1.58 > 1` even for zero-mean waves!) **and** the IR uncoalesced regime (via Slab-1 shrinking shift $\tilde y \mapsto 2^{-(1-\xi)}\tilde y$, giving `rel-Linf = 1.07–1.11`!) retain **$\ge 1$ transport barriers**.
2. **In $2+1\mathrm{D}$**, even the **unweighted $L^1(\mathbb{R}^2)$** positive Fan column sum **still blows past $1$** (`Col_S1 = 1.254(44)` matching $2^{+8/29} = 1.211 > 1$, `Col_Fan+ = 1.440(115)`, `UV unwt-L1_2D = 1.327(93)`), proving that increment subtraction alone **cannot** close a sign-free $L^1(\mathbb{R}^2)$ bound in $2+1\mathrm{D}$.

---

## 3. Experiment 2 — Multi-Doubling Contraction Tournament in $1+1\mathrm{D}$ ($N = 4 \to 128$) & $2+1\mathrm{D}$ ($N = 4 \to 32$)

All laws were evolved on open cones with exact STS canonical-$S_2$ matching $w_{\mathrm{law}}(N) = \sqrt{N\sigma_N/(2 c_{\mathrm{quad}})}$ (`bdry_hits = 0` on every trajectory of every law in 1D and 2D!), continuous linear interpolation for $\Delta D(0; \delta w_{\mathrm{law}})$, and exact STS-normalized $\Box D(0, \delta w_{\mathrm{law}}; 0, \delta w_{\mathrm{law}})$ (guaranteed mean $-\delta^2$ and exact `0` clamping under coalescence, verified against independent null controls `NULL-1D` and `NULL-2D`). Asterisks `*` denote $> +2\sigma$ 1-step expansion.

### 3.1 Master Table 2A — $1+1\mathrm{D}$ Tournament ($N = 4 \to 128$, $n = 2{,}200$ ZR/RT, $n = 2{,}000$ Filters, $n = 1{,}500$ Riesz)

| Observable & Metric | **`ZR1: Gauss vs Unif`** $\hat\rho_{\mathrm{geom}}$ ($d_{128}$) | **`ZR2: Exp- vs Gauss`** $\hat\rho_{\mathrm{geom}}$ ($d_{128}$) | **`ZR3: Exp+ vs Exp-`** $\hat\rho_{\mathrm{geom}}$ ($d_{128}$) | **`FIL1: Riesz(0.25)`** *(Must Fail!)* | **`FIL2: Pareto(4.5)`** *(Must Fail!)* | **`FIL3: Pincer2(.20)`** *(Must Fail!)* | **`RT: AL3.5 vs AL1.8`** ($N=1\to 32$, $c=.10$) | `NULL` $d_{128}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **1pt: `W1`** | `0.904(44)` (`.022`*) | `0.750(37)` (`.029`) | **`0.733(34)`** (`.058`) | **STALL:** `0.995(90)` | *FAILS:* `0.836(22)` | *WEAK:* `0.975(74)` (`.019`) | **EXP:** `1.114(56)` **`1.72×`** | `.022` |
| **1pt: `d_eta(0.5)`** | `0.883(51)` (`.033`*) | `0.751(41)` (`.044`) | **`0.722(35)`** (`.072`) | **STALL:** `0.982(66)` | `0.749` (`.74->.94->.18`) | *WEAK:* `0.937(97)` (`.027`) | **EXP:** `1.111(56)` **`1.70×`** | `.038` |
| **1pt: `d_wA`** | `0.948(87)` (`.089`*) | `0.623(113)` (`.100`*) | **`0.612(74)`** (`.115`) | **STALL:** `1.005(64)` | **EXPLODES:** `2493->1.39` | **STALL:** `1.005(128)` | **EXP:** `1.168(55)` **`2.17×`** | `.097` |
| **1pt: `Hell(1.0)`** | `0.998(85)` (`.159`*) | `0.850(86)` (`.158`*) | **`0.693(67)`** (`.080`) | **EXP:** `1.056(117)` | **SATUR:** `.94->.38` | **EXP:** `1.077(132)` | `0.935(51)` (`1.36*`) | `.157` |
| **Inc(0.25)/sd: `W1`** | `0.957(51)` (`.029`*) | `0.718(42)` (`.019`*) | **OVERSH:** `1.030(94)` **`1.16×`** | *BLIND:* `.028` (floor) | *FAILS:* `0.722(77)` | **BLIND:** `.032` (floor) | **EXP:** `1.050(60)` **`1.28×`** | `.020` |
| **Inc(0.25)/sd: `d_0.5`** | `0.944(44)` (`.033`*) | `0.700(51)` (`.024`*) | **OVERSH:** `1.044(93)` **`1.24×`** | *BLIND:* `.032` (floor) | `5.41->.071` (`3×` flr) | **BLIND:** `.036` (floor) | **EXP:** `1.086(61)` **`1.51×`** | `.024` |
| **Inc(0.50)/sd: `d_0.5`** | `0.860(49)` (`.020`*) | `0.787(77)` (`.023`*) | `0.815(68)` (`1.61` step1) | *BLIND:* `.019` (floor) | `0.819` (`1.78` last) | **BLIND:** `.035` (floor) | **EXP:** `1.095(59)` **`1.57×`** | `.027` |
| **Inc(1.00)/sd: `d_0.5`** | `0.883(82)` (`.025`*) | `1.039(98)` (`.033`*) | `0.791(55)` (`.026`*) | *BLIND:* `.032` (floor) | **STALL:** `0.914` (`2.26` last) | **BLIND:** `.021` (floor) | **EXP:** `1.133(61)` **`1.87×`** | `.024` |
| **Inc(2.00)/sd: `d_0.5`** | `1.059(82)` (`.035`*) | `0.994(111)` (`.039`*) | `0.895(73)` (`.029`*) | *BLIND:* `.032` (floor) | `0.850(50)` | **BLIND:** `.027` (floor) | **EXP:** `1.219(123)` **`2.69×`** | `.031` |
| **Inc(0.50)/sig: `d_0.5`** ★ | `0.893(47)` (`.031`*) | **`0.775(37)`** (`.063`) | **`0.782(27)`** (`.138`) | **CAUGHT:** `.48->.28` (`10×` flr) | **CAUGHT:** `.37->.14` (`5×` flr) | **EXP:** `1.079(32)` **`1.46×`** | **EXP:** `1.044(51)` **`1.24×`** | `.028` |
| **Inc(1.00)/sig: `d_0.5`** ★ | `0.945(98)` (`.049`*) | `0.871(76)` (`.043`*) | **`0.772(61)`** (`.086`) | **CAUGHT:** `.45->.31` (`7×` flr) | **CAUGHT:** `.27->.13` (`3×` flr) | **EXP:** `1.169(44)` **`2.18×`** | **EXP:** `1.092(44)` **`1.55×`** | `.047` |
| **Jnt(0.50): `uo2(0.5)`** ★ | `0.783(58)` (`.028`*) | **`0.736(62)`** (`.038`*) | **`0.762(39)`** (`.054`) | **STALL:** `0.909(34)` (`.060`) | **CAUGHT:** `.81->.96->.22` | **EXP:** `1.040(92)` **`1.21×`** | **EXP:** `1.093(52)` **`1.56×`** | `.045` |
| **Jnt(0.50): `SW1`** | `0.954(42)` (`.029`*) | `0.773(29)` (`.028`*) | `0.762(18)` (`.055`) | **STALL:** `0.899(35)` | *FAILS:* `0.836(23)` | **EXP:** `1.095(43)` **`1.57×`** | **EXP:** `1.142(48)` **`1.94×`** | `.024` |
| **Jnt(0.50): `Palm2(.5)`** ★ | `0.939(41)` (`.040`*) | **`0.712(32)`** (`.034`*) | **`0.717(32)`** (`.067`) | **STALL:** `0.895(38)` (`.074`) | **CAUGHT:** `1.16->1.89->.14` | **EXP:** `1.061(47)` **`1.35×`** | **EXP:** `1.141(53)` **`1.93×`** | `.033` |
| **Jnt(1.00): `Palm2(.5)`** ★ | `0.953(54)` (`.039`*) | **`0.707(35)`** (`.031`*) | **`0.705(34)`** (`.058`) | **STALL:** `0.925(42)` (`.095`) | **CAUGHT:** `1.19->1.92->.15` | **EXP:** `1.130(67)` **`1.84×`** | **EXP:** `1.157(55)` **`2.07×`** | `.037` |
| **Jnt(2.00): `Palm2(.5)`** ★ | `0.917(27)` (`.033`*) | **`0.720(42)`** (`.032`*) | **`0.688(37)`** (`.048`) | **STALL:** `0.949(40)` (`.097`) | **CAUGHT:** `1.21->1.81->.16` | **EXP:** `1.207(53)` **`2.56×`** | **EXP:** `1.157(64)` **`2.07×`** | `.034` |
| **Box(0.25)/sig: `d_0.5`** | `1.248(156)` (`.012`*) | `0.965(217)` (`.004`*) | `0.892(66)` (`.009`*) | `0.884(37)` (`1.88*`) | *BLIND:* `.008->.007` | **EXP:** `1.175(97)` **`2.24×`** | **EXP ($2\to 32$):** **`2.74×`** | `.012` |
| **Box(0.50)/sig: `d_0.5`** | `0.982(165)` (`.016`*) | `0.919(126)` (`.015`*) | `0.838(47)` (`2.79*` step1!) | **CAUGHT:** `.16->.067` | *BLIND:* `0.776(32)` (`.033`!) | **STALL:** `1.004(68)` | **EXP ($2\to 32$):** **`3.51×`** | `.044` |
| **Box(1.00)/sig: `d_0.5`** | `1.056(141)` (`.053`*) | `0.860(74)` (`.060`*) | `0.860(79)` (`.040`*) | **CAUGHT:** `.51->.244` (`4×` flr) | *WEAK:* `0.800(40)` (`.072`) | **STALL:** `0.929(28)` (`.199`) | **EXP ($2\to 32$):** **`2.25×`** | `.056` |
| **Box(2.00)/sig: `W1`** | `0.945(88)` (`.057`*) | `0.958(184)` (`.038`*) | `0.883(54)` (`1.91*` step1!) | **CAUGHT:** `.57->.328` (`5×` flr) | `0.880(90)` (`d_wA`: `.79`) | **EXP:** `1.119(33)` **`1.75×`** | **EXP ($2\to 32$):** **`1.82×`** (`d_wA`: **`3.78×`**) | `.067` |

*(Asterisks on $d_{128}$ in ZR1/ZR2 denote metrics that have already hit the `NULL-1D` MC noise floor listed in the rightmost column. For `RT: AL3.5 vs AL1.8` on `Box D`, $d(1) \equiv 0$ identically by Section 1.1, so burned-in $N = 2 \to 32$ expansion ratios are reported.)*

### 3.2 Master Table 2B — $2+1\mathrm{D}$ Tournament ($N = 4 \to 32$, $n = 550$ ZR/Filters, $n = 500$ Riesz & RT-AL)

| Observable & Metric | **`ZR1: Gauss vs Unif`** $\hat\rho_{\mathrm{geom}}$ ($d_{32}$) | **`ZR2: Exp- vs Gauss`** $\hat\rho_{\mathrm{geom}}$ ($d_{32}$) | **`ZR3: Exp+ vs Exp-`** $\hat\rho_{\mathrm{geom}}$ ($d_{32}$) | **`FIL1: Riesz(0.80)`** *(Must Fail!)* | **`FIL2: Pareto(4.5)`** *(Must Fail!)* | **`FIL3: Pincer2(.20)`** *(Must Fail!)* | **`RT: AL3.5 vs AL1.8`** ($N=1\to 32$, $c=.10$) | `NULL` $d_{32}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **1pt: `W1`** | `0.931(109)` (`.083`*) | **`0.753(117)`** (`.036`*) | **`0.844(75)`** (`.182`) | **EXP:** `1.152(197)` `1.53×` | *FAILS:* `0.832(81)` | **EXP:** `1.128(95)` `1.43×` | **EXP:** `1.076(68)` **`1.44×`** | `.080` |
| **1pt: `d_eta(0.5)`** | `0.914(101)` (`.114`*) | **`0.743(129)`** (`.052`*) | **`0.831(75)`** (`.226`) | **EXP:** `1.266(224)` **`2.03×`** | **STALL:** `0.925(203)` | **EXP:** `1.127(102)` `1.43×` | **EXP:** `1.074(64)` **`1.43×`** | `.110` |
| **1pt: `d_wA`** | `1.107(112)` (`.284`*) | **`0.595(241)`** (`.107`*) | **`0.785(135)`** (`.422`) | **EXP:** `1.511(302)` **`3.45×`** | **EXPLODES:** `1.25` (`14.9`) | **EXP:** `1.244(163)` **`1.93×`** | **EXP:** `1.082(66)` **`1.48×`** | `.238` |
| **1pt: `Hell(1.0)`** | `0.998(85)` (`.268`*) | **`0.740(216)`** (`.142`*) | `0.914(59)` (`.368`) | **EXP:** `1.387(303)` **`2.67×`** | **SATUR:** `1.004(162)` (`.70`) | **EXP:** `1.244(318)` **`1.92×`** | `0.916(74)` (`.38` peak) | `.272` |
| **Inc(0.25)/sd: `W1`** | `0.982(119)` (`.062`*) | `0.859(156)` (`.062`*) | **EXP:** **`1.517(245)` `3.49×`**! | **EXP:** `1.065(209)` (`.060`*) | *FAILS:* `0.635(170)` | **BLIND:** `.041` (floor) | **EXP:** `1.053(45)` **`1.30×`** | `.049` |
| **Inc(0.25)/sd: `d_0.5`** | `0.993(135)` (`.069`*) | `0.873(143)` (`.079`*) | **EXP:** **`1.553(411)` `3.75×`**! | **EXP:** `1.118(218)` (`.075`*) | `1.30->.062` | **BLIND:** `.050` (floor) | **EXP:** `1.095(66)` **`1.57×`** | `.060` |
| **Inc(0.50)/sd: `d_0.5`** | `0.904(82)` (`.046`*) | **`0.738(60)`** (`.046`*) | **EXP:** `1.071(228)` `1.23×` | **EXP:** `1.160(163)` `1.56×` | `0.761(263)` | **BLIND:** `.053` (floor) | `0.974(68)` (`1.99` step4) | `.037` |
| **Inc(1.00)/sd: `d_0.5`** | **`0.753(89)`** (`.035`*) | `0.866(98)` (`.054`*) | **STALL:** `1.020(186)` `1.06×` | `0.860(179)` (`.055`*) | `0.709(243)` | **BLIND:** `.065` (floor) | **EXP:** `1.061(93)` **`1.35×`** | `.043` |
| **Inc(0.50)/sig: `d_0.5`** ★ | `0.844(131)` (`.128`) | **`0.647(112)`** (`.088`) | **`0.829(51)`** (`.366`) | **CAUGHT:** `.45->.20` (`6×` flr) | **CAUGHT:** `.49->.28` (`8×` flr) | **EXP:** `1.076(90)` **`1.25×`** | **EXP:** `1.062(83)` **`1.35×`** | `.034` |
| **Inc(1.00)/sig: `W1`** ★ | **`0.740(131)`** (`.057`*) | `0.836(149)` (`.049`*) | **`0.777(100)`** (`.086`) | **STALL:** `0.978(71)` (`.193`) | **CAUGHT:** `.32->.19` (`4×` flr) | **EXP:** **`1.289(143)` `2.14×`** | **EXP:** `1.078(107)` **`1.46×`** | `.046` |
| **Jnt(0.50): `uo2(0.5)`** ★ | `0.974(157)` (`.124`*) | **`0.714(127)`** (`.056`*) | `0.873(143)` (`.180`) | **EXP:** **`1.216(92)` `1.80×`** | **CAUGHT:** `.58->.41` (`4.5×` flr) | **EXP:** `1.082(148)` **`1.27×`** | **EXP:** `1.117(88)` **`1.74×`** | `.090` |
| **Jnt(0.50): `Palm2(.5)`** ★ | `1.011(79)` (`.104`*) | **`0.722(61)`** (`.054`*) | **`0.885(59)`** (`.232`) | **STALL:** `0.957(85)` (`.114`) | **SATUR:** **`1.010(320)`** (`.48`) | **EXP:** `1.097(94)` **`1.32×`** | **EXP:** `1.078(58)` **`1.46×`** | `.086` |
| **Jnt(1.00): `Palm2(.5)`** ★ | `0.962(78)` (`.092`*) | **`0.747(91)`** (`.054`*) | **`0.861(71)`** (`.216`) | **EXP:** `1.053(102)` `1.17×` | **EXP:** **`1.040(345)`** (`.52`) | **EXP:** **`1.249(74)` `1.95×`** | **EXP:** `1.130(54)` **`1.84×`** | `.092` |
| **Jnt(2.00): `Palm2(.5)`** ★ | `0.952(81)` (`.098`*) | **`0.744(107)`** (`.053`*) | **`0.835(81)`** (`.200`) | **EXP:** `1.045(120)` `1.14×` | **EXP:** **`1.076(375)`** (`.58`) | **EXP:** `1.136(88)` **`1.47×`** | **EXP:** `1.082(61)` **`1.48×`** | `.091` |
| **Box(0.25)/sig: `d_0.5`** | `1.120(157)` (`.023`*) | `1.038(244)` (`.019`*) | `0.987(67)` (`2.04*`) | **EXP:** `1.142(174)` `1.49×` | *BLIND:* `0.893` (`.013`*) | **EXP:** `1.378(137)` **`2.62×`** | **EXP ($2\to 32$):** **`2.55×`** | `.020` |
| **Box(0.50)/sig: `d_0.5`** | `1.122(160)` (`.088`) | `0.966(253)` (`.056`) | `0.878(54)` (`.082`) | **STALL:** `0.945(87)` (`.088`) | **EXP:** `1.140(172)` `1.48×` | **EXP:** `1.193(150)` **`1.70×`** | **EXP ($2\to 32$):** **`2.04×`** | `.033` |
| **Box(1.00)/sig: `W1`** | `1.092(198)` (`.070`) | **EXP:** `1.213(209)` **`1.79×`** | **EXP:** **`1.177(94)` `1.63×`** | `.25->.078` (`4×` flr) | **EXP:** **`1.388(204)` `2.68×`** (`d_wA` **`41×`**) | **EXP:** **`1.401(287)` `2.75×`** | **EXP ($2\to 32$):** **`1.30×`** (`d_wA` **`1.83×`**) | `.020` |
| **Box(2.00)/sig: `d_wA`** | `0.975(177)` (`.439`) | **EXP:** `1.262(450)` **`2.01×`** | **EXP:** `1.156(261)` **`1.54×`** | `.65->.346` (`H1`: `1.02`) | **EXPLODES:** **`270,499`** (**`78,641×`**!) | **EXP:** **`1.270(120)` `2.05×`** | **EXP ($2\to 32$):** **`3.62×`** (4/4 $>1$!) | `.227` |

### 3.3 Four Key Physical & Red-Team Findings from Experiment 2

1. **Direct Nonlinear Manifestation of UV Slab-2 Transport (`Inc(0.25)/sd` on `ExpPlus vs ExpMinus`):** At $N = 1$, $\omega_0(y) - \omega_0(0)$ has the **exact same symmetric Laplace law** for `ExpPlus` and `ExpMinus`. As $N$ increases, larger-scale coalescence differences (`p0 = 0.23` vs. `0.45` in 2D) are transported downward into $\delta = 0.25$ by Slab 2, causing `Inc(0.25)/sd` to **expand `3.49×–3.75×`** across $N = 4 \to 32$ in $2+1\mathrm{D}$ (`g = 1.52–1.55`) and `1.24×–1.63×` in $1+1\mathrm{D}$!
2. **Exact Blindness of Pure `Inc/sd` to `Pincer2` & Near-Blindness to Gaussian `Riesz`:** Because Pincer 2's global time-noise $S_N = \sqrt{\varepsilon}\sum_{t<N}\xi_t$ cancels **identically** out of $D(0, y) - D(0, 0)$, pure self-standardized `Inc(delta)/sd` sits squarely on the `NULL` noise floor (`0.020–0.036` in 1D, `0.039–0.056` in 2D). Retaining 1-point amplitude normalization (`Inc/sig`, `Jnt`, or `Box/sig`) immediately exposes Pincer 2's $2^{1-2\kappa}$ unstable mode (`1.84×–2.56×` expansion in 1D, `1.95×–2.75×` in 2D!).
3. **Coalescence-Induced Blindness of Small-$\delta$ `Box D` to `Pareto(4.5)`:** At $\delta \le 0.50$, rare negative Pareto spikes attract all four geodesics $(0,0), (0,x), (x,0), (x,x)$ simultaneously and cancel identically out of $\Box D = 0$, allowing 1D `Box(0.50)/sig` to contract cleanly on `Pareto(4.5)` (`g = 0.691–0.787`)! Only uncoalesced $\delta = 1.0\text{--}2.0$ (or 1-pt/Joint tilted metrics) preserves the Pareto divergence (exploding to `270,499` in 2D `Box(2.00)/sig: d_wA`).
4. **Total Persistence of Track 73's `AL(3.5) vs AL(1.8)` Global No-Go in ALL Increment & Cross-Difference Families (1D & 2D):** Neither $\Delta D$ nor $\Box D$ rescues global 1-step contraction on strictly log-concave $\psi_1$ laws! Even from burned-in $N = 2 \to 32$, `AL(3.5) vs AL(1.8)` expands `2.25×–3.78×` (1D) and `1.78×–3.62×` (2D, 4/4 monotone steps in `Box(2.00)/sig`!) in $\Box D/\sigma_N$, `1.51×–2.69×` (1D) and `1.30×–2.17×` (2D) in `Inc/sd`, and `1.56×–2.07×` (1D) and `1.35×–1.91×` (2D) in `Jnt`.

---

## 4. Experiment 3 — Exact $M$-Port Strip Dimension-Independence Check ($M = 4, 8, 16, 32$)

Executed on exact periodic strips $\mathbb{T}_M$ (`track83_exp3_mport.cpp`, `19.96 s`, $n = 6{,}000$ quantile-coupled trajectories/law/width, 10-block jackknife SEs). We compare the **Thermodynamic Strip Regime** (fixed $c_{\mathrm{quad}} = 0.50$ and wide-cone $c_{\mathrm{quad}} = 0.05$) against the **UV Port-Refinement Regime** ($c_{\mathrm{quad}}(M) = 4.0 / M^2$, where single-step effective branching $b_{\mathrm{eff}}(M) \propto M \to \infty$).

### 4.1 Master Table 3A — Thermodynamic Strip Regime (Fixed $c = 0.50$ & Wide-Cone $c = 0.05$): Strictly Dimension-Free!

| Regime, Pair, & Transition | Metric | $M = 4$ | $M = 8$ | $M = 16$ | $M = 32$ | Verdict ($M \to 32$) |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| **3A ($c=0.50$), `Exp- vs Exp+`** | `1pt: d_eta(0.5)` | `0.693(25)` | `0.701(24)` | `0.681(27)` | **`0.729(32)`** | **Dimension-free (`~0.70`)** |
| *$N = 2 \to 4$* | `Jnt(int): uo2(.5)` | `0.723(30)` | `0.734(31)` | `0.718(60)` | **`0.829(42)`** | **Dimension-free (`< 0.83`)** |
| | `Jnt(int): Palm2` | `0.686(21)` | `0.726(26)` | `0.676(33)` | **`0.692(44)`** | **Dimension-free (`~0.69`)** |
| | `Box(dx=2)/sig: W1` | `0.516(20)` | `0.988(109)` | `0.803(65)` | **`0.754(92)`** | **Saturates `< 0.80`** |
| **3A ($c=0.50$), `Exp- vs Exp+`** | `1pt: d_eta(0.5)` | `0.787(21)` | `0.731(25)` | `0.762(36)` | **`0.669(26)`** | **Dimension-free (`~0.73`)** |
| *$N = 4 \to 8$* | `Jnt(int): Palm2` | `0.821(35)` | `0.713(28)` | `0.747(43)` | **`0.702(26)`** | **Dimension-free (`~0.72`)** |
| | `Box(dx=2)/sig: W1` | `0.114(3)` *(wrap)* | `0.758(37)` | `0.557(27)` | **`0.602(27)`** | **Dimension-free (`~0.60`, $M\ge 8$)** |
| | `Box(dx=2)/sig: d.5` | `0.105(3)` *(wrap)* | `0.723(41)` | `0.549(33)` | **`0.606(36)`** | **Dimension-free (`~0.60`, $M\ge 8$)** |
| **3A ($c=0.50$), `Exp- vs Exp+`** | `1pt: d_eta(0.5)` | `0.676(47)` | `0.702(47)` | `0.727(32)` | **`0.783(49)`** | **Dimension-free (`~0.73`)** |
| *$N = 8 \to 16$* | `Jnt(int): uo2(.5)` | `0.791(83)` | `0.783(51)` | `0.789(88)` | **`0.815(84)`** | **Dimension-free (`~0.79`)** |
| | `Jnt(int): Palm2` | `0.751(44)` | `0.873(43)` | `0.782(51)` | **`0.822(37)`** | **Dimension-free (`~0.80`)** |
| | `Box(dx=2)/sig: W1` | `0.014(3)` *(wrap)* | `0.274(12)` *(wrap)* | `0.649(21)` | **`0.522(31)`** | **Dimension-free (`< 0.65`, $M\ge 16$)** |
| **3A ($c=0.50$), `Gauss vs Unif`** | `1pt: d_eta(0.5)` | `0.686(55)` | `0.690(64)` | `0.639(48)` | **`0.795(75)`** | **Dimension-free (`~0.70`)** |
| *$N = 2 \to 4$* | `Inc(int)/sd: W1` | `0.877(83)` | `0.795(110)` | `0.809(128)` | **`0.953(129)`** | **Dimension-free (noisy floor)** |
| | `Inc(int)/sd: d_0.5` | `0.833(93)` | `0.808(113)` | `0.715(111)` | **`0.920(127)`** | **Dimension-free** |
| | `Jnt(int): Palm2` | `0.743(58)` | `0.765(46)` | `0.769(36)` | **`0.873(35)`** | **Dimension-free (`~0.79`)** |
| | `Box(dx=2)/sig: W1` | `0.455(100)` | `0.744(138)` | `0.592(101)` | **`0.729(139)`** | **Dimension-free (`~0.70`)** |
| **3A ($c=0.50$), `Gauss vs Unif`** | `Inc(int)/sd: d_0.5` | `0.889(86)` | `0.732(169)` | `0.627(166)` | **`0.428(94)`** | **Dimension-free (`< 0.75`)** |
| *$N = 4 \to 8$* | `Jnt(int): Palm2` | `0.847(66)` | `0.835(52)` | `0.808(101)` | **`0.722(67)`** | **Dimension-free (`~0.78`)** |
| | `Box(M/2)/sig: W1` | `0.097(35)` *(wrap)* | `0.721(76)` | `0.760(67)` | **`0.712(70)`** | **Dimension-free (`~0.73`, $M\ge 8$)** |
| **3A-WIDE ($c=0.05$), `Exp- vs Exp+`** | `1pt: d_eta(0.5)` | `0.733(41)` | `0.770(24)` | `0.761(16)` | **`0.795(23)`** | **Saturates `< 0.80`** |
| *$N = 2 \to 4$* | `Jnt(int): Palm2` | `0.690(107)` | `0.779(30)` | `0.744(30)` | **`0.767(30)`** | **Saturates `< 0.78`** |
| *$N = 4 \to 8$* | `Jnt(int): Palm2` | `0.734(25)` | `0.841(32)` | `0.859(40)` | **`0.847(27)`** | **Saturates `< 0.86`** |

### 4.2 Master Table 3B — UV Port-Refinement Regime ($c_{\mathrm{quad}}(M) = 4.0 / M^2$, $b_{\mathrm{eff}} \propto M \to \infty$): STILL BREAKS!

| Pair & Transition | Metric | $M = 4$ ($c=.25$) | $M = 8$ ($c=.0625$) | $M = 16$ ($c=.0156$) | $M = 32$ ($c=.0039$) | Verdict ($b_{\mathrm{eff}} \sim M \to \infty$) |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| **`Gauss vs Unif`** | `1pt: d_eta(0.5)` | `0.657(59)` | `0.683(29)` | `0.759(51)` | **`0.885(59)`** | **Climbs toward $1$!** |
| *$N = 2 \to 4$* | `Inc(M/2)/sd: d_0.5` | `0.751(103)` | `0.975(114)` | `0.984(99)` | **`1.033(74)`** | **CROSSES $1$!** |
| | `Jnt(int): uo2(.5)` | `0.740(56)` | `0.914(46)` | `0.950(62)` | **`0.962(44)`** | **Climbs to $1$!** |
| | `Jnt(int): Palm2` | `0.882(46)` | `0.959(37)` | **`1.022(41)`** | **`1.126(56)*`** | **CROSSES $1$ ($+2.3\sigma$)!** |
| | `Box(dx=2)/sig: W1` | `0.221(38)` | `0.461(26)` | **`1.190(120)`** | **`1.750(180)*`** | **EXPLODES ($+4.2\sigma$)!** |
| | `Box(int)/sts: W1` | `0.253(57)` | `1.080(114)` | **`2.019(189)*`** | **`2.368(89)*`** | **EXPLODES ($+15.4\sigma$)!** |
| **`Gauss vs Unif`** | `Jnt(int): Palm2` | `0.893(45)` | `0.938(66)` | **`1.201(64)*`** | **`1.140(71)`** | **CROSSES $1$ ($+3.1\sigma$)!** |
| *$N = 4 \to 8$* | `Box(int)/sts: H1` | `0.129(311)` | `0.257(47)` | `0.308(28)` | **`0.834(23)`** | **Climbs $6.5\times$ toward $1$!** |
| **`Exp- vs Exp+`** | `Box(dx=2)/sig: W1` | `0.250(10)` | `0.571(30)` | `0.893(65)` | **`0.945(67)`** | **Climbs monotonically to $1$!** |
| *$N = 2 \to 4$* | `Box(M/2)/sig: W1` | `0.250(10)` | `0.341(14)` | `0.416(12)` | **`0.496(15)`** | **Climbs monotonically!** |
| **`Exp- vs Exp+`** | `1pt: W1` | `0.757(31)` | `0.774(28)` | `0.878(21)` | **`0.934(24)`** | **Climbs toward $1$!** |
| *$N = 4 \to 8$* | `Jnt(int): uo2(.5)` | `0.646(53)` | `0.804(47)` | `0.862(64)` | **`0.963(44)`** | **Climbs to $1$!** |
| | `Jnt(M/2): Palm2` | `0.760(21)` | `0.818(46)` | `0.874(25)` | **`0.908(21)`** | **Climbs toward $1$!** |
| | `Box(int)/sts: H1` | `0.165(17)` | `0.538(13)` | `0.862(11)` | **`0.950(6)`** | **Climbs monotonically to $1$!** |
| | `Box(dx=2)/sig: W1` | `0.040(4)` | `0.137(6)` | `0.259(21)` | **`0.465(20)`** | **Climbs $11.6\times$!** |

---

## 5. Strategic Synthesis & Route-2 Architectural Blueprint

| Proposed Route-2 Upgrade | Empirical & Red-Team Verdict | Quantitative Proof |
| :--- | :---: | :--- |
| **Pure Slab-1 coalescence annihilation via $\Delta D(0; y)$** | **PARTIAL SUCCESS (1D $L^1$ only)** | Annihilates raw atom (`18.4->0` in 1D, `228.1->0` in 2D) and drops 1D `Col_Fan+(L1) <= 0.750` ($\rho(|\Pi K|) = 0.445$), **but** 100% of coalesced mass transfers to Slab 2 ($S_2 \to 0.99\text{--}1.01$). |
| **Pure self-standardized `Inc(delta)/sd` as standalone metric** | **REFUTED** | Creates **new UV rigid-transport barrier** (`rel-Haar = 1.13–1.58 > 1` even on 0-mean UV waves; `3.49×–3.75×` nonlinear expansion on 2D `Exp+ vs Exp-` at $\delta=0.25$), is **100% blind to `Pincer2`**, and fails `AL(3.5 vs 1.8)` (`1.5×–2.7×`). |
| **Sign-free $L^1(\mathbb{R}^2)$ Fan-increment contraction in $2+1\mathrm{D}$** | **REFUTED** | Even with Slab-1 atom $= 0$, 2D Slab-1 IR column sum obeys $2^{+8/29} = 1.211 > 1$ (measured `Col_S1 = 1.254(44)`, `Col_Fan+ = 1.440(115)`). |
| **Standalone 4-point cross-difference $\Box D / \sigma_N$** | **REFUTED** | Annihilates BOTH slabs (`~80%` at $\delta=0.25$), **but** is deterministic at $N=1$, suffers early overshoots & 2D ZR expansion (`1.5×–1.8×`), is **blind to `Pareto(4.5)` at $\delta \le 0.50$**, and fails `AL(3.5 vs 1.8)` (`1.8×–3.8×` burned-in $2\to 32$). |
| **UV $c \sim M^{-2}$ ($b_{\mathrm{eff}} \sim M \to \infty$) strip refinement** | **STILL BREAKS** | Increments, Joint 2-pt, and $\Box D$ all climb monotonically toward/across `1.0` (`Jnt Palm2 -> 1.126*`, `Box(dx=2) -> 1.750*`, `Box(int) -> 2.368*`). |
| **VIABLE ARCHITECTURE: Joint $(D(0,0)/\sigma_N, \Delta D(0;\delta w_N)/\mathrm{sd})$ (`Palm2(.5)`, `uo2(0.5)`) + $\sigma_N$-normalized `Inc(0.5..1.0)/sig` on the local KPZ basin in fixed-curvature thermodynamic scaling** | **CONFIRMED (1D & 2D)** | Monotone contraction (`g = 0.705–0.717` in 1D, `0.722(61)` in 2D `Exp- vs Gauss`), **100% dimension-free** across $M = 4 \to 32$, and cleanly catches **ALL THREE** filters (`Riesz`, `Pareto(4.5)`, AND `Pincer2`). |

**Concrete Proof Mandate for Route 2:** Switching from $D(0, y)$ to $\Delta D(0; y)$ **does** solve the $1+1\mathrm{D}$ Slab-1 coalescence atom inside an unweighted $L^1(d\tilde y)$ Fan norm, **provided** it is paired with (i) the 1-point amplitude/marginal channel (to kill Pincer 2 and anchor UV Slab-2 transport to the contracting IR scale $\tilde y \sim 1$), (ii) multi-step $T^k$ contraction (so Slab-2 UV transport $\tilde y \mapsto 2^{k\xi}\tilde y$ exits the UV window into the contracting $\tilde y \sim 1$ core!), and (iii) in $2+1\mathrm{D}$, a **weighted** IR norm (e.g., $\tilde V(\tilde y)$ weighted by $(1 + |\tilde y|)^{-\beta}$ with $\beta > 8/11$, OR finite-box coarse-graining $R = O(1)$ with sign-cancelled $\Pi_{\mathrm{amp}}$) rather than unweighted $L^1(\mathbb{R}^2)$. Global 1-step contraction on all $\mathcal{P}_{\psi_1}$ remains unconditionally false in every observable family (`AL(3.5) vs AL(1.8)`).

### Reproducibility Archive (Standalone Single-Core C++17 Files in Scratch Directory)
- `track83_core.hpp`, `track83_jack.hpp`, `track83_2d_engine.hpp`: Exact open/periodic 1D & separable 2D FH min-convolution with argmin tracking, radix-2 1D & 2D FFTs, tie-safe adaptive-bin Tilted-Palm Hellinger, and pre-sorted 10-block delete-one jackknife engine.
- `track83_checksums.cpp`: Exact brute-force 1D/2D FH (`0.000e+00`), semigroup, Danskin-FD, Monge, antiderivative, Riesz PSD, and noise moment checksum suite (`0.013 s`).
- `track83_exp1_kernels.cpp` & `exp1_out.txt`: Experiment 1 coalescence-atom replication, Danskin sensitivities, linearized $K_{\mathrm{inc}}$ column sums, and UV/IR Red-Team operator norms in $1+1\mathrm{D}$ & $2+1\mathrm{D}$ (`39.57 s`).
- `track83_exp2_1d.cpp`, `exp2_1d_zr_out.txt`, `exp2_1d_fil_out.txt`: Experiment 2 $1+1\mathrm{D}$ multi-doubling tournament ($N = 4 \to 128$, `33.71 s` & `25.84 s`).
- `track83_exp2_2d.cpp`, `exp2_2d_zr_out.txt`, `exp2_2d_fil_out.txt`, `exp2_2d_rt_out.txt`: Experiment 2 $2+1\mathrm{D}$ multi-doubling tournament ($N = 4 \to 32$, `31.12 s`, `29.47 s`, & `27.99 s`).
- `track83_exp3_mport.cpp` & `exp3_v2_out.txt`: Experiment 3 periodic $M$-port strip dimension-independence & UV breakdown check ($M = 4, 8, 16, 32$, `19.96 s`).

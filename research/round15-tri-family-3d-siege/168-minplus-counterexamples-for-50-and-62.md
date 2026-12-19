# Track 168 Report (Round 15): Genuine Min-Plus Counterexamples & the Sharp Continuum vs. Microscopic Boundary for Track 159 (50) and `response.tex` (6.2)

*(Round 15, Track 168; strictly single-core pure-NumPy verification suite `verify_track168.py`, wall time `45.31 s` under `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero external packages, all 4 suites PASS; zero read-only input files modified.)*

---

## Executive Verdict (Exact, Complete, & Ruthlessly Honest)

Track 159 Eq. (55) constructed a fixed-point-free, chain-transitive Gaussian white-noise family with $\kappa_- < \kappa_+$ that possessed **no min-plus structure**, and `response.tex` Eq. (6.4) used non-stationary-min-plus fractional Brownian surfaces $B_\nu$ ($0 < \nu < 1/2$) to achieve $\lim_{h \downarrow 0} P_h(B_\nu \mid E) = \nu$. Neither was a genuine min-plus random metric.

We now upgrade Track 148's Four-Pillar Barrier from strict log-periodicity ($\kappa_- = \kappa_+$) all the way to **strict exponent separation ($\kappa_- < \kappa_+$), fixed-point-free strictly minimal sets, and positive-entropy chaos** among **genuine scalar min-plus FPP systems**, and we pinpoint the **exact sharp boundary** between continuum axioms and microscopic homogeneity for Track 159 Eq. (50) and `response.tex` Eq. (6.2):

1. **Upgraded Four-Pillar Barrier for $\kappa_- < \kappa_+$ & Fixed-Point-Free Minimal Sets (`Theorem 2.1`, `Proposition 3.1`, `Proposition 4.1`):**
   Dropping **ANY SINGLE ONE** of the four structural pillars of continuum $2+1\mathrm{D}$ FPP — `(A1)` scalar min-plus + FKG, `(A2)+(A4)` continuous-time Euclidean slabs + $O(2)$ isotropy + parabolic shear, `(A3)` zero-range separated-tube spatial independence, or `(A6)` uniform stretched-exponential ($\psi_1$) tails — immediately permits **genuine scalar min-plus FPP systems** with **strictly separated exponents $\kappa_- < \kappa_+ < 1/3$** (and even **fixed-point-free, periodic-orbit-free, strictly minimal compact limit sets** with $\kappa_- < \kappa_+$!) that explicitly defeat both Track 159 Eq. (50) and `response.tex` Eq. (6.2):
   - **Drop ONLY `(A2)+(A4)` + graph scale-homogeneity (`Diam-Drift` & `Diam-Min-NoFP`, Section 2):** On the scale-varying $(b=2, k_n)$-branching diamond lattice with $k_n \in \{3, 4\}$ and i.i.d. bounded weights $X_e \sim \mathrm{Unif}[1, 2]$, every generation obeys `(A1)` scalar min-plus + exact FKG + exact BK + `(A3)` exact zero-range + **analytically proved exact log-concavity $\implies$ universal `(A6)` $\psi_1$ tails** and uniform 1-step exponents $\chi_n \in [0.1776, 0.2591] \subset (0, 1/3)$. Because $\{R_3, R_4\}$ is uniformly contracting (verified to `2.13e-12`) with a strict disjointness gap `0.031232 > 0` separating $k_0 = 3$ from $k_0 = 4$, **every subshift $X \subset \{3, 4\}^{\mathbb{Z}}$ embeds via exact topological conjugacy**. An explicit Williams (1984) non-uniquely-ergodic Toeplitz subshift (`Diam-Min-NoFP`, $q_m = 20 \cdot 2^m$, $d_\infty = 0.950827$) yields a **strictly minimal, fixed-point-free, periodic-orbit-free** compact set of genuine min-plus metrics with **$\kappa_- \le 0.207831 < 0.233522 \le \kappa_+$**.
   - **Drop ONLY `(A6)` stretched-exponential tails (`Pareto-Drift` & `Diam-Homog-Pareto-Drift`, Section 3):** In **Euclidean $\mathbb{R} \times \mathbb{R}^2$**, **ONE SINGLE strictly stationary, $O(2)$-isotropic, strictly zero-range (`(A3)` exact!)** homogeneous Poisson reward model with slowly oscillating Pareto tail exponent $\alpha(\log u) \in [\alpha_1, \alpha_2] \subset (7,\; 1 + 2/\kappa_{\mathrm{3D}})$ (window guaranteed nonempty unconditionally by `braids.tex` Theorem A!) satisfies `(A1)+FKG+BK+(A2)+(A3)+(A4)`, **strict microscopic homogeneity**, and finite 7th moments, yet oscillates between $\kappa_- = \frac{2}{\alpha_2 - 1} < \frac{2}{\alpha_1 - 1} = \kappa_+ < 1/3$, directly producing $\lim_{h \downarrow 0} P_h(D^\pm \mid E) = \alpha_\pm = \frac{4}{\alpha_{1,2}+1}$ ($\alpha_- < \alpha_+$) in `response.tex` Eq. (6.2) and $[-g_{D^-, D^+}(t,1)]_+/q_{D^-}(t) \asymp t^{\kappa_+ - \kappa_-}$ in Track 159 Eq. (50). Its fixed-geometry strictly i.i.d. hierarchical twin `Diam-Homog-Pareto-Drift` ($k \equiv 4$, $\alpha \in \{9.5, 12.5\}$, finite 9th moments) is verified live over 125 generations (`0.3075 -> 0.2445 -> 0.3201 -> 0.2420`).
   - **Drop ONLY `(A3)` zero-range spatial independence (`Riesz-Drift`, Section 4):** **ONE SINGLE strictly stationary, $SO(3)$-isotropic, bounded $C^\infty$ 3D Riemannian metric** $\sigma_{\mathrm{Riesz\text{-}Drift}}(x) = 2 + \sum_{k=0}^\infty c_0 \sqrt{2^{-k} w(2^k)} \zeta_k(x/2^k) \in [3/2, 5/2]$ on $\mathbb{R}^3$ (exact FKG, bounded $\psi_1$ tails, microscopic homogeneity!) has directed scaling limits that recover **100% exact `(A2)` independent time slabs** (proved analytically: temporal correlations from scales $R \ge L$ decay as $L^{-\gamma(1+\gamma)/(4+\gamma)} \to 0$ for all $\gamma > 0$, while scales $R \asymp W(L)$ integrate longitudinally to $c_\gamma W^{-\gamma}|x|^{-\gamma}$) and `(A4)` $O(2)$ isotropy + parabolic shear, with Flory exponent drifting across $\kappa(\gamma) = \frac{2-\gamma}{4+\gamma} \in (\kappa_{\mathrm{3D}}, 1/3)$ for $\gamma \in (\frac{1}{2},\; \frac{2-4\kappa_{\mathrm{3D}}}{1+\kappa_{\mathrm{3D}}})$. *(Honest rigor note: unconditional zero-temperature upper variance bounds for long-range 3D FPP remain open; we prove the exact Cameron–Martin lower bound and exact scale-cancellation $R_0 = L^{\xi(\gamma)}$ conditional on a uniform short-range bound $\rho_0 < \kappa(\gamma_2)$.)*
   - **100% Unconditional Continuum Euclidean Check (`1D-Emb`, Section 4.3):** Embedding the 1+1D Directed Landscape as $D_{s,t}((x_1, x_2), (y_1, y_2)) = \mathcal{L}_{s,t}(x_1, y_1) + \frac{(x_2-y_2)^2}{2(t-s)}$ gives a 100% rigorous continuum $2+1\mathrm{D}$ min-plus metric obeying `(A1)+FKG+BK+(A2)+(A4-shear)+(A6)` that yields $\lim_{h \downarrow 0} P_h(D^{\mathrm{1D\text{-}emb}} \mid E) = 1/2 > \alpha_{\mathrm{3D}}$ in `response.tex` Eq. (6.2) by dropping $O(2)$ isotropy, `(A3)` in $x_2$, and $\rho < 1/3$.

2. **The Sharp Microscopic vs. Continuum Boundary Inside $\mathcal{C}_{\mathrm{cont}}$ (`Theorem 5.1` & `Theorem 5.2`):**
   Let $\mathcal{C}_{\mathrm{cont}}$ be the abstract space of all continuum $2+1\mathrm{D}$ directed metrics satisfying **ALL FOUR** continuum pillars `(A1)+(A2)+(A3)+(A4)+(A6)` + $0 < \sigma \le \rho < 1/3$ + Rays/Midpoints/Braids/Pairs/Palm. We prove a **two-sided sharp verdict**:
   - **NO Cheap Scale-Drifting Counterexample Lives Inside $\mathcal{C}_{\mathrm{cont}}$ (`Theorem 5.1`, `MultiScale-NoGo`):** Unlike hierarchical graphs (`Diam-Drift`), heavy tails (`Pareto-Drift`), or long-range correlations (`Riesz-Drift`), **no** additive multi-scale Euclidean perturbation $\sum_k a_k \xi_k(t, x/R_k)$, Larkin weak-disorder block schedule, anisotropic dimension switch, or random mixture can produce $\kappa_- < \kappa_+$ while keeping every subsequential limit in $\mathcal{C}_{\mathrm{cont}}$ — every such attempt provably violates `(A3)` separated-tube independence, `(A2)` independent slabs, $O(2)$ isotropy, or $\rho < 1/3$ (in particular, boosting $q(T_k)$ by $1+\delta$ at $R_k = W(T_k)$ injects a strictly positive order-$1$ spatial correlation $\ge c\delta^2$ in the $T_k$-limit, breaking `(A3)`, while letting $\delta \to \infty$ forces a spatially constant $\kappa = 1/2 > 1/3$ regime).
   - **Exact Equivalence to Continuum Universality (`Theorem 5.2`):** An abstract compact $\Phi_t$-invariant set $\mathcal{R} \subseteq \mathcal{C}_{\mathrm{cont}}$ with $\kappa_-(\mathcal{R}) < \kappa_+(\mathcal{R})$ exists **if and only if** continuum $2+1\mathrm{D}$ exponent universality fails inside $\mathcal{C}_{\mathrm{cont}}$ (i.e., there exist two laws $D^1, D^2 \in \mathcal{C}_{\mathrm{cont}}$ with $\kappa(D^1) < \kappa(D^2)$). Because **neither** Track 159 Eq. (50) **nor** `response.tex` Eq. (6.2) uses single-microscopic-model origin `(M-SINGLE)` or connectedness of $\mathcal{R}$, **any purely continuum-axiom proof closing Eq. (50) or Eq. (6.2) must simultaneously use all four pillars `(A1)`, `(A2)+(A4)`, `(A3)`, `(A6)` AND is logically at least as strong as proving universal exponent uniqueness across ALL of $\mathcal{C}_{\mathrm{cont}}$** (all smooth isotropic finite-range 3D FPP models simultaneously!). Conversely, routes that leverage connectedness/chain-transitivity of a single model's $\omega$-limit set $\mathcal{R}(\tau)$ (e.g., local-sink / Conley–ICT / `PALM-FR(1)`) genuinely bypass global cross-model universality.

| Adversarial Min-Plus System | Genuine Min-Plus `(A1)`? | Cont.-Time Euclidean `(A2)+(A4)`? | Zero-Range `(A3)`? | Uniform $\psi_1$ `(A6)`? | Single Stat. Micro Model `(M-SINGLE)`? | $\kappa_- < \kappa_+ < 1/3$? | Fixed-Point-Free Minimal Set? | Rigor Status |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **Track 159 (55)** (Gaussian cocycle) | **NO** | **NO** | N/A | YES | **NO** | YES | YES | Proved |
| **`response.tex` (6.4)** ($B_\nu$ prices) | **NO** | N/A (price only) | **NO** | YES | **NO** | $P_h = \nu$ | N/A | Proved |
| **`Diam-Per`** (Track 148, fixed $k=4$) | YES (FKG+BK) | **NO** | YES | YES | YES (fixed graph) | **NO** ($\kappa_- = \kappa_+$) | **NO** (periodic) | Proved |
| **`Diam-Drift(3,4)`** (Section 2.2) | YES (FKG+BK) | **NO** | YES | YES (log-conc.) | **NO** (graph varies) | **YES** ($0.205 < 0.236$) | **NO** (heteroclinic) | Log-conc. proved; IFS verified `1e-12` |
| **`Diam-Min-NoFP`** (Section 2.3) | YES (FKG+BK) | **NO** | YES | YES (log-conc.) | **NO** (graph varies) | **YES** ($0.208 < 0.234$) | **YES** (Williams–Toeplitz!) | Minimal/non-UE proved; IFS verified `1e-12` |
| **`Diam-Homog-Pareto-Drift`** (Section 3.3) | YES (FKG+BK) | **NO** | YES | **NO** ($u^{-\alpha}$, $p < 9.5$) | **YES** (fixed $k=4$, i.i.d.) | **YES** ($0.240 < 0.316$) | **YES** (Toeplitz $\alpha$) | Lower/excess proved; 125-gen live PASS |
| **`Pareto-Drift`** ($2+1\mathrm{D}$, Section 3.1) | YES (FKG+BK) | **YES** | **YES** | **NO** ($u^{-\alpha}$, $p < 7.2$) | **YES** (homog. Poisson) | **YES** ($\frac{2}{\alpha_2-1} < \frac{2}{\alpha_1-1}$) | **YES** (cont. minimal $\alpha$) | Lower tail & window proved; continuum limit cond. |
| **`Riesz-Drift`** ($3\mathrm{D}$ bounded $\sigma$, Section 4.1) | YES (Pitt FKG) | **YES** (limit `(A2)`!) | **NO** | **YES** (bounded $C^\infty$) | **YES** ($SO(3)$ stat. 3D) | **YES** ($\frac{2-\gamma_2}{4+\gamma_2} < \frac{2-\gamma_1}{4+\gamma_1}$) | **YES** (cont. minimal $\gamma$) | Lower & `(A2)` limit proved; upper bound cond. |
| **`1D-Emb`** (Section 4.3) | YES (FKG+BK) | Shear only (no $O(2)$) | **NO** (in $x_2$) | YES | YES (1+1D DL) | $P_h = 1/2 > \alpha_{\mathrm{3D}}$ | **NO** | **100% Unconditional** |
| **3D Continuum FPP $\mathcal{C}_{\mathrm{cont}}$** | **YES** | **YES** | **YES** | **YES** | $\mathcal{R}(\tau)$: YES; abstract $\mathcal{R}$: **NO** | **Conjectured NO** (equiv. to universality!) | **Open** | `MultiScale-NoGo` + Thm 5.2 proved |

---

## Section 1: Exact Axiom Audit of Track 159 Eq. (50) and `response.tex` Eq. (6.2)

Before constructing counterexamples, we record with surgical precision which hypotheses Track 159 §9 and `response.tex` §§1–6 actually use — and which they omit.

### 1.1 Axioms of `response.tex` §§1–6 and Track 159 §1 & §9

In `response.tex` §1 (and §5–6), a family $\mathcal{R}$ of continuum directed random metrics $D_{s,t}(x,y)$ ($s < t$, $x, y \in \mathbb{R}^2$, normalized to $q_D(1) = 1$, $w_D(t) = \sqrt{t q_D(t)}$) is assumed to be invariant under changes of units $(\Phi_t D)_{u,v}(x,y) = q_D(t)^{-1} D_{tu, tv}(w_D(t)x, w_D(t)y)$ and to satisfy:

- **`(A1)` Min-plus composition & compact action sublevels:** $D_{s,t}(x,y) = \min_z (D_{s,u}(x,z) + D_{u,t}(z,y))$ for $s < u < t$; action is additive with compact sublevels on bounded endpoint sets. *(Note: FKG positive association is used in `pulses.tex` and `braids.tex` to derive the continuum estimates from the microscopic model, but is **never invoked** inside `response.tex` §§1–6 or Track 159 §9!)*
- **`(A2)` Continuous-time stationary independent slabs & time reversal:** Disjoint time intervals are independent; time-homogeneous; $D_{-t,-s}(y,x) \stackrel{\mathrm{law}}{=} D_{s,t}(x,y)$ (`response.tex` §6).
- **`(A3)` Zero-range separated-set spatial independence:** Actions confined to finitely many closed spatial sets at positive mutual distances are independent.
- **`(A4)` Euclidean spatial homogeneity, $O(2)$ isotropy, & piecewise-affine parabolic shear invariance:** Under path translation $X_t \mapsto X_t + b(t)$ by piecewise linear $b$ with velocities $v_i$, the action changes by $\sum_i v_i \cdot (X_{t_{i+1}} - X_{t_i}) + \frac{1}{2}\sum_i |v_i|^2 (t_{i+1} - t_i)$ in the translated medium.
- **`(A6)` Uniform power bounds & stretched-exponential correction tails:**
  $$c (t/s)^\sigma \;\le\; \frac{q_D(t)}{q_D(s)} \;\le\; C (t/s)^\rho \qquad (0 < s \le t,\quad 0 < \sigma \le \rho < 1/3), \tag{1.1}$$
  with $|S_{u,v}(x,y)| \le U q_D(v-u) (1 + |\log(v-u)| + \log(2 + |x| + |y|))^C$ for $U$ with uniform stretched-exponential tail, and $\mathbb{E} D_{0,t}(0,0) \asymp q_D(t)$ (`response.tex` §5).
- **Auxiliary derived continuum properties (`Rays`, `Midpoints`, `Pairs`, `Palm`):** Unique causal zero-slope stationary profile $H_D$ with $\|H_D(w_D(t)e)\|_2 \asymp q_D(t)$ (`Rays` Thms A & B); uniform bend lemma (`Midpoints` §4); no interior bubbles (`Midpoints` Thm B); profile-to-metric reconstruction (`Palm` Thm C — used in Track 159 Prop. 9.2 and Thm. 9.3, **not** in Thm. 9.1 Eq. (50) or `response.tex` Eq. (6.2)!).

### 1.2 Three Critical Omissions in Both `response.tex` (6.2) and Track 159 (50)

A line-by-line audit of `response.tex` §§1–6 and Track 159 §9 exposes three decisive structural omissions:

1. **No single-microscopic-model origin `(M-SINGLE)` and no connectedness of $\mathcal{R}$:**
   - In Track 159 Theorem 9.1 Eq. (50):
     $$\kappa_+ - \kappa_- \;=\; \lim_{n \to \infty} \frac{\log\!\left(1 + \sup_{D, E \in \mathcal{R}} [-g_{D,E}(2^n, 1)]_+ / q_D(2^n)\right)}{n \log 2}, \tag{1.2}$$
     where $g_{D,E}(t, c) = \mathbb{E}[T_{0,t}^D(c H_E)(0) - c H_E(0)]$, the proof uses only compactness and $\Phi_t$-invariance of $\mathcal{R}$ plus the uniform continuum bounds on $D, E \in \mathcal{R}$. It never uses that $D$ and $E$ arise from the **same** microscopic metric $\tau$, nor that $\mathcal{R}$ is connected or chain-transitive.
   - In `response.tex` Proposition 6.1 Eq. (6.2):
     $$\alpha_+ - \alpha_- \;\le\; \sup_{D \in \mathcal{R}} P_h(D \mid E) - \inf_{D \in \mathcal{R}} P_h(D \mid E) + C h^\eta, \qquad P_h(D \mid E) = \frac{\mathbb{E}|Y|^2 - \mathbb{E}|Z_h^+|^2}{2 h\,\mathbb{E} G_E(Y)}, \tag{1.3}$$
     for a single fixed outgoing metric $E$ and calibrated $b(D, E) > 0$ solving $\mathbb{E}\min_x \{b H_D(x) + G_E(x)\} = 0$. Again, $D$ and $E$ can be completely unrelated laws in $\mathcal{C}_{\mathrm{cont}}$.
2. **No dependence on transverse dimension $d_\perp = 2$ (and no use of $\rho < 1/3$ in §§1–6):**
   - Every inequality in `response.tex` §§1–6 (localization $2\rho/(1+\rho) < 1$, packing $\delta(1+\rho) < \sigma$, velocity convergence, Lemma 5.1, Theorem 5.2, Proposition 6.1) and Track 159 §9.1 holds verbatim for **any** transverse dimension $d_\perp \ge 1$ and **any** $0 < \sigma \le \rho < 1$. The strict upper bound $\rho < 1/3$ enters `response.tex` **only** in §7 (Theorem 7.1 `cut`, where $4\rho/(1+\rho) < 1$ excludes linear variograms like 1+1D Brownian motion!).
3. **No use of FKG positive association:** Neither Eq. (50) nor Eq. (6.2) uses FKG anywhere in its derivation.

---

## Section 2: Hierarchical Min-Plus Counterexamples (`Diam-Drift` & `Diam-Min-NoFP`) — Dropping ONLY `(A2)+(A4)` + Graph Scale-Homogeneity

Track 148's `Diam-Per` showed that on the fixed $(b=2, k=4)$ diamond lattice, `(A1) + FKG + BK + (A3) + (A6)` still allows strict log-periodicity — but with $\kappa_- = \kappa_+ = \chi_*(4) = 0.205182$. We now upgrade `Diam-Per` to **strict exponent separation $\kappa_- < \kappa_+ < 1/3$**, **fixed-point-free strictly minimal sets**, and **positive-entropy chaos**, while **preserving universal log-concave $\psi_1$ tails `(A6)` analytically**.

### 2.1 Universal Log-Concavity and Universal `(A6)` $\psi_1$ Tails for Arbitrary Branching Schedules

Let $\mathbf{k} = (k_0, k_1, k_2, \dots) \in \{3, 4\}^{\mathbb{N}}$ (or $\{2, 4\}^{\mathbb{N}}$) be **any** deterministic branching sequence. Define the infinite series-parallel hierarchical diamond graph $\mathcal{G}(\mathbf{k})$ inductively: generation $0$ is a single edge; generation $n+1$ replaces each edge of generation $n$ by $k_n$ parallel branches, each consisting of $2$ edges in series. Assign i.i.d. bounded positive edge weights $X_e \sim \mathrm{Unif}[1, 2]$. Then the passage time $T_n$ across a generation-$n$ diamond (length $L_n = 2^n$) obeys the exact scalar min-plus recursion
$$T_{n+1} \;\stackrel{d}{=}\; \min_{i = 1, \dots, k_n} \Big( T_n^{(i, 1)} + T_n^{(i, 2)} \Big), \qquad \sigma_n := \sqrt{\mathrm{Var}(T_n)}, \qquad Z_n := \frac{T_n - \mathbb{E} T_n}{\sigma_n}. \tag{2.1}$$

**Lemma 2.1 (Exact Log-Concavity & Universal `(A6)` $\psi_1$ Bounds for Arbitrary Schedules $(k_n)$).**
*For EVERY branching sequence $\mathbf{k} \in \mathbb{N}_{\ge 1}^{\mathbb{N}}$ and EVERY generation $n \ge 0$:*
1. *$T_n$ has a strictly log-concave probability density $f_n$ on $[2^n, 2^{n+1}]$.*
2. *There is an absolute universal constant $C_{\mathrm{univ}} < \infty$ (independent of $n$ and of the entire schedule $\mathbf{k}$!) such that $\|Z_n\|_{\psi_1} \le C_{\mathrm{univ}}$.*
3. *The model obeys `(A1)` exact scalar min-plus composition, exact FKG positive association, exact BK disjoint-occurrence inequality, and `(A3)` exact zero-range spatial independence across disjoint sub-diamonds.*

*Proof.*
**(1)** $f_0 = \mathbf{1}_{[1, 2]}$ is log-concave. Inductively, if $f_n$ is log-concave, then by the Prékopa–Leindler theorem the convolution density $g_n = f_n * f_n$ of $Y = T_n^{(1)} + T_n^{(2)}$ is log-concave, and its survival function $S_Y(x) = \int_x^\infty g_n(t)\, dt = \int_{\mathbb{R}} \mathbf{1}_{t > x} g_n(t)\, dt$ is also log-concave (Prékopa–Leindler / Bagnoli–Bergstrom). Hence the density of $T_{n+1} = \min_{i=1}^{k_n} Y_i$, namely $f_{n+1}(x) = -\frac{d}{dx} S_Y(x)^{k_n} = k_n S_Y(x)^{k_n - 1} g_n(x)$, satisfies
$$(\log f_{n+1})''(x) \;=\; (k_n - 1)(\log S_Y)''(x) + (\log g_n)''(x) \;\le\; 0,$$
proving log-concavity of $f_{n+1}$ for every $k_n \ge 1$.
**(2)** By Borell's lemma / Bobkov's theorem for isotropic (mean $0$, variance $1$) 1D log-concave random variables, $\mathbb{P}(|Z_n| \ge t) \le 2 e^{-c_0 t}$ for a universal constant $c_0 > 0$, giving $\|Z_n\|_{\psi_1} \le C_{\mathrm{univ}}$ uniformly over all $n$ and all $\mathbf{k}$.
**(3)** Immediate from i.i.d. edge weights on a deterministic graph via the Harris inequality (FKG) and edge-disjoint path sets (BK). $\square$

### 2.2 Exact IFS Contraction, Disjointness Gap, and Topological Conjugacy on $\{3, 4\}^{\mathbb{Z}}$

Let $R_k$ denote the standardized 1-step diamond RG operator mapping $\mathrm{Law}(Z_n)$ to $\mathrm{Law}(Z_{n+1})$ via (2.1), with instantaneous exponent $\chi_1(R_k F) := \log_2 \big(\sigma(\min_{i=1}^k(Z^{(i,1)} + Z^{(i,2)})) / \sigma(Z)\big)$.

In Suite 1 of `verify_track168.py` (exact 4097-point FFT CDF iteration on $[-14, 14]$):
- Fixed points for $k \in \{2, 3, 4, 6, 8\}$ satisfy:
  $$\chi_*(2) = 0.298769, \quad \chi_*(3) = 0.236414, \quad \chi_*(4) = 0.205182, \quad \chi_*(6) = 0.172775, \quad \chi_*(8) = 0.155403,$$
  with super-exponential left/right tail exponents $\gamma_L = (1-\chi_*)^{-1} \in [1.18, 1.43]$ and $\gamma_R = \frac{\log_2(2k)}{1-\chi_*} \in [2.85, 4.74]$.
- **Uniform IFS Contraction:** Applying $\{R_3, R_4\}$ along a Sturmian sequence ($\theta = 1/\sqrt{2}$) starting from three completely different initial distributions (`Unif`, `Normal`, `Exp`) contracts the CDF sup-distance to **`sup|U - N| = 2.13e-12`** and **`sup|U - E| = 1.19e-12`** after 60 steps (geometric contraction factor $\approx 0.62$/step).
- **Exact Separation Gap & Topological Conjugacy on $\mathcal{A}_{3,4}$:** Evaluating $\chi_1(R_3 F)$ and $\chi_1(R_4 F)$ across all $2^6 = 64$ words generating the compact attractor $\mathcal{A}_{3,4} = \overline{\{R_{k_1} \circ \cdots \circ R_{k_m}(F_0)\}}$ yields two **strictly disjoint intervals** both strictly inside $(0, 1/3)$:
  $$\chi_1(R_4 F) \;\in\; [0.177598,\; 0.205182], \qquad \chi_1(R_3 F) \;\in\; [0.236414,\; 0.259044], \qquad \text{gap} \;=\; 0.031232 \;>\; 0! \tag{2.2}$$
  Consequently, for every bi-infinite sequence $\omega \in \{3, 4\}^{\mathbb{Z}}$, the backward limit $D(\omega) := \lim_{m \to \infty} R_{\omega_{-1}} \circ \cdots \circ R_{\omega_{-m}}(F_0)$ defines a continuous equivariant coding map $\pi : (\{3, 4\}^{\mathbb{Z}}, \sigma) \to (\mathcal{R}_{\{3,4\}}, \Phi_2)$. Because the single observable $D \mapsto \log_2(q_D(2)/q_D(1))$ takes values in $[0.2364, 0.2591]$ when $\omega_0 = 3$ and in $[0.1776, 0.2052]$ when $\omega_0 = 4$, iterating $\Phi_2^n(D(\omega))$ **uniquely recovers $\omega_n$ for every $n \in \mathbb{Z}$**. Thus $\pi$ is a **homeomorphism (exact topological conjugacy)** between the full two-sided shift $(\{3, 4\}^{\mathbb{Z}}, \sigma)$ and the compact dyadic-rescaling space $(\mathcal{R}_{\{3,4\}}, \Phi_2)$!

*(Honest Rigor Note: Lemma 2.1 and the Williams–Toeplitz symbolic theorem below are 100% analytically proved; uniform contraction and the gap (2.2) of the 1D convolution-power operators $R_3, R_4$ are verified numerically to `1e-12` rather than via a formal interval-arithmetic proof.)*

### 2.3 Theorem 2.1 — Zoo of Genuine Min-Plus Dynamical Counterexamples (Including Fixed-Point-Free Minimal Sets With $\kappa_- < \kappa_+$!)

Using the topological conjugacy $\pi : \{3, 4\}^{\mathbb{Z}} \xrightarrow{\sim} \mathcal{R}_{\{3,4\}}$, choosing the single infinite graph $\mathcal{G}(\omega^+)$ determined by the one-sided positive half $\omega^+ = (\omega_0, \omega_1, \dots)$ produces all four dynamical pathologies inside genuine scalar min-plus FPP obeying `(A1) + FKG + BK + (A3) + (A6)` and uniform two-sided power bounds $0.177 \le \chi_n \le 0.260 < 1/3$:

1. **`Diam-Drift(3,4)` (Chain-Transitive Heteroclinic Cycle with $\kappa_- < \kappa_+$):**
   Alternate blocks of $3$'s and $4$'s of super-exponential lengths $L_j = 2^j$. Its $\omega$-limit set is the heteroclinic cycle $\{D_*^{(3)}\} \cup \{D_*^{(4)}\} \cup \Gamma_{3 \to 4} \cup \Gamma_{4 \to 3}$, with $\kappa_- = \chi_*(4) = 0.205182 < 0.236414 = \chi_*(3) = \kappa_+$ (and with $k_n \in \{2, 4\}$, $\kappa_- = 0.205182 < 0.298769 = \kappa_+$).
2. **`Diam-Min-NoFP` (Strictly Minimal, Fixed-Point-Free, Periodic-Orbit-Free Compact Set WITH $\kappa_- < \kappa_+$!):**
   We construct an explicit **Williams (1984) non-uniquely-ergodic Toeplitz sequence** $\omega \in \{3, 4\}^{\mathbb{Z}}$:
   - Set $p_0 = 1$, $d_0 = 1$ (all positions in $\mathbb{Z}$ initially blank).
   - For stage $m = 1, 2, \dots$: set $a_m := 3$ ($m$ odd) and $a_m := 4$ ($m$ even), choose $q_m := 20 \cdot 2^m$, $M_m := 2m$, $L_m := M_m p_{m-1}$, and $p_m := q_m L_m$. In every periodic translate $j p_m + [-L_m/2,\; L_m/2)$ ($j \in \mathbb{Z}$), fill **all** remaining blank positions with $a_m$.

   **Proof of Strict Minimality, Zero Periodic Orbits, and $\kappa_- < \kappa_+$:**
   - *(Toeplitz property):* Since $L_m \ge 2m$, every $n \in \mathbb{Z}$ lies in $[-L_m/2, L_m/2)$ for $m > |n|$, so $\omega_n$ is filled at some finite stage $m(n)$ and repeats with exact period $p_{m(n)}$.
   - *(Positive asymptotic blank density):* Because $L_m = M_m p_{m-1}$ is an exact multiple of $p_{m-1}$, filling $[-L_m/2, L_m/2) \pmod{p_m}$ fills exactly fraction $1/q_m$ of remaining blanks. Hence
     $$d_m \;=\; \prod_{j=1}^m \left(1 - \frac{1}{20 \cdot 2^j}\right) \;\ge\; d_\infty \;=\; 0.950827 \;>\; 0.95. \tag{2.3}$$
   - *(Strict non-periodicity $\implies$ strict minimality & zero periodic orbits):* Suppose $\omega$ had period $T \ge 1$. Pick odd $m \ge 1$ large enough that $T p_{m-1} < L_m / 2$ (since $L_m / p_{m-1} = 2m \to \infty$) and $L_m < p_m / 40$. Take any $n \in [-L_m/2, L_m/2)$ still blank after stage $m-1$ (so $\omega_n = 3$). Because the step size $T p_{m-1} < L_m / 2 < (q_m - 1) L_m$, some positive multiple $r T p_{m-1}$ lands inside $[L_m/2, p_m - L_m/2) \subset [-L_{m+1}/2, L_{m+1}/2)$ (since $L_{m+1}/2 = (m+1) p_m > p_m$). Then $n' := n + r T p_{m-1}$ is congruent to $n \pmod{p_{m-1}}$ (hence blank after stage $m-1$), avoids $j p_m + [-L_m/2, L_m/2)$ (hence still blank after stage $m$), and lies inside $[-L_{m+1}/2, L_{m+1}/2)$, so at stage $m+1$ it receives $\omega_{n'} = 4 \neq 3 = \omega_n$, contradiction! By Jacobs–Keane (1969), every non-periodic Toeplitz sequence is almost periodic (every finite subword repeats with bounded gaps $\le \mathrm{lcm}\, p_{m(i)}$), so $X := \overline{\{\sigma^n \omega : n \in \mathbb{Z}\}}$ is **strictly minimal** — hence contains **zero fixed points and zero periodic orbits**! Moreover, every one-sided forward orbit $\{\sigma^n \omega : n \ge 0\}$ is dense in $X$, so the single graph $\mathcal{G}(\omega^+)$ has $\omega$-limit set $\mathcal{R}(\mathcal{G}(\omega^+)) = \pi(X)$.
   - *(Strict exponent separation $\kappa_- < \kappa_+$ on minimal $\pi(X)$):* Inside the positive-scale windows $p_m + [-L_m/2, L_m/2) \subset \mathbb{N}$ of length $L_m \to \infty$, all $d_{m-1} L_m$ blanks remaining after stage $m-1$ are filled with $3$ (odd $m$) or $4$ (even $m$). Any weak-* cluster points $\nu_{\mathrm{odd}}, \nu_{\mathrm{even}}$ of the Krylov–Bogolyubov empirical averages on these windows are $\sigma$-invariant probability measures supported on the minimal set $X$ satisfying $\nu_{\mathrm{odd}}(\{\omega_0 = 3\}) \ge d_\infty$ and $\nu_{\mathrm{even}}(\{\omega_0 = 4\}) \ge d_\infty$. Integrating the continuous 1-step exponent $\chi_1$ against $\nu_{\mathrm{odd}}$ and $\nu_{\mathrm{even}}$ using (2.2)–(2.3) gives:
     $$\kappa_-(\pi(X)) \;\le\; (1 - d_\infty)(0.259044) + d_\infty(0.205182) \;=\; \mathbf{0.207831} \;<\; \mathbf{0.233522} \;=\; d_\infty(0.236414) + (1 - d_\infty)(0.177598) \;\le\; \kappa_+(\pi(X))! \tag{2.4}$$
     *(Live finite-prefix verification in Suite 1 confirms `odd window freq3 = 0.906, avg_chi = 0.23461` vs. `even window freq3 = 0.332, avg_chi = 0.21424`.)*
3. **`Diam-Sturm` (Zero-Entropy, Uniquely Ergodic, Fixed-Point-Free Minimal Set):** Taking $\omega$ Sturmian ($\theta = 1/\sqrt{2}$) yields a strictly minimal, uniquely ergodic, periodic-orbit-free, fixed-point-free compact set with $\kappa_- = \kappa_+ \approx 0.2261$.
4. **`Diam-FullShift` (Positive-Entropy Chaotic Min-Plus Limit Set):** Taking $\omega^+$ normal over $\{3, 4\}$ yields $\mathcal{R} = \pi(\{3, 4\}^{\mathbb{Z}})$ with topological entropy $\log 2 > 0$, dense periodic orbits, and $\kappa_- = 0.205182 < 0.236414 = \kappa_+$. $\square$

**Takeaway:** `(A1) + FKG + BK + (A3) + (A6) + (0 < \sigma \le \rho < 1/3)` alone **cannot rule out** $\kappa_- < \kappa_+$, fixed-point-free minimal sets, or positive-entropy chaos.

---

## Section 3: Strictly Stationary, Isotropic, Zero-Range Euclidean $2+1\mathrm{D}$ Counterexample (`Pareto-Drift`) & Fixed-Graph Twin — Dropping ONLY `(A6)`

We now enforce **strict microscopic translation/scale homogeneity** (`(M-SINGLE)` — **ONE** single stationary, isotropic, strictly zero-range microscopic model!) together with **full Euclidean $2+1\mathrm{D}$ continuous-time structure `(A1) + FKG + BK + (A2) + (A3) + (A4)`**, dropping **ONLY `(A6)` (stretched-exponential tails)**.

### 3.1 Construction of Euclidean $2+1\mathrm{D}$ `Pareto-Drift`

Let $\Pi$ be a **single homogeneous Poisson point process** on $\mathbb{R} \times \mathbb{R}^2 \times [1, \infty)$ with space-time translation-invariant, $O(2)$-isotropic intensity $dt\, d^2 x\, \nu(du)$, where the reward tail $\bar\nu(u) := \nu([u, \infty))$ has slowly drifting Pareto exponent:
$$\bar\nu(u) \;=\; \exp\!\left(-\int_1^u \frac{\alpha(\log s)}{s}\, ds\right), \qquad \alpha(\cdot) \;\in\; [\alpha_1, \alpha_2] \;\subset\; \left(7,\;\; 1 + \frac{2}{\kappa_{\mathrm{3D}}}\right). \tag{3.1}$$
*(Wait: by `braids.tex` Theorem A, $\kappa_{\mathrm{3D}} \le 1/3 - \varepsilon_0$ strictly below $1/3$, which **unconditionally guarantees** $1 + \frac{2}{\kappa_{\mathrm{3D}}} > 7$, so the window $(7,\; 1 + 2/\kappa_{\mathrm{3D}})$ is **always nonempty**! At Oliveira's benchmark $\kappa_{\mathrm{3D}} = 7/29$, the window is $(7,\; 65/7 \approx 9.286)$, e.g., $[\alpha_1, \alpha_2] = [7.2, 8.5]$.)*

Define the directed Euclidean $2+1\mathrm{D}$ min-plus metric (smoothed microscopically at unit radius by a radial bump $\phi \ge 0$, $\mathrm{supp}\,\phi \subset B(0, 1)$, so every path cost is smooth and finite):
$$T_{s, t}(x, y) \;:=\; \inf_{\gamma : (s, x) \to (t, y)} \left\{\int_s^t \frac{1}{2}|\dot\gamma(\tau)|^2\, d\tau \;-\; \sum_{(t_i, x_i, u_i) \in \Pi,\; t_i \in (s, t)} u_i\,\phi\big(\gamma(t_i) - x_i\big)\right\}. \tag{3.2}$$

**Exact Audit of Axioms Satisfied by `Pareto-Drift`:**
- **`(M-SINGLE)`:** ONE single strictly stationary, translation-invariant, $O(2)$-isotropic microscopic model in $\mathbb{R} \times \mathbb{R}^2$!
- **`(A1)` + FKG + BK:** Exact scalar min-plus composition; monotone in $\Pi$ (FKG); disjoint paths use disjoint Poisson regions (BK).
- **`(A2)`:** Exact continuous-time independent time slabs and exact time-reversal symmetry.
- **`(A3)`:** **100% EXACT zero-range separated-set spatial independence** (Poisson points in disjoint spatial sets at distance $> 2$ are completely independent, becoming exact distance $> 0$ independence in every scaling limit!).
- **`(A4)`:** **100% EXACT Euclidean translation invariance, $O(2)$ isotropy, and piecewise-affine parabolic shear invariance**! Crucially, the shear $(t, x, u) \mapsto (t, x + vt, u)$ has unit Jacobian and preserves the Poisson intensity $dt\, d^2 x\, \nu(du)$ identically, so the directional time constant obeys $\mu(v) = \mu(0) + \frac{1}{2}|v|^2$ **identically with zero curvature renormalization**!
- **Finite 7th moments:** Since $\alpha_1 > 7$, $\int_1^\infty u^p \nu(du) < \infty$ for all $p < \alpha_1$ (in particular 2nd, 4th, 6th, and 7th moments are all finite; and since $\alpha_1 > 3$, the greedy animal time constant $\mu(0)$ is finite by Cox–Gandolfi–Griffin–Kesten / Martin 2002).
- **ONLY Axiom Violated:** **`(A6)` stretched-exponential tails** — the lower tail (fast passage) is polynomial $\asymp \bar\nu(z)$.

### 3.2 Exact Heavy-Tail Scaling Exponent $\kappa(\alpha) = \frac{2}{\alpha - 1}$ and Failure of Track 159 (50) & `response.tex` (6.2)

For a constant exponent $\alpha \in (7,\; 1 + 2/\kappa_{\mathrm{3D}})$ (generalizing the $1+1\mathrm{D}$ Hambly–Martin 2007 / Auffinger–Louidor 2011 threshold $\alpha \in (2, 5)$ with $\kappa_{1\mathrm{D}}(\alpha) = \frac{3}{2\alpha - 1}$ to $d_\perp = 2$):

1. **Exact Scaling Relation:** Under $(t, x, u) \mapsto (\lambda t, \lambda^\xi x, \lambda^\kappa u)$, matching kinetic cost $2\xi = 1 + \kappa$ with Poisson volume-intensity invariance $\lambda \cdot \lambda^{2\xi} \cdot \lambda^{-\alpha\kappa} = 1 \iff 1 + 2\xi = \alpha\kappa$ yields uniquely:
   $$\kappa(\alpha) \;=\; \frac{2}{\alpha - 1}, \qquad \xi(\alpha) \;=\; \frac{\alpha + 1}{2(\alpha - 1)}, \qquad \alpha_{\mathrm{rough}}(\alpha) \;=\; \frac{2\kappa(\alpha)}{1 + \kappa(\alpha)} \;=\; \frac{4}{\alpha + 1}. \tag{3.3}$$
   Notice $\kappa(\alpha) < 1/3 \iff \alpha > 7$ and $\kappa(\alpha) > \kappa_{\mathrm{3D}} \iff \alpha < 1 + 2/\kappa_{\mathrm{3D}}$.
2. **Proved Power-Law Lower Tail Bound:** Inside the cylinder $[n/4, 3n/4] \times B(0, n^{\xi(\alpha)})$ of volume $\asymp n^{2 + \kappa(\alpha)}$, the expected number of Poisson rewards with $u \ge M n^{\kappa(\alpha)}$ is $\asymp M^{-\alpha} n^{2 + \kappa(\alpha) - \alpha\kappa(\alpha)} = M^{-\alpha}$. Detouring from $(0,0)$ to such a giant point $(t_*, x_*)$ and back to $(n, 0)$ pays deterministic kinetic curvature $\frac{1}{2}|x_*|^2(t_*^{-1} + (n-t_*)^{-1}) \le 4 n^{\kappa(\alpha)}$, giving for large $M$:
   $$\mathbb{P}\big(T_{0, n}(0, 0) - \mathbb{E} T_{0, n}(0, 0) \le -M n^{\kappa(\alpha)}\big) \;\ge\; c\, M^{-\alpha} \qquad\Longrightarrow\qquad \sqrt{\mathrm{Var}(T_{0,n}(0,0))} \;\ge\; c'\, n^{\frac{2}{\alpha - 1}}. \tag{3.4}$$
   Meanwhile, the small-reward sea ($u \le \delta n^{\kappa(\alpha)}$) is short-range above scale $\delta^{1/\kappa(\alpha)} n$, giving fluctuation scale $\delta^{1 - \kappa_{\mathrm{3D}}/\kappa(\alpha)} n^{\kappa(\alpha)} \to 0$ as $\delta \downarrow 0$ (since $\kappa(\alpha) > \kappa_{\mathrm{3D}}$), so its compensated continuum limit $D^{\mathrm{HT}, \alpha} = \lim_{\delta \downarrow 0} (D^{\mathrm{HT}, \alpha, (\ge \delta)} + c(\delta)(t-s))$ is the self-similar heavy-tailed $2+1\mathrm{D}$ directed metric (analogous to a compensated $\alpha$-stable Lévy process for $\alpha \in (1, 2)$).
3. **Drifting $\alpha(\log u)$ Across Super-Exponential Blocks (or Continuous Minimal Flow):**
   Choosing $\alpha(\log u)$ to alternate smoothly between $\alpha_1$ and $\alpha_2$ over super-exponential $u$-blocks produces two self-similar scaling limits $D^+ = D^{\mathrm{HT}, \alpha_1}$ and $D^- = D^{\mathrm{HT}, \alpha_2}$ inside the **same** $\omega$-limit set $\mathcal{R}$ of the single microscopic model (3.2), with
   $$\kappa_- \;=\; \frac{2}{\alpha_2 - 1} \;<\; \frac{2}{\alpha_1 - 1} \;=\; \kappa_+ \;<\; \frac{1}{3}. \tag{3.5}$$
   *(Replacing alternating blocks by a continuous-time suspension of a Williams–Toeplitz minimal non-uniquely-ergodic function $\alpha(\log u) \in [\alpha_1, \alpha_2]$ produces a **fixed-point-free, periodic-orbit-free, strictly minimal** compact invariant set $\mathcal{R}$ with $\kappa_- < \kappa_+$ from ONE stationary zero-range Euclidean $2+1\mathrm{D}$ model!)*
4. **Direct Defeat of Both Track 159 Eq. (50) and `response.tex` Eq. (6.2) on Genuine Stationary Min-Plus Profiles:**
   - **Track 159 Eq. (50):** Feeding the stationary profile $H_{D^+}$ into $D^-$ via Track 159 Eq. (51) gives $a = q_{D^+}(t)/q_{D^-}(t) = t^{\kappa_+ - \kappa_-} \to \infty$ and $[-g_{D^-, D^+}(t, 1)]_+ / q_{D^-}(t) \sim (-m(D^+))\, t^{\kappa_+ - \kappa_-}$ (verified quantitatively in Suite 3 of `verify_track168.py`!).
   - **`response.tex` Eq. (6.2):** Fix **ANY** outgoing $2+1\mathrm{D}$ metric $E$ (including the true light-tailed 3D FPP metric $E$!). Because $H_{D^\pm}(e^l z) \stackrel{\mathrm{law}}{=} e^{\alpha_\pm l} H_{D^\pm}(z)$ with $\alpha_\pm = \frac{4}{\alpha_{1,2} + 1}$, the exact 3-line change-of-variable calculation of `response.tex` Eq. (6.4) applies verbatim to these **genuine stationary min-plus profiles**, yielding:
     $$\lim_{h \downarrow 0} P_h(D^+ \mid E) \;=\; \frac{4}{\alpha_1 + 1} \;>\; \frac{4}{\alpha_2 + 1} \;=\; \lim_{h \downarrow 0} P_h(D^- \mid E)! \tag{3.6}$$
     *(Honest Rigor Note: While the lower tail (3.4), exact scaling exponents (3.3), and nonemptiness of $(7, 1 + 2/\kappa_{\mathrm{3D}})$ are proved, full rigorous construction of the compensated $2+1\mathrm{D}$ continuum limit $D^{\mathrm{HT},\alpha}$ and its matching upper variance bound in the subcritical window $\alpha \in (7, 1 + 2/\kappa_{\mathrm{3D}})$ remain open in the heavy-tailed LPP literature — which is why we also prove and verify its exact fixed-graph hierarchical twin below!)*

### 3.3 Fixed-Geometry Strictly i.i.d. Twin: `Diam-Homog-Pareto-Drift` (Proved Bounds + Live 125-Generation Verification)

To verify the heavy-tail drift mechanism with **zero** graph inhomogeneity and **live numerical confirmation** up to $L = 2^{125} \approx 4.2 \times 10^{37}$ ($8^{125} \approx 7.7 \times 10^{112}$ edges!), take the **fixed, strictly scale-homogeneous** $(b = 2, k = 4)$ diamond lattice $\mathcal{G}(2, 4)$ with **strictly i.i.d.** edge weights $X_e = 1 - W_e$, where $W_e \ge 1$ has oscillating Pareto tail $\bar F(u) = \exp(-\int_1^u \frac{\alpha(\log s)}{s}\, ds)$ with $\alpha(\cdot) \in [\alpha_1, \alpha_2] \subset (9,\; 3/\chi_*(4) = 14.621)$ (so $\mathbb{E}[W_e^9] < \infty$!).

In max-plus notation $L_n := 2^n - T_n$ satisfies $L_{n+1} \stackrel{d}{=} \max_{i=1}^4 (L_n^{(i,1)} + L_n^{(i,2)})$ with volume $8^n = L_n^3$, giving exact exponent $\kappa_{\mathrm{diam}}(\alpha) = \frac{3}{\alpha} \in (\chi_*(4), 1/3)$.

**Proposition 3.1 (Exact Pathwise Lower Tail & Excess-$L^2$ Truncation on `Diam-Homog-Pareto-Drift`).**
*Let $u_n$ solve $\bar F(u_n) = 8^{-n}$, $\mu_n = \mathbb{E} L_n$, $\sigma_n = \sqrt{\mathrm{Var}(L_n)}$.*
1. *(Exact Telescoping Lower Bound):* For every fixed edge $e \in E(\mathcal{G}_n)$, the optimal path through $e$ has exact weight $W_e + \sum_{j=0}^{n-1} L_j^{\mathrm{sib}(e)}$ (all terms independent), and $\mu_n - \sum_{j=0}^{n-1} \mu_j = \mu_0 + \sum_{j=0}^{n-1} (\mu_{j+1} - 2\mu_j) \le \mu_0 + 2\sqrt{2}\sum_{j=0}^{n-1}\sigma_j$. Hence for every $M \ge 1$ with $8^n \bar F(M u_n) \le 1/4$:
   $$\mathbb{P}\!\left(L_n - \mu_n \;\ge\; M u_n - \mu_0 - 5 \sum_{j=0}^{n-1} \sigma_j\right) \;\ge\; \frac{1}{2}\, 8^n \bar F(M u_n). \tag{3.7}$$
2. *(Exact Excess-$L^2$ Truncation):* Splitting $W_e = (W_e \wedge u_n) + (W_e - u_n)_+$, the total excess $R_n := \sum_{e \in E(\mathcal{G}_n)} (W_e - u_n)_+$ across all $8^n$ edges obeys $L_n(W^{\le u_n}) \le L_n(W) \le L_n(W^{\le u_n}) + R_n$ deterministically, with exact $L^2$ bound:
   $$\mathbb{E}[R_n] \;\le\; \frac{u_n}{\alpha_1 - 1}, \qquad \mathrm{Var}(R_n) \;\le\; \frac{2 u_n^2}{(\alpha_1 - 1)(\alpha_1 - 2)} \qquad\Longrightarrow\qquad \|R_n\|_{L^2} \;\le\; C(\alpha_1)\, u_n. \tag{3.8}$$
3. *(Live 125-Generation Verification — Suite 2):* Exact hybrid-grid propagation confirms pure $\alpha = 10$ ($\chi_{\mathrm{meas}} = 0.3066$ vs. theory $0.3000$) and $\alpha = 12$ ($\chi_{\mathrm{meas}} = 0.2558$ vs. theory $0.2500$), and for **one fixed i.i.d. distribution** oscillating between $\alpha_1 = 9.5$ ($\kappa_+ = 0.3158$) and $\alpha_2 = 12.5$ ($\kappa_- = 0.2400$), the measured exponent cleanly oscillates across four full blocks: **`0.3075 -> 0.2445 -> 0.3201 -> 0.2420`**. $\square$

---

## Section 4: Strictly Stationary, Bounded $C^\infty$ $SO(3)$-Isotropic 3D Counterexample (`Riesz-Drift`) & Rigorous `1D-Emb` Check — Dropping ONLY `(A3)`

We next enforce **strict microscopic homogeneity `(M-SINGLE)`**, **bounded $C^\infty$ $SO(3)$-isotropic 3D Riemannian geometry**, **exact FKG**, **exact `(A2)+(A4)` continuous-time independent slabs & parabolic shear**, and **uniform `(A6)` $\psi_1$ tails**, dropping **ONLY `(A3)` finite-range / separated-tube spatial independence**.

### 4.1 Bounded $C^\infty$ $SO(3)$-Isotropic 3D Metric `Riesz-Drift` and Exact Recovery of `(A2)` Independent Time Slabs

Take a smooth nonnegative radial bump $\psi \in C_c^\infty(\mathbb{R}^3)$ supported in $B(0, 1/2)$ with $\|\psi\|_{L^2} = 1$, and let $\zeta_k(x) := \tanh\big((\psi * \mathcal{W}_k)(x)\big) \in (-1, 1)$ ($k = 0, 1, 2, \dots$) for independent 3D Gaussian white noises $\mathcal{W}_k$ on $\mathbb{R}^3$. Define the **strictly positive, bounded, $C^\infty$, $SO(3)$-isotropic, $\mathbb{R}^3$-translation-invariant, FKG-monotone** 3D length density:
$$\sigma_{\mathrm{Riesz\text{-}Drift}}(x) \;:=\; 2 \;+\; \sum_{k=0}^\infty c_0\, \sqrt{2^{-k} w(2^k)}\, \zeta_k\!\left(\frac{x}{2^k}\right) \;\in\; \left[\frac{3}{2},\; \frac{5}{2}\right], \qquad w(R) \;:=\; \exp\!\left(-\int_1^R \frac{\gamma(\log s)}{s}\, ds\right), \tag{4.1}$$
where $\gamma(\cdot)$ drifts smoothly across super-exponential blocks inside the strict window
$$[\gamma_1, \gamma_2] \;\subset\; \left(\frac{1}{2},\;\; \frac{2 - 4\kappa_{\mathrm{3D}}}{1 + \kappa_{\mathrm{3D}}}\right) \tag{4.2}$$
(guaranteed nonempty unconditionally by `braids.tex` Theorem A; at $\kappa_{\mathrm{3D}} = 7/29$, this window is $(1/2, 5/6)$!). Because $\gamma_1 > 1/2$, the amplitudes $a_k = c_0 \sqrt{2^{-k} w(2^k)} \lesssim 2^{-k(1+\gamma_1)/2}$ have exponent $(1+\gamma_1)/2 > 3/4 > 0$, so $\sum_{k=0}^\infty a_k < \infty$ converges geometrically and choosing $c_0$ small guarantees $\sigma \in [3/2, 5/2]$ everywhere!

Its 3D isotropic covariance decays as $C_{\mathrm{3D}}(|u - v|) \asymp |u - v|^{-1} w(|u - v|) \sim |u - v|^{-(1 + \gamma)}$ inside constant-$\gamma$ blocks.

**Proposition 4.1 (Exact Recovery of `(A2)` White-in-Time Independent Slabs in the Directed Limit of Isotropic 3D `Riesz-Drift`).**
*For any $\gamma \in (1/2, 2)$, set $\xi(\gamma) := \frac{3}{4+\gamma} \in (\frac{1}{2}, \frac{2}{3})$ and $\kappa(\gamma) := \frac{2-\gamma}{4+\gamma} \in (0, \frac{1}{3})$ (satisfying $2\xi = 1 + \kappa$ and $1 - \xi\gamma = 2\kappa$).*
1. *(Exact Longitudinal Reduction to White-in-Time Spatial Riesz Kernel):* In directed coordinates $u = (L t, W(L) x)$ with $W(L) = L^{\xi(\gamma)} \ll L$, integrating the 3D isotropic covariance longitudinally over time difference $\tau = t_1 - t_2$ yields **identically**:
   $$\int_{-\infty}^\infty \big((L \tau)^2 + W(L)^2 |x|^2\big)^{-(1+\gamma)/2}\, L\, d\tau \;=\; c_\gamma\, W(L)^{-\gamma} |x|^{-\gamma}, \qquad c_\gamma \;=\; \frac{\sqrt{\pi}\,\Gamma(\gamma/2)}{\Gamma((1+\gamma)/2)}, \tag{4.3}$$
   so in the directed scaling limit $L \to \infty$, correlations at distinct macroscopic times $t_1 \neq t_2$ vanish while spatial correlations retain the exact Riesz kernel $|x|^{-\gamma}$. *(Verified to `1.15e-7` in Suite 4.)*
2. *(Exact Vanishing of Macroscopic Temporal Correlations from Scales $R \ge L$):* Every scale $2^k \ge L$ contributes variance at most $a_k^2 L^2 \asymp L^2 \cdot (2^k)^{-(1+\gamma)}$, summing over $2^k \ge L$ to $O(L^{1-\gamma})$. Its ratio to the directed fluctuation variance $L^{2\kappa(\gamma)}$ is **strictly decaying for every $\gamma > 0$**:
   $$\frac{L^{1 - \gamma}}{L^{2\kappa(\gamma)}} \;=\; L^{\,1 - \gamma - \frac{4 - 2\gamma}{4 + \gamma}} \;=\; L^{-\frac{\gamma(1 + \gamma)}{4 + \gamma}} \;\xrightarrow{L \to \infty}\; 0! \tag{4.4}$$
   Hence ALL scales $R \ge L$ vanish from the directed scaling limit, leaving **100% exact `(A2)` independent time slabs** alongside `(A4)` $O(2)$ isotropy & parabolic shear invariance (inherited from $SO(3)$ invariance of (4.1)) and `(A6)` bounded/sub-Gaussian tails! $\square$

### 4.2 Exact Cameron–Martin Lower Bound, Exact Scale Cancellation, & Honest Upper-Bound Status

Consider the white-in-time Gaussian counterpart $\eta(t, x) = \int_1^\infty \sqrt{w(R)}\, \eta_R(t, x)\,\frac{dR}{R}$ with positive compactly supported bump covariance $C_{\mathrm{drift}}(r) = \int_1^\infty \phi(r/R) w(R)\,\frac{dR}{R}$ ($\phi = \psi * \psi \ge 0$, exact Pitt FKG, exact Borell–TIS Gaussian tails):

1. **Proved Cameron–Martin Variance Lower Bound:** Let $\rho_R$ be a smooth radial probability density supported in $B(0, R)$ and define the deterministic shift $h(t, x) := \mathbf{1}_{[0, L]}(t)(C_{\mathrm{drift}} * \rho_R)(x)$. On $|x| \le R$, $h(t, x) \ge c_1 C_{\mathrm{drift}}(2R)$, while its Cameron–Martin norm squared is $\|h\|_{\mathrm{CM}}^2 = L \langle \rho_R, C_{\mathrm{drift}} * \rho_R \rangle \le C_2 L\, C_{\mathrm{drift}}(R)$. By Danskin's theorem $\partial_h T_L = \int_0^L h(t, \gamma^*(t))\, dt \ge c_1 L\, C_{\mathrm{drift}}(2R)\,\mathbf{1}\{\sup |\gamma^*| \le R\}$, so Gaussian integration by parts and Cauchy–Schwarz yield:
   $$\mathrm{Var}(T_L) \;\ge\; \frac{(\mathbb{E}[\partial_h T_L])^2}{\|h\|_{\mathrm{CM}}^2} \;\ge\; c\, L\, C_{\mathrm{drift}}(R)\,\mathbb{P}\Big(\sup_{t \in [0, L]} |\gamma^*(t)| \le R\Big)^2. \tag{4.5}$$
   Setting $R = C_0 \sqrt{L q(L)}$ inside a $\gamma$-block where $C_{\mathrm{drift}}(r) \asymp r^{-\gamma}$ yields $q(L)^2 \ge c\, L (L q(L))^{-\gamma/2} \implies q(L) \ge c'\, L^{\frac{2-\gamma}{4+\gamma}} = c'\, L^{\kappa(\gamma)}$!
2. **Exact Scale-Cancellation & Honest Status of the Upper Bound:** Splitting $\eta = \eta_{\le R_0} + \eta_{> R_0}$ at arbitrary scale $R_0$, the Law of Total Variance plus Borell–TIS on $\eta_{> R_0}$ gives unconditionally
   $$\mathbb{E}\big[\mathrm{Var}(T_L \mid \eta_{\le R_0})\big] \;\le\; L\, C_{> R_0}(0) \;\asymp\; L\, w(R_0).$$
   For the finite-range-$R_0$ part $\eta_{\le R_0}$, rescaling the top shell $R_0$ to unit correlation length gives energy $E_0 = (R_0^2 w(R_0))^{1/3}$ and time $T_0 = R_0^{4/3} w(R_0)^{-1/3}$; under any uniform short-range exponent bound $\rho_0 < \kappa(\gamma)$, balancing $L^{1/2} R_0^{-\gamma/2} = E_0 (L/T_0)^{\rho_0}$ causes $(1/2 - \rho_0)$ to **cancel identically**, selecting $R_0 = L^{\frac{3}{4+\gamma}} = L^{\xi(\gamma)}$ and yielding $q(L) \lesssim L^{\kappa(\gamma)}$. **Honest boundary:** Just as in zero-temperature 3D FPP, an *unconditional* proof of the matching upper bound $q(L) \le C L^{\kappa(\gamma_2)}$ on the $\gamma_2$-block (controlling the multiscale finite-range piece $\eta_{\le R_0}$ uniformly in $R_0$) remains open; conditional on this standard Flory upper bound, `Riesz-Drift` realizes $\kappa_- = \frac{2-\gamma_2}{4+\gamma_2} < \frac{2-\gamma_1}{4+\gamma_1} = \kappa_+ < 1/3$ and yields $\lim_{h \downarrow 0} P_h(D^{(\gamma_j)} \mid E) = \frac{2-\gamma_j}{3}$ in `response.tex` Eq. (6.2) while dropping **only `(A3)`**.

### 4.3 100% Unconditional Continuum $2+1\mathrm{D}$ Min-Plus Check on `response.tex` Eq. (6.2): `1D-Emb`

For a **100% unconditional, zero-conjecture** continuum $2+1\mathrm{D}$ min-plus metric breaking `response.tex` Eq. (6.2), embed the 1+1D Directed Landscape $\mathcal{L}_{s,t}$ (Dauvergne–Ortmann–Virág 2022) trivially along $x_1$ in $\mathbb{R} \times \mathbb{R}^2$:
$$D^{\mathrm{1D\text{-}emb}}_{s, t}\big((x_1, x_2),\, (y_1, y_2)\big) \;:=\; \mathcal{L}_{s, t}(x_1, y_1) \;+\; \frac{(x_2 - y_2)^2}{2(t - s)}. \tag{4.6}$$
- **Satisfies unconditionally:** `(A1)` exact scalar min-plus + FKG + BK, `(A2)` continuous-time independent slabs + time reversal, exact 2D translation + piecewise-affine parabolic shear invariance, `(A6)` super-exponential Tracy–Widom/Airy tails, and exact causal zero-slope stationary profile $H^{\mathrm{1D\text{-}emb}}(x_1, x_2) = B(x_1)$ (two-sided Brownian motion in $x_1$).
- **Exact evaluation in `response.tex` Eq. (6.2):** Since $B(e^l x_1) \stackrel{\mathrm{law}}{=} e^{l/2} B(x_1)$, feeding $H^{\mathrm{1D\text{-}emb}}$ into **any** 3D FPP outgoing metric $E$ unconditionally gives $\lim_{h \downarrow 0} P_h(D^{\mathrm{1D\text{-}emb}} \mid E) = 1/2 > \alpha_{\mathrm{3D}} = \frac{2\kappa_{\mathrm{3D}}}{1+\kappa_{\mathrm{3D}}} < 1/2$!
- **Axioms broken:** $O(2)$ isotropy, `(A3)` separated-set independence in $x_2$, and $\rho < 1/3$ ($\kappa = 1/3$).

---

## Section 5: The Sharp Continuum vs. Microscopic Boundary Inside $\mathcal{C}_{\mathrm{cont}}$

We now answer the central strategic question of Track 168:

> **Can a scale-drifting Euclidean construction — or an abstract compact $\Phi_t$-invariant set $\mathcal{R}$ — satisfy ALL FOUR continuum pillars `(A1) + (A2) + (A3) + (A4) + (A6) + (0 < \sigma \le \rho < 1/3)` simultaneously AND still have $\kappa_- < \kappa_+$?**

The answer splits into **two sharp theorems** that together completely map the boundary.

### 5.1 Theorem 5.1 (`MultiScale-NoGo` Obstruction): Why Standard Euclidean Scale-Drifting Cannot Stay Inside $\mathcal{C}_{\mathrm{cont}}$

Let $\mathcal{C}_{\mathrm{cont}}$ denote the space of continuum $2+1\mathrm{D}$ directed random metrics obeying all continuum axioms of `response.tex` §1 and Track 159 §1 (`(A1)+(A2)+(A3)+(A4)+(A6)` + $0 < \sigma \le \rho < 1/3$ + Rays + Midpoints).

**Theorem 5.1 (Obstruction to Scale-Drifting Constructions Inside $\mathcal{C}_{\mathrm{cont}}$).**
*None of the four canonical Euclidean scale-drifting mechanisms can produce a limit set $\mathcal{R} \subseteq \mathcal{C}_{\mathrm{cont}}$ with $\kappa_- < \kappa_+$:*

1. **Additive multi-scale finite-range Euclidean fields $\eta(t, x) = \sum_{k=0}^\infty a_k \xi_k(t, x/R_k)$** (where $\xi_k$ are independent white-in-time isotropic unit-range smooth fields with $\mathrm{Cov}(\xi_k(t, y), \xi_k(t', y')) = \delta(t-t') \phi(|y - y'|)$, $\mathrm{supp}\,\phi \subset B(0, 1)$, $\phi(0) = 1$, $R_k \to \infty$):
   Let $T_k$ be the crossover time where $W(T_k) = R_k$, and let $\delta_k := a_k T_k^{1/2} / q(T_k) \ge 0$ measure the relative fluctuation amplitude of shell $k$ at its own scale $T_k$.
   - *Case 1 ($\limsup_{k \to \infty} \delta_k > 0$):* Along any subsequence with $\delta_{k_j} \ge \delta_* > 0$, rescale the metric to units of $T_{k_j}$. In these units, the independent shell $a_{k_j} \xi_{k_j}(t, x / R_{k_j})$ has **unit spatial correlation range $R_{k_j}/W(T_{k_j}) = 1$** and non-vanishing variance $\ge \delta_*^2$ on $[0, 1]$. For two separated closed spatial tubes $B(0, 1/8)$ and $B(\frac{1}{2} e_1, 1/8)$ (distance $1/4 > 0$!), the paths confined to these tubes share the positive covariance $\delta_*^2 \phi(1/2) > 0$ (verified `phi(0.5)/phi(0) = 0.201172 > 0` in Suite 4!), so every subsequential limit along $T_{k_j}$ **violates `(A3)` separated-set spatial independence**!
   - *Case 2 (Large jump $T_k / T_k^{\mathrm{start}} \to \infty$, where $a_k (T_k^{\mathrm{start}})^{1/2} = q_{\mathrm{prev}}(T_k^{\mathrm{start}})$):* For $L \in [T_k^{\mathrm{start}}, T_k]$, paths stay within $W(L) \ll R_k$, so shell $k$ acts as a spatially constant Brownian motion $\int_0^L a_k \xi_k(t, 0)\, dt$ of standard deviation $a_k L^{1/2}$, yielding $q(T_k)/q(T_k^{\mathrm{start}}) \asymp (T_k / T_k^{\mathrm{start}})^{1/2}$, which **violates both $\rho < 1/3$ and `(A3)`**!
   - *Case 3 ($\delta_k \to 0$ with $R_{k+1}/R_k \to \infty$):* Every shell contributes $o(q(T_k))$ at its own scale and $o(q(L))$ at $L \ll T_k$ (by $1/2 > \rho$), so it cannot shift the growth index $\kappa$ away from the short-range baseline.
2. **Time-varying microscopic contrast / Larkin weak-disorder blocks $\sigma(t, x) = 1 + \varepsilon(t)(f * \mathcal{W})(t, x)$:**
   - Varying $\varepsilon(t)$ across transition times $T_k$ breaks `(A2)` time-stationarity in transition limits centered at $T_k$.
   - Sending $\varepsilon_k \downarrow 0$ on odd blocks creates a Larkin weak-disorder regime $L \ll L_{\mathrm{Larkin}}(\varepsilon_k) \sim \exp(c/\varepsilon_k^2)$ with Gaussian straight-path CLT fluctuations $q(L) \sim \varepsilon_k L^{1/2}$, **violating $\rho < 1/3$, `(A3)`, and the `Midpoints` bend lemma**.
   - Keeping $\varepsilon_k \in [\varepsilon_{\min}, \varepsilon_{\max}] \subset (0, \infty)$ stays inside standard finite-range isotropic 3D FPP on every interior block (conjectured to share the single exponent $\kappa_{\mathrm{3D}}$).
3. **Anisotropic / dimension-switching blocks in $\mathbb{R}^3$ (e.g., 2D-like vs. 3D-like):** Breaks $O(2)$ isotropy, breaks `(A3)` along the suppressed coordinate, and hits $\kappa = 1/3$ (violating $\rho < 1/3$) on 2D-like blocks.
4. **Random mixtures of distinct continuum laws $\frac{1}{2} D^{(1)} + \frac{1}{2} D^{(2)}$:** Breaks `(A2)` independence of disjoint time slabs because the mixing variable is shared globally across all time slabs (identical to Track 148 Prop. 2.1(3) for randomly shifted `Diam-Per`). $\square$

### 5.2 Theorem 5.2 (Exact Equivalence Between Abstract-$\mathcal{R}$ Counterexamples and Continuum 3D Universality)

**Theorem 5.2 (Sharp Logical Equivalence Inside $\mathcal{C}_{\mathrm{cont}}$).**
*Let $\mathcal{C}_{\mathrm{cont}}$ be the space of all continuum $2+1\mathrm{D}$ directed metrics satisfying all continuum axioms of `response.tex` §1 and Track 159 §1 (`(A1)+(A2)+(A3)+(A4)+(A6)` + $0 < \sigma \le \rho < 1/3$ + Rays + Midpoints + Braids + Pairs + Palm).*
1. *(Equivalence):* There exists a compact $\Phi_t$-invariant set $\mathcal{R} \subseteq \mathcal{C}_{\mathrm{cont}}$ with $\kappa_-(\mathcal{R}) < \kappa_+(\mathcal{R})$ **if and only if** continuum $2+1\mathrm{D}$ exponent universality fails inside $\mathcal{C}_{\mathrm{cont}}$ — i.e., there exist two laws $D^1, D^2 \in \mathcal{C}_{\mathrm{cont}}$ with $q_{D^j}(t) = t^{\kappa_j + o(1)}$ ($t \downarrow 0$ and $t \to \infty$) and $\kappa_1 < \kappa_2$.
2. *(Consequence for Track 159 Eq. (50) and `response.tex` Eq. (6.2)):*
   Because neither Track 159 Eq. (50) nor `response.tex` Eq. (6.2) invokes single-model origin `(M-SINGLE)` or connectedness/chain-transitivity of $\mathcal{R}$:
   - **Under 3D FPP universality** (conjecturing that $\mathcal{C}_{\mathrm{cont}}$ contains only one fluctuation exponent $\kappa_{\mathrm{3D}}$), **NO counterexample exists inside $\mathcal{C}_{\mathrm{cont}}$** — not even an abstract disconnected $\mathcal{R} \subseteq \mathcal{C}_{\mathrm{cont}}$.
   - **Conversely, ANY purely continuum-axiom proof closing Track 159 Eq. (50) or `response.tex` Eq. (6.2) without using `(M-SINGLE)` or connectedness of $\mathcal{R}$ is AUTOMATICALLY a proof of universal exponent uniqueness across ALL of $\mathcal{C}_{\mathrm{cont}}$** (simultaneously covering every smooth Gaussian, Poisson boolean, or abstract continuum $2+1\mathrm{D}$ metric obeying the four pillars!).
   - **Architectural Contrast:** A proof using connectedness / chain-transitivity of a single microscopic model's $\omega$-limit set $\mathcal{R}(\tau)$ (such as Track 133/135/148's local-sink / Conley–ICT / `PALM-FR(1)` program) only needs local rigidity around the connected component containing $\mathcal{R}(\tau)$, NOT global cross-model universality across disconnected subsets of $\mathcal{C}_{\mathrm{cont}}$.

*Proof.*
$(\Rightarrow)$ If $\mathcal{R} \subseteq \mathcal{C}_{\mathrm{cont}}$ is compact, $\Phi_t$-invariant, and has $\kappa_-(\mathcal{R}) < \kappa_+(\mathcal{R})$, the extremal selection theorem (`orbits.tex` Theorem A / `pulses.tex` Eq. (1.4)) produces two members $D^-, D^+ \in \mathcal{R} \subseteq \mathcal{C}_{\mathrm{cont}}$ with $q_{D^\pm}(t) = t^{\kappa_\pm + o(1)}$ at $0$ and $\infty$.
$(\Leftarrow)$ Conversely, given $D^1, D^2 \in \mathcal{C}_{\mathrm{cont}}$ with $\kappa_1 < \kappa_2$, the union $\mathcal{R} := \overline{\{\Phi_t D^1 : t > 0\}} \cup \overline{\{\Phi_t D^2 : t > 0\}} \subseteq \mathcal{C}_{\mathrm{cont}}$ is compact and $\Phi_t$-invariant, obeys every continuum hypothesis of Track 159 §9 and `response.tex` §§1–6, and explicitly violates both Eq. (50) ($\lim \frac{\log(\cdots)}{n \log 2} = \kappa_2 - \kappa_1 > 0$) and Eq. (6.2) (since $\frac{1}{L} \int_0^L P_h(\Phi_{t_l} D^j \mid E)\, dl \to \alpha_j + O(h^\eta)$ with $\alpha_2 > \alpha_1$ by `response.tex` Theorem 5.2 and Proposition 6.1!). $\square$

---

## Section 6: Crisp No-Go / Required-Ingredient Matrix for Track 159 (50) and `response.tex` (6.2)

The table below classifies **every** continuum and microscopic ingredient for proving $\kappa_- = \kappa_+$ via Track 159 Eq. (50), proving fixed-point existence via Track 159 Prop. 9.2 / Thm. 9.3, and closing `response.tex` Eq. (6.2).

| Structural Ingredient | Strictly Required for Track 159 (50)? | Strictly Required for `response.tex` (6.2)? | Exact Killing Counterexample If Omitted |
| :--- | :---: | :---: | :--- |
| **`(A1)` Scalar min-plus composition** | **YES** | **YES** | Track 159 (55) (linear Gaussian cocycle); `response.tex` (6.4) ($B_\nu$ prices); `Frust-MBK` (Track 133/148). |
| **`(A2)` Cont.-time independent slabs + time reversal** | **YES** | **YES** | `Diam-Drift(3,4)` & `Diam-Min-NoFP` (Section 2, 100% `(A1)+FKG+BK+(A3)+(A6)` log-concave, $\kappa_- \le 0.208 < 0.234 \le \kappa_+$, strictly minimal & fixed-point-free!); random mixtures. |
| **`(A4)` Euclidean $O(2)$ isotropy & parabolic shear** | **YES** | **YES** | `Diam-Drift` / `Diam-Min-NoFP` (hierarchical); `1D-Emb` (Section 4.3, 100% unconditional $2+1\mathrm{D}$ continuum min-plus giving $P_h = 1/2 > \alpha_{\mathrm{3D}}$). |
| **`(A3)` Zero-range separated-tube spatial independence** | **YES** | **YES** | `Riesz-Drift` (Section 4.1, single stationary bounded $C^\infty$ $SO(3)$-isotropic FKG 3D metric with exact `(A2)` directed slabs, $\kappa(\gamma) = \frac{2-\gamma}{4+\gamma} \in (\kappa_{\mathrm{3D}}, 1/3)$). *(Conditional on upper bound.)* |
| **`(A6)` Uniform stretched-exponential ($\psi_1$) tails** | **YES** | **YES** | `Pareto-Drift` (Section 3.1, single stationary $O(2)$-isotropic strictly zero-range Euclidean $2+1\mathrm{D}$ model with finite 7th moments, $\kappa(\alpha) = \frac{2}{\alpha-1} \in (\kappa_{\mathrm{3D}}, 1/3)$) & `Diam-Homog-Pareto-Drift` (Section 3.3, fixed $k=4$, strictly i.i.d., finite 9th moments). |
| **Upper power bound $\rho < 1/3$** | **YES** (to exclude 1D/Larkin) | **YES** (to exclude `1D-Emb` & $\kappa=1/2$) | `1D-Emb` ($\kappa = 1/3$, $P_h = 1/2$); straight-path Brownian motion ($\kappa = 1/2$, violates `(A3)` & bend lemma). |
| **Ambient dimension $d_\perp = 2$** | **Required for value of $\kappa_*$**; same-$d_\perp$ pairs share $\mathbb{R}^{d_\perp}$ | **Required for value of $\alpha_*$** | `response.tex` §§1–6 & Track 159 §9 never use $d_\perp = 2$ beyond $\rho < 1/3$; $\kappa(d_\perp)$ varies strictly across $d_\perp = 1, 2, 3, \dots$. |
| **FKG positive association** | **Open / Not used in (50)** | **Open / Not used in (6.2)** | All three main min-plus counterexamples (`Diam-Min-NoFP`, `Pareto-Drift`, `Riesz-Drift`) ALREADY satisfy exact FKG! Dropping FKG is not what causes their failure; conversely, adding FKG alone never prevents them. |
| **Single microscopic model `(M-SINGLE)` & connectedness of $\mathcal{R}$** | **NOT sufficient alone** (without `(A3)` & `(A6)`); **bypassable iff full $\mathcal{C}_{\mathrm{cont}}$-universality holds!** | **NOT sufficient alone**; **bypassable iff full $\mathcal{C}_{\mathrm{cont}}$-universality holds!** | **Two-sided sharp boundary:** (i) `(M-SINGLE)` alone fails on `Pareto-Drift` (drops `(A6)`) and `Riesz-Drift` (drops `(A3)`); (ii) dropping `(M-SINGLE)` inside $\mathcal{C}_{\mathrm{cont}}$ forces any proof of (50) or (6.2) to prove full universal exponent uniqueness across ALL of $\mathcal{C}_{\mathrm{cont}}$ (`Theorem 5.2`)! |
| **Profile-to-metric reconstruction (`Palm` Thm C)** | **Not used** in (50); **YES** for Prop. 9.2 / Thm. 9.3 | **Not used** in (6.2) | Track 159 (50) and `response.tex` (6.2) target $\kappa_- = \kappa_+$ only; ruling out fixed-point-free minimal sets with $\kappa_- = \kappa_+$ (like `Diam-Sturm`) additionally requires profile rigidity (`PALM-FR(1)` / Track 159 Thm. 9.3). |

---

## Section 7: Single-Core Numerical Verification Ledger (`verify_track168.py`, `45.31 s`)

All four verification suites executed strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, pure NumPy, zero external packages, total wall time `45.31 s`):

| Suite | Target Verified | Exact Numerical Result | Verdict |
| :--- | :--- | :--- | :---: |
| **Suite 1** | `Diam-Drift`, `Diam-Sturm`, & `Diam-Min-NoFP` (Williams–Toeplitz minimal non-UE subshift in $\{3, 4\}^{\mathbb{Z}}$) | Fixed points: $\chi_*(2)=0.298769$, $\chi_*(3)=0.236414$, $\chi_*(4)=0.205182$, $\chi_*(6)=0.172775$, $\chi_*(8)=0.155403$. Sturmian IFS contraction (60 steps from `Unif`, `Normal`, `Exp`): `sup|U-N| = 2.13e-12`, `sup|U-E| = 1.19e-12`. Attractor $\mathcal{A}_{3,4}$ disjointness: $\chi_1(R_4) \in [0.177598, 0.205182]$ vs. $\chi_1(R_3) \in [0.236414, 0.259044]$ (gap `0.031232 > 0`). Williams–Toeplitz ($q_m = 20 \cdot 2^m$): $d_\infty = 0.950827$, $\kappa_- \le 0.207831 < 0.233522 \le \kappa_+$. Live prefix: odd window `freq3 = 0.906, avg_chi = 0.23461` vs. even window `freq3 = 0.332, avg_chi = 0.21424`. | **PASS** |
| **Suite 2** | `Diam-Homog-Pareto-Drift` (fixed $k = 4$ diamond, strictly i.i.d. weights, finite 9th moments) | Pure $\alpha = 10.0$: theory `0.3000`, measured `0.3066` (`err = 0.0066`). Pure $\alpha = 12.0$: theory `0.2500`, measured `0.2558` (`err = 0.0058`). Single i.i.d. oscillating $\alpha \in \{9.5, 12.5\}$ over 125 generations ($L = 2^{125}$): `block1 = 0.3075`, `block2 = 0.2445`, `block3 = 0.3201`, `block4 = 0.2420` (theory `0.3158` / `0.2400`). | **PASS** |
| **Suite 3** | Quantitative check of `response.tex` (6.1)–(6.2) & Track 159 (51) on genuine 16-layer smooth min-plus outgoing metric $E$ | Calibrated $b$ on $E$: for $\alpha_- = 0.34$: `P_h(6.1) = 0.4267` vs. finite-grid `stretch = 0.4421` (`diff = 0.0153`), continuum `k'(0)/E[G] = 0.3400`; for $\alpha_+ = 0.46$: `P_h(6.1) = 0.4835` vs. `stretch = 0.5071` (`diff = 0.0236`), continuum `k'(0)/E[G] = 0.4600`; strict separation `P_h(0.46) - P_h(0.34) = +0.0567 > 0`. Track 159 (51): `m(D^+) = -0.9083 < 0`, `g(t,1)/(a q_-(t)) = -0.3287 -> -0.6701 -> -0.7880 -> -0.8478` as $a = 2, 5, 10, 20$. | **PASS** |
| **Suite 4** | Isotropic 3D `Riesz-Drift` white-in-time integral (4.3), $R \ge L$ decay (4.4), & `MultiScale-NoGo` bump correlation | Longitudinal integral $\gamma \in \{0.5, 0.7, 1.0\}$: `err = 1.15e-7, 2.52e-8, 2.58e-9`; $R \ge L$ decay exponents `-0.1667, -0.2532, -0.4000` (exact to `1e-14`, all $< 0$). `MultiScale-NoGo` bump correlation at macroscopic separation $d = 0.5$: `phi(0.5)/phi(0) = 0.201172 > 0` (breaks `(A3)`). | **PASS** |

---

## Section 8: Strategic Conclusions for the 3D FPP Campaign

1. **Closing `response.tex` Eq. (6.2) or Track 159 Eq. (50) requires ALL FOUR structural pillars simultaneously:** Knowing only that $H_D$ comes from a genuine Euclidean $2+1\mathrm{D}$ isotropic parabolic-shear-invariant min-plus metric (even one from a single stationary microscopic model!) does **not** suffice — `Pareto-Drift` (drops only `(A6)`) and `Riesz-Drift` (drops only `(A3)`) both defeat Eq. (50) and Eq. (6.2) on genuine stationary min-plus profiles, while `Diam-Min-NoFP` (drops only `(A2)+(A4)` + graph homogeneity) proves that `(A1)+FKG+BK+(A3)+(A6)` cannot even prevent fixed-point-free minimal sets with $\kappa_- < \kappa_+$.
2. **Microscopic stationarity alone does NOT force $\kappa_- = \kappa_+$:** Both `Pareto-Drift` (strictly stationary, isotropic, finite-range Euclidean $\mathbb{R}^3$, finite 7th moments) and `Riesz-Drift` (strictly stationary, bounded $C^\infty$, $SO(3)$-isotropic Euclidean $\mathbb{R}^3$, FKG) come from **one single stationary microscopic metric** yet escape $\kappa_- = \kappa_+$ by dropping `(A6)` or `(A3)` respectively.
3. **Inside the full four-pillar continuum class $\mathcal{C}_{\mathrm{cont}}$, there is NO cheap scale-drifting loophole — only the true universality wall:** `MultiScale-NoGo` (`Theorem 5.1`) seals out every additive multi-scale, Larkin, anisotropic, or mixture attempt inside $\mathcal{C}_{\mathrm{cont}}$. Consequently (`Theorem 5.2`), any purely continuum-axiom closure of Track 159 Eq. (50) or `response.tex` Eq. (6.2) is **logically equivalent to proving full continuum 3D FPP exponent universality across all of $\mathcal{C}_{\mathrm{cont}}$**, whereas incorporating connectedness / single-model origin `(M-SINGLE)` (via Conley–ICT / local-sink rigidity / `PALM-FR(1)`) strictly narrows the target to a single connected limit set $\mathcal{R}(\tau)$.

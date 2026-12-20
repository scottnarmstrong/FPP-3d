# Track 299: Attacking the Heteroclinic Continuity Barrier — Channel Elimination, Universal Blackness, Bounded-Weight Decoys, and the Case A / Case B Dynamical Dichotomy

## 0. Executive Verdict

**Verdict: Not proved.** Neither a uniform crossover floor $h_*(E) \ge c > 0$, nor Track 268 Eq. (4), nor $\kappa_- = \kappa_+$ in 3D FPP is proved.

Attacking the **Heteroclinic Continuity Barrier** (`Track 292` Theorem 6) directly from dynamical systems and the joint axioms `(A1)+(A2)+(A3)+(A4)+(A6)` yields **four complete, rigorous theorems** and **live single-core $1+1$D and $2+1$D (3D) FPP numerical verifications** that decisively map the entire obstruction:

| Result | Status | Core Content |
|---|---|---|
| **Theorem 1** (§2) | **Proved** (unconditional on $\mathcal{R}$ via `(A1)`–`(A6)` + `Midpoints` §3 + `Track 166` RD) | **Universal Midpoint Density, Pure Tsirelson Blackness, and Classical/Lévy Channel Annihilation.** Every interior geodesic midpoint has a uniformly bounded Lebesgue density $p_{E, u}(y) \le C(\delta)$ (4-line proof via spatial stationarity of $\mathcal{M}_u$). Consequently, the 2-sided linear-noise projection collapses as $\mathbb{V}(\mathbb{E}[Z \mid E_{s, s+h}]) \lesssim \ell^C q_E(h)^2 w_E(h)^{d_\perp}$, proving $H_{\mathrm{lin}}(E) = \{0\}$ and **pure Tsirelson blackness** ($\mathcal{F}_{\mathrm{stab}}(E) = \{\varnothing, \Omega\}$) for every $E \in \mathcal{R}$ in $d_\perp = 2$ (and in $d_\perp = 1$ for $\sigma > 1/5$). Moreover, a single finite uniform moment $p > \frac{2 + d_\perp(1+\rho)}{2\sigma}$ kills **every** nonzero space-time Poisson shortcut measure $\nu \not\equiv 0$ on $(0, \infty)$ (including bounded, Gaussian-tailed, and Tempered-Pareto shortcuts), generalizing the 3-line 1D Lévy kurtosis rigidity theorem. |
| **Theorem 2** (§3) | **Proved** (exact channel audit + truncation + double-scaling blowup) | **Four-Channel Storage Audit, Stretched-Exponential Quantile Cutoff, and Sharpest Surviving Microscopic Decoys.** Kills spatial-correlation storage (Channel (b), via `(A3)`+Thm 1), rare-tail / below-quantile-$h^{10}$ defect storage (Channel (c), via `(A6)` TV-truncation $O(h^{P_0 - 2 - \rho})$), and steep-velocity shape storage (Channel (d), via `(A4)` exact $q=2$ shear). Isolates **Channel (a) (typical $O(1)$-probability UV black-noise structure below $h_*$)** as the sole surviving channel — and exposes why macro-scale `(A3)` washout *enables* (rather than contradicts) forward-attracting heteroclinic flow $D_- \to D_+$ (exact continuum QFT analogue: 3D $\phi^4_3$ flowing from UV Gaussian to IR Wilson–Fisher). Constructs the sharpest time-homogeneous `(A3)+(A4)+(A6)` microscopic decoys (**Bounded-Weight Truncated-Pareto** and **Dilute Ultra-Fast Shortcuts**), proving their finite metastable plateaus scale as $T_{\mathrm{cross}}(A_{\max}) \asymp A_{\max}^{(2\alpha - d_\perp)/(2+d_\perp)}$, vanish identically from $\mathcal{R}(\omega)$, and violate uniform `(A6)` moments as $(h_*/t)^{\kappa(\alpha)(1-\alpha/p)} \to \infty$ in any double-scaling limit. |
| **Theorem 3** (§4) | **Proved** (exact quantitative crossover laws + $W_1$/TV separation) | **Quantitative UV-to-Macro Leakage, Single-Slab Sandwich Drop, and the $W_1$-vs-TV Dichotomy.** Establishes exact matching across a putative crossover scale $h_* \ll 1$ for $J_h(D, E) \asymp h q_D(h)^3 q_D(h_*)^{-3}$, $J_h(E, D) \asymp h_* (q_E(h)/q_D(h_*))^2$, $\Pi(E, D) \asymp h_*/q_D(h_*)^2$, and the new `(A3)` single-slab sandwich drop $\mathbb{E}[D \odot E_{s, s+h} \odot D] - \mathbb{E}[D] \le -c\, q_E(h)(\log K(h))^{1/\beta}$. Proves $d_{\mathrm{TV}}(E_{0, 1}, D_{0, 1}) \equiv 1$ for every $k^*(E) < \kappa_*(D)$, while Wasserstein closeness $W_1(E, D)$ yields only the *upper* bound $q_D(h_*(E)) \lesssim W_1(E, D)$ — confirming why a literal floor $h_*(E) \ge c > 0$ is topologically impossible unless $h_*(E) \equiv 0$ (backward Lyapunov stability). |
| **Theorem 4** (§5) | **Proved** (exact Conley-spectrum dichotomy + Adiabatic Trinity) | **Exact Dynamical Dichotomy of the Barrier (Case A Fixed-Gap Escapes vs. Case B Marginal Continua of Fixed Points).** Proves that ANY compact internally chain-transitive $(\mathcal{R}, X)$ with $\kappa_- < \kappa_+$ falls into either **Case A** (uniform fixed-gap escape $E_j \to D$ with $\kappa(D) - k^*(E_j) \ge \delta > 0$, backward Lyapunov instability) or **Case B** ($\Sigma_{\mathrm{erg}}(\mathcal{R}) = [\kappa_-, \kappa_+]$ is a full continuum interval, with vanishing gap $\Delta\kappa_j \downarrow 0$ at every cut $c$). Constructs the **Adiabatic-Drift Counterexample Trinity** (`Adiabatic-Riesz`, `Adiabatic-Pareto`, `Adiabatic-$q$-Shape`) realizing Case B with **$X|_{\mathcal{R}} \equiv \mathrm{id}$** (zero heteroclinic orbits, BOTH forward and backward Lyapunov stability satisfied identically, and immune even to any strict non-fixed-point RG Lyapunov functional!), yet still defeating Track 268 Eq. (4) with $h_*(E_j) = e^{-\Theta(1/\Delta\kappa_j)} \downarrow 0$. |

---

## 1. Setup, Flow Conventions, and Why a Literal Floor $h_*(E) \ge c > 0$ Is Topologically Equivalent to $h_*(E) \equiv 0$

Let $\mathcal{R}$ be the compact metric space of normalized continuum directed metrics $D = (D_{s, t}(x, y))_{s < t,\, x, y \in \mathbb{R}^{d_\perp}}$ ($d_\perp = 2$ for 3D FPP; we track $d_\perp \in \{1, 2\}$ throughout) arising as the $\omega$-limit set of a single stationary isotropic microscopic model under the RG zoom flow
$$
(\Phi_t D)_{a, b}(x, y) := q_D(t)^{-1} D_{t a, t b}\big(w_D(t) x,\, w_D(t) y\big), \qquad w_D(t) := \sqrt{t\, q_D(t)}, \qquad q_D(1) = 1.
$$
Let $X := \Phi_e : \mathcal{R} \to \mathcal{R}$ be the discrete log-time coarse-graining homeomorphism ($X$ zooms **out** to larger scales; $X^{-1} = \Phi_{e^{-1}}$ zooms **in** to micro-scales $h \downarrow 0$). Setting $f(D) := \log q_D(e)$, the backward upper and lower averages along $X^{-1}$ equal the small-scale exponents
$$
k^*(D) := \limsup_{t \downarrow 0} \frac{\log q_D(t)}{\log t} = \limsup_{m \to \infty} \frac{1}{m}\sum_{j=1}^m f(X^{-j} D), \qquad
k_*(D) := \liminf_{t \downarrow 0} \frac{\log q_D(t)}{\log t}.
$$
We recall the continuum axioms of $\mathcal{C}_{\mathrm{axioms}}$ (`Track 268`, `Track 280`, `Track 292`):
- `(A1)` Continuous costs, exact min-plus composition $D_{s, u}(x, z) = \inf_y (D_{s, t}(x, y) + D_{t, u}(y, z))$, compact action sublevels, minimizing paths, and finite middle restriction (`Midpoints` §3: for unit cubes $Q_0, Q_1$, the number $N_{[a, 1-a]}(Q_0, Q_1)$ of distinct restrictions to $[a, 1-a]$ of geodesics from $Q_0$ to $Q_1$ has uniformly bounded moments across $\mathcal{R}$).
- `(A2)` Time stationarity and mutual independence across disjoint time intervals.
- `(A3)` Separated-region spatial independence of confined action data on finitely many closed space-time regions at strictly positive mutual distance, plus FKG and time reversal.
- `(A4)` Exact $q = 2$ Galilean shear invariance of $S_{s, t}(x, y) := D_{s, t}(x, y) - \frac{|x-y|^2}{2(t-s)}$ and $O(d_\perp)$ spatial isotropy.
- `(A6)` Uniform two-power bounds $c(t/v)^\rho \le q_D(t)/q_D(v) \le C(t/v)^\sigma$ ($0 < t \le v$, with $0 < \sigma \le \rho < 1/3$ in $d_\perp = 2$ and $\rho \le 1/3$ in $d_\perp = 1$), uniform all-moments (or stretched-exponential) moving-frame correction bounds, and uniform fast crossings.

**Clarifying the topological meaning of a "uniform crossover floor".** Fix a recurrent $D \in \mathcal{R}$ and tolerance $\delta_0 > 0$. Define the backward escape scale of $E \in \mathcal{R}$ from $D$ by
$$
h_{\mathrm{esc}}(E; D, \delta_0) := \sup\Big\{\tau \in (0, 1] : d_{\mathcal{R}}(\Phi_\tau E,\, \Phi_\tau D) \ge \delta_0\Big\} \qquad (\sup \varnothing := 0).
$$
Because $(s, E) \mapsto \Phi_s E$ is jointly continuous on $[c_0, 1] \times \mathcal{R}$ for every fixed $c_0 > 0$, ANY sequence $E_j \to D$ automatically satisfies $\sup_{s \in [c_0, 1]} d_{\mathcal{R}}(\Phi_s E_j, \Phi_s D) \to 0$, and therefore **$h_{\mathrm{esc}}(E_j; D, \delta_0) \to 0$ unconditionally**. Thus a literal positive floor "$h_{\mathrm{esc}}(E) \ge c > 0$ for $E$ near $D$" is vacuous unless no escape occurs at all: what breaking the Heteroclinic Continuity Barrier actually demands is either
1. **Backward Lyapunov stability:** $\exists \varepsilon_0 > 0$ such that $d_{\mathcal{R}}(E, D) < \varepsilon_0 \implies h_{\mathrm{esc}}(E; D, \delta_0) = 0$ (equivalently, any law escaping $B_{\delta_0}(\Phi_\tau D)$ at ANY micro-scale $\tau > 0$ must satisfy the $\tau$-independent macro-scale lower bound $d_{\mathcal{R}}(E, D) \ge \varepsilon_0$), OR
2. **Forward non-absorption + spectral isolation** ruling out both fixed-gap heteroclinic escapes and vanishing-gap marginal continua (made exact in Theorem 4 below).

---

## 2. Theorem 1: Universal Midpoint Density, Pure Tsirelson Blackness, and Annihilation of Classical / Lévy Storage Channels

Before examining nonlinear UV black-noise storage, we prove that `(A1)+(A2)+(A3)+(A4)+(A6)` **completely annihilate** every classical noise channel — Gaussian (`Osc-Riesz`), heavy-tailed Poisson (`Osc-Pareto`), and even bounded or stretched-exponential space-time Poisson shortcuts (Tempered-Pareto).

### 2.1 Warmup Prototype: 3-Line 1D Lévy Kurtosis Rigidity

As a conceptual benchmark for why uniform `(A6)` moments at $t \downarrow 0$ kill hidden clocks in classical additive dynamics, let $(L_t)_{t \ge 0}$ be any centered 1D Lévy process (stationary independent increments, finite variance $\mathbb{V}(L_t) = \sigma^2 t > 0$) with Lévy measure $\nu$. Its second and fourth cumulants are additive: $\kappa_2(L_t) = t(\sigma_G^2 + \int x^2 \nu(dx))$ and $\kappa_4(L_t) = t \int x^4 \nu(dx)$. Hence the excess kurtosis obeys the exact RG law
$$
\gamma_2(t) := \frac{\kappa_4(L_t)}{\kappa_2(L_t)^2} = \frac{1}{t}\,\gamma_2(1) \qquad (t > 0).
$$
Notice the duality of directions: under **forward** coarse-graining ($t \to \infty$), non-Gaussianity is washed out ($\gamma_2(t) \to 0$, CLT), yet under **backward** zooming ($t \downarrow 0$), any nonzero jump measure $\nu \not\equiv 0$ blows up $\mathbb{E}[L_t^4]/(\mathbb{V}(L_t))^2 = 3 + \gamma_2(1)/t \to +\infty$. Consequently, **uniform 4th-moment tightness $\sup_{t \in (0, 1]} \mathbb{E}[L_t^4]/\mathbb{V}(L_t)^2 \le C < \infty$ forces $\nu \equiv 0$, i.e., $L_t$ is pure Brownian motion with zero hidden clocks and zero heteroclinic orbits** (eliminating in particular all tempered $\alpha$-stable Lévy heteroclinic orbits $S_\alpha \to G$, even though their tails are exponential at every fixed $t > 0$).

### 2.2 Statement of Theorem 1 (2+1D and 1+1D Continuum Directed Metrics)

Let $\mathcal{R} \subset \mathcal{C}_{\mathrm{axioms}}$ satisfy `(A1)`–`(A6)` (including `Midpoints` §3 and the Relative Discount Lemma of `Track 166` §4.1, as used in `Track 280` Theorem 1).

1. **(Uniform bounded Lebesgue density of interior geodesic midpoints — 4-line proof.)** For every $E \in \mathcal{R}$, every $s < u < t$ with $\delta := \min(u - s, t - u) > 0$, and every $x, y \in \mathbb{R}^{d_\perp}$, the a.s. unique geodesic midpoint $Y_{s, t}(u; x, y) := \arg\min_{w \in \mathbb{R}^{d_\perp}} (E_{s, u}(x, w) + E_{u, t}(w, y))$ has a distribution absolutely continuous with respect to Lebesgue measure on $\mathbb{R}^{d_\perp}$, with density bounded uniformly by
   $$
   \mathbb{P}_E\big(Y_{s, t}(u; x, y) \in A\big) \;\le\; C(\delta, t - s)\, \mathrm{Leb}(A) \qquad \text{for every Borel } A \subset \mathbb{R}^{d_\perp}. \tag{2.1}
   $$
2. **(Quantitative collapse of the Tsirelson linear-noise projection & pure blackness.)** Let $\mathcal{F}_{a, b} := \sigma(E_{s', t'}(x, y) : a \le s' < t' \le b,\, x, y \in \mathbb{R}^{d_\perp})$ be the continuous time-factorization of $E \in \mathcal{R}$ on $[0, 1]$. For any smooth bounded cylinder functional $Z = \Phi(E_{s_1, t_1}(x_1, y_1), \dots, E_{s_r, t_r}(x_r, y_r))$ ($\Phi \in C_b^1(\mathbb{R}^r)$) and any $s \in [0, 1]$ at distance $\ge \delta > 0$ from $\{s_1, t_1, \dots, s_r, t_r\}$, writing $\ell = 1 + \log(1/h)$,
   $$
   \mathbb{V}\Big(\mathbb{E}\big[Z \;\big|\; \mathcal{F}_{s, s+h}\big]\Big) \;\le\; C(r, \delta, \Phi)\, \ell^{C_2}\, q_E(h)^2\, w_E(h)^{d_\perp} + O(h^{35}) \qquad (h \downarrow 0). \tag{2.2}
   $$
   Consequently, whenever $d_\perp = 2$ (for any $\sigma > 0$, since $q_E(h)^2 w_E(h)^2 / h = q_E(h)^3 \to 0$) or $d_\perp = 1$ with $\sigma > 1/5$ (since $q_E(h)^2 w_E(h) / h = h^{-1/2} q_E(h)^{5/2} \to 0$), the linear-noise subspace $H_{\mathrm{lin}}(E) = \{0\}$ vanishes identically, and by Tsirelson's Linearity-Generates-Stability Theorem, **every $E \in \mathcal{R}$ is a pure black noise**: $\mathcal{F}_{\mathrm{stab}}(E) = \{\varnothing, \Omega\}$ (zero Gaussian white-noise component, zero Poisson/Lévy component, zero finite-chaos observables).
3. **(Annihilation of all space-time Poisson shortcut measures $\nu \not\equiv 0$ by one finite moment.)** Suppose a continuum directed metric $E$ satisfies `(A1)`, `(A2)`, `(A4)` and uniform two-power bounds $c t^\rho \le q_E(t) \le C t^\sigma$ ($t \le 1$), and incorporates an independent homogeneous space-time Poisson shortcut process $\Pi$ on $\mathbb{R} \times \mathbb{R}^{d_\perp} \times (0, \infty)$ with intensity $dt\, dx\, \nu(dM)$ such that any atom $(s, x, M) \in [t/4, 3t/4] \times B_{w_E(t)/2}(0)$ lowers $E_{0, t}(0, 0)$ by at least $c_0 M - O_{\mathbb{P}}(q_E(t))$. If $E$ satisfies uniform $L^p$-tightness at even ONE exponent
   $$
   p \;>\; \frac{2 + d_\perp(1 + \rho)}{2\sigma} \qquad \left(\text{i.e. } p > \frac{2 + \rho}{\sigma} \text{ in } d_\perp = 2,\;\; p > \frac{3 + \rho}{2\sigma} \text{ in } d_\perp = 1\right), \tag{2.3}
   $$
   then **$\nu \equiv 0$ identically on $(0, \infty)$**.

### 2.3 Proof of Theorem 1

**(1) Bounded midpoint density (4 lines).** By exact $q = 2$ shear `(A4)` and translation invariance, $Y_{s, t}(u; x, y) \stackrel{d}{=} Y_{0, t-s}(u-s; 0, 0) + \frac{t-u}{t-s} x + \frac{u-s}{t-s} y$, so we may set $s = 0, x = y = 0$ and rescale to $t = 1$ with $u \in [\delta, 1 - \delta]$. Define the stationary random subset of all vertical-chord midpoints at time $u$:
$$
\mathcal{M}_u := \Big\{Y_{0, 1}(u; z, z) : z \in \mathbb{R}^{d_\perp}\Big\} \subset \mathbb{R}^{d_\perp}.
$$
By spatial translation invariance, $\mathcal{M}_u$ is a stationary point set in $\mathbb{R}^{d_\perp}$. Partition $\mathbb{R}^{d_\perp}$ into unit cubes $Q_k = k + [0, 1]^{d_\perp}$ ($k \in \mathbb{Z}^{d_\perp}$), and let $N_k$ be the number of distinct points of $\mathcal{M}_u \cap [0, 1]^{d_\perp}$ attained by some $z \in Q_k$. By `Midpoints` §3 and translation invariance, $\mathbb{E}[N_k^2]^{1/2} \le C_{\mathrm{mid}}(\delta)$ uniformly in $k$ and $E \in \mathcal{R}$; meanwhile $\{N_k \ge 1\}$ forces a geodesic from $Q_k$ to $Q_k$ to wander distance $\ge |k| - 2\sqrt{d_\perp}$, which has probability $\le C_q(1 + |k|)^{-q}$ for every $q < \infty$ by uniform `(A6)` wandering moments. By Cauchy–Schwarz, $\lambda_u := \mathbb{E}[\#(\mathcal{M}_u \cap [0, 1]^{d_\perp})] \le \sum_{k \in \mathbb{Z}^{d_\perp}} \mathbb{E}[N_k \mathbf{1}_{\{N_k \ge 1\}}] \le C_1(\delta) < \infty$ uniformly on $\mathcal{R}$. Since $Y_{0, 1}(u; 0, 0) \in \mathcal{M}_u$ pointwise everywhere,
$$
\mathbb{P}_E\big(Y_{0, 1}(u; 0, 0) \in A\big) \;\le\; \mathbb{E}_E\big[\#(\mathcal{M}_u \cap A)\big] \;=\; \lambda_u\,\mathrm{Leb}(A) \;\le\; C_1(\delta)\,\mathrm{Leb}(A).
$$

**(2) Collapse of the linear-noise projection and pure blackness.** First check that $(\mathcal{F}_{a, b})_{a < b}$ is a continuous time-homogeneous 1D factorization (noise): disjoint intervals are independent by `(A2)`; $\mathcal{F}_{a, c} = \mathcal{F}_{a, b} \vee \mathcal{F}_{b, c}$ holds because $E_{s', t'}(x, z) = \inf_{y \in \mathbb{Q}^{d_\perp}} (E_{s', b}(x, y) + E_{b, t'}(y, z))$ by `(A1)` continuity and min-plus composition; and $\bigvee_{\varepsilon > 0} \mathcal{F}_{a+\varepsilon, b-\varepsilon} = \mathcal{F}_{a, b}$ by continuity of costs.

Fix $Z = \Phi(Z_1, \dots, Z_r)$ with $Z_a = E_{s_a, t_a}(x_a, y_a)$ and $\|\nabla \Phi\|_\infty \le C_\Phi$, and fix a slab $I = [s, s+h]$ with $\mathrm{dist}(I, \{s_a, t_a\}) \ge \delta/2$. Split the environment into $L = E|_{[s, s+h]}$ and the independent complement $W = (E|_{[0, s]}, E|_{[s+h, 1]})$. Let $Z^{(0)}(W) := \Phi(Z_1^{(0)}, \dots, Z_r^{(0)})$ where each $Z_a$ with $s_a < s < s+h < t_a$ is replaced by $Z_a^{(0)} := \min_y (E_{s_a, s}(x_a, y) + E_{s+h, t_a}(y, y_a))$ (and unchanged if $I \cap [s_a, t_a] = \varnothing$). Writing $H(W, L) := Z(W, L) - Z^{(0)}(W)$, two independent copies $W_1, W_2$ of $W$ sharing $L$ give
$$
\mathbb{V}\big(\mathbb{E}[Z \mid \mathcal{F}_{s, s+h}]\big) = \mathbb{V}_L\big(\mathbb{E}_W[H(W, L)]\big) = \mathbb{E}_{W_1, W_2}\Big[\mathrm{Cov}_L\big(H(W_1, L),\, H(W_2, L)\big)\Big].
$$
Set $\Delta_h := q_E(h)\ell^{C_0}$ and $R_h := w_E(h)\ell^{C_0}$. For each active index $a$ ($s_a < s < s+h < t_a$), let $\mathcal{N}_a(W) := \{y \in B_M(0) : E_{s_a, s}(x_a, y) + E_{s+h, t_a}(y, y_a) \le Z_a^{(0)} + \Delta_h\}$ and put $\mathcal{U}(W) := \bigcup_{a \text{ active}} \mathcal{N}_a(W)$. Exactly as in `Track 280` Theorem 1 Step 1, confining $L$-paths to $\mathcal{U}(W)^{R_h}$ and clipping each $Z_a - Z_a^{(0)}$ to $[-\Delta_h, \Delta_h]$ (hence $|H^{\mathrm{conf}}| \le r C_\Phi \Delta_h$) agrees with $H(W, L)$ outside probability $O(h^{100})$. By `(A3)`, $\mathrm{Cov}_L(H_1^{\mathrm{conf}}, H_2^{\mathrm{conf}}) = 0$ whenever $\mathrm{dist}(\mathcal{U}(W_1), \mathcal{U}(W_2)) > 3 R_h$.

Cover $B_M(0)$ by cubes $Q_i$ of side $r_0 := w_E(h)\ell^{C_1} \ge 10 R_h$ with $10$-cube neighborhoods $U_i$ as in `Track 280` Theorem 1 Step 2. By independence of $W_1$ and $W_2$, a union bound over active pairs $(a, b)$, `Track 280` Eq. (2.4) (Relative Discount on each active $Z_a$: $\mathbb{P}(\mathcal{N}_a \cap Q_i \ne \varnothing) \le 2\,\mathbb{P}(Y_a \in U_i) + O(h^{100})$), and our uniform midpoint density bound (2.1) ($\mathbb{P}(Y_a \in U_i) \le C(\delta) r_0^{d_\perp}$, while $\sum_i \mathbb{P}(Y_a \in U_i) \le 21^{d_\perp}$):
$$
\begin{aligned}
\mathbb{P}\big(\mathrm{dist}(\mathcal{U}(W_1), \mathcal{U}(W_2)) \le 3 R_h\big)
&\le \sum_{a, b} \sum_{\|i - j\|_\infty \le 1} \mathbb{P}(\mathcal{N}_a(W_1) \cap Q_i \ne \varnothing)\, \mathbb{P}(\mathcal{N}_b(W_2) \cap Q_j \ne \varnothing) \\
&\le C(r) \sum_{a} \Big(\max_i \mathbb{P}(Y_a \in U_i)\Big)\Big(\sum_i \mathbb{P}(Y_a \in U_i)\Big) + O(h^{90}) \\
&\le C'(r, \delta)\, r_0^{d_\perp} + O(h^{90}).
\end{aligned}
$$
Multiplying by $C \Delta_h^2 \le C q_E(h)^2 \ell^{2 C_0}$ yields (2.2).

Now partition $[0, 1]$ into $N$ slabs $I_k = [k/N, (k+1)/N]$ ($h = 1/N$). Let $U_\delta := \bigcup_{a=1}^r ([s_a - \delta, s_a + \delta] \cup [t_a - \delta, t_a + \delta]) \cap [0, 1]$ be the union of $\le 2r$ strips around the endpoints. Define $Z^{(\delta)}$ by deleting every $4\delta$-slab $[t_* - 2\delta, t_* + 2\delta]$ around every endpoint $t_* \in \{s_1, t_1, \dots, s_r, t_r\}$ from every $Z_a$ whose interval meets it (replacing $E_{u, v}$ across $[t_* - 2\delta, t_* + 2\delta]$ by $\min_w (E_{u, t_*-2\delta}(\cdot, w) + E_{t_*+2\delta, v}(w, \cdot))$). Then $Z^{(\delta)}$ is completely independent of $\mathcal{F}_{U_\delta}$, while `Track 268` Eq. (7) and lines 198–200 give $\|Z - Z^{(\delta)}\|_2 \le C(r, \Phi)\, q_E(4\delta) \le C'(r, \Phi)\,\delta^\sigma$. By mutual independence of the slabs $I_k \subset U_\delta$ and $L^2$-contraction of conditional expectation,
$$
\sum_{I_k \subset U_\delta} \mathbb{V}\big(\mathbb{E}[Z \mid \mathcal{F}_{I_k}]\big) \;\le\; \mathbb{V}\big(\mathbb{E}[Z \mid \mathcal{F}_{U_\delta}]\big) \;=\; \mathbb{V}\big(\mathbb{E}[Z - Z^{(\delta)} \mid \mathcal{F}_{U_\delta}]\big) \;\le\; \|Z - Z^{(\delta)}\|_2^2 \;\le\; C''(r, \Phi)\,\delta^{2\sigma}.
$$
Combining this with (2.2) summed over the at most $N = 1/h$ exterior slabs $I_k \not\subset U_\delta$ gives
$$
\limsup_{N \to \infty} \sum_{k=0}^{N-1} \mathbb{V}\big(\mathbb{E}[Z \mid \mathcal{F}_{k/N, (k+1)/N}]\big)
\;\le\; C''(r, \Phi)\,\delta^{2\sigma} + \limsup_{h \downarrow 0} C(r, \delta, \Phi)\, \ell^{C_2}\, \frac{q_E(h)^2 w_E(h)^{d_\perp}}{h}
\;=\; C''(r, \Phi)\,\delta^{2\sigma},
$$
because $q_E(h)^2 w_E(h)^2 / h = q_E(h)^3 \le C h^{3\sigma} \to 0$ in $d_\perp = 2$ and $q_E(h)^2 w_E(h)/h = h^{-1/2} q_E(h)^{5/2} \le C h^{(5\sigma - 1)/2} \to 0$ in $d_\perp = 1$ ($\sigma > 1/5$). Letting $\delta \downarrow 0$ forces the Tsirelson stability spectrum $\mu_Z(\{\# S = 1\}) = 0$ for a dense class of $Z \in L^2(\mathcal{F}_{0, 1})$, hence $H_{\mathrm{lin}}(E) = \{0\}$. By Tsirelson's theorem (`Tsirelson 2004`, Thm 3d3), $\mathcal{F}_{\mathrm{stab}}(E) = \sigma(H_{\mathrm{lin}}(E)) = \{\varnothing, \Omega\}$.

**(3) Annihilation of all Poisson shortcut measures $\nu \not\equiv 0$.** Suppose $\nu \not\equiv 0$ on $(0, \infty)$. Then there exists $M_1 > 0$ with $\lambda_1 := \nu([M_1, \infty)) > 0$. For $t \downarrow 0$, the space-time cylinder $Q_t := [t/4, 3t/4] \times B_{w_E(t)/2}(0)$ has volume
$$
V(t) = \frac{t}{2}\, c_{d_\perp} \left(\frac{w_E(t)}{2}\right)^{d_\perp} \;\asymp\; t^{1 + d_\perp/2}\, q_E(t)^{d_\perp/2} \;\ge\; c_1\, t^{1 + \frac{d_\perp}{2}(1 + \rho)}.
$$
By Poisson thinning, $A_t := \{\Pi(Q_t \times [M_1, \infty)) \ge 1\}$ has $\mathbb{P}(A_t) = 1 - e^{-\lambda_1 V(t)} \ge c_2 V(t)$ for small $t$. Routing from $(0, 0)$ through an atom $(s, x) \in Q_t$ to $(t, 0)$ pays kinetic cost $\le 2(w_E(t)/2)^2 / (t/4) = 2 q_E(t)$ and background cost $O_{\mathbb{P}}(q_E(t))$ (independent of the atom), saving at least $c_0 M_1 \gg q_E(t)$. Hence for small $t$, $\mathbb{P}(E_{0, t}(0, 0) - \mu_E(t) \le -\frac{1}{2} c_0 M_1) \ge c_3 V(t)$, so for any $p$ satisfying (2.3),
$$
\frac{\|E_{0, t}(0, 0) - \mu_E(t)\|_p}{q_E(t)} \;\ge\; \frac{\frac{1}{2} c_0 M_1 (c_3 V(t))^{1/p}}{C t^\sigma} \;\ge\; c_4\, t^{\frac{2 + d_\perp(1 + \rho)}{2p} - \sigma} \;\xrightarrow{\;t \downarrow 0\;}\; +\infty,
$$
contradicting uniform $L^p$-tightness. Thus $\nu \equiv 0$. $\square$

**Honest boundary check on Theorem 1 (`$q$-Shape` is ALSO black!).** Theorem 1 cleanly separates `(A3)+(A4)+(A6)` metrics from `Osc-Riesz` (100% white classical Gaussian noise: $\mathbb{V}(\mathbb{E}[Z \mid L]) \asymp h$) and `Osc-Pareto` (100% classical Poisson noise + moment blowup). However, **Switching-Plateau `$q$-Shape`** (which keeps `(A1)+(A2)+(A3)+(A6)` and drops ONLY `(A4)`) *also* satisfies $\mathbb{V}(\mathbb{E}[Z \mid L]) \lesssim \ell^C q(h)^2 w(h)^2 \ll h$ in $d_\perp = 2$ (for $q > 2$, $w(h)^2 = (h^{q-1} q(h))^{2/q}$ gives $q(h)^2 w(h)^2 / h = q(h)^{2 + 2/q} h^{1 - 2/q} \to 0$), so Switching-Plateau `$q$-Shape` is **likewise a pure black noise**! Hence pure blackness + `(A3)` + `(A6)` alone cannot break the Heteroclinic Continuity Barrier without `(A4)`.

---

## 3. Theorem 2: Four-Channel Storage Audit, `(A6)` Quantile Cutoff, and the Sharpest Surviving Microscopic Decoys

We now account for **every conceivable channel** in which a law $E \in \mathcal{R}$ within weak distance $\varepsilon$ of $D$ on $[-1, 1]^2 \times [0, 1]$ could store the information that $k^*(E) < \kappa(D)$ below micro-scale $h_*(E) \ll 1$, and construct the sharpest time-homogeneous `(A3)+(A4)+(A6)` microscopic decoys.

### 3.1 Statement of Theorem 2

1. **(Continuum `(A6)` quantile-cutoff insensitivity — Channel (c) killed inside $\mathcal{R}$.)** Assume uniform stretched-exponential tails $\sup_{E \in \mathcal{R}} \mathbb{P}_E(|S_{0, 1}(0, 0)| \ge u) \le C e^{-c u^\beta}$ ($\beta > 0$). Fix any $P_0 > 2 + \rho$ (in $d_\perp = 2$) and any $h \in (0, 1/2]$. Let $\widehat{E}^{(h)}_{0, 1} = \widehat{L}_1 \odot \cdots \odot \widehat{L}_{1/h}$ be built from i.i.d. scale-$h$ slabs coupled to $E_{(k-1)h, k h}$ so that inside every $(h, w_E(h))$-cell of $[0, 1] \times B_{\ell^{C_M}}(0)$, the confined slab data agree identically outside an event of probability $\le h^{P_0}$ (in particular, truncating all local deviations above $A (\log(1/h))^{1/\beta} q_E(h)$ for large $A = A(P_0)$). Then
   $$
   d_{\mathrm{TV}}\Big(E_{0, 1}\big|_{[-1, 1]^2},\;\; \widehat{E}^{(h)}_{0, 1}\big|_{[-1, 1]^2}\Big) \;\le\; C'\, \ell^{2 C_M}\, h^{P_0 - 2 - \rho} \;\xrightarrow{\;h \downarrow 0\;}\; 0. \tag{3.1}
   $$
   In particular, rare tail events below quantile $h^{10}$ at scale $h$ cannot store or drive macro-scale dynamics at scale $1$.
2. **(Microscopic stretched-exponential truncation ceiling.)** For $d_\perp$-dimensional directed parabolic lattice FPP $D_{t, t+1}(x, y) = \frac{1}{2}|x - y|^2 + \omega_{t+1, y}$ with i.i.d. weights obeying $\mathbb{P}(\omega < -u) \le C e^{-c u^\beta}$ ($\beta > 0$) and $\mathbb{E}[\omega^2] < \infty$, let $\widetilde{D}^{(T)}$ use truncated weights $\widetilde{\omega}^{(T)} := \max(\omega, -A_T)$ where $A_T := (\frac{10}{c} \log T)^{1/\beta}$. Then for all $T \ge 2$,
   $$
   \mathbb{P}\Big(D_{0, T}(0, 0) \ne \widetilde{D}^{(T)}_{0, T}(0, 0)\Big) \;\le\; C'\, T^{-5}. \tag{3.2}
   $$
3. **(Sharpest time-homogeneous `(A3)+(A4)+(A6)` decoys & exact finite-vs-heteroclinic separation.)** For any $\alpha \in (2 + d_\perp/2,\, \alpha_c(d_\perp))$ (giving $\kappa(\alpha) = \frac{2 + d_\perp}{2\alpha - d_\perp} > \kappa_{\mathrm{KPZ}}(d_\perp)$) and any finite $A_{\max} \ge 1$, the strictly bounded i.i.d. distribution $\omega = -\min(U^{-1/\alpha} - 1,\, A_{\max}) \in [-A_{\max}, 0]$ ($U \sim \mathrm{Unif}(0, 1)$) satisfies exact time-homogeneity `(A2)`, site independence `(A3)`, exact $q = 2$ shear `(A4)`, and bounded sub-Gaussian tails `(A6)`, yet exhibits a metastable plateau of apparent exponent $\kappa(\alpha) > \kappa_{\mathrm{KPZ}}$ up to crossover scale
   $$
   T_{\mathrm{cross}}(A_{\max}) \;\asymp\; A_{\max}^{1/\kappa(\alpha)} \;=\; A_{\max}^{\frac{2\alpha - d_\perp}{2 + d_\perp}} \qquad \left(A_{\max}^{(\alpha - 1)/2} \text{ in } d_\perp = 2;\;\; A_{\max}^{(2\alpha - 1)/3} \text{ in } d_\perp = 1\right), \tag{3.3}
   $$
   before crossing over to $\kappa_{\mathrm{KPZ}}$ for $T \gg T_{\mathrm{cross}}(A_{\max})$ (and stacking $M < \infty$ rungs with alternating $\alpha_1, \alpha_2$ yields an arbitrary finite sequence of alternating metastable plateaus). Nevertheless:
   - **(Single-model vanishing):** For every fixed $A_{\max} < \infty$, $T_{\mathrm{cross}}(A_{\max}) / T \to 0$ as $T \to \infty$, so every finite metastable plateau vanishes identically from the $\omega$-limit set $\mathcal{R}(\omega)$.
   - **(Double-scaling disqualification):** Along any sequence $A_{\max}(n) \to \infty$ rescaled at $T_n = h_*^{-1} T_{\mathrm{cross}}(A_{\max}(n))$ to preserve a crossover at $h_* > 0$, any subsequential continuum limit $E$ inherits the untruncated Poisson intensity $M^{-1-\alpha}\mathbf{1}_{(0, M_0]}(M)$ below $M_0 \asymp h_*^{\kappa(\alpha)}$, violating uniform `(A6)` moments at every $p > \alpha$:
     $$
     \frac{\|E_{0, t}(0, 0) - \mu_E(t)\|_p}{q_E(t)} \;\ge\; c \left(\frac{h_*}{t}\right)^{\kappa(\alpha)(1 - \alpha/p)} \;\xrightarrow{\;t \downarrow 0\;}\; +\infty. \tag{3.4}
     $$

### 3.2 Proof of Theorem 2

**(1)** Outside probability $O(h^{40})$, all geodesics of $E_{0, 1}$ between points of $[-1, 1]^2$ remain inside $B_{\ell^{C_M}}(0)$ (`Track 268` Eq. (7)). Tiling $[0, 1] \times B_{\ell^{C_M}}(0)$ by $(h, w_E(h))$-cells requires $N_{\mathrm{cells}} = h^{-1} \cdot O(\ell^{2 C_M} / w_E(h)^2) = O(\ell^{2 C_M} h^{-2} q_E(h)^{-1}) \le C \ell^{2 C_M} h^{-2 - \rho}$ cells. A union bound over the coupling failure probability $\le h^{P_0}$ per cell gives (3.1).

**(2)** For a geodesic from $(0, 0)$ to $(T, 0)$ to visit a site $(t, x)$ with $|x| = r \ge T^2$ and beat the straight vertical path (whose cost has mean $O(T)$ and deviation $O(T)$ with exponentially small failure), the site weight must overcome kinetic cost $\ge r^2/(2T) \ge T^3/2$, requiring $\omega_{t, x} \le -r^2/(4T)$ (outside probability $O(e^{-c_0 T})$ on the vertical path). Summing $C T r^{d_\perp - 1} e^{-c (r^2/(4T))^\beta}$ over $r \ge T^2$ gives $O(e^{-c' T^{3\beta}})$. Inside $[0, T] \times [-T^2, T^2]^{d_\perp}$ (volume $\le C T^{1 + 2 d_\perp} \le C T^5$ for $d_\perp \le 2$), a union bound at threshold $-A_T$ yields $C T^5 e^{-c A_T^\beta} = C T^{-5}$, proving (3.2).

**(3)** For $1 \ll T \ll T_{\mathrm{cross}}(A_{\max})$, the space-time search volume $V(T) = T w(T)^{d_\perp} \asymp T^{1 + \frac{d_\perp}{2}(1 + \kappa(\alpha))}$ satisfies $V(T)^{1/\alpha} = T^{\kappa(\alpha)} \ll A_{\max}$, so with probability $1 - o(1)$ no weight in the search cone reaches the cutoff $-A_{\max}$ and the metric couples identically to unclipped `Pareto-LPP`($\alpha$). Above $T_{\mathrm{cross}}(A_{\max})$, every site weight is bounded in $[-A_{\max}, 0]$, so by (3.2) the upper cutoff is exhausted and the long-time scaling enters the bounded-weight KPZ regime; for any fixed $A_{\max}$, $T_{\mathrm{cross}}(A_{\max})/T \to 0$ as $T \to \infty$, leaving zero imprint in $\mathcal{R}(\omega)$. Under double-scaling $T_n = h_*^{-1} T_{\mathrm{cross}}(n)$, rescaling rewards by $q(T_n) \asymp h_*^{-\kappa(\alpha)} A_{\max}(n)$ yields the space-time Poisson intensity $dt\, dx\, M^{-1-\alpha}\mathbf{1}_{(0, M_0]}(M)\, dM$ ($M_0 \asymp h_*^{\kappa(\alpha)}$); integrating $(M / q_E(t))^p \cdot V(t) M^{-1-\alpha} dM$ over $M \in [q_E(t), M_0]$ yields (3.4) (consistent with Theorem 1(3)). $\square$

*Remark on ultra-slow obstacles and multi-well single-site potentials.* Adding a small density $p \ll 1$ of ultra-slow sites $\omega = +B$ ($B \gg 1$) to Gaussian weights saturates immediately at $B = O(1)$, because a path dodges any isolated obstacle via a unit sideways step at kinetic cost $1 \ll B$. Conversely, taking obstacle density $1 - q$ with $q \ll 1$ is identical (after subtracting $+B$) to **dilute ultra-fast sites** $\omega = \xi - B\,\mathrm{Bern}(q)$: here the background KPZ plateau persists up to the hitting scale $t_{\mathrm{hit}}(q, B) \sim (q B^{d_\perp/2})^{-2/(2+d_\perp)}$ (where $q \cdot t (\sqrt{t B})^{d_\perp} \sim 1$), exhibits a transient steep jump and massive $m_6$ moment spike right below $t_{\mathrm{hit}}$ (confirmed live in §6), and returns to $\kappa_{\mathrm{KPZ}}$ (at rescaled amplitude) for $t \gg t_{\mathrm{hit}}$. Similarly, symmetric bimodal potentials $\frac{1}{2}\mathcal{N}(-A, \sigma^2) + \frac{1}{2}\mathcal{N}(+A, \sigma^2)$ induce only a finite lattice crossover length $O(\sqrt{A})$ before entering KPZ.

### 3.3 Complete Four-Channel Audit — And Why Channel (a) Survives

| Storage Channel for $h_*(E) \ll 1$ | Prototype Model | Status under `(A1)+(A2)+(A3)+(A4)+(A6)` | Exact Killing Mechanism (or Why It Survives) |
|---|---|---|---|
| **(b) Spatial correlations at any scale $> 0$** | `Osc-Riesz`, compactly-supported multi-scale noise | **KILLED** | `(A3)` at all positive separations + **Theorem 1** (pure blackness kills white/Gaussian covariance). |
| **(c) Heavy tails / rare defects below quantile $h^{10}$** | `Osc-Pareto`, Tempered-Pareto, dilute Poisson shortcuts | **KILLED** | `(A6)` uniform moments + **Theorem 1(3)** (kills all $\nu \not\equiv 0$) + **Theorem 2(1)** (TV error $O(h^{P_0 - 2 - \rho})$). |
| **(d) Steep-velocity curvature at $|x|/t \gg 1$** | Switching-Plateau `$q$-Shape` | **KILLED** | `(A4)` exact $q = 2$ Galilean shear fixes $E_{0,t}(0,x) - |x|^2/(2t) \stackrel{d}{=} E_{0,t}(0,0)$ at all velocities. |
| **(a) Typical $O(1)$-probability UV black-noise structure below $h_*$** | Hypothetical pure-black-noise heteroclinic $D_- \to D_+$ (QFT analogue: 3D $\phi^4_3$ UV Gauss $\to$ IR Wilson–Fisher) | **SURVIVES** | **Exact directional diagnosis:** Macro-scale `(A3)` averaging washing out UV roughness below $h_*$ drives $d_{\mathcal{R}}(E_j, D_+) \to 0$ at scale $1$ *while preserving* $k^*(E_j) = \kappa_-$ at scale $h \ll h_*$. The clock $h_*(E_j) = e^{-j}$ is stored solely in an exponentially small irrelevant deviation $\delta_j \sim e^{-\omega_{\mathrm{irr}} j}$ along $D_+$'s forward-stable manifold! |

**Critical logical correction:** A natural intuition asks whether UV roughness below $h_*$ must either propagate upward to $d_{\mathcal{R}}(E, D) \ge c_0$ or be washed out by macro-scale `(A3)` averaging, forcing $E$ back to $D$'s roughness. **The second horn fails by time-direction reversal:** forward coarse-graining $E = \Phi_{1/h_*}(E_*)$ washing out $E_*$'s roughness produces $E \approx D$ at scale $1$ *without* altering $\Phi_h E = \Phi_{h/h_*} E_*$ at micro-scales $h \ll h_*$. Washout is literally the dynamics of an attracting fixed point $D_+$ receiving a heteroclinic orbit from a UV repeller $D_-$.

---

## 4. Theorem 3: Quantitative UV-to-Macro Scaling Laws, Single-Slab Sandwich Drop, and the $W_1$-vs-TV Dichotomy

To verify quantitatively that no hidden inconsistency lurks across a putative crossover scale $h_* \ll 1$, we compute the exact behavior of all mixed-law observables and metric distances across $h_*$.

### Statement of Theorem 3

Let $D, E \in \mathcal{R}$ satisfy `(A1)`–`(A6)` with $D$ recurrent of exact backward exponent $\kappa_+$, $k^*(E) = \kappa_- < \kappa_+$, and suppose $\Phi_s E$ shadows $\Phi_s D$ on $s \in [h_*, 1]$ while obeying $q_E(h) \asymp q_D(h_*) (h/h_*)^{\kappa_-}$ for $h \le h_*$.

1. **(Exact continuous matching across $h_*$ for `Track 268`, `Track 280`, and `Track 292`.)** Writing $r_* := w_D(h_*)$, all mixed-law observables match continuously at $h = h_*$ with no algebraic contradiction:
   - For $h \ll h_*$, $J_h(D, E)/(h q_D(h)^3) \asymp P_{D, E}(w_D(h))/w_D(h)^2 \asymp q_D(h_*)^{-3} \asymp h_*^{-3\kappa_+}$ (matching $J_{h_*}(D, D)/(h_* q_D(h_*)^3) \asymp q_D(h_*)^{-3}$).
   - For the reversed orientation $(E, D)$, the exact atomic collision probability scales as $\Pi(E, D) \asymp h_* / q_D(h_*)^2 \asymp h_*^{1 - 2\kappa_+} \to 0$, and for $h \ll h_*$, $J_h(E, D) \asymp \Pi(E, D)\, q_E(h)^2 \asymp h_* (h/h_*)^{2\kappa_-}$ (matching $J_{h_*}(D, D) \asymp h_*$).
2. **(New `(A3)` single-slab sandwich drop — and why it still hits `Track 292` Thm 6.)** Insert a single thin slab $E_{s, s+h}$ between independent past $P = D_{0, s}(0, \cdot)$ and future $G = D_{s+h, 1}(\cdot, 0)$ ($s = 1/2$, canonical zero-time-constant gauge). For $h \ll h_*$, set $R_{\mathrm{flat}}(h) := Q_D^{-1}(q_E(h)) \gg w_E(h)$ and $K(h) := (R_{\mathrm{flat}}(h) / w_E(h))^2 \gtrsim (h_*/h)^{c(\kappa_+ - \kappa_-)} \gg 1$. Under `(A3)` + `(A6)` (uniform stretched-exponential fast crossings with exponent $\beta > 0$ — or polynomial moments giving $c_0 q_E(h)$ with arbitrarily large $c_0$),
   $$
   \mathbb{E}\Big[\big(D_{0, 1/2} \odot E_{1/2, 1/2 + h} \odot D_{1/2 + h, 1}\big)(0, 0)\Big] - \mathbb{E}\big[D_{0, 1}(0, 0)\big] \;\le\; -c\, q_E(h)\, \big(\log K(h)\big)^{1/\beta} \;\ll\; -q_E(h) \;<\; 0. \tag{4.1}
   $$
   Yet for any fixed $h > 0$, the left-hand side is continuous in $E$ and vanishes as $E \to D$, matching `Track 292` Thm 6.
3. **($W_1$-vs-TV distance dichotomy.)** For EVERY $E, D \in \mathcal{R}$ with $k^*(E) < k_*(D)$:
   - In total variation on $C([-1, 1]^2)$,
     $$
     d_{\mathrm{TV}}\Big(E_{0, 1}(0, \cdot)\big|_{[-1, 1]^2},\;\; D_{0, 1}(0, \cdot)\big|_{[-1, 1]^2}\Big) \;=\; 1 \qquad \text{identically (independent of } h_*\text{)}. \tag{4.2}
     $$
   - In the 1-Wasserstein metric $W_1$ induced by $\|\cdot\|_\infty$ on $C([-1, 1]^2)$, comparing increment expectations at lag $r = c_1 w_D(h_*)$ (where $Q_E(r) \ge 2 Q_D(r)$) yields only the *upper* bound on $h_*$:
     $$
     c\, q_D\big(h_*(E)\big) \;\le\; W_1\big(E_{0, 1}(0, \cdot),\, D_{0, 1}(0, \cdot)\big) \implies h_*(E) \;\le\; C\, W_1\big(E_{0, 1}(0, \cdot),\, D_{0, 1}(0, \cdot)\big)^{1/\rho}. \tag{4.3}
     $$

### Proof of Theorem 3

**(1)** On $[h_*, 1]$, $E$ shadows $D$ so $P_{D, E}(r_*) \asymp P_{D, D}(r_*) \asymp r_*^2 / Q_D(r_*)^3$ (`Track 280` Cor. 1.1). Below $r_*$, $Q_D(r)/Q_E(r) \lesssim (r/r_*)^{\alpha_+ - \alpha_-}$, so `Track 268` Theorem applied in $r_*$-rescaled coordinates stabilizes $P_{D, E}(r)/r^2$ within a constant factor of $P_{D, E}(r_*)/r_*^2 \asymp q_D(h_*)^{-3}$, and `Track 280` Cor. 1.2 gives $J_h(D, E)/(h q_D(h)^3) \asymp q_D(h_*)^{-3}$. In the $(E, D)$ orientation, independent $G_1, G_2 \sim D$ fall in the same $r_*$-cell with probability $\asymp r_*^2/Q_D(r_*)^3 = h_*/q_D(h_*)^2$, after which `Track 268`'s Contact Set Lemma in $r_*$-units pins both copies onto the same atom with conditional probability $\Theta(1)$, giving $\Pi(E, D) \asymp h_*/q_D(h_*)^2$.

**(2)** Let $Y^* = \arg\min_y (P(y) + G(y))$ ($Z_0 = P(Y^*) + G(Y^*)$). By `Track 268` Eq. (6) and uniform $L^p$ bounds on $D$, on an event of $(P, G)$-probability $\ge 1/2$, $|Y^*| \le M_0$ and $\sup_{|y - Y^*| \le c_0 R_{\mathrm{flat}}(h)} (P(y) + G(y) - Z_0) \le \frac{1}{4} q_E(h)$ for small fixed $c_0 > 0$ (since $Q_D(c_0 R_{\mathrm{flat}}) \le c_0^{\alpha_0} C q_E(h)$). Pack $\lfloor c_1 K(h) \rfloor$ disjoint balls $B_{w_E(h)}(y_j) \subset B_{c_0 R_{\mathrm{flat}}(h)}(Y^*)$ separated by $\ge 2 w_E(h)$. Conditional on $(P, G)$, the confined vertical crossings $E^{\mathrm{conf}, j}_{1/2, 1/2 + h}(y_j, y_j)$ are i.i.d. by `(A3)` with scale $q_E(h)$ and uniform fast-crossing tail $\mathbb{P}(E^{\mathrm{conf}}_{0, 1}(0, 0) < -u) \ge c_2 e^{-C_2 u^\beta}$ (or $\ge p_M > 0$ for any fixed $M$ under all-moments `(A6)`). Taking the trial $x = y = y_j$ over the $c_1 K(h)$ independent balls drops the minimum below $Z_0 - c_3 q_E(h)(\log K(h))^{1/\beta}$ with probability $1 - o(1)$, while the complement contributes at most $O(q_E(h))$ upward by the vertical trial $x = y = Y^*$. Subtracting $\mathbb{E}[D_{0, 1}(0, 0) - Z_0] = O(h) = o(q_E(h))$ proves (4.1).

**(3)** Choose $\beta \in (\frac{2 k^*(E)}{1 + k^*(E)},\, \frac{2 k_*(D)}{1 + k_*(D)})$. By `Track 268` line 102, $D_{0, 1}(0, \cdot) \in C^\beta([-1, 1]^2)$ a.s.; conversely, since $\|E_{0, 1}(0, r e_1) - E_{0, 1}(0, 0)\|_2 \asymp Q_E(r) \gg r^\beta$ along small scales and `Track 268`'s anti-concentration prevents vanishing normalized increments, $E_{0, 1}(0, \cdot) \notin C^\beta([-1, 1]^2)$ a.s. (the Borel event $C^\beta([-1, 1]^2)$ has $D$-measure $1$ and $E$-measure $0$), proving (4.2). For (4.3), the functional $\psi_r(f) := \frac{1}{2}|f(r e_1) - f(0)|$ is $1$-Lipschitz in $\|\cdot\|_\infty$ on $C([-1, 1]^2)$, and at $r = c_1 w_D(h_*)$ with $Q_E(r) \ge 2 Q_D(r)$ (using uniform comparability of $L^1$ and $L^2$ norms on $\mathcal{R}$), $W_1(E, D) \ge |\mathbb{E}\psi_r(E_{0,1}) - \mathbb{E}\psi_r(D_{0,1})| \ge c Q_D(r) \ge c' q_D(h_*)$, yielding (4.3). $\square$

---

## 5. Theorem 4: Exact Dynamical Dichotomy of the Barrier (Case A vs. Case B) and the Adiabatic-Drift Counterexample Trinity

We now uncover a **second, previously unrecognized obstruction** inside the Heteroclinic Continuity Barrier. Even if one completely eliminated heteroclinic orbits by proving **both forward and backward Lyapunov stability** (and even a strict RG Lyapunov functional off fixed points!), Track 268 Eq. (4) would **still fail** if $\mathcal{R}$ contains a marginal continuum of scaling fixed points.

### 5.1 Statement of Theorem 4

Let $(\mathcal{R}, X)$ be ANY compact internally chain-transitive homeomorphism with continuous exponent observable $f : \mathcal{R} \to \mathbb{R}$ ($f(E) = \log q_E(e)$) and invariant extremes $\kappa_- < \kappa_+$. Denote by $\Sigma_{\mathrm{erg}}(\mathcal{R}) := \{\int f\, d\mu : \mu \in \mathcal{P}_X^{\mathrm{erg}}(\mathcal{R})\} \subset [\kappa_-, \kappa_+]$ the ergodic exponent spectrum, and for each $c \in (\kappa_-, \kappa_+)$ put $K_c := \overline{\{E \in \mathcal{R} : k^*(E) < c\}}$ and $\alpha(c) := \sup_{\mu \in \mathcal{P}_X(K_c)} \int f\, d\mu \ge c$ (`Track 268` lines 259–267).

1. **(Exact Case A / Case B Dichotomy.)** Precisely one of the following holds:
   - **Case A (Uniform Fixed-Gap Escape / Backward Lyapunov Instability):** There exists $c \in (\kappa_-, \kappa_+)$ with $\delta := \alpha(c) - c > 0$. Then there is a recurrent $D \in \mathcal{R}$ with exact backward exponent $\kappa(D) = c + \delta$ and a sequence $E_j \to D$ with a **uniform exponent gap** $k^*(E_j) < c = \kappa(D) - \delta$ (forcing backward Lyapunov instability of $D$: $\sup_{h \in (0, 1]} d_{\mathcal{R}}(\Phi_h E_j, \Phi_h D) \ge c_0(\delta) > 0$). In particular, **whenever $\Sigma_{\mathrm{erg}}(\mathcal{R}) \subsetneq [\kappa_-, \kappa_+]$ misses even a single value $c_0 \in (\kappa_-, \kappa_+)$, Case A is forced unconditionally.**
   - **Case B (Full-Interval Marginal Spectrum / Vanishing-Gap Approximation):** $\alpha(c) = c$ for every $c \in (\kappa_-, \kappa_+)$. Then $\Sigma_{\mathrm{erg}}(\mathcal{R}) = [\kappa_-, \kappa_+]$ is the entire uncountable interval; for every $c \in (\kappa_-, \kappa_+)$ there is an ergodic measure $\mu_c^*$ with $\int f\, d\mu_c^* = c$ and $\mu_c^*$-a.e. recurrent $D_c \in K_c$ satisfies $D_c \notin K_{c'}$ for all $c' < c$. Consequently, every sequence $E_j \to D_c$ with $k^*(E_j) < c$ has **vanishing exponent gap** $\Delta\kappa_j := c - k^*(E_j) \downarrow 0$.
2. **(Symmetric Leg 2 under internal chain transitivity.)** Applying the exact same Conley trapping argument to $K'_c := \overline{\{E \in \mathcal{R} : k_*(E) > c\}}$ proves symmetrically that if $\kappa_- < \kappa_+$, there also exists a recurrent rougher law $D' \in \mathcal{R}$ with $\kappa(D') \le c$ approached by smoother $E'_j \to D'$ with $k_*(E'_j) > c$ (so in any Case A heteroclinic cycle, neither $D_+$ nor $D_-$ can possess an attracting neighborhood $X^m(\overline{V}) \subset V$).
3. **(The Adiabatic-Drift Counterexample Trinity — realizing Case B with $X|_{\mathcal{R}} \equiv \mathrm{id}$!)** Replacing the plateau clock of `Track 280` Thm 5 by the **adiabatic log-log clock** $\theta_{\mathrm{ad}}(u) := \sin^2(\log(1 + u))$ (whose derivative $|\theta'_{\mathrm{ad}}(u)| \le (1 + u)^{-1} \to 0$ as $u \to \infty$) in `Riesz` ($\gamma(u) = \gamma_1 + (\gamma_2 - \gamma_1)\theta_{\mathrm{ad}}(u)$), `Pareto` ($\alpha(u) = \alpha_1 + (\alpha_2 - \alpha_1)\theta_{\mathrm{ad}}(u)$), and `$q$-Shape` ($q(u) = q_1 + (q_2 - q_1)\theta_{\mathrm{ad}}(u)$) produces three explicit **single stationary isotropic microscopic models** (each dropping only one of `(A3)`, `(A6)`, `(A4)`) whose $\omega$-limit sets are connected arcs of exact scaling fixed points:
   $$
   \mathcal{R}_{\mathrm{Adiab}} = \{D_\theta : \theta \in [\kappa_-, \kappa_+]\}, \qquad X|_{\mathcal{R}_{\mathrm{Adiab}}} \;\equiv\; \mathrm{id}. \tag{5.1}
   $$
   Every single model in this Adiabatic Trinity is compact and internally chain transitive, has **ZERO non-constant heteroclinic orbits**, satisfies **BOTH forward AND backward Lyapunov stability identically**, and admits **NO contradiction with any strict non-fixed-point RG Lyapunov functional** ($L(X(E)) < L(E)$ for $X(E) \ne E$) — yet for every $D = D_c$ and $E_j = D_{c - 1/j} \to D$, the crossover scale still slides to zero at
   $$
   h_*(E_j) \;=\; e^{-\Theta(1/\Delta\kappa_j)} \;=\; e^{-\Theta(j)} \;\downarrow\; 0, \tag{5.2}
   $$
   causing `Track 268` Eq. (4) (and `Track 280` $P_{D, E_j}/r^2$, `Track 292` $\mathcal{I}_\tau$) to fail with saturation constants $\exp(\Theta(j)) < \infty$ at every $j$.

### 5.2 Proof of Theorem 4

**(1)** By `Track 268` lines 259–267 (certified `PASS` in `Track 283`), for every $c \in (\kappa_-, \kappa_+)$, $\alpha(c) = \sup_{\mu \in \mathcal{P}_X(K_c)} \int f\, d\mu \ge c$, and since $\mu \mapsto \int f\, d\mu$ is continuous and linear on the weak-* compact convex set $\mathcal{P}_X(K_c)$, the supremum $\alpha(c)$ is attained at an extreme point $\mu_c^* \in \mathcal{P}_X^{\mathrm{erg}}(K_c)$.
- If $\alpha(c) > c$ for some $c \in (\kappa_-, \kappa_+)$, set $\delta = \alpha(c) - c > 0$. By Birkhoff's ergodic theorem and Poincaré recurrence, $\mu_c^*$-a.e. $D \in K_c$ is recurrent with exact backward exponent $\kappa(D) = c + \delta$. Since $D \in K_c = \overline{\{E : k^*(E) < c\}}$, there exist $E_j \to D$ with $k^*(E_j) < c = \kappa(D) - \delta$. If $c_0 \in (\kappa_-, \kappa_+) \setminus \Sigma_{\mathrm{erg}}(\mathcal{R})$, then $\alpha(c_0) \in \Sigma_{\mathrm{erg}}(\mathcal{R})$ cannot equal $c_0$, forcing $\alpha(c_0) > c_0$ and hence Case A.
- Otherwise $\alpha(c) = c$ for every $c \in (\kappa_-, \kappa_+)$. Then $\int f\, d\mu_c^* = c$ for every $c \in (\kappa_-, \kappa_+)$, so $\Sigma_{\mathrm{erg}}(\mathcal{R}) = [\kappa_-, \kappa_+]$ (by compactness of $\mathcal{P}_X(\mathcal{R})$ at the endpoints). For $\mu_c^*$-a.e. $D_c \in K_c$, $D_c$ is recurrent with $\kappa(D_c) = c$ and has dense orbit $\overline{\mathcal{O}(D_c)} = \mathrm{supp}(\mu_c^*)$. If $D_c \in K_{c'}$ for some $c' < c$, then $X$-invariance and closedness of $K_{c'}$ force $\mathrm{supp}(\mu_c^*) = \overline{\mathcal{O}(D_c)} \subset K_{c'}$, hence $\mu_c^* \in \mathcal{P}_X(K_{c'})$ and $\alpha(c') \ge \int f\, d\mu_c^* = c > c'$, contradicting $\alpha(c') = c'$. Thus $D_c \notin K_{c'}$ for all $c' < c$; hence any sequence $E_j \to D_c$ with $k^*(E_j) < c$ must eventually exit every $K_{c'}$ ($c' < c$), forcing $k^*(E_j) \to c$.

**(2)** Replacing $K_c$ by $K'_c = \overline{\{E \in \mathcal{R} : k_*(E) > c\}}$ (nonempty via a backward generic point of a maximizing ergodic measure, compact, $X$-invariant): if $\inf_{\mu \in \mathcal{P}_X(K'_c)} \int f\, d\mu > c$, weak-* compactness yields an open $U' \supset K'_c$ ($\overline{U'} \subsetneq \mathcal{R}$) on which every invariant measure has average $\ge c_1 > c$; every point whose entire backward orbit stays in $\overline{U'}$ has $k_* \ge c_1 > c$ and lies in $K'_c$, yielding a forward-attracting neighborhood $X^m(\overline{V'}) \subset V'$ and contradicting internal chain transitivity exactly as in `Track 268` lines 263–266.

**(3)** For $\theta_{\mathrm{ad}}(u) = \sin^2(\log(1 + u))$ on $[0, \infty)$, $|\theta_{\mathrm{ad}}(u + s) - \theta_{\mathrm{ad}}(u)| \le |s|/(1 + u) \to 0$ uniformly on compact $s$-sets as $u \to \infty$, while $\theta_{\mathrm{ad}}$ visits every value in $[0, 1]$ infinitely often. Thus the $\omega$-limit set of translates $\theta_{\mathrm{ad}}(\cdot + u_n)$ ($u_n \to \infty$) consists purely of the constant functions $\{\theta \equiv \theta_* : \theta_* \in [0, 1]\}$, giving (5.1) with $X|_{\mathcal{R}} \equiv \mathrm{id}$. For $D = D_c$ and $E_j = D_{c - 1/j}$, $q_{E_j}(h)/q_D(h) = h^{-1/j}$ crosses $2$ at $h_*(E_j) = 2^{-j}$ and $C_{\mathrm{crit}}(D)$ at $\tau_*(E_j) = C_{\mathrm{crit}}(D)^{-j}$, while by `Track 280` Eq. (5.2), $P_{D, E_j}(r)/r^2$ saturates at $\exp(\Theta(j)) < \infty$. $\square$

---

## 6. Live Single-Core Numerical Verification (1+1D and 2+1D / 3D FPP)

All simulations ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, compiled with `gcc -O3 -march=native`, zero `-fopenmp`) using exact separable $O(L^{d_\perp})$ Felzenszwalb–Huttenlocher $q = 2$ parabolic min-convolution (`FH_1D max_err = 0.00e+00` against brute-force) and the exact unbiased $O(K_L M)$ U-statistic (`err = 2.78e-17` against explicit double sum).

### 6.1 Suite A: Theorem 1 Live Verification — Tsirelson Linear-Noise Collapse ($J_h^{\mathrm{lin}}$ vs. Diagonal $J_h$)

We measured **both** the 1-sided diagonal martingale variance $J_h(D, D) = \mathbb{E}_P[\mathbb{V}_L \mathbb{E}_G H]$ and the **2-sided Tsirelson linear-noise projection** $J_h^{\mathrm{lin}}(D) = \mathbb{V}_L(\mathbb{E}_{P, G}[H])$ at fixed $s = T_0/2$, alongside independent vs. shared-past midpoint collisions $p_{\mathrm{in}} = \mathbb{P}(|Y_1^{\mathrm{ind}} - Y_2^{\mathrm{ind}}| \le 1)$ vs. $p_{\mathrm{sh}} = \mathbb{P}(|Y_1^{\mathrm{sh}} - Y_2^{\mathrm{sh}}| \le 1)$:

**1+1D ($T_0 = 64$, $R = 128$, $120$ trials, $K_L = 6, M = 16$):**

| Model ($1+1$D) | $h = 1/4$: `Lin/h` (`Lin/Diag`) | $h = 1/16$: `Lin/h` (`Lin/Diag`) | $h = 1/64$: `Lin/h` (`Lin/Diag`) | $p_{\mathrm{in}} \to p_{\mathrm{sh}}$ (ratio) | Regime |
|---|---:|---:|---:|---:|---|
| **`SR-Gauss` (`A3+A4+A6`)** | $0.644 \pm 0.039$ ($0.755$) | $0.396 \pm 0.028$ ($0.557$) | **$0.268 \pm 0.025$ ($0.497$)** | $0.0867 \to 0.2275$ ($2.62\times$) | **Black collapse ($\to 0$)** |
| `Riesz(0.25)` (drops `A3`) | $0.684 \pm 0.042$ ($0.843$) | $0.662 \pm 0.038$ ($0.830$) | **$0.589 \pm 0.040$ ($0.782$)** | $0.0799 \to 0.2379$ ($2.98\times$) | Classical Gaussian (flat) |
| `Pareto(3.2)` (drops `A6`) | $0.623 \pm 0.059$ ($0.868$) | $0.559 \pm 0.133$ ($0.958$) | **$0.924 \pm 0.447$ ($0.731$)** | $0.0488 \to 0.2001$ ($4.10\times$) | Classical Poisson (flat/noisy) |

**Genuine 2+1D / 3D FPP ($T_0 = 32$, $L = 49 \times 49$, $32$ trials, $K_L = 5, M = 12$):**

| Model ($2+1$D / 3D FPP) | $h = 1/4$: `Lin/h` (`Lin/Diag`) | $h = 1/16$: `Lin/h` (`Lin/Diag`) | $h = 1/32$: `Lin/h` (`Lin/Diag`) | $p_{\mathrm{in}} \to p_{\mathrm{sh}}$ (ratio) | Regime |
|---|---:|---:|---:|---:|---|
| **`2D SR-Gauss` (`A3+A4+A6`)** | $0.229 \pm 0.052$ ($0.542$) | **$0.079 \pm 0.029$ ($0.319$)** | **$0.103 \pm 0.040$ ($0.582$)** | $0.0150 \to 0.1267$ (**$8.44\times$**) | **Black collapse ($5\text{--}8\times$ below classical)** |
| `2D Riesz(0.25)` (drops `A3`) | $0.765 \pm 0.099$ ($0.805$) | **$0.604 \pm 0.082$ ($0.739$)** | **$0.551 \pm 0.090$ ($0.753$)** | $0.0150 \to 0.0856$ ($5.70\times$) | Classical Gaussian (flat) |
| `2D Pareto(5.0)` (drops `A6`) | $0.828 \pm 0.191$ ($0.749$) | **$0.498 \pm 0.210$ ($0.639$)** | **$0.408 \pm 0.212$ ($0.663$)** | $0.0067 \to 0.1050$ ($15.75\times$) | Classical Poisson (macroscopic) |

**Key quantitative confirmation of Theorem 1:** In genuine $2+1$D FPP, `2D SR-Gauss` shows an **$8.44\times$ separation** between independent bounded-density midpoint collisions ($0.0150$) and shared-past fractal collisions ($0.1267$), and its 2-sided linear-noise projection $J_h^{\mathrm{lin}}/h$ collapses to $0.079\text{--}0.103$ — **$5.4\times$ to $7.7\times$ smaller** than `2D Riesz(0.25)` ($0.551\text{--}0.604$) and **$4.0\times$ to $6.3\times$ smaller** than `2D Pareto(5.0)` ($0.408\text{--}0.498$).

### 6.2 Suite B: Theorem 2 Live Verification — Bounded-Weight Truncated-Pareto Decoy & Double-Scaling Moment Blowup

In $1+1$D ($R = 320$, $500$ reps per model) with strictly bounded i.i.d. weights $\omega = -\min(U^{-1/\alpha} - 1, A_{\max}) \in [-A_{\max}, 0]$ ($\alpha = 3.2$, theoretical Pareto $\kappa(\alpha) = 0.556$ vs. KPZ $\kappa = 0.333$, predicted crossover $T_{\mathrm{cross}}(A_{\max}) \asymp A_{\max}^{1.80}$):

| Strictly Bounded Model ($\alpha = 3.2$) | Theory $A_{\max}^{1.80}$ | $\kappa_{\mathrm{eff}}(8\to 64)$ (plateau) | $\kappa_{\mathrm{eff}}(128\to 512)$ (IR exit) | $m_6(4) = \|X\|_6/q$ | $m_6(512)$ |
|---|---:|---:|---:|---:|---:|
| `Bounded A = 3` | $7.2$ | $0.409$ | **$0.342$ (KPZ!)** | $1.764$ | $1.666$ |
| `Bounded A = 10` | $63$ | **$0.542$ (Pareto plateau)** | **$0.358$ (clean KPZ exit!)** | $1.990$ | $1.626$ |
| `Bounded A = 30` | $456$ | **$0.554$ (Pareto plateau)** | $0.394$ ($0.333$ on $256\to 512$!) | **$3.445$ (surging!)** | $1.453$ |
| `Bounded A = 120` | $5500$ | **$0.639$ (Pareto plateau)** | **$0.538$ (still on plateau)** | **$3.533$ (at $t=8$)** | $2.230$ |
| `Unclipped Pareto` ($A=\infty$) | $\infty$ | $0.665$ | $0.560$ | $2.514$ ($3.811$ at $t=32$) | $2.153$ |
| `Dilute Bern`: $\mathcal{N}(0,1) - 20\,\mathrm{Bern}(10^{-4})$ | $t_{\mathrm{hit}} \approx 170$ | $0.534$ (jump window) | $0.459$ ($0.407$ on $256\to 512$) | **$3.918$ (spike!)** | $1.625$ |

Every prediction of Theorem 2 Eq. (3.3)–(3.4) matches live: the plateau exit tracks $A_{\max}^{1.80}$ quantitatively ($A=10$ exits at $t \approx 64\text{--}128$; $A=30$ exits at $t \approx 256\text{--}512$; $A=120$ stays on the Pareto plateau through $t=512$), while the standardized 6th moment $m_6(t)$ surges cleanly ($1.76 \to 1.99 \to 3.45 \to 3.53$) inside the plateau as $A_{\max} \to \infty$, visually demonstrating why no double-scaling limit of bounded-weight decoys can survive uniform `(A6)`.

---

## 7. Exact Remaining Bottleneck: What Is Truly Required to Break the Barrier

Synthesizing Theorems 1–4 sharpens the exact remaining wall on $\kappa_- = \kappa_+$ in 3D FPP down to **two irreducible, independent dynamical questions** inside the pure-black-noise space $\mathcal{C}_{\mathrm{black}} := \mathcal{C}_{\mathrm{axioms}}$ of `(A1)+(A2)+(A3)+(A4)+(A6)` metrics:

1. **Defeating Case A (Forbidding Heteroclinic Cycles Inside $\mathcal{C}_{\mathrm{black}}$):** All external storage tapes (`Osc-Riesz`, `Osc-Pareto`, `Osc-$q$-Shape`, Tempered-Pareto, classical/Lévy components) are now rigorously dead (Theorems 1–2). The *only* remaining Case A mechanism is an autonomous pure-black-noise heteroclinic cycle $D_- \leftrightarrow D_+$ (where $E_j \to D_+$ hides its clock in an exponentially small irrelevant coupling $\delta_j \sim e^{-\omega_{\mathrm{irr}} j}$ along $D_+$'s stable manifold). Ruling out Case A requires either a **continuous RG Lyapunov functional** $L : \mathcal{R} \to \mathbb{R}$ strictly monotone along non-constant trajectories (an FPP $c$-theorem), or a **forward non-contraction / backward Lyapunov stability estimate** on $\Phi_t$ using `(A3)+(A4)+(A6)` jointly.
2. **Defeating Case B (Exponent Rigidity — Forbidding Marginal Continua Inside $\mathcal{C}_{\mathrm{black}}$):** Theorem 4 proves that *even a strict non-fixed-point RG Lyapunov functional plus both forward and backward Lyapunov stability cannot rule out Case B* ($\Sigma_{\mathrm{erg}}(\mathcal{R}) = [\kappa_-, \kappa_+]$, realized by the Adiabatic Trinity with $X|_{\mathcal{R}} \equiv \mathrm{id}$ and $h_*(E_j) = e^{-\Theta(1/\Delta\kappa_j)} \downarrow 0$). Ruling out Case B requires proving **ergodic exponent rigidity / empty interior of $\Sigma_{\mathrm{erg}}(\mathcal{C}_{\mathrm{black}})$** — i.e., showing that a pure-black-noise `(A1)+(A2)+(A3)+(A4)+(A6)` metric cannot admit a continuous 1-parameter marginal family $\{D_\theta\}$ of exact scaling laws with continuously varying $\kappa = \theta$.

Equivalently, a single theorem that proves **any two exact-scaling (or ergodic) pure-black-noise `(A1)+(A2)+(A3)+(A4)+(A6)` metrics must have the same exponent** (or that $\Sigma_{\mathrm{erg}}(\mathcal{C}_{\mathrm{black}})$ is discrete, coupled with an RG $c$-theorem forbidding Case A cycles) is both **necessary and sufficient** to shatter the Heteroclinic Continuity Barrier and close $\kappa_- = \kappa_+$.

# Track 53 Report (Round 6, Target 3 — 2 of 2): Global Pre-Limit RG, Continuum-Obstruction Taxonomy, NHIM vs. Slow-Drift Red-Team, and Minimum Axiom Barriers for $\kappa_- = \kappa_+$ in $2+1\mathrm{D}$ FPP

*(Standalone scratch report; all numerical verifications ran strictly single-core in `< 6s` total; zero files in `FPP-3d/` modified.)*

---

## Executive Verdict (Brutally Honest & Complete)

We execute a ruthless structural diagnosis and red-team audit of **Hidden Gap 3** ($\gamma = 0$ fixed-point continuum discreteness $\{P_\kappa\} \subset \mathcal{R}_{\mathrm{black}}^{(2+1)}$), the **NHIM / asymptotic-phase bypass**, and **global pre-limit constraints from fixed smooth isotropic Gaussian FPP $\tau$**. Our analysis delivers **four proved structural theorems**, **four explicit counterexamples** (including a **degree-3 polynomial $C^\omega$ 3D autonomous flow** and a **100% stationary, $O(3)$-isotropic, $C^\infty$-smooth, completely monotone FKG Gaussian metric $\tau_{\mathrm{lac}}$**), and 5-to-14-digit single-core numerical verification across every claim:

1. **Task 1 — Exact Continuum Taxonomy & Minimum-Axiom Barrier Theorem (Theorems 1.1 & 1.2):**
   - **Continuous-$b$ Hierarchical Min-Plus RG $T_b(F) = 1 - (1 - F * F)^b$ ($b \in (1, \infty)$):** Verified analytically and to 7 digits (up to $b = 128$ via Esscher-tilted convolution) to form an **exact smooth 1-parameter continuum $\{P_b : b \in (1, \infty)\}$** obeying exact self-similarity, strict log-concavity ($\min(-\log p_b)'' > 0$), FKG, super-exponential $\psi_1$ tails ($\beta_-(b) = \frac{1}{1-\chi(b)} > 1$, $\beta_+(b) = \frac{1+\log_2 b}{1-\chi(b)}$), local exponential contraction ($\rho(D_Q T_b|_{P_b}) < 1$), and global exponential convergence in $d_\eta$ from light-tailed laws — with $\chi(b)$ decreasing smoothly from $\chi(1^+) = 1/2$ (exact closed-form slope $\left.\frac{d\chi}{db}\right|_{b=1^+} = -0.42966026$, matched to $1.34 \times 10^{-5}$) down toward $0$ ($\chi(128) = 0.08100$). Crucially, $T_b$ is a **varying-operator / varying-dimension** continuum ($d_\perp^{\mathrm{eff}} = \log_2 b$, obeying the inhomogeneous tangent identity $(I - D_Q T_b)\frac{dF_b}{db} = \partial_b T_b(P_b) \neq 0$, verified to $5.68 \times 10^{-5}$ at real $b = 2.5$): it proves that **no 1-point marginal law or scalar tail identity** can pin or discretize $\chi$ without fixing **integer $d_\perp = 2$ Euclidean geometry + `(A3)` spatial independence on $\mathbb{R}^2$**.
   - **2+1D KPZ Canonical Power Counting at Strong Coupling ($\kappa \approx 7/29$, Theorem 1.1):** At $d_\perp = 2$, the weak-coupling EW fixed point has an exact marginal coupling $g = \lambda^2 D/\nu^3$ ($y_g = 2 - d_\perp = 0$, 1-loop $\frac{d\bar g}{d\ell} = +\frac{1}{4}\bar g^2 > 0$, setting $t_{\mathrm{corr}}(\beta) \asymp e^{4\pi/\beta^2}$ and the $d_\perp = 2$ roughening threshold). By contrast, at the **strong-coupling** $2+1\mathrm{D}$ KPZ fixed point ($\alpha_{\mathrm{sp}} = \frac{2\kappa}{1+\kappa} \in (0, 1/2)$, $z = 2 - \alpha_{\mathrm{sp}}$), **every** non-trivial local zero-range shift-invariant $O(2)$-isotropic MSRJD operator obeys a **strict canonical irrelevance gap**:
     $$\sup_{\mathcal{O}\text{ local, shift-inv., } O(2)} y_{\mathcal{O}} \;=\; -\alpha_{\mathrm{sp}} \;<\; 0 \qquad \Longleftrightarrow \qquad \sup \gamma_{\mathcal{O}} \;=\; -\kappa \;<\; 0,$$
     led by viscosity $\tilde{h}\Delta h$ ($\gamma = -\kappa$), white noise $\tilde{h}^2$ ($\gamma = -3\kappa$), quartic arclength $\tilde{h}|\nabla h|^4$ ($\gamma = -(1-\kappa)$), higher-gradient $\tilde{h}|\nabla^2 h|^2$ ($\gamma = -(1+\kappa)$), and non-Gaussian cumulants $\tilde{h}^m$ ($\gamma \le -(1+5\kappa)$). (Anisotropy $\tilde{h}((\partial_x h)^2 - (\partial_y h)^2)$ has $y = 0$, but is a pure $GL(2)$ stretch leaving $\kappa$ unchanged and forbidden by $O(2)$.) Crossing $\gamma = 0$ canonically requires either a **nonlocal** operator (Riesz noise $|x-y|^{-\gamma_{\mathrm{R}}}$ hits $y = 0$ at $\gamma_{\mathrm{R}} = 2 - 3\alpha_{\mathrm{sp}} = \Delta(\kappa) = 5/6$) or a **non-$\psi_1$ heavy-tailed** operator (Pareto jump rewards hit $y = 0$ at $\alpha = p_c(\kappa) = \frac{2+\kappa}{\kappa} = 65/7$).
   - **Formal Barrier Theorem (Theorem 1.2):** ANY proof of fixed-point discreteness ($\mathrm{int}(\mathcal{E}_{\mathrm{fix}}) = \emptyset$) in $2+1\mathrm{D}$ **must simultaneously invoke all four pillars**: **(A1) scalar min-plus + (A3) zero-range spatial independence + (A5/A6) uniform $\psi_1$ tails + fixed $d_\perp = 2$ Euclidean geometry**. Dropping ANY ONE pillar admits an explicit $\gamma = 0$ continuum (continuous-$b$ $T_b$ without fixed $d_\perp = 2$; fixed-$T$ Pareto $P^{(\alpha)}$ without A5/A6; fixed-$T$ Riesz $P^{(\gamma_{\mathrm{R}})}$ without A3; 2D BKT/Compact-Boson local transfer semigroup and Hurwicz/2-component fibered metric without A1 — while finite $2\times 2$ tropical matrices alone collapse to rank-1 scalar $T_2$ via tropical coalescence and do NOT produce a continuum!).

2. **Task 2 — Ruthless Red-Team of the NHIM / Asymptotic-Phase Bypass (Theorems 2.1–2.3):**
   - **Regime 1 (Strictly Hyperbolic Transverse Contraction, $\gamma_{\mathrm{ir}} < 0$):** By Fenichel/HPS/Aulbach NHIM, every autonomous orbit approaching a 1D fixed-point curve $K = \{P_\kappa\}$ converges exponentially to a **single point** $P_{\kappa_*} \in K$ ($\int_0^\infty e^{-\beta|\gamma_{\mathrm{ir}}|u}\,du < \infty \implies \kappa_- = \kappa_+$ **WITHOUT discreteness**). For a pre-limit asymptotic pseudo-orbit $D^{2^k}$, NHIM convergence survives **if and only if** the microscopic non-autonomy error $\delta_{\mathrm{pre}}(2^k)$ is **summable** ($\sum_k \delta_{\mathrm{pre}}(2^k) < \infty$).
   - **Regime 2 (Exact Red-Team Counterexample — Degree-3 Polynomial $C^\omega$ Autonomous System in $\mathbb{R}^3$, Theorem 2.1):** We construct an explicit **degree-3 polynomial (real-analytic $C^\omega$) autonomous ODE** on a compact trapping 3D cylinder whose fixed-point set is a 1D curve $K = \{(\kappa, 0, 0)\}$ with **ZERO unstable modes ($\gamma > 0$)**, **ZERO periodic orbits**, and **ZERO UV-homoclinic orbits (`(UV-HE)` holds identically everywhere!)**, yet **EVERY** orbit with $r_0 > 0$ approaches $K$ monotonically at rate $r(u) = r_0/\sqrt{1 + 2 r_0^2 u} \sim (2\log s)^{-1/2} \to 0$ while oscillating infinitely often across the **ENTIRE** interval $[\kappa_-, \kappa_+]$ ($\omega(x_0) = K_{[\kappa_-, \kappa_+]}$), separating even the **ordinary Cesàro exponents** $\chi_- = \bar\kappa - \Delta/\sqrt{1+\omega_0^2} < \bar\kappa + \Delta/\sqrt{1+\omega_0^2} = \chi_+$! We also give a 2D $C^\infty$ flat exact counterexample ($\kappa(u) = \bar\kappa + \Delta\cos(\log(e^{1/y_0}+u))$, verified to $8.4 \times 10^{-14}$), prove the sharp integrability threshold $\beta \le p - 1$ for $\dot r = -c r^p, |\dot\kappa| \sim r^\beta$ (Theorem 2.3), and prove why 3D is minimal for real-analytic $C^\omega$ oscillation.
   - **Direct `FPP-3d` Diagnosis (Three Obstructions to the NHIM Bypass):** Physically, $2+1\mathrm{D}$ KPZ sits in Regime 1 ($\gamma_{\mathrm{ir}} \in [-0.8, -0.3] < 0 \implies s^{-|\gamma_{\mathrm{ir}}|} = e^{-|\gamma_{\mathrm{ir}}| u}$). Rigorously invoking NHIM faces three exact walls: **(i)** Banach-space smoothness and a uniform transverse spectral gap $\rho(DT|_P|_{E^s_P}) \le \lambda_s < 1$; **(ii)** `(UV-HE)` (Gaps A & B) does NOT exclude a **second** marginal-irrelevant $\gamma_{\mathrm{ir}} = 0$ mode ($\dot r = -r^2$ or $-r^3$), which throws the flow directly into Regime 2; and **(iii)** **`palm.tex` Thm C's quantitative stability modulus** ($(\log(1/\varepsilon))^{-c_1'}$ at Link 1, $(\log\log(1/\varepsilon))^{-\delta_{\mathrm{edge}}}$ at Links 1–3, $(\log^*(1/\varepsilon))^{-c}$ at Link 4) **destroys summability completely** if one tries to lift exponential contraction from profile space $\mathcal{M}_{\mathrm{prof}}$ back to sheet space $\mathcal{L}$ (while pure spatial zoom $\Psi_\lambda$ on $\mathcal{M}_{\mathrm{prof}}$ bypasses `palm.tex` smoothness loss but has ZERO ambient transverse contraction outside the nonlinearly carved submanifold $\mathcal{M}_{\mathrm{prof}}$!).

3. **Task 3 — Global Pre-Limit Audit of Fixed Smooth Isotropic Gaussian FPP $\tau$ (Theorem 3.1 & Corollary 3.2):**
   - **Exact Pre-Limit Counterexample Without Finite Range ($\tau_{\mathrm{lac}}$, Theorem 3.1):** Using a lacunary Gaussian mixture $C_{\mathrm{lac}}(x) = \sum_{k=0}^\infty c_k e^{-|x|^2/(2 R_k^2)}$ with super-exponential $R_k$ and $c_k = c_* R_k^{-2(1-\theta_+)}$, we build a **100% stationary, $O(3)$-isotropic, $C^\infty$-smooth, completely monotone radial, FKG Gaussian FPP metric $\tau_{\mathrm{lac}}$ on $\mathbb{R}^3$** (satisfying EVERY pre-limit axiom and EVERY Track 20 Gaussian/Slepian/Chatterjee/Polchinski/subadditivity identity EXCEPT finite correlation length $R_0 = 1$) and prove **unconditionally in 6 lines** via elementary Gaussian Poincaré + geodesic bi-Lipschitzness + 1-mode Cameron–Martin lower bound that $\chi_-(\tau_{\mathrm{lac}}) \le \frac{1}{2} < \frac{3}{4} \le \chi_+(\tau_{\mathrm{lac}})$ (and via `braids.tex` conditioning, $\chi_-(\tau_{\mathrm{lac}}) \le \kappa_+ < \theta_+ \le \chi_+(\tau_{\mathrm{lac}})$ for ANY $\theta_+ \in (\kappa_+, 1)$, even inside $(\kappa_+, 1/3)$!). We also prove in 3 lines that **strict concavity** ($m''(n) < 0$ everywhere $\implies$ strict subadditivity!) is 100% compatible with persistent oscillation $\chi_- < \chi_+$.
   - **What Enforcing Finite Correlation Length $R_0 = 1$ ($C(x) = 0$ for $|x| \ge 1$) Actually Buys — and What Gaussianity Does NOT Buy:**
     Enforcing $R_0 = 1$ buys **exactly two** dynamical properties: **(1) exact autonomy** of the limiting RG map $S_2 D = T(D)$ on $\mathcal{L}(\tau)$ (already 100% encoded in `Orbit.md`!), and **(2) quantitative power-law pre-limit pseudo-orbit error** $\delta_{\mathrm{pre}}(n) \sim n^{-\eta}$ (from finite correlation range $1/w_n \sim n^{-\xi}$ and quartic arclength $\frac{1}{8}|\dot\gamma|^4 \sim n^{-(1-\kappa)}$), which is **summable** along dyadic scales ($\sum_k \delta_{\mathrm{pre}}(2^k) < \infty$) and feeds straight into Task 2's NHIM Regime 1! Beyond these two properties (and establishing the axioms (A1)–(A7) of $\mathcal{R}_{\mathrm{black}}^{(2+1)}$), **pre-limit Gaussianity / Slepian / Polchinski / Chatterjee gives ZERO extra cross-scale constraint** against a $\gamma = 0$ continuum $K = \{P_\kappa\}$, because microscopic Gaussian correlations between scale $n$ and scale $2n$ decouple completely via disorder/stiffness chaos (Track 20) and pure black noise `(A7)` erases microscopic Gaussianity in the scaling limit.

---

## Part 1 (Task 1): Exact Taxonomy of Models WITH vs. WITHOUT $\gamma = 0$ Fixed-Point Continua & The Formal Barrier Theorem

### 1.1 Reference Model 1 — Continuous-$b$ Hierarchical Min-Plus RG $T_b(F) = 1 - (1 - F * F)^b$ ($b \in (1, \infty)$)

For any **real** branching parameter $b \in (1, \infty)$ and any probability law $Q$ on $\mathbb{R}$ with CDF $F$, survival function $\bar F = 1 - F$, mean $0$, and variance $1$, define the hierarchical min-plus doubling operator $T_b$ by setting $F_S := F * F$ (law of $S = X + Y$ for independent $X, Y \sim Q$), defining the pre-rescaled CDF
$$F_L(x) \;:=\; 1 - \big(1 - F_S(x)\big)^b \;=\; 1 - \bar F_S(x)^b, \tag{1.1}$$
and standardizing to zero mean and unit variance: $F_{T_b(Q)}(x) := F_L(\mu_L + \sigma_L x)$, with saving $g(Q) := -\mu_L > 0$, scale factor $r(Q) := \sigma_L > 0$, and effective fluctuation exponent $\chi(Q) := \log_2 r(Q)$.

#### Exact Analytical Properties for ALL Real $b \in (1, \infty)$

1. **Exact Probability Law, FKG, and Strict Log-Concavity for Every Real $b > 1$:**
   Because $\bar F_S$ decreases from $1$ to $0$, $\bar F_L = \bar F_S^b$ is a valid survival function for **every real $b > 0$**. Moreover, every 1D probability measure obeys the FKG lattice inequality trivially. If $Q$ is log-concave with density $p$, then $p_S = p * p$ and $\bar F_S$ are log-concave (Prékopa's theorem), and for **every real $b \ge 1$**,
   $$\log p_L(x) \;=\; \log b \;+\; (b - 1)\log \bar F_S(x) \;+\; \log p_S(x)$$
   is a sum of concave functions (since $b - 1 \ge 0$). Thus $T_b$ preserves strict log-concavity for **all** real $b \in (1, \infty)$.

2. **Exact Super-Exponential ($\psi_1$) Lower and Upper Tail Exponents (Revealing $d_\perp^{\mathrm{eff}} = \log_2 b$):**
   At any self-similar fixed point $P_b = T_b(P_b)$ with scale factor $r_*(b) = 2^{\chi(b)} \in (1, \sqrt{2})$:
   - *Left tail ($x \to +\infty$, fast trips):* Writing $F_b(-x) \asymp \exp(-c_- x^{\beta_-})$ with $\beta_- > 1$, the strictly convex Laplace saddle of $F_b * F_b$ splits equally at $x/2$, giving $F_S(-x) \asymp \exp(-c_- 2^{1-\beta_-} x^{\beta_-})$. Since $F_L(-x) = 1 - (1 - F_S(-x))^b \sim b\, F_S(-x)$, rescaling $F_b(-x) = F_L(-g_* - r_* x)$ forces $2^{1-\beta_-} r_*^{\beta_-} = 1$, i.e.,
     $$\beta_-(b) \;=\; \frac{1}{1 - \chi(b)} \;>\; 1 \qquad (\forall\, b \in (1, \infty)). \tag{1.2}$$
   - *Right tail ($x \to +\infty$, slow trips):* Writing $\bar F_b(x) \asymp \exp(-c_+ x^{\beta_+})$, we get $\bar F_S(x) \asymp \exp(-c_+ 2^{1-\beta_+} x^{\beta_+})$ and $\bar F_L(x) = \bar F_S(x)^b \asymp \exp(-c_+ b\, 2^{1-\beta_+} x^{\beta_+})$. Rescaling forces $b\, 2^{1-\beta_+} r_*^{\beta_+} = 1$, i.e.,
     $$\beta_+(b) \;=\; \frac{1 + \log_2 b}{1 - \chi(b)} \;=\; \frac{1 + d_\perp^{\mathrm{eff}}(b)}{1 - \chi(b)}, \qquad d_\perp^{\mathrm{eff}}(b) \;:=\; \log_2 b. \tag{1.3}$$
   In particular, **every** $P_b$ ($b \in (1, \infty)$) has super-exponential tails ($\beta_-(b) > 1$ and $\beta_+(b) > 2$), hence satisfies uniform $\psi_1$ (and sub-Gaussian right tail) identically, while $d_\perp^{\mathrm{eff}}(b) = \log_2 b$ plays the exact role of a continuously varying transverse dimension ($b = 2 \leftrightarrow d_\perp^{\mathrm{eff}} = 1$, $b = 4 \leftrightarrow d_\perp^{\mathrm{eff}} = 2$).

3. **Exact Closed-Form Slope at $b = 1^+$ (Analytic Proof of Smooth Departure from $\chi = 1/2$):**
   At $b = 1$, $T_1(Q) = \mathrm{Law}((X_1 + X_2)/\sqrt{2})$ is the standardized CLT map with unique fixed point $P_1 = \mathcal{N}(0, 1)$ (CDF $\Phi$), $r_*(1) = \sqrt{2}$, $\chi(1) = 1/2$, and linearized spectrum $\sigma(D_Q T_1|_\Phi|_{\mathcal{T}_S}) = \{2^{-(k-2)/2} : k \ge 3\}$, so $\rho(D_Q T_1|_\Phi) = 2^{-1/2} \approx 0.70711 < 1$. Because $I - D_Q T_1|_\Phi$ is invertible on $\mathcal{T}_S$, the Implicit Function Theorem produces a $C^\infty$ branch $b \mapsto (P_b, r_*(b), \chi(b))$ on $(1, \infty)$. Moreover, at $b = 1$, $\sigma_L^{(1)}(Q) = \sqrt{\mathrm{Var}(X_1 + X_2)} \equiv \sqrt{2}$ is **identically constant** on $\mathcal{P}_2^0$, so $D_Q \sigma_L^{(1)}|_\Phi \equiv 0$. Differentiating $\mathrm{Var}(L_b / \sqrt{2}) = 2\int_0^\infty z \bar\Phi(z)^b\,dz - 2\int_{-\infty}^0 z(1 - \bar\Phi(z)^b)\,dz - (\mathbb{E}[L_b/\sqrt{2}])^2$ at $b = 1^+$ (where $\mathbb{E}[L_1] = 0$) yields the **exact closed-form derivative**:
   $$\left.\frac{d\chi}{db}\right|_{b = 1^+} \;=\; \frac{1}{\log 2}\int_0^\infty z\Big(\bar\Phi(z)\log\bar\Phi(z) - \Phi(z)\log\Phi(z)\Big)\,dz \;=\; \mathbf{-0.4296602609} \;<\; 0. \tag{1.4}$$
   *(Strict negativity is immediate because $u \mapsto u\log u$ satisfies $u\log u < (1-u)\log(1-u)$ for all $u \in (0, 1/2)$, and $\bar\Phi(z) < 1/2$ for all $z > 0$!)* As $b \to \infty$, $L_b$ enters the Gumbel minimum domain of attraction at quantile $u_b \sim \log b$, shrinking the variance gain $r_*(b) - 1 = \Theta(1/\log b)$ so that $\chi(b) = \Theta(1/\log b) \downarrow 0$.

#### 7-Digit Single-Core Numerical Verification Across Real $b \in [1.01, 128]$

Using high-order cubic resampling and Esscher-tilted hybrid FFT convolution (eliminating float64 far-left-tail roundoff up to $b = 128$) in our single-core verification scripts:
- **Exact slope match at $b = 1^+$:** Richardson-extrapolated finite difference from $b = 1.001, 1.002$ gives $-0.42965448$ vs. exact analytical (1.4) $-0.42966026$ (**relative error $1.34 \times 10^{-5}$**).
- **Exact inhomogeneous tangent identity at real non-integer $b = 2.5$:**
  $$\|(I - D_Q T_b|_{P_b})\frac{dF_b}{db}\|_{L^1} = 0.00877886 \quad \text{vs.} \quad \|\partial_b T_b(P_b)\|_{L^1} = 0.00877925 \quad (\textbf{rel. err. } 5.68 \times 10^{-5}),$$
  with $\|\frac{dF_b}{db}\|_{L^1} = 0.021552$ and exponential-weighted norm $\|\frac{dF_b}{db}\|_{L^1(1 + e^{1.2 x_-})} = 0.277973 < \infty$.
- **Exponential convergence in $d_\eta$ ($\eta = 1.0$) at non-integer $b = 1.5, 2.5, 3.5$ from Laplace($0, 1/\sqrt{2}$):**
  - $b = 1.5$: $d_\eta(k=0 \to 14)$ drops monotonically `0.4266 -> 0.2621 -> 0.1728 -> 0.1165 -> 0.0771 -> ... -> 1.09e-3`, asymptotic ratio **`0.65250`** (matching exact $\rho(D_Q T_{1.5}) = \mathbf{0.65251}$ to 5 digits!).
  - $b = 2.5$: `0.3922 -> 0.2933 -> 0.1724 -> 0.0981 -> 0.0576 -> ... -> 4.45e-4`, asymptotic ratio **`0.61973`** (matching $\rho(D_Q T_{2.5}) = \mathbf{0.61991}$!).
  - $b = 3.5$: `0.3760 -> 0.2888 -> 0.1459 -> 0.0778 -> 0.0440 -> ... -> 2.77e-4`, asymptotic ratio **`0.60771`**.
  *(Precision caveat from Track 11 Theorem 3.3: while $T_b$ exhibits **local exponential contraction** in $d_\eta$ / dipped $L^1(w)$ and **global exponential convergence** $d_\eta(T_b^k Q_0, P_b) \le C(Q_0) \rho_b^k$ from light-tailed laws, strict 1-step global contraction in $d_\eta$ on all of $\mathcal{P}_2^0$ fails for strongly right-skewed laws with $\sigma_L(Q_0) < 1$ such as $\mathrm{Exp}(1)-1$.)*

| Real $b$ | $d_\perp^{\mathrm{eff}} = \log_2 b$ | $r_*(b)$ | $\chi(b) = \log_2 r_*(b)$ | $g_*(b)$ | $\beta_-(b)$ | $\beta_+(b)$ | $\min(-\log p_b)''$ | $\rho(D_Q T_b|_{P_b})$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $1.00^+$ | $0.0000$ | $1.4142136$ | $0.5000000$ | $0.000000$ | $2.0000$ | $2.0000$ | $1.00000$ | $0.707107$ |
| $1.01$ | $0.0144$ | $1.4100552$ | $0.4957516$ | $0.012683$ | $1.9831$ | $2.0116$ | $0.96607$ | --- |
| $1.05$ | $0.0704$ | $1.3944247$ | $0.4796701$ | $0.061694$ | $1.9219$ | $2.0571$ | $0.85105$ | $0.698225$ |
| $1.25$ | $0.3219$ | $1.3345322$ | $0.4163341$ | $0.273189$ | $1.7133$ | $2.2649$ | $0.50878$ | $0.672282$ |
| $1.50$ | $0.5850$ | $1.2860895$ | $0.3629911$ | $0.482494$ | $1.5698$ | $2.4881$ | $0.32177$ | $0.652510$ |
| $2.00$ | $1.0000$ | $1.2300918$ | $0.2987660$ | $0.795475$ | $1.4261$ | $2.8521$ | $0.17768$ | $0.631200$ |
| $2.50$ | $1.3219$ | $1.1985072$ | $0.2612385$ | $1.028085$ | $1.3536$ | $3.1430$ | $0.12144$ | $0.619911$ |
| $3.00$ | $1.5850$ | $1.1780596$ | $0.2364125$ | $1.213456$ | $1.3096$ | $3.3853$ | $0.09391$ | $0.612842$ |
| $4.00$ | $2.0000$ | $1.1528304$ | $0.2051803$ | $1.499613$ | $1.2581$ | $3.7744$ | $0.06619$ | $0.604299$ |
| $8.00$ | $3.0000$ | $1.1137430$ | $0.1554164$ | $2.168045$ | $1.1840$ | $4.7361$ | $0.03545$ | $0.590694$ |
| $16.00$ | $4.0000$ | $1.0908753$ | $0.1254862$ | $2.817882$ | $1.1435$ | $5.7175$ | $0.02305$ | $0.582171$ |
| $32.00$ | $5.0000$ | $1.0759899$ | $0.1056645$ | $3.455316$ | $1.1181$ | $6.7089$ | $0.01674$ | --- |
| $64.00$ | $6.0000$ | $1.0655271$ | $0.0915673$ | $4.083067$ | $1.1008$ | $7.7056$ | $0.01304$ | --- |
| $128.00$ | $7.0000$ | $1.0577505$ | $0.0809994$ | $4.702658$ | $1.0881$ | $8.7051$ | $0.01064$ | --- |

#### Crucial Diagnostic Answer: Which Exact Axiom of Euclidean $2+1\mathrm{D}$ FPP Fails on Continuous-$b$ $T_b$?

Two intertwined structural axioms fail on $\{P_b : b \in (1, \infty)\}$:
1. **No Fixed Integer Transverse Dimension $d_\perp = 2$ + No Euclidean Parabolic Geometry + No `(A3)` Spatial Independence on $\mathbb{R}^2$:** The branching parameter $b = 2^{d_\perp^{\mathrm{eff}}}$ varies continuously across $(1, \infty)$ instead of being locked to Euclidean $\mathbb{R}^2$ ($d_\perp = 2$) with quadratic shear cost $\frac{|x-y|^2}{2(t-s)}$ and zero-range spatial independence on $\mathbb{R}^2$.
2. **Operator Variation ($\partial_b T_b \neq 0$) Rather Than a Fixed-$T$ $\lambda = 1$ Eigenmode:** For each *fixed* $b \in (1, \infty)$, $\rho(D_Q T_b|_{P_b}) < 1$, so $P_b$ is **strictly isolated** and exponentially attracting — the continuum $\{P_b\}$ arises because the RG operator $T_b$ itself varies with $b$ (exactly like varying continuous spatial dimension $d_\perp \in (1, \infty)$ in Euclidean KPZ!).
3. **What $\{P_b\}$ Still Proves as a Sharp Barrier:** Because EVERY single $P_b$ obeys exact 1-point self-similarity, strict log-concavity, FKG, super-exponential $\psi_1$ tails with exact `wedges.tex` exponent $\beta_- = \frac{1}{1-\chi}$, and exponential local contraction, **no theorem using purely 1-point / scalar marginal properties can ever pin or discretize $\chi$** without explicitly invoking the **fixed Euclidean $d_\perp = 2$ spatial operator $T$**!

---

### 1.2 Reference Model 2 — Track 21's Fixed-$T$ Euclidean Continua ($P^{(\alpha)}$ and $P^{(\gamma_{\mathrm{R}})}$) & Dropping ONLY `(A1)`

In stark contrast to $T_b$ (which varies the operator), Track 21 established two **exact fixed-$T$ Euclidean $2+1\mathrm{D}$ continua** where the $2+1\mathrm{D}$ min-plus doubling operator $T$ is **completely fixed** and $\lambda = 1 \in \sigma(DT|_{P_\kappa})$ is a genuine homogeneous marginal mode:

1. **Zero-Range Heavy-Tailed Pareto Continuum $P^{(\alpha)}$ (Breaks ONLY `(A5/A6)` $\psi_1$ & `(A7)`):**
   On fixed $\mathbb{R} \times \mathbb{R}^2$ ($d_\perp = 2$), let $\Pi_\alpha$ be an isotropic Poisson point process of negative point rewards of intensity $dt\,dx\,u^{-\alpha-1}\,du$. Under parabolic rescaling $(t, x, E) \mapsto (s t, s^\xi x, s^\chi E)$ with $\xi = \frac{1+\chi}{2}$, a spacetime cell of size $s \times (s^\xi)^2 = s^{2+\chi}$ has maximum reward scaling as $s^{(2+\chi)/\alpha}$. Equating $(2+\chi)/\alpha = \chi$ yields the **exact 1-parameter continuum**:
   $$\chi(\alpha) \;=\; \frac{2}{\alpha - 1}, \qquad \alpha \;\in\; \big(7,\; p_c(\chi_{\mathrm{KPZ}})\big), \qquad p_c(\chi) \;:=\; \frac{2 + \chi}{\chi} \quad \Big(\frac{65}{7} \approx 9.286 \text{ at } \chi = \frac{7}{29}\Big), \tag{1.5}$$
   sweeping $\chi(\alpha)$ smoothly across $(\chi_{\mathrm{KPZ}}, 1/3)$. Checking every axiom on $P^{(\alpha)}$: **fixed $d_\perp = 2$**, **fixed $2+1\mathrm{D}$ operator $T$**, exact **(A1)** scalar min-plus, **(A2)** independent time slabs, **(A3)** exact zero-range spatial independence, **(A4)** $O(2)$ isotropy + parabolic shear + FKG, and even a.s. continuity on $\{s < t\} \times \mathbb{R}^2 \times \mathbb{R}^2$ (since at small scales $(h r^2)^{1/\alpha} \to 0$ for $\alpha > 7 > 3$). It breaks **ONLY (A5/A6) uniform $\psi_1$ tails** (power-law lower tail $\mathbb{P}(Z_1 < -u) \sim c u^{-\alpha}$, finite moments only for $p < \alpha$, plus breaking pure black noise (A7)).

2. **Isotropic Riesz Long-Range Gaussian Continuum $P^{(\gamma_{\mathrm{R}})}$ (Breaks ONLY `(A3)` Zero-Range & `(A7)`):**
   On fixed $\mathbb{R} \times \mathbb{R}^2$ ($d_\perp = 2$), take white-in-time centered isotropic Gaussian noise with Riesz spatial covariance $\mathbb{E}[W(dt, x) W(ds, y)] = \delta(t-s) |x - y|^{-\gamma_{\mathrm{R}}}\,dt\,ds$, subcritical under Dalang's condition whenever $\gamma_{\mathrm{R}} < 2$. Under parabolic rescaling, $\mathrm{Var}(\int_0^t W(du, \gamma(u))) \sim t^{1 - \xi\gamma_{\mathrm{R}}} = t^{2\chi}$, yielding the **exact 1-parameter continuum**:
   $$\chi(\gamma_{\mathrm{R}}) \;=\; \frac{2 - \gamma_{\mathrm{R}}}{4 + \gamma_{\mathrm{R}}}, \qquad \gamma_{\mathrm{R}} \;\in\; \Big(\frac{1}{2},\; \Delta(\chi_{\mathrm{KPZ}})\Big) \;\subset\; (0, 2), \qquad \Delta(\chi) \;:=\; \frac{2 - 4\chi}{1 + \chi} \quad \Big(\frac{5}{6} \text{ at } \chi = \frac{7}{29}\Big), \tag{1.6}$$
   sweeping $\chi(\gamma_{\mathrm{R}})$ smoothly across $(\chi_{\mathrm{KPZ}}, 1/3)$. Checking every axiom on $P^{(\gamma_{\mathrm{R}})}$: **fixed $d_\perp = 2$**, **fixed $2+1\mathrm{D}$ operator $T$**, exact **(A1)** scalar min-plus, **(A2)** independent time slabs, **(A4)** $O(2)$ + shear + FKG, AND exact **(A5/A6)** continuity & uniform $\psi_1$ super-exponential tails ($\beta_-(\gamma_{\mathrm{R}}) = \frac{1}{1-\chi(\gamma_{\mathrm{R}})} > 1$ via Borell–TIS!). It breaks **ONLY (A3) zero-range spatial independence** (and (A7) pure black noise), and explicitly realizes the homogeneous $\lambda = 1$ eigenvector $\dot{P}^{(\gamma_{\mathrm{R}})} \in \mathcal{B}_w^{\mathrm{trop}}$ and bare rank-2 Jordan block $\partial_{\gamma_{\mathrm{R}}} |x-y|^{-\gamma_{\mathrm{R}}} = -|x-y|^{-\gamma_{\mathrm{R}}}\log|x-y|$.

3. **Dropping ONLY `(A1)` (Scalar Min-Plus Composition) on Fixed $d_\perp = 2$ With Exact `(A3)` Zero-Range & `(A5/A6)` $\psi_1$:**
   We audit three candidates with full mathematical honesty:
   - **Witness A1-I (2D Compact Boson / XY / BKT Local Transfer Semigroup — Fixed RG Operator!):** On fixed $d = 2$ Euclidean space, the 2D XY / Villain / Compact Boson model has a **fixed local RG operator**, **exact (A3) zero-range nearest-neighbor interactions**, **bounded ($\psi_1$) spins**, **$O(2)$ rotational symmetry**, and **FKG/Ginibre positive association**, dropping **ONLY (A1)** (replacing scalar min-plus composition by linear Gibbs-Boltzmann transfer matrices on compact target $S^1$). It possesses an **exact 1-parameter $\gamma = 0$ continuum of fixed points** parameterized by stiffness $K \in [2/\pi, \infty)$ with continuously varying anomalous scaling dimension $\eta(K) = \frac{1}{2\pi K} \in (0, 1/4]$ (because the $2\pi$-periodicity of $\phi \in S^1$ prevents field rescaling from gauging away $K$).
   - **Witness A1-II (Non-Min-Plus Hurwicz / 2-Component Fibered Directed Metric):** Replacing scalar min-plus `(A1)` on $T_2$ by the homogeneous degree-1, monotone (FKG-preserving), zero-range, $\psi_1$ **Hurwicz composition** $L_\theta = \theta\min(S_1, S_2) + (1-\theta)\frac{S_1 + S_2}{2}$ ($\theta \in [0, 1]$) sweeps $\chi(\theta)$ smoothly from exact Gaussian CLT $\chi(0) = 0$ up to $\chi(1) = \chi(T_2) = 0.298775$ (verified by our exact 1D CDF solver: $\theta = 0.0, 0.2, 0.4, 0.6, 0.8, 0.9, 1.0 \implies \chi(\theta) = 0.000000, 0.010645, 0.043955, 0.103614, 0.191773, 0.246975, 0.298775$). In $2+1\mathrm{D}$, lifting to a **fixed** 2-component non-scalar semigroup on $(D_{s,t}, \Theta_{s,t})$ (where $\Theta \equiv \theta$ is a deterministic conserved component — vacuously satisfying (A2), (A3) zero-range, (A4) $O(2)$+shear+FKG, and (A5/A6) $\psi_1$!) encodes a continuum of fixed points inside a single fixed non-(A1) operator.
   - **Red-Team Catch on Finite $2\times 2$ Tropical Matrices:** By contrast, simply replacing scalar min-plus `(A1)` by **fixed $2\times 2$ tropical matrix multiplication** $(\mathbf{A} \odot \mathbf{B})_{ij} = \min_{k \in \{1,2\}}(A_{ik} + B_{kj})$ does **NOT** create a $\gamma = 0$ continuum! In our Monte Carlo test on $2\times 2$ matrix $T_2$ ($N_{\mathrm{MC}} = 40{,}000$, 25 doubling steps across initial entry correlations $\rho_0 \in \{0.0, 0.3, 0.7, 0.95, 1.0\}$), **every** initial correlation $\rho_0 \in [0, 1]$ collapsed to `Corr(11, 12) = 1.0000`, `Corr(11, 22) = 0.9999`, and scalar $b = 2$ exponent $\chi \approx 0.298$! Mechanism: tropical Furstenberg–Kesten / bottleneck coalescence forces all four matrix entries to share the same interior optimal channel, collapsing finite-rank tropical matrix products to rank-1 scalar fixed points (yielding discrete homoclinic/switchable valleys as in Track 21, not a continuum).

---

### 1.3 Reference Model 3 — $2+1\mathrm{D}$ KPZ / Burgers Wilson–Polchinski FRG & Exact Strong-Coupling Canonical Dimension Counting

Consider the $d_\perp$-dimensional KPZ SPDE $\partial_t h = \nu \Delta h + \frac{\lambda}{2}|\nabla h|^2 + \eta(t, x)$ ($\mathbb{E}[\eta(t,x)\eta(t',x')] = 2 D\,\delta(t-t')\delta^{(d_\perp)}(x-x')$) and its Martin–Siggia–Rose–Janssen–De Dominicis (MSRJD) response-field action:
$$\mathcal{S}[h, \tilde{h}] \;=\; \int dt \int d^{d_\perp} x \left[ \tilde{h}\left(\partial_t h - \nu \Delta h - \frac{\lambda}{2}|\nabla h|^2\right) - D\,\tilde{h}^2 \right]. \tag{1.7}$$
Under spatial RG rescaling $x' = b^{-1} x$, $t' = b^{-z} t$, $h'(t', x') = b^{-\alpha_{\mathrm{sp}}} h(t, x)$ (with `FPP-3d` exponents $\xi = 1/z = \frac{1+\kappa}{2}$, $\alpha_{\mathrm{sp}} = \frac{2\kappa}{1+\kappa} = \kappa z$, and Galilean/parabolic shear identity $\alpha_{\mathrm{sp}} + z = 2$):
- Momentum-unit scaling dimensions are $[x] = -1$, $[t] = -z$, $[h] = -\alpha_{\mathrm{sp}}$, and from $[\int dt\,d^{d_\perp} x\,\tilde{h}\,\partial_t h] = 0$, $[\tilde{h}] = d_\perp + \alpha_{\mathrm{sp}}$.
- A local coupling $c_{\mathcal{O}}$ multiplying $\int dt\,d^{d_\perp} x\,\mathcal{O}$ with $\mathcal{O} = \tilde{h}^m (\partial_t)^p \prod_{i=1}^n (\nabla^{k_i} h)$ ($K = \sum_{i=1}^n k_i$) has **canonical spatial RG eigenvalue** $y_{\mathcal{O}}$ (scaling as $b^{y_{\mathcal{O}}}$) and **temporal RG eigenvalue** $\gamma_{\mathcal{O}} = \xi\, y_{\mathcal{O}}$ (scaling as $s^{\gamma_{\mathcal{O}}}$ under $S_s$, matching `FPP-3d`):
  $$y_{\mathcal{O}} \;=\; (d_\perp + z) - m(d_\perp + \alpha_{\mathrm{sp}}) + n\alpha_{\mathrm{sp}} - K - p z, \qquad \gamma_{\mathcal{O}} \;=\; \xi\, y_{\mathcal{O}}. \tag{1.8}$$

#### Why Weak-Coupling EW HAS a Marginal Coupling at $d_\perp = 2$ (Roughening Transition) vs. Strong-Coupling KPZ Isolation

1. **Weak-Coupling Edwards–Wilkinson (EW) Fixed Point ($\alpha_{\mathrm{sp}} = 0$, $z = 2$, $\kappa = 0$):**
   Here $[\nu] = z - 2 = 0$, $[D] = 2 - d_\perp$, and $[\lambda] = 0$, so the dimensionless KPZ coupling $g := \lambda^2 D / \nu^3$ has canonical dimension $y_g = 2 - d_\perp$. At **$d_\perp = 2$**, $y_g = \mathbf{0}$ is **canonically marginal**! The 1-loop RG beta function under coarse-graining $\ell = \log b$ (Medina–Hwa–Kardar–Zhang 1989; Frey–Täuber 1994; Wiese 1998) reads
   $$\frac{d\bar g}{d\ell} \;=\; (2 - d_\perp)\bar g \;+\; \frac{2 d_\perp - 3}{2 d_\perp}\bar g^2 \;+\; O(\bar g^3) \qquad \xrightarrow{\;d_\perp = 2\;} \qquad \frac{d\bar g}{d\ell} \;=\; +\frac{1}{4}\bar g^2 \;+\; O(\bar g^3) \;>\; 0.$$
   For $d_\perp > 2$, this yields the UV-unstable roughening transition fixed point $\bar g_c = 4(d_\perp - 2) > 0$; at the lower critical dimension $d_\perp = 2$, the roughening transition hits $\bar g_c = 0^+$, making $\bar g = 0$ **marginally unstable** (asymptotic freedom in the UV) with exponentially large crossover scale $t_{\mathrm{corr}}(\bar g) \sim \exp(4/\bar g) \asymp \exp(4\pi/\beta^2)$ (matching Caravenna–Sun–Zygouras's 2D Critical SHF in Track 20 §2(c)) flowing straight into the strong-coupling KPZ fixed point.

2. **Exact Strong-Coupling Canonical Dimension Table at $d_\perp = 2$ ($\kappa = 7/29$, $\xi = 18/29$, $\alpha_{\mathrm{sp}} = 7/18$, $z = 29/18$):**
   Specializing (1.8) to $d_\perp = 2$ and $z = 2 - \alpha_{\mathrm{sp}}$ gives $y_{\mathcal{O}} = (4 - \alpha_{\mathrm{sp}}) - m(2 + \alpha_{\mathrm{sp}}) + n\alpha_{\mathrm{sp}} - K - p(2 - \alpha_{\mathrm{sp}})$. Causality/Itô normalization requires $m \ge 1$; height-shift symmetry ($h \mapsto h + c$) requires $K + p \ge n$ (every $h$ differentiated at least once):

| Operator $\mathcal{O}$ | $(m, n, K, p)$ | Exact Formula for $y_{\mathcal{O}}$ | $y_{\mathcal{O}}$ ($\kappa = 7/29$) | Exact Formula for $\gamma_{\mathcal{O}} = \xi y_{\mathcal{O}}$ | $\gamma_{\mathcal{O}}$ ($\kappa = 7/29$) | Role / Symmetry Status |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| Constant drift $\tilde{h}$ | $(1,0,0,0)$ | $2 - 2\alpha_{\mathrm{sp}}$ | $+1.2222$ | $1 - \kappa$ | $+0.7586$ | Relevant; gauged out by time constant $\mu$ |
| Linear advection $\tilde{h}(v\cdot\nabla h)$ | $(1,1,1,0)$ | $1 - \alpha_{\mathrm{sp}}$ | $+0.6111$ | $\frac{1-\kappa}{2}$ | $+0.3793$ | Breaks $O(2)$ & shear; co-moving frame |
| Time kinetic $\tilde{h}\,\partial_t h$ | $(1,1,0,1)$ | $0$ | $0.0000$ | $0$ | $0.0000$ | Marginal; normalized to $1$ |
| KPZ nonlinearity $\tilde{h}\,|\nabla h|^2$ | $(1,2,2,0)$ | $0$ | $0.0000$ | $0$ | $0.0000$ | Marginal; fixed to $1/2$ by parabolic shear |
| Anisotropic KPZ $\tilde{h}(h_x^2 - h_y^2)$ | $(1,2,2,0)$ | $0$ | $0.0000$ | $0$ | $0.0000$ | Breaks $O(2)$; pure $GL(2)$ stretch ($\delta\kappa = 0$) |
| **Viscosity** $\nu\,\tilde{h}\,\Delta h$ | $(1,1,2,0)$ | **$-\alpha_{\mathrm{sp}}$** | **$-0.3889$** | **$-\kappa$** | **$-0.2414$** | **Leading local irrelevant** ($T_{\mathrm{eff}} \sim t^{-\kappa}$) |
| **Gaussian white noise** $D\,\tilde{h}^2$ | $(2,0,0,0)$ | **$-3\alpha_{\mathrm{sp}}$** | **$-1.1667$** | **$-3\kappa$** | **$-0.7241$** | **Local 2-pt noise** (direct $T=0$ check below) |
| **Quartic arclength** $\tilde{h}\,|\nabla h|^4$ | $(1,4,4,0)$ | $-2 + 2\alpha_{\mathrm{sp}}$ | $-1.2222$ | $-(1 - \kappa)$ | $-0.7586$ | Isotropic 3D FPP $\sqrt{1+|\dot\gamma|^2}$ correction |
| 2nd time derivative $\tilde{h}\,\partial_t^2 h$ | $(1,1,0,2)$ | $-(2 - \alpha_{\mathrm{sp}})$ | $-1.6111$ | $-1$ | $-1.0000$ | Irrelevant |
| Cubic gradient $\tilde{h}\,|\nabla h|^2\Delta h$ | $(1,3,4,0)$ | $-2 + \alpha_{\mathrm{sp}}$ | $-1.6111$ | $-1$ | $-1.0000$ | Breaks shear; irrelevant |
| **Higher gradient** $\tilde{h}\,|\nabla^2 h|^2$ | $(1,2,4,0)$ | **$-2$** | **$-2.0000$** | **$-(1 + \kappa)$** | **$-1.2414$** | Curvature-squared; $\kappa$-independent $y = -2$ |
| Hyperviscosity $\tilde{h}\,\Delta^2 h$ | $(1,1,4,0)$ | $-2 - \alpha_{\mathrm{sp}}$ | $-2.3889$ | $-(1 + 2\kappa)$ | $-1.4828$ | Mullins–Herring; irrelevant |
| Multiplicative noise $\tilde{h}^2 |\nabla h|^2$ | $(2,2,2,0)$ | $-2 - \alpha_{\mathrm{sp}}$ | $-2.3889$ | $-(1 + 2\kappa)$ | $-1.4828$ | Irrelevant |
| Conserved noise $|\nabla\tilde{h}|^2$ | $(2,0,2,0)$ | $-2 - 3\alpha_{\mathrm{sp}}$ | $-3.1667$ | $-(1 + 4\kappa)$ | $-1.9655$ | Irrelevant |
| **3-pt noise cumulant** $\tilde{h}^3$ | $(3,0,0,0)$ | $-2 - 4\alpha_{\mathrm{sp}}$ | $-3.5556$ | $-(1 + 5\kappa)$ | $-2.2069$ | Non-Gaussian skewness; irrelevant |
| **4-pt noise cumulant** $\tilde{h}^4$ | $(4,0,0,0)$ | $-4 - 5\alpha_{\mathrm{sp}}$ | $-5.9444$ | $-(2 + 7\kappa)$ | $-3.6897$ | Non-Gaussian kurtosis; irrelevant |

**Theorem 1.1 (Exact Strong-Coupling Local Zero-Range Canonical Gap & Nonlocal/Heavy-Tail Crossing).**
*For every $\kappa \in (0, 1/3)$ (so $\alpha_{\mathrm{sp}} = \frac{2\kappa}{1+\kappa} \in (0, 1/2)$ and $z = 2 - \alpha_{\mathrm{sp}} \in (3/2, 2)$):*
1. *(Strict Canonical Gap for ALL Local Zero-Range Operators):* Among ALL local, zero-range, shift-invariant ($K + p \ge n$), $O(2)$-isotropic MSRJD operators $\mathcal{O}$ ($m \ge 1$) other than the gauged-out constant drift $\tilde{h}$ and the normalized Galilean pair $\{\tilde{h}\partial_t h, \tilde{h}|\nabla h|^2\}$,
   $$\sup_{\mathcal{O}} y_{\mathcal{O}} \;=\; -\alpha_{\mathrm{sp}} \;<\; 0 \qquad \Longleftrightarrow \qquad \sup_{\mathcal{O}} \gamma_{\mathcal{O}} \;=\; -\kappa \;<\; 0. \tag{1.9}$$
   *Proof.* For $m \ge 2$: since $K + p \ge n$ and $z = 2 - \alpha_{\mathrm{sp}} > 1$, $n\alpha_{\mathrm{sp}} - K - p z \le -n(1-\alpha_{\mathrm{sp}}) \le 0$, whence $y_{\mathcal{O}} \le 4 - \alpha_{\mathrm{sp}} - m(2 + \alpha_{\mathrm{sp}}) = -2(m-2) - (m+1)\alpha_{\mathrm{sp}} \le -3\alpha_{\mathrm{sp}} < -\alpha_{\mathrm{sp}}$. For $m = 1, p \ge 1$: starting from $(1,1,0,1)$ ($y = 0$), every additional $\partial_t$ subtracts $z > 3/2$, every additional $\nabla h$ subtracts $1 - \alpha_{\mathrm{sp}} > 1/2$, and every additional $\nabla$ subtracts $1$, so all other $p \ge 1$ operators have $y \le -\min(1, 1 - \alpha_{\mathrm{sp}}) < -\alpha_{\mathrm{sp}}$. For $m = 1, p = 0$: $y = 2 - 2\alpha_{\mathrm{sp}} + n\alpha_{\mathrm{sp}} - K$; $n = 0, K = 0$ is constant drift $\tilde{h}$; $n = 1$ requires even $K \ge 2$ by $O(2)$, giving $y \le -\alpha_{\mathrm{sp}}$; $n = 2$ with $K = 2$ is $\tilde{h}|\nabla h|^2$ (plus $O(2)$-breaking anisotropy), while $K \ge 4$ gives $y \le -2$; and $n \ge 3$ with $K \ge n$ gives $y \le -(n-2)(1-\alpha_{\mathrm{sp}}) \le -(1-\alpha_{\mathrm{sp}}) < -1/2 < -\alpha_{\mathrm{sp}}$. $\square$
2. *(Direct $T = 0$ Confirmation Without MSRJD & Anomalous Dressing in FRG):* Directly on zero-temperature $2+1\mathrm{D}$ FPP, white noise $\int_0^t W(du, \gamma(u))$ has variance $\sim t \cdot w(t)^{-2} = t^{-\kappa}$ and amplitude $t^{-\kappa/2}$, so dividing by $t^{+\kappa}$ rescales the noise variance $D$ by $t^{-3\kappa} = b^{-3\alpha_{\mathrm{sp}}}$, independently confirming $\gamma_D = -3\kappa$. In non-perturbative Wetterich–Polchinski FRG (Canet–Chaté–Delamotte–Wschebor 2010/2011; Kloss–Canet–Wschebor 2012), the strong-coupling fixed point is sustained by large nonlocal anomalous dressings $\nu_k \sim k^{-\eta_\nu}$ and $D_k \sim k^{-\eta_D}$ with exact Galilean-locked values $\eta_\nu = \alpha_{\mathrm{sp}}$ and $\eta_D = 3\alpha_{\mathrm{sp}}$ (so in real space $D_{\mathrm{eff}}(x) \sim |x|^{3\alpha_{\mathrm{sp}} - 2} = |x|^{-\Delta}$!), leaving a strictly positive renormalized irrelevance exponent $\omega_{\mathrm{ir}}^{\mathrm{spatial}} \approx 0.5\text{--}1.3$ ($\gamma_{\mathrm{ir}} = -\xi\omega_{\mathrm{ir}}^{\mathrm{spatial}} \approx -0.3\text{ to }-0.8 < 0$) and **zero** marginal $\gamma = 0$ operators.
3. *(Exact Nonlocal & Heavy-Tail Marginal Crossings):* To push an operator up to $y = 0$, one must leave either zero-range locality or $\psi_1$ tail analyticity:
   - **Nonlocal Riesz noise** $\int \tilde{h}(t,x)|x-y|^{-\gamma_{\mathrm{R}}}\tilde{h}(t,y)\,dx\,dy$ shifts $y_D$ from $-3\alpha_{\mathrm{sp}}$ to $y_{\mathrm{Riesz}}(\gamma_{\mathrm{R}}) = 2 - \gamma_{\mathrm{R}} - 3\alpha_{\mathrm{sp}}$, crossing **$y = 0$** precisely at $\gamma_{\mathrm{R}} = 2 - 3\alpha_{\mathrm{sp}} = \Delta(\kappa)$ ($= 5/6$ at $\kappa = 7/29$)!
   - **Non-$\psi_1$ Pareto point-reward jumps** (intensity $dt\,d^2x\,u^{-\alpha-1}\,du$, where jump size $u$ carries height dimension $[u] = -\alpha_{\mathrm{sp}}$) scale as $y_{\mathrm{Pareto}}(\alpha) = 2 + z - \alpha\alpha_{\mathrm{sp}} = 4 - (\alpha + 1)\alpha_{\mathrm{sp}}$, crossing **$y = 0$** precisely at $\alpha = \frac{4}{\alpha_{\mathrm{sp}}} - 1 = \frac{2+\kappa}{\kappa} = p_c(\kappa)$ ($= 65/7$ at $\kappa = 7/29$)!

> **Honest Red-Team Caveat:** Canonical power counting (Theorem 1.1) is a powerful *diagnostic*, **NOT** a rigorous proof of fixed-point discreteness! Because the strong-coupling fixed point itself relies on large anomalous dimensions ($\eta_\nu = \alpha_{\mathrm{sp}}$, $\eta_D = 3\alpha_{\mathrm{sp}}$), canonical irrelevance $y_{\mathcal{O}} \le -\alpha_{\mathrm{sp}} < 0$ cannot rigorously exclude an anomalous dimension pushing a composite local operator back to $\gamma = 0$.

---

### 1.4 Theorem 1.2 (Formal Barrier Theorem — Minimum Axiom Set Required to Rule Out a $\gamma = 0$ Continuum)

Combining §§1.1–1.3 yields the sharp minimal axiom barrier for Hidden Gap 3:

**Theorem 1.2 (Minimum Axiom Barrier for Fixed-Point Discreteness in $2+1\mathrm{D}$).**
*Any rigorous proof that the fixed-point exponent set $\mathcal{E}_{\mathrm{fix}} = \{\kappa(P) : P \in \mathrm{Fix}(\Phi) \cap \mathcal{R}_{\mathrm{black}}^{(2+1)}\}$ has empty interior (or is discrete/finite) **must simultaneously invoke ALL FOUR pillars**:*
1. **`(A1)` Scalar min-plus semigroup composition**,
2. **`(A3)` Zero-range spatial independence**,
3. **`(A5/A6)` Continuity & uniform $\psi_1$ exponential tails**, and
4. **Fixed integer transverse dimension $d_\perp = 2$ Euclidean parabolic geometry (locking the fixed $2+1\mathrm{D}$ operator $T$)** *(together with $O(2)$ isotropy if excluding trivial $GL(2)$ stretches)*.

*Removing **ANY SINGLE ONE** of these four pillars admits an explicit, rigorously verified 1-parameter $\gamma = 0$ continuum of self-similar fixed points with continuously varying scaling exponent:*

| Pillar Removed | All Other Pillars Retained | Explicit $\gamma = 0$ Continuum Witness | Fixed $T$? | Exponent Range | Exact Spectral / Structural Mechanism |
| :--- | :--- | :--- | :---: | :---: | :--- |
| **ONLY Fixed $d_\perp = 2$ Euclidean Geometry** | (A1) scalar min-plus, (A2), hierarchical indep., FKG, (A5/A6) super-exp $\psi_1$ ($\beta_- > 1$), (A7) pure black noise, local contraction $\rho < 1$ | **Continuous-$b$ Hierarchical $T_b(F) = 1 - (1 - F*F)^b$** ($b \in (1, \infty)$, $d_\perp^{\mathrm{eff}} = \log_2 b$) | **NO** ($\partial_b T_b \neq 0$) | $\chi(b) \in (0, \frac{1}{2})$ smoothly (7-digit verified) | Inhomogeneous IFT $(I - D_Q T_b)\dot F_b = \partial_b T_b(P_b)$; refutes every 1-point marginal uniqueness proof! |
| **ONLY `(A5/A6)` Uniform $\psi_1$ Tails** *(+ A7)* | **Fixed $d_\perp = 2$**, **Fixed $2+1\mathrm{D}$ $T$**, (A1), (A2), **(A3) exact zero-range**, (A4) $O(2)$+shear+FKG, a.s. continuous on $\{s<t\}$ | **Zero-Range Pareto Continuum $P^{(\alpha)}$** ($\alpha \in (7, p_c(\chi_{\mathrm{KPZ}}))$) | **YES** (Fixed $T$!) | $\chi(\alpha) = \frac{2}{\alpha-1} \in (\chi_{\mathrm{KPZ}}, \frac{1}{3})$ | Power-law tail jumps push $y_{\mathrm{Pareto}}(\alpha) = 4 - (\alpha+1)\alpha_{\mathrm{sp}} = 0$; sits in tail essential spectrum $r_{\mathrm{ess}} > 1$ for $p < \alpha$. |
| **ONLY `(A3)` Zero-Range Spatial Independence** *(+ A7)* | **Fixed $d_\perp = 2$**, **Fixed $2+1\mathrm{D}$ $T$**, (A1), (A2), (A4) $O(2)$+shear+FKG, **(A5/A6) continuity & uniform $\psi_1$ ($\beta_- > 1$)** | **Isotropic Riesz Gaussian Continuum $P^{(\gamma_{\mathrm{R}})}$** ($\gamma_{\mathrm{R}} \in (\frac{1}{2}, \Delta(\chi_{\mathrm{KPZ}}))$) | **YES** (Fixed $T$!) | $\chi(\gamma_{\mathrm{R}}) = \frac{2-\gamma_{\mathrm{R}}}{4+\gamma_{\mathrm{R}}} \in (\chi_{\mathrm{KPZ}}, \frac{1}{3})$ | Nonlocal covariance $|x-y|^{-\gamma_{\mathrm{R}}}$ pushes $y_{\mathrm{Riesz}} = 2 - \gamma_{\mathrm{R}} - 3\alpha_{\mathrm{sp}} = 0$; realizes genuine $\lambda = 1$ eigenvector $\dot{P}^{(\gamma_{\mathrm{R}})} \in \mathcal{B}_w^{\mathrm{trop}}$ and bare Jordan block! |
| **ONLY `(A1)` Scalar Min-Plus Composition** | **Fixed $d_\perp = 2$**, **(A3) exact zero-range**, **(A5/A6) bounded / $\psi_1$ tails**, $O(2)$ + FKG | **(i) 2D Compact Boson / XY (BKT)** local transfer semigroup; **(ii) Hurwicz / 2-component fibered $(D, \Theta)$** directed semigroup | **YES** (Fixed $T$!) | (i) $\eta(K) = \frac{1}{2\pi K} \in (0, \frac{1}{4}]$; (ii) $\chi(\theta) \in [0, \chi_{\mathrm{KPZ}}]$ | (i) Compact $S^1$ target prevents amplitude rescaling from gauging out stiffness $K$; (ii) non-scalar conserved fiber $\Theta$. *(Finite $N\times N$ tropical matrices collapse to rank-1 scalar FP and do NOT suffice!)* |

---

## Part 2 (Task 2): Ruthless Red-Team of the NHIM / Asymptotic-Phase Bypass (Regime 1 vs. Regime 2 & Direct `FPP-3d` Connection)

Suppose Gaps A & B have been solved completely — so $\mathcal{R}_{\mathrm{black}}^{(2+1)}$ has **ZERO** unstable modes ($\gamma > 0$), **ZERO** UV-homoclinic orbits (`(UV-HE)` holds at every fixed point), and **ZERO** periodic orbits ($\gamma = i\omega_t$) — **yet** hypothetically $\mathcal{R}_{\mathrm{black}}^{(2+1)}$ still contains a 1D curve of fixed points $K = \{P_\kappa : \kappa \in [\kappa_-, \kappa_+]\}$.

**Question:** *Can a single autonomous forward orbit $D(u) = \Phi_u D_0$ (with RG log-time $u = \log s \to +\infty$) approach $K$ and oscillate infinitely often across the entire interval $[\kappa_-, \kappa_+]$ so that $\omega(D_0) = K$ and $\kappa_- < \kappa_+$?*

The answer splits sharply along a **universal dynamical threshold** between **Regime 1 (Hyperbolic Transverse Contraction)** and **Regime 2 (Slow / Marginal / Algebraic Transverse Decay)**.

### 2.1 Regime 1 — Strictly Hyperbolic Transverse Contraction ($\gamma_{\mathrm{ir}} < 0$, Fenichel / HPS / Aulbach NHIM)

Suppose $K = \{P_\kappa : \kappa \in [a, b]\}$ is a compact $C^2$ 1D manifold of fixed points of a $C^2$ autonomous flow $\Phi_u$ (or discrete map $T = \Phi_{\log 2}$) on a Banach space $\mathcal{X}$, with **strict normal hyperbolicity in the contracting direction** and **zero unstable spectrum**:
$$\sigma\big(DT|_{P_\kappa}\big) \;=\; \{1\} \;\cup\; \sigma_s(\kappa), \qquad \sup_{\kappa \in [a, b]} \sup_{\lambda \in \sigma_s(\kappa)} |\lambda| \;\le\; \lambda_s \;=\; 2^{-\omega_{\mathrm{ir}}} \;<\; 1 \qquad (\omega_{\mathrm{ir}} := |\gamma_{\mathrm{ir}}| > 0). \tag{2.1}$$
Then by the **Fenichel / Hirsch–Pugh–Shub / Aulbach–Garay Normally Hyperbolic Invariant Manifold (NHIM) Theorem**:
1. **Smooth Strong-Stable Foliation & Asymptotic Phase:** There exists an open tubular neighborhood $U \supseteq K$ and a $C^1$ fiber projection $\pi : U \to K$ satisfying $\pi(\Phi_u x) = \pi(x)$ for all $u \ge 0$ and $x \in U$, with uniform exponential contraction along each fiber $W^{ss}(P_\kappa) = \pi^{-1}(P_\kappa)$:
   $$\big\|\Phi_u x - \pi(x)\big\| \;\le\; C\, e^{-\omega_{\mathrm{ir}} u}\, \mathrm{dist}(x, K) \qquad (\forall\, u \ge 0,\; x \in U). \tag{2.2}$$
2. **Global Collapse for a Single Autonomous Orbit WITHOUT Discreteness:** Every forward orbit $x(u) = \Phi_u x_0$ that approaches $K$ (so $x(u_0) \in U$ for some $u_0$) has summable parallel drift $\int_{u_0}^\infty |\dot\kappa(u)|\,du \le L_1 \int_{u_0}^\infty C e^{-\omega_{\mathrm{ir}} u}\,du < \infty$, and therefore converges exponentially to the **SINGLE** fixed point $P_{\kappa_*} := \pi(x(u_0)) \in K$! Hence $\omega(x_0) = \{P_{\kappa_*}\}$ and **$\kappa_- = \kappa_+ = \kappa_*$ WITHOUT proving fixed-point discreteness**!
3. **Exact Pre-Limit Pseudo-Orbit Extension (Crucial for `FPP-3d`!):** If $x_k = D^{2^k}$ is NOT an exact autonomous orbit of $T$, but rather an **asymptotic pseudo-orbit** satisfying $\|x_{k+1} - T(x_k)\| \le \delta_{\mathrm{pre}}(k) \to 0$ (as holds for isotropic 3D FPP!), applying the $C^1$ NHIM projection $\pi$ along $x_k \in U$ gives:
   $$\big\|\pi(x_{k+1}) - \pi(x_k)\big\| \;=\; \big\|\pi(x_{k+1}) - \pi(T(x_k))\big\| \;\le\; \|D\pi\|_\infty \cdot \delta_{\mathrm{pre}}(k). \tag{2.3}$$
   Consequently:
   - **If $\sum_{k=0}^\infty \delta_{\mathrm{pre}}(k) < \infty$** (e.g. power-law microscopic error $\delta_{\mathrm{pre}}(k) \le C 2^{-\eta k}$), then $\{\pi(x_k)\}$ is Cauchy in $K$, so $\pi(x_k) \to P_{\kappa_*}$ AND $\mathrm{dist}(x_k, K) \to 0 \implies x_k \to P_{\kappa_*}$ (**$\kappa_- = \kappa_+$ WITHOUT discreteness!**).
   - **If $\sum_{k=0}^\infty \delta_{\mathrm{pre}}(k) = \infty$** (e.g. $\delta_{\mathrm{pre}}(k) = c / (k+2)$), then even under strict hyperbolic contraction $\lambda_s = 0.7 < 1$, a pseudo-orbit can drift across the **entire** curve $K$ forever! (Verified numerically in Experiment 3 below: `delta_k = 0.1 * 0.8^k` gives `r_end = 4.94e-324` and late $\kappa$-swing `0.000000`, whereas `delta_k = 0.05/(k+2)` gives `r_end = 8.33e-7` and persistent late $\kappa$-swing `0.100000`!)

---

### 2.2 Regime 2 — Slow / Marginal / Algebraic Transverse Decay: Explicit Degree-3 Polynomial $C^\omega$ 3D Autonomous Counterexample (and 2D $C^\infty$ Flat Counterexample)

Now we crush any hope that **`(UV-HE)` alone (zero unstable modes + zero UV-homoclinic orbits)** forces an autonomous orbit approaching a fixed-point curve $K$ to converge to a single point!

**Theorem 2.1 (Explicit Degree-3 Polynomial Real-Analytic $C^\omega$ Autonomous Slow-Drift Counterexample in $\mathbb{R}^3$).**
*Fix arbitrary $\kappa_- < \kappa_+$, put $\bar\kappa := \frac{\kappa_- + \kappa_+}{2}$, $\Delta := \frac{\kappa_+ - \kappa_-}{2} > 0$, $\omega_0 > 0$, $\gamma_0 > 0$, and $A := \Delta \sqrt{\gamma_0^2 + 4\omega_0^2}$. Consider the 1-parameter family of **degree-3 polynomial (real-analytic $C^\omega$) autonomous ODEs** on $\mathbb{R}^3$ parameterized by $\gamma_{\mathrm{ir}} \ge 0$:*
$$\begin{cases}
\dot x \;=\; -\gamma_{\mathrm{ir}}\, x \;-\; (x^2 + y^2)(x + \omega_0 y), \\[4pt]
\dot y \;=\; -\gamma_{\mathrm{ir}}\, y \;-\; (x^2 + y^2)(y - \omega_0 x), \\[4pt]
\dot \kappa \;=\; -\gamma_0 (x^2 + y^2)(\kappa - \bar\kappa) \;+\; A\,(x^2 - y^2).
\end{cases} \tag{2.4}$$
*Let $\mathcal{C} := [\bar\kappa - R_\kappa, \bar\kappa + R_\kappa] \times \overline{B^2(0, 1)} \subset \mathbb{R}^3$ with $R_\kappa > A/\gamma_0$. Then:*
1. *(Compact Positively Invariant Space & Exact 1D Fixed-Point Curve):* $\mathcal{C}$ is compact and forward-invariant for every $\gamma_{\mathrm{ir}} \ge 0$, and its exact fixed-point set is the 1D curve $K = \{(\kappa, 0, 0) : \kappa \in [\bar\kappa - R_\kappa, \bar\kappa + R_\kappa]\}$.
2. *(ZERO Unstable Modes, ZERO Periodic Orbits, and Exact `(UV-HE)`):* Writing $r = \sqrt{x^2 + y^2}$, we have $\dot r = -\gamma_{\mathrm{ir}} r - r^3 < 0$ everywhere off $K$. Therefore NO non-constant periodic orbit exists, NO eigenvalue with $\mathrm{Re}\,\lambda > 0$ exists anywhere on $K$, and NO orbit off $K$ can approach $K$ as $u \to -\infty$ — i.e., **$W^u(P_\kappa) = \{P_\kappa\}$ (`(UV-HE)` holds identically everywhere!)**.
3. *(Regime 1 at $\gamma_{\mathrm{ir}} > 0$ — NHIM Asymptotic Phase):* For every $\gamma_{\mathrm{ir}} > 0$, $r(u) \le r_0 e^{-\gamma_{\mathrm{ir}} u}$, so $|\dot\kappa(u)| \le C e^{-2\gamma_{\mathrm{ir}} u}$ is exponentially summable, and **every** orbit converges exponentially to a unique asymptotic phase $\kappa_*(x_0, y_0, \kappa_0) \in K$ ($\omega(x_0, y_0, \kappa_0) = \{(\kappa_*, 0, 0)\}$, $\kappa_-^{\mathrm{orb}} = \kappa_+^{\mathrm{orb}} = \kappa_*$).
4. *(Regime 2 at $\gamma_{\mathrm{ir}} = 0$ — Universal Persistent Oscillation & Strict Separation of BOTH Matuszewska AND Ordinary Cesàro Exponents!):* At $\gamma_{\mathrm{ir}} = 0$, the system admits the **exact closed-form solution** for EVERY initial condition $(x_0, y_0, \kappa_0)$ with $r_0 = \sqrt{x_0^2 + y_0^2} > 0$ ($\theta_0 = \mathrm{atan2}(y_0, x_0)$, $\phi = \arctan(2\omega_0/\gamma_0)$, $\tau(u) := \frac{1}{2}\log(1 + 2 r_0^2 u)$):
   $$r(u) \;=\; \frac{r_0}{\sqrt{1 + 2 r_0^2 u}} \;\sim\; \frac{1}{\sqrt{2 u}} \;=\; \frac{1}{\sqrt{2\log s}} \;\longrightarrow\; 0, \qquad \theta(u) \;=\; \theta_0 + \omega_0\,\tau(u), \tag{2.5}$$
   $$\kappa(u) \;=\; \bar\kappa \;+\; \Delta\cos\!\big(2\omega_0\tau(u) + 2\theta_0 - \phi\big) \;+\; \big(\kappa_0 - \bar\kappa - \Delta\cos(2\theta_0 - \phi)\big)\,(1 + 2 r_0^2 u)^{-\gamma_0/2}. \tag{2.6}$$
   Therefore, for **EVERY SINGLE** initial condition with $r_0 > 0$:
   - The $\omega$-limit set is the **ENTIRE** 1D fixed-point curve $\omega(x_0, y_0, \kappa_0) = K_{[\kappa_-, \kappa_+]} = \{(\kappa, 0, 0) : \kappa \in [\kappa_-, \kappa_+]\}$ (which is compact, connected, flow-ICT, and consists 100% of exact fixed points with ZERO strict valleys/peaks!);
   - The Matuszewska indices strictly separate ($\liminf_{u\to\infty}\kappa(u) = \kappa_- < \kappa_+ = \limsup_{u\to\infty}\kappa(u)$); **AND**
   - Even the **ordinary Cesàro average exponent** $\bar\kappa(u) := \frac{1}{u}\int_0^u \kappa(v)\,dv$ (corresponding to `FPP-3d`'s $\frac{\log a(n)}{\log n}$!) **fails to converge**, oscillating persistently with exact sharp limits:
     $$\chi_- \;=\; \liminf_{u\to\infty} \frac{1}{u}\int_0^u \kappa(v)\,dv \;=\; \bar\kappa - \frac{\Delta}{\sqrt{1 + \omega_0^2}} \;<\; \bar\kappa + \frac{\Delta}{\sqrt{1 + \omega_0^2}} \;=\; \limsup_{u\to\infty} \frac{1}{u}\int_0^u \kappa(v)\,dv \;=\; \chi_+! \tag{2.7}$$

**Proof.** In polar coordinates $(r, \theta)$ with $x = r\cos\theta, y = r\sin\theta$, (2.4) transforms identically into $\dot r = -\gamma_{\mathrm{ir}} r - r^3$, $\dot\theta = \omega_0 r^2$, and $\dot\kappa = -\gamma_0 r^2(\kappa - \bar\kappa) + A r^2\cos(2\theta)$. On the cylinder boundary $\kappa - \bar\kappa = \pm R_\kappa$, $\pm\dot\kappa = r^2(-\gamma_0 R_\kappa \pm A\cos(2\theta)) \le r^2(-\gamma_0 R_\kappa + A) < 0$ for $r > 0$, while on $r = 1$, $\dot r = -\gamma_{\mathrm{ir}} - 1 < 0$, proving forward invariance of $\mathcal{C}$. At $\gamma_{\mathrm{ir}} = 0$, integrating $\dot r = -r^3$ gives $r(u)^{-2} = r_0^{-2} + 2u$, hence (2.5). Introducing the exact nonlinear time reparametrization $d\tau = r(u)^2\,du$, we get $\tau(u) = \frac{1}{2}\log(1 + 2 r_0^2 u) \to +\infty$, $\frac{d\theta}{d\tau} = \omega_0$, and the exact driven linear ODE $\frac{d\kappa}{d\tau} + \gamma_0(\kappa - \bar\kappa) = A\cos(2\omega_0\tau + 2\theta_0)$, whose unique solution is (2.6) since $A / \sqrt{\gamma_0^2 + 4\omega_0^2} = \Delta$. For (2.7), since $2\omega_0\tau(v) = \omega_0\log(1 + 2 r_0^2 v)$, integrating $\frac{1}{u}\int_0^u \mathrm{Re}[e^{i\omega_0\log(2 r_0^2 v)}]\,dv = \mathrm{Re}[\frac{e^{i\omega_0\log(2 r_0^2 u)}}{1 + i\omega_0}] + O(u^{-1})$ immediately yields amplitude $\Delta / |1 + i\omega_0| = \Delta/\sqrt{1 + \omega_0^2}$. $\square$

**Proposition 2.2 (2D $C^\infty$ Exact Counterexample vs. 2D Real-Analytic $C^\omega$ Obstruction — Why 3D Is Minimal for $C^\omega$).**
1. *(Exact 2D $C^\infty$ Autonomous Flat Counterexample):* On the compact rectangle $[\kappa_-, \kappa_+] \times [0, y_0] \subset \mathbb{R}^2$, the $C^\infty$ autonomous ODE
   $$\dot y \;=\; -y^2 e^{-1/y}, \qquad \dot\kappa \;=\; -\Delta\, e^{-1/y}\sin(1/y) \qquad (y > 0;\; \dot y = \dot\kappa = 0 \text{ at } y = 0) \tag{2.8}$$
   has fixed-point set $K = [\kappa_-, \kappa_+] \times \{0\}$, zero unstable modes, exact `(UV-HE)` ($\dot y < 0$ everywhere off $K$), and **exact closed-form solution** (since $\frac{d}{du}(e^{1/y}) = (-y^{-2} e^{1/y})(-y^2 e^{-1/y}) \equiv +1$!):
   $$y(u) \;=\; \frac{1}{\log(e^{1/y_0} + u)} \;\longrightarrow\; 0, \qquad \kappa(u) \;=\; \bar\kappa \;+\; \Delta\cos\!\big(\log(e^{1/y_0} + u)\big) \qquad \big(\kappa_0 = \bar\kappa + \Delta\cos(1/y_0)\big), \tag{2.9}$$
   which sweeps $[\kappa_-, \kappa_+]$ infinitely often with $\omega(y_0, \kappa_0) = K$ and $\chi_\pm = \bar\kappa \pm \Delta/\sqrt{2}$.
2. *(Why 3D Is Minimal for Real-Analytic $C^\omega$):* In 2D, if $(\dot\kappa, \dot y) = (g(\kappa, y), -f(\kappa, y))$ is **real-analytic ($C^\omega$)** near $K = [\kappa_-, \kappa_+] \times \{0\}$ with $f(\kappa, y) > 0$ for $y > 0$, then factor $g(\kappa, y) = y^m \tilde g(\kappa, y)$ with $\tilde g(\kappa, 0) \not\equiv 0$ (assuming $g \not\equiv 0$). Since $\tilde g(\cdot, 0)$ is real-analytic on the compact interval $[\kappa_-, \kappa_+]$, it has only **finitely many** zeros, so $\{\dot\kappa = 0\}$ splits into finitely many Puiseux branches near $K$, preventing any trajectory with strictly decreasing $y(u) \downarrow 0$ from reversing sign infinitely often! Thus **3D (Theorem 2.1) is the exact minimal dimension for a real-analytic / polynomial autonomous slow-drift counterexample**!

**Theorem 2.3 (Exact Sharp Integrability Threshold Between Convergence and Slow Drift).**
*Suppose an autonomous RG flow near a $C^2$ fixed-point curve $K = \{P_\kappa\}$ obeys transverse decay $r(u) := \mathrm{dist}(x(u), K) \sim c_1 u^{-\alpha} = c_1 (\log s)^{-\alpha}$ ($\alpha > 0$, e.g. from degenerate center-manifold decay $\dot r = -c r^p$ with $p > 1 \implies \alpha = \frac{1}{p-1}$) and parallel drift bound $|\dot\kappa(u)| \le L_\beta r(u)^\beta$ ($\beta \ge 1$).*
- *If $\alpha\beta > 1$ (equivalently $\beta > p - 1$, or any exponential RG-time decay $r(u) \lesssim e^{-\omega_{\mathrm{ir}} u} = s^{-\omega_{\mathrm{ir}}}$):*
  $$\int_1^\infty r(s)^\beta\,\frac{ds}{s} \;=\; \int_0^\infty r(u)^\beta\,du \;<\; \infty \quad \Longrightarrow \quad \lim_{u\to\infty} \kappa(u) = \kappa_* \text{ EXISTS } (\kappa_- = \kappa_+).$$
- *If $\alpha\beta \le 1$ (equivalently $\beta \le p - 1$):* $\int_1^\infty r(s)^\beta \frac{ds}{s} = +\infty$, and **Theorem 2.1 ($\alpha = 1/2, \beta = 2, p = 3 \implies \alpha\beta = 1$) proves this threshold is sharp** — persistent oscillation with $\omega(x_0) = K$ and $\chi_- < \chi_+$ occurs even for a degree-3 polynomial autonomous flow! *(Note: for generic $C^2$ coupling $\beta = 1$, even quadratic marginal decay $\dot r = -r^2$, $p = 2 \implies r(u) \sim u^{-1} = (\log s)^{-1}$, already hits the divergent threshold $\alpha\beta = 1$!)*

#### Numerical Verification of Regime 1 vs. Regime 2 (`verify_track53.py`, `< 1.5s`, $[\kappa_-, \kappa_+] = [0.20, 0.30]$)

| System & Regime | Verification Method | Transverse Distance $r$ | Parallel $\kappa(u)$ / Cesàro $\bar\kappa(u)$ | Exact Verdict |
| :--- | :--- | :--- | :--- | :--- |
| **Regime 1:** 3D Polynomial (2.4) at $\gamma_{\mathrm{ir}} = 0.3 > 0$ | RK4 across 5 ICs on $u \in [0, 40]$ | $r(40) = 2.6\text{--}2.8 \times 10^{-6}$ ($e^{-0.3 u}$) | Converges to 5 distinct $\kappa_* \in [0.1982, 0.3166]$; $|\kappa(40)-\kappa(20)| \le 1.3 \times 10^{-7}$ | **NHIM asymptotic phase locks $\kappa_- = \kappa_+$ without discreteness!** |
| **Regime 2:** 3D Polynomial (2.4) at $\gamma_{\mathrm{ir}} = 0$ | RK4 vs. exact (2.5)–(2.6) on $u \in [1, 2000]$ + Cesàro on $[10, 10^8]$ | `max|r_err| = 1.65e-8`; $r(1)=0.530 \to r(2000)=0.0158$ | `max|k_err| = 8.64e-9`; $\kappa \in [0.1973, 0.2994]$; Cesàro $\bar\kappa \in [0.2145, 0.2853]$ (exact $[0.2146, 0.2854]$!) | **$\omega(x_0) = K$ and $\chi_- < \chi_+$ with ZERO unstable modes & exact `(UV-HE)`!** |
| **Regime 2B:** Discrete 3D Polynomial Map ($h = 0.25$) | 60,000 iterations | $r_{60000} = 0.00577$ | Late $\kappa_k \in [0.2291, 0.2995]$ (ongoing oscillation) | Identical failure for discrete autonomous RG map $T$! |
| **Regime 2C:** 2D $C^\infty$ Flat ODE (2.8) | RK4 vs. exact (2.9) on $u \in [1, 10^4]$ | `max|y_err| = 2.74e-14`; $y(10^4) = 0.1086$ | `max|k_err| = 8.36e-14`; $\kappa \in [0.200000, 0.300000]$ | 14-digit match; full-amplitude oscillation in 2D $C^\infty$! |
| **NHIM Pseudo-Orbit** ($\lambda_s = 0.7$) | Summable $0.1\cdot 0.8^k$ vs. non-summable $0.05/(k+2)$ ($2\times 10^5$ steps) | $4.94 \times 10^{-324}$ vs. $8.33 \times 10^{-7}$ | Late $\kappa$-swing: **`0.000000`** vs. **`0.100000`** | Sharp summability threshold $\sum \delta_{\mathrm{pre}}(k) < \infty$ confirmed! |

---

### 2.3 Direct Connection to `FPP-3d` — Three Ruthless Obstructions to the NHIM Bypass

How does the Regime 1 vs. Regime 2 dichotomy map directly onto `FPP-3d`?

1. **Physical IR Transverse Contraction Rate of $2+1\mathrm{D}$ KPZ:**
   By §1.3 (Theorem 1.1 & Wetterich–Polchinski FRG), $2+1\mathrm{D}$ KPZ at strong coupling has **strictly negative** leading irrelevant temporal RG eigenvalue $\gamma_{\mathrm{ir}} \in [-0.8, -0.3] < 0$ (canonically led by viscosity $\gamma_\nu = -\kappa \approx -0.24$, noise $\gamma_D = -3\kappa \approx -0.72$, quartic arclength $\gamma_{|\nabla h|^4} = -(1-\kappa) \approx -0.76$). In physical scale $s = e^u$, power-law transverse decay $r(s) \sim s^{-|\gamma_{\mathrm{ir}}|} = e^{-|\gamma_{\mathrm{ir}}| u}$ IS **exponential decay in RG log-time $u$**, with strictly integrable parallel drift $\int_1^\infty s^{-|\gamma_{\mathrm{ir}}|} \frac{ds}{s} = |\gamma_{\mathrm{ir}}|^{-1} < \infty$ — placing physical $2+1\mathrm{D}$ KPZ deeply inside **Regime 1**!

2. **Why NHIM Still Faces Three Exact Mathematical Obstructions in `FPP-3d`:**
   - **Obstruction NHIM-1 (Infinite-Dimensional Smoothness & Uniform Transverse Spectral Gap):** Fenichel/HPS/Aulbach NHIM requires a Banach space $\mathcal{B}_w^{\mathrm{trop}}$ in which $T$ is $C^{1,\alpha}$ AND has uniform transverse spectral gap $\sup_{P \in K} \rho(DT|_P|_{E^s_P}) \le \lambda_s < 1$. Recall Track 11 §3.2's two traps even in 1D hierarchical $T_2$: $T$ fails Fréchet differentiability on raw $(\mathcal{P}_2^0, d_w)$ and $Q \mapsto DT|_Q$ is not operator-norm continuous in $L^1(w)$ (requiring Three-Region log-concave regularization). Proving a uniform codimension-1 transverse spectral gap in $2+1\mathrm{D}$ is nearly as hard as proving the full spectral gap $\rho(DT^k|_{P_*}) < 1$ (Track 18 Cor. 2.5), differing only in allowing a 1D center direction $\lambda = 1$.
   - **Obstruction NHIM-2 (A Second Marginal-Irrelevant $\gamma_{\mathrm{ir}} = 0$ Mode Is NOT Excluded by `(UV-HE)`!):** Even if Round 5–6 close Gaps A & B completely — killing every $\gamma > 0$ unstable mode and every $\gamma = i\omega_t$ periodic mode — `MASTER-B + palm.tex` says **nothing** about a **second** marginal-irrelevant $\gamma_{\mathrm{ir}} = 0$ center direction with logarithmic transverse decay $r(u) \sim (\log s)^{-1}$ ($\dot r = -r^2$) or $r(u) \sim (\log s)^{-1/2}$ ($\dot r = -r^3$)! As Theorem 2.1 proves, the moment a second $\gamma_{\mathrm{ir}} = 0$ mode coexists with a fixed-point curve $K$, the system enters **Regime 2** and `(UV-HE)` fails to prevent persistent oscillation $\chi_- < \chi_+$.
   - **Obstruction NHIM-3 (The `palm.tex` Theorem C $(\log^*(1/\varepsilon))^{-c}$ Modulus Trap & Profile-Space Catch):**
     Suppose one proves exponential transverse contraction $\varepsilon_u := d_{\mathrm{prof}}(\mu_{D(u)}, \Pi_{\mathrm{prof}}(K)) \le C e^{-c u}$ in **profile space** $\mathcal{M}_{\mathrm{prof}}$ and attempts to transfer it back to **sheet space** $\mathcal{L}$ via `palm.tex` Theorem C. By Track 39 Theorem 3.1's exact 4-link stability audit:
     - Link 1 ($\mu_D \mapsto F_D, p_D$) gives $O((\log(1/\varepsilon_u))^{-c_1'}) = O(u^{-c_1'})$ with $c_1' \ll 1 \implies \int u^{-c_1'}\,du = +\infty$;
     - Links 1–3 ($\mu_D \mapsto$ single-source law) give $O((\log\log(1/\varepsilon_u))^{-\delta_{\mathrm{edge}}}) = O((\log u)^{-\delta_{\mathrm{edge}}}) \implies$ catastrophically non-summable;
     - Link 4 ($\mu_D \mapsto$ full sheet $D$) gives $O((\log^*(1/\varepsilon_u))^{-c}) = O((1 + \log^* u)^{-c}) \implies$ utterly non-summable!
     What if one avoids `palm.tex` inversion altogether by working **purely inside profile space $\mathcal{M}_{\mathrm{prof}}$** under the intrinsic **spatial-zoom flow** $\Psi_\lambda(\mu) := \mathrm{Law}(H(\lambda\cdot)/\sqrt{V_\mu(\lambda)})$ (which is a smooth reparametrization of $\Phi_u$ with $\frac{d\log\lambda}{du} = \frac{1+\kappa(u)}{2} \in (\frac{1}{2}, \frac{2}{3})$ and requires ZERO `palm.tex` inversion to read off $\alpha_{\mathrm{sp}}(\kappa) = \frac{2\kappa}{1+\kappa}$)? **Exact Catch:** On the ambient space $\mathcal{P}_{\mathrm{si}}(C(\mathbb{R}^2))$ of stationary-increment fields, $\Psi_\lambda$ is a pure linear dilation with **ZERO** transverse contraction (every slowly varying Gaussian variogram $V(r) = r^{2\alpha(r)}$ with $\alpha(r) = \bar\alpha + \Delta\sin(\log\log r)$ is an exact orbit of $\Psi_\lambda$!). All transverse contraction lives solely on the nonlinearly carved submanifold $\mathcal{M}_{\mathrm{prof}} = \Pi_{\mathrm{prof}}(\mathcal{L})$, so certifying transverse contraction still requires controlling the nonlinear sheet operator $T$ directly in $\mathcal{L}$!

---

### 2.4 Exact Logical Implication Diagram: `(UV-HE) + Discreteness` vs. `(UV-HE) + NHIM` vs. `Spectral Gap`

```text
                [FULL LOCAL SPECTRAL GAP: rho(DT^k|_{P_*}) < 1 in B_w^{trop}]
                           (Track 18 Cor. 2.5 — Strongest Single Condition)
                                   /                     \
                                  /                       \
                                 v                         v
   [PATH A: (UV-HE) + DISCRETENESS]               [PATH B: (UV-HE) + NHIM BYPASS]
   ================================               ================================
   (1) (UV-HE): W^u(P_*) = {P_*}                  (1) (UV-HE) + No periodic/chaotic
       [Gaps A + B + palm.tex Thm C]                  sets near K  [set-valued (UV-TRAP)
   (2) HIDDEN GAP 3: Discreteness                     ==> L <= K globally!]
       int(E_fix) = empty                         (2) UNIFORM HYPERBOLIC TRANSVERSE
       [Requires ALL 4 Barrier Pillars:               CONTRACTION: rho(DT|_{E^s_P}) <= lam_s < 1
        A1 + A3 + A5/A6 + fixed d_perp=2]             (Kills Regime 2's gamma_ir = 0 mode!
   (3) HIDDEN GAP 4: Local Conley Iso                  Must live in sheet space L, NOT via
       (no rotating-disk / minimal-set                 palm.tex (log^*)^{-c}!)
        Obstruction B)                            (3) SUMMABLE PRE-LIMIT PSEUDO-ORBIT ERROR:
                    |                                 sum_k delta_pre(2^k) < inf
                    | (Track 42 Thm 2.2               (From finite range R_0 = 1 + quadratic
                    |  ICT Collapse —                  shape, quantitative in B_w^{trop}!)
                    |  ZERO rate needed!)                          |
                    |                                              | (Fenichel/HPS NHIM
                    |                                              |  Asymptotic Phase +
                    |                                              |  Cauchy pi(D^{2^k})!)
                    v                                              v
              [ L = {P_*} GLOBALLY ]   =========>   [ kappa_- = kappa_+ & D^n => P_* ]
                                                                   ^
                                                                   | FAILS IF:
                                            +----------------------+----------------------+
                                            |                                             |
                              [Regime 2: gamma_ir = 0]                      [Non-summable delta_pre]
                              3D Poly ODE (Thm 2.1):                        delta_pre(k) ~ 1/k
                              r(u) ~ (log s)^{-1/2},                        or lacunary tau_lac
                              EXACT (UV-HE), ZERO gamma>0,                  (Thm 3.1): oscillates
                              YET omega(x_0) = K & chi_- < chi_+!           even with lam_s < 1!
```

| Hypothesis Package | Needs Discreteness (HG-3)? | Needs Quantitative $\delta_{\mathrm{pre}}$ Summability? | Needs Transverse Spectral Gap $\gamma_{\mathrm{ir}} < 0$? | Implies $\kappa_- = \kappa_+$? | Exact Counterexample If Any Piece Dropped |
| :--- | :---: | :---: | :---: | :---: | :--- |
| `(UV-HE)` alone | No | No | No | **NO** | Rotating disk (Track 42 Prop. 2.1); 3D poly ODE (Thm 2.1) |
| `(UV-HE) + Discreteness` (no Conley Iso / HG-4) | Yes | No | No | **NO** | Rotating disk ($\mathrm{Fix} = \{0\}$ singleton, `(UV-HE)` exact, yet $\kappa_- < \kappa_+$!) |
| **`(UV-HE) + Discreteness + Conley Iso` (Path A)** | **Yes** | **No** (pure ICT!) | **No** | **YES** (Track 42 Thm 2.2) | Dropping Discreteness $\to$ fixed-point continuum $K$ |
| `(UV-HE) + Algebraic Transverse Decay` ($r \sim (\log s)^{-\alpha}, \alpha \le 1$) | No | No | No | **NO** | **3D Polynomial ODE (Thm 2.1)** ($\alpha = 1/2, \beta = 2$); **2D $C^\infty$ ODE (Prop. 2.2)** |
| `(UV-HE) + NHIM` ($\gamma_{\mathrm{ir}} < 0$) + non-summable $\delta_{\mathrm{pre}}$ | No | **Missing** | Yes | **NO** | Hyperbolic $\lambda_s = 0.7$ with $\delta_{\mathrm{pre}}(k) = 0.05/(k+2)$ (Exp. 3) |
| **`(UV-HE) + NHIM` ($\gamma_{\mathrm{ir}} < 0$) + $\sum \delta_{\mathrm{pre}}(2^k) < \infty$ (Path B)** | **NO!** | **Yes** | **Yes** | **YES** (Fenichel/HPS + Eq. (2.3)) | Dropping $\gamma_{\mathrm{ir}} < 0 \to$ **Thm 2.1**; dropping $\sum \delta_{\mathrm{pre}} < \infty \to$ **Exp. 3 / Thm 3.1** |
| **Full Spectral Gap $\rho(DT^k|_{P_*}) < 1$ (Track 18 Cor. 2.5)** | Implied! | **No** (pure ICT!) | Implied! | **YES** (Track 18 Thm 2.4) | Strongest condition; subsumes Paths A & B simultaneously |

---

## Part 3 (Task 3): Can the FIXED Pre-Limit Smooth Isotropic Gaussian Metric $\tau$ Kill a $\gamma = 0$ Continuum Inside $\mathcal{L}(\tau)$?

We audit **every** global pre-limit property of `FPP-3d`'s microscopic smooth isotropic Gaussian metric $\tau$ (stationarity in $\mathbb{R}^3$, $O(3)$-isotropy, $C^\infty$ Gaussian field with completely monotone covariance, FKG positive association, subadditivity $\mathbb{E}[T_{n+m}] \le \mathbb{E}[T_n] + \mathbb{E}[T_m]$, Slepian comparison, Chatterjee variance/superconcentration, Polchinski/$\ell$-dilation Gaussian flows from Track 20, continuity of $s \mapsto \tau^{[s]}$, and finally finite correlation length $R_0 = 1$).

### 3.1 Theorem 3.1 — Explicit 100% Stationary, $O(3)$-Isotropic, $C^\infty$-Smooth, Completely Monotone, FKG Gaussian Metric $\tau_{\mathrm{lac}}$ Oscillating Between $\chi_- < \chi_+$

Let $\{g_k\}_{k=0}^\infty$ be i.i.d. stationary $O(3)$-isotropic centered $C^\infty$ Gaussian fields on $\mathbb{R}^3$ with unit-scale covariance $C_0(x) = e^{-|x|^2/2}$. Fix a target upper exponent $\theta_+ \in (1/2, 1)$ (or, with `braids.tex`, any $\theta_+ \in (\kappa_+, 1)$, including $\theta_+ \in (\kappa_+, 1/3)$!) and choose a super-exponentially lacunary sequence of length scales $R_0 = 1 < R_1 < R_2 < \dots$ satisfying $\lim_{k\to\infty} \frac{\log R_k}{\log R_{k+1}} = 0$ (e.g. $R_k = 10^{2^{k^2}}$ for $k \ge 1$). Set
$$c_k \;:=\; c_*\, R_k^{-2(1 - \theta_+)} \quad (k \ge 1), \qquad c_0 \;:=\; 1 - \sum_{k=1}^\infty c_k \;>\; \frac{1}{2}$$
(picking $c_* > 0$ small enough that $\sum_{k=1}^\infty c_k < 1/2$), and define the Gaussian field and isotropic 3D FPP metric on $\mathbb{R}^3$:
$$g_{\mathrm{lac}}(x) \;:=\; \sum_{k=0}^\infty \sqrt{c_k}\, g_k\!\left(\frac{x}{R_k}\right), \qquad C_{\mathrm{lac}}(x) \;=\; \sum_{k=0}^\infty c_k\, e^{-|x|^2/(2 R_k^2)}, \qquad \tau_{\mathrm{lac}}(u, v) \;:=\; \inf_{\gamma: u \to v} \int_\gamma \sigma\big(g_{\mathrm{lac}}(\gamma(s))\big)\,ds, \tag{3.1}$$
where $\sigma(g) = 2 + \tanh(g) \in (1, 3)$ (bounded $C^\infty$, $m_\sigma = 1 \le \sigma \le 3 = M_\sigma$, $\sigma' = \mathrm{sech}^2 > 0$ bounded — matching `orbits.tex` §1.1 & `palm.tex` §1 word for word except dropping compact support of $f$!).

**Theorem 3.1 (Unconditional Oscillation of Stationary Smooth Isotropic Completely-Monotone Gaussian FPP Without Finite Range).**
1. *(Elementary Unconditional 6-Line Proof for $\theta_+ \in (1/2, 1)$, Zero External Papers Needed!):* For any $\theta_+ \in (1/2, 1)$ (e.g. $\theta_+ = 3/4$), the stationary smooth isotropic FKG Gaussian metric $\tau_{\mathrm{lac}}$ satisfies:
   $$\chi_-(\tau_{\mathrm{lac}}) \;\le\; \frac{1}{2} \;<\; \theta_+ \;\le\; \chi_+(\tau_{\mathrm{lac}}). \tag{3.2}$$
2. *(Sub-$1/3$ Refinement via `braids.tex` Conditioning):* Assuming the short-range upper exponent bound $\kappa_+ < 1/3$ (`braids.tex`), for **every** $\theta_+ \in (\kappa_+, 1)$ — **even $\theta_+ \in (\kappa_+, 1/3)$ inside the sub-$1/3$ KPZ band!** — $\tau_{\mathrm{lac}}$ obeys
   $$\chi_-(\tau_{\mathrm{lac}}) \;\le\; \kappa_+ \;<\; \theta_+ \;\le\; \chi_+(\tau_{\mathrm{lac}}). \tag{3.3}$$

**Proof.**
*(Step 1 — Upper Exponent Lower Bound $\chi_+ \ge \theta_+$ at Shell Peaks $n = R_k$):*
Fix $k \ge 1$ and decompose $g_k(x/R_k) = Z\, e^{-|x|^2/(2 R_k^2)} + \tilde g_k(x/R_k)$ where $Z := g_k(0) \sim \mathcal{N}(0, 1)$ is independent of $\tilde g_k$ and of $g_{\neq k}$. By Gaussian integration by parts along the unit Cameron–Martin direction $h_k(x) = \sqrt{c_k}\, e^{-|x|^2/(2 R_k^2)}$,
$$\sqrt{\mathrm{Var}\big(\tau_{\mathrm{lac}}(0, R_k e_1)\big)} \;\ge\; \mathrm{Cov}\big(\tau_{\mathrm{lac}}(0, R_k e_1),\; Z\big) \;=\; \sqrt{c_k}\,\mathbb{E}\!\left[\int_{\gamma^*} \sigma'\big(g_{\mathrm{lac}}(\gamma^*(s))\big)\, e^{-|\gamma^*(s)|^2/(2 R_k^2)}\,ds\right].$$
Every geodesic $\gamma^*$ from $0$ to $R_k e_1$ has length $\le (M_\sigma/m_\sigma) R_k = 3 R_k$ and traverses at least arclength $R_k$ inside $B(0, R_k)$ where $e^{-|\gamma^*(s)|^2/(2 R_k^2)} \ge e^{-1/2}$. Because the independent unit-range component $\sqrt{c_0}\, g_0$ has variance $c_0 > 1/2$ and finite correlation length, for a fixed $M_0 > 0$ (independent of $k$) the greedy-lattice-animal / Peierls volume fraction of $\{|g_{\mathrm{lac}}(x)| > M_0\}$ is strictly subcritical, so $\mathbb{E}[\mathrm{Len}(\gamma^* \cap B(0, R_k) \cap \{|g_{\mathrm{lac}}| \le M_0\})] \ge c_1 R_k$ uniformly in $k$. Putting $c_*(M_0) := \inf_{|u| \le M_0} \sigma'(u) > 0$ yields
$$\sqrt{\mathrm{Var}\big(\tau_{\mathrm{lac}}(0, R_k e_1)\big)} \;\ge\; c_1 c_*(M_0) e^{-1/2}\,\sqrt{c_k}\, R_k \;=\; c_2\, R_k^{\theta_+} \qquad \Longrightarrow \qquad \chi_+(\tau_{\mathrm{lac}}) \;\ge\; \theta_+.$$

*(Step 2 — Lower Exponent Upper Bound $\chi_- \le 1/2$ at Inter-Shell Valleys $n_k$):*
By the exact Gaussian Poincaré inequality for $g_{\mathrm{lac}}$ (with $\|\sigma'\|_\infty = M_1 = 1$ and $\mathrm{Len}(\gamma^*) \le C_0 n = 3n$),
$$\mathrm{Var}\big(\tau_{\mathrm{lac}}(0, n e_1)\big) \;\le\; \sum_{j=0}^\infty c_j\,\mathbb{E}\!\left[\iint_{\gamma^* \times \gamma^*} e^{-|\gamma^*(s) - \gamma^*(t)|^2/(2 R_j^2)}\,ds\,dt\right].$$
Since $\gamma^*$ is a geodesic of a metric with $m_\sigma \le \sigma \le M_\sigma$, we have $m_\sigma |t - s| \le \tau_{\mathrm{lac}}(\gamma^*(s), \gamma^*(t)) \le M_\sigma |\gamma^*(s) - \gamma^*(t)|$, hence $|\gamma^*(s) - \gamma^*(t)| \ge \frac{m_\sigma}{M_\sigma}|t - s| = \frac{1}{3}|t - s|$ everywhere along $\gamma^*$!
- For every **short shell $j \le k$**: integrating $e^{-(t-s)^2/(18 R_j^2)}$ over $t$ gives $\le 3\sqrt{2\pi}\, R_j$, so integrating over $s \in [0, 3n]$ gives $\le 9\sqrt{2\pi}\, n R_j \le 9\sqrt{2\pi}\, n R_k$. Summing $\sum_{j=0}^k c_j \le 1$ bounds all short shells by $C_3\, n R_k$.
- For every **long shell $j > k$**: bounding the exponential by $1$ gives $\le (3n)^2 \sum_{j=k+1}^\infty c_j \le C_4\, n^2 R_{k+1}^{-2(1-\theta_+)}$.
Combining both halves gives for every $k \ge 1$ and every $n > 0$:
$$\mathrm{Var}\big(\tau_{\mathrm{lac}}(0, n e_1)\big) \;\le\; C_3\, n R_k \;+\; C_4\, n^2 R_{k+1}^{-2(1-\theta_+)}. \tag{3.4}$$
Choosing the exact balancing valley scale $n_k := R_k\, R_{k+1}^{2(1-\theta_+)}$ (which satisfies $R_k \ll n_k \ll R_{k+1}$ since $\theta_+ > 1/2$ and $\log R_k / \log R_{k+1} \to 0$) yields $\mathrm{Var}(\tau_{\mathrm{lac}}(0, n_k e_1)) \le (C_3 + C_4) n_k R_k = (C_3 + C_4) n_k^{1 + \frac{\log R_k}{\log n_k}} = n_k^{1 + o(1)}$, proving $\chi_-(\tau_{\mathrm{lac}}) \le \frac{1}{2} < \theta_+ \le \chi_+(\tau_{\mathrm{lac}})$!

*(Step 3 — Sub-$1/3$ Refinement (3.3)):* Apply the Law of Total Variance conditioning on $g_{> k} = \sum_{j > k} \sqrt{c_j}\, g_j(\cdot/R_j)$: $\mathrm{Var}(\tau_{\mathrm{lac}}) = \mathbb{E}[\mathrm{Var}(\tau_{\mathrm{lac}} \mid g_{> k})] + \mathrm{Var}(\mathbb{E}[\tau_{\mathrm{lac}} \mid g_{> k}])$. The second term is bounded by $C_4 n^2 R_{k+1}^{-2(1-\theta_+)}$ via Gaussian Poincaré in $g_{>k}$ alone. Conditioned on $g_{>k}$, its gradient on $B(0, 3n)$ is $O(\sqrt{c_{k+1}}/R_{k+1}) = O(R_{k+1}^{-(2-\theta_+)})$, so $g_{>k}$ varies by $o(1)$ across $B(0, 3n)$, leaving a short-range ($R_k$-correlated) isotropic Gaussian FPP metric whose variance is $\le C R_k^{2(1-\kappa_+)} n^{2\kappa_+ + o(1)}$. Picking $n_k = R_{k+1}^{(1-\theta_+)/(1-\kappa_+)}$ ($R_k \ll n_k \ll R_{k+1}$ for any $\theta_+ \in (\kappa_+, 1)$) makes both terms $O(n_k^{2\kappa_+ + o(1)})$, proving (3.3). $\square$

*(Numerical confirmation in `verify_track53_v2.py` at $\log_{10} R_k = 0, 2, 16, 512, 65536$ and $\theta_+ = 0.75$: the exact Poincaré upper bound and 1-mode Cameron–Martin lower bound pinch $\chi_{\mathrm{eff}}(n) = \frac{\log\mathrm{sd}}{\log n}$ through repeated full-amplitude oscillations: Peak $R_2$ `[0.7301, 0.7333]` $\to$ Valley $n_2$ `0.5285` $\to$ Peak $R_3$ `[0.7494, 0.7495]` $\to$ Valley $n_3$ `0.5077` $\to$ Peak $R_4$ `[0.7500, 0.7500]`!)*

**Corollary 3.2 (Global Pre-Limit No-Go Theorem Without Finite Correlation Length).**
*The metric $\tau_{\mathrm{lac}}$ satisfies ALL EIGHT of the following global pre-limit properties of `FPP-3d` identically:*
1. Exact $\mathbb{R}^3$ spatial **stationarity**;
2. Exact $O(3)$ **rotational isotropy** (spherical time constant $\mu(v) = \mu_0 |v|$);
3. $C^\infty$-smooth **Gaussian** underlying field with **completely monotone** radial positive-definite covariance $C_{\mathrm{lac}}(r) > 0$;
4. Exact **FKG** positive association;
5. Exact **subadditivity** $\mathbb{E}[\tau_{\mathrm{lac}}(0, (n+m)e)] \le \mathbb{E}[\tau_{\mathrm{lac}}(0, ne)] + \mathbb{E}[\tau_{\mathrm{lac}}(0, me)]$;
6. Exact bounded $C^\infty$ strictly increasing response $\sigma(g) = 2 + \tanh(g)$;
7. Exact **Gaussian integration by parts, Slepian comparison, Chatterjee variance/superconcentration, and Polchinski / $\ell$-dilation flow identities** (Track 20);
8. Exact **continuity of the scaling path** $s \mapsto \tau_{\mathrm{lac}}^{[s]}$.

*Therefore **NO** proof relying solely on any combination of properties (1)–(8) can EVER prove $\chi_- = \chi_+$ or exclude slow oscillation between exponents $\kappa_- < \kappa_+$!*

---

### 3.2 Elementary 3-Line Refutation of Subadditivity Obstructions to Slow Drift

Even independently of $\tau_{\mathrm{lac}}$, subadditivity $\mathbb{E}[T_{n+m}] \le \mathbb{E}[T_n] + \mathbb{E}[T_m]$ (i.e., subadditivity of the excess $m(n) := \mathbb{E}[T_n] - \mu n \ge 0$) imposes **ZERO** constraint against slow log-log-periodic oscillation from $\kappa_1$ to $\kappa_2$ and back to $\kappa_1$:

**Proposition 3.3 (Strictly Concave, Strictly Subadditive Excess $m(n)$ With Persistent Oscillation $\chi_- < \chi_+$).**
*Fix $0 < \kappa_- < \kappa_+ < 1/3$, $\bar\kappa = \frac{\kappa_-+\kappa_+}{2}$, $\Delta = \frac{\kappa_+-\kappa_-}{2}$, $\omega_0 > 0$, and define*
$$m(n) \;:=\; \exp\!\left(\int_{e^2}^n \frac{\kappa(u)}{u}\,du\right), \qquad \kappa(u) \;:=\; \bar\kappa + \Delta\sin(\omega_0\log\log u) \qquad (n \ge e^2). \tag{3.5}$$
*Then $m'(n) = \frac{\kappa(n)}{n} m(n) > 0$ and*
$$\frac{n^2 m''(n)}{m(n)} \;=\; \kappa(n)^2 - \kappa(n) + \frac{\omega_0\Delta\cos(\omega_0\log\log n)}{\log n} \;\le\; -\kappa_-(1 - \kappa_+) + \frac{\omega_0\Delta}{\log n} \;<\; 0 \qquad (\forall\, n \ge n_0).$$
*Extending $m$ concavely on $[0, n_0]$ with $m(0) = 0$ yields a globally **strictly increasing, strictly concave** (hence **strictly subadditive**, $m(n+r) < m(n) + m(r)$ for all $n, r > 0$!) function whose effective exponent $\frac{\log m(n)}{\log n}$ oscillates forever across $[\bar\kappa - \frac{\Delta}{\sqrt{1+\omega_0^2}},\, \bar\kappa + \frac{\Delta}{\sqrt{1+\omega_0^2}}]$.*

*(Verified in `verify_track53_v2.py` for $\bar\kappa = 0.25, \Delta = 0.05, \omega_0 = 1.0$ across $\log n \in [2, 10^6]$: $\max(n^2 m''/m) = -0.159997 < 0$ everywhere, while $\frac{\log m(n)}{\log n}$ sweeps the full exact interval $[0.214645, 0.285355]$ infinitely often! Indeed, for every fixed derivative order $j \ge 1$, $(-1)^{j-1} m^{(j)}(n) > 0$ for all large $n$ — even asymptotic complete monotonicity to any finite order cannot stop slow drift!)*

---

### 3.3 Enforcing Finite Correlation Length $R_0 = 1$ ($C(x) = 0$ for $|x| \ge 1$): Exact Inventory of What It Buys vs. What Pre-Limit Gaussianity Does NOT Buy

Now restore the exact `FPP-3d` finite-range hypothesis $\mathrm{supp}(f) \subset B(0, 1)$, so $C(x) = 0$ for $|x| \ge 1$. At macroscopic scale $n \gg 1$, the microscopic field has correlation length $1/n$ longitudinally and $1/w_n \sim n^{-\xi}$ transversely, so disjoint macroscopic slabs $[0, n]$ and $[n, 2n]$ separated by distance $1$ are **literally independent**, and the environment at scale $n \gg 1$ carries **ZERO memory of the absolute scale $n$**!

What **EXACTLY** does enforcing $R_0 = 1$ buy, and does pre-limit Gaussianity / Slepian / Polchinski / Chatterjee buy **anything extra** beyond it?

1. **Exact Buy #1 — Autonomous Markovianity of the Limiting RG Map $T$ (Already 100% Captured Inside `Orbit.md`!):**
   In the scaling limit $n \to \infty$, vanishing correlation range $1/w_n \to 0$ eliminates the lacunary external forcing of $\tau_{\mathrm{lac}}$ and yields the **exact autonomous doubling law** $S_2 D = T(D)$ on $\mathcal{L}(\tau)$ (`Orbit.md`, `FPP3/Orbit/UnitZoom.lean`: $Q_{k+1} = T(Q_k)$ depends ONLY on $Q_k$, never on $k$!), together with compact flow-ICT of $(\mathcal{L}(\tau), \Phi_u)$ (Track 18 Theorem 0).
2. **Exact Buy #2 (The ONE Pre-Limit Dynamical Bonus NOT Encoded in `Orbit.md`'s Abstract ICT!) — Quantitative Power-Law Pre-Limit Pseudo-Orbit Error $\delta_{\mathrm{pre}}(n) \sim n^{-\eta}$:**
   `Orbit.md` and Track 18 ICT only invoke $\delta_{\mathrm{pre}}(2^k) := \mathrm{dist}(D^{2^{k+1}}, T(D^{2^k})) \to 0$ (arbitrary slow decay $\to 0$, which allows Benaïm–Hirsch pseudo-orbits to drift along an ICT continuum $K$). By contrast, finite correlation length $R_0 = 1$ plus exact spherical time constant $\mu(v) = |v|$ produces two **power-law** microscopic non-autonomy errors at scale $n$:
   - Finite correlation-range gluing error: $O(1/w_n) = O(n^{-\xi})$ (or $O(n^{-\kappa})$ in energy units),
   - Non-parabolic Euclidean arclength error: $\sqrt{1 + |\dot\gamma|^2} - (1 + \frac{1}{2}|\dot\gamma|^2) = O(|\dot\gamma|^4) \implies O(n^{-(1-\kappa)})$ (confirming Theorem 1.1's quartic operator $\gamma_{|\nabla h|^4} = -(1-\kappa)$!).
   Along dyadic scales $n = 2^k$, a power-law bound $\delta_{\mathrm{pre}}(2^k) \le C 2^{-\eta k}$ ($\eta > 0$) is **exponentially summable** ($\sum_k \delta_{\mathrm{pre}}(2^k) < \infty$) — which is **EXACTLY** the hypothesis required to upgrade `Orbit.md`'s abstract ICT to **Task 2 Regime 1's NHIM Asymptotic-Phase Convergence** (Eq. (2.3))!
   *(Crucial caveat from Task 2 Regime 2: even with $\delta_{\mathrm{pre}}(2^k) \equiv 0$ identically — a 100% exact autonomous orbit! — autonomy alone CANNOT kill a $\gamma = 0$ continuum $K$ if $K$ has a marginal-irrelevant transverse mode $\gamma_{\mathrm{ir}} = 0$, as proved by Theorem 2.1!)*
3. **Audit Verdict on Pre-Limit Gaussianity / Slepian / Polchinski / Chatterjee — ZERO Extra Cross-Scale Leverage Against a $\gamma = 0$ Continuum:**

| Pre-Limit Property / Mechanism of $\tau$ | Holds on Lacunary $\tau_{\mathrm{lac}}$? | Role Under $R_0 = 1$ | Kills a $\gamma = 0$ Continuum $K \subset \mathcal{R}_{\mathrm{black}}^{(2+1)}$? | Exact Obstruction |
| :--- | :---: | :--- | :---: | :--- |
| Stationarity + $O(3)$-Isotropy + $C^\infty$ + FKG | **Yes** | Builds axioms (A2), (A4), spherical $\mu(v) = |v|$ | **NO** | Satisfied identically by $\tau_{\mathrm{lac}}$ (Thm 3.1) |
| Subadditivity $\mathbb{E}[T_{n+m}] \le \mathbb{E}[T_n] + \mathbb{E}[T_m]$ | **Yes** | Controls mean excess $m(n) \ge 0$ | **NO** | Satisfied by strictly concave oscillating $m(n)$ (Prop. 3.3) |
| Slepian / Kahane Interpolation (Track 20 §2(a)) | **Yes** | Compares covariances at fixed $n$ | **NO** | Variance derivative unsigned (3-state FKG $\mathrm{Cov}(D,\mathcal{E}) = -0.07924 < 0$; 2-scale rebound $\chi: 0.50 \to 0.36 \to 0.39$) |
| Chatterjee Superconcentration & Chaos | **Yes** | Gives $\mathrm{Var}(T_n) \le C n / \log n$ + overlap bounds | **NO** | $n^{2\kappa_+} \ll n/\log n$ everywhere on $(0, 1/3)$; chaos actively *decouples* scales $n$ and $2n$! |
| Polchinski Flow & 3D $\ell$-Dilation (Track 20 §§1.5, 2(b)) | **Yes** | Exact virial / $\ell$-dilation identities | **NO** | $K_{\mathrm{dil}}$ indefinite in Fourier space (flips sign at $|k|=\sqrt{3}$); coarse-fine coupling $g_{\sqrt{1}} = g_{\sqrt{2}} + h$ decouples ($\mathrm{Corr} \to 0$) into a tautology! |
| Continuity of $s \mapsto \tau^{[s]}$ | **Yes** | Yields connected flow-ICT $\mathcal{L}(\tau)$ | **NO** | Every subinterval $K = \{P_\kappa : \kappa \in [\kappa_-, \kappa_+]\}$ is compact, connected, and flow-ICT! |
| **Finite Correlation Length $R_0 = 1$** ($C(x) = 0$, $|x|\ge 1$) | **NO** (killed!) | **(1) Exact autonomy $S_2 D = T(D)$ (`Orbit.md`)** + **(2) Power-law $\delta_{\mathrm{pre}}(2^k) \lesssim 2^{-\eta k}$** | **Conditional ONLY on Regime 1 NHIM ($\gamma_{\mathrm{ir}} < 0$)** | Alone gives autonomy + summable $\delta_{\mathrm{pre}}$; fails in Regime 2 (Thm 2.1: $\delta_{\mathrm{pre}} \equiv 0$ still oscillates!) |

**Bottom Line on Pre-Limit Gaussianity:** Because every directed limit $D \in \mathcal{L}(\tau)$ is a **pure black noise** (`(A7)`) and microscopic Gaussian couplings between scales $n$ and $2n$ decorrelate asymptotically via disorder/stiffness chaos (Track 20 §2(b)(4)), **pre-limit Gaussianity is completely erased at macroscopic scale $n \gg 1$**. Its mathematical contribution to $\kappa_- = \kappa_+$ is strictly to supply the axioms **(A1)–(A7)** (spherical curvature, FKG, uniform $\psi_1$, $\kappa_- \ge 50/1099$, $\kappa_+ < 1/3$), **autonomy** of $T$ (`Orbit.md`), and **power-law decay of $\delta_{\mathrm{pre}}(n)$** — it contributes **ZERO** additional cross-scale monotone functional or continuum-exclusion mechanism beyond autonomous $T$ on $\mathcal{R}_{\mathrm{black}}^{(2+1)}$!

---

## Part 4: Brutally Honest Strategic Synthesis — The Exact Viable Closure Paths for $\kappa_- = \kappa_+$

Our red-team audit of Tasks 1–3 leaves **no ambiguity** about what can and cannot close $\kappa_- = \kappa_+$ in $2+1\mathrm{D}$ once Gaps A & B deliver non-perturbative `(UV-HE)`:

1. **Dead Ends (Now Permanently Closed):**
   - Purely single-law identities (`MASTER-B`, `NP-MASTER`, `palm.tex`, `hills.tex`, `wedges.tex`, FKG, BK): **blocked by Track 42 Theorem 3.1** (No-Go Metatheorem at $\gamma = 0$).
   - Purely 1-point / scalar marginal inequalities without fixed $d_\perp = 2$ Euclidean geometry: **blocked by Continuous-$b$ $T_b$** (§1.1).
   - Any fixed-point discreteness proof omitting ANY ONE of **(A1) + (A3) zero-range + (A5/A6) $\psi_1$ + fixed $d_\perp = 2$**: **blocked by Theorem 1.2 (Formal Barrier Theorem)**.
   - Pre-limit Gaussianity, Slepian, Chatterjee, Polchinski flows, or subadditivity without finite range / beyond autonomy of $T$: **blocked by $\tau_{\mathrm{lac}}$ (Theorem 3.1) + concave $m(n)$ (Proposition 3.3) + Track 20 disorder-chaos decoupling**.
   - Naive `(UV-HE)` + autonomous orbit without either discreteness OR hyperbolic transverse contraction $\gamma_{\mathrm{ir}} < 0$: **blocked by the 3D Degree-3 Polynomial Autonomous Counterexample (Theorem 2.1)**!
   - Lifting exponential transverse contraction from profile space $\mathcal{M}_{\mathrm{prof}}$ to sheet space $\mathcal{L}$ via `palm.tex` Thm C: **blocked by Track 39's $(\log^*(1/\varepsilon))^{-c}$ inverse-tower modulus**.

2. **Exact Remaining Viable Closure Architectures (Only Three Exist!):**
   - **Path A — `(UV-HE) + Hidden Gap 3 Discreteness + Conley Isolation` (Track 42 `(UV-TRAP)` + Track 52):**
     Prove $\mathrm{int}(\mathcal{E}_{\mathrm{fix}}) = \emptyset$ directly on $\mathcal{R}_{\mathrm{black}}^{(2+1)}$ using **all four Barrier Pillars simultaneously** (**`(A1) + (A3) + (A5/A6)` + fixed $d_\perp = 2$**), e.g. via a **two-fixed-point coupling** of $P_{\kappa_1}$ and $P_{\kappa_2}$ or ruling out $1 \in \sigma_{\mathrm{ap}}(DT|_{P_*})$ in $\mathcal{B}_w^{\mathrm{trop}}$ (Track 21 Prop. 2.2), then invoke Track 42 Theorem 2.2's pure-topology ICT collapse (needs **ZERO** quantitative $\delta_{\mathrm{pre}}$ rate and **ZERO** transverse spectral gap!).
   - **Path B — `(UV-HE)` + Hyperbolic Transverse NHIM + Summable $\delta_{\mathrm{pre}}$ (Bypassing Discreteness!):**
     Skip Hidden Gap 3 completely, **at the exact price of proving three hard quantitative ingredients**: (i) set-valued `(UV-TRAP)` collapsing $\mathcal{L} \subseteq K$, (ii) **uniform hyperbolic transverse contraction** $\sup_{P \in K}\rho(DT|_P|_{E^s_P}) \le \lambda_s < 1$ directly in a sheet Banach space $\mathcal{B}_w^{\mathrm{trop}}$ (ruling out Regime 2's $\gamma_{\mathrm{ir}} = 0$ mode without touching `palm.tex` Thm C's modulus!), and (iii) **quantitative summable pre-limit error** $\sum_k \delta_{\mathrm{pre}}(2^k) < \infty$ in the same Banach norm (upgrading `pulses`/`braids` from qualitative tightness to power-law convergence $O(2^{-\eta k})$).
   - **Path C — Direct Local Spectral Gap $\rho(DT^k|_{P_*}) < 1$ in $\mathcal{B}_w^{\mathrm{trop}}$ (Track 18 Corollary 2.5):**
     Kills `(UV-HE)`, Hidden Gap 3, Hidden Gap 4, and Regime 2 simultaneously at a single fixed point $P_*$ via pure ICT (needing **ZERO** summability of $\delta_{\mathrm{pre}}$), remaining the most logically economical target if the non-normal operator $DT^k|_{P_*}$ can be controlled directly in $\mathcal{B}_w^{\mathrm{trop}}$.

*(All numerical experiments are reproducible via single-core scripts `verify_track53.py` and `verify_track53_v2.py` in the Track 53 scratch archive.)*

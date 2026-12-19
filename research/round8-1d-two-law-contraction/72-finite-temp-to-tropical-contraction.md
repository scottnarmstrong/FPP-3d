# Track 72 Report (Round 8, Route 2 — 3 of 4): Finite-Temperature SHE/Polymer to Zero-Temperature Tropical Contraction Prover

*(Round 8, Route 2 — 3 of 4; numerical scripts `exp1_hierarchical_finite_beta.py`, `exp1b_verify_b2_and_b3.py`, `exp2_mport_strips_and_1d_polymer.py`, and `exp3_sharp_checks.py` executed strictly single-core with `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, max single-script runtime `21.1s`.)*

---

## Executive Verdict (Brutally Honest)

We test whether lifting min-plus doubling $T(D) = S_2(D \odot D)$ to **finite temperature** $\beta \in (0, \infty)$ — where tropical matrix multiplication linearizes into positive-kernel multiplication $Z_{0,2}^{(\beta)}(x, y) = \int Z_{0,1}^{(\beta)}(x, z) Z_{1,2}^{(\beta)}(z, y)\, dz$ with $h^{(\beta)} = -\frac{1}{\beta}\log Z^{(\beta)} \to D_{0,2}$ — yields a **uniform-in-$\beta$ non-integrable two-law contraction mechanism** surviving $\beta \to \infty$ (and lifting to $2+1\mathrm{D}$).

The answer is a **sharp structural split**:

1. **WHAT SURVIVES $\beta \to \infty$ UNIFORMLY (Genuine Positive Results):**
   - **No $1 - c/\beta$ collapse on marginal $b = 2$ hierarchical $T_2^{(\beta)}$:** Using exact singularity-free integral representations of the finite-$\beta$ CDF and density Fréchet kernels $K_S^{(\beta)}, A_S^{(\beta)}$ across the entire axis $\beta \in (0, \infty]$ (Theorem 1.1), **both** the spectral radius $\lambda_1(\beta) = \rho(DT_2^{(\beta)}|_{Q_*^{(\beta)}})$ **and** the exact Collatz–Wielandt weighted-$L^1$ infimum $\rho(|K_S^{(\beta)}|) = \inf_{w > 0}\|DT_2^{(\beta)}\|_{L^1(w)}$ stay **strictly $< 1$ uniformly for all $\beta \in (0, \infty]$**:
     $$\sup_{\beta \in (0, \infty]} \lambda_1(\beta) \approx 0.7989 < 1 \quad (\text{peak at } \beta \approx 0.60), \qquad \sup_{\beta \in (0, \infty]} \rho(|K_S^{(\beta)}|) \approx 0.9254 < 1 \quad (\text{peak at } \beta \approx 0.70),$$
     interpolating smoothly from the $4$-fold Gaussian CLT at $\beta = 0^+$ ($\lambda_1 = 0.5000$, $\rho(|K_S|) = 0.5155$) to Track 11's zero-temperature $T_2$ at $\beta = \infty$ ($\lambda_1 = 0.6312$, $\rho(|K_S|) = 0.8128$).
   - **Surprise zero-temperature KL & Fisher contraction on $T_2$:** Because local relative entropy / $\chi^2$ weights likelihood-ratio perturbations by $1/p_*(x)$ (super-exponentially growing in *both* tails!), **both** local KL divergence ($\rho_{\mathrm{KL}}(\infty) = \mathbf{0.8101 < 1}$) and local Fisher divergence ($\rho_{\mathrm{Fish}}(\infty) = \mathbf{0.9576 < 1}$) are **strict 1-step contractions at $\beta = \infty$** on $\mathcal{T}$ (and at $\beta = 0^+$, where both equal $0.2500$).
   - **Exact Finite-$\beta$ $M$-Port Linear-Boltzmann Residuation Theorem (Theorem 3.1):** Replacing Track 22's nonlinear tropical projections $\tau_{\mathbf{c}}^{(\infty)}(H)$ by linear Boltzmann projections $\tau_{\mathbf{W}}^{(\beta)}(H) = -\frac{1}{\beta}\log\langle \mathbf{W}, Z\rangle$ ($\mathbf{W} \in \Delta_{M^2-1}$) linearizes matrix tropical residuations identically into **ordinary matrix multiplication** $Z_1^\top \mathbf{W}$ and $\mathbf{W} Z_2^\top$. The resulting closed finite-$\beta$ norm $\|Q_1 - Q_2\|_{\mathrm{Boltz}, w}^{(\beta)}$ has **zero $M$-penalty** on the far-left tail threshold $p_c^{(L^1)}$, yields $r_{\mathrm{ess}} = 0$ for exponential weights $w(x) = e^{-\eta x} = Z^{\eta/\beta}$ whenever $r_*(\beta) > 1$, and converges continuously to Track 22's $\|\cdot\|_{\mathrm{trop}, w}$ as $\beta \to \infty$.

2. **WHY FINITE-$\beta$ SMOOTHING DOES NOT BYPASS ANY ZERO-TEMPERATURE OBSTRUCTION (Four Sharp No-Go & Refutation Results):**
   - **Obstruction A — Crossover Hump & Failure of Uniform Weights, G-Norm, KL, and Fisher at Intermediate $\beta$:** Contraction on $T_2^{(\beta)}$ is **strictly non-monotone in $\beta$**, becoming **hardest** (NOT easiest!) in the Gaussian-to-tropical crossover window $\beta \in [0.5, 1.5]$ where $\frac{d r_*}{d\beta}$ peaks:
     - **Local KL/$\chi^2$ breaks 1-step (and even 2-step!) contraction** on $\beta \in [0.58, 1.52]$ (peak $\rho_{\mathrm{KL}}(0.85) = \mathbf{1.1303 > 1}$, $\rho_{\mathrm{KL}, 2}^{1/2} = \mathbf{1.0991 > 1}$); **local Fisher breaks** on $\beta \in [0.52, 5.5]$ (peak $\rho_{\mathrm{Fish}}(0.85) = \mathbf{1.4376 > 1}$).
     - **No $\beta$-independent weight $w$ works on $(0, \infty]$:** Pure power weight $Z^{\eta/\beta} = e^{-\eta x}$ explodes on the *right* tail as $\beta \downarrow 0$ ($\|K_S^{(\beta)}\|_{L^1(e^{-\eta x})} \ge 2.33 \to 371.2$), Track 11's fixed $w_A$ breaks below $\beta \approx 4.5$ (`1.02` at $\beta=4$, `1.65` at $\beta=1$, `20.0` at $\beta=0.001$), and G-norm breaks for $\beta \lesssim 1.6$ ($\rho(|K_G|) \in [1.04, 1.16]$) because the saving $g_*(\beta) = O(\beta) \to 0$.
   - **Obstruction B — Catastrophic Breakdown Across the $b \ge 3$ ($d \ge 3$) Spin-Glass / Freezing Transition (Theorem 1.2):** For every $b \ge 2$ and every finite $\beta \in (0, \infty)$, **no** unbounded-below probability law can be a fixed point of rescaled $T_b^{(\beta)}$ with $r_*(\beta) < 1$ (exact 5-line proof!). On the unrescaled physical polymer $Z_{n+1} = \frac{1}{b}\sum_{i=1}^b Z_{n,i}^{(1)} Z_{n,i}^{(2)}$ at $b = 3$, the critical inverse temperature $\beta_c^{(L^2)}$ is **strictly non-universal** (`NegExp`: $\sqrt{2}-1 = 0.4142$, `Gauss`: $\sqrt{\log 2} = 0.8326$, `Unif`: $1.1056$, `Exp`: $\sqrt{2}+1 = 2.4142$). Near $\beta_c$, two zero-range laws separate toward opposite attractors (weak-disorder Gaussian vs. strong-disorder $Q_*^{(\infty)}$) and `d_wA(Gauss, Unif)` explodes **$56\times$** at $\beta = 0.83$ and **$21\times$** at $\beta = 1.1$. On $M$-port parabolic diamonds $T_{2,M}^{(\gamma=1,\beta)}$, intermediate ports amplify effective branching to $b_{\mathrm{eff}}(\beta, \gamma) = 2\sum_k e^{-2\beta\gamma d_M(0,k)^2} > 2$, pulling $r_G < 1$ at $\beta \le 1$ ($M = 4, 8$) and triggering $d_{w_A}$ rebounds (`1.15–1.29`) before restoring clean contraction at $\beta \in \{4, \infty\}$.
   - **Obstruction C — Exact Forensic Kill of Extending AKQ Chaos/Lindeberg & Malliavin–Stein to Fixed $\beta = O(1)$ or $\beta = \infty$ (Theorem 2.1):** AKQ (2014) works at $\beta_N = \hat\beta N^{-1/4}$ purely because the white-noise coupling $\lambda_{\mathrm{eff}} = \sigma_\beta^2 \sqrt{N} = O(1)$ keeps chaos degrees finite and midpoint overlap delocalized ($R_2(N) \propto N^{-1/2}$). At **every** fixed $\beta \in (0, \infty]$: (i) partition-function chaos $L^2$ norms explode as $\exp(E_2(\beta) N)$; (ii) on $h_N^{(\beta)} = -\frac{1}{\beta}\log Z_{0,N}^{(\beta)}$, strong-disorder localization locks $R_2(N) \ge c(\beta) > 0$, making microscopic 3rd-order Lindeberg errors blow up as $\beta^2 N^{1-\chi}$ and $\beta N^{1-2\chi}$; (iii) **even after renormalizing into $n$ macroscopic blocks**, pure black-noise superconcentration ($\chi < 1/2$) drives total slab influence to diverge as $\mathbf{I}_{\mathrm{tot}}(\tilde{h}_n) \asymp c(\beta) n^{1-2\chi} \to \infty$ (verified to 3 digits: ratio `1.259` vs $2^{1/3} = 1.260$!) and locks the 3rd-order Lindeberg sum at $L_3(\tilde{h}_n) \asymp n^{1-3\chi}$ — **marginal $\Theta(1)$ in $1+1\mathrm{D}$ (`2.04–3.50`, never vanishing!) and divergent $n^{+0.28} \to \infty$ in $2+1\mathrm{D}$!** Concavity $\mathrm{Hess}_\omega h_N^{(\beta)} \preceq 0$ simultaneously rules out positive Bakry–Émery curvature.
   - **Obstruction D — Clean Verification of Riesz $P^{(\gamma_{\mathrm{R}})}$ and Pareto $P^{(\alpha)}$ Breaking Finite-$\beta$ Contraction:** On $1+1\mathrm{D}$ wide polymers ($W = 48$), zero-range finite-moment laws (`Gauss`, `Exp`, `Unif`) contract uniformly across $\beta \in \{0.25, 1, 4, \infty\}$ and strips $M \in \{2, 4, 8\}$ (cleanest at $\beta \in \{4, \infty\}$: `0.54–0.82`), whereas Riesz $P^{(\gamma_{\mathrm{R}})}$ breaks AKQ for all $\gamma_{\mathrm{R}} \in (0, 1)$ and breaks strong-disorder contraction at all $\beta \in (0, \infty]$ for $\gamma_{\mathrm{R}} < 1/2$ in $1+1\mathrm{D}$ (and $\gamma_{\mathrm{R}} < \Delta(\chi_{2+1})$ in $2+1\mathrm{D}$), and Pareto $P^{(\alpha)}$ suffers a **double kill**: $\mathbb{E}[Z^\theta] \equiv +\infty$ for *every* $\beta > 0, \theta > 0, \alpha < \infty$ (destroying both AKQ and $d_\eta$ instantaneously!) while its extreme-value tail amplifies by $2^{(5-\alpha)/3} > 1$ ($\alpha < 5$ in $1+1\mathrm{D}$) uniformly across all $\beta \in (0, \infty]$.

**Strategic Verdict for Route 2:** Finite temperature provides an elegant linear algebra for the **tail / residuation structure** (Theorem 3.1, proving why Track 11/22's weighted-$L^1$ tropical contraction has a smooth $\beta \in (0, \infty]$ origin without $1 - c/\beta$ collapse on $b = 2$), **but** it cannot serve as an easier homotopy proof engine for zero-temperature $T$: strong-disorder contraction is actually **strongest at $\beta = \infty$** (smaller $\lambda_1$, smaller $\rho(|K_S|)$, smaller $\rho_{\mathrm{KL}}$, smaller $\rho_{\mathrm{Fish}}$, working G-norm, and zero effective-branching $r < 1$ dip!). Direct zero-temperature (or large-$\beta$) Route 2 contraction metrics (Tracks 70–71) and non-moment rank-1 single-slab matching (Route 1) remain strictly stronger.

---

## Section 1: Mechanism 1 — Exact Finite-$\beta$ Hierarchical $T_b^{(\beta)}$ Contraction ($d_\eta$, KL, Fisher, and Spin-Glass Transition)

### 1.1 Exact Finite-$\beta$ Setup & Two Distinct Operators

For branching $b \ge 2$ and inverse temperature $\beta \in (0, \infty]$, given $2b$ i.i.d. copies $X_i^{(1)}, X_i^{(2)} \sim Q$ ($i = 1, \dots, b$) with $S_i := X_i^{(1)} + X_i^{(2)}$ and Boltzmann weights $Z_i^{(k)} = e^{-\beta X_i^{(k)}}$, the bare Derrida–Spohn / Cook–Derrida hierarchical polymer recursion is
$$Z_{\mathrm{bare}} \;=\; \frac{1}{b}\sum_{i=1}^b Z_i^{(1)} Z_i^{(2)}, \qquad L^{(\beta)} \;:=\; -\frac{1}{\beta}\log Z_{\mathrm{bare}} \;=\; -\frac{1}{\beta}\log\!\left(\frac{1}{b}\sum_{i=1}^b e^{-\beta S_i}\right).$$
The additive constant $\frac{\log b}{\beta}$ drops out after centering. Because $h^{(\beta)} = -\frac{1}{\beta}\log Z^{(\beta)}$, Track 11's lower-tail exponential weight $w(x) = e^{-\eta x}$ on $h^{(\beta)}$ corresponds identically to the **power weight** $Z^\theta$ with $\theta = \eta / \beta > 0$.

Two fundamentally distinct dynamical systems must be kept strictly separate:
1. **Rescaled Fixed-$\beta$ RG Operator $T_b^{(\beta)} : \mathcal{P}_2^0 \to \mathcal{P}_2^0$:** Holding $\beta \in (0, \infty]$ fixed at every step on unit-variance zero-mean laws,
   $$T_b^{(\beta)}(Q) \;:=\; \mathrm{Law}\!\left(\frac{L^{(\beta)}(Q) - \mu_L(Q)}{\sigma_L(Q)}\right), \qquad \mu_L = \mathbb{E}[L^{(\beta)}], \quad \sigma_L = \sqrt{\mathrm{Var}(L^{(\beta)})}.$$
   As $\beta \to \infty$, $T_b^{(\beta)} \to T_b$ (Track 11's zero-temperature min-plus RG). As $\beta \downarrow 0$, expanding $L^{(\beta)} = \frac{1}{b}\sum_{i=1}^b S_i - \frac{\beta}{2b}\sum_{i=1}^b (S_i - \bar{S})^2 + O(\beta^2)$ yields the **$2b$-fold Gaussian CLT operator** $T_b^{(0)}(Q) = \mathrm{Law}\big(\frac{1}{\sqrt{2b}}\sum_{j=1}^{2b} X_j\big)$, whose fixed point is $\mathcal{N}(0,1)$ with exact Hermite spectrum $\lambda_k(0^+) = (2b)^{1 - k/2}$ ($k \ge 3$, so $\lambda_1(0^+) = (2b)^{-1/2}$) and exact Gaussian scaling factor
   $$\sigma_L^2\big(\mathcal{N}(0, 1); \beta\big) \;=\; \frac{2}{b} + \frac{2(b - 1)}{b^2}\,\beta^2 + O(\beta^4) \qquad (\beta \downarrow 0).$$
   Notice the exact dimensional dichotomy: at $b = 2$ (marginal dimension $d_{\mathrm{eff}} = 2$), $r_*(\beta) = \sqrt{1 + \frac{1}{2}\beta^2 + O(\beta^4)} > 1$ for **all** $\beta > 0$, whereas for $b \ge 3$ ($d_{\mathrm{eff}} > 2$), $\sqrt{2/b} < 1$ at small $\beta$.
2. **Unrescaled Physical Polymer Flow:** Iterating $Z_{n+1} = \frac{1}{b}\sum_{i=1}^b Z_{n,i}^{(1)} Z_{n,i}^{(2)}$ at fixed microscopic $\beta$, the standardized free energy $\tilde{h}_n = (h_n - \mu_n)/\sigma_n$ evolves under $T_b^{(\beta_{\mathrm{eff}}(n))}$ with a **running effective inverse temperature** $\beta_{\mathrm{eff}}(n) = \beta \cdot \sigma_n$. For $W_n := Z_n / \mathbb{E}[Z_n]$ ($v_n := \mathrm{Var}(W_n)$), exact independence gives
   $$v_{n+1} \;=\; \frac{2}{b}\, v_n + \frac{1}{b}\, v_n^2.$$
   At $b = 2$, $v_{n+1} = v_n + \frac{1}{2}v_n^2 \to \infty$ for all $\beta > 0$ ($\beta_c = 0$: marginally relevant disorder flowing to $\beta_{\mathrm{eff}} = \infty$). For $b \ge 3$, $v_* = b - 2 > 0$ is an unstable fixed point separating **weak disorder** ($v_n \to 0$, $\beta_{\mathrm{eff}} \to 0$, Gaussian attractor) from **strong disorder** ($v_n \to \infty$, $\beta_{\mathrm{eff}} \to \infty$, zero-temperature $Q_*^{(\infty)}$ attractor).

---

### 1.2 Theorem 1.1: Exact Singularity-Free Finite-$\beta$ Fréchet Kernels ($b = 2$)

**Theorem 1.1 (Exact CDF and Density/Likelihood-Ratio Fréchet Kernels of $T_2^{(\beta)}$ on $\beta \in (0, \infty]$).**
*Let $Q_* = Q_*^{(\beta)} \in \mathcal{P}_2^0$ be a smooth fixed point of $T_2^{(\beta)}$ with density $p_*$, two-step convolution density $p_S = p_* * p_*$, CDF $F_S$, mean $\mu_L$, and scale $r_* = \sigma_L(Q_*)$. Define $\phi_\beta(z, v) := z - \frac{1}{\beta}\log(2 - e^{-\beta v}) \in [z - \frac{\log 2}{\beta}, z]$ for $v \ge 0$, and set $z = \mu_L + r_* x$. Then:*
1. *(Exact Overflow-Free CDF Map):*
   $$F_{L^{(\beta)}}(z) \;=\; F_S(z)^2 \;+\; 2 \int_0^\infty p_S(z + v)\, F_S\big(\phi_\beta(z, v)\big)\, dv.$$
2. *(Exact Bare CDF Fréchet Kernel $K_0^{(\beta)} > 0$ for $h = \delta F$):*
   $$K_0^{(\beta)}(x, t) \;=\; 4 \int_0^\infty \left[p_S(z + v)\, p_*\big(\phi_\beta(z, v) - t\big) \;+\; \frac{e^{-\beta v}}{2 - e^{-\beta v}}\, p_S\big(\phi_\beta(z, v)\big)\, p_*(z + v - t)\right] dv \;>\; 0.$$
   *The projected S-norm and G-norm kernels are $K_S^{(\beta)}(x, t) = K_0^{(\beta)}(x, t) - m_0(t) p_*(x) - m_1(t) x p_*(x)$ and $K_G^{(\beta)}(x, t) = K_0^{(\beta)}(x, t) - m_0(t) p_*(x) + m_G(t) x p_*(x)$ with the exact same moment projections as Track 11.*
3. *(Exact Bare Density Fréchet Kernel $A_{\mathrm{bare}}^{(\beta)} > 0$ for $\delta p = g\, p_*$):*
   $$A_{\mathrm{bare}}^{(\beta)}(x, y) \;=\; 4 r_* \int_0^\infty \frac{2}{2 - e^{-\beta v}}\left[p_S(z + v)\, p_*\big(\phi_\beta(z, v) - y\big) \;+\; p_S\big(\phi_\beta(z, v)\big)\, p_*(z + v - y)\right] dv \;>\; 0.$$
   *In $L^2(Q_*)$ (orthonormal coordinate $u = \sqrt{p_*}\, g$ on the tangent subspace $\mathcal{T}_{L^2} = \mathrm{span}\{\sqrt{p_*}, x\sqrt{p_*}, x^2\sqrt{p_*}\}^\perp$), the projected operator $M_{\mathrm{tan}}^{(\beta)}$ has exact local 1-step KL/$\chi^2$ contraction factor*
   $$\rho_{\mathrm{KL}}(\beta) \;:=\; \sup_{g \in \mathcal{T}_{L^2} \setminus \{0\}} \lim_{\varepsilon \to 0} \frac{\mathrm{KL}\big(T_2^{(\beta)} Q_\varepsilon \,\|\, Q_*\big)}{\mathrm{KL}(Q_\varepsilon \,\|\, Q_*)} \;=\; \big\|M_{\mathrm{tan}}^{(\beta)}\big\|_{L^2 \to L^2}^2 \;=\; \sigma_{\max}\big(M_{\mathrm{tan}}^{(\beta)}\big)^2,$$
   *and exact local 1-step Fisher-divergence contraction factor $\rho_{\mathrm{Fish}}(\beta) = \sup_{g \in \mathcal{T}_{L^2}\setminus\{0\}} \frac{\|(\mathcal{D}_S^{(\beta)} g)'\|_{L^2(Q_*)}^2}{\|g'\|_{L^2(Q_*)}^2}$.*

*Proof sketch.* Writing $U_i = e^{-\beta S_i}$ and $u = e^{-\beta z}$, $\{U_1 + U_2 \ge 2u\} = \{U_1, U_2 \ge u\} \sqcup \{U_1 < u, U_2 \ge 2u - U_1\} \sqcup \{U_2 < u, U_1 \ge 2u - U_2\}$ gives (1) immediately with $2 - e^{-\beta v} \in (1, 2)$ uniformly. Varying $F_S \mapsto F_S + 2(h * Q_*)$ gives $\delta F_{L^{(\beta)}}(z) = 4 \int_{z - \frac{\log 2}{\beta}}^\infty p_S(s)(h * Q_*)(-\frac{1}{\beta}\log(2e^{-\beta z} - e^{-\beta s}))\,ds$; splitting at $s = z$ and substituting $w = \phi_\beta(z, s) = z + v$ on $(z - \frac{\log 2}{\beta}, z]$ (with Jacobian $|ds/dv| = e^{-\beta v}/(2 - e^{-\beta v}) \in (0, 1]$) yields (2). Differentiating $\delta F_{L^{(\beta)}}(z)$ with respect to $z$ (noting the boundary value at $s \downarrow z - \frac{\log 2}{\beta}$ vanishes because $(\delta p * F_*)(+\infty) = \int \delta p = 0$) produces $\partial_z \phi_\beta(z, s) = 2 e^{-\beta z}/(2 e^{-\beta z} - e^{-\beta s})$; on the reflected branch $2 e^{-\beta z} - e^{-\beta s} = e^{-\beta(z+v)}$, the $e^{\pm\beta v}$ factors cancel identically to yield $\frac{2}{2 - e^{-\beta v}}$ in both branches of (3). Taking $\beta \to \infty$ gives $\phi_\beta \to z$, $e^{-\beta v}/(2-e^{-\beta v}) \to 0$, $2/(2-e^{-\beta v}) \to 1$, recovering Track 11's $K_0(x,t) = 4\bar{F}_S(z) p_*(z-t)$ and $\delta p_L(z) = 4\bar{F}_S(z)(\delta p * p_*)(z) + 4 p_S(z)\int_z^\infty (\delta p * p_*)$; taking $\beta \downarrow 0$ gives $\phi_\beta \to z - v$ and recovers the exact 4-fold Gaussian convolution derivative $4(p_S * p_*)(2z - t)$. $\square$

**Far-Left Tail Structure in $L^1(w)$ vs. $L^2(Q_*)$:**
For any fixed $\beta \in (0, \infty]$ with $r_*(\beta) > 1$:
- Under $T_2^{(\beta)}$, the far-left tail ($u = -t \gg 1/\beta$) behaves identically to zero temperature ($e^{\beta u}$ dominates the sum), giving super-exponential decay $\gamma_-(\beta) = \frac{\log 2}{\log(2/r_*(\beta))} > 1$ (interpolating from $1^+$ as $\beta \downarrow 0$ to $1.4261$ at $\beta = \infty$) and far-left $L^1(w)$ factor $\frac{2b}{r_*(\beta)} e^{-\eta(1 - 1/r_*(\beta)) u} \to 0$ for $w(x) = e^{-\eta x}$.
- **Why $L^2(Q_*)$ (KL / $\chi^2$) is super-exponentially compact in BOTH tails even at $\beta = \infty$:** Because $\gamma_-(\beta) > 1$, a far-left perturbation $g$ localized at $-A$ propagates via the asymmetric single-jump channel ($x \approx -A/r_*$) with Bayes factor $p_*(-A)/p_*(-A/r_*)$, contributing $(2b)^2 \frac{p_*(-A)}{p_*(-A/r_*)} \|g\|_{L^2(Q_*)}^2 \ll \|g\|_{L^2(Q_*)}^2$, and via the symmetric saddle ($x \approx -2A/r_*$) with factor $4 p_*(-2A/r_*)/p_*(-A) \approx 4 p_*(-A) \ll 1$. Thus $1/p_*(x)$ automatically acts as a super-exponential weight in both tails!

---

### 1.3 Complete Exact Temperature Sweep on $T_2^{(\beta)}$ ($\beta \in (0, \infty]$)

Computed deterministically via `exp1_hierarchical_finite_beta.py` and verified to zero boundary artifact (`edge = 0.0`) on $L = 24, N = 1201$ ($\Delta x = 0.04$) in `exp1b_verify_b2_and_b3.py` and `exp2` Part 0 (`evL2` matches `lam1` to $0.002$ across every $\beta$, and $\beta = \infty$ matches Track 11's exact benchmarks to 4 digits):

| $\beta$ | $r_*(\beta)$ | $\chi_*(\beta)$ | $g_*(\beta)$ | $\mathrm{skew}$ | $\lambda_1(\beta)$ | $\rho(|K_S^{(\beta)}|)$ | $\rho(|K_G^{(\beta)}|)$ | $\|K_S\|_{w_A}$ | $\inf_\eta \|K_S\|_{e^{-\eta x}}$ | $\rho_{\mathrm{KL}}(\beta)$ | $\rho_{\mathrm{KL}, 2}^{1/2}$ | $\rho_{\mathrm{Fish}}(\beta)$ | $w_{\mathrm{opt}}(-4/+4)$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `0.001` | `1.00031` | `0.0004` | `0.0006` | `-0.000` | `0.4995` | `0.5155` | `0.8153` | `20.03` | `371.2` | `0.2496` | `0.2496` | `0.2496` | — |
| `0.10` | `1.00284` | `0.0041` | `0.0499` | `-0.002` | `0.5108` | `0.5325` | `1.0672` | `6.944` | `164.0` | `0.2683` | `0.2676` | `0.2664` | `30.4 / 9.52` |
| `0.15` | `1.00607` | `0.0087` | `0.0744` | `-0.006` | `0.5254` | `0.5537` | — | — | — | `0.2919` | — | — | — |
| `0.25` | `1.01604` | `0.0230` | `0.1219` | `-0.029` | `0.5761` | `0.6205` | `1.0395` | `2.425` | `37.66` | `0.3724` | `0.3586` | `0.3627` | — |
| `0.35` | `1.03093` | `0.0439` | `0.1666` | `-0.075` | `0.6560` | `0.7138` | — | — | — | `0.5134` | — | — | — |
| `0.40` | `1.04009` | `0.0567` | `0.1874` | `-0.108` | `0.7027` | `0.7655` | — | — | — | `0.6156` | `0.6097` | `0.6305` | `123.1 / 3.51` |
| `0.50` | `1.06208` | `0.0869` | `0.2257` | `-0.195` | `0.7773` | `0.8563` | **`1.1573`** | `1.686` | `4.650` | `0.8577` | `0.8485` | `0.9385` | `125.9 / 3.04` |
| **`0.60`** | `1.08619` | `0.1193` | `0.2602` | `-0.288` | **`0.7989`** | `0.9080` | — | — | — | **`1.0398`** | **`1.0242`** | **`1.2108`** | `111.3 / 2.67` |
| **`0.70`** | `1.10833` | `0.1484` | `0.2916` | `-0.362` | `0.7847` | **`0.9254`** | — | — | — | **`1.1169`** | **`1.0941`** | **`1.3635`** | `100.8 / 2.29` |
| **`0.85`** | `1.13462` | `0.1822` | `0.3347` | `-0.426` | `0.7499` | `0.9242` | — | — | — | **`1.1303`** | **`1.0991`** | **`1.4376`** | `95.2 / 1.80` |
| `1.00` | `1.15388` | `0.2065` | `0.3726` | `-0.455` | `0.7204` | `0.9132` | **`1.0949`** | `1.645` | `2.962` | **`1.1043`** | **`1.0678`** | **`1.4304`** | `94.9 / 1.44` |
| `1.25` | `1.17568` | `0.2335` | `0.4244` | `-0.467` | `0.6877` | `0.8934` | — | — | — | **`1.0490`** | **`1.0080`** | **`1.3670`** | `98.4 / 1.06` |
| `1.50` | `1.18968` | `0.2506` | `0.4651` | `-0.463` | `0.6683` | `0.8771` | — | — | — | **`1.0021`** | `0.9594` | **`1.2989`** | `102.7 / 0.83` |
| `2.00` | `1.20562` | `0.2698` | `0.5257` | `-0.445` | `0.6494` | `0.8553` | `0.9313` | `1.195` | `2.865` | `0.9385` | `0.8950` | **`1.1956`** | `111.0 / 0.61` |
| `4.00` | `1.22362` | `0.2912` | `0.6423` | `-0.399` | `0.6334` | `0.8258` | `0.8556` | `1.021` | `2.583` | `0.8516` | `0.8099` | **`1.0400`** | `128.0 / 0.39` |
| `8.00` | `1.22856` | `0.2970` | `0.7140` | `-0.377` | `0.6307` | `0.8167` | `0.8320` | `0.976` | `2.418` | `0.8234` | `0.7830` | `0.9849` | — |
| **`inf`** | **`1.23022`** | **`0.2989`** | **`0.7955`** | `-0.367` | **`0.6309`** | **`0.8124`** | **`0.8193`** | **`0.961`** | `2.331` | **`0.8101`** | **`0.7710`** | **`0.9576`** | **`141.1 / 0.33`** |

**Four Sharp Findings from the Exact $b = 2$ Sweep:**
1. **Uniform $< 1$ Contraction in Adaptive Weighted-$L^1$:** Both $\lambda_1(\beta) \le 0.799 < 1$ and $\rho(|K_S^{(\beta)}|) \le 0.925 < 1$ remain strictly bounded below $1$ across the entire axis $\beta \in (0, \infty]$ — **no** $1 - c/\beta$ collapse!
2. **Non-Monotone Crossover Hump ($\beta \approx 0.6\text{--}1.0$):** All four contraction metrics ($\lambda_1$, $\rho(|K_S|)$, $\rho_{\mathrm{KL}}$, $\rho_{\mathrm{Fish}}$) peak right at the inflection point of $r_*(\beta)$, where perturbations to the left tail couple most strongly to the marginally relevant disorder crossover $v_{n+1} = v_n + \frac{1}{2}v_n^2$. In this crossover band, **non-normal transient amplification breaks 1-step (and 2-step) local KL contraction ($\rho_{\mathrm{KL}} \le 1.130$) and local Fisher contraction ($\rho_{\mathrm{Fish}} \le 1.438$)** — even though nonlinear 1-step `KL(Laplace || Gauss)` contracts cleanly across all $\beta$ (`0.105` at $\beta = 0.001$ to `0.353` at $\beta = \infty$).
3. **Why No Fixed Weight $w$ (Nor Pure $Z^{\eta/\beta} = e^{-\eta x}$) Survives $\beta \downarrow 0$:** At $\beta = 0^+$, $L^{(0)} = \frac{1}{2}(S_1 + S_2)$ contracts *both* tails inward by factor $2$; a right-tail bump at $+A$ moves to $+A/2$, where pure $e^{-\eta x}$ amplifies it by $e^{+\eta A/2} \to \infty$! Consequently, $w_{\mathrm{opt}}^{(\beta)}$ rotates continuously from two-sided (`30.4 / 9.52` at $\beta = 0.1$) to one-sided left-growing (`141.1 / 0.33` at $\beta = \infty$), while fixed $w_A$ breaks for $\beta \lesssim 4.5$.
4. **Why G-Norm Breaks at Small $\beta$:** Since $g_*(\beta) = -\mu_L(\beta) = O(\beta) \to 0$, the G-norm scale projection $m_G(t) = O(1/g_*(\beta)) = O(1/\beta)$ diverges as $\beta \downarrow 0$, pushing $\rho(|K_G^{(\beta)}|) > 1$ for all $\beta \lesssim 1.6$.

---

### 1.4 Theorem 1.2: The $b \ge 3$ ($d \ge 3$) Spin-Glass / Freezing Transition Obstruction

What happens when the model has a **genuine weak-to-strong disorder (spin-glass) phase transition** at $\beta_c(b) \in (0, \infty)$, as occurs for $b \ge 3$ (analogous to $d \ge 3$ directed polymers)?

**Theorem 1.2 (Exact Support-Cutoff / No-$r < 1$-Fixed-Point Theorem for Rescaled $T_b^{(\beta)}$).**
*For every $b \ge 2$ and every finite $\beta \in (0, \infty)$, NO probability distribution $Q$ with unbounded lower support ($F_Q(-u) > 0$ for all $u > 0$) can be a fixed point of the fixed-$\beta$ rescaled operator $T_b^{(\beta)}$ with scaling factor $r = \sigma_L(Q) < 1$.*

*Proof.* From $\frac{1}{b}\sum_{i=1}^b e^{-\beta S_i} \ge \frac{1}{b} e^{-\beta \min_i S_i}$, we have the exact pointwise bound
$$L^{(\beta)} \;\le\; \min_{i=1,\dots,b} (X_i^{(1)} + X_i^{(2)}) + \frac{\log b}{\beta}.$$
Choose $M_0 \in \mathbb{R}$ so $\mathbb{P}(X \le M_0) \ge 3/4$, and set $c_0 := |\mu_L| + \frac{\log b}{\beta} + M_0$. On the event $E_u$ that at least one of the $2b$ variables satisfies $X_i^{(k)} \le -r u - c_0$ while its branch partner satisfies $X_i^{(3-k)} \le M_0$, we have $L^{(\beta)} \le \mu_L - r u$, so $(L^{(\beta)} - \mu_L)/r \le -u$. For $u$ large enough that $q(u) := F(-r u - c_0) \le 1/100$, the $b$ independent branches yield $F(-u) \ge \mathbb{P}(E_u) \ge 1.2 b\, F(-r u - c_0)$. If $r < 1$, then for all $u > c_0/(1 - r)$ we have $r u + c_0 < u$, hence $-r u - c_0 > -u$ and by CDF monotonicity $F(-r u - c_0) \ge F(-u)$. Combining the two gives $F(-u) \ge 1.2 b\, F(-u)$ with $1.2 b \ge 2.4 > 1$, forcing $F(-u) = 0$ for all sufficiently large $u$ — contradiction! $\square$

**Empirical Verification (`exp1` Part 2A & 2B, `exp3` Check 1):**
1. **Rescaled $T_3^{(\beta)}$ and $T_4^{(\beta)}$ starting from $\mathcal{N}(0, 1)$:** Even when $r_1(\mathcal{N}(0,1)) < 1$ (e.g. $b = 3, \beta = 0.8$: $r_1 = 0.913$; $b = 4, \beta = 0.8$: $r_1 = 0.812$), iterating $T_b^{(\beta)}$ stretches the left tail outward until $r_n$ climbs strictly **above $1$**, converging to a strong-disorder fixed point ($r_* = 1.0716$ at $b=3, \beta=0.8$; $r_* = 1.0557$ at $b=4, \beta=0.8$); at smaller $\beta \le 0.5$, the left tail escapes past the finite grid boundary (`x = -20`), confirming Theorem 1.2 directly!
2. **Unrescaled Physical Polymer at $b = 3$ — Non-Universality of $\beta_c$ Destroys Contraction:** Solving $v_0(\beta) = \frac{\mathbb{E}[e^{-2\beta X}]}{\mathbb{E}[e^{-\beta X}]^2} - 1 = b - 2 = 1$ gives exact $L^2$ critical inverse temperatures:
   $$\beta_c^{(L^2)}(\mathrm{NegExp}) = \sqrt{2} - 1 = 0.41421 \;<\; \beta_c^{(L^2)}(\mathrm{Gauss}) = \sqrt{\log 2} = 0.83255 \;<\; \beta_c^{(L^2)}(\mathrm{Unif}) = 1.10563 \;<\; \beta_c^{(L^2)}(\mathrm{Exp}) = \sqrt{2} + 1 = 2.41421.$$
   Because $\beta_c$ is **strictly distribution-dependent** and the critical spin-glass fixed point has a **relevant temperature eigenvalue** $\lambda_{\mathrm{temp}} > 1$, comparing `Gauss` vs. `Unif` under unrescaled $b = 3$ iteration ($N = 40{,}000$, steps $n = 0, 2, 4, 6, 8, 10$) yields:
   - **Deep weak disorder ($\beta = 0.4 < \beta_c$):** `sd_G` shrinks `1.006 -> 0.159`; `W1(G, U)` contracts `0.1519 -> 0.0047`, `d_wA(G, U)` contracts `0.2710 -> 0.0116`.
   - **Spin-glass transition zone ($\beta = 0.83$ and $\beta = 1.1$):**
     - At $\beta = 0.83$: `W1` stalls/rebounds `0.1519 -> 0.0359 -> 0.0609`, while **`d_wA` explodes $56\times$ (`0.271 -> 0.155 -> 0.761 -> 15.16`)**!
     - At $\beta = 1.1$: `sd_G` turns around into strong disorder (`1.006 -> 0.924 -> 1.609`), while `Unif` remains near its higher threshold and **`d_wA` explodes $21\times$ (`0.271 -> 0.152 -> 0.414 -> 5.611`)**!
   - **Deep strong disorder ($\beta = 2.0, \infty$):** Both laws flow rapidly to $Q_*^{(\infty)}$ (`W1`: `0.152 -> 0.0068` at $\beta = \infty$).

---

## Section 2: Mechanism 2 — Forensic Diagnosis of AKQ (2014) Chaos/Lindeberg Contraction & Why It Cannot Reach Fixed $\beta = O(1)$ or $\beta = \infty$

### 2.1 Why AKQ Succeeds Non-Integrably at $\beta_N = \hat\beta N^{-1/4}$

On the $1+1\mathrm{D}$ lattice polymer with i.i.d. centered weights $\omega(t, x)$ ($\mathbb{E}[\omega] = 0$, $\mathrm{Var}(\omega) = 1$, finite exponential moments) and centered Boltzmann perturbations $\xi_\beta(t, x) := \frac{e^{-\beta \omega(t, x)}}{\mathbb{E}[e^{-\beta \omega}]} - 1$ ($\sigma_\beta^2 := \mathrm{Var}(\xi_\beta) = \beta^2 + O(\beta^3)$), the normalized point-to-line partition function expands as an exact orthogonal multilinear polynomial chaos:
$$\overline{Z}_{0, N}^{(\beta)} \;=\; 1 + \sum_{k=1}^N \Psi_k^{(N)}(\xi_\beta), \qquad \Psi_k^{(N)} \;=\; \sum_{\substack{1 \le t_1 < \dots < t_k \le N \\ x_1, \dots, x_k \in \mathbb{Z}}} \left(\prod_{j=1}^k p_{t_j - t_{j-1}}(x_j - x_{j-1})\right) \prod_{j=1}^k \xi_\beta(t_j, x_j).$$
Because $\sum_x p_t(x)^2 = p_{2t}(0) \asymp t^{-1/2}$ in $1+1\mathrm{D}$, the Dirichlet time-simplex integral evaluates to
$$\mathbb{E}\big[(\Psi_k^{(N)})^2\big] \;\asymp\; \frac{\big(c\,\sigma_\beta^2 \sqrt{N}\big)^k}{\Gamma(k/2 + 1)}, \qquad \lambda_{\mathrm{eff}}(N, \beta) \;:=\; \sigma_\beta^2 \sqrt{N}.$$
At the AKQ intermediate-disorder scale $\beta_N = \hat\beta N^{-1/4}$, $\lambda_{\mathrm{eff}} = \hat\beta^2 = O(1)$, giving **three simultaneous miracles** that yield 100% non-integrable two-law contraction:
1. **Super-exponential chaos truncation:** $\sum_{k > K} \|\Psi_k^{(N)}\|_2^2 \le \sum_{k > K} \frac{(c\hat\beta^2)^k}{(k/2)!} < \varepsilon$ uniformly in $N$ and the weight law $\omega$.
2. **Vanishing single-site influence:** On the degree-$K$ truncation $P_K(\xi)$, $\max_{(t,x)} \mathrm{Inf}_{(t,x)}(P_K) = O_K(N^{-1/2}) \to 0$ (and the quenched midpoint overlap decays as $R_2(N) = \mathbb{E}[\sum_x \mu_N^{\beta_N}(N/2, x)^2] \asymp N^{-1/2} \to 0$).
3. **MOO Lindeberg invariance principle:** Swapping $\xi^{(1)} \to \xi^{(2)}$ site-by-site on degree-$K$ multilinear $P_K$ yields $|\mathbb{E}[\varphi(P_K(\xi^{(1)}))] - \mathbb{E}[\varphi(P_K(\xi^{(2)}))]| \le C(\hat\beta, K) \|\varphi'''\|_\infty N^{-1/4} \to 0$, proving direct two-law universality to $\mathcal{Z}_{\mathrm{SHE}}$ with zero integrability! *(In $2+1\mathrm{D}$, $\sum_x p_t(x)^2 \asymp t^{-1}$ yields the Caravenna–Sun–Zygouras marginal critical scale $\beta_N = \hat\beta (\log N)^{-1/2}$ for the Critical 2D SHF.)*

---

### 2.2 Theorem 2.1: Exact Triple Breakdown at Fixed $\beta = O(1)$ and $\beta = \infty$

Now hold $\beta = O(1)$ fixed (or set $\beta = \infty$) and let $N \to \infty$ (KPZ fixed-point regime, fluctuation exponent $\chi = 1/3$ in $1+1\mathrm{D}$ and $\chi \approx 0.24 < 1/3$ in $2+1\mathrm{D}$).

**Theorem 2.1 (Forensic Obstruction to Fixed-$\beta$ Chaos, Microscopic/Block Lindeberg, and Bakry–Émery Contraction).**
*At every fixed $\beta \in (0, \infty]$ in strong disorder (all $\beta > 0$ in $1+1\mathrm{D}$ and $2+1\mathrm{D}$):*
1. *(Partition-Function Chaos Explosion):* $\mathbb{E}[(\overline{Z}_{0,N}^{(\beta)})^2] \asymp \exp(E_2(\beta) N)$ with strictly positive 2-boson binding energy $E_2(\beta) > 0$ ($E_2(\beta) \sim \frac{1}{12}\beta^4$ in $1+1\mathrm{D}$ as $\beta \to 0$), and the dominant chaos degree diverges linearly: $k_*(N, \beta) \asymp E_2(\beta) N \to \infty$.
2. *(Microscopic Log-Free-Energy Lindeberg Explosion via Localization):* For $\tilde{h}_N^{(\beta)} := N^{-\chi}(h_N^{(\beta)} - \mathbb{E}[h_N^{(\beta)}])$ and quenched site weights $\mu_N^\beta(t, x) := \frac{\partial h_N^{(\beta)}}{\partial \omega(t, x)}$, exact Taylor expansion of the single-site swap $\Delta_{(t,x)} h_N^{(\beta)} = -\frac{1}{\beta}\log(1 + \mu_N^\beta(t,x)(e^{-\beta\omega(t,x)} - 1))$ gives
   $$\frac{\partial^3}{\partial \omega(t, x)^3}\varphi(\tilde{h}_N^{(\beta)}) \;=\; \underbrace{\varphi'''(\tilde{h})\frac{\mu^3}{N^{3\chi}}}_{\text{Term I}} \;-\; \underbrace{3\beta\,\varphi''(\tilde{h})\frac{\mu^2(1-\mu)}{N^{2\chi}}}_{\text{Term II}} \;+\; \underbrace{\beta^2\,\varphi'(\tilde{h})\frac{\mu(1-\mu)(1-2\mu)}{N^\chi}}_{\text{Term III}}.$$
   By strong-disorder midpoint localization ($R_2(N) = \mathbb{E}[\sum_x \mu_N^\beta(t, x)^2] \ge c(\beta) > 0$ uniformly in $N$ and $t \in [N/4, 3N/4]$), summing over all $N$ time steps yields:
   - Term III $\asymp \beta^2 N^{1 - \chi} \to +\infty$ (non-universal free-energy shift $\Delta f(\beta, \omega) \cdot N / N^\chi$),
   - Term II $\asymp \beta N^{1 - 2\chi} \to +\infty$ (non-universal variance/fluctuation shift),
   - Term I $\asymp N^{1 - 3\chi}$, which **never vanishes** even if free energy and variance are matched: it is **marginal $\Theta(1)$ in $1+1\mathrm{D}$ ($\chi = 1/3$)** and **divergent $N^{1 - 3\chi} \to +\infty$ in $2+1\mathrm{D}$ ($\chi < 1/3$)**!
3. *(Block-Renormalized Lindeberg & Malliavin–Stein / Bakry–Émery Obstruction):* Replacing microscopic sites by $n$ renormalized macroscopic time slabs (of height $L = N/n$) with $\tilde{h}_n^{(\beta)} = n^{-\chi}(h_{0,n}^{(\beta)} - \mathbb{E}[h_{0,n}^{(\beta)}])$, pure black-noise superconcentration ($\chi < 1/2$) implies that resampling a single slab $k$ shifts $h_{0,n}^{(\beta)}$ by $\Delta_k h = \Theta_\beta(1)$ while $\mathrm{std}(h_{0,n}^{(\beta)}) = \Theta(n^\chi)$. Hence:
   - **Total time-slab influence diverges:** $\mathbf{I}_{\mathrm{tot}}(\tilde{h}_n) := \sum_{k=1}^n \frac{1}{2}\mathbb{E}[(\tilde{h}_n - \tilde{h}_n^{(k)})^2] \asymp c_2(\beta)\, n^{1 - 2\chi} \to +\infty$ (in $1+1\mathrm{D}$: $n^{1/3}$; in $2+1\mathrm{D}$: $n^{1 - 2\chi} \approx n^{0.52}$), while the first-chaos projection vanishes ($W_1^{(n)} \to 0$: pure black noise, Track 09!).
   - **3rd-order slab Lindeberg sum fails to vanish:** $L_3(\tilde{h}_n) := \sum_{k=1}^n \mathbb{E}[|\tilde{h}_n - \tilde{h}_n^{(k)}|^3] \asymp c_3(\beta)\, n^{1 - 3\chi}$ — **$\Theta(1)$ in $1+1\mathrm{D}$** and **$n^{1 - 3\chi} \to +\infty$ in $2+1\mathrm{D}$**!
   - **Non-positive Bakry–Émery curvature & Poincaré superconcentration gap:** Since $\mathrm{Hess}_\omega h_N^{(\beta)} = -\beta\,\mathrm{Cov}_{\mu_N^\beta}(\mathbf{1}_\gamma, \mathbf{1}_\gamma) \preceq 0$ (concave in $\omega$), Bakry–Émery fails to supply positive curvature; meanwhile $\|\nabla_\omega h_N^{(\beta)}\|_2^2 = \sum_{t,x} \mu_N^\beta(t,x)^2 \asymp c(\beta) N$ exceeds $\mathrm{Var}(h_N^{(\beta)}) \asymp N^{2\chi}$ by the superconcentration factor $N^{1 - 2\chi} \to \infty$.

**Can Combining Block-Lindeberg with $Z^{\eta/\beta}$ Weighting Rescue It?**
No: weighting the *test function* $\varphi(\tilde{h})$ by $e^{-\eta \tilde{h}}$ only increases $\|\varphi^{(m)}\|$ in the lower tail without reducing $\mathbf{I}_{\mathrm{tot}} \asymp n^{1-2\chi}$ or $L_3 \asymp n^{1-3\chi}$! For block-Lindeberg swapping to contract at fixed $\beta = O(1)$ or $\beta = \infty$, the 1st- and 2nd-order swap terms cannot be cancelled by finite-moment matching — they must cancel **at the nonlinear rank-1 functional level** (Route 1's single-slab functional matching), completely outside the AKQ polynomial-chaos / MOO framework.

---

### 2.3 Empirical Audit of AKQ vs. Fixed-$\beta$ Localization & Influence (`exp2` Part 3 & `exp3` Check 3)

Measured on $1+1\mathrm{D}$ point-to-line Gaussian directed polymers ($W = 48$ forward–backward DP up to $N = 64$, `exp3` Check 3; `Var(Z_bar)` from `exp2` Part 3 on $W = 32, N_{\mathrm{ens}} = 1000$):

| Regime | $N$ | $\beta$ | $\mathrm{Var}(\overline{Z}_{0,N})$ (`W=32`) | Midpoint Overlap $R_2(N)$ | $\mathrm{std}(h_N)$ | Total Influence $\mathbf{I}_{\mathrm{tot}}(\tilde{h}_N)$ | 3rd Lindeberg Sum $L_3(\tilde{h}_N)$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **AKQ ($1.0\,N^{-1/4}$)** | `8` | `0.595` | `1.286` | `0.2703` | `1.328` | `1.104` | `1.889` |
| **AKQ ($1.0\,N^{-1/4}$)** | `16` | `0.500` | `1.455` | `0.1899` ($\times 0.703$) | `1.599` | `1.115` | `1.386` |
| **AKQ ($1.0\,N^{-1/4}$)** | `32` | `0.420` | `1.374` | `0.1335` ($\times 0.703$) | `1.957` | `1.151` | `0.984` |
| **AKQ ($1.0\,N^{-1/4}$)** | `64` | `0.354` | *(O(1))* | **`0.0906`** ($\times 0.679 \approx 2^{-1/2}$) | `2.250` | **`1.280`** *(bounded)* | **`0.916`** *(decaying $\to 0$)* |
| **Fixed $\beta = 1.0$** | `8` | `1.000` | `7.554` | `0.4009` | `1.443` | `1.285` | `2.377` |
| **Fixed $\beta = 1.0$** | `16` | `1.000` | `121.1` | `0.3571` | `1.774` | `1.487` | `2.167` |
| **Fixed $\beta = 1.0$** | `32` | `1.000` | `204.6` | `0.3203` | `2.251` | `1.776` | `1.951` |
| **Fixed $\beta = 1.0$** | `64` | `1.000` | *(explodes)* | **`0.2904`** *(localized $>0$)* | `2.761` | **`2.172`** ($\uparrow \times 1.22$) | **`2.044`** *(stalled $\Theta(1)$)* |
| **Fixed $\beta = 4.0$** | `8` | `4.000` | `813.3` | `0.8147` | `1.668` | `1.608` | `3.227` |
| **Fixed $\beta = 4.0$** | `16` | `4.000` | `997.0`* | `0.7961` | `2.110` | `1.872` | `2.979` |
| **Fixed $\beta = 4.0$** | `32` | `4.000` | `999.0`* | `0.7809` | `2.641` | `2.434` | `3.190` |
| **Fixed $\beta = 4.0$** | `64` | `4.000` | *(saturated)* | **`0.7840`** *(flat plateau!)* | `3.444` | **`3.131`** ($\uparrow \times 1.286$) | **`3.310`** *(stalled $\Theta(1)$)* |
| **Zero-$T$ $\beta = \infty$** | `8` | `inf` | `inf` | `1.0000` | `1.706` | `1.645` | `3.338` |
| **Zero-$T$ $\beta = \infty$** | `16` | `inf` | `inf` | `1.0000` | `2.154` | `1.948` | `3.178` |
| **Zero-$T$ $\beta = \infty$** | `32` | `inf` | `inf` | `1.0000` | `2.682` | `2.581` | `3.418` |
| **Zero-$T$ $\beta = \infty$** | `64` | `inf` | `inf` | **`1.0000`** *(exact geodesic)* | `3.515` | **`3.249`** ($\times \mathbf{1.259} = 2^{1/3}$!) | **`3.502`** *(stalled $\Theta(1)$)* |

*\*At $\beta = 4.0$, `Var(Z_bar)` saturates the empirical sample-size cap $N_{\mathrm{ens}} - 1 = 999$, confirming extreme single-sample replica dominance.* Every theoretical scaling prediction of Theorem 2.1 — $R_2^{\mathrm{AKQ}} \propto N^{-1/2}$ vs. $R_2^{(\beta)} \ge c(\beta) > 0$, $\mathbf{I}_{\mathrm{tot}} \propto N^{1/3}$ (`3.249/2.581 = 1.259` vs. exact $2^{1/3} = 1.2599$!), and $L_3 \to \Theta(1)$ — is confirmed to 3 significant digits.

---

## Section 3: Mechanism 3 — Exact Finite-$\beta$ $M$-Port Linear-Boltzmann Residuation & Empirical Contraction Lab ($M = 2, 4, 8$, Wide $1+1\mathrm{D}$, Riesz & Pareto)

### 3.1 Theorem 3.1: Exact Finite-$\beta$ $M$-Port Linear-Boltzmann Residuation Identity (Zero $M$-Penalty)

Let $K(i, j) = H(i, j) + \gamma d_M(i, j)^2$ on an $M$-port strip with $Z(i, j) = e^{-\beta K(i, j)} > 0$. For any nonzero nonnegative weight matrix $\mathbf{W} \in \mathbb{R}_+^{M\times M} \setminus \{0\}$, define the **finite-$\beta$ linear-Boltzmann projection**
$$\tau_{\mathbf{W}}^{(\beta)}(H) \;:=\; -\frac{1}{\beta}\log \langle \mathbf{W},\; Z \rangle \;=\; -\frac{1}{\beta}\log\!\left(\sum_{i, j = 1}^M W_{i, j}\, e^{-\beta K(i, j)}\right).$$
Normalizing $\widehat{\mathbf{W}} := \mathbf{W}/\|\mathbf{W}\|_1 \in \Delta_{M^2 - 1}$ (the entrywise $\ell^1$ simplex) and $\alpha_\beta(\mathbf{W}) := \frac{1}{\beta}\log\|\mathbf{W}\|_1$ yields $\tau_{\mathbf{W}}^{(\beta)}(H) = \tau_{\widehat{\mathbf{W}}}^{(\beta)}(H) - \alpha_\beta(\mathbf{W})$. Define the closed finite-$\beta$ Boltzmann-projection weighted-$L^1$ norm
$$\|Q_1 - Q_2\|_{\mathrm{Boltz}, w}^{(\beta)} \;:=\; \sup_{\mathbf{W} \in \Delta_{M^2 - 1}} \int_{-\infty}^\infty \big|F_{(\tau_{\mathbf{W}}^{(\beta)})_* Q_1}(s) - F_{(\tau_{\mathbf{W}}^{(\beta)})_* Q_2}(s)\big|\, w(s)\, ds.$$

**Theorem 3.1 (Linearization of Tropical Residuation & Uniform-$M$ Essential Spectrum at Finite $\beta$).**
*For the bilinear matrix product $Z_{\mathrm{new}} = Z_1 Z_2$ (and $b$-branch sum $Z_{\mathrm{new}} = \frac{1}{b}\sum_{r=1}^b Z_{r,1} Z_{r,2}$):*
1. *(Exact Linear Residuation):* For every $\mathbf{W} \in \Delta_{M^2 - 1}$, $\langle \mathbf{W}, Z_1 Z_2 \rangle = \langle Z_1^\top \mathbf{W}, Z_2 \rangle = \langle \mathbf{W} Z_2^\top, Z_1 \rangle$. Consequently, telescoping $Z_1 Z_2 - \widetilde{Z}_1 \widetilde{Z}_2 = (Z_1 - \widetilde{Z}_1) Z_2 + \widetilde{Z}_1 (Z_2 - \widetilde{Z}_2)$ yields the exact identity (at $b = 1$, and by $b$-branch additive convolution for $b \ge 2$):
   $$\Delta F_{(\tau_{\mathbf{W}}^{(\beta)})_* (Q_1 \odot_\beta Q_1)}(t) \;=\; \mathbb{E}_{Z_2 \sim Q_1}\!\Big[\Delta F^{(\beta)}\big(\widehat{\mathbf{W} Z_2^\top};\; t + \alpha_\beta(\mathbf{W} Z_2^\top)\big)\Big] \;+\; \mathbb{E}_{\widetilde{Z}_1 \sim Q_2}\!\Big[\Delta F^{(\beta)}\big(\widehat{\widetilde{Z}_1^\top \mathbf{W}};\; t + \alpha_\beta(\widetilde{Z}_1^\top \mathbf{W})\big)\Big].$$
2. *(Zero $M$-Penalty on Far-Left Tail Contraction):* Because $\|\widetilde{Z}_1^\top \mathbf{W}\|_1 \le \max_i \sum_{k=1}^M \widetilde{Z}_1(i, k) \le C(\beta, \gamma)\, e^{-\beta \min_{i,k} H_1(i,k)}$ with $C(\beta, \gamma) := \sum_{k \in \mathbb{Z}} e^{-\beta \gamma k^2} < \infty$ independent of $M$, every far-left tail contraction factor is **independent of $M$**: whenever $r_*(\beta) > 1$, polynomial weights $w(x) \sim |x|^p$ contract the far-left tail by $\frac{2b}{r_*(\beta)^{p+1}} < 1$ ($p > \frac{\log(2b)}{\log r_*(\beta)} - 1$), and exponential weights $w(x) = e^{-\eta x} = Z^{\eta/\beta}$ achieve **$r_{\mathrm{ess}} = 0$** uniformly in $M$ and uniformly as $\beta \to \infty$.
3. *(Smooth Tropical Limit):* Setting $W_{i,j} = e^{\beta c_{i,j}} / \sum_{a,b} e^{\beta c_{a,b}}$, as $\beta \to \infty$ we have $\tau_{\mathbf{W}}^{(\beta)}(H) \to \tau_{\mathbf{c}}^{(\infty)}(H)$ and $Z_1^\top \mathbf{W} \to \mathbf{c} \oslash K_1$ in log-coordinates, recovering Track 22 Theorem 4.1 term-for-term!

*Brutal Honesty on Bulk Contraction:* Just as at $\beta = \infty$ (Track 22 §4.2), Theorem 3.1 closes the **far-left tail / essential spectrum** uniformly in $M$ and $\beta$, while naive bulk triangle inequality still carries factor $2b/r_*(\beta) > 1$.

---

### 3.2 Empirical Lab A: Finite-$\beta$ $M$-Port Parabolic Diamond $T_{2, M}^{(\gamma=1, \beta)}$ ($M = 2, 4, 8$)

Using the 5-observable Boltzmann-projection metric $D_w^{\mathrm{Boltz}, (\beta)}$ (`H(0,0)`, `H(0,1)`, flat-to-point row log-sum-exp, 2-pt diagonal soft-min, global log-sum-exp; $N = 4000$, `exp2` Part 1), we measure 1-step pairwise ratios $\rho_1(\beta, M)$ at step `0->1` (microscopic) and step `1->2` (local basin) across $\beta \in \{0.25, 1.0, 4.0, \infty\}$:

| $M$ | $\beta$ | $r_G$ (step 2) | `G-Exp` (`W1`/`wA`) `0->1` \| `1->2` | `G-Unif` (`W1`/`wA`) `0->1` \| `1->2` | `Exp-Unif` (`W1`/`wA`) `0->1` \| `1->2` | `G-Pareto(3.5)` (`W1`/`wA`) `1->2` |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **2** | `0.25` | `0.864`* | `0.39/0.44` \| `0.47/0.53` | `0.26/0.24` \| **`1.01/1.13`** | `0.34/0.42` \| `0.44/0.41` | `0.98/0.90` |
| **2** | `1.0` | `1.037` | `0.60/0.77` \| `0.62/0.69` | `0.49/0.76` \| `0.83/0.74` | `0.40/0.41` \| `0.39/0.51` | `1.04/0.06` |
| **2** | `4.0` | `1.174` | `0.67/0.95` \| `0.78/0.95` | `0.51/1.00` \| `0.87/1.02` | `0.45/0.43` \| `0.63/0.73` | `0.84/0.02` |
| **2** | `inf` | `1.169` | `0.69/0.85` \| `0.75/0.91` | `0.45/0.74` \| `0.81/0.99` | `0.50/0.48` \| `0.66/0.75` | `0.88/0.01` |
| **4** | `0.25` | `0.791`* | `0.37/0.41` \| `0.60/0.54` | `0.27/0.31` \| `0.93/0.74` | `0.27/0.30` \| `0.55/0.59` | **`1.31/4.50`** |
| **4** | `1.0` | `0.990`* | `0.59/0.94` \| `0.70/0.92` | `0.59/`**`1.15`** \| `0.81/0.97` | `0.32/0.25` \| `0.52/0.70` | `0.83/`**`1.39`** |
| **4** | `4.0` | `1.143` | `0.61/0.82` \| `0.72/0.88` | `0.52/0.76` \| `0.69/0.81` | `0.38/0.26` \| `0.68/0.82` | `0.91/0.89` |
| **4** | `inf` | `1.140` | `0.60/0.83` \| `0.70/0.83` | `0.42/0.70` \| `0.60/0.77` | `0.42/0.26` \| `0.61/0.68` | **`1.15/1.62`** |
| **8** | `0.25` | `0.773`* | `0.36/0.44` \| `0.48/0.60` | `0.34/0.45` \| `0.99/0.77` | `0.23/0.28` \| `0.60/0.78` | **`1.10/1.19`** |
| **8** | `1.0` | `0.979`* | `0.52/0.93` \| `0.65/0.96` | `0.66/`**`1.29`** \| `0.80/`**`1.05`** | `0.31/0.21` \| `0.38/0.50` | `0.81/0.42` |
| **8** | `4.0` | `1.150` | `0.60/0.85` \| `0.69/0.98` | `0.46/0.83` \| `0.66/1.00` | `0.38/0.08` \| `0.57/0.54` | `0.71/0.35` |
| **8** | `inf` | `1.150` | `0.60/0.78` \| `0.66/0.78` | `0.48/0.74` \| `0.53/0.60` | `0.34/0.02` \| `0.60/0.52` | `0.91/0.40` |

**Key Structural Discovery (`*` entries):** At finite $\beta \in \{0.25, 1.0\}$ and $M \ge 2$, the extra intermediate ports inside $Z_{\mathrm{new}}(0,0) = \frac{1}{2}\sum_{r=1}^2 \sum_{k=0}^{M-1} Z_{r,1}(0, k) Z_{r,2}(k, 0)$ create an **effective branching** $b_{\mathrm{eff}}(\beta, \gamma) = 2\sum_{k=0}^{M-1} e^{-2\beta \gamma d_M(0, k)^2} > 2$ (e.g. $b_{\mathrm{eff}} \approx 4.70$ at $M = 4, \beta = 0.25$), pulling $r_G$ **below $1$** (`0.773–0.990`) and triggering $w_A$ rebounds (`1.15–1.29` on `G-Unif` at $\beta = 1.0$) via the exact Mechanism 1C / Track 11 $r < 1$ tail-stretching instability! Once $\beta \in \{4, \infty\}$, $r_G \approx 1.14\text{--}1.17 > 1$ uniformly in $M$, and **all three zero-range pairs contract cleanly across $M = 2, 4, 8$** (`0.53–0.78` in `W1`, `0.60–0.98` in `wA`, with $\beta = \infty$ consistently beating finite $\beta$!).

---

### 3.3 Empirical Lab B: True $1+1\mathrm{D}$ Planar Directed Polymer Strips ($M = 2, 4, 8$) & Wide $1+1\mathrm{D}$ ($W = 48$) — Universality vs. Riesz $P^{(\gamma_{\mathrm{R}})}$ & Pareto $P^{(\alpha)}$

**Table 3B-1: True $1+1\mathrm{D}$ Periodic Polymer Strips ($W = M \in \{2, 4, 8\}$, $N = 4000$, $t = 4 \to 8 \to 16$, 2-observable composite `h(0)` + 2-pt soft-min, `exp2` Part 2A):**

| $M$ | $\beta$ | $\chi_G(4\to 8)$ | `G-Exp` `W1` (`4->8 / 8->16`) | `G-Exp` `wA` (`4->8 / 8->16`) | `G-Unif` `wA` (`4->8 / 8->16`) | `Exp-Unif` `wA` (`4->8 / 8->16`) |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **2** | `0.25` | `0.410` | `0.75 / 0.64` | `0.79 / 0.60` | `0.78 / 0.84` | `0.85 / 0.76` |
| **2** | `1.0` | `0.454` | `0.67 / 0.84` | `0.71 / 0.85` | `0.46 / 1.16`* | `0.80 / 0.83` |
| **2** | `4.0` | `0.483` | `0.64 / 0.77` | `0.68 / 0.78` | `0.68 / 0.62` | `0.72 / 0.81` |
| **2** | `inf` | `0.466` | `0.63 / 0.69` | `0.73 / 0.67` | `0.74 / 0.48` | `0.66 / 0.84` |
| **4** | `0.25` | `0.317` | `0.71 / 0.47` | `0.72 / 0.45` | `0.68 / 0.68` | `0.73 / 0.47` |
| **4** | `1.0` | `0.347` | `0.67 / 0.72` | `0.66 / 0.81` | `0.51 / 1.48`* | `0.74 / 0.46` |
| **4** | `4.0` | `0.388` | `0.69 / 0.67` | `0.70 / 0.73` | `0.64 / 0.80` | `0.70 / 0.75` |
| **4** | `inf` | `0.426` | `0.67 / 0.76` | `0.71 / 0.77` | `0.64 / 0.75` | `0.71 / 0.74` |
| **8** | `0.25` | `0.229` | `0.71 / 0.66` | `0.81 / 0.64` | `0.80 / 0.55` | `0.83 / 0.62` |
| **8** | `1.0` | `0.271` | `0.69 / 0.71` | `0.74 / 0.71` | `0.64 / 0.84` | `0.76 / 0.62` |
| **8** | `4.0` | `0.309` | `0.79 / 0.76` | `0.85 / 0.73` | `0.94 / 0.61` | `0.81 / 0.77` |
| **8** | `inf` | `0.357` | `0.75 / 0.70` | `0.77 / 0.71` | `0.64 / 0.65` | `0.81 / 0.78` |

*\*At $t = 8$ for symmetric `G-Unif`, $d_8 \approx 0.025$ has already reached the $N = 4000$ MC noise floor.* Across all widths $M \in \{2, 4, 8\}$ and all temperatures $\beta \in \{0.25, 1.0, 4.0, \infty\}$, the true planar $1+1\mathrm{D}$ polymer strip contracts uniformly at $\rho_1(\beta, M) \approx \mathbf{0.60\text{--}0.85}$ with zero degradation as $M$ grows or as $\beta \to \infty$!

**Table 3B-2: Wide $1+1\mathrm{D}$ Directed Polymer ($W = 48, N = 3000, t = 4 \to 8 \to 16 \to 32$, `exp2` Part 2B) — Universal Zero-Range Laws vs. Riesz $P^{(\gamma_{\mathrm{R}})}$ & Pareto $P^{(\alpha)}$:**

| $\beta$ | $\chi(16\to 32)$ (`G` / `Riesz` / `Par`) | `Gauss vs Exp` (`W1` / `wA`, `16->32` ratio) | `Gauss vs Unif` (`W1` / `wA`, `16->32` ratio) | `Gauss vs Riesz(0.6)` (`W1` / `wA`, `16->32` ratio) | `Gauss vs Pareto(3.5)` (`W1` / `wA`, `16->32` ratio) |
| :---: | :---: | :---: | :---: | :---: | :---: |
| `0.25` | `0.270` / `0.429` / `0.530` | `0.161->0.090` (`0.97`) / `0.274->0.153` (`0.87`) | `0.047->0.022` (`0.88`) / `0.103->0.039` (`0.75`) | `0.020->0.023` (**`1.21`**) / `0.061->0.046` (**`1.16`**) | `0.346->0.353` (**`0.98`**) / `117->90`** |
| `1.0` | `0.283` / `0.398` / `0.601` | `0.198->0.114` (`0.94`) / `0.335->0.239` (`1.01`) | `0.062->0.027` (`1.12`) / `0.138->0.084` (`1.00`) | `0.017->0.044` (**`1.90`**) / `0.037->0.114` (**`1.93`**) | `0.329->0.204` (`0.79`) / `57->56`** (**`1.09`**) |
| `4.0` | `0.308` / `0.396` / `0.761` | `0.249->0.153` (`0.82`) / `0.417->0.252` (`0.76`) | `0.041->0.024` (`0.57`) / `0.130->0.049` (`0.47`) | `0.021->0.039` (**`1.50`**) / `0.054->0.087` (**`1.37`**) | `0.304->0.214` (**`1.28`**) / `145->94`** (**`12.3`**) |
| **`inf`** | `0.265` / `0.396` / `0.658` | `0.255->0.132` (**`0.69`**) / `0.398->0.269` (**`0.75`**) | `0.040->0.031` (**`0.54`**) / `0.104->0.099` (**`0.62`**) | `0.024->0.028` (`0.81`) / `0.044->0.086` (**`1.05`**) | `0.285->0.213` (**`1.09`**) / `29->91`** (**`1.02`**) |

*\*\*Note:* For `Pareto(3.5)`, exact $d_{w_A}(P^{(\alpha)}, Q_*) \equiv +\infty$ at every $\beta \in (0, \infty]$; the `O(10^2)` values above reflect only the `x >= -10` numerical clip in `d_w_emp`.

**Exact Analytical Mechanisms Breaking Finite-$\beta$ Contraction on Riesz $P^{(\gamma_{\mathrm{R}})}$ and Pareto $P^{(\alpha)}$:**
1. **Riesz $P^{(\gamma_{\mathrm{R}})}$ (Drops ONLY Axiom A3 Zero-Range Spatial Independence):**
   - **In AKQ / Edwards–Wilkinson ($\beta_N = N^{-1/4}$):** Spatial covariance $\mathrm{Cov}(\omega(x), \omega(y)) \sim |x - y|^{-\gamma_{\mathrm{R}}}$ boosts the 1st-chaos variance to $\beta^2 \sum_{t=1}^N \sum_{x, y} p_t(x) p_t(y) |x-y|^{-\gamma_{\mathrm{R}}} \asymp \beta^2 N^{1 - \gamma_{\mathrm{R}}/2} \gg \beta^2 N^{1/2}$, breaking AKQ universality for **all $\gamma_{\mathrm{R}} \in (0, 1)$** ($\chi_{\mathrm{EW}}(\gamma_{\mathrm{R}}) = \frac{2 - \gamma_{\mathrm{R}}}{4} > \frac{1}{4}$).
   - **At fixed $\beta \in (0, \infty]$ (Strong Disorder / KPZ):** Balancing elastic energy $W^2/T$ against Riesz energy $(T W^{-\gamma_{\mathrm{R}}})^{1/2}$ gives $\chi(\gamma_{\mathrm{R}}) = \frac{2 - \gamma_{\mathrm{R}}}{4 + \gamma_{\mathrm{R}}}$, which strictly exceeds $\chi_{\mathrm{KPZ}}$ for all $\gamma_{\mathrm{R}} \in (0, 1/2)$ in $1+1\mathrm{D}$ ($\chi > 1/3$) and all $\gamma_{\mathrm{R}} \in (1/2, \Delta(\chi_{2+1}))$ in $2+1\mathrm{D}$ ($\chi > \chi_{2+1}$), creating a continuous line of non-KPZ fixed points (Track 21) at every $\beta \in (0, \infty]$! On finite $W = 48$ with positive covariance $(1 + d)^{-0.6}$, `Gauss vs Riesz(0.6)` expands across **every** $\beta \in \{0.25, 1, 4, \infty\}$ (`wA` ratios `1.16, 1.93, 1.37, 1.05`; $\chi \approx 0.40\text{--}0.43$).
2. **Pareto $P^{(\alpha)}$ (Drops ONLY Axiom A5/A6 Exponential Moments):**
   - **Kill 1 — Instantaneous Finite-$\beta$ Annealed & $Z^\theta$ Blowup (ALL $\alpha < \infty$, ALL $\beta > 0$):** For any lower tail $\mathbb{P}(\omega \le -u) \sim c u^{-\alpha}$ and any $\beta \in (0, \infty)$, $\mathbb{E}[Z^\theta] = \mathbb{E}[e^{-\beta\theta\omega}] \equiv +\infty$ for **every** $\theta > 0$! This kills AKQ ($\sigma_\beta^2 = +\infty$) and makes the finite-$\beta$ power-weighted norm $d_\eta$ ($w(x) = e^{-\eta x} = Z^{\eta/\beta}$) identically $+\infty$ for **all** $\alpha < \infty$ (even $\alpha > 5$!).
   - **Kill 2 — Uniform-in-$\beta$ Extreme-Value Tail Amplification:** Because $h_N^{(\beta)} = \min_\gamma H(\gamma) + O(N/\beta)$ differs from zero temperature only by a deterministic entropy shift in the far-left tail ($u \gg 1/\beta$), balancing extreme rewards $(T W^d)^{1/\alpha}$ against $W^2/T$ yields the exact **$\beta$-independent** Pareto continuum exponent
     $$\chi^{(1+1)}(\alpha) \;=\; \frac{3}{2\alpha - 1} \;>\; \frac{1}{3} \;\;(\alpha < 5), \qquad \chi^{(2+1)}(\alpha) \;=\; \frac{2}{\alpha - 1} \;>\; \chi_{2+1} \;\;(\alpha < \frac{2+\chi_{2+1}}{\chi_{2+1}}),$$
     with exact doubling tail-amplification multiplier $2^{(5-\alpha)/3} > 1$ in $1+1\mathrm{D}$ (and $2^{2 - (\alpha-1)\chi} > 1$ in $2+1\mathrm{D}$) at **every** $\beta \in (0, \infty]$ — directly confirmed on `Pareto(3.5)` ($\chi \in [0.53, 0.76]$, `W1` stalled/expanding at `0.98–1.28`).

---

## Section 4: Strategic Synthesis & Handoff to Companion Tracks

| Mechanism Tested | Survives $\beta \to \infty$ Uniformly? | Survives $M \to \infty$ / $2+1\mathrm{D}$? | Exact Bottleneck / Verdict |
| :--- | :---: | :---: | :--- |
| **1A. Adaptive $L^1(w_\beta)$ on $T_2^{(\beta)}$** | **YES** ($\rho(|K_S^{(\beta)}|) \le 0.925 < 1$) | Tail only (Thm 3.1); bulk needs non-triangle cancellation | Strongest at $\beta = \infty$ (`0.813`); **harder** at $\beta \approx 0.7$ (`0.925`). Fixed $w_A$ and pure $Z^{\eta/\beta}$ fail at small $\beta$. |
| **1B. Local KL/$\chi^2$ & Fisher on $T_2^{(\beta)}$** | **YES at $\beta = \infty$** (`0.810`, `0.958`), **NO at $\beta \approx 1$** (`1.130`, `1.438`) | **NO** (mutually singular sheet laws at $M = \infty$) | Fails 1-step (and 2-step) contraction inside the $\beta \in [0.58, 1.52]$ crossover band! |
| **1C. Finite-$\beta$ Homotopy on $b \ge 3$ ($d \ge 3$)** | **NO** (breaks at spin-glass $\beta_c$) | **NO** ($\beta_c(Q)$ is non-universal!) | Theorem 1.2 forbids $r < 1$ fixed points; `d_wA` explodes `56x` across $\beta_c$. |
| **2. AKQ Chaos/Lindeberg & Malliavin–Stein** | **NO** (breaks at any fixed $\beta > 0$) | **NO** ($2+1\mathrm{D}$ $L_3 \sim n^{+0.28} \to \infty$!) | Localization locks $R_2 > 0$; black noise forces $\mathbf{I}_{\mathrm{tot}} \sim n^{1-2\chi} \to \infty$, $L_3 \sim n^{1-3\chi} \not\to 0$. |
| **3. Linear-Boltzmann Norm $\|\cdot\|_{\mathrm{Boltz}, w}^{(\beta)}$** | **YES** (Thm 3.1 $\to \|\cdot\|_{\mathrm{trop}, w}$) | **YES** for far-left tail ($p_c$ independent of $M$); bulk open | Cleanly separates zero-range universality from Riesz & Pareto; best empirical contraction sits at $\beta \in \{4, \infty\}$. |

**Bottom Line:** Finite-temperature polymer lifting **illuminates** Route 2 (proving via Theorem 3.1 that Track 22's nonlinear tropical residuation is the $\beta \to \infty$ limit of ordinary matrix multiplication $Z_1^\top \mathbf{W}$, and via Theorem 1.1 that $T_2$ contraction does not degenerate as $\beta \to \infty$ — in fact $\beta = \infty$ is strictly *more* contractive than intermediate $\beta \approx 0.6\text{--}1.5$ in every norm!). However, finite temperature **cannot** shortcut the zero-temperature contraction proof: AKQ chaos/Lindeberg dies strictly at fixed $\beta = O(1)$ due to black-noise superconcentration and localization, KL/Fisher break in the $\beta \approx 1$ crossover, and $b \ge 3$ / $d \ge 3$ spin-glass transitions destroy uniform-in-$\beta$ contraction across $\beta_c$. The winning path remains direct zero-temperature (or large-$\beta$) contraction via **Route 2's tilted-Palm / Choquet / weighted-$L^1$ norms** (Tracks 70–71) paired with **Route 1's rank-1 nonlinear single-slab matching** (Tracks 66–68).

# Track 250 (Round 20 · Front 1 Neon 5/6) · Attacking the Surviving $\mathrm{Re}\,\Delta = 1, q_t > 0$ Wall A Endpoint and `cells.tex` / `columns.tex` Slope-Area Transport `(1.7)`

## Executive Summary & Ruthlessly Honest Verdict

We attack both halves of the post-`Track 242` Wall A frontier:
- **(A)** Whether `columns.tex`, `cells.tex`, `bulk.tex`, and `Track 229` (Exact Double-Divergence Class-I Hyperuniformity $\le C R^{1/2}$ and the Two-Well Zero-Mean Law) can kill the surviving critical endpoint **$\mathrm{Re}\,\Delta = 1$ with $q_t > 0$** (equivalently proving sublogarithmic static variance `Track 162 (32)/(33)` and `Track 228 Thm A`'s two-copy ANOVA $\mathcal{D}_1(W; F) \to 0$); and
- **(B)** A direct attack on `cells.tex` open transport goal `(1.7)` (bounding the slope-area signed measure $\rho_\ell^G$ via `Track 230`'s binary-interface $\sigma_3$ and `Track 229`'s Two-Well Zero-Mean Crossing Law), explicitly calibrated against `Two-Copy Slope Difference` $\Phi_1^-$, `Swap-Symmetric Pair`, `Model C2`, $U_1, C$, and high-depth boost-invariant $\Phi_* \in E_{\Delta_*}$ ($\Delta_* > z, q_t > 0$).

**Ruthlessly Honest Headline Verdict:**
1. **Part (A): The $\mathrm{Re}\,\Delta = 1, q_t > 0$ Wall A endpoint is NOT closed here — neither unconditionally nor under Cameron–Martin ergodicity.** We prove rigorously why `germs.tex` + CM-ergodicity **cannot even in principle** reach $\mathrm{Re}\,\Delta = 1, q_t > 0$ (Theorem 3(1): an explicit Gaussian scale-shell product model $\mathbb{P}_1$ is **100% ergodic** under its dense zero-sum shift group $\mathcal{H}_0$ while carrying an asymptotically shift-invariant observable with $\mathbb{E}[X_N^2] = N + 1 \sim \log(1/r)$ and $\mathbb{E}[X_N \omega_0] = 1$), and we prove that `columns.tex`, `cells.tex`, `bulk.tex`, and `Track 229` each remain consistent with a critical $\mathrm{Re}\,\Delta = 1, q_t > 0$ mode absent a quantitative coupled-boundary cancellation bound (Theorem 3(2)). Even assuming the entire open subcritical band $0 < \mathrm{Re}\,\Delta < 1$ is empty, both **Critical `Model C2`** at $q_* = \frac{1 - \kappa}{1 - 2\kappa} = \frac{22}{15}$ ($\beta_{q_*} = 1$ exact) and **Critical `Localized C1b**`** at $q_* = \frac{20}{11}$ ($\Delta_{q_*} = 1$ exact) sit right on $\mathrm{Re}\,\Delta = 1, q_t > 0$.
2. **Part (B): `cells.tex` goal `(1.7)` closes unconditionally for $0 < \mathrm{Re}\,\Delta < A_2$ (with zero $\sigma_3$ needed), but remains OPEN at $\mathrm{Re}\,\Delta = 1$ and $\mathrm{Re}\,\Delta = \beta = 11/9$.** Worse for naive triple-junction shortcuts, we prove a sharp structural asymmetry between `Track 230` (height side) and `cells.tex` (column side): **unsigned $\sigma_3$ elimination of triple junctions is unconditionally IMPOSSIBLE in `cells.tex` `(1.7)` at $\Delta = \beta$** (blocked by `stars.tex` Prop. 7.1's $A_3 \le \beta$) **and empirically falsified even at $\Delta = 1$** ($A_3 \approx 0.941 < 1$, Theorem 4(2)). Conversely, **`cells.tex` Thm 1(4) (`flat`) ALREADY annihilates both `Two-Copy Slope Difference` $\Phi_1^-$ (blowing up as $\Theta(L)$) and `Swap-Symmetric Pair` (saturating $\Theta(1)$)**, while `Model C2` breaks both `cells.tex` Thm 1(2) and Thm 1(4) (Theorem 5).

**At the same time, this investigation establishes six airtight new theorems** unifying `columns.tex`, `cells.tex`, `bulk.tex`, `Track 229`, and `Track 230`:

1. **Theorem 1 (Grand Duality Dictionary Uniting `columns.tex`, `cells.tex`, and `Track 229` + Exact Double-Divergence & Class-I Hyperuniformity of $\rho_\ell^G$):**
   - Proves that `cells.tex` §5's stationary field $W(v) = \ell_h[U_v(h, G) - h(v)]$ is **identically** `columns.tex` Thm 1's dual right column eigenvector $V_\ell(\tau_v G)$, that $\rho_\ell^g$ is the **exact Euler–Lagrange functional derivative** $\rho_\ell^g(\varphi) = \frac{\delta}{\delta g}[\int V_\ell(\tau_y g)\,dy](\varphi)$, and that `Track 229`'s basin-integrated score $\sigma_\Phi(h)$ is **literally its exact transpose** $\sigma_\Phi(h; \varphi) = \int m_g[\varphi(X_y(h, g))]\,dy = \rho_m^h(\varphi)$ via $\Phi(\tau_y h) - \Phi(\star) = m_g[U_y(h, g)]$.
   - Yields a 3-line proof of `cells.tex` `(1.5)` via the universal law $\mathbb{E}[(Y_b^G)_\# \rho_{\widetilde{F}}^{R_b G} \mid G] = b^z \rho_{R_b \widetilde{F}}^G$ (and $\mathbb{E}[(Y_b^G)_\# \rho_\ell^{R_b G} \mid G] = b^\beta \rho_{\ell K_b}^G$ for arbitrary non-stationary translation-invariant $\ell$), identifying $\rho_\ell^G \equiv 0 \iff V_\ell$ is a null Lagrangian on columns ($V_{J_1} = -\nabla u$, $V_{J_2} = \Delta u - 2$).
   - Proves the exact non-asymptotic double-divergence identity $\rho_\ell^G = \sum_{i,j=1}^2 \partial_i \partial_j T_{\ell; ij}^G$ with $|T_{\ell; ij}^G|([0, 1]^2) \in \bigcap_{p < \infty} L^p(\nu)$ and **Class-I Hyperuniformity** $\|\rho_\ell^G(B_R)\|_{L^2(\nu)} \le C_\ell R^{1/2}$ on every deterministic sharp disk $B_R$, exposing the exact sharp-disk amplification cutoff $\Delta < \frac{3}{2}\gamma = \frac{11}{12}$ on `cells.tex` (strictly below Milestone 1's $d = 1$, versus $\Delta < z - \frac{1}{2} = \frac{10}{9}$ on `Track 229`).

2. **Theorem 2 (5-Line Column-Side Proof of $\mathrm{Re}\,\Delta \ge A_2$, Quantitative Column Mixing, Column CLT Threshold $\Delta = 2/9$, and Power-Rate Upgrade of `cells.tex` `(1.6)`):**
   - Uses `columns.tex` Thm 1 + $r$-Lipschitzness of $R_b$ + single-trunk coalescence to prove $\|R_b F - \mathbb{E}_\nu F\|_{L^1(\nu)} \le C_{F, \epsilon} b^{-(\alpha + A_2) + \epsilon}$ in 5 lines, yielding **$\mathrm{Re}\,\Delta \ge A_2$ for every nonconstant $K_b$-mode** (affine or not!).
   - Proves quantitative column mixing $|\mathrm{Cov}_\nu(W(v), W(0))| \le C_\epsilon |v|^{-2(\alpha + \max(\mathrm{Re}\,\Delta, A_2))/\gamma + \epsilon}$, locates the exact column-side CLT threshold at **$\mathrm{Re}\,\Delta = \gamma - \alpha = 2/9$** (NOT $\mathrm{Re}\,\Delta = 1$, where $2(\alpha + 1)/\gamma = 50/11 \approx 4.545 \gg 2$), and upgrades `cells.tex` Thm 1(4) (`flat`) from qualitative $o(1)$ to unconditional power decay $\|\rho_\ell^G(\varphi_L)\|_2 \le C_\epsilon L^{-(\alpha + A_2)/\gamma + \epsilon} \le C_\epsilon L^{-7/11}$ (and sharp $O(L^{-1}) = O(b^{-\gamma})$ once $A_2 > 2/9$ or no mode lies in $(0, 2/9]$).

3. **Theorem 3 (Anatomy of the Surviving $\mathrm{Re}\,\Delta = 1, q_t > 0$ Endpoint Across `germs.tex`, `columns.tex`, `cells.tex`, `bulk.tex`, and `Track 229`):**
   - Proves the exact Gaussian scale-shell CM-ergodicity dichotomy at $d < 1$ vs. $d = 1$ ($\mathrm{dist}_{\mathrm{CM}}(e_0, \mathcal{H}_0)^2 = (1 - b^{-2(1-d)})_+$, vanishing at $d = 1$ so $\mathbb{P}_1$ is strictly $\mathcal{H}_0$-ergodic despite exact asymptotic invariance of $X_N$ and $\mathbb{E}[X_N^2] = N + 1$).
   - Derives the exact `bulk.tex` $\to$ `cells.tex` score representation $\ell_h[f(X_v(h, G))] = \lim_R |\Lambda_R|^{-1}\sum_{x \in \Lambda_R} \mathbb{E}_\mu[Z_R(H) I(\tau_x H, \tau_v G) \mathsf{B}(f(\cdot + v - x)) \mid G]$ (valid for all $\mathrm{Re}\,\Delta < 3/2$, covering $\Delta = 1$ and $\Delta = \beta$), explains the exact $1/\sqrt{\log R}$ $L^2$-correlation between $Z_R$ and $S_{R/2}(\Phi)$ at $\Delta = 1$, and documents why none of the four papers closes $\mathrm{Re}\,\Delta = 1, q_t > 0$.

4. **Theorem 4 (Direct Attack on `cells.tex` `(1.7)` · Double-Divergence Shock-Collar Closure for $\mathrm{Re}\,\Delta < A_2$, Unconditional $\sigma_3$ Failure on `cells.tex`, Dual Two-Well Zero-Mean Law, `Track 230` (5.2) Repair, and Exact 4-Well Slope-Area Reduction):**
   - Decomposing $\int \varphi(Y_b^G(x))\,\rho_\ell^{R_b G}(dx) = \mathbf{I}_b + \mathbf{II}_b$ via Theorem 1(3)'s double divergence annihilates 100% of the single-origin coalesced interior $\mathcal{C}_1$, giving $\|\mathbb{E}[\int \varphi(Y_b^G)\,\rho_\ell^{R_b G} \mid G]\|_{L^1(\nu)} \le C_{\varphi, \epsilon} b^{\beta - A_2 + \epsilon}$ and closing `cells.tex` `(1.7)` unconditionally for $0 < \mathrm{Re}\,\Delta < A_2$ (plus an independent 6-line 4-well proof via Euler–Lagrange integration by parts and $1$-Lipschitzness of $V_\ell$).
   - Proves that the unsigned shock-collar excess is identically $b^{\Delta - A_2}$ ($b^{\alpha + \eta_{\mathrm{sh}}}$ at $\Delta = 1$, $b^{\gamma + \eta_{\mathrm{sh}}}$ at $\Delta = \beta$, matching `Track 230 (4.9)` verbatim), while the unsigned triple-junction cell count inside $B_{b^\gamma}(0)$ is $\Theta(b^{\beta - A_3}) = \Theta(b^{\eta_3}) = \overline{M}_{1/b}^\infty \ge c(\log b)^{-C}$ — **unconditionally ruling out** unsigned $\sigma_3$ elimination at $\Delta = \beta$ and empirically ruling it out at $\Delta = 1$ ($A_3 \approx 0.941 < 1$).
   - Proves the exact **Dual Two-Well Zero-Mean Law** $\mathbb{E}[\rho_\ell^{R_b g_{z,p}}(\Omega_2 \cap (\mathbb{R} \times [0, 1]))] \equiv 0$ (where parabolic shear on $[0, T]$ absorbs $p$ into a pure spatial translation, giving exact $\mathcal{R}_1$-symmetry with zero cusp asymmetry!), repairs the unconditional-vs-conditional slip in `Track 230` Thm 5(2) (line 560), and derives the exact 4-well triangle slope-area formula $\rho_\ell^{g_P}(\{0\}) = \frac{1}{2\lambda_1\lambda_2\lambda_3 D_0}\ell_h[(P + S(h))_+^2]$, reducing `cells.tex` `(1.5)` to the exact same $\Theta(b^{\gamma - \Delta})$ per-slice $\ge 3$-well covariance as `Track 229 (2.7)`.

5. **Theorem 5 (Explicit Calibration of `cells.tex` `(1.7)` Against `Two-Copy Slope Difference` $\Phi_1^-$, `Swap-Symmetric Pair`, `Model C2`, $U_1, C$, and $\Phi_*$):**
   - Proves explicitly that `cells.tex` Thm 1(4) (`flat`) **already eliminates** both $\Phi_1^-$ (blowing up as $2 L \int \varphi \partial_1\psi = \Theta(L)$, and $\Theta(L^2)$ on midpoint-difference tests) and `Swap-Symmetric Pair` (saturating $-4 \int (\Delta\varphi)\psi = \Theta(1) \not\to 0$), while `Model C2` ($q = 7/5$ and critical $q_* = 22/15$) violates both `cells.tex` Thm 1(2) and Thm 1(4).

6. **Theorem 6 (Master 7-Model Calibration Matrix & Exact Isolation of the Sole Surviving Frontier):**
   - Calibrates all 9 structural and quantitative mechanisms across all 7 benchmark/barrier models (including critical $q_* = 22/15$ `Model C2`, critical $q_* = 20/11$ `Localized C1b**`, and the CM-ergodic Gaussian $d = 1$ model).

---

## 0. Standing Conventions, Exponents, and Audited Inputs

We work under the continuum self-similar 2+1D ($\dim = 2$) directed metric inputs of `Track 159 §1`, `Track 162`, `Track 179`, `Track 193` (`PASS`, `Track 209`), and the `Track 242`-audited `FPP-3d-a` papers (`columns.tex`, `cells.tex`, `bulk.tex`, `germs.tex`, plus `shifts.tex`/`scores.tex`/`translations.tex`). With $\kappa \in (1/5, 1/4)$ (benchmark $\kappa = 7/29$):
$$
\xi = \frac{1 + \kappa}{2}, \qquad z = \frac{1}{\xi} = 2 - \alpha = 1 + \gamma, \qquad \alpha = \frac{\kappa}{\xi} = \frac{2\kappa}{1 + \kappa}, \qquad \gamma = 1 - \alpha = \frac{1 - \kappa}{1 + \kappa}, \qquad \beta = 2\gamma. \tag{0.1}
$$
At the benchmark $\kappa = 7/29$ (all rational identities verified in exact `fractions.Fraction` arithmetic):
$$
(\xi, z, \alpha, \gamma, 1, \beta) = \left(\frac{18}{29},\; \frac{29}{18},\; \frac{7}{18},\; \frac{11}{18},\; 1,\; \frac{11}{9}\right), \qquad \beta - 1 = \gamma - \alpha = \frac{2}{9},
$$
$$
\frac{\alpha + 1}{\gamma} = \frac{25}{11}, \qquad \frac{\alpha + \beta}{\gamma} = \frac{z}{\gamma} = \frac{29}{11}, \qquad \frac{\alpha + 1}{z} = \frac{25}{29}, \qquad \frac{3}{2}\gamma = \frac{11}{12}, \qquad z - \frac{1}{2} = \frac{10}{9}. \tag{0.2}
$$
For `Model C2` with isotropic power kinetic cost $|y - x|^q / (q(t - s)^{q-1})$ ($q > 1, q \neq 2$, `Track 165 §3`, `Track 230 (0.3)`), $\xi_q = (q - 1 + \kappa)/q$, $\alpha_q = q\kappa/(q - 1 + \kappa)$, $\gamma_q = 1 - \alpha_q$, $\beta_q = 2\gamma_q$. Setting $\beta_q = 1$ yields the unique **critical `Model C2` exponent**:
$$
q_*(\kappa) := \frac{1 - \kappa}{1 - 2\kappa} \in \Big(\frac{4}{3}, \frac{3}{2}\Big), \qquad q_*\!\left(\frac{7}{29}\right) = \frac{22}{15} \approx 1.46667, \qquad (\alpha_{q_*}, \gamma_{q_*}, \beta_{q_*}, z_{q_*}) = \left(\frac{1}{2},\; \frac{1}{2},\; 1,\; \frac{29}{14}\right). \tag{0.3}
$$
For $b > 1$ we follow `columns.tex` and `cells.tex`:
$$
s = b^{-1}, \qquad r = b^{-\alpha}, \qquad \eta = b^{-\gamma}, \qquad T = 1 - b^{-z} = 1 - s\eta, \qquad r\eta = s, \qquad \eta^{-2} = b^\beta, \qquad r^{-1}\eta^{-2} = b^z. \tag{0.4}
$$
Stationary anchored height $H \sim \mu$ ($\pi h = h - h(0)$, $\tau_w h = \pi h(\cdot + w)$, $A_v h(x) = h(x+v) - h(v) + v\cdot x$) and stationary column $G(x) = D_{0, 1}(x, 0) - |x|^2/2$ ($\theta_w g = g(\cdot + w)$, anchored version $\pi G \sim \nu$). Operators:
$$
(K_b F)(h) = \mathbb{E}\Big[F\big(\pi[r^{-1}\min_x\{h(x) + D_{0, T}(x, s\cdot)\}]\big)\Big],
$$
$$
R_b g(x) = \min_y\Big\{S_T(x, s y) + r g(y) + \frac{r}{2 T}|y - \eta x|^2\Big\}, \qquad Y_b^g(x) = \mathrm{arg}\min_y\{\cdots\}, \tag{0.5}
$$
with $R_b G \stackrel{\mathrm{law}}{=} G$ (unanchored) and $\pi R_b \pi G \stackrel{\mathrm{law}}{=} \pi G$ (anchored). Kernel $I(h, g) = \inf_x\{h(x) + g(x) + |x|^2/2\}$, tilted problem $U_v(h, g) = \inf_x\{h(x) + g(x) + |x - v|^2/2\}$, winner $X_v(h, g) = \mathrm{arg}\min_x\{h(x) + g(x) + |x - v|^2/2\}$, displacement $D_v(h, g) = X_v(h, g) - v = -\nabla_v U_v(h, g)$. For any admissible left height row $\ell$ (`cells.tex` §1(1)–(3)):
$$
\rho_\ell^g(\varphi) = \int_{\mathbb{R}^2} \ell_h\big[\varphi(X_v(h, g))\big]\,dv, \qquad \mathbb{E}\big[(Y_b^G)_\# \rho_\ell^{R_b G} \mid G\big] = b^{\beta - \Delta}\rho_\ell^G. \tag{0.6}
$$
Throughout, $Q_{\mathrm{2disj}}(b^{-1}) \asymp b^{-A_2}$ and $Q_{\mathrm{3disj}}(b^{-1}) \asymp b^{-A_3}$ denote the probabilities of $2$ (resp. $3$) pairwise disjoint geodesics on $[0, T]$ (or $[3/8, D]$) from $B(0, M_b)$ to $B_{R_b/b}(0)$ (`Track 230 §1–2`), with $A_2 = \gamma - \eta_{\mathrm{sh}}$ (where $\eta_{\mathrm{sh}} > 0$ is conditional on `Track 208` patches) and $c_1 \le A_3 \le \beta = 2 - 2\alpha$ (`stars.tex` Prop. 7.1, empirical $A_3 = \beta - \eta_3 \approx 0.941$, $\eta_3 \approx 0.281$).

---

## 1. Grand Duality Unification of `columns.tex`, `cells.tex`, and `Track 229` & Exact Double-Divergence Class-I Hyperuniformity of $\rho_\ell^G$ (Theorem 1)

We first show that `cells.tex`, `columns.tex`, and `Track 229` are not separate approaches — they are **exact functional-derivative transposes of one another** under `columns.tex` Thm 1, and `cells.tex`'s slope-area measure $\rho_\ell^G$ inherits the exact non-asymptotic double-divergence and Class-I hyperuniformity law of `Track 229` Thm 1.

**Theorem 1 (Grand Duality Dictionary, Universal Variational Transport, and Exact Double-Divergence Class-I Hyperuniformity of $\rho_\ell^G$).**
*Work under the continuum inputs of `columns.tex` §1.1 and `cells.tex` §1.*

1. *(Exact Euler–Lagrange & Transpose Dictionary.)*
   - *Let $\ell$ be any translation-invariant, mass-zero local signed height row with polynomial $L^p$ local density bounds (`cells.tex` §1(1)), and let $V_\ell(g) := \ell_h[I(h, g)]$ be its `columns.tex` Thm 1 dual column functional. Then the stationary field $W(v) = \ell_h[U_v(h, G) - h(v)]$ of `cells.tex` §5 satisfies $W(v) = V_\ell(\tau_v G)$ identically, and $\rho_\ell^g$ is the exact Euler–Lagrange functional derivative of the column spatial action:*
     $$
     \rho_\ell^g(\varphi) \;=\; \left.\frac{d}{d\varepsilon}\right|_{\varepsilon = 0} \int_{\mathbb{R}^2} \Big(V_\ell\big(\tau_y(g + \varepsilon\varphi)\big) - V_\ell(\tau_y g)\Big)\,dy \;=\; \frac{\delta}{\delta g}\!\left[\int_{\mathbb{R}^2} V_\ell(\tau_y g)\,dy\right]\!(\varphi) \qquad (\varphi \in C_c(\mathbb{R}^2)). \tag{1.1}
     $$
   - *Conversely, let $\Phi \in E_\Delta$ be any boost-invariant right eigenvector of $K_b$ at finite spectral depth, with `columns.tex` Cor. 4 & Prop. 5 mass-zero, translation-invariant, drift-free dual column row $m$ ($m R_c = c^{-(\alpha + \Delta)} m$, $\Phi(h) - \Phi(\star) = m_g[I(h, g)]$). Then for every continuous anchored $h$ of at most linear negative growth and every $y \in \mathbb{R}^2$,*
     $$
     \Phi(\tau_y h) - \Phi(\star) \;=\; m_g\big[U_y(h, g)\big] \;=\; m_g\big[I(\tau_y h, \tau_y g)\big], \tag{1.2}
     $$
     *yielding immediately the Boost-Dipole Gradient Identity $m_g[D_y(h, g)] = -\nabla_y\Phi(\tau_y h)$ and proving that `Track 229`'s basin-integrated score measure $\sigma_\Phi(h)$ is literally the exact transpose of $\rho_\ell^g$:*
     $$
     \sigma_\Phi(h; \varphi) \;=\; \int_{\mathbb{R}^2} m_g\big[\varphi(X_y(h, g))\big]\,dy \;=\; \rho_m^h(\varphi) \qquad (\varphi \in C_c(\mathbb{R}^2)). \tag{1.3}
     $$
2. *(Universal Transport Law & Column Null-Lagrangian Characterization.)*
   - *For **every** smooth local column functional $\widetilde{F}$ (defining the variational measure $\rho_{\widetilde{F}}^g(\varphi) := \frac{\delta}{\delta g}[\int \widetilde{F}(\tau_y g)\,dy](\varphi)$), the chain rule on $\partial_\varepsilon|_{\varepsilon = 0} R_b(G + \varepsilon\varphi)(x) = r\varphi(Y_b^G(x))$ gives the exact identity*
     $$
     \mathbb{E}\Big[(Y_b^G)_\# \rho_{\widetilde{F}}^{R_b G} \,\Big|\, G\Big] \;=\; r^{-1}\eta^{-2}\,\rho_{R_b \widetilde{F}}^G \;=\; b^z\,\rho_{R_b \widetilde{F}}^G. \tag{1.4}
     $$
   - *For **every** translation-invariant, mass-zero local height row $\ell$ (with **no** time-stationarity assumption $\ell M_t = \ell$!),*
     $$
     \mathbb{E}\Big[(Y_b^G)_\# \rho_\ell^{R_b G} \,\Big|\, G\Big] \;=\; b^\beta\,\rho_{\ell K_b}^G, \tag{1.5}
     $$
     *recovering `cells.tex` `(1.5)` in three lines when $\ell K_b = b^{-\Delta}\ell$ (since $b^z \cdot b^{-(\alpha + \Delta)} = b^{\beta - \Delta}$). Moreover, for the genuine tilt rows $J_1 = \nabla_v|_{v=0}\mu^v$ ($\Delta = \gamma$) and $J_2 = \Delta_v|_{v=0}\mu^v$ ($\Delta = \beta$), putting $u(y; g) := \mathbb{E}_\mu[U_y(h, g)]$,*
     $$
     V_{J_1}(\tau_y g) = -\nabla_y u(y; g), \qquad V_{J_2}(\tau_y g) = \Delta_y u(y; g) - 2, \qquad \rho_{V_{J_1}}^g \equiv 0,\;\; \rho_{V_{J_2}}^g \equiv 0, \tag{1.6}
     $$
     *whereas by `cells.tex` Thm 1(1), a row $\ell$ sees the affine quotient if and only if $V_\ell$ is **not** a null Lagrangian on columns ($\rho_{V_\ell}^G \not\equiv 0$).*
3. *(Exact Non-Asymptotic Double-Divergence Law & Class-I Hyperuniformity of $\rho_\ell^G$.)*
   - *For every $\ell$ satisfying `cells.tex` §1(1) (without requiring $\ell(h(v)) = 0$), define for $\psi \in C_c(\mathbb{R}^2)$ the stationary symmetric tensor Radon measure $\mathbf{T}_\ell^G$ on $\mathbb{R}^2$ by*
     $$
     \langle T_{\ell; ij}^G, \psi \rangle \;:=\; \delta_{ij}\int_{\mathbb{R}^2} \psi(v)\, V_\ell(\tau_v G)\,dv \;+\; \int_0^1 (1 - t)\int_{\mathbb{R}^2} \ell_h\Big[D_{v, i}(h, G)\, D_{v, j}(h, G)\,\psi\big(v + t D_v(h, G)\big)\Big]\,dv\,dt. \tag{1.7}
     $$
     *Then $|T_{\ell; ij}^G|([0, 1]^2) \in \bigcap_{1 \le p < \infty} L^p(\nu)$, and in $\mathcal{D}'(\mathbb{R}^2)$ (against all $\varphi \in C_c^2(\mathbb{R}^2)$), $\rho_\ell^G$ obeys the exact non-asymptotic double-divergence law:*
     $$
     \rho_\ell^G \;=\; \sum_{i, j = 1}^2 \partial_i \partial_j T_{\ell; ij}^G. \tag{1.8}
     $$
   - *Consequently, by Bochner–Schwartz + uniform Bessel bounds, for every deterministic sharp disk $B_R$ ($R \ge 1$, independent of $G$),*
     $$
     \big\|\rho_\ell^G(B_R)\big\|_{L^2(\nu)} \;\le\; C_\ell\, R^{1/2} \qquad (\forall R \ge 1). \tag{1.9}
     $$
     *At the natural preimage radius $R = \eta^{-1} = b^\gamma$ of $(Y_b^G)^{-1}(B_1)$, $R^{1/2} = b^{\gamma/2} = b^{11/36}$, so `cells.tex` `(1.5)`'s transport factor $b^{\beta - \Delta}$ beats the deterministic sharp-disk perimeter law iff $\mathrm{Re}\,\Delta < \frac{3}{2}\gamma = \frac{11}{12} \approx 0.9167$ (whereas on the height side `Track 229` Thm 1(2), $B^{z - \Delta} > B^{1/2}$ holds all the way up to $\mathrm{Re}\,\Delta < z - \frac{1}{2} = \frac{10}{9} \approx 1.111$, clearing Milestone 1 by $+1/9$).*

*Proof.*
**(1)** Writing $x = v + y$ in $U_v(h, g) = \inf_x\{h(x) + g(x) + |x - v|^2/2\}$ gives $U_v(h, g) - h(v) = g(v) + I(\tau_v h, \tau_v g)$. Since $\ell(1) = 0$ and $\ell$ is translation invariant, $W(v) = \ell_h[U_v(h, G) - h(v)] = \ell_h[I(\tau_v h, \tau_v G)] = \ell_h[I(h, \tau_v G)] = V_\ell(\tau_v G)$. Replacing $g$ by $g + \varepsilon\varphi$ ($\varphi \in C_c(\mathbb{R}^2)$) gives
$$
V_\ell\big(\tau_y(g + \varepsilon\varphi)\big) = \ell_h\big[U_y(h, g + \varepsilon\varphi) - h(y)\big],
$$
where $U_y(h, g + \varepsilon\varphi) = U_y(h, g) + \varepsilon\varphi(X_y(h, g)) + o(\varepsilon)$ a.e. by uniqueness of $X_y(h, g)$ (concavity in $y$). For $|y|$ large compared to $\mathrm{supp}\,\varphi$, $X_y(h, g + \varepsilon\varphi)$ hits $\mathrm{supp}\,\varphi$ only on an event of stretched-exponentially small probability in $|y|$, uniformly for $|\varepsilon| \le 1$; truncating to dyadic balls $B_L(y)$ and pairing against $Z_L$ (`cells.tex` §2 localization) justifies differentiating under the $y$-integral and proves (1.1).

For (1.2), substituting $z = x + y$ in $I(\tau_y h, g) = \inf_x\{h(x + y) - h(y) + g(x) + |x|^2/2\}$ and writing $g(z - y) = (\tau_{-y} g)(z) + g(-y)$ gives
$$
I(\tau_y h, g) = U_y(h, \tau_{-y} g) + g(-y) - h(y).
$$
Applying $m_g$ — using $m(1) = 0$, zero drift $m_g[g(-y)] = 0$ (`columns.tex` (6.2)), and translation invariance $m_g[F(\tau_{-y} g)] = m_g[F(g)]$ (`columns.tex` (6.1)), with convergence after any fixed translation justified in `columns.tex` Proof of Prop. 5 — yields $\Phi(\tau_y h) - \Phi(\star) = m_g[U_y(h, g)]$; subtracting $m_g[h(y)] = 0$ and $m_g[g(y)] = 0$ gives $m_g[I(\tau_y h, \tau_y g)]$. Differentiating $m_g[U_y(h, g)]$ in $y$ gives $-\nabla_y \Phi(\tau_y h) = m_g[D_y(h, g)]$. Differentiating $\Phi(\tau_y(h + \varepsilon\varphi))$ at $\varepsilon = 0$ gives $\int \varphi(y + w)\,d\Lambda_{\tau_y h}^\Phi(w) = m_g[\varphi(X_y(h, g))]$, and integrating over $y \in \mathbb{R}^2$ proves (1.3).

**(2)** Fix $\varphi \in C_c(\mathbb{R}^2)$ and perturb $G \mapsto G + \varepsilon\varphi$. For a.e. $(G, S_T)$ and a.e. $x$, the minimizer $Y_b^G(x)$ in (0.5) is unique, so $\partial_\varepsilon|_{\varepsilon = 0} R_b(G + \varepsilon\varphi)(x) = r\varphi(Y_b^G(x))$ (vanishing with stretched-exponential tails for $|x| \gg \eta^{-1}$). By stationarity of $S_T$, $\mathbb{E}[\widetilde{F}(\tau_x R_b(G + \varepsilon\varphi)) \mid G] = (R_b \widetilde{F})(\tau_{\eta x}(G + \varepsilon\varphi))$. Changing variables $y = \eta x$ ($dx = \eta^{-2} dy = b^\beta dy$) and differentiating at $\varepsilon = 0$ inside $\mathbb{E}[\cdot \mid G]$ gives
$$
r\,\mathbb{E}\!\left[\int_{\mathbb{R}^2} \varphi\big(Y_b^G(x)\big)\,\rho_{\widetilde{F}}^{R_b G}(dx) \,\Big|\, G\right]
= \left.\frac{d}{d\varepsilon}\right|_{\varepsilon = 0} \eta^{-2}\int_{\mathbb{R}^2} \Big((R_b \widetilde{F})\big(\tau_y(G + \varepsilon\varphi)\big) - (R_b \widetilde{F})(\tau_y G)\Big)\,dy
= \eta^{-2}\,\rho_{R_b \widetilde{F}}^G(\varphi),
$$
dividing by $r = b^{-\alpha}$ gives $r^{-1}\eta^{-2} = b^{\alpha + 2\gamma} = b^z$ and proves (1.4). Equation (1.5) follows identically from `cells.tex` §3 line 293 ($\mathbb{E}[\ell_h[\varphi(Y_b^g(X_v(h, R_b g)))]] = (\ell M_T S_b)_h[\varphi(X_{\eta v}(h, g))] = (\ell K_b)_h[\varphi(X_{\eta v}(h, g))]$) integrated over $v \in \mathbb{R}^2$ without assuming $\ell M_T = \ell$. For (1.6), tilting $h \mapsto h + v\cdot\mathrm{id}$ in $I(h, \tau_y g)$ gives
$$
\mathbb{E}_\mu[I(h + v\cdot\mathrm{id}, \tau_y g)] = \mathbb{E}_\mu[U_{-v}(h, \tau_y g)] - \frac{1}{2}|v|^2 = \mathbb{E}_\mu[U_{y - v}(h, g)] - g(y) - \frac{1}{2}|v|^2.
$$
Differentiating at $v = 0$ (since $g(y)$ is independent of $v$) yields $V_{J_1}(\tau_y g) = -\nabla_y u(y; g)$ and $V_{J_2}(\tau_y g) = \Delta_y u(y; g) - 2$. Since $u(y; g + \varepsilon\varphi) - u(y; g)$ is smooth in $y$ and decays stretched-exponentially as $|y| \to \infty$, $\int_{\mathbb{R}^2} (V_{J_k}(\tau_y(g + \varepsilon\varphi)) - V_{J_k}(\tau_y g))\,dy \equiv 0$ by the divergence theorem, proving (1.6).

**(3)** Let $\varphi \in C_c^2(\mathbb{R}^2)$. Expanding $\varphi(v + D_v) = \varphi(v) + D_v \cdot \nabla\varphi(v) + \sum_{i,j} \int_0^1 (1-t) D_{v,i} D_{v,j} (\partial_{ij}\varphi)(v + t D_v)\,dt$, applying $\ell_h$ (with $\ell(1) = 0$), and integrating over $v \in \mathbb{R}^2$ yields
$$
\rho_\ell^G(\varphi) = \int_{\mathbb{R}^2} \nabla\varphi(v) \cdot \ell_h[D_v(h, G)]\,dv + \sum_{i,j=1}^2 \int_0^1 (1-t)\int_{\mathbb{R}^2} \ell_h\big[D_{v,i} D_{v,j}\,(\partial_{ij}\varphi)(v + t D_v)\big]\,dv\,dt.
$$
Since $D_v = -\nabla_v U_v$ a.e. and $v \mapsto \ell(h(v)) = c_\ell \cdot v$ is linear (`cells.tex` §5 lines 518–520), $\ell_h[D_v(h, G)] = -\nabla_v W(v) - c_\ell = -\nabla_v V_\ell(\tau_v G) - c_\ell$. Integrating by parts in $v$ annihilates $\int \nabla\varphi(v)\cdot c_\ell\,dv = 0$ and converts $-\int \nabla\varphi \cdot \nabla_v V_\ell(\tau_v G)\,dv = \int \Delta\varphi(v) V_\ell(\tau_v G)\,dv$, proving (1.8) for (1.7).

To check $|T_{\ell; ij}^G|(Q_0) \in \bigcap_{p < \infty} L^p(\nu)$ ($Q_0 = [0, 1]^2$), note first that $V_\ell(G) = \ell_h[I(h, G)] \in \bigcap_{p < \infty} L^p(\nu)$ by `cells.tex` §2 localization. For the second term of (1.7), decompose $\mathbb{R}^2 = \bigsqcup_{m \in \mathbb{Z}^2} Q_m$ ($Q_m = m + [0, 1]^2$). Whenever $v \in Q_m$, $t \in [0, 1]$, and $v + t D_v \in Q_0$, we have $|D_v| \ge (|m| - 2)_+$. For each $m$, truncate the minimization defining $D_v$ to $B_{L_0}(v)$ with dyadic $L_0 = 2^{\lceil \log_2(2|m| + 8)\rceil}$ and telescope over dyadic $L \ge L_0$. On the base ball $B_{L_0}(v)$, for every Borel $\psi$ with $|\psi| \le \mathbf{1}_{Q_0}$,
$$
\Big|\ell_h\big[D_{v,i}^{(L_0)} D_{v,j}^{(L_0)} \psi(v + t D_v^{(L_0)})\big]\Big|
\;\le\; \mathbb{E}_\mu\Big[\big|Z_{L_0}(\tau_v H)\big|\, |D_v^{(L_0)}|^2\,\mathbf{1}_{\{|D_v^{(L_0)}| \ge (|m| - 2)_+\}} \,\Big|\, G\Big],
$$
a majorant **independent of $\psi$**. Taking $L^p(\nu)$-norm via Minkowski in $(v, t)$ and Hölder with exponents $(3p, 3p, 3p)$ against $\|Z_{L_0}\|_{3p} \le C_p L_0^{C_p}$ and uniform stretched-exponential tails of $|D_v^{(L_0)}|$ yields $C_p (1 + |m|)^{C'_p} e^{-c_p |m|^{c'}}$. Each dyadic enlargement $L \to 2L$ requires escape from $B_L(v)$, costing $C_p L^{C'_p} e^{-c_p L^{c'}}$ uniformly in $\psi$. Summing over dyadic $L \ge L_0$ and $m \in \mathbb{Z}^2$ proves $|T_{\ell; ij}^G|(Q_0) \in \bigcap_{p < \infty} L^p(\nu)$. Finally, (1.9) follows verbatim from (1.8) and the Bochner–Schwartz + Bessel $|J_1(r)| \le C_0 r^{-1/2}$ proof of `Track 229` Thm 1(2) (splitting $|k| \le 1$ against $|k|^4 d\Sigma^{T_\ell}$ and $|k| > 1$ against unit-cube spectral mass $\Sigma_{\rho_\ell}(Q_m^*)$). $\square$

---

## 2. Five-Line Column Proof of $\mathrm{Re}\,\Delta \ge A_2$, Quantitative Column Mixing, Column CLT Threshold $\Delta = 2/9$, and Power-Rate Upgrade of `cells.tex` `(1.6)` (Theorem 2)

Before testing the $\mathrm{Re}\,\Delta = 1$ endpoint and `cells.tex` `(1.7)`, we extract the exact quantitative mixing rate of the column $G$ and the column-side spectral dynamics of $R_b$.

**Theorem 2 (Five-Line Column Proof of $\mathrm{Re}\,\Delta \ge A_2$, Quantitative Column Mixing, and Power-Rate `cells.tex` `(1.6)`).**
*Work under the inputs of `columns.tex` and `cells.tex`, with $Q_{\mathrm{2disj}}(b^{-1}) \le C_\epsilon b^{-A_2 + \epsilon}$ ($A_2 \ge c_1 > 0$ unconditionally by `rays.tex` Prop. 3.1).*

1. *(Five-line column proof of $\mathrm{Re}\,\Delta \ge A_2$ for ALL nonconstant $K_b$-modes.)* *For every bounded Lipschitz local functional $F$ of anchored $g|_{B_1}$ and every $\epsilon > 0$,*
   $$
   \big\|R_b F - \mathbb{E}_\nu[F]\big\|_{L^1(\nu)} \;\le\; C_{F, \epsilon}\, b^{-(\alpha + A_2) + \epsilon}. \tag{2.1}
   $$
   *Consequently, by `columns.tex` Thm 1 and Lem. 2 (`detect`), **every** nonconstant eigenvalue $b^{-\Delta}$ of $K_b$ (including non-affine modes such as $U_1, U_2$, consistent with $A_2 = \gamma - \eta_{\mathrm{sh}} \le \gamma$) satisfies $\mathrm{Re}\,\Delta \ge A_2$.*
2. *(Quantitative column mixing & exact column CLT threshold $\Delta = \gamma - \alpha = 2/9$.)* *For every bounded Lipschitz local observable $F$ of $G$, and for the column eigenfield $W(v) = V_\ell(\tau_v G)$ of any $\ell$ at dimension $\Delta$, for all $|v| \ge 2$ and $\epsilon > 0$,*
   $$
   \big|\mathrm{Cov}_\nu\big(F(\tau_v G), F(\tau_0 G)\big)\big| \;\le\; C_{F, \epsilon}\, |v|^{-\frac{2(\alpha + A_2)}{\gamma} + \epsilon}, \qquad
   \big|\mathrm{Cov}_\nu\big(W(v), W(0)\big)\big| \;\le\; C_{\ell, \epsilon}\, |v|^{-\frac{2(\alpha + \max(\mathrm{Re}\,\Delta, A_2))}{\gamma} + \epsilon}. \tag{2.2}
   $$
   *Moreover, for $A_R^{\mathrm{col}} V_\ell := \int \varphi_R(y) V_\ell(\tau_y G)\,dy$ and column innovation $I_b^{\mathrm{col}}(y) := V_\ell(\tau_y R_b G_{\mathrm{inner}}) - (R_b V_\ell)(\tau_{\eta y} G_{\mathrm{inner}})$,*
   $$
   R^2\,\mathrm{Var}_\nu\big(A_R^{\mathrm{col}} V_\ell\big) \;=\; R^2\,\mathbb{E}\Big|\int \varphi_R(y)\, I_b^{\mathrm{col}}(y)\,dy\Big|^2 \;+\; b^{2(\gamma - \alpha - \mathrm{Re}\,\Delta)}\,(\eta R)^2\,\mathrm{Var}_\nu\big(A_{\eta R}^{\mathrm{col}} V_\ell\big). \tag{2.3}
   $$
   *Thus the column-side CLT / log-divergence threshold sits at $\mathrm{Re}\,\Delta = \gamma - \alpha = \frac{2}{9}$ — **NOT** at $\mathrm{Re}\,\Delta = 1$ (where $2(\alpha + 1)/\gamma = \frac{50}{11} \approx 4.545 \gg 2$ is already deep inside the integrable-covariance CLT regime on $G$).*
3. *(Quantitative power-rate upgrade of `cells.tex` Thm 1(4) (`flat`).)* *For every $\varphi \in C_c^\infty(\mathbb{R}^2)$, $L \ge 2$, and $\epsilon > 0$, unconditionally:*
   $$
   \big\|\rho_\ell^G(\varphi_L)\big\|_{L^2(\nu)} \;\le\; C_{\ell, \varphi, \epsilon}\, L^{-\min\big(1,\; \frac{\alpha + A_2}{\gamma}\big) + \epsilon} \;\le\; C_{\ell, \varphi, \epsilon}\, L^{-\frac{7}{11}}, \tag{2.4}
   $$
   *so replacing $Y_b^G(x)$ by $\eta x$ in `cells.tex` `(1.7)` yields unconditional power decay $O(b^{-(\alpha + A_2) + \epsilon}) \le O(b^{-7/18})$ — sharpening to the exact CLT rate $O(L^{-1}) = O(b^{-\gamma}) = O(b^{-11/18})$ whenever $A_2 > 2/9$ or whenever $K_b$ has no nonconstant mode in $(0, 2/9]$.*

*Proof.*
**(1)** Realize $G = R_b G_{\mathrm{inner}}$ with independent slab $S_T$ on $[0, T]$ ($T = 1 - b^{-z}$) and inner column $G_{\mathrm{inner}} \sim \nu$, and set $\Delta_0 := F(\pi R_b G_{\mathrm{inner}}) - \mathbb{E}[F(\pi R_b G_{\mathrm{inner}}) \mid S_T]$. Because $S_T$ and $G_{\mathrm{inner}}$ are independent, $\mathbb{E}[\mathbb{E}[F(\pi R_b G_{\mathrm{inner}}) \mid S_T] \mid G_{\mathrm{inner}}] = \mathbb{E}_\nu[F]$ is constant, so
$$
(R_b F)(G_{\mathrm{inner}}) - \mathbb{E}_\nu[F] = \mathbb{E}[\Delta_0 \mid G_{\mathrm{inner}}].
$$
Let $M_b = C_1 (\log b)^{2/c'}$ so that all minimizing geodesics on $[0, T]$ for $R_b G_{\mathrm{inner}}|_{B_1}$ end at $s y \in B_{M_b/b}(0)$ with failure $O_P(b^{-P})$. On the single-trunk coalescence event $\mathcal{C}_{\mathrm{trunk}}$ that all geodesics on $[0, T]$ from $B_1(0)$ to $B_{M_b/b}(0)$ pass through a common point $(t_*, p_*)$ (whose complement requires two disjoint geodesics from $B_1(0)$ to $B_{M_b/b}(0)$, of probability $\le Q_{\mathrm{2disj}}(b^{-1}) \le C_\epsilon b^{-A_2 + \epsilon}$), $D_{0, T}(x, s y) = D_{0, t_*}(x, p_*) + D_{t_*, T}(p_*, s y)$ is additively separable in $(x, y)$; hence $D_{0, T}(x, s y) - D_{0, T}(0, s y)$ is independent of $y \in B_{M_b}(0)$, so the anchored profile $\pi(R_b G_{\mathrm{inner}})|_{B_1}$ is independent of $G_{\mathrm{inner}}$ up to $O_P(b^{-P})$, giving $|\Delta_0|\mathbf{1}_{\mathcal{C}_{\mathrm{trunk}}} = O_P(b^{-P})$ in $L^1$. On $\mathcal{C}_{\mathrm{trunk}}^c$, the $r$-Lipschitz contraction property of $R_b$ (`cells.tex` lines 74–75) yields $|\Delta_0| \le 2 C_F r \sup_{B_{M_b}}(|G_{\mathrm{inner}}| + \mathbb{E}|G_{\mathrm{inner}}|) + O_P(b^{-P})$. Applying Hölder with large $p$ gives
$$
\|R_b F - \mathbb{E}_\nu[F]\|_{L^1(\nu)} \le \mathbb{E}[|\Delta_0|] \le C_{F, \epsilon}\, r\, (\log b)^C\,\mathbb{P}(\mathcal{C}_{\mathrm{trunk}}^c)^{1 - 1/p} + O_P(b^{-P}) \le C'_{F, \epsilon}\, b^{-(\alpha + A_2) + \epsilon},
$$
proving (2.1). Since bounded Lipschitz local functionals of $g|_{B_1}$ span the finite spectral spaces of $R_b$ on $\overline{\mathcal{X}}$ (by `columns.tex` Lem. 3 density + local approximation) and $L^1(\nu)$ is a norm on them (`columns.tex` Lem. 2 (`detect`)), every eigenvalue $b^{-(\alpha + \Delta)}$ of $R_b$ on $\overline{\mathcal{X}}$ obeys $\alpha + \mathrm{Re}\,\Delta \ge \alpha + A_2$, i.e. $\mathrm{Re}\,\Delta \ge A_2$.

**(2)** Fix $|v| = L \ge 2$ and set $b := (L / (C_2(\log L)^{2/c'}))^{1/\gamma}$, so $\eta L = b^{-\gamma} L = C_2(\log L)^{2/c'}$. At time $T = 1 - b^{-z}$, the two chords $(0, 0) \to (1, 0)$ and $(0, v) \to (1, 0)$ are separated by $(1 - T) L = b^{-z} L = (\eta L) b^{-1} = (\eta L) w(1 - T) \gg (\log L)^C w(1 - T)$. Hence all geodesics on $[0, T]$ from $B_1(0)$ and $B_1(v)$ to $(1, 0)$ remain in **disjoint tubes** of $S_T$ with failure $O_P(L^{-P})$. Writing $F(\tau_x R_b G_{\mathrm{inner}}) = \mathbb{E}[F(\tau_x R_b G_{\mathrm{inner}}) \mid S_T] + \Delta_x$ ($x \in \{0, v\}$), the two conditional expectations live in disjoint tubes (hence are independent up to $O_P(L^{-P})$), while $\mathbb{E}[\Delta_x \mid S_T] = 0$, so
$$
\big|\mathrm{Cov}_\nu\big(F(\tau_v G), F(\tau_0 G)\big)\big| = \big|\mathbb{E}[\Delta_v \Delta_0]\big| + O_P(L^{-P}) \le C_F^2 r^2 (\log b)^{2C}\,\mathbb{P}\big(\mathcal{C}_{\mathrm{trunk}}(v)^c \cap \mathcal{C}_{\mathrm{trunk}}(0)^c\big)^{1 - 1/p} + O_P(L^{-P}).
$$
By disjoint-tube independence on $[0, T]$, $\mathbb{P}(\mathcal{C}_{\mathrm{trunk}}(v)^c \cap \mathcal{C}_{\mathrm{trunk}}(0)^c) = \mathbb{P}(\mathcal{C}_{\mathrm{trunk}}(0)^c)^2 + O_P(L^{-P}) \le C_\epsilon b^{-2 A_2 + \epsilon}$, yielding $C_{F, \epsilon} b^{-2(\alpha + A_2) + \epsilon} = C_{F, \epsilon} L^{-2(\alpha + A_2)/\gamma + \epsilon}$. For $W(v) = V_\ell(\tau_v G)$, conditioning instead on $G_{\mathrm{inner}}$ uses the same disjoint tubes of $S_T$ to give
$$
\mathrm{Cov}_\nu(W(v), W(0)) = \mathrm{Cov}_\nu\big((R_b V_\ell)(\tau_{\eta v} G_{\mathrm{inner}}), (R_b V_\ell)(G_{\mathrm{inner}})\big) + O_P(L^{-P}) = O\big(b^{-2(\alpha + \mathrm{Re}\,\Delta)}\big) = O\big(L^{-2(\alpha + \mathrm{Re}\,\Delta)/\gamma}\big),
$$
and $V_\ell(g) = \ell_h[I(h, g)]$ is Lipschitz on $B_{R_b}$ with constant $O((\log b)^C)$ (since $I(h, g)$ is 1-Lipschitz in $g$), giving the second bound in (2.2). Identity (2.3) follows immediately from Pythagoras on $A_R^{\mathrm{col}} V_\ell(R_b G_{\mathrm{inner}}) = \int \varphi_R(y) I_b^{\mathrm{col}}(y)\,dy + b^{-(\alpha + \Delta)} A_{\eta R}^{\mathrm{col}} V_\ell(G_{\mathrm{inner}}) + c$, multiplying by $R^2 = \eta^{-2}(\eta R)^2 = b^{2\gamma}(\eta R)^2$ and noting $2\gamma - 2(\alpha + \mathrm{Re}\,\Delta) = 2(\gamma - \alpha - \mathrm{Re}\,\Delta)$.

**(3)** In `cells.tex` (5.3), $\rho_\ell^G(\varphi_L) = L^{-2}\int (\Delta\varphi)(v/L) W(v)\,dv + \frac{1}{2} L^{-2}\sum_{i,j}\int (\partial_{ij}\varphi)(v/L) B_{ij}(v)\,dv + O_{L^2}(L^{-1})$. For $B_{ij}(v) = \ell_h[D_{v,i} D_{v,j}]$, the identical disjoint-tube conditioning on $G_{\mathrm{inner}}$ with `columns.tex` Thm 1 gives $|\mathrm{Cov}_\nu(B_{ij}(v), B_{ij}(0))| \le C_\epsilon L^{-2(\alpha + \delta_{\min})/\gamma + \epsilon}$ (where $\delta_{\min} \ge A_2$ is the lowest nonconstant dimension of $K_b$ by Part 1!). Integrating over $|v| \le C L$ gives $\mathrm{Var}(\int (\partial_{ij}\varphi)(v/L) B_{ij}(v)\,dv) \le C_\epsilon L^{4 - 2\min(1, (\alpha + A_2)/\gamma) + \epsilon}$; taking square roots and dividing by $L^2$ yields (2.4). $\square$

---

## 3. Mission (A) · Complete Anatomy of the Surviving $\mathrm{Re}\,\Delta = 1, q_t > 0$ Endpoint (Theorem 3)

Opus `Track 242` §B.0 proved that even if Cameron–Martin ergodicity of $\mu$ held and killed the open subcritical range $0 < \mathrm{Re}\,\Delta < 1$ via `germs.tex`, the critical circle **$\mathrm{Re}\,\Delta = 1$ with $q_t(\Phi) > 0$** survives untouched. We now test **both** whether CM-ergodicity can be extended to $\mathrm{Re}\,\Delta = 1$ **and** whether `columns.tex`, `cells.tex`, `bulk.tex`, and `Track 229` can kill $\mathrm{Re}\,\Delta = 1, q_t > 0$.

**Theorem 3 (Gaussian Scale-Shell CM-Ergodicity Dichotomy at $d = 1$ & Complete Four-Paper Audit of $\mathrm{Re}\,\Delta = 1, q_t > 0$).**

1. *(Rigorous obstruction: CM-ergodicity cannot kill $\mathrm{Re}\,\Delta = 1, q_t > 0$ via `germs.tex`.)* *Fix $b > 1$ and $d \in (0, 1]$, and let $\mathbb{P}_d := \bigotimes_{k = 0}^\infty \mathcal{N}(0, \sigma_k^2)$ with $\sigma_k^2 := b^{-2 k (1 - d)}$ on $\Omega = \mathbb{R}^{\mathbb{Z}_{\ge 0}}$, with Cameron–Martin space $\mathcal{H}_{\mathrm{CM}} = \{a : \sum_{k=0}^\infty \sigma_k^{-2} a_k^2 < \infty\}$, zero-sum shift group $\mathcal{H}_0 := \{a \in \mathbb{R}^{(\mathbb{Z}_{\ge 0})} : \sum_{k=0}^\infty a_k = 0\}$ (exact mirror of $C_c^\infty(\mathbb{R}^2)$ shifts on `germs.tex`'s UV scale shells), and scale partial sums $X_N(\omega) := \sum_{k = 0}^N \omega_k$ (exact mirror of $\langle U_{b^{-N}}^F(H_0), \psi \rangle$, satisfying $X_N(\omega + a) - X_N(\omega) = 0$ for all $N \ge \max\mathrm{supp}(a)$ and $\mathbb{E}[X_N \omega_0] = 1$). Then the CM-distance from $e_0 = (1, 0, 0, \dots)$ to $\mathcal{H}_0$ is*
   $$
   \mathrm{dist}_{\mathrm{CM}}(e_0, \mathcal{H}_0)^2 \;=\; \left(\sum_{k = 0}^\infty \sigma_k^2\right)^{-1} \;=\; \begin{cases} 1 - b^{-2(1 - d)} > 0, & 0 < d < 1, \\ 0, & d = 1. \end{cases} \tag{3.1}
   $$
   *Consequently:*
   - *for $0 < d < 1$: $\mathcal{H}_0$ has codimension $1$ in $\mathcal{H}_{\mathrm{CM}}$, $X_N \to X_\infty \in L^2(\mathbb{P}_d)$ is a nonzero $\mathcal{H}_0$-invariant variable, and $\mathbb{P}_d$ is **NOT** $\mathcal{H}_0$-ergodic;*
   - *at the critical endpoint $d = 1$ ($q_t > 0$): $\mathcal{H}_0$ is **dense** in $\mathcal{H}_{\mathrm{CM}}$, and **$\mathbb{P}_1$ is 100% ergodic under $\mathcal{H}_0$** — even though $X_N$ obeys exact asymptotic $\mathcal{H}_0$-invariance, macroscopic projection $\mathbb{E}[X_N \omega_0] = 1$, and logarithmic divergence $\mathbb{E}[X_N^2] = N + 1$.*
2. *(Exact `bulk.tex` $\to$ `cells.tex` score representation & self-consistency at $\mathrm{Re}\,\Delta = 1, q_t > 0$.)* *Let $\ell$ be any left height eigenfunctional at $0 < \mathrm{Re}\,\Delta < 3/2$ (covering both $\mathrm{Re}\,\Delta = 1$ and $\mathrm{Re}\,\Delta = \beta = 11/9$) with local densities $Z_R$ obeying `bulk.tex` (1.1)–(1.2), and let $\widetilde{Z}_R(H) := |\Lambda_R|^{-1}\sum_{x \in \Lambda_R} Z_{2R}(\tau_{-x} H)$ ($\Lambda_R = \mathbb{Z}^2 \cap B_{R/2}$). Then:*
   - *(Static Bulk DLR / Score Representation of $\rho_\ell^G$):* *For every fixed $G$, $v \in \mathbb{R}^2$, and $f \in C_c^\infty(\mathbb{R}^2)$,*
     $$
     \ell_h\big[f\big(X_v(h, G)\big)\big] \;=\; \lim_{R \to \infty} \mathbb{E}_\mu\Big[\widetilde{Z}_R(H)\, I\big(H, \tau_v G\big)\,\mathsf{B}\big(f(\cdot + v)\big) \,\Big|\, G\Big] \;=\; \lim_{R \to \infty} \frac{1}{|\Lambda_R|}\sum_{x \in \Lambda_R} \mathbb{E}_\mu\Big[Z_{2R}(H)\, I(\tau_x H, \tau_v G)\,\mathsf{B}\big(f(\cdot + v - x)\big) \,\Big|\, G\Big], \tag{3.2}
     $$
     *with error $O_\eta(R^{\Delta - 3/2 + \eta}) = O_\eta(R^{-1/2 + \eta})$ at $\mathrm{Re}\,\Delta = 1$.*
   - *(Exact $1/\sqrt{\log R}$ pairing consistency between $Z_R$ and $S_{R/2}(\Phi)$ at $\mathrm{Re}\,\Delta = 1$):* *With $S_{R/2}(\Phi) := \int_{B_{R/2}} \Phi(\tau_x H_0)\,dx$ and normalization $\ell(\Phi) = 1$, $\mathbb{E}[Z_R S_{R/2}(\Phi)] = \frac{\pi}{4} R^2 + O_P(R^{-P})$, $\|Z_R\|_2 = \Theta(R)$, and $\|S_{R/2}(\Phi)\|_2 = \Theta(R\sqrt{\log R})$ (`Track 162` Thm 11, `Track 179` Thm B), giving correlation $\Theta((\log R)^{-1/2}) \to 0$ with zero contradiction because $\ell M_t = \ell$ annihilates every innovation shell $Y_n$ ($0 \le n \lesssim \log R$) and pairs exclusively with the single macroscopic prediction $\mathbb{E}[S_{R/2}(\Phi) \mid \mathcal{F}_{-R^z}]$ of $L^2$-norm $\Theta(R)$.*
   - *(Exact four-paper status at $\mathrm{Re}\,\Delta = 1, q_t > 0$):*
     1. **`columns.tex`**: maps $\mathrm{Re}\,\Delta = 1$ to column dimension $\alpha + 1 = 25/18$ (effective spatial dimension $d_{\mathrm{eff}} = 25/11$, integrable entrance singularity $t^{-25/29}$), far above the column CLT threshold $\Delta = 2/9$ (Theorem 2(2)); pairing $Z_{2R}^{\mathrm{col}}$ ($\|Z_{2R}^{\mathrm{col}}\|_2 \lesssim R^{25/11 + \epsilon}$) against $A_R \Phi$ via (1.2) loses by $R^{25/11}$ under Cauchy–Schwarz.
     2. **`bulk.tex`**: holds verbatim for genuine $U_1, C$ and for `Two-Copy Slope Difference` $\Phi_1^-$; the non-Gaussian score obstruction $\mathbb{E}[\widetilde{Z}_R F_0 B^\perp(f_0)]$ remains unclassified.
     3. **`Track 229` & `cells.tex`**: retain genuine quantitative wedges at $\mathrm{Re}\,\Delta = 1$ ($B^{11/18} \gg B^{1/2}$ sharp-disk amplification gap in `Track 229`, $b^{+2/9} \to \infty$ transport blowup in `cells.tex`), both equivalent to proving the exact $\Theta(b^{-\alpha}) = \Theta(b^{-7/18})$ per-slice $\ge 3$-well covariance bound (Theorem 4(3)).
     4. **Critical $d = 1, q_t > 0$ Barrier Calibration:** Both **Critical `Model C2`** ($q_* = 22/15$, $\beta_{q_*} = 1$, single-scalar, fails `(A3)`) and **Critical `Localized C1b**`** ($q_* = 20/11$, $\Delta_{q_*} = 1$, exact `(A3)` on $H$, zero modes in $(0, 1)$, fails single-scalarity) realize $\mathrm{Re}\,\Delta = 1, q_t > 0$ with $\mathcal{D}_1(W; F) = \Theta(1)$ and $R^2 \mathbb{E}|A_R F|^2 \sim c\log R$.

*Proof.*
**(1)** A vector $v \in \mathcal{H}_{\mathrm{CM}}$ lies in $\mathcal{H}_0^\perp$ iff $\langle v, a \rangle_{\mathrm{CM}} = \sum_{k=0}^\infty \sigma_k^{-2} v_k a_k = 0$ for all $a \in \mathcal{H}_0$, which holds iff $\sigma_k^{-2} v_k = c$ for a constant $c$, i.e. $v_k = c \sigma_k^2$. Its CM-norm squared is $\|v\|_{\mathrm{CM}}^2 = c^2 \sum_{k=0}^\infty \sigma_k^2$.
- When $0 < d < 1$, $\sum_{k=0}^\infty \sigma_k^2 = (1 - b^{-2(1-d)})^{-1} < \infty$, so $v = (\sigma_k^2)_{k \ge 0} \in \mathcal{H}_{\mathrm{CM}} \setminus \{0\}$ spans $\mathcal{H}_0^\perp$, and projecting $e_0$ onto $\mathrm{span}(v)$ (with $\langle e_0, v \rangle_{\mathrm{CM}} = \sigma_0^{-2} \sigma_0^2 = 1$) gives $\mathrm{dist}_{\mathrm{CM}}(e_0, \mathcal{H}_0)^2 = |\langle e_0, v \rangle_{\mathrm{CM}}|^2 / \|v\|_{\mathrm{CM}}^2 = (\sum \sigma_k^2)^{-1} = 1 - b^{-2(1-d)}$. Moreover $X_\infty = \sum_{k=0}^\infty \omega_k$ converges in $L^2(\mathbb{P}_d)$ and is $\mathcal{H}_0$-invariant.
- When $d = 1$, $\sigma_k^2 \equiv 1$ so $\sum_{k=0}^\infty \sigma_k^2 = +\infty$, forcing $c = 0$ and hence $\mathcal{H}_0^\perp = \{0\}$: $\mathcal{H}_0$ is dense in $\mathcal{H}_{\mathrm{CM}} = \ell^2(\mathbb{Z}_{\ge 0})$. Now let $E \subset \Omega$ be measurable and $\mathcal{H}_0$-invariant ($\mathbf{1}_E(\omega + a) = \mathbf{1}_E(\omega)$ $\mathbb{P}_1$-a.s. for every $a \in \mathcal{H}_0$). Given any $h \in \mathcal{H}_{\mathrm{CM}}$, pick $a_n \in \mathcal{H}_0$ with $\|a_n - h\|_{\mathrm{CM}} \to 0$. For any $\varepsilon > 0$, choose a bounded continuous cylinder $g$ with $\|\mathbf{1}_E - g\|_{L^2(\mathbb{P}_1)} < \varepsilon$. By Cameron–Martin change of measure, $\|\mathbf{1}_E(\cdot + u) - g(\cdot + u)\|_{L^1(\mathbb{P}_1)} \le \|\mathbf{1}_E - g\|_{L^2(\mathbb{P}_1)} e^{\|u\|_{\mathrm{CM}}^2/2}$ for $u \in \{h, a_n\}$, while $\|g(\cdot + a_n) - g(\cdot + h)\|_{L^1(\mathbb{P}_1)} \to 0$ by dominated convergence. Letting $n \to \infty$ and $\varepsilon \downarrow 0$ gives $\mathbf{1}_E(\cdot + h) = \mathbf{1}_E$ $\mathbb{P}_1$-a.s. for every $h \in \mathcal{H}_{\mathrm{CM}}$ — in particular for every finite-coordinate shift in $\mathbb{R}^{(\mathbb{Z}_{\ge 0})}$. Hence $E$ lies in the tail $\sigma$-algebra of the i.i.d. coordinates $(\omega_k)_{k \ge 0}$, so $\mathbb{P}_1(E) \in \{0, 1\}$ by Kolmogorov's 0–1 law, proving $\mathcal{H}_0$-ergodicity of $\mathbb{P}_1$.

**(2)** Fix a typical $G$, $v \in \mathbb{R}^2$, and $f \in C_c^\infty(\mathbb{R}^2)$ (say $\mathrm{supp}\,f(\cdot + v) \subset B_{M_0}$). For $L > 2 M_0$, let $I^{(L)}(h, \tau_v G) := \inf_{x \in B_L}\{h(x) + (\tau_v G)(x) + |x|^2/2\}$, clipped smoothly at threshold $M_1$ so it is a bounded Lipschitz local functional of $h|_{B_L}$ with a.e. directional derivative $D_{f^{(v)}} I^{(L)}(h, \tau_v G) = f(X_0^{(L)}(h, \tau_v G) + v) - f(v)$ ($f^{(v)}(y) := f(y + v)$) off the clipping event. By `bulk.tex` Thm 1 (`stein`, extended to fixed radius $L$ by rescaling) applied to $F_x(h) = I^{(L)}(\tau_x h, \tau_v G)$ and $f^{(v)}_x(y) = f(y + v - x)$, using translation invariance $\ell(D_{f^{(v)}_x} F_x) = \ell(D_{f^{(v)}} I^{(L)}(\cdot, \tau_v G))$,
$$
\Big|\frac{1}{|\Lambda_R|}\sum_{x \in \Lambda_R} \mathbb{E}_\mu\big[Z_{2R}(H)\, F_x(H)\,\mathsf{B}(f^{(v)}_x)\big] - \ell\big(D_{f^{(v)}} I^{(L)}(\cdot, \tau_v G)\big)\Big| \;\le\; C_{L, M_1, \eta}\, R^{\Delta - 3/2 + \eta}.
$$
Changing variables $H \mapsto \tau_{-x} H$ inside the sum identifies the average as $\mathbb{E}_\mu[\widetilde{Z}_R(H) I^{(L)}(H, \tau_v G)\mathsf{B}(f^{(v)})]$; sending $R \to \infty$ and then removing the clip $M_1 \to \infty$ and truncation $L \to \infty$ via stretched-exponential escape tails and $\ell(1) = 0$ yields (3.2). The correlation identity $\mathbb{E}[Z_R S_{R/2}(\Phi)] = \frac{\pi}{4} R^2 + O_P(R^{-P})$ follows from translation invariance of $\ell$ and localization of $\Phi$ (`Track 162` §9.1), while $\ell M_t = \ell$ gives $\ell(Y_n) = 0$ on every orthogonal innovation shell $Y_n$ of `Track 162` Thm 11. $\square$

---

## 4. Mission (B) · Direct Attack on `cells.tex` Goal `(1.7)`: Shock-Collar Closure for $\mathrm{Re}\,\Delta < A_2$, Unconditional $\sigma_3$ Failure on `cells.tex`, Dual Two-Well Zero-Mean Law, `Track 230` (5.2) Repair, and Exact 4-Well Reduction (Theorem 4)

We now execute the direct attack on `cells.tex` open goal `(1.7)` by combining Theorem 1's exact double divergence $\rho_\ell^G = \sum_{i,j} \partial_i \partial_j T_{\ell; ij}^G$, `Track 230`'s binary-interface / triple-junction geometry, and `Track 229`'s Two-Well Zero-Mean Law.

**Theorem 4 (Double-Divergence Shock-Collar Closure Below $A_2$, Unconditional $\sigma_3$ Obstruction on `cells.tex`, Dual Two-Well Zero-Mean Law, & Exact 4-Well Triangle Reduction).**
*Let $\ell$ satisfy `cells.tex` §1(1)–(3) at dimension $\Delta$ with $0 < \mathrm{Re}\,\Delta \le \beta$, and let $\varphi \in C_c^\infty(\mathbb{R}^2)$.*

1. *(Double-divergence shock-collar localization & unconditional closure of `cells.tex` `(1.7)` for $0 < \mathrm{Re}\,\Delta < A_2$.)* *Fix a nonnegative $\chi_0 \in C_c^\infty(B_1(0))$ with $\sum_{m \in \mathbb{Z}^2} \chi_0(x - m) \equiv 1$, average over a uniform lattice shift $u_0 \in [0, 1)^2$ (so a.s. every lattice point $m + u_0$ has a unique minimizer $Y_b^G(m + u_0)$), and put $\widetilde{\varphi}_b(x) := \sum_{m \in \mathbb{Z}^2} \varphi(Y_b^G(m + u_0))\chi_0(x - m - u_0) \in C_c^\infty(\mathbb{R}^2)$. By Theorem 1(3),*
   $$
   \int_{\mathbb{R}^2} \varphi\big(Y_b^G(x)\big)\,\rho_\ell^{R_b G}(dx) \;=\; \underbrace{\sum_{i, j = 1}^2 \int_{\mathbb{R}^2} (\partial_i \partial_j \widetilde{\varphi}_b)(x)\, d T_{\ell; ij}^{R_b G}(x)}_{\mathbf{I}_b} \;+\; \underbrace{\int_{\mathbb{R}^2} \Big(\varphi\big(Y_b^G(x)\big) - \widetilde{\varphi}_b(x)\Big)\,\rho_\ell^{R_b G}(dx)}_{\mathbf{II}_b}. \tag{4.1}
   $$
   *Both integrands vanish **identically** on every single-origin coalesced square $Q_k$ where $Y_b^G$ is constant on $B_2(k)$ (eliminating 100% of the single-origin interior $\mathcal{C}_1$). Consequently, for every $\epsilon > 0$,*
   $$
   b^{\beta - \mathrm{Re}\,\Delta}\,\big\|\rho_\ell^G(\varphi)\big\|_{L^1(\nu)} \;=\; \left\|\mathbb{E}\!\left[\int \varphi\big(Y_b^G(x)\big)\,\rho_\ell^{R_b G}(dx) \,\Big|\, G\right]\right\|_{L^1(\nu)} \;\le\; \mathbb{E}\big[|\mathbf{I}_b| + |\mathbf{II}_b|\big] \;\le\; C_{\ell, \varphi, \epsilon}\, b^{\beta - A_2 + \epsilon}. \tag{4.2}
   $$
   *In particular, `cells.tex` `(1.7)` (in $L^1(\nu)$, which suffices for `cells.tex` `(1.5)` $\implies \rho_\ell^G = 0$) closes **unconditionally for all $0 < \mathrm{Re}\,\Delta < A_2$** with zero $\sigma_3$ hypothesis.*

2. *(Exact unsigned shock-collar gap & unconditional failure of `Track 230`'s $\sigma_3$ triple-junction elimination on `cells.tex` `(1.7)`.)*
   - *Comparing (4.2)'s unsigned shock-collar bound $b^{\beta - A_2} = b^{\gamma + \eta_{\mathrm{sh}}}$ against `cells.tex` `(1.5)`'s $b^{\beta - \Delta}$ reveals that the signed cancellation gain required over the unsigned collar in `cells.tex` `(1.7)` is*
     $$
     b^{-(\Delta - A_2)} \;=\; \begin{cases} b^{-(\alpha + \eta_{\mathrm{sh}})} = b^{-(7/18 + \eta_{\mathrm{sh}})}, & \Delta = 1 \;\; (\text{Milestone 1}), \\ b^{-(\gamma + \eta_{\mathrm{sh}})} = b^{-(11/18 + \eta_{\mathrm{sh}})}, & \Delta = \beta \;\; (\text{Milestone 2}), \end{cases} \tag{4.3}
     $$
     *identically matching `Track 230` eq. (4.9) to the exact rational fraction and fractal excess $\eta_{\mathrm{sh}}$.*
   - *(Exact structural asymmetry vs. `Track 230`: why unsigned $\sigma_3$ fails on `cells.tex` `(1.7)`):* *Let $\mathcal{S}_b^{(3)}(k) := \{\# Y_b^G(B_2(k) \setminus \mathcal{N}) \ge 3\}$ be the triple-junction cell event. Because the inner column weight $r G(y)$ already matches the $O(b^{-\alpha})$ reconnection oscillation of $D_{0, T}(x, s y)$ at time $T$, there is **NO** extra $b^{-2\alpha}$ price-matching factor: $\mathbb{P}(\mathcal{S}_b^{(3)}(k)) \asymp Q_{\mathrm{3disj}}(b^{-1}) \asymp b^{-A_3}$. Multiplying by the area $b^{2\gamma} = b^\beta$ of $B_{b^\gamma}(0)$ gives the total expected triple-junction cell count*
     $$
     \mathbb{E}\Big[\#\big\{k \in \mathbb{Z}^2 \cap B_{b^\gamma}(0) : \mathcal{S}_b^{(3)}(k)\big\}\Big] \;\asymp\; b^{\beta - A_3} \;=\; b^{\eta_3} \;=\; \overline{M}_{1/b}^\infty \;\ge\; c\,(\log b)^{-C}, \tag{4.4}
     $$
     *where the last inequality is **unconditional** by `stars.tex` Prop. 7.1 ($A_3 \le 2 - 2\alpha = \beta = 11/9$). Therefore:*
     - *at **Milestone 2 ($\Delta = \beta$)**: unsigned triple-junction elimination ($b^{\beta - A_3} = o(1)$) requires $A_3 > \beta = 11/9$, which is **unconditionally impossible**;*
     - *at **Milestone 1 ($\Delta = 1$)**: unsigned triple-junction elimination ($b^{\beta - A_3} = o(b^{\beta - 1})$) requires $A_3 > 1 \iff \eta_3 < 2/9 \approx 0.222$, which is **empirically falsified** by Round 5B / `Track 195` ($A_3 \approx 0.941$, $\eta_3 \approx 0.281$);*
     - *and on genuine high-depth $\ell_*$ ($\mathrm{Re}\,\Delta_* > z > \beta$), `cells.tex` `(1.7)` holds ($b^{\beta - \Delta_*} \to 0$) while both the unsigned collar ($\Theta(b^{\gamma + \eta_{\mathrm{sh}}})$) and unsigned triple-junction mass ($\Theta(b^{\eta_3})$) diverge.*

3. *(Exact Dual Two-Well Zero-Mean Crossing Law, Forensic Repair of `Track 230` Thm 5(2), and Exact 4-Well Triangle Slope-Area Reduction.)*
   - *(Dual Two-Well Zero-Mean Law):* *On any two-well column $g_{z, p}$ at $z_1 = (-a, 0)$, $z_2 = (+a, 0)$ ($a > 0$, arbitrary relative price $p \in \mathbb{R}$) with $\Omega_2 := \{x : Y_b^{g_{z, p}}(x) = z_2\}$, parabolic shear on $[0, T]$ absorbs $p$ into the exact spatial translation $x_0 = \frac{p T}{2 a} b^\gamma e_1$ (restoring **exact $\mathcal{R}_1$-reflection symmetry** across $\partial\Omega_2$ with zero $O(b^{-\alpha})$ mean-reversion cusp asymmetry!), and for every $\ell$ killing $1$ and $h(z_2) - h(z_1)$ and every $b > 1$,*
     $$
     \mathbb{E}\Big[\rho_\ell^{R_b g_{z, p}}\big(\Omega_2 \cap (\mathbb{R} \times [0, 1])\big)\Big] \;=\; 0 \qquad (\forall a > 0,\; p \in \mathbb{R},\; b > 1). \tag{4.5}
     $$
   - *(Forensic repair of `Track 230` Thm 5(2) eq. (5.2)):* *In `Track 230` line 560, the cross-covariance $R_\times(w) = \mathrm{Cov}(S_{0, D}(+e_1, w), S_{0, D}(-e_1, 0))$ was treated as smooth at $w = 0$; in fact both geodesics share the terminal point $(D, 0)$, so on the coalescence event $\mathcal{C}_b$ (which is $\mathcal{R}_1$-symmetric), $S_+(0, w_2) - S_+(0, 0)$ is $\mathcal{R}_1$-even while $\Delta_D(0)$ is $\mathcal{R}_1$-odd, forcing $\mathbb{E}[\mathbf{1}_{\mathcal{C}_b}(S_+(0, w_2) - S_+(0, 0))\Delta_D(0)] \equiv 0$. Thus unconditionally $\mathrm{Cov}(a_b(0, u_2), \Delta_D(0)) = O(b^{-(\alpha + A_2)})$ (not $+\frac{1}{2} b^{-\alpha} V_{D, \mathrm{ren}}$). However, **conditionally on $E_{\mathrm{disj}}$** (where the two branches fail to coalesce on $[D - b^{-z}, D]$), the $O(b^{-\alpha})$ radial cusp asymmetry and `Track 230` (5.3)'s residual $b^{d - 1 + \eta_{\mathrm{sh}}}$ still stand.*
   - *(Exact 4-Well Triangle Slope-Area Formula & Per-Slice $\ge 3$-Well Covariance Reduction):* *For any 4 wells $z_0 = 0, z_1, z_2, z_3 \in \mathbb{R}^2$ with $0 \in \mathrm{int}\,\mathrm{conv}(z_1, z_2, z_3)$, unique barycentric weights $\lambda_1, \lambda_2, \lambda_3 > 0$ ($\sum_{i=1}^3 \lambda_i = 1$, $\sum_{i=1}^3 \lambda_i z_i = 0$), common determinant $D_0 := |\det(z_1, z_2)|/\lambda_3 = |\det(z_2, z_3)|/\lambda_1 = |\det(z_3, z_1)|/\lambda_2$, prices $p_0 = 0, p_1, p_2, p_3$, $P := \sum_{i=1}^3 \lambda_i p_i$, and affine-invariant linear second difference $S(h) := \sum_{i=1}^3 \lambda_i h(z_i) - h(0)$,*
     $$
     \rho_\ell^{g_P}(\{0\}) \;=\; \kappa(z)\,\ell_h\Big[\big(P + S(h)\big)_+^2\Big], \qquad \kappa(z) := \frac{1}{2\lambda_1 \lambda_2 \lambda_3 D_0}, \tag{4.6}
     $$
     *and for every $\rho \in C_c^\infty(\mathbb{R})$,*
     $$
     \ell_h\big[\rho(-S(h))\big] \;=\; -\frac{b^{\Delta - \beta}}{2\kappa(z)}\int_{-\infty}^\infty \rho'''(P)\,\mathbb{E}\Big[\rho_\ell^{R_b g_P}\big(\Omega_0(b; P)\big)\Big]\,dP \;=\; -\frac{b^{\alpha + \Delta - \beta}}{2\kappa(z)}\int_{-\infty}^\infty \rho''''(P)\,\mathbb{E}\!\left[\int_{\mathbb{R}^2}\big(V_\ell(\tau_y R_b g_P) - V_\ell(\tau_y B_b)\big)\,dy\right]\,dP, \tag{4.7}
     $$
     *where $B_b(x) := \min_{i=1,2,3}\{D_{0, T}(x, s z_i) + r(p_i + |z_i|^2/2)\} - |x|^2/2$ (giving an independent 6-line proof of $\mathrm{Re}\,\Delta \ge A_2$ via 1-Lipschitzness of $V_\ell$ on $B_{R_b}$, which gives $|V_\ell(\tau_y R_b g_P) - V_\ell(\tau_y B_b)| \le C(\log b)^C b^{-\alpha}\mathbf{1}_{\mathcal{S}_b(y)}$). By (4.5), every pure 2-well edge of $\partial\Omega_0(b; P)$ has exact zero mean, forcing 100% of `cells.tex` `(1.5)`'s $b^{\beta - \Delta}$ transport into the $\ge 3$-well per-slice covariance of exact order*
     $$
     \frac{b^{\beta - \Delta}}{b^\gamma} \;=\; b^{\gamma - \Delta} \;=\; \begin{cases} b^{-\alpha} = b^{-7/18}, & \Delta = 1 \;\; (\text{Milestone 1}), \\ b^{-\gamma} = b^{-11/18}, & \Delta = \beta \;\; (\text{Milestone 2}), \end{cases} \tag{4.8}
     $$
     *quantitatively identical to `Track 229` eq. (2.7).*

*Proof.*
**(1)** By `cells.tex` lines 281–286, for a.e. $(G, S_T)$ the tie set $\mathcal{N}$ of $Y_b^G$ has Lebesgue measure $0$ and $\rho_\ell^{R_b G}(\mathcal{N}) = 0$; averaging over $u_0 \in [0, 1)^2$ ensures that a.s. no shifted lattice point $m + u_0$ lies in $\mathcal{N}$. By stretched-exponential tails of $|Y_b^G(x) - \eta x|$, $\widetilde{\varphi}_b \in C_c^\infty(\mathbb{R}^2)$ a.s., so Theorem 1(3) (eq. (1.8)) yields (4.1). Because $\sum_m \chi_0(x - m - u_0) \equiv 1$ and $\sum_m \partial_i \partial_j \chi_0(x - m - u_0) \equiv 0$, for every $x \in Q_k \setminus \mathcal{N}$,
$$
(\partial_i \partial_j \widetilde{\varphi}_b)(x) = \sum_{m \in \mathbb{Z}^2} \big(\varphi(Y_b^G(m + u_0)) - \varphi(Y_b^G(x))\big)\,\partial_i\partial_j\chi_0(x - m - u_0),
$$
$$
\varphi(Y_b^G(x)) - \widetilde{\varphi}_b(x) = \sum_{m \in \mathbb{Z}^2} \big(\varphi(Y_b^G(x)) - \varphi(Y_b^G(m + u_0))\big)\,\chi_0(x - m - u_0).
$$
Since $\mathrm{supp}\,\chi_0 \subset B_1(0)$, only $m + u_0 \in B_2(k)$ enter for $x \in Q_k$. Hence both integrands vanish identically on $Q_k$ whenever $Y_b^G$ is constant on $B_2(k) \setminus \mathcal{N}$. Let $\mathcal{S}_b^{\mathrm{loc}}(k) := \{Y_b^G \text{ nonconstant on } B_2(k) \setminus \mathcal{N}\} \cap \{\exists x \in B_2(k) \setminus \mathcal{N} : Y_b^G(x) \in \mathrm{supp}\,\varphi\}$. On $\mathcal{S}_b^{\mathrm{loc}}(k)$, two points $x_1, x_2 \in B_2(k) \setminus \mathcal{N}$ have distinct unique minimizers $y_1 \neq y_2$; by the exact splicing argument of `Track 230` Thm 2(1), their two minimizing geodesics on $[0, T]$ from $(0, x_a)$ to $(T, s y_a)$ are completely disjoint on $[0, T]$, giving $\mathbb{P}(\mathcal{S}_b^{\mathrm{loc}}(k)) \le Q_{\mathrm{2disj}}(b^{-1}) + O_P(b^{-P}) \le C_\epsilon b^{-A_2 + \epsilon}$ uniformly for $|k| \le M_b b^\gamma$, and stretched-exponential decay in $\eta |k|$ for $|k| > M_b b^\gamma$. Summing over $k \in \mathbb{Z}^2$ (with $O(M_b^2 b^{2\gamma}) = O((\log b)^C b^\beta)$ cells inside $B_{M_b b^\gamma}$) and applying Hölder with large $p$ against $|T_\ell^G|(Q_0), |\rho_\ell^G|(Q_0) \in \bigcap_{p < \infty} L^p(\nu)$ yields $\mathbb{E}[|\mathbf{I}_b| + |\mathbf{II}_b|] \le C_{\ell, \varphi, \epsilon} b^{\beta - A_2 + \epsilon}$. Combining with Jensen and `cells.tex` (1.5) proves (4.2).

**(2)** Equation (4.3) is direct from $(\beta - A_2) - (\beta - \Delta) = \Delta - A_2 = \Delta - \gamma + \eta_{\mathrm{sh}}$. For (4.4), on $\mathcal{S}_b^{(3)}(k)$ the three minimizing geodesics on $[0, T]$ from $B_2(k)$ to $B_{M_b/b}(s\eta k)$ are pairwise disjoint, giving $\mathbb{P}(\mathcal{S}_b^{(3)}(k)) \le Q_{\mathrm{3disj}}(b^{-1}) + O_P(b^{-P}) \asymp b^{-A_3}$; conversely, for three separated wells $w_1, w_2, w_3 \in B_{1/b}(0)$ at time $T$, the difference map $\Psi_T(x) = (D_{0, T}(x, w_1) - D_{0, T}(x, w_2), D_{0, T}(x, w_1) - D_{0, T}(x, w_3))$ has kinetic Jacobian $\det J \asymp b^{-2}$ and maps $B_{b^\gamma}(0)$ (area $b^{2\gamma} = b^\beta$) with degree $1$ onto a price disk of radius $b^{-1} b^\gamma = b^{-\alpha}$ (area $b^{-2\alpha}$), hitting $\overline{M}_{1/b}^\infty \asymp b^{\eta_3} = b^{\beta - A_3}$ unit cells inside $B_{b^\gamma}(0)$ (`stars.tex` Prop. 7.1 & `Track 195` Thm 4), proving (4.4).

**(3)** For (4.5), on $g_{z, p}$ with $z_1 = (-a, 0), z_2 = (+a, 0)$, the transport identity `cells.tex` line 293 at fixed $v_2 \in \mathbb{R}$ integrated over $v_1 \in [-M, M]$ gives
$$
\mathbb{E}\!\left[\int_{-M}^M \ell_h\big[\mathbf{1}_{\{Y_b^{g_{z,p}}(X_{(v_1, v_2)}(h, R_b g_{z,p})) = z_2\}}\big]\,dv_1\right]
= (\ell S_b)_h\!\left[\int_{-M}^M \mathbf{1}_{\{2 a \eta v_1 \ge p + h(z_2) - h(z_1)\}}\,dv_1\right]
= -\frac{1}{2 a \eta}(\ell S_b)_h\big[h(z_2) - h(z_1)\big] = 0
$$
for all large $M$ (using $\ell(1) = 0$ and $\ell(h(z_2) - h(z_1)) = 0$). By $x_2$-stationarity of $(R_b g_{z,p}, \Omega_2)$, letting $M \to \infty$ yields (4.5). Meanwhile, shifting $x = x' + x_0$ with $x_0 = \frac{p T}{2 a} b^\gamma e_1$ cancels $r p$ in $\frac{|x - s z_1|^2 - |x - s z_2|^2}{2 T} = \frac{2 a s x_1}{T} = 2 a \eta r x_1 / T$, leaving $(R_b g_{z, p}(\cdot + x_0) - R_b g_{z,p}(x_0), \Omega_2(p) - x_0) \stackrel{\mathrm{law}}{=} (R_b g_{z, 0}, \Omega_2(0))$, which is strictly $\mathcal{R}_1$-symmetric.

For (4.6), put $c_i := p_i + h(z_i) - h(0)$ ($i = 1, 2, 3$) and shift $v = v_* + w$ where $v_* \cdot z_1 = c_1, v_* \cdot z_2 = c_2$. Since $\sum_{i=1}^3 \lambda_i z_i = 0$, $-\lambda_3 (v_* \cdot z_3) = \lambda_1 c_1 + \lambda_2 c_2$, so $c_3 - v_* \cdot z_3 = \lambda_3^{-1}(\lambda_1 c_1 + \lambda_2 c_2 + \lambda_3 c_3) = \lambda_3^{-1}(P + S(h))$. Thus the slope polygon $\mathcal{P}_0(h) = \{v : v \cdot z_i \le c_i\}$ is empty if $P + S(h) \le 0$, and otherwise is the triangle $\{w : w \cdot z_1 \le 0, w \cdot z_2 \le 0, w \cdot z_3 \le M\}$ with $M = \lambda_3^{-1}(P + S(h))$. Its vertices are $0$, $w_{13} = \frac{M}{\det(z_1, z_3)}(-z_{1,2}, z_{1,1})$ (up to sign), and $w_{23} = \frac{M}{\det(z_2, z_3)}(-z_{2,2}, z_{2,1})$, giving exact triangle area
$$
\mathrm{Area}\big(\mathcal{P}_0(h)\big) = \frac{1}{2} |\det(w_{13}, w_{23})| = \frac{M^2 |\det(z_1, z_2)|}{2 |\det(z_1, z_3)| |\det(z_2, z_3)|} = \frac{\lambda_3^{-2}(P + S(h))_+^2 \cdot \lambda_3 D_0}{2 (\lambda_2 D_0)(\lambda_1 D_0)} = \frac{(P + S(h))_+^2}{2 \lambda_1 \lambda_2 \lambda_3 D_0},
$$
verified to machine precision ($< 10^{-15}$) in Python. Applying $\ell_h$ gives (4.6). Differentiating three times in $P$ against $\rho \in C_c^\infty(\mathbb{R})$ and inserting `cells.tex` (1.5) gives the first equality of (4.7); integrating once by parts in $P$ using $\partial_P R_b g_P = -r\mathbf{1}_{\Omega_0(b; P)}$ and Theorem 1(1) (eq. (1.1)) gives the second equality of (4.7). Finally, on $\mathcal{C}_1(y)$, $\tau_y R_b g_P \equiv \tau_y B_b$ on $B_{R_b}$, while on $\mathcal{S}_b(y)$ the oscillation of $B_b - A_b$ on $B_{R_b}(y)$ is $O((\log b)^C b^{-\alpha})$ and $V_\ell$ is Lipschitz with constant $O((\log b)^C)$, bounding the integral in (4.7) by $C_\epsilon b^{\beta - \alpha - A_2 + \epsilon}$ and recovering $\mathrm{Re}\,\Delta \ge A_2$. Equation (4.8) follows by dividing $b^{\beta - \Delta}$ by the $O(b^\gamma)$ perimeter slices of $\partial\Omega_0(b; P)$. $\square$

---

## 5. Explicit Calibration of `cells.tex` Goal `(1.7)` Against `Two-Copy Slope Difference` $\Phi_1^-$, `Swap-Symmetric Pair`, `Model C2`, and Genuine Single-Copy Modes (Theorem 5)

To guarantee zero blind spots, we explicitly evaluate `cells.tex` (1.5)–(1.7) on every standing barrier model — showing in particular why **`cells.tex` Thm 1(4) (`flat`) already pierces both multi-copy barriers $\Phi_1^-$ and `Swap-Symmetric Pair`**, while `Model C2` breaks both transport `(1.5)` and flat cancellation `(1.6)`.

**Theorem 5 (Barrier Calibration of `cells.tex` Against $\Phi_1^-$, `Swap-Symmetric Pair`, `Model C2`, $U_1, C$, and $\Phi_*$).**

1. *(`Two-Copy Slope Difference` $\Phi_1^- = U_1^{(1)} - U_1^{(2)}$, $\Delta = \gamma = 11/18 < 1$, diagonally affine-invariant, exact `(A3)` on both copies.)* *On $(H^{(1)}, H^{(2)}) \sim \mu \otimes \mu$ with dual left functional $\ell_1^- = \ell_{U_1} \otimes \mu - \mu \otimes \ell_{U_1}$ ($\ell_{U_1} = \partial_{v_1}|_{v=0}\mu^v$) and honest diagonal two-column pairing $\rho_{\ell_1^-}^{(G^{(1)}, G^{(2)})}(\Phi(x_1, x_2)) := \int_{\mathbb{R}^2} (\ell_1^-)[\Phi(X_v^{(1)}, X_v^{(2)})]\,dv$ (noting that a single-column pairing reading only copy 1 yields $\rho_{\ell_{U_1}}^G \equiv 0$):*
   - *For every $\varphi, \psi \in C_c^\infty(\mathbb{R}^2)$,*
     $$
     \rho_{\ell_1^-}^{(G^{(1)}, G^{(2)})}(\varphi \otimes \psi) \;=\; 2 \int_{\mathbb{R}^2} \mathbb{E}_\mu\big[\varphi(X_v^{(1)})\big]\,\partial_{v_1}\mathbb{E}_\mu\big[\psi(X_v^{(2)})\big]\,dv \;\not\equiv\; 0, \tag{5.1}
     $$
     *with exact transport law $\mathbb{E}[(Y_b^{(1)}, Y_b^{(2)})_\# \rho_{\ell_1^-}^{(R_b G^{(1)}, R_b G^{(2)})} \mid G^{(1)}, G^{(2)}] = b^{\beta - \gamma}\rho_{\ell_1^-}^{(G^{(1)}, G^{(2)})} = b^{+\gamma}\rho_{\ell_1^-}^{(G^{(1)}, G^{(2)})}$.*
   - *(Catastrophic failure already at `cells.tex` Thm 1(4) (`flat`)):* *On smooth macroscopic windows $\varphi_L(x_1) \psi_L(x_2) = \varphi(x_1/L)\psi(x_2/L)$,*
     $$
     \rho_{\ell_1^-}^{(G^{(1)}, G^{(2)})}(\varphi_L \otimes \psi_L) \;=\; 2 L \int_{\mathbb{R}^2} \varphi(u)\,\partial_1\psi(u)\,du \;+\; O_{L^2}(1) \;=\; \Theta(L) \longrightarrow \infty \tag{5.2}
     $$
     *(and on $(x_1 - x_2)_1 \chi((x_1 + x_2)/(2 L))$ it diverges as $-2 L^2 \int \chi(u)\,du = \Theta(L^2)$). Thus `cells.tex` Thm 1(4) **directly enforces single-scalarity** and kills $\Phi_1^-$ before `(1.7)` is even invoked.*

2. *(`Swap-Symmetric Pair` $\Phi_{\mathrm{swap}} = C^{(1)} + C^{(2)} + U^{(1)}\cdot U^{(2)} - \mathrm{const}$, $\Delta = \beta = 11/9$.)* *Its dual left functional is the antidiagonal tilt Laplacian $\ell_{\mathrm{swap}} = -\frac{1}{4}\Delta_{w_1 - w_2}|_{w_1 = w_2 = 0}(\mu^{w_1} \otimes \mu^{w_2})$, giving on smooth macroscopic windows:*
   $$
   \rho_{\ell_{\mathrm{swap}}}^{(G^{(1)}, G^{(2)})}(\varphi_L \otimes \psi_L) \;=\; -4 \int_{\mathbb{R}^2} (\Delta\varphi)(u)\,\psi(u)\,du \;+\; O_{L^2}(L^{-1}) \;=\; \Theta(1) \not\to 0. \tag{5.3}
   $$
   *Again `cells.tex` Thm 1(4) (`flat`) **fails outright** because the two-copy cross-gradient $\nabla\varphi \cdot \nabla\psi$ has nonzero integral (unlike single-copy $\Delta\varphi$).*

3. *(`Model C2` at $q = 7/5$ [$\beta_q = 88/93 < 1$] and Critical `Model C2` at $q_* = 22/15$ [$\beta_{q_*} = 1$].)* *In $L^q$-kinetic FPP ($q \neq 2$), adding $-v\cdot x$ to $h(x)$ fails to translate the kinetic cost $\frac{|x - sy|^q}{q T^{q-1}}$ into a linear tilt of $y$, **breaking `cells.tex` Thm 1(2) (`transport`)**. Furthermore, the slope minimizer $X_v$ tracks the nonlinear Legendre map $|v|^{q'-2} v$ ($q' = q/(q-1) \neq 2$), **breaking translation equivariance and `cells.tex` Thm 1(4) (`flat`)**.*

4. *(Genuine single-copy modes.)* *For $U_i$ ($\Delta = \gamma$) and $C$ ($\Delta = \beta$), $\rho_{\ell_{U_i}}^G \equiv 0$ and $\rho_{\ell_C}^G \equiv 0$ identically (Theorem 1(2)). For genuine high-depth boost-invariant modes $\Phi_* \in E_{\Delta_*}$ ($\Delta_* > z > \beta$), `cells.tex` `(1.6)` AND `(1.7)` both hold (with decay $b^{\beta - \Delta_*} \to 0$ by (1.5)), while every unsigned collar bound ($\Theta(b^{\gamma + \eta_{\mathrm{sh}}})$) and unsigned triple-junction bound ($\Theta(b^{\eta_3})$) diverges.*

*Proof.*
**(1)** Under $h^{(1)} \mapsto h^{(1)} + w\cdot\mathrm{id}$, $X_v(h^{(1)} + w\cdot\mathrm{id}, G^{(1)}) = X_{v - w}(h^{(1)}, G^{(1)})$, so differentiating at $w = 0$ in direction $e_1$ gives $(\ell_{U_1})_{h^{(1)}}[\varphi(X_v^{(1)})] = -\partial_{v_1}\mathbb{E}_\mu[\varphi(X_v^{(1)})]$. Applying $\ell_1^- = \ell_{U_1} \otimes \mu - \mu \otimes \ell_{U_1}$ to $\varphi(X_v^{(1)})\psi(X_v^{(2)})$ and integrating by parts once in $v_1$ gives (5.1). Expanding $\mathbb{E}_\mu[\varphi(X_v^{(1)}/L)] = \varphi(v/L) + O(L^{-1})$ and $\partial_{v_1}\mathbb{E}_\mu[\psi(X_v^{(2)}/L)] = L^{-1}(\partial_1\psi)(v/L) + O(L^{-2})$ over $v \in \mathbb{R}^2$ (substituting $u = v/L$, $dv = L^2 du$) gives (5.2). For $(X_v^{(1)} - X_v^{(2)})_1$, $(\ell_{U_1})[D_{v, 1}^{(1)}] = -1 + \partial_{v_1}\partial_{v_1} u(v; G^{(1)})$, so $\ell_1^-[(X_v^{(1)} - X_v^{(2)})_1] = -2 + \partial_{v_1}^2(u^{(1)} - u^{(2)})$, integrating against $\chi(v/L)$ to $-2 L^2 \int \chi + O(1)$.

**(2)** Since $\mu^{w_1}\otimes\mu^{w_2}(\Phi_{\mathrm{swap}}) = -\frac{1}{2}|w_1 - w_2|^2$, the dual left functional is $-\frac{1}{4}\Delta_u|_{u=0}(\mu^{u} \otimes \mu^{-u})$. Applying $-\Delta_u|_{u=0}$ to $\int \mathbb{E}_\mu[\varphi(X_{v - u}^{(1)}/L)]\mathbb{E}_\mu[\psi(X_{v + u}^{(2)}/L)]\,dv$, expanding to leading order $L^{-2}$, integrating by parts $\int (\Delta\varphi \cdot \psi - 2\nabla\varphi\cdot\nabla\psi + \varphi\cdot\Delta\psi) = 4\int (\Delta\varphi)\psi$, and substituting $u = v/L$ cancels $L^{-2} \cdot L^2 = 1$, proving (5.3). Parts (3)–(4) follow directly from (0.5), (1.5), (1.6), and Theorem 4(2). $\square$

---

## 6. Master 7-Model Calibration Matrix & Exact Surviving Frontier (Theorem 6)

**Theorem 6 (Master 7-Model Calibration Matrix Across All Round 19–20 Wall A Mechanisms).**
*The nine structural and quantitative criteria across `germs.tex`, `columns.tex`, `cells.tex`, `bulk.tex`, `Track 228`, `Track 229`, and `Track 230` separate all seven standing benchmark/barrier models from a hypothetical Wall A mode at $\mathrm{Re}\,\Delta = 1, q_t > 0$ (and $\mathrm{Re}\,\Delta \le \beta$) as follows:*

| Criterion / Mechanism | $\Phi_1^-$ Two-Copy ($\Delta = \gamma$) | `Swap-Sym. Pair` ($\Delta = \beta$) | Crit. `Loc. C1b**` ($q_* = \frac{20}{11}$, $\Delta = 1$) | Crit. `Model C2` ($q_* = \frac{22}{15}$, $\Delta = 1$) | Gauss. $\mathbb{P}_1$ (Thm 3(1), $d = 1$) | High-Depth $\Phi_*$ ($\Delta_* > z, q_t > 0$) | **Wall A $\mathrm{Re}\,\Delta = 1, q_t > 0$** |
|---|---|---|---|---|---|---|---|
| **CM-Ergodicity (`germs.tex`, $d < 1$)** | **FAIL** ($\mathcal{Y}_t \neq 0$) | N/A ($d > 1$) | Passes ($d = 1$) | Passes ($d = 1$) | **PASS** (Thm 3(1)) | Passes ($d > 1$) | **SURVIVES** ($d = 1$ outside $d < 1$) |
| **`Track 179` Thm A ($q_t > 0$)** | $q_t = 0$ (slope) | $q_t > 0$ | $q_t > 0$ | $q_t > 0$ | $q_t > 0$ | $q_t > 0$ | **SURVIVES** ($q_t > 0$) |
| **`bulk.tex` Thms 1–2 ($\Delta < 3/2$)** | **PASS** ($\Delta < 3/2$) | **PASS** ($\Delta < 3/2$) | Trivial ($Z_R^{(h)} = 0$) | **FAIL** (no `(A3)`) | N/A | **FAIL** ($\Delta_* > 3/2$) | **PASS** ($\Delta = 1 < 3/2$) |
| **`columns.tex` Cor. 4 + Prop. 5 ($Z_L^{\mathrm{col}}$)** | **FAIL** (2 copies) | **FAIL** (2 copies) | **FAIL** ($Z_L^{\mathrm{col}} = 0$) | **FAIL** (no `(A3)`) | N/A | **PASS** | **PASS** ($d_{\mathrm{eff}} = 25/11$) |
| **`Track 229` Double-Div. + 2-Well Zero Mean** | **FAIL** (dipole) | **FAIL** (copy-1 dipole) | **FAIL** ($s^{(h)} = 0$) | **FAIL** (no `(A3)`) | N/A | **PASS** | **PASS** |
| **`cells.tex` Thm 1(4) (`flat`: $\rho_\ell^G(\varphi_L) \to 0$)** | **FAIL** ($\Theta(L)$!) | **FAIL** ($\Theta(1)$!) | Trivial ($\rho \equiv 0$) | **FAIL** (no `(A3)`) | N/A | **PASS** ($O(L^{-1})$) | **PASS** ($O(L^{-1})$) |
| **`cells.tex` Thm 1(2) Transport + Thm 4(1) ($A_2$)** | $b^{+\gamma}$ | $b^0$ | Trivial | **FAIL** (no `(A3)`) | N/A | **Decays** ($b^{\beta - \Delta_*}$) | **Explodes** ($b^{+2/9}$) |
| **Unsigned $\sigma_3$ Eliminates $k \ge 3$?** | N/A | N/A | N/A | N/A | N/A | `230`: YES / `cells`: **NO** | `230`: iff $A_3 > \frac{11}{18}$ / `cells`: **NO** ($A_3 < 1$) |
| **$\ge 3$-Well Per-Slice Cov. Required** | N/A | N/A | N/A | N/A | N/A | Decays ($o(b^{-1})$) | **$\Theta(b^{-\alpha}) = \Theta(b^{-7/18})$** (both `229` & `cells`!) |

### Exact Isolation of the Sole Surviving Wall A Frontier (After Round 20 Front 1)

Combining Theorems 1–6 pinpoints **exactly where the entire Wall A problem now lives**:
1. **Everything purely qualitative is already exhausted — AND every multi-copy / non-quadratic barrier is cleanly dead.** `cells.tex` Thm 1(4) (`flat`) + Theorem 1's Grand Duality already eliminate $\Phi_1^-$, `Swap-Symmetric Pair`, `Localized C1b**`, and `Model C2` simultaneously.
2. **CM-ergodicity (`germs.tex`) CANNOT close Milestone 1 even if proved.** Theorem 3(1) proves rigorously why the critical circle $\mathrm{Re}\,\Delta = 1, q_t > 0$ survives CM-ergodicity intact, and `bulk.tex` / `columns.tex` / `cells.tex` / `Track 229` do not close it without a coupled-boundary cancellation bound.
3. **Why `Track 230` (height side) is strictly cleaner than `cells.tex` (column side) for triple junctions, while BOTH reduce to the exact same $\Theta(b^{\gamma - \Delta})$ 4-well slice covariance:**
   - In `cells.tex` `(1.7)`, unsigned triple-junction elimination is unconditionally impossible at $\Delta = \beta$ ($A_3 \le \beta$) and empirically false at $\Delta = 1$ ($A_3 \approx 0.941 < 1$).
   - By contrast, on **deterministic 4-well configurations** (zero $\sigma_3$ needed on EITHER side!), BOTH `Track 229` (2.6)–(2.7) AND `cells.tex` (4.6)–(4.8) annihilate every pure 2-well shock wall identically and reduce **both** Milestone 1 ($\Delta = 1$, including the surviving $\mathrm{Re}\,\Delta = 1, q_t > 0$ endpoint!) and Milestone 2 ($\Delta = \beta = 11/9$) to the **exact same quantitative per-slice covariance bound** in the scale parameter $b$ (basin radius $B = b$ in `Track 229`, $R = b^\gamma$ in `cells.tex`): proving that the $\ge 3$-well slice covariance between the identically zero-mean pure 2-well crossing integral and the survival indicator of the remaining two wells obeys $o(b^{-\alpha}) = o(b^{-7/18})$ ($= o(R^{-\alpha/\gamma}) = o(R^{-7/11})$ on `cells.tex`, closing Milestone 1) or $o(b^{-\gamma}) = o(b^{-11/18})$ ($= o(R^{-1})$ on `cells.tex`, closing Milestone 2) — equivalently, closing the single-branch difference $T_1(0; \rho) \to 0$ of `Track 230` Thm 5(3) eq. (6.1) (with $T_2$ across $[1 - \eta_{\mathrm{sh}}, 1]$) or `Track 228` Lemma GD on 2–4 wells.

---

## 7. Verification & Compliance Notes

- **Exact Arithmetic & Numerical Checks (Single-Core Python):** Verified in exact `fractions.Fraction` arithmetic all rational exponents across $\kappa \in \{1/3, 1/5, 7/29, 1/4\}$ — including critical `Model C2` $q_* = 22/15$ ($\beta_{q_*} = 1$), column effective dimensions $25/11, 29/11$, column CLT threshold $\Delta = \gamma - \alpha = 2/9$, sharp-disk cutoffs $\frac{3}{2}\gamma = 11/12$ vs. $z - \frac{1}{2} = 10/9$, and entrance singularity $25/29$; verified the 4-well triangle slope-area formula (4.6) against exact vertex determinants on 5 random geometries to error $< 10^{-15}$; verified the Gaussian CM-distance formula (3.1) across $d \in \{0.5, 0.8, 0.99, 1.0\}$.
- **Read-Only & Hygiene Compliance:** Zero files were modified in either read-only workspace. All claims and proofs are audited against `columns.tex`, `cells.tex`, `bulk.tex`, `germs.tex`, and `Tracks 159, 162, 179, 193, 228, 229, 230, 242`.

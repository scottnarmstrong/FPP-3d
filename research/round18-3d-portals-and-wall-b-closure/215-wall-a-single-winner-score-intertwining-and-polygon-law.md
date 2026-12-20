# Track 215 · Weaponizing Single-Winner $L^p$ Score Intertwining and the Closed-Polygon Law (`Track 193 Thms 15, 17, 19`) Against 2+1D Wall A ($d = 1$ & $d = 11/9$)

## Executive Summary

We systematically weaponize `Track 193 Theorems 15, 17, 19`, `Lemma 16 (53)`, and `Corollary 18` (certified 20/20 `PASS` by Opus `Track 209`) against 2+1D Wall A at both cutoffs ($d = 1$ and $d = \beta = 11/9$, benchmark $\kappa = 7/29$, and general $\kappa \in (1/5, 1/4)$), calibrating every candidate mechanism against exact 1+1D KPZ (`Track 193 Thm 12`), the genuine 2+1D modes ($U_i, C, Q_{ij}^\circ, G_{ij}$), `Swap-Symmetric Pair` (`Track 183 Thm 5.1`), its single-scalar collapse $\widetilde{\Psi}$ (`Track 200 Thm 2.1`), and the repaired `Localized Barrier C1b**` ($q \in (20/11, 2)$, `Track 200 Prop 3.2(3)` + `Track 210` fix).

**Ruthlessly Honest Verdict:** Neither 2+1D Wall A Milestone 1 ($d = 1$) nor Milestone 2 ($d = \beta = 11/9$) is closed unconditionally by `Track 193 (55)–(56)` alone. We prove an exact structural no-go showing why: in genuine single-scalar 2+1D FPP, the single-winner score constraints `(55)–(56)` are satisfied by $U_i$ (at $b^{-1}$), by an unconditionally $\ge 3$-dimensional eigenspace at $b^{-z} = b^{-(\alpha+\beta)}$ (containing spin-$0^+$ $s_C$ and a 2-dimensional spin-$2$ subspace), by the boost-covariant curvature mode $G_{ij}$ (at $b^{-2}$), and by higher non-derivative boost-covariant affine-invariant modes $\Phi_*$ (at $\Delta_* > z$, which also have nonzero basin-integrated score $\mathcal{M}_h^{\Phi_*} \not\equiv 0$). Consequently, **no purely algebraic or symmetry consequence of `(55)–(56)` alone** can force $s_\Phi \equiv 0$ without quantitatively separating the eigenvalue band $[b^{-z}, b^{-1})$ from $b^{-2}$ (margin $2 - z = \alpha = 7/18$) or using dual time stationarity / bulk conservation (`Track 162 Thm 1`, `Track 200 Thm 3.1`).

**However, this investigation establishes six airtight new theorems that completely decode the `(55)–(56)` representation, pierce every remaining multi-copy barrier, and yield sharp new reductions for 2+1D Wall A:**

1. **Exact Score Dictionary, Unconditional $C^\infty$ Winning-Site Density, Mechanism of $\alpha + \beta = z$, and Multiplicity $\ge 3$ at $b^{-z}$ (Theorem 1):**
   - Unconditionally in both 1+1D and 2+1D, the stationary winning-site law $\mu_{\mathrm{win}}(dx) = \mathbb{E}_\mu[\pi^h(dx)]$ has a $C^\infty$ Lebesgue density $f_{X_{1,0}}(x)$ with $\partial_x^m f_{X_{1,0}} / f_{X_{1,0}} \in \bigcap_{p<\infty} L^p(\mu_{\mathrm{win}})$ for all $m$.
   - The 1-point mean derivatives $\Psi_{k,m}(h) := \partial_t^k \partial_y^m|_{t=1,y=0}\mathbb{E}[T_{0,t} h(y)]$ have exact single-winner scores $s_{k,m} = d(\partial_t^k \partial_y^m \pi_{t,y}^h)/d\pi^h \in \bigcap_{p<\infty} L^p(\nu)$ obeying $\mathcal{T}_b s_{k,m} = b^{-(kz + |m|)} s_{k,m}$. This identifies $s_{U_i} = \partial_{y_i}\log\pi_{1,y}^h$ ($b^{-1}$), $s_C = \partial_t\log\pi_{t,0}^h$ ($b^{-z}$), and $s_{G_{ij}} = d(\partial_{y_i}\partial_{y_j}\pi_{1,y}^h)/d\pi^h$ ($b^{-2}$), gives closed-form scores at flat input $h \equiv 0$ and stationary marginals $\rho_\Phi = \mathbb{E}_\mu[\Lambda_h^\Phi]$, and explains **exactly why $\alpha + \beta = z$ holds**: differentiating $\pi_{t,0}^h = \mathbb{E}[(Z_D(\cdot/b))_*\pi_{1+b^z(t-1),0}^{h'}]$ in $t$ pulls down $b^z$, and $z - \alpha = 2\gamma = \beta$ holds if and only if the kinetic exponent is quadratic ($q = 2$).
   - In 1+1D (`Track 193 Thm 12`), $U_1, U_2 \propto C, \Phi_{\mathrm{curv}} = -\frac{1}{2}G_{11}$ are explicitly computed, while the odd cubic tilt mode $U_3$ at $\Delta = 3/2$ is not a 1-point mean derivative yet obeys an exact cubic boost-score ladder. In 2+1D, $\dim(\ker(\mathcal{T}_b - b^{-z} I) \cap L^2_0(\nu)) \ge 3$ holds **unconditionally** (spin-$0^+$ $s_C$ plus a 2-dimensional spin-$2$ subspace), ruling out any 1D-eigenspace strategy at $b^{-z}$.
2. **Decisive Piercing of `Swap-Symmetric Pair`, Its Single-Scalar Collapse $\widetilde{\Psi}$, and Repaired `Localized Barrier C1b**` (Theorem 2):**
   - `Swap-Symmetric Pair` $\Phi_2$ violates single-scalar `(55)–(56)` structurally: its derivative lives on two independent winning-site measures $(\pi^{h^{(1)}}, \pi^{h^{(2)}})$ with cross-copy score dependence and zero cross-copy competition susceptibility $\delta \pi^{h^{(1)}}/\delta h^{(2)} \equiv 0$ (failing single-measure absolute continuity even on diagonal perturbations $g^{(1)} = g^{(2)}$).
   - Collapsing $\Phi_2$ onto a single scalar gives $\widetilde{\Psi} = Q_{\mathrm{tr}} - |U_1|^2 + \mathbb{E}_\mu|U_1|^2$ (`Track 200 Thm 2.1`), whose score $s_{\widetilde{\Psi}} = -2 s_C - 2 U_1\cdot s_{U_1}$ passes **all** static/kinematic score constraints (zero conditional mean, $\bigcap_{p<\infty} L^p(\nu)$, exact `(56)`, exact boost covariance $s_{\widetilde{\Psi}}(A_v h, x) = s_{\widetilde{\Psi}}(h, x+v)$), yet breaks `(55)` by the **exact, provably nonzero** single-scalar defect $\mathcal{T}_b s_{\widetilde{\Psi}} - b^{-z} s_{\widetilde{\Psi}} = -b^{-\alpha} s_{W_{U,b}} \not\equiv 0$ (proved nonconstant via symmetric two-well divergence $W_{U,b}(h_L) \ge c b^{-2\gamma} L^2 \to \infty$).
   - Repaired `Localized Barrier C1b**` ($q \in (20/11, 2)$) has identically zero $h$-score $s_{\Phi_2^{(\psi)}}^{(h)} \equiv 0$, violating injectivity of `Track 193 Thm 19`, and on its auxiliary pair breaks the kinetic collision ($\alpha_q + 2\gamma_q = 1 + \gamma_q \neq z_q$).
3. **Continuous Score Semigroup $\{\mathcal{T}_b\}_{b \ge 1}$, Block-Triangular Matrix on $L^2(\nu)$, Exact $L^p$-Martingale $M_D$ with Universal Rate-$2$ Collision at $\Delta = \beta$, and Exact Boost-Moment-Gradient Ward Identities (Theorem 3):**
   - $\{\mathcal{T}_b\}_{b \ge 1}$ is a continuous Markov contraction semigroup on $L^p(\nu)$ admitting the exact block-triangular decomposition $\mathcal{T}_b = \begin{pmatrix} K_b & 0 \\ \mathcal{B}_b & \mathcal{T}_b^{(0)} \end{pmatrix}$ on $L^2(\nu) = L^2(\mu) \oplus L^2_0(\nu)$ with $\mathcal{T}_b^*|_{L^2(\mu)} = K_b^*$.
   - On the geodesic filtration $\mathcal{G}_D = \sigma(H_0, D_{[0,D]}, Y_D)$ ($D \in [0, 1)$), $M_D := (1 - D)^{-\xi(\alpha+\Delta)} s_\Phi(H_D', Y_D')$ is an exact $L^p$-martingale with exact score Dirichlet rate $2\xi(\alpha + \mathrm{Re}\,\Delta)$: $50/29 \approx 1.724$ at $d = 1$ (half-time variance $69.73\%$), and **exact universal rate $2$** at $d = \beta$ (half-time variance exact $3/4$, independent of $\kappa$ and dimension!).
   - Under Galilean boosts $A_v$, $\pi^{A_v h} = (\tau_{-v})_*\pi^h$ and $s_\Phi(A_v h, x) = s_{\exp(v\cdot H)\Phi}(h, x+v)$. Using a self-scaling linear cutoff $g_{R(\varepsilon)}$ ($R(\varepsilon) = C_0|\log|\varepsilon||^{2/c'}$, keeping $N(h + t g_{R(\varepsilon)}) \le N(h) + 1$ uniformly!), we prove **pointwise everywhere on $\{N(h) < \infty\}$** that every $\Phi \in E^{\le \beta}$ is spatially differentiable with exact **First-Moment / Spatial-Gradient Ward Identity**
     $$\int_{\mathbb{R}^{\dim}} x_i\, s_\Phi(h, x)\, d\pi^h(x) = (H_i \Phi)(h) - (\partial_i \Phi)(h), \qquad \partial_i \Phi \in E_{\Delta + 1} \cap \bigcap_{p<\infty} L^p(\mu).$$
     For every boost-invariant $\Phi \in E_{\mathrm{aff}}^{\le \beta}$, this yields $\mathbb{E}_\nu[x_i s_\Phi] = 0$ and $\int x_i s_\Phi(0, x)\rho_{\mathrm{flat}}(x)\,dx = 0$, while simultaneously proving that $\int x_i s_\Phi(h, x)\, d\pi^h(x) = -\partial_i \Phi(h)$ is **never identically zero** (its vanishing would force $\Phi = 0$ by spatial mixing).
4. **Basin-Integrated Score Measure $\mathcal{M}_h^\Phi$, Exact Equivalence with `Track 162 Thm 10`, and Time-Integrated Borderline at $\alpha + \beta = z$ (Theorem 4 & Proposition 4.2):**
   - Integrating $\Lambda_{\tau_y h}^\Phi(dz - y)$ over $y \in \mathbb{R}^{\dim}$ produces a well-defined signed Radon measure $\mathcal{M}_h^\Phi \ll \rho_1^h$ on every $N(h) < \infty$ with density $m_\Phi = d\mathcal{M}_h^\Phi / d\rho_1^h$ obeying the exact Tonelli–Jensen $L^p$ contraction $\frac{1}{|B_1|}\mathbb{E}_\mu[\int_{B_1} |m_\Phi|^p\, d\rho_1^h] \le \|s_\Phi\|_{L^p(\nu)}^p$.
   - We prove the **exact equivalence** $\mathcal{M}_h^\Phi \equiv 0 \iff q_t(\Phi) = 0 \iff \Phi \in \mathrm{span}\{1, U_1, U_2\} + \sum_i N_i E$, showing $\mathcal{M}_h^\Phi \not\equiv 0$ for every Wall A obstruction (cleanly separating Wall A from $U_i$ and $G_{ij}$, both of which have $\mathcal{M}_h \equiv 0$). Moreover, $\mathcal{M}_h^\Phi$ is pointwise linear-tilt invariant ($\mathcal{M}_{h + v\cdot\mathrm{id}}^\Phi = \mathcal{M}_h^\Phi$) and obeys $\mathcal{M}_h^\Phi = b^{\alpha+\Delta-\dim}\mathbb{E}[(Z_D(\cdot/b))_* \mathcal{M}_{h'}^\Phi]$ (with $\mathcal{M}_h^C = \partial_t|_{t=1}\rho_t^h$).
   - The time-integrated derivative $\Omega_{h, T}^\Phi := \int_0^T \Lambda_h^{M_t \Phi}\,dt$ undergoes an exact integrability transition at $\Delta = \beta$ ($\xi(\alpha+\beta) = 1$): $\|\Omega_{h,T}^C\|_{\mathrm{TV}} = \|\pi_{1+T,0}^h - \pi_{1,0}^h\|_{\mathrm{TV}} \le 2$ telescopes uniformly, whereas spin-$m$ ($m \ge 1$) modes at $\Delta = \beta$ satisfy $\Omega_{0,T}^\Phi(\chi(|x|)\cos(m\theta)) = c_m(\Phi)\log T + O(1)$.
5. **Unconditional Binary-Interface Pushforward Reduction and Conditional Triple-Junction Irrelevance via All-Finite-$L^p$ Scores (Theorem 5):**
   - For every Borel set $A \subset \mathbb{R}^2$, zero total mass $\Lambda_{h'}^\Phi(\mathbb{R}^2) = 0$ eliminates single-color balls up to $O_P(b^{-P})$, giving the unconditional binary-interface identity $\Lambda_h^\Phi(A) = b^{\alpha+\Delta}\mathbb{E}[\mathbf{1}_{\mathcal{E}_{\mathrm{int}}(A; b, R_b)}\Lambda_{h'}^\Phi(\Omega_A(b)) \mid h] + O_P(b^{-P})$ (valid even on `Track 181`'s fractal shock walls) and a 5-line unconditional lower bound $\mathbb{P}_\mu(\mathcal{E}_{\mathrm{int}}(\{x_1 > a\}; b, R_b)) \ge c_\delta b^{-1-\delta}$ from $\Phi = U_1$.
   - Exploiting `Track 193 Thm 17`'s upgrade to **all finite $p < \infty$**, **any** triple-junction bound $\mathbb{P}_\mu(\mathcal{E}_{\ge 3}(b, R_b)) = O(b^{-\sigma_3})$ with $\sigma_3 > \alpha + \mathrm{Re}\,\Delta$ ($> 25/18 \approx 1.389$ for $d = 1$ and $> 29/18 \approx 1.611$ for $d = \beta$ — strictly weaker than geometric codimension $2$, with margin $11/18$ and $7/18$ respectively!) completely eliminates all $k \ge 3$ origins and reduces Wall A strictly to the two-origin interface pushforward $b^{\alpha+d}\mathbb{E}[\mathbf{1}_{\mathcal{E}_2}\Lambda_{h'}^\Phi(\Omega_1)(\delta_{X_1}-\delta_{X_2}) \mid h] \to 0$.
6. **Exact 2-Point Competition Susceptibility $\chi^h$, Curl-Free PDE `(CURL)`, Coalesced-Plateau Annihilation, and Complete Obstruction Audit (Theorem 6):**
   - Using `Track 193 Lem 14`'s separated-slab splitting, we prove that the 2-point competition susceptibility $\chi^h(dx_1, dx_2) = \delta\pi^h(dx_2)/\delta h(x_1)$ is a finite nonnegative symmetric Radon measure on $\{x_1 \neq x_2\}$ (strictly positive on disjoint open balls, with separated Lipschitz bound $0 \le \pi^{h+\varepsilon g_1}(B_2) - \pi^h(B_2) \le C_{K, r_0}\varepsilon\|g_1\|_\infty$). On finite separated wells, $K_{jk}(p) = \partial_{p_k}\pi_j(p) = \rho_{jk}(p)$ ($j \neq k$) is a negative graph Laplacian of exact pairwise tie densities, and `(56)` becomes the exact curl-free PDE $\pi_j \partial_{p_k} s_j - \pi_k \partial_{p_j} s_k = \rho_{jk}(s_k - s_j)$.
   - Splitting $[0, 1]$ at $D = 1 - b^{-z}$ decomposes $\rho_{jk}(p) = \rho_{jk}^{\mathrm{disj}}(p; b) + \rho_{jk}^{\mathrm{coal}}(p; b)$ where $\rho_{jk}^{\mathrm{disj}} = b^\alpha \mathbb{E}[\chi^{h'_p}(\Omega_k \times \Omega_j)] \to 0$ and $\rho_{jk}^{\mathrm{coal}} \to \rho_{jk}$ comes from coalesced plateaus where $A_j - A_k$ is locally constant; by contrast, constant-shift invariance ($\Lambda_{h'_p}^\Phi(\mathbb{R}^2) = 0$) annihilates every coalesced plateau covering $B_{R_b}$, concentrating the entire second derivative $\partial_{p_j}\partial_{p_k}\Phi(h_{z,p})$ onto the rare non-coalesced interface event.

### Master Verdict Table

| Result | Proved Statement | Barriers Pierced / Calibrated | Exact Scope / Remaining Gap |
|---|---|---|---|
| **Theorem 1** (Score Dictionary & $\alpha+\beta=z$) | Unconditional $C^\infty$ density $f_{X_{1,0}}$; exact 1-point lattice $s_{k,m}$ with $\mathcal{T}_b s_{k,m} = b^{-(kz+|m|)}s_{k,m}$; exact 1+1D benchmark ($U_1, U_2, \Phi_{\mathrm{curv}}, U_3$); unconditional $\dim(\ker(\mathcal{T}_b - b^{-z}I)\cap L^2_0(\nu)) \ge 3$ in 2+1D. | Explains $\alpha+\beta=z \iff q=2$ (vs Model C2); rules out 1D-eigenspace proofs at $b^{-z}$. | Genuine modes saturate $b^{-1}$, $b^{-z}$ (mult $\ge 3$), and $b^{-2}$. |
| **Theorem 2** (Critical Barrier Filter) | Exact 2-component failure of `Swap-Symmetric Pair` $\Phi_2$; exact nonzero defect $\mathcal{T}_b s_{\widetilde{\Psi}} - b^{-z}s_{\widetilde{\Psi}} = -b^{-\alpha} s_{W_{U,b}} \not\equiv 0$ on single-scalar collapse $\widetilde{\Psi}$; exact injectivity kill $s^{(h)} \equiv 0$ of repaired `C1b**` ($q \in (20/11, 2)$). | **Simultaneously pierces** `Swap-Symmetric Pair`, $\widetilde{\Psi}$, `C1b*`, and repaired `Localized C1b**`. | Does not exclude single-scalar modes at $\Delta \le \beta$ directly. |
| **Theorem 3** (Semigroup, Martingale $M_D$, & Moment-Gradient Ward) | Continuous $\mathcal{T}_b$ block-triangular on $L^2(\mu)\oplus L^2_0(\nu)$ with $\mathcal{T}_b^*|_{L^2(\mu)} = K_b^*$; exact $L^p$-martingale $M_D$ with universal rate $2$ at $\Delta = \beta$; pointwise spatial differentiability $\int x_i s_\Phi\,d\pi^h = H_i\Phi - \partial_i\Phi$. | Corrects naive $\int x_i s_\Phi\,d\pi^h = 0$ trap (proving $\partial_i\Phi \not\equiv 0$); unconditional $L^p$ differentiability past `162 (5a)`. | Rate-$2$ martingale holds for $s_C$ and $s_{Q^\circ}$ too (needs boost invariance + $\Delta \le \beta$). |
| **Theorem 4 & Prop 4.2** (Basin Score $\mathcal{M}_h^\Phi$ & Time Integral $\Omega_{h,T}^\Phi$) | $\mathcal{M}_h^\Phi \ll \rho_1^h$ in $L^p$, $\mathcal{M}_h^\Phi \equiv 0 \iff q_t(\Phi) = 0$; pointwise linear-tilt invariance $\mathcal{M}_{h+v\cdot\mathrm{id}}^\Phi = \mathcal{M}_h^\Phi$; exact $\Delta = \beta$ integrability borderline for $\Omega_{h,T}^\Phi$. | Cleanly separates Wall A obstructions ($\mathcal{M}_h^\Phi \not\equiv 0$) from $U_i$ and $G_{ij}$ ($\mathcal{M}_h \equiv 0$). | Higher non-derivative affine-invariant modes at $\Delta_* > z$ also have $\mathcal{M}_h^{\Phi_*} \not\equiv 0$. |
| **Theorem 5** (Binary Interface & Triple-Junction Irrelevance) | Unconditional binary-interface identity and 5-line shock lower bound $\mathbb{P}_\mu(\mathcal{E}_{\mathrm{int}}) \ge c_\delta b^{-1-\delta}$; **any** $\sigma_3 > \alpha + \mathrm{Re}\,\Delta$ ($25/18$ or $29/18$) kills all $k \ge 3$ origins and reduces Wall A to 2-origin cancellation. | Works unconditionally on fractal shock walls (`Track 181`); leverages `193 Thm 17` all-finite-$L^p$ upgrade to drop codimension-2 requirement to $25/18$ / $29/18$. | Both $\sigma_3 > \alpha + d$ (on fractal shocks) and 2-origin signed cancellation remain open. |
| **Theorem 6** (2-Point Susceptibility $\chi^h$, `(CURL)`, & Obstruction Audit) | Rigorous symmetric nonnegative Radon measure $\chi^h$ on $\{x_1 \neq x_2\}$; exact graph-Laplacian curl-free PDE `(CURL)` on finite wells; exact coalesced-plateau annihilation of $\partial_{p_j}\partial_{p_k}\Phi$; explicit 2-well formulas and full no-go truth table. | Separates single-scalar competition $\chi^h > 0$ from `Swap-Symmetric Pair` ($\delta\pi^{(1)}/\delta h^{(2)} \equiv 0$). | Proves `(55)–(56)` + `(CURL)` + boost covariance + $\mathcal{M}_h^\Phi \not\equiv 0$ alone cannot close Wall A without quantitatively using $\alpha + \Delta \le z$. |

---

## 0. Standing Conventions, Exact Exponents, and Inputs from `Track 193`

We work under the exact self-similar continuum directed metric inputs of `Track 159 §1` (and `Track 176 Thm 15` for duration variation derivatives, `Rays` stationary tails, and `Track 162 §§1–9`) in transverse dimension $\dim \in \{1, 2\}$, with exponents
$$
2\xi = 1 + \kappa, \qquad z = \frac{1}{\xi} = 2 - \alpha = 1 + \gamma, \qquad \alpha = \frac{\kappa}{\xi} = \frac{2\kappa}{1 + \kappa}, \qquad \gamma = 1 - \alpha = \frac{1 - \kappa}{1 + \kappa}, \qquad \beta = 2\gamma. \tag{0.1}
$$
Observe the universal exact algebraic identities (valid across all $\kappa \in (0, 1/2)$ in quadratic-kinetic directed metrics):
$$
\alpha + \gamma = 1, \qquad \alpha + \beta = z, \qquad \alpha + z = 2, \qquad \xi(\alpha + \beta) = 1, \qquad 2\xi(\alpha + \beta) = 2, \qquad z - \beta = \alpha. \tag{0.2}
$$
At the two reference benchmarks:
- **1+1D ($\dim = 1$, $\kappa = 1/3$):** $(\xi, z, \alpha, \gamma, \beta) = (\frac{2}{3}, \frac{3}{2}, \frac{1}{2}, \frac{1}{2}, 1)$, so $(\alpha + \gamma,\; \alpha + \beta,\; \alpha + z) = (1,\; \frac{3}{2},\; 2)$.
- **2+1D ($\dim = 2$, $\kappa \in (1/5, 1/4)$, benchmark $\kappa = 7/29$):** $(\xi, z, \alpha, \gamma, 1, \beta) = (\frac{18}{29}, \frac{29}{18}, \frac{7}{18}, \frac{11}{18}, 1, \frac{11}{9})$, so
  $$
  \alpha + \gamma = 1, \qquad \alpha + 1 = \frac{25}{18}, \qquad \alpha + \beta = z = \frac{29}{18}, \qquad \alpha + z = 2, \qquad 2\xi(\alpha + 1) = \frac{50}{29}, \qquad 2\xi(\alpha + z) = \frac{72}{29}.
  $$

Profiles $h \in C(\mathbb{R}^{\dim})$ are anchored modulo additive constants ($h(0) = 0$) with growth norm $N(h) := 1 + \sup_x |h(x)|/(1+|x|)^a$ ($\alpha < a < 1$). Operators follow `Track 162` and `Track 180`:
$$
(T_{0,t} h)(y) = \inf_{x \in \mathbb{R}^{\dim}} \{h(x) + D_{0,t}(x, y)\}, \qquad (M_t F)(h) = \mathbb{E}[F(T_{0,t} h)], \qquad (S_c^{\mathrm{prof}} h)(x) = c^\alpha h(x/c),
$$
$$
(S_c F)(h) = F(S_c^{\mathrm{prof}} h), \qquad (\tau_y h)(x) = h(x + y) - h(y), \qquad (R_y F)(h) = F(\tau_y h), \qquad K_c = M_{1 - c^{-z}} S_c = S_c M_{c^z - 1},
$$
and the Galilean boost group $(A_v h)(x) = h(x + v) - h(v) + v\cdot x = (\tau_v h)(x) + v\cdot x$ with nilpotent ladder generators $H_i \in \mathrm{End}(E)$ obeying $\Phi(A_v h) = (\exp(v\cdot H)\Phi)(h)$ and $[D, H_i] = -\gamma H_i$ (`Track 162 Thm 3`, `Track 180 Thm A.1`). By `Track 180 Thm A.2(1)`, every affine-quotient projection $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ is unconditionally boost-invariant ($H_i \Phi = 0$).

For continuous $h$ with $N(h) < \infty$, let $X_{t,y}^h := \arg\min_x \{h(x) + D_{0,t}(x, y)\}$ (a.s. unique by `Track 193 §9.1`) and $\pi_{t,y}^h := \mathcal{L}(X_{t,y}^h)$, writing $\pi^h := \pi_{1,0}^h$ and $\nu(dh, dx) := \mu(dh)\pi^h(dx)$. By `Track 193 Thms 15, 17, 19`:
- Every right spectral vector $\Phi \in E_{\ge d}$ (through $d \in \{1, \beta\}$, or indeed any finite depth $d < s$ by `Track 193 Thm 17`) has at every $h$ with $N(h) < \infty$ a finite signed derivative measure $\Lambda_h^\Phi \ll \pi^h$ of total mass $0$ with density $s_\Phi(h, x) := d\Lambda_h^\Phi / d\pi^h(x) \in \bigcap_{p<\infty} L^p(\pi^h)$ (uniformly on $N(h) \le K$) and $s_\Phi \in \bigcap_{p<\infty} L^p(\nu)$ with $\mathbb{E}_\nu[s_\Phi \mid h] = 0$.
- The map $\Phi \mapsto s_\Phi$ is injective modulo constants on $E_{\ge d}$ and satisfies the exact intertwining and closed-polygon line-integral laws:
  $$
  \mathcal{T}_b s_\Phi = b^{-\alpha} s_{K_b \Phi}, \qquad \Lambda_h^{K_b \Phi} = b^\alpha\,\mathbb{E}\big[(Z_D(\cdot/b))_* \Lambda_{h'}^\Phi\big], \tag{0.3}
  $$
  $$
  \Phi(h + g) - \Phi(h) = \int_0^1 \int_{\mathbb{R}^{\dim}} g(x)\, s_\Phi(h + tg, x)\, d\pi^{h + tg}(x)\, dt \qquad (\forall g \in C_b(\mathbb{R}^{\dim})), \tag{0.4}
  $$
  where $D = 1 - b^{-z}$, $h'(u) = b^\alpha(T_{0,D} h)(u/b)$, $Z_D(w)$ is the selected first-slab origin at $w$, and $(\mathcal{T}_b f)(h, x) = \mathbb{E}_\nu[f(h', x') \mid h, x]$ for $x' \sim \pi^{h'}$ and $x = Z_D(x'/b)$.

---

## 1. Exact Score Dictionary for 1+1D & 2+1D Modes and Anatomy of the $\alpha + \beta = z$ Collision

We first compute $s_\Phi(h, x)$ explicitly for every known right eigenmode in 1+1D (`Track 193 Thm 12`) and 2+1D, establishing the exact spectral anatomy of $\mathcal{T}_b$ at $b^{-1}$, $b^{-z}$, and $b^{-2}$.

**Theorem 1 (Exact Score Dictionary, Unconditional $C^\infty$ Winning-Site Density, Mechanism of $\alpha + \beta = z$, and Multiplicity $\ge 3$ at $b^{-z}$).**
*Assume the continuum directed metric inputs of `Track 159 §1`, `Track 176 Thm 15`, and `Track 193 §§9–12` in $\dim \in \{1, 2\}$.*

1. *(Unconditional $C^\infty$ Lebesgue density of the stationary winning site.)* *The stationary winning-site distribution $\mu_{\mathrm{win}}(B) := \mathbb{E}_\mu[\pi^h(B)] = \mathbb{P}_\mu(X_{1,0}^h \in B)$ admits a $C^\infty$ Lebesgue density $f_{X_{1,0}} \in C^\infty(\mathbb{R}^{\dim}) \cap W^{\infty, 1}(\mathbb{R}^{\dim})$ whose derivatives satisfy $\partial_x^m f_{X_{1,0}} / f_{X_{1,0}} \in \bigcap_{p<\infty} L^p(\mu_{\mathrm{win}})$ for every multi-index $m$.*
2. *(Exact 1-point mean-derivative score lattice and exact mechanism of $\alpha + \beta = z$.)* *For every integer $k \ge 0$ and multi-index $m = (m_1, \dots, m_{\dim})$ with $k + |m| \ge 1$ (taking pure $t$-derivatives $m = 0$ or arbitrary spatial derivatives $k = 0$), the 1-point mean derivative $\Psi_{k, m}(h) := \partial_t^k \partial_y^m|_{t=1, y=0}\mathbb{E}[T_{0,t} h(y)]$ is an exact right eigenfunction of $K_b$ with dimension $\Delta_{k, m} = k z + |m| - \alpha$. Its functional derivative measure and single-winner score are*
   $$
   \Lambda_h^{\Psi_{k, m}} = \left.\partial_t^k \partial_y^m\right|_{t=1, y=0} \pi_{t, y}^h, \qquad s_{k, m}(h, x) = \frac{d(\partial_t^k \partial_y^m|_{t=1, y=0} \pi_{t, y}^h)}{d\pi^h}(x) \in \bigcap_{p<\infty} L^p(\nu), \tag{1.1}
   $$
   *obeying $\mathcal{T}_b s_{k, m} = b^{-(k z + |m|)} s_{k, m}$ for all $b \ge 1$. In particular, across all $\Delta \le z$ in both 1+1D and 2+1D:*
   - **Linear tilt modes $U_i = \Psi_{0, e_i}$ ($\Delta = \gamma$, $\alpha + \Delta = 1$):**
     $$
     U_i(h) = -\int_{\mathbb{R}^{\dim}} x_i\, d\pi^h(x), \qquad s_{U_i}(h, x) = \frac{d(\partial_{y_i}|_{y=0} \pi_{1,y}^h)}{d\pi^h}(x), \qquad \mathcal{T}_b s_{U_i} = b^{-1} s_{U_i}, \tag{1.2}
     $$
     *with stationary marginal $\rho_{U_i}(dx) := \mathbb{E}_\mu[\Lambda_h^{U_i}(dx)] = -\partial_{x_i} f_{X_{1,0}}(x)\,dx$ and flat-input score $s_{U_i}(0, x) = -\partial_{x_i}\log \rho_{\mathrm{flat}}(x)$ (where $\rho_{\mathrm{flat}}$ is the $C^\infty$ density of $X_{1,0}^0$).*
   - **Scalar tilt-current mode $C = \Psi_{1, 0} = \partial_t|_{t=1} b_t$ ($\Delta = \beta$, $\alpha + \Delta = z$):**
     $$
     s_C(h, x) = \frac{d(\partial_t|_{t=1} \pi_{t,0}^h)}{d\pi^h}(x), \qquad \mathcal{T}_b s_C = b^{-z} s_C, \tag{1.3}
     $$
     *with stationary marginal $\rho_C(dx) = -\xi\nabla_x\cdot(x f_{X_{1,0}}(x))\,dx$ and flat-input score $s_C(0, x) = -\xi(\dim + x\cdot\nabla_x\log \rho_{\mathrm{flat}}(x))$. The collision $\alpha + \beta = z$ holds identically because $\partial_t$ carries $\mathcal{T}_b$-weight $b^{-z}$ while quadratic kinetic scaling ($q = 2$) enforces $z - \alpha = 2 - 2\alpha = 2\gamma = \beta$; in general $L^q$-kinetic models ($z_q = 1 + \frac{\gamma_q}{q-1}$), $\alpha_q + \beta_q = z_q$ holds if and only if $q = 2$.*
   - **Curvature modes $G_{ij} = \Psi_{0, e_i + e_j} = \partial_j U_i$ ($\Delta = z$, $\alpha + \Delta = 2$):**
     $$
     s_{G_{ij}}(h, x) = \frac{d(\partial_{y_i}\partial_{y_j}|_{y=0} \pi_{1,y}^h)}{d\pi^h}(x), \qquad \mathcal{T}_b s_{G_{ij}} = b^{-2} s_{G_{ij}}, \tag{1.4}
     $$
     *with stationary marginal $\rho_{G_{ij}}(dx) = \partial_{x_i}\partial_{x_j} f_{X_{1,0}}(x)\,dx$ and flat-input score $s_{G_{ij}}(0, x) = \partial_{x_i}\partial_{x_j}\rho_{\mathrm{flat}}(x)/\rho_{\mathrm{flat}}(x)$.*
3. *(Complete 1+1D benchmark through $\Delta = 3/2$ and unconditional 2+1D multiplicity $\ge 3$ at $\mathcal{T}_b$-eigenvalue $b^{-z}$.)*
   - *In **1+1D** under `Track 193 Thm 12` (Brownian $\mu$ of variance rate $\sigma^2$, $Y(h) = (h(1)-h(-1))/(\sigma\sqrt{2})$), the four nonconstant eigenmodes through $\Delta = 3/2$ have exact scores:*
     $$
     s_{U_1^{\mathrm{193}}} = \frac{\sqrt{2}}{\sigma} s_{0,1}\;(b^{-1}), \qquad s_{U_2^{\mathrm{193}}} = -\frac{4}{\sigma^2} s_{1,0}\;(b^{-3/2}), \qquad s_{\Phi_{\mathrm{curv}}} = -\frac{1}{2} s_{0,2}\;(b^{-2}), \qquad s_{U_3}\;(b^{-2}). \tag{1.5}
     $$
     *The odd cubic tilt mode $U_3 = P_{3/2}(H_3(Y))$ cannot be a linear functional of $(t, y) \mapsto \mathbb{E}[T_{0,t} h(y)]$ (whose tilted stationary mean $\mu^v(T_{0,t} h(y) - h(0)) = v y - \frac{t}{2} v^2 + \mu(b_t)$ has degree $\le 2$ in $v$), yet obeys the exact Cameron–Martin pairing $\mathbb{E}_\nu[g(X) s_\Phi(B, X)] = \sigma^{-2}\mathbb{E}_\mu[\Phi(B)\int g'(x)\,dB(x)]$ ($\forall g \in C_c^\infty(\mathbb{R})$) and the exact cubic boost-score ladder $s_{U_3}(A_v h, x) = s_{U_3}(h, x+v) + \frac{3\sqrt{2}}{\sigma} v s_{U_2^{\mathrm{193}}}(h, x+v) + \frac{6}{\sigma^2} v^2 s_{U_1^{\mathrm{193}}}(h, x+v)$.*
   - *In **2+1D**, **unconditionally** (without assuming Milestone 1, Milestone 2, or semisimplicity), the $\mathcal{T}_b$-eigenspace at $b^{-z} = b^{-(\alpha+\beta)}$ in $L^2_0(\nu) := \{f \in L^2(\nu) : \mathbb{E}_\nu[f \mid h] = 0\}$ has dimension at least $3$:*
     $$
     \dim\Big(\ker\big(\mathcal{T}_b - b^{-z} I\big) \cap L^2_0(\nu)\Big) \;\ge\; 3, \tag{1.6}
     $$
     *containing the spin-$0^+$ duration score $s_C$ and a 2-dimensional $O(2)$ spin-$2$ subspace (realized by the traceless quadrupole scores $s_{Q_{11}^\circ}, s_{Q_{12}^\circ}$ under semisimplicity), neither of which is a duration derivative of $\pi_{t,0}^h$.*

*Proof.*
**Part (1).** By spatial translation invariance of $(\mu, D_{0,1})$, $\mathbb{E}_\mu[\pi_{1, y}^h(B)] = \mathbb{P}_\mu(X_{1, 0}^h + y \in B) = \mu_{\mathrm{win}}(B - y)$ for all $y \in \mathbb{R}^{\dim}$ and Borel $B$. By `Track 159 Thm 2.1`, on any compact start aperture $B_R$, pure directional terminal-shift derivatives $\partial_\theta^j$ ($\theta \in S^{\dim-1}$) of the cost-array law have total variation bounded by $C_j R^{C_j}$; restricting starts to $B_R$ under $h \sim \mu$ incurs stretched-exponential tail error $O(\exp(-c R^{c'}))$ by *Rays* / `Track 159 (1)`. Telescoping over dyadic $R = 2^k$ proves that every pure directional distributional derivative $\partial_\theta^j \mu_{\mathrm{win}}$ ($j \ge 1$) is a finite signed measure. Hence the Fourier transform satisfies $|\xi_i|^j |\widehat{\mu_{\mathrm{win}}}(\xi)| \le \|\partial_{x_i}^j \mu_{\mathrm{win}}\|_{\mathrm{TV}} < \infty$ for every $j \ge 1$ and $i \in \{1, \dots, \dim\}$, giving rapid decay $|\widehat{\mu_{\mathrm{win}}}(\xi)| \le C_k (1 + |\xi|)^{-k}$ for every $k \ge 1$. Fourier inversion produces $f_{X_{1,0}} \in C^\infty(\mathbb{R}^{\dim})$ with all derivatives in $L^1 \cap L^\infty$. Applying `Track 193 Lem 16 (53)` and `Cor 18` averaged over $h \sim \mu$ (using the same stationary tail bound as `Track 193 §12`, line 931) gives $\partial_\theta^j f_{X_{1,0}}/f_{X_{1,0}} \in \bigcap_{p<\infty} L^p(\mu_{\mathrm{win}})$, and polarization over finitely many unit vectors $\theta \in S^{\dim-1}$ extends this to every mixed spatial derivative $\partial_x^m$. The identical argument at fixed flat input $h \equiv 0$ (where $\pi_{1,y}^0(B) = \pi^0(B - y)$) yields the $C^\infty$ flat density $\rho_{\mathrm{flat}}(x)$.

**Part (2).** Fix continuous $h$ with $N(h) \le K$ and bounded continuous $g \in C_b(\mathbb{R}^{\dim})$ with $\|g\|_\infty \le 1$, so $N(h + u g) \le K + 1$ for all $|u| \le 1$. For every $t \in [1/2, 3/2]$ and $|y| \le 1$, uniqueness of the minimizer $X_{t,y}^h$ and quadratic localization give
$$
\mathbb{E}\big[T_{0,t}(h + \varepsilon g)(y) - T_{0,t} h(y)\big] = \int_0^\varepsilon \int_{\mathbb{R}^{\dim}} g(x)\, d\pi_{t, y}^{h + u g}(x)\, du. \tag{1.7}
$$
By `Track 193 Cor 18` (with spatial polarization for mixed spatial derivatives $\partial_y^m$), for every pure $t$-order $k$ or spatial multi-index $m$, the total variation norm of $\partial_t^k \partial_y^m \pi_{t,y}^{h+ug}$ (and of one higher derivative) is bounded uniformly over $u \in [-1, 1]$ and $(t, y)$ near $(1, 0)$. Hence finite-difference quotients of spacing $\delta$ converge to $\partial_t^k \partial_y^m|_{t=1,y=0} \pi_{t,y}^{h+ug}(g)$ uniformly in $u \in [-1, 1]$ as $\delta \downarrow 0$. Since for fixed $\delta > 0$ the map $u \mapsto \pi_{t, y}^{h + u g}(g)$ is continuous in $u$ by a.s. uniqueness and localization, the limit $u \mapsto (\partial_t^k \partial_y^m|_{t=1,y=0} \pi_{t,y}^{h+ug})(g)$ is continuous at $u = 0$. Differentiating (1.7) under the $u$-integral in $(t, y)$ at $(1, 0)$ and then in $\varepsilon$ at $\varepsilon = 0$ proves $\Lambda_h^{\Psi_{k, m}} = \partial_t^k \partial_y^m|_{t=1, y=0} \pi_{t, y}^h$. By `Track 193 Cor 18` (and its stationary-averaged version), $s_{k, m} = d\Lambda_h^{\Psi_{k,m}} / d\pi^h \in \bigcap_{p<\infty} L^p(\nu)$.

For the exact $\mathcal{T}_b$-eigenvalue, split duration $t$ near $1$ at $D = 1 - b^{-z}$, setting $t' := 1 + b^z(t - 1)$ and $y' := b y$. By exact composition of minimizers and scaling of $D_{D, t}$:
$$
\pi_{t, y}^h = \mathbb{E}\Big[\big(Z_D(\cdot/b)\big)_* \pi_{t', y'}^{h'}\Big] \implies \left.\partial_t^k \partial_y^m\right|_{t=1, y=0} \pi_{t, y}^h = b^{k z + |m|}\,\mathbb{E}\Big[\big(Z_D(\cdot/b)\big)_* \Big(\left.\partial_{t'}^k \partial_{y'}^m\right|_{t'=1, y'=0} \pi_{t', y'}^{h'}\Big)\Big]. \tag{1.8}
$$
Taking Radon–Nikodym densities wrt $\pi^h = \mathbb{E}[(Z_D(\cdot/b))_* \pi^{h'}]$ yields $\mathcal{T}_b s_{k, m} = b^{-(kz + |m|)} s_{k, m}$, and comparing with (0.3) gives $K_b \Psi_{k, m} = b^{-(kz + |m| - \alpha)} \Psi_{k, m}$ modulo constants (with zero constant shift since $k + |m| \ge 1$ and $\mu(\Psi_{k, m}) = 0$, after subtracting the constant $\kappa\mu(b_1)$ from $\Psi_{1,0}$ if $\mu(b_1) \neq 0$; note `Track 159` normalizes $D_{0,t}$ so $\mu(b_t) = 0$ and $\mu(C) = 0$).

For $U_i$, exact shear invariance gives $D_{0,1}(x, y) \stackrel{\mathrm{law}}{=} D_{0,1}(x, 0) - x\cdot y + \frac{1}{2}|y|^2$ jointly in $x$, so $\mathbb{E}[T_{0,1} h(y)] = \frac{1}{2}|y|^2 + \mathbb{E}[\inf_x\{h(x) - x\cdot y + D_{0,1}(x, 0)\}]$. For each realization the infimum is concave in $y$, a.s. differentiable at $y = 0$ with gradient $-X_{1,0}^h$ by uniqueness, and dominated by integrable localization moments; dominated convergence gives $U_i(h) = -\mathbb{E}[X_{1,0; i}^h] = -\int x_i\, d\pi^h(x)$. For stationary marginals, $\mathbb{E}_\mu[\pi_{1,y}^h(dx)] = f_{X_{1,0}}(x - y)\,dx$ and $\mathbb{E}_\mu[\pi_{t,0}^h(dx)] = t^{-\xi\dim} f_{X_{1,0}}(t^{-\xi} x)\,dx$; differentiating in $y_i$, $t$, and $y_i, y_j$ yields $\rho_{U_i}$, $\rho_C$ (noting $\partial_t|_{t=1}[t^{-\xi\dim} f(t^{-\xi} x)] = -\xi(\dim f + x\cdot\nabla f) = -\xi\nabla\cdot(x f)$), and $\rho_{G_{ij}}$ verbatim, and identically for $\rho_{\mathrm{flat}}$ at $h \equiv 0$. For $L^q$-kinetic metrics ($|x-y|^q/(q t^{q-1})$), exact scale invariance gives $\alpha_q + (q - 1) z_q = q \implies z_q = 1 + \frac{\gamma_q}{q-1}$, while $\alpha_q + \beta_q = \alpha_q + 2\gamma_q = 1 + \gamma_q$, so $\alpha_q + \beta_q = z_q \iff q = 2$.

**Part (3).** In 1+1D under `Track 193 Thm 12`, $Y(h) = (h(1) - h(-1))/(\sigma\sqrt{2})$ shifts by $\frac{\sqrt{2}}{\sigma} v$ under $h \mapsto h + v\cdot\mathrm{id}$, so $\mu^v(U_j^{\mathrm{193}}) = (\frac{\sqrt{2}}{\sigma} v)^j$ for $j = 1, 2, 3$. Since $\dim E_{1/2} = \dim E_1 = 1$, comparing tilted means against $\mu^v(U_1) = v$ and $\mu^v(C) = -\frac{1}{2} v^2$ identifies $U_1^{\mathrm{193}} = \frac{\sqrt{2}}{\sigma} U_1$ and $U_2^{\mathrm{193}} = -\frac{4}{\sigma^2} C$, while `Track 193 (15)` gives $\Phi_{\mathrm{curv}} = -\frac{1}{2} G_{11}$, proving (1.5). The Cameron–Martin identity for $B \sim \mu$ is Gaussian integration by parts $\mathbb{E}_\mu[(D\Phi(B))[g]] = \sigma^{-2}\mathbb{E}_\mu[\Phi(B)\int g' dB]$ paired with (0.4). Since $H$ lowers dimension by $\gamma = 1/2$ and maps $U_3 \to E_1 = \mathbb{C} U_2^{\mathrm{193}} \to E_{1/2} = \mathbb{C} U_1^{\mathrm{193}} \to \mathbb{C}\cdot 1$, comparing coefficients of $\mu^v(\exp(v H) U_3) = \mu^v(U_3) = (\frac{\sqrt{2}}{\sigma} v)^3$ gives $H U_3 = \frac{3\sqrt{2}}{\sigma} U_2^{\mathrm{193}}$, $H U_2^{\mathrm{193}} = \frac{2\sqrt{2}}{\sigma} U_1^{\mathrm{193}}$, $H U_1^{\mathrm{193}} = \frac{\sqrt{2}}{\sigma}\cdot 1$, and applying Theorem 3(3) below gives the exact cubic boost-score ladder.

In 2+1D, the three left eigenfunctionals $J_{2, 11}, J_{2, 12}, J_{2, 22} \in E_\beta^*$ (`Track 162 Cor 5`, obeying $J_{2, ij} L_c = c^{-\beta} J_{2, ij}$) are linearly independent unconditionally: for small $\rho > 0$ (so $c_\rho := \mathbb{E}_\mu[\cos(\rho(h(e_1) - h(-e_1)))] > 1/2$ and $c_\rho' := \mathbb{E}_\mu[\cos(\rho(h(e_1+e_2) - h(-e_1-e_2)))] > 1/2$), the bounded spin-$2$ local observables
$$
F_{11}^\circ(h) := \cos(\rho(h(e_1) - h(-e_1))) - \cos(\rho(h(e_2) - h(-e_2))), \qquad F_{12}^\circ(h) := \cos(\rho(h(e_1+e_2) - h(-e_1-e_2))) - \cos(\rho(h(e_1-e_2) - h(-e_1+e_2)))
$$
satisfy $\mu^v(F_{11}^\circ) = -2\rho^2 c_\rho (v_1^2 - v_2^2) + O(|v|^4)$ and $\mu^v(F_{12}^\circ) = -8\rho^2 c_\rho' v_1 v_2 + O(|v|^4)$ (using spatial reflection symmetry $x \mapsto -x$ of $\mu$), proving that the spin-$2$ quotient of $E_\beta^*$ has dimension $2$ in addition to $\mathrm{tr}\,J_2 \neq 0$ in spin $0^+$. Hence the spin-$2$ sector of the finite-dimensional generalized eigenspace $E_\beta$ is nonzero. Since $L_b|_{E_\beta}$ commutes with $O(2)$ and the spin-$2$ representation of $O(2)$ is irreducible of dimension $2$, the true eigenspace $\ker(L_b - b^{-\beta} I) \cap E_\beta$ contains a 2-dimensional spin-$2$ subspace orthogonal to the spin-$0^+$ eigenvector $C \in \ker(L_b - b^{-\beta} I)$. By injectivity of $\Phi \mapsto s_\Phi$ (`Track 193 Thm 19`) and (0.3), this maps into a $\ge 3$-dimensional subspace of $\ker(\mathcal{T}_b - b^{-z} I) \cap L^2_0(\nu)$, proving (1.6). $\square$

---

## 2. Critical Barrier Filter: Piercing `Swap-Symmetric Pair`, $\widetilde{\Psi}$, and Repaired `Localized Barrier C1b**`

Every Wall A criterion must pass the Round 16–17 barrier suite. We now prove explicitly that `Track 193 Theorem 19`'s single-winner score representation `(0.3)–(0.4)` cleanly separates single-scalar 2+1D FPP from **every** multi-copy barrier, and exposes the exact algebraic mechanism of failure in each case.

**Theorem 2 (Barrier Calibration of `(55)–(56)` Against `Swap-Symmetric Pair`, Single-Scalar Collapse $\widetilde{\Psi}$, and Repaired `Localized C1b**`).**

1. *(`Swap-Symmetric Pair` $\Phi_2$ breaks single-winner `(55)–(56)` structurally.)* *In the swap-symmetric pair system $\mathbf{K}_c = K_c \otimes K_c$ on $\mathbf{h} = (h^{(1)}, h^{(2)}) \sim \mu \otimes \mu$ (`Track 183 Thm 5.1`), the boost-invariant, tilt-null $\Delta = \beta$ eigenfunction $\Phi_2(\mathbf{h}) = Q_{\mathrm{tr}}(h^{(1)}) + Q_{\mathrm{tr}}(h^{(2)}) - 2 U_1(h^{(1)})\cdot U_1(h^{(2)})$ has functional derivative given by a **two-component** measure $(\Lambda_{\mathbf{h}}^{(1)}, \Lambda_{\mathbf{h}}^{(2)})$ supported on two independent winning-site laws $(\pi^{h^{(1)}}, \pi^{h^{(2)}})$:*
   $$
   \frac{d\Lambda_{\mathbf{h}}^{(1)}}{d\pi^{h^{(1)}}}(x_1) = -2 s_C(h^{(1)}, x_1) - 2 U_1(h^{(2)})\cdot s_{U_1}(h^{(1)}, x_1), \qquad \frac{d\Lambda_{\mathbf{h}}^{(2)}}{d\pi^{h^{(2)}}}(x_2) = -2 s_C(h^{(2)}, x_2) - 2 U_1(h^{(1)})\cdot s_{U_1}(h^{(2)}, x_2). \tag{2.1}
   $$
   *Even under diagonal perturbations $g^{(1)} = g^{(2)} = g \in C_b(\mathbb{R}^{\dim})$, the derivative $\Lambda_{\mathbf{h}}^{(1)} + \Lambda_{\mathbf{h}}^{(2)}$ is absolutely continuous only with respect to the mixture $\frac{1}{2}(\pi^{h^{(1)}} + \pi^{h^{(2)}})$ (not a single winning-site law $\pi^h$). Moreover, its cross-copy second variation is rank-$\dim$ with **identically zero** cross-copy competition susceptibility:*
   $$
   \frac{\delta \pi^{h^{(1)}}}{\delta h^{(2)}} \equiv 0, \qquad \frac{\delta^2 \Phi_2}{\delta h^{(1)}(x_1)\,\delta h^{(2)}(x_2)} = -2\big(s_{U_1}(h^{(1)}, x_1)\cdot s_{U_1}(h^{(2)}, x_2)\big)\,d\pi^{h^{(1)}}(x_1)\,d\pi^{h^{(2)}}(x_2). \tag{2.2}
   $$
2. *(Exact single-scalar collapse $\widetilde{\Psi}$ passes all static/kinematic score constraints but breaks `(55)` by an exact nonzero defect.)* *For the single-scalar collapse $\widetilde{\Psi}(h) := Q_{\mathrm{tr}}(h) - |U_1(h)|^2 + \mathbb{E}_\mu|U_1|^2$ (`Track 200 Thm 2.1`), its single-scalar functional derivative is represented by*
   $$
   s_{\widetilde{\Psi}}(h, x) := -2 s_C(h, x) - 2 U_1(h)\cdot s_{U_1}(h, x) \in \bigcap_{p<\infty} L^p(\nu). \tag{2.3}
   $$
   *Then $s_{\widetilde{\Psi}}$ satisfies **all four** static/kinematic constraints of a hypothetical Wall A score — $\mathbb{E}_\nu[s_{\widetilde{\Psi}} \mid h] = 0$, $s_{\widetilde{\Psi}} \in \bigcap_{p<\infty} L^p(\nu)$, exact single-scalar closed-polygon law (0.4), and exact boost covariance $s_{\widetilde{\Psi}}(A_v h, x) = s_{\widetilde{\Psi}}(h, x + v)$ — yet fails the Markov intertwining (0.3) by the exact, **provably nonzero** single-scalar conditional-variance score defect:*
   $$
   \mathcal{T}_b s_{\widetilde{\Psi}} - b^{-z} s_{\widetilde{\Psi}} = -2\,\mathbb{E}\Big[\big(U_1(h') - b^{-\gamma} U_1(h)\big)\cdot s_{U_1}(h', x') \,\Big|\, h, x\Big] = -b^{-\alpha} s_{W_{U, b}} \not\equiv 0 \qquad (\forall b > 1), \tag{2.4}
   $$
   *where $W_{U, b}(h) := \mathrm{Var}(U_1(h') \mid h) > 0$.*
3. *(Repaired `Localized Barrier C1b**` fails injectivity of `Track 193 Thm 19` identically.)* *In the repaired `Localized Barrier C1b**` (`Track 200 Prop 3.2(3)` with `Track 210`'s corrected kinetic exponent $q \in (20/11, 2)$, coupling exact 2+1D FPP $h$ to an independent swap-symmetric pair $(\psi^{(1)}, \psi^{(2)})$ of $L^q$-kinetic directed metrics tuned to $z_q = 29/18$ and $\gamma_q = \frac{11}{18}(q-1) \in (1/2, 11/18)$), the obstruction $\Phi_2^{(\psi)} = U_1^{(\psi^{(1)})}\cdot U_1^{(\psi^{(2)})}$ at $\Delta = 2\gamma_q \in (1, 11/9)$ has **identically zero** $h$-score:*
   $$
   s_{\Phi_2^{(\psi)}}^{(h)}(h, x) \equiv 0, \tag{2.5}
   $$
   *directly violating injectivity of $\Phi \mapsto s_\Phi$ on single-scalar $h$. Even on the 3-component state $(h, \psi^{(1)}, \psi^{(2)})$, its derivative lives on $(\pi^{\psi^{(1)}}, \pi^{\psi^{(2)}})$ with zero cross-copy competition susceptibility and breaks the $\alpha_q + \Delta = z_q$ collision ($\alpha_q + 2\gamma_q = 1 + \gamma_q < z_q$ for all $q \in (20/11, 2)$).*

*Proof.*
**Part (1).** Since $Q_{\mathrm{tr}} = -2 C$, differentiating $\Phi_2(h^{(1)} + \varepsilon g^{(1)}, h^{(2)} + \varepsilon g^{(2)})$ via Theorem 1(2) immediately gives (2.1). Independence of the two copies gives $\delta\pi^{h^{(1)}}/\delta h^{(2)} \equiv 0$, so differentiating $\Lambda_{\mathbf{h}}^{(1)}$ with respect to $h^{(2)}$ acts solely on $U_1(h^{(2)})$ and proves (2.2).

**Part (2).** Differentiating $\widetilde{\Psi}(h + \varepsilon g) = -2 C(h + \varepsilon g) - |U_1(h + \varepsilon g)|^2 + \mathbb{E}_\mu|U_1|^2$ gives $\Lambda_h^{\widetilde{\Psi}} = (-2 s_C - 2 U_1\cdot s_{U_1})\,d\pi^h$, so (2.3) holds; all $L^p(\nu)$ moments follow from Hölder since $U_1 \in \bigcap_{p<\infty} L^p(\mu)$ and $s_C, s_{U_1} \in \bigcap_{p<\infty} L^p(\nu)$, and zero conditional mean and (0.4) follow directly. By Theorem 3(3) below ($s_C(A_v h, x) = s_C(h, x+v) - v\cdot s_{U_1}(h, x+v)$, $s_{U_1}(A_v h, x) = s_{U_1}(h, x+v)$) and $U_1(A_v h) = U_1(h) + v$,
$$
s_{\widetilde{\Psi}}(A_v h, x) = -2\big(s_C(h, x+v) - v\cdot s_{U_1}(h, x+v)\big) - 2\big(U_1(h) + v\big)\cdot s_{U_1}(h, x+v) = s_{\widetilde{\Psi}}(h, x+v).
$$
Now compute $\mathcal{T}_b s_{\widetilde{\Psi}}$. By Theorem 1(2), $\mathcal{T}_b s_C = b^{-z} s_C$ and $\mathcal{T}_b s_{U_1} = b^{-1} s_{U_1}$. Writing $U_1(h') = b^{-\gamma} U_1(h) + (U_1(h') - b^{-\gamma} U_1(h))$ and noting $b^{-\gamma} \cdot b^{-1} = b^{-z}$ gives
$$
\mathcal{T}_b\big(U_1\cdot s_{U_1}\big)(h, x) = b^{-z} U_1(h)\cdot s_{U_1}(h, x) + \mathbb{E}\Big[\big(U_1(h') - b^{-\gamma} U_1(h)\big)\cdot s_{U_1}(h', x') \,\Big|\, h, x\Big].
$$
On the other hand, differentiating $(K_b |U_1|^2)(h) = \mathbb{E}[|U_1(h')|^2 \mid h] = b^{-2\gamma}|U_1(h)|^2 + W_{U, b}(h)$ along $h + \varepsilon g$ ($g \in C_c$) via chain rule on $h'_{h+\varepsilon g} = h' + \varepsilon b^\alpha g \circ Z_D(\cdot/b) + o(\varepsilon)$ yields
$$
\Lambda_h^{W_{U, b}}(g) = 2 b^\alpha \int g(x)\,\mathbb{E}\Big[\big(U_1(h') - b^{-\gamma} U_1(h)\big)\cdot s_{U_1}(h', x') \,\Big|\, h, x\Big]\,d\pi^h(x),
$$
proving the two equalities in (2.4). To prove rigorously that $s_{W_{U, b}} \not\equiv 0$ (i.e. $W_{U, b}$ is nonconstant!), evaluate $W_{U, b}$ on the symmetric two-well configuration $h_L$ with two wells at $z_\pm = (\pm L, 0)$ of equal price $0$ (approximated by smooth steep wells). By $x \mapsto -x$ symmetry, $(K_b U_1)(h_L) = 0$. Over the first slab of duration $D = 1 - b^{-z}$, as $L \to \infty$, with probability $1/2 - o(1)$ well $z_+$ wins throughout $B_{R/b}(0)$ (making $h'(u) = b^\alpha D_{0, D}(z_+, u/b)$ modulo constants on $B_R$, which has linear slope $-b^{-\gamma} L/D$ in $u_1$ from the kinetic term $\frac{|u/b - z_+|^2}{2D}$ and hence $U_1(h') = (-b^{-\gamma} L/D,\, 0) + O_{L^2}(1)$ by shear), and with probability $1/2 - o(1)$ well $z_-$ wins throughout $B_{R/b}(0)$ (making $U_1(h') = (+b^{-\gamma} L/D,\, 0) + O_{L^2}(1)$). Hence $W_{U, b}(h_L) = \mathrm{Var}(U_1(h') \mid h_L) \ge c\, b^{-2\gamma} L^2 \to +\infty$ as $L \to \infty$, whereas $W_{U, b}(0) < \infty$. Thus $W_{U, b}$ is nonconstant; since both $h \mapsto \int g\,d\Lambda_h^{|U_1|^2} = 2 U_1(h)\cdot\int g\,d\Lambda_h^{U_1}$ and $h \mapsto \int g\,d\Lambda_h^{K_b(|U_1|^2)}$ are continuous under `Track 159 (34)` support approximation with clipping $h_B$ as in `Track 193 §12`, vanishing of $s_{W_{U,b}}$ $\nu$-a.e. would force $W_{U,b}$ to be constant on all continuous inputs and steep-well approximations to $h_L$, contradiction. Hence $s_{W_{U, b}} \not\equiv 0$ in $L^2(\nu)$. (By contrast, in `Swap-Symmetric Pair` the two slabs are independent, so $\mathbb{E}[(U_1(h^{(2)\prime}) - b^{-\gamma} U_1(h^{(2)}))\cdot s_{U_1}(h^{(1)\prime}, x_1') \mid \mathbf{h}, x_1, x_2] \equiv 0$, eliminating the defect!)

**Part (3).** Because $\Phi_2^{(\psi)}$ does not depend on $h$, (2.5) is immediate. On the $L^q$-kinetic pair with $q \in (20/11, 2)$, $z_q = 1 + \frac{\gamma_q}{q-1} > 1 + \gamma_q = \alpha_q + 2\gamma_q$ since $q - 1 < 1$. $\square$

---

## 3. Continuous Score Semigroup $\{\mathcal{T}_b\}_{b \ge 1}$, Exact $L^p$-Martingale $M_D$, Universal Rate-$2$ Collision at $\Delta = \beta$, and Exact Boost-Moment-Gradient Ward Identities

We now extract the complete dynamical and symmetry structure imposed by `Track 193 Thm 19`, `Track 162 Thm 1`, and `Track 180 Thm A.2` on $s_\Phi(h, x)$.

**Theorem 3 (Continuous Semigroup $\mathcal{T}_b$, Block-Triangular Decomposition, Exact Geodesic Martingale $M_D$, and Boost-Moment-Gradient Ward Identity).**

1. *(Continuous Markov contraction semigroup and block-triangular decomposition on $L^2(\nu)$.)* *The operators $\{\mathcal{T}_b\}_{b \ge 1}$ form a continuous one-parameter Markov contraction semigroup on $L^p(\nu)$ ($1 \le p \le \infty$), obeying $\mathcal{T}_{b_1}\mathcal{T}_{b_2} = \mathcal{T}_{b_1 b_2}$ and $\mathcal{T}_b s_\Phi = b^{-\alpha} s_{K_b \Phi}$ for all real $b_1, b_2, b \ge 1$. Under the orthogonal decomposition $L^2(\nu) = L^2(\mu) \oplus L^2_0(\nu)$ (identifying $L^2(\mu)$ with functions of $h$ alone and $L^2_0(\nu) = \{f \in L^2(\nu) : \mathbb{E}_\nu[f \mid h] = 0\}$), $\mathcal{T}_b$ is block lower-triangular and its $L^2(\nu)$-adjoint $\mathcal{T}_b^*$ restricts to $K_b^*$ on $L^2(\mu)$:*
   $$
   \mathcal{T}_b = \begin{pmatrix} K_b & 0 \\ \mathcal{B}_b & \mathcal{T}_b^{(0)} \end{pmatrix}, \qquad \mathcal{T}_b^*|_{L^2(\mu)} = K_b^*, \qquad (\mathcal{B}_b g)(h, x) := \mathbb{E}[g(h') \mid h, x] - (K_b g)(h). \tag{3.1}
   $$
2. *(Exact continuous-time $L^p$-martingale $M_D$ along the unit-time geodesic and universal rate-$2$ collision at $\Delta = \beta$.)* *Let $Y_s$ ($s \in [0, 1]$) denote the position at time $s$ of the a.s. unique unit-time minimizing geodesic from time $0$ to $(1, 0)$ for $H_0 \sim \mu$ (so $Y_0 = X_{1,0}^{H_0}$, $(H_0, Y_0) \sim \nu$, and $Y_1 = 0$), and define the filtration $\mathcal{G}_D := \sigma(H_0, D_{[0, D]}, Y_D)$ for $D \in [0, 1)$, together with $H_D' := S_{(1-D)^{-\xi}}^{\mathrm{prof}} H_D$ and $Y_D' := (1 - D)^{-\xi} Y_D$. For every pure eigenvector $\Phi \in E_\Delta$, the process*
   $$
   M_D := (1 - D)^{-\xi(\alpha + \Delta)}\, s_\Phi(H_D', Y_D') \qquad (0 \le D < 1) \tag{3.2}
   $$
   *is an exact $L^p$-martingale with respect to $\{\mathcal{G}_D\}_{0 \le D < 1}$ for every $1 \le p < \infty$, satisfying the exact conditional score-variance law*
   $$
   \frac{\mathbb{E}_\nu\big[\mathrm{Var}\big(s_\Phi(H_D', Y_D') \mid H_0, Y_0\big)\big]}{\|s_\Phi\|_{L^2(\nu)}^2} = 1 - (1 - D)^{2\xi(\alpha + \mathrm{Re}\,\Delta)} = 2\xi(\alpha + \mathrm{Re}\,\Delta)\,D + O(D^2) \qquad (D \in [0, 1)). \tag{3.3}
   $$
   *In 2+1D ($\kappa = 7/29$), the infinitesimal score Dirichlet rate $2\xi(\alpha + \mathrm{Re}\,\Delta)$ equals:*
   - *$36/29 \approx 1.2414$ at $\Delta = \gamma$ ($U_i$);*
   - *$50/29 \approx 1.7241$ at $d = 1$ (half-time $D = 1/2$ variance $1 - 2^{-50/29} \approx 69.73\%$);*
   - ***exact universal value $2$** at $d = \beta = 11/9$ (and in 1+1D at $\beta_{1D} = 1$, independent of $\kappa$ and $\dim$!), where $M_D = (1 - D)^{-1} s_\Phi(H_D', Y_D')$ and the variance fraction is exact $2D - D^2$ ($3/4 = 75\%$ at $D = 1/2$);*
   - *$72/29 \approx 2.4828$ at $\Delta = z$ ($G_{ij}$, half-time variance $82.11\%$).*
3. *(Exact Galilean boost covariance and pointwise First-Moment / Spatial-Gradient Ward Identity.)* *For every continuous $h$ with $N(h) < \infty$, every $v \in \mathbb{R}^{\dim}$, and every $\Phi \in E_{\ge d}$ ($d < z$):*
   - *The winning-site law obeys $\pi^{A_v h} = (\tau_{-v})_* \pi^h$, and the score obeys*
     $$
     s_\Phi(A_v h, x) = s_{\exp(v\cdot H)\Phi}(h, x + v). \tag{3.4}
     $$
     *In particular, for every boost-invariant $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ ($H_i \Phi = 0$), $s_\Phi(A_v h, x) = s_\Phi(h, x + v)$.*
   - *$\Phi$ is **pointwise differentiable** in spatial translation $y \mapsto \Phi(\tau_y h)$ at every $h$ with $N(h) < \infty$ (and in every $L^p(\mu)$, $1 \le p < \infty$, extending `Track 162 (5a)` past $\Delta \le d - 1$), with exact **First-Moment / Spatial-Gradient Ward Identity***
     $$
     \int_{\mathbb{R}^{\dim}} x_i\, s_\Phi(h, x)\, d\pi^h(x) = (H_i \Phi)(h) - (\partial_i \Phi)(h) \qquad (i = 1, \dots, \dim). \tag{3.5}
     $$
   - *For every pure eigenvector $\Phi \in E_\Delta$, $\partial_i \Phi \in E_{\Delta + 1} \cap \bigcap_{p<\infty} L^p(\mu)$ satisfies $K_b(\partial_i \Phi) = b^{-(\Delta + 1)}\partial_i \Phi$. For every nonzero boost-invariant $\Phi \in E_{\mathrm{aff}}^{\le \beta}$:*
     $$
     \int_{\mathbb{R}^{\dim}} x_i\, s_\Phi(h, x)\, d\pi^h(x) = -(\partial_i \Phi)(h) \not\equiv 0, \qquad \mathbb{E}_\nu\big[x_i\, s_\Phi(h, x)\big] = 0, \qquad \int_{\mathbb{R}^{\dim}} x_i\, s_\Phi(0, x)\, \rho_{\mathrm{flat}}(x)\, dx = 0, \tag{3.6}
     $$
     *and along positive parabolic perturbations $h + \frac{\varepsilon}{2}|\cdot|^2 \in \Omega_a$ ($\varepsilon \ge 0$), $\partial_\varepsilon|_{\varepsilon=0+} \mathbb{E}_\mu[\Phi(h + \frac{\varepsilon}{2}|\cdot|^2)] = \frac{1}{2}\mathbb{E}_\nu[|X|^2 s_\Phi(h, X)]$.*

*Proof.*
**Part (1).** Fix $b_1, b_2 \ge 1$ and put $D_1 = 1 - b_1^{-z}$, $D_{12} = 1 - (b_1 b_2)^{-z} \in [D_1, 1)$. Let $(H_0, Y_0) \sim \nu$, $(H_{D_1}', Y_{D_1}')$ be the time-$D_1$ rescaled pair, and $(H_{D_{12}}'', Y_{D_{12}}'')$ be the time-$D_{12}$ rescaled pair. Set $A := (H_0, D_{[0, D_1]})$, $B := D_{[D_1, 1]}$, $C := H_{D_1}$, and $Y := Y_{D_1}$. Since $A$ and $B$ are independent, $C$ is $\sigma(A)$-measurable, and $Y = \arg\min_u\{H_{D_1}(u) + D_{D_1, 1}(u, 0)\}$ is $\sigma(C, B)$-measurable, $A$ and $B$ are conditionally independent given $(C, Y)$: for any bounded measurable $\phi(A), \psi(B)$,
$$
\mathbb{E}[\phi(A)\psi(B) \mid C, Y] = \mathbb{E}\big[\mathbb{E}[\phi(A) \mid C, B]\,\psi(B) \mid C, Y\big] = \mathbb{E}[\phi(A) \mid C]\,\mathbb{E}[\psi(B) \mid C, Y]. \tag{3.7}
$$
Because $(H_0, Y_0)$ is a deterministic function of $(A, Y)$ (as $Y_0 = Z_{D_1}(Y_{D_1})$) and $(H_{D_{12}}'', Y_{D_{12}}'')$ is a deterministic function of $(C, B)$, conditional independence (3.7) yields $\mathbb{E}[f(H_{D_{12}}'', Y_{D_{12}}'') \mid H_0, Y_0, H_{D_1}', Y_{D_1}'] = (\mathcal{T}_{b_2} f)(H_{D_1}', Y_{D_1}')$. Taking $\mathbb{E}[\cdot \mid H_0, Y_0]$ proves $\mathcal{T}_{b_1}\mathcal{T}_{b_2} = \mathcal{T}_{b_1 b_2}$. The intertwining $\mathcal{T}_b s_\Phi = b^{-\alpha} s_{K_b \Phi}$ holds for all real $b \ge 1$ by the identical proof as `Track 193 (57)` (composition of minimizers over $[0, 1 - b^{-z}]$ and $[1 - b^{-z}, 1]$ works for every real $b \ge 1$).

For (3.1), let $f \in L^2_0(\nu)$ and $g \in L^2(\mu)$. Because $x' \sim \pi^{h'}$ is generated from $h'$ and the independent future slab $D_{[D, 1]}$, $x'$ is conditionally independent of $h$ given $h'$. Hence $\mathbb{E}_\nu[(\mathcal{T}_b f)(h, x) \mid h] = \mathbb{E}[\mathbb{E}[f(h', x') \mid h, h'] \mid h] = \mathbb{E}[\mathbb{E}[f(h', x') \mid h'] \mid h] = 0$, so $\mathcal{T}_b$ preserves $L^2_0(\nu)$. Likewise $\langle f, \mathcal{T}_b^* g \rangle_\nu = \mathbb{E}[f(h', x') g(h)] = \mathbb{E}[\mathbb{E}[f(h', x') \mid h']\,\mathbb{E}[g(h) \mid h']] = \langle f, K_b^* g \rangle_\nu$, proving $\mathcal{T}_b^*|_{L^2(\mu)} = K_b^*$. Finally, for $g \in L^2(\mu)$, decomposing $(\mathcal{T}_b g)(h, x) = (K_b g)(h) + (\mathbb{E}[g(h') \mid h, x] - (K_b g)(h))$ gives the $2\times 2$ block matrix (3.1).

**Part (2).** For $0 \le D_1 < D_2 < 1$, $Y_{D_1}$ is the unique minimizer of $H_{D_1}(u) + D_{D_1, D_2}(u, Y_{D_2})$, so $Y_{D_1}$ is $\mathcal{G}_{D_2}$-measurable and $\{\mathcal{G}_D\}_{0 \le D < 1}$ is an increasing filtration. By (3.7) with $A = (H_0, D_{[0, D_1]})$, $B = D_{[D_1, 1]}$, $C = H_{D_1}$, $Y = Y_{D_1}$, setting $b_2 := ((1 - D_1)/(1 - D_2))^\xi > 1$ gives
$$
\mathbb{E}[M_{D_2} \mid \mathcal{G}_{D_1}] = (1 - D_2)^{-\xi(\alpha+\Delta)} (\mathcal{T}_{b_2} s_\Phi)(H_{D_1}', Y_{D_1}') = (1 - D_2)^{-\xi(\alpha+\Delta)} b_2^{-(\alpha+\Delta)} s_\Phi(H_{D_1}', Y_{D_1}') = M_{D_1}.
$$
Integrability $M_D \in L^p$ follows from $(H_D', Y_D') \sim \nu$ and $s_\Phi \in L^p(\nu)$. By Pythagoras on $\mathbb{E}[s_\Phi(H_D', Y_D') \mid H_0, Y_0] = (1 - D)^{\xi(\alpha+\Delta)} s_\Phi(H_0, Y_0)$,
$$
\mathbb{E}_\nu\big[\mathrm{Var}\big(s_\Phi(H_D', Y_D') \mid H_0, Y_0\big)\big] = \|s_\Phi\|_{L^2(\nu)}^2 - (1 - D)^{2\xi(\alpha + \mathrm{Re}\,\Delta)}\|s_\Phi\|_{L^2(\nu)}^2,
$$
proving (3.3). The numerical values follow from (0.2) ($\xi(\alpha + \beta) = 1 \implies 2\xi(\alpha+\beta) = 2$).

**Part (3).** Under $h \mapsto A_v h$, substituting $z = x + v$ and using translation invariance $D_{0,1}(z - v, 0) \stackrel{\mathrm{law}}{=} D_{0,1}(z, v)$ and exact shear invariance $D_{0,1}(z, v) \stackrel{\mathrm{law}}{=} D_{0,1}(z, 0) - z\cdot v + \frac{1}{2}|v|^2$ (jointly in $z$) yields
$$
v\cdot(z - v) + D_{0,1}(z - v, 0) \stackrel{\mathrm{law}}{=} D_{0,1}(z, 0) - \frac{1}{2}|v|^2 \qquad (\text{jointly in } z \in \mathbb{R}^{\dim}),
$$
so the minimizer $z_*$ has law $\pi^h$ and $X_{1,0}^{A_v h} = z_* - v \sim (\tau_{-v})_* \pi^h$. For $g \in C_c(\mathbb{R}^{\dim})$, $A_v(h + \varepsilon g)(x) = (A_v h)(x) + \varepsilon(g(x + v) - g(v))$; differentiating $e_{A_v(h+\varepsilon g)}(\Phi) = e_{h+\varepsilon g}(\exp(v\cdot H)\Phi)$ (`Track 180 Thm A.1(2)`) at $\varepsilon = 0$ (justifying the cutoff at $J \to \infty$ as in `Track 162 (8)` since $g$ has compact support) gives $\Lambda_{A_v h}^\Phi(dx) = \Lambda_h^{\exp(v\cdot H)\Phi}(dx + v)$, and dividing by $\pi^{A_v h}(dx) = \pi^h(dx + v)$ proves (3.4).

To prove the **First-Moment / Spatial-Gradient Ward Identity (3.5)** rigorously at **every** continuous $h$ with $N(h) \le K$, fix $v \in \mathbb{R}^{\dim}$, choose a smooth radial cutoff $\chi \in C_c^\infty(B_2)$ with $0 \le \chi \le 1$ and $\chi \equiv 1$ on $B_1$, and for small nonzero $|\varepsilon| \le \varepsilon_0$ define the **self-scaling truncation radius**
$$
R(\varepsilon) := \big\lceil C_0 |\log |\varepsilon||^{2/c'} \big\rceil, \qquad g_{R(\varepsilon)}(x) := \chi\big(x / R(\varepsilon)\big)\,(v\cdot x) \in C_c^\infty(\mathbb{R}^{\dim}), \tag{3.8}
$$
where $c' > 0$ is the stretched-exponential localization exponent of `Track 159 (1)` and $C_0$ is large enough that $c_3 R(\varepsilon)^{c'} \ge 20 |\log|\varepsilon||$. Crucially, as $\varepsilon \to 0$:
$$
\sup_{|t| \le |\varepsilon|} \|t\, g_{R(\varepsilon)}\|_\infty \;\le\; 2|v|\,|\varepsilon| R(\varepsilon) \;\longrightarrow\; 0, \qquad \sup_{|t| \le |\varepsilon|} N\big(h + t\, g_{R(\varepsilon)}\big) \;\le\; K + 1 \qquad (\text{small } |\varepsilon|). \tag{3.9}
$$
We evaluate $\varepsilon^{-1}(\Phi(h + \varepsilon g_{R(\varepsilon)}) - \Phi(h))$ in two ways:
- *Left-hand side:* Both $h + \varepsilon g_{R(\varepsilon)}$ and $h + \varepsilon v\cdot\mathrm{id}$ agree identically on $B_{R(\varepsilon)}$ and obey the uniform linear lower bound $-(K + |v|)(1 + |x|)$. Comparing them via `Track 180 (A.7)–(A.8)` at cutoff $J = R(\varepsilon)$ and scale $B = b^n$ with $n = \lceil C_1 |\log|\varepsilon|| \rceil$ (choosing $C_1$ so $B^{-\epsilon} \ll |\varepsilon|^5$ while $R(\varepsilon)^{c'} \gg n$) yields $|\Phi(h + \varepsilon g_{R(\varepsilon)}) - e_{h + \varepsilon v\cdot\mathrm{id}}(\Phi)| \le C_K |\varepsilon|^4 = o(|\varepsilon|)$. Since $h + \varepsilon v\cdot\mathrm{id} = A_{\varepsilon v}(\tau_{-\varepsilon v} h)$, `Track 180 Thm A.1(2)` gives $e_{h + \varepsilon v\cdot\mathrm{id}}(\Phi) = (\exp(\varepsilon v\cdot H)\Phi)(\tau_{-\varepsilon v} h)$. Hence
  $$
  \frac{\Phi(h + \varepsilon g_{R(\varepsilon)}) - \Phi(h)}{\varepsilon} = \frac{(\exp(\varepsilon v\cdot H)\Phi)(\tau_{-\varepsilon v} h) - \Phi(h)}{\varepsilon} + o(1) \qquad (\varepsilon \to 0).
  $$
- *Right-hand side:* By (0.4),
  $$
  \frac{\Phi(h + \varepsilon g_{R(\varepsilon)}) - \Phi(h)}{\varepsilon} = \frac{1}{\varepsilon}\int_0^\varepsilon \int_{\mathbb{R}^{\dim}} \chi\big(x / R(\varepsilon)\big)\,(v\cdot x)\, d\Lambda_{h + t g_{R(\varepsilon)}}^\Phi(x)\, dt.
  $$
  By (3.9), $N(h + t g_{R(\varepsilon)}) \le K + 1$ uniformly, so `Track 193 Thm 17 (54)` (uniform $L^2(\pi)$-bound on $s_\Phi$) together with uniform stretched-exponential localization of $\pi^{h + t g_{R(\varepsilon)}}(B_M^c)$ bounds the exterior integral $\int_{|x| > M} |v\cdot x|\, d|\Lambda_{h + t g_{R(\varepsilon)}}^\Phi|(x) \le C_K e^{-c M^{c'}}$ uniformly in $t, \varepsilon$. On any fixed ball $B_M$, for small $|\varepsilon|$ we have $\chi(x/R(\varepsilon)) \equiv 1$ on $B_M$; by (3.9) $h + t g_{R(\varepsilon)} \to h$ uniformly on $\mathbb{R}^{\dim}$, so each finite-stage derivative $\nabla J_n(h + t g_{R(\varepsilon)})$ converges weakly to $\nabla J_n(h)$ on $B_M$ (by uniqueness of minimizers), and the uniform TV tail `Track 193 (50)` on $N \le K + 1$ upgrades this to $\int_{B_M} (v\cdot x)\,d\Lambda_{h + t g_{R(\varepsilon)}}^\Phi(x) \to \int_{B_M} (v\cdot x)\,d\Lambda_h^\Phi(x)$ uniformly for $|t| \le |\varepsilon|$. Sending $\varepsilon \to 0$ and then $M \to \infty$ gives $\int (v\cdot x) s_\Phi(h, x)\,d\pi^h(x)$.

Equating both sides and expanding $\exp(\varepsilon v\cdot H)\Phi = \Phi + \varepsilon(v\cdot H\Phi) + O(\varepsilon^2)$ (using continuity of $y \mapsto (v\cdot H\Phi)(\tau_y h)$ at $y = 0$, as $H\Phi \in E$) gives
$$
\lim_{\varepsilon \to 0} \frac{\Phi(\tau_{-\varepsilon v} h) - \Phi(h)}{-\varepsilon} = (v\cdot H\Phi)(h) - \int_{\mathbb{R}^{\dim}} (v\cdot x)\, s_\Phi(h, x)\, d\pi^h(x),
$$
proving pointwise spatial differentiability and (3.5) at every $h$ with $N(h) < \infty$. Since $|X| s_\Phi \in \bigcap_{p<\infty} L^p(\nu)$ by Hölder and stretched-exponential tails of $X$, we get $\partial_i \Phi \in \bigcap_{p<\infty} L^p(\mu)$, and $\Phi(\tau_{\varepsilon e_i} h) - \Phi(h) = \int_0^\varepsilon (\partial_i \Phi)(\tau_{s e_i} h)\,ds$ yields $L^p(\mu)$ differentiability by Minkowski's inequality. Differentiating $K_b R_y \Phi = R_{y/b} K_b \Phi = b^{-\Delta} R_{y/b} \Phi$ at $y = 0$ yields $K_b(\partial_i \Phi) = b^{-(\Delta + 1)} \partial_i \Phi$. If $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ is nonzero and boost-invariant ($H_i \Phi = 0$), then $\partial_i \Phi$ cannot vanish identically for all $i$ (else $\Phi(\tau_y h) = \Phi(h)$ for all $y$, forcing $\Phi$ to be constant by spatial mixing of $\mu$, contradicting $\Phi \neq 0$ centered); stationarity gives $\mathbb{E}_\nu[x_i s_\Phi] = -\mathbb{E}_\mu[\partial_i \Phi] = 0$, and $\tau_y 0 = 0$ gives $(\partial_i \Phi)(0) = 0$, proving (3.6). Finally, for $h + \frac{\varepsilon}{2}|\cdot|^2$ ($\varepsilon \ge 0$), the identical self-scaling cutoff $R(\varepsilon) = C_0|\log\varepsilon|^{2/c'}$ on $\frac{1}{2}\chi(x/R(\varepsilon))|x|^2$ keeps $E_R(h + \frac{t}{2}\chi_{R(\varepsilon)}|\cdot|^2) \le E_R(h)$ uniformly for all $t \ge 0$ and gives $\partial_\varepsilon|_{\varepsilon=0+}\mathbb{E}_\mu[\Phi(h + \frac{\varepsilon}{2}|\cdot|^2)] = \frac{1}{2}\mathbb{E}_\nu[|X|^2 s_\Phi(h, X)]$. $\square$

*Remark (exact cross-checks of (3.5)):* For $\Phi = U_j$, (3.5) gives $\int x_i s_{U_j}\,d\pi^h = \delta_{ij} - G_{ij}(h)$, verified directly by differentiating $\mathbb{E}[X_{1,y; i}^h] = y_i - U_i(\tau_y h)$ at $y = 0$. For $\Phi = C$, (3.5) gives $\int x_i s_C\,d\pi^h = -U_i(h) - \partial_i C(h)$, verified directly by differentiating $\mathbb{E}[X_{t,0; i}^h] = -t\partial_{y_i}|_{y=0}\mathbb{E}[T_{0,t} h(y)]$ at $t = 1$. For $\Phi = \Phi_{\mathrm{curv}}$ in 1+1D, $\int x s_{\Phi_{\mathrm{curv}}}\,d\pi^h = -\partial_x \Phi_{\mathrm{curv}}(h)$, verified directly from $-\frac{1}{2}\partial_y^2|_{y=0}(y - U_1(\tau_y h))$. Note that (3.6) refutes any naive expectation that boost invariance forces $\int x_i s_\Phi\,d\pi^h \equiv 0$ pointwise: pure linear tilt $h \mapsto h + \varepsilon v\cdot\mathrm{id} = A_{\varepsilon v}(\tau_{-\varepsilon v} h)$ combines a boost with a spatial translation $-\varepsilon v$.

---

## 4. Basin-Integrated Score Measure $\mathcal{M}_h^\Phi$, Exact Equivalence with `Track 162 Thm 10`, and Time-Integrated Borderline at $\alpha + \beta = z$

We now connect `Track 193 Thm 19` directly to `Track 162 Thm 10` ($q_t(\Phi) > 0$) and to the expected unit-time basin volume measure $\rho_1^h(B) := \int_{\mathbb{R}^{\dim}} \pi_{1, y}^h(B)\,dy$ of `Track 200 (1.5)`.

**Theorem 4 (Basin-Integrated Score Measure $\mathcal{M}_h^\Phi$, Exact $q_t(\Phi) = 0$ Equivalence, Linear-Tilt Invariance, and Basin Pushforward Intertwining).**
*Let $\Phi \in E_{\ge d}$ ($d \in \{1, \beta\}$). For every continuous $h$ with $N(h) < \infty$ and every bounded Borel set $B \subset \mathbb{R}^{\dim}$, define*
$$
\mathcal{M}_h^\Phi(B) := \int_{\mathbb{R}^{\dim}} \Lambda_{\tau_y h}^\Phi(B - y)\, dy = \int_{\mathbb{R}^{\dim}} \int_B s_\Phi(\tau_y h, z - y)\, \pi_{1, y}^h(dz)\, dy. \tag{4.1}
$$
*Then:*
1. *(Pointwise well-posedness and exact Tonelli–Jensen $L^p$ contraction against $\rho_1^h$.)* *For every $h$ with $N(h) < \infty$ and every bounded Borel $B \subset B_{R_0}$, $|\Lambda_{\tau_y h}^\Phi|(B - y)$ decays stretched-exponentially in $|y|$ (uniformly under bounded perturbations supported on $B_{R_0}$), so $\mathcal{M}_h^\Phi$ is a well-defined signed Radon measure with $\mathcal{M}_h^\Phi \ll \rho_1^h$, and for every $g \in C_c(\mathbb{R}^{\dim})$,*
   $$
   \int_{\mathbb{R}^{\dim}} \big(\Phi(\tau_y(h + g)) - \Phi(\tau_y h)\big)\, dy = \int_0^1 \int_{\mathbb{R}^{\dim}} g(z)\, d\mathcal{M}_{h + tg}^\Phi(z)\, dt. \tag{4.2}
   $$
   *Its Radon–Nikodym density $m_\Phi(h, z) := d\mathcal{M}_h^\Phi / d\rho_1^h(z)$ satisfies the exact $L^p$ contraction bound*
   $$
   \frac{1}{\mathrm{Vol}(B_1)}\,\mathbb{E}_\mu\left[\int_{B_1} |m_\Phi(h, z)|^p\, d\rho_1^h(z)\right] \;\le\; \|s_\Phi\|_{L^p(\nu)}^p < \infty \qquad (\forall 1 \le p < \infty). \tag{4.3}
   $$
2. *(Exact equivalence with `Track 162 Thm 10`.)* *For centered $\Phi \in E_{\ge d}$ ($d \in \{1, \beta\}$),*
   $$
   \mathcal{M}_h^\Phi \equiv 0 \;\;(\mu\text{-a.e. } h) \quad \Longleftrightarrow \quad q_t(\Phi) = 0 \quad \Longleftrightarrow \quad \Phi \in \mathrm{span}\{U_1, \dots, U_{\dim}\} + \sum_{i=1}^{\dim} N_i E. \tag{4.4}
   $$
   *In particular, $\mathcal{M}_h^{U_i} \equiv 0$ and $\mathcal{M}_h^{G_{ij}} \equiv 0$ identically, whereas **every** nonzero Wall A obstruction $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ (at $d = 1$ unconditionally, and at $d = \beta$ assuming Milestone 1) satisfies $\mathcal{M}_h^\Phi \not\equiv 0$, and for the tilt-current mode $C \in E_\beta$, $\mathcal{M}_h^C = \partial_t|_{t=1}\rho_t^h$ is the exact unit-time rate of change of the expected basin measure.*
3. *(Exact pointwise linear-tilt invariance and basin-pushforward intertwining.)* *For every $\Phi \in E_{\ge d}$ with $H_i \Phi \in \mathrm{span}\{1, U_1, \dots, U_{\dim}\} + \sum_j N_j E$ (in particular every boost-invariant $\Phi \in E_{\mathrm{aff}}^{\le \beta}$, as well as $C$ and $Q_{ij}^\circ$), $\mathcal{M}_h^\Phi$ is **pointwise invariant under all linear tilts** and obeys the basin-pushforward intertwining (for pure $\Phi \in E_\Delta$, $b \ge 1$):*
   $$
   \mathcal{M}_{h + v\cdot\mathrm{id}}^\Phi = \mathcal{M}_h^\Phi \quad (\forall v \in \mathbb{R}^{\dim}), \qquad \mathcal{M}_h^\Phi = b^{\alpha + \Delta - \dim}\,\mathbb{E}\Big[\big(Z_D(\cdot/b)\big)_* \mathcal{M}_{h'}^\Phi\Big]. \tag{4.5}
   $$

*Proof.*
**Part (1).** Fix $N(h) \le K$, $B \subset B_{R_0}$, and $g \in C_c(B_{R_0})$ with $\|g\|_\infty \le M$. For $|y| \ge 2 R_0 + 2$ and $t \in [0, 1]$, $N(\tau_y(h + tg)) \le C(K + M)(1 + |y|)^a$. Choose $W = b^n$ with $n := \lfloor |y|^{c'/2} \rfloor$ in `Track 193 §10.1 (50)` (which holds with a polynomial factor in $N$, `Track 193` line 838); the TV error $\|\Lambda_{\tau_y(h+tg)}^\Phi - \nabla J_n(\tau_y(h+tg))\|_{\mathrm{TV}}$ is at most $C(1 + |y|)^C b^{-n(A - d - \eta)} = O(\exp(-c_1 |y|^{c'/2}))$. For the finite-stage term, `Track 193 (52)` bounds $|\nabla J_n(\tau_y(h+tg))|(B - y) \le C_A (1+n)^C b^{n(d+\alpha)} \sup_{|w| \le C_A b^{-n}} \pi_{1 - b^{-nz}, w}^{\tau_y(h+tg)}(B - y)$. Because $g$ vanishes outside $B_{R_0}$ (so the zero trial at $y$ has cost unaffected by $g$), quadratic localization bounds $\pi_{1 - b^{-nz}, w}^{\tau_y(h+tg)}(B - y) \le C \exp(-c_2 |y|^{c'})$, overwhelming $b^{n(d+\alpha)} = O(\exp(C|y|^{c'/2}))$. Thus $|\Lambda_{\tau_y(h+tg)}^\Phi|(B - y)$ decays stretched-exponentially in $|y|$ uniformly for $t \in [0, 1]$, justifying both (4.1) and Fubini in (4.2) pointwise for every $N(h) < \infty$.

For (4.3), define the probability measure $\widetilde{\nu}_{B_1}(dh, dy, dz) := \mathrm{Vol}(B_1)^{-1}\mu(dh)\,dy\,\pi_{1,y}^h(dz)\,\mathbf{1}_{z \in B_1}$. By translation invariance of $\mu$ and $\pi_{1,y}^h(dz) = \pi^{\tau_y h}(dz - y)$, for every nonnegative measurable $F$,
$$
\int F(\tau_y h, z - y)\,d\widetilde{\nu}_{B_1} = \frac{1}{\mathrm{Vol}(B_1)}\int_{\mathbb{R}^{\dim}} \mathbb{E}_\mu\Big[\int_{B_1 - y} F(h, x)\,d\pi^h(x)\Big]\,dy = \mathbb{E}_\nu[F],
$$
since $\int_{\mathbb{R}^{\dim}} \mathbf{1}_{x + y \in B_1}\,dy = \mathrm{Vol}(B_1)$ identically for every $x$. Hence $m_\Phi(h, z) = \mathbb{E}_{\widetilde{\nu}_{B_1}}[s_\Phi(\tau_Y h, Z - Y) \mid h, Z = z]$, and conditional Jensen gives (4.3).

**Part (2).** If $\mathcal{M}_h^\Phi \equiv 0$ for $\mu$-a.e. $h$, support approximation (`Track 159 (34)` + clipping as in `Track 193 §12`, combined with the uniform stretched-exponential $|y|$-tail above) extends $\mathcal{M}_h^\Phi \equiv 0$ to every $h$ with $N(h) < \infty$. Then (4.2) gives $\int (\Phi(\tau_y(h + g)) - \Phi(\tau_y h))\,dy = 0$ for all $g \in C_c(\mathbb{R}^{\dim})$. Applying $M_t$ (at $t = b^z - 1$, using $M_t \Phi = L_b^{-1} S_{1/b} \Phi$ on $E$ and changing variables in $y$) gives $\int ((M_t \Phi)(\tau_y(h+g)) - (M_t \Phi)(\tau_y h))\,dy = 0$. Approximating downward point savings $a_j > 0$ at finitely many sites $z_j$ by $g_\delta(x) := -\sum_j a_j \phi_\delta(x - z_j) \in C_c(\mathbb{R}^{\dim})$ ($0 \le \phi_\delta \le 1$, $\phi_\delta(0) = 1$, $\mathrm{supp}\,\phi_\delta \subset B_\delta$) gives $T_{0,t}(h + g_\delta) \to T_{0,t} h'$ locally uniformly as $\delta \downarrow 0$ with a uniform spatial-tail majorant in $|y|$ (as in `Track 162 §9.2`), recovering `Track 162 (28)` by dominated convergence; its grid calculation (`Track 162 §9.3`, lines 433–469) proves $\Phi \in \mathrm{span}\{U_1, \dots, U_{\dim}\} + \sum_i N_i E$, whence $q_t(\Phi) = 0$ by `Track 162 Thm 10`. Conversely, $\Lambda_{\tau_y h}^{U_i}(dz - y) = \partial_{y_i}\pi_{1,y}^h(dz)$ and $\Lambda_{\tau_y h}^{N_i v}(dz - y) = \partial_{y_i}\Lambda_{\tau_y h}^v(dz - y)$ are exact $y_i$-divergences whose spatial integrals over $y \in \mathbb{R}^{\dim}$ vanish identically; similarly $\mathcal{M}_h^{G_{ij}} \equiv 0$ and $\mathcal{M}_h^C(g) = \partial_t|_{t=1}\int \int g(z)\,\pi_{t,y}^h(dz)\,dy = \partial_t|_{t=1}\rho_t^h(g)$.

**Part (3).** Since $\tau_y(h + v\cdot\mathrm{id} + \varepsilon g) = A_v(\tau_{y - v}(h + \varepsilon g))$ modulo constants, for any $\Phi$ with $H_i \Phi \in \mathrm{span}\{1, U_1, \dots, U_{\dim}\} + \sum_j N_j E$ we have $\Phi(\tau_y(h + v\cdot\mathrm{id} + \varepsilon g)) - \Phi(\tau_y(h + v\cdot\mathrm{id})) = \Phi(\tau_{y-v}(h + \varepsilon g)) - \Phi(\tau_{y-v} h)$ plus terms in $\mathrm{span}\{U_i\} + \sum_j N_j E$ whose spatial integrals over $y \in \mathbb{R}^{\dim}$ vanish identically by Part (2). Shifting $y' = y - v$ yields $\mathcal{M}_{h + v\cdot\mathrm{id}}^\Phi = \mathcal{M}_h^\Phi$. Finally, integrating $(K_b \Phi)(\tau_y(h + \varepsilon g)) - (K_b \Phi)(\tau_y h) = \mathbb{E}[\Phi(\tau_{by} h'_{h+\varepsilon g}) - \Phi(\tau_{by} h'_h)]$ over $y \in \mathbb{R}^{\dim}$, substituting $y' = b y$ ($dy = b^{-\dim} dy'$), and differentiating at $\varepsilon = 0$ gives $b^{-\Delta} \mathcal{M}_h^\Phi = b^{\alpha - \dim}\mathbb{E}[(Z_D(\cdot/b))_* \mathcal{M}_{h'}^\Phi]$, proving (4.5). $\square$

We next record the exact time-integrability phase transition of the derivative measure at the collision $\alpha + \beta = z$.

**Proposition 4.2 (Time-Integrated Derivative Measure $\Omega_{h, T}^\Phi$ and the Exact $\alpha + \beta = z$ Borderline).**
*For every pure eigenvector $\Phi \in E_\Delta$ and $T > 0$, define $\Omega_{h, T}^\Phi := \int_0^T \Lambda_h^{M_t \Phi}\,dt = \frac{\delta}{\delta h}\int_0^T (M_t \Phi)(h)\,dt$. Then:*
1. *(Exact scaling of individual terms and transition at $\Delta = \beta$.)* *For every $t \ge 0$,*
   $$
   \Lambda_h^{M_t \Phi} = \mathbb{E}\big[(Z_t)_* \Lambda_{T_{0,t} h}^\Phi\big] = (1 + t)^{-\xi(\alpha + \Delta)}\,\big(x \mapsto (1 + t)^\xi x\big)_* \Lambda_{S_{(1+t)^{-\xi}}^{\mathrm{prof}} h}^\Phi, \tag{4.6}
   $$
   *so $\mathbb{E}_\mu[\|\Lambda_h^{M_t \Phi}\|_{\mathrm{TV}}^p]^{1/p} = (1 + t)^{-\xi(\alpha + \mathrm{Re}\,\Delta)}\|s_\Phi\|_{L^p(\nu)}$. Consequently, $\int_0^\infty \|\Lambda_h^{M_t \Phi}\|_{\mathrm{TV}}\,dt$ diverges polynomially for $\mathrm{Re}\,\Delta < \beta$, hits the **exact logarithmic borderline** $(1 + t)^{-1}$ at $\Delta = \beta$, and converges absolutely in every $L^p(\mu)$ for $\mathrm{Re}\,\Delta > \beta$ (including $G_{ij}$ at $\Delta = z$, where $\xi(\alpha + z) = 2\xi = 1 + \kappa > 1$).*
2. *(Exact telescoping of $C$ vs angular $\log T$ growth at $\Delta = \beta$.)* *At $\Delta = \beta$, the tilt-current mode $C$ telescopes uniformly in total variation:*
   $$
   \Omega_{h, T}^C = \pi_{1 + T, 0}^h - \pi_{1, 0}^h, \qquad \sup_{T > 0} \|\Omega_{h, T}^C\|_{\mathrm{TV}} \le 2 \qquad (\forall h). \tag{4.7}
   $$
   *By contrast, in 2+1D, for any pure eigenvector $\Phi \in E_\beta$ in $O(2)$ spin sector $m \ge 1$ and the bounded angular perturbation $g_m(x) := \chi(|x|)\cos(m\theta(x))$ ($\chi \in C^\infty([0,\infty))$, $\chi = 0$ on $[0, 1/2]$, $\chi = 1$ on $[1, \infty)$), evaluating at flat input $h \equiv 0$ yields*
   $$
   \Omega_{0, T}^\Phi(g_m) = c_m(\Phi)\,\log T + O(1) \qquad (T \to \infty), \qquad c_m(\Phi) := \int_{\mathbb{R}^2} \cos(m\theta(u))\, s_\Phi(0, u)\,\rho_{\mathrm{flat}}(u)\,du, \tag{4.8}
   $$
   *whereas for every spin-$0^+$ mode at $\Delta = \beta$ on bounded log-periodic radial perturbations $g_\omega(x) = \chi(|x|)|x|^{i\omega}$ ($\omega \neq 0$), $\Omega_{0, T}^\Phi(g_\omega) = \frac{(1+T)^{i\xi\omega} - 1}{i\xi\omega}\widehat{F}_\Phi(\omega) + O(1)$ stays bounded in $T$ (with $\widehat{F}_C(\omega) = i\xi\omega\int |u|^{i\omega}\rho_{\mathrm{flat}}(u)\,du$ cancelling the $\omega = 0$ pole identically).*

*Proof.*
Differentiating $(M_t \Phi)(h) = (1+t)^{-\xi\Delta} \Phi(S_{(1+t)^{-\xi}}^{\mathrm{prof}} h)$ along $h + \varepsilon g$ gives (4.6) directly (as $(S_{(1+t)^{-\xi}}^{\mathrm{prof}}(h + \varepsilon g))(u) = (1+t)^{-\kappa}(h((1+t)^\xi u) + \varepsilon g((1+t)^\xi u))$ and $\xi\Delta + \kappa = \xi(\alpha + \Delta)$). For $C(h) = \partial_t|_{t=1}\mathbb{E}[T_{0,t} h(0)]$, `Track 162 (12a)` gives $\int_0^T (M_t C)(h)\,dt = b_{1+T}(h) - b_1(h)$, whose functional derivative is $\pi_{1+T,0}^h - \pi_{1,0}^h$, proving (4.7). For (4.8), substituting $h = 0$ (invariant under $S_{(1+t)^{-\xi}}^{\mathrm{prof}}$) into (4.6) at $\Delta = \beta$ gives $\Lambda_0^{M_t \Phi}(g_m) = (1 + t)^{-1}\int \chi((1+t)^\xi |u|)\cos(m\theta(u)) s_\Phi(0, u)\rho_{\mathrm{flat}}(u)\,du$; dominated convergence as $t \to \infty$ yields $(1+t)\Lambda_0^{M_t \Phi}(g_m) \to c_m(\Phi)$ with integrable error $O((1+t)^{-1 - \delta})$ (since $\pi^0(B_{(1+t)^{-\xi}}) \le C(1+t)^{-2\xi}$ by boundedness of $\rho_{\mathrm{flat}}$ and $s_\Phi(0,\cdot) \in L^2(\rho_{\mathrm{flat}})$), and integrating over $[0, T]$ proves (4.8). The radial Mellin calculation is identical. $\square$

---

## 5. Binary-Interface Pushforward Reduction and Triple-Junction Irrelevance via All-Finite-$L^p$ Scores

We now exploit the **two** sharpest features of `Track 193 Thms 17 & 19` simultaneously: exact zero total mass $\Lambda_{h'}^\Phi(\mathbb{R}^2) = 0$ and the all-finite-$L^p$ score upgrade $s_\Phi \in \bigcap_{p<\infty} L^p(\nu)$. Together they localize the entire pushforward (0.3) strictly onto shock interfaces and show that in 2+1D **triple junctions are strictly irrelevant across all of Wall A** under a threshold far weaker than codimension $2$.

**Theorem 5 (Unconditional Binary-Interface Reduction, Unconditional Shock-Density Lower Bound, and Triple-Junction Irrelevance in 2+1D).**
*Work in 2+1D ($\dim = 2$) with any pure eigenvector $\Phi \in E_\Delta$ ($0 < \mathrm{Re}\,\Delta < z$, covering both Wall A cutoffs $d = 1$ and $d = \beta = 11/9$). For $b \ge 2$, put $D := 1 - b^{-z}$ and $R_b := C_0 (\log b)^{2/c'}$ (with $C_0$ large enough that $\mathbb{P}_\nu(|X| > R_b) \le C b^{-4P}$ for any prescribed $P < \infty$).*

1. *(Unconditional binary-interface reduction — zero assumptions on shock smoothness or triple junctions.)* *For every Borel set $A \subset \mathbb{R}^2$, let $\Omega_A(b) := \{u \in \mathbb{R}^2 : Z_D(u/b) \in A\}$ and let $\mathcal{E}_{\mathrm{int}}(A; b, R_b) := \{\Omega_A(b) \cap B_{R_b} \neq \varnothing \text{ and } \Omega_A(b)^c \cap B_{R_b} \neq \varnothing\}$ be the event that the binary interface $\partial \Omega_A(b)$ crosses $B_{R_b}$. Then unconditionally (even on `Track 181`'s fractal shock walls),*
   $$
   \Lambda_h^\Phi(A) = b^{\alpha + \Delta}\,\mathbb{E}\Big[\mathbf{1}_{\mathcal{E}_{\mathrm{int}}(A; b, R_b)}\,\Lambda_{h'}^\Phi\big(\Omega_A(b)\big) \,\Big|\, h\Big] + O_{L^1(\mu)}(b^{-P}). \tag{5.1}
   $$
   *Consequently, for every nonzero $\Phi \in E_\Delta$, every Borel $A$ with $\Lambda_h^\Phi(A) \not\equiv 0$, and every $\delta > 0$,*
   $$
   \mathbb{P}_\mu\big(\mathcal{E}_{\mathrm{int}}(A; b, R_b)\big) \;\ge\; c_{\Phi, A, \delta}\, b^{-(\alpha + \mathrm{Re}\,\Delta) - \delta}. \tag{5.2}
   $$
   *Applying (5.2) to $\Phi = U_1$ ($\alpha + \gamma = 1$) and any half-space $A_a = \{x_1 > a\}$ with $f_{X_{1,0; 1}}(a) > 0$ gives the 5-line unconditional lower bound $\mathbb{P}_\mu(\mathcal{E}_{\mathrm{int}}(A_a; b, R_b)) \ge c_\delta b^{-1 - \delta}$ ($\forall \delta > 0$, lower Minkowski dimension $\ge 1$).*
2. *(Exact triple-junction irrelevance and pure two-origin reduction of 2+1D Wall A.)* *Partition the space of realizations of the first slab $D_{[0, D]}$ by the number of distinct time-$0$ origins seen inside $B_{R_b/b}(0)$:*
   $$
   \mathcal{E}_k(b, R_b) := \big\{\# Z_D(B_{R_b/b}(0)) = k\big\}\;\;(k = 1, 2), \qquad \mathcal{E}_{\ge 3}(b, R_b) := \big\{\# Z_D(B_{R_b/b}(0)) \ge 3\big\}.
   $$
   *Then:*
   - *On $\mathcal{E}_1(b, R_b)$, the single-origin contribution vanishes to arbitrary order: $\mathbb{E}_\mu[b^{\alpha+\mathrm{Re}\,\Delta}\|(Z_D(\cdot/b))_*\Lambda_{h'}^\Phi\|_{\mathrm{TV}}\,\mathbf{1}_{\mathcal{E}_1(b, R_b)}] = O_P(b^{-P})$.*
   - *On $\mathcal{E}_{\ge 3}(b, R_b)$, for every $p \in (1, \infty)$,*
     $$
     \mathbb{E}_\mu\Big[b^{\alpha + \mathrm{Re}\,\Delta}\big\|(Z_D(\cdot/b))_* \Lambda_{h'}^\Phi\big\|_{\mathrm{TV}}\,\mathbf{1}_{\mathcal{E}_{\ge 3}(b, R_b)}\Big] \;\le\; b^{\alpha + \mathrm{Re}\,\Delta}\,\|s_\Phi\|_{L^p(\nu)}\,\mathbb{P}_\mu\big(\mathcal{E}_{\ge 3}(b, R_b)\big)^{1 - 1/p}. \tag{5.3}
     $$
   - *Therefore, under **any** triple-junction upper bound $\mathbb{P}_\mu(\mathcal{E}_{\ge 3}(b, R_b)) \le C b^{-\sigma_3 + o(1)}$ with $\sigma_3 > \alpha + \mathrm{Re}\,\Delta$ — requiring only **$\sigma_3 > 25/18 \approx 1.389$ for $d = 1$** or **$\sigma_3 > 29/18 \approx 1.611$ for $d = \beta$** (strictly below the geometric codimension-2 value $\sigma_3 = 2$, with margins $\gamma = 11/18$ and $\alpha = 7/18$ respectively!) — all $k \ge 3$ origins drop out completely, and $\Lambda_h^\Phi$ is recovered solely from the two-origin basin partition $B_{R_b} = \Omega_1 \sqcup \Omega_2$ with origins $\{X_1, X_2\}$:*
     $$
     \Lambda_h^\Phi = \lim_{b\to\infty} b^{\alpha + \Delta}\,\mathbb{E}\Big[\mathbf{1}_{\mathcal{E}_2(b, R_b)}\,\Lambda_{h'}^\Phi(\Omega_1)\,\big(\delta_{X_1} - \delta_{X_2}\big) \,\Big|\, h\Big] \qquad \text{in } L^1(\mu;\; \mathrm{TV}). \tag{5.4}
     $$
     *In particular, under $\sigma_3 > \alpha + d$, strict (TI) past $d \in \{1, \beta\}$ holds if every boost-invariant $\Phi \in E_{\mathrm{aff}} \cap E_\Delta$ ($\mathrm{Re}\,\Delta \le d$) exhibits signed two-origin interface cancellation $\mathbb{E}_\mu[\|b^{\alpha + \Delta}\mathbb{E}[\mathbf{1}_{\mathcal{E}_2}\Lambda_{h'}^\Phi(\Omega_1)(\delta_{X_1} - \delta_{X_2}) \mid h]\|_{\mathrm{TV}}] \to 0$.*

*Proof.*
**Part (1).** By (0.3) for $K_b \Phi = b^{-\Delta}\Phi$, $\Lambda_h^\Phi(A) = b^{\alpha+\Delta}\mathbb{E}[\Lambda_{h'}^\Phi(\Omega_A(b)) \mid h]$. On the complement of $\mathcal{E}_{\mathrm{int}}(A; b, R_b)$, either $\Omega_A(b) \cap B_{R_b} = \varnothing$ (so $|\Lambda_{h'}^\Phi(\Omega_A(b))| \le |\Lambda_{h'}^\Phi|(B_{R_b}^c)$) or $B_{R_b} \subset \Omega_A(b)$, in which case **zero total mass** $\Lambda_{h'}^\Phi(\mathbb{R}^2) = 0$ gives $\Lambda_{h'}^\Phi(\Omega_A(b)) = -\Lambda_{h'}^\Phi(\Omega_A(b)^c)$, again bounded by $|\Lambda_{h'}^\Phi|(B_{R_b}^c)$. Taking $\mathbb{E}_\mu$ and applying Cauchy–Schwarz yields
$$
b^{\alpha + \mathrm{Re}\,\Delta}\,\mathbb{E}_\mu\big[|\Lambda_{h'}^\Phi|(B_{R_b}^c)\big] \;\le\; b^{\alpha + \mathrm{Re}\,\Delta}\,\|s_\Phi\|_{L^2(\nu)}\,\mathbb{P}_\nu(|X| > R_b)^{1/2} \;=\; O_P(b^{-P}),
$$
proving (5.1). Applying Hölder with any $p \in (1, \infty)$ to (5.1) gives
$$
0 < \mathbb{E}_\mu\big[|\Lambda_h^\Phi(A)|\big] \;\le\; b^{\alpha + \mathrm{Re}\,\Delta}\,\|s_\Phi\|_{L^p(\nu)}\,\mathbb{P}_\mu\big(\mathcal{E}_{\mathrm{int}}(A; b, R_b)\big)^{1 - 1/p} + O_P(b^{-P});
$$
choosing $p$ large enough that $(\alpha + \mathrm{Re}\,\Delta)/(1 - 1/p) < \alpha + \mathrm{Re}\,\Delta + \delta$ proves (5.2). For $\Phi = U_1$ and $A_a = \{x_1 > a\}$, Theorem 1(2) gives $\mathbb{E}_\mu[\Lambda_h^{U_1}(A_a)] = -\int_{x_1 > a} \partial_{x_1} f_{X_{1,0}}(x)\,dx = \int_{\mathbb{R}} f_{X_{1,0}}(a, x_2)\,dx_2 = f_{X_{1,0; 1}}(a) > 0$, establishing $\mathbb{P}_\mu(\mathcal{E}_{\mathrm{int}}(A_a; b, R_b)) \ge c_\delta b^{-1-\delta}$.

**Part (2).** On $\mathcal{E}_1(b, R_b)$, all $u \in B_{R_b}$ map to one common origin $X_*$, so $(Z_D(\cdot/b))_* \Lambda_{h'}^\Phi = \Lambda_{h'}^\Phi(B_{R_b})\delta_{X_*} + (Z_D(\cdot/b))_*(\Lambda_{h'}^\Phi|_{B_{R_b}^c})$; since $\Lambda_{h'}^\Phi(B_{R_b}) = -\Lambda_{h'}^\Phi(B_{R_b}^c)$, its total variation is at most $2|\Lambda_{h'}^\Phi|(B_{R_b}^c)$, contributing $O_P(b^{-P})$ in $L^1(\mu)$. On $\mathcal{E}_{\ge 3}(b, R_b)$, the pushforward never increases total variation, so $\|(Z_D(\cdot/b))_*\Lambda_{h'}^\Phi\|_{\mathrm{TV}} \le \|\Lambda_{h'}^\Phi\|_{\mathrm{TV}} = \int |s_\Phi(h', u)|\,d\pi^{h'}(u)$, and Hölder gives (5.3). When $\mathbb{P}_\mu(\mathcal{E}_{\ge 3}(b, R_b)) \le C b^{-\sigma_3 + o(1)}$ with $\sigma_3 > \alpha + \mathrm{Re}\,\Delta$, choosing $p$ large enough that $\sigma_3(1 - 1/p) > \alpha + \mathrm{Re}\,\Delta$ drives the right-hand side of (5.3) to $0$ polynomially as $b \to \infty$. On $\mathcal{E}_2(b, R_b)$, $B_{R_b} = \Omega_1 \sqcup \Omega_2$ with two origins $X_1, X_2$, and $\Lambda_{h'}^\Phi(\Omega_1) + \Lambda_{h'}^\Phi(\Omega_2) = -\Lambda_{h'}^\Phi(B_{R_b}^c)$ yields $(Z_D(\cdot/b))_*\Lambda_{h'}^\Phi = \Lambda_{h'}^\Phi(\Omega_1)(\delta_{X_1} - \delta_{X_2}) + O_{\mathrm{TV}}(|\Lambda_{h'}^\Phi|(B_{R_b}^c))$, proving (5.4). By injectivity of $\Phi \mapsto s_\Phi$ (`Track 193 Thm 19`), vanishing of the limit (5.4) forces $\Phi = 0$. $\square$

*Honest Geometric Note:* As `Track 181` (line 486) cautioned, in 2+1D shock walls are strictly fractal and no unconditional proof of $\mathbb{P}_\mu(\mathcal{E}_{\ge 3}(b, R_b)) \le C b^{-\sigma_3}$ for $\sigma_3 > 25/18$ is currently in the library. Notice also how sharply $\Delta \le \beta$ contrasts with $\Delta = z$ ($G_{ij}$): at $\Delta = z$, $\alpha + z = 2$ saturates the geometric codimension-2 exponent $\sigma_3 = 2$ with zero margin, whereas Wall A enjoys strict margins $\gamma = 11/18$ (at $d = 1$) and $\alpha = 7/18$ (at $d = \beta$) — and $\mathcal{E}_{\ge 3}(b, R_b)$ is contained in the event of **3 pairwise disjoint backward geodesics** on $[0, 1 - b^{-z}]$ ending inside $B_{R_b/b}(0)$ (since by uniqueness of minimizers, any merger before time $D$ forces identical time-$0$ origins).

---

## 6. Exact 2-Point Competition Susceptibility $\chi^h$, Curl-Free PDE `(CURL)`, Coalesced-Plateau Annihilation, and Ruthlessly Honest Obstruction Verdict

We now carry out the closed-polygon / second-variation analysis of `(56)` on separated perturbations $g_1, g_2$ and finite separated wells, and prove a complete structural obstruction table showing exactly why `(55)–(56)` alone cannot close Wall A without quantitatively invoking $\alpha + \Delta \le z$.

**Theorem 6 (2-Point Competition Susceptibility $\chi^h$, Curl-Free PDE `(CURL)`, Coalesced-Plateau Annihilation, and Explicit Two-Well Calibration).**

1. *(Separated Lipschitz bound and symmetric 2-point competition susceptibility $\chi^h$.)* *Let $h \in C(\mathbb{R}^{\dim})$ obey $N(h) \le K$, and let $B_1, B_2 \subset \mathbb{R}^{\dim}$ be disjoint compact sets with $\mathrm{dist}(B_1, B_2) \ge r_0 > 0$. Then:*
   - *There exists $C_{K, r_0} < \infty$ such that for all nonnegative $g_1 \in C_c(B_1)$ and all $\varepsilon > 0$,*
     $$
     0 \;\le\; \pi^{h + \varepsilon g_1}(B_2) - \pi^h(B_2) \;\le\; C_{K, r_0}\,\varepsilon\,\|g_1\|_\infty. \tag{6.1}
     $$
   - *The cross second variation of the concave functional $h \mapsto \mathbb{E}[T_{0,1} h(0)]$ defines a unique symmetric nonnegative Radon measure $\chi^h(dx_1, dx_2)$ on $\{(x_1, x_2) \in \mathbb{R}^{\dim} \times \mathbb{R}^{\dim} : x_1 \neq x_2\}$ (strictly positive on every product of disjoint open balls by `Track 159 Lem 7.5`), obeying $\chi^h(B_1 \times B_2) \le C_{K, r_0}$ and*
     $$
     \left.\frac{\partial}{\partial \varepsilon_1}\right|_{\varepsilon_1 = 0} \int_{B_2} g_2(x_2)\, d\pi^{h + \varepsilon_1 g_1}(x_2) = \iint_{B_1 \times B_2} g_1(x_1)\, g_2(x_2)\, d\chi^h(x_1, x_2) \qquad (\forall g_1 \in C_c(B_1),\; g_2 \in C_c(B_2)). \tag{6.2}
     $$
2. *(Exact graph-Laplacian susceptibility and curl-free PDE `(CURL)` on finite wells.)* *For any finite separated well list $z_1, \dots, z_m \in \mathbb{R}^{\dim}$ with prices $p = (p_1, \dots, p_m) \in \mathbb{R}^m$, the evaluations $\phi(p) := \Phi(h_{z, p})$ and winning probabilities $\pi_j(p) := \mathbb{P}(p_j + D_{0,1}(z_j, 0) = \min_k\{p_k + D_{0,1}(z_k, 0)\}) > 0$ are $C^\infty$ in $p$ (`Track 193 Lem 14`), with $s_j(p) := s_\Phi(h_{z,p}, z_j) = \pi_j(p)^{-1}\partial_{p_j}\phi(p)$. The susceptibility matrix $K_{jk}(p) := \partial_{p_k}\pi_j(p)$ is a symmetric negative graph Laplacian whose off-diagonal entries $K_{jk}(p) = \rho_{jk}(p) > 0$ ($j \neq k$) are the exact pairwise tie densities, and the closed-polygon law (0.4) is equivalent to the exact curl-free PDE system*
   $$
   \pi_j(p)\,\frac{\partial s_j}{\partial p_k}(p) - \pi_k(p)\,\frac{\partial s_k}{\partial p_j}(p) = \rho_{jk}(p)\,\big(s_k(p) - s_j(p)\big) \qquad (\forall 1 \le j \neq k \le m). \tag{6.3}
   $$
   *On two wells $(z_1, z_2)$ with gap $G := D_{0,1}(z_1, 0) - D_{0,1}(z_2, 0)$ (smooth density $f_G(p)$) and relative price $p = p_2 - p_1$: $s_{U_i}(h_{z,p}, z_2) = (z_{2,i} - z_{1,i}) f_G(p)/\mathbb{P}(G > p)$ (exact hazard rate), $G_{ik}(h_{z,p}) = \delta_{ik} - (z_{2,i} - z_{1,i})(z_{2,k} - z_{1,k}) f_G(p)$, and every boost-invariant $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ on $z_1 = (-a, 0), z_2 = (+a, 0)$ in 2+1D satisfies*
   $$
   \Phi\big(\tau_{(y_1, y_2)} h_{(-a,0), (+a,0); 0, p}\big) = \Phi\big(h_{(-a,0), (+a,0); 0, p - 2 a y_1}\big) \qquad (\forall (y_1, y_2) \in \mathbb{R}^2), \tag{6.4}
   $$
   *independent of $y_2$ along the bisector line.*
3. *(Exact two-part coalescence decomposition of $\rho_{jk}(p)$ vs coalesced-plateau annihilation of $\partial_{p_j}\partial_{p_k}\Phi$.)* *Splitting $[0, 1]$ at $D = 1 - b^{-z}$ ($b > 1$) with $A_j(u) := b^\alpha(p_j + D_{0,D}(z_j, u/b))$, $h'_p = \min_l A_l$, and $\Omega_j = \{u : A_j(u) = h'_p(u)\}$ decomposes the tie density into two exact nonnegative parts:*
   $$
   \rho_{jk}(p) = \rho_{jk}^{\mathrm{disj}}(p; b) + \rho_{jk}^{\mathrm{coal}}(p; b), \qquad \rho_{jk}^{\mathrm{disj}}(p; b) := b^\alpha\,\mathbb{E}\big[\chi^{h'_p}(\Omega_k \times \Omega_j)\big], \tag{6.5}
   $$
   *where $\rho_{jk}^{\mathrm{coal}}(p; b) \ge 0$ is the tie density on the event that the $(z_j \to (1,0))$ and $(z_k \to (1,0))$ geodesics coalesce before time $D$ (so $A_j - A_k$ is locally constant on an open coalesced plateau $P_{jk}$ containing the time-$D$ winner $X'$). As $b \to \infty$, $\rho_{jk}^{\mathrm{disj}}(p; b) \to 0$ and $\rho_{jk}^{\mathrm{coal}}(p; b) \to \rho_{jk}(p)$. By contrast, on every realization where a coalesced plateau $P_{jk}$ covers $B_{R_b}$, constant-shift invariance ($\Lambda_{h'_p}^\Phi(\mathbb{R}^{\dim}) = 0$) annihilates its contribution to $\partial_{p_j}\partial_{p_k}\Phi(h_{z, p})$ up to $O_P(b^{-P})$, concentrating the **entire** second derivative $\partial_{p_j}\partial_{p_k}\Phi(h_{z, p})$ onto the rare non-coalesced interface event $\{\Omega_j \cap B_{R_b} \neq \varnothing,\; \Omega_k \cap B_{R_b} \neq \varnothing\}$.*

*Proof.*
**Part (1).** Put $M_{B_1} := \inf_{x \in B_1}\{h(x) + D_{0,1}(x, 0)\}$ and $M_{B_2} := \inf_{x \in B_2}\{h(x) + D_{0,1}(x, 0)\}$. For $g_1 \ge 0$ supported on $B_1$ and $\varepsilon > 0$, raising $h$ on $B_1$ can only increase the event $\{X \in B_2\}$, and switching from $B_1$ to $B_2$ implies $0 < M_{B_2} - M_{B_1} \le \varepsilon\|g_1\|_\infty$. To bound $\mathbb{P}(0 < M_{B_2} - M_{B_1} \le \delta)$ uniformly by $C_{K, r_0}\delta$, apply `Track 193 Lem 14`'s separated-initial-slab splitting at a small duration $u = u(r_0, K) > 0$ ($w(u) \ll r_0$): with probability $1 - O_N(u^N)$, the optimal paths on $[0, u]$ for $M_{B_1}$ and $M_{B_2}$ stay strictly inside disjoint $r_0/4$-neighborhoods of $B_1$ and $B_2$, so replacing $D_{[0, u]}$ by two independent copies on these two neighborhoods couples $(M_{B_1}, M_{B_2})$ up to $O_N(u^N)$ in TV. By `Track 159 Thm 2.1`, translating the height of the first independent slab gives a smooth bounded density for $M_{B_2} - M_{B_1}$ (passing $u \to 0$ via `Track 193 Lem 14` interpolation), proving (6.1). Because $(\varepsilon_1, \varepsilon_2) \mapsto \mathbb{E}[T_{0,1}(h + \varepsilon_1 g_1 + \varepsilon_2 g_2)(0)]$ is concave in $(\varepsilon_1, \varepsilon_2)$ with continuous gradient $(\int g_1 d\pi^{h_\varepsilon}, \int g_2 d\pi^{h_\varepsilon})$, its mixed second partial derivative is a positive distribution on $\{x_1 \neq x_2\}$ bounded on $B_1 \times B_2$ by $C_{K, r_0}$ via (6.1), hence represented by a unique symmetric nonnegative Radon measure $\chi^h$ obeying (6.2) (strict positivity on disjoint open balls follows immediately from `Track 159 Lem 7.5`'s near-tie lower bound `Track 200 (4.3)`).

**Part (2).** Smoothness of $\phi(p)$ and $\pi_j(p)$ follows from `Track 193 Lem 14` (and `Track 159 Thm 2.1` on the vector $(D_{0,1}(z_1, 0), \dots, D_{0,1}(z_m, 0))$). Since $\pi_j(p) = \partial_{p_j}\mathbb{E}[\min_l(p_l + D_{0,1}(z_l, 0))]$, $K_{jk} = \partial_{p_k}\pi_j$ is symmetric, $K_{jk} = \rho_{jk} > 0$ for $j \neq k$ by near-tie positivity, and $\sum_j \pi_j \equiv 1 \implies K_{jj} = -\sum_{k \neq j} \rho_{jk}$. Differentiating $\partial_{p_j}\phi = s_j \pi_j$ in $p_k$ and equating $\partial_{p_k}\partial_{p_j}\phi = \partial_{p_j}\partial_{p_k}\phi$ yields $\pi_j \partial_{p_k} s_j + \rho_{jk} s_j = \pi_k \partial_{p_j} s_k + \rho_{jk} s_k$, which is (6.3). On two wells, $U_i(h_{z,p}) = -z_{1,i} - (z_{2,i} - z_{1,i})\mathbb{P}(G > p)$ differentiates in $p$ to $(z_{2,i} - z_{1,i}) f_G(p) = s_{U_i}(z_2)\mathbb{P}(G > p)$; similarly shear gives $D_{0,1}(z_1, y) - D_{0,1}(z_2, y) \stackrel{\mathrm{law}}{=} G + (z_2 - z_1)\cdot y$, so $\partial_{y_i}\partial_{y_k}|_{y=0}\mathbb{E}[T_{0,1} h_{z,p}(y)] = \delta_{ik} - (z_{2,i} - z_{1,i})(z_{2,k} - z_{1,k}) f_G(p)$. Finally, for $z_1 = (-a, 0), z_2 = (+a, 0)$ and any $y = (y_1, y_2)$, $\tau_y h_{z, p}$ has relative position $(2a, 0)$ and relative parabolic price $\tilde{p}' = (p + \frac{1}{2}|(a - y_1, -y_2)|^2) - \frac{1}{2}|(-a - y_1, -y_2)|^2 = p - 2 a y_1$, so `Track 180 Prop B.1(2)` gives (6.4).

**Part (3).** Writing $\pi_j(p) = \mathbb{E}[\pi^{h'_p}(\Omega_j)]$ and increasing $p_k \mapsto p_k + \varepsilon$ shifts $h'_p$ upward by $\varepsilon b^\alpha$ inside $\Omega_k$ and transfers the strip $S_{kj}(\varepsilon) := \{u \in \Omega_k : 0 < A_j(u) - A_k(u) < \varepsilon b^\alpha\}$ into $\Omega_j$, giving $\partial_{p_k}\pi_j(p) = b^\alpha\mathbb{E}[\chi^{h'_p}(\Omega_k \times \Omega_j)] + \lim_{\varepsilon\downarrow 0} \varepsilon^{-1}\mathbb{E}[\pi^{h'_p}(S_{kj}(\varepsilon))]$. The first term counts ties whose optimal geodesics remain disjoint at time $D$ (hence vanishes as $D = 1 - b^{-z} \uparrow 1$ by geodesic coalescence at $(1, 0)$), while the second counts ties that already coalesced on $[0, D]$ (so $A_j(u) - A_k(u) \equiv C_{jk}$ is constant on an open plateau $P_{jk} \ni X'$, which flips as a whole when $p_k$ crosses $-C_{jk}$), proving (6.5). On any realization where $B_{R_b} \subset P_{jk}$, flipping $P_{jk}$ alters $h'_p$ on $B_{R_b}$ by a pure additive constant, so $\Lambda_{h'_p}^\Phi(P_{jk}) = -\Lambda_{h'_p}^\Phi(P_{jk}^c) = O_{\mathrm{TV}}(|\Lambda_{h'_p}^\Phi|(B_{R_b}^c))$, contributing $O_P(b^{-P})$ to $\partial_{p_j}\partial_{p_k}\Phi(h_{z, p})$. $\square$

### Complete Structural Truth Table & Ruthlessly Honest Obstruction Verdict

To verify why no purely algebraic/symmetry manipulation of `(55)–(56)` + `(CURL)` alone can close 2+1D Wall A, we assemble the complete calibration table across all known genuine modes and barriers:

| Mode / Barrier | Single-scalar `(55)` & Injectivity | Single-scalar `(56)` & `(CURL)` | Boost covariance $s(A_v h, x) = s(h, x+v)$ | Nonzero basin score $\mathcal{M}_h^\Phi \not\equiv 0$ | $\mathcal{T}_b$ eigenvalue | Dual time stationarity $\ell M_t = \ell$ & Bulk Cons. (`200 Thm 3.1`) |
|---|---|---|---|---|---|---|
| $U_i$ ($\Delta = \gamma$) | **YES** | **YES** | NO ($H_j U_i = \delta_{ij}$) | NO ($\mathcal{M} \equiv 0$) | $b^{-1}$ | YES |
| $C = \partial_t b_t$ ($\Delta = \beta$) | **YES** | **YES** | NO ($H_i C = -U_i$) | **YES** ($\partial_t \rho_t^h$) | $b^{-z}$ | YES |
| $Q_{ij}^\circ$ ($\Delta = \beta$, 2+1D) | **YES** | **YES** | NO ($H_k Q_{ij}^\circ \neq 0$) | **YES** ($q_t > 0$) | $b^{-z}$ | YES |
| $G_{ij} = \partial_j U_i$ ($\Delta = z$) | **YES** | **YES** | **YES** | NO ($\mathcal{M} \equiv 0$) | $b^{-2}$ | NO (dual not TI; $q_t = 0$) |
| $U_3$ ($\Delta = 3/2$, 1+1D) | **YES** | **YES** | NO ($H U_3 \propto U_2$) | **YES** | $b^{-2}$ | Borderline ($\Delta = z$) |
| High-depth affine modes $\Phi_*$ ($\Delta_* > z$) | **YES** (`193 Thm 17`) | **YES** | **YES** | **YES** | $b^{-(\alpha+\Delta_*)} < b^{-2}$ | **NO** ($\Delta_* > 3/2$) |
| `Swap-Symmetric Pair` $\Phi_2$ ($\Delta = \beta$) | **NO** (2 measures $\pi^{(1)}, \pi^{(2)}$) | **NO** ($\delta\pi^{(1)}/\delta h^{(2)} \equiv 0$) | YES (diag.) | YES (on pair) | $b^{-z}$ (on pair) | YES (on pair) |
| Single-scalar collapse $\widetilde{\Psi}$ | **NO** (defect $-b^{-\alpha} s_{W_{U,b}}$) | **YES** | **YES** | **YES** | fails `(55)` | not an eigenmode |
| Repaired `Localized C1b**` ($q \in (20/11, 2)$) | **NO** ($s^{(h)} \equiv 0$) | **NO** (3 copies; $\alpha_q + 2\gamma_q \neq z_q$) | YES (on triple) | NO on $h$ | $b^{-(\alpha_q + 2\gamma_q)}$ | YES (on triple) |
| **Hypothetical Wall A mode $\Phi \in E_{\mathrm{aff}}^{\le \beta}$** | **YES** | **YES** | **YES** | **YES** | $[b^{-z}, b^{-1})$ | **YES** |

**Exact Obstruction Conclusion:** Looking down the first four columns, genuine high-depth single-scalar affine-invariant modes $\Phi_*$ at $\Delta_* > z$ (whose scores still exist in $\bigcap_{p<\infty} L^p(\nu)$ by `Track 193 Thm 17`, line 888!) satisfy **all four** of single-scalar `(55)`, `(56)` + `(CURL)`, boost covariance, and $\mathcal{M}_h^{\Phi_*} \not\equiv 0$, while $G_{ij}$ at $\Delta = z$ satisfies the first three at eigenvalue $b^{-2}$. Therefore, **any valid exclusion of Wall A via `Track 193 Thm 19` must quantitatively use either:**
1. **The eigenvalue bound $\alpha + \Delta \le z < 2$** (e.g. via Theorem 5(2)'s triple-junction irrelevance + quantitative two-origin signed cancellation beating $b^{-(\alpha + d)}$, or via Theorem 3(2)'s universal rate-$2$ score martingale bound on the boost-covariant subspace), **OR**
2. **The dual bulk-conservation / time-stationarity constraints** ($\ell M_t = \ell$ and `Track 200 Thm 3.1`'s interior-resampling conservation, which break down strictly above $\Delta = 3/2$ and never hold for $\Delta_* > z$).

---

## 7. Sharpest Open Targets & Verification Notes

### Concrete Targets Isolated by `Track 215`
1. **Target A (Two-Origin Signed Interface Cancellation + Sub-Codimension-2 Triple-Junction Bound via Theorem 5):**
   - Prove $\mathbb{P}_\mu(\mathcal{E}_{\ge 3}(b, R_b)) = O(b^{-\sigma_3})$ for ANY $\sigma_3 > 25/18$ (for Milestone 1) or $\sigma_3 > 29/18$ (for Milestone 2) — equivalently, upper Minkowski dimension $d_3 < 11/18$ or $d_3 < 7/18$ for 3-disjoint-geodesic junctions on `Track 181`'s fractal shock walls.
   - Prove signed cancellation of the two-origin binary interface score $b^{\alpha + d}\mathbb{E}[\mathbf{1}_{\mathcal{E}_2(b, R_b)} \Lambda_{h'}^\Phi(\Omega_1)(\delta_{X_1} - \delta_{X_2}) \mid h] \to 0$ for boost-invariant $\Phi \in E_{\mathrm{aff}}^{\le d}$ (where boost invariance removes the mean shock drift $v_{\mathrm{sh}} = \frac{X_1 + X_2}{2}$ that drives $s_C$ at $b^{-z}$, leaving only the $O(b^{-\gamma})$ kink jump $X_2 - X_1$).
2. **Target B (Quantitative Score Dirichlet Lower Bound on the Boost-Covariant Subspace of $L^2_0(\nu)$ via Theorem 3):**
   - By Theorem 3(2), excluding Wall A Milestone 2 ($d = \beta$) is equivalent to showing that every nonzero boost-covariant, polygon-exact score $s_\Phi \in L^2_0(\nu)$ with $\mathcal{M}_h^\Phi \not\equiv 0$ has infinitesimal score Dirichlet rate strictly greater than $2$:
     $$
     \lim_{D \downarrow 0} \frac{\mathbb{E}_\nu[\mathrm{Var}(s_\Phi(H_D', Y_D') \mid H_0, Y_0)]}{D\,\|s_\Phi\|_{L^2(\nu)}^2} \;>\; 2 \qquad \Big(\text{and } > \frac{50}{29} \text{ for } d = 1\Big).
     $$
   - Unlike the zero-frequency Dirichlet ratio on $K_b$ (where $C(h)$ saturates $8/29$ and `Swap-Symmetric Pair` saturates $8/29$), restricting to single-scalar boost-covariant polygon-exact scores automatically excludes $U_i$, $C$, $Q_{ij}^\circ$, `Swap-Symmetric Pair`, $\widetilde{\Psi}$, and `C1b**` simultaneously!

### Verification Notes
- All rational exponent identities ($\xi, z, \alpha, \gamma, \beta$, $\alpha + \gamma = 1$, $\alpha + 1 = 25/18$, $\alpha + \beta = z = 29/18$, $\alpha + z = 2$, score Dirichlet rates $36/29, 50/29, 2, 72/29$, half-time conditional variance fractions $69.73\%, 75.00\%, 82.11\%$, triple-junction margins $11/18$ and $7/18$, and `C1b**` kinetic interval $q \in (20/11, 2)$) were verified in exact rational arithmetic (`fractions.Fraction`) across 1+1D ($\kappa = 1/3$), 2+1D benchmark ($\kappa = 7/29$), and general $\kappa \in (1/5, 1/4)$.
- All proofs rely exclusively on audited upstream results: `Track 159 §1, Thm 2.1, Lem 7.5, Thm 7.1`, `Track 162 Thms 1, 3, 4, 8, 10, Cor 5`, `Track 176 Thm 15`, `Track 180 Thms A.1–A.2, Prop B.1`, `Track 183 Thm 5.1`, `Track 193 Thms 12, 13, 15, 17, 19, Lem 14, Lem 16, Cor 18` (`PASS`, `Track 209`), and `Track 200 Thms 2.1, 3.1, Prop 3.2` (with `Track 210` fix).

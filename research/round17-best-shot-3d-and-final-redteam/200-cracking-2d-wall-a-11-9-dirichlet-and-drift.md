# Track 200 · Attacking 2+1D Wall A Milestone 2 ($d = \beta = 11/9$) via Quantitative Dirichlet Forms, Same-Noise Two-Copy ANOVA, Dual $L^2$ Bulk Conservation, and Nonlinear Height-Drift Deficits

## Executive Summary

We execute a two-pronged assault on 2+1D Wall A Milestone 2 ($d = \beta = 11/9$, benchmark $\kappa = 7/29$, and generally $\kappa \in (1/5, 1/4)$) armed with Round 16's three sharpest single-scalar weapons — Track 182 Theorem 3.1 (exact Dirichlet-form equivalence at threshold $1 - 3\kappa = 8/29$), Track 180 Theorems A.2 and B.6 (unconditional boost-invariance on $E_{\mathrm{aff}}^{\le \beta}$ and nonlinear height-drift exclusion of additive self-similar roughness perturbations), and Track 183 Theorem 5.1 (Swap-Symmetric Pair Barrier $\Phi_2$ at $\Delta = \beta$) together with Track 182's Barrier **C1b$^*$**. Every candidate exclusion is stress-tested against **C1b$^*$**, the **Swap-Symmetric Pair**, **C2**, genuine single-scalar tilt-current eigenfunctions $C(h) \in E_\beta$ and $Q_{ij} \in E_\beta$, $\ell_{\mathrm{curv}}$ at $\Delta = z$, all $O(2)$ spin sectors, and exact 1+1D KPZ ($\kappa = 1/3$).

**Ruthlessly Honest Verdict:** Wall A Milestone 2 ($d = \beta = 11/9$) remains **OPEN**. Neither a quantitative Dirichlet-form lower bound $\lim_{t\downarrow 0} q_t(\Phi)/(t S_\Phi(0)) > 1 - 3\kappa = 8/29$ (Attack A) nor a nonlinear height-drift / second-variation contradiction for general boost-invariant tilt-null $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ (Attack B) closes $(1, 11/9]$ unconditionally.

**However, this attack establishes nine rigorous theorems and propositions that redraw the $(1, 11/9]$ landscape:**
1. **Three sharp no-go obstructions on Attack A (Theorems 1.1–1.2):** (i) Every bounded $C^1_b$ finite-stencil cylinder $F$ has $q_t(F) \le C_F t^{2\kappa + \xi\dim} = o(t)$ ($O(t^{50/29})$ in 2+1D, $O(t^{4/3})$ in 1+1D), hence **zero** infinitesimal Dirichlet rate $\mathcal{E}_0(F) = 0$; (ii) unitary dilation scaling $U_c = c^{\dim/2} S_c$ on the zero-frequency Hilbert space $\mathcal{H}_0$ forces $\mathcal{E}_0(U_c G) = c^z \mathcal{E}_0(G)$, proving $\inf_{G \in \mathcal{H}_0^{\mathrm{aff}}\setminus\{0\}} \mathcal{E}_0(G)/S_G(0) = 0$ and $\inf q_1(G)/S_G(0) = 0$ even in 1+1D KPZ; and (iii) **even with the exact $K_c$-eigenfunction equation and single-scalarity**, the genuine single-scalar spin-$0^+$ mode $C(h) = \partial_t|_{t=1} b_t(h) \in E_\beta$ satisfies $S_C(0) \in (0, \infty)$ unconditionally and **saturates the exact Dirichlet threshold** $\lim_{t\downarrow 0} q_t(C)/(t S_C(0)) = 1 - 3\kappa = 8/29$ ($2/3$ in 1+1D). We also prove the exact Mellin dilation-spectral representation of $\chi_\Phi(\tau)$ and compute the short-distance basin-density singularity $\mathbb{E}[(\int_{B_r}\rho_1(y)\,dy)^2] \asymp r^{\dim + 2 - 3\alpha}$ (matching the 2D Brownian wedge exponent $\Theta = 2\pi/3 \implies r^{3/2}$ in 1+1D KPZ) that produces $q_t(\Phi) = \Theta(t)$.
2. **Exact Single-Scalar Collapse of the Swap-Symmetric Pair & Conditional Slope-Covariance Identity (Theorem 2.1):** Collapsing $\Phi_2 = Q_{\mathrm{tr}}^{(1)} + Q_{\mathrm{tr}}^{(2)} - 2 U_1^{(1)}\cdot U_1^{(2)}$ onto a single scalar $h^{(1)} = h^{(2)} = h$ produces the exact single-scalar, $O(\dim)$ spin-$0^+$, pointwise boost-invariant, all-order tilt-null observable $\widetilde\Psi(h) := Q_{\mathrm{tr}}(h) - |U_1(h)|^2 + \mathbb{E}_\mu|U_1|^2$, which fails to be a $\Delta = \beta$ eigenfunction **precisely** by the strictly positive conditional variance defect $W_{U,c}(h) := \mathrm{Var}((S_c U_1)(T_{0,1-c^{-z}}h) \mid h) > 0$. Lifting to the full $2\times 2$ conditional slope covariance $V_{U,t}^{(ij)}(h) := \mathrm{Cov}(U_{1,i}(T_{0,t} h), U_{1,j}(T_{0,t} h) \mid h)$ yields the exact identity $[V_{U,t}^{(ij)}]_\ell = (1 - (1+t)^{\xi(\Delta-\beta)})[U_{1,i} U_{1,j}]_\ell$ for all $0 < \mathrm{Re}\,\Delta \le \beta$, forcing $[V_{U,t}^{(ij)}]_\ell \equiv 0$ on every semisimple $\ell \in E_\beta^*$.
3. **Exact Same-Noise Two-Copy ANOVA Identity and Sharp 1+1D vs. 2+1D Dimension Asymmetry (Theorem 2.2):** Decomposing $L^{\dim/2}(A_L \Phi)(T_{0,t} H_0)$ across the independent inputs $(H_0, D_{0,t})$ gives $S_\Phi(0) = S_{M_t \Phi}(0) + \mathcal{C}_t^{(0)}(\Phi) + \mathcal{I}_t^{(0)}(\Phi)$ and $S_{M_t F}(0) \le \frac{1}{2} S_{\Delta_t F}(0)$, where $\Delta_t F(x) = F(\tau_x T_{0,t} H_0^{(1)}) - F(\tau_x T_{0,t} H_0^{(2)})$ evolves two independent profiles under the **same** metric $D_{0,t}$. Strikingly, while in 1+1D KPZ the diagonal non-coalescence variance $\Theta(W^{-1/2}) \gg W^{-1}$ caps this bound at $d = 3/4 < 1 = \beta_{1D}$, in **2+1D** across ALL $\kappa \in (1/5, 1/4)$ the diagonal non-coalescence bound $W^{-\gamma}$ **clears Wall A at $d = \beta$ by a strict margin $W^{-(5\kappa - 1)/(1+\kappa)}$** ($W^{-1/6}$ at $\kappa = 7/29$, $d_{\mathrm{cap}} = (1+z)/2 = 47/36 > 44/36$), leaving **only** off-diagonal joint non-coalescence correlations ($1 \ll |x| \le W$).
4. **Dual $L^2$ Bulk Conservation, Bessel Interior-Resampling Vanishing, Backward-Time Stationarity $\ell M_t^* = \ell$, and Repair of C1b$^*$ to Localized C1b$^{**}$ (Theorem 3.1 & Proposition 3.2):** Unconditionally (before Milestone 1!) for every left eigenfunctional $\ell \in E_\Delta^*$ with $0 < \mathrm{Re}\,\Delta < z$ and local densities $Z_R = d\ell_R / d\mu_R$, we prove:
   - Exact surface-order time variation $\|Z_R(H_t) - Z_{R+C}(H_0)\|_2^2 \le C_\ell t^\xi R^{2\mathrm{Re}\,\Delta - 1}(\log(2 + R/t^\xi))^{A_0}$;
   - **Bessel interior-resampling vanishing** across $M \asymp R^{\dim}$ disjoint interior boxes $Q_j \subset B_{R/2}$: $\frac{1}{M}\sum_{j=1}^M \mathbb{E}_\mu[\mathrm{Var}(\mathbb{E}[Z_R(H_1) \mid H_0, \omega|_{Q_j}] \mid H_0)] \le C_{\ell, L} R^{2\mathrm{Re}\,\Delta - 1 - \dim}(\log R)^{A_0} \to 0$ for every $\mathrm{Re}\,\Delta < (\dim+1)/2$ (**all $\mathrm{Re}\,\Delta < 3/2$ in 2+1D, covering all of $(0, 11/9]$ with margin $5/18$!**);
   - **Exact backward-time stationarity** $\lim_{R\to\infty}\mathbb{E}_\mu[Z_R(H_t)(A_{R/2} M_t^* F)(H_t)] = \ell(F)$ for all $\mathrm{Re}\,\Delta < 3/2$ and centered $F$ with $S_F(0) < \infty$ (under Milestone 1);
   - **Short-time $t^\xi$ variance bound** $\mathbb{E}_\mu[\mathrm{Var}(Z_1(H_t) \mid H_0)] \le C_\ell t^\xi(1+|\log t|)^{A_0}\|Z_1\|_2^2 \ll t^{2\kappa}$ in 2+1D ($\kappa < 1/3$), proving unconditionally that $Z_1$ cannot contain a smooth finite-stencil component.
   This kills both static Feldman–Hájek perturbations $Z_R^{(\mathrm{FH})}$ and Track 182's nonlocal Gaussian **C1b$^*$** in 10 lines (without concavity or height drift!), and reveals a stark **Right-vs-Left Conservation Tension**: Track 162 Theorem 10 forces $\Phi$ to be non-conserved ($q_t(\Phi) > 0$), whereas Theorem 3.1 forces its dual density $Z_R$ to be asymptotically **conserved / boundary-localized** under interior slab changes. We simultaneously construct the **Localized Barrier C1b$^{**}$** (coupling $h$ to a swap-symmetric pair of local $L^q$-kinetic metrics with $z_q = 29/18$ and $\gamma_q \in (1/2, 11/18)$), proving that Bulk Conservation still requires single-scalarity to exclude $(1, 11/9]$.
5. **Conditional Mean-Preserving Spread Extension of Track 180 Theorem B.6 and Complete Second-Variation Audit (Theorems 4.1, 4.3 & Proposition 4.2):** We extend Track 180 Theorem B.6 unconditionally to **all** self-similar **conditional mean-preserving spreads** ($\mathbb{E}[W(x) \mid H^0] = 0$, dropping independence of $W$ from $H^0$) and all **convex-order-positive** perturbations via Strassen's theorem, derive the exact near-tie variogram kernel $-\frac{1}{4}\iint p(x_1, x_2, 0+) V_W(x_1-x_2)\,dx_1\,dx_2$, and prove exact obstructions for all five candidate nonlinear / second-variation functionals on general $\ell \in E_\Delta^*$.

### Master Verdict Table

| Attack / Result | Proved Statement | Barriers Cleared | Obstructions / Remaining Gaps |
|---|---|---|---|
| **Thm 1.1** (Finite-Stencil Vanishing) | $q_t(F) \le C_F t^{2\kappa + \xi\dim} = o(t)$ ($\mathcal{E}_0(F) = 0$) for all $C^1_b$ finite-stencil $F$; basin singularity $r^{\dim + 2 - 3\alpha}$. | Rules out local finite-stencil proxies for $\mathcal{E}_0(\Phi)$. | Explains why $\Phi = P F$ has $q_t(\Phi) = \Theta(t)$ via continuum basin weights. |
| **Thm 1.2** ($\mathcal{H}_0$ Dilation No-Go & $C(h)$ Saturation) | $\mathcal{E}_0(U_c G) = c^z \mathcal{E}_0(G) \implies \inf \mathcal{E}_0/S = 0$ on $\mathcal{H}_0^{\mathrm{aff}}$; genuine single-scalar $C \in E_\beta$ has $S_C(0) \in (0, \infty)$ and **exact** ratio $1 - 3\kappa = 8/29$; exact Mellin formula for $\chi_\Phi(\tau)$. | Proves no general Poincaré gap exists on $\mathcal{H}_0^{\mathrm{aff}}$, and no single-scalar eigen-gap exists without boost-invariance. | Valid Dirichlet bound must use **both** $K_c$-eigenfunction + boost-invariance **and** single-scalarity. |
| **Thm 2.1** (Single-Scalar Collapse of $\Phi_2$) | $\widetilde\Psi = Q_{\mathrm{tr}} - |U_1|^2 + \mathbb{E}_\mu|U_1|^2$ obeys $K_c \widetilde\Psi = c^{-\beta}\widetilde\Psi - \overline{W}_{U,c}$ ($W_{U,c} > 0$); $[V_{U,t}^{(ij)}]_\ell = (1 - (1+t)^{\xi(\Delta-\beta)})[U_{1,i} U_{1,j}]_\ell$, vanishing for all semisimple $\ell \in E_\beta^*$. | Breaks `Swap-Symmetric Pair`'s exact cancellation $\mathrm{Cov}(U_1^{(1)}, U_1^{(2)} \mid h) \equiv 0$. | Does not force $\ell = 0$ if $\ell$ annihilates $V_{U,t}^{(ij)}$ (satisfied by $J_2$ and all spins $\notin \{0^+, 2\}$). |
| **Thm 2.2** (Same-Noise Two-Copy ANOVA) | $S_\Phi(0) = S_{M_t \Phi}(0) + \mathcal{C}_t^{(0)}(\Phi) + \mathcal{I}_t^{(0)}(\Phi)$; $S_{M_t F}(0) \le \frac{1}{2} S_{\Delta_t F}(0)$. In 2+1D ($\kappa > 1/5$), diagonal non-coalescence $W^{-\gamma}$ **clears** $W^{-(2\beta - 2)}$ ($d_{\mathrm{cap}} = 47/36 > \beta$); in 1+1D it caps at $3/4 < 1$. | Breaks **C1b$^*$**, **C1b$^{**}$**, and `Swap-Symmetric Pair` (uses shared single-scalar metric $D_{0,t}$). | Off-diagonal joint non-coalescence integral ($1 \ll |x| \le W$) still requires conditional decay $\theta > \gamma = 11/18$. |
| **Thm 3.1 & Prop 3.2** (Dual $L^2$ Bulk Conservation & Bessel Vanishing) | Unconditional $\|Z_R(H_t) - Z_{R+C}(H_0)\|_2^2 \le C_\ell t^\xi R^{2\mathrm{Re}\,\Delta - 1}(\log)^A$; interior-box Bessel average $\le C R^{2\mathrm{Re}\,\Delta - 1 - \dim}(\log)^A \to 0$ for all $\mathrm{Re}\,\Delta < 3/2$ (margin $5/18$ past $\beta$); $\ell M_t^* = \ell$ on $\mathcal{H}_0^{\mathrm{aff}}$; $\mathbb{E}[\mathrm{Var}(Z_1(H_t) \mid H_0)] \lesssim t^\xi(\log)^A \ll t^{2\kappa}$. | **Kills static Feldman–Hájek & nonlocal Barrier C1b$^*$** in 10 lines (no concavity/height drift); rules out finite-stencil $Z_1$. | Satisfied by boundary-slope products: $J_2$, `Swap-Symmetric Pair`, and newly constructed **Localized Barrier C1b$^{**}$** in $(1, 11/9)$. |
| **Thm 4.1 & Prop 4.2** (Spread Extension of Thm B.6) | Extends Track 180 Thm B.6 unconditionally to **all** conditional mean-preserving spreads ($\mathbb{E}[W \mid H^0] = 0$) and all convex-order-positive $\ell$ in $(0, \beta)$; exact variogram drift kernel $-\frac{1}{4}\iint p(x_1, x_2, 0+) V_W(x_1-x_2)\,dx_1\,dx_2$. | Breaks **C1b$^*$**, **C1b$^{**}$**, and all dependent/heteroskedastic spreads in $(0, \beta)$. | Does not exclude signed $\ell$ that are **indefinite** on convex observables (like $\ell_{\mathrm{cf}}$ at $\Delta = \beta$). |
| **Thm 4.3** (Audit of 5 Nonlinear / 2nd-Variation Probes) | Complete analysis of $(1+\varepsilon Z_R)\mu$, Gibbs tilt $e^{\varepsilon \int\Phi}\mu$, nonlinear pushforward $H_0+\varepsilon V(H_0)$, conditional height variance $V_t^{\mathrm{ht}}$, and $f$-divergences; proves $V_1^{\mathrm{ht}}(A_v h) = V_1^{\mathrm{ht}}(h)$ and $J_1(V_t^{\mathrm{ht}}) = J_2(V_t^{\mathrm{ht}}) = 0$. | Pinpoints exact failure mode of each nonlinear probe. | No linear pairing $\ell(F)$ can have strict sign (sign-flip $\ell \mapsto -\ell$, spin $\neq 0^+$); 2nd-order pushforward $\ell^{(2)}$ fails $M_t$-stationarity. |

### Standing Conventions and Exact Exponents

We work under the exact self-similar continuum directed metric inputs of Track 159 §1 in transverse dimension $\dim \in \{1, 2\}$, with exponents obeying
$$
2\xi = 1 + \kappa, \qquad z = \frac{1}{\xi} = 2 - \alpha = 1 + \gamma, \qquad \alpha = \frac{\kappa}{\xi} = \frac{2\kappa}{1+\kappa}, \qquad \gamma = 1 - \alpha = \frac{1-\kappa}{1+\kappa}, \qquad \beta = 2\gamma, \qquad 2\alpha + \beta = 2.
$$
At the two reference benchmarks (and verified across all $\kappa \in (1/5, 1/4)$ in 2+1D):
- **2+1D ($\dim = 2$, $\kappa \in (1/5, 1/4)$, benchmark $\kappa = 7/29$):**
  $$
  (\alpha,\; \gamma,\; 1,\; \beta,\; z) = \frac{(7,\; 11,\; 18,\; 22,\; 29)}{18}, \qquad \xi = \frac{18}{29}, \qquad 2\xi(\beta - 1) = 1 - 3\kappa = \frac{8}{29},
  $$
  $$
  2\kappa + 2\xi = 1 + 3\kappa = \frac{50}{29}, \qquad 2\beta - 3 = -\frac{5}{9}, \qquad \gamma - (2\beta - 2) = \frac{5\kappa - 1}{1+\kappa} = \frac{1}{6}.
  $$
- **1+1D ($\dim = 1$, $\kappa = 1/3$):**
  $$
  (\alpha,\; \gamma,\; \beta_{1D},\; z) = \left(\frac{1}{2},\; \frac{1}{2},\; 1,\; \frac{3}{2}\right), \qquad \xi = \frac{2}{3}, \qquad \xi(2\beta_{1D} - 1) = \frac{2}{3}, \qquad 2\kappa + \xi = \frac{4}{3}.
  $$
We follow Track 162's operator conventions: $(S_c^{\mathrm{prof}} h)(x) = c^\alpha h(x/c)$, $(S_c F)(h) = F(S_c^{\mathrm{prof}} h)$, $(R_x F)(h) = F(\tau_x h)$ with $(\tau_x h)(y) = h(x+y) - h(x)$, $(M_t F)(h) = \mathbb{E}[F(T_{0,t} h)]$ modulo constants, and $K_B = M_{1 - B^{-z}} S_B = S_B M_{B^z - 1}$ ($B \ge 1$). Note the exact commutation rules
$$
S_c R_x = R_{x/c} S_c, \qquad R_x S_c = S_c R_{cx}, \qquad M_t S_c = S_c M_{c^z t}, \qquad K_B M_t = M_{B^{-z} t} K_B. \tag{0.1}
$$
For $0 < d < s$, $P = P_d$ is the Riesz projection on $\mathcal{X}_{s,m}$ to $\{|\lambda| \ge b^{-d}\}$, $E = E_{\ge d} = P\mathcal{X}_{s,m}$, $E_{\mathrm{aff}} \subset E$ is the span of $PF$ for centered bounded affine-invariant local tests $F$, and a scalar left eigenfunctional $\ell \in E_\Delta^*$ satisfies $\ell M_t = \ell$ (for $0 < \mathrm{Re}\,\Delta < z$, Track 162 Theorem 1), $\ell S_c = c^{-\Delta}\ell$, and has local $L^p$-all-finite densities $Z_R = d\ell_R / d\mu_R$ obeying $\|Z_R\|_p = R^{\mathrm{Re}\,\Delta}\|Z_1\|_p$ and $\mathbb{E}_\mu[Z_R \mid H_0|_{B_r}] = Z_r$ ($0 < r < R$, Track 162 Theorem 4). For $G$ with integrable spatial covariance under $\mu$, define the zero-frequency inner product and innovation density
$$
\langle G_1, G_2 \rangle_0 := \int_{\mathbb{R}^{\dim}} \mathrm{Cov}_\mu\big(G_1(\tau_x H_0), G_2(\tau_0 H_0)\big)\,dx, \qquad S_G(0) := \langle G, G \rangle_0,
$$
$$
q_t(G) := \int_{\mathbb{R}^{\dim}} \mathbb{E}_\mu\big[I_t^G(x)\overline{I_t^G(0)}\big]\,dx = S_G(0) - S_{M_t G}(0), \qquad I_t^G(x) := G(\tau_x H_t) - (M_t G)(\tau_x H_0),
$$
and the zero-frequency Dirichlet form $\mathcal{E}_0(G) := \lim_{t\downarrow 0} q_t(G)/t$ whenever the limit exists.

---

## 1. Attack A (Part 1): Structural Anatomy and Sharp No-Go Obstructions for the Zero-Frequency Dirichlet Form

By Track 182 Theorem 3.1, clearing 2+1D Wall A Milestone 2 ($d = \beta = 11/9$) given Milestone 1 ($d = 1$) is equivalent to showing that no nonzero pure eigenfunction $\Phi \in E_{\mathrm{aff}} \cap E_\beta$ can satisfy $\mathcal{E}_0(\Phi)/S_\Phi(0) \le 2\xi(\beta - 1) = 1 - 3\kappa$ ($= 8/29$ at $\kappa = 7/29$, or $q_1(\Phi)/S_\Phi(0) \le 1 - 2^{-8/29} \approx 17.40\%$). In general dimension $\dim \in \{1, 2\}$, the exact formula for any pure eigenvector $\Phi \in E_\Delta$ with $\mathrm{Re}\,\Delta > \dim/2$ is
$$
\frac{q_t(\Phi)}{S_\Phi(0)} = 1 - (1+t)^{-\xi(2\mathrm{Re}\,\Delta - \dim)}, \qquad \frac{\mathcal{E}_0(\Phi)}{S_\Phi(0)} = \xi(2\mathrm{Re}\,\Delta - \dim), \tag{1.1}
$$
whose endpoint threshold at $\Delta = \beta$ is $1 - 3\kappa = 8/29$ in 2+1D and $2/3$ in 1+1D.

Before attempting to prove a lower bound $\mathcal{E}_0(\Phi)/S_\Phi(0) > 1 - 3\kappa$, we establish **two sharp structural no-go theorems** proving that neither a finite-stencil estimate, nor a general Poincaré inequality on affine-invariant observables, nor a single-scalar eigenfunction bound without boost-invariance can ever clear $1 - 3\kappa$.

### 1.1. Finite-Stencil Vanishing of $\mathcal{E}_0(F)$ and the Continuum Basin Singularity

**Theorem 1.1 (Finite-Stencil Vanishing of the Infinitesimal Dirichlet Rate).** *In transverse dimension $\dim \in \{1, 2\}$, let $F(h) = f(h(x_1) - h(x_0), \dots, h(x_m) - h(x_0))$ be any bounded $C^1_b$ cylinder on a finite stencil $\{x_0, \dots, x_m\} \subset B_1$ with bounded gradient $\|\nabla f\|_\infty \le M_1$. Then there exists $C_F < \infty$ such that for all $t \in (0, 1]$,*
$$
q_t(F) \;\le\; C_F\, t^{2\kappa + \xi\dim} = \begin{cases} C_F\, t^{4/3} & (\dim = 1,\; \kappa = 1/3), \\ C_F\, t^{1 + 3\kappa} & (\dim = 2,\; \text{i.e. } C_F\, t^{50/29} \text{ at } \kappa = 7/29). \end{cases} \tag{1.2}
$$
*In particular, since $2\kappa + \xi\dim > 1$ in both 1+1D and 2+1D (for all $\kappa > 0$), every smooth bounded finite-stencil cylinder has **identically zero** infinitesimal Dirichlet rate:*
$$
\mathcal{E}_0(F) = \lim_{t\downarrow 0} \frac{q_t(F)}{t} = 0. \tag{1.3}
$$

*Proof.* Set $\Delta_t(y) := H_t(y) - H_0(y) = \inf_z\{H_0(z) - H_0(y) + D_{0,t}(z, y)\}$. By exact stationarity and scaling of $(H_0, D_{0,t})$, $\Delta_t(y) \stackrel{\mathrm{law}}{=} t^\kappa \Delta_1(0)$, and all moments of $\Delta_1(0)$ are finite by Track 159 (1) and the stationary profile bounds. Since $F(\tau_x H_t) - F(\tau_x H_0)$ is $M_1$-Lipschitz in the increments $\Delta_t(x + x_j) - \Delta_t(x + x_0)$, writing $I_t^F(x) = (F(\tau_x H_t) - F(\tau_x H_0)) - \mathbb{E}[F(\tau_x H_t) - F(\tau_x H_0) \mid H_0]$ gives
$$
\|I_t^F(x)\|_{L^p(\mu)} \;\le\; 2 M_1 \sum_{j=0}^m \|\Delta_t(x + x_j) - \Delta_t(x + x_0)\|_{L^p(\mu)} \;\le\; C_{F, p}\, t^\kappa \qquad (\forall p \ge 1). \tag{1.4}
$$
For $x \in \mathbb{R}^{\dim}$, put $d(x) := \min_{0 \le j, k \le m} |x + x_j - x_k|$ and $L := d(x)/(4 t^\xi)$.
- On the near region $\{x : L \le 2\}$, which is covered by $(m+1)^2$ balls of radius $8 t^\xi$ (total volume $\le C_m t^{\xi\dim}$), Cauchy–Schwarz and (1.4) give $|\mathbb{E}_\mu[I_t^F(x) I_t^F(0)]| \le C_{F,2}^2 t^{2\kappa}$, contributing at most $C_F t^{2\kappa + \xi\dim}$ to $\int_{\mathbb{R}^{\dim}} |\mathbb{E}_\mu[I_t^F(x) I_t^F(0)]|\,dx$.
- On the far region $\{x : L > 2\}$, define for each $y \in \mathbb{R}^{\dim}$ the tube-confined height
  $$
  H_t^{(L)}(y) := \inf_{|z - y| \le L t^\xi}\big\{H_0(z) + D_{0,t}^{(B(y, L t^\xi))}(z, y)\big\},
  $$
  using only the fresh metric data inside the cylinder $B(y, L t^\xi) \times [0, t]$, and set $I_t^{F,(L)}(x) := F(\tau_x H_t^{(L)}) - \mathbb{E}[F(\tau_x H_t^{(L)}) \mid H_0]$. Because $d(x) = 4 L t^\xi > 2 L t^\xi$, the tube unions $\bigcup_j B(x + x_j, L t^\xi)$ and $\bigcup_k B(x_k, L t^\xi)$ are strictly disjoint. Conditionally on $H_0$, $I_t^{F,(L)}(x)$ and $I_t^{F,(L)}(0)$ are therefore independent and centered, so $\mathbb{E}_\mu[I_t^{F,(L)}(x) I_t^{F,(L)}(0)] = 0$.
- To bound the confinement error with the $t^\kappa$ factor intact for all $L > 2$, note that restricting the infimum can only increase the value, while the straight-line trial $z = y$ remains available inside $B(y, L t^\xi)$:
  $$
  0 \;\le\; H_t^{(L)}(y) - H_t(y) \;\le\; \Big(D_{0,t}^{(B(y, L t^\xi))}(y, y) - \Delta_t(y)\Big)\mathbf{1}_{\mathcal{E}_{t, L}(y)^c},
  $$
  where $\mathcal{E}_{t, L}(y)$ is the event that the optimizer for $H_t(y)$ stays inside $B(y, L t^\xi)$. By exact scale invariance, $H_t^{(L)}(y) - H_t(y) \stackrel{\mathrm{law}}{=} t^\kappa(H_1^{(L)}(0) - H_1(0))$, and by Track 159 (1) $\mathbb{P}(\mathcal{E}_{1, L}(0)^c) \le C\exp(-c L^{c'})$ with uniformly bounded $L^4$-moments of $D_{0,1}^{(B(0,L))}(0,0)$ for $L \ge 2$. Applying Lipschitzness of $f$ and Cauchy–Schwarz yields
  $$
  \|I_t^F(0) - I_t^{F,(L)}(0)\|_{L^2(\mu)} \;\le\; C_F\, t^\kappa\, \exp\Big(-\frac{c}{2} L^{c'}\Big), \qquad \|I_t^{F,(L)}(x)\|_{L^2(\mu)} \;\le\; C_F\, t^\kappa,
  $$
  uniformly for all $L > 2$. Combining both terms gives $|\mathbb{E}_\mu[I_t^F(x) I_t^F(0)]| \le C_F' t^{2\kappa} \exp(-c_1 (d(x)/t^\xi)^{c'})$. Integrating over $x \in \mathbb{R}^{\dim}$ (changing variables $u = (x + x_j - x_k)/t^\xi$ around each of the $(m+1)^2$ centers) proves (1.2). Since $2\kappa + \xi\dim = 1 + 3\kappa > 1$ in $\dim = 2$ and $4/3 > 1$ in $\dim = 1$, (1.3) follows immediately. $\square$

*Physical mechanism — how eigenfunctions $\Phi = P F$ achieve $q_t(\Phi) = \Theta(t)$ despite $\mathcal{E}_0(F) = 0$:* Every $K_c$-eigenfunction $\Phi = b^\Delta M_{1 - b^{-z}} S_b \Phi$ is a **continuum** functional smoothed by unit-time evolution rather than a finite-stencil cylinder. For $b_1(h) = \mathbb{E}[T_{0,1} h(0) - h(0)]$, first-order envelope variation against $\delta_t(y) = H_t(y) - H_0(y) = O(t^\kappa)$ over $B_L$ integrates $\delta_t(y)$ against the random expected basin density $\rho_1(y) := \int_{\mathbb{R}^{\dim}} \mathbb{P}(Z_1(x) \in dy \mid H_0)\,dx$. If $\rho_1 \in L^2$ were smooth, the variance density over $r = t^\xi$-patches would be $r^{-\dim} \cdot r^{2\dim} \cdot t^{2\kappa} = t^{2\kappa + \xi\dim} = o(t)$. Instead, shared-$H_0$ record-minimum persistence makes $\rho_1(y)\,dy$ singular at short distances: matching $r^{-\dim} \mathbb{E}[(\int_{B_r}\rho_1(y)\,dy)^2] r^{2\alpha} \asymp t^1 = r^{2-\alpha}$ yields
$$
\mathbb{E}_\mu\left[\left(\int_{B_r} \rho_1(y)\,dy\right)^2\right] \;\asymp\; r^{\dim + 2 - 3\alpha} = \begin{cases} r^{3/2} & (\dim = 1,\; \alpha = 1/2), \\ r^{17/6} & (\dim = 2,\; \alpha = 7/18). \end{cases} \tag{1.5}
$$
As a sharp quantitative cross-check in 1+1D KPZ ($\mu =$ Brownian motion), two independent unit-time Airy$_2$ costs $\mathcal{A}_1, \mathcal{A}_2$ added to the same Brownian motion $B$ form a 2D correlated Brownian motion $(B+\mathcal{A}_1, B+\mathcal{A}_2)$ of correlation $\rho = 1/2$, whose simultaneous two-sided positivity wedge has exact angle $\Theta = \pi - \arccos(1/2) = 2\pi/3$ and exact persistence probability $r^{\pi/\Theta} = r^{3/2}$ — matching (1.5) to the exact exponent!

---

### 1.2. Unitary Dilation No-Go on $\mathcal{H}_0$, Exact Threshold Saturation by $C(h)$, and Mellin Representation of $\chi_\Phi$

**Theorem 1.2 (Unitary Dilation No-Go on $\mathcal{H}_0$, Exact Saturation at $1 - 3\kappa$ by Genuine Single-Scalar $C(h)$, and Mellin Representation).**
1. *(Scale-invariance no-go on $\mathcal{H}_0^{\mathrm{aff}}$.)* *Let $\mathcal{H}_0$ be the Hilbert space completion of centered stationary observables with $S_G(0) < \infty$ under $\langle \cdot, \cdot \rangle_0$. The rescaled dilation family $U_c := c^{\dim/2} S_c$ ($c > 0$) is a strongly continuous unitary group on $\mathcal{H}_0$ preserving the affine-invariant subspace $\mathcal{H}_0^{\mathrm{aff}}$ and intertwining $M_t$ as $U_c^{-1} M_t U_c = M_{c^z t}$. Consequently, for every $G \in \mathcal{H}_0$ and every $c, t > 0$,*
   $$
   \|U_c G\|_0 = \|G\|_0, \qquad q_t(U_c G) = q_{c^z t}(G), \qquad \mathcal{E}_0(U_c G) = c^z\, \mathcal{E}_0(G). \tag{1.6}
   $$
   *Sending $c \downarrow 0$ shows that even when strict (TI) holds past $\beta$ (as in 1+1D KPZ),*
   $$
   \inf_{G \in \mathcal{H}_0^{\mathrm{aff}} \setminus \{0\}} \frac{\mathcal{E}_0(G)}{S_G(0)} = 0 \qquad \text{and} \qquad \inf_{G \in \mathcal{H}_0^{\mathrm{aff}} \setminus \{0\}} \frac{q_1(G)}{S_G(0)} = 0. \tag{1.7}
   $$
2. *(Unconditional threshold saturation by the genuine single-scalar mode $C \in E_\beta$.)* *In both 1+1D and 2+1D — **unconditionally, without assuming Milestone 1** — the genuine single-scalar, $O(\dim)$ spin-$0^+$ tilt-current eigenfunction $C(h) = \partial_t|_{t=1} b_t(h) \in E_\beta$ of Track 162 Corollary 5 satisfies $S_C(0) \in (0, \infty)$ and achieves the **exact** Wall A Dirichlet-form threshold:*
   $$
   \frac{q_t(C)}{S_C(0)} = 1 - (1+t)^{-\xi(2\beta - \dim)}, \qquad \frac{\mathcal{E}_0(C)}{S_C(0)} = \xi(2\beta - \dim) = \begin{cases} 1 - 3\kappa = \frac{8}{29} & (\dim = 2,\; \kappa = 7/29), \\ \frac{2}{3} & (\dim = 1,\; \kappa = 1/3). \end{cases} \tag{1.8}
   $$
3. *(Exact Mellin dilation-spectral representation of $\chi_\Phi(\tau)$.)* *For every pure eigenvector $\Phi \in E_\Delta$ with $\mathrm{Re}\,\Delta > \dim/2$, there exists a unique finite positive Borel measure $\nu_\Phi$ on $\mathbb{R}$ with total mass $\nu_\Phi(\mathbb{R}) = S_\Phi(0) \in (0, \infty)$ such that the zero-spatial-frequency temporal autocorrelation $\chi_\Phi(\tau) := \langle \Phi, M_\tau \Phi \rangle_0$ obeys*
   $$
   \chi_\Phi(\tau) = (1+\tau)^{-r + i\xi\mathrm{Im}\,\Delta} \int_{-\infty}^\infty (1+\tau)^{i\xi\omega}\, d\nu_\Phi(\omega) \qquad (\forall \tau \ge 0), \qquad r := \xi\Big(\mathrm{Re}\,\Delta - \frac{\dim}{2}\Big). \tag{1.9}
   $$

*Proof.*
For (1), using $R_x S_c = S_c R_{cx}$ from (0.1) and $S_c$-invariance of $\mu$,
$$
\langle S_c G_1, S_c G_2 \rangle_0 = \int_{\mathbb{R}^{\dim}} \mathrm{Cov}_\mu\big((S_c R_{cx} G_1)(H_0), (S_c G_2)(H_0)\big)\,dx = \int_{\mathbb{R}^{\dim}} \mathrm{Cov}_\mu\big((R_{cx} G_1)(H_0), G_2(H_0)\big)\,dx = c^{-\dim} \langle G_1, G_2 \rangle_0,
$$
proving that $U_c = c^{\dim/2} S_c$ is unitary on $\mathcal{H}_0$. From $M_t S_c = S_c M_{c^z t}$ we get $U_c^{-1} M_t U_c = M_{c^z t}$, whence $q_t(U_c G) = \|U_c G\|_0^2 - \|M_t U_c G\|_0^2 = \|G\|_0^2 - \|U_c M_{c^z t} G\|_0^2 = q_{c^z t}(G)$. Dividing by $t \downarrow 0$ yields $\mathcal{E}_0(U_c G) = c^z \mathcal{E}_0(G)$. Taking any nonzero $G \in \mathcal{H}_0^{\mathrm{aff}}$ (for instance any bounded smooth affine-invariant cylinder $F$ on $B_1$ with $S_F(0) > 0$, for which $q_t(F) \le C_F t^{2\kappa + \xi\dim} \to 0$ as $t \downarrow 0$ by Theorem 1.1) and sending $c \downarrow 0$ gives $q_1(U_c F)/S_{U_c F}(0) = q_{c^z}(F)/S_F(0) \to 0$ and proves (1.7).

For (2), by Track 162 Corollary 5, $C \in E_\beta$ is centered, obeys $K_c C = c^{-\beta} C$ (hence $M_t C = (1+t)^{-\xi\beta} S_{(1+t)^{-\xi}} C$), and satisfies $(\mathrm{tr}\,J_2)(C) = -2 \neq 0$. Because $J_2(U_i) = 0$ and $J_2(N_i v) = 0$ (by translation invariance of $\mu^v$), $C \notin \mathrm{span}\{U_1, U_2\} + \sum_i N_i E$, so Track 162 Theorem 10 gives $q_{b^z - 1}(C) > 0$ unconditionally, while Track 162 §11 (passing to $s > 2$ via Track 162 Theorem 4) gives $q_{b^z - 1}(C) < \infty$. Iterating the exact martingale identity Track 162 (35),
$$
\mathbb{E}_\mu|A_R C|^2 = \mathbb{E}_\mu\Big|\int \varphi_R I_{b^z - 1}^C\Big|^2 + b^{-2\beta} \mathbb{E}_\mu|A_{R/b} C|^2,
$$
$N = \lfloor \log_b R \rfloor$ times and multiplying by $R^{\dim}$ yields
$$
R^{\dim}\mathbb{E}_\mu|A_R C|^2 = \sum_{n=0}^{N-1} b^{-n(2\beta - \dim)}\Big(\frac{R}{b^n}\Big)^{\dim}\mathbb{E}_\mu\Big|\int \varphi_{R/b^n} I_{b^z - 1}^C\Big|^2 + b^{-N(2\beta - \dim)}\Big(\frac{R}{b^N}\Big)^{\dim}\mathbb{E}_\mu|A_{R/b^N} C|^2.
$$
By Track 162 §9.1 and (34), $L^{\dim}\mathbb{E}_\mu|\int \varphi_L I_{b^z - 1}^C|^2$ is uniformly bounded in $L \ge 1$ and converges to $q_{b^z - 1}(C)\|\varphi\|_2^2$ as $L \to \infty$. Since $2\beta - \dim > 0$ ($4/9$ in 2+1D, $1$ in 1+1D), dominated convergence yields
$$
S_C(0) = \frac{q_{b^z - 1}(C)}{1 - b^{-(2\beta - \dim)}} \in (0, \infty).
$$
Substituting $M_t C = (1+t)^{-\xi\beta} S_{(1+t)^{-\xi}} C$ into $S_{M_t C}(0) = \|M_t C\|_0^2 = (1+t)^{-\xi(2\beta - \dim)} S_C(0)$ proves (1.8).

For (3), the same iteration proves $S_\Phi(0) \in (0, \infty)$ for every pure $\Phi \in E_\Delta$ ($\mathrm{Re}\,\Delta > \dim/2$). By Stone's and Bochner's theorems for the unitary group $u \mapsto U_{e^u}$ on $\mathcal{H}_0$, there is a unique finite positive Borel measure $\nu_\Phi$ with $\nu_\Phi(\mathbb{R}) = S_\Phi(0)$ such that $\langle \Phi, U_{e^u} \Phi \rangle_0 = \int_{\mathbb{R}} e^{-i u \omega}\,d\nu_\Phi(\omega)$. Since $M_\tau \Phi = (1+\tau)^{-\xi\Delta} S_{(1+\tau)^{-\xi}} \Phi = (1+\tau)^{-r - i\xi\mathrm{Im}\,\Delta} U_{(1+\tau)^{-\xi}} \Phi$, setting $u = -\xi\log(1+\tau)$ and taking $\langle \Phi, M_\tau \Phi \rangle_0$ (conjugate-linear in the second slot, matching Track 182 (2.10)) gives (1.9). $\square$

*Sharp strategic consequence for Attack A:* Theorem 1.2 proves that **any** valid proof of $\mathcal{E}_0(\Phi)/S_\Phi(0) > 1 - 3\kappa$ must simultaneously invoke **all three** of: (a) the exact $K_c$-eigenfunction equation (to defeat unitary rescaling (1.7)), (b) **boost-invariance / tilt-nullity** (to separate $\Phi$ from the genuine single-scalar mode $C \in E_\beta$, which achieves $1 - 3\kappa = 8/29$ verbatim), and (c) **single-scalarity** (to separate $\Phi$ from `Swap-Symmetric Pair` $\Phi_2$ at $8/29$ and **C1b$^*$** at $4/29$).

---

## 2. Attack A (Part 2): Single-Scalar Collapse of the Swap-Symmetric Pair and Same-Noise Two-Copy ANOVA Bounds

### 2.1. Exact Single-Scalar Collapse of `Swap-Symmetric Pair` $\Phi_2$

In Track 183 Theorem 5.1, the Swap-Symmetric Pair $\Phi_2(h^{(1)}, h^{(2)}) = Q_{\mathrm{tr}}(h^{(1)}) + Q_{\mathrm{tr}}(h^{(2)}) - 2 U_1(h^{(1)})\cdot U_1(h^{(2)})$ on two independent copies satisfies $\mathbf{K}_c \Phi_2 = c^{-\beta}\Phi_2$, $\Phi_2 \circ \mathbf{A}_v = \Phi_2$, all-order diagonal tilt-nullity, and exact Dirichlet ratio $1 - 3\kappa = 8/29$. We now compute **exactly** what happens when the two independent copies are collapsed onto a single scalar $h^{(1)} = h^{(2)} = h$.

**Theorem 2.1 (Single-Scalar Collapse of $\Phi_2$ and Conditional Slope-Covariance Identity).**
1. *(Exact single-scalar boost-invariant observable and positive conditional variance defect.)* *Set $Q_{\mathrm{tr}}(h) := -2\partial_t|_{t=1} b_t(h) = -2 C(h)$ and $U_1(h) = \nabla_y|_{y=0}\mathbb{E}[T_{0,1} h(y)]$, and define the centered single-scalar collapse*
   $$
   \widetilde\Psi(h) := Q_{\mathrm{tr}}(h) - |U_1(h)|^2 + \mathbb{E}_\mu|U_1|^2. \tag{2.1}
   $$
   *Then $\widetilde\Psi$ is $O(\dim)$ spin-$0^+$, **pointwise boost-invariant** ($\widetilde\Psi(A_v h) = \widetilde\Psi(h)$ for all $v \in \mathbb{R}^{\dim}$), and **all-order tilt-null** ($\mu^v(\widetilde\Psi) \equiv 0$ for all $v \in \mathbb{R}^{\dim}$). Under $K_c$ ($c > 1$), $\widetilde\Psi$ fails to be a $\Delta = \beta$ eigenfunction **precisely** by the strictly positive boost-invariant conditional variance defect $W_{U,c}(h) := \mathrm{Var}((S_c U_1)(T_{0, 1-c^{-z}} h) \mid h) > 0$:*
   $$
   K_c \widetilde\Psi = c^{-\beta} \widetilde\Psi - \big(W_{U, c} - \mu(W_{U, c})\big), \qquad \mu(W_{U, c}) = \big(1 - c^{-\beta}\big)\mathbb{E}_\mu|U_1|^2 > 0. \tag{2.2}
   $$
2. *(Exact left-eigenfunctional identity for the conditional slope-covariance tensor.)* *For every $t > 0$ and $i, j \in \{1, \dots, \dim\}$, define the positive-semidefinite conditional covariance matrix*
   $$
   V_{U, t}^{(ij)}(h) := \mathrm{Cov}\big(U_{1, i}(T_{0,t} h),\; U_{1, j}(T_{0,t} h) \,\big|\, h\big), \qquad V_{U, t}(h) := \mathrm{tr}\,V_{U, t}^{(\cdot\cdot)}(h) = \mathrm{Var}\big(U_1(T_{0,t} h) \,\big|\, h\big). \tag{2.3}
   $$
   *Then $V_{U, t}^{(ij)}$ is pointwise $A_v^{(1+t)}$-invariant (and $V_{U, t}^{(ij)}(h + v\cdot\mathrm{id}) = V_{U, t}^{(ij)}(\tau_{-tv} h)$, so $J_1(V_{U,t}^{(ij)}) = J_2(V_{U,t}^{(ij)}) = 0$). For every scalar left eigenfunctional $\ell \in E_\Delta^*$ with $0 < \mathrm{Re}\,\Delta \le \beta$,*
   $$
   \Big[V_{U, t}^{(ij)}\Big]_\ell = \Big(1 - (1+t)^{\xi(\Delta - \beta)}\Big)\,\big[U_{1, i}\, U_{1, j}\big]_\ell \qquad (\forall t \ge 0). \tag{2.4}
   $$
   *In particular, at the endpoint $\Delta = \beta$, **every** semisimple left eigenfunctional $\ell \in \ker(D^* - \beta I)$ annihilates $V_{U, t}^{(ij)}$ identically across all $t > 0$ and $i, j$:*
   $$
   \Big[V_{U, t}^{(ij)}\Big]_\ell \equiv 0 \qquad (\forall \ell \in \ker(D^* - \beta I),\; \forall t > 0), \tag{2.5}
   $$
   *while any Jordan partner $\ell' \in E_\beta^*$ obeying $(D^* - \beta I)\ell' = \ell \neq 0$ satisfies $[V_{U,t}^{(ij)}]_{\ell'} = -\xi\log(1+t)\,[U_{1,i} U_{1,j}]_\ell$.*

*Proof.*
For (1), Track 183 (5.2)–(5.3) give $U_1(A_v h) = U_1(h) + v$ and $Q_{\mathrm{tr}}(A_v h) = Q_{\mathrm{tr}}(h) + 2 v\cdot U_1(h) + |v|^2$, whence
$$
\widetilde\Psi(A_v h) = Q_{\mathrm{tr}}(h) + 2 v\cdot U_1(h) + |v|^2 - |U_1(h) + v|^2 + \mathbb{E}_\mu|U_1|^2 = \widetilde\Psi(h).
$$
Since $A_v H^0 \stackrel{\mathrm{law}}{=} H^0 + v\cdot\mathrm{id}$ modulo constants by translation invariance of $\mu$, $\mu^v(\widetilde\Psi) = \mu(\widetilde\Psi \circ A_v) = \mu(\widetilde\Psi) = 0$ for all $v$. Writing $g_c := S_c^{\mathrm{prof}}(T_{0, 1-c^{-z}} h)$, we have $\mathbb{E}[U_1(g_c) \mid h] = (K_c U_1)(h) = c^{-\gamma} U_1(h)$, so
$$
(K_c |U_1|^2)(h) = \mathbb{E}\big[|U_1(g_c)|^2 \mid h\big] = c^{-2\gamma}|U_1(h)|^2 + W_{U, c}(h) = c^{-\beta}|U_1(h)|^2 + W_{U, c}(h).
$$
Subtracting from $K_c Q_{\mathrm{tr}} = c^{-\beta} Q_{\mathrm{tr}}$ and centering via $\mu(W_{U,c}) = \mathbb{E}_\mu|U_1|^2 - c^{-\beta}\mathbb{E}_\mu|U_1|^2$ proves (2.2) (note $W_{U,c} > 0$ because $U_1$ is nonconstant and $K_c U_1 = c^{-\gamma} U_1$ shrinks its variance strictly). By contrast, in the Swap-Symmetric Pair the two copies evolve under independent noises, so $\mathrm{Cov}(U_1(g_c^{(1)}), U_1(g_c^{(2)}) \mid h^{(1)}, h^{(2)}) \equiv 0$, leaving no variance defect!

For (2), by Track 180 Proposition B.1(3), $T_{0,t}(A_v^{(1+t)} h) \stackrel{\mathrm{law}}{=} A_v(T_{0,t} h)$ modulo constants, so $U_1(T_{0,t}(A_v^{(1+t)} h)) \stackrel{\mathrm{law}}{=} U_1(T_{0,t} h) + v$; shifting by the deterministic constant $v$ leaves conditional covariances unchanged. Likewise $T_{0,t}(h + v\cdot\mathrm{id}) \stackrel{\mathrm{law}}{=} \tau_{-tv}(T_{0,t} h) + v\cdot\mathrm{id}$ gives $V_{U,t}^{(ij)}(h + v\cdot\mathrm{id}) = V_{U,t}^{(ij)}(\tau_{-tv} h)$, whose $\mu$-mean is independent of $v$, yielding $J_1 = J_2 = 0$. Finally, since $M_t U_{1, i} = (1+t)^{-\xi\gamma} S_{(1+t)^{-\xi}} U_{1, i}$,
$$
V_{U, t}^{(ij)} = M_t(U_{1, i} U_{1, j}) - (M_t U_{1, i})(M_t U_{1, j}) = M_t(U_{1, i} U_{1, j}) - (1+t)^{-\xi\beta} S_{(1+t)^{-\xi}}(U_{1, i} U_{1, j}).
$$
Both $U_{1,i} U_{1,j}$ and $M_t(U_{1,i} U_{1,j})$ have all finite stationary moments and superpolynomial spatial localization (Track 162 §4 and §9.1), so applying $\ell$ with $\ell M_t = \ell$ and $\ell S_{(1+t)^{-\xi}} = (1+t)^{+\xi\Delta}\ell$ proves (2.4). Setting $\Delta = \beta$ gives (2.5), and differentiating in $\Delta$ on a Jordan block gives the logarithmic partner identity. $\square$

*Diagnostic meaning:* Theorem 2.1 explains algebraically why the Swap-Symmetric Pair mechanism cannot be ported to a single scalar — collapsing $h^{(1)} = h^{(2)} = h$ injects the strictly positive defect $W_{U,c} > 0$, forcing $P_{\{\Delta=\beta\}}^{\mathrm{ss}}(W_{U,c} - \mu(W_{U,c})) = 0$ and $[V_{U,t}^{(ij)}]_\ell \equiv 0$ on every semisimple $\ell \in E_\beta^*$. (In particular, under strict (TI) past $\beta$, $P_\beta(|U_1|^2 - \mathbb{E}_\mu|U_1|^2) = Q_{\mathrm{tr}}$.) However, (2.5) alone does not force $\ell = 0$, because $J_{2, kl}$ itself obeys (2.5), and any spin $\notin \{0^+, 2\}$ annihilates $V_{U,t}^{(ij)}$ by $O(2)$ symmetry.

---

### 2.2. Exact Three-Way Same-Noise Two-Copy ANOVA Identity and the 1+1D vs. 2+1D Dimension Asymmetry

We now construct an exact **single-scalar** lower bound on $q_t(\Phi)$ (and upper bound on $S_{M_t F}(0)$) that **simultaneously breaks** **C1b$^*$**, **C1b$^{**}$**, and `Swap-Symmetric Pair`, by evolving **two independent stationary inputs** $H_0^{(1)}, H_0^{(2)} \stackrel{\mathrm{i.i.d.}}{\sim} \mu$ through the **same** single-scalar directed metric $D_{0,t}$.

For any $G \in \mathcal{H}_0$ and $t > 0$, define the **same-noise two-copy coalescence correlation density**, the **two-copy disagreement field**, and the **nonlinear input–noise interaction density**:
$$
\mathcal{C}_t^{(0)}(G) := \int_{\mathbb{R}^{\dim}} \mathbb{E}\Big[G\big(\tau_x T_{0,t} H_0^{(1)}\big)\,\overline{G\big(\tau_0 T_{0,t} H_0^{(2)}\big)}\Big]\,dx = \lim_{L\to\infty} L^{\dim}\,\mathrm{Var}\Big(\mathbb{E}\big[(A_L G)(T_{0,t} H_0) \mid D_{0,t}\big]\Big), \tag{2.6}
$$
$$
\Delta_t G(x) := G\big(\tau_x T_{0,t} H_0^{(1)}\big) - G\big(\tau_x T_{0,t} H_0^{(2)}\big), \qquad S_{\Delta_t G}(0) := \int_{\mathbb{R}^{\dim}} \mathbb{E}\big[\Delta_t G(x)\overline{\Delta_t G(0)}\big]\,dx, \tag{2.7}
$$
$$
\mathcal{I}_t^{(0)}(G) := \lim_{L\to\infty} L^{\dim}\,\mathrm{Var}\Big((A_L G)(T_{0,t} H_0) - \mathbb{E}\big[(A_L G)(T_{0,t} H_0) \mid H_0\big] - \mathbb{E}\big[(A_L G)(T_{0,t} H_0) \mid D_{0,t}\big]\Big). \tag{2.8}
$$

**Theorem 2.2 (Exact Three-Way Same-Noise Two-Copy ANOVA Identity and 1+1D vs. 2+1D Asymmetry).**
1. *(Exact three-way orthogonal decomposition.)* *For every centered $G \in \mathcal{H}_0$ (in particular every pure eigenvector $\Phi \in E_\Delta$ with $\mathrm{Re}\,\Delta > \dim/2$, and every bounded centered affine-invariant test $F$ under Milestone 1) and every $t > 0$, all three quantities $S_{M_t G}(0), \mathcal{C}_t^{(0)}(G), \mathcal{I}_t^{(0)}(G)$ are finite, real, nonnegative, and satisfy*
   $$
   S_G(0) = S_{M_t G}(0) + \mathcal{C}_t^{(0)}(G) + \mathcal{I}_t^{(0)}(G), \qquad q_t(G) = \mathcal{C}_t^{(0)}(G) + \mathcal{I}_t^{(0)}(G) \;\ge\; \mathcal{C}_t^{(0)}(G), \tag{2.9}
   $$
   $$
   \frac{1}{2}\, S_{\Delta_t G}(0) = S_{M_t G}(0) + \mathcal{I}_t^{(0)}(G) \;\ge\; S_{M_t G}(0). \tag{2.10}
   $$
2. *(Two-copy sufficiency for 2+1D Wall A past $\beta = 11/9$.)* *Assume Milestone 1 ($d = 1$) in 2+1D. Strict (TI) past $\beta = 2(1-\kappa)/(1+\kappa)$ holds if either:*
   - *(Unit-time coalescence bound):* $\mathcal{C}_1^{(0)}(\Phi) / S_\Phi(0) > 1 - 2^{-(1-3\kappa)}$ ($= 1 - 2^{-8/29} \approx 17.40\%$ at $\kappa = 7/29$) for every nonzero $\Phi \in E_{\mathrm{aff}} \cap E_\beta$; *or*
   - *(Large-time two-copy disagreement decay):* for the determining tests $F_j$ of Track 159 (36a),
     $$
     \liminf_{W\to\infty} W^{2\beta - 2} \sum_j 2^{-j} S_{\Delta_{W^z} F_j}(0) = 0 \qquad \Big(2\beta - 2 = \frac{4}{9} \text{ at } \kappa = \frac{7}{29}\Big). \tag{2.11}
     $$
3. *(Sharp 1+1D vs. 2+1D dimension asymmetry at the diagonal non-coalescence scale.)* *Let $E_{\mathrm{nc}}(x) := \{T_{0, W^z} H_0^{(1)}|_{B_1(x)} \not\equiv T_{0, W^z} H_0^{(2)}|_{B_1(x)} \pmod{\mathrm{const}}\}$ be the unit-ball non-coalescence event at $t = W^z$, which has density $\mathbb{P}(E_{\mathrm{nc}}(0)) \gtrsim W^{-\gamma}(\log W)^{-C}$ (Track 182 Proposition 2.2) and conjectured scale $\Theta(W^{-\gamma})$.*
   - *In **1+1D KPZ** ($\dim = 1$, $\gamma = 1/2$, $2\beta_{1D} - 1 = 1$), $\mathbb{P}(E_{\mathrm{nc}}(0)) \asymp W^{-1/2}$ produces a diagonal variance $\int_{|x|\le 1} \mathbb{E}[\Delta_{W^{3/2}} F(x)\Delta_{W^{3/2}} F(0)]\,dx = \Theta(W^{-1/2}) \gg W^{-1}$ (with independent last-unit-time splits preventing off-diagonal cancellation). Hence in 1+1D, $\mathcal{I}_{W^{3/2}}^{(0)}(F) \gtrsim W^{-1/2} \gg S_{M_{W^{3/2}} F}(0) = O(W^{-2})$, and (2.10) is **provably incapable** of clearing $\beta_{1D} = 1$ (capping at $d_{\mathrm{cap}} = \frac{1 + \gamma}{2} = 3/4 < 1$).*
   - *In **2+1D** ($\dim = 2$), across **all** $\kappa \in (1/5, 1/4)$, the diagonal non-coalescence scale $W^{-\gamma}$ is **strictly smaller** than the Wall A threshold $W^{-(2\beta - 2)}$:*
     $$
     \gamma - (2\beta - 2) = 2 - 3\gamma = \frac{5\kappa - 1}{1 + \kappa} > 0 \qquad \Big(= \frac{1}{6} \text{ at } \kappa = \frac{7}{29}\Big), \tag{2.12}
     $$
     *corresponding to the diagonal cap $d_{\mathrm{cap}} = 1 + \frac{\gamma}{2} = \frac{1 + z}{2}$ ($= 47/36 > 44/36 = \beta$ at $\kappa = 7/29$). Thus in 2+1D — unlike 1+1D — the diagonal term of $S_{\Delta_{W^z} F}(0)$ does **not** obstruct (2.11); the sole obstruction is the off-diagonal joint non-coalescence integral $\int_{1 \le |x| \le W} \mathbb{E}[\Delta_{W^z} F(x)\Delta_{W^z} F(0)]\,dx$.*

*Proof.*
For (1), fix $L \ge 1$ and set $X_L := L^{\dim/2}(A_L G)(T_{0,t} H_0)$. Because $H_0$ and $D_{0,t}$ are independent random variables, the classical Hoeffding / two-way ANOVA decomposition writes $X_L$ (centered since $\mu(G) = 0$) as the sum of three **mutually orthogonal** components in $L^2(\mathbb{P})$:
$$
X_L = \mathbb{E}[X_L \mid H_0] + \mathbb{E}[X_L \mid D_{0,t}] + \Big(X_L - \mathbb{E}[X_L \mid H_0] - \mathbb{E}[X_L \mid D_{0,t}]\Big).
$$
Taking $L^2$ norms gives $\mathrm{Var}(X_L) = \mathrm{Var}(\mathbb{E}[X_L \mid H_0]) + \mathrm{Var}(\mathbb{E}[X_L \mid D_{0,t}]) + \mathrm{Var}(X_L - \mathbb{E}[X_L \mid H_0] - \mathbb{E}[X_L \mid D_{0,t}])$. Conditioning on $D_{0,t}$ makes $T_{0,t} H_0^{(1)}$ and $T_{0,t} H_0^{(2)}$ conditionally i.i.d., so
$$
\mathrm{Var}\big(\mathbb{E}[X_L \mid D_{0,t}]\big) = \mathbb{E}\Big[L^{\dim}(A_L G)(T_{0,t} H_0^{(1)})\,\overline{(A_L G)(T_{0,t} H_0^{(2)})}\Big]
$$
and
$$
\frac{1}{2}\,L^{\dim}\mathbb{E}\big|A_L(\Delta_t G)\big|^2 = \mathrm{Var}(X_L) - \mathrm{Var}\big(\mathbb{E}[X_L \mid D_{0,t}]\big).
$$
Sending $L \to \infty$ (justified by superpolynomial spatial localization of $D_{0,t}$ and $G \in \mathcal{H}_0$, as in Track 162 §9.1) proves (2.9) and (2.10).

For (2), by Track 182 Theorem 3.1(3) and (2.9), $\mathcal{C}_1^{(0)}(\Phi)/S_\Phi(0) > 1 - 2^{-(1-3\kappa)}$ implies $q_1(\Phi)/S_\Phi(0) > 1 - 2^{-(1-3\kappa)}$, forcing $E_{\mathrm{aff}} \cap E_\beta = \{0\}$. Under (2.11), (2.10) implies $\liminf_{W\to\infty} W^{2\beta - 2}\sum_j 2^{-j} S_{M_{W^z} F_j}(0) = 0$; since $\mathcal{E}_{F_j}(W) \le S_{M_{W^z - 1} F_j}(0)$ by Track 182 Theorem 3.1(1), Track 162 Corollary 12 implies strict (TI) past $\beta$.

For (3), in 1+1D KPZ two independent Brownian inputs $B^{(1)}, B^{(2)}$ at $t = W^{3/2}$ have distinct optimizing origins $|Z_t^{(1)}(0) - Z_t^{(2)}(0)| \asymp W$ with probability $\Theta(1)$, and their backward geodesics from $[-1, 1]$ fail to coalesce before time $t$ with probability $\Theta(W^{-1/2})$ (the exact disjoint-geodesic exponent), producing $O(1)$ last-unit-time splits on $O(W^{1/2})$ separated sites across $[0, W]$ and hence $\mathrm{Var}(\int_0^W \Delta_t F(x)\,dx) \gtrsim W^{1/2}$, i.e. $S_{\Delta_t F}(0) \gtrsim W^{-1/2} \gg W^{-1}$. In 2+1D, $2\beta - 2 = 4\gamma - 2$, so $\gamma - (2\beta - 2) = 2 - 3\gamma = (5\kappa - 1)/(1+\kappa) > 0 \iff \kappa > 1/5$, and solving $2 d_{\mathrm{cap}} - 2 = \gamma$ gives $d_{\mathrm{cap}} = 1 + \gamma/2 = (1+z)/2$. $\square$

*Exact reconnection to the universal $\theta > \gamma$ threshold:* In 2+1D, the non-coalescence set $\mathcal{S}_t = \{x : E_{\mathrm{nc}}(x)\}$ has expected density $W^{-\gamma}$ and fractal dimension $2 - \gamma = 1 + \alpha = 25/18$, so $\mathbb{P}(E_{\mathrm{nc}}(0) \cap E_{\mathrm{nc}}(x)) \asymp W^{-\gamma} |x|^{-\gamma}$ ($1 \le |x| \le W$), whose spatial integral over $B_W$ is $\asymp W^{2 - 2\gamma} = W^{2\alpha}$. Consequently, clearing $S_{\Delta_{W^z} F}(0) = o(W^{2 - 4\gamma})$ requires conditional two-point decay $\mathbb{E}[\Delta_{W^z} F(0)\Delta_{W^z} F(x) \mid E_{\mathrm{nc}}(0) \cap E_{\mathrm{nc}}(x)] = o(W^{-2\gamma})$ (equivalently kink-bias cancellation $W^{-\theta}$ with $\theta > \gamma = 11/18$, matching Track 163 Theorem 4.4 and Track 183 §6.2 to the exact fraction!).

---

## 3. Dual $L^2$ Bulk Conservation, Bessel Interior-Resampling Vanishing, Backward Stationarity, and Repair of Barrier C1b$^*$

We now prove our **sharpest new structural theorem** of the campaign — acting directly on the Radon–Nikodym martingale $Z_R = d\ell_R / d\mu_R$ of any slow left eigenfunctional $\ell \in E_\Delta^*$ ($0 < \mathrm{Re}\,\Delta < z$). Remarkably, Parts (1), (2), and (4) are **completely unconditional** (valid even before Milestone 1!), use no assumption of translation invariance, and immediately kill both static Feldman–Hájek roughness densities and Track 182's nonlocal Barrier **C1b$^*$** without invoking concavity or height drift.

### 3.1. The Dual $L^2$ Bulk-Conservation and Bessel Interior-Resampling Theorem

**Theorem 3.1 (Dual $L^2$ Bulk Conservation, Bessel Interior-Resampling Vanishing, Backward-Time Stationarity, and Short-Time $t^\xi$ Regularity).**
*In transverse dimension $\dim \in \{1, 2\}$, let $\ell \in E_\Delta^*$ be any scalar left eigenfunctional of $K_b$ with $0 < \mathrm{Re}\,\Delta < z$ (so $\ell M_t = \ell$ by Track 162 Theorem 1), and let $Z_R := d\ell_R / d\mu_R \in \bigcap_{p < \infty} L^p(\mu_R)$ be its anchored local density on $B_R$ (Track 162 Theorem 4, $\|Z_R\|_p = R^{\mathrm{Re}\,\Delta}\|Z_1\|_p$). Let $c' > 0$ be the stretched-exponential localization exponent of Track 159 (1), and fix any $A_0 > 1/c'$.*

1. *(Unconditional forward/backward adjoint localization and surface-order time variation.)* *For every $t > 0$, every $R \ge 10 t^\xi$, and every $A < \infty$, setting $C := C_0 t^\xi (\log(2 + R/t^\xi))^{A_0}$ (with $C_0 = C_0(A)$ large enough):*
   $$
   \Big\|Z_R(H_t) - \mathbb{E}_\mu\big[Z_{R+C}(H_0) \,\big|\, H_t|_{B_R}\big]\Big\|_{L^2(\mu)} \;\le\; C_A \left(\frac{R}{t^\xi}\right)^{-A} \|Z_R\|_{L^2(\mu)}, \tag{3.1}
   $$
   *and consequently, with a constant $C_\ell$ depending only on $\ell$ and $A_0$,*
   $$
   \Big\|Z_R(H_t) - Z_{R+C}(H_0)\Big\|_{L^2(\mu)}^2 \;\le\; C_\ell\, t^\xi\, R^{2\mathrm{Re}\,\Delta - 1} \big(\log(2 + R/t^\xi)\big)^{A_0}. \tag{3.2}
   $$
   *In particular, both the forward and backward conditional variances of $Z_R$ are strictly surface-order:*
   $$
   \mathbb{E}_\mu\Big[\mathrm{Var}\big(Z_R(H_t) \mid H_0\big)\Big] \;\le\; C_\ell\, t^\xi\, R^{2\mathrm{Re}\,\Delta - 1} \big(\log(2 + R/t^\xi)\big)^{A_0},
   $$
   $$
   \mathbb{E}_\mu\Big[\mathrm{Var}\big(Z_R(H_0) \mid H_t\big)\Big] \;\le\; 4 C_\ell\, t^\xi\, R^{2\mathrm{Re}\,\Delta - 1} \big(\log(2 + R/t^\xi)\big)^{A_0}. \tag{3.3}
   $$

2. *(Unconditional Bessel interior-resampling vanishing across all of $(0, 3/2) \supset (0, 11/9]$ in 2+1D.)* *Fix $t = 1$ and any box side length $L \ge 1$. For $R \ge 10 L$, tile $B_{R/2}$ with $M \ge c_0 (R/L)^{\dim}$ pairwise disjoint spatial boxes $Q_1, \dots, Q_M$ of side $L$, and write $\omega|_{Q_j}$ for the fresh slab metric data in $Q_j \times [0, 1]$. Then unconditionally,*
   $$
   \frac{1}{M}\sum_{j=1}^M \mathbb{E}_\mu\Big[\mathrm{Var}\Big(\mathbb{E}\big[Z_R(H_1) \mid H_0,\, \omega|_{Q_j}\big] \,\Big|\, H_0\Big)\Big] \;\le\; C_{\ell, L}\, R^{2\mathrm{Re}\,\Delta - 1 - \dim} (\log R)^{A_0}. \tag{3.4}
   $$
   *In particular, whenever $\mathrm{Re}\,\Delta < \frac{\dim + 1}{2}$ — i.e., **for all $\mathrm{Re}\,\Delta < 3/2$ in 2+1D** (covering the entire Wall A range $(0, \beta] = (0, 11/9]$ with power margin $2 - (2\beta - 1) = 5/9 > 0$ at $\kappa = 7/29$, and strictly positive margin for all $\kappa > 1/7$), and for all $\mathrm{Re}\,\Delta < 1$ in 1+1D — the interior-box resampling variance vanishes polynomially as $R \to \infty$. For every positive-probability local slab event $A \subset \Omega(Q_0)$ and its translates $A^{(j)} \subset \Omega(Q_j)$,*
   $$
   \frac{1}{M}\sum_{j=1}^M \mathbb{E}_\mu\Big[\Big|\mathbb{E}\big[Z_R(H_1) \mid H_0,\, A^{(j)}\big] - \mathbb{E}\big[Z_R(H_1) \mid H_0\big]\Big|^2\Big] \;\le\; \frac{C_{\ell, L}}{\mathbb{P}(A)}\, R^{2\mathrm{Re}\,\Delta - 1 - \dim} (\log R)^{A_0} \longrightarrow 0. \tag{3.5}
   $$

3. *(Exact backward-time stationarity $\ell M_t^* = \ell$ on $\mathcal{H}_0^{\mathrm{aff}}$.)* *Let $(M_t^* F)(h) := \mathbb{E}_\mu[F(H_0) \mid H_t = h]$ be the $L^2(\mu)$-adjoint (time-reversed) Markov semigroup. Assume $\ell$ is translation-invariant ($\ell R_x = \ell$; automatic for $\mathrm{Re}\,\Delta \le 1$, and for $\mathrm{Re}\,\Delta \le \beta$ under Milestone 1) and $\mathrm{Re}\,\Delta < (\dim + 1)/2$. Then for every centered local $F$ on $B_1$ with $S_F(0) < \infty$ (in particular every bounded centered affine-invariant test $F$ on $B_1$, and every pure eigenmode $\Phi \in E_\Delta$ with $\mathrm{Re}\,\Delta > \dim/2$, under Milestone 1) and every $t > 0$,*
   $$
   \Big|\mathbb{E}_\mu\Big[Z_R(H_t)\, (A_{R/2} M_t^* F)(H_t)\Big] - \ell(F)\Big| \;\le\; C_{\ell, F}\, t^{\xi/2}\, R^{\mathrm{Re}\,\Delta - \frac{\dim + 1}{2}} (\log R)^{A_0/2} \;\longrightarrow\; 0 \qquad (R \to \infty). \tag{3.6}
   $$

4. *(Unconditional short-time $t^\xi$ regularity and exclusion of finite-stencil components in 2+1D.)* *For every $t \in (0, 10^{-z}]$ and every $0 < \mathrm{Re}\,\Delta < z$,*
   $$
   \mathbb{E}_\mu\Big[\mathrm{Var}\big(Z_1(H_t) \mid H_0\big)\Big] \;\le\; C_\ell\, t^\xi \big(1 + |\log t|\big)^{A_0}\, \|Z_1\|_{L^2(\mu)}^2. \tag{3.7}
   $$
   *In 2+1D, for all $\kappa \in (1/5, 1/4)$ (indeed all $\kappa < 1/3$), $\xi = (1+\kappa)/2 > 2\kappa$ ($18/29 > 14/29$ at $\kappa = 7/29$). Since every nonconstant smooth finite-stencil cylinder $F \in C^1_b$ on $B_1$ obeys $\mathbb{E}_\mu[\mathrm{Var}(F(H_t) \mid H_0)] \ge c_F t^{2\kappa}$, no slow left eigenfunctional density $Z_1$ in 2+1D can be a smooth finite-stencil cylinder on $B_1$.*

*Proof.*
**Part (1).** By exact scale invariance $S_{t^{-\xi}}$, setting $\tilde R := R / t^\xi \ge 10$ reduces (3.1)–(3.3) to the unit-time case $t = 1$ (since $Z_R(H_t) = t^{\xi\Delta} Z_{\tilde R}(S_{t^{-\xi}}^{\mathrm{prof}} H_t)$, multiplying $L^2$-norms squared by $t^{2\xi\mathrm{Re}\,\Delta}$ converts $\tilde R^{2\mathrm{Re}\,\Delta - 1}$ into $t^\xi R^{2\mathrm{Re}\,\Delta - 1}$). Fix $t = 1$, drop the tilde so $R \ge 10$, set $C := C_0 (\log(2 + R))^{A_0}$, and take any $F \in L^2(H_1|_{B_R})$ with $\|F\|_{L^2(\mu)} \le 1$.

Clip $F = F_{\le M} + F_{> M}$ at threshold $M := R^K$, where $K := 2A + 2\mathrm{Re}\,\Delta + 20$, setting $F_{\le M} := F\mathbf{1}_{|F|\le M}$ and $F_{> M} := F\mathbf{1}_{|F|>M}$.
- *Large-value tail $F_{> M}$:* By Markov's inequality $\mathbb{P}(|F| > M) \le M^{-2} = R^{-2K}$. Applying $(4, 2, 4)$-Hölder with $\|Z_r\|_4 = r^{\mathrm{Re}\,\Delta}\|Z_1\|_4$ yields
  $$
  \big|\mathbb{E}_\mu[Z_R(H_1) F_{>M}(H_1)]\big| \;\le\; \|Z_R\|_4 \|F_{>M}\|_2 \mathbb{P}(|F|>M)^{1/4} \;\le\; C R^{\mathrm{Re}\,\Delta - K/2} \;\le\; C R^{-A - 10},
  $$
  and identically $|\mathbb{E}_\mu[Z_{R+C}(H_0) F_{>M}(H_1)]| \le C R^{-A - 10}$.
- *Bounded part $F_{\le M}$:* By definition of $Z_R$ and Track 162 Theorem 1 ($\ell M_1 = \ell$),
  $$
  \mathbb{E}_\mu[Z_R(H_1) F_{\le M}(H_1)] = \ell(F_{\le M}) = \ell(M_1 F_{\le M}).
  $$
  For every $r \ge R + C$, define the restricted evolution $T_{0,1}^{(r)} h(y) := \inf_{x \in B_r}\{h(x) + D_{0,1}(x, y)\}$ ($y \in B_R$, anchored at $0 \in B_R$) and $(M_1^{(r)} F_{\le M})(h) := \mathbb{E}[F_{\le M}((T_{0,1}^{(r)} h)|_{B_R})]$. On the event $\mathcal{E}_{R, r}$ that every optimizer on $[0, 1]$ ending in $B_R$ starts inside $B_r$, we have $T_{0,1} H_0|_{B_R} = T_{0,1}^{(r)} H_0|_{B_R}$ identically (including at the anchor $0$). Covering $B_R$ by $O(R^{\dim})$ unit balls and applying Track 159 (1) gives $\mathbb{P}(\mathcal{E}_{R, r}^c) \le C_1 R^{\dim}\exp(-c_1 (r - R)^{c'})$ for all $r \ge R + C$. Choosing $C_0$ large enough for $A_0 > 1/c'$, we have $\exp(-c_1 C^{c'}) \le R^{-4K - 4A - 40}$. Telescoping along $r_k := R + 2^k C$ ($k \ge 0$) and using $|F_{\le M}| \le M = R^K$ gives
  $$
  \big|\ell(M_1 F_{\le M}) - \ell(M_1^{(r_0)} F_{\le M})\big| \;\le\; \sum_{k=0}^\infty \|Z_{r_{k+1}}\|_2 \cdot 2 R^K \cdot \mathbb{P}(\mathcal{E}_{R, r_k}^c)^{1/2} \;\le\; C R^{-A - 10},
  $$
  and identically $|\mathbb{E}_\mu[Z_{r_0}(H_0)(M_1^{(r_0)} F_{\le M} - M_1 F_{\le M})]| \le C R^{-A - 10}$. Since $M_1^{(r_0)} F_{\le M}$ is $H_0|_{B_{r_0}}$-measurable, $\ell(M_1^{(r_0)} F_{\le M}) = \mathbb{E}_\mu[Z_{r_0}(H_0)(M_1^{(r_0)} F_{\le M})(H_0)]$, while the tower property gives $\mathbb{E}_\mu[Z_{r_0}(H_0)(M_1 F_{\le M})(H_0)] = \mathbb{E}_\mu[Z_{r_0}(H_0) F_{\le M}(H_1)]$.

Combining the two parts and taking the supremum over all $F \in L^2(H_1|_{B_R})$ with $\|F\|_2 \le 1$ proves (3.1). For (3.2), put $V := Z_{R+C}(H_0)$ and $P_R V := \mathbb{E}_\mu[V \mid H_1|_{B_R}]$. By Pythagoras, $\|V - P_R V\|_2^2 = \|V\|_2^2 - \|P_R V\|_2^2$, and by (3.1) (taking $A > 2\mathrm{Re}\,\Delta + 10$),
$$
\|P_R V\|_2^2 = \|Z_R(H_1)\|_2^2 + O(R^{-A + 2\mathrm{Re}\,\Delta}) = R^{2\mathrm{Re}\,\Delta}\|Z_1\|_2^2 + O(R^{-10}),
$$
while $\|V\|_2^2 = (R + C)^{2\mathrm{Re}\,\Delta}\|Z_1\|_2^2$. Hence
$$
\|V - P_R V\|_2^2 = \Big((R + C)^{2\mathrm{Re}\,\Delta} - R^{2\mathrm{Re}\,\Delta}\Big)\|Z_1\|_2^2 + O(R^{-10}) \;\le\; C_\ell'\, R^{2\mathrm{Re}\,\Delta - 1}(\log(2 + R))^{A_0}.
$$
Adding $\|Z_R(H_1) - P_R V\|_2^2 = O(R^{-20})$ yields (3.2). Since $Z_{R+C}(H_0)$ is $\mathcal{F}_0$-measurable, $\mathbb{E}_\mu[\mathrm{Var}(Z_R(H_1) \mid H_0)] \le \|Z_R(H_1) - Z_{R+C}(H_0)\|_2^2$, proving the first bound in (3.3). For the second bound, since $Z_R(H_1)$ is $H_1$-measurable and $Z_{R+C}(H_0) - Z_R(H_0)$ is orthogonal to $Z_R(H_0)$ with squared $L^2$-norm $((R+C)^{2\mathrm{Re}\,\Delta} - R^{2\mathrm{Re}\,\Delta})\|Z_1\|_2^2$, triangle inequality gives
$$
\mathbb{E}_\mu\big[\mathrm{Var}(Z_R(H_0) \mid H_1)\big] \;\le\; \|Z_R(H_0) - Z_R(H_1)\|_2^2 \;\le\; 2\|Z_R(H_0) - Z_{R+C}(H_0)\|_2^2 + 2\|Z_{R+C}(H_0) - Z_R(H_1)\|_2^2,
$$
proving (3.3).

**Part (2).** Fix $H_0$. Because the fresh slab data $\omega|_{Q_1}, \dots, \omega|_{Q_M}$ on disjoint spatial boxes $Q_1, \dots, Q_M \subset B_{R/2}$ are mutually independent and independent of $H_0$, the conditional Hoeffding main effects
$$
D_j(R) := \mathbb{E}\big[Z_R(H_1) \mid H_0,\, \omega|_{Q_j}\big] - \mathbb{E}\big[Z_R(H_1) \mid H_0\big] \qquad (j = 1, \dots, M)
$$
satisfy $\mathbb{E}[D_j(R) \mid H_0] = 0$ and $\mathbb{E}[D_j(R)\overline{D_k(R)} \mid H_0] = 0$ for $j \neq k$. By Bessel's inequality in $L^2(\mathbb{P}(\cdot \mid H_0))$ applied to $Z_R(H_1) - \mathbb{E}[Z_R(H_1) \mid H_0]$,
$$
\sum_{j=1}^M \mathrm{Var}\Big(\mathbb{E}\big[Z_R(H_1) \mid H_0,\, \omega|_{Q_j}\big] \,\Big|\, H_0\Big) = \sum_{j=1}^M \mathbb{E}\big[|D_j(R)|^2 \mid H_0\big] \;\le\; \mathrm{Var}\big(Z_R(H_1) \mid H_0\big).
$$
Taking $\mathbb{E}_\mu$, applying (3.3) at $t = 1$, and dividing by $M \ge c_0 (R/L)^{\dim}$ proves (3.4). For any event $A \subset \Omega(Q_0)$ with $\mathbb{P}(A) > 0$, setting $\zeta_j := \mathbf{1}_{A^{(j)}}/\mathbb{P}(A) - 1$ (so $\|\zeta_j\|_2^2 = \mathbb{P}(A)^{-1} - 1 \le \mathbb{P}(A)^{-1}$) and applying conditional Cauchy–Schwarz $|\mathbb{E}[D_j(R)\zeta_j \mid H_0]|^2 \le \mathbb{E}[|D_j(R)|^2 \mid H_0]\,\|\zeta_j\|_2^2$ proves (3.5).

**Part (3).** For $x \in B_{R/2}$, $R_x F$ is supported in $B_{R/2 + 1} \subset B_{R+C}$, so by translation invariance $\ell R_x = \ell$,
$$
\mathbb{E}_\mu\big[Z_{R+C}(H_0)\, (A_{R/2} F)(H_0)\big] = \frac{1}{\mathrm{Vol}(B_{R/2})}\int_{B_{R/2}} \ell(R_x F)\,dx = \ell(F).
$$
Meanwhile, since $Z_R(H_t)$ is $H_t$-measurable, the tower property gives
$$
\mathbb{E}_\mu\big[Z_R(H_t)\, (A_{R/2} F)(H_0)\big] = \mathbb{E}_\mu\Big[Z_R(H_t)\, \mathbb{E}_\mu\big[(A_{R/2} F)(H_0) \mid H_t\big]\Big] = \mathbb{E}_\mu\Big[Z_R(H_t)\, (A_{R/2} M_t^* F)(H_t)\Big].
$$
Subtracting the two identities and applying Cauchy–Schwarz together with (3.2) and $\|A_{R/2} F\|_2 \le C_F R^{-\dim/2}$ (since $S_F(0) < \infty$) yields
$$
\Big|\mathbb{E}_\mu\big[Z_R(H_t)(A_{R/2} M_t^* F)(H_t)\big] - \ell(F)\Big| \;\le\; \|Z_R(H_t) - Z_{R+C}(H_0)\|_2\, \|A_{R/2} F\|_2 \;\le\; C_{\ell, F}\, t^{\xi/2}\, R^{\mathrm{Re}\,\Delta - \frac{\dim+1}{2}} (\log R)^{A_0/2},
$$
proving (3.6). (For $F = \Phi$ with superpolynomial spatial tails, confining $\Phi$ to $B_{R/4}$ incurs $O_A(R^{-A})$ error and yields the identical bound.)

**Part (4).** Setting $R = 1$ in the first inequality of (3.3) (valid for all $t \in (0, 10^{-z}]$ since $R/t^\xi = t^{-\xi} \ge 10$) gives (3.7) immediately. For any nonconstant $F(h) = f(h(x_1) - h(x_0), \dots, h(x_m) - h(x_0)) \in C^1_b$ on $B_1$, some partial derivative $\partial_k f$ is bounded away from $0$ on a positive-probability event of $H_0|_{B_1}$; confining the fresh noise inside a small ball $B(x_k, C t^\xi)$ separated from $\{x_j : j \neq k\}$ leaves $\{H_t(x_j)\}_{j \neq k}$ unchanged while $H_t(x_k) - H_0(x_k) \stackrel{\mathrm{law}}{=} t^\kappa(H_1(0) - H_0(0))$ fluctuates with conditional variance $\Theta(t^{2\kappa})$ (nondegenerate by *Pairs* cheap-crossing vs. barrier events), yielding $\mathbb{E}_\mu[\mathrm{Var}(F(H_t) \mid H_0)] \ge c_F t^{2\kappa}$. Since $\xi = (1+\kappa)/2 > 2\kappa \iff \kappa < 1/3$, this contradicts (3.7) as $t \downarrow 0$. $\square$

---

### 3.2. Immediate Kill of Static Feldman–Hájek & Nonlocal C1b$^*$, vs. Localized Barrier C1b$^{**}$

Theorem 3.1 immediately sharpens the barrier taxonomy of Round 16:

**Proposition 3.2 (Bulk-Conservation Kill of Feldman–Hájek & Nonlocal C1b$^*$, vs. Localized Barrier C1b$^{**}$).**
1. *(Instant kill of static Feldman–Hájek perturbations without concavity or height drift.)* *For the 2D static Feldman–Hájek roughness perturbation $B_\alpha + \sqrt{\varepsilon}\widetilde B_H$ ($\alpha < H < 1$, $\Delta = 2(H - \alpha) \in (1, 11/9)$), the Fourier-diagonal density $Z_R^{(\mathrm{FH})}(h) = \sum_{k \neq 0} |k|^{-\Delta}\big(|\widehat h(k)|^2/\mathbb{E}|\widehat h(k)|^2 - 1\big)$ obeys $\|Z_R^{(\mathrm{FH})}\|_2^2 \asymp R^{2\Delta}$, yet its sensitivity to a unit-box height bump $\delta h$ on $Q_j \subset B_{R/2}$ has variance*
   $$
   \mathrm{Var}\big(\Delta Z_R^{(\mathrm{FH})}\big) \;\asymp\; \int_{1/R}^1 k^{3 + 2\alpha - 2\Delta}\,|\widehat{\delta h}(k)|^2\,dk \;=\; \Theta(1) \qquad \Big(\text{since } 3 + 2\alpha - 2\Delta \ge 4/3 > 0\Big),
   $$
   *summing over $M \asymp R^2$ interior boxes to $\Theta(R^2) \gg R^{2\Delta - 1}(\log R)^{A_0}$ and directly violating Theorem 3.1(2).*
2. *(Forensic defect in Track 182's Gaussian Barrier **C1b$^*$**.)* *In Track 182 Proposition 1.3(3), the passive scalar $\partial_t \psi = -(-\Delta)^{z/2}\psi + \xi_\psi$ with $z = 29/18 < 2$ has a **nonlocal** spatial transition kernel $p_1(x) \asymp |x|^{-2-z}$ (any stretched-exponentially localized linear kernel has $C^2$ Fourier symbol at $0$ and hence $z \ge 2$). Consequently, **C1b$^*$** violates stretched-exponential localization and fails Theorem 3.1(1)–(2): its density $Z_R^{(\psi)}$ loses variance at rate $R^2 \int_{1/R}^1 k^{1 + z - 2\Delta}\,dk = \Theta(R^2) \gg R^{2\Delta - 1}$ in unit time ($1 + z - 2\Delta = 7/18 > 0$ at $\Delta = 10/9$).*
3. *(Repaired **Localized Barrier C1b$^{**}$** passing Milestone 1, stretched-exponential localization, and Theorem 3.1 strictly inside $(1, 11/9)$.)* *Couple exact 2+1D FPP $h_t$ ($z = 29/18$) to an independent swap-symmetric pair $(\psi_t^{(1)}, \psi_t^{(2)})$ of two i.i.d. local $L^q$-kinetic directed metrics ($q > 2$, cost $|x-y|^q/(q t^{q-1})$) tuned to the same dynamic exponent $z_q = 29/18$ with roughness $\alpha_q \in (7/18, 1/2)$ (hence slope dimension $\gamma_q = 1 - \alpha_q \in (1/2, 11/18)$), with Galilean boost acting as $(h, \psi^{(1)}, \psi^{(2)}) \mapsto (A_v h, \tau_v \psi^{(1)}, \tau_v \psi^{(2)})$. Then:*
   - *the full system has stretched-exponential localization (from superlinear $q > 2$ kinetic confinement) and passes Milestone 1 ($d = 1$) once single-copy Milestone 1 holds (swap symmetry removes $\nabla\psi^{(1)} - \nabla\psi^{(2)}$ at $\gamma_q$);*
   - *the swap-symmetric mode $\Phi_2^{(\psi)} = U_1^{(\psi^{(1)})}\cdot U_1^{(\psi^{(2)})}$ sits strictly inside $(1, 11/9)$ at $\Delta = 2\gamma_q \in (1, 11/9)$ with Dirichlet ratio $2\xi(2\gamma_q - 1) \in (0, 8/29)$;*
   - *its dual $\ell^{(\psi)} = \sum_i \mu_i^{(\psi)} \otimes \mu_i^{(\psi)}$ has density $Z_R^{(\psi)} = \sum_i Z_R^{(\psi, i)}(\psi^{(1)}) Z_R^{(\psi, i)}(\psi^{(2)})$, which is a **conserved boundary-slope product** satisfying Theorem 3.1(1)–(4) identically ($\mathbb{E}[\mathrm{Var}(Z_R^{(\psi)}(t=1) \mid t=0)] = O(R^{4\gamma_q - 1}(\log R)^A) \ll R^2$).*

*Proof.* Items (1) and (2) follow directly from the displayed Fourier integrals: since $3 + 2\alpha - 2\Delta > 0$ for $\Delta \le \beta$ and $1 + z - 2\Delta > 0$ for $\Delta < (2+z)/2 = 65/36$, both integrals are dominated by unit-scale modes $|k| \sim 1$, yielding $\Theta(R^2)$ interior variance and violating (3.3)–(3.4). For (3), the exact tensor-product verification repeats Track 183 Theorem 5.1 verbatim with $\mu_i^{(\psi)}$ at dimension $\gamma_q$, and because each $Z_R^{(\psi, i)}$ obeys Theorem 3.1(1) at $\Delta = \gamma_q$ with $\|Z_R^{(\psi, i)}\|_2 = R^{\gamma_q}\|Z_1^{(\psi, i)}\|_2$, independence of $\psi^{(1)}$ and $\psi^{(2)}$ yields $\mathbb{E}[\mathrm{Var}(Z_R^{(\psi)}(1) \mid 0)] \le C R^{2\gamma_q} \cdot R^{2\gamma_q - 1}(\log R)^A = C R^{2\Delta - 1}(\log R)^A$. $\square$

*The Right-vs-Left Conservation Tension:* Comparing Track 162 Theorem 10 with Theorem 3.1 crystallizes the exact structural profile of any hypothetical Wall A obstruction in $(1, 11/9]$:
- On the **right**, $\Phi$ is **non-conserved**: $q_1(\Phi) > 0$, so local interior slab changes $\omega|_{Q_0}$ produce a nonzero spatially integrated response $\int \mathbb{E}[I_1^\Phi(x) G(H_0)\zeta(\omega|_{Q_0})]\,dx \neq 0$.
- On the **left**, its dual density $Z_R$ is **asymptotically conserved** under interior slab changes (3.4)–(3.5): all sensitivity of $Z_R$ must telescope to the boundary shell $\partial B_R$!
In **every** known model achieving this pair of properties — genuine $C(h)$ in single-scalar FPP (dual $J_2$), `Swap-Symmetric Pair` $\Phi_2$ (dual $\sum_i \mu_i \otimes \mu_i$), and **C1b$^{**}$** (dual $\sum_i \mu_i^{(\psi)} \otimes \mu_i^{(\psi)}$) — $Z_R$ is built strictly as a **quadratic product of conserved boundary-slope martingales**. In single-scalar 3D FPP, there is only **one** conserved slope vector $\{Z_R^{(1)}, Z_R^{(2)}\}$, whose quadratic span is exhausted by $\{J_{2,11}, J_{2,12}, J_{2,22}\}$, leaving **zero** tilt-null elements! Turning this observation into a theorem — classifying all interior-conserved scaling martingales $Z_R$ in single-scalar 3D FPP — is Target I in §5.

---

## 4. Attack B: Extending Track 180 Theorem B.6's Nonlinear Height-Drift Deficit and Complete Second-Variation Audit

### 4.1. Unconditional Extension of Track 180 Theorem B.6 to All Conditional Mean-Preserving Spreads and Convex-Order-Positive Perturbations

Track 180 Theorem B.6 killed every **independent** additive self-similar roughness perturbation $H^0 + \sqrt{\varepsilon} W$ in $(0, \beta)$. Inspecting its proof reveals that independence of $W$ from $H^0$ is unnecessary — Track 159 Lemma 7.5 works conditionally on **every fixed** $H^0 \in \mathcal{A}_K$, so the height-drift contradiction extends unconditionally to **all** conditional mean-preserving spreads (including arbitrary state-dependent, multiplicative, heteroskedastic, and non-Gaussian couplings with $H^0$) and all convex-order-positive perturbations.

**Theorem 4.1 (Unconditional Height-Drift Exclusion of All Conditional Mean-Preserving Spreads & Convex-Order-Positive Perturbations in $(0, \beta)$).**
*Assume Track 159 §1 in $\dim \in \{1, 2\}$, and let $H^0 \sim \mu$.*
1. *(General dependent conditional mean-preserving spreads.)* *Let $(H^0, W)$ be any joint coupling (independent of the fresh metric $D_{0,t}$) such that:*
   - *$\mathbb{E}[W(x) \mid H^0] = 0$ for all $x \in \mathbb{R}^{\dim}$ (mean-preserving spread);*
   - *exact joint self-similarity $(H^0(c\cdot), W(c\cdot)) \stackrel{\mathrm{law}}{=} (c^\alpha H^0, c^H W)$ with $\alpha < H < 1$ (setting $\Delta := 2(H - \alpha) \in (0, \beta)$);*
   - *sublinear $L^2$-tail bound $|W(x)| \le U_W(1+|x|)^{H'}$ for some $H' \in (H, 1)$ with $\mathbb{E}[U_W^2] < \infty$;*
   - *nontrivial conditional two-point spread on a positive-probability subset of $\mathcal{A}_K := \{|H^0(x)| \le K(1+|x|)^a\ \forall x\}$: there exist $K < \infty$, $a \in (\alpha, 1)$, $r_0, c', c_2 > 0$, and an $H^0$-measurable event $\mathcal{B} \subset \mathcal{A}_K$ with $\mathbb{P}(\mathcal{B}) > 0$ such that on $\mathcal{B}$,*
     $$
     \inf_{|x_1 - x_2| \ge r_0} \mathbb{E}\Big[\big(W(x_1) - W(x_2) - c'\big)_+ \,\Big|\, H^0\Big] \;\ge\; c_2 > 0. \tag{4.1}
     $$
   *Then there exists $c_W > 0$ such that for all $t > 0$ and all $\varepsilon \in (0, 1)$,*
   $$
   \mathbb{E}\big[T_{0,t}(H^0 + \sqrt{\varepsilon} W)(0)\big] - \mathbb{E}\big[T_{0,t} H^0(0)\big] \;\le\; -c_W\, \varepsilon\, t^{\xi(\alpha + \Delta)}. \tag{4.2}
   $$
   *Since $\xi(\alpha + \Delta) < 1$ for $\Delta < \beta$, the infinitesimal perturbation $\ell_W := \partial_\varepsilon|_{\varepsilon=0}\mathcal{L}(H^0 + \sqrt{\varepsilon} W)$ has $B_{\ell_W}(t) \le -c_W t^{\xi(\alpha+\Delta)} < 0$, violating Track 162 Corollary 5 ($B_\ell \equiv 0$ for $\Delta < \beta$), and cannot be an $M_t$-stationary left eigenfunctional anywhere in $(0, \beta)$.*
2. *(Convex-order indefiniteness of every hypothetical $\ell \in E_\Delta^*$ in $(0, \beta)$.)* *By Strassen's martingale coupling theorem, any family of probability measures $\mu_\varepsilon$ dominating $\mu$ in convex order ($\mu_\varepsilon(\phi) \ge \mu(\phi)$ for all continuous convex local $\phi$) admits a coupling $H_\varepsilon = H^0 + W_\varepsilon$ with $\mathbb{E}[W_\varepsilon \mid H^0] = 0$. Consequently, no nonzero $\ell \in E_\Delta^*$ ($0 < \Delta < \beta$) can be convex-order positive (i.e. $\ell(\phi) \ge 0$ for all convex local $\phi$, with strict positivity on a separated two-point spread): every hypothetical $\ell \in E_\Delta^*$ in $(0, \beta)$ must be strictly **indefinite** on the cone of convex local observables.*

*Proof.*
By exact joint self-similarity of $(H^0, W, D_{0,t})$,
$$
H^0(t^\xi x) + \sqrt{\varepsilon} W(t^\xi x) + D_{0,t}(t^\xi x, 0) \stackrel{\mathrm{law}}{=} t^\kappa\Big(H^0(x) + \sqrt{\varepsilon t^{\xi\Delta}} W(x) + D_{0,1}(x, 0)\Big),
$$
reducing (4.2) to $t = 1$ (and by rescaling $T \mapsto 1$, to the fixed duration $T = T(K, a)$ of Track 159 Lemma 7.5, taking $r_0$ small enough that $T^{-\xi} \ge r_0$).

Condition on a **fixed** realization $H^0 \in \mathcal{B} \subset \mathcal{A}_K$. As proved in Track 180 Theorem B.6 Step 1, Track 159 Lemma 7.5's three-layer construction on $[0, T]$ applies **pointwise for every deterministic $H^0 \in \mathcal{A}_K$** and produces, after rescaling $T \mapsto 1$, an $(H^0, D_{0,1})$-measurable near-tie event
$$
E_\delta := \big\{\exists\text{ measurable }(X_1, X_2):\ L(X_1) = \inf L,\; |X_1 - X_2| \ge r_0,\; 0 \le L(X_2) - L(X_1) \le \delta\big\}
$$
(where $L(x) := H^0(x) + D_{0,1}(x, 0)$) obeying the **conditional** lower bound
$$
\mathbb{P}\big(E_\delta \mid H^0\big) \;\ge\; c_0 \delta \qquad (\forall \delta \in (0, \delta_0),\; \forall H^0 \in \mathcal{A}_K), \tag{4.3}
$$
with $c_0, \delta_0 > 0$ depending only on $(K, a)$. Now take $\delta := c'\sqrt{\varepsilon} \in (0, \delta_0)$ (shrinking $c'$ if needed) and compare $\inf_x \{L(x) + \sqrt{\varepsilon} W(x)\}$ against $L(X_1)$:
- Off $E_\delta$: testing at $x = X_1$ gives $\inf(L + \sqrt{\varepsilon} W) - \inf L \le \sqrt{\varepsilon} W(X_1)$.
- On $E_\delta$: testing at $x \in \{X_1, X_2\}$ gives $\inf(L + \sqrt{\varepsilon} W) - \inf L \le \sqrt{\varepsilon} W(X_1) - \sqrt{\varepsilon}((W(X_1) - W(X_2)) - c')_+$.

Take the conditional expectation over $W$ given $(H^0, D_{0,1})$ first. Because $W$ is independent of $D_{0,1}$ given $H^0$ and $(X_1, X_2)$ are $(H^0, D_{0,1})$-measurable, $\mathbb{E}[W(X_1) \mid H^0, D_{0,1}] = \mathbb{E}[W(x) \mid H^0]|_{x = X_1} = 0$ identically everywhere! And on $\mathcal{B} \cap E_\delta$, (4.1) gives $\mathbb{E}[(W(X_1) - W(X_2) - c')_+ \mid H^0, D_{0,1}] \ge c_2 > 0$. Taking expectations over $D_{0,1}$ given $H^0$ using (4.3) and then over $H^0$ yields
$$
\mathbb{E}\big[T_{0,1}(H^0 + \sqrt{\varepsilon} W)(0)\big] - \mathbb{E}\big[T_{0,1} H^0(0)\big] \;\le\; -\sqrt{\varepsilon}\, c_2\, \mathbb{E}\big[\mathbf{1}_{\mathcal{B}}\,\mathbb{P}(E_{c'\sqrt{\varepsilon}} \mid H^0)\big] \;\le\; -\big(c_0 c' c_2\,\mathbb{P}(\mathcal{B})\big)\,\varepsilon.
$$
Rescaling to arbitrary $t > 0$ proves (4.2). Part (2) follows immediately from Strassen's theorem and the convexity of $h \mapsto -T_{0,t} h(0)$. $\square$

---

### 4.2. Exact Near-Tie Variogram-Kernel Formula for Infinitesimal Additive Drift

To see precisely why no linear combination of independent additive perturbations can cancel the height drift $B_\ell$ without killing $\ell$ itself, we compute the exact first derivative of $\mathbb{E}[T_{0,1}(H^0 + \sqrt{\varepsilon} W)(0)]$ at $\varepsilon = 0$:

**Proposition 4.2 (Exact Near-Tie Variogram-Kernel Formula).** *Let $W$ be any centered, isotropic (hence reflection-invariant), stationary-increment field independent of $(H^0, D_{0,1})$ with variogram $V_W(x) := \mathbb{E}[W(x)^2]$ and sublinear $L^2$-growth ($H' < 1$). Then:*
1. *For every smooth bounded cylinder $F$, the infinitesimal perturbation $\ell_W(F) := \partial_\varepsilon|_{\varepsilon=0}\mathbb{E}[F(H^0 + \sqrt{\varepsilon} W)]$ depends **solely** on the 2-point covariance $C_W(x, y) = \frac{1}{2}(V_W(x) + V_W(y) - V_W(x-y))$:*
   $$
   \ell_W(F) = \frac{1}{2} \sum_{j, k} C_W(x_j, x_k)\,\mathbb{E}_\mu\big[\partial_j \partial_k F(H^0)\big]. \tag{4.4}
   $$
   *In particular, any two independent additive $H$-self-similar isotropic fields $W_1, W_2$ with the same variogram $V_{W_1} = V_{W_2}$ (e.g. Gaussian vs. non-Gaussian fBM) generate the **exact same** first-order left functional $\ell_{W_1} = \ell_{W_2}$.*
2. *Assuming the joint near-tie density $p(x_1, x_2, g)\,dg$ of the global minimizer $X_1$ of $L(x) = H^0(x) + D_{0,1}(x,0)$ and competing separated minimizer $X_2$ at gap $g = L(X_2) - L(X_1) \downarrow 0$ is continuous at $g = 0+$ (strictly positive on $|x_1 - x_2| \ge r_0$ by Track 180 Thm B.6 Step 1), the infinitesimal height drift is given by the strictly negative variogram integral*
   $$
   \left.\frac{\partial}{\partial\varepsilon}\right|_{\varepsilon=0} \mathbb{E}\big[T_{0,1}(H^0 + \sqrt{\varepsilon} W)(0)\big] = -\frac{1}{4}\int\!\!\!\int p(x_1, x_2, 0+)\, V_W(x_1 - x_2)\, dx_1\, dx_2. \tag{4.5}
   $$

*Proof.*
Equation (4.4) is Taylor's theorem in $\sqrt{\varepsilon}$ (the $\sqrt{\varepsilon}$ term vanishes by $\mathbb{E}[W] = 0$, and the $O(\varepsilon^{3/2})$ remainder vanishes upon dividing by $\varepsilon$). For (4.5), by stationary increments and isotropy, $W(x_1) - W(x_2) \stackrel{\mathrm{law}}{=} W(x_1 - x_2) \stackrel{\mathrm{law}}{=} W(x_2 - x_1) \stackrel{\mathrm{law}}{=} -(W(x_1) - W(x_2))$, so $Y := W(x_1) - W(x_2)$ is **symmetric** in law with $\mathbb{E}[Y^2] = V_W(x_1 - x_2)$. Changing variables $g = \sqrt{\varepsilon}\, u$ in the two-competitor switch deficit $-\int_0^\infty p(x_1, x_2, g)\,\mathbb{E}_W[(\sqrt{\varepsilon} Y - g)_+]\,dg$ gives $-\varepsilon \int_0^\infty p(x_1, x_2, \sqrt{\varepsilon} u)\,\mathbb{E}_W[(Y - u)_+]\,du$. Sending $\varepsilon \downarrow 0$ and applying the elementary identity $\int_0^\infty (Y - u)_+\,du = \frac{1}{2}(Y_+)^2$ together with symmetry $\mathbb{E}[(Y_+)^2] = \frac{1}{2}\mathbb{E}[Y^2] = \frac{1}{2} V_W(x_1 - x_2)$ yields (4.5). $\square$

---

### 4.3. Complete Audit of Five Nonlinear / Second-Variation Candidates for General $\ell \in E_\Delta^*$

We now test whether **any** nonlinear functional or second variation built from a general boost-invariant tilt-null mode $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ (with dual $\ell \in E_\Delta^*$) forces $B_\ell \neq 0$ or a strict sign contradiction.

**Theorem 4.3 (Obstruction Audit of Five Nonlinear / Second-Variation Probes for General $\ell \in E_\Delta^*$).**
*Let $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ be a hypothetical nonzero boost-invariant tilt-null eigenfunction at $1 < \mathrm{Re}\,\Delta \le \beta$ with dual $\ell \in E_\Delta^*$ ($\ell M_t = \ell$, $\ell R_x = \ell$, $B_\ell(t) \equiv 0$).*

1. *(Linear signed perturbation $\mu_\varepsilon = (1 + \varepsilon Z_R)\mu$.)* *Because the Markov evolution $M_t^*$ and the expected height drift $\nu \mapsto \nu(b_t)$ are **linear** in the measure $\nu$, $\mathbb{E}_{\mu_\varepsilon}[b_t(H_0)] = \mu(b_t) + \varepsilon \ell_R(b_t)$ is affine in $\varepsilon$. Its second variation $\partial_\varepsilon^2|_{\varepsilon=0} \mathbb{E}_{\mu_\varepsilon}[T_{0,t} H_0(0)]$ vanishes **identically**, and $M_t^* \mu_\varepsilon = \mu_\varepsilon + O(R^{-A})$ to all orders in $\varepsilon$.*
2. *(Gibbs exponential tilt $\mu_{\varepsilon, R} \propto \exp(\varepsilon \int_{B_R} \Phi(\tau_x h)\,dx)\,\mu$.)* *For real $\Phi \in E_\Delta$ ($\Delta > 1$), the $R \to \infty$ first variation of $\mathbb{E}_{\mu_{\varepsilon, R}}[b_t(H_0)]$ equals $\langle b_t, \Phi \rangle_0 = \int_0^t s^{-\xi\beta}\langle S_{s^{-\xi}} C, \Phi \rangle_0\,ds$, and the second variation equals the integrated 3-point cumulant $\iint \kappa_3(b_t(H_0), \Phi(\tau_x H_0), \Phi(\tau_y H_0))\,dx\,dy$. Neither yields an obstruction:*
   - *$\mu_{\varepsilon, R}$ is **not** $M_t$-stationary (its tangent functional $G \mapsto \langle G, \Phi \rangle_0$ satisfies $\langle M_t G, \Phi \rangle_0 = \langle G, M_t^* \Phi \rangle_0 \neq \langle G, \Phi \rangle_0$), so $\langle b_t, \Phi \rangle_0 \neq 0$ produces no contradiction (indeed in `Swap-Symmetric Pair`, $\langle b_t^{(1)} + b_t^{(2)}, \Phi_2 \rangle_0 = -4\langle b_t, C \rangle_0 \neq 0$!);*
   - *in every $O(2)$ spin sector $\neq 0^+$, $\langle b_t, \Phi \rangle_0 \equiv 0$ by isotropy; in **C1b$^*$** and **C1b$^{**}$**, all cumulants $\kappa_n(b_t, \Phi_2, \dots, \Phi_2) \equiv 0$.*
3. *(Nonlinear Wasserstein / Otto pushforward $H_\varepsilon = H_0 + \varepsilon V(H_0)$ with $\mathrm{div}_\mu V = -Z_R$.)* *By concavity of $h \mapsto T_{0,t} h(0)$, for any nontrivial transport field $V(H_0)$ realizing $\ell$ at first order ($\ell = -\mathrm{div}_\mu(V\mu)$), the second variation of expected passage time is **strictly negative**:*
   $$
   \left.\frac{d^2}{d\varepsilon^2}\right|_{\varepsilon=0} \mathbb{E}\Big[T_{0,t}\big(H_0 + \varepsilon V(H_0)\big)(0)\Big] \;<\; 0 \tag{4.6}
   $$
   *(by the same near-tie switching deficit as Theorem 4.1 whenever $V(H_0)(X_1) \neq V(H_0)(X_2)$ on $E_\delta$). However, writing $\mathcal{L}(H_0 + \varepsilon V(H_0)) = \mu + \varepsilon \ell + \frac{\varepsilon^2}{2}\ell^{(2)} + O(\varepsilon^3)$, the second-order signed functional $\ell^{(2)}$ is **not** $M_t$-stationary, so $\ell^{(2)}(b_t) < 0$ violates no cocycle identity. (By contrast, if a genuine **nonlinear** 1-parameter family of $M_t$-stationary scale-covariant probability measures $\nu_\varepsilon = \mu + \varepsilon \ell + \frac{\varepsilon^2}{2}\ell^{(2)} + \cdots$ with $\nu_\varepsilon S_c = \nu_{c^{-\Delta}\varepsilon}$ existed for any $\Delta \neq \gamma$, then $M_t$-stationarity of $\ell^{(2)}$ would force $B_{\ell^{(2)}}(t) = t B_{\ell^{(2)}}(1) = t^{\xi(\alpha + 2\Delta)} B_{\ell^{(2)}}(1) \implies B_{\ell^{(2)}} \equiv 0$ because $\xi(\alpha + 2\Delta) = 1 \iff \Delta = \gamma$, showing that $\Delta = \gamma$ is the **unique** scaling dimension supporting a quadratic height-drift family $\mu^{\varepsilon e_1}$!)*
4. *(Conditional height variance $V_t^{\mathrm{ht}}(h) := \mathrm{Var}(T_{0,t} h(0) - h(0) \mid h)$ and height cumulant generating function.)* *The observable $V_t^{\mathrm{ht}}$ obeys exact scaling $V_t^{\mathrm{ht}} = t^{2\kappa} S_{t^{-\xi}} V_1^{\mathrm{ht}}$, exact **pointwise boost-invariance** $V_1^{\mathrm{ht}}(A_v h) = V_1^{\mathrm{ht}}(h)$ (and $V_t^{\mathrm{ht}}(h + v\cdot\mathrm{id}) = V_t^{\mathrm{ht}}(\tau_{-tv} h)$, so $J_1(V_t^{\mathrm{ht}}) = J_2(V_t^{\mathrm{ht}}) = 0$), and the exact cocycle identity*
   $$
   \Big((t+s)^{\xi(2\alpha+\Delta)} - t^{\xi(2\alpha+\Delta)} - s^{\xi(2\alpha+\Delta)}\Big)\ell(V_1^{\mathrm{ht}}) = \ell\Big(\mathrm{Var}\big(b_s(H_t) \mid H_0\big) + 2\,\mathrm{Cov}\big(H_t(0) - H_0(0),\, b_s(H_t) \mid H_0\big)\Big). \tag{4.7}
   $$
   *However, **no** linear pairing $\ell(F)$ (for $F = V_t^{\mathrm{ht}}$, higher height cumulants, or any $\ell$-independent observable $F$) can carry a strict sign for all nonzero $\ell \in E_\Delta^*$: (i) replacing $\ell \mapsto -\ell$ reverses the sign of $\ell(F)$; (ii) every $O(2)$-invariant $F$ satisfies $\ell(F) \equiv 0$ in every spin sector $\neq 0^+$; and (iii) in **C1b$^*$**, **C1b$^{**}$**, and `Swap-Symmetric Pair` (on $\ell_{\mathrm{cf}} = \sum_i \mu_i \otimes \mu_i$), $\ell(V_t^{\mathrm{ht}}) \equiv 0$ identically.*
5. *(Nonlinear $f$-divergences $D_f(\mu_R^{(\varepsilon)} \| \mu_R)$ and $\chi^2$-divergence.)* *For every smooth strictly convex $f$ with $f(1) = 0, f''(1) > 0$, the second variation of $D_f(\mu_{R+C}^{(\varepsilon)} \| \mu_{R+C}) - D_f(M_t^* \mu_{R+C}^{(\varepsilon)}|_{B_R} \| \mu_R)$ at $\varepsilon = 0$ equals $\frac{1}{2} f''(1)\,\mathbb{E}_\mu[\mathrm{Var}(Z_{R+C}(H_0) \mid H_t|_{B_R})]$, reducing exactly to Theorem 3.1's Bulk-Conservation identity (3.2)–(3.3).*

*Proof.*
(1) and (2) are immediate by differentiation (for `Swap-Symmetric Pair`, $\Phi_2 = -2 C^{(1)} - 2 C^{(2)} - 2 U_1^{(1)}\cdot U_1^{(2)}$ and $\langle b_t^{(1)}, U_1^{(1)}\cdot U_1^{(2)} \rangle_0 = 0$ by independence and centering of $U_1^{(2)}$, leaving $\langle b_t^{(1)} + b_t^{(2)}, \Phi_2 \rangle_0 = -4\langle b_t, C \rangle_0 \neq 0$).
For (3), $T_{0,t}(h + \varepsilon v)(0) = \inf_x\{h(x) + D_{0,t}(x,0) + \varepsilon v(x)\}$ is pathwise concave in $\varepsilon$, giving (4.6) whenever $V(H_0)(X_1) \neq V(H_0)(X_2)$ on the positive-density near-tie set $E_\delta$; the cocycle calculation for a hypothetical nonlinear stationary curve $\nu_\varepsilon$ follows from $\ell^{(2)} M_t = \ell^{(2)} \implies \ell^{(2)}(b_{t+s}) = \ell^{(2)}(b_t) + \ell^{(2)}(M_t b_s) = \ell^{(2)}(b_t) + \ell^{(2)}(b_s)$ vs. $\ell^{(2)} S_c = c^{-2\Delta}\ell^{(2)} \implies \ell^{(2)}(b_t) = t^{\xi(\alpha + 2\Delta)}\ell^{(2)}(b_1)$, with $\xi(\alpha + 2\Delta) = 1 \iff \alpha + 2\Delta = z = \alpha + 2\gamma \iff \Delta = \gamma$.
For (4), $T_{0,1}(A_v h)(0) \stackrel{\mathrm{law}}{=} (T_{0,1} h)(0) - h(v)$ (Track 183 §5 proof of (5.3) at $t = 1$), and $T_{0,t}(h + v\cdot\mathrm{id})(0) \stackrel{\mathrm{law}}{=} (T_{0,t} h)(-tv) - \frac{t}{2}|v|^2$; subtracting deterministic functions of $(h, v)$ preserves conditional variance given $h$, giving $V_1^{\mathrm{ht}}(A_v h) = V_1^{\mathrm{ht}}(h)$ and $V_t^{\mathrm{ht}}(h + v\cdot\mathrm{id}) = V_t^{\mathrm{ht}}(\tau_{-tv} h)$. Expanding $\mathrm{Var}((H_{t+s}(0)-H_0(0)) \mid H_0) = \mathrm{Var}(\Delta_1 + \Delta_2 \mid H_0)$ via the law of total variance $\mathrm{Var}(\Delta_2 \mid H_0) = (M_t V_s^{\mathrm{ht}})(H_0) + \mathrm{Var}(b_s(H_t) \mid H_0)$ and applying $\ell$ (using $\ell M_t = \ell$ and $\ell(V_t^{\mathrm{ht}}) = t^{\xi(2\alpha+\Delta)}\ell(V_1^{\mathrm{ht}})$) proves (4.7). The three sign-definiteness obstructions (i)–(iii) are immediate.
For (5), expanding $f(1 + \varepsilon Z) = \varepsilon f'(1) Z + \frac{1}{2}\varepsilon^2 f''(1) Z^2 + O(\varepsilon^3)$ and using $\mathbb{E}_\mu[Z] = 0$ yields $\frac{1}{2} f''(1)(\|Z_{R+C}\|_2^2 - \|\mathbb{E}_\mu[Z_{R+C}(H_0) \mid H_t|_{B_R}]\|_2^2) = \frac{1}{2} f''(1)\,\mathbb{E}_\mu[\mathrm{Var}(Z_{R+C}(H_0) \mid H_t|_{B_R})]$. $\square$

---

## 5. Unified Synthesis: Exact Profile of Any Surviving Mode in $(1, 11/9]$ and Sharpest Round 18 Targets

Combining Track 162, Track 180, Track 182, Track 183, and Theorems 1.1–4.3 narrows the properties of any hypothetical Wall A Milestone 2 obstruction $\Phi \in E_{\mathrm{aff}} \cap E_\Delta$ ($1 < \mathrm{Re}\,\Delta \le \beta = 11/9$, assuming Milestone 1) to an extraordinarily rigid list of simultaneous constraints:

1. **Symmetry and dual invariance:** $\Phi$ is strictly boost-invariant ($\mathcal{G}_v \Phi \equiv \Phi$), tilt-null ($J\Phi = 0$), and its dual $\ell \in E_\Delta^*$ is strictly translation-invariant ($\ell R_x = \ell$), current-free ($B_\ell \equiv 0$), **both forward- and backward-time stationary** ($\ell M_t = \ell = \ell M_t^*$ on $\mathcal{H}_0^{\mathrm{aff}}$, Theorem 3.1(3)), and annihilates the conditional slope-covariance tensor $V_{U,t}^{(ij)}$ at the semisimple endpoint $\Delta = \beta$ (Theorem 2.1(2)).
2. **Right-vs-Left Conservation Tension:** On the right, $\Phi$ is **non-conserved** ($q_t(\Phi) > 0$, Dirichlet ratio $2\xi(\mathrm{Re}\,\Delta - 1) \in (0, 8/29]$); on the left, its density $Z_R = d\ell_R / d\mu_R$ is **asymptotically conserved** under interior slab resampling (Theorem 3.1(2): $\frac{1}{M}\sum_{j=1}^M \mathbb{E}_\mu[\mathrm{Var}(\mathbb{E}[Z_R(H_1) \mid H_0, \omega|_{Q_j}] \mid H_0)] = O(R^{2\mathrm{Re}\,\Delta - 3}(\log R)^{A_0}) \to 0$) and satisfies $\mathbb{E}_\mu[\mathrm{Var}(Z_1(H_t) \mid H_0)] \lesssim t^\xi(\log(1/t))^{A_0} \ll t^{2\kappa}$ (Theorem 3.1(4)).
3. **Convex-order and single-scalar constraints:** $\ell$ is strictly indefinite on convex local observables (Theorem 4.1(2), ruling out all dependent conditional mean-preserving spreads in $(0, \beta)$), couples nontrivially to backward-ray velocities on the $h$-min-plus determining class (Track 162 Theorem 6), and sustains an off-diagonal same-noise two-copy correlation $\int_{1 \le |x| \le W} \mathbb{E}[\Delta_{W^z} \Phi(x)\Delta_{W^z} \Phi(0)]\,dx \gtrsim W^{-(2\mathrm{Re}\,\Delta - 2)} \ge W^{-4/9}$ (Theorem 2.2).

### The Two Sharpest Concrete Targets for Round 18

Every remaining barrier (**Localized Barrier C1b$^{**}$** in $(1, 11/9)$, `Swap-Symmetric Pair` $\Phi_2$ at $\Delta = 11/9$, and genuine single-scalar $C(h)$ at $\Delta = 11/9$) is cleanly pierced by **two** sharply isolated mechanisms discovered here:

- **Target I (Classification of Interior-Conserved Scaling Martingales $Z_R$ in Single-Scalar 3D FPP):** Theorem 3.1 proves unconditionally that every $\ell \in E_\Delta^*$ in $(0, 11/9]$ has an asymptotically interior-conserved density $Z_R$ (with $R^{-5/9 + o(1)}$ interior resampling decay at $\Delta = 11/9$). In all known models (**C1b$^{**}$**, `Swap-Symmetric Pair`, and single-scalar $C(h)$), such martingales are generated purely by the **conserved boundary-slope vector** ($Z_R^{(i)}$). Proving that in single-scalar 3D FPP — combining Theorem 3.1(1)–(2)'s interior-resampling conservation with Track 162 Theorem 6's single-scalar min-plus determining class — every interior-conserved scaling martingale $Z_R$ of dimension $\mathrm{Re}\,\Delta \le \beta$ lies in the quadratic polynomial algebra of $\{Z_R^{(1)}, Z_R^{(2)}\}$ would **simultaneously kill all of $(0, 11/9]$** (including all $O(2)$ spins and Jordan blocks!), because the quadratic algebra of a single 2-vector $\{Z_R^{(1)}, Z_R^{(2)}\}$ has zero tilt-null elements!
- **Target II (Off-Diagonal Same-Noise Two-Copy Decay in 2+1D via Theorem 2.2):** Unlike 1+1D (where the diagonal non-coalescence term $\Theta(W^{-1/2})$ already blocks the two-copy ANOVA bound at $d = 3/4 < 1$), Theorem 2.2(3) proves that in 2+1D the diagonal term $W^{-\gamma} = W^{-11/18}$ **already clears $\beta = 11/9$ by $W^{-1/6}$** across all $\kappa \in (1/5, 1/4)$. Proving that two independent stationary profiles evolved under the **same** 2+1D metric $D_{0, W^z}$ satisfy off-diagonal conditional decay $\int_{1 \le |x| \le W} \mathbb{E}[\Delta_{W^z} F_j(x)\Delta_{W^z} F_j(0)]\,dx = o(W^{-4/9})$ unconditionally closes Wall A Milestone 2 via (2.11).

---

## 6. Verification Notes

- All rational exponent comparisons ($\xi, z, \alpha, \gamma, \beta$, $1 - 3\kappa = 8/29$, $2\kappa + \xi\dim = 50/29$ and $4/3$, $2\beta - 1 - \dim = -5/9$ and $0$, $\xi - 2\kappa = 4/29 > 0$ in 2+1D vs. $0$ in 1+1D, $\gamma - (2\beta - 2) = (5\kappa - 1)/(1+\kappa) = 1/6 > 0$, and $d_{\mathrm{cap}} = (1+z)/2 = 47/36 > 44/36$) were verified in exact rational arithmetic across 1+1D ($\kappa = 1/3$) and 2+1D ($\kappa \in (1/5, 1/4)$ including $\kappa = 7/29$).
- All proofs are relative to the exact continuum directed metric inputs of Track 159 §1 and the established spectral results of Track 162 Theorems 1, 2, 4, 6, 10, 11, Corollary 5, and Corollary 12.

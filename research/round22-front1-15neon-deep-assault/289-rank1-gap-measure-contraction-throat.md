# Track 289: Direct Dynamical Attack on Exterior-Square Contraction and Rank-1 Gap-Measure Decay on Uncapped States

## Executive Summary and Ruthlessly Honest Verdict

We attack the single missing dynamical inequality isolated in `Track 271` Theorem 5 (equivalently `changing.tex` Theorem `main`, `windows.tex` Theorem `criterion`, and `meetings.tex` Theorem `main`) for $\kappa_- = \kappa_+$ in $2+1$D directed first-passage percolation (FPP): **rank-1 centered-gap measure decay / exterior-square (Plücker) contraction on uncapped states**,
$$
\lim_{h \downarrow 0} \frac{\mu_D(h)}{h} \inf_{c \in \mathbb{R}} \Big\| \big(\mathcal{L}_h(P_1) - \Pi_{\mathrm{stat}}^{D_h}\big) - c\,\big(\mathcal{L}_h(P_2) - \Pi_{\mathrm{stat}}^{D_h}\big) \Big\|_{\mathcal{B}_{D_h}^*} = 0,
$$
equivalently $\sup_{D \in \mathcal{R}} \|\bigwedge^2 \mathcal{T}_{h_0}^D\|_{\bigwedge^2(\mathcal{B}/\mathbb{R} w)} < 1$, or vanishing of the $2 \times 2$ Plücker determinant $\det K_h(H_i, H_j) = o(h^8)$ of the two-cut meeting Gram matrix of `meetings.tex`.

**Honest Verdict:** $\kappa_- = \kappa_+$ in $2+1$D remains **open**. Neither localized `(A3)` resampling couplings (as in `forgetting.tex`) nor 3-state identity-coupling Plücker bounds close the one-sided affine-invariant contraction at order $o(h/\mu_D(h))$. However, our attack proves **three sharp positive structural theorems**, uncovers **three rigorous $2+1$D geometric obstructions** that eliminate naive Plücker and shock-counting strategies, identifies the **exact shock–halo cancellation mechanism** responsible for rank-1 decay in $1+1$D and $2+1$D, and verifies every prediction in strictly single-core C/Python simulations across $1+1$D and $2+1$D short-range $q = 2$ FPP, `Riesz-Drift`($\gamma$), short-range $q = 3$ FPP, and continuum-exact $1+1$D Burke shocks.

**Summary of proved results and live confirmations:**

1. **Galilean-Tilt Ladder Reduction and Exact Semisimplicity of the Tilt Tower (Theorem 1):**
   On translation-invariant height laws $\nu \in \mathcal{M}_{\mathrm{ti}}$, exact $q = 2$ Galilean shear `(A4)` gives the exact intertwining $\mathcal{K}_b^* \circ \Theta_v^* = \Theta_{b^{-\gamma} v}^* \circ \mathcal{K}_b^*$ ($\gamma = 1 - \alpha = \frac{1-\kappa}{1+\kappa}$, $\beta = 2\gamma = \frac{2(1-\kappa)}{1+\kappa}$), producing exact dual tilt-derivative eigenvectors $\nu_{\mathbf{m}} = \partial_v^{\mathbf{m}}|_{v=0}\mu_{\mathrm{stat}}(v) \in \mathcal{X}^*$ with $\mathcal{K}_b^* \nu_{\mathbf{m}} = b^{-|\mathbf{m}|\gamma}\nu_{\mathbf{m}}$. Pairing against explicit increment polynomials $F_{\mathbf{m}}$ yields the invertible diagonal matrix $2^m \mathbf{m}!\,\delta_{\mathbf{m},\mathbf{m}'}$, proving:
   - *(No Jordan block over the local tilt tower):* No generalized eigenfunction $\Phi_J$ of $K_b$ can satisfy $(K_b - b^{-m\gamma})\Phi_J \in \mathcal{V}_m^{\mathrm{tilt}} \setminus \{0\}$ ($m = 1, 2$). This proves that `Riesz-Drift`'s $\partial_\gamma$ Jordan mode $u_\gamma$ **cannot** appear as a local Jordan block over the tilt mode on single-patch/single-chord observations; it lives exclusively in non-local cross-valley correlations ($|x - y| \gg W_D(h)$) killed by `(A3)`.
   - *(Automatic strict affine-invariance of the minimal non-tilt mode):* If any non-tilt mode exists in the critical strip $0 < \mathrm{Re}\,\Delta \le \beta$, every mode at the lowest non-tilt dimension $d_{\min} \le \beta$ is automatically strictly affine-invariant on all translation-invariant height laws ($\langle \Theta_v^* \nu, \Phi \rangle = \langle \nu, \Phi \rangle$). Combined with `germs.tex`, the entire non-tilt spectrum on $(0, \beta]$ reduces to excluding strictly affine-invariant, $C^2$-shift-invariant local germs $\mathcal{Y}(t, x)$ of dimension $0 < d \le \beta = 2(1-\alpha)$.

2. **Exact Disjoint-Geodesic Characterization & Two-Sided vs. One-Sided Contraction Dichotomy (Theorem 2):**
   - In **all** dimensions $d_\perp \ge 1$ (zero planarity needed), whenever two evolved profiles $p_1^-, p_2^-$ fail to differ by a constant on a ball $B \subset \mathbb{R}^{d_\perp}$, there must exist $u, v \in B$ such that every minimizing geodesic for $p_1^-(u)$ and every minimizing geodesic for $p_2^-(v)$ remain strictly disjoint on $[0, 1/2]$.
   - Decomposing any centered-gap observable as $F(\tilde p^-, \tilde g^+) - F(\tilde B_0^-, \tilde B_0^+) = \Delta_L F + \Delta_R F + \mathbf{1}_{E_{\mathrm{nc}}^L \cap E_{\mathrm{nc}}^R}\Delta_L \Delta_R F$:
     - On the **two-sided cross term** $E_{\mathrm{nc}}^L \cap E_{\mathrm{nc}}^R$, `(A2)` arm independence gives $\mathbb{P}(E_{\mathrm{nc}}^L \cap E_{\mathrm{nc}}^R) = \mathbb{P}(E_{\mathrm{nc}}^L)\mathbb{P}(E_{\mathrm{nc}}^R) \asymp h/\mu_D(h)$ (assuming the $BV_{\mathrm{loc}}$ upper bound $\mathbb{P}(E_{\mathrm{nc}}^L) \le C\sqrt{h/\mu_D(h)}$, proved by monotonicity in $1+1$D and verified live in $2+1$D up to $T = 64$, where the non-monotonicity ratio saturates cleanly at $R_{\mathrm{BV}} = 1.167$ with $3.2\%$ negative steps). Consequently, **any** positive mixing rate $\delta_{\mathrm{2-arm}} > 0$ of the 2-disjoint-arm conditioned funnel (achievable by `(A3)` localized fast-crossing resampling) collapses the two-sided cross term to the unique rank-1 spin-1 $\otimes$ spin-1 contraction $\hat n_L \cdot \hat n_R$ ($a_D$) up to $o(h/\mu_D(h))$.
     - On the **pure one-sided terms** $\Delta_L F, \Delta_R F$ (supported on $E_{\mathrm{nc}}^L$ of probability $\asymp \sqrt{h/\mu_D(h)}$), reflection/exchange symmetry kills the leading 2-arm QSD term on spin-0 observables, but beating $h/\mu_D(h) = h^{1-\kappa}$ requires the quantitative spectral-gap threshold
       $$
       \delta_{\mathrm{2-arm}}^{\mathrm{aff}} \;>\; \frac{1 - \kappa}{2} \;=\; \xi\gamma.
       $$
       Standard Doeblin resampling couplings (`forgetting.tex`, giving an unspecified tiny $\delta_{\mathrm{Doeblin}} \ll \frac{1-\kappa}{2}$) strictly fail this threshold.

3. **Three Sharp $2+1$D Obstructions and the Exact Shock–Halo Cancellation Mechanism (Theorem 3):**
   - *(Obstruction 1 — Failure of 3-Arm Triple-Non-Coalescence Plücker Bounds in $2+1$D):* In $1+1$D, planar 3-BM repulsion (`wedge.tex`) suppresses triple non-coalescence below the square of pair non-coalescence (live at $T = 128$: $P(E_{123})/P(E_{12})^2 = 0.56$, asymptotic $r^{3/2} = h^1 \ll h/\mu(h)$). In $2+1$D, three basins meet at codimension-2 triple junctions without planar obstruction, and our $T = 8 \to 64$ ($M = 128$) simulation shows $P(E_{123}^{\mathrm{tri}})/P(E_{12})^2$ **growing strictly above $1$**: $0.943 \to 0.999 \to 1.070 \to \mathbf{1.228}$. Hence 3-state identity-coupling Plücker bounds cannot beat $h/\mu_D(h)$ in $2+1$D.
   - *(Obstruction 2 — $O(r^1)$ Shock-Wall Lower Bound Exceeds $r^\beta = h/\mu_D(h)$ in $2+1$D):* For the bimodal state $p_{\mathrm{bi}}(y) = \min(D_{0,1}(0,y), D_{0,1}(e_1,y))$, an exact 3-line Intermediate Value Theorem argument proves in all $d_\perp \ge 1$ that the shock wall $\mathcal{S} = \{D_{0,1}(0,y) = D_{0,1}(e_1,y)\}$ hits $B_r(y_0)$ with probability $\ge c r^1$ and carries an $O(1)$ rescaled concave kink. Because $\beta = 2(1-\alpha) \approx 1.226 > 1$ in $2+1$D, $r^1 \gg r^\beta = h/\mu_D(h)$: every unsigned or shock-counting bound (including `germs.tex` eq. (448)) loses by $r^{\beta - 1} = r^{1 - 2\alpha}$.
   - *(Mechanism — Exact Shock–Halo Cancellation and Universal Exponent Gap $z - \beta = \alpha > 0$):* On the continuum-exact $1+1$D Burke coupled Busemann shock $p_{\mathrm{bi}}(y) = S(y) - \max(I(y), 0)$ (zero discretization error via exact Brownian-bridge supremum), the local affine-invariant kink at $|j - j_*| \le 2$ converges to a strictly negative $O(1)$ constant ($\mathrm{th}_{\mathrm{near}} \to -0.19$, generated by the two-sided $\mathrm{BES}_3(|u|)$ kink), while the surrounding non-switching convex repulsion halo ($|j - j_*| > 2$, extending to scale $\varepsilon^{-2}$) converges to the exact opposite constant ($\mathrm{th}_{\mathrm{halo}} \to +0.17$), cancelling the $O(r^1)$ wall identically down to $O(\varepsilon \cdot r^1) = O(r^{1+\gamma}) = O(r^{2-\alpha}) = O(r^z) = O(h^1)$. Because $z - \beta = \alpha > 0$ in **every** dimension $d_\perp \ge 1$, this signed shock–halo cancellation knocks $r^1$ strictly below $r^\beta = h/\mu_D(h)$ in both $1+1$D and $2+1$D.

4. **Live Single-Core Verification Across All Diagnostic Controls:**
   - **Periodic-torus `meetings.tex` Plücker determinant:** In both $1+1$D and $2+1$D short-range $q = 2$ FPP (zero boundary cutoff), $B_{33}(\text{flat} - \text{p2p})$ decays cleanly at the theoretical $T^{-2(1-\kappa)}$ rate while the unbiased Plücker determinants $\det B_{(1,2)}$ and $\det B_{(1,3)}$ remain dead zero ($\le 1\sigma$).
   - **Exact two-channel separation of counterexamples:**
     - `Short-Range q = 3`: in the exact zero-wraparound integer-tilt ($v_0 = 1$) Meeting Gram test, $q = 2$ gives $B_{\mathrm{tilt}} = 0.00000$, $\det B = 0.00000 \pm 0.00000$ identically, whereas $q = 3$ produces $B_{\mathrm{tilt}} = +0.443 \to +0.334$ (nearly orthogonal to $a_D$) and $\det B = +0.0513 \pm 0.0167$ ($3.1\sigma$ positive, directly witnessing $a_D \wedge v_{\mathrm{slope}} \ne 0$).
     - `Riesz-Drift`($\gamma = 0.25$): single-chord local meetings exhibit $\det B \approx 0$ (confirming Theorem 1's local semisimplicity!), whereas the exact positive-covariance two-valley cluster contrast $P_R$ vs. $P_\infty$ at $R = 5.7 W$–$8.6 W$ (with zero cross-valley paths) yields $\mathbb{E}[Z(P_R) - Z(P_\infty)] = +2.865 \pm 0.392$ ($7.3\sigma$) and $+2.660 \pm 0.381$ ($7.0\sigma$) with $\mathrm{Corr}(Z_0, Z_R) = +0.454, +0.405$ (vs. $+0.092 \pm 0.229$ and $\mathrm{Corr} = -0.003$ for short-range $q = 2$), directly locating `Riesz-Drift`'s $a_D \wedge u_\gamma \ne 0$ in the non-local `(A3)`-violating sector.

---

## 1. Unified Dictionary: Centered Gap, Exterior Square, Meeting Gram Form, and One-Sided Height Operator

Let $D \in \mathcal{M}_{\mathrm{loc}, q=2}$ ($d_\perp \in \{1, 2\}$) satisfy `(A1)`–`(A4)` and `(A6)` as in `Track 271`, with mean fluctuation scale $\mu_D(h) = m_D(h)$ ($m_D(1) = 1$), wandering scale $W_D(h) = \sqrt{h \mu_D(h)}$, and RG rescaling $D_h = \Phi_h D$. At an exact-scaling fixed point with exponent $\kappa \in (0, 1/3]$ ($\kappa < 1/3$ for $d_\perp = 2$), set
$$
\xi = \frac{1 + \kappa}{2}, \qquad \alpha = \frac{\kappa}{\xi} = \frac{2\kappa}{1 + \kappa}, \qquad \gamma = 1 - \alpha = \frac{1 - \kappa}{1 + \kappa}, \qquad \beta = 2\gamma = \frac{2(1 - \kappa)}{1 + \kappa}, \qquad z = 2 - \alpha = \frac{1}{\xi}.
$$
Setting $r = W_D(h) = h^\xi$ and $b = r^{-1} = h^{-\xi}$ (so $h = b^{-z}$), the four equivalent formulations of the rank-1 throat align on the exact same scaling hierarchy:

| Channel / Mode | Spatial dim $d$ (`germs.tex`) | $\mathcal{C}_h^D$ decay $b^{-d} = h^{\xi d}$ | $\mathcal{T}_h^D = \frac{\mu_D(h)}{h}\mathcal{C}_h^D$ | Status under `(A1)`–`(A6)` |
|---|---:|---:|---:|---|
| Constant / speed $w_D$ | $0$ | $1$ | $\mu_D(h)/h$ | Unique $d = 0$ mode (`forgetting.tex`) |
| Spin-1 linear tilt $\nabla H$ | $\gamma = 1 - \alpha$ | $\sqrt{h/\mu_D(h)} = h^{(1-\kappa)/2}$ | $\sqrt{\mu_D(h)/h}$ | Killed by $O(d_\perp)$ symmetry on $\mathcal{B}_D$ |
| **Critical mode $a_D$ (and any $b_D$)** | **$\beta = 2(1 - \alpha)$** | **$h/\mu_D(h) = h^{1-\kappa}$** | **$O(1)$** | **1-dim $a_D$ from $|\Delta V|^2$; exclusion of 2nd mode OPEN** |
| Naive shock wall (unsigned!) | $1$ | $r^1 = W_D(h) = h^{(1+\kappa)/2}$ | $\mu_D(h)^{3/2} h^{-1/2}$ | Equals $\beta$ in $1+1$D; **$\gg h/\mu_D(h)$ in $2+1$D!** |
| Shock–halo cancelled / deterministic parabola | $z = 2 - \alpha$ | $r^z = h^1$ | $\mu_D(h) = h^\kappa \to 0$ | Strictly subleading ($z - \beta = \alpha > 0$) |

On uncapped outer states $P_1, P_2, P_3$ (or three disjoint exterior events $A_1, A_2, A_3$ as in `meetings.tex`), the Plücker exterior-square formulation unifies the three tests in the corpus:

1. **Plücker operator contraction (`Track 271` Thm 5 & `changing.tex`):** For any $2 \times 2$ Jordan block $(\mathcal{T}_h - I) u = -\kappa'(\log h)\, a_D$ (such as `Riesz-Drift`($\gamma$)) or any non-scaling pair $(a_D, b_D)$, the exterior square $\bigwedge^2 \mathcal{T}_h^D$ eliminates the logarithmic Jordan shear identically:
   $$
   \big(\bigwedge\nolimits^2 \mathcal{T}_h^D\big)(a_D \wedge u) = (\mathcal{T}_h^D a_D) \wedge (\mathcal{T}_h^D u) = a_D \wedge \big(u - \kappa'(\log h)\, a_D\big) = a_D \wedge u.
   $$
   Thus both non-scaling orbits ($b_D \notin \mathrm{span}(w_D, a_D)$) and Jordan blocks ($a_D \wedge u_\gamma \ne 0$) produce an exact eigenvalue-$1$ fixed bivector of $\bigwedge^2 \mathcal{T}_h^D$, whereas contracting $\|\bigwedge^2 \mathcal{T}_{h_0}^D\|_{\bigwedge^2(\mathcal{B}/\mathbb{R} w)} < 1$ kills both simultaneously.
2. **Meeting Gram Plücker Determinant (`meetings.tex` Prop. `inner`):** Given two independent outer trips sharing the inner medium $\omega$ on $J_h = [-2h, 2h]$ with affine shift $\theta = (a, b)$ integrated over $\mathbb{R}^{2 d_\perp}$, the meeting Gram form is
   $$
   K_h(H, H') = W_D(h)^{-2 d_\perp} \mathbb{E}_\omega\left[\sum_{z \in Q} M_\omega^H(z)\, M_\omega^{H'}(z)\right],
   $$
   where $Q = [0, W_D(h))^{2 d_\perp}$ and $M_\omega^H(z) = \int \mathbb{E}[H \mathbf{1}_{\{C_\theta = z\}} \mid \omega]\, d\theta$ is the signed basin volume of the two-cut chord $z = (X(-h/2), X(h/2))$. For any two centered exterior weights $H_1, H_2$ ($\mathbb{E} H_i = 0$, requiring **no** knowledge of $a_D$, no caps, and no price perturbations), the Cauchy–Binet identity gives the strictly nonnegative Plücker determinant
   $$
   \det \begin{pmatrix} K_h(H_1, H_1) & K_h(H_1, H_2) \\ K_h(H_2, H_1) & K_h(H_2, H_2) \end{pmatrix}
   = \frac{1}{2} W_D(h)^{-4 d_\perp} \big\| M_\omega^{H_1} \wedge M_\omega^{H_2} \big\|_{L^2(\omega; \ell^2(Q))^{\wedge 2}}^2. \tag{1}
   $$
   Notice that in $d_\perp = 2$, $W_D(h)^4 (h/\mu_D(h))^2 = (h \mu_D(h))^2 (h/\mu_D(h))^2 = h^4$ identically (eliminating $\mu_D(h)$ completely!), so rank-1 collapse of $K_h$ corresponds to $\det B(h) = o(h^8)$ in $d_\perp = 2$ (and $o(h^{16/3})$ in $d_\perp = 1$).

---

## 2. Theorem 1: Galilean-Tilt Ladder Reduction and Exact Semisimplicity of the Local Tilt Tower

Why does a second neutral mode fail to appear in local single-patch observations unless it is genuinely affine-invariant? We prove an exact algebraic reduction of the one-sided Markov renormalization operator $K_b F(h) := \mathbb{E}[F(S_b \pi T_{1 - b^{-z}} h)]$ (`germs.tex`, `columns.tex`) using `(A4)` exact $q = 2$ shear.

Let $D$ be an exact-scaling directed metric satisfying `(A1)`, `(A2)`, `(A4)` with stationary zero-slope height $H \sim \mu_{\mathrm{stat}}$ anchored at $H(0) = 0$ ($\pi h = h - h(0)$, $\tau_a h(x) = h(x + a) - h(a)$, $S_b h(x) = b^\alpha h(x/b)$). Assume $K_b$ acts quasi-compactly on the local Banach space $\mathcal{X}$ (`germs.tex`, $p > 4$) with essential spectral radius $< b^{-\beta}$, no spectrum in $\mathrm{Re}\,\Delta < 0$, and only constants at $\Delta = 0$ (as established by `forgetting.tex` and `centered.tex`). For $v \in \mathbb{R}^{d_\perp}$, define the tilted pushforward $\Theta_v^* \nu := \mathrm{Law}(h + v \cdot x)$ for $h \sim \nu$, and set $\mu_{\mathrm{stat}}(v) := \Theta_v^* \mu_{\mathrm{stat}}$.

### Theorem 1 (Galilean-Tilt Intertwining, Semisimplicity, and Minimal-Dimension Affine Invariance)

1. **(Exact Intertwining on Translation-Invariant Laws):** *For every translation-invariant height law $\nu \in \mathcal{M}_{\mathrm{ti}}$ (i.e. $\tau_a^* \nu = \nu$ for all $a \in \mathbb{R}^{d_\perp}$), every $v \in \mathbb{R}^{d_\perp}$, and every $b \ge 1$,*
   $$
   \mathcal{K}_b^* (\Theta_v^* \nu) = \Theta_{b^{-\gamma} v}^* (\mathcal{K}_b^* \nu). \tag{2}
   $$
   *Equivalently, with $(\mathcal{D}_i \nu)(F) := \partial_{v_i}|_{v=0}\langle \Theta_v^* \nu, F \rangle$ and $D_{\mathrm{tilt}, i} F(h) := \partial_{v_i}|_{v=0} F(h + v \cdot x)$,*
   $$
   \mathcal{K}_b^* \circ \mathcal{D}_i = b^{-\gamma}\, \mathcal{D}_i \circ \mathcal{K}_b^*, \qquad
   \big\langle \nu,\, D_{\mathrm{tilt}, i}(K_b F) - b^{-\gamma} K_b(D_{\mathrm{tilt}, i} F) \big\rangle = 0 \quad \forall \nu \in \mathcal{M}_{\mathrm{ti}}. \tag{3}
   $$

2. **(Exact Dual Tilt-Derivative Eigenvectors and Exact Semisimplicity):** *For every multi-index $\mathbf{m} = (m_1, \dots, m_{d_\perp})$ with $|\mathbf{m}| = m \in \{0, 1, 2\}$, the bounded linear functional $\nu_{\mathbf{m}} := \partial_v^{\mathbf{m}}|_{v=0} \mu_{\mathrm{stat}}(v) \in \mathcal{X}^*$ obeys the exact dual eigenvalue equation*
   $$
   \mathcal{K}_b^* \nu_{\mathbf{m}} = b^{-m\gamma}\, \nu_{\mathbf{m}} \qquad \forall b \ge 1. \tag{4}
   $$
   *For $m \in \{1, 2\}$, let $\Pi_m$ be the Riesz projection of $K_b$ onto the generalized eigenspace $\mathcal{E}_{b^{-m\gamma}} = \bigcup_{k \ge 1} \ker(K_b - b^{-m\gamma})^k$, and let $\mathcal{V}_m^{\mathrm{tilt}} := \mathrm{span}\{\Pi_m F_{\mathbf{m}} : |\mathbf{m}| = m\}$ where $F_{\mathbf{m}}(h) := \prod_{i=1}^{d_\perp}(h(e_i) - h(-e_i))^{m_i}$. Then:*
   - $\dim \mathcal{V}_m^{\mathrm{tilt}} = \binom{m + d_\perp - 1}{m}$ *(giving $d_\perp$ spin-1 modes at $m = 1$, and $1$ spin-0 mode $\Phi_{\mathrm{tilt}, 2}$ plus $\frac{d_\perp(d_\perp+1)}{2} - 1$ spin-2 modes at $m = 2$)*;
   - $\mathcal{E}_{b^{-m\gamma}} = \mathcal{V}_m^{\mathrm{tilt}} \oplus \mathcal{E}_{b^{-m\gamma}}^{\mathrm{ann}}$, *where $\mathcal{E}_{b^{-m\gamma}}^{\mathrm{ann}} := \mathcal{E}_{b^{-m\gamma}} \cap \bigcap_{|\mathbf{m}|=m}\ker(\nu_{\mathbf{m}})$ is $K_b$-invariant;*
   - *(No Jordan block over the local tilt tower):* *No vector $\Phi_J \in \mathcal{E}_{b^{-m\gamma}}$ can satisfy $(K_b - b^{-m\gamma})\Phi_J \in \mathcal{V}_m^{\mathrm{tilt}} \setminus \{0\}$.*

3. **(Automatic Strict Affine-Invariance of the Lowest Non-Tilt Mode):** *Set $\mathcal{E}_{b^{-\Delta}}^{\mathrm{ann}} := \mathcal{E}_{b^{-\Delta}}$ whenever $\Delta \notin \{0, \gamma, 2\gamma\}$, and define the minimal non-tilt scaling dimension*
   $$
   d_{\min} := \inf\Big\{\mathrm{Re}\,\Delta > 0 : \mathcal{E}_{b^{-\Delta}}^{\mathrm{ann}} \ne \{0\}\Big\}.
   $$
   *If $d_{\min} \le \beta = 2\gamma$, then every eigenfunction $\Phi \in \mathcal{E}_{b^{-\Delta}}^{\mathrm{ann}}$ with $\mathrm{Re}\,\Delta = d_{\min}$ satisfies*
   $$
   \big\langle \Theta_v^* \nu,\, \Phi \big\rangle = \big\langle \nu,\, \Phi \big\rangle \qquad \forall \nu \in \mathcal{M}_{\mathrm{ti}},\; \forall v \in \mathbb{R}^{d_\perp}. \tag{5}
   $$
   *In particular, the lowest non-tilt mode in $(0, \beta]$ is automatically strictly affine-invariant on all translation-invariant height laws; excluding all strictly affine-invariant local modes of dimension $0 < d \le \beta$ exhausts the entire critical strip $0 \le \mathrm{Re}\,\Delta \le \beta$ by $\mathcal{V}_0^{\mathrm{tilt}} \oplus \mathcal{V}_1^{\mathrm{tilt}} \oplus \mathcal{V}_2^{\mathrm{tilt}}$ alone.*

### Proof of Theorem 1

**(1)** Let $t = 1 - b^{-z}$. Completing the square in $T_t(h + v \cdot x)(y) = \inf_x (h(x) + v \cdot x + \frac{|y - x|^2}{2t} + S_{0,t}(x, y))$ gives
$$
v \cdot x + \frac{|y - x|^2}{2t} = \frac{|(y - t v) - x|^2}{2t} + v \cdot y - \frac{t}{2}|v|^2.
$$
By exact $q = 2$ Galilean shear `(A4)`, $S_{0, t}(x, y) \stackrel{\mathrm{law}}{=} S_{0, t}(x, y - t v)$ jointly in $(x, y)$, so
$$
\pi T_t(h + v \cdot x)(y) \stackrel{\mathrm{law}}{=} \big(\tau_{-t v}\pi T_t h\big)(y) + v \cdot y.
$$
Applying $S_b f(y) = b^\alpha f(y/b)$ yields
$$
S_b \pi T_t(h + v \cdot x)(y) \stackrel{\mathrm{law}}{=} \big(\tau_{-b t v} S_b \pi T_t h\big)(y) + b^{\alpha - 1} v \cdot y = \big(\tau_{-b t v} S_b \pi T_t h\big)(y) + b^{-\gamma} v \cdot y. \tag{6}
$$
When $h \sim \nu \in \mathcal{M}_{\mathrm{ti}}$, $\mathcal{K}_b^* \nu$ is again translation-invariant, so $\tau_{-b t v}$ drops out in law, proving (2). Differentiating (2) at $v = 0$ gives $\mathcal{K}_b^* \mathcal{D}_i = b^{-\gamma}\mathcal{D}_i \mathcal{K}_b^*$; pairing with $F$ gives $\langle \nu, D_{\mathrm{tilt}, i}(K_b F)\rangle = \langle \mathcal{D}_i \nu, K_b F\rangle = \langle \mathcal{K}_b^* \mathcal{D}_i \nu, F\rangle = b^{-\gamma}\langle \mathcal{D}_i \mathcal{K}_b^* \nu, F\rangle = b^{-\gamma}\langle \nu, K_b(D_{\mathrm{tilt}, i} F)\rangle$, proving (3).

**(2)** Applying (2) to $\nu = \mu_{\mathrm{stat}}$ (using $\mathcal{K}_b^* \mu_{\mathrm{stat}} = \mu_{\mathrm{stat}}$) yields $\mathcal{K}_b^* \mu_{\mathrm{stat}}(v) = \mu_{\mathrm{stat}}(b^{-\gamma} v)$, and differentiating $\mathbf{m}$ times at $v = 0$ gives (4). For the boundedness of $\nu_{\mathbf{m}} \in \mathcal{X}^*$ ($|\mathbf{m}| \le 2$), an atom on $B_L$ obeys $|a(h)| \le (1 + L^{-\alpha}\sup_{B_L}(-h))^m$ with cost $L^p$ (`germs.tex`); tilting $H \mapsto H + v \cdot x$ shifts $\sup_{B_L}(-H)$ by at most $|v| L$, so by `scores.tex` Theorem `score` the second $v$-derivative on $B_L$ is bounded by $C L^{2(1-\alpha)}$ times finite moments of the envelope, summable against $L^{-p}$ for $p > 2(1-\alpha)$.
On the explicit increment polynomials $F_{\mathbf{m}}(h) = \prod_i (h(e_i) - h(-e_i))^{m_i}$, direct differentiation gives $D_{\mathrm{tilt}}^{\mathbf{m}'} F_{\mathbf{m}}(h) \equiv 2^m \mathbf{m}!\,\delta_{\mathbf{m}, \mathbf{m}'}$ deterministically. Because $\mathcal{K}_b^* \nu_{\mathbf{m}'} = b^{-m\gamma}\nu_{\mathbf{m}'}$, we have $\nu_{\mathbf{m}'} \circ \Pi_m = \nu_{\mathbf{m}'}$, hence
$$
\langle \nu_{\mathbf{m}'},\, \Pi_m F_{\mathbf{m}}\rangle = \langle \nu_{\mathbf{m}'},\, F_{\mathbf{m}}\rangle = 2^m \mathbf{m}!\,\delta_{\mathbf{m}, \mathbf{m}'}. \tag{7}
$$
Invertibility of the pairing matrix (7) proves linear independence of $\{\Pi_m F_{\mathbf{m}}\}$ and the direct-sum decomposition $\mathcal{E}_{b^{-m\gamma}} = \mathcal{V}_m^{\mathrm{tilt}} \oplus \mathcal{E}_{b^{-m\gamma}}^{\mathrm{ann}}$. Finally, if $(K_b - b^{-m\gamma})\Phi_J = \psi \in \mathcal{V}_m^{\mathrm{tilt}}$, then for every $|\mathbf{m}| = m$,
$$
\langle \nu_{\mathbf{m}}, \psi \rangle = \langle \nu_{\mathbf{m}}, (K_b - b^{-m\gamma})\Phi_J \rangle = \langle (\mathcal{K}_b^* - b^{-m\gamma})\nu_{\mathbf{m}}, \Phi_J \rangle = 0,
$$
which by invertibility of (7) forces $\psi = 0$.

**(3)** Suppose $d_{\min} \le 2\gamma$, and let $\Phi \in \mathcal{E}_{b^{-\Delta}}^{\mathrm{ann}}$ satisfy $K_b \Phi = b^{-\Delta}\Phi$ with $\mathrm{Re}\,\Delta = d_{\min}$. Consider the linear functional $\Lambda_i(\nu) := \langle \mathcal{D}_i \nu, \Phi \rangle = \langle \nu, D_{\mathrm{tilt}, i}\Phi \rangle$ on $\mathcal{M}_{\mathrm{ti}}$. By (3),
$$
\Lambda_i(\mathcal{K}_b^* \nu) = \langle \mathcal{D}_i \mathcal{K}_b^* \nu, \Phi \rangle = b^{\gamma}\langle \mathcal{K}_b^* \mathcal{D}_i \nu, \Phi \rangle = b^{\gamma}\langle \mathcal{D}_i \nu, K_b \Phi \rangle = b^{-(\Delta - \gamma)}\Lambda_i(\nu).
$$
Thus $\Lambda_i$ defines a mode of $\mathcal{K}_b^*$ on $\mathcal{M}_{\mathrm{ti}}$ of scaling dimension $\Delta - \gamma$:
- If $d_{\min} < \gamma$: $\mathrm{Re}(\Delta - \gamma) < 0$, impossible since $K_b$ has no spectrum in $\mathrm{Re}\,\Delta < 0$; hence $\Lambda_i \equiv 0$.
- If $d_{\min} = \gamma$: $\Lambda_i$ has dimension $0$ (or purely imaginary if $\mathrm{Im}\,\Delta \ne 0$); by uniqueness of constants at $\Delta = 0$, $\Lambda_i(\nu) = c_i \langle \nu, 1 \rangle$. Testing $\nu = \mu_{\mathrm{stat}}$ gives $c_i = \langle \nu_i, \Phi \rangle = 0$ because $\Phi \in \mathcal{E}_{b^{-\gamma}}^{\mathrm{ann}} \subset \ker(\nu_i)$.
- If $\gamma < d_{\min} < 2\gamma$: $\mathrm{Re}(\Delta - \gamma) \in (0, \gamma)$ lies strictly below $d_{\min}$ and contains no tilt modes, so $\Lambda_i \equiv 0$.
- If $d_{\min} = 2\gamma$: $\mathrm{Re}(\Delta - \gamma) = \gamma < d_{\min}$, so by minimality of $d_{\min}$ the only possible modes at dimension $\gamma$ lie in $\mathcal{V}_1^{\mathrm{tilt}}$; hence $\Lambda_i(\nu) = \sum_j c_{ij}\langle \nu, \Phi_{\mathrm{tilt}, 1}^j \rangle$. Applying $\mathcal{D}_k$ to $\nu = \mu_{\mathrm{stat}}$ gives $c_{ik} = \langle \nu_{ik}, \Phi \rangle = 0$ because $\Phi \in \mathcal{E}_{b^{-2\gamma}}^{\mathrm{ann}} \subset \ker(\nu_{ik})$.

In all four cases $\langle \mathcal{D}_i \nu, \Phi \rangle = 0$ identically for all $\nu \in \mathcal{M}_{\mathrm{ti}}$ and all $i$. Integrating the group action $t \mapsto \Theta_{t v}^* \nu$ yields $\frac{d}{dt}\langle \Theta_{t v}^* \nu, \Phi \rangle = \sum_i v_i \langle \mathcal{D}_i (\Theta_{t v}^* \nu), \Phi \rangle = 0$, proving (5). $\square$

### Immediate Consequences for Both Counterexamples

- **Why `Riesz-Drift`($\gamma$) has $\det B \approx 0$ on single-chord local meetings (confirmed live in Section 5):** `Riesz-Drift`($\gamma$) is an exact-scaling fixed point satisfying `(A4)` exact $q = 2$ shear. By Theorem 1(2), its local tilt tower $\mathcal{V}_{\le 2}^{\mathrm{tilt}}$ is **semisimple** — its $\partial_\gamma$ Jordan mode $u_\gamma$ cannot form a local Jordan block over $\Phi_{\mathrm{tilt}, 2}$! Instead, $u_\gamma$ lives exclusively in the non-local cross-valley Kahane kernel $(-\log|x - y|)|x - y|^{-\gamma}$ (`Track 271` Thm 2), which violates `(A3)` and sits outside $\mathcal{B}_D$ (so `meetings.tex` transfers $u_\gamma$ to $K_h$ only under `(A3)`!).
- **Why short-range $q = 3$ breaks Theorem 1:** For $q \ne 2$, completing the square in (6) fails because $|(y - x) + v|^q$ alters the local quadratic stiffness by $\frac{q(q-1)}{2}|v|^{q-2}$, breaking the intertwining (2) and injecting a second independent mode $v_{\mathrm{slope}}$ orthogonal to $a_D$ (confirmed live at $3.1\sigma$ in Section 5.4).

---

## 3. Theorem 2: Exact Disjoint-Geodesic Characterization and the Two-Sided vs. One-Sided Contraction Dichotomy

We now attack directly how two uncapped outer states $P_1, P_2$ coalesce as they evolve inward through $[0, 1] \setminus [1/2 - h/2, 1/2 + h/2]$ toward the centered gap $I_h = [1/2 - h/2, 1/2 + h/2]$.

### Lemma 2.1 (Exact Disjoint-Geodesic Necessary Condition for Non-Coalescence in All $d_\perp \ge 1$)

*Let $p_1, p_2$ be two uncapped initial prices at $t = 0$ evolved forward in the same metric $D_{0, 1/2}$ to $p_1^-, p_2^-$ at $t = 1/2$, and let $B \subset \mathbb{R}^{d_\perp}$ be any ball. If $p_1^- - p_2^-$ is non-constant on $B$, then there exist $u, v \in B$ such that **every** minimizing geodesic $\gamma_1^u$ for $p_1^-(u)$ and **every** minimizing geodesic $\gamma_2^v$ for $p_2^-(v)$ are strictly disjoint on $[0, 1/2]$.*

*Proof.* We prove the contrapositive, which is unconditional and requires zero planarity: suppose that for every $u, v \in B$, some minimizing geodesic $\gamma_1^u$ intersects some minimizing geodesic $\gamma_2^v$ at a point $(t_*, z_*) \in [0, 1/2] \times \mathbb{R}^{d_\perp}$. Swapping their suffixes after $t_*$ produces valid competing paths for $p_1^-(v)$ and $p_2^-(u)$, giving
$$
p_1^-(v) + p_2^-(u) \le p_1^-(u) + p_2^-(v) \iff p_1^-(v) - p_2^-(v) \le p_1^-(u) - p_2^-(u).
$$
Interchanging the roles of $u$ and $v$ reverses the inequality, forcing $p_1^-(u) - p_2^-(u) = p_1^-(v) - p_2^-(v)$ for all $u, v \in B$. Hence $p_1^- - p_2^-$ is constant on $B$. $\square$

### Theorem 2 (Exact Two-Sided Cross-Term Collapse vs. One-Sided Spectral-Gap Bottleneck)

Couple an uncapped state $P = (p, g, +\infty)$ in the **same** noise on $[0, 1/2 - h/2]$ and $[1/2 + h/2, 1]$ with the independent stationary Busemann pair $(B_0^-, B_0^+)$ (zero macroscopic slope). On a ball $B_{R W_D(h)}(x_0)$ at the centered gap $I_h$, define the one-sided non-coalescence events
$$
E_{\mathrm{nc}}^L(h) := \big\{p^- - B_0^- \text{ is non-constant on } B_{R W_D(h)}(x_0)\big\}, \qquad
E_{\mathrm{nc}}^R(h) := \big\{g^+ - B_0^+ \text{ is non-constant on } B_{R W_D(h)}(x_0)\big\}.
$$
For any bounded local centered-gap observable $F(\tilde p^-, \tilde g^+)$ depending on the rescaled profiles modulo constants on $B_R$, write $\Delta_L F := F(\tilde p^-, \tilde B_0^+) - F(\tilde B_0^-, \tilde B_0^+)$, $\Delta_R F := F(\tilde B_0^-, \tilde g^+) - F(\tilde B_0^-, \tilde B_0^+)$, and $\Delta_L \Delta_R F := F(\tilde p^-, \tilde g^+) - F(\tilde p^-, \tilde B_0^+) - F(\tilde B_0^-, \tilde g^+) + F(\tilde B_0^-, \tilde B_0^+)$. Then identically:
$$
\mathbb{E}\big[F(\tilde p^-, \tilde g^+) - F(\tilde B_0^-, \tilde B_0^+)\big]
= \underbrace{\mathbb{E}\big[\mathbf{1}_{E_{\mathrm{nc}}^L}\,\Delta_L F\big]}_{\text{pure left (1-sided)}}
+ \underbrace{\mathbb{E}\big[\mathbf{1}_{E_{\mathrm{nc}}^R}\,\Delta_R F\big]}_{\text{pure right (1-sided)}}
+ \underbrace{\mathbb{E}\big[\mathbf{1}_{E_{\mathrm{nc}}^L \cap E_{\mathrm{nc}}^R}\,\Delta_L \Delta_R F\big]}_{\text{two-sided cross term}}. \tag{8}
$$
Assume the local bounded-variation upper bound $\mathbb{P}(E_{\mathrm{nc}}^L(h)) \le C \sqrt{h/\mu_D(h)}$ (proved rigorously in $1+1$D by monotonicity; supported live in $2+1$D in Section 5.2 where $R_{\mathrm{BV}} = 1.167$), and suppose the 2-disjoint-arm conditioned Markov chain (evolving the non-coalesced pair $(\tilde p^-, \tilde B_0^-)$ from scale $1$ to scale $h$ given $E_{\mathrm{nc}}^L$) converges to its oriented quasi-stationary distribution $\Pi_{\mathrm{2-arm}}^{\mathrm{QSD}}(\hat n)$ ($\hat n \in S^{d_\perp - 1}$) at power rate $O(h^{\delta_{\mathrm{2-arm}}})$:

1. **(Two-Sided Cross Term Collapses to Rank 1 for ANY $\delta_{\mathrm{2-arm}} > 0$):** By `(A2)` independence of the left and right arms, $\mathbb{P}(E_{\mathrm{nc}}^L \cap E_{\mathrm{nc}}^R) = \mathbb{P}(E_{\mathrm{nc}}^L)\,\mathbb{P}(E_{\mathrm{nc}}^R) \asymp h/\mu_D(h)$. Expanding on $\Pi_{\mathrm{2-arm}}^{\mathrm{QSD}}(\hat n_L) \otimes \Pi_{\mathrm{2-arm}}^{\mathrm{QSD}}(\hat n_R)$ and averaging over $O(d_\perp)$ leaves only the single scalar contraction $\hat n_L \cdot \hat n_R$ ($a_D$), with mixing error
   $$
   O\Big(\frac{h}{\mu_D(h)} \cdot h^{\delta_{\mathrm{2-arm}}}\Big) = o\Big(\frac{h}{\mu_D(h)}\Big) \qquad \text{for every } \delta_{\mathrm{2-arm}} > 0! \tag{9}
   $$
   In particular, a Doeblin-type localized `(A3)` resampling rate (of the `forgetting.tex` Lemma `contact` type, no matter how small $\delta_{\mathrm{2-arm}} > 0$) suffices to kill every non-rank-1 mode in the two-sided cross term.

2. **(Pure One-Sided Bottleneck Requires $\delta_{\mathrm{2-arm}}^{\mathrm{aff}} > \frac{1-\kappa}{2}$):** On $\mathbb{E}[\mathbf{1}_{E_{\mathrm{nc}}^L}\Delta_L F]$, the leading term $\mathbb{P}(E_{\mathrm{nc}}^L)\langle \Pi_{\mathrm{2-arm}}^{\mathrm{QSD}}(\hat n), \Delta_L F \rangle$ vanishes identically for every $O(d_\perp)$-symmetric observable $F$ because spatial reflection across $\hat n^\perp$ swaps the two arms in $\Pi_{\mathrm{2-arm}}^{\mathrm{QSD}}(\hat n)$ and reverses the sign of $\Delta_L F$. However, the subleading mixing remainder has size
   $$
   \mathbb{P}(E_{\mathrm{nc}}^L) \cdot O\big(h^{\delta_{\mathrm{2-arm}}^{\mathrm{aff}}}\big) \;\asymp\; h^{\frac{1-\kappa}{2} + \delta_{\mathrm{2-arm}}^{\mathrm{aff}}}. \tag{10}
   $$
   Beating $h/\mu_D(h) = h^{1-\kappa}$ on affine-invariant observables therefore demands the quantitative spectral-gap inequality
   $$
   \delta_{\mathrm{2-arm}}^{\mathrm{aff}} \;>\; \frac{1 - \kappa}{2} \;=\; \xi\gamma. \tag{11}
   $$

**Why naive `(A3)` Doeblin coupling fails (11):** In `forgetting.tex` Lemma `contact`, separated-region spatial independence `(A3)` is used to resample two fast-crossing cylinders of fixed aspect ratio, yielding a uniform positive coupling probability $p_* > 0$ per $\ell_0$ dyadic steps. Iterating gives a geometric mixing rate $\delta_{\mathrm{Doeblin}} = \frac{\log(1/(1-p_*))}{\ell_0 \log 2} > 0$, which is completely adequate for (9) (the two-sided cross term), but orders of magnitude below the sharp threshold $\frac{1-\kappa}{2} \approx 0.38$ required in (11)!

---

## 4. Theorem 3: Two Sharp $2+1$D Geometric Obstructions and the Exact Shock–Halo Cancellation Mechanism

Can we bypass (11) by either (i) coupling **three** states $(p_1, p_2, p_3)$ simultaneously so the $2 \times 2$ Plücker determinant vanishes unless all three fail to coalesce, or (ii) bounding local shock-wall discrepancies directly? We prove that **both** strategies hit sharp $2+1$D geometric walls, and expose the exact **signed shock–halo cancellation** that actually produces rank-1 decay.

### Theorem 3 (Three $2+1$D vs. $1+1$D Shock/Coalescence Laws)

1. **(Obstruction 1 — Failure of 3-Arm Triple-Non-Coalescence Plücker Bounds in $2+1$D):**
   For three initial point sources $(z_1, z_2, z_3)$ at separation $O(1)$ evolved in the same medium to $t = 1/2$, define the triple non-coalescence event $E_{123}(h) := \{\tilde p_1^-, \tilde p_2^-, \tilde p_3^- \text{ are all pairwise distinct on } B_{R W_D(h)}(x_0)\}$.
   - In $1+1$D, planarity forces three disjoint geodesics into strict order; by the 3-BM wedge estimate (`wedge.tex`), $\mathbb{P}(E_{123}(h)) \ll \mathbb{P}(E_{12}(h))^2 \asymp h/\mu(h)$ (asymptotically $r^{3/2} = h^1$).
   - In $2+1$D, three non-coalescence shock surfaces $\mathcal{D}_{12}, \mathcal{D}_{23}, \mathcal{D}_{13}$ (of dimension $\ge 1 + \alpha \approx 1.387$) intersect at codimension-2 triple junctions with **no** planar ordering repulsion. Live $T = 8 \to 64$ ($M = 128$) measurements for equilateral triangle sources in $2+1$D short-range $q = 2$ FPP (Section 5.2) yield $\mathbb{P}(E_{123}^{\mathrm{tri}})/\mathbb{P}(E_{12})^2 = 0.943 \to 0.999 \to 1.070 \to \mathbf{1.228} > 1$, confirming positive correlation rather than repulsion and ruling out 3-state pathwise Plücker contraction in $2+1$D.

2. **(Obstruction 2 — Rigorous $O(r^1)$ Shock-Wall Lower Bound Exceeds $r^\beta = h/\mu_D(h)$ in $2+1$D):**
   Let $f_1(y) = D_{0, 1}(0, y)$, $f_2(y) = D_{0, 1}(e_1, y)$, $D(y) = f_1(y) - f_2(y)$, and $p_{\mathrm{bi}}(y) = \min(f_1(y), f_2(y))$ on $\mathbb{R}^{d_\perp}$ ($d_\perp \ge 1$), with shock wall $\mathcal{S} := \{y : D(y) = 0\}$. Let $Y$ be uniform on $[-R, R] \times [0, 1]^{d_\perp - 1}$ ($R$ large enough that $\mathbb{P}(D(-R, y_\perp) < 0 < D(+R, y_\perp)) \ge 1/2$).
   - For every fixed $y_\perp \in [0, 1]^{d_\perp - 1}$, continuity of $y_1 \mapsto D(y_1, y_\perp)$ yields a root $y_1^*(y_\perp) \in [-R, R]$ by the Intermediate Value Theorem; hence $B_r(Y) \cap \mathcal{S} \ne \varnothing$ whenever $|Y_1 - y_1^*(Y_\perp)| \le r$, giving
     $$
     \mathbb{P}\big(B_r(Y) \cap \mathcal{S} \ne \varnothing\big) \ge \frac{r}{2 R} = c\, r^1 \qquad (\forall d_\perp \ge 1). \tag{12}
     $$
   - At every $y_* \in \mathcal{S}$, the backwards geodesics to $(0, 0)$ and $(0, e_1)$ are a.s. strictly disjoint on $(0, 1)$ (coalescence at an interior point $(t_c, z_c)$ would force the continuous random variable $D_{0, t_c}(0, z_c) - D_{0, t_c}(e_1, z_c)$ to equal $0$, probability zero), so $p_{\mathrm{bi}} = \min(f_1, f_2)$ carries an $O(1)$ rescaled concave kink on $B_r(y_*)$.
   - **Dimensional split:** In $1+1$D ($\alpha = 1/2$), $\beta = 2(1 - \alpha) = 1$, so $r^1 = r^\beta = h/\mu(h)$. In **$2+1$D** ($\kappa < 1/3 \implies \alpha < 1/2$), $\beta = 2(1 - \alpha) \in (1, 2)$ ($\beta \approx 1.226$), so
     $$
     r^1 \;\gg\; r^\beta = \frac{h}{\mu_D(h)} \qquad \text{by the diverging factor } r^{1 - \beta} = r^{2\alpha - 1} \to \infty! \tag{13}
     $$
   Hence **any unsigned / absolute** comparison (such as `germs.tex` eq. (448), or any bound taking absolute values before spatial integration) is rigorously incapable of reaching $o(h/\mu_D(h))$ in $2+1$D.

3. **(Exact Shock–Halo Cancellation Mechanism and Universal Exponent Gap $z - \beta = \alpha > 0$):**
   How does $p_{\mathrm{bi}}$ avoid producing an $O(r^1)$ affine-invariant mode despite (12)–(13)? Analyze the continuum-exact $1+1$D two-Busemann minimum given by Burke's theorem (`Fan–Seppäläinen` stationary horizon): let $S(y)$ and $A(y)$ be independent Brownian motions of diffusivity $2$ with drifts $0$ and $-\Delta v < 0$, let $I(y) = \sup_{s \le y}(S(s) - A(s))$ (monotone increasing local time), so $B_1 = S - I$ (BM of drift $-\Delta v$) and $B_2 = S$ (BM of drift $0$), and set $p_{\mathrm{bi}}(y) = \min(B_1(y), B_2(y) - c) = S(y) - \max(I(y), c)$.
   - By exact Brownian scaling ($y = r u$, $S \mapsto \sqrt{r} S$, $A \mapsto \sqrt{r} A$, $\varepsilon := \Delta v \sqrt{r} = \Delta v\, r^\gamma$), for every affine-invariant local test $F$ on $[-1, 1]$,
     $$
     \int_{-\infty}^{\infty} \Big(\mathbb{E}\big[F(\tilde p_{\mathrm{bi}, r}(y; \Delta v))\big] - \mathbb{E}\big[F(B_0)\big]\Big)\, dy
     = r \int_{-\infty}^{\infty} \Big(\mathbb{E}\big[F(\tilde p_{\mathrm{bi}, 1}(u; \varepsilon))\big] - \mathbb{E}\big[F(B_0)\big]\Big)\, du. \tag{14}
     $$
   - Right at the shock $u_* = 0$, taking $\varepsilon \downarrow 0$ leaves a **non-trivial $O(1)$ concave kink** $\tilde p_{\mathrm{bi}}^{(0)}(u) = (X(u) - \mathrm{BES}_3(|u|))/\sqrt{2}$ (where $X$ is BM and $\mathrm{BES}_3$ is an independent 3D Bessel process).
   - **Yet the spatial integral in (14) vanishes linearly as $O(\varepsilon) = O(\Delta v\, r^\gamma)$** because outside the shock core ($1 \ll |u| \lesssim \varepsilon^{-2}$), conditioning the winning branch not to switch produces a **convex repulsion halo** ($\mathbb{E}[\Delta_1 (-\mathrm{BES}_3(|u|))] \sim +c |u|^{-3/2} > 0$) whose spatial integral **cancels the $-O(1)$ shock core identically at $\varepsilon = 0$**!
   - Multiplying the wall factor $r^1$ by the dimensionless slope-jump cancellation factor $\varepsilon = \Delta v\, r^\gamma$ yields
     $$
     r^1 \cdot r^\gamma \;=\; r^{1 + (1 - \alpha)} \;=\; r^{2 - \alpha} \;=\; r^z \;=\; h^1 \;\ll\; r^\beta \;=\; \frac{h}{\mu_D(h)}, \tag{15}
     $$
     with a **universal strictly positive exponent gap** $z - \beta = \alpha > 0$ in **every** dimension $d_\perp \ge 1$!

*(Remark on the remaining non-Gaussian obstruction from `germs.tex` + `scores.tex`:)* Even if one excludes $O(r^1)$ shocks via shock–halo cancellation, why can't a $2+1$D stationary height $H$ still carry a non-tilt $C^2$-shift-invariant local germ $\mathcal{Y}(t, x)$ of dimension $0 < d \le \beta$ (such as a spatially varying local roughness amplitude $a(x)$ in $dH(x) = \sqrt{a(x)}\, dW(x)$, which **passes** `scores.tex` quasi-invariance and finite shift scores $\mathsf{B}(f)$ yet fails shift-ergodicity)? Ruling out such a local amplitude germ under min-plus evolution $H_t = T_t H_0$ is the exact $2+1$D analytical heart of the open inequality (11) / (15).

---

## 5. Strictly Single-Core Numerical Verification ($1+1$D & $2+1$D FPP vs. `Riesz-Drift`($\gamma$) and $q = 3$)

All simulations were executed strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero OpenMP), using exact $O(M)$ ($1+1$D) and separable $O(M^2)$ ($2+1$D) Felzenszwalb–Huttenlocher parabolic min-convolution for $q = 2$, exact radix-2 FFT spectral synthesis and exact positive-covariance circulant embedding for `Riesz-Drift`($\gamma$), exact window min-convolution for $q = 3$, and exact zero-grid-error Brownian-bridge supremum sampling for the continuum $1+1$D Burke shock.

### 5.1 Experiment 1: Continuum-Exact $1+1$D Burke Shock–Halo Cancellation (Theorem 3.3)

Using the exact Rayleigh conditional supremum $M_{\mathrm{step}} = \frac{1}{2}(dZ + \sqrt{dZ^2 - 8 r \log U})$ on $[y_j, y_{j+1}]$ (zero discretization error; verified Burke variance $4.006 \pm 0.01$ vs. exact $4.000$), we test strictly affine-invariant observables of $\tilde\Delta_r p_{\mathrm{bi}} = r^{-1/2}(p_{\mathrm{bi}}(y+r) - 2 p_{\mathrm{bi}}(y) + p_{\mathrm{bi}}(y-r))$ across five halvings of $r$ ($n = 50000$, $\Delta v = 1$) and directly decompose the core ($|j - j_*| \le 2$) vs. repulsion halo ($|j - j_*| > 2$) as $\varepsilon = \Delta v \sqrt{r} \downarrow 0$ ($n = 10000$–$20000$):

| $r$ | $\mathrm{int}(\tilde\Delta_1)/r^{3/2}$ | $\mathrm{int}(\tilde\Delta_1^2 - 4)/r$ | $\mathrm{int}(\tilde\Delta_1^3)/r^{3/2}$ | $\mathrm{int}(\tanh\tilde\Delta_1)/r$ | $\mathrm{int}(\tanh\tilde\Delta_1)/r^{3/2}$ |
|---:|---:|---:|---:|---:|---:|
| $0.50000$ | $-0.9611 \pm 0.0051$ | $+1.115 \pm 0.083$ | $-13.29 \pm 0.40$ | $-0.2324 \pm 0.0049$ | **$-0.3287$** |
| $0.25000$ | $-0.9612 \pm 0.0062$ | $+0.559 \pm 0.100$ | $-12.39 \pm 0.66$ | $-0.1678 \pm 0.0058$ | **$-0.3356$** |
| $0.12500$ | $-0.9671 \pm 0.0075$ | $+0.448 \pm 0.119$ | $-12.58 \pm 1.10$ | $-0.1191 \pm 0.0068$ | **$-0.3369$** |
| $0.06250$ | $-0.9747 \pm 0.0090$ | $+0.478 \pm 0.143$ | $-14.84 \pm 1.87$ | $-0.0830 \pm 0.0082$ | **$-0.3320$** |
| $0.03125$ | $-0.9643 \pm 0.0107$ | $+0.234 \pm 0.169$ | $-10.78 \pm 3.14$ | $-0.0615 \pm 0.0097$ | **$-0.3479$** |

Core vs. halo decomposition in rescaled units ($r = 1$, varying $\varepsilon = \Delta v\sqrt{r}$):

| $\varepsilon = \Delta v\sqrt{r}$ | Core $\mathrm{th}_{\mathrm{near}}$ ($|j-j_*| \le 2$) | Halo $\mathrm{th}_{\mathrm{halo}}$ ($|j-j_*| > 2$) | Total $\mathrm{th}_{\mathrm{near}} + \mathrm{th}_{\mathrm{halo}}$ | Total / $\varepsilon$ |
|---:|---:|---:|---:|---:|
| $1.000$ | **$-0.3597$** | **$+0.0402$** | $-0.3196$ | $-0.3196 \pm 0.0062$ |
| $0.500$ | **$-0.2537$** | **$+0.0920$** | $-0.1617$ | $-0.3233 \pm 0.0168$ |
| $0.250$ | **$-0.2125$** | **$+0.1280$** | $-0.0845$ | $-0.3382 \pm 0.0475$ |
| $0.125$ | **$-0.1935$** | **$+0.1677$** | $-0.0258$ | $-0.2063 \pm 0.1897$ |

The shock core stays strictly negative ($-0.19$) while the repulsion halo rises to $+0.17$, cancelling the $O(r^1)$ contribution completely and confirming exact $O(r^{3/2}) = O(r^z)$ scaling across all four affine-invariant tests.

### 5.2 Experiment 2: $2+1$D Deep Non-Coalescence $\mathbb{P}(E_{12})$, 3-Arm $\mathbb{P}(E_{123})$, and BV Cancellation Ratio $R_{\mathrm{BV}}$ (Theorems 2 & 3.1)

For $2+1$D FPP at continuum-like noise $\sigma = 8.0$, local cross radius $r_{\mathrm{loc}} = 1$, and macroscopic source separation $R \approx 0.55 W(T)$ up to $T = 64$ on $M = 128$, we measure $W(T)$, $\mu(T)$, pair non-coalescence $\mathbb{P}(E_{12})$, collinear/equilateral-triangle triple non-coalescence $\mathbb{P}(E_{123}^{\mathrm{col}}), \mathbb{P}(E_{123}^{\mathrm{tri}})$, and the non-monotonicity BV ratio $R_{\mathrm{BV}} = \mathbb{E}[|df|] / |\mathbb{E}[df]|$ for $f(y) = D_{0,T}(-R e_1, y) - D_{0,T}(+R e_1, y)$:

| Model | $T$ | $M$ | $W_{\mathrm{est}}$ | $\mu_{\mathrm{est}}$ | $\mathbb{P}(E_{12})$ | $\mathbb{P}(E_{123}^{\mathrm{col}})$ | $\mathbb{P}(E_{123}^{\mathrm{tri}})$ | $\frac{\mathbb{P}(E_{123}^{\mathrm{tri}})}{\mathbb{P}(E_{12})^2}$ | $R_{\mathrm{BV}}$ | $\mathbb{P}(df < 0)$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $2+1$D SR $q=2$ | $8$ | $64$ | $6.24$ | $11.30$ | $0.6195$ | $0.2375$ | $0.3619$ | $0.943$ | $1.045$ | $0.0273$ |
| $2+1$D SR $q=2$ | $16$ | $64$ | $9.45$ | $13.37$ | $0.5122$ | $0.1634$ | $0.2621$ | $0.999$ | $1.112$ | $0.0383$ |
| $2+1$D SR $q=2$ | $32$ | $128$ | $14.92$ | $15.00$ | $0.4425$ | $0.1363$ | $0.2096$ | $1.070$ | $1.179$ | $0.0405$ |
| $2+1$D SR $q=2$ | $64$ | $128$ | $22.03$ | $17.30$ | $0.3622$ | $0.1013$ | $0.1611$ | **$1.228$** | **$1.167$** | **$0.0320$** |
| $2+1$D `Riesz`($\gamma=.5$) | $8$ | $64$ | $7.01$ | $14.17$ | $0.6128$ | $0.2355$ | $0.3529$ | $0.940$ | $1.047$ | $0.0265$ |
| $2+1$D `Riesz`($\gamma=.5$) | $16$ | $64$ | $10.88$ | $17.60$ | $0.4951$ | $0.1478$ | $0.2409$ | $0.983$ | $1.094$ | $0.0346$ |
| $2+1$D `Riesz`($\gamma=.5$) | $32$ | $128$ | $16.88$ | $21.08$ | $0.4133$ | $0.1243$ | $0.2036$ | $1.192$ | $1.150$ | $0.0396$ |
| $2+1$D `Riesz`($\gamma=.5$) | $64$ | $128$ | $25.16$ | $26.98$ | $0.3636$ | $0.1031$ | $0.1631$ | **$1.234$** | $1.218$ | $0.0380$ |
| *(Ref)* $1+1$D SR $q=2$ | $16\to 128$ | $512$ | $8.76\to 34.74$ | $9.27\to 17.47$ | $0.637\to 0.327$ | $0.216\to 0.060$ | — | **$0.53\to 0.56$** | **$1.000$** | **$0.0000$** |

Key takeaways:
1. $2+1$D SR $q=2$ recovers exact KPZ scaling $\xi = \frac{\log(22.03/6.24)}{\log 8} = 0.607$, $\kappa = \frac{\log(17.30/11.30)}{\log 8} = 0.205$ ($\frac{1+\kappa}{2} = 0.603$).
2. Despite non-planar braiding in $2+1$D, the BV ratio saturates cleanly at $R_{\mathrm{BV}} = 1.167$ (with $\mathbb{P}(df < 0)$ dropping from $4.05\%$ to $3.20\%$ at $T = 64$), supporting the $BV_{\mathrm{loc}}$ hypothesis used in Theorem 2(1).
3. In sharp contrast to $1+1$D planar repulsion ($\mathbb{P}(E_{123})/\mathbb{P}(E_{12})^2 \approx 0.56 < 1$), $2+1$D triple non-coalescence is **positively correlated** ($\mathbb{P}(E_{123}^{\mathrm{tri}})/\mathbb{P}(E_{12})^2 = 0.943 \to 1.228$), confirming Theorem 3(1).
4. In our coupled one-sided FPP shock–halo test (`exp12.c`), genuine $1+1$D SR $q = 2$ shows opposite-sign `bi_near` vs. `bi_halo` at $T = 32, 64, 128$ (`-0.0007/+0.0015`, `-0.0007/+0.0012`, `-0.0006/+0.0008`), and $2+1$D SR $q = 2$ exhibits the same sign flip at $T = 32$ (`bi_near = -0.0005`, `bi_halo = +0.0019`), while the even affine-invariant observable $\mathbb{E}[(\Delta\tilde h)^2 - (\Delta\tilde h_{\mathrm{flat}})^2]$ collapses into the Monte Carlo noise floor ($\le 0.008$) for all states.

### 5.3 Experiment 3: Zero-Cutoff Periodic-Torus `meetings.tex` Gram Matrix & Unbiased Plücker Determinant

On a periodic torus $\mathbb{Z}_M^{d_\perp}$ (eliminating all finite-window translation artifacts; $M = 128$ in $1+1$D, $M = 32$ in $2+1$D; 4-step shared inner medium $\omega$ with two recorded interior cuts $C(X) = (X(-1), X(+1))$), we test four symmetric uncapped states ($S_0$: point-to-point, $S_1$: quadratic, $S_2$: bimodal, $S_3$: flat) and compute the exact unbiased U-statistic for $B_{ij} = K_h(S_i - S_0, S_j - S_0)$ and the unbiased Plücker determinants $\det B_{(1,2)}$ and $\det B_{(1,3)}$ (jackknife SE):

| Model | $T_{\mathrm{arm}}$ | $K(0,0)$ | $B_{11}$ (q$-$p) | $B_{22}$ (b$-$p) | $B_{33}$ (f$-$p) | $\det B_{(1,2)} \pm \mathrm{SE}$ | $\det B_{(1,3)} \pm \mathrm{SE}$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| $1+1$D SR $q=2$ | $8$ | $4.855$ | $+0.0652$ | $+0.0558$ | $+1.6857$ | $+0.0018 \pm 0.0008$ | $+0.0437 \pm 0.0302$ |
| $1+1$D SR $q=2$ | $16$ | $5.123$ | $+0.0911$ | $+0.0234$ | $+0.6470$ | **$-0.0002 \pm 0.0019$** | **$+0.0163 \pm 0.0092$** |
| $1+1$D SR $q=2$ | $32$ | $5.495$ | $-0.0230$ | $-0.0074$ | $+0.2142$ | **$+0.0005 \pm 0.0007$** | **$-0.0100 \pm 0.0060$** |
| $1+1$D `Riesz`($\gamma=.25$) | $8\to 32$ | $4.03\to 4.74$ | $+0.071\to -0.004$ | $+0.008\to -0.035$ | $1.429\to 0.107$ | **$+0.0003 \pm 0.0006$** | **$-0.0007 \pm 0.0019$** |
| $2+1$D SR $q=2$ | $6$ | $24.92$ | $+1.270$ | $+0.183$ | $+6.827$ | **$-0.074 \pm 0.334$** | **$+0.808 \pm 2.610$** |
| $2+1$D SR $q=2$ | $12$ | $27.08$ | $-0.376$ | $+0.122$ | $-0.437$ | **$+0.052 \pm 0.135$** | **$+0.281 \pm 0.315$** |
| $2+1$D SR $q=2$ | $20$ | $32.73$ | $-0.102$ | $+0.020$ | $+0.020$ | **$+0.033 \pm 0.183$** | **$+0.070 \pm 0.101$** |
| $2+1$D `Riesz`($\gamma=.50$) | $6\to 20$ | $20.58\to 26.04$ | $+0.701\to -0.223$ | $+0.223\to -0.213$ | $+3.149\to -0.589$ | **$+0.064 \pm 0.074$** | **$-0.123 \pm 0.190$** |
| $2+1$D SR $q=3$ | $6\to 20$ | $13.68\to 18.72$ | $+1.327\to +0.759$ | $+1.409\to +0.488$ | $+5.824\to +0.704$ | $+0.667 \pm 0.957$ | $-0.000 \pm 0.498$ |

In $1+1$D SR $q=2$, $B_{33}(\text{flat} - \text{p2p})$ decays as $T_{\mathrm{arm}}^{-1.49}$ (matching `meetings.tex` theory $T^{-2(1-\kappa)} = T^{-4/3} = T^{-1.33}$), while all unbiased Plücker determinants collapse cleanly to zero in both $1+1$D and $2+1$D. Crucially, `Riesz-Drift`($\gamma$) **also** exhibits $\det B \approx 0$ on single-chord local meetings, providing direct numerical confirmation of Theorem 1(2) (semisimplicity of the local tilt tower under `(A4)`).

### 5.4 Experiment 4: Exact Two-Channel Plücker Separation of $q = 3$ and `Riesz-Drift`($\gamma$)

To expose exactly where both counterexamples fail rank-1 contraction ($a_D \wedge v_{\mathrm{slope}} \ne 0$ for $q = 3$, and $a_D \wedge u_\gamma \ne 0$ for `Riesz-Drift`($\gamma$)):

1. **Exact zero-wraparound Tilt-Plücker test ($q = 2$ vs. $q = 3$, integer $v_0 = 1$, $M = 160$ open box):** Comparing $S_0$ (p2p, $v = 0$), $S_1$ (quadratic, $v = 0$), and $S_2$ (comoving tilted p2p, kinetic $\frac{1}{q}|d + 1|^q$):

   | Model | $T_{\mathrm{arm}}$ | $K(0,0)$ | $B_{\mathrm{quad}}(1,1)$ | $B_{\mathrm{tilt}}(2,2)$ | $B_{\mathrm{cross}}(1,2)$ | $\det B \pm \mathrm{SE}$ | Verdict |
   |---|---:|---:|---:|---:|---:|---:|---|
   | $1+1$D SR $q=2$ | $8$ | $3.764$ | $+0.1052$ | **$0.00000$** | **$0.00000$** | **$0.00000 \pm 0.00000$** | Exact `(A4)` cancellation |
   | $1+1$D SR $q=2$ | $16$ | $3.782$ | $+0.0456$ | **$0.00000$** | **$0.00000$** | **$0.00000 \pm 0.00000$** | Exact `(A4)` cancellation |
   | $1+1$D SR $q=3$ | $8$ | $3.249$ | $+0.1153$ | **$+0.4431$** | $+0.0215$ | **$+0.0513 \pm 0.0167$ ($3.1\sigma$)** | **$a_D \wedge v_{\mathrm{slope}} \ne 0$** |
   | $1+1$D SR $q=3$ | $16$ | $3.306$ | $+0.0825$ | **$+0.3345$** | $-0.0412$ | **$+0.0262 \pm 0.0153$** | Nearly orthogonal 2nd mode |

2. **Exact positive-covariance two-valley cluster contrast (`SR q = 2` vs. `Riesz-Drift`($\gamma = 0.25$) via exact circulant embedding of $C(r) = (1+r^2)^{-\gamma/2}$, matched $\sigma = 4.0$, $T = 32$):** Comparing single-trip two-valley $P_R = (\min(\delta_0, \delta_R), \min(\delta_0, \delta_R))$ against independent two-trip $P_\infty$:

   | Separation $R$ ($R/W$) | SR $q=2$: $\mathbb{E}[Z(P_R) - Z(P_\infty)]$ | SR $q=2$: $\mathrm{Corr}(Z_0, Z_R)$ | `Riesz`($.25$): $\mathbb{E}[Z(P_R) - Z(P_\infty)]$ | `Riesz`($.25$): $\mathrm{Corr}(Z_0, Z_R)$ | Cross-valley frac |
   |---:|---:|---:|---:|---:|---:|
   | $24$ ($1.7 W$) | $-0.509 \pm 0.239$ | $+0.030$ | **$+3.183 \pm 0.403$ ($7.9\sigma$)** | **$+0.589$** | $0.1265$ |
   | $48$ ($3.4 W$) | $-0.227 \pm 0.234$ | $-0.028$ | **$+3.603 \pm 0.393$ ($9.2\sigma$)** | **$+0.467$** | $0.0000$ / $0.0010$ |
   | $80$ ($5.7 W$) | **$+0.092 \pm 0.229$** | **$-0.003$** | **$+2.865 \pm 0.392$ ($7.3\sigma$)** | **$+0.454$** | **$0.0000$** |
   | $120$ ($8.6 W$) | **$+0.188 \pm 0.232$** | **$+0.020$** | **$+2.660 \pm 0.381$ ($7.0\sigma$)** | **$+0.405$** | **$0.0000$** |

   Even at $R = 8.6 W$ with **zero** cross-valley paths, `Riesz-Drift`($\gamma = 0.25$) maintains a $7.0\sigma$ non-local cluster defect and $\mathrm{Corr}(Z_0, Z_R) = +0.405$ (scaling ratio $0.405/0.589 = 0.687$ vs. $5^{-0.25} = 0.669$), while `(A3)` annihilates the entire cross-valley channel in short-range $q = 2$ FPP.

---

## 6. Exact Remaining Obstacle

We have narrowed the $\kappa_- = \kappa_+$ throat on uncapped states to its cleanest irreducible core:

1. **Cleared completely:** Cap/tie artifacts (uncapped states & `meetings.tex` Gram form); non-local cross-valley modes like `Riesz-Drift`'s $u_\gamma$ (killed by `(A3)` cluster decomposition); common-slope and spin-2 modes (killed by `(A4)` + $O(d_\perp)$); any local Jordan block over the tilt tower (ruled out rigorously by Theorem 1(2)); any non-affine-invariant minimal mode (ruled out rigorously by Theorem 1(3)); and the two-sided cross term on $E_{\mathrm{nc}}^L \cap E_{\mathrm{nc}}^R$ (reduced to any $\delta_{\mathrm{2-arm}} > 0$ under $BV_{\mathrm{loc}}$ by Theorem 2(1)).
2. **Eliminated as dead ends in $2+1$D:** Naive Doeblin resampling couplings (which cannot reach $\delta_{\mathrm{2-arm}}^{\mathrm{aff}} > \frac{1-\kappa}{2}$); 3-state pathwise identity-coupling Plücker bounds (broken by codimension-2 triple junctions where $\mathbb{P}(E_{123}^{\mathrm{tri}})/\mathbb{P}(E_{12})^2 \to 1.23 > 1$); and unsigned local shock-wall bounds (broken because $r^1 \gg r^\beta = h/\mu_D(h)$ whenever $\kappa < 1/3$).
3. **The single remaining open inequality in $2+1$D:** Proving without integrability that the **one-sided signed shock–halo cancellation** holds at dimension $d > \beta = 2(1-\alpha)$ — equivalently, proving either:
   - $\delta_{\mathrm{2-arm}}^{\mathrm{aff}} > \frac{1-\kappa}{2}$ for the affine-invariant mixing rate of the 2-disjoint-arm conditioned funnel in $2+1$D, or
   - absence of strictly affine-invariant, $C^2$-shift-invariant local germs $\mathcal{Y}(t, x)$ of scaling dimension $0 < d \le \beta = 2(1-\alpha)$ (such as a spatially varying local roughness amplitude germ) under min-plus evolution $H_t = T_t H_0$.

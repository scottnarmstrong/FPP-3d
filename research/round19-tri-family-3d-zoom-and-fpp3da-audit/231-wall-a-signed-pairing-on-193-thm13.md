# Track 231 · Signed Pairing on `Track 193 Thm 13` (Dodging `Track 217 Thm 3`'s Conditional $L^1$-Amplification Wall): $c$-Fourier / Shift-Score Identities, $u$-Integration-by-Parts Divergence Closure, Nonlinear $F_2$ Obstructions, and the 3-Model Acid Test

*Round 19, Squad B investigation of `Track 217` (`Thms 1–3, 5`), `Track 193` (§9 `Thm 13`, `Lem 14`, `(43)–(47)`; §11 `Cor 18`; §12 `Thm 19`), `Track 199` (`Thms 1, 3, 4, 5`), `Track 179` (`Thms A–B`, `Lem 2.4`), `Track 162` (§8 `(24)–(25)`), `Track 165` (`Model C2`, $q = 7/5$), and `Track 183` (`Thm 5.1`, `Swap-Symmetric Pair`).*

---

## 0. Executive Summary and Ruthlessly Honest Verdict

**Target.** Design and stress-test genuinely **signed / cancellation-preserving** attacks on `Track 193 Theorem 13`'s pointwise two-well criterion
$$
\mathcal{D}_{r, F}(h_c)(\{+e_1\}) \;=\; r^\alpha\,\partial_c \phi_r(c) \;=\; o\big(r^{\alpha + d}\big)
\quad \Longleftrightarrow \quad
\partial_c \phi_r(c) \;=\; o\big(r^d\big) \qquad (r \downarrow 0)
\tag{0.1}
$$
in **2+1D at Milestone 1 ($d = 1$, $\alpha + 1 = 25/18$ at benchmark $\kappa = 7/29$)** and **1+1D without Brownian motion ($d = 1$, $\alpha + 1 = 3/2$)**, dodging `Track 217 Thm 3`'s conditional $L^1$-amplification obstruction without ever placing $|\cdot|$ inside $\mathbb{E}[\cdot \mid \mathcal{F}_{1-\ell}]$, and testing every candidate mechanism against the 3-model Acid Test: (i) linear second difference $f(h) = h(e_1) + h(-e_1) - 2 h(0)$, (ii) single-scalar `Model C2` ($q = 7/5, \beta_q = 88/93 < 1$), and (iii) `Swap-Symmetric Pair` ($\Delta = 11/9$ in 2+1D; $\Delta = 1$ in 1+1D).

**Ruthlessly Honest Headline Verdict.** Neither **Approach 1** ($c$-Fourier / multi-slab shift-score pairing) nor **Approach 2** ($u$-integration-by-parts + spatial-divergence decomposition + 3D/4D joint concavity) closes **2+1D Milestone 1 ($d = 1$)** or **1+1D Brownian-free $d = 1$** for **general nonlinear** affine-invariant cylinders $F$ (specifically the positive-zero-frequency cohomology sector $S_F(0) > 0$, prototyped by $F_2(h) = (h(e_1) + h(-e_1) - 2h(0))^2 - \mu$). However, **both approaches completely dodge `Track 217 Thm 3`** and yield **five sharp, completely rigorous theorems** that:
1. **Unconditionally close the entire discrete spatial-divergence (hyperuniform) sector** $F = \sum_{a=1}^{\dim} (U_{e_a} - I) J_a$ — including **all** linear affine-invariant cylinders $F_{\mathrm{lin}}$ at **pathwise** $O_{L^p}(r^z)$ and **all** `Track 179 Thm A` null-Lagrangian fluxes — to **uniform pointwise** $\sup_c |\partial_c \phi_r(c)| = O(r^{1 + \min(\gamma, a_1) - \eta}) = o(r^1)$ in **both** 1+1D (zero BM) and 2+1D (**Theorem 2**);
2. Establish the **exact $r$-uniform Schwartz $c$-Fourier calculus** and **pinned-tie / Hessian second-derivative identity** $\mathcal{T}_1(\xi) + \mathcal{T}_2(\xi) = i\xi \widehat{\partial_c \phi_r}(\xi)$ (**Theorem 1**), recovering $-4 r^z p_W'(c)$ for linear $f$ in one line;
3. Prove the **exact multi-slab shift-score martingale law** and generalize `Track 198 Thm 5.1` / `Track 217 Thm 5(2)` to **every intermediate conditioning scale $\ell \in [r^z, 1/2]$**, showing why shift-score pairings cannot bootstrap past bulk mixing $\sigma_0$ and why every $\ell$-split separating boundary jumps from shock intervals blows up even on linear $f$ (**Theorem 3**);
4. Completely dissect the prototypical nonlinear test $F_2(h) = (D_1^{(2)} h(0))^2$, proving: (a) the exact $S_D + K(s)$ $c$-Fourier algebra and unconditional $O(r^{1+c_1-\epsilon})$ $u$-IBP reduction to the third-difference shock-asymmetry integral; (b) the exact **conditional-variance blindness** of 3D/4D joint concavity (`Track 217 Thm 5(1)` & `Track 199 Thm 4`); and (c) **two exact 1+1D Brownian/Pitman/3D-Bessel cancellation theorems** proving that even in exact 1+1D KPZ, $-r^{1/2}\mathbb{E}[J_1^{(F_2)}] = -2 r + O(r^{3/2})$ and $-\mathbb{E}[g_0 J_0^{(F_2)}] = +2 r + O(r^{3/2})$ are each $\Theta(r^1)$, while the 3D-Bessel shock core $\int_{-1}^1 E_{F_2}(v)\,dv > 0$ ($\approx +0.90704$) is cancelled to exact zero ONLY by a **non-local long-range negative exterior tail** $-\frac{32(\sqrt{2}-1)}{15\pi}|v|^{-3/2}$ on $|v| \ge 1$ (**Theorem 4**);
5. Run the **complete 3-model Acid Test** (`Linear f`, `Model C2`, `Swap-Symmetric Pair`) on all five signed mechanisms with exact closed-form evaluations (**Theorem 5**).

### Master Scorecard of Proved Results

| # | Result | Dimension / Scope | Status | Core Impact on `Track 193 Thm 13` & `Track 217 Thm 3` |
| :--- | :--- | :--- | :---: | :--- |
| **Theorem 1** (§1) | $r$-uniform Schwartz regularity of $\psi_r(c) = \phi_r(c) - \phi_r^{\mathrm{drop}}$, exact all-frequency $c$-Fourier law $\widehat{\partial_c \phi_r}(\xi) = \mathbb{E}[e^{-i\xi g_0}\widehat{L}(r^\alpha\xi)]$, and exact pinned-tie / Hessian split $\mathcal{T}_1(\xi) + \mathcal{T}_2(\xi)$ | $\dim \in \{1, 2\}$, zero BM | **Proved** | Dodges `217 Thm 3` completely; recovers exact $-2 r^z(\sum c_j(x_j)_1^2) p_W'(c)$ for all linear $f$ in 1 line; isolates exact tie-vs-curvature cancellation $\mathcal{T}_1 + \mathcal{T}_2$ for nonlinear $F$ |
| **Theorem 2** (§2) | Exact $u$-IBP identity $(\widetilde{\psi}_1 * \partial_c \phi_r)(c) = \mathbb{E}[\mathcal{I}_r(H_c; \psi)]$, unconditional pointwise closure $\sup_c |\partial_c \phi_r(c)| = o(r^1)$ on the **entire divergence sector** $F = \sum_a (U_{e_a} - I) J_a$, cohomological obstruction ($S_F(0) > 0$), and exact $r^{\dim/2}$ pathwise $L^2$ floor | $\dim \in \{1, 2\}$, zero BM | **Proved** | Gives **pathwise** $O_{L^p}(r^z)$ on all linear $f$ and unconditional pointwise $o(r^1)$ on all divergence / `179 Thm A` null-Lagrangian $F$ in 1+1D & 2+1D; proves pathwise $|\mathcal{I}_r|$ has an irreducible $\Omega(r^{\dim/2})$ floor on $S_F(0) > 0$ |
| **Theorem 3** (§3) | Exact multi-slab shift-score law $\partial_c \phi_r = -\frac{1}{2}\sum_k \theta_k \mathbb{E}[M_k S_k^{(1)}]$, $\ell = 1/2$ linear recovery vs. bulk-mixing circularity, $w(\ell)^{-1}$ small-slab blow-up, and all-scale $\ell \in [r^z, 1/2]$ Term-0 / Term-1 lower bound on $M_{2, \ell}(r)$ | $\dim \in \{1, 2\}$, zero BM | **Proved** | Recovers $O(r^z)$ on linear $f$ at $\ell = 1/2$ (dodging `217 Thm 3`), but proves zero bootstrap past $\sigma_0$ for nonlinear $F$, and extends `198 Thm 5.1` / `217 Thm 5(2)` to every intermediate scale $\ell \in [r^z, 1/2]$ |
| **Theorem 4** (§4) | Exact nonlinear $F_2 = (D_1^{(2)} h)^2$ anatomy: $D(s) = S_D + K(s)$, 3-term shear cross formula, $u$-IBP third-difference reduction, conditional-variance concavity blindness, exact 1+1D Pitman $J_1 = +2\sqrt{r}$ vs. $J_0 = -2r$ cancellation, and exact Vervaat 3D-Bessel core-vs-exterior sum rule $\int_{-\infty}^\infty E_{F_2}(v)\,dv = 0$ | $\dim \in \{1, 2\}$ (Parts 1–2); 1+1D exact BM (Part 3) | **Proved** | Explains completely why 3D/4D concavity misses nonlinear $F_2$ ($\phi_r^{\mathrm{mean}} = O(r^{2z})$, 100% of signal in conditional variance), and proves that **no local shock-core bound** can pass $o(r^1)$ on $F_2$ even in exact 1+1D KPZ |
| **Theorem 5** (§5) | Complete 3-model Acid Test (`Linear f`, `Model C2` $q = 7/5$, `Swap-Symmetric Pair` in 1+1D & 2+1D) across all five candidate signed mechanisms S1–S5 | $\dim \in \{1, 2\}$ | **Proved** | Exact closed-form formulas for `Swap-Symmetric Pair` ($4 r^\beta p_W(c_1)(m(c_1) - m(c_2))$) and `Model C2` ($\Theta(r^{88/93})$ even on a single well in $\mathcal{I}_r$); sharp diagnostic table separating all five mechanisms |

---

## 1. Approach 1: Exact $c$-Fourier Anatomy, Uniform Schwartz Regularity, and Pinned-Tie / Hessian Decomposition

Work in the self-similar continuum directed FPP setting of `Track 159 §1` and `Track 217 §1` in transverse dimension $\dim \in \{1, 2\}$, with exponents obeying $2\xi = 1 + \kappa$, $z = 1/\xi = 2 - \alpha = 1 + \gamma$, $\alpha = 2\kappa/(1+\kappa)$, $\gamma = 1 - \alpha$, and $\beta = 2\gamma$:
- **1+1D ($\dim = 1, \kappa = 1/3$):** $\xi = 2/3$, $z = 3/2$, $\alpha = \gamma = 1/2$, $\beta = 1$, $\alpha + 1 = 3/2 = z$.
- **2+1D ($\dim = 2$, benchmark $\kappa = 7/29$):** $\xi = 18/29$, $z = 29/18$, $\alpha = 7/18$, $\gamma = 11/18$, $\beta = 11/9$, $\alpha + 1 = 25/18 < z = \alpha + \beta = 29/18$.

Fix two deterministic wells $z_- = -e_1$ (price $0$) and $z_+ = +e_1$ (price $c \in \mathbb{R}$) at time $0$, and set
$$
A(y) := D_{0,1}(-e_1, y), \qquad B(y) := D_{0,1}(+e_1, y), \qquad
\Delta(y) := A(y) - B(y), \qquad H_c(y) := \min\big(A(y),\; c + B(y)\big).
\tag{1.1}
$$
Let $F(g) = f((g(x_j))_{j=1}^N)$ be a real smooth bounded centered affine-invariant cylinder on a finite stencil $\{x_1, \dots, x_N\} \subset B_{R_*}$ with bounded first and second derivatives $f_j = \partial_j f$, $f_{jk} = \partial_j \partial_k f$ ($\sum_j f_j \equiv 0$, $\sum_j x_j f_j \equiv 0$, $\sum_k f_{jk} \equiv 0$). For $r \in (0, 1/(4 R_*))$, set $(S_{1/r} g)(x) := r^{-\alpha} g(r x)$, $\phi_r(c) := \mathbb{E}[F(S_{1/r} H_c)]$, $\phi_r^{\mathrm{drop}} := \mathbb{E}[F(S_{1/r} D_{0,1}(0, \cdot))]$, and $\psi_r(c) := \phi_r(c) - \phi_r^{\mathrm{drop}}$. Write $g_0 := \Delta(0)$, $u_j := r^{-\alpha}(A(r x_j) - A(0))$, $v_j := r^{-\alpha}(B(r x_j) - B(0))$, $t_j := u_j - v_j = r^{-\alpha}(\Delta(r x_j) - \Delta(0))$, $\tilde{h}_r(s) := (\min(u_m, v_m + s))_{m=1}^N$, and
$$
L(s) \;:=\; \frac{d}{ds} f\big(\tilde{h}_r(s)\big)
\;=\; \sum_{j=1}^N f_j\big(\tilde{h}_r(s)\big)\,\big(\mathbf{1}_{\{s < t_j\}} - \mathbf{1}_{\{s < 0\}}\big),
\qquad
\widehat{L}(\omega) \;:=\; \int_{-\infty}^\infty e^{-i\omega s}\,L(s)\,ds.
\tag{1.2}
$$
Let $p_W \in C^\infty(\mathbb{R})$ be the density of $W(0) = \Delta(0)$ (`Track 193 Lem 14`) and $\widehat{p}_W(\xi) := \mathbb{E}[e^{-i\xi W(0)}]$.

**Theorem 1 (Uniform Schwartz Regularity, Exact All-Frequency $c$-Fourier Law, and Pinned-Tie / Hessian Decomposition).**
*In every dimension $\dim \in \{1, 2\}$, for every smooth bounded centered affine-invariant cylinder $F$ and every $r \in (0, 1/(4 R_*))$:*

1. *(Uniform-in-$r$ Schwartz regularity via `Track 193 Cor 18` + exact quadratic shear (A3).)* *For every integer $k \ge 0$, there exists a universal score $S_{\mathrm{shift}}^{(k)} \in \bigcap_{1 \le p < \infty} L^p$ (independent of $r, c, F$, with $S_{\mathrm{shift}}^{(0)} \equiv 1$ and $\mathbb{E}[S_{\mathrm{shift}}^{(k)}] = 0$ for $k \ge 1$) such that for all $c \in \mathbb{R}$,*
   $$
   \partial_c^k \psi_r(c)
   \;=\; \left(-\frac{1}{2}\right)^k \mathbb{E}\Big[\big(F(S_{1/r} H_c) - F(S_{1/r} A)\big)\,S_{\mathrm{shift}}^{(k)}\Big]
   \;=\; \left(-\frac{1}{2}\right)^k \mathbb{E}\Big[\big(F(S_{1/r} H_c) - F(S_{1/r} B)\big)\,S_{\mathrm{shift}}^{(k)}\Big].
   \tag{1.3}
   $$
   *Consequently, $|\partial_c^k \psi_r(c)| \le C_k \|F\|_\infty e^{-c'_0 |c|^{c_1}}$ uniformly in $r \in (0, 1/(4 R_*))$, and $\widehat{\psi}_r(\xi) := \int_{\mathbb{R}} e^{-i\xi c}\psi_r(c)\,dc$ satisfies the $r$-uniform Schwartz bounds*
   $$
   \sup_{r \in (0, 1/(4 R_*))} \sup_{\xi \in \mathbb{R}} (1 + |\xi|)^N \big|\partial_\xi^m \widehat{\psi}_r(\xi)\big| \;\le\; C_{N, m}\,\|F\|_\infty \qquad (\forall N, m \ge 0).
   \tag{1.4}
   $$
   *In particular, for any fixed $\epsilon > 0$ and $M \ge 0$, if $|\widehat{\partial_c \phi_r}(\xi)| \le (1 + |\xi|)^M \eta(r)$ on $|\xi| \le r^{-\epsilon}$ with $\eta(r) = o(r^d)$, then $\int_{\mathbb{R}} \rho(c)\,\partial_c \phi_r(c)\,dc = o(r^d)$ for every $\rho \in C_c^\infty(\mathbb{R})$ with zero $r^{-\epsilon}$ loss.*

2. *(Exact all-frequency $c$-Fourier identity and pinned-tie / Hessian second-derivative split.)* *For every $\xi \in \mathbb{R}$,*
   $$
   i\xi\,\widehat{\psi}_r(\xi) \;=\; \widehat{\partial_c \phi_r}(\xi) \;=\; \mathbb{E}\!\left[e^{-i\xi g_0}\,\widehat{L}\big(r^\alpha \xi\big)\right],
   \tag{1.5}
   $$
   *whose derivative at $\xi = 0$ recovers `Track 217 Thm 1` eq. `(1.4)` ($\widehat{\psi}_r(0) = -\mathbb{E}[g_0 J_0] - r^\alpha \mathbb{E}[J_1]$). Furthermore, defining the pinned-tie shock profile $\Gamma_r(w) := \min(u(w), v(w)) = r^{-\alpha}(H_{\Delta(0)}(r w) - H_{\Delta(0)}(0))$, every $\xi \in \mathbb{R}$ obeys the exact identity*
   $$
   i\xi\,\widehat{\partial_c \phi_r}(\xi) \;=\; \mathcal{T}_1(\xi) + \mathcal{T}_2(\xi),
   \tag{1.6}
   $$
   *where*
   $$
   \begin{aligned}
   \mathcal{T}_1(\xi) &\;:=\; -\frac{1}{r^\alpha}\sum_{j=1}^N e^{-2i\xi r (x_j)_1}\,\mathbb{E}\!\left[f_j\Big(\big(\Gamma_r(x_m - x_j)\big)_{m=1}^N\Big)\,e^{-i\xi g_0}\right], \\
   \mathcal{T}_2(\xi) &\;:=\; \frac{1}{r^\alpha}\,\mathbb{E}\!\left[e^{-i\xi g_0}\int_{-\infty}^\infty e^{-i\xi r^\alpha s}\sum_{j, k = 1}^N f_{jk}\big(\tilde{h}_r(s)\big)\,\mathbf{1}_{\{s < t_j\}}\mathbf{1}_{\{s < t_k\}}\,ds\right].
   \end{aligned}
   \tag{1.7}
   $$

3. *(One-line exact recovery of $O(r^z)$ on all linear affine-invariant $f$, dodging `Track 217 Thm 3`.)* *For every linear affine-invariant functional $f(h) = \sum_{j=1}^N c_j h(x_j)$ ($\sum c_j = 0$, $\sum c_j x_j = 0$), $\mathcal{T}_2(\xi) \equiv 0$ and $f_j \equiv c_j$ identically, so (1.6)–(1.7) collapses immediately to*
   $$
   \widehat{\partial_c \phi_r}(\xi)
   \;=\; \frac{\widehat{p}_W(\xi)}{-i\xi r^\alpha}\sum_{j=1}^N c_j\,e^{-2i\xi r (x_j)_1}
   \;=\; -2 i\xi\,r^z\left(\sum_{j=1}^N c_j (x_j)_1^2\right)\widehat{p}_W(\xi) + O\big(|\xi|^2 r^{z + 1}\big),
   \tag{1.8}
   $$
   *whose inverse Fourier transform recovers $\partial_c \phi_r(c) = -2 r^z (\sum_{j=1}^N c_j (x_j)_1^2) p_W'(c) + O(r^{z + 1})$ (exact $-4 r^z p_W'(c) + O(r^{z + 2})$ for $f(h) = h(e_1) + h(-e_1) - 2h(0)$).*

*Proof.*
**(1)** For $r < 1/(4 R_*)$, both $F(S_{1/r} H_c)$ and $F(S_{1/r} A)$ are bounded measurable functionals of the fixed-aperture unit-slab cost array $(D_{0,1}(z, y))_{z \in B_2, y \in B_{1/4}}$. Applying `Track 193 Cor 18` to the $k$-th directional terminal translation derivative $\partial_{u_1}^k|_{u=0}$ produces an $r$-, $c$-, $F$-independent score $S_{\mathrm{shift}}^{(k)} \in \bigcap_{1 \le p < \infty} L^p$ ($\mathbb{E}[S_{\mathrm{shift}}^{(k)}] = 0$ for $k \ge 1$). By exact parabolic shear (A3) (`Track 217 Thm 1(1)`), $\mathbb{E}[F(S_{1/r}\tau_u H_c)] = \phi_r(c - 2 u_1)$ while $\mathbb{E}[F(S_{1/r}\tau_u A)] = \phi_r^{\mathrm{drop}}$ is identically constant in $u$; differentiating $\mathbb{E}[F(S_{1/r}\tau_u H_c) - F(S_{1/r}\tau_u A)] = \psi_r(c - 2 u_1)$ $k$ times at $u = 0$ proves the first equality of (1.3), and the second follows identically with $B$.

For $c > 0$, $F(S_{1/r} H_c) - F(S_{1/r} A) = 0$ off $\{\max_j \Delta(r x_j) \ge c\}$; for $c \le 0$, $F(S_{1/r} H_c) - F(S_{1/r} B) = 0$ off $\{\min_j \Delta(r x_j) \le c\}$. Applying Cauchy–Schwarz to (1.3) and global bound (G) ($\mathbb{P}(\max_j |\Delta(r x_j)| \ge |c|) \le C e^{-c_0 |c|^{c_1}}$ uniformly in $r \in (0, 1/(4 R_*))$) gives $|\partial_c^k \psi_r(c)| \le 2^{1-k}\|F\|_\infty \|S_{\mathrm{shift}}^{(k)}\|_2 \sqrt{C} e^{-(c_0/2)|c|^{c_1}}$. Multiplying by $c^m$ and integrating gives $\sup_r \|c^m \partial_c^k \psi_r\|_{L^1(\mathbb{R})} \le C_{m, k}\|F\|_\infty$ for all $m, k \ge 0$, which yields (1.4). For any $\rho \in C_c^\infty(\mathbb{R})$, Parseval gives
$$
\left|\int_{\mathbb{R}} \rho(c)\,\partial_c \phi_r(c)\,dc\right|
\;\le\; \frac{\eta(r)}{2\pi}\int_{|\xi| \le r^{-\epsilon}} (1 + |\xi|)^M |\widehat{\rho}(-\xi)|\,d\xi
+ \frac{C_0\|F\|_\infty}{2\pi}\int_{|\xi| > r^{-\epsilon}} |\widehat{\rho}(-\xi)|\,d\xi
\;=\; O_{\rho, M}\big(\eta(r)\big) + O_{\rho, P}(r^P) \;=\; o(r^d).
$$

**(2)** Since $\psi_r \in \mathcal{S}(\mathbb{R})$, integrating by parts in $c$ gives $i\xi \widehat{\psi}_r(\xi) = \int_{\mathbb{R}} e^{-i\xi c}\partial_c \phi_r(c)\,dc = r^{-\alpha}\int_{\mathbb{R}} e^{-i\xi c}\mathcal{D}_{r, F}(h_c)(\{+e_1\})\,dc$. Inside the expectation, $\widetilde{F}_r'(c) := r^{-\alpha}\sum_{j=1}^N f_j(S_{1/r} H_c)\mathbf{1}_{\{c < \Delta(r x_j)\}}$ vanishes outside $[\min_j \Delta(r x_j), \max_j \Delta(r x_j)]$, whose length has all moments bounded; Fubini and the substitution $c = g_0 + r^\alpha s$ ($dc = r^\alpha ds$, $\mathbf{1}_{\{c < \Delta(r x_j)\}} = \mathbf{1}_{\{s < t_j\}}$, $\sum_j f_j = 0$) yield (1.5).

For (1.6)–(1.7), consider each summand $g_j(c) := f_j(S_{1/r} H_c)\,\mathbf{1}_{\{c < \Delta(r x_j)\}}$ for a fixed realization of $(A, B)$. Because $c \mapsto a_j(c) := f_j(S_{1/r} H_c)$ is continuous and piecewise $C^1$ everywhere on $\mathbb{R}$ (even at points where multiple $\Delta(r x_j)$ coincide due to partial or full coalescence!), the BV product rule gives the exact distributional derivative
$$
\widetilde{F}_r''(c)
\;=\; -r^{-\alpha}\sum_{j=1}^N f_j\big(S_{1/r} H_{\Delta(r x_j)}\big)\,\delta\big(c - \Delta(r x_j)\big)
+ r^{-2\alpha}\sum_{j, k = 1}^N f_{jk}\big(S_{1/r} H_c\big)\,\mathbf{1}_{\{c < \Delta(r x_j)\}}\mathbf{1}_{\{c < \Delta(r x_k)\}},
$$
which holds without exception on every coalescence configuration (on full coalescence $\Delta(r x_j) \equiv g_0$, both sums vanish identically via $\sum_j f_j = 0$ and $\sum_k f_{jk} = 0$). Integrating against $e^{-i\xi c}\,dc$ and taking expectation gives $i\xi \widehat{\partial_c \phi_r}(\xi) = \int e^{-i\xi c}\mathbb{E}[\widetilde{F}_r''(c)]\,dc$. In the second term, changing variables $c = g_0 + r^\alpha s$ gives $\mathcal{T}_2(\xi)$. In the first term, for each fixed $j$, set $u := r x_j$ and apply exact parabolic shear invariance (`Track 159 §1`): setting $\widetilde{S}(z, y') := S_{0,1}(z, y' + u) \stackrel{\mathrm{law}}{=} S_{0,1}(z, y')$ jointly in $(z, y')$, we have
$$
A(y' + u) = \widetilde{A}(y') + u\cdot y' + u_1 + \frac{|u|^2}{2}, \qquad
B(y' + u) = \widetilde{B}(y') + u\cdot y' - u_1 + \frac{|u|^2}{2},
$$
hence $\Delta(u) = \widetilde{\Delta}(0) + 2 u_1$ and, for $y' = r(x_m - x_j)$,
$$
H_{\Delta(u)}(r x_m)
\;=\; \min\big(\widetilde{A}(y'),\; \widetilde{\Delta}(0) + \widetilde{B}(y')\big) + u_1 + u\cdot r(x_m - x_j) + \frac{|u|^2}{2}
\;=\; \widetilde{H}_{\widetilde{\Delta}(0)}\big(r(x_m - x_j)\big) + \text{affine}(x_m).
$$
Since $f$ is affine-invariant, each partial derivative $f_j$ is also affine-invariant ($f(h + \ell) = f(h) \implies f_j(h + \ell) = f_j(h)$). Substituting into $-r^{-\alpha}\mathbb{E}[f_j(S_{1/r} H_{\Delta(r x_j)}) e^{-i\xi \Delta(r x_j)}]$ pulls out $e^{-2i\xi r (x_j)_1}$ identically and yields $\mathcal{T}_1(\xi)$, proving (1.6)–(1.7).

**(3)** For linear $f(h) = \sum_j c_j h(x_j)$ (valid after standard truncation/domination since $H_c$ has all moments), $f_{jk} \equiv 0 \implies \mathcal{T}_2 \equiv 0$ and $f_j \equiv c_j$, so (1.6)–(1.7) gives $i\xi \widehat{\partial_c \phi_r}(\xi) = -r^{-\alpha}\widehat{p}_W(\xi)\sum_j c_j e^{-2i\xi r (x_j)_1}$. Expanding $e^{-2i\xi r (x_j)_1} = 1 - 2i\xi r (x_j)_1 - 2\xi^2 r^2 (x_j)_1^2 + O(|\xi|^3 r^3)$, using $\sum c_j = \sum c_j (x_j)_1 = 0$, and dividing by $i\xi$ gives (1.8) (noting $2 - \alpha = z$ and $\mathcal{F}^{-1}[i\xi \widehat{p}_W(\xi)] = p_W'$). $\square$

*Remark (Why nonlinear $F$ does not immediately collapse in (1.6)–(1.7)).* For general nonlinear $F$, $\Gamma_r(x_m - x_j)$ depends on $j$ (each $j$ pins the shock tie at site $x_j$), so $\sum_j f_j((\Gamma_r(x_m - x_j))_m)$ does not vanish pointwise off full coalescence. On the non-coalescence event (probability $P_2(r) \sim r^A$), both $\mathcal{T}_1(\xi)$ and $\mathcal{T}_2(\xi)$ have individual size $\Theta(r^{A - \alpha})$ and must cancel each other even at $\xi = 0$ ($\mathcal{T}_1(0) + \mathcal{T}_2(0) = 0$).

---

## 2. Approach 2: Exact $u$-Integration-by-Parts, Unconditional Closure of the Divergence Sector, and the Cohomological & $r^{\dim/2}$ Pathwise Obstructions

Moving $\partial_c$ onto a smooth spatial kernel $\psi \in C_c^\infty(\mathbb{R}^{\dim})$ via exact parabolic shear (A3) eliminates the conditional $L^1$ blow-up of `Track 217 Thm 3` completely and exposes the **exact cohomological boundary** separating observables that close unconditionally from nonlinear observables where Milestone 1 remains open.

For $\psi \in C_c^\infty(\mathbb{R}^{\dim})$ with $\int_{\mathbb{R}^{\dim}} \psi(u)\,du = 1$, define $\widetilde{\psi}_1(s) := \frac{1}{2}\int_{\mathbb{R}^{\dim - 1}} \psi(s/2, u_\perp)\,du_\perp$ ($\widetilde{\psi}_1(s) := \frac{1}{2}\psi(s/2)$ in $\dim = 1$) and the signed spatial-IBP functional
$$
\mathcal{I}_r(h; \psi) \;:=\; \frac{1}{2}\int_{\mathbb{R}^{\dim}} \big(\partial_{u_1}\psi(u)\big)\,F\big(S_{1/r}\tau_u h\big)\,du.
\tag{2.1}
$$

**Theorem 2 (Exact $u$-IBP Identity, Unconditional Pointwise Closure of the Entire Divergence Sector, Cohomological Obstruction, and $r^{\dim/2}$ Pathwise $L^2$ Floor).**
*Work in $\dim \in \{1, 2\}$ under `Track 159 §1` (zero BM, zero integrability), with unconditional cone-mixing rate $a_1 \ge c_1 = z c_{\mathrm{cone}} > 0$ (`Track 159 §7.2`).*

1. *(Exact $u$-IBP identity and single-well shear vanishing.)* *For every smooth bounded affine-invariant cylinder $F$, every $\psi \in C_c^\infty(\mathbb{R}^{\dim})$ with $\int \psi = 1$, and every $c \in \mathbb{R}$,*
   $$
   \big(\widetilde{\psi}_1 * \partial_c \phi_r\big)(c) \;=\; \mathbb{E}\big[\mathcal{I}_r(H_c; \psi)\big],
   \qquad \text{while }
   \mathbb{E}\big[\mathcal{I}_r(A; \psi)\big] \;=\; \mathbb{E}\big[\mathcal{I}_r(B; \psi)\big] \;=\; 0.
   \tag{2.2}
   $$

2. *(Unconditional uniform pointwise closure of the entire discrete spatial-divergence sector — dodging `Track 217 Thm 3` in BOTH 1+1D and 2+1D.)* *Suppose an affine-invariant cylinder $F$ has the discrete divergence representation*
   $$
   F(h) \;=\; \sum_{a=1}^{\dim} \Big(J_a(\tau_{e_a} h) - J_a(h)\Big)
   \tag{2.3}
   $$
   *where each $J_a$ is a smooth locally Lipschitz constant-shift-invariant local cylinder on $B_{R_*}$ (bounded with bounded derivatives, or polynomial with finite moments — NOT required to be tilt-invariant!). Then:*
   - *Summation by parts in $u$ gives the exact identity*
     $$
     \big(\widetilde{\psi}_1 * \partial_c \phi_r\big)(c)
     \;=\; \frac{1}{2}\sum_{a=1}^{\dim} \int_{\mathbb{R}^{\dim}} \Big(\partial_{u_1}\psi(u - r e_a) - \partial_{u_1}\psi(u)\Big)\,\Big(\mathbb{E}\big[J_a\big(S_{1/r} H_{c - 2u_1} + r^\gamma u\cdot\mathrm{id}\big)\big] - \mu(J_a)\Big)\,du
     \;=\; O_\psi\big(r^{1 + \min(\gamma, a_1)}\big)
     \tag{2.4}
     $$
     *(up to $(\log(1/r))^C$ for unbounded polynomial $J_a$).*
   - *Combining (2.4) with Theorem 1(1) via a $C_c^\infty$ vanishing-moment super-kernel yields the **uniform pointwise** bound, for every $\eta > 0$,*
     $$
     \sup_{c \in \mathbb{R}} \big|\partial_c \phi_r(c)\big| \;\le\; C_{J, \eta}\,r^{1 + \min(\gamma, a_1) - \eta} \;=\; o\big(r^1\big)
     \qquad (\text{in BOTH 1+1D zero-BM and 2+1D!}).
     \tag{2.5}
     $$
   - *(All linear $F_{\mathrm{lin}}$ and all `Track 179 Thm A` null-Lagrangian fluxes.)* *Every linear affine-invariant $F_{\mathrm{lin}}(h) = \sum_j c_j h(x_j)$ ($\sum c_j = \sum c_j x_j = 0$) satisfies (2.3) twice over, yielding the **pathwise** $L^p$ bound $\|\mathcal{I}_r(H_c; \psi)\|_{L^p} = O_p(r^z)$ (hence $\mathbb{E}[|\mathbb{E}[\mathcal{I}_r(H_c; \psi) \mid \mathcal{F}_{1-\ell}]|] = O(r^z)$ for all $\ell \in [0, 1]$, completely evading `Track 217 Thm 3`!) and recovering $-4 r^z (\widetilde{\psi}_1 * p_W')(c) + O(r^{z + 2})$ for $f(h) = h(e_1) + h(-e_1) - 2h(0)$. Likewise, every smoothed null-Lagrangian $f^{\delta, \eta} - \mu(f^{\delta, \eta})$ of `Track 179 Lem 2.4` ($q_t(V) = 0$) lies in the closure of (2.3) and satisfies $o(r^1)$ unconditionally.*

3. *(Cohomological obstruction and exact $r^{\dim/2}$ pathwise $L^2$ floor on non-divergence $F$.)* *Every $F = \sum_{a=1}^{\dim}(U_{e_a} - I) J_a$ with $J_a \in L^2(\mu)$ is strictly hyperuniform ($R^2 \mathbb{E}_\mu|g_R * F|^2 \to 0$, $S_F(0) = 0$) and satisfies $P_1 F = 0$ unconditionally (even in 1+1D `Swap-Symmetric Pair`). Conversely, for any affine-invariant $F \in L^2(\mu)$ with static spectral measure $\sigma_0^F$ and the Gaussian kernel $g_1(u) = (2\pi)^{-\dim/2} e^{-|u|^2/2}$,*
   $$
   \mathbb{E}_\mu\big|\mathcal{I}_r(H_0; g_1)\big|^2
   \;=\; \frac{1}{4}\int_{\mathbb{R}^{\dim}} (R k_1)^2\,e^{-R^2 |k|^2}\,d\sigma_0^F(k) \qquad (R = 1/r).
   \tag{2.6}
   $$
   *Consequently, every non-divergence cylinder $F$ with strictly positive static zero-frequency spectral density $S_F(0) \in (0, \infty)$ — such as $F_2(h) = (D_1^{(2)} h(0))^2 - \mu((D_1^{(2)} h)^2)$ — satisfies:*
   - *$F \notin \overline{\mathrm{Div}(L^2(\mu))}$ (strictly nonzero cohomology class in $\mathcal{A}_{\mathrm{cyl}} / \overline{\mathrm{Div}}$);*
   - *$\|\mathcal{I}_r(H_0; g_1)\|_{L^2(\mu)} \asymp r^{\dim/2}$ ($\Theta(r^{1/2})$ in 1+1D, $\Theta(r^1)$ in 2+1D — and $\Theta(r^1 \sqrt{\log(1/r)})$ or $\Theta(r^\delta)$ if a $\Delta \le 1$ mode exists in 2+1D!), proving that **no pathwise $L^1$/$L^2$ bound** on $\mathcal{I}_r(H_c; \psi)$ can ever achieve $o(r^1)$ on $F_2$, even when full `(TI)` holds!*

*Proof.*
**(1)** By `Track 217 Thm 1(1)`, $\mathbb{E}[F(S_{1/r}\tau_u H_c)] = \phi_r(c - 2 u_1)$. Multiplying by $\partial_{u_1}\psi(u)$, integrating over $u \in \mathbb{R}^{\dim}$ via Fubini, and integrating by parts in $u_1$ gives
$$
\mathbb{E}\big[\mathcal{I}_r(H_c; \psi)\big]
\;=\; \frac{1}{2}\int_{\mathbb{R}^{\dim}} (\partial_{u_1}\psi(u))\,\phi_r(c - 2 u_1)\,du
\;=\; \int_{\mathbb{R}^{\dim}} \psi(u)\,\partial_c \phi_r(c - 2 u_1)\,du
\;=\; \big(\widetilde{\psi}_1 * \partial_c \phi_r\big)(c),
$$
where the last equality substitutes $s = 2 u_1$ ($du_1 = \frac{1}{2} ds$). Since $\mathbb{E}[F(S_{1/r}\tau_u A)] = \mathbb{E}[F(S_{1/r}\tau_u B)] = \phi_r^{\mathrm{drop}}$ is constant in $u$ by exact quadratic shear (A3) and $\int \partial_{u_1}\psi = 0$, both single-well expectations vanish identically.

**(2)** Because $(S_{1/r}\tau_u H_c)(x + e_a) - (S_{1/r}\tau_u H_c)(e_a) = r^{-\alpha}(H_c(u + r e_a + r x) - H_c(u + r e_a)) = (S_{1/r}\tau_{u + r e_a} H_c)(x)$ identically for every constant-shift-invariant $J_a$, substituting (2.3) into (2.1), changing variables $u \mapsto u - r e_a$ in the first term of each summand, and subtracting the constant $\mu(J_a)$ (using $\int (\partial_{u_1}\psi(u - r e_a) - \partial_{u_1}\psi(u))\,du = 0$) gives
$$
\big(\widetilde{\psi}_1 * \partial_c \phi_r\big)(c)
\;=\; \frac{1}{2}\sum_{a=1}^{\dim}\int_{\mathbb{R}^{\dim}} \Big(\partial_{u_1}\psi(u - r e_a) - \partial_{u_1}\psi(u)\Big)\,\Big(\mathbb{E}\big[J_a(S_{1/r}\tau_u H_c)\big] - \mu(J_a)\Big)\,du.
$$
By exact quadratic shear (A3), $S_{1/r}\tau_u H_c(x) \stackrel{\mathrm{law}}{=} S_{1/r} H_{c - 2 u_1}(x) + r^{1-\alpha} u\cdot x$ modulo additive constants, proving the exact identity in (2.4). Fix $M_c := |c| + 2\sup_{u \in \mathrm{supp}(\psi)} |u_1|$. For bounded smooth $J_a$: (i) removing the tilt $r^\gamma u\cdot\mathrm{id}$ costs at most $C_{J_a} r^\gamma |u|$; (ii) evolving $h_s$ over $[0, 1/2]$ yields $T_{0, 1/2} h_s$ with uniform polynomial moments of $N(T_{0, 1/2} h_s)$ over $|s| \le M_c$, so cone mixing on $[1/2, 1]$ (`Track 159 §7.2`, valid in total variation on increments modulo constants) yields $\sup_{|s| \le M_c} |\mathbb{E}[J_a(S_{1/r} H_s)] - \mu(J_a)| \le C_{J_a, M_c} r^{a_1}$ (note $a_1 \le \gamma$ captures the tilt mode $U_1$ as well). Since $|\partial_{u_1}\psi(u - r e_a) - \partial_{u_1}\psi(u)| \le r \|\partial_{u_a}\partial_{u_1}\psi\|_\infty$, integrating over $\mathrm{supp}(\psi)$ yields $O_\psi(r^{1 + \min(\gamma, a_1)})$ (and for polynomial $J_a$, clipping at $(\log(1/r))^K$ using uniform stretched-exponential increment tails adds at most $(\log(1/r))^C$).

To upgrade (2.4) to uniform pointwise (2.5), fix $\eta > 0$, set $\epsilon := \eta / 3$, and choose an integer $K > 2/\epsilon$. Fix a bump $\rho_0 \in C_c^\infty((-1, 1))$ with $\int \rho_0 = 1$, solve the invertible Vandermonde system $\sum_{m=1}^K \beta_m = 1$, $\sum_{m=1}^K \beta_m m^j = 0$ ($1 \le j \le K - 1$), and set $\psi_1(u_1) := \sum_{m=1}^K \beta_m m^{-1} \rho_0(u_1 / m) \in C_c^\infty(\mathbb{R})$ (so $\widetilde{\psi}_1(s) = \frac{1}{2}\psi_1(s/2)$ has $\int \widetilde{\psi}_1 = 1$ and $\int s^j \widetilde{\psi}_1(s)\,ds = 0$ for $1 \le j \le K - 1$). Put $\psi_\delta(u) := \delta^{-\dim}\psi_1(u_1/\delta)\psi_\perp(u_\perp/\delta)$ with $\delta := r^\epsilon$. By Theorem 1(1), $\|\partial_c^{K+1} \phi_r\|_\infty \le C_K \|F\|_\infty$ uniformly in $r$, so Taylor expansion gives
$$
\sup_{c \in \mathbb{R}} \Big|\big(\widetilde{\psi}_{1, \delta} * \partial_c \phi_r\big)(c) - \partial_c \phi_r(c)\Big|
\;\le\; \frac{C_K \|F\|_\infty}{K!}\int_{\mathbb{R}} |s|^K |\widetilde{\psi}_{1, \delta}(s)|\,ds
\;=\; O\big(\delta^K\big) \;=\; O\big(r^{K\epsilon}\big) \;=\; O\big(r^2\big).
$$
Meanwhile, in (2.4) with $\psi_\delta$, $\|\partial_{u_a}\partial_{u_1}\psi_\delta\|_{L^1(\mathbb{R}^{\dim})} = \delta^{-2}\|\partial_{u_a}\partial_{u_1}\psi\|_{L^1} = O(r^{-2\epsilon})$, and the cone-mixing bound is uniform over all $c \in \mathbb{R}$ because $|\partial_c \phi_r(c)| \le C_1 \|F\|_\infty e^{-c'_0 |c|^{c_1}} = O(r^2)$ for $|c| > (C \log(1/r))^{1/c_1}$ while the envelope moments of $T_{0, 1/2} h_s$ grow at most polynomially in $|s| \le (C\log(1/r))^{1/c_1}$ (costing at most $(\log(1/r))^C \ll r^{-\epsilon}$). Summing both errors gives $\sup_{c \in \mathbb{R}} |\partial_c \phi_r(c)| \le C_{J, \eta} r^{1 + \min(\gamma, a_1) - \eta} = o(r^1)$, proving (2.5).

For linear $F_{\mathrm{lin}}(h) = \sum_j c_j h(x_j)$ ($\sum c_j = \sum c_j x_j = 0$), discrete summation by parts directly in (2.1) yields
$$
\mathcal{I}_r(H_c; \psi)
\;=\; \frac{1}{2 r^\alpha}\int_{\mathbb{R}^{\dim}} \left(\sum_{j=1}^N c_j\,\partial_{u_1}\psi(u - r x_j)\right) H_c(u)\,du
\;=\; \frac{r^{2-\alpha}}{4}\int_{\mathbb{R}^{\dim}} \left(\sum_{j=1}^N c_j (x_j\cdot\nabla_u)^2 \partial_{u_1}\psi(u) + O(r)\right) H_c(u)\,du,
$$
which is $O_{L^p}(r^z)$ pathwise for every $p < \infty$; for $f(h) = h(e_1) + h(-e_1) - 2h(0)$, integrating $\partial_{u_1}^3 \psi(u)\,\mathbb{E}[H_c(u)]$ by parts three times recovers $-4 r^z (\widetilde{\psi}_1 * p_W')(c) + O(r^{z + 2})$. For `Track 179 Lem 2.4`, $f^{\delta, \eta}(H_0) - \mu(f^{\delta, \eta}) = \sum_{a=1}^2 (U_{\eta e_a} - I)\widetilde{J}_a^{\delta, \eta}$ with exponentially localized $L^2$ fluxes $\widetilde{J}_a^{\delta, \eta}$, closing by the same argument.

**(3)** For any $F = \sum_{a=1}^{\dim} (U_{e_a} - I) J_a$ with $J_a \in L^2(\mu)$, $g_R * F = \sum_a (g_R(\cdot - e_a) - g_R) * J_a$, so
$$
R^{\dim}\,\mathbb{E}_\mu\big|g_R * F\big|^2
\;\le\; \dim \sum_{a=1}^{\dim} R^{\dim}\int_{\mathbb{R}^{\dim}} |e^{i k_a} - 1|^2\,e^{-R^2 |k|^2}\,d\sigma_0^{J_a}(k)
\;\le\; C \sum_{a=1}^{\dim} R^{\dim - 2}\int_{\mathbb{R}^{\dim}} (R|k|)^2\,e^{-R^2|k|^2}\,d\sigma_0^{J_a}(k) \;\longrightarrow\; 0
$$
by dominated convergence (since $d\sigma_0^{J_a}$ is a finite measure with no atom at $0$ by ergodicity of $\mu$); in particular $S_F(0) = 0$ and $P_1 F = 0$ (by `Track 179` Step 5). For general $F \in L^2(\mu)$ and $H_0 \sim \mu$, self-similarity $S_{1/r}\tau_u H_0 \stackrel{\mathrm{law}}{=} \tau_{R u} H_0$ ($R = 1/r$) gives $\mathcal{I}_r(H_0; g_1) \stackrel{\mathrm{law}}{=} \frac{1}{2}((\partial_1 g_1)_R * F)(H_0)$ with Fourier multiplier $\frac{i}{2}(R k_1) e^{-R^2 |k|^2/2}$, proving (2.6). When $d\sigma_0^F(k) = (S_F(0) + o(1))(2\pi)^{-\dim}\,dk$ near $k = 0$ with $S_F(0) > 0$, substituting $w = R k$ ($dk = R^{-\dim} dw$) gives $\mathbb{E}_\mu|\mathcal{I}_r(H_0; g_1)|^2 \sim c_{\dim} S_F(0) R^{-\dim} = c_{\dim} S_F(0) r^{\dim}$ (and if a $\Delta = 1$ mode exists in 2+1D with $d\sigma_0^F(k) \sim c_0 \log(1/|k|)\,dk$ per `Track 179 Cor C`, (2.6) gives $\sim \frac{\pi c_0}{8} r^2 \log(1/r)$). $\square$

---

## 3. Approach 1 Continued: Multi-Slab Shift-Score Pairings and the All-Scale $\ell \in [r^z, 1/2]$ Term-0 / Term-1 Blow-Up Obstruction

Can pairing $F(S_{1/r} H_c)$ directly against `Track 193 Cor 18`'s shift score $S_{\mathrm{shift}}^{(1)}$ — either globally, across dyadic time slabs, or via `Track 217 (1.5)`'s $\ell$-rescaled split — extract signed cancellation beyond bulk mixing $\sigma_0$ without taking conditional $L^1$? We resolve this completely.

**Theorem 3 (Multi-Slab Shift-Score Law, Zero-Bootstrap Ceiling, and All-Scale $\ell \in [r^z, 1/2]$ Term-0 / Term-1 Blow-Up).**
*Work in $\dim \in \{1, 2\}$ on two wells $z_\pm = \pm e_1$ at prices $(0, c)$.*

1. *(Exact multi-slab shift-score decomposition.)* *For any time partition $0 = t_0 < t_1 < \dots < t_K = 1$ with slab durations $\Delta t_k = t_k - t_{k-1}$ and spatial widths $w_k = w(\Delta t_k)$, let $S_k^{(1)} \in \bigcap_{1 \le p < \infty} L^p(\mathcal{F}_{[t_{k-1}, t_k]})$ be the terminal-translation score of slab $[t_{k-1}, t_k]$ alone (mean $0$, independent across $k$, obeying $\|S_k^{(1)}\|_{L^p} \asymp w_k^{-1}$). Then for **every** weight vector $(\theta_1, \dots, \theta_K) \in \mathbb{R}^K$ with $\sum_{k=1}^K \theta_k = 1$,*
   $$
   \partial_c \phi_r(c)
   \;=\; -\frac{1}{2}\sum_{k=1}^K \theta_k\,\mathbb{E}\big[M_k(c)\,S_k^{(1)}\big],
   \qquad
   M_k(c) \;:=\; \mathbb{E}\big[F(S_{1/r} H_c) \mid \mathcal{F}_{t_k}\big] - \mathbb{E}\big[F(S_{1/r} H_c) \mid \mathcal{F}_{t_{k-1}}\big].
   \tag{3.1}
   $$
   *In particular, for every $\ell \in [0, 1/2]$ there exists an $\mathcal{F}_{1-\ell}$-measurable score $S_{\mathrm{shift}, 1-\ell}^{(1)}$ with $\sup_{\ell \in [0, 1/2]} \|S_{\mathrm{shift}, 1-\ell}^{(1)}\|_{L^p} \le C_p$ such that*
   $$
   \partial_c \phi_r(c)
   \;=\; -\frac{1}{2}\,\mathbb{E}\Big[\big(\widetilde{F}_{1-\ell}(c) - \widetilde{F}_{1-\ell}^{(A)}\big)\,S_{\mathrm{shift}, 1-\ell}^{(1)}\Big]
   \;=\; -\frac{1}{2}\,\mathbb{E}\Big[\big(\widetilde{F}_{1-\ell}(c) - \widetilde{F}_{1-\ell}^{(B)}\big)\,S_{\mathrm{shift}, 1-\ell}^{(1)}\Big].
   \tag{3.2}
   $$

2. *(Linear-$f$ recovery at $\ell = 1/2$ vs. zero bootstrap past $\sigma_0$ for nonlinear $F$.)*
   - *At $\ell = 1/2$:* Applying Cauchy–Schwarz to (3.2) yields $|\partial_c \phi_r(c)| \le C \|\widetilde{F}_{1/2}(c) - \widetilde{F}_{1/2}^{(A)}\|_{L^2}$. For **linear $f$**, mean-profile smoothness/semiconcavity (`Track 199 Thm 3(a)` & `Track 159 Thm 2.1`) gives $\|\widetilde{f}_{1/2}(c)\|_{L^2} = O(r^z)$, **recovering $O(r^z)$ cleanly and dodging `Track 217 Thm 3`**. For general nonlinear $F$ with bulk mixing rate $\sigma_0$, $\|\widetilde{F}_{1/2}(c) - \widetilde{F}_{1/2}^{(A)}\|_{L^2} = \Theta(r^{\sigma_0})$, yielding zero bootstrap past $\sigma_0$.
   - *At any small dyadic slab $[1 - 2\ell, 1 - \ell]$ ($\ell \ll 1$):* Direct Cauchy–Schwarz on (3.1) yields $\|M_k(c)\|_2 \|S_k^{(1)}\|_2 \asymp (r / w(\ell))^{\sigma_0} w(\ell)^{-1} = r^{\sigma_0} w(\ell)^{-(1 + \sigma_0)} \gg r^{\sigma_0}$. Subtracting the $\mathcal{F}_{1-2\ell}$-measurable branch selector $Z_k := \mathbf{1}_{\{\Delta_{1-2\ell}(0) \le c\}} M_k^{(A)} + \mathbf{1}_{\{\Delta_{1-2\ell}(0) > c\}} M_k^{(B)}$ restricts $M_k - Z_k$ to the interface-hit event $E_{\mathrm{hit}}(2\ell)$ (probability $\sim w(\ell)^{\alpha + A}$), yet still gives the worse-than-bulk bound
     $$
     \big|\mathbb{E}\big[(M_k(c) - Z_k)\,S_k^{(1)}\big]\big|
     \;\lesssim\; w(\ell)^{\alpha + A}\,\left(\frac{r}{w(\ell)}\right)^{\sigma_0}\,w(\ell)^{-1}
     \;=\; r^{\sigma_0}\,w(\ell)^{A - \gamma - \sigma_0} \;\gg\; r^{\sigma_0}
     \tag{3.3}
     $$
     *(since $A < \gamma$), while introducing the exact boundary jump $-\frac{1}{2}\mathbb{E}[Z_k S_k^{(1)}] = -\frac{1}{1-2\ell} p_{\Delta_{1-2\ell}(0)}(c)\,\mathbb{E}[\widetilde{F}_{1-2\ell}^{(A)} - \widetilde{F}_{1-2\ell}^{(B)} \mid \Delta_{1-2\ell}(0) = c]$.*

3. *(All-scale $\ell \in [r^z, 1/2]$ Term-0 / Term-1 blow-up theorem — generalizing `Track 198 Thm 5.1` and `Track 217 Thm 5(2)`.)* *Even for the linear second difference $f(h) = h(e_1) + h(-e_1) - 2h(0)$, put $\bar{\Delta}_\ell(y) := \mathbb{E}[\Delta(y) \mid \mathcal{F}_{1-\ell}]$. Then in `Track 217 (1.5)` (and in the boundary jump of Part 2) with linear price weight $\rho(c) = c$, the boundary term obeys the exact identity*
   $$
   -\mathbb{E}\Big[\bar{\Delta}_\ell(0)\,\big(\widetilde{f}_{1-\ell}^{(A)} - \widetilde{f}_{1-\ell}^{(B)}\big)\Big]
   \;=\; M_{2, \ell}(r) - 4\,r^z,
   \qquad
   M_{2, \ell}(r) \;:=\; r^{-\alpha}\,\mathbb{E}\Big[\big(\bar{\Delta}_\ell(r e_1) - \bar{\Delta}_\ell(0)\big)^2\Big],
   \tag{3.4}
   $$
   *where for every $\ell \in [r^z, 1/2]$ and $R_\ell = C_1 w(\ell)(1 + \log(1/r))^{H_1}$, letting $\mathcal{E}_{\mathrm{dir}}(w(\ell); K_0, \delta_0, L) \in \mathcal{F}_{1-\ell}$ be the event that the rescaled incoming branches $|\tilde{a}(w)|, |\tilde{b}(w)| \le K_0(1+|w|)^{a_0}$ satisfy $\tilde{a} - \tilde{b} \ge \delta_0$ on $B(L e_1, 3L/4)$ and $\tilde{a} - \tilde{b} \le -\delta_0$ on $B(-L e_1, 3L/4)$ ($L \ge L_0(K_0, \delta_0)$), we have unconditionally*
   $$
   M_{2, \ell}(r)
   \;\ge\; \max\!\left(\frac{4\,r^z}{P_2(R_\ell)},\;\; \frac{\delta_0^2}{4 L^2}\,r^z\,w(\ell)^{-\beta}\,\mathbb{P}\big(\mathcal{E}_{\mathrm{dir}}(w(\ell); K_0, \delta_0, L)\big)\right) - O_P(r^P).
   \tag{3.5}
   $$
   *Consequently, separating the boundary term from the shock-interval term in `Track 217 (1.5)` **fails Acid Test (i) (linear $f$)** for every $w(\ell) \ll 1$: Branch 1 alone destroys $O(r^z)$ unconditionally whenever $w(\ell) \ll 1$ (and violates $o(r^1)$ at $w(\ell) = r$ in 1+1D, and $o(r^\beta)$ in 2+1D whenever $A > \alpha$ and $w(\ell) \le r^{\alpha/A}$), while under fractal shock scaling $\mathbb{P}(\mathcal{E}_{\mathrm{dir}}(w(\ell))) \asymp w(\ell)^A$, Branch 2 gives $r^z w(\ell)^{A - \beta}$, violating Milestone 1 ($o(r^1)$) for all $w(\ell) \le r^{\gamma/(\beta - A)}$ (at benchmark $\kappa = 7/29$ and empirical $A = 0.45$: $w(\ell) \le r^{110/139} \approx r^{0.791}$).*

*Proof.*
**(1)** Writing $D_{0, 1}(z, y + u)$ via min-plus composition across the $K$ independent slabs $[t_{k-1}, t_k]$ and shifting the $k$-th slab by $D_{t_{k-1}, t_k}(x, y) \mapsto D_{t_{k-1}, t_k}(x, y + \theta_k u)$ (translating subsequent slabs by $+\theta_k u$ via translation invariance) produces the exact law of $D_{0, 1}(z, y + (\sum_k \theta_k) u) = D_{0, 1}(z, y + u)$. Differentiating the product law $\bigotimes_{k=1}^K m_k^{(\theta_k u)}$ at $u = 0$ via `Track 193 Cor 18` yields the additive score $S_{\mathrm{shift}}^{(1)} = \sum_{k=1}^K \theta_k S_k^{(1)}$, where each $S_k^{(1)}$ is $\mathcal{F}_{[t_{k-1}, t_k]}$-measurable, has mean $0$, and scales as $w_k^{-1}$ by self-similarity of $[t_{k-1}, t_k]$. Conditioning inside $\mathbb{E}[F(S_{1/r} H_c) S_k^{(1)}]$ first on $\mathcal{F}_{t_k}$ (retaining $S_k^{(1)}$) and subtracting the $\mathcal{F}_{t_{k-1}}$-measurable term $\mathbb{E}[F(S_{1/r} H_c) \mid \mathcal{F}_{t_{k-1}}]$ (orthogonal to $S_k^{(1)}$ by independence of $[t_{k-1}, t_k]$ from $\mathcal{F}_{t_{k-1}}$) proves (3.1). Choosing $K = 2$, $t_1 = 1 - \ell$, $\theta_1 = 1$, $\theta_2 = 0$, and subtracting $\widetilde{F}_{1-\ell}^{(A)}$ (which satisfies $\mathbb{E}[\widetilde{F}_{1-\ell}^{(A)} S_{\mathrm{shift}, 1-\ell}^{(1)}] = -2\partial_{u_1}|_{u=0}\mathbb{E}[F(S_{1/r}\tau_u A)] = 0$) yields (3.2).

**(2)** Immediate from (3.1)–(3.2) and `Track 199 Thm 3(a)`. For the boundary jump of $Z_k$: since $S_k^{(1)}$ is independent of $\mathcal{F}_{1-2\ell}$ and shifts the output of $[1 - 2\ell, 1]$ by $u_1$, conditioning on $\mathcal{F}_{1-2\ell}$ gives $\mathbb{E}[M_k^{(A)} S_k^{(1)} \mid \mathcal{F}_{1-2\ell}] = \partial_{u_1}|_{u=0}\widetilde{F}_{1-2\ell}^{(A)}(u)$. Applying exact parabolic shear on $[0, 1-2\ell]$ ($\Delta_{1-2\ell}(w + u) \stackrel{\mathrm{law}}{=} \Delta_{1-2\ell}(w) + \frac{2 u_1}{1 - 2\ell}$) and integrating by parts against $\mathbf{1}_{\{\Delta_{1-2\ell}(0) \le c\}}$ yields $-\frac{1}{2}\mathbb{E}[Z_k S_k^{(1)}] = -\frac{1}{1-2\ell} p_{\Delta_{1-2\ell}(0)}(c)\,\mathbb{E}[\widetilde{F}_{1-2\ell}^{(A)} - \widetilde{F}_{1-2\ell}^{(B)} \mid \Delta_{1-2\ell}(0) = c]$.

**(3)** For linear $f$, $\widetilde{f}_{1-\ell}^{(A)} - \widetilde{f}_{1-\ell}^{(B)} = r^{-\alpha} D_r^{(2)} \bar{\Delta}_\ell(0)$. By exact parabolic shear on $[0, 1-\ell]$ and $[1-\ell, 1]$ separately, $\bar{\Delta}_\ell(y) \stackrel{\mathrm{law}}{=} \bar{\Delta}_\ell(0) + 2 y_1$, so $\mathbb{E}[\bar{\Delta}_\ell(\pm r e_1)^2] = \mathbb{E}[\bar{\Delta}_\ell(0)^2] + 4 r^2$. Expanding $\mathbb{E}[(\bar{\Delta}_\ell(\pm r e_1) - \bar{\Delta}_\ell(0))^2] = 4 r^2 - 2\mathbb{E}[\bar{\Delta}_\ell(0)(\bar{\Delta}_\ell(\pm r e_1) - \bar{\Delta}_\ell(0))]$, averaging the $\pm$ signs, and dividing by $r^\alpha$ proves (3.4) identically.

For Branch 1 of (3.5), off the non-coalescence event $E_{\mathrm{nc}}(R_\ell)$ of probability $P_2(R_\ell)$, kinetic localization confines optimizers on $[1-\ell, 1]$ to $B(0, R_\ell)$ up to probability $O_P(r^P)$, so $\bar{\Delta}_\ell(r e_1) - \bar{\Delta}_\ell(0) = O_P(r^P)$ off $E_{\mathrm{nc}}(R_\ell)$; since $\mathbb{E}[\bar{\Delta}_\ell(r e_1) - \bar{\Delta}_\ell(0)] = 2 r$, Cauchy–Schwarz gives $M_{2, \ell}(r) \ge 4 r^{2-\alpha}/P_2(R_\ell) - O_P(r^P) = 4 r^z / P_2(R_\ell) - O_P(r^P)$.

For Branch 2 of (3.5), rescale $[1-\ell, 1]$ by $(w(\ell), \ell, q(\ell))$ to unit duration ($\tilde{u}_1(\tilde{h}; y) := \mathbb{E}[\tilde{T}_1 \tilde{h}(y)]$). On $\mathcal{E}_{\mathrm{dir}}(w(\ell); K_0, \delta_0, L)$, let $w_*^{\tilde{a}}$ be the minimizer of $\tilde{T}_1 \tilde{a}(L e_1)$; then $\tilde{T}_1 \tilde{a}(L e_1) - \tilde{T}_1 \tilde{b}(L e_1) \ge \tilde{a}(w_*^{\tilde{a}}) - \tilde{b}(w_*^{\tilde{a}})$, which is $\ge \delta_0$ whenever $w_*^{\tilde{a}} \in B(L e_1, 3L/4)$. Since $|\tilde{a}|, |\tilde{b}| \le K_0(1+|w|)^{a_0}$ ($a_0 < 1 < 2$), the quadratic kinetic penalty $\ge \frac{9}{32} L^2$ outside $B(L e_1, 3L/4)$ bounds the escape expectation by $C(K_0) e^{-c L^{c'}} \le \delta_0 / 2$ for $L \ge L_0(K_0, \delta_0)$, giving $\tilde{u}_1(\tilde{a}; L e_1) - \tilde{u}_1(\tilde{b}; L e_1) \ge \delta_0 / 2$. Symmetrically, testing the minimizer $w_*^{\tilde{b}}$ at $(L - N r / w(\ell)) e_1$ (where $N := \lfloor 2 L w(\ell) / r \rfloor$, so $2 L w(\ell) - N r \in [0, r) \subset [0, w(\ell)]$, keeping the point within distance $1 \le L/4$ of $-L e_1$ inside $B(-L e_1, 3L/4)$ for $L \ge 4$) gives $\tilde{u}_1(\tilde{a}; (L - N r/w(\ell)) e_1) - \tilde{u}_1(\tilde{b}; (L - N r/w(\ell)) e_1) \le -\delta_0 / 2$. Subtracting yields $\bar{\Delta}_\ell(L w(\ell) e_1) - \bar{\Delta}_\ell((L w(\ell) - N r) e_1) \ge \delta_0 q(\ell)$ on $\mathcal{E}_{\mathrm{dir}}$. Telescoping this difference into $N$ steps of length $r$, applying Cauchy–Schwarz ($\big(\sum_{j=0}^{N-1} X_j\big)^2 \le N \sum_{j=0}^{N-1} X_j^2$), taking expectation, and invoking exact shear stationarity of $\bar{\Delta}_\ell(y + r e_1) - \bar{\Delta}_\ell(y)$ gives
$$
N^2\,\mathbb{E}\Big[\big(\bar{\Delta}_\ell(r e_1) - \bar{\Delta}_\ell(0)\big)^2\Big]
\;\ge\; \delta_0^2\,q(\ell)^2\,\mathbb{P}\big(\mathcal{E}_{\mathrm{dir}}\big).
$$
Dividing by $N^2 r^\alpha$ and using $N \le 2 L w(\ell) / r$, $q(\ell)^2 / w(\ell)^2 = w(\ell)^{2\alpha - 2} = w(\ell)^{-\beta}$, and $r^2 / r^\alpha = r^z$ proves Branch 2 of (3.5). $\square$

---

## 4. Exact Nonlinear Anatomy of $F_2(h) = (D_1^{(2)} h(0))^2$: The $S_D + K(s)$ Split, Conditional-Variance Concavity Blindness, and Exact 1+1D Pitman / 3D-Bessel Non-Local Cancellation

To pinpoint the exact mathematical mechanism separating linear $f$ from general nonlinear $F$ (and separating single-scalar FPP from `Model C2` and `Swap-Symmetric Pair`), we completely analyze the prototypical purely nonlinear affine-invariant cylinder
$$
F_2(h) \;:=\; \big(h(e_1) + h(-e_1) - 2 h(0)\big)^2 \;=\; \big(D_1^{(2)} h(0)\big)^2
\tag{4.1}
$$
(whose smooth bounded truncation $F_{2, \varepsilon}(h) := \varepsilon^{-2}(1 - \cos(\varepsilon D_1^{(2)} h(0)))$ shares identical leading asymptotics as $\varepsilon \downarrow 0$). Put $I_c(y) := \mathbf{1}_{\{\Delta(y) > c\}} = \partial_c H_c(y)$, $\Delta_r^+ g(u) := g(u + r e_1) - g(u)$, $D_r^{(2)} g(u) := g(u + r e_1) + g(u - r e_1) - 2 g(u)$, $D_r^{(3)} g(u) := \Delta_r^+ D_r^{(2)} g(u)$, $S_D(u) := \frac{1}{2 r^\alpha} D_r^{(2)}(A + B)(u)$, $t_\pm := r^{-\alpha}(\Delta(\pm r e_1) - \Delta(0))$, and $D_A := r^{-\alpha} D_r^{(2)} A(0)$, $D_B := r^{-\alpha} D_r^{(2)} B(0)$.

**Theorem 4 (Exact Nonlinear $F_2$ Anatomy, Conditional-Variance Concavity Blindness, and Exact 1+1D Pitman / 3D-Bessel Core-vs-Exterior Cancellation).**

1. *(Exact $S_D + K(s)$ algebra, 3-term shear cross-term, and unconditional $u$-IBP reduction to third-difference shock asymmetry in $\dim \in \{1, 2\}$.)* *Defining*
   $$
   K(s) \;:=\; |s| - \frac{|t_+ - s| + |t_- - s|}{2},
   \tag{4.2}
   $$
   *we have $f(S_{1/r} H_{g_0 + r^\alpha s}) = S_D(0) + K(s)$ identically for all $s \in \mathbb{R}$, hence $L_{F_2}(s) = 2 S_D(0) K'(s) + (K^2)'(s)$ and $\widehat{\partial_c \phi_r^{(F_2)}}(\xi) = \mathcal{C}_r(\xi) + \mathcal{G}_r(\xi)$, where:*
   - *(Cross term via exact quadratic shear (A3)):*
     $$
     \mathcal{C}_r(\xi)
     \;=\; \underbrace{\frac{8\sin^2(\xi r)}{i\xi r^\alpha}\,\mathbb{E}\big[e^{-i\xi g_0} S_D(0)\big]}_{O(|\xi|\,r^z)}
     \;-\; \frac{2\sin(2\xi r)}{\xi r^\alpha}\,\mathbb{E}\!\left[e^{-i\xi g_0}\big(S_D(r e_1) - S_D(-r e_1)\big)\right]
     \;-\; \frac{2\cos(2\xi r)}{i\xi r^\alpha}\,\mathbb{E}\!\left[\big(\cos(\xi g_0) - 1\big)\,D_r^{(2)} S_D(0)\right];
     \tag{4.3}
     $$
   - *(Pure-gap term):* $J_0^{(K^2)} = K(+\infty)^2 - K(-\infty)^2 \equiv 0$ identically pointwise; in the Monge sector $t_- = -b \le 0 \le a = t_+$ (exact everywhere in 1+1D),
     $$
     J_1^{(K^2)} \;=\; \frac{a + b}{6}\big(a^2 - 4 a b + b^2\big) \;=\; \frac{a^3 + b^3}{6} - \frac{a^2 b + a b^2}{2};
     \tag{4.4}
     $$
   - *(Unconditional $u$-IBP third-difference reduction):* *For every $\psi \in C_c^\infty(\mathbb{R}^{\dim})$ with $\int \psi = 1$ and every $\epsilon > 0$,*
     $$
     \big(\widetilde{\psi}_1 * \partial_c \phi_r^{(F_2)}\big)(c)
     \;=\; -\frac{2}{r^{2\alpha}}\,\mathbb{E}\!\left[\int_{\mathbb{R}^{\dim}} \psi(u + r e_1)\,\big(D_r^{(3)} H_c(u)\big)\,\big(\Delta_r^+ I_c(u)\big)\,du\right]
     + O_\epsilon\big(r^{1 + c_1 - \epsilon}\big),
     \tag{4.5}
     $$
     *where the boundary-derivative term is already unconditionally $o(r^1)$ (via *Rays* Thm C + `Track 181 Thm 2(2)`), while the surviving signed integrand is odd around $c = -r$ and has unsigned $L^1$ order $r^A$ ($r^{1/2}$ in 1+1D).*

2. *(Exact conditional-variance blindness of 3D/4D joint concavity `Track 217 Thm 5(1)` & `Track 199 Thm 4`.)* *For every $\ell \in [r^z, 1/2]$, let $u_\ell(H_{1-\ell, c}; y) := \mathbb{E}[H_c(y) \mid \mathcal{F}_{1-\ell}] = \frac{|y|^2}{2\ell} + \mathbb{E}[\Psi_{1-\ell, \ell}(y, c) \mid \mathcal{F}_{1-\ell}]$ be the exact semiconcave conditional mean profile. Then*
   $$
   \phi_r^{(F_2)}(c)
   \;=\; \underbrace{r^{-2\alpha}\,\mathbb{E}\!\left[\big(D_r^{(2)} u_\ell(H_{1-\ell, c}; 0)\big)^2\right]}_{\phi_r^{\mathrm{mean}, \ell}(c)\ \asymp\ (r / w(\ell))^{2z}}
   \;+\; \underbrace{r^{-2\alpha}\,\mathbb{E}\!\left[{\rm Var}\big(D_r^{(2)} H_c(0) \mid \mathcal{F}_{1-\ell}\big)\right]}_{\phi_r^{\mathrm{var}, \ell}(c)}.
   \tag{4.6}
   $$
   *At $\ell = 1/2$, $\partial_c \phi_r^{\mathrm{mean}, 1/2}(c) = O(r^{2z})$ ($O(r^3)$ in 1+1D; $O(r^{29/9})$ in 2+1D), so 100% of any $O(r^d)$ signal lives in the conditional variance $\phi_r^{\mathrm{var}, 1/2}(c)$, to which single-point concavity $\Psi_{1-\ell, \ell}(u, c)$ (which freezes $S_{1-\ell, 1}(w, 0)$ across the stencil) is identically blind.*

3. *(Exact 1+1D Pitman $J_1$ evaluation and exact Vervaat 3D-Bessel core-vs-exterior sum rule — proving no local shock-core bound can pass $o(r^1)$ on $F_2$ even in exact 1+1D KPZ.)*
   - *(Exact 1+1D stationary two-line Pitman/Burke model):* *Let $W_+, W_-$ be independent standard two-sided Brownian motions, $X(x) := \sqrt{2} W_-(x) + 2 x$, $I(x) := \inf_{y \ge x} X(y)$, $A(x) := \frac{1}{\sqrt{2}} W_+(x) + \frac{1}{2} X(x)$, and $B(x) := A(x) - I(x)$ (so $A, B$ are coupled stationary BMs of drifts $\pm 1$ with nondecreasing gap $\Delta = I$ and $A + B = \sqrt{2} W_+ + Q$, $Q := X - I \ge 0$). Then with $a = r^{-1/2}(I(r) - I(0))$, $b = r^{-1/2}(I(0) - I(-r))$,*
     $$
     \lim_{r \downarrow 0} r^{-1/2}\,\mathbb{E}[a^3] \;=\; \lim_{r \downarrow 0} r^{-1/2}\cdot 3\,\mathbb{E}[a^2 b] \;=\; 6,
     \qquad
     \lim_{r \downarrow 0} r^{-1/2}\,\mathbb{E}\big[S_D(a^2 + b^2)\big] \;=\; 2.
     \tag{4.7}
     $$
     *Hence $r^{1/2}\mathbb{E}[J_1^{(K^2)}] = O(r^{3/2})$, whereas $-r^{1/2}\mathbb{E}[J_1^{(F_2)}] = -2 r + O(r^{3/2})$ is **strictly $\Theta(r^1)$**! Consequently, on two wells in exact 1+1D KPZ (where $\widehat{\psi}_r^{(F_2)}(0) = O(r^{3/2})$ by `Track 193 Thm 4`), **both** Term 0 ($-\mathbb{E}[g_0(D_A^2 - D_B^2)] = +2 r + O(r^{3/2})$) and Term 1 ($-r^{1/2}\mathbb{E}[J_1^{(F_2)}] = -2 r + O(r^{3/2})$) of `Track 217 (1.4)` are strictly $\Theta(r^1)$ and cancel only in sum.*
   - *(Exact 3D-Bessel shock core-vs-exterior sum rule):* *For the exact 1+1D KPZ shock tangent $\Gamma_0(v) = \frac{1}{\sqrt{2}}(W_0(v) - R_0(|v|))$ (`Track 193 §3.1`, where $R_0(|v|)$ is a two-sided 3D Bessel process with exact covariance $\mathbb{E}[R(s)R(t)] = \frac{2}{\pi}(3\sqrt{s(t-s)} + (t+2s)\arcsin\sqrt{s/t})$ for $0 \le s \le t$), the local excess $E_{F_2}(v) := \mathbb{E}[(D_1^{(2)}\Gamma_0(v))^2] - 2 = \frac{1}{2}(\mathbb{E}[(D_1^{(2)} R_0(|v|))^2] - 2)$ obeys:*
     $$
     \int_{-1}^1 E_{F_2}(v)\,dv \;>\; 0 \quad (\approx +0.90704182),
     \qquad
     E_{F_2}(v) \;=\; -\frac{32(\sqrt{2} - 1)}{15\pi}\,|v|^{-3/2} + O\big(|v|^{-5/2}\big) \quad (|v| \to \infty),
     \tag{4.8}
     $$
     *and the exact **non-local cancellation sum rule***
     $$
     \int_{-\infty}^\infty E_{F_2}(v)\,dv \;=\; \int_{-1}^1 E_{F_2}(v)\,dv + \int_{|v| \ge 1} E_{F_2}(v)\,dv \;=\; 0.
     \tag{4.9}
     $$
     *In particular, any shock-core-only estimate restricting to $|v| \le 1$ (where the stencil touches the shock) retains a strictly nonzero $+0.90704\dots\,r\,p_1(-c/2) = \Theta(r^1)$ excess even in exact 1+1D KPZ; cancelling it down to $O(r^{3/2})$ requires the entire long-range negative exterior repulsion tail $|v| \in [1, r^{-1}]$ where $H_c$ lies strictly on a single branch!*

*Proof.*
**(1)** Writing $\min(u_\pm, v_\pm + s) = u_\pm - (t_\pm - s)_+$, $-2\min(0, s) = 2(-s)_+$, $D_A = S_D(0) + \frac{t_+ + t_-}{2}$, and substituting $(x)_+ = \frac{1}{2}(x + |x|)$ yields
$$
f\big(S_{1/r} H_{g_0 + r^\alpha s}\big)
= S_D(0) + \frac{t_+ + t_-}{2} - \frac{(t_+ - s) + |t_+ - s|}{2} - \frac{(t_- - s) + |t_- - s|}{2} + (-s) + |s|
= S_D(0) + K(s).
$$
Since $K'(s) = L_{\mathrm{lin}}(s)$ has exact Fourier transform $\widehat{K'}(r^\alpha \xi) = (i\xi r^\alpha)^{-1}(2 - e^{-i\xi r^\alpha t_+} - e^{-i\xi r^\alpha t_-})$, we obtain
$$
\mathcal{C}_r(\xi) \;=\; \frac{2}{i\xi r^\alpha}\,\mathbb{E}\Big[S_D(0)\Big(2 e^{-i\xi \Delta(0)} - e^{-i\xi \Delta(r e_1)} - e^{-i\xi \Delta(-r e_1)}\Big)\Big].
$$
Shifting space by $\mp r e_1$ in the second and third terms via exact parabolic shear (A3) ($\Delta(\pm r e_1) \mapsto \Delta(0) \pm 2 r$ and $S_D(0) \mapsto S_D(\mp r e_1)$ by affine invariance of $S_D$) gives
$$
\mathcal{C}_r(\xi) \;=\; \frac{2}{i\xi r^\alpha}\,\mathbb{E}\Big[e^{-i\xi g_0}\big(2 S_D(0) - e^{-2i\xi r} S_D(-r e_1) - e^{+2i\xi r} S_D(+r e_1)\big)\Big].
$$
Applying the elementary trigonometric identity $2 S_D(0) - e^{-2i\xi r} S_D(-r e_1) - e^{+2i\xi r} S_D(+r e_1) = 4\sin^2(\xi r) S_D(0) - i\sin(2\xi r)(S_D(r e_1) - S_D(-r e_1)) - \cos(2\xi r) D_r^{(2)} S_D(0)$, noting that $\mathbb{E}[D_r^{(2)} S_D(0)] = 0$ (constant mean of $S_D$) and $\mathbb{E}[\sin(\xi g_0) D_r^{(2)} S_D(0)] = 0$ (under reflection $y \mapsto -y$ plus well swap $-e_1 \leftrightarrow +e_1$, $g_0 \mapsto -g_0$ is odd while $D_r^{(2)} S_D(0)$ is even!), yields (4.3).

For $K^2$, $K(\pm\infty) = \pm\frac{t_+ + t_-}{2} \implies J_0^{(K^2)} = K(+\infty)^2 - K(-\infty)^2 \equiv 0$. On $t_- = -b \le 0 \le a = t_+$, $K(s) = -s - \frac{a+b}{2}$ on $[-b, 0]$ and $K(s) = s - \frac{a+b}{2}$ on $[0, a]$; integrating $J_1^{(K^2)} = \int_{-b}^a (\frac{(a-b)^2}{4} - K(s)^2)\,ds$ directly yields (4.4).

For (4.5), differentiating $\phi_r^{(F_2)}(c) = r^{-2\alpha}\mathbb{E}[(D_r^{(2)} H_c(0))^2]$ in $c$ gives $\partial_c \phi_r^{(F_2)}(c) = 2 r^{-2\alpha}\mathbb{E}[(D_r^{(2)} H_c(0))(D_r^{(2)} I_c(0))]$. Convolving with $\widetilde{\psi}_1$ via exact shear gives $(\widetilde{\psi}_1 * \partial_c \phi_r^{(F_2)})(c) = 2 r^{-2\alpha}\mathbb{E}[\int \psi(u)(D_r^{(2)} H_c(u))(D_r^{(2)} I_c(u))\,du]$. Summing by parts once in $u$ ($D_r^{(2)} = \Delta_r^+ - \Delta_r^-$, $\int a(\Delta_r^+ - \Delta_r^-) b = -\int (\Delta_r^+ a)(\Delta_r^+ b)$) and expanding $\Delta_r^+(\psi D_r^{(2)} H_c) = \psi(\cdot + r e_1) D_r^{(3)} H_c + (\Delta_r^+ \psi) D_r^{(2)} H_c$ yields the main term of (4.5) plus the boundary term $-2 r^{-2\alpha}\mathbb{E}[\int (\Delta_r^+ \psi(u))(D_r^{(2)} H_c(u))(\Delta_r^+ I_c(u))\,du]$. Because $|\Delta_r^+ \psi| \le C r$, $\|D_r^{(2)} H_c(u)\|_{L^p} \le C_p r^\alpha$, and $\mathbb{P}(\Delta_r^+ I_c(u) \neq 0) \le C r^{\alpha + c_1}$ unconditionally (*Rays* Thm C + `Track 181 Thm 2(2)`), Hölder bounds the boundary term by $C_\epsilon r^{-2\alpha} \cdot r \cdot r^\alpha \cdot r^{\alpha + c_1 - \epsilon} = C_\epsilon r^{1 + c_1 - \epsilon}$, proving (4.5). Under reflection $y \mapsto r e_1 - y$ plus well swap ($A \leftrightarrow B$), $\Delta_r^+ I_c(0) \mapsto +\Delta_r^+ I_{-c-2r}(0)$ while $D_r^{(3)} H_c(0) \mapsto -D_r^{(3)} H_{-c-2r}(0)$, proving oddness around $c = -r$.

**(2)** Equation (4.6) is the law of total variance conditioned on $\mathcal{F}_{1-\ell}$, with $\mathbb{E}[H_c(y) \mid \mathcal{F}_{1-\ell}] = \frac{|y|^2}{2\ell} + \mathbb{E}[\Psi_{1-\ell, \ell}(y, c) \mid \mathcal{F}_{1-\ell}]$ by exact shear on $[1-\ell, 1]$ (`Track 217 Thm 5(1)`). Rescaling $[1-\ell, 1]$ by $(w(\ell), \ell, q(\ell))$ gives $r^{-\alpha} D_r^{(2)} u_\ell(H_{1-\ell, c}; 0) = r^{-\alpha} \frac{r^2}{\ell} (\partial_1^2 \tilde{u}_1 + O(r_{\mathrm{rem}})) = (r/w(\ell))^z (\partial_1^2 \tilde{u}_1 + O(r_{\mathrm{rem}}))$, whose square has expectation $\asymp (r/w(\ell))^{2z}$ and at $\ell = 1/2$ obeys $|\partial_c \phi_r^{\mathrm{mean}, 1/2}(c)| = \frac{1}{2}|\mathbb{E}[r^{-2\alpha}(D_r^{(2)} u_{1/2})^2 S_{\mathrm{shift}, 1/2}^{(1)}]| = O(r^{2z})$ by (3.2).

**(3)** *Pitman/Burke exact calculation (4.7):* By Pitman's $2I - X$ theorem, $A(x) = \frac{1}{\sqrt{2}} W_+(x) + \frac{1}{2} X(x)$ is a BM with drift $+1$, $B(x) = \frac{1}{\sqrt{2}} W_+(x) - \frac{1}{2}(2 I(x) - X(x))$ is a BM with drift $-1$, $Q(x) = X(x) - I(x) \sim \mathrm{Exp}(2)$ at every $x$ (since $\sup_{t \ge 0}(-\sqrt{2} W_-(t) - 2t) \sim \mathrm{Exp}(2)$), and $S_D = \frac{1}{\sqrt{2} r^{1/2}} D_r^{(2)} W_+(0) + S_D^{\mathrm{eff}}$ with $S_D^{\mathrm{eff}} := \frac{1}{2 r^{1/2}} D_r^{(2)} Q(0)$ (where $W_+$ is independent of $(X, I, Q)$ and drops out of $\mathbb{E}[S_D(a^2 + b^2)]$).

Rescale $[0, r]$ and $[-r, 0]$ to $[0, 1]$ and $[-1, 0]$ by $r^{-1/2}$, writing $q_1 := Q(r)/\sqrt{r}$ (density $2\sqrt{r} e^{-2\sqrt{r} q_1} \to 2\sqrt{r}$ on $q_1 > 0$), $q_0 := Q(0)/\sqrt{r}$, $q_{-1} := Q(-r)/\sqrt{r}$. On $[0, 1]$, as $r \downarrow 0$, the drift $2\sqrt{r}$ vanishes in the scaling limit and $X$ becomes a driftless BM of variance $2$, with $(u, y) := (\sup_{[0,1]}(X(1)-X(t)),\; -\inf_{[0,1]}(X(t)-X(0)))$ having exact reflection-principle joint density
$$
p(u, y) \;=\; \frac{u + y}{2\sqrt{\pi}}\,e^{-(u + y)^2 / 4} \qquad (u > 0,\ y > 0)
$$
(check: changing variables $s = u + y$, $y \in [0, s]$ gives marginal $s \sim \frac{s^2}{2\sqrt{\pi}} e^{-s^2/4}$ with $y \mid s \sim \mathrm{Unif}[0, s]$, and $u \sim |\mathcal{N}(0, 2)|$). Since $I(0) = \min(X(0) - y,\; X(1) - q_1)$ and $I(1) = X(1) - q_1$, we have $a = (u - q_1)_+$, and whenever $a > 0$ (i.e. $q_1 < u$), $q_0 = y$ identically! Independently on $[-1, 0]$, by time-reversal $(u_b, y_b) \stackrel{\mathrm{law}}{=} (u, y)$ gives $b = (y_b - q_0)_+$ and $q_{-1} = \max(u_b,\; q_0 + u_b - y_b) = u_b + (q_0 - y_b)_+$. Integrating over $q_1 \in (0, \infty)$ against Lebesgue measure $2\sqrt{r}\,dq_1$ (justified by uniform exponential domination from $e^{-2\sqrt{r} q_1}$ and Gaussian tails):
- $\lim_{r \downarrow 0} r^{-1/2}\mathbb{E}[a^3] = \mathbb{E}[2\int_0^u (u - q_1)^3\,dq_1] = \frac{1}{2}\mathbb{E}[u^4] = \frac{1}{2}\cdot 12 = 6$.
- $\lim_{r \downarrow 0} r^{-1/2}\cdot 3\mathbb{E}[a^2 b] = 3\,\mathbb{E}[2\int_0^u (u - q_1)^2\,dq_1 \cdot (y_b - y)_+] = 2\,\mathbb{E}[u^3 (y_b - y)_+]$. Passing to $(s, m) = (u + y, y_b)$ (joint density $\frac{s}{2\pi} e^{-(s^2 + m^2)/4}$ on $s, m > 0$, with $y$ integrated over $[0, \min(s, m)]$) and polar coordinates $(s, m) = (R\cos\theta, R\sin\theta)$ separates radial and angular integrals identically:
  $$
  2\,\mathbb{E}\big[u^3 (y_b - y)_+\big]
  \;=\; \frac{1}{\pi}\left(\int_0^\infty R^7 e^{-R^2/4}\,dR\right)\left(\int_0^{\pi/4}\cos\theta\int_0^{\sin\theta}(\cos\theta - t)^3(\sin\theta - t)\,dt\,d\theta + \int_{\pi/4}^{\pi/2}\cos\theta\int_0^{\cos\theta}(\cos\theta - t)^3(\sin\theta - t)\,dt\,d\theta\right)
  \;=\; \frac{1}{\pi}\cdot 768\cdot\frac{\pi}{128} \;=\; 6.
  $$
  Hence $\lim_{r\downarrow 0} r^{-1/2}\mathbb{E}[J_1^{(K^2)}] = \frac{1}{3}(6 - 6) = 0$.
- By symmetry $a \leftrightarrow b$, $\mathbb{E}[S_D^{\mathrm{eff}}(a^2 + b^2)] = 2\,\mathbb{E}[S_D^{\mathrm{eff}} a^2]$. Using $\mathbb{E}[q_{-1} \mid y] - 2y = \mathbb{E}[u_b] + \mathbb{E}[(y - y_b)_+] - 2y = \mathbb{E}[(y_b - y)_+] - y$ (since $\mathbb{E}[u_b] = \mathbb{E}[y_b]$ and $(y - y_b)_+ - (y_b - y)_+ = y - y_b$) and integrating $q_1 \in (0, u)$ against $2\sqrt{r} \cdot \frac{1}{2}(q_1 + q_{-1} - 2y)(u - q_1)^2$ gives
  $$
  \lim_{r \downarrow 0} r^{-1/2}\,\mathbb{E}\big[S_D^{\mathrm{eff}}(a^2 + b^2)\big]
  \;=\; 2\,\mathbb{E}\!\left[\frac{u^4}{12} + \frac{u^3}{3}\big((y_b - y)_+ - y\big)\right]
  \;=\; \left(\frac{1}{6}\mathbb{E}[u^4] - \frac{2}{3}\mathbb{E}[y u^3]\right) + \frac{2}{3}\mathbb{E}\big[u^3(y_b - y)_+\big].
  $$
  Since $y \mid s \sim \mathrm{Unif}[0, s]$, $\mathbb{E}[u^4 \mid s] = \frac{1}{5} s^4$ and $\mathbb{E}[y u^3 \mid s] = \frac{1}{20} s^4$, so $\frac{1}{6}\mathbb{E}[u^4] - \frac{2}{3}\mathbb{E}[y u^3] = (\frac{1}{30} - \frac{2}{60})\mathbb{E}[s^4] = 0$ identically, leaving $\frac{2}{3}\cdot 3 = 2$, proving (4.7).

*Vervaat 3D-Bessel exact sum rule (4.8)–(4.9):* Let $b_L$ be a standard Brownian bridge of length $L > 12$ from $0$ to $0$, viewed on the circle $\mathbb{R} / L\mathbb{Z}$. By exact cyclical invariance of Brownian bridge increments, $D_1^{(2)} b_L(v) \sim \mathcal{N}(0, 2)$ at every $v \in \mathbb{R} / L\mathbb{Z}$, so $\int_{-L/2}^{L/2} (\mathbb{E}[(D_1^{(2)} b_L(v))^2] - 2)\,dv = 0$ identically. Shifting $v \mapsto U_L + v$ by the a.s. unique global minimizer $U_L = \arg\min_{t \in [0, L]} b_L(t)$ preserves the circle integral and turns $e_L(v) := b_L(U_L + v) - b_L(U_L)$ into a standard 3D Bessel bridge $|B_3^{\mathrm{br}}(v)|$ of length $L$ (Vervaat 1979), giving
$$
\int_{-L/2}^{L/2} \Big(\mathbb{E}\big[(D_1^{(2)} e_L(v))^2\big] - 2\Big)\,dv \;=\; 0 \qquad (\forall L > 12).
$$
For $0 < s < t < L$, $(B_3^{\mathrm{br}}(s), B_3^{\mathrm{br}}(t))$ are centered 3D Gaussian vectors with marginal variances $s(L-s)/L$, $t(L-t)/L$ and correlation $\rho = \sqrt{s(L-t)/(t(L-s))}$. Direct spherical Gaussian integration gives $\mathbb{E}[|X||Y|] = \frac{2}{\pi}(3\sqrt{1-\rho^2} + (1 + 2\rho^2)\frac{\arcsin\rho}{\rho})$ for unit-variance correlated 3D Gaussians; setting $\eta := 1 - \rho^2 = \frac{L(t-s)}{t(L-s)} \in (0, 1)$ gives
$$
\mathbb{E}\big[e_L(s) e_L(t)\big] \;=\; \frac{t(L - s)}{L}\,\psi(\eta),
\qquad
\psi(\eta) \;:=\; \frac{2}{\pi}\left(3\sqrt{\eta(1-\eta)} + (3 - 2\eta)\left(\frac{\pi}{2} - \arcsin\sqrt{\eta}\right)\right).
$$
(Letting $L \to \infty$ gives the stated 3D Bessel covariance $\mathbb{E}[R(s)R(t)]$.) Differentiating twice yields $\psi(0) = 3$, $\psi'(0) = -2$, and $\psi''(\eta) = -\frac{2}{\pi}\sqrt{\eta}(1 - \eta)^{-3/2}$, hence
$$
\psi(\eta) \;=\; 3 - 2\eta - \frac{8}{15\pi}\,\eta^{5/2} - R(\eta),
\qquad 0 \le R(\eta) \le C\,\eta^{7/2} \quad (\eta \in [0, 3/4]).
$$
Substituting $s, t \in \{v - 1, v, v + 1\}$ into $\mathbb{E}[(D_1^{(2)} e_L(v))^2] - 2$, the affine part $3\frac{t(L-s)}{L} - 2(t-s)$ evaluates to $-6 + 8 = +2$, cancelling $-2$ identically! On $v \in [6, L/2]$, we have $\eta = \frac{L d}{t(L-s)} \le 3/4$ for $d = t - s \in \{1, 2\}$, and summing the $-\frac{8}{15\pi}\frac{t(L-s)}{L}\eta^{5/2} = -\frac{8}{15\pi} d^{5/2}(\frac{L}{t(L-s)})^{3/2}$ terms over the three pairs (weights $+2$ at $d = 2$, $-4$ at $d = 1$, $-4$ at $d = 1$) yields
$$
\mathbb{E}\big[(D_1^{(2)} e_L(v))^2\big] - 2
\;=\; -\frac{8}{15\pi}\big(2\cdot 2^{5/2} - 4 - 4\big)\left(\frac{L}{v(L - v)}\right)^{3/2} + O\big(v^{-5/2}\big)
\;=\; -\frac{64(\sqrt{2} - 1)}{15\pi}\left(\frac{L}{v(L - v)}\right)^{3/2} + O\big(v^{-5/2}\big),
$$
bounded in magnitude uniformly in $L > 12$ by $C (1 + |v|)^{-3/2} \in L^1(\mathbb{R})$ (with uniform $L^2$ boundedness on $|v| \le 6$). Letting $L \to \infty$ by dominated convergence (and dividing by $2$ for $\Gamma_0 = (W_0 - R_0)/\sqrt{2}$) proves both the exact tail (4.8) and the exact sum rule (4.9). Finally, for $v \in [0, 1)$, $R_+$ and $R_-$ are independent with $\mathbb{E}[R_\pm(a)] = 2\sqrt{2/\pi}\sqrt{a}$, giving $E_{F_2}(0) = \frac{1}{2}(6 + 16/\pi - 2) = 2 + 8/\pi \approx +4.546 > 0$ and $\int_{-1}^1 E_{F_2}(v)\,dv > 0$ (30-digit quadrature gives $+0.90704182105935\dots$, matching $-\int_{|v|\ge 1} E_{F_2}(v)\,dv$ to 19+ digits). $\square$

---

## 5. Complete 3-Model Acid Test (`Linear f`, `Model C2`, `Swap-Symmetric Pair`)

We explicitly test **all five** candidate signed mechanisms (**S1:** $c$-Fourier pinned-tie/Hessian identity, Thm 1; **S2:** $u$-IBP + divergence closure, Thm 2; **S3:** global/multi-slab shift-score pairing, Thm 3(1)–(2); **S4:** intermediate-scale / Term-0–Term-1 split, Thm 3(3) & Thm 4(3); **S5:** 3D/4D joint concavity lift, Thm 4(2)) against all three models of the Acid Test.

**Theorem 5 (Exact Acid-Test Evaluations for `Linear f`, `Model C2`, and `Swap-Symmetric Pair`).**

1. *(Acid Test (i): Linear second difference $f(h) = h(e_1) + h(-e_1) - 2h(0)$.)*
   - **S1, S2, S3 ($\ell = 1/2$), and S5 ($\ell = 1/2$)** all **PASS** cleanly at exact $O(r^z)$ ($-4 r^z p_W'(c)$ in S1 & S2; pathwise $O_{L^p}(r^z)$ in S2), completely dodging `Track 217 Thm 3`.
   - **S4** (any $\ell$-split separating boundary jumps from shock intervals at $w(\ell) \ll 1$, or Term-0 vs. Term-1) **FAILS** Acid Test (i) by Theorem 3(3).

2. *(Acid Test (ii): Single-scalar `Model C2` at $q = 7/5, \kappa = 7/29$, where $\alpha_q = 49/93$, $\gamma_q = 44/93$, $\beta_q = 88/93 < 1$, $z_q = 203/93$.)*
   - For **linear $f$**, $\partial_c \phi_r^{(f)}(c) = O(r^{2 - \alpha_q}) = O(r^{137/93}) = o(r^1)$ holds even in `Model C2` (confirming that linear $f$ cannot detect `Model C2`!).
   - For **nonlinear $F_2(h) = (D_1^{(2)} h(0))^2$**, exact quadratic shear (A3) fails ($q = 7/5 \neq 2$): on branch $A^{(q)}(y) = D_{0,1}^{(q)}(-e_1, y)$, the local slope at $y = u$ is $v_A(u) = |u + e_1|^{q-2}(u + e_1)$ (rescaled slope $r^{\gamma_q} v_A(u)$), and the leaked quadratic tilt mode $\mu_{ij}(F_2) = c_{F_2} \delta_{ij} \neq 0$ (`Track 165 §3`) gives
     $$
     \mathbb{E}\big[F_2(S_{1/r}\tau_u A^{(q)})\big] - \mu^0(F_2) \;=\; \frac{c_{F_2}}{2}\,|u + e_1|^{4/5}\,r^{88/93} + o\big(r^{88/93}\big).
     \tag{5.1}
     $$
     Hence: (a) even on a **single well** $A^{(q)}$, $\mathbb{E}[\mathcal{I}_r(A^{(q)}; \psi)] = \frac{c_{F_2}}{4} r^{88/93}\int (\partial_{u_1}\psi(u)) |u + e_1|^{4/5}\,du + o(r^{88/93}) = \Theta(r^{88/93}) \gg r^1$ (explicitly violating Theorem 2(1)); and (b) on two wells $z_\pm = \pm e_1$ at any nonzero terminal center $u = u_1 e_1$ ($u_1 \in (0, 1/2)$), or on asymmetric wells $z_- = -e_1, z_+ = +2e_1$ at $u = 0$, the two branches carry distinct $r^{88/93}$ amplitudes ($|u + e_1|^{4/5} \neq |u - e_1|^{4/5}$), giving
     $$
     \partial_c \phi_r^{(F_2)}(c) \;=\; -\frac{c_{F_2}}{2}\,p_W^{(q)}(c)\,\Big(|u - e_1|^{4/5} - |u + e_1|^{4/5}\Big)\,r^{88/93} + o\big(r^{88/93}\big) \;=\; \Theta\big(r^{88/93}\big) \;\gg\; r^1.
     \tag{5.2}
     $$
     Thus **S1, S2, S3** all actively require exact quadratic shear (A3) (failing verbatim on `Model C2`), whereas **S5** (single-point tilt concavity) survives in `Model C2` (`Track 199 Thm 5(c)`).

3. *(Acid Test (iii): `Swap-Symmetric Pair` in 1+1D [$\beta = 1$] and 2+1D [$\beta = 11/9$].)* *Consider two independent copies $(H_{c_1}^{(1)}, H_{c_2}^{(2)})$ of the exact two-well profile and the swap-symmetric, diagonal-affine-invariant quadratic cylinder*
   $$
   F_{\mathrm{diag}}\big(h^{(1)}, h^{(2)}\big) \;:=\; \Big(\big(h^{(1)}(e_1) - h^{(1)}(0)\big) - \big(h^{(2)}(e_1) - h^{(2)}(0)\big)\Big)^2.
   \tag{5.3}
   $$
   *Writing $\delta_k := r^{-\alpha}(H_{c_k}^{(k)}(r e_1) - H_{c_k}^{(k)}(0))$ and $m(c) := 1 - 2\mathbb{P}(W(0) > c)$ ($m'(c) = 2 p_W(c) > 0$), independence of the two copies yields the exact two-well formula*
   $$
   \partial_{c_1}\phi_r^{\mathrm{pair}}(c_1, c_2)
   \;=\; \partial_{c_1}{\rm Var}(\delta_1) + 4\,r^\beta\,p_W(c_1)\big(m(c_1) - m(c_2)\big) + O\big(r^{\gamma + z}\big),
   \tag{5.4}
   $$
   *and at $c_2 = 0$ ($m(0) = 0$) the exact zero-frequency deficit $\int_{\mathbb{R}} (\phi_r^{\mathrm{pair}}(c_1, 0) - \phi_r^{\mathrm{pair}}(\infty, 0))\,dc_1 = -4 r^\beta \int_{\mathbb{R}} \mathbb{P}(W(0) > c)\mathbb{P}(W(0) \le c)\,dc + O(r^z) = -c_* r^\beta \neq 0$. Consequently:*
   - *In **2+1D** ($\beta = 11/9$): $\partial_{c_1}\phi_r^{\mathrm{pair}} = \Theta(r^{11/9}) = o(r^1)$ **PASSES** Milestone 1 ($d = 1$), while **FAILING** Milestone 2 ($d = 11/9$);*
   - *In **1+1D** ($\beta = 1$, where $\partial_{c_1}{\rm Var}(\delta_1) = O(r^{3/2})$ in exact KPZ): $\partial_{c_1}\phi_r^{\mathrm{pair}} = 4 r^1 p_W(c_1)(m(c_1) - m(c_2)) + O(r^{3/2}) = \Theta(r^1)$ **FAILS** 1+1D $d = 1$ — while every divergence $F \in \mathrm{Div}$ in Theorem 2(2) still satisfies $o(r^1)$ even on 1+1D `Swap-Symmetric Pair` (since $F_{\mathrm{diag}} \notin \overline{\mathrm{Div}}$ has $S_{F_{\mathrm{diag}}}(0) > 0$).*

*Proof.*
**(1)** Follows directly from Theorems 1(3), 2(2), 3(2)–(3), and 4(2).

**(2)** In `Model C2`, $D_{0,1}^{(q)}(z, y) = \frac{|y - z|^q}{q} + S_{0,1}^{(q)}(z, y)$ ($q = 7/5$). At $y = u$ ($|u| < 1/2$), the deterministic cost from $-e_1$ has gradient $v_A(u) = |u + e_1|^{q-2}(u + e_1)$, so $r^{-\alpha_q}(\mathsf{k}_1^{(q)}(-e_1, u + r x) - \mathsf{k}_1^{(q)}(-e_1, u)) = r^{1-\alpha_q} v_A(u)\cdot x + O(r^{2-\alpha_q}) = r^{\gamma_q} v_A(u)\cdot x + O(r^{137/93})$. Since $\mu^v \circ K_W = \mu^{W^{-\gamma_q} v}$ (`Track 165 §3`) and $\mu^v(F_2) = \mu^0(F_2) + \frac{1}{2} c_{F_2}|v|^2 + o(|v|^2)$ ($c_{F_2} \neq 0$, isotropic), evaluating at $v = r^{\gamma_q} v_A(u)$ gives (5.1) (noting $|v_A(u)|^2 = |u + e_1|^{2(q-1)} = |u + e_1|^{4/5}$ and $2\gamma_q = \beta_q = 88/93$). Integrating against $\frac{1}{2}\partial_{u_1}\psi(u)$ gives $\Theta(r^{88/93})$ on the single well $A^{(q)}$. On two wells $z_\pm = \pm e_1$ at terminal center $u = u_1 e_1$ ($u_1 \in (0, 1/2)$), as $c$ varies, branch $B^{(q)}$ wins with probability $\mathbb{P}(\Delta^{(q)}(u) > c)$ (derivative $-p_W^{(q)}(c)$) and carries local expectation $\mu^0(F_2) + \frac{1}{2} c_{F_2}|u - e_1|^{4/5} r^{88/93} + o(r^{88/93})$, while branch $A^{(q)}$ carries $|u + e_1|^{4/5}$, yielding (5.2).

**(3)** For $F_{\mathrm{diag}}$, independence of Copy 1 and Copy 2 gives $\phi_r^{\mathrm{pair}}(c_1, c_2) = \mathbb{E}[(\delta_1 - \delta_2)^2] = {\rm Var}(\delta_1) + {\rm Var}(\delta_2) + (\mathbb{E}[\delta_1] - \mathbb{E}[\delta_2])^2$. From $\mathbb{E}[H_c(y)] = \frac{1}{2}|y|^2 + y_1 + \frac{1}{2} + \phi(c - 2 y_1)$ with $\phi'(s) = \mathbb{P}(W(0) > s)$ (`Track 217 §3`), we get
$$
\mathbb{E}[\delta_k]
\;=\; r^{-\alpha}\left(\frac{r^2}{2} + r + \phi(c_k - 2 r) - \phi(c_k)\right)
\;=\; r^{1-\alpha}\big(1 - 2\mathbb{P}(W(0) > c_k)\big) + O\big(r^{2-\alpha}\big)
\;=\; r^\gamma\,m(c_k) + O(r^z).
$$
Squaring $\mathbb{E}[\delta_1] - \mathbb{E}[\delta_2] = r^\gamma(m(c_1) - m(c_2)) + O(r^z)$ and differentiating in $c_1$ (using $m'(c_1) = 2 p_W(c_1)$ and $2\gamma = \beta$) proves (5.4). At $c_2 = 0$, $m(0) = 0$ and $m(\pm\infty)^2 = 1$, so $m(c_1)^2 - 1 = -4\mathbb{P}(W(0) > c_1)\mathbb{P}(W(0) \le c_1) < 0$ integrates to $-c_* < 0$. $\square$

### Master Acid-Test Diagnostic Table

| Signed Mechanism | Acid Test (i): Linear $f$ (Dodges `217 Thm 3`?) | Acid Test (ii): `Model C2` ($q = 7/5$, $\beta_q = \frac{88}{93} < 1$) | Acid Test (iii): `Swap-Symmetric Pair` (2D $d=1$ vs. 1D $d=1$) | General Nonlinear $F_2$ ($S_{F_2}(0) > 0$) Verdict |
| :--- | :---: | :---: | :---: | :--- |
| **S1:** $c$-Fourier pinned-tie / Hessian split (Thm 1) | **PASS** ($-4 r^z p_W'(c)$, 1 line) | **DETECTS** (shear breaks; $\Theta(r^{88/93})$ on $F_2$) | **SEPARATES** (2D $O(r^{11/9})$, 1D $\Theta(r^1)$) | **OPEN:** $\mathcal{T}_1, \mathcal{T}_2$ each $\Theta(r^{A-\alpha})$; coupled cancellation needed |
| **S2:** $u$-IBP + divergence closure (Thm 2) | **PASS** (pathwise $O_{L^p}(r^z)$!) | **DETECTS** ($\mathbb{E}[\mathcal{I}_r(A^{(q)})] = \Theta(r^{88/93})$) | **CONSISTENT** ($\mathrm{Div}$ has $P_1 = 0$; $F_{\mathrm{diag}} \notin \mathrm{Div}$) | **BLOCKED** on $S_F(0) > 0$: cohomological wall + $\Omega(r^{\dim/2})$ pathwise floor |
| **S3:** Global / multi-slab shift-score pairing (Thm 3(1)–(2)) | **PASS** at $\ell = 1/2$ ($O(r^z)$) | **DETECTS** (score identity needs A3; $\Theta(r^{88/93})$) | **CONSISTENT** ($\|\widetilde{F}_{1/2}\|_2 = \Theta(r^\beta)$) | **CIRCULAR:** returns $\sigma_0$ at $\ell = 1/2$; blows up as $w(\ell)^{A-\gamma-\sigma_0}$ for $\ell \ll 1$ |
| **S4:** $\ell$-split / Term-0–Term-1 split (Thm 3(3), 4(3)) | **FAILS** for $w(\ell) \ll 1$ ($M_{2,\ell} \gtrsim r^z w(\ell)^{A-\beta}$) | N/A (already fails on linear $f$) | N/A (already fails on linear $f$) | **DEAD** even in exact 1+1D KPZ ($-2r$ vs. $+2r$ in $J_1/J_0$; $+0.907$ vs. $-0.907$ in 3D Bessel!) |
| **S5:** 3D / 4D joint concavity lift (Thm 4(2)) | **PASS** at $\ell = 1/2$ ($O(r^z)$) | **FAILS TO EXCLUDE** (tilt concavity holds in `C2`!) | **FAILS TO EXCLUDE** 1D pair (holds per copy) | **BLIND** to conditional variance $\phi_r^{\mathrm{var}, \ell}$ carrying 100% of nonlinear $O(r^d)$ signal |

---

## 6. Exact Surviving Frontier for Signed Pairings on `Track 193 Thm 13`

Our five theorems cleanly close all divergence/linear tests and eliminate every conditional-$L^1$, pathwise-$|\mathcal{I}_r|$, shift-score Cauchy–Schwarz, intermediate-scale Term-0/Term-1, shock-core-only, and single-point-concavity detour on `Track 193 Thm 13`. What survives is razor-sharp:

1. **Exact irreducible target for nonlinear $F_2(h) = (D_1^{(2)} h(0))^2$ (zero-BM 1+1D and 2+1D $d = 1$):** By Theorem 4(1) eq. `(4.5)`, after one exact $u$-summation by parts that already disposes of the boundary term at $O(r^{1 + c_1 - \epsilon}) = o(r^1)$ unconditionally, the **sole surviving signed object** is the third-difference shock-asymmetry integral
   $$
   \mathcal{M}_r^{(F_2)}(c; \psi) \;=\; -\frac{2}{r^{2\alpha}}\,\mathbb{E}\!\left[\int_{\mathbb{R}^{\dim}} \psi(u + r e_1)\,\big(D_r^{(3)} H_c(u)\big)\,\big(\Delta_r^+ I_c(u)\big)\,du\right] \;=\; o(r^1)
   \tag{6.1}
   $$
   (equivalently, in $c$-Fourier space Theorem 1(2) & Theorem 4(1), cancelling $\mathcal{C}_{r,2}(\xi) + \mathcal{C}_{r,3}(\xi) + \mathcal{G}_r(\xi) = o(r^1)$ on $|\xi| \le r^{-\epsilon}$).
2. **Exact physical lesson of Theorem 4(3) (Core-vs-Exterior Cancellation):** In 1+1D KPZ, the vanishing of the $O(r^1)$ excess of $F_2$ is NOT a local property of the shock core $|v| \le 1$ (which carries a strictly positive $+0.90704\dots\,r\,p_1(-c/2)$ excess) — it is a **non-local global conservation identity** (`Vervaat` shift invariance of Brownian increments on $[-L, L]$) cancelling the local V-crease at $|v| \le 1$ against the long-range $-\frac{32(\sqrt{2}-1)}{15\pi}|v|^{-3/2}$ exterior repulsion on $1 \le |v| \ll r^{-1}$. Any genuinely successful signed proof of (6.1) — whether via `Track 193 Thm 13` on two wells or via `Track 179 Thm B`'s static time-$0$ variance bound $I_0^{F_2}(R) = o(R^{-2}\log R)$ — must therefore couple the local shock-wall crease directly to the non-local single-branch exterior relaxation (actively invoking exact quadratic shear (A3) to break `Model C2`, and in 1+1D / 2+1D $d = 11/9$ invoking single-scalar min-plus coupling to break `Swap-Symmetric Pair`).

---

## 7. Verification and Hygiene Notes

- All rational exponent identities ($\alpha + 1 = 25/18$, $\alpha + \beta = z = 29/18$, $3\alpha = 7/6 > 1$, $2z = 29/9$, `Model C2` $\alpha_q = 49/93, \gamma_q = 44/93, \beta_q = 88/93 < 1, 2 - \alpha_q = 137/93, z_q = 203/93$, and $A = 0.45$ threshold $\gamma/(\beta - A) = 110/139$), all symbolic integrations for $J_1^{(K^2)}$ (eq. `(4.4)`), the exact polar constants $6$ and $2$ of the 1+1D Pitman/Burke model (eq. `(4.7)`), and the exact 3D Bessel bridge asymptotic $-\frac{64(\sqrt{2}-1)}{15\pi}(\frac{L}{v(L-v)})^{3/2}$ and 30-digit quadrature check of the sum rule $\int_{-\infty}^\infty E_{F_2}(v)\,dv = 0$ (eqs. `(4.8)–(4.9)`) were independently verified analytically and cross-checked using single-core Python (`fractions`, `sympy`, `mpmath`).
- Zero read-only files inside `FPP-3d` were modified; all proofs of Theorems 1–3, Theorem 4(1)–(2), and Theorem 5 are 100% Brownian-free and integrability-free (Brownian/Pitman/3D-Bessel structure enters exclusively in Theorem 4(3)'s exact 1+1D benchmark no-go evaluation).

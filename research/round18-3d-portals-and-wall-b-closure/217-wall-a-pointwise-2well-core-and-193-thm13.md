# Track 217 · Pointwise Exposed-Site Mass (`Track 193 Thm 13`) and the Irreducible Two-Well Core $\mathcal{I}_2(r)$: Multi-Scale Resampling Laws, Conditional $L^1$-Amplification Obstruction, Duration/Concavity Audits, and $d = 1$ vs. $d = 11/9$ Separation

*Round 18, Squad II investigation of `Track 193` (§9 `Thm 13`, `Lem 14`, `(43)–(47)`; §11 `Lem 16 (53)`, `Cor 18`; §12 `Thm 19 (55)–(57)`; §13 `Thm 20 (58)–(64)`), `Track 198` (`Thms 1.1, 2.1, 3.1, 4.1, 5.1, 5.2`; excluding the retracted RHS of `Cor 1.2 (1.8)`), `Track 199` (`Thms 1–5`), `Track 162` (`Thm 8`, `Prop 9`, §8 `(24)–(25)`), `Track 179` (`Thms A–B`, `Cor C`), `Track 183` (`Thm 5.1`), `Track 200` (`Prop 3.2(3)` with `Track 210` fix), `Track 165` (`Model C2`), and `Track 168` (`1D-Emb`).*

---

## 0. Executive Summary and Ruthlessly Honest Verdict

**Target.** Attack `Track 193 Theorem 13`'s pointwise exposed-site signed mass criterion
$$
\mathcal{D}_{r, F}(h_p)(\{z_+\})
\;:=\; \mathbb{E}\!\left[\sum_i f_i\big((r^{-\alpha} T_1 h_p(r x_j))_j\big)\,\mathbf{1}_{\{X_i = z_+\}}\right]
\;=\; o\big(r^{\alpha + d}\big) \qquad (r \downarrow 0)
\tag{0.1}
$$
on its minimal nontrivial reduction — **two deterministic wells** $z_\pm = \pm e_1$ at fixed prices $(0, c)$ — in both **1+1D without Brownian motion** ($d = \beta_{1D} = 1$, $\alpha + d = 3/2$) and **2+1D at Milestone 1** ($d = 1$, $\alpha + 1 = 25/18$ at benchmark $\kappa = 7/29$, versus Milestone 2 $d = \beta = 11/9$, $\alpha + \beta = z = 29/18$), testing all three Round 17 mechanisms against the barrier suite (`Swap-Symmetric Pair`, `Localized C1b**`, `Model C2`, `1D-Emb`).

**Ruthlessly Honest Headline Verdict.** Neither **1+1D Brownian-free `(TI)` past $d = 1$** nor **2+1D Wall A Milestone 1 ($d = 1$, $o(r^{25/18})$)** closes from `Track 193 Thm 13` combined with any of the three Round 17 mechanisms (multi-scale geometric resampling + `Track 193 Lem 16 & Thm 20`, duration smoothness + `Track 199 Thm 1 & Track 193 Cor 18`, or 4D/3D joint concavity + `Track 199 Thm 4 & Track 179 Thm A`). Rather than leaving heuristic gaps, we establish **five rigorous theorems** that resolve the exact single-scale vs. multi-scale exponent landscape at $d = 1$ and $d = 11/9$, uncover a sharp **unconditional conditional $L^1$-amplification obstruction** to multi-scale conditioning, prove exact two-well identities for `Track 193 Thm 13`, and map the complete 4-axis structural separation between Milestone 1 ($d = 1$) and Milestone 2 ($d = 11/9$).

### Master Scorecard of Proved Results

| # | Result | Dimension / Scope | Status | Core Mathematical Meaning |
| :--- | :--- | :--- | :---: | :--- |
| **Theorem 1** (§1) | Exact two-well anatomy of $\mathcal{D}_{r, F}(h_c)(\{+e_1\})$: $r^\alpha$-derivative law, parabolic shear reduction, `Track 193 Cor 18` shift-score identity, exact zero-cutoff drop-vs-two-well integral $-\mathbb{E}[g_0 J_0] - r^\alpha\mathbb{E}[J_1]$, $\ell$-rescaled split, and 1+1D pointwise disintegration | $\dim \in \{1, 2\}$, zero BM | **Proved** | Fixes the exact $r^\alpha$ scaling ($\mathcal{D}_{r, F} = r^\alpha \partial_c \phi_r(c)$); shows `Track 193 Thm 13` on $k=2$ wells in 1+1D is literally the pointwise-in-$y_0$ form $\mathbb{E}[Q_F(S_{1/r}\Gamma) \mid Y(0) = y_0] = o(r^{1/2})$ of `Track 198 Thm 4.1` |
| **Theorem 2** (§2) | Closed-form $k$-scale resampling law $E_k(\theta) = 1 - (1 + \theta + \dots + \theta^k)^{-1}$, exact 2+1D $d = 1$ single-scale Golden-Ratio Obstruction ($\frac{1-A}{A} > \frac{7}{11} > \frac{11}{18} \ge A$), resolution of `Track 198 Prop 4.2(1)`'s factor-of-2 / $11/7$ wall at $k = 2$, and exact $k \to \infty$ ceiling $\min(\theta, 1) - \eta_{\mathrm{sh}}$ | $\dim \in \{1, 2\}$, zero BM | **Proved** | Answers the 2+1D $d=1$ single-scale question completely: at $\eta_{\mathrm{sh}} = 0$, $k=1$ asks $\theta > \frac{7}{11} < 1$ (below $c_{\mathrm{TV}}=1$), yet STILL fails unconditionally against coalescence ($\frac{1-A}{A} > A$) and bulk mixing ($\sigma_0 > \frac{247}{198} > \beta$); $k=2$ breaks the $c_{\mathrm{TV}}=1$ wall even in 1+1D ($E_2(1) = \frac{2}{3} > \frac{1}{2}$), but NO $k \le \infty$ beats $\theta_{\mathrm{rem}} - \eta_{\mathrm{sh}}$ |
| **Theorem 3** (§3) | Unconditional **Conditional $L^1$-Amplification Obstruction** $\int_{\mathbb{R}} \mathbb{E}[|\mathbb{E}[\sum_i f_i \mathbf{1}_{X_i=+e_1} \mid \mathcal{F}_{1-\ell}]|]\,dc \ge c r^2 / \mathbb{E}[\mathrm{osc}_{B(0, R_\ell)} \Delta_{1-\ell}]$ and Mechanism 1 (`Track 193 Thm 20` + `Lem 16` + `§9.1`) barrier | $\dim \in \{1, 2\}$, zero BM | **Proved** | Even for the elementary linear second difference (true signed mass $-4 r^2 p_W'(c) + O(r^4) = O(r^2)$!), taking conditional $L^1$-norms at scale $w(\ell)$ blows up past $r^{3/2}$ for $w(\ell) \le r^{1/2}$ (1+1D), past $r^{29/18}$ unconditionally for $w(\ell) \le r^{\alpha/(\alpha+c_1)}$ (2+1D $d=\beta$), and past $r^{25/18}$ for $w(\ell) \le r^{\gamma/(\alpha+A)}$ when $A > 2/9$ (and $\ge 4r$ at $\ell = 0$); `Thm 20` + `§9.1` never pass $\max(A, \sigma_0)$ |
| **Theorem 4** (§4) | Mechanism 2 Audit: exact 4-parameter Euler homogeneity degeneracy, duration-derivative spectral blindness of `Track 199 Thm 1` & `Track 193 Cor 18`, zero-merger degeneracy ($\mu_{\mathrm{mrg}} \equiv 0$) on $k=2$ wells, and product-model survival | $\dim \in \{1, 2\}$, zero BM | **Proved** | Any eigenmode $\Phi \in E_{\mathrm{aff}}^{\le d}$ satisfies the Euler scaling PDE identically and obeys `Track 199 Thm 1` at $O(r^\Delta t^{-j}) \ll O(t^{-j})$; at $h = r^z$, the $r^z$ factor in `Thm 1` cancels identically; all Mechanism 1–2 estimates hold verbatim in `Swap-Symmetric Pair` and `Localized C1b**` |
| **Theorem 5** (§5–§6) | Mechanism 3 & Part B Audit: exact 3D joint concavity of $\Psi_{1-\ell, \ell}(u, c)$ on two wells, separated-tube variance upgrade of `Track 198 Thm 5.1(3)` toward 2+1D $d = 1$, and complete 4-model / 4-axis structural map separating $d = 1$ ($o(r^{25/18})$) from $d = 11/9$ ($o(r^{29/18})$) | $\dim \in \{1, 2\}$, zero BM | **Proved** | 3D concavity gives $\mathbb{E}|\nabla_u \mathbf{1}_{z_*=+e_1}| \le C \ell^{-1/2}$ ($O(r^{\alpha/2})$ at $\ell = r^z$; `199 Thm 4(b)` gives $O((\log)^C r^\alpha)$), both short of $o(r^{25/18})$ and satisfied by single-scalar `Model C2` ($\beta_q = 88/93 < 1$); clarifies exact behavior of `Swap-Symmetric Pair`, `Localized C1b**`, `Model C2`, and `1D-Emb` |

---

## 1. Exact Two-Well Anatomy of `Track 193 Theorem 13` (1+1D & 2+1D)

Work in the self-similar continuum directed FPP setting of `Track 159 §1` in transverse dimension $\dim \in \{1, 2\}$ with exponents $(\kappa, \xi, z, \alpha, \gamma, \beta)$ obeying $2\xi = 1 + \kappa$, $z = 1/\xi = 2 - \alpha = 1 + \gamma$, $\alpha = 2\kappa/(1+\kappa)$, $\gamma = 1 - \alpha$, and $\beta = 2\gamma$:
- **1+1D ($\dim = 1$):** $\kappa = 1/3$, $\xi = 2/3$, $z = 3/2$, $\alpha = \gamma = 1/2$, $\beta_{1D} = 1$, $\alpha + \beta_{1D} = 3/2 = z$.
- **2+1D ($\dim = 2$, benchmark $\kappa = 7/29$):** $\xi = 18/29$, $z = 29/18$, $\alpha = 7/18$, $\gamma = 11/18$, $\beta = 11/9$, with
  $$
  \alpha + 1 = \frac{25}{18} \;<\; z = \alpha + \beta = \frac{29}{18},
  \qquad z - (\alpha + 1) = \gamma - \alpha = \frac{2}{9}.
  \tag{1.1}
  $$
Fix two deterministic starting sites $z_- = -e_1$ (price $0$) and $z_+ = +e_1$ (price $c \in \mathbb{R}$) at time $0$, writing $h_c$ for the two-well initial price list ($+\infty$ elsewhere), and set
$$
A(y) := D_{0,1}(-e_1, y), \qquad B(y) := D_{0,1}(+e_1, y), \qquad
\Delta(y) := A(y) - B(y), \qquad H_c(y) := \min\big(A(y),\; c + B(y)\big).
\tag{1.2}
$$
Let $F(g) = f((g(x_j))_j)$ be a real smooth bounded centered affine-invariant cylinder on a finite stencil $\{x_j\} \subset B_{R_*}$ with bounded first derivatives $f_i = \partial_i f$ ($\sum_i f_i = 0$, $\sum_i x_i f_i = 0$). Write $(S_{1/r} g)(x) := r^{-\alpha} g(r x)$ ($r = 1/W \in (0, 1/(4 R_*))$), $\phi_r(c) := \mathbb{E}[F(S_{1/r} H_c)]$, $\phi_r^{\mathrm{drop}} := \mathbb{E}[F(S_{1/r} D_{0,1}(0, \cdot))]$, and let $X_i \in \{-e_1, +e_1\}$ be the a.s. unique minimizer of $H_c(r x_i)$ (`Track 193 §9.1`).

**Theorem 1 (Exact Two-Well Anatomy of Pointwise Exposed-Site Mass, Zero BM).**
*In every dimension $\dim \in \{1, 2\}$, for the two-well profile (1.2) and every smooth bounded affine-invariant cylinder $F$ as above:*

1. *(Exact $r^\alpha$-derivative law, parabolic shear reduction, and `Track 193 Cor 18` shift-score representation.)* *There exists a universal random variable $S_{\mathrm{shift}}^{(1)} \in \bigcap_{1 \le p < \infty} L^p$ (the terminal-translation score of the unit-slab cost array on $B_2 \times B_{1/4}$ from `Track 193 Cor 18`, independent of $r, c, F$ with $\mathbb{E}[S_{\mathrm{shift}}^{(1)}] = 0$) such that for every $c \in \mathbb{R}$ and $r \in (0, 1/(4 R_*))$,*
   $$
   \begin{aligned}
   \mathcal{D}_{r, F}(h_c)(\{+e_1\})
   &\;=\; -\mathcal{D}_{r, F}(h_c)(\{-e_1\})
    \;=\; r^\alpha\,\partial_c \phi_r(c) \\
   &\;=\; -\frac{1}{2}\,r^\alpha\,\partial_{u_1}\Big|_{u=0}\mathbb{E}\Big[F\big(S_{1/r} \tau_u H_c\big)\Big]
    \;=\; -\frac{1}{2}\,r^\alpha\,\mathbb{E}\Big[\big(F(S_{1/r} H_c) - \mu(F)\big)\,S_{\mathrm{shift}}^{(1)}\Big].
   \end{aligned}
   \tag{1.3}
   $$
   *In particular, the pointwise criterion (0.1) of `Track 193 Thm 13` on two wells is strictly equivalent to $\partial_c \phi_r(c) = o(r^d)$ (note the mandatory factor $r^\alpha$ separating $\mathcal{D}_{r, F}$ from $\partial_c \phi_r$). Moreover, $\mathbb{E}[F(S_{1/r} \tau_u H_c)] = \phi_r(c - 2 u_1)$ for all $u = (u_1, u_\perp) \in \mathbb{R}^{\dim}$, $\lim_{c \to \pm\infty} \phi_r(c) = \phi_r^{\mathrm{drop}}$, and $\int_{-\infty}^\infty \partial_c \phi_r(c)\,dc = 0$ identically.*

2. *(Exact zero-cutoff drop-vs-two-well integral identity and $\ell$-rescaled split.)* *Set $g_0 := \Delta(0)$, $u_j := r^{-\alpha}(A(r x_j) - A(0))$, $v_j := r^{-\alpha}(B(r x_j) - B(0))$, $L(s) := \frac{d}{ds} f((\min(u_j, v_j + s))_j)$, and $J_k := \int_{\mathbb{R}} s^k L(s)\,ds$ as in `Track 162 §8 (24)–(25)`. Then with zero smooth cutoff,*
   $$
   \int_{-\infty}^\infty \big(\phi_r(c) - \phi_r^{\mathrm{drop}}\big)\,dc
   \;=\; -\mathbb{E}\big[g_0\,J_0\big] - r^\alpha\,\mathbb{E}\big[J_1\big].
   \tag{1.4}
   $$
   *For any intermediate split time $1 - \ell \in [1/2, 1 - r^z]$ ($w(\ell) = \ell^\xi$, $q(\ell) = w(\ell)^\alpha$, $r_{\mathrm{rem}} = r / w(\ell) = 1/W_{\mathrm{rem}}$), setting $A_*(w) := D_{0, 1-\ell}(-e_1, w)$, $B_*(w) := D_{0, 1-\ell}(+e_1, w)$, $\Delta_* := A_* - B_*$, $R_\ell := C w(\ell)(1 + \log(1/r))^H$, $M_- := \min_{B(0, R_\ell)} \Delta_*$, $M_+ := \max_{B(0, R_\ell)} \Delta_*$, $\widetilde F_*(c) := \mathbb{E}[F(S_{1/r} H_c) \mid \mathcal{F}_{1-\ell}]$, and $\widetilde F_*^{(A)} := \mathbb{E}[F(S_{1/r} T_{1-\ell, 1} A_*) \mid \mathcal{F}_{1-\ell}]$ (and similarly $\widetilde F_*^{(B)}$), every $\rho \in C_c^\infty(\mathbb{R})$ obeys*
   $$
   I_r(\rho) \;:=\; \int_{\mathbb{R}} \rho'(c)\,\phi_r(c)\,dc
   \;=\; -\mathbb{E}\Big[\rho(M_-)\big(\widetilde F_*^{(A)} - \widetilde F_*^{(B)}\big)\Big]
   + \mathbb{E}\!\left[\int_{M_-}^{M_+} \rho'(c)\big(\widetilde F_*(c) - \widetilde F_*^{(A)}\big)\,dc\right] + O_P(r^P).
   \tag{1.5}
   $$

3. *(Exact 1+1D pointwise disintegration linking `Track 193 Thm 13` to `Track 198 Thm 4.1`.)* *In $\dim = 1$, let $Y(c) := \sup\{y \in \mathbb{R} : \Delta(y) \le c\}$ be the Monge shock and $\Gamma := \pi(\tau_{Y(0)} H_0)$ the affine-quotient shock profile. Then $Y(0)$ has $C^\infty$ probability density $p_1(y) = 2 p_W(-2 y)$ (where $p_W$ is the $C^\infty$ density of $W(0) = \Delta(0)$), and for every $c \in \mathbb{R}$,*
   $$
   \mathcal{D}_{r, F}(h_c)(\{+1\})
   \;=\; r \int_{-R_*}^{R_*} p_1\!\left(-\frac{c}{2} + r v\right)\,
   \mathbb{E}\!\left[\sum_i f_i\big((S_{1/r}\Gamma)(x_j - v)\big)\,\mathbf{1}_{\{x_i - v > 0\}} \,\Bigg|\, Y(0) = -\frac{c}{2} + r v\right] dv.
   \tag{1.6}
   $$
   *Consequently, `Track 193 Thm 13`'s pointwise two-well condition $\mathcal{D}_{r, F}(h_c)(\{+1\}) = o(r^{3/2})$ is the exact pointwise-in-$y_0$ counterpart $\mathbb{E}[Q_F(S_{1/r}\Gamma) \mid Y(0) = y_0] = o(r^{1/2})$ of `Track 198 Thm 4.1`'s $\mathrm{Cov}(\Psi(Y(0)), Q_F(S_{1/r}\Gamma)) = o(r^{1/2})$.*

*Proof.*
**(1)** Off the a.s. null tie set $\{A(r x_j) = c + B(r x_j)\}$ (`Track 193 §9.1`), $\partial_c H_c(r x_j) = \mathbf{1}_{\{X_j = +e_1\}}$. Because $c \mapsto H_c(r x_j)$ is 1-Lipschitz and $f$ has bounded first derivatives, the difference quotients of $f((r^{-\alpha} H_c(r x_j))_j)$ are uniformly bounded by $C_F r^{-\alpha}$. Dominated convergence yields $\partial_c \phi_r(c) = r^{-\alpha}\mathcal{D}_{r, F}(h_c)(\{+e_1\})$. Since $\sum_i f_i = 0$ and $\mathbf{1}_{\{X_i = -e_1\}} + \mathbf{1}_{\{X_i = +e_1\}} = 1$ a.s., $\mathcal{D}_{r, F}(h_c)(\{+e_1\}) = -\mathcal{D}_{r, F}(h_c)(\{-e_1\})$.

By exact parabolic shear invariance (`Track 159 §1`), for every $u = (u_1, u_\perp) \in \mathbb{R}^{\dim}$,
$$
D_{0,1}(\pm e_1, y + u)
\;=\; \frac{|y \mp e_1|^2}{2} + u\cdot(y \mp e_1) + \frac{|u|^2}{2} + S_{0,1}(\pm e_1, y + u)
\;\stackrel{\mathrm{law}}{=}\; D_{0,1}(\pm e_1, y) \mp u_1 + \Big(u\cdot y + \frac{|u|^2}{2}\Big)
$$
jointly in $y \in \mathbb{R}^{\dim}$. Hence $H_c(y + u) \stackrel{\mathrm{law}}{=} H_{c - 2 u_1}(y) + (u_1 + u\cdot y + \frac{1}{2}|u|^2)$, and affine invariance of $F$ gives $\mathbb{E}[F(S_{1/r} \tau_u H_c)] = \phi_r(c - 2 u_1)$. Differentiating at $u = 0$ gives $\partial_c \phi_r(c) = -\frac{1}{2}\partial_{u_1}|_{u=0}\mathbb{E}[F(S_{1/r}\tau_u H_c)]$. For $r R_* < 1/4$, the profile $S_{1/r} H_c$ is a bounded Borel functional of the unit-duration cost array $(D_{0,1}(z, y))_{z \in B_2, y \in B_{1/4}}$; by `Track 193 Cor 18`, the directional variation derivative $\partial_{u_1}|_{u=0}\mathcal{L}((D_{0,1}(z, y+u))_{z \in B_2, y \in B_{1/4}})$ has an all-$L^p$ Radon–Nikodym density $S_{\mathrm{shift}}^{(1)}$ of mean zero relative to the $u = 0$ array law, yielding the final equality in (1.3) (subtracting the constant $\mu(F)$ uses $\mathbb{E}[S_{\mathrm{shift}}^{(1)}] = 0$). Finally, by global bound (G), $\mathbb{P}(\max_j |\Delta(r x_j)| \ge |c|) \le C e^{-c_0 |c|^{c_1}}$, while translation and shear invariance give $D_{0,1}(\pm e_1, \cdot) \stackrel{\mathrm{law}}{=} D_{0,1}(0, \cdot) + \text{affine}$; hence $\phi_r(\pm\infty) = \phi_r^{\mathrm{drop}}$ and $\int_{\mathbb{R}} \partial_c \phi_r(c)\,dc = 0$.

**(2)** Since $|\phi_r(c) - \phi_r^{\mathrm{drop}}| \le 2\|F\|_\infty \mathbb{P}(\max_j |\Delta(r x_j)| \ge |c|) \le C e^{-c_0 |c|^{c_1}}$, the left-hand side of (1.4) converges absolutely. For $M > 0$, using $\mathbb{E}[f(u)] = \mathbb{E}[f(v)] = \phi_r^{\mathrm{drop}}$ and Fubini,
$$
\int_{-M}^M \big(\phi_r(c) - \phi_r^{\mathrm{drop}}\big)\,dc
\;=\; \mathbb{E}\!\left[\int_{-M}^M \Big(F(S_{1/r} H_c) - \frac{1}{2}(f(u) + f(v))\Big)\,dc\right].
$$
On the event $E_M := \{|g_0| + r^\alpha \max_j |t_j| < M\}$ ($\mathbb{P}(E_M^c) \le C e^{-c_0 M^{c_1}}$), split the integrand by adding and subtracting $\mathbf{1}_{c > g_0} f(u) + \mathbf{1}_{c \le g_0} f(v)$. The second piece integrates to $(M - g_0)\frac{f(u)-f(v)}{2} + (M + g_0)\frac{f(v)-f(u)}{2} = -g_0(f(u) - f(v)) = -g_0 J_0$. In the first piece, substituting $c = g_0 + r^\alpha s$ and setting $\tilde f(s) := f((\min(u_j, v_j + s))_j)$ (which equals $f(u)$ for $s > \max_j |t_j|$ and $f(v)$ for $s < -\max_j |t_j|$, with $\tilde f'(s) = L(s)$ a.e.), integrating by parts separately on $(0, \infty)$ and $(-\infty, 0)$ yields $-r^\alpha \int_{\mathbb{R}} s L(s)\,ds = -r^\alpha J_1$. Letting $M \to \infty$ (controlling $E_M^c$ by stretched-exponential tails of $g_0$ and $\max_j |t_j|$) proves (1.4).

For (1.5), fix $P < \infty$ and choose $H$ large enough that for every $c \in \mathrm{supp}(\rho)$, the event that any optimizer of $T_{1-\ell, 1} H_{1-\ell, c}(r x_j)$ or $T_{1-\ell, 1} A_*(r x_j)$ or $T_{1-\ell, 1} B_*(r x_j)$ starts outside $B(0, R_\ell)$ has probability $O_P(r^P)$ (by global bound (G) on $[0, 1-\ell]$ and kinetic localization on $[1-\ell, 1]$). For $c > M_+$, $H_{1-\ell, c} \equiv A_*$ on $B(0, R_\ell)$; for $c < M_-$, $H_{1-\ell, c} \equiv c + B_*$ on $B(0, R_\ell)$. Splitting $\int_{\mathbb{R}} \rho'(c)\widetilde F_*(c)\,dc = \int_{-\infty}^{M_-} + \int_{M_-}^{M_+} + \int_{M_+}^{+\infty}$ gives $+\rho(M_-)\widetilde F_*^{(B)} - \rho(M_+)\widetilde F_*^{(A)} + \int_{M_-}^{M_+} \rho'(c)\widetilde F_*(c)\,dc + O_P(r^P)$. Rewriting $\int_{M_-}^{M_+} \rho'(c)\widetilde F_*(c)\,dc = (\rho(M_+) - \rho(M_-))\widetilde F_*^{(A)} + \int_{M_-}^{M_+} \rho'(c)(\widetilde F_*(c) - \widetilde F_*^{(A)})\,dc$ cancels $\rho(M_+)\widetilde F_*^{(A)}$ and proves (1.5).

**(3)** In $\dim = 1$, exact parabolic shear gives $(Y(c), \pi(\tau_{Y(c)} H_c)) \stackrel{\mathrm{law}}{=} (Y(0) + c/2, \Gamma)$. By Monge, $\mathbb{P}(Y(0) < y) = \mathbb{P}(Y(-2y) < 0) = \mathbb{P}(\Delta(0) > -2y)$, so $Y(0)$ has $C^\infty$ density $p_1(y) = 2 p_W(-2 y)$ (`Track 193 Lem 14`). Substituting $Y(c) = Y(0) + c/2$ into $\mathcal{D}_{r, F}(h_c)(\{+1\}) = \mathbb{E}[\sum_i f_i((S_{1/r}\tau_{Y(c)} H_c)(x_j - Y(c)/r))\mathbf{1}_{\{x_i - Y(c)/r > 0\}}]$, disintegrating on $Y(0) = y$, and changing variables to $y = -c/2 + r v$ ($dy = r\,dv$, with the integrand vanishing identically for $|v| > R_*$ since $\sum_i f_i = 0$) proves (1.6). $\square$

---

## 2. Exact Single-Scale vs. $k$-Scale Resampling Anatomy at $d = 1$ and $d = \beta$

We now resolve the central quantitative question of Part A: **what is the exact single-scale resampling exponent at $d = 1$ in 2+1D, does single-scale resampling clear $d = 1$, and what happens under $k$-scale ($k \ge 2$) geometric resampling?**

Recall from `Track 162 Thm 8 (19)–(21)` that for two wells $z_\pm = \pm e_1$, strict `(TI)` past $d \in \{1, \beta\}$ requires
$$
\mathcal{Q}_r \;=\; \frac{1}{r}\int \psi(y)\,\mathbb{E}\!\int \rho(c)\sum_i f_{i,c}\big(I_c(y + r x_i) - I_c(y)\big)\,dc\,dy
\;=\; -r^{-\gamma}\int \psi(y)\int \rho'(c)\,\mathbb{E}\big[F(S_{1/r}\tau_y H_c)\big]\,dc\,dy
\;=\; o\big(r^{d - \gamma}\big),
\tag{2.1}
$$
where $d - \gamma$ equals:
- $1/2$ in 1+1D ($d = 1$);
- $\alpha = 7/18$ in 2+1D at Milestone 1 ($d = 1$);
- $\gamma = 11/18$ in 2+1D at Milestone 2 ($d = \beta = 11/9$).

Let $\sigma_{\mathrm{sh}} = 1 - \eta_{\mathrm{sh}} \in (0, 1]$ denote the spatial shock codimension (in 1+1D, $\sigma_{\mathrm{sh}} = 1, \eta_{\mathrm{sh}} = 0$; in 2+1D, $\sigma_{\mathrm{sh}} = \alpha + A$ under coarea scaling with $A \in [c_1, \gamma - \eta]$ the coalescence exponent of *Rays* Thm C and `Track 199 Thm 5`, so $\eta_{\mathrm{sh}} = \gamma - A \in [\eta, \gamma - c_1]$). Thus the unsigned $L^1$ size of the integrand in (2.1) scales as $r^{\sigma_{\mathrm{sh}} - 1} = W^{+\eta_{\mathrm{sh}}}$, and the **direct (un-resampled)** signed cancellation gain required over the unsigned bound to clear $o(r^{d - \gamma})$ is
$$
\theta_{\mathrm{dir}}(d) \;:=\; (d - \gamma) + \eta_{\mathrm{sh}}
\;=\; \begin{cases}
1/2, & \text{1+1D } (d = 1), \\
\alpha + \eta_{\mathrm{sh}} = 1 - A, & \text{2+1D } (d = 1), \\
\gamma + \eta_{\mathrm{sh}} = \beta - A, & \text{2+1D } (d = \beta).
\end{cases}
\tag{2.2}
$$

Now consider **$k$-scale exterior resampling** ($k \ge 1$) along spatial widths $1 = w_0 > w_1 > \dots > w_k > w_{k+1} = r$ (durations $\ell_j = w_j^z$, remaining zooms $W_{\mathrm{rem}, j} = w_j / r$), replacing the macroscopic weight $\psi$ via telescoping $\psi(Y) = \psi(Y^{(0)}) + \sum_{j=1}^k (\psi(Y^{(j)}) - \psi(Y^{(j-1)})) + (\psi(Y) - \psi(Y^{(k)}))$ (where $Y^{(j)}$ uses an independent refill on $[1 - \ell_j, 1]$, so $|Y^{(j)} - Y^{(j-1)}| \asymp w_{j-1}$ and $Y^{(j)}$ is conditionally independent of $D_{1 - \ell_j, 1}$ given $\mathcal{F}_{1-\ell_j}$). Given a remaining-slab signed cancellation exponent $\theta_{\mathrm{rem}} > 0$ over the unsigned size $W_{\mathrm{rem}, j}^{\eta_{\mathrm{sh}}}$, the $j$-th telescoping term ($1 \le j \le k$) scales as
$$
w_{j-1}\cdot W^{\eta_{\mathrm{sh}}}\,W_{\mathrm{rem}, j}^{-\theta_{\mathrm{rem}}}
\;=\; W^{\eta_{\mathrm{sh}}}\,w_{j-1}\,\left(\frac{r}{w_j}\right)^{\theta_{\mathrm{rem}}},
\tag{2.3}
$$
while the final replacement error scales as $W^{\eta_{\mathrm{sh}}} w_k$ (and the $j = 0$ term as $W^{\eta_{\mathrm{sh}}} r^{\theta_{\mathrm{rem}}}$).

**Theorem 2 (Exact $k$-Scale Resampling Exponent Law, 2+1D $d = 1$ Golden-Ratio Obstruction, and Multi-Scale Ceiling).**
*For every $k \ge 1$ and every remaining-slab cancellation exponent $\theta = \theta_{\mathrm{rem}} > 0$:*

1. *(Closed-form $k$-scale optimum.)* *Setting $w_j = r^{x_j}$ ($0 = x_0 < x_1 < \dots < x_k < 1$), the minimax decay exponent of the $k + 1$ terms in (2.3) (before subtracting $\eta_{\mathrm{sh}}$) is uniquely achieved at*
   $$
   x_j^* \;=\; 1 - \big(1 - E_k(\theta)\big)\sum_{m=0}^{k - j} \theta^m \qquad (0 \le j \le k),
   \tag{2.4}
   $$
   *and equals exactly*
   $$
   E_k(\theta) \;:=\; 1 - \frac{1}{1 + \theta + \theta^2 + \dots + \theta^k}
   \;=\; \begin{cases}
   \dfrac{\theta(1 - \theta^k)}{1 - \theta^{k+1}}, & \theta \neq 1, \\[10pt]
   \dfrac{k}{k + 1}, & \theta = 1.
   \end{cases}
   \tag{2.5}
   $$
   *Thus $k$-scale resampling achieves $o(r^{d - \gamma})$ if and only if $E_k(\theta) > \theta_{\mathrm{dir}}(d)$. In particular, $E_k(\theta) < \min(\theta, 1)$ strictly for every finite $k \ge 1$, and $\lim_{k \to \infty} E_k(\theta) = \min(\theta, 1)$.*

2. *(Exact single-scale $k = 1$ anatomy at 2+1D $d = 1$ vs. $d = \beta$ and the Golden-Ratio Obstruction.)* *At $k = 1$, $E_1(\theta) = \frac{\theta}{1 + \theta} > \theta_{\mathrm{dir}}(d)$ has a finite solution iff $\theta_{\mathrm{dir}}(d) < 1$, requiring*
   $$
   \theta_{\mathrm{rem}} \;>\; \frac{\theta_{\mathrm{dir}}(d)}{1 - \theta_{\mathrm{dir}}(d)}
   \;=\; \begin{cases}
   1, & \text{1+1D } (d = 1), \\[6pt]
   \dfrac{\alpha + \eta_{\mathrm{sh}}}{\gamma - \eta_{\mathrm{sh}}} \;=\; \dfrac{1 - A}{A}, & \text{2+1D } (d = 1), \\[10pt]
   \dfrac{\gamma + \eta_{\mathrm{sh}}}{\alpha - \eta_{\mathrm{sh}}} \;=\; \dfrac{\beta - A}{A - 2/9} \quad (\text{impossible if } A \le 2/9), & \text{2+1D } (d = \beta = 11/9).
   \end{cases}
   \tag{2.6}
   $$
   *Specifically, at **2+1D Milestone 1 ($d = 1$)** at benchmark $\kappa = 7/29$:*
   - *Best-case flat interface ($\eta_{\mathrm{sh}} = 0$):* $\theta_{\mathrm{rem}} > \frac{\alpha}{\gamma} = \frac{7}{11} \approx 0.6364 < 1$, strictly below the $c_{\mathrm{TV}} = 1$ ceiling (unlike 1+1D $d = 1$ [threshold $1$] and 2+1D $d = 11/9$ [threshold $\frac{11}{7} \approx 1.5714$]); this stays $< 1$ iff $\eta_{\mathrm{sh}} < \frac{1}{9}$ (i.e., $A > \frac{1}{2}$).
   - *Golden-Ratio Obstruction against coalescence:* For every $\kappa > \sqrt{5} - 2 \approx 0.2361$ (including $\kappa = 7/29 \approx 0.2414$), $\gamma = \frac{11}{18} < \frac{\sqrt{5}-1}{2} \approx 0.6180$ forces $\gamma^2 < \alpha$ ($121 < 126$), and hence for every $A \le \gamma$,
     $$
     \frac{1 - A}{A} \;\ge\; \frac{\alpha}{\gamma} \;=\; \frac{7}{11} \;>\; \frac{11}{18} \;=\; \gamma \;\ge\; A.
     \tag{2.7}
     $$
     *Thus single-scale resampling with any coalescence-capped bound $\theta_{\mathrm{rem}} \le A$ provably fails even at $d = 1$ (and for empirical `Track 206` $A \approx 0.45$, $\frac{1-A}{A} \approx 1.222 > 1$ crosses above $1$).*
   - *Worse-than-circular bulk-mixing demand:* Feeding a bulk affine-quotient decay rate $\sigma_0$ into `Track 162 (21)` / `Track 193 §9.1` yields $\theta_{\mathrm{rem}}(\sigma_0) = (\sigma_0 - A)_+$; at $k = 1$, clearing $d = 1$ demands
     $$
     \sigma_0 \;>\; A + \frac{1 - A}{A} \;\ge\; \gamma + \frac{\alpha}{\gamma} \;=\; \frac{247}{198} \;\approx\; 1.2475 \;>\; \beta \;=\; \frac{11}{9} \;>\; 1.
     \tag{2.8}
     $$

3. *(Resolution of `Track 198 Prop 4.2(1)`'s factor-of-2 / $11/7$ wall at $k = 2$, and exact multi-scale ceiling.)* *At $k = 2$, $E_2(\theta) > \theta_{\mathrm{dir}}(d)$ requires $\theta > \frac{1}{2}\big(-1 + \sqrt{(1 + 3\theta_{\mathrm{dir}})/(1 - \theta_{\mathrm{dir}})}\big)$:*
   - *In **1+1D ($d = 1$)**, $k = 2$ lowers the threshold from $1$ to $\frac{\sqrt{5}-1}{2} \approx 0.6180$, so the exact $c_{\mathrm{TV}} = 1$ oracle of `Track 183 Thm 4.1` achieves $E_2(1) = \frac{2}{3} > \frac{1}{2}$ (at $w_1 = r^{1/3}, w_2 = r^{2/3}$), proving that the factor-of-2 wall of `Track 198 Prop 4.2(1)` is a pure $k = 1$ artifact.*
   - *In **2+1D ($d = 1$)**, $k = 2$ lowers the $\eta_{\mathrm{sh}} = 0$ threshold from $\frac{7}{11} \approx 0.6364$ to $\frac{-1 + \sqrt{39/11}}{2} \approx 0.4415$ (and at $A = 0.45$, from $1.222$ to $0.7134 < 1$); at **$d = \beta$** with $\eta_{\mathrm{sh}} = 0$, $k = 2$ lowers the $\frac{11}{7} \approx 1.5714$ threshold to $\frac{-1 + \sqrt{51/7}}{2} \approx 0.8496 < 1$ (clearing $c_{\mathrm{TV}} = 1$ whenever $\eta_{\mathrm{sh}} < \frac{1}{18}$).*
   - *Unbreakable multi-scale ceiling:* Because $E_k(\theta) < \min(\theta, 1)$ for all $k < \infty$ and $\lim_{k\to\infty} E_k(\theta) = \min(\theta, 1)$, **no finite- or infinite-scale resampling can ever clear $d$ unless the remaining-slab input already satisfies $\theta_{\mathrm{rem}} > \theta_{\mathrm{dir}}(d)$** — namely $\theta_{\mathrm{rem}} > 1/2$ in 1+1D (open without BM), $\theta_{\mathrm{rem}} > 1 - A$ in 2+1D $d = 1$, and $\theta_{\mathrm{rem}} > \beta - A$ in 2+1D $d = \beta$ (and feeding bulk mixing $\sigma_0$ gives $\lim_{k\to\infty} E_k(\sigma_0 - A) - (\gamma - A) = \sigma_0 - \gamma > d - \gamma \iff \sigma_0 > d$, zero bootstrap).*

*Proof.*
**(1)** Putting $u_j := 1 - x_j$ ($u_0 = 1 > u_1 > \dots > u_k > 0$), the $k + 1$ exponents in (2.3) are $e_j := 1 - u_{j-1} + \theta u_j$ ($1 \le j \le k$) and $e_{k+1} := 1 - u_k$. Any choice attaining $\min_{1 \le j \le k+1} e_j \ge E$ obeys $u_k \le 1 - E$ and $u_{j-1} \le (1 - E) + \theta u_j$ for $1 \le j \le k$. Iterating upward from $j = k$ to $j = 1$ yields $1 = u_0 \le (1 - E)(1 + \theta + \dots + \theta^k)$, forcing $E \le E_k(\theta)$ with equality iff (2.4) holds (where $u_j^* = (1 - E_k)\sum_{m=0}^{k-j} \theta^m$ is strictly decreasing in $j$, so $0 = x_0^* < x_1^* < \dots < x_k^* = E_k(\theta) < 1$ is admissible; the $j = 0$ exponent $\theta \ge E_k(\theta)$ is never binding). Since $\sum_{m=0}^k \theta^m < \frac{1}{1-\theta}$ for $\theta < 1$ and $\to \infty$ for $\theta \ge 1$, $E_k(\theta) \uparrow \min(\theta, 1)$ strictly.

**(2)–(3)** Solving $\frac{\theta}{1+\theta} > \theta_{\mathrm{dir}}$ gives (2.6). At $\kappa = 7/29$, $\gamma^2 = \frac{121}{324} < \frac{126}{324} = \alpha$, so $A \le \gamma \implies A^2 + A \le \gamma^2 + \gamma < \alpha + \gamma = 1 \implies \frac{1-A}{A} > A$, proving (2.7). For bulk mixing $\sigma_0$, `Track 193 §9.1` gives $|\mathcal{D}_{r_{\mathrm{rem}}, F}| \lesssim W_{\mathrm{rem}}^{-(\alpha + \sigma_0)}$, hence $|\mathcal{Q}_{r_{\mathrm{rem}}}| \lesssim W_{\mathrm{rem}}^{\gamma - \sigma_0} = W_{\mathrm{rem}}^{\eta_{\mathrm{sh}} - (\sigma_0 - A)}$, so $\theta_{\mathrm{rem}} = (\sigma_0 - A)_+$; substituting into (2.6) gives $\sigma_0 > A + \frac{1-A}{A}$, whose minimum on $(0, \gamma]$ is attained at $A = \gamma$ (since $f(A) = A + \frac{1}{A} - 1$ is strictly decreasing on $(0, 1]$), yielding $\gamma + \frac{1-\gamma}{\gamma} = \frac{11}{18} + \frac{7}{11} = \frac{247}{198} > \frac{242}{198} = \beta$, proving (2.8). Solving $E_2(\theta) = \frac{\theta + \theta^2}{1 + \theta + \theta^2} > \theta_{\mathrm{dir}}$ gives $\theta^2 + \theta - \frac{\theta_{\mathrm{dir}}}{1 - \theta_{\mathrm{dir}}} > 0$, whose positive root yields the stated numerical thresholds in (3). $\square$

### Numerical Summary of $k$-Scale Thresholds (Benchmark $\kappa = 7/29$)

| Regime | Direct $\theta_{\mathrm{dir}}(d)$ | $k = 1$ Req. $\theta_{\mathrm{rem}}$ | $k = 2$ Req. $\theta_{\mathrm{rem}}$ | $k \to \infty$ Req. $\theta_{\mathrm{rem}}$ | $c_{\mathrm{TV}} = 1$ Clears at $k = 1$? | $c_{\mathrm{TV}} = 1$ Clears at $k = 2$? |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **1+1D ($d = 1, \eta_{\mathrm{sh}} = 0$)** | $0.5000$ | $> 1.0000$ | $> 0.6180$ | $> 0.5000$ | **NO** | **YES** ($E_2 = 2/3$) |
| **2+1D ($d = 1, \eta_{\mathrm{sh}} = 0$)** | $7/18 \approx 0.3889$ | $> 7/11 \approx 0.6364$ | $> 0.4415$ | $> 0.3889$ | **YES** | **YES** |
| **2+1D ($d = 1, A = 0.50, \eta_{\mathrm{sh}} = 1/9$)** | $0.5000$ | $> 1.0000$ | $> 0.6180$ | $> 0.5000$ | **NO** | **YES** |
| **2+1D ($d = 1, A = 0.45$, `Track 206`)** | $0.5500$ | $> 1.2222$ | $> 0.7134$ | $> 0.5500$ | **NO** | **YES** |
| **2+1D ($d = \beta, \eta_{\mathrm{sh}} = 0$)** | $11/18 \approx 0.6111$ | $> 11/7 \approx 1.5714$ | $> 0.8496$ | $> 0.6111$ | **NO** | **YES** |
| **2+1D ($d = \beta, A = 0.45$, `Track 206`)** | $0.7722$ | $> 3.3902$ | $> 1.4079$ | $> 0.7722$ | **NO** | **NO** |

---

## 3. Mechanism 1 Audit: Unconditional Conditional $L^1$-Amplification Obstruction & Limits of `Track 193 Lem 16 & Thm 20`

Could we bypass Theorem 2's resampling ceiling by applying **`Track 193 Thm 20` `(58)`** (whole-window sup-norm TV Lipschitz regularity), **`Track 193 Lem 16` `(53)`** (relative block comparison), or iterative dyadic conditioning on $\mathcal{F}_{1-\ell}$ directly to the pointwise exposed-site mass $\mathcal{D}_{r, F}(h_c)(\{+e_1\})$?

We now prove a sharp **unconditional no-go theorem** showing that **even for the elementary linear second difference** $f(h) = h(e_1) + h(-e_1) - 2 h(0)$ — whose true unconditional exposed-site mass is **exact order $O(r^2) = O(r^{\alpha + z}) \ll r^{\alpha + \beta}$** — taking absolute values after conditioning on $\mathcal{F}_{1-\ell}$ destroys mandatory cross-realization sign cancellation and blows up past the Wall A thresholds, while `Track 193 Thm 20`, `Lem 16`, and `§9.1` cannot bootstrap past $\max(A, \sigma_0)$.

**Theorem 3 (Unconditional Conditional $L^1$-Amplification Obstruction and Mechanism 1 Barrier, Zero BM).**
*Work in $\dim \in \{1, 2\}$ on two deterministic wells $z_\pm = \pm e_1$ at prices $(0, c)$, with $f(h) := h(e_1) + h(-e_1) - 2 h(0)$ (bounded constant partial derivatives $f_1 = f_{-1} = 1, f_0 = -2$).*

1. *(Exact unconditional mass vs. unconditional conditional $L^1$-amplification lower bound.)* *For every $c \in \mathbb{R}$,*
   $$
   \mathcal{D}_{r, f}(h_c)(\{+e_1\}) \;=\; -4\,r^2\,p_W'(c) + O(r^4) \;=\; O\big(r^{\alpha + z}\big),
   \tag{3.1}
   $$
   *where $p_W$ is the $C^\infty$ density of $W(0) = \Delta(0)$. In sharp contrast, for every $r \in (0, 1/8)$ and every intermediate conditioning duration $\ell \in [r^z, 1/2]$ ($w(\ell) = \ell^\xi \in [r, 2^{-\xi}]$), there exist constants $c_0, C_1, H_1 > 0$ (independent of $r, \ell$) such that with $R_\ell := C_1 w(\ell)(1 + \log(1/r))^{H_1}$,*
   $$
   \int_{\mathbb{R}} \mathbb{E}\!\left[\Big|\mathbb{E}\Big[\sum_i f_i\big(S_{1/r} H_c\big)\,\mathbf{1}_{\{X_i = +e_1\}} \,\Big|\, \mathcal{F}_{1-\ell}\Big]\Big|\right] dc
   \;\ge\; \frac{c_0\,r^2}{\mathbb{E}\big[\mathrm{osc}_{B(0, R_\ell)} \Delta_{1-\ell}\big]}.
   \tag{3.2}
   $$
   *Consequently:*
   - *(1+1D, 100% unconditional, zero BM):* $\mathbb{E}[\mathrm{osc}_{[-R_\ell, R_\ell]} \Delta_{1-\ell}] = \frac{4 R_\ell}{1-\ell}$, so the left-hand side of (3.2) is $\ge c (1 + \log(1/r))^{-H_1} r^2 / w(\ell)$ — **provably exceeding $r^{3/2}$** (up to logs) for every conditioning scale $w(\ell) \le r^{1/2}$.
   - *(2+1D, 100% unconditional):* At $\ell = 0$, the integral is unconditionally $\ge 4 r \gg r^{25/18} \gg r^{29/18}$. For $\ell \in [r^z, 1/2]$, using *Rays* Thm C ($P_2^{\mathrm{2D}}(R) \le C R^{c_1}$) and `Pairs` §5.1 Hölder modulus yields $\ge c (1 + \log(1/r))^{-C'} r^2 / w(\ell)^{\alpha + c_1}$ (and $\ge c (1 + \log(1/r))^{-C'} r^2 / w(\ell)^{\alpha + A}$ under $P_2^{\mathrm{2D}}(R) \le C R^A$). Thus conditional $L^1$-bounding **unconditionally violates Milestone 2 ($o(r^{29/18})$)** for all $w(\ell) \le r^{\alpha/(\alpha + c_1)}$ and **violates Milestone 1 ($o(r^{25/18})$)** for all $w(\ell) \le r^{\gamma/(\alpha + A)}$ whenever $A > 2/9$.
   - *(Bounded $C^\infty_b$ tests):* For every fixed $(r, \ell)$, the identical lower bound (with $c_0/2$) holds for the bounded smooth affine-invariant cylinder $F_\varepsilon(h) := \varepsilon^{-1}\sin(\varepsilon f(h))$ (which has uniformly bounded first derivatives $\|DF_\varepsilon\|_\infty \le 4$ for all $\varepsilon > 0$) for all sufficiently small $\varepsilon \in (0, \varepsilon_0(r, \ell))$.

2. *(Exact failure of `Track 193 Thm 20` `(58)`, affine subtraction, `§9.1` recursion, and `Lem 16` `(53)` to bootstrap past $\max(A, \sigma_0)$.)*
   - *Multi-scale `Thm 20 (58)`:* Applying `Track 193 Thm 20` on the remaining slab $[1 - \ell, 1]$ (where $\tilde u_{c+\delta} - \tilde u_c \equiv \text{const}$ off the interface-hit event $E_{\mathrm{hit}}(\ell)$ of probability $\asymp w(\ell)^{\sigma_{\mathrm{sh}}}$ and $\|\tilde u_{c+\delta} - \tilde u_c\|_\infty \le \delta / w(\ell)^\alpha$ on $E_{\mathrm{hit}}(\ell)$) gives only $|\partial_c \phi_r(c)| \lesssim w(\ell)^{\sigma_{\mathrm{sh}} - \alpha} = w(\ell)^A$, i.e., $|\mathcal{D}_{r, F}| \lesssim r^\alpha w(\ell)^A$, which at $w(\ell) = r$ merely recovers the trivial unsigned shock bound $r^{\alpha + A} = r^{\sigma_{\mathrm{sh}}}$.
   - *Affine subtraction obstruction:* As $\delta \downarrow 0$, $\delta^{-1}(u_{c+\delta}^{(1-\ell)}(w) - u_c^{(1-\ell)}(w)) \to m_{1-\ell}(w) := \mathbf{1}_{\{Z_{0, 1-\ell}(w) = +e_1\}} \in \{0, 1\}$ is a discontinuous step function across the shock interface; hence $\inf_{a, b} \|m_{1-\ell} - (a + b\cdot\mathrm{id})\|_{L^\infty(B(0, R_\ell))} \ge 1/2$ on $E_{\mathrm{hit}}(\ell)$, preventing affine subtraction from contracting the sup-norm input to `Thm 20`.
   - *`Track 193 §9.1` on $[1-\ell, 1]$ with bulk rate $\sigma_0$:* Combining $E_{\mathrm{hit}}(\ell)$ with `Track 193 §9.1` (`Thm 13 (1) => (2)`) on $[1-\ell, 1]$ yields
     $$
     |\mathcal{D}_{r, F}(h_c)(\{+e_1\})|
     \;\lesssim\; w(\ell)^{\sigma_{\mathrm{sh}}}\,\left(\frac{r}{w(\ell)}\right)^{\alpha + \sigma_0 - \epsilon}
     \;=\; r^{\alpha + \sigma_0 - \epsilon}\,w(\ell)^{A - \sigma_0 + \epsilon},
     \tag{3.3}
     $$
     whose minimum over $w(\ell) \in [r, 1]$ is $r^{\alpha + \max(A, \sigma_0) - \epsilon}$ (attained at $w(\ell) = r$ for $\sigma_0 < A$ and $w(\ell) = 1$ for $\sigma_0 \ge A$), achieving **zero bootstrap gain past $\max(A, \sigma_0)$**.
   - *`Track 193 Lem 16 (53)` & `Cor 18`:* Relative block comparison $m'(E) \le C m(E) + C u^{P_0}$ ($C \ge 1$) is a positive-measure domination without difference cancellation, while `Cor 18`'s shift-score identity (1.3) yields $|\partial_c \phi_r(c)| \le \frac{1}{2}\|S_{\mathrm{shift}}^{(1)}\|_2 \|F(S_{1/r} H_c) - \mu(F)\|_2$, returning tautologically to bulk $L^2$ decay.

*Proof.*
**(1)** For $f(h) = h(e_1) + h(-e_1) - 2 h(0)$, parabolic shear invariance gives $H_c(y) = \frac{1}{2}|y|^2 + y_1 + \frac{1}{2} + \min(S_{0,1}(-e_1, y),\; c - 2 y_1 + S_{0,1}(+e_1, y))$, hence $\mathbb{E}[H_c(y)] = \frac{1}{2}|y|^2 + y_1 + \frac{1}{2} + \phi(c - 2 y_1)$ where $\phi(s) := \mathbb{E}[\min(S_{0,1}(-e_1, 0), s + S_{0,1}(+e_1, 0))]$ obeys $\phi'(s) = \mathbb{P}(W(0) > s)$ and $\phi''(s) = -p_W(s) \in C^\infty_b$ (`Track 193 Lem 14`). Thus $\mathbb{E}[f(S_{1/r} H_c)] = r^{-\alpha}(r^2 + \phi(c - 2r) + \phi(c + 2r) - 2\phi(c)) = r^{2-\alpha}(1 - 4 p_W(c) + O(r^2))$. Differentiating in $c$ and multiplying by $r^\alpha$ proves (3.1).

Now fix $r \in (0, 1/8)$ and $\ell \in [r^z, 1/2]$, and set $p_\ell(y) := \mathbb{P}(Z_{0,1}(y) = +e_1 \mid \mathcal{F}_{1-\ell})$ (for $c = 0$), $g(y_1) := p_\ell(y_1 e_1) \in [0, 1]$, $\bar h_r(y_1) := g(y_1 + r) - g(y_1)$, and $D_r^{(2)} g(y_1) := g(y_1 + r) + g(y_1 - r) - 2 g(y_1) = \bar h_r(y_1) - \bar h_r(y_1 - r)$. Because $f_1 = f_{-1} = 1, f_0 = -2$ are constants, parabolic shear $(s, x) \mapsto (s, x - \frac{s c}{2} e_1)$ acts bijectively on $[0, 1-\ell]$ and $[1-\ell, 1]$ separately (preserving $\mathcal{F}_{1-\ell}$) and satisfies $\widetilde H_c(y) = H_0(y - \frac{c}{2} e_1) + \text{affine}(y)$, giving the exact identity
$$
\int_{\mathbb{R}} \mathbb{E}\!\left[\Big|\mathbb{E}\Big[\sum_i f_i(S_{1/r} H_c)\,\mathbf{1}_{\{X_i = +e_1\}} \,\Big|\, \mathcal{F}_{1-\ell}\Big]\Big|\right] dc
\;=\; 2\,\mathbb{E}\!\left[\int_{\mathbb{R}} \big|D_r^{(2)} g(y_1)\big|\,dy_1\right].
\tag{3.4}
$$
Since $g(y_1) \to \mathbf{1}_{\{y_1 \to +\infty\}}$ a.s. as $y_1 \to \pm\infty$, $\lim_{y_1 \to \pm\infty} \bar h_r(y_1) = 0$ a.s. For every $u \in [0, r]$ and every $k_* \in \mathbb{Z}$, telescoping from $-\infty$ to $k_*$ and from $k_*$ to $+\infty$ yields
$$
\sum_{k \in \mathbb{Z}} \big|D_r^{(2)} g(u + (k - 1) r)\big|
\;=\; \sum_{k \in \mathbb{Z}} \big|\bar h_r(u + k r) - \bar h_r(u + (k - 1) r)\big|
\;\ge\; 2\,\sup_{k \in \mathbb{Z}} \big|\bar h_r(u + k r)\big|.
$$
Integrating $u \in [0, r]$ gives $\int_{\mathbb{R}} |D_r^{(2)} g(y_1)|\,dy_1 \ge 2\int_0^r \sup_{k \in \mathbb{Z}} |\bar h_r(u + k r)|\,du$.

By global bound (G) on $[0, 1-\ell]$ and motion bounds on $[1-\ell, 1]$, choose deterministic $M_0 \ge 1$ (independent of $r, \ell$) so that $G_0 := \{g(y_1) \le 1/8\ \forall y_1 \le -M_0,\; g(y_1) \ge 7/8\ \forall y_1 \ge M_0\}$ obeys $\mathbb{P}(G_0) \ge 3/4$. Choose deterministic $K_* \ge 1$ so that the $\mathcal{F}_{1-\ell}$-measurable good-growth and Hölder event $G_1 := \{U_* \le K_*,\; V_* \le K_*\}$ (where $U_*$ is the global correction constant of $A_*, B_*$ on $[0, 1-\ell]$ and $V_*$ is the Hölder constant of $H_{1-\ell} = \min(A_*, B_*)$ on $B(0, M_0 + 3)$ from `Pairs` §5.1 / `Track 159 §1`) obeys $\mathbb{P}(G_1) \ge 7/8$. Define the $\mathcal{F}_{1-\ell}$-measurable active set
$$
A_\ell \;:=\; \Big\{y_1 \in [-M_0 - r, M_0 + r] : m_{1-\ell} \text{ is nonconstant on } B(y_1 e_1, R_\ell)\Big\},
\qquad R_\ell := C_1 w(\ell)\big(1 + \log(1/r)\big)^{H_1}.
$$
On $G_1$, for any $y_1 \in [-M_0 - r, M_0 + r]$ and any escaping start $w$ with $\rho := |w - y_1 e_1|/w(\ell) > C_1(1 + \log(1/r))^{H_1}$: if $|w - y_1 e_1| < 1$, the second-slab kinetic penalty $\frac{1}{2}\rho^2 q(\ell)$ dominates the incoming Hölder gain $K_* \rho^\alpha q(\ell)(1 + \log(1/r))^C$; if $|w - y_1 e_1| \ge 1$, $\frac{|w - y_1 e_1|^2}{2\ell}$ dominates the global linear/logarithmic profile variation $C(K_*, M_0)(1 + |w|)$. Choosing $H_1$ and $C_1 \ge 2$ large enough (independent of $r, \ell$), since $R_\ell - r \ge R_\ell / 2$ stretched-exponential tails of the independent last-slab correction $U_{\mathrm{last}}$ ensure that on $G_1$, for every $y_1 \in [-M_0 - r, M_0 + r] \setminus A_\ell$ (where $m_{1-\ell}$ is constant on $B(y_1 e_1, R_\ell)$), the optimizers at both $y_1 e_1$ and $(y_1 + r) e_1$ stay inside $B(y_1 e_1, R_\ell)$ up to conditional probability $\frac{r}{32(M_0 + 1)}$ each, yielding $|\bar h_r(y_1)| = |g(y_1 + r) - g(y_1)| \le \frac{r}{16(M_0 + 1)}$.

On $G_0 \cap G_1$ (of probability $\ge 1/2$), for every $u \in [0, r]$ put $k_- := \lfloor(-M_0 - u)/r\rfloor$ and $k_+ := \lceil(M_0 - u)/r\rceil$. Since there are at most $4(M_0 + 1)/r$ indices $k \in [k_-, k_+ - 1]$, the off-$A_\ell$ terms sum to at most $1/4$, leaving
$$
\frac{1}{2} \;\le\; \big(g(u + k_+ r) - g(u + k_- r)\big) - \frac{1}{4}
\;\le\; \sum_{k \in [k_-, k_+ - 1]:\; u + k r \in A_\ell} \big|\bar h_r(u + k r)\big|.
$$
Thus $N(u) := \#\{k \in [k_-, k_+ - 1] : u + k r \in A_\ell\} \ge 1$ and $\sup_k |\bar h_r(u + k r)| \ge \frac{1}{2 N(u)}$ for every $u \in [0, r]$. Integrating over $u \in [0, r]$ and applying Cauchy–Schwarz ($\int_0^r N(u)\,du \le \mathrm{Leb}(A_\ell)$) gives
$$
\int_{\mathbb{R}} \big|D_r^{(2)} g(y_1)\big|\,dy_1
\;\ge\; \int_0^r \frac{du}{N(u)}
\;\ge\; \frac{r^2}{\mathrm{Leb}(A_\ell)} \qquad \text{on } G_0 \cap G_1.
$$
Taking expectations via Cauchy–Schwarz on $G_0 \cap G_1$ yields $\mathbb{E}[\int |D_r^{(2)} g|\,dy_1] \ge \frac{r^2 \mathbb{P}(G_0 \cap G_1)^2}{\mathbb{E}[\mathrm{Leb}(A_\ell)]} \ge \frac{r^2}{4\,\mathbb{E}[\mathrm{Leb}(A_\ell)]}$. Finally, by Tonelli and exact shear stationarity $\Delta_{1-\ell}(y_1 e_1 + w) \stackrel{\mathrm{law}}{=} \Delta_{1-\ell}(w) + \frac{2 y_1}{1 - \ell}$ jointly in $w$,
$$
\mathbb{E}\big[\mathrm{Leb}(A_\ell)\big]
\;=\; \int_{-M_0 - r}^{M_0 + r} \mathbb{P}\Big(\min_{B(0, R_\ell)} \Delta_{1-\ell} < -\frac{2 y_1}{1-\ell} < \max_{B(0, R_\ell)} \Delta_{1-\ell}\Big)\,dy_1
\;\le\; \frac{1-\ell}{2}\,\mathbb{E}\Big[\mathrm{osc}_{B(0, R_\ell)} \Delta_{1-\ell}\Big].
$$
Substituting into (3.4) proves (3.2) with $c_0 = 1/(1 - \ell) \ge 1$!

In 1+1D, Monge gives $\mathrm{osc}_{[-R_\ell, R_\ell]} \Delta_{1-\ell} = \Delta_{1-\ell}(R_\ell) - \Delta_{1-\ell}(-R_\ell)$ with exact expectation $\frac{4 R_\ell}{1-\ell}$. In 2+1D, at $\ell = 0$, $I_0(y_1 e_1) \in \{0, 1\}$ transitions from $0$ to $1$ on every residue class $u + r\mathbb{Z}$, giving $\sum_k |D_r^{(2)} I_0((u+kr)e_1)| \ge 2$ for every $u \in [0, r]$ and hence $2\mathbb{E}[\int |D_r^{(2)} I_0(y_1 e_1)|\,dy_1] \ge 4 r$; for $\ell \in [r^z, 1/2]$, $\mathrm{osc}_{B(0, R_\ell)} \Delta_{1-\ell} = 0$ off the non-coalescence event of probability $P_2^{\mathrm{2D}}(R_\ell) \le C R_\ell^{c_1}$ (*Rays* Thm C) while $\|\mathrm{osc}_{B(0, R_\ell)} \Delta_{1-\ell}\|_{L^p} \le C_p R_\ell^\alpha (1 + \log(1/r))^C$ (`Pairs` §5.1), so Hölder with $p = \lceil \log(1/r) \rceil$ gives $\mathbb{E}[\mathrm{osc}_{B(0, R_\ell)} \Delta_{1-\ell}] \le C (1 + \log(1/r))^{C'} w(\ell)^{\alpha + c_1}$ (and $w(\ell)^{\alpha + A}$ under $P_2^{\mathrm{2D}}(R) \le C R^A$). For $F_\varepsilon(h) = \varepsilon^{-1}\sin(\varepsilon f(h))$, $(F_\varepsilon)_i(S_{1/r} H_c) = \cos(\varepsilon f(S_{1/r} H_c)) f_i \to f_i$ pointwise as $\varepsilon \downarrow 0$ with uniform bound $|(F_\varepsilon)_i| \le |f_i| \le 2$, so dominated convergence at fixed $(r, \ell)$ transfers (3.2) to $F_\varepsilon$ for $\varepsilon < \varepsilon_0(r, \ell)$.

**(2)** Each of the four assertions follows directly: for `Thm 20 (58)`, rescaling $[1-\ell, 1]$ divides heights by $q(\ell) = w(\ell)^\alpha$, so $\|\tilde u_{c+\delta} - \tilde u_c\|_\infty \le \delta w(\ell)^{-\alpha}$ on $E_{\mathrm{hit}}(\ell)$ and $\tilde u_{c+\delta} - \tilde u_c \equiv \text{const}$ off $E_{\mathrm{hit}}(\ell)$, giving $|\partial_c \phi_r(c)| \lesssim \mathbb{P}(E_{\mathrm{hit}}(\ell)) w(\ell)^{-\alpha} \asymp w(\ell)^{\sigma_{\mathrm{sh}} - \alpha} = w(\ell)^A$. Because any affine function is continuous across the interface where $m_{1-\ell}$ jumps from $0$ to $1$, its $L^\infty$ distance to $m_{1-\ell}$ is at least $1/2$. Applying `Track 193 §9.1` on $[1-\ell, 1]$ on $E_{\mathrm{hit}}(\ell)$ gives (3.3), whose log-slope in $w(\ell)$ is $A - \sigma_0 + \epsilon$. The `Lem 16 (53)` and `Cor 18` statements are immediate from `Track 193 (53)` and (1.3). $\square$

---

## 4. Mechanism 2 Audit: Duration Derivatives (`Track 199 Thm 1` & `Track 193 Cor 18`), Euler Scaling, and 1+1D Zero-BM Shock Mergers

We now test whether differentiating in duration $t$ (using `Track 199 Thm 1`'s log-free $C^\infty$ duration bounds $\|\partial_t^j M_t G\|_{L^p} \le C_{j,p} \|G\|_\infty t^{-j}$ and `Track 193 Cor 18`'s all-$L^p$ duration score) or invoking 1+1D Monge / shock-merger conservation (`Track 198 Thms 1.1 & 2.1`) can kill $\partial_c \phi_r(c)$ past $r^d$ (i.e., $\mathcal{D}_{r, F}$ past $r^{\alpha + d}$).

Introduce the 4-parameter two-well family (in $\dim \in \{1, 2\}$):
$$
H_{t, a, c}(y) \;:=\; \min\big(D_{0, t}(-a e_1, y),\; c + D_{0, t}(+a e_1, y)\big),
\qquad
\Phi(t, a, c; r) \;:=\; \mathbb{E}\Big[F\big(S_{1/r} H_{t, a, c}\big)\Big].
\tag{4.1}
$$

**Theorem 4 (Euler Homogeneity Degeneracy, Duration-Derivative Spectral Blindness, and Zero-Merger Degeneracy on $k = 2$ Wells).**

1. *(Exact 4-parameter Euler identity and eigenmode degeneracy.)* *For every $(t, a, c, r) \in (0, \infty)^2 \times \mathbb{R} \times (0, \infty)$, exact self-similarity gives $\Phi(\lambda^z t, \lambda a, \lambda^\alpha c; \lambda r) = \Phi(t, a, c; r)$ for all $\lambda > 0$, hence at $t = 1, a = 1$:*
   $$
   z\,\partial_t \Phi(1, 1, c; r) + \partial_a \Phi(1, 1, c; r) + \alpha c\,\partial_c \Phi(1, 1, c; r) + r\,\partial_r \Phi(1, 1, c; r) \;=\; 0,
   \tag{4.2}
   $$
   *with parabolic shear relation $\partial_{u_1}|_{u=0} \mathbb{E}[F(S_{1/r} \tau_u H_{t, a, c})] = -\frac{2a}{t}\partial_c \Phi(t, a, c; r)$. For **any** hypothetical obstructing eigenmode $\Psi \in E_{\mathrm{aff}}^{\le d}$ at dimension $\Delta \le d$ ($K_c \Psi = c^{-\Delta}\Psi$), the leading spectral asymptote*
   $$
   \Phi_{\mathrm{eig}}(t, a, c; r) \;:=\; r^\Delta\,t^{-\xi\Delta}\,\Psi\big(h_{a t^{-\xi},\; c t^{-\kappa}}\big)
   \tag{4.3}
   $$
   *satisfies (4.2) **identically** (as well as every $c$-derivative of (4.2)), with every single term in (4.2) of the exact same order $\Theta(r^\Delta)$.*

2. *(Exact cancellation of `Track 199 Thm 1`'s $r^z$ increment bound and spectral blindness of `Track 193 Cor 18`.)*
   - *Applying `Track 199 Thm 1(a)` to the small duration step $h = r^z$ yields $|\Phi(1 + r^z, 1, c; r) - \Phi(1, 1, c; r)| \le C \|F\|_\infty r^z$; however, Taylor-expanding $\Phi(1 + r^z, 1, c; r) = \Phi(1, (1+r^z)^{-\xi}, (1+r^z)^{-\kappa} c; (1+r^z)^{-\xi} r)$ factors out $r^z$ identically from both sides, reducing the bound to the scale-invariant $O(1)$ regularity estimate $|\xi \partial_a \Phi + \kappa c \partial_c \Phi + \xi r \partial_r \Phi| \le C \|F\|_\infty$.*
   - *For any hypothetical eigenmode (4.3), $|\partial_t^j \Phi_{\mathrm{eig}}(t, 1, c; r)| = O_j(r^\Delta t^{-j}) \ll \|F\|_\infty t^{-j}$, so `Track 199 Thm 1(a)`'s $O(t^{-j})$ bounds are automatically satisfied with a full $r^\Delta$ margin to spare. Differentiating $\mathcal{D}_{r, F}^{(t)}(h_c)(\{+e_1\})$ via `Track 193 Cor 18`'s all-$L^p$ duration score $S_{\mathrm{dur}}$ yields only $|\partial_t \mathcal{D}_{r, F}| \le C_\epsilon r^{\sigma_{\mathrm{sh}} - \epsilon}$ (the unsigned shock bound).*

3. *(1+1D zero-merger degeneracy and 3-well Stieltjes overlap wall.)* *On two deterministic wells $z_\pm = \pm 1$ in 1+1D, there is a unique shock curve $t \mapsto Y_t(c)$ for all $t > 0$, so `Track 198 Thm 2.1`'s shock-merger measure vanishes identically ($\mu_{\mathrm{mrg}} \equiv 0$). Introducing a third well $z_0 = 0$ via `Track 198 Thm 1.1` ($d\Delta_{-1, +1} = d\Delta_{-1, 0} + d\Delta_{0, +1}$) fails to decouple $\mathcal{D}_{r, F}(h_c)(\{+1\})$ both because the price weight $\rho(\Delta_{-1,+1}(y)) = \rho(\Delta_{-1,0}(y) + \Delta_{0,+1}(y))$ couples the two sub-gaps and because (as proved by `Track 210` in retracting `Track 198 Cor 1.2 (1.8)` RHS) the 2-trunk overlap error $\mathcal{E}_{\mathrm{sym}}(a; r)$ is $\Theta(r^{1/2})$ even in exact 1+1D KPZ — sitting right at the $o(r^{1/2})$ threshold.*

4. *(Survival of Mechanisms 1 & 2 on `Swap-Symmetric Pair` and `Localized C1b**`.)* *Every quantitative regularity theorem of Mechanisms 1 and 2 — `Track 199 Thm 1(a)` (duration $C^\infty$ bounds), `Track 193 Lem 16 (53)` (relative block comparison), `Track 193 Cor 18` (all-$L^p$ scores), and `Track 193 Thm 20 (58)` (whole-window TV Lipschitz) — passes verbatim to independent tensor products (`Swap-Symmetric Pair`, `Localized C1b**`), where $\partial_c \Phi(1, 1, c; r) = \Theta(r^\Delta)$ fails $o(r^d)$ at $\Delta = 1$ (1+1D `Swap-Symmetric Pair`), $\Delta = 11/9$ (2+1D `Swap-Symmetric Pair`), and $\Delta = 2\gamma_q \in (0, 11/9)$ (`Localized C1b**`).*

*Proof.*
**(1)** By exact scaling $D_{0, \lambda^z t}(\lambda x, \lambda y) \stackrel{\mathrm{law}}{=} \lambda^\alpha D_{0, t}(x, y)$, we have $S_{1/(\lambda r)} H_{\lambda^z t, \lambda a, \lambda^\alpha c} \stackrel{\mathrm{law}}{=} S_{1/r} H_{t, a, c}$, giving $\Phi(\lambda^z t, \lambda a, \lambda^\alpha c; \lambda r) = \Phi(t, a, c; r)$. Differentiating at $\lambda = 1$ gives (4.2). For (4.3), $z \partial_t \Phi_{\mathrm{eig}} = r^\Delta(-z\xi\Delta\Psi - z\xi\partial_a\Psi - z\kappa c \partial_c\Psi) = r^\Delta(-\Delta\Psi - \partial_a\Psi - \alpha c \partial_c\Psi)$ (using $z\xi = 1$ and $z\kappa = \alpha$), which cancels $\partial_a \Phi_{\mathrm{eig}} + \alpha c \partial_c \Phi_{\mathrm{eig}} + r \partial_r \Phi_{\mathrm{eig}}$ identically.

**(2)** At duration $t = 1 + h$ with $h = r^z$, `Track 199 Thm 1(a)` (applied after an initial slab of duration $1/2$ to handle point-well inputs, since $T_{0, 1/2} h_{1, c}$ has uniform stretched-exponential growth moments) yields $|\Phi(1 + r^z, 1, c; r) - \Phi(1, 1, c; r)| \le C\|F\|_\infty r^z$. Meanwhile, $\Phi(1+h, 1, c; r) - \Phi(1, 1, c; r) = h \partial_t \Phi(1, 1, c; r) + O(h^2)$ where $\partial_t \Phi = -\xi(\partial_a \Phi + \frac{\alpha}{z} \cdot z c \partial_c \Phi + r \partial_r \Phi) = -\xi\partial_a \Phi - \kappa c \partial_c \Phi - \xi r \partial_r \Phi$, so dividing by $h = r^z$ cancels $r^z$ completely. For `Track 193 Cor 18`, $\partial_t|_{t=1}\mathcal{D}_{r, F}^{(t)}(h_c)(\{+e_1\}) = \mathbb{E}[\sum_i f_i \mathbf{1}_{\{X_i=+e_1\}} S_{\mathrm{dur}}]$, where the integrand vanishes off $E_{\mathrm{hit}}(r)$ (probability $O(r^{\sigma_{\mathrm{sh}}})$) and $S_{\mathrm{dur}} \in \bigcap_{p<\infty} L^p$; Hölder gives $O_\epsilon(r^{\sigma_{\mathrm{sh}} - \epsilon})$.

**(3)** Two wells produce one Monge cut $Y_t(c)$ with no second shock to merge with. The 3-well Stieltjes overlap failure follows from `Track 198 Thm 1.1` and `Track 210`'s refutation of `Track 198 Cor 1.2 (1.8)` RHS.

**(4)** On a product of two independent metrics with laws $m^{(1)} \otimes m^{(2)}$: (i) the product rule $\partial_t^j(m_t^{(1)} \otimes m_t^{(2)}) = \sum_{l=0}^j \binom{j}{l}(\partial_t^l m_t^{(1)}) \otimes (\partial_t^{j-l} m_t^{(2)})$ preserves `Track 199 Thm 1(a)` with constant $2^j C$; (ii) iterating `Track 193 (53)` on each factor via Fubini gives $(m'^{(1)} \otimes m'^{(2)})(E) \le C^2 (m^{(1)} \otimes m^{(2)})(E) + O(u^{P_0})$; (iii) the product score is $S^{(1)} + S^{(2)} \in \bigcap_{p<\infty} L^p$; and (iv) triangle inequality on TV preserves `Track 193 (58)` with constant $2 C_{K, a}$. On `Swap-Symmetric Pair`, the affine-invariant mode $\Phi_2(h^{(1)}, h^{(2)}) = Q_{\mathrm{tr}}(h^{(1)}) + Q_{\mathrm{tr}}(h^{(2)}) - 2 U_1(h^{(1)})\cdot U_1(h^{(2)})$ evaluated at two wells $h_{c_1}^{(1)}, h_{c_2}^{(2)}$ satisfies $U_1(h_c) = (2\mathbb{P}(W(0) > c) - 1) e_1$, so $\partial_{c_1} \Phi_2(h_{c_1}^{(1)}, h_{c_2}^{(2)}) = \partial_{c_1} Q_{\mathrm{tr}}(h_{c_1}^{(1)}) + 4 p_W(c_1) (2\mathbb{P}(W(0) > c_2) - 1) \not\equiv 0$ as $c_2$ varies, forcing $\mathcal{D}_{r, F_2} = \Theta(r^{\alpha + \beta})$ (failing $o(r^{3/2})$ in 1+1D and $o(r^{29/18})$ in 2+1D). $\square$

---

## 5. Mechanism 3 Audit: 2+1D $d = 1$ via 3D/4D Joint Concavity, `Track 179 Thm A`, and Upgrade of `Track 198 Thm 5.1`

We now test Mechanism 3 in 2+1D at Milestone 1 ($d = 1$, target $\mathcal{D}_{r, F} = o(r^{25/18})$, where `Swap-Symmetric Pair` $\Delta = 11/9 > 1$ already passes and `Track 179 Thm A` unconditionally rules out zero-innovation $q_t(V) = 0$ modes on $\mathcal{V}_1^{\mathrm{aff}}$).

First, we lift `Track 199 Thm 4(a)`'s 4D joint concavity directly to **two deterministic wells** $z_\pm = \pm e_1$ (where the price $c$ replaces the 2D tilt $v$, yielding exact **3D joint concavity**), and we upgrade `Track 198 Thm 5.1(3)`'s Term-0 / Term-1 cancellation obstruction toward 2+1D $d = 1$.

**Theorem 5 (Exact 3D Joint Concavity on Two Wells, Separated-Tube Upgrade of `Track 198 Thm 5.1`, and `Model C2` Obstruction for Mechanism 3).**

1. *(Exact 3D joint concavity on two deterministic wells in 2+1D, zero self-similarity required.)* *For $\ell \in (0, 1)$, define on $(u, c) \in \mathbb{R}^2 \times \mathbb{R} = \mathbb{R}^3$ the two-slab potential*
   $$
   \Psi_{1-\ell, \ell}(u, c) \;:=\; \inf_{z \in \{-e_1, +e_1\},\; w \in \mathbb{R}^2}
   \left(c\,\mathbf{1}_{\{z = +e_1\}} + D_{0, 1-\ell}(z, w) + \frac{|w|^2}{2\ell} + S_{1-\ell, 1}(w, 0) - \frac{u\cdot w}{\ell}\right),
   \tag{5.1}
   $$
   *with a.s. unique minimizer $(z_*(u, c), w_*(u, c))$. Then $(u, c) \mapsto \Psi_{1-\ell, \ell}(u, c)$ is **exact jointly concave** on $\mathbb{R}^3$ with supergradient $(-w_*/\ell,\; \mathbf{1}_{\{z_* = +e_1\}})$ and exact mean negative distributional Hessian*
   $$
   \mathbb{E}\big[-\mathrm{Hess}_{(u, c)} \Psi_{1-\ell, \ell}(u, c)\big]
   \;=\; \begin{pmatrix}
   \frac{1-\ell}{\ell} & 0 & 0 \\
   0 & \frac{1-\ell}{\ell} & 0 \\
   0 & 0 & 0
   \end{pmatrix}
   + p_W(c - 2 u_1)\begin{pmatrix} 2 \\ 0 \\ -1 \end{pmatrix}\begin{pmatrix} 2 & 0 & -1 \end{pmatrix} \;\succeq\; 0,
   \tag{5.2}
   $$
   *where $p_W$ is the $C^\infty$ density of $W(0) = \Delta_1(0)$. Consequently, its distributional $u$-gradient satisfies the log-free bound*
   $$
   \mathbb{E}\Big[\big|\nabla_u \mathbf{1}_{\{z_*(u, c) = +e_1\}}\big|\Big]
   \;\le\; \sqrt{\left(\frac{2(1-\ell)}{\ell} + 4 p_W(c - 2 u_1)\right) p_W(c - 2 u_1)}
   \;\le\; C\,\ell^{-1/2},
   \tag{5.3}
   $$
   *giving $\mathbb{P}(z_*(r x_i, c) \neq z_*(0, c)) \le C r \ell^{-1/2}$ ($= C r^{\alpha/2} = C r^{7/36}$ at $\ell = r^z$, while `Track 199 Thm 4(b)` applied to two wells gives $\mathbb{P}(I_c \text{ nonconstant on } B(0, r)) \le C (\log(1/r))^C r^\alpha = C (\log(1/r))^C r^{7/18}$). Both are strictly weaker than the true shock probability $r^{\alpha + A}$ and far above the $o(r^{25/18})$ Milestone 1 target — and by `Track 199 Thm 5(c)`, tilt concavity holds verbatim in single-scalar `Model C2` ($q = 7/5, \kappa = 7/29$) where $d = 1$ fails ($\beta_q = 88/93 < 1$).*

2. *(Separated-tube variance lower bound upgrading `Track 198 Thm 5.1(3)` toward 2+1D $d = 1$.)* *Recall from `Track 198 Thm 5.1` that for $f(h) = h(e_1) + h(-e_1) - 2 h(0)$ and $\rho_M(g) = g \chi(g/M)$ ($M \to \infty$), Term 0 and Term 1 of `Track 162 §8 (25)` equal $+M_2(r) - 4 r^z$ and $-M_2(r)$, where $M_2(r) := r^{-\alpha}\mathbb{E}[(\Delta(r e_1) - \Delta(0))^2]$. Fix $K_0 \ge 1, \delta_0 \in (0, 1/2]$ and let $\mathcal{E}_{\mathrm{sep}}(r; K_0, \delta_0) \in \mathcal{F}_{1 - r^z}$ be the event that the time-$(1 - r^z)$ rescaled branches $\tilde a(w) = r^{-\alpha}(A_*(r w) - A_*(0))$, $\tilde b(w) = r^{-\alpha}(B_*(r w) - B_*(0))$ satisfy $|\tilde a(w)|, |\tilde b(w)| \le K_0(1+|w|)^{a_0}$ and admit $z_1, z_2 \in B(0, 2)$ with $|z_1 - z_2| \ge 1/4$ and $(\tilde a(z_1) - \tilde b(z_1)) - (\tilde a(z_2) - \tilde b(z_2)) \ge \delta_0$. Then in **both** $\dim \in \{1, 2\}$, unconditionally,*
   $$
   M_2(r) \;=\; r^{-\alpha}\,\mathbb{E}\Big[\big(\Delta(r e_1) - \Delta(0)\big)^2\Big]
   \;\ge\; \max\!\left(\frac{4\,r^{2-\alpha}}{P_2(r)},\;\; c_0(K_0, \delta_0)\,r^\alpha\,\mathbb{P}\big(\mathcal{E}_{\mathrm{sep}}(r; K_0, \delta_0)\big)\right).
   \tag{5.4}
   $$
   *In particular, in 2+1D: (i) whenever $P_2^{\mathrm{2D}}(r) \le C r^\gamma$ (relaxing `Track 198 Thm 5.1(3)`'s $C r^\alpha$ hypothesis), Cauchy–Schwarz already forces $M_2(r) \ge c r^1$, killing separate Term-0 / Term-1 bounds at $d = 1$; (ii) in the fractal shock regime $\mathbb{P}(\mathcal{E}_{\mathrm{sep}}(r)) \ge c_1 r^{\gamma - \eta}$ (where $P_2^{\mathrm{2D}}(r) \gg r^\gamma$), the second branch of (5.4) forces $M_2(r) \ge c_0 c_1 r^{1 - \eta} \gg r^1$, again killing separate Term-0 / Term-1 bounds at $d = 1$.*

3. *(Why `Track 179 Thm A` does not close Mechanism 3.)* *`Track 179 Thm A` unconditionally eliminates only zero-innovation modes ($q_t(V) = 0$) on $\mathcal{V}_1^{\mathrm{aff}}$; it leaves open positive-innovation modes ($q_t(V) > 0$, obeying `Track 199 Thm 2`'s exact innovation law $q_t(\Phi) = \kappa_\Phi \log(1+t)$ at $\delta = 1$ and mandatory $\Theta(\log R)$ isotropic Gaussian variance divergence per `Track 179 Cor C`). Combining `Track 179 Thm A` with 2-scale/multi-scale resampling (Theorem 2) or 3D/4D concavity (Part 1) does not yield the static sublogarithmic variance bound of `Track 179 Thm B`.*

*Proof.*
**(1)** $\Psi_{1-\ell, \ell}(u, c)$ is a pointwise infimum of affine functions of $(u, c) \in \mathbb{R}^3$, hence jointly concave with supergradient $(-w_*/\ell, \mathbf{1}_{\{z_*=+e_1\}})$. To compute its mean negative Hessian, note that for fixed $(u, c)$, parabolic shear on $[1-\ell, 1]$ shows that $(w_*(u, c), z_*(u, c))$ has the same joint law as the time-$(1-\ell)$ position and time-$0$ origin of the unit-duration two-well geodesic from $\{-e_1, +e_1\}$ (prices $(0, c)$) to $(1, u)$. Indeed, substituting $w = w' + (1-\ell) u$ in $\frac{|w - z|^2}{2(1-\ell)} + \frac{|w|^2}{2\ell} - \frac{u\cdot w}{\ell}$ gives $\frac{|w' - (z - (1-\ell)u)|^2}{2(1-\ell)} + \frac{|w'|^2}{2\ell} + \dots$, or even more directly: shifting the terminal point of $D_{0, 1}$ from $0$ to $u$ replaces $D_{1-\ell, 1}(w, 0) = \frac{|w|^2}{2\ell} + S_{1-\ell, 1}(w, 0)$ by $D_{1-\ell, 1}(w, u) = \frac{|w|^2}{2\ell} - \frac{u\cdot w}{\ell} + \frac{|u|^2}{2\ell} + S_{1-\ell, 1}(w, u) \stackrel{\mathrm{law}}{=} \frac{|w|^2}{2\ell} - \frac{u\cdot w}{\ell} + \frac{|u|^2}{2\ell} + S_{1-\ell, 1}(w, 0)$ (independently of $D_{0, 1-\ell}$!). Hence $\mathbb{E}[\mathbf{1}_{\{z_*(u, c) = +e_1\}}] = \mathbb{P}(W(0) > c - 2 u_1)$. By shear and reflection symmetry along the straight chord from $(0, z_*)$ to $(1, u)$, $\mathbb{E}[w_*(u, c) \mid z_*] = (1-\ell) u + \ell z_*$, so
$$
\mathbb{E}\!\left[-\frac{w_*(u, c)}{\ell}\right]
\;=\; -\frac{1-\ell}{\ell}\,u - \mathbb{E}\big[z_*(u, c)\big]
\;=\; -\frac{1-\ell}{\ell}\,u - \Big(2\,\mathbb{P}\big(W(0) > c - 2 u_1\big) - 1\Big)\,e_1.
$$
Taking $-\nabla_{(u, c)}$ of the mean supergradient gives the exact symmetric PSD $3 \times 3$ matrix (5.2). Mollifying $\Psi_{1-\ell, \ell}$ by a radial $\rho_\varepsilon$ on $\mathbb{R}^3$, writing $-\mathrm{Hess}\,\Psi_\varepsilon = \begin{pmatrix} A_{11} & A_{12} \\ A_{12}^\top & A_{22} \end{pmatrix} \succeq 0$ with $A_{12} = -\nabla_u (\mathbf{1}_{\{z_*=+e_1\}})_\varepsilon$, applying $|A_{12}| \le \sqrt{\mathrm{tr}(A_{11}) A_{22}}$ pointwise, taking expectations via Cauchy–Schwarz, and letting $\varepsilon \downarrow 0$ via Fatou proves (5.3). Applying `Track 199 Thm 4(b)` eq. `(5.8)` to two wells at separation $|e_1 - (-e_1)| = 2$ gives $\mathbb{P}(D_r \ge 2) \le C (\log(1/r))^C r^\alpha$.

**(2)** The first lower bound in (5.4) is `Track 198 Thm 5.1 (5.6)`. For the second, condition on $\mathcal{F}_{1 - r^z}$ and rescale the independent final slab $[1 - r^z, 1]$ by $(r, r^z, r^\alpha)$ to unit duration, so $r^{-\alpha}(\Delta(r e_1) - \Delta(0)) = \tilde X := (\tilde T_1 \tilde a(e_1) - \tilde T_1 \tilde a(0)) - (\tilde T_1 \tilde b(e_1) - \tilde T_1 \tilde b(0))$. On $\mathcal{E}_{\mathrm{sep}}(r; K_0, \delta_0)$, fix $z_1, z_2 \in B(0, 2)$ with $|z_1 - z_2| \ge 1/4$ and $(\tilde a(z_1) - \tilde a(z_2)) - (\tilde b(z_1) - \tilde b(z_2)) \ge \delta_0$. Split the unit rescaled slab into $[0, 1/2]$ and $[1/2, 1]$. On $[1/2, 1]$, let $y_{\mathrm{a}}, y_{\mathrm{b}}$ be $\{0, e_1\}$ ordered so that $(z_2 - z_1)\cdot(y_{\mathrm{b}} - y_{\mathrm{a}}) \ge 0$ (ensuring the straight segments $z_2 \to y_{\mathrm{b}}$ and $z_1 \to y_{\mathrm{a}}$ are uncrossed even in $\dim = 1$!). Impose a positive-probability event $E_{1/2, 1}$ on $[1/2, 1]$ (via *Pairs* cheap crossing along a tube from $(1/2, z_2)$ to $(1, y_{\mathrm{b}})$ and typical bounds on the remaining three connections) on which $\alpha_1 := \widetilde D_{1/2, 1}(z_1, y_{\mathrm{a}}) - \widetilde D_{1/2, 1}(z_2, y_{\mathrm{a}})$ and $\alpha_2 := \widetilde D_{1/2, 1}(z_1, y_{\mathrm{b}}) - \widetilde D_{1/2, 1}(z_2, y_{\mathrm{b}})$ lie within $\delta_0 / 16$ of constants obeying $\alpha_2 - \alpha_1 \ge 1$. On the independent first half $[0, 1/2]$, because $B(z_1, 1/16)$ and $B(z_2, 1/16)$ are strictly disjoint, *Pairs* cheap crossings + exterior barriers allow us to produce, with positive probability $p(K_0, \delta_0) > 0$, two realizations of savings $(M_1, M_2)$ at $z_1, z_2$ (eliminating all starts outside $B(z_1, 1/16) \cup B(z_2, 1/16)$):
- *Choice 1:* $M_1 - M_2$ large positive so both $\tilde a, \tilde b$ at both $y_{\mathrm{a}}, y_{\mathrm{b}}$ minimize inside $B(z_1, 1/32)$, yielding $|\tilde X| \le \delta_0 / 8$.
- *Choice 2:* $M_1 - M_2 - \alpha_1 = \frac{1}{2}((\tilde a(z_1) - \tilde a(z_2)) + (\tilde b(z_1) - \tilde b(z_2)))$, so at $y_{\mathrm{b}}$ both $\tilde a, \tilde b$ minimize inside $B(z_2, 1/32)$ (since $\alpha_2 - \alpha_1 \ge 1 > \delta_0$), while at $y_{\mathrm{a}}$, $\tilde b$ minimizes inside $B(z_1, 1/32)$ and $\tilde a$ minimizes inside $B(z_2, 1/32)$. Computing the difference yields $|\tilde X| \ge \delta_0 / 2 - \delta_0 / 8 > \delta_0 / 4$.

Hence ${\rm Var}(\tilde X \mid \mathcal{F}_{1-r^z}) \ge c_0(K_0, \delta_0) > 0$ on $\mathcal{E}_{\mathrm{sep}}(r; K_0, \delta_0)$. Multiplying by $r^\alpha$ and applying the law of total variance $\mathbb{E}[\tilde X^2] \ge \mathbb{E}[{\rm Var}(\tilde X \mid \mathcal{F}_{1-r^z})]$ yields the second branch of (5.4). **(3)** Follows immediately from `Track 179 Thms A–B & Cor C`, `Track 199 Thm 2`, and Theorems 2–3. $\square$

---

## 6. Part B: Complete Barrier Audit (`Swap-Symmetric Pair`, `Localized C1b**`, `Model C2`, `1D-Emb`) and Exact Structural Separation of $d = 1$ vs. $d = 11/9$

### 6.1. Four-Model Barrier Audit Against Pointwise Exposed-Site Mass (0.1)

We audit all four canonical barrier models against `Track 193 Thm 13`'s pointwise criterion $\mathcal{D}_{r, F}(h_p)(\{z_+\}) = o(r^{\alpha + d})$ at 1+1D ($d = 1$), 2+1D Milestone 1 ($d = 1$, $o(r^{25/18})$), and 2+1D Milestone 2 ($d = 11/9$, $o(r^{29/18})$):

| Barrier Model | Exact Mode Dimension $\Delta$ | 1+1D $d = 1$ ($o(r^{3/2})$) | 2+1D $d = 1$ ($o(r^{25/18})$) | 2+1D $d = 11/9$ ($o(r^{29/18})$) | Exact Axioms Broken / Preserved |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **`Swap-Symmetric Pair`** (`Track 183 Thm 5.1`, `200 §2.1`) | $\Delta = \beta = 2\gamma$ ($1$ in 1D; $11/9$ in 2D) | **BLOCKS** ($\Theta(r^{3/2})$) | **PASSES** ($\Theta(r^{29/18}) = o(r^{25/18})$) | **BLOCKS** ($\Theta(r^{29/18})$) | Breaks ONLY single-scalar min-plus structure; preserves `199 Thm 1`, `193 Lem 16, Cor 18, Thm 20`, exact shear, localization |
| **`Localized C1b**`** (`Track 200 Prop 3.2(3)` + `210` fix: $q \in (20/11, 2)$) | $\Delta = 2\gamma_q = \frac{11}{9}(q-1) \in (1, \frac{11}{9})$ | N/A | **PASSES** ($o(r^{25/18})$) | **BLOCKS** ($\Theta(r^{\alpha + \Delta}) \gg r^{29/18}$) | Passes Milestone 1, stretched-exp. localization, `200 Thm 3.1` bulk conservation; breaks single-scalar & $q = 2$ on auxiliary pair |
| **`Localized C1b**` sub-critical** ($q \in (1, 20/11)$, e.g. $q = 1.7$) | $\Delta = 2\gamma_q \in (0, 1)$ (e.g. $77/90 \approx 0.856$) | N/A | **BLOCKS** ($\Theta(r^{\alpha + \Delta}) \gg r^{25/18}$) | **BLOCKS** | Breaks single-scalar AND $q = 2$ shear ($\alpha_q > 1/2$ on auxiliary pair); satisfies `199 Thm 1` & `193 Thm 20` |
| **`Model C2`** (`Track 165 §3`, single-scalar $L^q$-kinetic at $q = 7/5, \kappa = 7/29$) | $\alpha_q = \frac{49}{93}, \gamma_q = \frac{44}{93}, \beta_q = \frac{88}{93} < 1$ | N/A | **BLOCKS** (single scalar!) | **BLOCKS** | Preserves single-scalar min-plus, $O(2)$ isotropy, localization, **and exact tilt concavity (`199 Thm 5(c)`)**; breaks ONLY exact quadratic shear (A3) / $\alpha < 1/2$ |
| **`1D-Emb`** (`Track 168 §4.3`, $\mathcal{L}_{s,t}(x_1, y_1) + \frac{(x_2-y_2)^2}{2(t-s)}$) | $x_1$-sector: $\Delta = z_{1D} = 3/2$; $x_2$-sector: deterministic kink | $x_1$: **PASSES** ($O(r^2)$) | $x_1$: **PASSES**; $x_2$ at $c=0$: **FAILS** ($\Theta(1)$ singular kink!) | $x_2$ at $c=0$: **FAILS** ($\Theta(1)$) | Preserves single-scalar min-plus + 2D quadratic shear; breaks $O(2)$, `(A3)` in $x_2$, $\kappa < 1/4$ ($\kappa = 1/3$), and **`Track 159 Thm 2.1` / `193 Lem 14` smoothness in $x_2$** ($p_W(c) = \delta_0(c)$ along $x_2$, giving $\mathcal{D}_{r,F}(h_0)(\{+e_2\}) = \Theta(1)$ at $c=0$ and $0$ for $c \ne 0$ once $r < |c|/2$, while price-averaged $I_r(\rho) = \Theta(r^{3/2})$) |

### 6.2. Exact Four-Axis Structural Separation Between $d = 1$ ($o(r^{25/18})$) and $d = 11/9$ ($o(r^{29/18})$) in 2+1D

Our analysis pinpoints the **exact four structural differences** separating Milestone 1 ($d = 1$) from Milestone 2 ($d = 11/9$):

1. **Static vs. Dynamical Equivalence (`Track 179 Thms A–B` & `Track 199 Thm 2`):**
   - **$d = 1$ ($o(r^{25/18})$):** 100% equivalent to a **purely static time-$0$** sublogarithmic spatial variance bound $\liminf_{R \to \infty} \frac{R^2}{\log R}\int e^{-R^2|k|^2}\,d\sigma_0^{F_j}(k) = 0$; every obstructing mode $\Phi \in E_{\mathrm{aff}}^{\le 1}$ must have non-integrable static covariance $C_\Phi \notin L^1(\mathbb{R}^2)$ ($\Theta(\log R)$ divergence at $\delta = 1$ with exact isotropic tail $A_0 = z\kappa_\Phi / (2\pi) > 0$, and negative subleading integral $-\kappa_\Phi / (2\xi(1-\delta)) < 0$ for $\delta < 1$).
   - **$d = 11/9$ ($o(r^{29/18})$):** Strictly **dynamical**; any mode in $(1, 11/9]$ already satisfies `Static-CLT` ($C_\Phi \in L^1(\mathbb{R}^2)$ with $0 < S_\Phi(0) = \frac{\kappa_\Phi}{2\xi(\delta - 1)} < \infty$).
2. **Single-Scalar Requirement (`Swap-Symmetric Pair` Separation):**
   - **$d = 1$ ($o(r^{25/18})$):** `Swap-Symmetric Pair` ALREADY PASSES ($\Theta(r^{29/18}) = o(r^{25/18})$). Hence any proof of Milestone 1 does **not** need to break `Swap-Symmetric Pair` — it must instead break **single-scalar `Model C2`** (by actively using exact quadratic shear (A3) and $\alpha < 1/2$, together with causal min-plus dynamics to exclude static fields like $H_{\mathrm{border}}$ and `Track 199 Thm 3(b)`'s semiconcave $u = A g$).
   - **$d = 11/9$ ($o(r^{29/18})$) and 1+1D $d = 1$ ($o(r^{3/2})$):** `Swap-Symmetric Pair` BLOCKS both (at exact $\Theta(r^z)$), and `Localized C1b**` ($q \in (20/11, 2)$) blocks $(1, 11/9)$ while passing Milestone 1 and `Track 200 Thm 3.1`. Hence both 1+1D $d = 1$ and 2+1D $d = 11/9$ strictly require single-scalar min-plus structure.
3. **Slack Below $z = 29/18$ and Taylor / Score Thresholds:**
   - **$d = 1$:** Has slack $z - (\alpha + 1) = \frac{2}{9} > 0$ below the curvature threshold $r^z = r^{29/18}$ (truncating `Track 162 (25)` at $k_* = 2$, since $4\alpha = 28/18 > 25/18$); `Track 193 Thm 19 (55)` places the derivative score eigenvalue at $b^{-25/18} \gg b^{-29/18}$.
   - **$d = 11/9$:** Sits at **zero slack** ($\alpha + \beta = z = 29/18$, matching 1+1D $\alpha + \beta_{1D} = z_{1D} = 3/2$), forcing $k_* = 3$ in `Track 162 (25)` and placing the derivative score eigenvalue right at $b^{-z} = b^{-29/18}$.
4. **Resampling Regime Separation (Theorem 2):**
   - **$d = 1$:** Direct cancellation threshold $\theta_{\mathrm{dir}}(1) = 1 - A$ is strictly $< 1$ unconditionally (for every $A > 0$), and $k = 1$ single-scale threshold $\frac{1-A}{A}$ drops below $1$ whenever $A > 1/2$ ($\eta_{\mathrm{sh}} < 1/9$) — yet still fails unconditionally against coalescence ($\frac{1-A}{A} > \frac{7}{11} > \frac{11}{18} \ge A$) and against bulk mixing ($\sigma_0 > \frac{247}{198}$).
   - **$d = 11/9$:** Direct threshold $\theta_{\mathrm{dir}}(\beta) = \beta - A$ exceeds $\gamma = 11/18$ always (zero kink-scale margin) and **exceeds $1$** whenever $A \le 2/9$ (making single-scale and even $\infty$-scale resampling impossible for any finite $\theta_{\mathrm{rem}}$ if $A \le 2/9$!).

---

## 7. Exact Surviving Frontier for `Track 193 Thm 13` on Two Wells

Stripping away every single-scale, multi-scale, duration-derivative, and tilt-concavity detour leaves **two razor-sharp irreducible targets**:

1. **1+1D Zero-Integrability Target (Pointwise Two-Well Disintegration, eq. (1.6)):** Prove without Brownian motion or Burke that for $H_0 = \min(D_{0,1}(-1, \cdot), D_{0,1}(+1, \cdot))$, every fixed $y_0 \in \mathbb{R}$, and every smooth affine-invariant cylinder $F$, $\mathbb{E}[Q_F(S_{1/r}\Gamma) \mid Y(0) = y_0] = o(r^{1/2})$ (equivalently $\partial_c \phi_r(c) = o(r^1)$). Any valid proof must avoid conditional $L^1$-bounds at scales $w(\ell) \le r^{1/2}$ (Theorem 3), avoid separate Term-0 / Term-1 bounds (`Track 198 Thm 5.1`), avoid $k$-scale resampling unless it supplies genuine remaining-slab cancellation $\theta_{\mathrm{rem}} > 1/2$ (Theorem 2), and break `Swap-Symmetric Pair`.
2. **2+1D Milestone 1 Target ($d = 1$, $o(r^{25/18})$):** Prove either:
   - *Pointwise two-well / finite-list cancellation:* $\partial_c \mathbb{E}[F(S_{1/r} H_c)] = o(r^1)$ (equivalently $\mathcal{D}_{r, F}(h_p)(\{z_+\}) = o(r^{25/18})$) by exploiting **coupled sign cancellation across realizations** (preserving cross-$\mathcal{F}_{1-\ell}$ signs to evade Theorem 3 and Term-0 / Term-1 signs to evade Theorem 5(2)), actively using **exact quadratic shear (A3) + $\alpha < 1/2$** to break `Model C2`; or
   - *Static time-$0$ route (`Track 179 Thm B`):* prove $\liminf_{R\to\infty} \frac{R^2}{\log R}\int e^{-R^2|k|^2}\,d\sigma_0^{F_j}(k) = 0$ directly on $\mu$ using causal min-plus dynamics + exact quadratic shear (A3) + $\alpha < 1/2$.

---

## 8. Verification Notes

- All rational exponent identities ($\alpha + 1 = 25/18$, $\alpha + \beta = z = 29/18$, $\gamma^2 < \alpha$ at $\kappa = 7/29$, $\gamma + \alpha/\gamma = 247/198 > \beta$, $k$-scale thresholds $E_k(\theta)$ for $k = 1, 2, \infty$, `Localized C1b**` exponents $\gamma_q = \frac{11}{18}(q - 1)$ across $q \in (1, 2]$, `Model C2` $\beta_{7/5} = 88/93$, and PSD verification of the $3 \times 3$ Hessian (5.2)) were verified in exact rational arithmetic using single-core Python (`fractions.Fraction`).
- Zero read-only files were modified; no theorem relies on numerical simulation, Brownian increments, Burke's theorem, or exact integrability; the retracted RHS of `Track 198 Cor 1.2 (1.8)` is never invoked.

# Track 167 · Parabolic Virial Coupling, Vector-Field Ward Identities, and Exact Variogram Smoothness via Group-Specific Shears

## Executive Summary

We push the group-specific triangular-shear method of *response.tex* (Theorem 1 and Corollary 2) to its natural analytical limits across parabolic energy minimization ($J_D(t)$ from Track 159 (53)), infinite-dimensional spatial deformations, nonlinear distributional observables, multi-point velocity correlations, second-order and coupled-scale derivatives, and direct exponent bounds. Every candidate identity is audited against two sharp obstructions: the isotropic fractional Brownian comparison fields $B_\nu$ ($0 < \nu < 1/2$, *response.tex* §5) and the one-transverse-dimensional ($d_\perp = 1$) Directed Landscape ($\kappa = 1/3$, $\alpha = 1/2$).

### Summary of Proved Results and Obstruction Audit

| # | Result | Self-similarity required? | Beats $B_\nu$ obstruction? | Beats $d_\perp = 1$ ($\kappa = 1/3$)? | Mathematical content / Open gap |
|---|---|---|---|---|---|
| 1 | **Parabolic virial & ray-continuation** (Theorem 2.2): $J_D'(t) = \mathbb{E}|Y_t|^2/(2t^2)$ and $\mathbb{E}[Y_t \cdot (\frac{X_h^{(t)} - Y_t}{h} - \frac{Y_t}{t})] = O(h^\eta)$ | No | Ray side uses $X_h^{(t)}$; $J_D$ side fails $B_\nu$ | No ($\kappa=1/3$ satisfies it) | Exact weak continuation of the calibrated ray from the parabolic minimizer $Y_t$ |
| 2 | **Conditional parabolic virial** (Theorem 2.3): $\mathbb{E}[\frac{|Y_t|^2}{2t} \mid -W_t = u] = \kappa u$ a.e. | Yes (non-SS $p$-moment version holds unconditionally) | No (holds for $B_\nu$ with $\kappa = \frac{\nu}{2-\nu}$) | No (holds for Groeneboom's distribution, $\kappa=1/3$) | Exact conditional kinetic-energy law for all self-similar profiles |
| 3 | **Single-law cohomologies** (Theorem 2.4 & Theorem 4.1(c)): $\Psi(D) = \frac{\mathbb{E}|Y_1^D|^2}{2 J_D(1)}$ (avg $\kappa_\pm$), $\Lambda(D) = \frac{M_D'(1)}{M_D(1)}$ (avg $1+\kappa_\pm$), $\Gamma(D) = \frac{V_D'(1)}{2V_D(1)}$ (avg $\alpha_\pm$) | No | $\Psi, \Gamma$ fail $B_\nu$; $\Lambda$ uses stationarity | No | Eliminate auxiliary metric $E$; $\Psi$ needs no $h\downarrow 0$ limit; $\Gamma$ converges stretched-exponentially |
| 4 | **Concave-interpolation bracket & coupling ratio** (Theorem 2.5): $A_D(t) - \frac{M_D(t)}{t} = \mathbb{E}[S_{0,t}(Z_t, 0)] < J_D(t) < m_D(t)$, and $\frac{K_{\mathrm{ray}}/A}{K_{\mathrm{par}}/E_{\mathrm{par}}} = \frac{2}{1+\kappa}$ | Bracket: No; Ratio: Yes | **Yes** (uses $T^D H_D = H_D$; fails for $B_\nu$) | No ($d_\perp=1$ satisfies $\frac{5}{8}A < J < m$ and ratio $3/2$) | Proves $\mathbb{E}[S_{0,t}(Z_t, 0)] > 0$ and isolates non-stationarity diagnostic $\rho(H\mid E) - (1+\kappa_E)$ |
| 5 | **Vector-field Ward identities** (Theorem 3.1): $\lim_{h\downarrow 0}\mathbb{E}[\phi(Y)\cdot(b\frac{Y-X_h^-}{h} + \nabla g(Y))] = 0$ and $\lim_{h\downarrow 0}\mathbb{E}[\phi(Y)\cdot(b\frac{Y-X_h^-}{h} + \frac{Y-Z_h^+}{h})] = 0$ for all $\phi \in C^1_{\mathrm{poly}}$ | No | Uses incoming rays $X_h^-$; outgoing side alone hits $B_\nu$ | No | Rigorous weak Euler-Lagrange / momentum conservation across interface; $C^1$ smoothness of $\mathbb{E}[\Phi(Z_s)]$ |
| 6 | **Nonlinear distributional response** (Theorem 3.2): $\partial_l \mathbb{E}[\Phi(M)] = b \mathbb{E}[\Phi'(M) Y\cdot\frac{Y-X_h^-}{h}] + O_\Phi(h^\eta)$ for all $\Phi \in C^2_{\mathrm{poly}}$ | No (conditional ray identity uses SS) | Outgoing side hits $B_\nu$ | No | Extends *response.tex* Theorem 1 to the full law of $M(l,b)$; yields conditional ray virial given $\Delta_s H_D$ and concave calibrations $R_\Phi$ |
| 7 | **Variogram $C^2$ smoothness & velocity covariance** (Theorem 4.1): $V_D \in C^2(0,\infty)$, $\frac{1}{2}\partial_i\partial_j V_D(x) = \lim_{h\downarrow 0}\mathbb{E}[u_h^i(0) u_h^j(x)]$ with stretched-exp error; fixed-depth $h=1$ long-range tail and loop-circulation decorrelation | No | Uses ray velocities $u_h$, but ratio $\frac{r V''}{V'}=2\alpha-1$ matches $\nabla B_\nu$ | $d_\perp=1$ gives $V'' \equiv 0$ ($r>0$); $d_\perp=2$ gives $V'' < 0$ | Proves $C^2$ regularity of $V_D$ and exact asymptotic curl-freeness of unit-depth ray field $Z_1^{(x)}$ |
| 8 | **$n$-point velocity correlations** (Theorem 4.2): $\partial_{x_1^{i_1}}\cdots\partial_{x_n^{i_n}} C_n = \lim_{h\downarrow 0}\mathbb{E}[\prod_{k=1}^n u_h^{i_k}(x_k)]$ for all $n \ge 2$ | No | **Yes** for $n=3$ ($C_3 \equiv 0$ for all $B_\nu$) | **Yes** for $n=3$ ($C_3 \equiv 0$ in 1+1D Brownian KPZ) | Separates 3D FPP from $B_\nu$ and 1+1D KPZ; proving $C_3 \not\equiv 0$ remains open |
| 9 | **2nd-order dilation barrier, Hessian & squeeze** (Proposition 4.3): $+1/h$ kinetic cancellation; $\det D^2_{(l,\log b)} f_{\mathrm{par}} = 4 J_D^2 \frac{d}{d\tau}\Psi(\Phi_{e^\tau} D)$; $f_{\mathrm{sq,par}}(\varepsilon; t) \le -J_D(t/\cosh(2\varepsilon))$ | No | N/A (structural barrier) | No | Explains why cross-site $\partial_{x_1}\partial_{x_2}$ works while same-site $\partial_l^2$ hits a $1/h$ divergence |
| 10 | **Coupled-scale tests & post-evolution drift** (Proposition 4.4): $\int_0^v (R(D_u, D_v) - R(D_u, D)) du = \log(b(D,D_v)b(D_v,D))$; $\partial_s F_{D,E}(1,0,b) = \xi_E(\alpha_E-\alpha_D)\mathbb{E}[G_E(Y)]$ | Drift: Yes; Integral: No | No ($\partial_s F_{B_\nu, E} = \xi_E(\alpha_E-\nu)\mathbb{E}[G_E(Y)]$) | No | Bridges *response.tex* directly to Track 159 Theorem 9.1 ($g_{E,D}(s,b) = F_{D,E}(s,0,b)$) |
| 11 | **Stationary-ray signed area** (Proposition 5.2): $\mathbb{E}[\det(X_s^{(x_1)}-X_s^{(x_0)}, X_s^{(x_2)}-X_s^{(x_0)})] = A$ and $\mathbb{P}(3 \text{ disjoint to depth } s) \ge \frac{c r^2}{L s q_D(s)}$ | No | **Yes** (3 rays in $\mathbb{R}^2$) | **Yes** (intrinsically $d_\perp=2$) | Stationary counterpart of *Triangles* Proposition 6.1; upper bound for $\kappa \le 1/4$ remains open |

**Bottom line on direct bounds for $\kappa$ and $\kappa_+ - \kappa_-$:** No new numerical bound ($\kappa < 1/4$ or $\kappa > 1/5$) and no proof of $\kappa_- = \kappa_+$ follow from the group-shear identities alone. We prove why: every dimension-independent variational consequence of *response.tex* holds verbatim in the $d_\perp = 1$ Directed Landscape ($\kappa = 1/3$, $K/A = 3/8 > 8/25$) and in higher transverse dimensions ($\kappa < 1/5$), while every outgoing-only comparison hits the $B_\nu$ obstruction. The genuine new structural levers that *do* survive the $B_\nu$ obstruction are (i) the min-plus stationarity coupling ratio $\frac{2}{1+\kappa}$ and non-stationarity diagnostic $\rho(H\mid E) - (1+\kappa_E)$, (ii) the non-Gaussian $3$-point velocity correlation $\partial_{x_1}\partial_{x_2}\partial_{x_3} C_3$, and (iii) the $d_\perp = 2$ stationary-ray signed area identity.

---

## 1. Setup, Inputs, and Conventions

We work conditionally on the directed continuum limit inputs of *response.tex* §1 and §4 (coming from *Pulses* Theorems A–B, *Rays* Theorems A–B and §§2, 5, *Midpoints* §4, and *Braids*):

1. **Limiting laws and rescaling flow.** Let $\mathcal{R}$ denote the compact family of directed limiting laws $D = (D_{s,t}(x,y))_{s<t,\, x,y\in\mathbb{R}^2}$ for a fixed smooth isotropic three-dimensional FPP metric, normalized by $q_D(1) = 1$, where $q_D(t) := (\mathrm{Var}(D_{0,t}(0,0)))^{1/2}$ and $w_D(t) := \sqrt{t q_D(t)}$. Write $m_D(t) := \mathbb{E}[D_{0,t}(0,0)]$, $F_D(t) := \mathbb{E}\inf_x D_{0,t}(x,0)$, and $S_{s,t}(x,y) := D_{s,t}(x,y) - \frac{|x-y|^2}{2(t-s)}$. For $t > 0$, $\Phi_t D \in \mathcal{R}$ denotes the law of $D$ in units $(t, w_D(t), q_D(t))$, i.e., $(\Phi_t D)_{u,v}(x,y) = q_D(t)^{-1} D_{tu, tv}(w_D(t) x, w_D(t) y)$. For $l \in \mathbb{R}$, write $D_l := \Phi_{t_l} D$ where $w_D(t_l) = e^l$ (taking the first hitting time if $w_D$ is not strictly monotone).
2. **Uniform growth and tail bounds.** There exist uniform constants $0 < \sigma \le \rho < 1/3$ and $c, C > 0$ such that for all $D \in \mathcal{R}$ and $0 < s \le t$:
   $$c (t/s)^\sigma \le \frac{q_D(t)}{q_D(s)} \le C (t/s)^\rho, \qquad m_D(t) \asymp q_D(t), \qquad F_D(t) \ge c q_D(t).$$
   In any unit frame, $|S_{s,t}(x,y)| \le U (1 + \log(2 + |x| + |y|))^C$ simultaneously on subintervals of a unit interval, where $U$ has a uniform stretched exponential tail $\mathbb{P}(U > a) \le C \exp(-c a^c)$.
3. **Stationary profile and calibrated backward rays.** Each $D \in \mathcal{R}$ admits a unique causal zero-slope eternal solution $H_D(t,x)$ (modulo a global constant); write $H_D(x) := H_D(0,x) - H_D(0,0)$ with $H_D(0) = 0$. Space-time increments are centered and stationary; $\sup_{|x|\le 1} |H_D(x)|$ has a uniform stretched exponential tail, and $\|H_D(w_D(t) e)\|_2 \asymp q_D(t)$. Summing over dyadic radii gives $|H_D(x)| \le U(1 + |x|)^a$ for any fixed $a \in (2\rho/(1+\rho), 1)$. For each prescribed site $x \in \mathbb{R}^2$, there is an a.s. unique backward calibrated ray $s \mapsto X_s^{(x)}$ ($s \ge 0$) starting at $X_0^{(x)} = x$ (at time $0$, position at time $-s$ is $X_s^{(x)}$). Write $Z_s := X_s^{(0)}$ for the ray from the origin, $Z_s^{(x)} := X_s^{(x)} - x$ for its displacement, and define the depth-$h$ backward ray velocity field
   $$u_h(x) := \frac{x - X_h^{(x)}}{h} = -\frac{Z_h^{(x)}}{h}.$$
   Note the sign convention: for a smooth solution of Hamilton–Jacobi $\partial_t H + \frac{1}{2}|\nabla H|^2 = 0$, the characteristic satisfies $\dot{X}(0) = +\nabla H(0, x)$, so $X(-h) = x - h \nabla H(0, x) + o(h)$ and $u_h(x) = \frac{x - X(-h)}{h} \to +\nabla H(0, x)$.
4. **Notation for self-similarity.** We make **no** assumption of self-similarity unless explicitly stated. When $D$ is self-similar ($\Phi_t D = D$ for all $t > 0$), we write $q_D(t) = t^\kappa$, $w_D(t) = t^\xi$ with $\xi = (1+\kappa)/2$, and $\alpha = 2\kappa/(1+\kappa) = \kappa/\xi \in (0, 1/2)$. For a general original metric with lower and upper growth indices $\kappa_- \le \kappa_+$, we write $\alpha_\pm = 2\kappa_\pm/(1+\kappa_\pm)$ and $D^\pm \in \mathcal{R}$ for extremal laws with $q_{D^\pm}(t) = t^{\kappa_\pm + o(1)}$ at infinity (*Pulses* Theorem B).
5. **Polynomial growth class.** We write $C^k_{\mathrm{poly}}(\mathbb{R}^d; \mathbb{R}^m)$ for $C^k$ functions whose derivatives of orders $0, \dots, k$ grow at most polynomially at infinity.

---

## 2. Parabolic Energy $J_D(t)$, Virial Coupling, and Intrinsic Cohomology

Following Track 159 (53), define for every $D \in \mathcal{R}$ and $t > 0$ the deterministic parabolic minimum and parabolic energy
$$W_t := \inf_{x\in\mathbb{R}^2}\left\{ H_D(x) + \frac{|x|^2}{2t} \right\}, \qquad J_D(t) := -\mathbb{E}[W_t] = -\mathbb{E}\inf_{x\in\mathbb{R}^2}\left\{ H_D(x) + \frac{|x|^2}{2t} \right\}. \tag{2.1}$$
Since $H_D(0) = 0$, we have $W_t \le 0$ pointwise, and Track 159 §9.1–§9.2 shows that $J_D(1)$ is continuous on $\mathcal{R}$, uniformly bounded above and away from zero, and satisfies the exact rescaling identity
$$J_D(t) = q_D(t) J_{\Phi_t D}(1) \qquad (t > 0). \tag{2.2}$$

### 2.1. Extension of *response.tex* Theorem 1 to Deterministic Superlinear Prices

**Proposition 2.1.** *Let $g \in C(\mathbb{R}^2)$ be a deterministic continuous function satisfying the superlinear lower bound $g(z) \ge c_1 |z|^{1+\epsilon_0} - C_1$ for some $c_1, \epsilon_0 > 0$ and $C_1 \ge 0$, and the polynomial upper bound $g(z) \le C_2(1 + |z|^p)$. For $(l, b) \in \mathbb{R} \times (0, \infty)$, put*
$$f(l, b) := \mathbb{E}\inf_{z \in \mathbb{R}^2} \big\{ b H_D(e^l z) + g(z) \big\}.$$
*Then for every $(l, b)$ the minimizer $z_*$ (hence $Y = e^l z_*$) and its backward calibrated ray $X_h$ are almost surely unique, $f$ is $C^1$ on $\mathbb{R} \times (0, \infty)$, and uniformly on compact subsets of $\mathbb{R} \times (0, \infty)$ and $0 < h < 1/2$,*
$$\partial_b f(l, b) = \mathbb{E}[H_D(Y)], \qquad \partial_l f(l, b) = b\,\mathbb{E}\!\left[ Y \cdot \frac{Y - X_h}{h} \right] + O(h^\eta), \tag{2.3}$$
*where $\eta > 0$ depends only on the power bounds $(\sigma, \rho)$. In particular, this applies uniformly on compact intervals of $t > 0$ to $g(z) = \frac{|z|^2}{2t}$ and to $g(z) = \frac{|z|^p}{p t}$ ($p > 1$).*

*Proof.* We verify each step of *response.tex* §§2–3 for $K = \mathbb{R}^2$ and deterministic $g$.
1. *Localization.* Choose $a \in (2\rho/(1+\rho), 1)$ so that $|H_{-v}(y)| \le U(1+|y|)^a$ with $U$ having a uniform stretched exponential tail. Comparing any $z \in \mathbb{R}^2$ with $z = 0$ (where $b H_{-v}(0) + g(0) = g(0) \le C_2$) shows that every $O(1)$-near-minimizer of $b H_{-v}(e^l z) + g(z)$ satisfies $c_1 |z|^{1+\epsilon_0} \le b U (1 + e^l |z|)^a + C_1 + C_2 + O(1)$. Since $a < 1 < 1 + \epsilon_0$, this localizes all near-minimizers to a ball of radius $L^C$ ($L = 1 + |\log h|$) with failure probability $O(h^P)$ and supplies uniform bounds on all polynomial moments $\mathbb{E}|Y|^m$, uniformly under truncation to any closed ball $\overline{B}_R$ ($R \ge 1$).
2. *Local slab control, packing, and uniqueness.* The bound *response.tex* (60) on $[-v, 0]$ depends only on $D$. Because $p(y) = g(e^{-l} y)/b$ is deterministic, conditioning on $p$ is vacuous. The packing argument on $[-h-u, -h]$ (*response.tex* lines 64–75) and the uniqueness argument (*response.tex* line 78) use only the randomness of the past slabs of $D$ and the bend lemma of *Midpoints* §4; neither requires any randomness in $g$. Hence $Y$ and its calibrated past $X_h$ are a.s. unique.
3. *Cauchy convergence and derivative identification.* Sections 3 of *response.tex* proceeds verbatim on each truncated ball $\overline{B}_R$ ($R \ge 1$) via finite nets, with uniform error $O(h^\eta)$ independent of $R$, and letting $R \to \infty$ yields (2.3). $\square$

### 2.2. Exact Parabolic Virial and Ray-Continuation Identities

Write $Y_t$ for the a.s. unique minimizer of $H_D(x) + \frac{|x|^2}{2t}$, and $X_h^{(t)}$ for the position at time $-h$ of the calibrated backward ray in $D$ from $(0, Y_t)$. Set
$$K_{\mathrm{par}}(t) := \frac{\mathbb{E}|Y_t|^2}{2t}, \qquad E_{\mathrm{par}}(t) := -\mathbb{E}[H_D(Y_t)],$$
so that $J_D(t) = E_{\mathrm{par}}(t) - K_{\mathrm{par}}(t)$.

**Theorem 2.2 (Parabolic Virial & Ray-Continuation Identity).** *For every $D \in \mathcal{R}$ (without assuming self-similarity):*
1. *(Exact derivative and convexity.) $t \mapsto J_D(t)$ is $C^1$ on $(0, \infty)$ with*
   $$J_D'(t) = \frac{\mathbb{E}|Y_t|^2}{2t^2} = \frac{K_{\mathrm{par}}(t)}{t} > 0, \qquad E_{\mathrm{par}}(t) = J_D(t) + t J_D'(t) = \frac{d}{dt}\big(t J_D(t)\big). \tag{2.4}$$
   *Moreover, $t \mapsto t J_D(t)$ is convex on $(0, \infty)$ (equivalently $s \mapsto -J_D(1/s)$ is concave on $(0, \infty)$), and both $t \mapsto \mathbb{E}|Y_t|^2 = 2 t^2 J_D'(t)$ and $t \mapsto E_{\mathrm{par}}(t)$ are continuous and non-decreasing on $(0, \infty)$.*
2. *(Pathwise shock-jump relation.) Almost surely, $t \mapsto |Y_t|^2$ is non-decreasing, $t \mapsto H_D(Y_t)$ is non-increasing, and as positive Radon measures on $(0, \infty)$,*
   $$-d\big(H_D(Y_t)\big) = \frac{1}{2t}\, d\big(|Y_t|^2\big). \tag{2.5}$$
3. *(Ray-continuation identity.) Uniformly on compact subsets of $t \in (0, \infty)$ and $0 < h < 1/2$,*
   $$\mathbb{E}\!\left[ Y_t \cdot \left(\frac{X_h^{(t)} - Y_t}{h} - \frac{Y_t}{t}\right) \right] = O(h^\eta), \qquad \text{equivalently}\quad \lim_{h\downarrow 0} \mathbb{E}\!\left[ Y_t \cdot \frac{X_h^{(t)} - Y_t}{h} \right] = \frac{\mathbb{E}|Y_t|^2}{t} = 2 t J_D'(t). \tag{2.6}$$

*Proof.* Define $f_{\mathrm{par}}(l, b; t) := \mathbb{E}\inf_z \{ b H_D(e^l z) + \frac{|z|^2}{2t} \}$. Changing variables to $x = e^l z$ gives the exact scaling identity
$$f_{\mathrm{par}}(l, b; t) = \mathbb{E}\inf_{x \in \mathbb{R}^2} \left\{ b H_D(x) + \frac{e^{-2l}|x|^2}{2t} \right\} = b\,\mathbb{E}\inf_{x \in \mathbb{R}^2} \left\{ H_D(x) + \frac{|x|^2}{2(b e^{2l} t)} \right\} = -b J_D(b e^{2l} t). \tag{2.7}$$
By Proposition 2.1, $(l, b) \mapsto f_{\mathrm{par}}(l, b; t)$ is $C^1$, so $t \mapsto J_D(t) = -f_{\mathrm{par}}(\frac{1}{2}\log t, 1; 1)$ is $C^1$ on $(0, \infty)$. Differentiating $-J_D(1/s) = \mathbb{E}\inf_x\{H_D(x) + \frac{s}{2}|x|^2\}$ in $s = 1/t$: for any $0 < s_1 < s_2$, testing each minimizer in the other problem gives pathwise
$$\frac{s_2 - s_1}{2}|Y_{1/s_2}|^2 \le W_{1/s_2} - W_{1/s_1} \le \frac{s_2 - s_1}{2}|Y_{1/s_1}|^2. \tag{2.8}$$
In particular, $|Y_{1/s_2}|^2 \le |Y_{1/s_1}|^2$, so $t \mapsto |Y_t|^2$ is pathwise non-decreasing, and testing $Y_{t_1}, Y_{t_2}$ ($t_1 < t_2$) in each other's problems gives $H_D(Y_{t_2}) \le H_D(Y_{t_1})$ pathwise. Taking expectations in (2.8) and using a.s. uniqueness of $Y_t$ (so $Y_{t'} \to Y_t$ a.s. as $t' \to t$, with uniform $L^4$ bounds from Proposition 2.1) yields $\frac{d}{ds}(-J_D(1/s)) = \frac{1}{2}\mathbb{E}|Y_{1/s}|^2$, hence $J_D'(t) = \frac{\mathbb{E}|Y_t|^2}{2t^2}$. Since $J_D(t) > 0$ by Track 159 §9.1, $\mathbb{E}|Y_t|^2 > 0$ (otherwise $Y_t = 0$ a.s. and $J_D(t) = 0$). Differentiating (2.7) in $b$ at $(0, 1)$ gives $\mathbb{E}[H_D(Y_t)] = -J_D(t) - t J_D'(t)$, which is the second half of (2.4). Since $-t J_D(t) = \mathbb{E}\inf_x\{t H_D(x) + |x|^2/2\}$ is an expectation of infima of affine functions of $t$, $t J_D(t)$ is convex.

For (2.5), on any interval $[a, b] \subset (0, \infty)$, the pathwise envelope identity $W_b - W_a = -\int_a^b \frac{|Y_u|^2}{2u^2}\,du$ holds since $u \mapsto W_u$ is locally Lipschitz with derivative $-\frac{|Y_u|^2}{2u^2}$ at every continuity point of the monotone function $u \mapsto |Y_u|^2$. Integrating $\frac{1}{2u} d(|Y_u|^2)$ by parts against $\frac{1}{2u}$ gives
$$\int_a^b \frac{1}{2u}\,d(|Y_u|^2) = \left[\frac{|Y_u|^2}{2u}\right]_a^b + \int_a^b \frac{|Y_u|^2}{2u^2}\,du = \left(\frac{|Y_b|^2}{2b} - W_b\right) - \left(\frac{|Y_a|^2}{2a} - W_a\right) = -\big(H_D(Y_b) - H_D(Y_a)\big),$$
proving (2.5) as an identity of Radon measures.

Finally, differentiating (2.7) in $l$ at $(l, b) = (0, 1)$ gives $\partial_l f_{\mathrm{par}}(0, 1; t) = -2 t J_D'(t) = -\frac{\mathbb{E}|Y_t|^2}{t}$. Equating this with (2.3) gives $\mathbb{E}[Y_t \cdot \frac{Y_t - X_h^{(t)}}{h}] + O(h^\eta) = -\frac{\mathbb{E}|Y_t|^2}{t}$, which rearranges to (2.6). $\square$

*Geometric meaning of (2.6).* Viewing $g(x) = \frac{|x|^2}{2t}$ as the deterministic free-space kinetic cost from $(0, x)$ to $(t, 0)$, the straight chord from $(t, 0)$ through $(0, Y_t)$ has backward velocity $+Y_t / t$. Equation (2.6) asserts that in expected radial inner product with $Y_t$, the random calibrated backward ray in $D$ starting from $(0, Y_t)$ has the *exact* same initial velocity as this deterministic straight continuation, with power-law error $O(h^\eta)$.

### 2.3. Exact Conditional Parabolic Virial Identity

Differentiating the Laplace transform of $-W_t \ge 0$ lifts Theorem 2.2(1) to the full conditional expectation of $|Y_t|^2$ given $W_t$.

**Theorem 2.3 (Conditional Parabolic Virial Identity).**
1. *(General $D \in \mathcal{R}$.) For every $p > 0$, $t \mapsto J_D^{[p]}(t) := \mathbb{E}[(-W_t)^p]$ is $C^1$ on $(0, \infty)$ with*
   $$\frac{d}{dt} J_D^{[p]}(t) = \frac{p}{2t^2}\,\mathbb{E}\!\left[ (-W_t)^{p-1} |Y_t|^2 \right], \qquad \frac{d \log J_D^{[p]}(t)}{d \log t} = \frac{p\,\mathbb{E}\big[(-W_t)^{p-1} |Y_t|^2\big]}{2t\,\mathbb{E}\big[(-W_t)^p\big]}. \tag{2.9}$$
   *More generally, for every $\lambda > 0$, $\frac{\partial}{\partial t}\mathbb{E}[e^{-\lambda(-W_t)}] = -\frac{\lambda}{2t^2}\,\mathbb{E}[|Y_t|^2 e^{-\lambda(-W_t)}]$.*
2. *(Self-similar case.) If $H_D(\lambda\,\cdot) \stackrel{\mathrm{law}}{=} \lambda^\alpha H_D$ for all $\lambda > 0$ (equivalently $W_t \stackrel{\mathrm{law}}{=} t^\kappa W_1$ with $\kappa = \frac{\alpha}{2-\alpha}$), then for almost every $u > 0$ (with respect to the law of $-W_t$),*
   $$\mathbb{E}\!\left[ \frac{|Y_t|^2}{2t} \,\Big|\, -W_t = u \right] = \kappa\,u, \qquad \mathbb{E}\!\left[ -H_D(Y_t) \,\Big|\, -W_t = u \right] = (1+\kappa)\,u. \tag{2.10}$$

*Proof.* From (2.8), $t \mapsto -W_t \ge 0$ is non-decreasing and locally Lipschitz with derivative $\frac{|Y_t|^2}{2t^2}$ at every continuity point of $t \mapsto |Y_t|^2$. For any $\lambda > 0$, the boundedness of $e^{-\lambda(-W_t)} \in (0, 1]$ and uniform $L^2$ bounds on $|Y_t|^2$ on compact intervals of $t > 0$ justify differentiating under the expectation, giving
$$t\,\frac{\partial}{\partial t}\mathbb{E}\big[e^{-\lambda(-W_t)}\big] = -\lambda\,\mathbb{E}\!\left[\frac{|Y_t|^2}{2t}\,e^{-\lambda(-W_t)}\right].$$
The same dominated convergence (using stretched exponential tails of $-W_t$ and polynomial moments of $|Y_t|$) proves (2.9) for all $p > 0$. Under self-similarity, $-W_t \stackrel{\mathrm{law}}{=} t^\kappa (-W_1)$, so $\mathbb{E}[e^{-\lambda(-W_t)}] = \mathbb{E}[e^{-\lambda t^\kappa(-W_1)}]$, whose $t\partial_t$-derivative equals $-\lambda \kappa\,\mathbb{E}[(-W_t) e^{-\lambda(-W_t)}]$. Canceling $-\lambda$ gives
$$\mathbb{E}\!\left[\frac{|Y_t|^2}{2t}\,e^{-\lambda(-W_t)}\right] = \kappa\,\mathbb{E}\big[(-W_t)\,e^{-\lambda(-W_t)}\big] \qquad \text{for all } \lambda > 0.$$
Both $\frac{|Y_t|^2}{2t}$ and $\kappa(-W_t)$ are nonnegative integrable variables. By uniqueness of the Laplace transform of finite positive measures on $[0, \infty)$, the two measures $\mu_1(A) := \mathbb{E}[\frac{|Y_t|^2}{2t}\mathbf{1}_{\{-W_t \in A\}}]$ and $\mu_2(A) := \kappa\,\mathbb{E}[(-W_t)\mathbf{1}_{\{-W_t \in A\}}]$ coincide, yielding the first identity in (2.10). The second follows from $-H_D(Y_t) = (-W_t) + \frac{|Y_t|^2}{2t}$. $\square$

*Obstruction check.* Theorem 2.3 holds for *any* self-similar profile $H$, including $B_\nu$ (with $\kappa = \frac{\nu}{2-\nu}$) and one-dimensional two-sided Brownian motion ($\kappa = 1/3$, where $Y_1$ follows Chernoff's distribution and $-W_1$ follows Groeneboom's maximum law). It therefore cannot by itself pin down $\kappa$.

### 2.4. Single-Law Cohomological Equations for $\log q_D$

Compare *response.tex* Theorem 3 (eq. (184)), which recovers $\alpha_\pm$ by averaging a two-law ratio $R(D_l^\pm, E)$ along spatial log-scale $l$, with two intrinsic **single-law** cohomological equations on $\mathcal{R}$ along time log-scale $u = \log t$.

For every $D \in \mathcal{R}$, recall $M_D(s) := \frac{1}{2}\mathbb{E}|Z_s^D|^2$, $A_D(s) := \mathbb{E}[D_{-s,0}(Z_s^D, 0)]$, and define the single-law observables
$$\Psi(D) := \frac{\mathbb{E}|Y_1^D|^2}{2 J_D(1)}, \qquad M(D) := M_D(1), \qquad A(D) := A_D(1), \qquad \Lambda(D) := \frac{M_D'(1)}{M_D(1)} = \frac{A(D)}{M(D)}\,R(D, D). \tag{2.11}$$

**Theorem 2.4 (Intrinsic Single-Law Cohomologies for the Fluctuation Cocycle).**
1. *Both $\Psi : \mathcal{R} \to (0, \infty)$ and $\Lambda : \mathcal{R} \to \mathbb{R}$ are continuous, with $J_D(1), M(D), A(D)$ continuous and uniformly bounded above and away from zero on $\mathcal{R}$.*
2. *For every $D \in \mathcal{R}$ and every $T \in \mathbb{R}$,*
   $$\log q_D(e^T) = \int_0^T \Psi(\Phi_{e^u} D)\,du + \log J_D(1) - \log J_{\Phi_{e^T} D}(1), \tag{2.12}$$
   $$T + \log q_D(e^T) = \int_0^T \Lambda(\Phi_{e^u} D)\,du + \log M(D) - \log M(\Phi_{e^T} D). \tag{2.13}$$
3. *For every $\Phi$-invariant probability measure $\varpi$ on $\mathcal{R}$ with growth exponent $\kappa(\varpi) := \int_{\mathcal{R}} \log q_D(e)\,d\varpi(D)$,*
   $$\int_{\mathcal{R}} \Psi(D)\,d\varpi(D) = \kappa(\varpi), \qquad \int_{\mathcal{R}} \Lambda(D)\,d\varpi(D) = 1 + \kappa(\varpi), \qquad \int_{\mathcal{R}} \big(\Lambda(D) - 1 - \Psi(D)\big)\,d\varpi(D) = 0. \tag{2.14}$$
   *In particular, for the extremal laws $D^\pm$, $\lim_{T\to\infty} \frac{1}{T}\int_0^T \Psi(\Phi_{e^u} D^\pm)\,du = \kappa_\pm$ and $\kappa_+ - \kappa_- \le \sup_{D \in \mathcal{R}} \Psi(D) - \inf_{D \in \mathcal{R}} \Psi(D)$.*
4. *(Non-self-similar Corollary 2 relation.) For every $D \in \mathcal{R}$ and $s > 0$,*
   $$\frac{\mathbb{E}|Z_s^D|^2}{2s A_D(s)} = \frac{M_D(s)}{s A_D(s)} = \frac{R(\Phi_s D, \Phi_s D)}{\Lambda(\Phi_s D)}. \tag{2.15}$$

*Proof.*
*Step 1 (Continuity and strict positivity).* Continuity and uniform positivity of $J_D(1)$ and $A(D)$ follow from Track 159 §9.1–§9.2 and *response.tex* Lemma 1 ($A(D) \ge F_D(1) \ge c > 0$). If $M(D) = 0$ then $Z_1^D = 0$ a.s., so $0 = \mathbb{E}[H_D(Z_1^D) + D_{0,1}(Z_1^D, 0)] = m_D(1) \ge c > 0$, a contradiction; hence $M(D) > 0$. If $D_n \to D$ in $\mathcal{R}$, then $H_{D_n} \Rightarrow H_D$ locally uniformly and $(H_{D_n}, D_n) \Rightarrow (H_D, D)$. By a.s. uniqueness of $Y_1^D$ and $Z_1^D$ and uniform moment bounds, $Y_1^{D_n} \Rightarrow Y_1^D$ and $Z_1^{D_n} \Rightarrow Z_1^D$ with converging second moments, proving continuity of $M(D)$ and $\Psi(D)$ (hence $\inf_{\mathcal{R}} M > 0$ and $\inf_{\mathcal{R}} \Psi > 0$ by compactness). By *response.tex* Theorem 1 and §4, $R_h(D, D) \to R(D, D)$ uniformly on $\mathcal{R}$ and each $R_h(D, D)$ is continuous by a.s. uniqueness of $(Z_1, Z_{1+h})$ and uniform moments; hence $R(D, D)$ and $\Lambda(D)$ are continuous on $\mathcal{R}$.

*Step 2 (Cohomology (2.12)).* Rescaling $x = w_D(t)\tilde{x}$ in $H_D(x) + \frac{|x|^2}{2t}$ gives $Y_t^D \stackrel{\mathrm{law}}{=} w_D(t) Y_1^{\Phi_t D}$, so $\frac{\mathbb{E}|Y_t^D|^2}{2t} = q_D(t)\frac{\mathbb{E}|Y_1^{\Phi_t D}|^2}{2}$. Dividing by (2.2) and using (2.4) yields
$$\frac{d}{d\log t}\log J_D(t) = \frac{t J_D'(t)}{J_D(t)} = \frac{\mathbb{E}|Y_t^D|^2}{2t J_D(t)} = \Psi(\Phi_t D).$$
Integrating from $t = 1$ to $t = e^T$ and substituting $\log J_D(e^T) = \log q_D(e^T) + \log J_{\Phi_{e^T} D}(1)$ gives (2.12).

*Step 3 (Cohomology (2.13) and (2.15)).* By rescaling, $Z_s^D \stackrel{\mathrm{law}}{=} w_D(s) Z_1^{\Phi_s D}$, so $M_D(s) = s q_D(s) M(\Phi_s D)$, and $A_D(s) = q_D(s) A(\Phi_s D)$. Rescaling $f_s^D(l, b) = \mathbb{E}\inf_z\{b H_D(e^l z) + D_{0,s}(z, 0)\}$ into units of $s$ gives $f_s^D(l, b) = q_D(s) f_1^{\Phi_s D}(l, b)$. Differentiating in $l$ at $(0, 1)$ and applying *response.tex* Corollary 2 on both sides gives
$$M_D'(s) = -\partial_l f_s^D(0, 1) = -q_D(s)\,\partial_l f_1^{\Phi_s D}(0, 1) = q_D(s) M_{\Phi_s D}'(1).$$
Dividing by $M_D(s) = s q_D(s) M(\Phi_s D)$ gives $\frac{d}{d\log s}\log M_D(s) = \frac{s M_D'(s)}{M_D(s)} = \Lambda(\Phi_s D)$, and integrating from $s = 1$ to $s = e^T$ gives (2.13). Dividing $M_D'(s) = q_D(s) M_{\Phi_s D}'(1)$ by $A_D(s) = q_D(s) A(\Phi_s D)$ gives $\frac{M_D'(s)}{A_D(s)} = R(\Phi_s D, \Phi_s D)$, so $\frac{M_D(s)}{s A_D(s)} = \frac{M_D(s)}{s M_D'(s)}\frac{M_D'(s)}{A_D(s)} = \frac{R(\Phi_s D, \Phi_s D)}{\Lambda(\Phi_s D)}$, proving (2.15). Integrating (2.12)–(2.13) against any $\Phi$-invariant $\varpi$ cancels the coboundaries and gives (2.14). $\square$

*Remark.* Unlike *response.tex*'s $R(D, E)$, the observable $\Psi(D)$ requires **no** auxiliary law $E$, **no** implicit calibration $b(D, E)$, and **no** short-slab limit $h \downarrow 0$, and is strictly positive pointwise on $\mathcal{R}$. However, $\Psi(B_\nu) = \frac{\nu}{2-\nu}$ varies freely over $(0, 1/3)$ on the comparison fields $B_\nu$, so bounding the oscillation $\sup_{\mathcal{R}} \Psi - \inf_{\mathcal{R}} \Psi$ still requires distinguishing admissible profiles $H_D$ from $B_\nu$.

### 2.5. Concave-Interpolation Bracket and Stationary-Ray / Parabolic Coupling

We now couple the parabolic minimization ($W_t$, deterministic price $\frac{|x|^2}{2t}$) directly to the stationary-ray minimization ($0$, random price $D_{0,t}(x, 0) = \frac{|x|^2}{2t} + S_{0,t}(x, 0)$). Define the interpolating free energy
$$\Phi_t(\lambda) := \mathbb{E}\inf_{x\in\mathbb{R}^2}\left\{ H_D(x) + \frac{|x|^2}{2t} + \lambda S_{0,t}(x, 0) \right\}, \qquad \lambda \in \mathbb{R}. \tag{2.16}$$

**Theorem 2.5 (Concave-Interpolation Bracket and Coupling Ratio).**
1. *(General $D \in \mathcal{R}$.) For every $t > 0$, $\Phi_t$ is finite and concave on $\mathbb{R}$, with $\Phi_t(0) = -J_D(t) < 0$, $\Phi_t(1) = 0$, and differentiable at $\lambda = 0, 1$ with*
   $$\Phi_t'(0) = \mathbb{E}[S_{0,t}(Y_t, 0)] = m_D(t), \qquad \Phi_t'(1) = \mathbb{E}[S_{0,t}(Z_t, 0)] = A_D(t) - \frac{M_D(t)}{t}. \tag{2.17}$$
   *Consequently, for every $D \in \mathcal{R}$ and every $t > 0$,*
   $$A_D(t) - \frac{M_D(t)}{t} = \mathbb{E}\big[S_{0,t}(Z_t, 0)\big] \;<\; J_D(t) \;<\; m_D(t) = \mathbb{E}\big[D_{0,t}(0, 0)\big], \tag{2.18}$$
   *and*
   $$F_D(t) \;\le\; A_D(t) \;<\; \frac{M_D(t)}{t} + J_D(t) \;<\; \frac{M_D(t)}{t} + m_D(t). \tag{2.19}$$
2. *(Self-similar case.) If $D$ is self-similar with exponent $\kappa$, then:*
   $$\frac{\mathbb{E}[S_{0,t}(Z_t, 0)]}{A_D(t)} = \frac{1 + \kappa^2}{(1+\kappa)^2} > 0, \qquad F_D(t) \;\le\; A_D(t) \;<\; \frac{(1+\kappa)^2}{1+\kappa^2} J_D(t) \;<\; \frac{(1+\kappa)^2}{1+\kappa^2} m_D(t), \tag{2.20}$$
   *and the kinetic-to-height-gain ratios of the stationary ray $Z_t$ and parabolic minimizer $Y_t$ satisfy the exact dynamical identity*
   $$\frac{K_{\mathrm{ray}}(t) / (-\mathbb{E}[H_D(Z_t)])}{K_{\mathrm{par}}(t) / (-\mathbb{E}[H_D(Y_t)])} = \frac{\mathbb{E}|Z_t|^2 / (-\mathbb{E}[H_D(Z_t)])}{\mathbb{E}|Y_t|^2 / (-\mathbb{E}[H_D(Y_t)])} = \frac{2}{1+\kappa} \in \left(\frac{3}{2}, 2\right). \tag{2.21}$$

*Proof.* Because $|S_{0,t}(x, 0)| \le U q_D(t)(1 + \log(2 + |x|/w_D(t)))^C$ grows only logarithmically in $|x|$ while $\frac{|x|^2}{2t}$ is quadratic, the infimum in (2.16) is attained on a ball with uniformly bounded polynomial moments locally uniformly in $\lambda \in \mathbb{R}$. As the expectation of an infimum of affine functions of $\lambda$, $\Phi_t$ is concave on $\mathbb{R}$. Clearly $\Phi_t(0) = -J_D(t)$ and $\Phi_t(1) = \mathbb{E}[H_D(t, 0) - H_D(0, 0)] = 0$.

By a.s. uniqueness of $Y_t$ (Proposition 2.1) and $Z_t$ (*response.tex* §2) and uniform integrability of $S_{0,t}(x, 0)$ at minimizers, the envelope theorem gives $\Phi_t'(0) = \mathbb{E}[S_{0,t}(Y_t, 0)]$ and $\Phi_t'(1) = \mathbb{E}[S_{0,t}(Z_t, 0)]$. Since $Y_t$ is measurable with respect to $H_D$, it is independent of $S_{0,t}$. By affine invariance of $S_{0,t}$, $S_{0,t}(x, 0) \stackrel{\mathrm{law}}{=} S_{0,t}(0, 0) = D_{0,t}(0, 0)$ for every deterministic $x$, so conditioning on $H_D$ yields $\mathbb{E}[S_{0,t}(Y_t, 0)] = m_D(t)$. At $\lambda = 1$, $A_D(t) = \mathbb{E}[D_{0,t}(Z_t, 0)] = \frac{\mathbb{E}|Z_t|^2}{2t} + \mathbb{E}[S_{0,t}(Z_t, 0)]$, proving (2.17).

Concavity of $\Phi_t$ on $[0, 1]$ gives $\Phi_t'(1) \le \Phi_t(1) - \Phi_t(0) \le \Phi_t'(0)$, which is the non-strict version of (2.18). Equality in either bound requires $\inf_x\{H_D(x) + \frac{|x|^2}{2t} + S_{0,t}(x, 0)\} = H_D(Y_t) + \frac{|Y_t|^2}{2t} + S_{0,t}(Y_t, 0)$ a.s., or $\inf_x\{H_D(x) + \frac{|x|^2}{2t}\} = H_D(Z_t) + \frac{|Z_t|^2}{2t}$ a.s.; by a.s. uniqueness of both minimizers, either equality implies $Z_t = Y_t$ a.s. Conditioned on $H_D$ (which fixes $Y_t$), the independent fast-crossing estimate (*Midpoints* §2.2 / *Rays* §3) implies that for a fixed $x \ne Y_t$, $S_{0,t}(x, 0) - S_{0,t}(Y_t, 0)$ has unbounded negative support, so $Z_t \ne Y_t$ with positive probability. Hence both inequalities in (2.18) are strict. Combined with $F_D(t) = \mathbb{E}\inf_x D_{0,t}(x, 0) \le A_D(t)$, this gives (2.19).

Under self-similarity, *response.tex* Corollary 2 gives $\frac{M_D(t)}{t A_D(t)} = \frac{2\kappa}{(1+\kappa)^2}$, so $A_D(t) - \frac{M_D(t)}{t} = \frac{1+\kappa^2}{(1+\kappa)^2} A_D(t)$, yielding (2.20). Finally, $K_{\mathrm{ray}}(t) / (-\mathbb{E}[H_D(Z_t)]) = \frac{M_D(t)}{t A_D(t)} = \frac{2\kappa}{(1+\kappa)^2}$, while Theorem 2.2 gives $K_{\mathrm{par}}(t) / E_{\mathrm{par}}(t) = \frac{\kappa}{1+\kappa}$; dividing gives (2.21). $\square$

**Remark 2.6 (How stationarity separates $H_E$ from $B_{\alpha_E}$).** Let $H$ be any self-similar isotropic stationary-increment profile of roughness $\nu \in (0, 1/2)$ (either $H = H_D$ or $H = B_\nu$), and let $E$ be a self-similar outgoing metric with exponent $\kappa_E$. At the calibrated root $b = b(H, E)$ of $\mathbb{E}\inf_x\{b H(x) + E_{0,1}(x, 0)\} = 0$, let $Y$ be the minimizer and $Z_h^+$ the position at time $h$ of the geodesic in $E$ from $(0, Y)$ to $(1, 0)$. Define the initial logarithmic decay rate of mean square position,
$$\rho(H \mid E) := -\left.\frac{d}{dh}\right|_{h=0} \log \mathbb{E}|Z_h^+|^2 = \frac{\lim_{h\downarrow 0} (\mathbb{E}|Y|^2 - \mathbb{E}|Z_h^+|^2)/(2h)}{\frac{1}{2}\mathbb{E}|Y|^2}.$$
By *response.tex* Proposition 4, the numerator equals $\nu\,\mathbb{E}[G_E(Y)]$, so
$$\frac{\mathbb{E}|Y|^2}{2\,\mathbb{E}[G_E(Y)]} = \frac{\nu}{\rho(H \mid E)}. \tag{2.22}$$
When $H = H_E$ is the *stationary* profile of $E$, $T_{0,h}^E H_E \stackrel{\mathrm{law}}{=} H_E$ (modulo constants) forces $Z_h^+ \stackrel{\mathrm{law}}{=} Z_{1-h}^E \stackrel{\mathrm{law}}{=} (1-h)^{\xi_E} Z_1^E$, hence $\rho(H_E \mid E) = 1 + \kappa_E$ and (2.22) produces $\frac{2\kappa_E}{(1+\kappa_E)^2}$ and the coupling ratio (2.21). By contrast, when $H = B_{\alpha_E}$, *response.tex* (250) gives the same dilation ratio $P(B_{\alpha_E} \mid E) = \alpha_E = P(H_E \mid E)$, yet $T_{0,h}^E(b B_{\alpha_E})$ is *not* stationary under $E$, so the non-stationarity diagnostic $\Delta_{\mathrm{stat}}(H \mid E) := \rho(H \mid E) - (1 + \kappa_E)$ need not vanish for $B_{\alpha_E}$.

---

## 3. Infinite-Dimensional Vector-Field Ward Identities and Nonlinear Distributional Response

The group-specific shear method of *response.tex* §§2–3 uses the dilation vector field $\phi(y) = y$ only through the fact that group centers $c_j$ are determined from the exterior and that $|Y - c_j| \le C_P R$. Replacing $c_j$ by $\phi(c_j)$ for a general smooth vector field, and tracking the anchoring height $\widetilde{H}(0)$ explicitly, yields two substantial generalizations: an infinite-dimensional family of vector-field Ward identities, and a full nonlinear distributional response theorem.

### 3.1. Vector-Field / Diffeomorphism Response and Weak Burgers Equations

**Theorem 3.1 (Vector-Field Response and Ward Identities).** *Let $\phi \in C^1_{\mathrm{poly}}(\mathbb{R}^2; \mathbb{R}^2)$ be any continuously differentiable vector field with at most polynomial growth of $|\phi|$ and $|D\phi|$. Assume either (i) compact $K \subset \mathbb{R}^2$ and independent continuous $g$, or (ii) $K = \mathbb{R}^2$ and independent $g(z) = E_{0,s}(z, 0)$ ($E \in \mathcal{R}$, $s > 0$), or (iii) $K = \mathbb{R}^2$ and deterministic continuous $g$ as in Proposition 2.1. Fix $b > 0$ and set*
$$F_\phi(\varepsilon, b) := \mathbb{E}\inf_{z \in K} \big\{ b H_D\big(z + \varepsilon \phi(z)\big) + g(z) \big\}.$$
*Then $F_\phi(\cdot, b)$ is $C^1$ in a neighborhood of $\varepsilon = 0$, and uniformly for $0 < h < 1/2$,*
$$\partial_\varepsilon F_\phi(0, b) = b\,\mathbb{E}\!\left[ \phi(Y) \cdot \frac{Y - X_h^-}{h} \right] + O_\phi(h^\eta), \tag{3.1}$$
*where $Y$ is the minimizer at $\varepsilon = 0$, $X_h^-$ is the position at time $-h$ of its calibrated backward ray in $D$, and $\eta > 0$ depends only on $(\sigma, \rho)$.*

*Consequently, the following infinite families of exact Ward identities hold for every $D, E \in \mathcal{R}$ (without self-similarity):*
1. *(Weak Euler–Lagrange / Burgers equation.) If $K = \mathbb{R}^2$ and $g \in C^1_{\mathrm{poly}}(\mathbb{R}^2)$ is deterministic with $g(z) \ge c_1 |z|^{1+\epsilon_0} - C_1$, then for every $\phi \in C^1_{\mathrm{poly}}(\mathbb{R}^2; \mathbb{R}^2)$,*
   $$\lim_{h\downarrow 0} \mathbb{E}\!\left[ \phi(Y) \cdot \left( b\,\frac{Y - X_h^-}{h} + \nabla g(Y) \right) \right] = 0. \tag{3.2}$$
   *In particular, for $g(z) = \frac{|z|^p}{p t}$ ($p > 1$, $b = 1$) with minimizer $Y_t^{(p)}$, $\lim_{h\downarrow 0}\mathbb{E}[\phi(Y_t^{(p)}) \cdot (\frac{X_h^{(p,t)} - Y_t^{(p)}}{h} - \frac{|Y_t^{(p)}|^{p-2} Y_t^{(p)}}{t})] = 0$.*
2. *(Two-sided interface momentum conservation.) For $K = \mathbb{R}^2$, $g(z) = E_{0,s}(z, 0)$, any $b > 0$, and every $\phi \in C^1_{\mathrm{poly}}(\mathbb{R}^2; \mathbb{R}^2)$,*
   $$\mathbb{E}\!\left[ \phi(Y) \cdot \left( b\,\frac{Y - X_h^-}{h} + \frac{Y - Z_h^+}{h} \right) \right] = O_\phi(h^\eta), \tag{3.3}$$
   *where $Z_h^+$ is the position at time $+h$ of the minimizing path in $E$ from $(0, Y)$ to $(s, 0)$.*
3. *($C^1$ regularity of smooth ray moments.) For every $\Phi \in C^2_{\mathrm{poly}}(\mathbb{R}^2)$, $s \mapsto \mathbb{E}[\Phi(Z_s)]$ is $C^1$ on $(0, \infty)$ with*
   $$\frac{d}{ds}\mathbb{E}[\Phi(Z_s)] = \lim_{h\downarrow 0} \mathbb{E}\!\left[ \nabla\Phi(Z_s) \cdot \frac{Z_{s+h} - Z_s}{h} \right] = -\partial_\varepsilon\Big|_{\varepsilon=0} \mathbb{E}\inf_{z\in\mathbb{R}^2} \big\{ H_D\big(z + \varepsilon \nabla\Phi(z)\big) + D_{0,s}(z, 0) \big\}. \tag{3.4}$$

*Proof.*
*Step 1 (Cauchy convergence for $J_h[\phi] := \mathbb{E}[\phi(Y)\cdot\frac{Y-X_h^-}{h}]$).* In *response.tex* §2, localization (to radius $L^C$), candidate separation into groups of diameter at most $C_P R$ ($R = w(u) L^A$, $u = h^{1-\delta}$) at mutual distance at least $R$, and uniqueness depend only on $H_{-h} + p$ and not on $\phi$. In the independent-copy experiment on $[-h, 0]$, choose a center $c_j$ in each group $j$ using only the exterior, and shear copy $j$ by the triangle zero at $-h, 0$ and of height $a \phi(c_j)$ at $-r$ ($h/2 \le r \le 3h/4$). Conditional on the exterior, this preserves the joint law of all copies for every $a \in \mathbb{R}$. Using the old winning path as a trial for both signs of $a$, the quadratic remainder is bounded by $C a^2 \max_j |\phi(c_j)|^2 / h \le C_\phi a^2 L^{C_1} / h$, so dividing by $|a|$ and letting $a \to 0$ yields
$$\mathbb{E}_{\mathrm{copy}}\!\left[ \phi(c_j) \cdot \left(\frac{Y - X_h^-}{h} - \frac{Y - X_r^-}{r}\right) \right] = 0.$$
Because $|D\phi(x)| \le C_\phi(1 + |x|^m)$, inside the localization ball $|y| \le L^C$ we have $|\phi(Y) - \phi(c_j)| \le C_\phi L^{mC} |Y - c_j| \le C_\phi' L^{mC} R$. Thus replacing $\phi(c_j)$ by $\phi(Y)$ costs at most
$$C_\phi' L^{mC + C'} R\,\frac{w_D(h)}{h} + O(h^2) \le C_\phi'' L^{C'''} q_D(h) h^{-\delta(1+\rho)/2} + O(h^2).$$
Choosing $\delta(1+\rho) < \sigma$ gives $|J_h[\phi] - J_r[\phi]| \le C_\phi h^\eta$, uniformly in finite nets and ball truncations $\overline{B}_{R_0}$ ($R_0 \ge 1$). Dyadic halving proves convergence to a limit $J[\phi]$ with $|J[\phi] - J_h[\phi]| \le C_\phi h^\eta$.

*Step 2 (Derivative identification).* First suppose $K$ is finite. For small $|\varepsilon|$, set $h = |\varepsilon|^{1/2}$ and give each site $y_i \in K$ its own independent copy on $[-h, 0]$, sheared linearly from $0$ at $-h$ to $\varepsilon \phi(y_i)$ at $0$. The old winner as a trial gives $F_\phi(\varepsilon, b) - F_\phi(0, b) \le b \varepsilon J_h[\phi] + O(\varepsilon^2 / h) + O(h^P)$ (using the unanchored output from $H_{-h}$ whose mean at $0$ vanishes). Reversing the comparison from $\varepsilon$ to $0$ (evaluating at $z + \varepsilon \phi(z)$ with shift $-\varepsilon \phi(z)$) and dividing by $\varepsilon \to 0$ proves (3.1) for finite $K$. Passing to compact $K$ via finite nets and then to $\mathbb{R}^2$ via ball truncations $\overline{B}_{R_0}$ uses the uniform error $O_\phi(h^\eta)$ and the fundamental theorem of calculus exactly as in *response.tex* line 108.

*Step 3 (Proof of (3.2)–(3.4)).* First assume $\phi \in C_c^\infty(\mathbb{R}^2; \mathbb{R}^2)$. Then for $|\varepsilon| < (2\|D\phi\|_\infty)^{-1}$, $\Psi_\varepsilon(z) = z + \varepsilon \phi(z)$ is a global $C^\infty$ diffeomorphism of $\mathbb{R}^2$ with $\Psi_\varepsilon^{-1}(y) = y - \varepsilon \phi(y) + O(\varepsilon^2)$ uniformly on $\mathbb{R}^2$. Changing variables $y = \Psi_\varepsilon(z)$ gives
$$F_\phi(\varepsilon, b) = \mathbb{E}\inf_{y\in\mathbb{R}^2}\big\{ b H_D(y) + g(\Psi_\varepsilon^{-1}(y)) \big\}. \tag{3.5}$$
- Under (1) (deterministic $g \in C^1_{\mathrm{poly}}$), differentiating (3.5) at $\varepsilon = 0$ by the envelope theorem (using a.s. uniqueness of $Y$ and compact support of $\phi$) yields $\partial_\varepsilon F_\phi(0, b) = -\mathbb{E}[\phi(Y)\cdot\nabla g(Y)]$. Equating with (3.1) proves (3.2) for $\phi \in C_c^\infty$.
- Under (2) ($g = E_{0,s}(\cdot, 0)$), we differentiate (3.5) at $\varepsilon = 0$ using the reversed-slab group shear on $[0, h]$ of *response.tex* Proposition 4 with group shifts $-\varepsilon \phi(c_j)$ at time $0$ and $0$ at time $h$. The linear kinetic change on $[0, h]$ is $\frac{|Z_h^+ - (y_i - \varepsilon\phi(y_i))|^2 - |Z_h^+ - y_i|^2}{2h} = -\varepsilon \phi(y_i)\cdot\frac{y_i - Z_h^+}{h} + O(\varepsilon^2/h)$, giving $\partial_\varepsilon F_\phi(0, b) = -\mathbb{E}[\phi(Y)\cdot\frac{Y - Z_h^+}{h}] + O_\phi(h^\eta)$. Equating with (3.1) proves (3.3) for $\phi \in C_c^\infty$.
- To pass from $\phi \in C_c^\infty$ to general $\phi \in C^1_{\mathrm{poly}}$, take smooth radial cutoffs $\phi_R(z) := \chi(z/R)\phi(z)$ with $\chi \equiv 1$ on $B_1$ and $\chi \equiv 0$ off $B_2$. On the localization ball $|y| \le L^C$, $\phi_R$ agrees identically with $\phi$ as soon as $R > L^C$, and $|D\phi_R(y)| \le C_\phi (1+|y|^m)$ uniformly in $R \ge 1$. Hence the $O_{\phi_R}(h^\eta)$ error bounds in both (3.1) and the reversed-slab analogue are uniform in $R \ge 1$. Sending $R \to \infty$ at fixed $h$ (by uniform polynomial moments of $Y, X_h^-, Z_h^+$) yields (3.2) and (3.3) for all $\phi \in C^1_{\mathrm{poly}}(\mathbb{R}^2; \mathbb{R}^2)$.
- For (3.4), take $D = E$, $b = 1$, and $\phi = \nabla\Phi$. By Taylor's theorem,
  $$\frac{\mathbb{E}[\Phi(Z_{s+h})] - \mathbb{E}[\Phi(Z_s)]}{h} = \mathbb{E}\!\left[\nabla\Phi(Z_s)\cdot\frac{Z_{s+h} - Z_s}{h}\right] + O\!\left(\mathbb{E}\!\left[(1 + |Z_s|^m + |Z_{s+h}|^m)\,\frac{|Z_{s+h} - Z_s|^2}{h}\right]\right).$$
  The remainder is $O(L^{C'} q_D(h)) \to 0$ as $h \downarrow 0$ by *response.tex* (60) and uniform moments. Thus the right derivative of $s \mapsto \mathbb{E}[\Phi(Z_s)]$ exists and equals $-\partial_\varepsilon F_{\nabla\Phi}(0, 1)$, which is continuous in $s$ by uniform convergence and ray continuity. As in *response.tex* Corollary 2, a continuous right derivative implies $C^1$ differentiability, proving (3.4). $\square$

*Remark.* At $D = E$ and $b = 1$, (3.3) reads $\lim_{h\downarrow 0}\mathbb{E}[\phi(Z_s)\cdot\frac{Z_{s+h} - 2Z_s + Z_{s-h}}{h}] = 0$. When $\phi = \nabla\Phi$ is a gradient, this merely reflects equality of right and left derivatives of the $C^1$ function $s \mapsto \mathbb{E}[\Phi(Z_s)]$. For non-gradient $\phi$ (especially with non-symmetric prices $g$, breaking rotational/reflection symmetries), (3.2)–(3.3) encode genuine non-potential momentum constraints.

### 3.2. Nonlinear / Distributional Dilation Response Theorem

In *response.tex* Theorem 1, the anchoring subtraction $\widetilde{H}(0)$ disappears automatically from expectations because $\mathbb{E}[\widetilde{H}(0)] = 0$. For nonlinear observables $\mathbb{E}[\Phi(M(l, b))]$ of the random minimum
$$M(l, b) := \min_{z \in K} \big\{ b H_D(e^l z) + g(z) \big\} = \min_{z \in K} \big\{ b\big(\widetilde{H}(e^l z) - \widetilde{H}(0)\big) + g(z) \big\},$$
the anchoring height $\widetilde{H}(0)$ enters nonlinearly. By adding the origin $0$ as a mandatory kept site whose group is assigned center $c_0 = 0$ (and hence receives zero shear), we preserve the exact law of $M(l, b)$ under all group-specific shears and lift *response.tex* Theorem 1 to the **full distribution** of $M(l, b)$.

**Theorem 3.2 (Nonlinear / Distributional Dilation Response).** *Under the hypotheses of response.tex Theorem 1 (or Proposition 2.1), let $\Phi \in C^2_{\mathrm{poly}}(\mathbb{R})$ and set $f_\Phi(l, b) := \mathbb{E}[\Phi(M(l, b))]$. Then $f_\Phi$ is $C^1$ on $\mathbb{R} \times (0, \infty)$, and uniformly on compact subsets of $\mathbb{R} \times (0, \infty)$ and $0 < h < 1/2$,*
$$\partial_b f_\Phi(l, b) = \mathbb{E}\big[\Phi'(M(l, b))\,H_D(Y)\big], \qquad \partial_l f_\Phi(l, b) = b\,\mathbb{E}\!\left[\Phi'(M(l, b))\,Y \cdot \frac{Y - X_h^-}{h}\right] + O_\Phi(h^\eta). \tag{3.6}$$
*For $K = \mathbb{R}^2$ and $g(z) = E_{0,s}(z, 0)$, the reversed-slab identity also lifts:*
$$b\,\mathbb{E}\!\left[\Phi'(M(l, b))\,Y \cdot \frac{Y - X_h^-}{h}\right] = -\mathbb{E}\!\left[\Phi'(M(l, b))\,Y \cdot \frac{Y - Z_h^+}{h}\right] + O_\Phi(h^\eta). \tag{3.7}$$

*Proof.*
*Step 1 (Monotone bounded-derivative case).* First assume $\Phi \in C^2(\mathbb{R})$ is non-decreasing with $\|\Phi'\|_\infty + \|\Phi''\|_\infty < \infty$. In *response.tex* §2, enlarge the set of kept sites at time $0$ by adjoining the single deterministic point $\{0\}$ before forming the $R$-square components. The grid square containing $0$ touches at most $25$ squares of the tiling, so it merges at most $25$ original components of size $\le N$; hence every merged group still has diameter at most $C_P' R$ and mutual distance at least $R$. Assign center $c_0 := 0$ to the group containing $0$, and arbitrary exterior centers $c_j$ to all other groups $j \ne 0$.

By *response.tex* (60) applied at $y = 0$, the minimizing path to $0$ on $[-h, 0]$ stays in $B(0, R/4)$ with probability $1 - O(h^P)$, just like every kept site's path stays in its group's $R/4$-neighborhood. Thus replacing the slab $[-h, 0]$ by independent unrestricted copies $D^{(j)}$ per group couples the full tuple $(\widetilde{H}(0), M(l, b), Y, X_h^-, X_r^-)$ with error probability $O(h^P)$. Now apply the triangular shear of height $a c_j$ at $-r$ to copy $j$. Since $c_0 = 0$, copy $0$ is **not sheared**, so $\widetilde{H}_{\mathrm{copy}, a}(0) \equiv \widetilde{H}_{\mathrm{copy}, 0}(0)$ identically! All other copies $j \ne 0$ are independent of copy $0$ given the exterior and retain their exact law under the shear. Consequently, $M_{\mathrm{copy}}(a) \stackrel{\mathrm{law}}{=} M_{\mathrm{copy}}(0)$ for all $a \in \mathbb{R}$, so $\mathbb{E}[\Phi(M_{\mathrm{copy}}(a))] = \mathbb{E}[\Phi(M_{\mathrm{copy}}(0))]$.

Using the old winner $Y$ (with group center $c_j$) as a trial gives, for both $j = 0$ and $j \ne 0$,
$$M_{\mathrm{copy}}(a) \le M_{\mathrm{copy}}(0) + b a\,\Delta_j + C b a^2 \frac{\max_k |c_k|^2}{h}, \qquad \Delta_j := c_j \cdot \left(\frac{X_r^- - X_h^-}{h-r} - \frac{Y - X_r^-}{r}\right).$$
Because $\Phi$ is non-decreasing and $C^2$ with bounded $\Phi''$, Taylor's theorem gives
$$\Phi(M_{\mathrm{copy}}(a)) - \Phi(M_{\mathrm{copy}}(0)) \le b a\,\Phi'(M_{\mathrm{copy}}(0))\,\Delta_j + O\big(a^2 (\Delta_j^2 + L^C / h)\big).$$
At fixed $h, r$, $\mathbb{E}[\Delta_j^2] < \infty$, so taking expectations, dividing by $|a|$ for both signs of $a$, and letting $a \to 0$ gives $\mathbb{E}_{\mathrm{copy}}[\Phi'(M_{\mathrm{copy}}(0)) \Delta_j] = 0$. Replacing $c_j$ by $Y$ (noting $|Y - c_0| = |Y| \le C_P' R$ even when $Y$ falls in group $0$) and bounding via Hölder on the high-probability event $\{|Y - c_j| \le C_P' R,\, |Y - X_h^-| \le L^{C'} w_D(h)\}$ gives
$$\left| \mathbb{E}\!\left[\Phi'(M)\,Y \cdot \frac{Y - X_h^-}{h}\right] - \mathbb{E}\!\left[\Phi'(M)\,Y \cdot \frac{Y - X_r^-}{r}\right] \right| \le C\,\mathbb{E}[|\Phi'(M)|]\, L^{C''} \frac{R w_D(h)}{h} + O\!\left(h^{P/2}\|\Phi'(M)\|_4\right) \le C' h^\eta, \tag{3.8}$$
where $C'$ depends on $\Phi$ **only through polynomial-moment bounds on $\Phi'(M)$**, not on $\|\Phi'\|_\infty$!

*Step 2 (Derivative identification on finite sets and limits).* For finite $K$, include $0$ in the site list receiving independent copies on $[-h, 0]$ with $h = |d|^{1/2}$, keeping copy $0$ unsheared and shearing copy $i$ ($y_i \ne 0$) linearly from $0$ at $-h$ to $(e^d - 1) y_i$ at $0$. Since $\widetilde{H}_{\mathrm{copy}}(0)$ is unchanged, the trial-path inequality holds for the *anchored* field $H(e^d y_i) = \widetilde{H}(e^d y_i) - \widetilde{H}(0)$, giving
$$\mathbb{E}[\Phi(M(l+d, b))] - \mathbb{E}[\Phi(M(l, b))] \le b(e^d - 1)\,\mathbb{E}\!\left[\Phi'(M)\,Y\cdot\frac{Y - X_h^-}{h}\right] + O_\Phi\!\left(\frac{d^2}{h} + d^2 \mathbb{E}\!\left[|Y|^2 \frac{|Y - X_h^-|^2}{h^2}\right]\right) + O_\Phi(h^P).$$
Because $\mathbb{E}[|Y|^2 |Y - X_h^-|^2 / h^2] \le C L^C \frac{w_D(h)^2}{h^2} = C L^C \frac{q_D(h)}{h} \le C L^C h^{\sigma - 1}$, setting $h = |d|^{1/2}$ makes the quadratic error $O(L^C |d|^{(3+\sigma)/2}) = o(|d|)$, strictly smaller than $d^2/h = |d|^{3/2} = o(|d|)$. Reversing ($l+d \to l$) proves (3.6) for finite $K$. Passing to compact $K$ and to $\mathbb{R}^2$ uses the uniform Cauchy bound (3.8). The $b$-derivative follows immediately from $M(l, b+\varepsilon) \le M(l, b) + \varepsilon H_D(Y)$ and monotonicity of $\Phi$.

*Step 3 (General $\Phi \in C^2_{\mathrm{poly}}$ and reversed slab).* Any $\Phi \in C^2$ with bounded $\Phi', \Phi''$ splits as $\Phi = \Phi_1 - \Phi_2$ with $\Phi_1(x) := \Phi(x) + (\|\Phi'\|_\infty + 1) x$ and $\Phi_2(x) := (\|\Phi'\|_\infty + 1) x$ both non-decreasing, giving (3.6) by linearity. For general $\Phi \in C^2_{\mathrm{poly}}$, approximate $\Phi$ by $\Phi_R \in C^2$ with bounded derivatives agreeing with $\Phi$ on $[-R, R]$ and satisfying $|\Phi_R'(x)| \le C(1+|x|^m)$ uniformly in $R$. By (3.8), the Cauchy error $O_\Phi(h^\eta)$ is uniform in $R$, so $\partial_l \mathbb{E}[\Phi_R(M)]$ converges uniformly on compact $(l, b)$-sets as $R \to \infty$, proving (3.6) for all $\Phi \in C^2_{\mathrm{poly}}(\mathbb{R})$. Finally, $G_E(z) = E_{0,s}(z, 0)$ has no anchoring subtraction, so the reversed-slab argument of *response.tex* Proposition 4 extends identically to $\mathbb{E}[\Phi(\min_z\{b H_D(z) + G_E(e^l z)\})]$, proving (3.7). $\square$

**Corollary 3.3 (Conditional Stationary-Ray Virial Identity and Nonlinear Calibrations).**
1. *(Conditional ray virial identity.) If $H_D(\lambda\,\cdot) \stackrel{\mathrm{law}}{=} \lambda^\alpha H_D$ for all $\lambda > 0$, then for every $s > 0$ and every $\psi \in C^1_{\mathrm{poly}}(\mathbb{R})$, letting $\Delta_s H_D := H_D(s, 0) - H_D(0, 0) = H_D(Z_s) + D_{0,s}(Z_s, 0)$,*
   $$\lim_{h\downarrow 0} \mathbb{E}\!\left[ \psi(\Delta_s H_D)\,Z_s \cdot \frac{Z_s - Z_{s+h}}{h} \right] = \alpha\,\mathbb{E}\big[\psi(\Delta_s H_D)\,H_D(Z_s)\big]. \tag{3.9}$$
   *Likewise, for any independent outgoing law $E \in \mathcal{R}$ and any $b > 0$ with $M = \min_z\{b H_D(z) + G_E(z)\}$,*
   $$\lim_{h\downarrow 0} \mathbb{E}\!\left[ \psi(M)\,Y \cdot \frac{Y - Z_h^+}{h} \right] = \alpha\,\mathbb{E}\big[\psi(M)\,\big(G_E(Y) - M\big)\big]. \tag{3.10}$$
2. *(Concave nonlinear calibrations on $\mathcal{R}$.) Fix $\lambda \in (0, 1)$ small enough that $\mathbb{E}[\Phi(\inf_x G_E(x))] > 0$ for all $E \in \mathcal{R}$, where $\Phi(m) := m - \lambda\sqrt{1+m^2}$ (strictly increasing and strictly concave with $\Phi' \in [1-\lambda, 1+\lambda]$ and $|\Phi''| \le \lambda$). Then for every $D, E \in \mathcal{R}$ there is a unique $b_\Phi(D, E) > 0$ solving $\mathbb{E}[\Phi(\min_x\{b H_D(x) + G_E(x)\})] = 0$, and the ratio*
   $$R_\Phi(D, E) := \lim_{h\downarrow 0} \frac{\mathbb{E}\big[\Phi'(M)\,Y\cdot(Y - X_h^-)\big]}{h\,\mathbb{E}\big[\Phi'(M)\,H_D(Y)\big]}$$
   *satisfies $\lim_{L\to\infty}\frac{1}{L}\int_0^L R_\Phi(D_l^\pm, E)\,dl = \alpha_\pm$ uniformly in $E$.*

*Proof.* Under profile scaling, $M(l, 1) \stackrel{\mathrm{law}}{=} M(0, e^{\alpha l})$ in full distribution, so $\partial_l f_\Phi(0, 1) = \alpha\,\partial_b f_\Phi(0, 1)$ for every $\Phi \in C^2_{\mathrm{poly}}(\mathbb{R})$; setting $\psi = \Phi'$ in (3.6)–(3.7) yields (3.9)–(3.10). For (2), $b \mapsto M(l, b)$ is concave and $\Phi$ is increasing and concave, so $b \mapsto \mathbb{E}[\Phi(M(l, b))]$ is concave, strictly positive at $b = 0$, and tends to $-\infty$ as $b \to \infty$ (with uniform bounds on $\mathcal{R} \times \mathcal{R}$). Differentiating $\mathbb{E}[\Phi(\min_x\{B_\Phi(l) H_D(e^l x) + G_E(x)\})] = 0$ by the implicit function theorem and Theorem 3.2 gives $-\frac{d}{dl}\log B_\Phi(l) = R_\Phi(D_l, E)$, and integrating as in *response.tex* Theorem 3 yields the stated average. $\square$

*Obstruction check.* Because $B_\nu(e^l\,\cdot) \stackrel{\mathrm{law}}{=} e^{\nu l} B_\nu$ holds in full distribution, both (3.10) (with $\alpha$ replaced by $\nu$) and $R_\Phi(B_\nu, E) = \nu$ hold identically for $B_\nu$. Note also that in (3.9), unlike the $\psi \equiv 1$ case of *response.tex* Corollary 2, the left-hand side does *not* simplify to $-\frac{d}{ds}(\frac{1}{2}\mathbb{E}[\psi(\Delta_s H_D)|Z_s|^2])$, because $\Delta_s H_D$ itself varies by $O(h^\kappa) \gg h$ on $[s, s+h]$.

### 3.3. One-Sided Min-Plus Boundary: Why $b < 0$ Breaks the Method

Consider the dual parabolic maximum $J_D^-(t) := \mathbb{E}\sup_x\{H_D(x) - \frac{|x|^2}{2t}\} = -\mathbb{E}\inf_x\{-H_D(x) + \frac{|x|^2}{2t}\}$ (corresponding to $b = -1$). While the elementary envelope theorem still gives $(J_D^-)'(t) = \frac{\mathbb{E}|Y_t^-|^2}{2t^2}$ a.e. (and $\mathbb{E}[\frac{|Y_t^-|^2}{2t} \mid W_t^- = u] = \kappa u$ under self-similarity), the group-shear method of *response.tex* **intrinsically requires $b > 0$**:
1. *Trial-path direction:* For $b > 0$, $\inf_z \{b H_D(e^l z) + g(z)\} = \inf_{z, x}\{b(H_{-h}(x) + D_{-h,0}(x, e^l z)) + g(z)\}$ is a **double infimum**, so any fixed path gives an upper bound on the minimum. For $b < 0$, $\sup_z \inf_x \{H_{-h}(x) + D_{-h,0}(x, e^l z) - g(z)\}$ is a **minimax**: shearing a single witness path gives an upper bound on $H_D^{\mathrm{new}}(e^d z)$, which evaluates at the *new* maximizer $Y_a^-$ rather than the old one, and at any multi-ray shock point where competing backward rays meet, the infimum over competing rays produces a concave kink at $a = 0$ whose left and right derivatives disagree.
2. *Packing / discount failure:* In *response.tex* §2 (line 73), the bend-based interval bound works because a triangular bend shift decreases one witness path's cost and therefore strictly decreases the confined *minimum* in a square. For a confined *maximum* $\max_{z \in Q}\min_x$, lowering a single witness path at one site need not lower the maximum over $Q$.

Thus group-specific shear differentiation is strictly a one-sided min-plus tool ($b > 0$).

---

## 4. Exact $C^2$ Smoothness of the Variogram, $n$-Point Velocity Correlations, and Second-Order / Coupled-Scale Analysis

When the test set $K$ consists of finitely many separated deterministic points $\{x_1, \dots, x_n\}$ (a finite-point correlation function rather than a continuum infimum), each site $x_k$ forms its own **singleton group** of diameter $0$ on any slab $[-h, 0]$ with $w_D(h) \ll d_{\min} := \min_{a \ne b} |x_a - x_b|$. There is **zero replacement error** ($c_k - Y = 0$) and **no packing step**: the coupling error to independent copies decays **stretched-exponentially** in $d_{\min} / w_D(h)$. Moreover, distinct partial derivatives act on **distinct independent copies**, completely bypassing the $1/h$ divergence that blocks same-site second derivatives.

### 4.1. Exact $C^2$ Smoothness of the Variogram $V_D(r)$ and Velocity Covariance Tensor

Write $V_D(x) := \mathbb{E}[H_D(x)^2] = V_D(|x|)$ for the profile variogram (studied in *response.tex* §6), and recall $u_h(x) = \frac{x - X_h^{(x)}}{h} = -\frac{Z_h^{(x)}}{h}$.

**Theorem 4.1 (Variogram $C^2$ Regularity, Velocity Covariance Tensor, and Intrinsic Variogram Cohomology).** *For every $D \in \mathcal{R}$ (without assuming self-similarity):*
1. *(Two-point distributional derivative.) For every unit vector $e \in \mathbb{R}^2$, $r > 0$, and $v \in \mathbb{R}$, $r \mapsto \mathbb{E}[(H_D(r e) - v)_+]$ is $C^1$ on $(0, \infty)$ with*
   $$\frac{\partial}{\partial r} \mathbb{E}\big[(H_D(r e) - v)_+\big] = -\lim_{h\downarrow 0} \mathbb{E}\!\left[\mathbf{1}_{\{H_D(r e) > v\}}\,\frac{Z_h \cdot e}{h}\right] = \lim_{h\downarrow 0} \mathbb{E}\!\left[\mathbf{1}_{\{H_D(r e) > v\}}\,(u_h(0)\cdot e)\right]. \tag{4.1}$$
2. *(Exact $C^2$ regularity and velocity covariance tensor.) The variogram $V_D$ is $C^2$ on $\mathbb{R}^2 \setminus \{0\}$ (so $r \mapsto V_D(r)$ is $C^2$ on $(0, \infty)$). For every $x \in \mathbb{R}^2 \setminus \{0\}$, $r = |x|$, unit vector $e = x/r$, and $i, j \in \{1, 2\}$,*
   $$\frac{1}{2} V_D'(r) = \lim_{h\downarrow 0} \mathbb{E}\big[H_D(r e)\,(u_h(0)\cdot e)\big], \qquad \frac{1}{2}\partial_i\partial_j V_D(x) = \lim_{h\downarrow 0} \mathbb{E}\big[u_h^i(0)\,u_h^j(x)\big], \tag{4.2}$$
   *with stretched-exponential convergence for all $|x| \ge 10 w_D(h)$:*
   $$\left| \frac{1}{2} V_D'(r) - \mathbb{E}\big[H_D(r e)\,(u_h(0)\cdot e)\big] \right| \le C\,q_D(t_r)\,\frac{w_D(h)}{h}\,\exp\!\left(-c\left(\frac{r}{w_D(h)}\right)^{c'}\right), \tag{4.3}$$
   $$\left| \frac{1}{2}\partial_i\partial_j V_D(x) - \mathbb{E}\big[u_h^i(0)\,u_h^j(x)\big] \right| \le C\,\frac{w_D(h)^2}{h^2}\,\exp\!\left(-c\left(\frac{|x|}{w_D(h)}\right)^{c'}\right), \tag{4.4}$$
   *where $w_D(t_r) = r$ and $c, c', C > 0$ are uniform on $\mathcal{R}$. In radial/transverse components ($e_\perp \perp e$),*
   $$\lim_{h\downarrow 0} \mathbb{E}\big[(u_h(0)\cdot e)(u_h(r e)\cdot e)\big] = \frac{1}{2} V_D''(r), \qquad \lim_{h\downarrow 0} \mathbb{E}\big[(u_h(0)\cdot e_\perp)(u_h(r e)\cdot e_\perp)\big] = \frac{1}{2r} V_D'(r). \tag{4.5}$$
3. *(Fixed-depth $h=1$ long-range tail and loop-circulation decorrelation.) Setting $h = 1$ in (4.4), for all $|x| \ge 10$,*
   $$\mathbb{E}\big[Z_1^{(0), i}\,Z_1^{(x), j}\big] = \frac{1}{2}\partial_i\partial_j V_D(x) + O\!\left(e^{-c|x|^{c'}}\right). \tag{4.6}$$
   *Consequently, for any smooth closed loop $\gamma \subset \mathbb{R}^2$ and any point $y \in \mathbb{R}^2$ at distance $r = \mathrm{dist}(y, \gamma) \ge 10$,*
   $$\left| \mathbb{E}\!\left[\left(\oint_\gamma Z_1^{(x)} \cdot dx\right) Z_1^{(y)}\right] \right| \le C_\gamma \exp(-c r^{c'}), \tag{4.7}$$
   *and likewise the covariance of circulations around two closed loops separated by $r \ge 10$ decays as $O(e^{-c r^{c'}})$.*
4. *(Intrinsic variogram cohomology.) Define $\Gamma(D) := \frac{V_D'(1)}{2 V_D(1)} = \frac{1}{\mathbb{E}[H_D(e)^2]}\lim_{h\downarrow 0}\mathbb{E}[H_D(e)(u_h(0)\cdot e)]$. Then $\Gamma : \mathcal{R} \to \mathbb{R}$ is continuous, approximated at stretched-exponential rate $O(\exp(-c w_D(h)^{-c'}))$, and satisfies*
   $$\log V_D(e^L) - \log V_D(1) = 2\int_0^L \Gamma(D_l)\,dl = 2\log q_D(t_L) + \log V_{D_L}(1) - \log V_D(1) \qquad (w_D(t_L) = e^L). \tag{4.8}$$
   *In particular, $\lim_{L\to\infty}\frac{1}{L}\int_0^L \Gamma(D_l^\pm)\,dl = \alpha_\pm$, and under self-similarity $\frac{r V_D''(r)}{V_D'(r)} = 2\alpha - 1 = -\frac{1-3\kappa}{1+\kappa} < 0$.*

*Proof.*
*Step 1 (Proof of (4.1)).* Apply *response.tex* Theorem 1 to the two-point set $K = \{0, e\}$ with price $g(0) = 0$, $g(e) = v$, $b = 1$, and $r = e^l$:
$$f_{2\mathrm{pt}}(l, 1; v) = \mathbb{E}\min\big\{0,\, H_D(r e) + v\big\} = -\mathbb{E}\big[(-H_D(r e) - v)_+\big] = -\mathbb{E}\big[(H_D(r e) - v)_+\big],$$
where the last equality uses the distributional symmetry $H_D(r e) \stackrel{\mathrm{law}}{=} -H_D(r e)$ (by stationary increments and reflection $x \mapsto -x$). By *Rays* Proposition 6.1, $H_D(r e)$ has a continuous density, so $\mathbb{P}(H_D(r e) + v = 0) = 0$. The winner $Y$ equals $r e$ when $H_D(r e) < -v$ and $0$ otherwise. Thus *response.tex* Theorem 1 yields
$$-r\frac{\partial}{\partial r}\mathbb{E}\big[(H_D(r e) - v)_+\big] = \lim_{h\downarrow 0} \mathbb{E}\!\left[\mathbf{1}_{\{H_D(r e) < -v\}}\,r e \cdot \frac{r e - X_h^{(r e)}}{h}\right].$$
Dividing by $-r$ gives $\partial_r \mathbb{E}[(H_D(r e) - v)_+] = -\lim_{h\downarrow 0} \mathbb{E}[\mathbf{1}_{\{H_D(r e) < -v\}} (r e - X_h^{(r e)})\cdot e / h]$. Now apply the exact joint law identity obtained by shifting space by $-r e$ and then reflecting $x \mapsto -x$:
$$\big(H_D(r e),\, (r e - X_h^{(r e)})\cdot e\big) \stackrel{\mathrm{law}}{=} \big(-H_D(-r e),\, -Z_h\cdot e\big) \stackrel{\mathrm{law}}{=} \big(-H_D(r e),\, +Z_h\cdot e\big).$$
Since $\{-H_D(r e) < -v\} = \{H_D(r e) > v\}$ and $u_h(0) = -Z_h/h$, substituting this identity directly proves (4.1). (As a sign check at $v = 0$: when $H_D(r e) > 0$, the profile slopes upward toward $+e$, so the backward ray $Z_h$ moves toward $-e$, making $-Z_h\cdot e > 0$, consistent with $\partial_r \mathbb{E}[(H_D(r e))_+] > 0$.)

*Step 2 (Direct 2-copy proof of (4.2)–(4.4)).* Fix $x \in \mathbb{R}^2 \setminus \{0\}$ with $r = |x|$ and $h > 0$ with $10 w_D(h) \le r$. On $[-h, 0]$, replace the single slab by two independent unrestricted copies $D^{(0)}, D^{(1)}$ sharing the same past $H_{-h}$ (anchored at $H_{-h}(0) = 0$). Set
$$A_h^{(0)} := \min_y\big\{H_{-h}(y) + D_{-h,0}^{(0)}(y, 0)\big\}, \qquad A_h^{(1)}(x) := \min_y\big\{H_{-h}(y) + D_{-h,0}^{(1)}(y, x)\big\},$$
$U_h(x) := A_h^{(1)}(x) - A_h^{(0)}$, and $u_h^{(0)}(0) := -X_h^{(0)}/h$, $u_h^{(1)}(x) := (x - X_h^{(1)}(x))/h$. On the event $E_h^c$ that neither the geodesic to $0$ nor the geodesic to $x$ (in either the true field or the 2-copy field) exits radius $r/3$ around its endpoint during $[-h, 0]$, the 2-copy variables agree identically with the true variables $(H_D(x), u_h(0), u_h(x))$. By translation invariance and *Rays* (478) in units of $h$,
$$\mathbb{P}(E_h) \le C \exp\!\left(-c\left(\frac{r}{w_D(h)}\right)^{c'}\right). \tag{4.9}$$

For any $M > 0$, let $\Phi_M(u) := \int_0^u \mathrm{clip}_M(s)\,ds$ and $\Psi_M(u) := \Phi_M(u) + M u$. Then $\Psi_M \in C^{1,1}(\mathbb{R})$ is non-decreasing with $\Psi_M' \in [0, 2M]$ and $0 \le \Psi_M'' \le 1$ a.e. Shifting copy $1$ linearly from $0$ at $-h$ to $d e_i$ at $0$ preserves the conditional law of $D^{(1)}$ given $(H_{-h}, D^{(0)})$ (leaving $A_h^{(0)}$ untouched) and yields pathwise
$$\widetilde{U}_h(x + d e_i) \le U_h(x) + d\,u_h^{(1), i}(x) + \frac{d^2}{2h}.$$
Applying $\Psi_M$, using Taylor's bound $\Psi_M(u+\Delta) \le \Psi_M(u) + \Psi_M'(u)\Delta + \frac{1}{2}\Delta^2$, taking expectations (where $\mathbb{E}[U_h(x)] = 0$ removes the $+M u$ term), reversing ($x + d e_i \to x$), and dividing by $d \to 0$ gives
$$\partial_{x_i} \mathbb{E}_{\text{2-copy}}\big[\Phi_M(U_h(x))\big] = \mathbb{E}_{\text{2-copy}}\big[\mathrm{clip}_M(U_h(x))\,u_h^{(1), i}(x)\big].$$
Sending $M \to \infty$ (dominated by uniform moments of $U_h, u_h^{(1)}$) yields the exact 2-copy derivative
$$\frac{1}{2}\partial_{x_i}\mathbb{E}_{\text{2-copy}}\big[U_h(x)^2\big] = \mathbb{E}_{\text{2-copy}}\big[U_h(x)\,u_h^{(1), i}(x)\big]. \tag{4.10}$$
Applying the same $\Psi_M$ argument to a triangular shear on copy $1$ (zero at $-h, 0$, height $a e_i$ at $-h/2$) and sending $a \to 0$, then $M \to \infty$, gives **zero** replacement error:
$$\mathbb{E}_{\text{2-copy}}\!\left[U_h(x)\,\big(u_h^{(1), i}(x) - u_{h/2}^{(1), i}(x)\big)\right] = 0. \tag{4.11}$$
Coupling back to the true field via (4.9) and Cauchy–Schwarz (using $\|H_D(x)\|_4 \le C q_D(t_r)$ and $\|u_h\|_4 \le C w_D(h)/h$) gives, at each dyadic step $h_k = 2^{-k} h$,
$$\left| \mathbb{E}\big[H_D(x)\,u_{h_k}^i(x)\big] - \mathbb{E}\big[H_D(x)\,u_{h_{k+1}}^i(x)\big] \right| \le C q_D(t_r)\,\frac{w_D(h_k)}{h_k}\,\exp\!\left(-c\left(\frac{r}{w_D(h_k)}\right)^{c'}\right).$$
Because $w_D(h_k)/h_k$ grows only exponentially in $k$ while $\exp(-c(r/w_D(h_k))^{c'})$ decays doubly exponentially in $k$, the sum over $k \ge 0$ is dominated by $k = 0$. Since $\mathbb{E}_{\text{2-copy}}[U_h(x)^2] \to V_D(x)$ and its gradient (4.10) converges uniformly on compact subsets of $\mathbb{R}^2 \setminus \{0\}$ as $h \downarrow 0$, $V_D$ is $C^1$ on $\mathbb{R}^2 \setminus \{0\}$ with $\frac{1}{2}\partial_i V_D(x) = \lim_{h\downarrow 0} \mathbb{E}[H_D(x) u_h^i(x)]$. By spatial shift by $-x$ and reflection $z \mapsto -z$, $\mathbb{E}[H_D(x) u_h^i(x)] = \mathbb{E}[H_D(x) u_h^i(0)]$, proving the first parts of (4.2) and (4.3).

For the second derivatives, note that by reflection symmetry $z \mapsto -z$, $A_h^{(0)}$ is even while $u_h^{(0), i}(0)$ is odd, so $\mathbb{E}[u_h^{(0), i}(0) A_h^{(0)}] = 0$. Thus
$$g_{h, i}(x) := \mathbb{E}_{\text{2-copy}}\big[u_h^{(0), i}(0)\,U_h(x)\big] = \mathbb{E}_{\text{2-copy}}\big[u_h^{(0), i}(0)\,A_h^{(1)}(x)\big].$$
Split $W_\pm := (u_h^{(0), i}(0))_\pm \ge 0$. Both $W_+$ and $W_-$ are measurable in $(H_{-h}, D^{(0)})$, hence completely independent of copy $1$ given $H_{-h}$. Shearing copy $1$ linearly from $0$ at $-h$ to $d e_j$ at $0$ gives $\widetilde{A}_h^{(1)}(x + d e_j) \le A_h^{(1)}(x) + d\,u_h^{(1), j}(x) + \frac{d^2}{2h}$; multiplying by $W_\pm \ge 0$, taking expectations, reversing, dividing by $d \to 0$, and subtracting gives **exactly**:
$$\partial_{x_j} g_{h, i}(x) = \mathbb{E}_{\text{2-copy}}\big[u_h^{(0), i}(0)\,u_h^{(1), j}(x)\big]. \tag{4.12}$$
To establish Cauchy convergence in $h$, apply a triangular shear on copy $1$ (multiplying by $(u_h^{(0), i}(0))_\pm$) to replace $u_h^{(1), j}(x)$ by $u_{h/2}^{(1), j}(x)$ with zero error in the 2-copy law, and then apply a triangular shear on copy $0$ (multiplying by $(u_{h/2}^{(1), j}(x))_\pm$, measurable in $(H_{-h}, D^{(1)})$) to replace $u_h^{(0), i}(0)$ by $u_{h/2}^{(0), i}(0)$ with zero error in the 2-copy law! Thus
$$\mathbb{E}_{\text{2-copy}}\big[u_h^{(0), i}(0)\,u_h^{(1), j}(x)\big] = \mathbb{E}_{\text{2-copy}}\big[u_{h/2}^{(0), i}(0)\,u_{h/2}^{(1), j}(x)\big]. \tag{4.13}$$
Coupling back to the true field via (4.9) incurs error $C (w_D(h_k)/h_k)^2 \exp(-c(r/w_D(h_k))^{c'})$ at each dyadic step $h_k = 2^{-k} h$, whose sum over $k \ge 0$ is dominated by $k = 0$. Since $g_{h, i}(x) \to \frac{1}{2}\partial_i V_D(x)$ and $\partial_{x_j} g_{h, i}(x)$ converges uniformly on compact subsets of $\mathbb{R}^2 \setminus \{0\}$ as $h \downarrow 0$, $V_D$ is $C^2$ on $\mathbb{R}^2 \setminus \{0\}$, proving the second part of (4.2) and (4.4). Evaluating the Hessian of the radial function $V_D(|x|)$ at $x = r e$ gives (4.5).

*Step 3 (Proof of (4.6)–(4.8)).* Setting $h = 1$ in (4.4) and using $u_1(x) = -Z_1^{(x)}$ gives (4.6). Because $x \mapsto \partial_{x_j} V_D(x - y)$ is $C^1$ on $\gamma$ when $y \notin \gamma$, Stokes' theorem gives $\oint_\gamma \partial_{x_i}\partial_{x_j} V_D(x - y)\,dx_i = 0$ identically; integrating the remainder in (4.6) around $\gamma$ yields (4.7). For (4.8), (4.3) at $r = 1$ shows that $\Gamma_h(D) \to \Gamma(D)$ uniformly on $\mathcal{R}$ at rate $O(\exp(-c w_D(h)^{-c'}))$, giving continuity of $\Gamma$. Rescaling $V_D(w_D(t)) = q_D(t)^2 V_{\Phi_t D}(1)$ and noting $\frac{d}{d\log r}\log V_D(r) = \frac{r V_D'(r)}{V_D(r)} = 2\Gamma(D_{\log r})$ gives (4.8) upon integration from $0$ to $L$. Under self-similarity, $V_D(r) = c_V r^{2\alpha}$ with $\alpha < 1/2$ (*Braids*), so $r V_D''(r)/V_D'(r) = 2\alpha - 1 < 0$. $\square$

*Physical interpretation.* In 3D FPP ($\alpha < 1/2$), the unit-depth ray velocity field $Z_1^{(x)}$ is strongly **anti-correlated longitudinally** ($\mathbb{E}[(Z_1^{(0)}\cdot e)(Z_1^{(r e)}\cdot e)] \sim -\alpha(1-2\alpha) c_V r^{2\alpha-2} < 0$) and **positively correlated transversely** ($\sim +\alpha c_V r^{2\alpha-2} > 0$), while its rotational (curl) part decorrelates stretched-exponentially despite the algebraic long-range tail of $Z_1^{(x)}$. Compare this with $d_\perp = 1$ Brownian KPZ ($\alpha = 1/2$), where $V_D''(r) \equiv 0$ for $r > 0$ and the long-range tail vanishes identically.

### 4.2. Full $n$-Point Mixed Partial Derivatives and Velocity Correlations

The exact same $(n+1)$-copy independent-shear method extends to all $n$-point height correlations $C_n(x_1, \dots, x_n) := \mathbb{E}[\prod_{k=1}^n H_D(x_k)]$.

**Theorem 4.2 ($n$-Point Velocity-Correlation Ward Identity).** *Fix $n \ge 2$ and let $\Omega_n := \{(x_1, \dots, x_n) \in (\mathbb{R}^2)^n : x_a \ne x_b\text{ for } 0 \le a < b \le n,\; x_0 := 0\}$. For every $D \in \mathcal{R}$ and every choice of coordinate indices $i_1, \dots, i_n \in \{1, 2\}$, $C_n$ admits continuous mixed partial derivatives $\partial_S C_n := (\prod_{k\in S} \partial_{x_k^{i_k}}) C_n$ for all $S \subseteq \{1, \dots, n\}$ on $\Omega_n$, and*
$$\partial_{x_1^{i_1}} \cdots \partial_{x_n^{i_n}} \mathbb{E}\!\left[\prod_{k=1}^n H_D(x_k)\right] = \lim_{h\downarrow 0} \mathbb{E}\!\left[\prod_{k=1}^n u_h^{i_k}(x_k)\right], \tag{4.14}$$
*with stretched-exponential convergence for all $d_{\min} := \min_{0 \le a < b \le n} |x_a - x_b| \ge 10 w_D(h)$:*
$$\left| \partial_{x_1^{i_1}} \cdots \partial_{x_n^{i_n}} C_n(x_1, \dots, x_n) - \mathbb{E}\!\left[\prod_{k=1}^n u_h^{i_k}(x_k)\right] \right| \le C_n \left(\frac{w_D(h)}{h}\right)^n \exp\!\left(-c\left(\frac{d_{\min}}{w_D(h)}\right)^{c'}\right). \tag{4.15}$$

*Proof.* On $[-h, 0]$, assign $n+1$ independent unrestricted copies $D^{(0)}, D^{(1)}, \dots, D^{(n)}$ to the sites $x_0 = 0, x_1, \dots, x_n$, sharing $H_{-h}$. Set $H_h^{(k)} := A_h^{(k)}(x_k) - A_h^{(0)}$ and $f_h(x_1, \dots, x_n) := \mathbb{E}[\prod_{k=1}^n H_h^{(k)}]$. Fix any $S \subseteq \{1, \dots, n\}$ and proceed by induction on $|S|$. If $k_0 \in S$ and we have already differentiated in $S' := S \setminus \{k_0\}$, then the factor $W := \prod_{j \in S'} u_h^{(j), i_j}(x_j) \prod_{j \notin S} H_h^{(j)}$ is measurable in $(H_{-h}, (D^{(j)})_{j \ne k_0})$, hence independent of $D^{(k_0)}$ given $H_{-h}$. Splitting $W = W_+ - W_-$ and shearing copy $k_0$ linearly from $0$ at $-h$ to $d e_{i_{k_0}}$ at $0$ (noting $A_h^{(0)}$ is independent of $x_{k_0}$) gives **exactly**
$$\partial_S f_h(x_1, \dots, x_n) = \mathbb{E}_{(n+1)\text{-copy}}\!\left[\prod_{k \in S} u_h^{(k), i_k}(x_k) \prod_{k \notin S} H_h^{(k)}\right].$$
To check Cauchy convergence along $h_m = 2^{-m} h$, apply triangular shears at $-h_{m+1}$ sequentially on copies $k \in S$ one at a time (each independent of the remaining copies given $H_{-h_m}$), obtaining
$$\mathbb{E}_{(n+1)\text{-copy}}\!\left[\prod_{k \in S} u_{h_m}^{(k), i_k}(x_k) \prod_{k \notin S} H_{h_m}^{(k)}\right] = \mathbb{E}_{(n+1)\text{-copy}}\!\left[\prod_{k \in S} u_{h_{m+1}}^{(k), i_k}(x_k) \prod_{k \notin S} H_{h_m}^{(k)}\right].$$
On the complement of the excursion failure event $E_m$ (probability $\le C n \exp(-c(d_{\min}/w_D(h_m))^{c'})$), all $n+1$ copies agree with the true single-copy field on $[-h_m, 0]$, so $H_{h_m}^{(k)} = H_D(x_k) = H_{h_{m+1}}^{(k)}$ and $u_{h_m}^{(k)} = u_{h_m}$, $u_{h_{m+1}}^{(k)} = u_{h_{m+1}}$ identically. Summing the coupling errors over $m \ge 0$ proves uniform convergence of $\partial_S f_h$ on every compact subset of $\Omega_n$ for all $S \subseteq \{1, \dots, n\}$, which yields both existence of $\partial_S C_n$ and (4.14)–(4.15). $\square$

*Obstruction status of $n = 3$.* For every centered Gaussian field $B_\nu$ and for the 1+1D Brownian stationary profile of the Directed Landscape, $C_3(x_1, x_2, x_3) \equiv 0$, so the $3$-point velocity correlation vanishes identically. In 3D FPP, $H_D$ is expected to be non-Gaussian and skewed (sharp ridges / rounded valleys), making $\partial_{x_1^{i_1}}\partial_{x_2^{i_2}}\partial_{x_3^{i_3}} C_3 = \lim_{h\downarrow 0}\mathbb{E}[u_h^{i_1}(x_1) u_h^{i_2}(x_2) u_h^{i_3}(x_3)]$ a genuine observable separating 3D FPP from both $B_\nu$ and 1+1D KPZ. However, we have neither a proof that $C_3 \not\equiv 0$ from the inputs of §1 nor a dynamical closure linking $C_3$ to $C_2$ that would fix $\alpha$.

### 4.3. Second-Order Dilation Barrier, Hessian Structure, and Anisotropic Squeeze

We now examine Attack Plan #2(a) — second derivatives in $(l, b)$ and anisotropic deformations.

**Proposition 4.3 (Hessian Structure, $1/h$ Barrier, and Anisotropic Squeeze Bound).**
1. *(Hessian in $(l, b)$ vs $(l, \log b)$.)* For fixed $l$, $b \mapsto f(l, b)$ is concave ($\partial_b^2 f \le 0$ as a negative Radon measure, measuring the expected jump density $-\partial_b^2 f(l, b) = \lim_{\varepsilon\downarrow 0}\frac{1}{\varepsilon}\mathbb{E}[H_D(Y_b) - H_D(Y_{b+\varepsilon})]$). Under self-similarity, $f(l, b) = \varphi(b e^{\alpha l})$ with $\varphi'(1) < 0$ and $\varphi''(1) \le 0$ (where $\varphi''$ exists), giving
   $$\partial_l^2 f(0, 1) = \alpha^2\big(\varphi'(1) + \varphi''(1)\big) \le \alpha^2 \varphi'(1) < 0, \qquad \det D^2_{(l,b)} f(0, 1) = -\alpha^2 \varphi'(1)\big(\varphi'(1) + \varphi''(1)\big) < 0. \tag{4.16}$$
   Thus $f$ is a **saddle** (indefinite Hessian) in $(l, b)$, never jointly concave. In $(l, u) = (l, \log b)$ coordinates, for the parabolic test $f_{\mathrm{par}}(l, e^u; t) = -e^u J_D(e^{u+2l} t)$ without assuming self-similarity, at every $t > 0$ where $J_D''(t)$ exists (a.e. by convexity of $t J_D(t)$),
   $$\det D^2_{(l, \log b)} f_{\mathrm{par}}(0, 1; t) = 4 J_D(t)^2\,\left.\frac{d}{d\tau}\Psi(\Phi_{e^\tau} D)\right|_{\tau = 0}. \tag{4.17}$$
   Hence $(l, \log b) \mapsto f_{\mathrm{par}}(l, b; t)$ has degenerate Hessian along self-similar laws, whereas its Hessian determinant **changes sign** along any non-self-similar recurrent orbit of $\Phi$.
2. *(Anisotropic squeeze bound.)* Define $f_{\mathrm{sq,par}}(\varepsilon; t) := \mathbb{E}\inf_{x\in\mathbb{R}^2}\{H_D(x) + \frac{e^{-2\varepsilon} x_1^2 + e^{2\varepsilon} x_2^2}{2t}\}$. Then $f_{\mathrm{sq,par}}$ is even in $\varepsilon$, tends to $-\infty$ as $|\varepsilon| \to \infty$, and satisfies the global rotational-Jensen bound
   $$f_{\mathrm{sq,par}}(\varepsilon; t) \le -J_D\!\left(\frac{t}{\cosh(2\varepsilon)}\right) \qquad (\forall \varepsilon \in \mathbb{R}), \qquad f_{\mathrm{sq,par}}''(0; t) \le 4 t J_D'(t) \quad (\text{in the distributional sense}). \tag{4.18}$$
3. *(Exact $1/h$ cancellation barrier for same-site $\partial_l^2 f$.)* In the finite-set independent-copy representation at slab thickness $h > 0$, setting $u = e^d - 1$,
   $$f(l + \log(1+u), b) = \mathbb{E}\min_{i, x}\left\{ b\left(H_{-h}(x) + D_{-h,0}^{(i)}(x, y_i) + \frac{u}{h}\,y_i\cdot(y_i - x) + \frac{u^2}{2h}|y_i|^2\right) + g(z_i) \right\} + O(h^P). \tag{4.19}$$
   As $h \downarrow 0$, the explicit second derivative $+\frac{b \mathbb{E}|Y|^2}{h}$ diverges as $+1/h$ and is canceled to $O(1)$ by the $-1/h$ negative curvature coming from re-optimizing $(i, x)$ as $u$ varies.

*Proof.* For (1), differentiating $f(l, b) = \varphi(b e^{\alpha l})$ gives $\partial_l^2 f = \alpha^2(\varphi' + \varphi'')$, $\partial_l\partial_b f = \alpha(\varphi' + \varphi'')$, and $\partial_b^2 f = \varphi''$ at $(0, 1)$, yielding (4.16). For $f_{\mathrm{par}}(l, e^u; t) = -e^u J_D(e^{u+2l} t)$, setting $v = u + 2l$ gives $g(u, v) = -e^u J_D(e^v t)$ with Jacobian $\frac{\partial(u, v)}{\partial(l, u)} = -2$, so $\det D^2_{(l, u)} f_{\mathrm{par}} = 4 \det D^2_{(u, v)} g$. At $u = v = 0$, $\partial_u^2 g = -J_D(t)$, $\partial_u\partial_v g = -t J_D'(t)$, and $\partial_v^2 g = -(t J_D'(t) + t^2 J_D''(t))$, hence
$$\det D^2_{(u, v)} g(0, 0) = J_D(t)\big(t J_D'(t) + t^2 J_D''(t)\big) - \big(t J_D'(t)\big)^2 = J_D(t)^2\,t\frac{d}{dt}\left(\frac{t J_D'(t)}{J_D(t)}\right) = J_D(t)^2\,\left.\frac{d}{d\tau}\Psi(\Phi_{e^\tau} D)\right|_{\tau=0},$$
proving (4.17).

For (2), let $R_\theta$ denote rotation by $\theta \in [0, 2\pi)$ and put $\tilde{g}_\varepsilon(x) := \frac{e^{-2\varepsilon} x_1^2 + e^{2\varepsilon} x_2^2}{2 t \cosh(2\varepsilon)}$. For every fixed $x \in \mathbb{R}^2$, $\frac{1}{2\pi}\int_0^{2\pi} \tilde{g}_\varepsilon(R_\theta x)\,d\theta = \frac{|x|^2}{2t}$. By Jensen's inequality for the concave functional $h \mapsto \inf_x h(x)$,
$$\frac{1}{2\pi}\int_0^{2\pi} \inf_x \big\{ H_D(x) + \tilde{g}_\varepsilon(R_\theta x) \big\}\,d\theta \le \inf_x \left\{ H_D(x) + \frac{|x|^2}{2t} \right\}.$$
Taking expectations and using rotational invariance $H_D \circ R_\theta^{-1} \stackrel{\mathrm{law}}{=} H_D$ gives $f_{\mathrm{sq,par}}(\varepsilon; t\cosh(2\varepsilon)) \le -J_D(t)$. Substituting $t \mapsto t/\cosh(2\varepsilon)$ proves (4.18). As $|\varepsilon| \to \infty$, restricting to the line $x_2 = 0$ bounds $f_{\mathrm{sq,par}}(\varepsilon; t)$ above by $\mathbb{E}\inf_{x_1}\{H_D(x_1, 0) + \frac{x_1^2}{2 e^{2\varepsilon} t}\} \asymp -q_D(e^{2\varepsilon} t) \to -\infty$.

For (3), (4.19) is immediate from the exact linear shear kinetic change on $[-h, 0]$. Because any trial-path bound at fixed $(i, x)$ leaves an error $O(d^2/h)$, choosing $h = |d|^{1/2}$ makes $d^2/h = o(|d|)$ (capturing $\partial_l f$), but no choice of $h \downarrow 0$ makes $d^2/h = o(d^2)$. Even for the deterministic smooth Hopf–Lax evolution $H_{-h}(x) = \frac{1}{2} c x^2$, the fixed-$x$ second derivative is $+y^2/h$ while re-optimizing $x(u) = (1+u)y/(1+ch)$ contributes $-y^2/(h(1+ch))$, leaving $\frac{c y^2}{1+ch} = O(1)$. This explains the structural dichotomy between **same-site** second derivatives $\partial_l^2 f$ (blocked by the $1/h$ self-interaction) and **cross-site** second derivatives $\partial_{x_1}\partial_{x_2} C_2$ in Theorems 4.1–4.2 (where distinct derivatives act on independent copies and never produce a $1/h$ term). $\square$

### 4.4. Coupled-Scale Tests: Comparing $D$ with $\Phi_T D$ and Varying Slab Duration $s$

For any two laws $D, E \in \mathcal{R}$, consider the three-parameter functional
$$F_{D, E}(s, l, b) := \mathbb{E}\inf_{z\in\mathbb{R}^2}\big\{ b H_D(e^l z) + E_{0,s}(z, 0) \big\} \qquad (s > 0,\, l \in \mathbb{R},\, b > 0). \tag{4.20}$$
Notice that $F_{D, E}(s, 0, b)$ coincides with the cross-law height drift $g_{E, D}(s, b)$ of Track 159 §9.1.

**Proposition 4.4 (Cross-Scale Identity and Signed Post-Evolution Drift).**
1. *(Comparing $D$ with its own rescalings $D_u = \Phi_{T_u} D$, $w_D(T_u) = e^u$, without self-similarity.)* For $u, v \in \mathbb{R}$, the unique root $\beta_D(u, v) > 0$ solving $F_{D, D}(T_v, u - v, b) = 0$ is given by $\beta_D(u, v) = \frac{q_D(T_v)}{q_D(T_u)}\,b(D_u, D_v)$ and satisfies $-\partial_u \log \beta_D(u, v) = R(D_u, D_v)$. Consequently, for every $D \in \mathcal{R}$ and every $v \in \mathbb{R}$,
   $$\int_0^v R(D_u, D_v)\,du = \log q_D(T_v) + \log b(D, D_v), \qquad \int_0^v \big(R(D_u, D_v) - R(D_u, D)\big)\,du = \log\big(b(D, D_v)\,b(D_v, D)\big). \tag{4.21}$$
2. *(Signed post-evolution drift under self-similarity.)* Suppose $D, E \in \mathcal{R}$ are self-similar with exponents $\kappa_D, \kappa_E$ ($\alpha_D = \frac{2\kappa_D}{1+\kappa_D}$, $\alpha_E = \frac{2\kappa_E}{1+\kappa_E}$, $\xi_E = \frac{1+\kappa_E}{2}$). At $b = b(D, E)$ (where $F_{D,E}(1, 0, b) = 0$), write $\widetilde{H}(w) := (T_{0,1}^E(b H_D))(w) - (T_{0,1}^E(b H_D))(0)$ for the anchored profile after unit-time evolution in $E$. Then $s \mapsto F_{D, E}(s, 0, b)$ is $C^1$ at $s = 1$ with
   $$\partial_s F_{D, E}(1, 0, b) = \lim_{h\downarrow 0} \frac{1}{h}\,\mathbb{E}\inf_{w\in\mathbb{R}^2}\big\{ \widetilde{H}(w) + E_{1, 1+h}(w, 0) \big\} = \xi_E(\alpha_E - \alpha_D)\,\mathbb{E}[G_E(Y)] = \frac{\kappa_E - \kappa_D}{1+\kappa_D}\,\mathbb{E}[G_E(Y)]. \tag{4.22}$$

*Proof.*
For (1), rescaling $z = w_D(T_v)\tilde{z}$ in $F_{D,D}(T_v, u - v, b)$ uses $e^{u-v} w_D(T_v) = e^u = w_D(T_u)$, so $H_D(e^{u-v} w_D(T_v)\tilde{z}) \stackrel{\mathrm{law}}{=} q_D(T_u) H_{D_u}(\tilde{z})$ and $D_{0, T_v}(w_D(T_v)\tilde{z}, 0) \stackrel{\mathrm{law}}{=} q_D(T_v) G_{D_v}(\tilde{z})$. Thus
$$F_{D, D}(T_v, u - v, b) = q_D(T_v)\,\mathbb{E}\inf_{\tilde{z}}\left\{ b\,\frac{q_D(T_u)}{q_D(T_v)}\,H_{D_u}(\tilde{z}) + G_{D_v}(\tilde{z}) \right\},$$
so the root is $\beta_D(u, v) = \frac{q_D(T_v)}{q_D(T_u)} b(D_u, D_v)$ with $\beta_D(v, v) = 1$. By *response.tex* (177), $-\partial_u \log \beta_D(u, v) = R(D_u, D_v)$. Integrating in $u$ from $0$ to $v$ gives the first identity of (4.21); subtracting the $v = 0$ version $\int_0^v R(D_u, D)\,du = \log q_D(T_v) - \log b(D_v, D)$ gives the second.

For (2), rescaling $z = s^{\xi_E}\tilde{z}$ gives $b H_D(s^{\xi_E}\tilde{z}) + E_{0,s}(s^{\xi_E}\tilde{z}, 0) \stackrel{\mathrm{law}}{=} s^{\kappa_E}(b s^{\alpha_D \xi_E - \kappa_E} H_D(\tilde{z}) + E_{0,1}(\tilde{z}, 0))$. Since $\alpha_D \xi_E - \kappa_E = \xi_E(\alpha_D - \alpha_E) = \frac{\kappa_D - \kappa_E}{1+\kappa_D}$, we obtain $F_{D,E}(s, 0, b) = s^{\kappa_E} F_{D,E}(1, 0, b s^{\xi_E(\alpha_D - \alpha_E)})$. Differentiating in $s$ at $s = 1$ (where $F_{D,E}(1, 0, b) = 0$) and using $b\,\partial_b F_{D,E}(1, 0, b) = b\,\mathbb{E}[H_D(Y)] = -\mathbb{E}[G_E(Y)]$ gives the right-hand side of (4.22). Meanwhile, splitting $E_{0, 1+h}(z, 0) = \inf_w\{E_{0,1}(z, w) + E_{1, 1+h}(w, 0)\}$ and using $\mathbb{E}[(T_{0,1}^E(b H_D))(0)] = F_{D,E}(1, 0, b) = 0$ gives $F_{D,E}(1+h, 0, b) = \mathbb{E}\inf_w\{\widetilde{H}(w) + E_{1, 1+h}(w, 0)\}$, establishing the first equality in (4.22). $\square$

*Obstruction check.* Equation (4.22) directly bridges *response.tex* to Track 159 Theorem 9.1 and isolates the signed gap $\alpha_E - \alpha_D$ in a single observation, rather than a difference of two observations $R(D, E) - R(E, D)$. Nevertheless, replacing $H_D$ by $B_\nu$ yields $\partial_s F_{B_\nu, E}(1, 0, b) = \xi_E(\alpha_E - \nu)\,\mathbb{E}[G_E(Y)] \ne 0$ whenever $\nu \ne \alpha_E$ (and even flat initial data $b = 0$ gives $+\kappa_E F_E(1) > 0$). Thus proving $\partial_s F_{D,E}(1, 0, b) = 0$ faces the exact same $B_\nu$ obstruction as *response.tex* Theorem 3.

---

## 5. Direct Exponent Bounds, Stationary-Ray Signed Area, and Obstruction Audit

### 5.1. Subdivision and Interior Kinetic-Correction Cancellation on a Stationary Ray

Can the dimensionless ratio $\frac{K(s)}{A(s)} = \frac{2\kappa}{(1+\kappa)^2}$ from *response.tex* Corollary 2 be bounded by subdividing the stationary ray on $[-s, 0]$? We record the exact telescoping behavior to show why naive subadditivity does not apply and why the interior behaves oppositely to the endpoint-pinned segment.

**Proposition 5.1 (Ray Telescoping and Interior Sign Reversal).** *For every $D \in \mathcal{R}$ and $0 < a < b$,*
$$\mathbb{E}\big[D_{-b, -a}(Z_b, Z_a)\big] = A_D(b) - A_D(a) = \frac{\mathbb{E}|Z_b - Z_a|^2}{2(b - a)} + \mathbb{E}\big[S_{-b, -a}(Z_b, Z_a)\big]. \tag{5.1}$$
*If $D$ is self-similar with exponent $\kappa$, then for any fixed depth $s > 0$ as $h \downarrow 0$:*
1. *(Endpoint-pinned segment $[-s, 0]$.)* $\mathbb{E}[S_{-s, 0}(Z_s, 0)] = \frac{1+\kappa^2}{(1+\kappa)^2} A_D(s) > 0$.
2. *(Short interior segment $[-(s+h), -s]$.)* $A_D(s+h) - A_D(s) = \kappa A_D(1) s^{\kappa - 1} h + O_s(h^2) = O_s(h)$, so
   $$\mathbb{E}\big[S_{-(s+h), -s}(Z_{s+h}, Z_s)\big] = -\frac{\mathbb{E}|Z_{s+h} - Z_s|^2}{2h} + \kappa A_D(1) s^{\kappa - 1} h + O_s(h^2). \tag{5.2}$$
   *In particular, whenever $\frac{\mathbb{E}|Z_{s+h}-Z_s|^2}{2h} \gg h$ (its natural scale is $q_D(h) = h^\kappa \gg h$, with upper bound $O(L^C h^\kappa)$ by response.tex (60)), the interior correction $\mathbb{E}[S_{-(s+h),-s}(Z_{s+h}, Z_s)]$ is strictly negative and cancels the positive kinetic energy to leading order.*

*Proof.* Equation (5.1) follows directly from additivity $D_{-b, 0}(Z_b, 0) = D_{-b, -a}(Z_b, Z_a) + D_{-a, 0}(Z_a, 0)$ along the calibrated ray and the decomposition $D = \text{kinetic} + S$. Under self-similarity, $A_D(s) = s^\kappa A_D(1)$ gives (1) (from Theorem 2.5) and $A_D(s+h) - A_D(s) = \kappa s^{\kappa-1} A_D(1) h + O_s(h^2)$, yielding (5.2). $\square$

*Why subdivision fails to bound $K(s)/A(s)$:* On $[-s, 0]$ the endpoint $(0, 0)$ is deterministic (pinned), forcing $\mathbb{E}[S_{-s, 0}(Z_s, 0)] > 0$. At any intermediate depth $a \in (0, b)$, the site $Z_a$ is *selected* by minimizing $H_{-a} + D_{-a, 0}(\cdot, 0)$, so it sits in an unusually deep valley of $H_{-a}$, making $D_{-b, -a}(Z_b, Z_a)$ far cheaper than $A_D(b - a)$ (and making $\mathbb{E}[S_{-b,-a}(Z_b, Z_a)]$ negative for short interior intervals). Thus $A_D$ is strictly subadditive ($A_D(b) < A_D(a) + A_D(b-a)$), which holds for all $\kappa \in (0, 1)$ and imposes no nontrivial upper or lower bound on $\kappa$.

### 5.2. Exact Stationary-Ray Signed Area Identity in $d_\perp = 2$

The genuinely two-transverse-dimensional ($d_\perp = 2$) area identity of *Triangles* Proposition 6.1 transfers directly to three stationary backward rays from prescribed points at time $0$.

**Proposition 5.2 (Stationary-Ray Signed Area Identity).** *Let $D \in \mathcal{R}$ (without assuming self-similarity), let $x_0, x_1, x_2 \in \mathbb{R}^2$ be deterministic with $A := \det(x_1 - x_0, x_2 - x_0)$, and let $X_s^{(x_i)}$ be the position at depth $s > 0$ of the backward calibrated ray from $(0, x_i)$. Then for every $s > 0$,*
$$\mathbb{E}\big[\det\big(X_s^{(x_1)} - X_s^{(x_0)},\; X_s^{(x_2)} - X_s^{(x_0)}\big)\big] = A. \tag{5.3}$$
*In particular, taking $x_0 = 0$, $x_1 = r e_1$, $x_2 = r e_2$ ($r > 0$), for every $s > 0$ with $w_D(s) \ge r$ and $L := 1 + \log(w_D(s)/r)$,*
$$\mathbb{P}\big(\text{the three stationary rays from } 0, r e_1, r e_2 \text{ are pairwise disjoint on } [-s, 0]\big) \ge \frac{c\,r^2}{L\,w_D(s)^2} = \frac{c\,r^2}{L\,s\,q_D(s)}. \tag{5.4}$$

*Proof.* Write $U_s^{(i)} := X_s^{(x_i)} - x_i$. Each $U_s^{(i)}$ has stretched exponential tails (in units of $w_D(s)$) by *Rays* §2, so all products are integrable. Expanding the determinant gives
$$\det\big(X_s^{(x_1)} - X_s^{(x_0)},\, X_s^{(x_2)} - X_s^{(x_0)}\big) = A + \det(x_1 - x_0,\, U_s^{(2)} - U_s^{(0)}) + \det(U_s^{(1)} - U_s^{(0)},\, x_2 - x_0) + \sum_{\text{cyc}} \det(U_s^{(i)}, U_s^{(j)}).$$
By half-turn symmetry about $x_i$, $\mathbb{E}[U_s^{(i)}] = 0$. For each pair $i \ne j$, reflection across the line through $x_i$ and $x_j$ fixes both starting sites, preserves the joint law of $(U_s^{(i)}, U_s^{(j)})$, and reverses orientation in $\mathbb{R}^2$, so $\mathbb{E}[\det(U_s^{(i)}, U_s^{(j)})] = 0$. Taking expectations proves (5.3).

For (5.4), if any two of the three rays meet at some depth in $[0, s]$, then by uniqueness of calibrated rays from prescribed sites (*Rays* Theorem B) and absence of interior bubbles (*Midpoints* Theorem B), they agree at depth $s$ and the determinant vanishes. On the event $G := \{\max_i |X_s^{(x_i)}| \le K \sqrt{L}\,w_D(s)\}$, $|\det| \le 4 K^2 L\,w_D(s)^2$. By the stretched exponential tail of $|U_s^{(i)}|/w_D(s)$, choosing $K$ sufficiently large gives $\mathbb{E}[|\det|\mathbf{1}_{G^c}] \le r^2/4$. Then (5.3) implies $4 K^2 L w_D(s)^2\,\mathbb{P}(G \cap \{\det > r^2/4\}) \ge r^2/2$, proving (5.4). $\square$

*Relation to $\kappa \le 1/4$:* Just as in *Triangles* Corollary 1.1, (5.4) supplies a sharp lower bound (at $r = w_D(t)$, the bound is $c (t/s)^{1+\kappa} / L$), whereas proving $\kappa \le 1/4$ requires a matching *upper* bound on the disjointness probability of three rays. Group-specific shears differentiate expectations and do not produce disjoint-path upper bounds.

### 5.3. Ruthless Obstruction Analysis: Why Neither $\kappa < 1/4$, $\kappa > 1/5$, Nor $\kappa_- = \kappa_+$ Follows Yet

Every attempt to extract a direct numerical bound on $\kappa$ or a proof of $\kappa_- = \kappa_+$ from *response.tex* Theorem 1 and Corollary 2 confronts **two independent, sharp structural obstructions**:

1. **The Dimension-Blindness Obstruction ($d_\perp = 1$ Directed Landscape and high-$d_\perp$ models).**
   The entire framework of *response.tex* §§1–5, as well as Theorems 2.2–2.5, 3.1–3.2, and Propositions 4.3–4.4 above, uses *only* composition, independent time slabs, affine shear invariance with quadratic kinetic term $\frac{|x-y|^2}{2(t-s)}$, power bounds on $q_D$, stationary causal profiles, and the bend lemma. Every single one of these properties holds verbatim in the **$d_\perp = 1$ Directed Landscape**, where:
   - $\kappa = 1/3 > 1/4$, $\xi = 2/3$, $\alpha = 1/2$, and $H_D(x) = \frac{1}{\sqrt{2}} B(x)$ (under the normalization $D_{0,t}(x, y) = -\frac{1}{2}\mathcal{L}(x, 0; y, t)$ matching kinetic cost $+\frac{(x-y)^2}{2t}$);
   - Corollary 2 gives $\frac{K(s)}{A(s)} = \frac{2(1/3)}{(4/3)^2} = \frac{3}{8} = 0.375 > \frac{8}{25} = 0.32$ (the $\kappa = 1/4$ threshold!);
   - Our concave-interpolation bracket (2.18)–(2.20) is explicitly satisfied: $F_D(1) = -\frac{1}{2}\cdot 2^{-2/3}\mathbb{E}[\mathrm{TW}_{\mathrm{GOE}}] \approx 0.380 < J_D(1) = 2^{-2/3}\mathbb{E}\sup_y(B(y) - y^2/2) \approx 0.628 < m_D(1) = -\frac{1}{2}\mathbb{E}[\mathrm{TW}_{\mathrm{GUE}}] \approx 0.886$, with $\frac{5}{8} A_D(1) < J_D(1)$ and coupling ratio $\frac{2}{1+\kappa} = \frac{3}{2}$.
   Therefore, **no dimension-independent inequality** relating $K(s), A(s), M(s), J_D(s), m_D(s), F_D(s)$ can ever prove $\kappa < 1/3$ (let alone $\kappa < 1/4$). Conversely, the same axioms hold for directed passage limits in transverse dimension $d_\perp \ge 3$ (where $\kappa < 1/5$ is expected and $\kappa \to 0$ in high dimensions), so no dimension-independent inequality can prove $\kappa > 1/5$.

2. **The Fractional Brownian Comparison Obstruction ($B_\nu$, *response.tex* §5).**
   Replacing $H_D$ by an independent centered isotropic Gaussian field $B_\nu$ with increment variance $|x-y|^{2\nu}$ ($0 < \nu < 1/2$) preserves every identity that relies only on stationary increments and scaling of the input together with the geometry of the outgoing metric $E$:
   - $P(B_\nu \mid E) = \nu$ (*response.tex* (250)),
   - $R_\Phi(B_\nu, E) = \nu$ (Corollary 3.3(2)),
   - $\Psi(B_\nu) = \frac{\nu}{2-\nu}$ and $\mathbb{E}[\frac{|Y_t|^2}{2t} \mid -W_t = u] = \frac{\nu}{2-\nu} u$ (Theorems 2.3–2.4),
   - $\partial_s F_{B_\nu, E}(1, 0, b) = \xi_E(\alpha_E - \nu)\,\mathbb{E}[G_E(Y)]$ (Proposition 4.4(2)),
   - $\frac{r V_{B_\nu}''(r)}{V_{B_\nu}'(r)} = 2\nu - 1$ (Theorem 4.1).
   Consequently, any proof of $\kappa_- = \kappa_+$ through these observables **must** inject a property that distinguishes admissible stationary solutions $H_D$ from $B_\nu$.

### 5.4. Precise Open Gaps Isolated by This Track

Among all identities proved here, three genuinely survive the $B_\nu$ obstruction (and two also separate $d_\perp = 2$ from $d_\perp = 1$), isolating the exact remaining gaps:

1. **Gap A (Non-stationarity diagnostic & cross-law comparison).** By Theorem 2.5 and Remark 2.6, the coupling ratio $\frac{K_{\mathrm{ray}}/A}{K_{\mathrm{par}}/E_{\mathrm{par}}} = \frac{2}{1+\kappa}$ and the vanishing of $\Delta_{\mathrm{stat}}(H_E \mid E) = \rho(H_E \mid E) - (1+\kappa_E) = 0$ genuinely use min-plus stationarity $T^E H_E = H_E$ and distinguish $H_E$ from $B_{\alpha_E}$. However, relating $\rho(H_D \mid E)$ across *two different* laws $D \ne E$ (or proving reciprocity $R(D, E) = R(E, D)$) remains open.
2. **Gap B (Non-Gaussian $3$-point skewness and dynamical closure).** Theorem 4.2 identifies $\partial_{x_1^{i_1}}\partial_{x_2^{i_2}}\partial_{x_3^{i_3}} C_3 = \lim_{h\downarrow 0}\mathbb{E}[u_h^{i_1}(x_1) u_h^{i_2}(x_2) u_h^{i_3}(x_3)]$, which vanishes identically for all $B_\nu$ and for 1+1D Brownian KPZ. Proving $C_3 \not\equiv 0$ from the continuum inputs and finding a dynamical relation tying $C_3$ to $V_D$ or $\kappa$ remain open.
3. **Gap C (Upper bound for three disjoint stationary rays).** Proposition 5.2 gives the exact $d_\perp = 2$ lower bound $\frac{c r^2}{L s q_D(s)}$ for three disjoint stationary rays. At $r = w_D(t)$ ($s \gg t$), this lower bound is $\frac{c}{L}(t/s)\frac{q_D(t)}{q_D(s)}$; hence an upper bound of the form $(s/t)^{o(1)} (q_D(t)/q_D(s))^j$ would yield $\kappa_+ \le \frac{1}{j - 1}$ (so $j = 5$ gives $\kappa_+ \le 1/4$ and $j = 36/7$ gives $\kappa_+ \le 7/29$, cf. *Triangles* Corollary 1.1). Obtaining such a disjoint-ray upper bound remains open and lies outside the scope of first-variation shear identities.

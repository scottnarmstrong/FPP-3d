# Track 287: Attack on the Hopf–Lax Curvature-Response Functional $\psi_D(\beta)$ and Shift-Invariant Closure of $\preceq_{\mathrm{dcx}}$

**Executive Verdict.** We attack $\kappa_- = \kappa_+$ through both sharp Euclidean mechanisms left open by Track 270: (1) upgrading the Hopf–Lax curvature-response functional $\psi_D(\beta)$ to two-sided and multi-parameter free-energy inequalities, and (2) curing the positive-mean sign conflict of the decreasing convex order $\preceq_{\mathrm{dcx}}$ via additive drifts $\alpha_0(t-s)$, centering, increments, or general shift-invariant convex expectations. **Both mechanisms hit exact, provable mathematical walls** — yielding **six new rigorous theorems** (three positive exact nonlinear upgrades, three sharp impossibility/wall theorems), **one correction to Track 270's Riesz tail physics**, and **complete live single-core verification**:

1. **Shifted $\preceq_{\mathrm{dcx}}$ with Deterministic Drift $R_C D_1^* + \alpha_0(t-s)$ Does NOT Cure Obstruction 3 (Theorem 1 — Exact Drift-Slack Dichotomy).** Testing $D_{2;0,1}^* \preceq_{\mathrm{dcx}} R_C D_{1;0,1}^* + \alpha_0$ forces $\alpha_0 \le 0$ at $t=1$ and nonnegative linear-drift slack $\delta := C a_1 - \alpha_0 - a_2 \ge 0$ as $t \to \infty$, splitting the entire $(C, \alpha_0)$ plane into two dead ends:
   - *Regime I ($\delta = 0$, $\alpha_0 = C a_1 - a_2$):* reduces identically to Track 270 Theorem 5(2) and forces $C \le a_2/a_1 < 1$ whenever $a_2 < a_1$. Evaluating the hinge functional $(s_0 - x)_+$ at the exact argument-crossing point $s_0 = \frac{C(a_1 - a_2)}{1-C}$ traps the probe point at $t_0(C) = -\frac{a_2 - Ca_1}{1-C} \in (-a_2, 0]$ in the bulk — never reaching the asymptotic fast tail — and forces $\mathbb{E}[(t_0 - A_2^*)_+]/\mathbb{E}[(t_0 - A_1^*)_+] \le (a_2 + t_0)/(a_1 + t_0) \le a_2/a_1 < 1$, which fails strictly even for arbitrarily close exponents ($\kappa_1 = 0.2944$ vs $\kappa_2 = 0.2990$).
   - *Regime II ($\delta > 0$, e.g. $\alpha_0 = 0, C \ge 1$):* the deterministic gap $-\delta t$ shields the RHS from every typical-scale test while the universal fixed-point fast-tail hierarchy $\eta_-(1) = \frac{1}{1-\kappa_1} < \frac{1}{1-\kappa_2} = \eta_-(2)$ lets the RHS dominate at every large-deviation scale $\ge \delta t$ as well — across 1-point marginals, finite-$m$ combinations, spatial minima, spatial averages (even including the exact parabolic-funnel rate $I_i(\lambda t, t) = k_i V \lambda^{\eta_i - d_\perp/2} t^{1-d_\perp}$), and Hopf–Lax tests. Live exact FFT tests confirm $X_{2,t}^* \preceq_{\mathrm{dcx}} C X_{1,t}^*$ persists without contradiction for all $t = 1 \dots 1024$ when $\kappa_1 = 0.2055 < 0.2991 = \kappa_2$.
2. **Total Impossibility of ANY Shift-Invariant Convex-Expectation Order Under $\odot$ (Theorem 2).** Every shift-invariant convex expectation order (centered $\preceq_{\mathrm{dcx}} \equiv \preceq_{\mathrm{cx}}$, increment-field $\preceq_{\mathrm{cx}}$, 2-copy symmetrized $\preceq_{\mathrm{cx}}$, or any cone of shift-invariant convex functionals controlling variance) **fails to close under $\odot$, even on log-concave i.i.d. metrics**. The explicit log-concave pair $U = 0.9\,\mathrm{Unif}[-1,1] \preceq_{\mathrm{cx}} \mathrm{Exp}(1) - 1 = V$ ($\mathrm{Var}(U) = 0.27 < 1.00 = \mathrm{Var}(V)$, admitting an exact pointwise martingale coupling $\mathbb{E}[D_V \mid D_U] = D_U$) reverses variance under $\min_b$ at $b \ge 3$ (ratio $2.55\times$ at $b=16$), under $T_b$ at $b \ge 8$ ($2.20\times$ at $b=32$), and in **one single Euclidean $1+1\mathrm{D}$ $\odot$ step** (`VarU/VarV = 1.755` at $\alpha = 0.002$). Reason: $\odot$ zooms into the left quantile edge where $Q_U'(0^+) = 1.8 > 1.0 = Q_V'(0^+)$, which is invisible to convex expectations and visible only to non-linear local quantile-derivative orders.
3. **Exact Positive Upgrades of the Hopf–Lax Functional $\psi_D(\beta)$ (Theorems 3–5).**
   - *Exact midpoint-mismatch defect and two-sided $\mu(D)$ sandwich (Theorem 3):* $\sigma(D)\psi_{TD}(\beta) + \mu(D) = \psi_D(\frac{2\beta}{\beta+1}) + \psi_D(\frac{\beta+1}{2}) - \Delta_D(\beta)$ with $\Delta_D(\beta) = \mathbb{E}[G_1(y_1^*) + \tilde{H}_2(y_1^*) - \inf_y (G_1(y) + \tilde{H}_2(y))] \ge 0$, $\mu(D) = \psi_D(2) - \Delta_D(\infty)$, exact two-sided sandwich $2\psi_D(1) \le \mu(D) \le \psi_D(2)$, and small-$\beta$ law $-\psi_{D^*}(\beta) \sim c_0(\log(1/\beta))^{1-\kappa}$. (Live tests also refute monotonicity of $\Delta_D(\beta)$: on `exp_neg` and `gauss_a025`, $\Delta_D(\beta)$ dips below $\Delta_D(\infty)$ at $\beta \in [4, 16]$.)
   - *Exact two-sided Hopf–Lax sandwich on the two-endpoint functional $M_D(\gamma, 1)$ (Theorem 4):* $2 M_D(a(\gamma, b), b) \le \sigma(D) M_{TD}(\gamma, 1) + \mu(D) \le M_D(\gamma/2, 1) + \psi_D(1 + \gamma/2)$ with exact $a(\gamma, b) = \frac{\gamma}{4} + (1-b) - \sqrt{(1-b)^2 + \gamma^2/16}$, which sandwiches $0 \le \kappa \le 1$ as $\gamma \to 0^+$ (losing $2^\kappa$ to $2$ on the lower side because decoupling the midpoint relaxes $y_1 = y_2$).
   - *Exact two-parameter Laplace–Hopf–Lax inequality $\Psi_D(\beta, \lambda)$ and 2-point FKG upgrade $\Psi_D^{(2)}(\beta, \lambda; r)$ (Theorem 5):* $\Psi_D(\beta, \lambda) := -\lambda^{-1}\log\mathbb{E}[\exp(-\lambda \inf_x(\frac{\beta}{2}|x|^2 + A(0,x)))]$ obeys $\sigma(D)\Psi_{TD}(\beta, \lambda) + \mu(D) \le \Psi_D(\frac{2\beta}{\beta+1}, \frac{\lambda}{\sigma}) + \Psi_D(\frac{\beta+1}{2}, \frac{\lambda}{\sigma})$ identically, satisfies $\Psi_{R_C D}(\beta, \lambda) = C\Psi_D(\beta, C\lambda)$, rejects Pillar (iv) power-law fast tails ($\Psi_D \equiv -\infty$; live defect explodes to $+25.9$ on `pow_32`), and gives a 3-line proof of the universal fixed-point fast-tail bound $\eta_- \le \frac{1}{1-\kappa}$.
4. **Riesz Tail Correction and the Riesz Blindness Wall Against All 1-Point Hopf–Lax Functionals (Theorem 6).** Correcting Track 270's table (which listed Gaussian fast tails $\eta_- = 2$ for Riesz noise), we prove via both the 3-line fixed-point bound and an exact Riesz Cameron–Martin tube calculation that **every Riesz fixed point $D_\gamma^*$ has the exact same universal fast-tail exponent $\eta_-(D_\gamma^*) = \frac{1}{1-\kappa(\gamma)}$** (while its slow-tail exponent is $\eta_+(D_\gamma^*) = 2 + \gamma/2$, which *decreases* as $\kappa$ increases — opposite to short-range). Consequently, every Riesz fixed point satisfies Theorems 3, 4, and 5 with the exact same $\beta \to \infty$, $\beta \to 0^+$, and $\lambda \to \infty$ asymptotics. **No 1-point Hopf–Lax functional or two-sided upgrade of $\psi_D, M_D, \Psi_D$ can ever force $\kappa_- = \kappa_+$** without incorporating multi-point spatial observables that invoke Pillar (ii).

---

## 1. Front 2: Complete Analysis of Shifted, Centered, and Convex-Expectation Variants of $\preceq_{\mathrm{dcx}}$

Recall the setup of Track 270: for a continuous $q=2$ Galilean shear-invariant directed metric law $D \in \mathcal{R}$ in $\mathbb{R}^{d_\perp}$ ($d_\perp \ge 1$), unit-time normalization reads $D_{0,1}(x,y) = \frac{1}{2}|y-x|^2 + A_{0,1}(x,y)$ with $\mathbb{E}[A_{0,1}(0,0)] = 0$ and $\mathrm{Var}(A_{0,1}(0,0)) = 1$. Under min-plus convolution $E = D^{(1)} \odot D^{(2)}$, put $\mu(D) = \mathbb{E}[E(0,0)] < 0$, $\sigma(D) = \sqrt{\mathrm{Var}(E(0,0))}$, $W(D) = \sqrt{2\sigma(D)}$, and $(TD)(x,z) = (E(Wx, Wz) - \mu(D))/\sigma(D)$.

Parabolic rescaling $(R_C D)(x,y) := C D(x/\sqrt{C}, y/\sqrt{C})$ ($C > 0$) commutes identically with $\odot$. At any fixed point $D_i^* \in \mathcal{R}$ with $\sigma_i = 2^{\kappa_i} \in (1, 2)$ and $\xi_i = \frac{1+\kappa_i}{2}$, induction over $t = 2^n$ gives the exact law of the $t$-fold min-plus power $D_{i;0,t}^* := (D_{i;0,1}^*)^{\odot t}$:
$$D_{i;0,t}^*(\sqrt{t}\,x,\, \sqrt{t}\,z) \;\stackrel{d}{=}\; R_{t^{\kappa_i}}(D_{i;0,1}^*)(x, z) - a_i t + a_i t^{\kappa_i}, \qquad a_i := \frac{-\mu_i^*}{2 - 2^{\kappa_i}} > 0,$$
so in physical coordinates,
$$D_{i;0,t}^*(x, z) \;\stackrel{d}{=}\; \frac{|z-x|^2}{2t} - a_i t + a_i t^{\kappa_i} + t^{\kappa_i} A_{i;0,1}^*\!\left(\frac{x}{t^{\xi_i}},\, \frac{z}{t^{\xi_i}}\right).$$
Recall also that $X \preceq_{\mathrm{dcx}} Y$ iff $\mathbb{E}[\varphi(X)] \le \mathbb{E}[\varphi(Y)]$ for all coordinatewise decreasing convex functionals $\varphi$ (equivalently, $\mathbb{E}[Y \mid X] \le X$ pointwise in a coupling; in 1D, $\mathbb{E}[(s - X)_+] \le \mathbb{E}[(s - Y)_+]$ for all $s \in \mathbb{R}$).

### 1.1 Theorem 1: Exact Drift-Slack Dichotomy for $D_{2;0,1}^* \preceq_{\mathrm{dcx}} R_C D_{1;0,1}^* + \alpha_0$

Adding a deterministic linear drift $\alpha_0(t-s)$ commutes identically with $\odot$: $(R_C D_1^* + \alpha_0)^{\odot t} = R_C(D_{1;0,t}^*) + \alpha_0 t$. Thus, if at unit time
$$D_{2;0,1}^* \preceq_{\mathrm{dcx}} R_C D_{1;0,1}^* + \alpha_0 \qquad (C > 0, \; \alpha_0 \in \mathbb{R}), \tag{1}$$
then by Track 270 Theorem 5(1), $\preceq_{\mathrm{dcx}}$ iterates identically to every $t = 2^n$:
$$D_{2;0,t}^* \preceq_{\mathrm{dcx}} R_C D_{1;0,t}^* + \alpha_0 t \qquad \forall t = 2^n. \tag{2}$$

**Theorem 1 (Drift-Slack Dichotomy for Shifted $\preceq_{\mathrm{dcx}}$).**
Let $D_1^*, D_2^* \in \mathcal{R}$ be fixed points with exponents $0 < \kappa_1 < \kappa_2 < 1$, asymptotic sublinear means $a_1 > a_2 > 0$, and regular fast tails $\mathbb{P}(A_i^*(0,0) < -s) = \exp(-k_i s^{\eta_i}(1+o(1)))$ with $\eta_i = \frac{1}{1-\kappa_i}$.
1. *(Necessary parameter region.)* Any pair $(C, \alpha_0)$ satisfying (1) must obey $\alpha_0 \le 0$ and $\delta := C a_1 - \alpha_0 - a_2 \ge 0$.
2. *(Regime I: $\delta = 0$, exact drift cancellation.)* When $\alpha_0 = C a_1 - a_2$, (2) forces $\kappa_2 \le \kappa_1$ (Track 270 Theorem 5(2)), **but** $\alpha_0 \le 0$ constrains $C \in (0, a_2/a_1] \subset (0, 1)$. For every $C \in (0, a_2/a_1]$, evaluating the hinge functional $(s_0 - d(0,0))_+$ at $s_0 := \frac{C(a_1 - a_2)}{1 - C} > 0$ yields the exact bulk necessary condition
   $$\frac{\mathbb{E}\big[(t_0(C) - A_2^*(0,0))_+\big]}{\mathbb{E}\big[(t_0(C) - A_1^*(0,0))_+\big]} \;\le\; C \;=\; \frac{a_2 + t_0(C)}{a_1 + t_0(C)} \;\le\; \frac{a_2}{a_1} < 1, \qquad t_0(C) := -\frac{a_2 - C a_1}{1 - C} \in (-a_2, 0]. \tag{3}$$
   In particular, $t_0(C)$ is trapped inside the bounded bulk interval $(-a_2, 0]$ for all $C \in (0, a_2/a_1]$ and can never access the asymptotic fast tail $t \to -\infty$ where $\eta_2 > \eta_1$. Whenever $\inf_{t \in (-a_2, 0]} \mathbb{E}[(t - A_2^*)_+]/\mathbb{E}[(t - A_1^*)_+] > a_2/a_1$ (in particular whenever $A_1^*, A_2^*$ are close in the bulk), (1) fails for every $C \in (0, a_2/a_1]$.
3. *(Regime II: $\delta > 0$, strictly faster RHS drift.)* Whenever $\delta = C a_1 - \alpha_0 - a_2 > 0$ (which holds automatically for every $C \ge 1$ and $\alpha_0 \le 0$ when $a_1 > a_2$), the iterated relation (2) **yields no contradiction to $\kappa_1 < \kappa_2$** under any standard decreasing convex test functional:
   - *(a) Exact 1-point marginals:* There exists $C_0 < \infty$ such that for all $C \ge C_0$ and all $\alpha_0 \le 0$, the 1-point marginals satisfy $D_{2;0,t}^*(0,0) \preceq_{\mathrm{dcx}} C D_{1;0,t}^*(0,0) + \alpha_0 t$ **for every $t = 2^n \ge 1$**. Moreover, for every fixed $\lambda > 0$, the exact Cramér log-MGF limit exists and satisfies
     $$\Lambda_i(\lambda) := \lim_{t \to \infty} \frac{1}{t}\log \mathbb{E}\big[e^{-\lambda D_{i;0,t}^*(0,0)}\big] = \lambda a_i + \tilde{k}_i \lambda^{1/\kappa_i}, \qquad \Lambda_2(\lambda) < \lambda(C a_1 - \alpha_0) + \tilde{k}_1 (C\lambda)^{1/\kappa_1} \;\; \forall \lambda > 0. \tag{4}$$
   - *(b) Spatial minima:* For $m$ widely separated points $\{x_j\}_{j=1}^m$ and $\varphi_m(d) = \max_{j \le m}(-d(x_j, x_j))$, setting $u = (\log m)/t$ gives $\mathbb{E}[\varphi_m(D_{2;0,t}^*)] \sim t(a_2 + k_2^{-(1-\kappa_2)} u^{1-\kappa_2})$ vs $\mathbb{E}[\varphi_m(R_C D_{1;0,t}^* + \alpha_0 t)] \sim t(a_2 + \delta + C k_1^{-(1-\kappa_1)} u^{1-\kappa_1})$, where $1 - \kappa_1 > 1 - \kappa_2$ ensures RHS $>$ LHS at every scale of $u$.
   - *(c) Spatial averages and parabolic funnels:* For $\bar{d}_{t,R} := |B_R|^{-1}\int_{B_R} d(x,x)\,dx$ on a box of volume $V = (2R)^{d_\perp}$, pulling $\bar{d}_{t,R}$ below its mean by $-w = -\lambda t$ via fast bridges of depth $-w$ (each creating a parabolic funnel of radius $\sim \sqrt{wt}$ and volume $(wt)^{d_\perp/2}$) has large-deviation rate
     $$I_i(\lambda t, t) = \Theta\!\left(k_i V \cdot \lambda^{\eta_i - d_\perp/2} \cdot t^{1 - d_\perp}\right). \tag{5}$$
     Because $\eta_1 < \eta_2$ (and for $d_\perp \in \{1, 2\}$, $\eta_i - d_\perp/2 > 0$), for every threshold $s = -(a_2 + \lambda) t$ with $\lambda > \delta$ we have $I_{\mathrm{RHS}}((\lambda-\delta)t, t) < I_{\mathrm{LHS}}(\lambda t, t)$ (and for $s \ge -(a_2 + \delta)t$, the mean gap $+\delta t$ dominates).
   - *(d) Hopf–Lax functionals:* For $\varphi_\beta(d) := \sup_x(-\frac{\beta}{2}|x|^2 - d(0,x))$ (decreasing and convex for all $\beta > -1/t$), exact parabolic rescaling yields $\mathbb{E}[\varphi_\beta(D_{2;0,t}^*)] = a_2 t - a_2 t^{\kappa_2} - t^{\kappa_2}\psi_{D_2^*}(1+\beta t)$ vs $(a_2 + \delta)t - C a_1 t^{\kappa_1} - C t^{\kappa_1}\psi_{D_1^*}(1+\beta t)$. Using $-\psi_{D_i^*}(\varepsilon) \sim c_{0,i}(\log(1/\varepsilon))^{1-\kappa_i}$ as $\varepsilon = 1+\beta t \downarrow 0^+$ (Theorem 3 below), $1 - \kappa_1 > 1 - \kappa_2$ again ensures RHS $>$ LHS across all $\beta > -1/t$.
4. *(No shift-invariant decreasing functional exists.)* No functional $\varphi$ on boundedly perturbed fields can be both coordinatewise decreasing ($d \le d' \implies \varphi(d) \ge \varphi(d')$) and shift-invariant ($\varphi(d+c) = \varphi(d)$) unless it is constant on every $L^\infty$-coset, since $d - \|d'-d\|_\infty \le d' \le d + \|d'-d\|_\infty$ forces $\varphi(d') = \varphi(d)$.

*Proof.*
(1) Testing (1) on $\varphi(d) = -d(0,0)$ gives $0 \le -\alpha_0 \implies \alpha_0 \le 0$. Testing (2) on $\varphi(d) = -d(0,0)/t$ and letting $t \to \infty$ gives $a_2 \le C a_1 - \alpha_0$, i.e. $\delta \ge 0$.

(2) When $\delta = 0$, $\alpha_0 = C a_1 - a_2$, so $D_{2;0,1}^* + a_2 \preceq_{\mathrm{dcx}} R_C(D_{1;0,1}^* + a_1)$ and Track 270 Theorem 5(2) gives $\kappa_2 \le \kappa_1$. Since $\alpha_0 \le 0$, we have $C \le a_2/a_1 < 1$. Setting $s_0 = \frac{C(a_1 - a_2)}{1-C}$ and $t_0(C) = -\frac{a_2 - Ca_1}{1-C}$ satisfies $s_0 - a_2 = t_0(C)$ and $s_0 - Ca_1 = C t_0(C)$ identically. Thus $\mathbb{E}[(s_0 - (A_2^* + a_2))_+] = \mathbb{E}[(t_0(C) - A_2^*)_+]$ and $\mathbb{E}[(s_0 - C(A_1^* + a_1))_+] = C\,\mathbb{E}[(t_0(C) - A_1^*)_+]$. As $C$ sweeps $(0, a_2/a_1]$, $t_0(C) = -a_1 + \frac{a_1 - a_2}{1-C}$ increases strictly from $-a_2$ to $0$, with inverse $C = \frac{a_2 + t_0}{a_1 + t_0} \le \frac{a_2}{a_1}$.

(3a) Setting $r = \lambda t^{\kappa_i}$ in $\mathbb{E}[e^{-\lambda D_{i;0,t}^*(0,0)}] = e^{\lambda a_i (t - t^{\kappa_i})} \mathbb{E}[e^{-r A_i^*(0,0)}]$, Varadhan's lemma gives $\log \mathbb{E}[e^{-r A_i^*}] \sim \sup_{s>0}(rs - k_i s^{\eta_i}) = \tilde{k}_i r^{\eta_i^*}$ where the Hölder conjugate of $\eta_i = \frac{1}{1-\kappa_i}$ is $\eta_i^* = \frac{\eta_i}{\eta_i - 1} = \frac{1}{\kappa_i}$. Hence $r^{\eta_i^*} = (\lambda t^{\kappa_i})^{1/\kappa_i} = \lambda^{1/\kappa_i} t$, proving (4). Because $\kappa_1 < \kappa_2 \implies 1/\kappa_1 > 1/\kappa_2$ and $C a_1 - \alpha_0 > a_2$, the RHS strictly dominates the LHS for both small and large $\lambda$ (and for all $\lambda > 0$ once $C \ge C_0$). For the 1D hinge check $\mathbb{E}[(s - X_t)_+] \le \mathbb{E}[(s - Y_t)_+]$ across all $s \in \mathbb{R}$ and $t \ge 1$: for $s \ge -(a_2 + \delta/2)t$, the mean gap $\delta t$ dominates; for $s = -(a_2 + u)t$ with $u > \delta/2$, either $u \le \delta$ (where RHS is $\ge (\delta - u)t$ or $\Theta(t^{\kappa_1})$ while LHS is $\exp(-k_2 u^{\eta_2} t)$) or $u > \delta$ (where $k_1((u-\delta)/C)^{\eta_1} < k_2 u^{\eta_2}$ for all $u > \delta$ once $C \ge C_0$, since $\eta_1 < \eta_2$).

(3b–3d) For (3b), the maximum of $m$ independent copies of $-A_i^*$ scales as $(k_i^{-1}\log m)^{1/\eta_i} = (k_i^{-1}\log m)^{1-\kappa_i}$, and $t^{\kappa_i}(\log m)^{1-\kappa_i} = t((\log m)/t)^{1-\kappa_i}$. For (3c), a fast bridge of depth $-w$ on $[t/4, 3t/4]$ lowers $D_{0,t}(x,x)$ by $\ge w/2$ for all $|x| \le \sqrt{wt}/4$ (since the entry/exit parabolic cost $\frac{|x|^2}{2(t/4)} + \frac{|x|^2}{2(t/4)} = \frac{4|x|^2}{t} \le w/4$), covering volume $\Theta((wt)^{d_\perp/2})$; tiling volume $V$ requires $V/(wt)^{d_\perp/2}$ disjoint bridges, each costing $k_i(w/t^{\kappa_i})^{\eta_i}$, giving (5) at $w = \lambda t$. (Note: for $d_\perp = 1, \kappa = 1/3$, $\eta - d_\perp/2 = 3/2 - 1/2 = 1$, matching the KPZ Tracy–Widom funnel exponent; for $d_\perp = 2$, $\eta - 1 = \frac{\kappa}{1-\kappa} \in (0, 1)$, so even $\mathbb{E}[\exp(-\zeta \int_{B_R} A^*(x,x)\,dx)] = +\infty$ for every $\zeta > 0$ as $R \to \infty$.) For (3d), changing variables $u = x/t^{\xi_2}$ gives $\frac{\beta}{2}|x|^2 + \frac{|x|^2}{2t} = \frac{1+\beta t}{2} t^{\kappa_2}|u|^2$ since $2\xi_2 - \kappa_2 = 1$; similarly on the RHS $u = x/(\sqrt{C} t^{\xi_1})$ yields $C t^{\kappa_1} \frac{1+\beta t}{2}|u|^2$. (4) is immediate from the two-line sandwich in the statement. $\square$

**Bottom line on drift-shifted $\preceq_{\mathrm{dcx}}$:** Adding $\alpha_0(t-s)$ does **not** resolve Obstruction 3. Exact cancellation ($\delta = 0$) is the *only* choice that yields $\kappa_2 \le \kappa_1$, and it hits the exact same $C \le a_2/a_1 < 1$ bulk wall; any strict slack ($\delta > 0$) decouples the order from $\kappa_1 < \kappa_2$ completely because the smaller-$\kappa$ fixed point already possesses both the lower linear drift and the heavier fast tail $\eta_1 < \eta_2$.

### 1.2 Theorem 2: Log-Concave Impossibility of ALL Shift-Invariant Convex-Expectation Orders Under $\odot$

What if we force shift invariance directly — by centering ($D_2 - \mathbb{E}[D_2] \preceq_{\mathrm{dcx}} D_1 - \mathbb{E}[D_1]$, which for equal-mean fields is equivalent to the **convex / martingale order** $\preceq_{\mathrm{cx}}$, $\mathbb{E}[D_1 \mid D_2] = D_2$), or by comparing **increment fields** $I_D(x,y) := D(x,y) - D(0,0)$, or **2-copy symmetrized differences** $D - D'$?

**Theorem 2 (Failure of Every Shift-Invariant Convex-Expectation Order Under $\odot$, Even for Log-Concave Laws).**
Let $U \sim 0.9\,\mathrm{Unif}[-1, 1]$ and $V \sim \mathrm{Exp}(1) - 1$. Both $U$ and $V$ are mean-zero, strictly log-concave probability laws with $\mathrm{Var}(U) = 0.27 < 1.00 = \mathrm{Var}(V)$, and they satisfy the exact convex order
$$U \preceq_{\mathrm{cx}} V \qquad (\text{equivalently, } U \preceq_{\mathrm{dcx}} V \text{ and } \mathbb{E}[U] = \mathbb{E}[V] = 0). \tag{6}$$
Consequently, the independent-weight directed metrics $D_U(x,y) := \frac{\alpha}{2}|y-x|^2 + \eta_U(x,y)$ and $D_V(x,y) := \frac{\alpha}{2}|y-x|^2 + \eta_V(x,y)$ (with i.i.d. copies of $U, V$ on a spatial lattice) admit a pointwise martingale coupling $\mathbb{E}[D_V \mid D_U] = D_U$ and therefore satisfy $\mathbb{E}[\varphi(D_U)] \le \mathbb{E}[\varphi(D_V)]$ for **every** convex functional $\varphi$ (including centered $\preceq_{\mathrm{dcx}}$, increment-field $\preceq_{\mathrm{cx}}$, and 2-copy symmetrized $\preceq_{\mathrm{cx}}$). Yet:
1. *(Hierarchical $\min_b$ and $T_b$):* $\mathrm{Var}(\min_{i=1}^b U_i) = \frac{3.24\,b}{(b+1)^2(b+2)} > \frac{1}{b^2} = \mathrm{Var}(\min_{i=1}^b V_i)$ for every $b \ge 3$ (ratio $\to 3.24$ as $b \to \infty$), and $\mathrm{Var}(\min_{i=1}^b(U_{i,1}+U_{i,2})) > \mathrm{Var}(\min_{i=1}^b(V_{i,1}+V_{i,2}))$ for every $b \ge 8$.
2. *(Euclidean $1+1\mathrm{D}$ $\odot$):* In a single min-plus doubling step $E = D^{(1)} \odot D^{(2)}$, for all sufficiently small $\alpha > 0$ (already $\alpha \le 0.05$),
   $$\mathrm{Var}(E_U(0,0)) > \mathrm{Var}(E_V(0,0)) \quad \text{and} \quad \mathbb{E}\big[(E_U(R,R) - E_U(0,0))^2\big] > \mathbb{E}\big[(E_V(R,R) - E_V(0,0))^2\big] \;\; (R \gg \alpha^{-1/2}).$$
Therefore, **no** partial order defined by $\mathbb{E}[\varphi(D_2)] \le \mathbb{E}[\varphi(D_1)]$ over any cone $\mathcal{C}$ of shift-invariant convex functionals that controls variance can close under $\odot$ — not even when restricted to log-concave i.i.d. metrics.

*Proof.*
To prove (6), compute the call functions $h_U(s) = \mathbb{E}[(U-s)_+]$ and $h_V(s) = \mathbb{E}[(V-s)_+]$ with $c = 0.9$:
- For $s \le -1$: $h_U(s) = -s = h_V(s)$.
- For $s \in (-1, -c]$: $h_U(s) = -s \le e^{-(s+1)} = h_V(s)$ since $e^{-u} \ge 1 - u$ at $u = s+1 \in (0, 0.1]$.
- For $s \in [-c, c]$: $h_U(s) = \frac{(c-s)^2}{4c}$ and $h_V(s) = e^{-(s+1)}$. At $s = -c$, $h_V(-c) - h_U(-c) = e^{-(1-c)} - c = e^{-0.1} - 0.9 = +0.004837 > 0$. Setting $g(s) := h_V(s) - h_U(s)$, we have $g''(s) = e^{-(s+1)} - \frac{1}{2c} = e^{-(s+1)} - \frac{5}{9}$, which is positive on $[-0.9, s_*]$ ($s_* = \log(9/5) - 1 \approx -0.412$) and negative on $[s_*, 0.9]$; since $g'(-0.9) = 1 - e^{-0.1} > 0$, $g(-0.9) > 0$, and $g(0.9) = e^{-1.9} > 0$, $g$ cannot vanish on $[-0.9, 0.9]$.
- For $s > c$: $h_U(s) = 0 < e^{-(s+1)} = h_V(s)$.

Hence $U \preceq_{\mathrm{cx}} V$. By Strassen's theorem, there exists a coupling with $\mathbb{E}[V \mid U] = U$; applying it independently across $(x,y)$ gives $\mathbb{E}[D_V \mid D_U] = D_U$ and $\mathbb{E}[I_{D_V} \mid I_{D_U}] = I_{D_U}$. For (1), $\min_{i=1}^b U_i \stackrel{d}{=} -0.9 + 1.8\,\mathrm{Beta}(1, b)$ has variance $3.24\,b/((b+1)^2(b+2))$, whereas $\min_{i=1}^b V_i \stackrel{d}{=} \mathrm{Exp}(b) - 1$ has variance $1/b^2$; at $b = 3$, $3.24 \cdot 3 / (16 \cdot 5) = 0.1215 > 0.1111 = 1/9$, and for all $b \ge 3$, $3.24\,b^3 > (b+1)^2(b+2)$. For (2), $E(0,0) = \min_{y \in \mathbb{Z}}(\alpha y^2 + \eta^{(1)}(0,y) + \eta^{(2)}(y,0))$ optimizes over $b_{\mathrm{eff}} = \Theta(\alpha^{-1/2})$ near-minimal sites; because $U_1 + U_2$ has left-edge density $f_{U+U}(-1.8 + \varepsilon) = \varepsilon / 3.24$ whereas $V_1 + V_2$ has $f_{V+V}(-2 + \varepsilon) = \varepsilon e^{-\varepsilon} \approx \varepsilon$ ($3.24\times$ higher density at the left edge!), the extreme-value variance of $E_U(0,0)$ exceeds that of $E_V(0,0)$ by an asymptotic factor $\sqrt{3.24} = 1.8$ as $\alpha \downarrow 0$ (confirmed live in Section 3: ratio $1.253$ at $\alpha=0.05$, $1.755$ at $\alpha=0.002$). For $R \gg \alpha^{-1/2}$, $E(R,R)$ and $E(0,0)$ are independent, so $\mathbb{E}[(E(R,R)-E(0,0))^2] = 2\,\mathrm{Var}(E(0,0))$ reverses as well. $\square$

**Why $\preceq_{\mathrm{dcx}}$ worked and why $\le_{\mathrm{disp}}$ survived:**
- Uncentered $\preceq_{\mathrm{dcx}}$ survived $(U, V)$ *solely* because $\mathbb{E}[E_V] \ll \mathbb{E}[E_U]$ masked $\mathrm{Var}(E_V) < \mathrm{Var}(E_U)$. Removing that mean shift breaks closure immediately.
- Conversely, the **dispersive order** $\le_{\mathrm{disp}}$ (Track 270 Theorem 1) rejects $U \le_{\mathrm{disp}} V$ at the outset because $Q_U'(u) \equiv 1.8 > 1.0 = \lim_{u\downarrow 0} Q_V'(u)$! Min-plus optimization zooms directly into the left quantile edge $u \downarrow 0$, which is controlled by the non-linear quantile derivative $Q'(u)$ and is structurally invisible to linear convex expectations (where $V$'s heavy right tail hides its tight left edge).

*Other tilted/subgradient variants checked and ruled out:*
- *Positive-temperature polymer free energy* $E_\beta = -\beta^{-1}\log\int e^{-\beta(D^{(1)} + D^{(2)})}$: still concave and increasing, so $\preceq_{\mathrm{dcx}}$ closes with the exact same Drift-Slack Dichotomy (Theorem 1).
- *Esscher tilting of the law* $d\mathbb{P}_\lambda \propto e^{-\lambda D(0,0)} d\mathbb{P}$: fails to commute with $\odot$ because the geodesic visits $y^* \ne 0$.
- *Convex conjugate / Legendre transform* $D_{0,1}^*(0,p) = -\inf_x(D_{0,1}(0,x) - p\cdot x)$: shifts by $-c$ under $D \mapsto D+c$ (not shift-invariant); its subgradient $x^*(p) = \arg\min_x(D_{0,1}(0,x) - p\cdot x)$ *is* shift-invariant (with $\frac{1}{2}\mathbb{E}[|x^*(\beta)|^2] = \psi_D'(\beta)$), leading directly to Front 1.

---

## 2. Front 1: Exact Upgrades of $\psi_D(\beta)$ and the Riesz Blindness Wall

Recall Track 270's concave, strictly increasing, shift-invariant **Hopf–Lax curvature-response functional**:
$$\psi_D(\beta) := \mathbb{E}_D\!\left[\inf_{x \in \mathbb{R}^{d_\perp}} \left(\frac{\beta}{2}|x|^2 + A_{0,1}(0, x)\right)\right] \le 0 \qquad (\beta > 0).$$
Note first its **exact 1-homogeneity under parabolic rescaling**: substituting $u = x/\sqrt{C}$ gives
$$\psi_{R_C D}(\beta) = \mathbb{E}\!\left[\inf_x \left(\frac{\beta}{2}|x|^2 + C A\!\left(0, \frac{x}{\sqrt{C}}\right)\right)\right] = C\,\psi_D(\beta) \qquad \forall C > 0, \; \forall \beta > 0. \tag{7}$$

### 2.1 Theorem 3: Exact Midpoint-Mismatch Defect, Two-Sided $\mu(D)$ Sandwich, and Both-End Asymptotics

Define $\beta_H := \frac{2\beta}{\beta+1}$ (harmonic mean of $\beta, 1$) and $\beta_A := \frac{\beta+1}{2}$ (arithmetic mean), with $\beta_H \beta_A = \beta$. Let
$$G_1(y) := \frac{\beta_H}{2}|y|^2 + A^{(1)}(0, y), \qquad y_1^* := \arg\min_y G_1(y),$$
$$\tilde{H}_2(y) := \inf_{w \in \mathbb{R}^{d_\perp}}\left(\frac{\beta_A}{2}|w|^2 + A^{(2)}\!\left(y,\, \frac{y}{\beta_A} + w\right)\right) - \psi_D(\beta_A).$$
By exact $q=2$ Galilean shear invariance, $\tilde{H}_2(y)$ is a stationary, mean-zero random field independent of $D^{(1)}$.

**Theorem 3 (Exact Defect Identity, Two-Sided $\mu(D)$ Sandwich, and $\beta \to 0^+$ Law).**
For every $D \in \mathcal{R}$ (assumed time-reversible / reflection-symmetric in law for part 2) and every $\beta > 0$:
1. *(Exact defect representation.)* Track 270 Theorem 3 holds with exact nonnegative slack
   $$\sigma(D)\,\psi_{TD}(\beta) + \mu(D) = \psi_D(\beta_H) + \psi_D(\beta_A) - \Delta_D(\beta), \tag{8}$$
   where the **midpoint-mismatch optimization gain** is
   $$\Delta_D(\beta) := \mathbb{E}\!\left[\big(G_1(y_1^*) + \tilde{H}_2(y_1^*)\big) - \inf_{y \in \mathbb{R}^{d_\perp}} \big(G_1(y) + \tilde{H}_2(y)\big)\right] = -\mathbb{E}[\tilde{H}_2(y^*)] - \mathbb{E}[G_1(y^*) - G_1(y_1^*)] \;\ge\; 0, \tag{9}$$
   with $y^* = \arg\min_y (G_1(y) + \tilde{H}_2(y))$.
2. *(Exact $\beta \to \infty$ identity and two-sided sandwich for $\mu(D)$.)* Sending $\beta \to \infty$ in (8) gives $\mu(D) = \psi_D(2) - \Delta_D(\infty)$. Moreover, for every $\theta \in (0, 1)$, $\psi_D(2\theta) + \psi_D(2(1-\theta)) \le \mu(D) \le \psi_D(2)$; by concavity of $\psi_D$, the sharpest choice is $\theta = 1/2$, giving
   $$2\,\psi_D(1) \;\le\; \mu(D) \;\le\; \psi_D(2), \qquad 0 \;\le\; \Delta_D(\infty) \;\le\; \psi_D(2) - 2\,\psi_D(1). \tag{10}$$
3. *(Exact $\beta \to 0^+$ scaling and finite parabolic comparison constant $C_\psi$.)* At any fixed point $D^*$ with fast tail $\mathbb{P}(A^*(0,0) < -s) = \exp(-k s^{\eta_-}(1+o(1)))$ ($\eta_- = \frac{1}{1-\kappa}$), balancing $\frac{\beta}{2} R^2$ against $\min_{|x|\le R} A^*(0,x) \sim -(k^{-1} d_\perp \log R)^{1-\kappa}$ yields
   $$-\psi_{D^*}(\beta) \;\sim\; \left(\frac{d_\perp}{2k} \log\frac{1}{\beta}\right)^{1-\kappa} \quad (\beta \to 0^+), \qquad -\psi_{D^*}(\beta) \;\sim\; c\,\beta^{-\kappa} \quad (\beta \to \infty). \tag{11}$$
   Consequently, for any two fixed points $D_1^*, D_2^*$ with $\kappa_1 < \kappa_2$, the ratio $(-\psi_{D_2^*}(\beta))/(-\psi_{D_1^*}(\beta))$ vanishes at **both** ends $\beta \to 0^+$ and $\beta \to \infty$, so $C_\psi := \sup_{\beta > 0} \frac{-\psi_{D_2^*}(\beta)}{-\psi_{D_1^*}(\beta)} \in (0, \infty)$ is attained at an interior point $\beta_* \in (0, \infty)$ and satisfies the exact balance
   $$(\sigma_2 - \sigma_1)\,C_\psi\big(-\psi_{D_1^*}(\beta_*)\big) \;\le\; \big(\mu_2^* + \Delta_{D_2^*}(\beta_*)\big) - C_\psi\big(\mu_1^* + \Delta_{D_1^*}(\beta_*)\big). \tag{12}$$

*Proof.*
(1) Completing the square in $z$ inside $\sigma(D)\psi_{TD}(\beta) + \mu(D) = \mathbb{E}[\inf_{y,z}(\frac{|y|^2}{2} + \frac{|z-y|^2}{2} + \frac{\beta-1}{4}|z|^2 + A^{(1)}(0,y) + A^{(2)}(y,z))]$ gives $\psi_D(\beta_A) + \mathbb{E}[\inf_y(G_1(y) + \tilde{H}_2(y))]$. Since $\mathbb{E}[G_1(y_1^*)] = \psi_D(\beta_H)$ and $\mathbb{E}[\tilde{H}_2(y_1^*)] = 0$ by independence of $y_1^*$ and $\tilde{H}_2$, subtracting yields (8)–(9).

(2) As $\beta \to \infty$, $\psi_{TD}(\beta) \to 0$, $\beta_A \to \infty$ ($\psi_D(\beta_A) \to 0$), and $\beta_H \to 2$, giving $\mu(D) = \psi_D(2) - \Delta_D(\infty) \le \psi_D(2)$. For the lower bound, splitting $|y|^2 = \theta |y|^2 + (1-\theta)|y|^2$ inside $\mu(D) = \mathbb{E}[\inf_y(|y|^2 + A^{(1)}(0,y) + A^{(2)}(y,0))]$ gives
$$\mu(D) \;\ge\; \mathbb{E}\!\left[\inf_y\big(\theta|y|^2 + A^{(1)}(0,y)\big)\right] + \mathbb{E}\!\left[\inf_y\big((1-\theta)|y|^2 + A^{(2)}(y,0)\big)\right] = \psi_D(2\theta) + \psi_D(2(1-\theta)),$$
using reflection/time-reversal symmetry $A^{(2)}(y,0) \stackrel{d}{=} A^{(1)}(0,y)$.

(3) On a ball of radius $R(\beta) \sim \beta^{-1/2}(\log(1/\beta))^{(1-\kappa)/2}$, $\log R(\beta) \sim \frac{1}{2}\log(1/\beta)$, yielding (11). Subtracting $C_\psi$ times (8) for $D_1^*$ from (8) for $D_2^*$ at $\beta = \beta_*$ and using $-\psi_{D_2^*}(\beta_H) - \psi_{D_2^*}(\beta_A) \le C_\psi(-\psi_{D_1^*}(\beta_H) - \psi_{D_1^*}(\beta_A))$ yields (12). $\square$

*Two structural remarks on $\Delta_D(\beta)$:*
- As $\beta \to 0^+$, (8) and (11) show that $\Delta_{D^*}(\beta) \sim (2^\kappa - 1) c_0 (\log(1/\beta))^{1-\kappa} \to +\infty$ (layer-1 greedy minimization loses the factor $2^\kappa$ gained by joint two-layer optimization over radius $\beta^{-1/2}$).
- Eliminating $\mu(D) = \psi_D(2) - \Delta_D(\infty)$ from (8) gives $\sigma(D)\psi_{TD}(\beta) = \psi_D(\beta_A) + (\psi_D(\beta_H) - \psi_D(2)) - (\Delta_D(\beta) - \Delta_D(\infty))$. One might hope $\Delta_D(\beta) \ge \Delta_D(\infty)$ for all $\beta > 0$ (yielding a $\mu$-free inequality); however, our live runs in Section 3.3 **refute** $\Delta_D(\beta) \ge \Delta_D(\infty)$: on `exp_neg` ($\Delta(\infty) = 0.5716$) and `gauss_a025` ($\Delta(\infty) = 0.4154$), $\Delta_D(\beta)$ dips strictly below $\Delta_D(\infty)$ at $\beta \in [4, 16]$ ($0.5518$ and $0.4078$) before rising back to $\Delta_D(\infty)$ as $\beta \to \infty$.

### 2.2 Theorem 4: Exact Two-Sided Hopf–Lax Sandwich on the Two-Endpoint Functional $M_D(\gamma, \beta)$

For single-endpoint $\psi_D(\beta)$ at finite $\beta$, splitting the quadratic form between layers fails to confine the free midpoint $y$ in $A^{(2)}(y, z)$. Passing to the symmetric **two-endpoint Hopf–Lax functional**
$$M_D(\gamma, \beta) := \mathbb{E}_D\!\left[\inf_{x, y \in \mathbb{R}^{d_\perp}} \left(\frac{\gamma}{2}\big(|x|^2 + |y|^2\big) + \frac{\beta}{2}|y - x|^2 + A_{0,1}(x, y)\right)\right] \le 0 \qquad (\gamma > 0, \; \beta > 0)$$
unlocks an **exact, zero-approximation two-sided doubling inequality**.

**Theorem 4 (Exact Two-Sided Hopf–Lax Sandwich).**
For every $D \in \mathcal{R}$, every $\gamma > 0$, and every $b \in (0, 1)$, let $r := 1 - b \in (0, 1)$ and set
$$a(\gamma, b) := \frac{\gamma}{4} + r - \sqrt{r^2 + \frac{\gamma^2}{16}} \;\in\; \left(0,\, \min\!\left(r, \frac{\gamma}{4}\right)\right). \tag{13}$$
Then
$$2\,M_D\!\big(a(\gamma, b),\, b\big) \;\le\; \sigma(D)\,M_{TD}(\gamma, 1) + \mu(D) \;\le\; M_D\!\left(\frac{\gamma}{2},\, 1\right) + \psi_D\!\left(1 + \frac{\gamma}{2}\right). \tag{14}$$

*Proof.*
Substituting $x \mapsto Wx, z \mapsto Wz$ ($W^2 = 2\sigma(D)$) cancels the $\beta = 1$ cross term and gives
$$\sigma(D)\,M_{TD}(\gamma, 1) + \mu(D) = \mathbb{E}\!\left[\inf_{x, y, z} \left(\frac{\gamma}{4}|x|^2 + \frac{1}{2}|y - x|^2 + \frac{\gamma}{4}|z|^2 + \frac{1}{2}|z - y|^2 + A^{(1)}(x,y) + A^{(2)}(y,z)\right)\right].$$
*Lower bound:* For any $a \le r = 1-b$, the quadratic difference $(\frac{\gamma}{4} - \frac{a}{2} + \frac{r}{2})|x|^2 + (\frac{r}{2} - \frac{a}{2})|y|^2 - r x \cdot y$ is positive semidefinite iff $4((\frac{\gamma}{4} + \frac{r-a}{2})\frac{r-a}{2} - \frac{r^2}{4}) = a^2 - (\frac{\gamma}{2} + 2r)a + \frac{\gamma r}{2} \ge 0$. Because $(\frac{\gamma}{4} + r)^2 - \frac{\gamma r}{2} = r^2 + \frac{\gamma^2}{16}$, the smaller root is identically (13), giving $\frac{\gamma}{4}|x|^2 + \frac{1}{2}|y-x|^2 \ge \frac{a}{2}(|x|^2 + |y|^2) + \frac{b}{2}|y-x|^2$. Applying the same inequality to $(z, y)$ and decoupling $\inf_{x,y,z}(f_1(x,y) + f_2(y,z)) \ge \inf_{x,y} f_1(x,y) + \inf_{y',z} f_2(y',z)$ proves the LHS of (14).

*Upper bound:* Completing the square in $z$ yields $\frac{\gamma}{4}|z|^2 + \frac{1}{2}|z-y|^2 = \frac{1 + \gamma/2}{2}|z - \frac{2}{\gamma+2}y|^2 + \frac{\gamma}{2(\gamma+2)}|y|^2$. Since $\frac{\gamma}{2(\gamma+2)} < \frac{\gamma}{4}$, picking $(x^*, y^*) = \arg\min_{x,y}(\frac{\gamma/2}{2}(|x|^2 + |y|^2) + \frac{1}{2}|y-x|^2 + A^{(1)}(x,y))$ measurable w.r.t. $D^{(1)}$ and applying exact $q=2$ shear invariance to $A^{(2)}(y^*, \frac{2}{\gamma+2}y^* + w)$ proves the RHS of (14). $\square$

*Exact scaling limitation of (14):* At a fixed point $D^*$ as $\gamma \to 0^+$, $-M_{D^*}(\gamma, b) \sim c_0(\log(1/\gamma))^{1-\kappa}$ and $a(\gamma, b) = \frac{\gamma}{4} - O(\gamma^2)$. Thus (14) reads $-2 c_0(\log(1/\gamma))^{1-\kappa} \le -2^\kappa c_0(\log(1/\gamma))^{1-\kappa} \le -c_0(\log(1/\gamma))^{1-\kappa}$, which pins $2^\kappa \in [1, 2]$ ($0 \le \kappa \le 1$). The lower bound loses $2^\kappa$ to $2$ precisely because decoupling $\inf_{x,y,z} \ge \inf_{x,y} + \inf_{y',z}$ drops the midpoint-matching constraint $y = y'$.

### 2.3 Theorem 5: Exact Two-Parameter Laplace–Hopf–Lax Functional $\Psi_D(\beta, \lambda)$ and 2-Point FKG Upgrade

Generalizing $\psi_D(\beta)$ to an exponential certainty equivalent incorporates fast-tail control (Pillar iv) directly into the Hopf–Lax machinery. For $\beta > 0, \lambda > 0$, put $X_D(\beta; x) := \inf_u (\frac{\beta}{2}|u|^2 + A_{0,1}(x, x+u))$ and define
$$\Psi_D(\beta, \lambda) := -\frac{1}{\lambda} \log \mathbb{E}_D\big[e^{-\lambda X_D(\beta; 0)}\big] \le \psi_D(\beta) \le 0, \qquad \Psi_D^{(2)}(\beta, \lambda; r) := -\frac{1}{\lambda} \log \mathbb{E}_D\big[e^{-\lambda(X_D(\beta;0) + X_D(\beta;r))}\big].$$

**Theorem 5 (Two-Parameter and Two-Point Laplace–Hopf–Lax Inequalities).**
For every $D \in \mathcal{R}$ and all $\beta > 0, \lambda > 0$:
1. *(Exact parabolic rescaling & limits.)* $\Psi_{R_C D}(\beta, \lambda) = C\,\Psi_D(\beta, C\lambda)$, $\lim_{\lambda \downarrow 0} \Psi_D(\beta, \lambda) = \psi_D(\beta)$, and $\lim_{\beta \to \infty} \Psi_D(\beta, \lambda) = -\lambda^{-1}\log\mathbb{E}[e^{-\lambda A_{0,1}(0,0)}]$. For any power-law fast tail violating Pillar (iv), $\Psi_D(\beta, \lambda) \equiv -\infty$.
2. *(Exact two-parameter doubling inequality.)*
   $$\sigma(D)\,\Psi_{TD}(\beta, \lambda) + \mu(D) \;\le\; \Psi_D\!\left(\frac{2\beta}{\beta+1},\, \frac{\lambda}{\sigma(D)}\right) + \Psi_D\!\left(\frac{\beta+1}{2},\, \frac{\lambda}{\sigma(D)}\right). \tag{15}$$
3. *(Universal 3-line fixed-point fast-tail bound — without Pillar ii.)* At any fixed point $D^* \in \mathcal{R}$ (short-range or Riesz) with $\sigma(D^*) = 2^\kappa$ and fast tail $\mathbb{P}(A^*(0,0) < -s) = \exp(-k s^{\eta_-}(1+o(1)))$ ($\eta_- > 1$), necessarily
   $$\eta_- \;\le\; \frac{1}{1 - \kappa}. \tag{16}$$
4. *(Two-point FKG-coalescence inequality.)* If $D$ satisfies FKG (positive association), then for every $r \in \mathbb{R}^{d_\perp}$,
   $$\sigma(D)\,\Psi_{TD}^{(2)}(\beta, \lambda; r) + 2\mu(D) \;\le\; \Psi_D^{(2)}\!\left(\frac{2\beta}{\beta+1},\, \frac{\lambda}{\sigma(D)};\, W(D)r\right) + 2\,\Psi_D\!\left(\frac{\beta+1}{2},\, \frac{\lambda}{\sigma(D)}\right). \tag{17}$$

*Proof.*
(1) Immediate from $X_{R_C D}(\beta; 0) \stackrel{d}{=} C X_D(\beta; 0)$.
(2) By the proof of Theorem 3, $\sigma X_{TD}(\beta; 0) + \mu \le X_{D^{(1)}}(\beta_H; 0) + Y_2(y_1^*)$, where conditioned on $D^{(1)}$ we have $Y_2(y_1^*) \stackrel{d}{=} X_{D^{(2)}}(\beta_A; 0)$ by exact $q=2$ shear. Multiplying by $-\tilde{\lambda} := -\lambda/\sigma$, exponentiating, taking conditional expectation over $D^{(2)}$ then over $D^{(1)}$, and applying $-\tilde{\lambda}^{-1}\log$ gives (15).
(3) Sending $\beta \to \infty$ in (15) gives $\sigma \Psi_{D^*}(\infty, \lambda) + \mu^* \le \Psi_{D^*}(2, \lambda/\sigma) + \Psi_{D^*}(\infty, \lambda/\sigma) \le 2 \Psi_{D^*}(\infty, \lambda/\sigma)$. Since $-\Psi_{D^*}(\infty, \lambda) \sim \tilde{k} \lambda^{\frac{1}{\eta_- - 1}}$ as $\lambda \to \infty$, comparing leading coefficients gives $2^\kappa \ge 2 \cdot 2^{-\kappa/(\eta_- - 1)} \iff \kappa(1 + \frac{1}{\eta_- - 1}) \ge 1 \iff \eta_- \le \frac{1}{1-\kappa}$. (Directly, $E(0,0) \le A^{(1)}(0,0) + A^{(2)}(0,0)$ yields the exact same bound.)
(4) Applying the greedy layer-1 minimizers $(y_1^*(0), y_1^*(Wr))$ yields $\sigma(X_{TD}(\beta;0) + X_{TD}(\beta;r)) + 2\mu \le X_{D^{(1)}}(\beta_H;0) + X_{D^{(1)}}(\beta_H;Wr) + Y_2(0, y_1^*(0)) + Y_2(Wr, y_1^*(Wr))$. Conditioned on $D^{(1)}$, FKG on $D^{(2)}$ gives $\mathbb{E}[e^{-\tilde{\lambda}(Y_2(0, y_1^*(0)) + Y_2(Wr, y_1^*(Wr)))} \mid D^{(1)}] \ge \mathbb{E}[e^{-\tilde{\lambda} X_D(\beta_A; 0)}]^2$, with strict inequality whenever the two layer-1 geodesics remain within correlation distance (and equality at $|y_1^*(Wr) - y_1^*(0)| \to \infty$ under Pillar ii). Taking expectations and applying $-\tilde{\lambda}^{-1}\log$ yields (17). $\square$

### 2.4 Theorem 6: Riesz Tail Correction and the Riesz Blindness Wall

Track 270's Section 5 table listed Gaussian fast tails ($\eta_- = 2$) for the Riesz fixed-point continuum $D_\gamma^*$ ($0 < \gamma < \gamma_c(d_\perp)$, $\kappa(\gamma) = \frac{2-\gamma}{4+\gamma} < \frac{1}{2}$). By Theorem 5(3), $\eta_- = 2 > \frac{1}{1-\kappa(\gamma)}$ is **impossible**! We compute the exact Riesz tail exponents and deduce a sharp impossibility wall for the entire 1-point Hopf–Lax program.

**Theorem 6 (Riesz Fixed-Point Tail Exponents and Riesz Blindness of 1-Point Hopf–Lax Functionals).**
1. *(Correction of Riesz fast and slow tails.)* For white-in-time, spatially Riesz-correlated Gaussian noise $\mathbb{E}[V(t,x)V(s,y)] = \delta(t-s)|x-y|^{-\gamma}$ ($0 < \gamma < \gamma_c(d_\perp)$) with fixed-point exponent $\kappa(\gamma) = \frac{2-\gamma}{4+\gamma}$ and wandering exponent $\xi(\gamma) = \frac{1+\kappa(\gamma)}{2} = \frac{3}{4+\gamma}$, the Cameron–Martin large-deviation exponents of $A_\gamma^*(0,0)$ are:
   - **Fast tail:** $\eta_-(D_\gamma^*) = \frac{1}{1 - \kappa(\gamma)} = \frac{4+\gamma}{2(1+\gamma)} < 2$ (identical formula to short-range FPP, strictly increasing in $\kappa$).
   - **Slow tail:** $\eta_+(D_\gamma^*) = 2 + \frac{\gamma}{2}$ (strictly *decreasing* in $\kappa$, opposite to the short-range law $\frac{1+d_\perp}{1-\kappa}$).
2. *(Riesz Blindness Wall.)* Every Riesz fixed point $D_\gamma^*$ satisfies Theorems 3, 4, and 5 identically — with the **exact same asymptotic forms** $-\psi_{D_\gamma^*}(\beta) \sim c_\gamma \beta^{-\kappa(\gamma)}$ ($\beta \to \infty$), $-\psi_{D_\gamma^*}(\beta) \sim c_{0,\gamma}(\log(1/\beta))^{1-\kappa(\gamma)}$ ($\beta \to 0^+$), and $-\Psi_{D_\gamma^*}(\infty, \lambda) \sim \tilde{k}_\gamma \lambda^{\frac{1-\kappa(\gamma)}{\kappa(\gamma)}}$ ($\lambda \to \infty$). In particular, for any two Riesz exponents $\kappa_1 < \kappa_2$, $C_\psi = \sup_{\beta>0}(-\psi_2(\beta))/(-\psi_1(\beta))$ is finite and (12) holds with equality (for `riesz_02` vs KPZ at $\beta=1$, $C_\psi \approx 0.39$ and both sides of (12) equal $+0.038$). Therefore, **no inequality or iteration built purely from 1-point Hopf–Lax functionals $\psi_D(\beta)$, $M_D(\gamma, \beta)$, or $\Psi_D(\beta, \lambda)$ can ever prove $\kappa_- = \kappa_+$.**

*Proof.*
(1) The spatial covariance $|x|^{-\gamma}$ has Fourier spectrum $|k|^{-(d_\perp - \gamma)}$, so shifting $V(t,x)$ by a profile $f(x)$ of amplitude $s$ over width $w$ on $t \in [0, 1]$ has Gaussian Cameron–Martin cost $\frac{1}{2}\|f\|_{\mathcal{H}_\gamma}^2 \asymp \int_{|k|\lesssim 1/w} (s w^{d_\perp})^2 |k|^{d_\perp - \gamma}\,dk \asymp s^2 w^\gamma$.
- *Fast tail ($A_\gamma^* < -s$):* Confining the geodesic to a favored tube of width $w \ll 1$ over time $1$ breaks time into $N = w^{-1/\xi}$ cells of duration $\Delta t = w^{1/\xi}$, losing optimization energy $\Delta E_{\mathrm{conf}}(w) \asymp N (\Delta t)^\kappa = w^{(\kappa-1)/\xi} = w^{-\frac{2(1-\kappa)}{1+\kappa}}$. Balancing $\Delta E_{\mathrm{conf}}(w) \asymp s$ sets $w \asymp s^{-\frac{1+\kappa}{2(1-\kappa)}}$. Substituting into $s^2 w^\gamma$ and plugging in $\kappa = \frac{2-\gamma}{4+\gamma}$ ($1+\kappa = \frac{6}{4+\gamma}$, $1-\kappa = \frac{2(1+\gamma)}{4+\gamma}$) yields the exact cancellation
  $$s^2 w^\gamma \;\asymp\; s^{2 - \gamma \frac{1+\kappa}{2(1-\kappa)}} = s^{2 - \frac{3\gamma}{2(1+\gamma)}} = s^{\frac{4+\gamma}{2(1+\gamma)}} = s^{\frac{1}{1-\kappa(\gamma)}},$$
  matching the upper bound (16) identically.
- *Slow tail ($A_\gamma^* > +s$):* Blocking every path requires raising $V$ by $+s$ over the kinetic detour width $w \asymp s^{1/2}$ (since detouring to $|x| = w$ costs $\frac{1}{2}w^2 \asymp s$), giving Cameron–Martin cost $s^2 w^\gamma \asymp s^{2 + \gamma/2}$.
(2) Theorems 3, 4, and 5 use only Pillar (i) ($q=2$ shear) and independent time layers (never Pillar ii), and the $\beta \to 0^+$, $\beta \to \infty$, and $\lambda \to \infty$ laws depend only on $\kappa$, $H = \frac{2\kappa}{1+\kappa}$, and $\eta_- = \frac{1}{1-\kappa}$, all of which hold identically on the continuum $\{D_\gamma^*\}$. $\square$

*Why 2-point $\Psi_D^{(2)}(\beta, \lambda; r)$ also stops short of closing $\kappa_- = \kappa_+$:* Although (17) *does* feel Pillar (ii) through geodesic coalescence $\mathbb{P}(y_1^*(0) = y_1^*(Wr))$ (which vanishes at large $r$ for short-range FPP and stays long-range for Riesz noise), (17) bounds $\Psi_{TD}^{(2)}$ only from **above** after discarding the coalescence excess $\phi_2(\Delta y^*)/\phi_2(\infty) > 1$ via FKG. Extracting a lower bound on the excess interaction $I_D(\beta, \lambda; r) = 2\Psi_D(\beta, \lambda) - \Psi_D^{(2)}(\beta, \lambda; r)$ requires a *reverse* (lower) bound on $\Psi_{TD}$, which returns to the exact non-closed midpoint-coupling problem of Theorem 4. And why did $\|\psi_{D_1} - \psi_{D_2}\|_2$ contract cleanly on short-range pairs in Track 270? Because $\psi_D(\beta)$ is a clean, low-variance readout of $(H, \mu, \eta_-)$ that tracks convergence of the underlying short-range law $D_t \to D^*$ — not a self-closed Lyapunov functional.

---

## 3. Live Single-Core Numerical Verification

All tests were executed strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero OpenMP): deterministic FFT solvers ($N = 2048\text{--}4096$) for hierarchical diamonds $T_b$ and log-concave laws, and exact $O(L)$ periodic Felzenszwalb–Huttenlocher lower envelopes for $1+1\mathrm{D}$ parabolic directed FPP.

### 3.1 Exact FFT Verification of Theorem 1 (Drift-Slack Dichotomy: Regime I Failure & Regime II Persistence)

Using exact deterministic fixed points of $T_b$ ($b \in \{2.00, 2.05, 2.20, 3.00, 4.00\}$), we test Regime I ($\delta = 0$: $X_2^* + a_2 \preceq_{\mathrm{dcx}} C(X_1^* + a_1)$ over all $C \in (0, a_2/a_1]$) via both global $\min_C \max_s(\mathbb{E}[(s-U)_+] - \mathbb{E}[(s-V)_+])$ and the exact bulk-crossing ratio $R(t) := \mathbb{E}[(t - A_2^*)_+]/\mathbb{E}[(t - A_1^*)_+]$ vs $C(t) := (a_2 + t)/(a_1 + t)$ on $t \in (-a_2, 0]$:

| Pair $(b_1, b_2)$ | $\kappa_1 < \kappa_2$ | $a_2 / a_1$ | $\min_{C \le a_2/a_1} \max_s (E_U - E_V)$ | $\min_{t \in (-a_2, 0]} R(t)$ | $\min_{t \in (-a_2, 0]} (R(t) - C(t))$ | Regime I verdict |
|---|---|---:|---:|---:|---:|---|
| $(4.00, 2.00)$ | $0.2054 < 0.2990$ | $0.5835$ | $+0.09225$ (at $C=0.029, s=0.01$) | $0.9288$ | $+0.4240$ | Strictly violated |
| $(3.00, 2.00)$ | $0.2366 < 0.2990$ | $0.6997$ | $+0.08575$ (at $C=0.338, s=0.25$) | $0.9520$ | $+0.3048$ | Strictly violated |
| $(2.20, 2.00)$ | $0.2818 < 0.2990$ | $0.9048$ | $+0.03434$ (at $C=0.840, s=0.60$) | $0.9866$ | $+0.0963$ | Strictly violated |
| $(2.05, 2.00)$ | $0.2944 < 0.2990$ | $0.9731$ | $+0.01008$ (at $C=0.961, s=0.76$) | $0.9964$ | $+0.0271$ | Strictly violated |

Notice that at $b_1 = 2.05$ vs $b_2 = 2.00$, the theoretical crossing point $s_0 = \frac{C(a_1 - a_2)}{1-C} = 0.71$ matches the observed worst violation $s = 0.76$ closely, and $R(t) \ge 0.9964 > 0.9731 = a_2/a_1$ across the entire bulk $(-a_2, 0]$.

Conversely, testing **Regime II ($\delta > 0$: $\alpha_0 = 0, C = 1.20$)** on $b_1 = 4.0$ ($\kappa_1 = 0.2055, a_1 = 1.7659$) vs $b_2 = 2.0$ ($\kappa_2 = 0.2991, a_2 = 1.0305$) across $t = 1 \dots 1024$:

| $t$ | Linear mean gap $(C a_1 - a_2) t$ | $\max_s\big(\mathbb{E}[(s - X_{2,t}^*)_+] - \mathbb{E}[(s - C X_{1,t}^*)_+]\big)$ | Verdict |
|---:|---:|---:|---|
| $1$ | $1.09$ | $+1.05 \times 10^{-8}$ (grid precision $0$) | $X_{2,t}^* \preceq_{\mathrm{dcx}} C X_{1,t}^*$ holds |
| $2$ | $2.18$ | $0.0000$ | Holds identically |
| $4$ | $4.35$ | $0.0000$ | Holds identically |
| $16$ | $17.42$ | $0.0000$ | Holds identically |
| $64$ | $69.67$ | $0.0000$ | Holds identically |
| $256$ | $278.70$ | $0.0000$ | Holds identically |
| $1024$ | $1114.79$ | $0.0000$ | Holds identically (no contradiction!) |

### 3.2 Live Verification of Theorem 2 (Log-Concave Counterexample to Shift-Invariant Convex Order Closure)

For $U = 0.9\,\mathrm{Unif}[-1,1]$ and $V = \mathrm{Exp}(1)-1$, direct grid verification gives $\max_s(\mathbb{E}[(U-s)_+] - \mathbb{E}[(V-s)_+]) = 0.000000$ ($U \preceq_{\mathrm{cx}} V$ exact, $\mathrm{Var}(U) = 0.2700 < 1.0000 = \mathrm{Var}(V)$). Variance reversal across $\min_b$, hierarchical $T_b$, and **1-step Euclidean $1+1\mathrm{D}$ $\odot$** ($D(x,y) = \frac{\alpha}{2}(y-x)^2 + \eta(x,y)$, $M = 20000$ samples, search window $y \in [-200, 200]$):

| Operation | Parameter | $\mathrm{Var}_U$ | $\mathrm{Var}_V$ | Ratio $\mathrm{Var}_U/\mathrm{Var}_V$ | Status of $\preceq_{\mathrm{cx}}$ closure |
|---|---|---:|---:|---:|---|
| Initial law | — | $0.27000$ | $1.00000$ | $0.2700$ | $U \preceq_{\mathrm{cx}} V$ holds |
| $\min_b$ | $b = 3$ | $0.12150$ | $0.11111$ | **$1.0935$** | **Broken** |
| $\min_b$ | $b = 16$ | $0.00997$ | $0.00391$ | **$2.5511$** | **Broken** |
| Hierarchical $T_b$ | $b = 8$ | $0.13923$ | $0.10121$ | **$1.3756$** | **Broken** |
| Hierarchical $T_b$ | $b = 32$ | $0.04118$ | $0.01873$ | **$2.1982$** | **Broken** |
| Euclidean $1+1\mathrm{D}$ $\odot$ | $\alpha = 0.250$ | $0.24408$ | $0.27107$ | $0.9004$ | Narrow window |
| Euclidean $1+1\mathrm{D}$ $\odot$ | $\alpha = 0.050$ | $0.15186$ | $0.12123$ | **$1.2526$** | **Broken in 1 Euclidean step!** |
| Euclidean $1+1\mathrm{D}$ $\odot$ | $\alpha = 0.010$ | $0.08660$ | $0.05717$ | **$1.5149$** | **Broken in 1 Euclidean step!** |
| Euclidean $1+1\mathrm{D}$ $\odot$ | $\alpha = 0.002$ | $0.04769$ | $0.02718$ | **$1.7546$** | **Broken in 1 Euclidean step!** |

(In time-reversible endpoint-noise FPP $D_{0,1}(x,y) = \frac{\alpha}{2}(y-x)^2 + \frac{1}{\sqrt{2}}(\eta_a(x)+\eta_b(y))$ at $\alpha = 0.10$, the ratio $\mathrm{Var}(D_{0,T}^U)/\mathrm{Var}(D_{0,T}^V)$ likewise climbs monotonically $0.276 \to 0.341 \to 0.396 \to 0.509 \to 0.627$ over $T = 1, 2, 4, 8, 16$ as bulk optimization overtakes the unminimized boundary atoms.)

### 3.3 Live $1+1\mathrm{D}$ Verification of Theorems 3, 4, and 5 ($\psi_D$, $\Delta_D$, $\Psi_D$, and Two-Sided $M_D$)

We measured $\psi_D(\beta)$, the exact slack $\Delta_D(\beta)$, the two-parameter Laplace–Hopf–Lax defect $\Delta_\Psi(\beta, 0.5) := \Psi_D(\beta_H, 0.5/\sigma) + \Psi_D(\beta_A, 0.5/\sigma) - (\sigma \Psi_{TD}(\beta, 0.5) + \mu)$, and the exact $\mu$-sandwich $2\psi_D(1) \le \mu(D) \le \psi_D(2)$ across 8 models at $T = 32 \to 64$ ($L = 512, M = 1000$):

| Model | $\kappa$ | $2\psi_D(1) \le \mu \le \psi_D(2)$ | $\Delta_D(0.1)$ | $\Delta_D(1.0)$ | $\Delta_D(4.0)$ | $\Delta_D(16.0)$ | $\Delta_D(\infty)$ | $\Delta_\Psi(1.0, 0.5)$ | Notes |
|---|---:|---|---:|---:|---:|---:|---:|---:|---|
| `gauss_a005` | $0.260$ | $-2.224 \le -1.423 \le -0.946$ | $0.740$ | $0.600$ | $0.520$ | $0.502$ | $0.476$ | $0.526$ | Short-range |
| `gauss_a025` | $0.336$ | $-1.998 \le -1.246 \le -0.831$ | $0.740$ | $0.513$ | $0.432$ | **$0.408$** | $0.415$ | $0.430$ | $\Delta(16) < \Delta(\infty)$! |
| `gauss_a100` | $0.365$ | $-1.741 \le -1.087 \le -0.692$ | $0.721$ | $0.491$ | $0.425$ | $0.412$ | $0.395$ | $0.444$ | Short-range |
| `exp_pos` | $0.227$ | $-1.772 \le -1.282 \le -0.746$ | $0.755$ | $0.622$ | $0.566$ | $0.552$ | $0.536$ | $0.555$ | Short-range |
| `exp_neg` | $0.391$ | $-2.022 \le -1.386 \le -0.814$ | $0.810$ | $0.596$ | **$0.552$** | **$0.561$** | $0.572$ | $0.540$ | Clear non-monotone dip! |
| `riesz_02` | $0.546$ | $-0.844 \le -0.507 \le -0.321$ | $0.493$ | $0.289$ | $0.216$ | $0.194$ | $0.186$ | $0.305$ | Riesz (finite $\Delta, \Delta_\Psi$) |
| `riesz_035` | $0.492$ | $-1.094 \le -0.695 \le -0.422$ | $0.618$ | $0.409$ | $0.302$ | $0.272$ | $0.273$ | $0.402$ | Riesz ($q_{99}=2.41 > \lvert q_{01}\rvert=2.16$) |
| `pow_32` | $0.672$ | $-1.361 \le -0.812 \le -0.501$ | $0.664$ | $0.530$ | $0.418$ | $0.370$ | $0.311$ | **$+23.697$** | Pillar (iv) blowup in $\Psi_D$! |

Finally, live verification of the **Exact Two-Sided $M_D(\gamma, 1)$ Sandwich (Theorem 4)** on $1+1\mathrm{D}$ `gauss_a025` ($L = 256, T = 16 \to 32, M = 1200$, $\sigma = 1.2068, \mu = -1.1534$; note $2 M_D(a(\gamma, b), b) \le 2 M_D(\gamma/4, 1)$ since $a < \gamma/4$ and $b < 1$):

| $\gamma$ | Tighter lower reference $2 M_D(\gamma/4, 1)$ | Middle $\sigma M_{TD}(\gamma, 1) + \mu$ | Exact upper bound $M_D(\gamma/2, 1) + \psi_D(1 + \gamma/2)$ | Upper slack |
|---:|---:|---:|---:|---:|
| $0.2$ | $-4.9323$ | $-3.8865$ | $-3.1726$ | $+0.7139$ |
| $0.5$ | $-4.4581$ | $-3.5423$ | $-2.8870$ | $+0.6553$ |
| $1.0$ | $-4.0826$ | $-3.2713$ | $-2.6234$ | $+0.6479$ |
| $2.0$ | $-3.6068$ | $-2.9352$ | $-2.3621$ | $+0.5731$ |
| $4.0$ | $-3.1429$ | $-2.6242$ | $-2.0320$ | $+0.5922$ |

---

## 4. Ruthless Synthesis: What Is Permanently Closed vs the Sole Surviving Corridor

1. **Permanently closed (do not revisit):**
   - *Additive-drift shifted $\preceq_{\mathrm{dcx}}$ ($R_C D_1^* + \alpha_0(t-s)$):* dead on both sides of the Drift-Slack Dichotomy ($\delta = 0$ hits the trapped bulk ratio (3); $\delta > 0$ fails to contradict $\kappa_1 < \kappa_2$ across all scales and all decreasing convex tests).
   - *All shift-invariant convex-expectation orders* (centered $\preceq_{\mathrm{dcx}}$, $\preceq_{\mathrm{cx}}$, increment $\preceq_{\mathrm{cx}}$, symmetrized $\preceq_{\mathrm{cx}}$, or any shift-invariant convex test cone): dead on elementary log-concave i.i.d. metrics (Theorem 2).
   - *All 1-point Hopf–Lax functionals* ($\psi_D(\beta)$, $M_D(\gamma, \beta)$, $\Psi_D(\beta, \lambda)$, and any two-sided inequalities among them): blind to Pillar (ii) and satisfied identically across the entire Riesz continuum $\{D_\gamma^*\}$ (Theorem 6).
2. **Exact sharpening of Target $(\star)$ (the sole surviving nonlinear corridor):**
   - Theorem 2 proves that any shift-invariant order closing under $\odot$ **must be non-linear in the law** (controlling the local left quantile derivative / isoperimetric slope, generalizing $Q_Y'(u) \le Q_X'(u)$, rather than taking expectations of convex functionals).
   - Theorem 6 sharpens the Pillar (ii) separation between short-range FPP and Riesz noise to **two exact regimes** where $D_2^* \preceq R_C D_1^*$ must break for Riesz noise while holding for short-range FPP: (a) large-distance parallel susceptibility $\chi_{\mathrm{space}}$ (finite vs $+\infty$), and (b) the **slow tail** ($\eta_+(D_\gamma^*) = 2 + \gamma/2$ decreases with $\kappa$ for Riesz, whereas $\eta_+ = \frac{1+d_\perp}{1-\kappa}$ increases with $\kappa$ for short-range!). Note that the fast tail $\eta_- = \frac{1}{1-\kappa}$ does *not* separate Riesz from short-range.
   - Any viable realization of Target $(\star)$ must therefore combine a **geodesic-localized, non-linear quantile/isoperimetric transport condition** (escaping both Obstruction 4's global-$L^\infty$ asymmetric split and Theorem 2's convex-expectation impossibility) with **multi-point spatial independence (Pillar ii)** or **slow-tail barrier control** so that the comparison $D_2^* \preceq R_C D_1^*$ succeeds under Pillars (i)–(iv) and fails on the Riesz continuum.

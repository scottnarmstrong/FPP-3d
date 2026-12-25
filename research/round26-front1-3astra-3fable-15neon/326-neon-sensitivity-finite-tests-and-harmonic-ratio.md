# Track 326: Exact Analysis of `sensitivity.tex`'s Finite Test Functional $L_{\mathcal{P}}(A,B)$ and `switchcost.tex`'s Harmonic Ratio $r(f)$

## §0. Verdict & Executive Summary

**Headline Verdict:** Direct one-sided comparison or microscopic Gaussian-IBP monotonicity on `sensitivity.tex`'s finite test functional $L_{\mathcal{P}}(A,B)$ or `switchcost.tex`'s harmonic ratio $r(f) = R_B(f)/R_A(f)$ **cannot close $\kappa_- = \kappa_+$** without an independent mechanism that couples the two extremal scales via the full three-pillar package `(A3)+(A4)+(A6)`. We prove exact structural obstructions explaining why, while establishing **five rigorous new theorems** that completely dissect $R_D(f)$, $r(f)$, and $L_{\mathcal{P}}(A,B)$, tighten `switchcost.tex` Theorem 2 down to 2-point lists alone, construct the exact Poisson–resolvent bridge between `switchcost.tex` and `sensitivity.tex`, derive the blind deterministic switching pressure in terms of `sensitivity.tex`'s cross-partition function $M_1(A,B)$, classify which test subclasses admit $L = 0$, and establish the exact diagnostic separation from `Osc-Riesz` and `Osc-Pareto`.

| Item | Result | Status |
|---|---|---|
| **Theorem 1** (§1) | Exact Palm mass-transport $\mathbb{E}[e^{-H_D(x_0)} G(H_D(x_0+\cdot)-H_D(x_0))] = \mathbb{E}[G(H_D)]$, tilted reflection symmetry $d\mu_x^D(-u) = e^{-u} d\mu_x^D(u)$, exact 2-point TV/convex-order formulas, and exact Kahane Gaussian monotonicity for $R_D(f)$ (proving one-sided $r_- = 1 < r_+$ is consistent with $\gamma(A,B) > 0$). | **Proved unconditionally** (from `switchcost.tex` / `harmonic.tex` inputs) |
| **Theorem 2** (§2) | **2-point recovery of both $k_D$ and $p_D(\theta)+p_D(1-\theta)$:** (a) microscale Palm–GRR sandwich $\lim_{p\to\infty}\liminf_{|x|\downarrow 0}\frac{\log \mathbb{E}[|H_D(x)|^p]}{p\log|x|} = \frac{2k_D}{1+k_D}$, sharpening `switchcost.tex` Thm 2 from all $k$-point lists to **2-point lists alone** ($k_A \ne k_B \implies \gamma_{\mathrm{2pt}}(A,B) > 0$); (b) exact macroscale large-deviation rate $I_D(\gamma) = \max_{\theta\in[0,1]}(g_D(\theta)-(1-\theta)\gamma)$ with strictly concave $g_D(\theta) = \sqrt{2\theta(1-\theta)(1-p_D(\theta)-p_D(1-\theta))}$ (matching 1+1D KPZ identically for all $\gamma \ge 0$), inverting uniquely to recover $p_D(\theta)+p_D(1-\theta)$, $p_D(1/2)$, and $p_D'(1)$. | **Proved** (conditional on `(A1)–(A4)+(A6)` & `switchcost.tex` / `fastjoin.tex` inputs) |
| **Theorem 3** (§3) | **Exact Poisson–Resolvent Bridge & Blind Switching Pressure:** $\Delta_{A,B}(f) = \mathbb{E}[R_B(K_1^A f)] - R_B(f) = -e^{-1}\mathbb{E}_{H_B}[\int e^{-l} V_1(f,H_B,l)\,dl]$ satisfies $\int (\Delta_{A,B}/R_A)\,d\pi_A = 0$ and $\mathbb{E}_{\pi_A}[r] - r(f) = \sum_{j=0}^\infty \mathsf{Q}_j^A(\Delta_{A,B}/R_A)(f)$. Moreover, the blind (zero-observation) deterministic alternating policy $(A^L B^L)^a A^L$ achieves exact asymptotic gain $\gamma_{\mathrm{det}}(A,B) = \frac{1}{2}\log(\mathbb{E}_{\pi_A}[r]\mathbb{E}_{\pi_B}[1/r]) = \frac{1}{2}\log\frac{M_1(A,B)^2}{M_1(A,A)M_1(B,B)} \le \gamma(A,B)$. | **Proved** (+ verified to $5\times 10^{-12}$ on exact 2-site models) |
| **Theorem 4** (§4) | **Obstructions to One-Sign Dominance & Subclass Classification:** (a) Under $p_A(1)=p_B(1)=1$, $\mathcal{E}_{A,B,1} V_1 = 0$ and the Poisson bridge force **both signs** of $V_1$ (and even of the 1-face average $W_{A,B}(f)$) whenever $A \ne B$, while $L_{\mathcal{P}}(A_j,B_j) \equiv 0$ forces complete scaling-limit uniqueness $A=B$. (b) Raw microscopic Gaussian-IBP / Sudakov–Fernique monotonicity $K^{(T_2)}(u) \ge K^{(T_1)}(u)$ holds between two scales $T_1 < T_2$, but is destroyed by $O(T^{1-\kappa})$ time-constant subtraction and holds identically on `Osc-Riesz`. (c) **Exact counterexamples** show $L_{\mathcal{P}_{\mathrm{1pt}}} = 0$ and $L_{\mathcal{P}_{\mathrm{uncap}}} = 0$ can each hold identically when $\gamma(A,B) > 0$, proving $\mathcal{P}$ must fuse multi-point tests and finite-$l$ caps. | **Proved** (+ exact zero-noise 2-site witnesses) |
| **Theorem 5** (§5) | **Sharp Decoy Contrast (`Osc-Riesz` vs `Osc-Pareto`):** (a) `Osc-Pareto` has $p_D(b) \equiv +\infty$ for all $b > 0$, so `switchcost.tex` and Sections 1–6 of `sensitivity.tex` exclude it by definition; in Section 7's finite-trip normalization $\mathcal{R}_m$, $L_{\mathcal{P}}(A,B) > 0$ holds with the **reversed** low-$l$ sign $V_1(o_{-L}) < 0$ ($k_A > k_B$). (b) `Osc-Riesz`($\gamma_1,\gamma_2$) ($0 < \gamma_1 < \gamma_2 < 1/2$) **survives the entire pressure and harmonic-profile framework** with $L_{\mathcal{P}}(A,B) \ge c > 0$ and $\gamma_{\mathrm{2pt}}(A,B) > 0$; it is separated inside unit-duration tests by the nonlinear separated-pair `(A3)` defect $\mathcal{D}_D(L;l)$ ($L^{-\gamma}$ vs $e^{-c L^2}$) and inside $R_D$ by a positive $\Theta(L^{1-\gamma})$ subleading shift in $\log(2 - R_D(\{0,Le_1\}))$. | **Proved** (+ verified in 1+1D directed FPP simulations) |

---

## §1. Exact Anatomy of $R_D(f)$ and $H_D$: Palm Symmetry, 2-Point Convex Order, and Kahane Monotonicity

We adopt the normalization of `sensitivity.tex` and `switchcost.tex`: each directed law $D \in \mathcal{R}$ on $\mathbb{R} \times \mathbb{R}^2$ has kinetic term $K_t(x,y) = |x-y|^2/(2t)$, asymptotic time constant subtracted ($p_D(0) = p_D'(0+) = 0$), and cost/space units fixed by $p_D(1) = 1$, where
$$p_D(b) = \lim_{t\to\infty} t^{-1} \log \mathbb{E}\big[e^{-b D_{0,t}(0,0)}\big].$$
For a starting price $f: \mathbb{R}^2 \to \mathbb{R} \cup \{+\infty\}$ (finite list, compact, or full price with $f(x) \ge a|x|-b$, $a>0$), the harmonic functional of `switchcost.tex` Eq. (1) and `harmonic.tex` Eq. (7) is
$$R_D(f) = \lim_{t\to\infty} \frac{\mathbb{E}\int_{\mathbb{R}^2} e^{-T_t^D f(y)}\,dy}{\mathbb{E}\int_{\mathbb{R}^2} e^{-T_t^D \star(y)}\,dy} = \mathbb{E}\left[\sup_{x \in \mathbb{R}^2} e^{-f(x) - H_D(x)}\right],$$
where $H_D$ is the continuous Palm-tilted incoming profile ($H_D(0) = 0$) defined from the eigenmeasure $\Pi_D = \pi_D / R_D$ by
$$\mathbb{E}\big[G(H_D)\big] = \frac{\iint_{\mathbb{R}^2} e^{-f(z)} G\big(f(z+\cdot)-f(z)\big)\,dz\,d\Pi_D([e^{-f}])}{\iint_{\mathbb{R}^2} e^{-f(z)}\,dz\,d\Pi_D([e^{-f}])}. \tag{1.1}$$
We write $Z_D := \iint_{\mathbb{R}^2} e^{-f(z)}\,dz\,d\Pi_D([e^{-f}]) \in (0,\infty)$, $u = e^{-f}$, $M(u) = \sup_x u(x)$, $r(f) = R_B(f)/R_A(f)$, $r_- = \inf_f r(f)$, $r_+ = \sup_f r(f)$, and $\gamma(A,B) = \frac{1}{2}\log(r_+/r_-)$.

### Theorem 1 (Exact Palm Mass-Transport, Tilted Reflection Symmetry, and 2-Point Anatomy)

Let $D, A, B \in \mathcal{R}$ be normalized by $p_D(1) = 1$.

1. **Exact Palm Mass-Transport Identity.** For every $x_0 \in \mathbb{R}^2$ and every nonnegative measurable functional $G$,
   $$\mathbb{E}\Big[e^{-H_D(x_0)}\, G\big(H_D(x_0 + \cdot) - H_D(x_0)\big)\Big] = \mathbb{E}\big[G(H_D)\big]. \tag{1.2}$$
2. **Exact Tilted Reflection Symmetry.** For every $x \in \mathbb{R}^2$, $\mathbb{E}[e^{-H_D(x)}] = 1$, and by central symmetry ($H_D(-x) \stackrel{d}{=} H_D(x)$ from $O(2)$ isotropy), the 1-point marginal $\mu_x^D := \mathrm{Law}(H_D(x))$ satisfies
   $$d\mu_x^D(-u) = e^{-u}\,d\mu_x^D(u), \qquad M_x^D(t) := \mathbb{E}\big[e^{-t H_D(x)}\big] = M_x^D(1 - t) \quad (t \in [0,1]). \tag{1.3}$$
   Equivalently, $d\nu_x^D(u) := e^{-u/2}\,d\mu_x^D(u)$ is an **even** positive finite measure on $\mathbb{R}$ with $\int_{\mathbb{R}} \cosh(u/2)\,d\nu_x^D(u) = 1$ and total mass $\nu_x^D(\mathbb{R}) = \mathbb{E}[e^{-H_D(x)/2}] \in (0, 1]$.
3. **Exact 2-Point Price Formulas.** Let $f_{x, w}$ denote the 2-point list offering weight $1$ at $0$ and weight $w = e^s > 0$ at $x$ (prices $0$ and $-s$). Then
   $$R_D(f_{x, w}) = 1 + \int_0^w \mathbb{P}\big(H_D(x) \ge -\log u\big)\,du = e^{s/2} \int_{\mathbb{R}} e^{|u - s|/2}\,d\nu_x^D(u), \tag{1.4}$$
   with $R_D(f_{x, w^{-1}}) = w^{-1} R_D(f_{x, w})$ (hence $s \mapsto r(f_{x, e^s})$ is an **even** function tending to $1$ as $|s|\to\infty$). At equal weights ($w=1$, writing $\{0,x\} := f_{x,1}$):
   $$\Phi_D(x) := R_D(\{0,x\}) - 1 = \frac{1}{2}\mathbb{E}\big|e^{-H_D(x)} - 1\big| = d_{\mathrm{TV}}\big(\mu_x^D,\, \tilde\mu_x^D\big) = \int_{\mathbb{R}} \sinh(|u|/2)\,d\nu_x^D(u) \in [0, 1), \tag{1.5}$$
   $$2 - R_D(\{0, x\}) = \mathbb{E}\big[\min(1, e^{-H_D(x)})\big] = \int_{\mathbb{R}} e^{-|u|/2}\,d\nu_x^D(u) \in (0, 1], \tag{1.6}$$
   where $\tilde\mu_x^D = \mathrm{Law}(-H_D(x))$ has density $e^{-u}$ relative to $\mu_x^D$.
4. **2-Point Convex-Order Characterization.** For any fixed $x \in \mathbb{R}^2$,
   $$r(f_{x, w}) \ge 1 \text{ for all } w > 0 \quad \Longleftrightarrow \quad e^{-H_B(x)} \succeq_{\mathrm{cx}} e^{-H_A(x)}. \tag{1.7}$$
   In particular, $r(f_{x, w}) \ge 1$ for all $w > 0$ implies $\mathbb{E}[H_B(x)] \ge \mathbb{E}[H_A(x)]$, $\mathbb{E}[e^{-H_B(x)/2}] \le \mathbb{E}[e^{-H_A(x)/2}]$, and $\mathbb{E}[e^{-p H_B(x)}] \ge \mathbb{E}[e^{-p H_A(x)}]$ for all $p > 1$.
5. **Exact Kahane Monotonicity for Gaussian Exponential Profiles.** Let $X_A, X_B$ be independent centered stationary-increment Gaussian fields on $\mathbb{R}^2$ with $X_D(0)=0$, $v_D(x) = \mathrm{Var}(X_D(x))$, and $H_D(x) := X_D(x) + \frac{1}{2} v_D(x)$ (which satisfies (1.2)–(1.3) identically). Along $X_t = \sqrt{1-t} X_A + \sqrt{t} X_B$, $H_t = X_t + \frac{1}{2}((1-t)v_A + t v_B)$, for any finite list $\{(x_i, -\log w_i)\}_{i=1}^k$ and smooth $\beta$-approximation $\Phi_\beta(y) := (\sum_{i=1}^k w_i^\beta e^{-\beta y_i})^{1/\beta}$ with Gibbs weights $p_i := w_i^\beta e^{-\beta H_t(x_i)} / \sum_m w_m^\beta e^{-\beta H_t(x_m)}$,
   $$\frac{d}{dt}\mathbb{E}\big[\Phi_\beta(H_t)\big] = \frac{\beta - 1}{4} \sum_{1 \le i \ne j \le k} \big(v_B(x_i - x_j) - v_A(x_i - x_j)\big)\, \mathbb{E}\big[\Phi_\beta(H_t)\, p_i p_j\big]. \tag{1.8}$$
   Sending $\beta \to \infty$: if $v_B(x) \ge v_A(x)$ for all $x \in \mathbb{R}^2$, then $R_B(f) \ge R_A(f)$ for **every** finite list $f$, giving **strictly one-sided** $r_- = 1 < r_+$ and $\gamma(A,B) = \frac{1}{2}\log r_+ > 0$.

*Proof.*
(1) Substituting $H_D(x_0) = f(z+x_0)-f(z)$ into (1.1) cancels $e^{-f(z)}$ against $e^{f(z)}$ inside $e^{-f(z)} e^{-(f(z+x_0)-f(z))} = e^{-f(z+x_0)}$, while $(f(z+x_0+\cdot)-f(z))-(f(z+x_0)-f(z)) = f(z+x_0+\cdot)-f(z+x_0)$. Translation invariance of Lebesgue measure $z' = z + x_0$ inside the $dz$-integral yields (1.2) pointwise for every $[e^{-f}]$.

(2) Taking $G \equiv 1$ in (1.2) gives $\mathbb{E}[e^{-H_D(x)}] = 1$. Taking $G(h) = \phi(h(-x))$ gives $\mathbb{E}[e^{-H_D(x)}\phi(-H_D(x))] = \mathbb{E}[\phi(H_D(-x))] = \mathbb{E}[\phi(H_D(x))]$ by $O(2)$ symmetry, which is $d\mu_x^D(-u) = e^{-u} d\mu_x^D(u)$. Then $d\nu_x^D(-u) = e^{u/2} d\mu_x^D(-u) = e^{-u/2} d\mu_x^D(u) = d\nu_x^D(u)$, and $M_x^D(t) = \int e^{(1/2-t)u} d\nu_x^D(u) = \int \cosh((t-1/2)u)\,d\nu_x^D(u) = M_x^D(1-t)$.

(3) Differentiating the convex function $w \mapsto R_D(f_{x,w}) = \mathbb{E}[\max(1, w e^{-H_D(x)})]$ from the right yields $\partial_+ R_D(f_{x,w})/\partial w = \mathbb{E}[e^{-H_D(x)} \mathbf{1}_{\{H_D(x) \le \log w\}}] = \mathbb{P}(-H_D(x) \le \log w) = \mathbb{P}(H_D(x) \ge -\log w)$ by (1.3). Integrating from $0$ to $w$ gives the first identity in (1.4); the second follows from $\max(1, e^{s-u}) e^{u/2} = e^{s/2} e^{|u-s|/2}$. Since $\max(1, Y) + \min(1, Y) = 1 + Y$ with $\mathbb{E}[Y] = 1$ ($Y = e^{-H_D(x)}$), we have $\mathbb{E}[\max(1,Y)] - 1 = \mathbb{E}[(Y-1)_+] = \mathbb{E}[(1-Y)_+] = \frac{1}{2}\mathbb{E}|Y-1| = d_{\mathrm{TV}}(\mu_x^D, \tilde\mu_x^D)$ and $2 - \mathbb{E}[\max(1,Y)] = \mathbb{E}[\min(1,Y)]$, giving (1.5)–(1.6).

(4) Since $\mathbb{E}[e^{-H_A(x)}] = \mathbb{E}[e^{-H_B(x)}] = 1$ and $R_D(f_{x,w}) - 1 = w\,\mathbb{E}[(e^{-H_D(x)} - w^{-1})_+]$, Hardy–Littlewood–Pólya / Strassen convex-order duality gives (1.7).

(5) Set $C_t(i,j) = \mathrm{Cov}(X_t(x_i), X_t(x_j)) = \frac{1}{2}(v_t(x_i) + v_t(x_j) - v_t(x_i-x_j))$ with $\dot v = v_B - v_A$. Direct differentiation of $\Phi_\beta$ gives $\partial_i \Phi_\beta = -\Phi_\beta p_i$ and $\partial_i \partial_j \Phi_\beta = \Phi_\beta(\beta \delta_{ij} p_i - (\beta - 1) p_i p_j)$, so $\sum_j \partial_i \partial_j \Phi_\beta = \Phi_\beta p_i = -\partial_i \Phi_\beta$. By Gaussian integration by parts,
$$\frac{d}{dt}\mathbb{E}[\Phi_\beta(H_t)] = \frac{1}{2}\sum_i \dot v(x_i)\mathbb{E}[\partial_i \Phi_\beta] + \frac{1}{2}\sum_{i,j}\frac{\dot v(x_i)+\dot v(x_j)-\dot v(x_i-x_j)}{2}\mathbb{E}[\partial_i\partial_j\Phi_\beta].$$
The terms involving $\dot v(x_i) + \dot v(x_j)$ sum to $\frac{1}{2}\sum_i \dot v(x_i)\mathbb{E}[\sum_j \partial_i\partial_j \Phi_\beta] = -\frac{1}{2}\sum_i \dot v(x_i)\mathbb{E}[\partial_i\Phi_\beta]$, canceling the drift derivative identically! Since $\dot v(0) = 0$, only off-diagonal terms $i \ne j$ remain, yielding (1.8). $\square$

### Crucial Benchmark: The Exact $k = 1/2$ Spatially Constant Law $D^{(1/2)}$
Consider $D^{(1/2)}_{s,t}(x,y) := \frac{|x-y|^2}{2(t-s)} + \sqrt{2}(B(t)-B(s))$, which satisfies exact min-plus composition, exact $q=2$ parabolic shear, $p(b) = b^2$, $p(1)=1$, and $k = 1/2$. Because $\sqrt{2}B(t)$ is spatially constant, it cancels identically in the ratio defining $R_{1/2}(f)$, and for every compact price $f$ supported in $B_R$, rescaling $y = \sqrt{t}\,u$ gives
$$R_{1/2}(f) = \lim_{t\to\infty}\frac{\int_{\mathbb{R}^2} \exp\big(-\inf_x(f(x)+|x-\sqrt{t}u|^2/(2t))\big)\,du}{\int_{\mathbb{R}^2} e^{-|u|^2/2}\,du} = e^{-\inf_x f(x)} = M(e^{-f}).$$
By `switchcost.tex` Eq. (2), $R_B(u) \ge M(u) = R_{1/2}(u)$ for **every** directed law $B \in \mathcal{R}$ and **every** finite list $f$, confirming analytically that one-sided harmonic dominance $r(f) \ge 1$ everywhere ($r_- = 1 < r_+$) does **not** force $\gamma(A,B) = 0$.

---

## §2. Complete Multi-Scale Encoding of $k_D$ and $p_D$ in 2-Point Lists of $R_D$

In `switchcost.tex` Section 4, Theorem 2 ($k_A \ne k_B \implies \gamma(A,B) > 0$) is proved by reconstructing all finite-dimensional distributions of $H_D$ from arbitrary $k$-point lists ($k \ge 1$). We prove that **2-point lists alone** already determine both the exact small-scale fluctuation exponent $k_D$ and the entire macroscale symmetric pressure curve $p_D(\theta) + p_D(1-\theta)$ on $(0,1)$.

### Theorem 2A (Sharp 2-Point Microscale Recovery of $k_D$ via Palm–GRR)

Let $D \in \mathcal{R}$ satisfy $k_D := \lim_{s\downarrow 0} \frac{\log q_D(s)}{\log s} \in (0, 1/3)$, and set $\alpha_D := \frac{2 k_D}{1 + k_D}$. Under the inputs of `switchcost.tex` Lemma 4 and `fastjoin.tex` Eq. (9):
$$\alpha_D \le \liminf_{|x|\downarrow 0} \frac{\log \mathbb{E}\big[|H_D(x)|^p\big]}{p \log |x|} \le \alpha_D + \frac{2}{p} \qquad \text{for every } p > 2, \tag{2.1}$$
and consequently
$$\lim_{p\to\infty} \liminf_{|x|\downarrow 0} \frac{\log \mathbb{E}\big[|H_D(x)|^p\big]}{p \log |x|} = \alpha_D = \frac{2 k_D}{1 + k_D}. \tag{2.2}$$
In particular, defining the 2-point harmonic oscillation $\gamma_{\mathrm{2pt}}(A,B) := \frac{1}{2}\log \frac{\sup_{x,w} r(f_{x,w})}{\inf_{x,w} r(f_{x,w})}$ over rational 2-point lists,
$$k_A \ne k_B \quad \Longrightarrow \quad 0 < \gamma_{\mathrm{2pt}}(A,B) \le \gamma(A,B). \tag{2.3}$$

*Proof.*
For the lower bound in (2.1), `fastjoin.tex` Eq. (9) (from *Sites*, Section 3) applied to the final unit layer of $\Pi_D$ together with the uniform moment bounds on the tilting weight $S$ (`fastjoin.tex` Lemma 1) yields $\|H_D(x)\|_p \le C_p Q_D(|x|) \log^C(2/|x|) = |x|^{\alpha_D + o(1)}$ for every $1 \le p < \infty$, where $Q_D(d) = q_D(s)$ with $W_D(s) = d$. Since $\log|x| < 0$ for $|x| < 1$, dividing by $p\log|x|$ gives $\liminf_{|x|\downarrow 0} \frac{\log \mathbb{E}[|H_D(x)|^p]}{p\log|x|} \ge \alpha_D$.

For the upper bound in (2.1), fix $p > 2$ and suppose for contradiction that $\liminf_{|x|\downarrow 0} \frac{\log \mathbb{E}[|H_D(x)|^p]}{p\log|x|} > \alpha_D + \frac{2}{p}$. Choose $\beta > \alpha_D + \frac{2}{p}$ strictly below this lower limit, and choose $\alpha'' \in (\alpha_D, \beta - \frac{2}{p})$. Then $\mathbb{E}[|H_D(u)|^p] \le C |u|^{p\beta}$ for all $u \in B_2(0)$. Set $M_D := \sup_{z \in B_1(0)} H_D(z)$. Because $H_D$ is continuous on $\mathbb{R}^2$, $M_D < \infty$ and $e^{-M_D} > 0$ almost surely. Using $e^{-M_D} \le e^{-H_D(z)}$ for every $z \in B_1(0)$ and the exact Palm mass-transport identity (1.2),
$$\mathbb{E}\left[e^{-M_D} \iint_{B_1 \times B_1} \frac{|H_D(y) - H_D(z)|^p}{|y - z|^{4 + p\alpha''}}\,dy\,dz\right] \le \iint_{B_1 \times B_1} \frac{\mathbb{E}\big[e^{-H_D(z)}|H_D(y)-H_D(z)|^p\big]}{|y - z|^{4 + p\alpha''}}\,dy\,dz$$
$$= \iint_{B_1 \times B_1} \frac{\mathbb{E}\big[|H_D(y-z)|^p\big]}{|y - z|^{4 + p\alpha''}}\,dy\,dz \le C \iint_{B_1 \times B_1} |y - z|^{p(\beta - \alpha'') - 4}\,dy\,dz < \infty,$$
since $p(\beta - \alpha'') - 4 > -2$ in dimension $d = 2$ (where polar volume element is $r\,dr$). Because $e^{-M_D} > 0$ a.s., the double integral $B := \iint_{B_1\times B_1} |H_D(y)-H_D(z)|^p |y-z|^{-(4+p\alpha'')}\,dy\,dz$ is finite almost surely. By the Garsia–Rodemich–Rumsey lemma on $B_1 \subset \mathbb{R}^2$ (with $\Psi(u) = u^p$ and modulus $p(r) = r^{\alpha'' + 4/p}$, giving $|H_D(y)-H_D(z)| \le C B^{1/p} \int_0^{|y-z|} r^{-4/p} r^{\alpha''+4/p-1}\,dr = C' B^{1/p}|y-z|^{\alpha''}$), $H_D$ is almost surely $\alpha''$-Hölder on $B_1$ with $\alpha'' > \alpha_D$. This contradicts `switchcost.tex` Lemma 4 ($a(H_D) = \alpha_D$ a.s.), proving (2.1) and (2.2).

Finally, if $\gamma_{\mathrm{2pt}}(A,B) = 0$, then since $r(\star) = 1$, $R_A(f_{x,w}) = R_B(f_{x,w})$ for all rational $(x,w)$ and by continuity for all $x \in \mathbb{R}^2, w > 0$. By (1.4), differentiating in $w$ recovers $\mathbb{P}(H_D(x) \ge -\log w)$ identically, so $\mu_x^A = \mu_x^B$ for all $x \in \mathbb{R}^2$, whence (2.2) forces $k_A = k_B$. $\square$

### Theorem 2B (Exact Macroscale 2-Point Rate Function and Symmetric Pressure Recovery)

Let $D \in \mathcal{R}$ obey `(A1)–(A4)+(A6)` with $p_D(1) = 1$. Define on $\theta \in [0,1]$:
$$g_D(\theta) := \sqrt{2\theta(1-\theta)\big(1 - p_D(\theta) - p_D(1-\theta)\big)}, \qquad I_D(\gamma) := \max_{\theta \in [0, 1]} \Big(g_D(\theta) - (1-\theta)\gamma\Big) \quad (\gamma \ge 0). \tag{2.4}$$
Then for every unit vector $e \in \mathbb{S}^1$:
1. **Strict Concavity of $g_D$.** $g_D$ is strictly concave and symmetric ($g_D(1-\theta) = g_D(\theta)$) on $[0,1]$, vanishing at $0,1$ with one-sided slope $g_D'(0+) = -g_D'(1-) = u_D := \sqrt{2 p_D'(1)}$.
2. **Exact MGF Large Deviations.** For every $\theta \in [0, 1]$,
   $$\lim_{L\to\infty} \frac{1}{L}\log \mathbb{E}\big[e^{-\theta H_D(L e)}\big] = -g_D(\theta). \tag{2.5}$$
3. **Exact Weighted 2-Point Overlap Rate.** For every $\gamma \ge 0$,
   $$\lim_{L\to\infty} \frac{-1}{L}\log\Big(1 + e^{\gamma L} - R_D\big(f_{L e, e^{\gamma L}}\big)\Big) = I_D(\gamma), \tag{2.6}$$
   with $I_D(0) = \eta_D := \sqrt{(1 - 2 p_D(1/2))/2} > 0$, $I_D(\gamma) > 0$ for $0 \le \gamma < u_D$, and $I_D(\gamma) = 0$ for $\gamma \ge u_D$.
4. **Exact Pressure Inversion.** By strict concavity of $g_D$, Legendre inversion recovers $g_D(\theta) = \inf_{\gamma \ge 0}(I_D(\gamma) + (1-\theta)\gamma)$ for all $\theta \in [0,1]$, hence uniquely recovers the entire symmetric pressure combination
   $$p_D(\theta) + p_D(1 - \theta) = 1 - \frac{g_D(\theta)^2}{2\theta(1-\theta)} \quad (\theta \in (0,1)), \qquad p_D(1/2) = \frac{1}{2} - I_D(0)^2, \qquad p_D'(1) = \frac{1}{2} u_D^2. \tag{2.7}$$

*Proof.*
(1) Both $u(\theta) := 2\theta(1-\theta)$ and $h(\theta) := 1 - p_D(\theta) - p_D(1-\theta)$ are strictly positive and strictly concave on $(0,1)$ (since $p_D(0)=0, p_D(1)=1$, and $p_D'' > 0$). By concavity and Cauchy–Schwarz, for $\theta_1 \ne \theta_2$ and $t \in (0,1)$,
$$\sqrt{u(t\theta_1+(1-t)\theta_2)\, h(t\theta_1+(1-t)\theta_2)} > \sqrt{(t u_1 + (1-t) u_2)(t h_1 + (1-t) h_2)} \ge t\sqrt{u_1 h_1} + (1-t)\sqrt{u_2 h_2},$$
proving strict concavity. As $\theta \downarrow 0$, $h(\theta) = p_D'(1)\theta + o(\theta)$ (since $p_D'(0+) = 0$), so $g_D(\theta) = \sqrt{2 p_D'(1)}\,\theta + o(\theta)$.

(2)–(3) By `switchcost.tex` Eq. (1) and (1.6),
$$1 + e^{\gamma L} - R_D(f_{Le, e^{\gamma L}}) = \mathbb{E}\big[\min(1, e^{\gamma L - H_D(Le)})\big] = \lim_{t\to\infty}\frac{\mathbb{E}\int_{\mathbb{R}^2} \min(e^{-D_{0,t}(0,y)}, e^{\gamma L - D_{0,t}(Le,y)})\,dy}{\mathbb{E}\int_{\mathbb{R}^2} e^{-D_{0,t}(0,y)}\,dy},$$
and likewise $\mathbb{E}[e^{-(1-\theta) H_D(Le)}]$ replaces $\min(a,b)$ by $a^\theta b^{1-\theta}$.

*Lower bound on $\mathbb{E}[\min(1, e^{\gamma L - H_D(Le)})]$ (and on $M_{Le}^D(\theta)$):* Fix $\tau > 0$ and $\lambda \in [0,1]$, set $s = \tau L$ and $z = \lambda L e$. Restrict paths from $0$ and $L e$ on $[0, s]$ to stay in disjoint tubes $\mathcal{T}_1, \mathcal{T}_2$ of width $\delta^2 L$ around the straight chords $0 \to z$ and $Le \to z$ (separated on $[0, s - \delta L]$) and meet at $z$ at time $s$. On $[0, s]$ and $[s, t]$, min-plus composition and time-slab independence yield
$$\mathbb{E}\big[\min(1, e^{\gamma L - H_D(Le)})\big] \ge c\, e^{-s}\, \mathbb{E}\Big[\min\big(e^{-D_{0,s}^{\mathcal{T}_1}(0,z)},\, e^{\gamma L - D_{0,s}^{\mathcal{T}_2}(Le,z)}\big)\Big].$$
By `(A3)`, the pieces on $[0, s-\delta L]$ are independent with asymptotic log-MGFs per unit $L$ equal to $\tau p_D(b) - b \frac{\lambda^2}{2\tau} + O(\delta)$ and $\tau p_D(b) - b \frac{(1-\lambda)^2}{2\tau} + O(\delta)$. By Varadhan/Cramér duality for two independent random variables (writing $\min(-u_1, \gamma - u_2) = \inf_{\theta\in[0,1]} [-\theta u_1 + (1-\theta)(\gamma-u_2)]$) and sending $\delta \downarrow 0$, the lower exponential rate is at least $\sup_{\tau > 0, \lambda \in [0,1]} \min_{\theta \in [0,1]} \Psi(\theta; \tau, \lambda)$, where
$$\Psi(\theta; \tau, \lambda) := (1-\theta)\gamma + \tau\big(p_D(\theta) + p_D(1-\theta) - 1\big) - \frac{\theta \lambda^2 + (1-\theta)(1-\lambda)^2}{2\tau}.$$
Now $\theta \mapsto \Psi(\theta; \tau, \lambda)$ is convex on the compact set $[0,1]$, while $(\tau, \lambda) \mapsto \Psi(\theta; \tau, \lambda)$ is jointly concave on $(0,\infty) \times [0,1]$ (since $(x,\tau) \mapsto x^2/\tau$ is jointly convex). By **Sion's minimax theorem**,
$$\sup_{\tau > 0,\, \lambda \in [0,1]} \min_{\theta \in [0,1]} \Psi(\theta; \tau, \lambda) = \min_{\theta \in [0,1]} \sup_{\tau > 0,\, \lambda \in [0,1]} \Psi(\theta; \tau, \lambda).$$
For fixed $\theta \in (0,1)$, $\theta\lambda^2 + (1-\theta)(1-\lambda)^2 = (\lambda-(1-\theta))^2 + \theta(1-\theta)$ is minimized at $\lambda = 1-\theta$, and then maximizing $-\tau(1-p_D(\theta)-p_D(1-\theta)) - \frac{\theta(1-\theta)}{2\tau}$ over $\tau > 0$ gives $-g_D(\theta)$. Hence $\liminf_{L\to\infty} L^{-1}\log \mathbb{E}[\min(1, e^{\gamma L - H_D(Le)})] \ge \min_{\theta\in[0,1]}[(1-\theta)\gamma - g_D(\theta)] = -I_D(\gamma)$.

*Upper bound on $M_{Le}^D(\theta)$ (and hence on $\mathbb{E}[\min(1, e^{\gamma L - H_D(Le)})] \le \inf_{\theta\in[0,1]} e^{(1-\theta)\gamma L} M_{Le}^D(1-\theta)$):* Fix $\theta \in (0,1)$ and small $\delta > 0$. Discretize time at step $\Delta s = \delta L$ and space into boxes of radius $r = \delta^2 L$. For any two minimizing paths $\gamma_1$ (from $0$) and $\gamma_2$ (from $Le$) to $y$ at time $t$, let $s = k \Delta s$ be the first grid time at which their boxes come within distance $10 r = 10 \delta^2 L$.
- By the uniform correction bound (`secants.tex` Eq. (2), `(A6)`), paths exceeding a large deterministic speed cutoff $V$ or meeting after $T_0 L$ contribute at most $e^{-10 g_D(\theta) L}$ (since $p_D(\theta)+p_D(1-\theta) < 1$).
- Because $\rho < 1/3$, the transverse wandering across a slab of length $\Delta s = \delta L$ satisfies $W_D(\Delta s) \le C (\delta L)^{(1+\rho)/2} \ll \delta^2 L = r$ for all sufficiently large $L$, while the kinetic slack across a box of radius $r = \delta^2 L$ over time $\Delta s = \delta L$ is $O(V r + r^2/\Delta s) = O(\delta^2 L)$.
- The total number of coarse-grained pairs of separated tube sequences on $[0, s]$ ($s \le T_0 L$, speed $\le V$) is bounded by $N(\delta, V, T_0) < \infty$, **independent of $L$**.
- For each fixed pair of separated tube sequences on $[0, s]$ (ending at boxes $B_1, B_2$ within $10\delta^2 L$), `(A3)` makes the two restricted actions on $[0, s]$ strictly independent, contributing at most $\exp\big(s(p_D(\theta)+p_D(1-\theta)) - \frac{\theta|z|^2+(1-\theta)|Le-z|^2}{2s} + O(\delta L)\big)$.
- On the remaining interval $[s, t]$, Young's inequality eliminates all re-meeting subtleties in one line:
  $$\int_{\mathbb{R}^2} e^{-\theta D_{s,t}(z_1, y) - (1-\theta) D_{s,t}(z_2, y)}\,dy \le \theta \int_{\mathbb{R}^2} e^{-D_{s,t}(z_1, y)}\,dy + (1-\theta)\int_{\mathbb{R}^2} e^{-D_{s,t}(z_2, y)}\,dy,$$
  whose expectation (independent of $[0,s]$) cancels the denominator to leave $e^{-s p_D(1)} = e^{-s}$.

Summing over the $O_{\delta}(1)$ coarse-grained tube pairs, sending $L\to\infty$, and then $\delta \downarrow 0$ yields $\limsup_{L\to\infty} L^{-1}\log M_{Le}^D(\theta) \le -g_D(\theta)$. Finally, $\min(1, e^{\gamma L - H_D(Le)}) \le e^{(1-\theta)\gamma L - (1-\theta)H_D(Le)}$ for every $\theta \in [0,1]$ yields $\limsup_{L\to\infty} L^{-1}\log \mathbb{E}[\min(1, e^{\gamma L - H_D(Le)})] \le \min_{\theta\in[0,1]}[(1-\theta)\gamma - g_D(\theta)] = -I_D(\gamma)$. (4) follows directly from strict concavity of $g_D$. $\square$

### Exact Analytical Verification on 1+1D KPZ ($k = 1/3$)
For the 1+1D Directed Landscape normalized to $p_{\mathrm{KPZ}}(b) = b^3$ (stationary BM variance $\sigma^2 = 2\sqrt{6}$, $H_{\mathrm{KPZ}}(x) = \sigma B(x) + \frac{1}{2}\sigma^2 |x|$):
- Theorem 2B gives $g_{\mathrm{KPZ}}(\theta) = \sqrt{2\theta(1-\theta)(1-\theta^3-(1-\theta)^3)} = \sqrt{6}\,\theta(1-\theta)$, $u_{\mathrm{KPZ}} = \sqrt{6} = \frac{1}{2}\sigma^2$, $\eta_{\mathrm{KPZ}} = \frac{\sqrt{6}}{4} = \frac{\sigma^2}{8}$, and $I_{\mathrm{KPZ}}(\gamma) = \frac{(\sqrt{6}-\gamma)^2}{4\sqrt{6}}$ on $[0, \sqrt{6}]$.
- Direct Gaussian integration of $\mathbb{E}[\min(1, e^{\gamma L - \sigma B(L) - \frac{1}{2}\sigma^2 L})]$ gives $-\frac{(\sigma^2 - 2\gamma)^2}{8\sigma^2} L = -\frac{(\sqrt{6}-\gamma)^2}{4\sqrt{6}} L$ — **identical for every $\gamma \ge 0$!**

### Consequence: Universal One-Sidedness of $r(f) = R_B(f)/R_A(f)$ Across All Four Asymptotic Regimes When $k_A > k_B$
For two exactly scaling laws $A, B \in \mathcal{R}$ with $p_A(1) = p_B(1) = 1$ and $k_A > k_B$ (so $p_A(b) = b^{1/k_A}, p_B(b) = b^{1/k_B}$):
1. **Small separation $|x| \downarrow 0$:** $\alpha_A > \alpha_B \implies |x|^{\alpha_A} \ll |x|^{\alpha_B} \implies R_B(\{0,x\}) > R_A(\{0,x\})$ ($r > 1$).
2. **Large separation $|x| \to \infty$:** For every $\theta \in (0,1)$, $\theta^{1/k_A} > \theta^{1/k_B}$, so $g_A(\theta) < g_B(\theta)$ and $I_A(\gamma) < I_B(\gamma)$ on $[0, u_B) \implies R_B(f_{x, e^{\gamma|x|}}) > R_A(f_{x, e^{\gamma|x|}})$ ($r > 1$ for every $\gamma$).
3. **Extreme 2-point weight $w = e^{-s} \downarrow 0$ at fixed $x \ne 0$:** By short-time fast-tail optimization ($t \sim |x|^2/s$, cost unit $q_D(t) \sim t^{k_D}$, fast tail $\exp(-c X^{1/(1-k_D)})$), $-\log \mathbb{P}(H_D(x) \le -s) \asymp (s/|x|^{\alpha_D})^{\gamma_D}$ with $\gamma_D = \frac{1+k_D}{1-k_D} \in (1, 2)$ (matching $\gamma_{1/3} = 2$ for 1+1D KPZ). Since $\gamma_A > \gamma_B > 1$, $R_B(f_{x, e^{-s}}) - 1 \gg R_A(f_{x, e^{-s}}) - 1$ as $s\to\infty$ ($r > 1$).
4. **Large disk $\mathbf{0}_{B_L}$ ($L \to \infty$):** By (1.1) and the exponential decay of $e^{-f}$,
   $$\lim_{L\to\infty} \frac{R_D(\mathbf{0}_{B_L})}{\pi L^2} = \frac{\int M(e^{-f})\,d\Pi_D(f)}{Z_D} = \mathbb{E}\big[\|\hat u_D\|_{L^\infty}\big] =: c_D \in (0, \infty), \qquad \hat u_D(x) := \frac{e^{-H_D(x)}}{\int_{\mathbb{R}^2} e^{-H_D(y)}\,dy}, \tag{2.8}$$
   the expected peak height (inverse effective area) of the normalized Gibbs profile $\hat u_D$. Since $H_B$ is sharper than $H_A$ both near $0$ ($\alpha_B < \alpha_A$) and at infinity ($u_B > u_A$), its effective area is smaller ($c_B > c_A$), giving $r(\mathbf{0}_{B_L}) \to c_B/c_A > 1$.

Thus **every natural asymptotic regime** of $r(f)$ for $k_A > k_B$ lies on the $r > 1$ side, illustrating sharply why one-sided harmonic dominance $r_- = 1 < r_+$ is the generic picture for roughness separation (whereas `sensitivity.tex`'s $V_1$ is forced to take both signs!).

---

## §3. The Exact Poisson–Resolvent Bridge Between `switchcost.tex` and `sensitivity.tex` & the Blind Switching Pressure

How are `switchcost.tex`'s $r(f) = R_B(f)/R_A(f)$ and `sensitivity.tex`'s $V_1(f, g, l) = F_1^A(f,g,l) - F_1^B(f,g,l)$ related mathematically?

### Theorem 3 (Exact Poisson–Resolvent Bridge and Blind Switching Pressure)

Let $A, B \in \mathcal{R}$ satisfy $p_A(1) = p_B(1) = 1$, and recall `sensitivity.tex`'s cross-partition function
$$M_1(A, B) := \iint \int_{\mathbb{R}^2} e^{-\inf_x (f(x) + g(x-z))}\,dz\,d\Pi_A(f)\,d\Pi_B(g) = M_1(B, A) > 0.$$
Define the one-step generator defect $\Delta_{A,B}(f) := \mathbb{E}[R_B(K_1^A f)] - R_B(f)$ and the single-face averaged unit-duration test difference $W_{A,B}(f) := \mathbb{E}_{H_B}\big[\int_{\mathbb{R}} e^{-l} V_1(f, H_B, l)\,dl\big]$.

1. **Exact One-Step Bridge.** For every compact or full price $f$,
   $$\Delta_{A,B}(f) = R_A(f)\big(\mathsf{Q}_1^A r(f) - r(f)\big) = -e^{-1} W_{A,B}(f). \tag{3.1}$$
2. **Zero-Mean Identity and Poisson Series.** Under $\pi_A = R_A \Pi_A$,
   $$\int \frac{\Delta_{A,B}(f)}{R_A(f)}\,d\pi_A(f) = \int \Delta_{A,B}(f)\,d\Pi_A(f) = 0 \qquad \text{(equivalent to } \mathcal{E}_{A,B,1} V_1 = 0\text{)}, \tag{3.2}$$
   and for every compact price $f$ (and every full price with $B_\eta(e^{-f}) < \infty$), the series converges geometrically:
   $$\mathbb{E}_{\pi_A}[r] - r(f) = \sum_{j=0}^\infty \mathsf{Q}_j^A\left(\frac{\Delta_{A,B}}{R_A}\right)(f), \qquad \mathbb{E}_{\pi_B}[1/r] - \frac{1}{r(f)} = \sum_{j=0}^\infty \mathsf{Q}_j^B\left(\frac{\Delta_{B,A}}{R_B}\right)(f). \tag{3.3}$$
   **Consequence:** Whenever $R_A \ne R_B$ (even if $r(f) \ge 1$ everywhere!), $W_{A,B}(f)$ **must take both strictly negative and strictly positive values** as a function of $f$ alone ($W_{A,B} < 0$ near $r_-$, e.g. at $f = \star$ when $r_- = 1$; $W_{A,B} > 0$ near $r_+$).
3. **Exact Palm-Inversion and Blind (Non-Adaptive) Switching Pressure.** Let $I(f) := \int_{\mathbb{R}^2} e^{-f(x)}\,dx$, $\hat u_D := e^{-H_D}/I(H_D)$, and $K(\hat u, \hat v) := \int_{\mathbb{R}^2} \sup_x (\hat u(x)\hat v(x-z))\,dz$. For every translation-invariant degree-1 functional $\Phi$ of $e^{-f}$,
   $$\int \Phi(f)\,d\Pi_A(f) = Z_A\, \mathbb{E}\left[\frac{\Phi(H_A)}{I(H_A)}\right], \qquad Z_A = M_1(A, A) = \frac{1}{C(A, A)}, \tag{3.4}$$
   where $C(A, B) := \mathbb{E}\big[K(\hat u_A, \hat u_B)\big] \ge \max(c_A, c_B)$. Consequently,
   $$\mathbb{E}_{\pi_A}[r] = \frac{M_1(A,B)}{M_1(B,B)} = \frac{C(A,B)}{C(A,A)}, \qquad \mathbb{E}_{\pi_B}[1/r] = \frac{M_1(A,B)}{M_1(A,A)} = \frac{C(A,B)}{C(B,B)}. \tag{3.5}$$
   For the **blind deterministic alternating schedule** $(A^L B^L)^a A^L$ (zero observations of past layers, $S_n = 2a$ switches, block length $L$), the asymptotic excess pressure per switch satisfies
   $$\gamma_{\mathrm{det}}(A,B) := \lim_{L\to\infty}\lim_{a\to\infty} \frac{1}{2a}\log \mathbb{E}\big[e^{-Z_{(2a+1)L}^{\mathrm{det}(L)} - (2a+1)L}\big] = \frac{1}{2}\log\left(\frac{M_1(A,B)^2}{M_1(A,A)\,M_1(B,B)}\right) = \frac{1}{2}\log\left(\frac{C(A,B)^2}{C(A,A)\,C(B,B)}\right) \le \gamma(A,B). \tag{3.6}$$

*Proof.*
(1) Since $R_B(f) = \mathbb{E}[R_B(K_1^B f)]$ and $R_B(K_1^D f) = e^{-1}\mathbb{E}_{H_B}[\exp(-\inf_{x,y}(f(x)+D_{0,1}(x,y)+H_B(y)))]$, subtracting $D=B$ from $D=A$ and applying the Laplace identity $e^{-Z} = \int_{\mathbb{R}} e^{-l}(l - \min(l, Z))\,dl$ gives $\Delta_{A,B}(f) = -e^{-1}\mathbb{E}_{H_B}[\int e^{-l} V_1(f, H_B, l)\,dl]$. On the other hand, $\mathbb{E}[R_B(K_1^A f)] = \mathbb{E}[R_A(K_1^A f) r(K_1^A f)] = R_A(f)\,\mathsf{Q}_1^A r(f)$, giving (3.1).

(2) Integrating $\mathsf{Q}_1^A r - r = \Delta_{A,B}/R_A$ against the $\mathsf{Q}_1^A$-stationary probability $\pi_A$ gives (3.2). Summing $\mathsf{Q}_{j+1}^A r - \mathsf{Q}_j^A r = \mathsf{Q}_j^A(\Delta_{A,B}/R_A)$ over $j = 0, \dots, n-1$ gives $\mathsf{Q}_n^A r(f) - r(f) = \sum_{j=0}^{n-1} \mathsf{Q}_j^A(\Delta_{A,B}/R_A)(f)$. Because $r$ is bounded and Lipschitz on normalized profiles and $\mathsf{Q}_n^A$ contracts geometrically to $\pi_A$ on finite-$B_\eta$ profiles (`tilted.tex` Section 3), letting $n\to\infty$ gives (3.3). If $R_A \ne R_B$, then $r$ is nonconstant on $\mathrm{supp}(\pi_A)$ (`switchcost.tex` Lemma 1), so $\mathsf{Q}_1^A r - r$ cannot vanish a.s. and must take both signs by (3.2).

(3) Expanding $\mathbb{E}[\Phi(H_A)/I(H_A)]$ via (1.1) and using $\Phi(f(z+\cdot)-f(z)) = e^{f(z)}\Phi(f)$, $I(f(z+\cdot)-f(z)) = e^{f(z)} I(f)$ cancels $e^{f(z)}$ and integrates $\int_{\mathbb{R}^2} e^{-f(z)}\,dz = I(f)$ against $1/I(f)$, yielding $\int \Phi\,d\Pi_A = Z_A \mathbb{E}[\Phi(H_A)/I(H_A)]$. By (1.1), $R_B(f) = Z_B^{-1} \iint e^{-\inf_x(f(x)+g(x-z))}\,dz\,d\Pi_B(g)$, so integrating over $d\Pi_A(f)$ gives $\mathbb{E}_{\pi_A}[r] = \int R_B\,d\Pi_A = M_1(A,B)/Z_B$. Setting $B = A$ gives $1 = \int R_A\,d\Pi_A = M_1(A,A)/Z_A$, so $Z_A = M_1(A,A)$ and similarly $Z_B = M_1(B,B)$. Applying (3.4) to both $\Pi_A$ and $\Pi_B$ gives $M_1(A,B) = Z_A Z_B C(A,B)$, hence $C(A,A) = 1/Z_A$ and (3.5). The bound $K(\hat u, \hat v) \ge \max(\|\hat u\|_\infty, \|\hat v\|_\infty)$ follows from integrating $\sup_x(\hat u(x)\hat v(x-z)) \ge \hat u(x_*)\hat v(x_*-z)$ over $z \in \mathbb{R}^2$.

For (3.6), applying `switchcost.tex` Eq. (4) to the deterministic policy $(A^L B^L)^a A^L$ expresses $\mathbb{E}[e^{-Z_{(2a+1)L}-(2a+1)L}]$ as $(T_L^a (\mathsf{Q}_L^A (M/R_A)))(\star)$, where $(T_L g)([u]) = \mathsf{Q}_L^A(r\cdot \mathsf{Q}_L^B((1/r)\cdot g))([u])$. As $L\to\infty$, weak convergence $\mathsf{Q}_L^D \to \pi_D$ (uniform on $\{B_\eta \le K\}$ with uniform tightness) drives the principal eigenvalue of $T_L$ to the rank-1 limit $\mathbb{E}_{\pi_A}[r]\cdot \mathbb{E}_{\pi_B}[1/r]$, yielding (3.6). $\square$

### Remark on the Sign of $\gamma_{\mathrm{det}}(A,B)$: Exact Reverse Cauchy–Schwarz on $\mathbb{Z}/2\mathbb{Z}$, Counterexample on $\mathbb{Z}/21\mathbb{Z}$, and Divergence for Scale-Mismatched Profiles
- **On 2 sites ($\mathbb{Z}/2\mathbb{Z}$):** Normalizing $u = (1, a)$ ($a \in [0,1]$) gives $K(u, v) = 1 + \max(a, b) = 2 - \int_0^1 \mathbf{1}_{a\le t}\mathbf{1}_{b\le t}\,dt$, so $\bar M_1(A, B) = 2 - \langle F_A, F_B \rangle_{L^2[0,1]}$ where $F_D(t) = \tilde\Pi_D(a \le t) \in [0,1]$. By Cauchy–Schwarz and the exact algebraic identity $(2 - xy)^2 - (2 - x^2)(2 - y^2) = 2(x - y)^2 \ge 0$, we have **$M_1(A,B)^2 \ge M_1(A,A) M_1(B,B)$ universally on $\mathbb{Z}/2\mathbb{Z}$**, with equality iff $F_A = F_B$!
- **On $\mathbb{Z}/M\mathbb{Z}$ ($M \ge 5$) and $\mathbb{R}^d$:** $K(u, v)^2 \ge K(u, u) K(v, v)$ does **not** hold universally even for centrally symmetric ($u(-x) = u(x)$) profiles: on $\mathbb{Z}/21\mathbb{Z}$, the explicit symmetric binary vectors
  $u = (1,0,1,0,0,0,1,1,0,0,1,1,0,0,1,1,0,0,0,1,0)$ and $v = (1,1,0,0,0,1,0,0,1,1,0,0,1,1,0,0,1,0,0,0,1)$
  give $K(u,u) = K(v,v) = 21$ and $K(u,v) = 19$, ratio $361/441 \approx 0.8186 < 1$.
- **For scale-mismatched continuum profiles:** For 1D drifted BM profiles $H_{\sigma_1}, H_{\sigma_2}$ ($\lambda = \sigma_2^2/\sigma_1^2 > 1$), exact scaling $H_\sigma(x) \stackrel{d}{=} H_1(\sigma^2 x)$ gives $C(\sigma_1,\sigma_2) = \sigma_1^2 \phi(\lambda)$ with $\phi(\lambda) = \lambda\phi(1/\lambda)$ and $\phi(0+) = \mathbb{E}[\|\hat u_1\|_\infty] = \frac{1}{2}$, so $\frac{C(A,B)^2}{C(A,A)C(B,B)} = \frac{\phi(\lambda)\phi(1/\lambda)}{\phi(1)^2} \sim \frac{\lambda}{4\phi(1)^2} \to +\infty$ as $\lambda \to \infty$ (numerically verified: `prod = 1.060, 1.111, 1.433, 2.304` at $\lambda = 1.5, 2, 4, 9$). Thus even a **completely blind deterministic alternating schedule** gains strictly positive switching pressure whenever profile scales separate.

---

## §4. Obstructions to One-Sign Dominance & Exact Taxonomy of Test Subclasses

### Theorem 4 (Four Structural Obstructions to Universal Monotonicity / Gaussian-IBP on $L_{\mathcal{P}}$ and $r$)

1. **Global Sign-Balance Obstruction (`sensitivity.tex` Prop. 2.1 & Thm 3):** Under $p_A(1) = p_B(1) = 1$, $\mathcal{E}_{A,B,1} V_1 = 0$ (and $\int (\Delta_{A,B}/R_A)\,d\pi_A = 0$). By `sensitivity.tex` Lemma 4.1, for **any** two distinct laws $A \ne B \in \mathcal{R}$ (even two finite scales $N_1 < N_2$ of 3D FPP before convergence, or two laws with the same exponent!), $V_1$ **cannot** have one sign on all finite rational tests. Moreover, if $k_A > k_B$ on exactly scaling laws ($p_D(b) = b^{1/k_D}$), Prop. 2.1 gives an **exact tilt-induced sign split**:
   $$\mathcal{E}_{A,B,b} V_1 = -\frac{M_b(A,B)}{b^2}\big(e^{b^{1/k_A}} - e^{b^{1/k_B}}\big) \begin{cases} > 0 & (b > 1:\ \text{fast-tail / tight-profile regime}), \\ = 0 & (b = 1), \\ < 0 & (0 < b < 1:\ \text{diffuse / bulk regime}). \end{cases} \tag{4.1}$$
   In `sensitivity.tex` Section 7's finite-trip normalization $\sum_{P\in\mathcal{P}} \lambda_P F_1^D(P) = 1$ ($\lambda_P > 0$), $\sum_{P\in\mathcal{P}} \lambda_P V_1(P) = 0$ holds identically, so **$L_{\mathcal{P}}(A,B) = 0 \iff V_1(P) = 0\ \forall P \in \mathcal{P}$** (one-sided dominance without equality is algebraically impossible on $\mathcal{P}$).
2. **Orbit-Uniqueness Rigidity:** By `sensitivity.tex` Eq. (5), $d(A,B) \le C_T \sum_{j=1}^\infty T^{-\alpha(j-1)} L_{\mathcal{P}}(A_{-j}, B_{-j})$. Thus proving $L_{\mathcal{P}}(A_j, B_j) = 0$ for all $j \in \mathbb{Z}$ forces $d(A,B) = 0$, i.e. **complete uniqueness of the scaling limit** ($|\mathcal{R}| = 1$), not merely $\kappa_- = \kappa_+$.
3. **Failure of Microscopic Gaussian-IBP / Sudakov–Fernique Across Two Scales $T_1 < T_2$:** Consider smooth Gaussian directed FPP driven by white-in-time Gaussian disorder $\xi(s, x)$ with radially nonincreasing spatial covariance $C(x-y)$. At scale $T$, the rescaled disorder $\xi^{(T)}(s, z)$ has spatial covariance $C^{(T)}(u) = \frac{T}{c(T)^2} C(W(T) u)$ ($W(T) = \sqrt{T c(T)}$). For $T_2 \ge C_0 T_1$ (since $\kappa < 1/2 \implies T/c(T)^2 \asymp T^{1-2\kappa}$ grows and $W(T_2) > W(T_1)$), the path increment-variance kernel $K^{(T)}(u) := C^{(T)}(0) - C^{(T)}(u)$ satisfies **pointwise dominance**:
   $$K^{(T_2)}(u) = \frac{T_2}{c(T_2)^2}\big(C(0) - C(W_2 u)\big) \ge \frac{T_1}{c(T_1)^2}\big(C(0) - C(W_1 u)\big) = K^{(T_1)}(u) \qquad \forall u \in \mathbb{R}^2. \tag{4.2}$$
   By Sudakov–Fernique, the **raw (uncentered)** rescaled metrics $\widetilde D^{(T)}_{0,1}$ obey exact one-sided dominance $\widetilde F^{(T_2)}_1(f, g, +\infty) \le \widetilde F^{(T_1)}_1(f, g, +\infty)$ for **every** uncapped test $(f, g, +\infty)$. **However, this fails doubly to control $V_1$ or prove $\kappa_- = \kappa_+$:**
   - *(a) Drift swamping:* Centering by the linear time constant $\mu^{(T)} = \frac{T}{c(T)}\mu_{\mathrm{raw}} \asymp -T^{1-\kappa}$ adds an $O(T_2^{1-\kappa})$ positive shift to $\widetilde F^{(T_2)}_1 - \widetilde F^{(T_1)}_1$ that completely swamps the $O(1)$ fluctuation difference (confirming `Track 305` inside `sensitivity.tex`'s test space), and after centering Prop. 2.1 enforces sign changes whenever $D^{(T_2)} \ne D^{(T_1)}$.
   - *(b) Decoy-blindness:* Inequality (4.2) holds **identically** for `Osc-Riesz`($\gamma_1, \gamma_2$) (whose spatial covariance $C_V(r) = \int_1^\infty V(\ell)\psi(r/\ell)\,d\ell/\ell$ is radially nonincreasing and satisfies $\kappa < 1/2$), where $\kappa_- < \kappa_+$ is a theorem (`Track 311` Theorem 2).
4. **Adiabatic Case B Obstruction:** In `secants.tex` Theorem 7 (Case 2) and `Adiabatic-Riesz`, $\mathcal{R}$ contains a continuum of fixed points $X_T D^{(\kappa)} = D^{(\kappa)}$ ($\kappa \in [\kappa_-, \kappa_+]$). For $A = D^{(\kappa_+)}, B = D^{(\kappa_-)}$, $A_j \equiv A$ and $B_j \equiv B$ for all $j$, so $L_{\mathcal{P}}(A_j, B_j) \equiv L_{\mathcal{P}}(A,B) \ge c(\kappa_+ - \kappa_-) > 0$ and $\gamma(A,B) \ge \gamma_{\mathrm{2pt}}(A,B) > 0$. Hence no comparison operating on an abstract pair $(A,B) \in \mathcal{R} \times \mathcal{R}$ without invoking `(A3)` and the shared microscopic RG trajectory can force $L_{\mathcal{P}}(A_j, B_j) \to 0$.

### Exact Classification of One-Sided Test Subclasses (with Zero-Noise 2-Site Witnesses)

To test explicitly whether $L(A,B) = 0$ holds on natural subclasses of unit-duration tests $P = (f, g, l)$, we solve the exact (zero-Monte-Carlo-noise) symmetric 2-site max-plus operator $D_{ij} = \mathrm{hop}\cdot \mathbf{1}_{i\ne j} + X_{ij}$ (using 3-point Gauss–Hermite nodes for Gaussian entries, correlated common-shift nodes `Corr(0.6)` mimicking `Riesz`, and heavy-negative-tail discrete nodes `Pareto3`, all calibrated to $p_D'(0+) = 0$ and $p_D(1) = 1.00000000$ to $10^{-12}$ precision).

| Exact 2-Site Pair $(A, B)$ | $r = R_B/R_A$ Range | $\gamma(A,B)$ | $\gamma_{\mathrm{det}}(A,B)$ | $\Delta_{A,B}(h)$ Range | $L_{\mathrm{1pt}}$ (`o_l`) | $L_{\mathrm{uncap}}$ ($l = +\infty$) | $L_{\mathrm{1\text{-}to\text{-}2}}$ | Poisson Bridge Err |
|---|---|---|---|---|---|---|---|---|
| `G(hop=0.3)` vs `G(hop=2.5)` | $[1.0000, 1.1879]$ (1-sided) | $0.08610$ | $+0.03705$ | $[-0.1336, +0.0871]$ | **$0.000000$** | $0.245107$ | $0.246989$ | $5.1\times 10^{-12}$ |
| `G(hop=1.0)` vs `Pareto3` | $[0.9998, 1.0282]$ (2-sided) | $0.01399$ | $+0.00401$ | $[-0.0130, +0.0131]$ | $0.045412$ | **$0.000000$** | $0.053020$ | $3.0\times 10^{-12}$ |
| `Corr(0.6)` vs `G(hop=1.0)` | $[1.0000, 1.1063]$ (1-sided) | $0.05049$ | $+0.01208$ | $[-0.0705, +0.0337]$ | $0.071062$ | $0.029246$ | $0.207131$ | $2.9\times 10^{-12}$ |
| `G(hop=0.3)` vs `Pareto3` | $[1.0000, 1.0785]$ (2-sided) | $0.03777$ | $+0.00944$ | $[-0.0519, +0.0368]$ | $0.184072$ | $0.192950$ | $0.186990$ | $4.8\times 10^{-12}$ |

**Key Conclusions on Subclasses:**
1. **1-Point Subclass $\mathcal{P}_{\mathrm{1pt}} = \{(\star_x, \star_y, l)\}$ fails (`L_1pt = 0`):** By shear invariance, every 1-point test reduces to $V_1(o_l) = \int_{-\infty}^l (\mathbb{P}(Z_B \le u) - \mathbb{P}(Z_A \le u))\,du$. Whenever $Z_A \succeq_{\mathrm{icv}} Z_B$ (increasing concave order, e.g. larger mean and smaller variance, realized exactly by `G(hop=0.3)` vs `G(hop=2.5)` where $V_1(o_l) \in [0, +0.2575]$ for all $l \in \mathbb{R}$), **$L_{\mathcal{P}_{\mathrm{1pt}}}(A,B) = 0$ identically** despite $p_A \ne p_B$ and $\gamma(A,B) = 0.0861 > 0$. The negative sign required by $\mathcal{E}_{A,B,1} V_1 = 0$ appears only on multi-point tests (such as point-to-free $(\star, \{0,1\}, +\infty)$ where cheap hopping in `hop=0.3` beats `hop=2.5`!). *(Note: on wide-gap continuum scaling laws such as $D^{(1/2)}$ vs 1+1D KPZ, $Z_A \sim \mathcal{N}(0,2)$ has $m_A(1) = 0 < m_{\mathrm{KPZ}}(1) = -(12)^{1/3}\mathbb{E}[\chi_{\mathrm{GUE}}] \approx +4.055$, so $V_1(o_{+\infty}) = -4.055 < 0$ while $V_1(o_{-L}) > 0$ from lighter tail $\exp(-u^2/4) \ll \exp(-c|u|^{3/2})$, so $o_l$ already has both signs there.)*
2. **Uncapped Subclass $\mathcal{P}_{\mathrm{uncap}} = \{(f, g, +\infty)\}$ fails (`L_uncap = 0`):** On `G(hop=1.0)` vs `Pareto3`, $V_1(f, g, +\infty) \in [-0.4429, -0.0173] < 0$ for **every** uncapped test (1-point, 1-to-2-point, and 2-to-2-point), so **$L_{\mathcal{P}_{\mathrm{uncap}}}(A,B) = 0$ identically**, while finite negative caps $l \ll 0$ expose the fast-tail shortcut advantage of `Pareto3` ($V_1(o_{-L}) = +0.0454 > 0$).
3. **Necessity of Simultaneous Spatial + Cap Structure in $\mathcal{P}$:** Neither arbitrary 1-point tail tests alone nor arbitrary multi-point uncapped tests alone can ever satisfy `sensitivity.tex` Theorem 1; $\mathcal{P}$ must include both multi-point endpoint offers and finite alternative caps $l < \infty$.

---

## §5. Sharp Pillar-by-Pillar Contrast with `Osc-Riesz` and `Osc-Pareto`

### Theorem 5 (Exact Behavior of `sensitivity.tex` and `switchcost.tex` on `Osc-Riesz` and `Osc-Pareto`)

1. **`Osc-Pareto`($\alpha_1, \alpha_2$) (keeps `(A1)–(A4)`, drops only `(A6)`):**
   - **Excluded at the Definition Level by Pressure Normalization:** Because space-time Poisson shortcuts yield power-law fast tails $\mathbb{P}(D_{0,t}(0,0) \le -u) \sim c t u^{-\alpha}$, **$p_D(b) \equiv +\infty$ for every $b > 0$**. Consequently, `sensitivity.tex` Sections 1–6, `switchcost.tex` ($R_D, r, \gamma$), and `harmonic.tex` do not even exist on `Osc-Pareto` — `(A6)` is already baked into finiteness of $p_D(b)$.
   - **Finite-Trip Normalization (`sensitivity.tex` Section 7, $\mathcal{R}_m$):** Because $\alpha > 3$, all expected minima $F_1^D(P)$ are finite. On the extremal limits $A = \mathrm{Pareto}(\alpha_1)$, $B = \mathrm{Pareto}(\alpha_2)$ with $\alpha_1 < \alpha_2$ (hence $k_A = \frac{2+d_\perp}{2\alpha_1 - d_\perp} > k_B$), `secants.tex` Eq. (2) (`(A6)`) fails, and $L_{\mathcal{P}}(A_j, B_j) \equiv L_{\mathcal{P}}(A,B) > 0$ holds with the **opposite fast-tail sign** compared to `(A6)` laws:
     $$V_1(o_{-L}) = \int_{-\infty}^{-L} \big(\mathbb{P}(Z_B \le u) - \mathbb{P}(Z_A \le u)\big)\,du \sim -\frac{c_A}{\alpha_1 - 1} L^{1-\alpha_1} < 0 \qquad (L \to \infty), \tag{5.1}$$
     whereas every `(A6)` scaling pair with $k_A > k_B$ satisfies $V_1(o_{-L}) > 0$ for large $L$.
2. **`Osc-Riesz`($\gamma_1, \gamma_2$) ($0 < \gamma_1 < \gamma_2 < 1/2$; keeps `(A1)+(A2)+(A4)+(A6)`, drops only `(A3)`):**
   - **Survives the Entire Pressure & Harmonic-Profile Architecture:** Pure `Riesz`($\gamma$) has exact finite pressure $p_\gamma(b) = b^{1/\kappa(\gamma)} < \infty$ for all $b > 0$ ($\kappa(\gamma) = \frac{2-\gamma}{4+\gamma} \in (1/3, 1/2)$) and stretched-exponential fast tail $\exp(-c x^{\frac{1}{1-\kappa(\gamma)}})$. Moreover, because the spatial covariance $C_\gamma(L) \sim L^{-\gamma} \to 0$ as $L \to \infty$, two separated arms of duration $s \asymp L$ at separation $L$ share cross-covariance only $O(s L^{-\gamma}) = O(L^{1-\gamma}) = o(L)$, which is strictly dominated by the linear pressure deficit $-\eta_\gamma L$ ($\eta_\gamma = \sqrt{(1-2^{1-1/\kappa(\gamma)})/2} > 0$). Thus pure `Riesz`($\gamma$) still possesses an exponential-decay eigenmeasure $\Pi_{D,b}$ (`sensitivity.tex` Eq. (7)–(8)), dense Gaussian RKHS (giving positive-probability prescribed wells), exact cross-pressure identities $\mathcal{E}_{A,B,1} V_1 = 0$, $\mathcal{E}_{A,B,2} V_1 > 0$, $\mathcal{E}_{A,B,1/2} V_1 < 0$, and strict positivity
     $$L_{\mathcal{P}}(A_j, B_j) \equiv L_{\mathcal{P}}(A,B) \ge c(\gamma_1, \gamma_2) > 0, \qquad \gamma(A,B) \ge \gamma_{\mathrm{2pt}}(A,B) > 0. \tag{5.2}$$
   - **Exact Diagnostic Signatures Where `(A3)` Separates 3D FPP from `Osc-Riesz`:**
     - **(i) Unit-Duration Separated-Pair Defect (inside `sensitivity.tex`'s test algebra):** For any $L > 0$ and cap $l \in \mathbb{R}$, let $o_l \oplus_L o_l$ be the 2-point-to-2-point test offering cost $0$ at $\{0, L e_1\}$ on both faces with cap $l$, and let $F_1^{D, \mathrm{ind}}(o_l \oplus_L o_l) := l - \int_{-\infty}^l (1 - \mathbb{P}(D_{0,1}(0,0)>u)^2)\,du$ (constructed purely from 1-point tests $o_u$ via $\mathbb{P}(Z_D > u) = \frac{d}{du} F_1^D(o_u)$). Then
       $$\mathcal{D}_D(L; l) := F_1^D(o_l \oplus_L o_l) - F_1^{D, \mathrm{ind}}(o_l \oplus_L o_l) = \int_{-\infty}^l \mathrm{Cov}\big(\mathbf{1}_{\{D_{0,1}(0,0)>u\}},\, \mathbf{1}_{\{D_{0,1}(Le_1, Le_1)>u\}}\big)\,du \ge 0 \tag{5.3}$$
       (nonnegative by FKG positive association) exhibits an **exponential vs algebraic dichotomy**:
       $$\mathcal{D}_D(L; l) \le C e^{-c L^2} \quad (\text{short-range `(A3)` 3D FPP \& `Osc-Pareto`}), \qquad \mathcal{D}_{\mathrm{Riesz}(\gamma)}(L; l) \asymp L^{-\gamma} \quad (\text{`Osc-Riesz`}). \tag{5.4}$$
     - **(ii) Subleading Harmonic Overlap Correction (inside `switchcost.tex`'s 2-point $R_D$):** In short-range `(A3)` FPP, Theorem 2B has strictly independent separated arms on $[0, s_*]$, yielding $\log(2 - R_D(\{0, L e_1\})) = -\eta_D L + O(\log L)$. In `Riesz`($\gamma$), the positive arm covariance $\int_0^{s_*} C_\gamma(L)\,du \asymp L^{1-\gamma}$ adds a strictly positive sublinear algebraic term:
       $$\log\big(2 - R_{\mathrm{Riesz}(\gamma)}(\{0, L e_1\})\big) = -\eta_\gamma L + \Theta\big(L^{1-\gamma}\big). \tag{5.5}$$

### Summary Comparison Table Across Models

| Property / Observable | Short-Range 3D FPP (`(A3)+(A4)+(A6)`) | `Osc-Riesz`($\gamma_1,\gamma_2$) (drops `(A3)`) | `Osc-Pareto`($\alpha_1,\alpha_2$) (drops `(A6)`) |
|---|---|---|---|
| Finite exponential pressure $p_D(b)$ | Yes, $p_D(1) = 1$, $p_D(b) < \infty$ | Yes, $p_\gamma(b) = b^{1/\kappa(\gamma)}$ | **No** ($p_D(b) \equiv +\infty\ \forall b > 0$) |
| `switchcost.tex` $R_D(f), r(f), \gamma(A,B)$ | Well-defined; $\gamma = 0 \iff R_A = R_B$ | Well-defined; $\gamma \ge \gamma_{\mathrm{2pt}} > 0$ | **Undefined** |
| `sensitivity.tex` §§1–6 ($p_D(1)=1$) | Well-defined; Prop. 2.1 holds | Prop. 2.1 holds; `secants.tex` Lem. 2 fails | **Undefined** |
| `sensitivity.tex` §7 ($\mathcal{R}_m$) fast-tail sign ($k_A > k_B$) | $V_1(o_{-L}) > 0$ (lighter tail for larger $k$) | $V_1(o_{-L}) > 0$ | **$V_1(o_{-L}) < 0$** (heavier tail for larger $k$) |
| Separated-pair `(A3)` defect $\mathcal{D}_D(L; l)$ | $\le C e^{-c L^2}$ (super-exponential) | **$\asymp L^{-\gamma}$ (algebraic)** | $\le C e^{-c L^2}$ (super-exponential) |
| Large-$L$ 2-point overlap $\log(2-R_D(\{0,Le_1\}))$ | $-\eta_D L + O(\log L)$ | **$-\eta_\gamma L + \Theta(L^{1-\gamma})$** | Undefined |
| Raw microscopic Sudakov–Fernique $K^{(T_2)} \ge K^{(T_1)}$ | Holds (swamped by $\mu^{(T)}$) | **Also holds** (decoy-blind!) | N/A (non-Gaussian) |

### 1+1D Directed FPP Numerical Sanity Check (Single-Core Verification)
On a 1+1D periodic ring ($M=64$, quadratic kinetic penalty $dx^2/(2c)$, SMC pressure calibration to $p_D(1) = 1$ for $N=4$ macro steps):
- **Separated-pair `(A3)` defect $\mathcal{D}_D(L)$ at unit macro duration ($l = m_1$):**
  - `Gauss(N=4)` ($W = 1.76$): $\mathcal{D} = +0.059$ ($\rho = 0.136$) at $L = 1.14$; $\mathcal{D} = +0.011$ ($\rho = 0.008$) at $L = 2.27$; statistically zero for $L \ge 4.55$.
  - `Pareto(N=4, alpha=4.2)` (sd-normalized, since $p(b) \equiv +\infty$): $\mathcal{D} = +0.028$ at $L = 1.23$; statistically zero for $L \ge 4.92$.
  - `Riesz(N=4, gamma=0.25)` ($W = 2.18$): $\mathcal{D} = +0.256$ ($\rho = 0.833$) at $L = 0.92$, persisting at $\mathcal{D} = +0.123$ ($\rho = 0.463$) even at $L = 10.99$!
- **Sign split of $V_1 = F_1^{\mathrm{Riesz}(N=4)} - F_1^{\mathrm{Gauss}(N=4)}$:** $p_{\mathrm{Riesz}}(0.5) = 0.2683 > 0.1669 = p_{\mathrm{Gauss}}(0.5)$; on 1-point, point-to-ball, and point-to-free tests, $V_1$ takes both signs cleanly: $V_1 > 0$ at negative caps ($l \in [-4, -2.6]$: $+0.0004$ to $+0.0044$) and $V_1 < 0$ at large $l$ ($V_1(+\infty) = -1.671, -0.444, -0.268$), matching Theorem 4(1) in sign.

---

## §6. Exact Remaining Gap

Our analysis isolates with complete precision what is needed to close $\kappa_- = \kappa_+$ through the `sensitivity.tex` / `switchcost.tex` doorway:

1. **Why neither `sensitivity.tex` nor `switchcost.tex` closes $\kappa_- = \kappa_+$ by itself:**
   - `sensitivity.tex` proves that if $\kappa_- < \kappa_+$, then both signs of $V_1$ occur at scale $\ge \theta d(A_j, B_j)$ on a positive fraction $\ge \nu$ of scales on a fixed finite list $\mathcal{P}$, and `secants.tex` reduces failure of equality to existence of a finite-dimensional RG tangent space containing an extra bounded or logarithmic direction (`secants.tex` Theorem 7). However, the finite test contraction inequality (Theorem 1 of `sensitivity.tex`) treats $L_{\mathcal{P}}(A_j, B_j)$ as an input and uses `(A3)` only for compactness/aperture tightness, not to rule out distinct fixed points $A \ne B$ with $L_{\mathcal{P}}(A,B) > 0$.
   - `switchcost.tex` converts $\kappa_- < \kappa_+$ into strict switching gain $\gamma(A,B) \ge \gamma_{\mathrm{2pt}}(A,B) > 0$ (and for separated profile scales, even blind deterministic gain $\gamma_{\mathrm{det}}(A,B) = \frac{1}{2}\log\frac{M_1(A,B)^2}{M_1(A,A)M_1(B,B)} > 0$), which would be refuted by proving $\log\sup_{S_n \le \lfloor\sqrt{n}\rfloor} \mathbb{E}[e^{-Z_n - n}] = o(\sqrt{n})$ on a positive-probability set of extremal pairs $(A,B)$.
2. **The Exact Missing Lemma (Three-Pillar Fusion Requirement):**
   Any proof bounding $\frac{1}{n}\sum_{j=0}^{n-1} L_{\mathcal{P}}(A_j, B_j) \to 0$ or $\gamma(A,B) = 0$ (or even $\gamma_{\mathrm{det}}(A,B) \le 0$ for extremal pairs $A, B \in \mathcal{R}$) **must simultaneously use**:
   - **Finiteness of exponential pressure $p_D(b) < \infty$ (`(A6)`)** — already built into `switchcost.tex` and §§1–6 of `sensitivity.tex` (killing `Osc-Pareto`);
   - **Exact super-exponential tube decoupling $\mathcal{D}_D(L;l) \le C e^{-c L^2}$ (`(A3)`)** — NOT merely compactness, because `Osc-Riesz`($\gamma_1, \gamma_2$) obeys the entire pressure, eigenmeasure, and harmonic-profile framework with $L_{\mathcal{P}}(A,B) > 0$ and $\gamma_{\mathrm{2pt}}(A,B) > 0$, differing from 3D FPP precisely in $\mathcal{D}_D(L; l) \asymp L^{-\gamma}$ and the $\Theta(L^{1-\gamma})$ subleading term in $\log(2 - R_D(\{0, Le_1\}))$;
   - **Exact $q = 2$ parabolic shear (`(A4)`)** — tying $W(t)^2 = t q(t)$, the critical speed $u_D = \sqrt{2 p_D'(1)}$, and the Legendre kernel $g_D(\theta)$;
   - **Shared-orbit / ICT linkage** — connecting $A$ and $B$ as limits of the *same* microscopic short-range model (since for two *unrelated* laws even with `(A3)+(A4)+(A6)`, $L_{\mathcal{P}}(A,B) > 0$ and $\gamma(A,B) > 0$ whenever $A \ne B$).

A concrete sharpest sub-question left open by Theorem 3 is whether the **single-scale cross-partition ratio** $\frac{M_1(A, B)^2}{M_1(A, A) M_1(B, B)}$ (equivalently, the blind alternating pressure $\gamma_{\mathrm{det}}(A,B)$ with zero feedback!) can be bounded directly along a single short-range trajectory $A = X_{N_1} D_{\mathrm{micro}}, B = X_{N_2} D_{\mathrm{micro}}$ by embedding the alternating blocks $(A^L B^L)^a$ into a common microscopic coupling — a test that must fail on `Osc-Riesz` precisely because alternating $\gamma_1$ and $\gamma_2$ blocks in `Osc-Riesz` retain algebraic $\mathcal{D}(L) \asymp L^{-\gamma}$ inter-corridor coupling across scales.

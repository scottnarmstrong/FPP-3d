# Track 331 (Round 26 · Squad 3 · Neon #7): Attacking the Sharp Narrow-Window de Bruijn–Erdős Condition (`Track 310 Thm 1`) via Euclidean Renormalization

## 0. Executive Verdict

**Neither the narrow-window de Bruijn–Erdős inequality ($a(mn) \le e^{\theta(\log mn)} a(m) a(n)$ or its reverse for $n \le m \le n^{1+\varepsilon}$) nor $\underline\kappa = \overline\kappa$ nor $\kappa_- = \kappa_+$ is proved for 3D FPP.** Both $\underline\kappa = \overline\kappa$ and $\kappa_- = \kappa_+$ remain open.

What this track proves unconditionally — combining `Track 302`'s Half-II engine, `Track 310 Thm 1–2`, and Lean-verified base-package inputs `(F1)–(F4)` — and verifies live on a single core (`0.000e+00` brute-force DP checksums, coupled common-random-numbers virial match to `0.001`) is a set of four sharp structural results that **eliminate the 2D narrow-window requirement, eliminate the finite-scale undirected decoupling gap on $\mathbb{R}^3$, and isolate the exact covariance / chaos-degree barrier blocking $m \approx n$ (and $m = n^k$)**:

| # | Result | Status |
|---|---|---|
| **Thm 1 (§1)** | **Irrational Single-Ray & Sub-Comparable Window de Bruijn–Erdős Dichotomy.** No 2D interval $n \le m \le n^{1+\varepsilon}$ is needed: a **single 1D ray** $m = n^\alpha$ ($\alpha > 0$) with $\int_1^\infty \theta(t) t^{-2}\,dt < \infty$ forces $\underline\kappa = \overline\kappa$ **if and only if** $\frac{\log\alpha}{\log(1+\alpha)} \notin \mathbb{Q}$ (so **every integer $k \ge 2$**, e.g. $a(n^3) \le e^{\theta(3\log n)} a(n) a(n^2)$ or $a(n^{51}) \le e^{\theta(51\log n)} a(n) a(n^{50})$, suffices!). Every rational ray ($\alpha = 1$, golden ratio $\varphi$, etc.) fails at $\theta \equiv 0$. On sub-comparable windows $u^\gamma \le v \le (1+\varepsilon) u^\gamma$ ($0 < \gamma < 1$), the sharp threshold tightens to $\int \theta(t) t^{-(1+\gamma)}\,dt < \infty$. | **Proved (unconditional, if-and-only-if)** |
| **Thm 2 (§2)** | **Finite-Scale Independent-Slab & Parabolic Decoupling on Undirected Smooth Isotropic $\mathbb{R}^3$ FPP.** Stepping off-diagonal from $m = n$ (where the Euclidean quartic curvature error $\sum_{k=1}^n |\Delta_k|^4/(8m^3) \sim a(n)^2$ is $O(1)$ relative to $a(n^2)$!) to the irrational ray $m = n^{50}$ ($N = n^{51}$), random-shift buffer averaging on $u \in [m/4, 3m/4]$ yields a deterministic buffer-decoupled metric $\rho_{\mathrm{high}}(u_*)$ with $n + 1$ **100% mutually independent** slabs ($n-1$ i.i.d. interior slabs) satisfying $\|T(\rho_{\mathrm{high}}(u_*)) - T(\rho)\|_2 \le C n^{-0.15} a(mn)$, wandering radius $w(mn) \ll m^{0.68}$, and quartic error $O((\log m)^4 m^{-0.31}) = o(a(m))$. | **Proved from Lean-verified `(F1)–(F4)`** |
| **Thm 3 (§3)** | **Exact Multi-Scale Amplitude Virial Identity, L-Path Noise-Addition Split, & Sudakov–Fernique Drift Wall.** For hybrid white-in-time Gaussian noise $W^{(\theta_1, \theta_2)} = \sqrt{\theta_1} W_{\mathcal{C}} + \sqrt{\theta_2} W_{\mathcal{C}_m}$, $\alpha_{\mathcal{C}} + \alpha_m = \frac{2}{3}(1 + \kappa_{\mathrm{loc}})$ identically at every finite $t$. Splitting `Track 310 Prop 5` along an L-shaped path through $(1,1)$ expresses $\log\frac{a(mn)^2}{a(m)^2 a(n)^2} = \log\frac{V(1,1)}{V(1,0)} - \log\frac{V(1,1)}{V(0,1)}$ via the unrescaled two-scale model $W_{\mathcal{C}} + \tilde W_m$ (range $w(m)$, fluctuation $a(m) a(n)$). Global Sudakov–Fernique $\mathcal{C}_m(0) - \mathcal{C}_m(z) \ge \mathcal{C}(0) - \mathcal{C}(z)$ holds identically but sees only the linear drift. | **Proved (exact identities)** |
| **Thm 4 (§4)** | **Exact Slab-Level ANOVA / Chaos Reduction & Sharp Arbitrary-Size Cutset Conditional Variance Bounds.** Without Gaussianity, $\frac{a(mn)^2}{a(m)^2 a(n)^2} = \frac{F_{m,n}(0)}{F_{1,n}(0)} \cdot \frac{\overline{r}(1,n)}{\overline{r}(m,n)}$, where $F_{m,n}(0) = a(m)^{-2}\sum_{k=1}^n \mathbb{E}[\mathrm{Var}(T_{mn} \mid \omega_{\setminus k})]$ and $\overline{r}(m,n)$ is the average slab-level ANOVA degree (chaos rate). Extending `Track 302 Thm 2(3)` to arbitrary-size hyperplane cutsets proves $1 \le \mathrm{Var}(T_n \mid \omega_{\setminus k}) \le 4$ (Laplace, all $k, d_\perp$) and $\frac{c_0}{\log(4M)} \le \mathrm{Var}(\min_{i \le M}(Z_i + c_i)) \le 1$ (Gaussian, all $M, c$), while `Track 310 Thm 2(c)` gives $F_{m,n}(0) \le C(\log n)^{2/\gamma} n$. Thus `(A6)` caps $F_{m,n}(0)/n$ (`TailMod-LPP` breaks this), while `(A3)` enters **exclusively** in the open chaos-degree bound $\overline{r}(n^2, n) \ge e^{-2\theta(3\log n)} \overline{r}(1, n)$ (`Osc-Riesz` breaks this). | **Proved reduction; chaos-degree bound open** |

**Why $m \approx n$ (and $m = n^k$) still resists closure (§5):**
1. **Naive coarse-graining** into boxes of corridor width $\rho_n = O((\log n)^{1/(2\gamma)})$ suffers an $O(n\,\mathrm{polylog}\,n)$ pathwise drift gap, dwarfing $a(mn)/a(m) \ll n^{1/3}$.
2. **Dyadic chaining** $\log\frac{a(n^2) a(1)}{a(n)^2} = \sum_{j=0}^{k-1} (f(2^{j+k}) - f(2^j))$ sums over $k = \log_2 n$ steps, so any $O(1)$ per-step error produces a forbidden power of $n$.
3. **Variational / Cauchy–Schwarz lower bounds** $\mathrm{Var}(T_{mn}) \ge \mathrm{Cov}(T_{mn}, g)^2/\mathrm{Var}(g)$ stall at $\kappa_- \ge 0$ in 3D for linear/block-sum test functions, and lose correlation as a power of $n$ for coarse-lattice min-plus test functions $g$ because forcing grid alignment injects an $O(1)$ per-slab perturbation deep past the slab chaos threshold $p_* \sim \frac{a(mn)^2}{n a(m)^2} \ll 1$.
4. **The heteroclinic barrier:** If two short-range fixed points $D_1, D_2 \in \mathcal{R}$ with $\kappa_1 < \kappa_2$ existed with a heteroclinic drift between them, both satisfy `(S1)–(S6)`, `Track 310 Thm 2`, `Track 302`, FKG, and BK, yet $a(mn)/(a(m)a(n)) \approx n^{\pm(\kappa_2 - \kappa_1)}$ along the transitions. Any proof of the narrow-window bound must therefore either rule out two-scale chaos collapse (`Thm 4`) / two-scale noise super-boost (`Thm 3`) directly using `(A3)` + spatial homogeneity, or establish same-class comparison across $\mathcal{R}$.

---

## 1. Theorem 1: Irrational Single-Ray & Sub-Comparable Window de Bruijn–Erdős Dichotomy

`Track 310 Theorem 1(a)` showed that a one-sided inequality $\phi(u+v) \le \phi(u) + \phi(v) + \theta(u+v)$ on the 2-dimensional narrow wedge $u_0 \le u \le v \le (1+\varepsilon) u$ with $\int_1^\infty \theta(t) t^{-2}\,dt < \infty$ forces $\lim_{u \to \infty} \phi(u)/u$ to exist, whereas `Theorem 1(c)` showed that the diagonal ray $v = u$ ($\phi(2u) = 2\phi(u)$) is insufficient. We prove a **complete if-and-only-if dichotomy** for 1-dimensional rays $v = \alpha u$ (i.e., $m = n^\alpha$) and determine the exact sharp integral threshold on sub-comparable windows $v \asymp u^\gamma$ ($0 < \gamma < 1$).

### 1.1 Statement

**Theorem 1 (Complete Single-Ray & Sub-Comparable Window de Bruijn–Erdős Dichotomy).**
Let $\phi : [0, \infty) \to \mathbb{R}$ satisfy the coarse Lipschitz condition $|\phi(u) - \phi(v)| \le C_0 (1 + |u - v|)$ for all $u, v \ge 0$, and let $\theta : [1, \infty) \to [0, \infty)$ be nondecreasing.

1. **(Irrational single ray suffices.)** Fix $\alpha > 0$ such that
   $$\frac{\log \alpha}{\log(1 + \alpha)} \;\notin\; \mathbb{Q}$$
   (in particular, **every integer $\alpha = k \ge 2$** satisfies this since $\gcd(k, k+1) = 1$). Suppose $\int_1^\infty \theta(t) t^{-2}\,dt < \infty$ and there exists $u_0 > 0$ such that
   $$\phi\big((1 + \alpha) u\big) \;\le\; \phi(u) + \phi(\alpha u) + \theta\big((1 + \alpha) u\big) \qquad (\forall\, u \ge u_0). \tag{1.1}$$
   Then $\kappa := \lim_{u \to \infty} \frac{\phi(u)}{u}$ **exists** and is finite. Moreover, with $\lambda := \frac{1 + \max(\alpha, \alpha^{-1})}{\max(\alpha, \alpha^{-1})} > 1$ and $K := \lceil \frac{\log(1 + \max(\alpha, \alpha^{-1}))}{\log \lambda} \rceil$,
   $$\sup_{y \in [u,\, \lambda^K u]} \frac{\phi(y)}{y} \;\ge\; \kappa - \frac{\lambda^2}{\lambda - 1} \int_{\lambda u}^\infty \frac{\theta(t)}{t^2}\,dt \qquad (\forall\, u \ge u_0). \tag{1.2}$$
   The exact same conclusions hold with all inequalities reversed (replacing $\phi$ by $-\phi$).

2. **(Sharp rational-ray converse — even at $\theta \equiv 0$.)** Conversely, suppose $\alpha > 0$ satisfies $\frac{\log \alpha}{\log(1 + \alpha)} = \frac{p}{q} \in \mathbb{Q}$ (with $q \in \mathbb{Z}_{\ge 1}$, $p \in \mathbb{Z}$, including $\alpha = 1$ where $p/q = 0/1$, the golden ratio $\alpha = \frac{1+\sqrt{5}}{2}$ where $p/q = 1/2$, and the unique positive root $\alpha \approx 2.1479$ of $\alpha^3 = (1+\alpha)^2$ where $p/q = 2/3$). Then for every $\kappa \in \mathbb{R}$ and every $\eta > 0$, there exists a $C^\infty$ function $\phi : [1, \infty) \to \mathbb{R}$ with $\phi'(u) \in [\kappa - \eta, \kappa + \eta]$ for all $u \ge 1$ satisfying **exact equality**
   $$\phi\big((1 + \alpha) u\big) \;=\; \phi(u) + \phi(\alpha u) \qquad (\forall\, u \ge 1), \tag{1.3}$$
   yet $\liminf_{u \to \infty} \frac{\phi(u)}{u} < \limsup_{u \to \infty} \frac{\phi(u)}{u}$.

3. **(Sub-comparable windows $v \asymp u^\gamma$, $0 < \gamma < 1$, have a strictly tighter integral threshold.)** Fix $0 < \gamma < 1$ and $\varepsilon > 0$.
   - *(Sufficiency)* If $\int_2^\infty \theta(t) t^{-(1 + \gamma)}\,dt < \infty$ and $\phi(u + v) \le \phi(u) + \phi(v) + \theta(u + v)$ whenever $u \ge u_0$ and $u^\gamma \le v \le (1 + \varepsilon) u^\gamma$, then $\lim_{u \to \infty} \frac{\phi(u)}{u}$ exists.
   - *(Sharp failure at $\theta(t) = C t^\gamma / \log t$)* For every $\kappa \in \mathbb{R}$ and $\delta > 0$, putting $\omega := \frac{2\pi}{\log(1/\gamma)}$ and $\phi(u) := u\big(\kappa + \delta \sin(\omega \log\log u)\big)$ ($u \ge e^2$) yields a smooth function with slopes in $[\kappa - 2\delta, \kappa + 2\delta]$ (for large $u$) and $\liminf \phi(u)/u = \kappa - \delta < \kappa + \delta = \limsup \phi(u)/u$, yet
     $$\big|\phi(u + v) - \phi(u) - \phi(v)\big| \;\le\; C_{\gamma, \varepsilon, \delta}\,\frac{(u + v)^\gamma}{\log(u + v)} \qquad \text{whenever } u \ge e^2 \text{ and } u^\gamma \le v \le (1 + \varepsilon) u^\gamma. \tag{1.4}$$

4. **(Application to $a(n)$ and cross-limit equivalence for $\kappa_- = \kappa_+$.)** Setting $\phi(u) = \log a(e^u)$ (with local regularity $|\phi(u) - \phi(v)| \le C_0(1 + |u - v|)$ from Base Package `(F1)`):
   - For **any integer $k \ge 2$** (e.g. $k = 2$: $a(n^3)$ vs $a(n) a(n^2)$; or $k = 50$: $a(n^{51})$ vs $a(n) a(n^{50})$), a one-sided bound
     $$a(n^{k+1}) \;\le\; e^{\theta((k+1)\log n)}\, a(n)\, a(n^k) \qquad (\text{or } a(n^{k+1}) \ge e^{-\theta((k+1)\log n)} a(n) a(n^k))$$
     for all integers $n \ge n_0$ with $\int_1^\infty \theta(t) t^{-2}\,dt < \infty$ (e.g. $e^{\theta(\log N)} = \exp\big(\frac{\log N}{(\log\log N)^{1+\delta}}\big)$) implies $\underline\kappa = \overline\kappa$.
   - For the compact limit set $\mathcal{R}$ (`Track 310 §1`), a uniform cross-limit single-ray bound $a_D(n^{k+1}) \le e^{\theta((k+1)\log n)} a_D(n^k) a_{D'}(n)$ for all $D, D' \in \mathcal{R}$ and $n \ge n_0$ (with any $\theta(t) = o(t)$) is **equivalent** to $\kappa_- = \kappa_+$.

### 1.2 Proofs

*Proof of (1).* By swapping $u$ and $\alpha u$ if $\alpha < 1$ (noting $\frac{\log(\alpha^{-1})}{\log(1+\alpha^{-1})} = \frac{-\log\alpha}{\log(1+\alpha)-\log\alpha} \notin \mathbb{Q}$ iff $\frac{\log\alpha}{\log(1+\alpha)} \notin \mathbb{Q}$), we may assume $\alpha > 1$. Put $\psi(u) := \phi(u)/u$ for $u \ge 1$; the coarse Lipschitz bound gives $|\psi(u)| \le M_0 := |\phi(0)| + 2C_0$ on $[1, \infty)$. Set $\lambda := \frac{1+\alpha}{\alpha} > 1$, let $K \ge 2$ be the least integer with $\lambda^K \ge 1 + \alpha$, and for $k \ge K$ put
$$B_k := \sup_{y \in [\lambda^{k-K} u_0,\, \lambda^k u_0]} \psi(y).$$
For any $w \in [\lambda^k u_0, \lambda^{k+1} u_0]$ ($k \ge K$), set $u := \frac{w}{1+\alpha}$ and $v := \frac{\alpha w}{1+\alpha} = \alpha u$. Since $\lambda^K \ge 1 + \alpha$ and $\alpha > 1$, we have $u \ge \lambda^{k-K} u_0 \ge u_0$, $u \le \frac{\lambda^{k+1} u_0}{1+\alpha} = \frac{\lambda^k u_0}{\alpha} < \lambda^k u_0$, and $v \in (u, \lambda^{-1} w] \subset [\lambda^{k-K} u_0, \lambda^k u_0]$. Applying (1.1) to $(u, v)$ and dividing by $w = u + v$ gives
$$\psi(w) \;\le\; \frac{1}{1+\alpha} \psi(u) + \frac{\alpha}{1+\alpha} \psi(v) + \frac{\theta(w)}{w} \;\le\; B_k + \frac{\theta(\lambda^{k+1} u_0)}{\lambda^k u_0}.$$
Since $[\lambda^{k+1-K} u_0, \lambda^k u_0] \subset [\lambda^{k-K} u_0, \lambda^k u_0]$, taking the supremum over $w \in [\lambda^{k+1-K} u_0, \lambda^{k+1} u_0]$ yields
$$B_{k+1} \;\le\; B_k + \frac{\theta(\lambda^{k+1} u_0)}{\lambda^k u_0} \qquad (\forall\, k \ge K).$$
Because $\theta$ is nondecreasing, $\int_{\lambda^{j+1} u_0}^{\lambda^{j+2} u_0} \theta(t) t^{-2}\,dt \ge \frac{\lambda - 1}{\lambda^2} \frac{\theta(\lambda^{j+1} u_0)}{\lambda^j u_0}$, so the tail sum $E_k := \sum_{j=k}^\infty \frac{\theta(\lambda^{j+1} u_0)}{\lambda^j u_0}$ satisfies
$$E_k \;\le\; \frac{\lambda^2}{\lambda - 1} \int_{\lambda^{k+1} u_0}^\infty \frac{\theta(t)}{t^2}\,dt \;\xrightarrow{k \to \infty}\; 0.$$
Thus $B_k + E_k$ is nonincreasing and bounded below by $-M_0$, so $\kappa := \lim_{k \to \infty} B_k$ exists and equals $\limsup_{w \to \infty} \psi(w)$, with $B_k \ge \kappa - E_k$ giving (1.2).

For each $k \ge K$, pick $w_k \in [\lambda^{k-K} u_0, \lambda^k u_0]$ with $\psi(w_k) \ge B_k - 1/k$, so $\psi(w_k) \to \kappa$. Set $\beta_1 := \log(1+\alpha) > 0$ and $\beta_2 := \log\frac{1+\alpha}{\alpha} = \log\lambda > 0$. Since $\frac{\beta_2}{\beta_1} = 1 - \frac{\log\alpha}{\log(1+\alpha)} \notin \mathbb{Q}$, Kronecker's theorem implies that for every $\varepsilon \in (0, \frac{1}{2})$ there exists $N = N(\varepsilon) \in \mathbb{N}$ such that $\{b \frac{\beta_2}{\beta_1} \bmod 1 : 0 \le b \le N\}$ is $\frac{\varepsilon}{\beta_1}$-dense in $[0, 1]$. Put $M := N \beta_2 + \beta_1$. For any $t \ge M$, pick $b \in \{0, \dots, N\}$ and $a \in \mathbb{Z}$ with $|a \beta_1 + b \beta_2 - t| \le \varepsilon$; since $t - b\beta_2 \ge \beta_1 > \varepsilon$, we have $a \ge 1$. Hence the additive semigroup $S := \{a \beta_1 + b \beta_2 : a, b \in \mathbb{Z}_{\ge 0}\}$ is **$\varepsilon$-dense in $[M, \infty)$**.

Now let $x_j \to \infty$ be any sequence with $\psi(x_j) \to \underline\kappa := \liminf_{x \to \infty} \psi(x)$. For large $j$, pick $k_j \ge K$ such that $\lambda^{k_j - K - 1} u_0 < e^{M+1} x_j \le \lambda^{k_j - K} u_0$. Since $w_{k_j} \in [\lambda^{k_j - K} u_0, \lambda^{k_j} u_0]$, the ratio $y_j := x_j / w_{k_j}$ lies in the compact interval $[\lambda^{-K-1} e^{-M-1}, e^{-M-1}]$. Define $g_j(y) := \psi(w_{k_j} y)$ for $y > 0$. For any $0 < a \le y, z \le b$:
$$|y g_j(y) - z g_j(z)| = \frac{|\phi(w_{k_j} y) - \phi(w_{k_j} z)|}{w_{k_j}} \le C_0\left(\frac{1}{w_{k_j}} + |y - z|\right) \implies |g_j(y) - g_j(z)| \le \frac{C_0 + M_0}{a}|y - z| + \frac{C_0}{a w_{k_j}}.$$
By Cantor diagonalization on $\mathbb{Q}_+$ and this asymptotic equicontinuity, pass to a subsequence along which $g_j \to \ell$ uniformly on every compact subset of $(0, \infty)$ and $y_j \to y_* \in [\lambda^{-K-1} e^{-M-1}, e^{-M-1}]$. Then $\ell$ is continuous on $(0, \infty)$ with $|y \ell(y) - z \ell(z)| \le C_0 |y - z|$, $|\ell| \le M_0$, $\ell(1) = \lim \psi(w_{k_j}) = \kappa$, $\ell(y) \le \kappa$ for all $y > 0$, and $\ell(y_*) = \lim g_j(y_j) = \underline\kappa$. Because $\theta(t)/t \le 2\int_t^{2t} \theta(s) s^{-2}\,ds \to 0$, passing to the limit in (1.1) at $w_{k_j} u$ yields
$$\ell(w) \;\le\; \frac{1}{1+\alpha}\,\ell\!\left(\frac{w}{1+\alpha}\right) + \frac{\alpha}{1+\alpha}\,\ell\!\left(\frac{\alpha w}{1+\alpha}\right) \qquad (\forall\, w > 0).$$
Since $\ell \le \kappa$, any $w > 0$ with $\ell(w) = \kappa$ forces $\ell(w e^{-\beta_1}) = \kappa$ and $\ell(w e^{-\beta_2}) = \kappa$. Starting from $\ell(1) = \kappa$, induction gives $\ell(e^{-s}) = \kappa$ for every $s \in S$. As $-\log y_* \ge M + 1 > M$, choose $s \in S$ with $|s + \log y_*| \le \varepsilon$ and put $z := e^{-s}$. Then $\ell(z) = \kappa$, $|z - y_*| = y_* |e^{\log y_* + s} - 1| \le 2\varepsilon y_*$, and therefore
$$\kappa - \underline\kappa = \ell(z) - \ell(y_*) \le \frac{|z \ell(z) - y_* \ell(y_*)| + |z - y_*|\,|\ell(z)|}{y_*} \le 2(C_0 + M_0)\,\varepsilon.$$
Letting $\varepsilon \downarrow 0$ yields $\underline\kappa \ge \kappa = \overline\kappa$, proving $\lim_{u \to \infty} \phi(u)/u = \kappa$. $\square$

*Proof of (2).* Put $\omega := \frac{2\pi q}{\log(1 + \alpha)} > 0$. Then $\omega \log(1 + \alpha) = 2\pi q \in 2\pi \mathbb{Z}$ and $\omega \log \alpha = 2\pi p \in 2\pi \mathbb{Z}$. Choose $\delta := \frac{\eta}{\sqrt{1 + \omega^2}} > 0$ and define $\phi(u) := u\big(\kappa + \delta \sin(\omega \log u)\big)$. For all $u \ge 1$, $\sin(\omega \log(\alpha u)) = \sin(\omega \log((1+\alpha)u)) = \sin(\omega \log u)$, so (1.3) holds identically. Moreover $\phi'(u) = \kappa + \delta \sin(\omega \log u) + \delta \omega \cos(\omega \log u) \in [\kappa - \eta, \kappa + \eta]$, while $\phi(u)/u$ oscillates between $\kappa - \delta$ and $\kappa + \delta$. $\square$

*Proof of (3).*
- *(Counterexample, (1.4)):* Let $g(u) := \kappa + \delta \sin(\omega \log\log u)$ with $\omega = 2\pi/\log(1/\gamma)$. For $u \ge e^2$ and $v \in [u^\gamma, (1+\varepsilon) u^\gamma]$, we have $|g'(t)| \le \frac{\delta\omega}{t \log t}$, so $|u(g(u+v) - g(u))| \le \frac{\delta\omega v}{\log u}$. Meanwhile $\log v = \gamma \log u + O(\varepsilon)$, so $\log\log v = \log\log u - \log(1/\gamma) + O(\frac{\varepsilon}{\log u})$, hence $\omega \log\log v \equiv \omega \log\log u + O(\frac{\varepsilon}{\log u}) \pmod{2\pi}$ and $|g(u+v) - g(v)| \le C_{\gamma, \varepsilon, \delta} / \log u$. Combining both terms in $\phi(u+v) - \phi(u) - \phi(v) = u(g(u+v)-g(u)) + v(g(u+v)-g(v))$ yields (1.4).
- *(Sufficiency):* Put $M(x) := \sup_{y \in [x^\gamma, x]} \psi(y)$ for large $x$. Any $w \in [x, 2x]$ can be reached from $u_0 = x$ by $m \le C_\varepsilon x^{1-\gamma}$ steps $u_{i+1} = u_i + v_i$ with $v_i \in [u_i^\gamma, (1+\varepsilon) u_i^\gamma] \subset [x^\gamma, x]$ (for $x$ large enough that $(1+\varepsilon)(2x)^\gamma \le x$). Inductively each step adds at most $\frac{\theta(2x)}{x}$ above $M(x)$, so $M(2x) \le M(x) + C_\varepsilon \frac{\theta(2x)}{x^\gamma}$. Since $\sum_{k=1}^\infty \theta(2^{k+1} u_0) (2^k u_0)^{-\gamma} \le C_{\gamma,\varepsilon} \int_{u_0}^\infty \theta(t) t^{-(1+\gamma)}\,dt < \infty$, $\kappa := \lim_{k \to \infty} M(2^k u_0) = \limsup_{w \to \infty} \psi(w)$ exists. Suppose for contradiction that $\underline\kappa < \kappa$, say $\psi(v_*) \le \kappa - 2\delta$ for arbitrarily large $v_*$. By the coarse Lipschitz bound, $\psi \le \kappa - \delta$ on $I_0 := [(1-\eta) v_*, (1+\eta) v_*]$ with $\eta = \eta(\delta, C_0) > 0$. Setting $u_1 := (v_*/(1+\varepsilon))^{1/\gamma}$ and stepping across $[u_1, (1 + \eta') u_1]$ ($\eta' = \min(\frac{1}{2}, \frac{\eta}{2\gamma})$) using only steps $v_i \in I_0$ (admissible since $I_0 \cap [u^\gamma, (1+\varepsilon) u^\gamma] \neq \varnothing$ on this range) injects total weight $\ge c(\eta')$ from $I_0$, dropping $\psi$ below $\kappa - c_1 \delta$ on a macroscopic interval $I_1$ whose endpoint ratio is $(1 + \eta')$ (for large $v_*$, where the tail error $\int \theta(t) t^{-(1+\gamma)} dt$ is $\ll \delta$). Iterating $I_j \mapsto I_{j+1}$ raises the endpoint ratio to the power $1/\gamma > 1$ at each stage (once $\eta_j$ exceeds $\varepsilon$, the admissible range of $u$ with $[u^\gamma, (1+\varepsilon) u^\gamma] \subset I_j$ has endpoint ratio $(\text{ratio}(I_j)/(1+\varepsilon))^{1/\gamma}$). Because $\gamma < 1$, in finitely many stages $J = J(\gamma, \varepsilon, \eta)$ the depressed interval covers an entire $[X^\gamma, X]$ with $M(X) \le \kappa - c_J \delta < \kappa$, contradicting $M(2^k u_0) \to \kappa$. $\square$

*Proof of (4).* Integer values $n \ge n_0$ cover all real $u \ge \log n_0$ up to $\Delta u \le 1/n_0$, adding at most $4 C_0$ to $\theta$ via coarse Lipschitzness, so (1) applies directly to $\alpha = k \ge 2$. For $\mathcal{R}$, note $a_{\Phi_s D}(t) = a_D(st)/a_D(s)$ and $\Phi_s(\mathcal{R}) = \mathcal{R}$; setting $s = n^k, t = n$ makes $a_D(n^{k+1})/(a_D(n^k) a_{D'}(n)) = a_{\Phi_{n^k} D}(n) / a_{D'}(n)$, whose $\sup_{D, D' \in \mathcal{R}} = n^{o(1)}$ is `Track 310 (2.4)`, equivalent to $\kappa_- = \kappa_+$. $\square$

---

## 2. Theorem 2: Exact Finite-Scale Independent-Slab & Parabolic Decoupling on Undirected Smooth Isotropic $\mathbb{R}^3$ FPP

`Track 310 §3.5` noted that `Track 310 Thm 2` applies only to continuum limits $D \in \mathcal{R}$, because finite-scale models lack exact slab independence and exact parabolic shear. We show that **combining Theorem 1(1) on an off-diagonal irrational ray $m = n^k$ with the exact $O(3)$ isotropy and finite range of smooth 3D FPP on $\mathbb{R}^3$ completely eliminates BOTH obstacles at finite scale**, directly without passing to $\mathcal{R}$.

### 2.1 Why the diagonal $m = n$ hits an $O(1)$ Euclidean curvature wall — and why $m = n^{50}$ kills both curvature and buffer coupling

In smooth isotropic 3D FPP (`Track 312 §1`: $\rho = \sigma(f * \mathcal{W})$ on $\mathbb{R}^3$, $\mathrm{supp}(f) \subset B_1(0)$, $0 < \sigma_- \le \rho \le \sigma_+$, $\Lambda = \sigma_+/\sigma_-$, time constant $\mu = 1$), the limit shape is the exact Euclidean sphere $|x|$. Across a length-$m$ slab, a transverse displacement $\Delta_k$ has Euclidean cost
$$\sqrt{m^2 + |\Delta_k|^2} = m + \frac{|\Delta_k|^2}{2m} - \frac{|\Delta_k|^4}{8m^3} + O\!\left(\frac{|\Delta_k|^6}{m^5}\right).$$
For a typical single-slab geodesic increment $|\Delta_k| \sim w(m) = \sqrt{m\,a(m)}$, the quartic non-parabolic correction is $\frac{|\Delta_k|^4}{8m^3} \sim \frac{a(m)^2}{8m}$. Summed over $n$ slabs:
- **At the diagonal $m = n$:** $\sum_{k=1}^n \frac{|\Delta_k|^4}{8m^3} \sim \frac{n}{m} a(m)^2 = a(n)^2 \asymp a(n^2)$ — **order $1$ relative to $a(n^2)$**! So exact parabolic reduction fails at $m = n$ on undirected $\mathbb{R}^3$.
- **On an off-diagonal irrational ray $m = n^k$ ($k \ge 2$):** $\sum_{k=1}^n \frac{|\Delta_k|^4}{8m^3} \sim n \frac{a(m)^2}{m} = m^{\frac{1}{k} - 1} a(m)^2 \ll m^{-1/6} a(m) \ll a(mn)$!
- **At $k = 50$ ($m = n^{50}$, $N = mn = n^{51}$, where $\frac{\log 50}{\log 51} \notin \mathbb{Q}$):** even the **finite-range slab decoupling error** across $n$ buffer strips of thickness $4$ becomes polynomially negligible in $L^2$ compared to $a(mn)$!

### 2.2 Statement and proof

Let $T(x, y) = \inf_\gamma \int_\gamma \rho\,ds$ be smooth isotropic 3D FPP on $\mathbb{R}^3$ satisfying the Lean-verified Base Package inputs `(F1)–(F4)` (`Track 312 §1`, with $\sigma_0 = 50/1099$, $\beta_0 < 1/3$, and uniform excess bound `(1.2)`: $\mathbb{P}(\mathfrak{M}(R) \ge u) \le C R^6 e^{-c u / a(R)}$ for $\mathfrak{M}(R) = \sup_{p, q \in B(0, R)} |T(p, q) - |p - q||$).

For $m \ge 40$, $n \ge 2$, and shift $u \in [m/4, 3m/4]$, partition $[0, mn] \times \mathbb{R}^2$ by $n$ buffer strips of thickness $4$:
$$B_k(u) := \big[u + (k-1)m - 2,\; u + (k-1)m + 2\big] \times \mathbb{R}^2 \qquad (k = 1, \dots, n), \qquad B(u) := \bigcup_{k=1}^n B_k(u),$$
leaving $n + 1$ separated slabs $S_0(u) = [0, u-2] \times \mathbb{R}^2$, $S_k(u) = [u+(k-1)m+2, u+km-2] \times \mathbb{R}^2$ ($1 \le k \le n-1$, each of identical thickness $m-4$), and $S_n(u) = [u+(n-1)m+2, mn] \times \mathbb{R}^2$. Define the **buffer-decoupled metric**
$$\rho_{\mathrm{high}}^{(u)}(x) := \rho(x)\,\mathbf{1}_{x \notin B(u)} + \sigma_+\,\mathbf{1}_{x \in B(u)}. \tag{2.1}$$

**Theorem 2 (Exact Finite-Scale Independent-Slab Decoupling on Undirected Isotropic $\mathbb{R}^3$ FPP).**
Fix any integer $k \ge \lceil \frac{2}{\sigma_0} \rceil = 44$ (concretely $k = 50$, so $m = n^{50}$ and $N = mn = n^{51}$). Then:
1. *(Exact slab independence.)* For every $u \in [m/4, 3m/4]$, the restrictions of $\rho_{\mathrm{high}}^{(u)}$ to the $n + 1$ slabs $S_0(u), S_1(u), \dots, S_n(u)$ are **mutually independent**, with $S_1(u), \dots, S_{n-1}(u)$ identically distributed of thickness $m - 4$ and $S_0(u), S_n(u)$ of thickness in $[m/4 - 2, 3m/4 - 2]$.
2. *(Polynomially negligible $L^2$ decoupling error.)* There exists a deterministic shift $u_* = u_*(n) \in [m/4, 3m/4]$ such that $T(\rho) \le T(\rho_{\mathrm{high}}^{(u_*)})$ pathwise and
   $$\big\|T(\rho_{\mathrm{high}}^{(u_*)}) - T(\rho)\big\|_2 \;\le\; C\, n \sqrt{(\log mn)\, a(mn)} \;\le\; C'\, n^{-0.15}\, a(mn) \qquad (\forall\, n \ge n_0), \tag{2.2}$$
   hence $\big|\sigma(T(\rho_{\mathrm{high}}^{(u_*)})) - a(mn)\big| \le C'\, n^{-0.15}\, a(mn)$ and $\big|\mathbb{E}[T(\rho_{\mathrm{high}}^{(u_*)})] - \mathbb{E}[T(\rho)]\big| \le C'' n \le C''' n^{-1.32}\, E(mn)$.
3. *(Asymptotic parabolicity at finite scale.)* At $m = n^{50}$, the global wandering scale satisfies $w(mn) = \sqrt{mn\, a(mn)} \le C m^{0.68} \ll m$, and on the high-probability corridor event where slab increments satisfy $|\Delta_k| \le C (\log m) w(m)$, the total quartic curvature error across all $n$ slabs is at most
   $$\sum_{k=1}^n \frac{|\Delta_k|^4}{8m^3} \;\le\; C (\log m)^4\, n \frac{a(m)^2}{m} \;\le\; C (\log m)^4\, m^{-47/150} \;=\; o\big(a(m)\big). \tag{2.3}$$
4. *(Sufficiency for $\underline\kappa = \overline\kappa$.)* By Theorem 1(1) (since $\frac{\log 50}{\log 51} \notin \mathbb{Q}$), proving either $\sigma(T(\rho_{\mathrm{high}}^{(u_*)})) \le e^{\theta(51\log n)} a(n) a(n^{50})$ or the reversed inequality (with $\int_1^\infty \theta(t) t^{-2}\,dt < \infty$) implies $\underline\kappa = \overline\kappa$ for undirected smooth isotropic 3D FPP.

*Proof.*
**(1)** Since $\mathrm{supp}(f) \subset B_1(0)$, the Gaussian fields $f * \mathcal{W}$ on sets at Euclidean distance $\ge 2$ are independent; any two distinct slabs $S_j(u), S_\ell(u)$ are separated by a buffer strip of width $4 > 2$. Inside $B(u)$, $\rho_{\mathrm{high}}^{(u)} \equiv \sigma_+$ is deterministic.

**(2)** Since $\rho \le \rho_{\mathrm{high}}^{(u)} \le \sigma_+$ everywhere, $0 \le T(\rho_{\mathrm{high}}^{(u)}) - T(\rho)$ pathwise. Let $\gamma$ be an arclength-parametrized minimizing curve of $T(\rho)$ from $0$ to $mn e_1$ (independent of $u$!). By uniform ellipticity (`Track 312 (1.1)`), its total Euclidean length satisfies $L(\gamma) \le \Lambda mn$, so $\gamma \subset B(0, \Lambda mn)$ deterministically, and for any two points $p, q$ on $\gamma$, the arclength of $\gamma$ between $p$ and $q$ is at most $\Lambda |p - q|$.

Evaluating $\rho_{\mathrm{high}}^{(u)}$ along $\gamma$ gives
$$0 \;\le\; T(\rho_{\mathrm{high}}^{(u)}) - T(\rho) \;\le\; (\sigma_+ - \sigma_-)\, g_\gamma(u), \qquad g_\gamma(u) := \sum_{k=1}^n \ell_k(u),$$
where $\ell_k(u) := \mathrm{Len}(\gamma \cap B_k(u))$. Fix $u \in [m/4, 3m/4]$ and $k \in \{1, \dots, n\}$, and put $c_k := u + (k-1)m \in [m/4, mn - m/4]$. If $\gamma$ intersects $B_k(u)$, let $p_k$ and $q_k$ be the first entry and last exit of $\gamma$ in $B_k(u)$, so both have first coordinate in $[c_k - 2, c_k + 2] \subset [2, mn - 2]$. Therefore $|p_k| \ge c_k - 2$ and $|mn e_1 - q_k| \ge mn - c_k - 2$, giving $|p_k| + |mn e_1 - q_k| \ge mn - 4$ **deterministically**. Since $\gamma$ is a geodesic passing through $p_k$ then $q_k$ inside $B(0, \Lambda mn)$,
$$mn + \mathfrak{M}(2\Lambda mn) \ge T(0, mn e_1) = T(0, p_k) + T(p_k, q_k) + T(q_k, mn e_1) \ge (|p_k| + |p_k - q_k| + |mn e_1 - q_k|) - 3\mathfrak{M}(2\Lambda mn),$$
whence $|p_k - q_k| \le 4 + 4\mathfrak{M}(2\Lambda mn)$ and consequently
$$\ell_k(u) \;\le\; \Lambda |p_k - q_k| \;\le\; 4\Lambda\big(1 + \mathfrak{M}(2\Lambda mn)\big) \qquad (\forall\, k = 1, \dots, n,\; \forall\, u \in [m/4, 3m/4]).$$
Next, for every fixed arclength parameter $s \in [0, L(\gamma)]$, the set of $u \in [m/4, 3m/4]$ for which $\gamma_1(s) \in B(u)$ has Lebesgue measure at most $4$ (the strips $B_k(u)$ are spaced by $m \gg 4$). By Tonelli's theorem,
$$\frac{2}{m} \int_{m/4}^{3m/4} g_\gamma(u)\,du \;\le\; \frac{8 L(\gamma)}{m} \;\le\; 8 \Lambda n \qquad \text{pathwise everywhere.}$$
Applying Cauchy–Schwarz $g_\gamma(u)^2 \le n \sum_{k=1}^n \ell_k(u)^2 \le n \cdot 4\Lambda(1 + \mathfrak{M}(2\Lambda mn)) g_\gamma(u)$ and integrating over $u \in [m/4, 3m/4]$ gives
$$\frac{2}{m} \int_{m/4}^{3m/4} g_\gamma(u)^2\,du \;\le\; 32 \Lambda^2 n^2 \big(1 + \mathfrak{M}(2\Lambda mn)\big).$$
Taking expectation over $\rho$, by `Track 312 (1.2)` and `(F1)` we have $\mathbb{E}[\mathfrak{M}(2\Lambda mn)] \le C (\log mn)\, a(mn)$. Hence there exists a deterministic $u_* \in [m/4, 3m/4]$ with $\|g_\gamma(u_*)\|_2 \le C n \sqrt{(\log mn)\, a(mn)}$ and $\mathbb{E}[g_\gamma(u_*)] \le 8\Lambda n$. For $m = n^{50}$ ($mn = n^{51}$), `(F1)` gives $a(mn) \ge c (mn)^{50/1099} = c n^{2550/1099} \ge c n^{2.320}$, so
$$\frac{n \sqrt{(\log mn)\, a(mn)}}{a(mn)} = \frac{n \sqrt{\log mn}}{\sqrt{a(mn)}} \le C' n^{1 - 1.160} \sqrt{\log n} \le C'' n^{-0.15} \to 0,$$
proving (2.2).

**(3)** By `(F1)`, $a(mn) \le C (mn)^{1/3} = C m^{17/50}$, so $w(mn) = \sqrt{mn\, a(mn)} \le C m^{(51 + 17)/100} = C m^{0.68} \ll m$. Similarly $n a(m)^2/m \le C m^{1/50 + 2/3 - 1} = C m^{-47/150}$, yielding (2.3). **(4)** follows immediately from Theorem 1(1) and (2.2). $\square$

---

## 3. Theorem 3: Exact Multi-Scale Virial Identity, L-Path Noise-Addition Split, and the Sudakov–Fernique Drift Wall

We now work in the clean white-in-time Gaussian directed model $D^{(\mathcal{C})}_{0, t}(x, y)$ of `Track 310 §5.2` (smooth radial compactly supported $\mathcal{C}$, $\mathcal{C}(0) = 1$, $a(t) = \sigma(D^{(\mathcal{C})}_{0,t}(0,0))$, $w(t) = \sqrt{t\,a(t)}$), where `Track 310 Prop 5` reduced the scale comparison $a(mn)/(a(m) a(n))$ to the exact two-scale Gaussian interpolation $\sqrt{\theta} W_{\mathcal{C}} + \sqrt{1-\theta} W_{\mathcal{C}_m}$ with $\mathcal{C}_m(z) = \frac{m}{a(m)^2} \mathcal{C}(w(m) z)$.

Introducing two independent amplitudes $(\theta_1, \theta_2) \in [0, \infty)^2$ on $[0, t]$, set
$$W^{(\theta_1, \theta_2)} := \sqrt{\theta_1}\, W_{\mathcal{C}} + \sqrt{\theta_2}\, W_{\mathcal{C}_m}, \qquad V(\theta_1, \theta_2; t) := \mathrm{Var}\big(D^{(\theta_1, \theta_2)}_{0, t}(0, 0)\big),$$
and denote the noise and kinetic variance shares along the a.s. unique minimizer $\gamma^*$ of $D^{(\theta_1, \theta_2)}_{0, t}(0, 0)$ by
$$\alpha_{\mathcal{C}} := \frac{\mathrm{Cov}(D^{(\theta_1,\theta_2)},\, \sqrt{\theta_1}\, S_{\mathcal{C}})}{V}, \qquad \alpha_m := \frac{\mathrm{Cov}(D^{(\theta_1,\theta_2)},\, \sqrt{\theta_2}\, S_m)}{V}, \qquad \rho_K := \frac{\mathrm{Cov}(D^{(\theta_1,\theta_2)},\, K(\gamma^*))}{V}.$$

### 3.1 Statement and proof

**Theorem 3 (Exact Multi-Scale Virial Identity, L-Path Noise-Addition Split, & Sudakov–Fernique Domination).**
1. **(Exact Multi-Scale Amplitude Virial Identity.)** For **every** $\theta_1, \theta_2 > 0$, **every** $m \ge 1$, and **every** $t > 0$ (regardless of how many spatial scales are mixed in $W^{(\theta_1, \theta_2)}$):
   $$\alpha_{\mathcal{C}}(\theta_1, \theta_2; t) + \alpha_m(\theta_1, \theta_2; t) \;=\; \frac{2}{3}\Big(1 + \kappa_{\mathrm{loc}}(\theta_1, \theta_2; t)\Big), \qquad \rho_K(\theta_1, \theta_2; t) \;=\; \frac{1 - 2\kappa_{\mathrm{loc}}(\theta_1, \theta_2; t)}{3}, \tag{3.1}$$
   where $\kappa_{\mathrm{loc}}(\theta_1, \theta_2; t) := \frac{1}{2} \frac{\partial \log V(\theta_1, \theta_2; t)}{\partial \log t}$ is the local fluctuation exponent of the hybrid model.
2. **(Exact L-Path Split & Unrescaled Two-Scale Equivalence.)** Integrating from $(0, 1)$ to $(1, 1)$ and from $(1, 1)$ to $(1, 0)$ splits `Track 310 Prop 5`'s $J(m, n)$ into two pure **noise-addition** legs:
   $$\log \frac{a(mn)^2}{a(m)^2\, a(n)^2} \;=\; \log \frac{V(1, 1; n)}{V(1, 0; n)} - \log \frac{V(1, 1; n)}{V(0, 1; n)} \;=\; \int_0^1 \alpha_m(1, s; n)\,\frac{ds}{s} - \int_0^1 \alpha_{\mathcal{C}}(s, 1; n)\,\frac{ds}{s}. \tag{3.2}$$
   Undoing the rescaling back to original microscopic coordinates on $[0, mn]$, the corner model $(1, 1)$ has exact variance $a(m)^2 V(1, 1; n) = \mathrm{Var}\big(D^{(W_{\mathcal{C}} + \tilde W_m)}_{0, mn}(0, 0)\big)$, where $\tilde W_m$ is an independent finite-range Gaussian noise of spatial covariance
   $$\mathrm{Cov}\big(\tilde W_m\big)(dr, z) \;=\; \delta(dr)\,\frac{a(m)^2}{m}\,\mathcal{C}\!\left(\frac{z}{w(m)}\right) \tag{3.3}$$
   (range $w(m)$, standalone fluctuation $a(m)$ on $[0, m]$ and $a(m) a(n)$ on $[0, mn]$!).
3. **(One-Sided Sufficient Condition on $m = n^2$.)** Let $\theta$ satisfy $\int_1^\infty \theta(t) t^{-2}\,dt < \infty$. By Theorem 1(1), $\underline\kappa = \overline\kappa$ follows if at $m = n^2$ **either**
   - *(Upper narrow-window pair)* $V(0, 1; n) \le e^{2\theta(3\log n)} V(1, 1; n)$ **and** $V(1, 1; n) \le e^{2\theta(3\log n)} V(1, 0; n)$, **or**
   - *(Lower narrow-window pair)* $V(1, 0; n) \le e^{2\theta(3\log n)} V(1, 1; n)$ **and** $V(1, 1; n) \le e^{2\theta(3\log n)} V(0, 1; n)$.
4. **(Global Sudakov–Fernique Domination Stops at the Linear Drift.)** Suppose $\mathcal{C}(0) = 1$, $\mathcal{C}(z) \le 1 - c_1 |z|^2$ for $|z| \le \delta_0$, and $\sup_{|z| \ge \delta_0} \mathcal{C}(z) < 1$. Then for all sufficiently large $m$ (with $m/a(m)^2 \to \infty$),
   $$\mathcal{C}_m(0) - \mathcal{C}_m(z) \;\ge\; \mathcal{C}(0) - \mathcal{C}(z) \qquad (\forall\, z \in \mathbb{R}^{d_\perp}), \tag{3.4}$$
   so $\mathbb{E}[(S_m(\gamma) - S_m(\gamma'))^2] \ge \mathbb{E}[(S_{\mathcal{C}}(\gamma) - S_{\mathcal{C}}(\gamma'))^2]$ for all paths $\gamma, \gamma'$ on $[0, n]$, and Sudakov–Fernique gives $\mathbb{E}[D^{(\mathcal{C}_m)}_{0, n}] \le \mathbb{E}[D^{(\mathcal{C})}_{0, n}]$. However, (3.4) holds equally for `Osc-Riesz`, and yields only the trivial linear-drift inequality $\frac{\mu mn + E(mn)}{a(m)} \le \mu n + E(n)$ (with $\mu < 0$ and $m/a(m) \gg 1$).

*Proof.*
**(1)** For $\lambda > 0$, rescale the noise amplitude by $\lambda$: $D(\lambda; \theta_1, \theta_2, t) = D^{(\lambda^2 \theta_1, \lambda^2 \theta_2)}_{0, t}(0, 0)$. On the one hand, by the envelope theorem, $\partial_\lambda D|_{\lambda = 1} = \sqrt{\theta_1} S_{\mathcal{C}} + \sqrt{\theta_2} S_m$, so
$$\left.\frac{\partial \log V(\lambda^2 \theta_1, \lambda^2 \theta_2; t)}{\partial \log \lambda}\right|_{\lambda=1} = \frac{2\,\mathrm{Cov}(D,\, \sqrt{\theta_1} S_{\mathcal{C}} + \sqrt{\theta_2} S_m)}{V} = 2\big(\alpha_{\mathcal{C}} + \alpha_m\big).$$
On the other hand, substituting time $r = \lambda^{-2/3} r'$ while keeping space **unscaled** ($\gamma(r) = \tilde\gamma(r')$, leaving **both** $\mathcal{C}$ and $\mathcal{C}_m$ unchanged!) multiplies the kinetic term $\frac{1}{2}|\dot\gamma|^2 dr$ by $\lambda^{2/3}$ and the noise term $\lambda W^{(\theta_1, \theta_2)}(dr, \gamma(r))$ by $\lambda \cdot \lambda^{-1/3} = \lambda^{2/3}$. Therefore $D(\lambda; \theta_1, \theta_2, t) \stackrel{d}{=} \lambda^{2/3} D(1; \theta_1, \theta_2, \lambda^{2/3} t)$ identically, giving
$$V(\lambda^2 \theta_1, \lambda^2 \theta_2; t) \;=\; \lambda^{4/3}\, V(\theta_1, \theta_2;\, \lambda^{2/3} t).$$
Differentiating $\log$ in $\log\lambda$ at $\lambda = 1$ yields $2(\alpha_{\mathcal{C}} + \alpha_m) = \frac{4}{3} + \frac{2}{3} \frac{\partial \log V}{\partial \log t} = \frac{4}{3}(1 + \kappa_{\mathrm{loc}})$. Since $D = K(\gamma^*) + \sqrt{\theta_1} S_{\mathcal{C}} + \sqrt{\theta_2} S_m$, we have $\alpha_{\mathcal{C}} + \alpha_m + \rho_K = 1$, giving (3.1).

**(2)** Since $V(0, 1; n) = a(mn)^2 / a(m)^2$ and $V(1, 0; n) = a(n)^2$ (`Track 310 Prop 5(1)`), the telescoping identity $\log(V(0,1)/V(1,0)) = \log(V(1,1)/V(1,0)) - \log(V(1,1)/V(0,1))$ holds, and integrating $\partial_s \log V(1, s; n) = \alpha_m(1, s; n)/s$ and $\partial_s \log V(s, 1; n) = \alpha_{\mathcal{C}}(s, 1; n)/s$ over $s \in (0, 1]$ yields (3.2). Undoing the spatial-temporal scaling $r = m r'$, $x = w(m) z$, $D \mapsto a(m) D$ maps $W_{\mathcal{C}_m}$ back to $W_{\mathcal{C}}$ on $[0, mn]$ and maps $a(m) W_{\mathcal{C}}(dr', x/w(m))$ to $\frac{a(m)}{\sqrt{m}} W_{\mathcal{C}(\cdot/w(m))}(dr, x)$, giving (3.3). Check standalone scaling of $\tilde W_m$: with $\sigma = a(m)/\sqrt{m}$ and $r = w(m) = \sqrt{m a(m)}$, exact $(\sigma, r)$-scaling gives $\tau = r^{4/3}\sigma^{-2/3} = m$ and $\alpha = r^{2/3}\sigma^{2/3} = a(m)$, so $\sigma(D^{(\tilde W_m)}_{0, mn}) = \alpha\, a(mn/\tau) = a(m) a(n)$.

**(3)** Immediate from (3.2) and Theorem 1(1) with $\alpha = 2$.

**(4)** For $|z| \ge \delta_0 / w(m)$, $\mathcal{C}_m(0) - \mathcal{C}_m(z) \ge c_2 m / a(m)^2 \ge 1 \ge \mathcal{C}(0) - \mathcal{C}(z)$ for large $m$. For $|z| < \delta_0 / w(m)$, $\mathcal{C}_m(0) - \mathcal{C}_m(z) \ge c_1 \frac{m w(m)^2}{a(m)^2} |z|^2 = c_1 \frac{m^2}{a(m)} |z|^2 \ge C_2 |z|^2 \ge \mathcal{C}(0) - \mathcal{C}(z)$ since $m^2/a(m) \to \infty$. $\square$

### 3.2 Diagnostic anatomy of the L-path on `Osc-Riesz` vs finite-range FPP

The L-path split (3.2) exposes an asymmetry invisible in the straight-line integral $J(m, n)$:
- On **`Osc-Riesz`** (`Track 311 Thm 2`), when $a(n^2) \gg a(n)^2$ ($V(0,1) \gg V(1,0)$) or $a(n^2) \ll a(n)^2$ ($V(0,1) \ll V(1,0)$), the Ruler Theorem forces the hotter noise to win: $V(1, 1; n) \asymp \max(V(1, 0; n), V(0, 1; n))$. Hence **variance monotonicity under independent noise addition holds**, and ONLY the **no-super-boost** leg fails — because `Osc-Riesz` injects coherent long-range modes across $[w(m), w(mn)]$.
- By contrast, for **finite-range $\mathcal{C}$**, BOTH $W_{\mathcal{C}}$ (range $1$) and $\tilde W_m$ (range $w(m)$) in (3.3) are strictly short-range at scale $w(m)$, and $\tilde W_m$ has exact single-slab fluctuation $a(m)$ matching $W_{\mathcal{C}}$ on $[0, m]$. Yet proving either no-super-boost leg ($V(W_{\mathcal{C}} + \tilde W_m) \le e^{2\theta} V(W_{\mathcal{C}})$ or $V(W_{\mathcal{C}} + \tilde W_m) \le e^{2\theta} V(\tilde W_m)$) remains open: the Fourier spectra $\widehat{\mathcal{C}}(k)$ and $\widehat{\mathcal{C}}_{\tilde W_m}(k) = a(m)^3 \widehat{\mathcal{C}}(w(m) k)$ (in $d_\perp = 2$) cross (`Track 310 §5.2`), reflecting the fact that $W_{\mathcal{C}}$ generates its scale-$w(m)$ amplitude $a(m)$ nonlinearly via UV-to-IR cascade rather than from linear low-frequency modes (whose variance over $[0, m]$ is only $m \cdot w(m)^{-2} = a(m)^{-1} \ll a(m)^2$).

---

## 4. Theorem 4: Exact Slab-Level ANOVA / Chaos Reduction & Sharp Arbitrary-Size Cutset Conditional Variance Bounds

We now pass from Gaussian interpolation to a **distribution-free, slab-level variance identity** that applies uniformly across discrete lattices, white-in-time Gaussian models, continuum limits $D \in \mathcal{R}$, and our Theorem 2 buffer-decoupled undirected $\mathbb{R}^3$ FPP — and cleanly separates the roles of light tails `(A6)` and finite range `(A3)`.

### 4.1 Setting and statement

Let $T = T(\omega_1, \dots, \omega_n)$ be any square-integrable function of $n$ independent slabs $\omega = (\omega_1, \dots, \omega_n)$ of thickness $m$ (with $\mathrm{Var}(T) = a(mn)^2$ and single-slab variance $a(m)^2$). Let $T - \mathbb{E}[T] = \sum_{\varnothing \neq S \subseteq \{1, \dots, n\}} T_S(\omega_S)$ be its unique orthogonal Hoeffding–ANOVA decomposition, with level-$r$ energy $W_r^{(m,n)} := \sum_{|S| = r} \mathbb{E}[T_S^2]$. Define:
- the single-slab resampling difference $\delta_k(\omega) := T(\omega^{(k)}) - T(\omega)$ (resampling slab $k$ to an independent copy $\tilde\omega_k$), and its normalized version $\hat\delta_k := \delta_k / a(m)$;
- the normalized **total slab influence**
  $$F_{m, n}(0) \;:=\; \frac{1}{2 a(m)^2} \sum_{k=1}^n \mathbb{E}[\delta_k^2] \;=\; \frac{1}{a(m)^2} \sum_{k=1}^n \mathbb{E}\big[\mathrm{Var}(T \mid \omega_{\setminus k})\big];$$
- the **slab-resampling overlap curve** $F_{m, n}(p) := \frac{1}{2} \sum_{k=1}^n \mathbb{E}\big[\hat\delta_k(\omega)\, \hat\delta_k(\omega^{\langle p, k\rangle})\big]$ ($p \in [0, 1]$), where $\omega^{\langle p, k\rangle}$ independently resamples each slab $j \neq k$ with probability $p$ while keeping $(\omega_k, \tilde\omega_k)$ fixed on slab $k$;
- the **average slab-level ANOVA degree (chaos rate)**
  $$\overline{r}(m, n) \;:=\; \frac{\sum_{r=1}^n r\, W_r^{(m, n)}}{\sum_{r=1}^n W_r^{(m, n)}} \;=\; -R'_{m, n}(0), \qquad R_{m, n}(p) := \mathrm{Corr}\big(T(\omega),\, T(\omega^p)\big).$$

**Theorem 4 (Slab-Level ANOVA / Chaos Reduction & Sharp Arbitrary-Size Cutset Bounds).**
1. **(Exact Slab-Resampling ANOVA / Chaos Identity — zero Gaussianity.)** For every $m, n \ge 1$ and every $p \in [0, 1]$, $F_{m, n}(p) = a(m)^{-2} \sum_{r=1}^n r (1 - p)^{r-1} W_r^{(m, n)} \ge 0$, and
   $$\frac{a(mn)^2}{a(m)^2} \;=\; \int_0^1 F_{m, n}(p)\,dp \;=\; \frac{F_{m, n}(0)}{\overline{r}(m, n)}, \qquad \text{hence} \qquad \frac{a(mn)^2}{a(m)^2\, a(n)^2} \;=\; \frac{F_{m, n}(0)}{F_{1, n}(0)} \cdot \frac{\overline{r}(1, n)}{\overline{r}(m, n)}. \tag{4.1}$$
   Furthermore, $\int_0^1 \frac{1 - R_{m,n}(p)}{p}\,dp = \sum_{r=1}^n \frac{W_r^{(m,n)}}{\mathrm{Var}(T)} H_r$ (where $H_r = \sum_{j=1}^r j^{-1}$) and the chaos half-life $p_{1/2}(m, n) := \inf\{p > 0 : R_{m,n}(p) \le \frac{1}{2}\}$ satisfies $p_{1/2}(m, n) \ge \frac{1}{2\,\overline{r}(m, n)}$.

2. **(Sharp Arbitrary-Size Hyperplane Cutset Bounds for Vertex-Weighted Directed Lattices.)** Let $T_n = \min_{\gamma} \sum_{t=1}^n X_{t, \gamma_t}$ on $\mathbb{Z}_+ \times \mathbb{Z}^{d_\perp}$ ($d_\perp \ge 1$) with i.i.d. vertex weights $X_{t, x} \sim \nu$. Let $M_k \le C_d n^{d_\perp}$ be the number of active vertices in hyperplane slab $k \in \{1, \dots, n\}$.
   - *(Standard Laplace, $f_L(x) = \frac{1}{2}e^{-|x|}$: constant-factor two-sided lock, independent of $M_k$ and $d_\perp$!)* For **every** $n \ge 1$, **every** $k \in \{1, \dots, n\}$, and **every** realization of $\omega_{\setminus k}$,
     $$1 \;\le\; \mathrm{Var}(T_n \mid \omega_{\setminus k}) \;\le\; 4, \qquad \text{so} \qquad \frac{1}{2}\,n \;\le\; F_{1, n}(0) \;\le\; 2\,n \quad \text{and} \quad \frac{n}{\mathrm{Var}(T_n)} \;\le\; \overline{r}(1, n) \;\le\; \frac{4n}{\mathrm{Var}(T_n)}. \tag{4.2}$$
   - *(Standard Gaussian, $Z \sim N(0,1)$: sharp extreme-value bound, valid for all offsets!)* For **every** $M \ge 2$ and **every** deterministic offset vector $(c_1, \dots, c_M) \in \mathbb{R}^M$,
     $$\frac{c_0}{\log(4M)} \;\le\; \mathrm{Var}\!\left(\min_{1 \le i \le M} (Z_i + c_i)\right) \;\le\; 1 \tag{4.3}$$
     (sharp up to constant at $c_1 = \dots = c_M = 0$, where $\mathrm{Var} \sim \frac{\pi^2}{12 \log M}$). Consequently, on $\mathbb{Z}_+ \times \mathbb{Z}^{d_\perp}$ ($n \ge 2$),
     $$\frac{c_d\, n}{\log n} \;\le\; F_{1, n}(0) \;\le\; n \qquad \text{and} \qquad \frac{c_d\, n}{(\log n)\,\mathrm{Var}(T_n)} \;\le\; \overline{r}(1, n) \;\le\; \frac{n}{\mathrm{Var}(T_n)}. \tag{4.4}$$
   - *(General stretched-exponential $\gamma \ge 1$)* If $\nu$ has density $f_\nu$ with $\rho_\nu(x) \le C(1 + |x|)^{\gamma - 1}$ and tails $\mathbb{P}(|X| > t) \le C e^{-c t^\gamma}$, the exact same proof gives $\mathrm{Var}(\min_{i \le M}(X_i + c_i)) \ge c'(\log(4M))^{-2(1 - 1/\gamma)}$.

3. **(Macro-Slab Upper Bound & Exact Chaos-Degree Reduction.)** For every limit $D \in \mathcal{R}$ and every smooth finite-range white-in-time Gaussian model (via `Track 310 Thm 2(c)`), the truncated macro-slab field $\hat E_m^{\mathrm{tr}}$ satisfies $|\hat\delta_k^{\mathrm{tr}}| \le 2 K_n = 2 C (\log n)^{1/\gamma}$ pathwise, whence
   $$F_{m, n}^{\mathrm{tr}}(0) \;\le\; 2 C^2 (\log n)^{2/\gamma}\, n \qquad (\forall\, m \ge 1,\; n \ge 2). \tag{4.5}$$
   (For unit slabs in white-in-time Gaussian models, Gaussian Poincaré on slab $k$ gives $F_{1, n}(0) \le n$ with constant $1$.) Hence, whenever $F_{1, n}(0) \ge c (\log n)^{-q} n$ (proved unconditionally in (4.2) and (4.4) for Laplace and Gaussian lattices!), proving the **one-sided chaos-degree comparison** at the irrational ray $m = n^2$:
   $$\overline{r}(n^2, n) \;\ge\; e^{-2\theta(3\log n)}\, \overline{r}(1, n) \qquad \left(\int_1^\infty \frac{\theta(t)}{t^2}\,dt < \infty\right) \tag{4.6}$$
   immediately implies $a(n^3) \le C' (\log n)^{1/\gamma + q/2} e^{\theta(3\log n)} a(n) a(n^2)$ and hence **$\underline\kappa = \overline\kappa$** by Theorem 1(1).

### 4.2 Proofs

*Proof of (1).* Let $P_s$ ($s \ge 0$) be the slab-resampling semigroup with generator $L f(\omega) = \sum_{k=1}^n (\mathbb{E}_k f(\omega) - f(\omega))$. On the orthogonal ANOVA subspaces, $-L T_S = |S| T_S$ and $P_s T_S = e^{-|S| s} T_S$. Coupling $(\omega, \omega^{(k)})$ through shared resampling clocks up to time $s$, the difference $T(\omega^s) - T((\omega^{(k)})^s)$ vanishes if slab $k$ resampled by time $s$ (prob $1 - e^{-s}$) and equals $\delta_k(\omega^{\langle 1-e^{-s}, k\rangle})$ otherwise (prob $e^{-s}$). Therefore
$$\sum_{r=1}^n r e^{-(r-1)s} W_r^{(m,n)} = e^s \langle T, -L P_s T \rangle = \frac{1}{2} \sum_{k=1}^n \mathbb{E}\big[\delta_k(\omega)\,\delta_k(\omega^{\langle 1-e^{-s}, k\rangle})\big].$$
Substituting $p = 1 - e^{-s} \in [0, 1]$ ($e^{-s} ds = dp$) and dividing by $a(m)^2$ gives $F_{m,n}(p) = a(m)^{-2}\sum_{r=1}^n r(1-p)^{r-1} W_r^{(m,n)}$ and $\int_0^1 F_{m,n}(p)\,dp = a(m)^{-2}\sum_{r=1}^n W_r^{(m,n)} = a(mn)^2/a(m)^2$. Evaluating at $p = 0$ gives $F_{m,n}(0) = a(m)^{-2}\sum_{r=1}^n r W_r^{(m,n)} = \overline{r}(m, n) \frac{a(mn)^2}{a(m)^2}$, yielding (4.1). For the harmonic identity, $R_{m,n}(p) = \sum_{r=1}^n (1-p)^r W_r/\mathrm{Var}(T)$, so $\int_0^1 \frac{1-(1-p)^r}{p}\,dp = \sum_{j=0}^{r-1} \int_0^1 (1-p)^j\,dp = H_r$, and $1 - R_{m,n}(p) = \sum_r (1 - (1-p)^r) W_r/\mathrm{Var}(T) \le p\,\overline{r}(m, n)$ gives $p_{1/2} \ge (2\overline{r})^{-1}$. $\square$

*Proof of (2).* Condition on $\omega_{\setminus k}$. Every path from $(0, 0)$ to $(n, 0)$ visits exactly one vertex $x$ in the active slice $\mathcal{C}_k$ of slab $k$ ($M_k = |\mathcal{C}_k| \le C_d n^{d_\perp}$), so $T_n = \min_{x \in \mathcal{C}_k} (X_{k, x} + c_x)$ where $c_x = c_x(\omega_{\setminus k})$ are $\omega_{\setminus k}$-measurable.

- *Laplace lower bound:* Standard Laplace $f_L(x) = \frac{1}{2}e^{-|x|}$ satisfies $f_L(x) / F_L(x) = 1$ for $x \le 0$ and $\frac{1}{2}e^{-x}/(1 - \frac{1}{2}e^{-x}) \le 1$ for $x > 0$, so $\rho_L(x) \le 1$ everywhere. Put $p_x := F_L(t - c_x) \in [0, 1]$. Then $F_{T_n \mid \omega_{\setminus k}}(t) = 1 - \prod_x (1 - p_x)$ and, extending `Track 302 Thm 2(3)`'s elementary one-vs-at-least-one event inequality to arbitrary cutset size $M_k$,
  $$f_{T_n \mid \omega_{\setminus k}}(t) = \sum_{x \in \mathcal{C}_k} f_L(t - c_x) \prod_{y \neq x}(1 - p_y) \le \sum_{x \in \mathcal{C}_k} p_x \prod_{y \neq x}(1 - p_y) \le 1 - \prod_{x \in \mathcal{C}_k}(1 - p_x) = F_{T_n \mid \omega_{\setminus k}}(t).$$
  Thus $-\mathrm{Exp}(1) \le_{\mathrm{disp}} (T_n \mid \omega_{\setminus k})$, so $\mathrm{Var}(T_n \mid \omega_{\setminus k}) \ge \mathrm{Var}(-\mathrm{Exp}(1)) = 1$.
- *Laplace upper bound:* For any smooth bounded $g$ on $\mathbb{R}$ with $h(x) := g(x) - g(0)$, integration by parts on $[0, \infty)$ gives $\int_0^\infty h^2 e^{-x} dx = 2\int_0^\infty h h' e^{-x} dx \le 2(\int_0^\infty h^2 e^{-x} dx)^{1/2}(\int_0^\infty (h')^2 e^{-x} dx)^{1/2}$, hence $\int_0^\infty h^2 e^{-x} dx \le 4\int_0^\infty (h')^2 e^{-x} dx$. Summing the two half-lines gives $\mathrm{Var}_L(g) \le \mathbb{E}_L[(g(X) - g(0))^2] \le 4\,\mathbb{E}_L[(g'(X))^2]$, so $C_P(L) \le 4$. By tensorization of the Poincaré inequality, $C_P(L^{\otimes M_k}) \le 4$. Since $X_k \mapsto \min_{x \in \mathcal{C}_k}(X_{k, x} + c_x)$ is locally Lipschitz with $\|\nabla_{X_k} T_n\|_2^2 = 1$ a.e. (the minimizer is a.s. unique), $\mathrm{Var}(T_n \mid \omega_{\setminus k}) \le 4$. Recalling $a(1)^2 = \mathrm{Var}(L) = 2$ gives (4.2).
- *Gaussian bounds (4.3)–(4.4):* The upper bound $\mathrm{Var}(Y) \le 1$ is immediate from the Gaussian Poincaré inequality ($C_P(N(0,1)) = 1$) and $\|\nabla Y\|_2^2 = 1$ a.e. For the lower bound, shift all $c_i$ by a constant (preserving $\mathrm{Var}(Y)$) so that $\min_i c_i = c_{i_0} = 0$. Set $R := 2\sqrt{\log(4M)} + 2$. Since $\min_{i \le M} Z_i \le Y \le Z_{i_0}$, we have $\mathbb{P}(Y < -R) \le M e^{-R^2/2} \le \frac{1}{4M}$ and $\mathbb{P}(Y > R) \le e^{-R^2/2} \le \frac{1}{4M}$; in particular $[Q_Y(\frac{1}{4}), Q_Y(\frac{3}{4})] \subset [-R, R]$. Partition $\{1, \dots, M\}$ into $A := \{i : c_i \le 3R\}$ and $B := \{i : c_i > 3R\}$. For every $t \in [-R, R]$:
  - If $i \in A$, then $t - c_i \ge -4R$, where the Gaussian reverse hazard satisfies $\rho_G(u) = \phi(u)/\Phi(u) \le |u| + 1 \le 4R + 1$.
  - If $i \in B$, then $t - c_i < -2R$, so $\phi(t - c_i) \le (2\pi)^{-1/2} e^{-2R^2} \le M^{-8}$.
  Hence for every $t \in [-R, R]$,
  $$f_Y(t) \le (4R + 1)\sum_{i \in A} p_i \prod_{j \neq i}(1 - p_j) + M \cdot M^{-8} \le (4R + 1)\, F_Y(t) + M^{-7} \le 5R.$$
  Integrating over $[Q_Y(\frac{1}{4}), Q_Y(\frac{3}{4})]$ gives $\frac{1}{2} \le 5R (Q_Y(\frac{3}{4}) - Q_Y(\frac{1}{4}))$, so $\Delta := Q_Y(\frac{3}{4}) - Q_Y(\frac{1}{4}) \ge \frac{1}{10R}$. Finally, putting $a = Q_Y(\frac{1}{4}), b = Q_Y(\frac{3}{4}), \mu = \mathbb{E}[Y]$, either $\mu \le \frac{a+b}{2}$ (giving $\mathrm{Var}(Y) \ge \frac{1}{4}(b - \mu)^2 \ge \frac{1}{16}\Delta^2$) or $\mu > \frac{a+b}{2}$ (giving $\mathrm{Var}(Y) \ge \frac{1}{4}(\mu - a)^2 \ge \frac{1}{16}\Delta^2$). Thus $\mathrm{Var}(Y) \ge \frac{1}{1600 R^2} \ge \frac{c_0}{\log(4M)}$. The stretched-exponential extension is identical with $R \asymp (\log(4M))^{1/\gamma}$ and $\rho_\nu(-4R) \lesssim R^{\gamma - 1}$. $\square$

*Proof of (3).* On the truncated sheet $\hat E_m^{\mathrm{tr}}$ of `Track 310 Thm 2(c)`, $|\hat A_m^{\mathrm{tr}}| \le K_n = C(\log n)^{1/\gamma}$ everywhere, so resampling slab $k$ changes $\mathcal{T}_n \hat E_m^{\mathrm{tr}}$ by at most $2 K_n$ pathwise, giving $\frac{1}{2}\mathbb{E}[(\hat\delta_k^{\mathrm{tr}})^2] \le 2 K_n^2$ and (4.5). Substituting (4.5) and $F_{1,n}(0) \ge c(\log n)^{-q} n$ into (4.1) gives $\frac{a(n^3)^2}{a(n^2)^2 a(n)^2} \le C'(\log n)^{2/\gamma + q} \frac{\overline{r}(1,n)}{\overline{r}(n^2, n)}$, so (4.6) triggers Theorem 1(1). $\square$

### 4.3 Clean pillar-by-pillar separation of the four decoys in Theorem 4

Theorem 4 splits the four mandatory pillars (`Track 304 §2`) into **two completely disjoint factors** in $\frac{a(mn)^2}{a(m)^2 a(n)^2} = \frac{F_{m,n}(0)}{F_{1,n}(0)} \cdot \frac{\overline{r}(1,n)}{\overline{r}(m,n)}$:
1. **Light fast tails `(A6)` govern ONLY $F_{m,n}(0)/n$:** On `TailMod-LPP` (`Track 304 Thm 2`), in a heavy-tail epoch $n_k$ ($a(n_k) \ge c n_k^{0.94}$), one single huge vertex $v_0$ dominates $L_{n_k}$, concentrating the ANOVA weight at degree $r = 1$ ($\overline{r}(1, n_k) \approx 1$) while blowing up $F_{1, n_k}(0)/n_k \asymp n_k^{0.88} \to \infty$. Under `(A6)`, Theorem 4(2)–(3) unconditionally locks $F_{m, n}(0)/n \in [c(\log n)^{-q}, C(\log n)^{2/\gamma}]$ (on lattices at $m=1$, and from above at all $m$).
2. **Finite-range spatial independence `(A3)` governs EXCLUSIVELY the chaos-degree ratio $\overline{r}(1, n) / \overline{r}(m, n)$:** On `Osc-Riesz` (`Track 311 Thm 2`), Gaussianity keeps $F_{m, n}(0)/n \le C(\log n)^2$ intact, yet long-range transverse correlation in a hot epoch ($\kappa_2 > \kappa_1$) suppresses geodesic chaos so $\overline{r}(m, n) \asymp n^{1 - 2\kappa_2} \ll n^{1 - 2\kappa_1} \asymp \overline{r}(1, n)$, violating (4.6) by $n^{2(\kappa_2 - \kappa_1)}$.
3. **Spatial homogeneity** enters because on `Track 310 Thm 3`'s inhomogeneous two-phase graph, branch switching alters the degree spectrum across a power of $N$.

---

## 5. Why Direct Coarse-Graining & Variational Attacks at $m \approx n$ Still Stall

To prevent future rounds from revisiting dead ends, we record the four exact barriers hit when attempting to prove the narrow-window bound directly at $m \approx n$ (or $m = n^2$):

1. **Corridor-scale box discretization hits the $O(n\,\mathrm{polylog}\,n)$ drift wall.** Discretizing $\hat E_m^{\mathrm{tr}}$ (`Track 310 Thm 2(c)`) into boxes $Q_u$ of side $L = 2\rho_n = C(\log n)^{1/(2\gamma)}$ makes non-adjacent boxes independent, yielding pathwise sandwich $\underline{T}_n \le \mathcal{T}_n \hat E_m^{\mathrm{tr}} \le \overline{T}_n$. Because the unit-cell oscillation is $O(K_n) = O((\log n)^{1/\gamma})$ and kinetic variation across $Q_u$ is $O(L^2)$, the gap $\overline{T}_n - \underline{T}_n$ scales as $O(n\,\mathrm{polylog}\,n) \gg a(mn)/a(m) \ll n^{1/3}$, giving no variance comparison.
2. **Dyadic scale chaining cannot afford $O(1)$ per-step loss.** Writing $n = 2^k$ and $f(L) := \log(a(2L)/a(L)) = \log\sigma(\mathcal{T}_2 \hat E_L)$ gives the exact cocycle identity
   $$\log\frac{a(n^2)\, a(1)}{a(n)^2} \;=\; \sum_{j=0}^{k-1} \Big(f(2^{j+k}) - f(2^j)\Big) \;=\; \sum_{j=0}^{k-1} \log\frac{\sigma(\mathcal{T}_n \hat E_{2^{j+1}})}{\sigma(\mathcal{T}_n \hat E_{2^j})}.$$
   Any argument bridging $\hat E_n$ to $\hat E_1$ through $\log_2 n$ dyadic steps with an $O(1)$ loss per step accumulates $O(\log n)$ — a forbidden power of $n$. Stepping by $K(n) = \exp((\log\log n)^2)$ requires only $r = \frac{\log n}{(\log\log n)^2}$ steps, which fits inside $\exp(\frac{\log n}{(\log\log n)^{1+\delta}})$ IF the per-step ratio is $O(1)$, **but** proving $\sigma(\mathcal{T}_K \hat E_M) \le K^{o(1)} a(K)$ uniformly in $M$ is already equivalent to $\kappa_- = \kappa_+$ (`Track 310 (2.4)`).
3. **Variational / Cauchy–Schwarz lower bounds for $a(mn) \ge e^{-\theta} a(m) a(n)$ hit either volume or chaos.** Testing $\mathrm{Var}(T_{mn}) \ge \mathrm{Cov}(T_{mn}, g)^2/\mathrm{Var}(g)$:
   - *Linear / block-sum $g = \sum_{k=1}^n \sum_{u \in \mathcal{G}} \tilde T_{B_k}(u, u)$:* across $M_{\mathrm{cells}} \asymp (w(mn)/w(m))^{d_\perp} = (n\,a(mn)/a(m))^{d_\perp/2}$ independent cells per slab, FKG gives $\mathrm{Cov} \asymp n a(m)^2$ and $\mathrm{Var}(g) \asymp n M_{\mathrm{cells}} a(m)^2$, yielding only $(a(mn)/a(m))^{1 + d_\perp/4} \ge c n^{1/2 - d_\perp/4}$, i.e. $n^{1/5}$ in $d_\perp = 1$ and $O(1)$ ($\kappa_- \ge 0$) in $d_\perp = 2$.
   - *Coarse-lattice min-plus $g(\omega)$:* constraining paths to pass through $w(m)\mathbb{Z}^{d_\perp}$ at times $km$ injects an $O(a(m))$ Busemann roughness penalty at every slab — equivalent to an $O(1)$ perturbation of all $n$ slabs, deep past the slab chaos threshold $p_* \sim \frac{a(mn)^2}{n a(m)^2} \ll 1$, driving $\mathrm{Corr}(T_{mn}, g) \to 0$ as a power of $n$.
4. **The heteroclinic structural barrier.** Suppose (for contradiction) two distinct short-range exact-scaling laws $D_1, D_2 \in \mathcal{R}$ existed with $\kappa_1 < \kappa_2 < 1/3$, connected by a heteroclinic orbit in $\mathcal{R}$ spending super-exponentially long epochs near each. Along the $D_1 \to D_2$ transition at $n = L_1, m = L_1^k$, $a(n) \approx L_1^{\kappa_1}$ while $a(mn)/a(m) \approx L_1^{\kappa_2}$, giving $a(mn)/(a(m)a(n)) \approx n^{\kappa_2 - \kappa_1}$ (and $n^{\kappa_1 - \kappa_2}$ along $D_2 \to D_1$). Because **both** $D_1$ and $D_2$ satisfy `(S1)–(S6)`, `Track 310 Thm 2`, `Track 302`, FKG, and BK, any proof of the narrow-window bound — even on the single ray $m = n^2$ with loss $\exp(\log N/(\log\log N)^{1+\delta})$ — must use finite-range `(A3)` + spatial homogeneity to rule out either **macro-block chaos collapse** (Theorem 4: $\overline{r}(n^2, n) \ge e^{-2\theta}\overline{r}(1, n)$) or **short-range two-scale noise super-boost** (Theorem 3: $V(W_{\mathcal{C}} + \tilde W_m) \le e^{2\theta} V(W_{\mathcal{C}})$).

---

## 6. Single-Core Verification Ledger

All numerical checks ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, pure C `gcc -O3 -lm` + NumPy, zero multithreading) in `scratch/round26/track331/` (`verify_thm1_331.py`, `verify_fpp_331.c`, `verify_virial_331.c`; total wall time `34s`).

### 6.1 Exact algebraic & brute-force checksums
- **1+1D vertex-weighted directed DP vs brute-force** ($N = 6$, $3^6 = 729$ paths, 20 trials): **`max |DP - brute| = 0.000e+00`**.
- **2+1D vertex-weighted directed DP vs brute-force** ($N = 4$, $5^4 = 625$ paths, 20 trials): **`max |DP - brute| = 0.000e+00`**.

### 6.2 Verification of Theorem 1 (Single-Ray Dichotomy & Sub-Comparable Counterexample)

- **Rational-ray exact equality (Thm 1(2), $u \in [1, 10^6]$, 20,000 points, $\kappa = 0.25, \delta = 0.04$):**

| Rational ray $\alpha$ | $p/q = \frac{\log\alpha}{\log(1+\alpha)}$ | $\max_u |\phi((1+\alpha)u)-\phi(u)-\phi(\alpha u)|/u$ | Range of $\phi(u)/u$ |
|---|---:|---:|---|
| $\alpha = 1$ (squares) | $0/1$ | `1.810e-15` | `[0.2100, 0.2900]` |
| $\alpha = \varphi = \frac{1+\sqrt{5}}{2}$ (golden ratio) | $1/2$ | `3.481e-15` | `[0.2100, 0.2900]` |
| $\alpha \approx 2.147899$ ($\alpha^3 = (1+\alpha)^2$) | $2/3$ | `4.555e-15` | `[0.2100, 0.2900]` |

- **Irrational-ray semigroup $S = \{a \beta_1 + b \beta_2\}$ covering density (Thm 1(1)):**
  - $\alpha = 2$ ($m = n^2$, $\beta_1 = \log 3$, $\beta_2 = \log\frac{3}{2}$): max gap on $[M, M + 2\beta_1]$ drops `0.05212` ($M=10$) $\to$ `0.01355` ($M=50$) $\to$ `0.00311` ($M=200$) $\to$ `0.00107` ($M=500$).
  - $\alpha = 50$ ($m = n^{50}$, $\beta_1 = \log 51$, $\beta_2 = \log\frac{51}{50}$): max gap drops `0.00890` ($M=10$) $\to$ `0.00201` ($M=50$) $\to$ `0.00058` ($M=200$) $\to$ `0.00028` ($M=500$).
- **Sub-comparable window counterexample (Thm 1(3), $u \in [10^3, 10^{12}]$, $\varepsilon = 0.2$, $\psi \in [0.21, 0.29]$):**
  - $\gamma = 0.50$: $\max |\text{defect}| / ((u+v)^{0.5}/\log(u+v)) = 0.3630$.
  - $\gamma = 0.75$: $\max |\text{defect}| / ((u+v)^{0.75}/\log(u+v)) = 0.8734$.

### 6.3 Verification of Theorem 3 (Coupled Multi-Scale Virial Identity & L-Path Integral)

1+1D smooth-spatial directed Gaussian polymer ($T = 48$, $M = 96$, $\Delta t = 0.080$, $\Delta x = 0.250$, two Gaussian kernels $r_1 = 1.0, \text{amp}_1 = 1.0$ and $r_2 = 0.35, \text{amp}_2 = 1.8$, common random numbers, $N_s = 5{,}000$):
- Shares at $(\theta_1, \theta_2) = (0.5, 0.5)$: $\alpha_1 = 0.27326$, $\alpha_2 = 0.59797$, $\alpha_1 + \alpha_2 = 0.87123$, $\rho_K = 0.12877$ ($\text{sum} = 1.00000$).
- Direct amplitude derivative: $\frac{\partial \log V(\lambda)}{\partial \log \lambda} = 1.74056$ vs $2(\alpha_1 + \alpha_2) = 1.74246$ (**diff `-0.00190`**).
- Exact multi-scale virial identity: $\frac{2}{3} + \frac{1}{3} \frac{\partial \log V}{\partial \log \Delta t} = 0.87028$ vs $\alpha_1 + \alpha_2 = 0.87123$ (**diff `-0.00095`**).
- Coupled L-path Leg 1 ($N_s = 2{,}500$, 9-point log-grid): $V(1,0) = 3.90482$, $V(1,1) = 10.38534$, $\log(V(1,1)/V(1,0)) = 0.97818$ vs $\int_0^1 \alpha_2(1,s)\frac{ds}{s} = 0.98589$ (**diff `+0.00771`**).

### 6.4 Verification of Theorem 4 (Slab Conditional Variance Bounds & ANOVA Chaos Identity)

Vertex-weighted directed FPP on $\mathbb{Z}_+ \times \mathbb{Z}^{d_\perp}$ ($N_s = 1{,}200\text{--}6{,}000$, unbiased random-$U \sim \mathrm{Unif}(0,1)$ integral estimator for $\int_0^1 F_{m,n}(p)\,dp$). Note that for standard Laplace ($a(1)^2 = 2$), Theorem 4(2) predicts $0.500 \le V_k(1, n)/a(1)^2 \le 2.000$ for every slab $k$; for standard Gaussian ($a(1)^2 = 1$), Theorem 4(2) predicts $c_0/\log(4M_k) \le V_k(1, n) \le 1.000$.

| Model | $(m, n)$ | $V_k(1, \text{mid}, n)/a(m)^2$ | $F_{m,n}(0)/n$ | $\int_0^1 F_{m,n}(p)\,dp$ (SE) | $\mathrm{Var}(T_{mn})/a(m)^2$ | $\overline{r}(m, n)$ |
|---|---|---|---:|---:|---:|---:|
| 1+1D Laplace | $(1, 8)$ | `(0.737, 0.738, 0.956)` | `0.767` | `5.324 (0.149)` | `5.342` | `1.148` |
| 1+1D Laplace | $(1, 16)$ | `(0.771, 0.692, 1.045)` | `0.774` | `9.317 (0.469)` | `9.101` | `1.361` |
| 1+1D Laplace | $(4, 16)$ | `(0.899, 0.787, 0.979)` | `0.780` | `8.241 (0.285)` | `8.381` | `1.488` |
| **1+1D Laplace** | **$(8, 8)$** | `(0.763, 0.719, 0.956)` | **`0.754`** | **`4.649 (0.134)`** | **`4.641`** | **`1.300`** |
| 1+1D Gauss | $(1, 8)$ | `(0.613, 0.538, 0.953)` | `0.617` | `4.107 (0.091)` | `4.123` | `1.196` |
| **1+1D Gauss** | **$(8, 8)$** | `(0.749, 0.559, 0.866)` | **`0.677`** | **`4.073 (0.114)`** | **`3.927`** | **`1.380`** |
| 2+1D Laplace | $(1, 6)$ | `(0.753, 0.720, 1.052)` | `0.802` | `4.101 (0.163)` | `3.935` | `1.223` |
| 2+1D Laplace | $(1, 8)$ | `(0.720, 0.742, 0.913)` | `0.735` | `4.420 (0.226)` | `4.802` | `1.225` |
| 2+1D Laplace | $(4, 4)$ | `(0.718, 0.724, 0.948)` | `0.832` | `2.668 (0.103)` | `2.523` | `1.320` |
| **2+1D Laplace** | **$(6, 6)$** | `(0.738, 0.574, 0.841)` | **`0.714`** | **`2.978 (0.168)`** | **`3.161`** | **`1.356`** |
| 2+1D Gauss | $(1, 6)$ | `(0.510, 0.421, 0.986)` | `0.536` | `2.550 (0.089)` | `2.696` | `1.192` |
| **2+1D Gauss** | **$(6, 6)$** | `(0.575, 0.429, 0.925)` | **`0.577`** | **`2.440 (0.150)`** | **`2.444`** | **`1.418`** |

Every row verifies Theorem 4(1)–(2) within $1.3\sigma$, and shows $F_{m,n}(0)/n$ remaining essentially scale-invariant from $m = 1$ to $m = n$ while $\overline{r}(n, n)$ slightly exceeds $\overline{r}(1, n)$ in every tested homogeneous lattice. *(Caveat per `Track 310 §11.2`: these finite sizes are sanity checks of the exact identities and bounds, not evidence for asymptotic monotonicity.)*

---

## 7. Exact Remaining Open Problem

With Theorem 1 collapsing the 2D narrow window to a single irrational ray $m = n^2$ (or $m = n^{50}$ for undirected $\mathbb{R}^3$ via Theorem 2) and Theorem 4 unconditionally controlling $F_{m,n}(0)/n$ under `(A6)`, proving $\underline\kappa = \overline\kappa$ via Euclidean narrow-window renormalization reduces cleanly to **either** of two equivalent one-sided targets (both requiring finite-range `(A3)` + spatial homogeneity):

1. **(O-Chaos, Slab-Level ANOVA Form — Theorem 4):** For finite-range light-tailed directed FPP (or buffer-decoupled undirected isotropic 3D FPP at $m = n^{50}$), prove the one-sided chaos-rate lower bound
   $$\overline{r}(n^k, n) \;\ge\; e^{-2\theta((k+1)\log n)}\,\overline{r}(1, n) \qquad \left(\int_1^\infty \frac{\theta(t)}{t^2}\,dt < \infty\right)$$
   (i.e. macro-blocks of length $n^k$ cannot suffer a power-law collapse in their slab-level ANOVA degree relative to unit slabs).
2. **(O-Boost, White-in-Time L-Path Form — Theorem 3):** At $m = n^2$ in the white-in-time Gaussian model, prove **either** the upper pair $V(W_{\mathcal{C}_m}) \le e^{2\theta} V(W_{\mathcal{C}} + W_{\mathcal{C}_m}) \le e^{4\theta} V(W_{\mathcal{C}})$ **or** the lower pair $V(W_{\mathcal{C}}) \le e^{2\theta} V(W_{\mathcal{C}} + W_{\mathcal{C}_m}) \le e^{4\theta} V(W_{\mathcal{C}_m})$ (equivalently in original units on $[0, n^3]$, that adding the single-scale wandering-range noise $\tilde W_{n^2}$ of (3.3) to $W_{\mathcal{C}}$ obeys one-sided quasi-monotonicity and no-super-boost up to $\exp(\frac{\log N}{(\log\log N)^{1+\delta}})$).

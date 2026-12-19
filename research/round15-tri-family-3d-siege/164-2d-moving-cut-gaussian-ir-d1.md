# Track 164: Lifting Moving-Cut Hyperuniformity and Branch Synchronization to the 2+1D Gaussian Infrared Limit

## 0. Executive Summary and Honest Verdict

**Target.** In the self-similar 2+1D ($d_\perp = 2$) directed continuum FPP limit of Track 159 §§1, 7, prove the zero-margin Gaussian infrared vanishing
$$
\liminf_{W \to \infty} W^2 \mathcal I(W) = 0, \qquad
\mathcal I(W) = \sum_{j \ge 1} 2^{-j} \int_{\mathbb R^2} e^{-W^2 |k|^2}\,d\sigma_t^{F_j}(k), \qquad W = w(t),
\tag{0.1}
$$
corresponding to Track 159 (36a)–(36b) at the CLT threshold $d = 1$. By Track 159 Theorem 7.1 and Corollary 7.2, proving (0.1) along even one sequence $W_k \to \infty$ would immediately upgrade to whole-ball affine-quotient total variation mixing (TI) strictly past $d = 1$ (rate $O_{L^p}(W^{-1-\epsilon})$ for all $p < \infty$).

**Honest Verdict.** **Equation (0.1) does NOT close by lifting Track 138 §§3–4 and Track 159 Lemma 7.5.** Our analysis uncovers the exact structural barrier separating 1+1D from 2+1D, proves **five rigorous theorems** that resolve the geometry of moving cuts, fixed-depth bifurcation flags, and critical-circle $K_b$-eigenvectors in 2+1D, and isolates the exact minimal open inequalities for both $d = 1$ and $d = \beta = 2(1-\alpha)$ ($= 11/9$ at $\kappa = 7/29$).

### Summary of Proved Results

| Result | Statement (Informal) | Status |
| --- | --- | --- |
| **Theorem 1** (§2) | Exact shear-gradient identity $\nabla_x (M_t F)(\tau_x h) = -t^{-1} \mathbb E_D[\sum_i f_i Z_h(x+x_i)]$ and exact gradient spectral dichotomy: (TI) clears $d \in (0,s)$ iff $\liminf W^{2(d-\gamma)} \|\mathcal R_W^{F_j}\|_2^2 = 0$. | **Proved** |
| **Theorem 2** (§3) | Exact 2+1D layer-cake moving-cut formula (no Monge, no BV), exact deterministic coarea identity for two-origin shock probability ($c W^{-1} \le p_{\rm shock}(W) \le C_\epsilon W^{-\alpha} p_{\rm disj}(W)^{1-\epsilon}$, giving $p_{\rm disj}(W) \ge c_\epsilon W^{-\gamma-\epsilon}$), and proof of the **macroscopic $W^\alpha$ dimensional deficit** in 2+1D vs 1+1D. | **Proved** |
| **Theorem 3** (§4) | (a) Unconditional multi-well lower bound on the Gaussian-averaged depth-$t$ bifurcation probability $\mathcal A_{\rm shock}(H)$: either $p_{\rm shock}(W) \gg W^{-1}$ or $W^2 \mathrm{Var}_H(\mathcal A_{\rm shock}(H)) \ge c > 0$, ruling out separate bounds on the two terms of Track 159 (41); (b) renewal-pinning no-go for lifting *Braids* fixed-site exchange to $\mathcal R_W^F$. | **Proved** |
| **Theorem 4** (§5) | Exact structural properties of $K_b$-eigenvectors $V \in \mathcal V_d^{\rm aff}$: continuous semigroup diagonalization $K_c V = c^{-\Delta} V$, spectral-measure monotonicity $c^{-2\mathrm{Re}(\Delta)} \sigma_V(cE) \le \sigma_V(E)$, exact Gaussian Jensen-Pythagoras increment identity, exact tilt-translation covariance $V(H + v\cdot \mathrm{id}) = V(\tau_{-v} H)$, and the **Static-CLT Dichotomy** (sub-$(\log L)^2$ time-zero CLT kills all $|\lambda| > b^{-1}$ and all nontrivial Jordan blocks on $|\lambda| = b^{-1}$). | **Proved** |
| **Theorem 5** (§6) | Under the time-zero Static-CLT upper bound $\limsup_{L\to\infty} L^2 \int e^{-L^2|k|^2} d\sigma_0^{F_j}(k) < \infty$, every remaining simple critical eigenvector $V = P_\lambda F_j$ on $|\lambda| = b^{-1}$ satisfies: (a) an **exact local conservation law** under confined-action resampling (via Bessel's inequality and *Braids* separated-action independence), (b) **exact null-Lagrangian invariance** under all compact perturbations $\psi \le 0$ (via Track 159 (34)), and (c) **exact boundary determination** of $R^{-1}\int_{B_R} V(\tau_y H)\,dy$ by $\mathcal F_{\rm out}(B_{0.9R})$ to accuracy $O_{L^2}(R^{-5})$ (via $h_{\rm min} = \min(H, \widetilde H)$), excluding all $L^2$-flux divergences and Jacobian null Lagrangians. | **Proved** |

### Why Track 138 §§3–4 Worked in 1+1D and Hits a Macroscopic Wall in 2+1D

In transverse dimension $d_\perp$ with roughness $\alpha = 2\kappa/(1+\kappa)$, slope exponent $\gamma = 1 - \alpha$, and dynamic exponent $z = 1/\xi = 1 + \gamma = 2 - \alpha$:
- In **1+1D** ($d_\perp = 1$, $\kappa = 1/3$, $\alpha = 1/2$, $\gamma = 1/2$, $z = 3/2$): **the slope exponent $\gamma = 1/2$ coincides with the CLT exponent $d_\perp/2 = 1/2$**, and $t^{-1} = W^{-3/2} = W^{-1-d_\perp/2}$. Furthermore, Monge monotonicity gives $\mathbb E|Z_H(e_1) - Z_H(0)| = \mathbb E[Z_H(e_1) - Z_H(0)] = 1$ identically. Hence the unsigned first-variation / moving-cut bound already sits **on** the CLT threshold with **zero deficit**, so any unspecified positive renewal exponent $W^{-c}$ from Track 138 §4 breaks the $d = 1/2$ barrier.
- In **2+1D** ($d_\perp = 2$, $1/5 < \kappa < 1/4$; benchmark $\kappa = 7/29$, $\alpha = 7/18$, $\gamma = 11/18$, $\beta = 11/9$, $z = 29/18$): **$\gamma < d_\perp/2 < \beta$** ($11/18 < 1 < 11/9$). Even if the 2D shock set had optimal 1D length $p_{\rm shock}(W) = O(W^{-1})$ (which itself is unproved without Monge), the factor $t^{-1} = W^{-2+\alpha}$ misses the $d = 1$ gradient target $W^{-2}$ by a **macroscopic power $W^\alpha = W^{7/18}$** (and misses $d = \beta$ by $W^\gamma = W^{11/18}$). An unspecified renewal exponent $W^{-c_{\rm ren}}$ from Track 159 Lemma 7.5 cannot bridge $W^\alpha$.

---

## 1. Setup, Inputs, and Exact Exponent Dictionary

We work in the exact self-similar 2+1D continuum directed metric setting of Track 159 §§1, 7 (relative to the companion inputs of *Rays*, *Braids*, *Midpoints*, and *Pairs* specified in Track 159 §1). Let $x, y \in \mathbb R^2$, $D_{s,t}(x,y) = |y-x|^2/(2(t-s)) + S_{s,t}(x,y)$, and $(T_{s,t} h)(y) = \inf_{x \in \mathbb R^2}(h(x) + D_{s,t}(x,y))$. Let $\tau_x h(\cdot) = h(x + \cdot) - h(x)$ be the anchored spatial shift, $\mu$ the unique stationary zero-slope increment law of *Rays* Theorem A, $M_t F(h) = \mathbb E F(T_{0,t} h)$, and $\mathcal P_t F = M_t F - \mu F$. Write
$$
q(t) = t^\kappa, \quad w(t) = t^\xi, \quad 2\xi = 1+\kappa, \quad
\alpha = \frac{\kappa}{\xi} = \frac{2\kappa}{1+\kappa}, \quad
\gamma = 1 - \alpha, \quad \beta = 2\gamma, \quad z = \frac{1}{\xi}.
\tag{1.1}
$$
We assume $1/5 < \kappa < 1/4$ (benchmark $\kappa = 7/29$: $\xi = 18/29$, $\alpha = 7/18$, $\gamma = 11/18$, $\beta = 11/9$, $z = 29/18$). Note the exact algebraic identities valid for all $\kappa \in (0, 1)$:
$$
z = 1 + \gamma = 2 - \alpha, \qquad z - \alpha = \beta = 2\gamma, \qquad \frac{w(t)}{t} = \theta_t = W^{-\gamma}, \qquad W = w(t).
\tag{1.2}
$$
Recall Track 159 §7.1: for $b \ge 2$, the fixed-scale renormalization operator is
$$
(K_b F)(h) = \mathbb E F\big(S_b T_{0, 1-b^{-z}} h\big), \qquad (S_b g)(y) := b^\alpha\big(g(y/b) - g(0)\big).
\tag{1.3}
$$
It acts boundedly on the Banach space $\mathcal X_{s,m}$ ($s > \max(2, \beta)$, e.g. $s = 6$, $m = 14$, $\alpha < a < \alpha + s/m$, with state space $\{h \in C(\mathbb R^2) : h(0) = 0,\ h(x) \ge -N(1+|x|)^a\} \cup \{\delta_0\}$ and atomic weight $E_R(h) = (1 + R^{-\alpha} \sup_{B_R}(-h))^m$), satisfies $r_{\rm ess}(K_b) \le b^{-s}$, preserves $\mu$, obeys $K_b K_c = K_{bc}$, and satisfies the zero-nullity transfer (Track 159 (33)): $F = 0$ $\mu$-a.s. $\implies K_b F \equiv 0$ pointwise on every state.

For a bounded smooth affine-invariant cylinder functional $F(h) = f((h(x_j))_{j=1}^m)$ on $B_1$ (with $f \in C_b^\infty(\mathbb R^m)$ invariant under adding $(c + v\cdot x_j)_{j=1}^m$ for all $c \in \mathbb R$, $v \in \mathbb R^2$; hence $\sum_{i=1}^m f_i = 0$ and $\sum_{i=1}^m f_i x_i = 0$ where $f_i = \partial_i f$), let $\sigma_t^F$ be the nonnegative covariance spectral measure of $x \mapsto \mathcal P_t F(\tau_x H)$ under $H \sim \mu$:
$$
\mathrm{Cov}_\mu\big(M_t F(\tau_x H), M_t F(\tau_y H)\big) = \int_{\mathbb R^2} e^{i k\cdot(x-y)}\,d\sigma_t^F(k).
\tag{1.4}
$$
Let $g_L(x) = (2\pi L^2)^{-1} e^{-|x|^2/(2L^2)}$ (so $\widehat{g_L}(k) = e^{-L^2|k|^2/2}$) and define the Gaussian spatial average $A_L^F(h) := \int_{\mathbb R^2} g_L(x) F(\tau_x h)\,dx$. By Plancherel,
$$
I_F(W) := \int_{\mathbb R^2} e^{-W^2 |k|^2}\,d\sigma_t^F(k)
= \mathrm{Var}_\mu\big(M_t A_W^F(H)\big)
= \frac{1}{4\pi W^2} \int_{\mathbb R^2} e^{-|z|^2/(4W^2)}\,\mathrm{Cov}_\mu\big(M_t F(H), M_t F(\tau_z H)\big)\,dz.
\tag{1.5}
$$
By Track 159 Corollary 7.2 and (36b), for any $d \in (0, s)$, whole-ball (TI) holds strictly past $d$ if and only if $\liminf_{W\to\infty} W^{2d} I_{F_j}(W) = 0$ for each $F_j$ in a countable Fourier determining system on rational stencils in $B_1$ containing $0, e_1, e_2$.

---

## 2. Exact Shear-Gradient Identity and the Gradient Spectral Dichotomy

In 1+1D, Track 138 §3 differentiated an interpolated profile $h_\lambda = h_0 + \lambda d_0$ and used a flat-input shear derivative (Track 138 Lemma 3.2) to produce a mean-zero local observable at the moving cut. In 2+1D, applying shear directly to an arbitrary continuous profile $h$ yields an exact pointwise identity relating the spatial gradient of $M_t F$ to the spread of minimizing origins $Z_h$.

**Theorem 1 (Exact Shear-Gradient Identity and Gradient Spectral Dichotomy).**
*Let $F(h) = f((h(x_j))_{j=1}^m)$ be a smooth bounded affine-invariant cylinder functional with $\{x_1, \dots, x_m\} \subset B_1$.*

*(a) For every deterministic continuous profile $h$ with sublinear growth $N(h) := 1 + \sup_x |h(x)-h(0)|/(1+|x|)^a < \infty$ ($\alpha < a < 1$), every $t > 0$, and every $x \in \mathbb R^2$, let $Z_h(y) \in \mathbb R^2$ denote the a.s. unique minimizing origin at time $0$ for $(T_{0,t} h)(y) = \inf_z (h(z) + D_{0,t}(z,y))$. Then $x \mapsto (M_t F)(\tau_x h)$ is $C^\infty$ and satisfies*
$$
\nabla_x (M_t F)(\tau_x h)
= -\frac{1}{t}\,\mathbb E_D\left[\sum_{i=1}^m f_i\big((T_{0,t} h(x + x_j))_{j=1}^m\big)\,Z_h(x + x_i)\right].
\tag{2.1}
$$

*(b) Define the Gaussian-averaged first-variation vector*
$$
\mathcal R_W^F(H) := \mathbb E_D\left[\int_{\mathbb R^2} g_W(x)\,\sum_{i=1}^m f_i\big((T_{0,t} H(x + x_j))_{j=1}^m\big)\,Z_H(x + x_i)\,dx\right],
\qquad W = w(t),
\tag{2.2}
$$
*and the normalized gradient spectral integral $\mathcal J_F(W) := \int_{\mathbb R^2} W^2 |k|^2 e^{-W^2 |k|^2}\,d\sigma_t^F(k)$. Then*
$$
\mathcal J_F(W) = W^2 \left\|\int_{\mathbb R^2} g_W(x)\,\nabla_x (M_t F)(\tau_x H)\,dx\right\|_{L^2(\mu)}^2
= W^{-2\gamma}\,\big\|\mathcal R_W^F(H)\big\|_{L^2(\mu)}^2.
\tag{2.3}
$$
*For any $d \in (0, s)$, whole-ball (TI) holds strictly past $d$ if and only if for each $F_j$ in the countable determining family,*
$$
\liminf_{W \to \infty} W^{2d} \mathcal J_{F_j}(W) = 0
\quad\Longleftrightarrow\quad
\liminf_{W \to \infty} W^{2(d - \gamma)} \big\|\mathcal R_W^{F_j}(H)\big\|_{L^2(\mu)}^2 = 0.
\tag{2.4}
$$

*Proof.*
**(a)** Smoothness of $x \mapsto (M_t F)(\tau_x h)$ follows from Track 159 Theorem 2.1 (after restricting origins to a logarithmic ball with superpolynomially small error using $N(h) < \infty$ and Track 159 (1)). For $v \in \mathbb R^2$, put $h_v(z) := h(z) + v\cdot z$. By exact parabolic shear invariance of $D_{0,t}$,
$$
(T_{0,t} h_v)(y) \stackrel{\rm law}{=} (T_{0,t} h)(y - t v) + v\cdot y - \frac{t}{2}|v|^2.
$$
Because $F$ is invariant under adding $c + v\cdot y$, we have identically for all $v \in \mathbb R^2$ and $x \in \mathbb R^2$:
$$
(M_t F)(\tau_x h_v) = (M_t F)(\tau_{x - t v} h).
\tag{2.5}
$$
Differentiating the right-hand side with respect to $v$ at $v = 0$ yields $-t\,\nabla_x (M_t F)(\tau_x h)$. For the left-hand side, for each realization of $D_{0,t}$ and each $y$, the function $v \mapsto u_v(y) := (T_{0,t} h_v)(y) = \inf_z (h(z) + v\cdot z + D_{0,t}(z,y))$ is concave in $v$. By quadratic domination, Track 159 (1), and $N(h) < \infty$, on $|v| \le 1$ all minimizing origins $Z_{h_v}(x + x_i)$ lie in a random ball of radius $C_{t,x}(1 + N(h) + U)^C$ having all finite moments, giving a uniform integrable Lipschitz constant for $v \mapsto F((u_v(x+x_j))_j)$ on $|v| \le 1$. By Track 159 (7) applied to the priced trip on $[0,t]$ with initial price $h$ and terminal site $x + x_i$, the minimizing origin $Z_h(x+x_i)$ is unique almost surely over $D_{0,t}$ for each $i = 1, \dots, m$. Hence $v \mapsto u_v(x+x_i)$ is differentiable at $v = 0$ almost surely with gradient $Z_h(x+x_i)$. Dominated convergence and the chain rule give
$$
\nabla_v (M_t F)(\tau_x h_v)\Big|_{v=0}
= \mathbb E_D\left[\sum_{i=1}^m f_i\big((T_{0,t} h(x+x_j))_j\big)\,Z_h(x+x_i)\right],
$$
proving (2.1).

**(b)** Integrating (2.1) against $g_W(x)\,dx$ gives $\int g_W(x) \nabla_x (M_t F)(\tau_x H)\,dx = -t^{-1} \mathcal R_W^F(H)$. By Plancherel, the squared $L^2(\mu)$ norm of $\int g_W(x) \nabla_x (M_t F)(\tau_x H)\,dx$ is $\widetilde{\mathcal J}_F(W) := \int_{\mathbb R^2} |k|^2 e^{-W^2 |k|^2}\,d\sigma_t^F(k)$. Multiplying by $W^2$ and using $W^2 / t^2 = W^{2 - 2z} = W^{-2\gamma}$ from (1.2) yields (2.3).

For the equivalence (2.4): if (TI) holds strictly past $d$, then $\sigma_t^{F_j}(\mathbb R^2) = \mathrm{Var}_\mu(M_t F_j) = O(W^{-2d - 2\epsilon})$. Since $u e^{-u} \le e^{-1}$ for all $u \ge 0$, we have $\mathcal J_{F_j}(W) \le e^{-1} \sigma_t^{F_j}(\mathbb R^2) = O(W^{-2d-2\epsilon})$, so $W^{2d} \mathcal J_{F_j}(W) \to 0$.

Conversely, suppose (TI) fails to hold strictly past $d$. By Track 159 Corollary 7.2, some $F = F_j$ has a nonzero spectral projection onto the finite-dimensional generalized eigenspace $\mathcal V_d = \mathrm{Ran}(P_{|\lambda| \ge b^{-d}})$ of $K_b$ on $\mathcal X_{s,m}$ (with $F - \mu F$ centered, so $\mu(v) = 0$ for all $v \in \mathcal V_d$). Let $t_n = b^{nz} - 1$, $W_n = w(t_n) \sim b^n$. In macroscopic units $b^n$, the rescaled conditional prediction is $K_b^n(F - \mu F)$, and
$$
\widetilde{\mathcal J}_F(W_n) = b^{-2n}\,\big\|\nabla\big(g_{W_n/b^n} * K_b^n(F - \mu F)\big)\big\|_{L^2(\mu)}^2.
$$
As $n \to \infty$, $W_n / b^n \to 1$, so the operators $T_n v := \nabla(g_{W_n/b^n} * v)$ converge strongly on $L^2(\mu)$ to $T_\infty v := \nabla(g_1 * v)$, whose Fourier multiplier is $i k e^{-|k|^2/2}$. If $T_\infty v = 0$ for a centered $v \in L^2(\mu)$, then $\int |k|^2 e^{-|k|^2}\,d\sigma_v(k) = 0$, so $\sigma_v$ is supported on $\{0\}$, meaning $U_x v = v$ a.s. for all $x \in \mathbb R^2$. By *Rays* Proposition `cone` (cf. Track 159 §7.2), bounded local observables decorrelate with power $O(|x|^{-a_0})$ under $\mu$, so $\mu$ is spatially mixing and hence spatially ergodic; thus $v = \mu(v) = 0$. Therefore $T_\infty$ is injective on $\mathcal V_d$. By Track 159 (33), $\|\cdot\|_{L^2(\mu)}$ is a norm on the finite-dimensional space $\mathcal V_d$, so by compactness of its unit sphere $\inf_{v \in \mathcal V_d, \|v\|_2=1} \|T_n v\|_2 \ge c_1 > 0$ for all large $n$. By finite Jordan form, $\|P_{|\lambda|\ge b^{-d}} K_b^n(F - \mu F)\|_{L^2(\mu)} \ge c_2 b^{-nd}$ while the complementary part is $o(b^{-nd})$ in $L^2(\mu)$. Hence $\widetilde{\mathcal J}_F(W_n) \ge c_3 W_n^{-2(d+1)}$ for all large $n$.

Finally, $t \mapsto \widetilde{\mathcal J}_F(w(t)) = \int |k|^2 e^{-w(t)^2 |k|^2}\,d\sigma_t^F(k)$ is **monotonically nonincreasing** in $t$: for $u > 0$, $M_u$ commutes with spatial translations and contracts $L^2(\mu)$, so $\sigma_{t+u}^F \le \sigma_t^F$ as positive measures, while $w(t+u) > w(t)$ decreases $e^{-w(t)^2 |k|^2}$ pointwise. For any $W \in [W_{n-1}, W_n]$, monotonicity gives $\widetilde{\mathcal J}_F(W) \ge \widetilde{\mathcal J}_F(W_n) \ge c_3 W_n^{-2(d+1)} \ge c_4 W^{-2(d+1)}$, hence $W^{2d} \mathcal J_F(W) = W^{2(d+1)} \widetilde{\mathcal J}_F(W) \ge c_4 > 0$ for all large $W$. $\square$

### Exponent Dictionary of Theorem 1

Because $\sum_{i=1}^m f_i = 0$, the integrand of $\mathcal R_W^F(H)$ in (2.2) vanishes identically whenever $Z_H(x + x_1) = \cdots = Z_H(x + x_m)$, i.e. away from the **competition shock set**
$$
\mathcal S_t(H) := \big\{x \in \mathbb R^2 : Z_H(\cdot) \text{ is nonconstant on } x + B_1\big\},
\qquad p_{\rm shock}(W) := \mathbb P\big(0 \in \mathcal S_t(H)\big).
\tag{2.6}
$$
Comparing the requirement (2.4) across thresholds $d$ reveals the exact gap:
- **At $d = \gamma = 1 - \alpha$** (benchmark $11/18$): requires $\|\mathcal R_W^F(H)\|_2 = o(1)$ (zero power decay in $\mathcal R_W^F$).
- **At $d = 1$** (2+1D CLT barrier): requires $\|\mathcal R_W^F(H)\|_2 = o(W^{-(1-\gamma)}) = o(W^{-\alpha}) = o(W^{-7/18})$.
- **At $d = \beta = 2\gamma$** (benchmark $11/9$): requires $\|\mathcal R_W^F(H)\|_2 = o(W^{-\gamma}) = o(W^{-11/18})$.

In 1+1D, $\gamma = 1/2 = d_\perp / 2$, so the first two thresholds collapse into one ($o(1)$ suffices for $d = 1/2$). In 2+1D, they separate by $\alpha = 7/18$.

---

## 3. Exact 2+1D Layer-Cake Cut Formula, Coarea Shock Bounds, and the $W^\alpha$ Deficit

In Track 138 §3.2, the 1D moving-cut representation relied on Monge monotonicity to bound the 1D total variation $|d d_0|([-RW, RW]) \le C W^\alpha$ of $d_0 = T_{0,t}^{(1)} H_1 - T_{0,t}^{(1)} H_0$ and to convert $\{Z_\lambda > a_0\}$ into a half-line $(Y_\lambda(a_0), \infty)$. In 2+1D, $d_0$ need not even lie in $BV_{\rm loc}(\mathbb R^2)$ (and even for a smooth profile of amplitude $W^\alpha$ on $B_W$, $\int_{B_W} |\nabla d_0| \sim W^{1+\alpha}$, not $W^\alpha$). Nevertheless, the **layer-cake representation** bypasses BV and Monge entirely — and exposes the exact dimensional deficit.

**Theorem 2 (2+1D Layer-Cake Cut Formula, Coarea Shock Bounds, and the $W^\alpha$ Deficit).**
*(a) (Exact 2+1D layer-cake formula without Monge or BV.) Let $h_0, h_1$ be any two continuous profiles with $N(h_0), N(h_1) < \infty$, set $d_0 = h_1 - h_0$ and $h_\lambda = h_0 + \lambda d_0$ ($\lambda \in [0, 1]$), and write $E_s := \{z \in \mathbb R^2 : d_0(z) > s\}$ and $U_\lambda(E_s) := \{y \in \mathbb R^2 : Z_\lambda(y) \in E_s\}$ for the transported superlevel region under $T_{0,t} h_\lambda$. Then for every smooth bounded affine-invariant $F(h) = f((h(x_j))_{j=1}^m)$ on $B_1$,*
$$
M_t A_W^F(h_1) - M_t A_W^F(h_0) = \int_0^1 \int_{-\infty}^{\infty} D_\lambda(E_s)\,ds\,d\lambda,
\tag{3.1}
$$
*where*
$$
D_\lambda(E_s) := \mathbb E_D\left[\int_{\mathbb R^2} g_W(x)\,\sum_{i=1}^m f_i\big((T_{0,t} h_\lambda(x+x_j))_{j=1}^m\big)\,\mathbf 1_{x + x_i \in U_\lambda(E_s)}\,dx\right].
\tag{3.2}
$$
*For each $s \in \mathbb R$, the integrand of $D_\lambda(E_s)$ vanishes outside the unit neighborhood of the transported boundary $\partial U_\lambda(E_s) \subset \mathcal S_t(h_\lambda)$.*

*(b) (Unconditional origin-jump and coarea bounds.) For every $t > 0$ and $W = w(t) \ge 1$:*
1. *By stationarity of $x \mapsto Z_H(x) - x$,*
$$
\mathbb E\big[Z_H(e_1) - Z_H(0)\big] = e_1, \qquad
\mathbb E\big|Z_H(e_1) - Z_H(0)\big| \ge 1,
\tag{3.3}
$$
*and consequently $p_{\rm shock}(W) \ge c\,W^{-1}(\log(2+W))^{-C}$.*
2. *For any two deterministic origins $z_1, z_2 \in \mathbb R^2$ at time $0$, writing $f(y) = D_{0,t}(z_1, y) - D_{0,t}(z_2, y)$ and $S(z_1, z_2) = \{y : f \text{ is nonconstant on every neighborhood of } y\}$, we have the exact deterministic coarea identity*
$$
\int_{-\infty}^{\infty} \mathbb P\big(\overline B_1 \text{ meets } \{f = c\}\big)\,dc
= \mathbb E\big[\mathrm{osc}_{\overline B_1}(f)\big].
\tag{3.4}
$$
*When $|z_1 - z_2| = W$, this implies for every $\epsilon > 0$:*
$$
\frac{1}{W^\alpha} \int_{-C W^\alpha}^{C W^\alpha} \mathbb P\big(\overline B_1 \text{ meets } \{f = c\}\big)\,dc
\le C_\epsilon\,W^{-\alpha}\,\mathbb P\big(\overline B_1 \text{ meets } S(z_1, z_2)\big)^{1-\epsilon},
\tag{3.5}
$$
*and conversely $\mathbb P(\overline B_1 \text{ meets } S(z_1, z_2)) \ge c_\epsilon W^{-\gamma - \epsilon}$ (giving an independent short proof of the upper bound $A \le \gamma$ from Rays Theorem C).*

*(c) (Macroscopic $W^\alpha$ deficit of unsigned first-variation and layer-cake bounds.) Even under the optimal 1D-interface assumption $p_{\rm shock}(W) = O(W^{-1})$ (equivalently $\mathbb E|Z_H(e_1) - Z_H(0)| = O(1)$):*
- *The unsigned bound on (2.2) is $\mathbb E\int g_W(x) |\sum_i f_i Z_H(x+x_i)|\,dx \gtrsim W \cdot p_{\rm shock}(W) \gtrsim 1$, so (2.1) yields $\|\int g_W \nabla_x M_t F\|_2 \lesssim t^{-1} = W^{-2 + \alpha}$, missing the $d = 1$ threshold $W^{-2}$ by **$W^\alpha$** ($= W^{7/18}$) and $d = \beta$ by **$W^\gamma$** ($= W^{11/18}$).*
- *In (3.1), $|d_0|$ has typical oscillation $O(W^\alpha)$ on $B_{CW}$ (effective $s$-range length $O(W^\alpha)$), while $|D_\lambda(E_s)| \le C_F p_{\rm shock}(W)$, giving the identical unsigned bound $O(W^\alpha p_{\rm shock}(W)) \gtrsim W^{-\gamma}$, again missing $d = 1$ ($o(W^{-1})$) by **$W^\alpha$** and $d = \beta$ by **$W^\gamma$**.*

*Proof.*
**(a)** As in Track 138 §3.3, for fixed $D_{0,t}$ and $y$, $\lambda \mapsto (T_{0,t} h_\lambda)(y)$ is concave and globally Lipschitz on $[0, 1]$ by uniform localization of optimizing origins $Z_\lambda(y)$ for $y$ in any compact ball (from $N(h_0), N(h_1) < \infty$ and Track 159 (1)). At differentiability points in $\lambda$, every optimizing origin gives the same derivative $d_0(Z_\lambda(y))$. By the chain rule and Fubini (justified by the Gaussian decay of $g_W$ and polynomial localization moments),
$$
M_t A_W^F(h_1) - M_t A_W^F(h_0)
= \int_0^1 \mathbb E_D\left[\int_{\mathbb R^2} g_W(x)\,\sum_{i=1}^m f_i\big((T_{0,t} h_\lambda(x+x_j))_j\big)\,d_0(Z_\lambda(x+x_i))\,dx\right]\,d\lambda.
$$
Insert the layer-cake identity $d_0(z) = \int_{-\infty}^\infty (\mathbf 1_{d_0(z) > s} - \mathbf 1_{0 > s})\,ds$ (valid pointwise for all $z \in \mathbb R^2$ with $\int |\mathbf 1_{d_0(z) > s} - \mathbf 1_{0 > s}|\,ds = |d_0(z)|$). Since $\sum_{i=1}^m f_i = 0$, the $-\mathbf 1_{0 > s}$ term cancels identically before integrating in $s$. Fubini applies because $\int_{\mathbb R^2} g_W(x) \sum_i |f_i|\,|d_0(Z_\lambda(x+x_i))|\,dx$ has finite expectation by localization and sublinear growth of $d_0$. This proves (3.1)–(3.2). If $x + B_1$ is disjoint from $\partial U_\lambda(E_s)$, then $\mathbf 1_{x + x_i \in U_\lambda(E_s)}$ is constant in $i$, so $\sum_i f_i \mathbf 1_{x + x_i \in U_\lambda(E_s)} = 0$.

**(b)** For (3.3), by spatial translation invariance of $(H, D_{0,t})$, $Z_H(x) - x \stackrel{\rm law}{=} Z_H(0)$ for every $x \in \mathbb R^2$, with finite moments of all orders. Hence $\mathbb E[Z_H(e_1) - Z_H(0)] = e_1$, so $\mathbb E|Z_H(e_1) - Z_H(0)| \ge 1$. On $\{Z_H(e_1) \ne Z_H(0)\}$, $|Z_H(e_1) - Z_H(0)| \le C W (\log(2+W))^C$ outside an event of probability $O(W^{-10})$ (by Track 159 (1) and stationary tails). Cauchy-Schwarz on the tail gives $1 \le C W (\log(2+W))^C p_{\rm shock}(W) + O(W^{-4})$, yielding $p_{\rm shock}(W) \ge c W^{-1}(\log(2+W))^{-C}$.

For (3.4), since $f$ is continuous on the connected compact ball $\overline B_1$, the intermediate value theorem gives $\{c \in \mathbb R : \overline B_1 \text{ meets } \{f = c\}\} = [\min_{\overline B_1} f, \max_{\overline B_1} f]$, whose Lebesgue measure is $\mathrm{osc}_{\overline B_1}(f)$. Taking expectation and applying Tonelli proves (3.4).

For (3.5), note that $\mathrm{osc}_{\overline B_1}(f) = 0$ on the complement of $\{\overline B_1 \text{ meets } S(z_1, z_2)\}$, while on the full probability space $\mathrm{osc}_{\overline B_1}(f) \le \mathrm{osc}_{\overline B_1}(D_{0,t}(z_1,\cdot)) + \mathrm{osc}_{\overline B_1}(D_{0,t}(z_2,\cdot))$ has bounded $L^p$ norms uniformly in $t$ (by *Rays* Lemma `profiles` after parabolic shear, since $|z_1 - z_2|/t = W/t = \theta_t \to 0$). Hölder's inequality with exponent $1/(1-\epsilon)$ gives $\mathbb E[\mathrm{osc}_{\overline B_1}(f)] \le C_\epsilon \mathbb P(\overline B_1 \text{ meets } S(z_1, z_2))^{1-\epsilon}$, proving (3.5).

Conversely, set $z_1 = -W e_1$, $z_2 = W e_1$. By scaling and shear, $f(y) = -2 W t^{-1} y_1 + S_{0,t}(z_1, y) - S_{0,t}(z_2, y)$, where the kinetic drift across $[-L W, L W] \times [-W, W]$ is $4 L W^2 / t = 4 L W^\alpha$. Choosing $L$ a sufficiently large fixed constant, on an event of probability at least $1/2$, for every $c \in [-W^\alpha, W^\alpha]$ and every $y_2 \in [-W, W]$, we have $f(-L W, y_2) > c > f(L W, y_2)$. Thus every horizontal segment $[-L W, L W] \times \{y_2\}$ hits $\{f = c\}$, so the number $N_1(c)$ of unit-grid squares in $[-L W, L W] \times [-W, W]$ meeting $\{f = c\}$ is at least $c_1 W$. Summing (3.4) over the $O(L W^2)$ unit squares in the rectangle (each having the same expected oscillation up to uniform shear bounds) gives
$$
c_2 W^{1 + \alpha} \le \int_{-W^\alpha}^{W^\alpha} \mathbb E[N_1(c)]\,dc
\le C L W^2\,\sup_{y \in [-LW, LW]\times[-W,W]} \mathbb E[\mathrm{osc}_{\overline B(y,1)}(f)].
$$
Hence $\mathbb E[\mathrm{osc}_{\overline B_1}(f)] \ge c_3 W^{\alpha - 1} = c_3 W^{-\gamma}$, and (3.5) yields $\mathbb P(\overline B_1 \text{ meets } S(z_1, z_2)) \ge c_\epsilon W^{-\gamma - \epsilon}$.

**(c)** Immediate from (2.1), (2.3), (3.1)–(3.3), and the identity $t^{-1} = W^{-z} = W^{-2+\alpha}$. $\square$

### Flat-Input Half-Plane Check in 2+1D

Even for flat input $h = 0$ and the half-plane $E = \{z_1 > 0\}$, the 2D boundary integral $D_{\rm flat}(E)$ does **not** vanish at width $W$. Differentiating $\mathbb E F(T_{0,t}(v\cdot \mathrm{id})) = \text{const}$ in $v_1$ at $v = 0$ and writing $Z^{(1)}(x_i) = \int (\mathbf 1_{Z^{(1)}(x_i) > a} - \mathbf 1_{0 > a})\,da$ yields the exact 2+1D analogue of Track 138 Lemma 3.2:
$$
\int_{\mathbb R} \psi(x_1)\,dx_1 = 0, \qquad
\psi(x_1) := \mathbb E_D\left[\sum_{i=1}^m f_i\big((T_{0,t} 0(x_1 e_1 + x_j))_j\big)\,\mathbf 1_{Z^{(1)}(x_1 e_1 + x_i) > 0}\right].
\tag{3.6}
$$
However, integrating vertically out in (3.2) leaves $D_{\rm flat}(E) = \int_{\mathbb R} g_W^{(1)}(x_1) \psi(x_1)\,dx_1$. While the constant term $g_W^{(1)}(0) \int \psi(x_1)\,dx_1 = 0$ cancels by (3.6), the variation $g_W^{(1)}(x_1) - g_W^{(1)}(0)$ is of order $W^{-1}$ across the support $|x_1| \sim W$ of $\psi$ (matching $g_W^{(1)}(0) \sim W^{-1}$). Expanding at a wider scale $L \gg W$ introduces the second moment $\int x_1 \psi(x_1)\,dx_1 = -\frac{1}{2} \mathbb E[\sum_i f_i (Z^{(1)}(x_i))^2]$, which corresponds to a quadratic initial curvature perturbation $\frac{\epsilon}{2} z_1^2$ and has unsigned size $W^2 p_{\rm shock}(W) \ge W$, whereas true cancellation requires $O(W^\gamma)$ (for $d = 1$) or $O(W^\alpha)$ (for $d = \beta$).

---

## 4. Two Sharp No-Go Mechanisms: Depth-Flag Separation (Track 159 (41)–(41a)) and Fixed-Site Braiding Renewal

We now analyze directly how Track 159 (41a) (failure of pointwise affine invariance for the fixed-depth bifurcation probability) and Track 159 Lemma 7.5 (two-branch synchronization on $B_1$) interact with Gaussian spatial averaging, and why *Braids*-style branch exchange fails at a fixed shock site without an external offset integral.

Let $p_t(h; B_1) := \mathbb P_D(Z_h(\cdot) \text{ is nonconstant on } B_1 \mid h)$ be the depth-$t$ bifurcation probability on $B_1$, and define its Gaussian spatial average (the expected $g_W$-weighted shock area of $T_{0,t} h$):
$$
\mathcal A_{\rm shock}(h) := \int_{\mathbb R^2} g_W(x)\,p_t(\tau_x h; B_1)\,dx
= \mathbb E_D\left[\int_{\mathbb R^2} g_W(x)\,\mathbf 1_{\{x \in \mathcal S_t(h)\}}\,dx\right].
\tag{4.1}
$$
Note $\mathbb E_\mu[\mathcal A_{\rm shock}(H)] = p_{\rm shock}(W)$.

**Theorem 3 (No-Go for Separate Depth-Flag Bounds and Renewal-Pinning Obstruction to Fixed-Site Braiding).**
*(a) (Multi-well lower bound on the fluctuation of $\mathcal A_{\rm shock}$.) For every fixed integer $K \ge 2$, there exist constants $c_0 > 0$ (independent of $K$ and $W$) and $p_K > 0$ (independent of $W$) and a measurable event $E_K(W)$ with $\mu(E_K(W)) \ge p_K$ such that for all sufficiently large $W$,*
$$
\mathcal A_{\rm shock}(h) \ge c_0 K\,W^{-1} \qquad \text{for every } h \in E_K(W).
\tag{4.2}
$$
*Consequently:*
1. *Along any sequence $W_n \to \infty$ with $p_{\rm shock}(W_n) \le C W_n^{-1}$ (the sharp 1D-interface scaling),*
$$
\liminf_{n \to \infty} W_n^2\,\mathrm{Var}_\mu\big(\mathcal A_{\rm shock}(H)\big) > 0.
\tag{4.3}
$$
2. *In the depth-flag decomposition Track 159 (41) averaged against $g_W$,*
$$
M_t A_W^F(H) - \mu F
= \big(\lambda_{1,t}^*(F) - \lambda_{0,t}^*(F)\big)\big(\mathcal A_{\rm shock}(H) - p_{\rm shock}(W)\big)
+ \int_{\mathbb R^2} g_W(x)\sum_{i=0}^1 \mathbb P(I_t(x)=i \mid H)\big(\lambda_{i,t}(\tau_x H)(F) - \lambda_{i,t}^*(F)\big)\,dx,
\tag{4.4}
$$
*any strategy that bounds the two terms of (4.4) separately (for example, using Lemma 7.5 to synchronize conditional branch laws $\lambda_1(h) \approx \lambda_1^*$ and treating the first term separately) cannot achieve $W^2 I_F(W) \to 0$ whenever $\liminf |\lambda_{1,t}^*(F) - \lambda_{0,t}^*(F)| > 0$.*

*(b) (Renewal-pinning obstruction to fixed-site branch exchange.) Consider any attempt to cancel $\mathcal R_W^F(H)$ in (2.2) site-by-site by applying the two-branch braiding involution of Braids §§8–10 (or Track 159 Lemma 7.5 with shift $\theta$) at coarse scales $1 \ll r_J < \cdots < r_1 \ll t$ around a fixed site $x \in \mathcal S_t(H)$:*
1. *Unlike Braids §6–10 (which integrates over a free relative delay $c = \Delta + v$ between two independent price families), a single profile $h^+ = \min(B_1, B_2)$ pins the relative offset between the two competing branches to an interval of width $O(1)$ at $(t, x)$ inside the scale-$r_j$ fluctuation range $O(q(r_j))$.*
2. *Therefore, under unconditional renewal $\Xi_{r_j}$ of a coarse band at scale $r_j$ (Braids §10.2–10.3), the probability that the renewed branches preserve the shock inside $x + B_1$ decays at most as $O(q(r_j)^{-1}) = O(r_j^{-\kappa}) \to 0$ (rather than staying bounded below by a constant $p_2 > 0$ as required by Braids Lemma `avail`).*
3. *This obstruction is sharp: an exact measure-preserving branch-exchange involution with uniform renewal probability $p_2 > 0$ would apply equally to the shift-invariant (non-tilt-invariant) functional $F(h) = h(e_1) - h(0)$, where it would flip the sign of $Z_H(e_1) - Z_H(0)$ and force $\mathbb E[Z_H(e_1) - Z_H(0)] = O(W^{-c}) \to 0$, contradicting (3.3).*

*Proof.*
**(a)** Work in macroscopic units of $t$ (space scaled by $W$, height scaled by $W^\alpha$, duration $1$). Fix an integer $K \ge 8$ (small $K \in \{2,\dots,7\}$ follow by decreasing $c_0$ after proving the bound for $K \ge 8$). Fix $U_0$ large enough that the event $\mathcal G_0$ on which Track 159 (1) holds on $[0, 1]$ with constant $U \le U_0$ has probability $\mathbb P(\mathcal G_0) \ge 1/2$. Choose $L_1 = C_2 K^2$ large after $K$ and $U_0$, then $L_2 = 100 K^2 L_1^2 + 100 U_0$, then $M$ large after $L_2$, and small well radius $r = (100 K^2 L_1)^{-1}$. Place $K$ distant horizontal wells at
$$
z_j = (2 j L_1,\ 0), \qquad j = 1, \dots, K,
$$
with prescribed target depths matching the Legendre dual of a piecewise-linear function on $[-1, 1]$:
$$
\theta_j := -L_2 - \frac{(2 j L_1)^2}{2} + 2 j L_1 \left(-1 + \frac{2j - 1}{K}\right).
\tag{4.5}
$$
By the stationary prescribed-wells construction of Track 159 (34) (using *Pairs*, "A finite list of prescribed minima", in units of $t$), there is an event $E_K(W)$ of positive stationary probability $p_K = \mu(E_K(W)) > 0$ — **strictly independent of $W$ by exact self-similarity of $\mu$** — on which the rescaled profile $\tilde h(u) = W^{-\alpha} h(W u)$ satisfies:
- $\tilde h(0) = 0$ (anchoring),
- inside each ball $B(z_j, r)$, $\min_{B(z_j, r)} \tilde h \in [\theta_j - 1, \theta_j + 1]$ and $\tilde h \ge \theta_j - 1$ throughout $B(z_j, r)$,
- outside $\bigcup_{j=1}^K B(z_j, r)$ and away from the anchoring neighborhood $B(0, r)$ of $0$, $\tilde h(u) \ge M - C(1 + |u|)^a$.

For any terminal point $y = (y_1, y_2) \in [-1/2, 1/2]^2 \subset B_1$, the deterministic cost from $z_j = (2 j L_1, 0)$ to $y$ is
$$
\theta_j + \frac{|y - z_j|^2}{2}
= -L_2 + \frac{|y|^2}{2} + 2 j L_1 \left(-1 + \frac{2j - 1}{K} - y_1\right)
= -L_2 + \frac{|y|^2}{2} + \frac{2 L_1}{K}\big(2 j^2 - j - K(1 + y_1) j\big).
$$
Its discrete first difference in $j$ is strictly increasing in $j$:
$$
\left[\theta_{j+1} + \frac{|y - z_{j+1}|^2}{2}\right] - \left[\theta_j + \frac{|y - z_j|^2}{2}\right]
= 2 L_1 \left(-1 + \frac{4j + 1}{K} - y_1\right).
$$
Hence for every index $j$ with test abscissa $y_1^{(j)} := -1 + \frac{4j - 1}{K} \in [-1/2, 1/2]$ (there are at least $\lfloor K/4 \rfloor - 1 \ge K/8$ such indices for $K \ge 8$), well $j$ is the strict unique minimizer among all $k \in \{1, \dots, K\}$ with deterministic margin at least $\frac{4 L_1}{K} = 4 C_2 K$. On $\mathcal G_0$, the kinetic variation across $B(z_j, r)$ is at most $(2 K L_1 + 2) r \le 1$, the random corrections $S_{0,1}(z, y)$ for $z \in B(z_j, r)$ are at most $U_0 (1 + \log(2 + 2 K L_1 + 2))^C \ll \frac{L_1}{K}$, and any origin outside $\bigcup_{j=1}^K B(z_j, r)$ (including $B(0, r)$) loses by at least $L_2 / 2$ once $M$ and $C_2$ are sufficiently large.

Therefore, on $\mathcal G_0$, for **every** $y_2 \in [-1/2, 1/2]$ and every qualifying $j$, the point $(y_1^{(j)}, y_2) \in [-1/2, 1/2]^2$ strictly selects an origin in $B(z_j, r)$. Passing back to physical coordinates for $W \ge 10 K$ (so consecutive abscissas $W y_1^{(j)}$ are separated by $4 W / K \ge 40$), along every horizontal line $x_2 \in [-W/2, W/2]$, each consecutive interval $[W y_1^{(j)}, W y_1^{(j+1)}]$ contains at least one point $x_1$ such that $(x_1, x_2) + B_1$ straddles a shock, and the open interval $(x_1 - 1/2, x_1 + 1/2)$ lies in $\mathcal S_t(h)$ (for the same line) inside $[W y_1^{(j)} - 1, W y_1^{(j+1)} + 1]$. Integrating over $x_2 \in [-W/2, W/2]$ yields 2D Lebesgue measure at least $c_3 K W$ for $\mathcal S_t(h) \cap B_W$. Since $g_W(x) \ge c_4 W^{-2}$ on $B_W$ and $\mathbb P(\mathcal G_0) \ge 1/2$, we obtain $\mathcal A_{\rm shock}(h) \ge c_0 K W^{-1}$ for every $h \in E_K(W)$, with $c_0 > 0$ independent of $K$ and $W$.

This proves (4.2). If $p_{\rm shock}(W_n) \le C W_n^{-1}$, choose $K \ge 8$ so $c_0 K \ge 2 C$; then on $E_K(W_n)$ (probability $\ge p_K > 0$), $\mathcal A_{\rm shock}(H) - p_{\rm shock}(W_n) \ge C W_n^{-1}$, so $\mathrm{Var}_\mu(\mathcal A_{\rm shock}(H)) \ge p_K C^2 W_n^{-2}$, proving (4.3). Item (2) follows immediately from (4.3) and (4.4).

**(b)** The renewal-pinning calculation and sharp test $F(h) = h(e_1) - h(0)$ follow directly: if one introduces a spare band and shift $\theta$ at scale $r_j$ to match relative branch heights $C_1^{\rm ex}(\theta') - C_2^{\rm ex}(\theta') = C_1^{\rm orig}(\theta) - C_2^{\rm orig}(\theta)$ exactly (preserving $d\theta\,dU$ via the common submeasure of Track 159 Lemma 7.5), the measure-preserving involution itself exists on the matched event; however, the *Braids* §10.3 exponential bound on missed exchanges requires a renewal operation $\Xi_{r_j}$ that resamples the band unconditionally while preserving the event $\{x \in \mathcal S_t(H)\}$ with probability $\ge p_2 > 0$ independent of $r_j$. Under unconditional renewal at scale $r_j$, the relative branch offset $C_1 - C_2$ varies across an interval of width $\asymp q(r_j)$, so hitting the $O(1)$-width window that keeps the shock inside $x + B_1$ has probability $O(q(r_j)^{-1}) = O(r_j^{-\kappa}) \to 0$. Conversely, if a uniform $p_2 > 0$ existed, the *Braids* §10.3 renewal recursion would apply unchanged to $F(h) = h(e_1) - h(0)$ (since $h^+ = \min(B_1, B_2)$ modulo a common constant is preserved by branch exchange while $Z_H(e_1) - Z_H(0)$ reverses sign), forcing $\mathbb E[Z_H(e_1) - Z_H(0)] = O(W^{-c}) \to 0$ and contradicting (3.3). $\square$

### Why Term 1 and Term 2 of (4.4) Must Cancel (The 1+1D Droplet Lesson)

Theorem 3(a) reveals a phenomenon already visible in 1+1D KPZ at $d = \beta = 1$:
- For the 1+1D point-source droplet $D_{0,t}(0, \cdot)$ (Airy$_2$ minus parabola), the depth-$t$ bifurcation probability on $[-1, 1]$ is **identically zero** ($p_t(\delta_0; [-1, 1]) = 0$), whereas for stationary Brownian motion $p_{\rm shock}(W) = c_0 W^{-1}$.
- For a concavity-sensitive affine-invariant test $F(h) = \tanh(h(1) + h(-1) - 2h(0))$, the shock-conditioned law $\lambda_{1,t}^*$ differs from $\lambda_{0,t}^*$ by $\Omega(1)$ (a concave crease lowers the second difference systematically).
- Yet $|\mathbb E F(D_{0,t}(0, \cdot)) - \mu F| = O(W^{-3/2}) \ll W^{-1}$!
- The mechanism is exact cancellation between the two terms of (4.4): in stationary $T_{0,t} H$, conditioning on "no depth-$t$ shock" ($I_t = 0$) biases $\lambda_{0,t}^*$ away from concavity by $-p_{\rm shock}(W)(\lambda_{1,t}^* - \lambda_{0,t}^*)$, whereas in the droplet $D_{0,t}(0, \cdot)$ paths that stay disjoint on $[t/2, t]$ simply coalesce at $(0,0)$ without incurring the non-coalescence conditioning bias. Thus $\lambda_{0,t}(\delta_0) - \lambda_{0,t}^* = +p_{\rm shock}(W)(\lambda_{1,t}^* - \lambda_{0,t}^*) + O(W^{-3/2})$, cancelling Term 1 to order $W^{-3/2}$.
- **Moral for 2+1D:** A shock at time $t$ does not distinguish whether its two ancestors coalesced at time $-0.1 t$ or $+0.1 t$. Any decomposition splitting on the sharp depth-$t$ flag $I_t$ artificially breaks this cancellation at order $W^{-1}$, blocking (0.1).

---

## 5. Exact Spectral Structure of $K_b$ and the Static-CLT Dichotomy

We now turn from first-variation moving cuts to a direct structural analysis of the renormalization operator $K_b$ (Track 159 §7.1) on the affine-invariant subspace. Let $\mathcal X_{s,m}$ be the Banach space of Track 159 §7.1 with $s > \max(2, \beta)$ (for definiteness take $s = 6$, $m = 14$, $\alpha < a < \alpha + s/m$, as in Track 159 (38)). Let $\mathcal A_0 \subset \mathcal X_{s,m}$ be the closed linear span of $\{K_b^n(F - \mu F) : n \ge 0,\ F \text{ bounded affine-invariant on } B_1\}$, and for $0 < d < s$ set
$$
\mathcal V_d^{\rm aff} := P_{|\lambda| \ge b^{-d}}(\mathcal A_0) \subset \mathcal V_d := \mathrm{Ran}(P_{|\lambda| \ge b^{-d}}).
$$
Denote spatial translation on $L^2(\mu)$ by $(U_x G)(h) := G(\tau_x h)$.

**Theorem 4 (Spectral Structure of $\mathcal V_d^{\rm aff}$ and the Static-CLT Dichotomy).**
*(a) (Commutation, continuous semigroup diagonalization, and spectral-measure monotonicity.)*
1. *For every $c \ge 1$ and $x \in \mathbb R^2$, $S_c \tau_x = \tau_{cx} S_c$, hence*
$$
U_x K_c = K_c U_{cx}, \qquad K_c(\phi * G) = \phi_{1/c} * (K_c G), \qquad \phi_{1/c}(y) := c^2 \phi(cy),
\tag{5.1}
$$
*for every $\phi \in \mathcal S(\mathbb R^2)$ and $G \in \mathcal X_{s,m}$.*
2. *The finite-dimensional space $\mathcal V_d^{\rm aff}$ is invariant under the entire multiplicative semigroup $\{K_c : c \ge 1\}$ and $c \mapsto K_c|_{\mathcal V_d^{\rm aff}}$ is norm-continuous. Consequently, if $\mathcal V_d^{\rm aff} \ne \{0\}$, there exists a nonzero centered joint eigenvector $V \in \mathcal V_d^{\rm aff}$ and a complex exponent $\Delta \in \mathbb C$ with $0 < d_* := \mathrm{Re}(\Delta) \le d$ such that $K_c V = c^{-\Delta} V$ for all $c \ge 1$.*
3. *For every joint eigenvector $V \in \mathcal V_d$ with $K_c V = c^{-\Delta} V$ ($d_* = \mathrm{Re}(\Delta)$), its covariance spectral measure $\sigma_V$ satisfies*
$$
c^{-2 d_*}\,\sigma_V(c E) \le \sigma_V(E) \qquad \text{for every } c \ge 1 \text{ and every Borel } E \subset \mathbb R^2.
\tag{5.2}
$$
*Equivalently, setting $G_R := g_R * V$, the function $R \mapsto R^{2 d_*} \|G_R\|_{L^2(\mu)}^2$ is monotonically nondecreasing on $(0, \infty)$ with the exact Jensen-Pythagoras increment identity*
$$
R^{2 d_*} \|G_R\|_{L^2(\mu)}^2 - (R/c)^{2 d_*} \|G_{R/c}\|_{L^2(\mu)}^2
= R^{2 d_*}\,\mathbb E_\mu\Big[\mathrm{Var}\big(G_R(S_c T_{0, 1-c^{-z}} H) \mid H\big)\Big] \ge 0.
\tag{5.3}
$$

*(b) (Exact tilt-translation covariance on $\mathcal V_d^{\rm aff}$.) For every bounded affine-invariant $F$ on $B_1$, every $n \ge 1$, and every $v \in \mathbb R^2$,*
$$
(K_b^n F)(H + v\cdot \mathrm{id}) = (K_b^n F)\big(\tau_{-(1 - b^{-nz}) v} H\big) \qquad \mu\text{-a.s.}
\tag{5.4}
$$
*Consequently, on every simple eigenprojection $V = P_\lambda F = \lim_{N\to\infty} N^{-1}\sum_{n=1}^N \lambda^{-n} K_b^n F$ (with $|\lambda| = b^{-d_*}$ and no larger projections), the tilted evaluation defined by this $L^2(\mu)$ limit satisfies exact tilt-translation covariance*
$$
V(H + v\cdot \mathrm{id}) = V(\tau_{-v} H) \qquad \mu\text{-a.s. for every } v \in \mathbb R^2.
\tag{5.5}
$$
*In particular, every $V \in \mathcal V_d^{\rm aff}$ has vanishing stationary tilted expectation $\mu^v(V) = 0$ for all $v \in \mathbb R^2$, placing it in the exact covariance class of Track 159 (41a) rather than the linear/quadratic tilt-response eigenspaces $U_1, Q_1$.*

*(c) (Static-CLT Dichotomy at $d = 1$.) For every bounded centered affine-invariant $F$ on $B_1$ and every $t \ge 0$, $\sigma_t^F \le \sigma_0^F$ as positive measures, so*
$$
W^2 I_F(W) = W^2 \int_{\mathbb R^2} e^{-W^2 |k|^2}\,d\sigma_t^F(k)
\le W^2 \int_{\mathbb R^2} e^{-W^2 |k|^2}\,d\sigma_0^F(k).
\tag{5.6}
$$
*In particular, if the **time-zero** stationary field $x \mapsto F(\tau_x H)$ satisfies the sub-quadratic-log CLT condition along even one sequence $L_k \to \infty$,*
$$
\liminf_{L \to \infty} \frac{L^2}{(\log L)^2} \int_{\mathbb R^2} e^{-L^2 |k|^2}\,d\sigma_0^F(k) = 0,
\tag{5.7}
$$
*then **every** spectral projection of $F$ onto $\{|\lambda| > b^{-1}\}$ and **every** nontrivial Jordan block (of size $m \ge 2$) on the critical circle $\{|\lambda| = b^{-1}\}$ vanish identically.*

*Proof.*
**(a)** For (5.1), $(S_c \tau_x g)(u) = c^\alpha (g(x + u/c) - g(x)) = (\tau_{cx} S_c g)(u)$, and $T_{0, 1-c^{-z}} \tau_x h \stackrel{\rm law}{=} \tau_x T_{0, 1-c^{-z}} h$ modulo constants by spatial translation invariance of $D$. Thus $(U_x K_c G)(h) = (K_c U_{cx} G)(h)$, and changing variables $x = cy$ in $K_c(\phi * G) = \int \phi(y) U_{y/c} K_c G\,dy$ yields (5.1).

For (2), $K_c$ commutes with $K_b$ for all $c \ge 1$ and preserves $\mathcal A_0$, hence preserves $\mathcal V_d^{\rm aff}$. By Track 159 (33), $\|\cdot\|_{L^1(\mu)}$ is a norm on the finite-dimensional space $\mathcal V_d^{\rm aff}$. For each atom $F_R$, $c \mapsto K_c F_R$ is continuous in $L^1(\mu)$ by sample continuity of $D$ and localization, so $c \mapsto K_c|_{\mathcal V_d^{\rm aff}}$ is strongly continuous (hence norm-continuous in finite dimensions). Any continuous commuting semigroup $\{K_c : c \ge 1\}$ on a finite-dimensional complex space has a joint eigenvector $V \ne 0$ with $K_c V = c^{-\Delta} V$. Since Track 159 §7.2 (via *Rays* Proposition `cone`) gives $\|M_t F - \mu F\|_1 \le C W^{-a_0}$ for $a_0 > 0$, we have $\mathrm{Re}(\Delta) \ge a_0 > 0$, while $V \in \mathcal V_d^{\rm aff}$ gives $\mathrm{Re}(\Delta) \le d$.

For (5.2)–(5.3), since $H' := S_c T_{0, 1-c^{-z}} H$ has exact marginal law $\mu$ and $K_c G(H) = \mathbb E[G(H') \mid H]$, $L^2$-orthogonality of conditional expectation gives for every $G \in L^2(\mu)$:
$$
\|G\|_{L^2(\mu)}^2 - \|K_c G\|_{L^2(\mu)}^2 = \mathbb E_\mu\Big[\mathrm{Var}\big(G(S_c T_{0, 1-c^{-z}} H) \mid H\big)\Big] \ge 0.
\tag{5.8}
$$
Take $G = \phi * V$ for $\phi \in \mathcal S(\mathbb R^2)$. By (5.1) and $K_c V = c^{-\Delta} V$, $K_c(\phi * V) = c^{-\Delta}(\phi_{1/c} * V)$ where $\widehat{\phi_{1/c}}(k) = \widehat{\phi}(k/c)$. By Plancherel, (5.8) becomes
$$
\int_{\mathbb R^2} |\widehat{\phi}(k)|^2\,d\sigma_V(k) - c^{-2 d_*} \int_{\mathbb R^2} |\widehat{\phi}(k/c)|^2\,d\sigma_V(k) \ge 0.
$$
Approximating $1_E$ by $|\widehat{\phi}|^2$ yields (5.2). Taking $\phi = g_R$ (so $\phi_{1/c} = g_{R/c}$) and multiplying (5.8) by $R^{2 d_*}$ gives (5.3).

**(b)** By (2.5) with $t = 1 - b^{-nz}$ and affine invariance of $F$:
$$
b^{n\alpha} \big(T_{0, 1-b^{-nz}}(H + v\cdot \mathrm{id})\big)(y/b^n)
\stackrel{\rm law}{=} b^{n\alpha} \big(T_{0, 1-b^{-nz}} H\big)\big(y/b^n - (1 - b^{-nz})v\big) + b^{-n\gamma} v\cdot y + \text{const}.
$$
Applying the affine-invariant $F$ kills the linear and constant terms, leaving $(K_b^n F)(\tau_{-(1-b^{-nz})v} H)$ (equivalently, iterating the one-step shear identity $\Lambda_v K_b G = U_{-(1-b^{-z})v} K_b \Lambda_{b^{-\gamma}v} G$ with $\gamma + 1 = z$ sums the shifts to $\sum_{j=0}^{n-1} (1-b^{-z}) b^{-jz} = 1 - b^{-nz}$). This proves (5.4). For a simple eigenprojection $V = \lim_{N\to\infty} N^{-1} \sum_{n=1}^N \lambda^{-n} K_b^n F$ with $|\lambda| = b^{-d_*}$ and no larger spectral projections, $\lambda^{-n} K_b^n F$ remains in a compact subset of $L^2(\mu)$. Because $x \mapsto U_x$ is strongly continuous on $L^2(\mu)$, $\|(U_{b^{-nz} v} - I)(\lambda^{-n} K_b^n F)\|_{L^2(\mu)} \to 0$, so
$$
\lim_{N\to\infty} \frac{1}{N} \sum_{n=1}^N \lambda^{-n} U_{-(1-b^{-nz})v} K_b^n F
= U_{-v} \left(\lim_{N\to\infty} \frac{1}{N} \sum_{n=1}^N \lambda^{-n} K_b^n F\right) = U_{-v} V,
$$
proving (5.5).

**(c)** For any $\phi \in \mathcal S(\mathbb R^2)$ and $t \ge 0$, $M_t(\phi * F) = \phi * (M_t F)$ and $\|M_t\|_{L^2(\mu) \to L^2(\mu)} \le 1$, so $\int |\widehat{\phi}|^2 d\sigma_t^F \le \int |\widehat{\phi}|^2 d\sigma_0^F$. Hence $\sigma_t^F \le \sigma_0^F$, proving (5.6).

Now suppose $F$ has either (i) a nonzero projection onto some eigenvalue with $|\lambda| = b^{-d_*}$ ($d_* < 1$), or (ii) a nonzero projection onto a Jordan block of size $m \ge 2$ on $|\lambda| = b^{-1}$. Choose the maximal modulus $b^{-d_{\rm max}}$ among all nonzero projections of $F - \mu F$, and let $m_{\rm max} \ge 1$ be the maximal Jordan height attained at that modulus. By the finite Jordan form on $\mathcal V_1$ and the injectivity of $g_1 *$ on $\mathcal V_1$ (Track 159 line 695), at $t_n = b^{nz} - 1$ ($W_n \sim b^n$) we have
$$
I_F(W_n) \ge c\, n^{2(m_{\rm max} - 1)} b^{-2 n d_{\rm max}}
\ge c'\, (\log W_n)^{2(m_{\rm max} - 1)} W_n^{-2 d_{\rm max}}.
$$
By monotonicity of $t \mapsto I_F(w(t))$, this lower bound extends to all sufficiently large $W$. In case (i), $d_{\rm max} < 1$, so $W^2 (\log W)^{-2} I_F(W) \ge c'' W^{2(1-d_{\rm max})} (\log W)^{-2} \to +\infty$. In case (ii), $d_{\rm max} = 1$ and $m_{\rm max} \ge 2$, so $W^2 (\log W)^{-2} I_F(W) \ge c'' (\log W)^{2(m_{\rm max}-2)} \ge c'' > 0$. Either case contradicts (5.6)–(5.7). $\square$

---

## 6. Exact Local Conservation Law, Null-Lagrangian Invariance, and Boundary Determination on $|\lambda| = b^{-1}$

By Theorem 4(c), once the time-zero static CLT bound holds, the **only** possible remaining obstruction to strict super-CLT decay $W^{-1-\epsilon}$ is a **simple** eigenvalue on the exact critical circle $|\lambda| = b^{-1}$. We now prove that any such critical eigenvector must be an **exact locally conserved density** of the 2+1D FPP evolution — forcing a rigid null-Lagrangian / boundary-determined structure.

**Theorem 5 (Exact Conservation Law and Null-Lagrangian Rigidity on $|\lambda| = b^{-1}$).**
*Fix $s = 6$, $m = 14$ in $\mathcal X_{s,m}$ (Track 159 (38)). Suppose a bounded centered affine-invariant test $F$ on $B_1$ satisfies the time-zero Static-CLT upper bound*
$$
C_0(F) := \limsup_{L \to \infty} L^2 \int_{\mathbb R^2} e^{-L^2 |k|^2}\,d\sigma_0^F(k) < \infty.
\tag{6.1}
$$
*Let $\lambda$ be any eigenvalue of $K_b$ on the critical circle $|\lambda| = b^{-1}$ such that the eigenprojection $V := P_\lambda F \in \mathcal V_1^{\rm aff}$ is nonzero (by Theorem 4(c), all projections at $|\lambda| > b^{-1}$ and all nontrivial Jordan blocks at $|\lambda| = b^{-1}$ vanish, so $V$ is a genuine eigenvector; passing to a joint eigenvector of $\{K_c : c \ge 1\}$ inside the finite-dimensional eigenspace, we have $K_c V = c^{-\Delta} V$ for all $c \ge 1$ with $\mathrm{Re}(\Delta) = 1$). Then:*

*(a) (Bounded monotone CLT limit.) For every $R > 0$, $f(R) := R^2 \|g_R * V\|_{L^2(\mu)}^2$ is monotonically nondecreasing and satisfies*
$$
0 < f(1) \le f(R) \uparrow L_* \le C_0(F) < \infty \qquad \text{as } R \to \infty.
\tag{6.2}
$$

*(b) (Exact local conservation law.) For every $c > 1$ (putting $t = 1 - c^{-z} \in (0, 1)$) and every $r_0 > 0$, let $Z_0 := \mathcal D([0, t], \overline B(0, r_0))$ be the confined action data of the slab $D_{0,t}$ inside $\overline B(0, r_0)$ (Braids §2.1). Then*
$$
\int_{\mathbb R^2} \Big(\mathbb E\big[V(S_c \tau_y T_{0,t} H) \mid H, Z_0\big] - c^{-\Delta} V(\tau_y H)\Big)\,dy = 0
\qquad \text{almost surely,}
\tag{6.3}
$$
*with the integral converging absolutely in $L^2$.*

*(c) (Exact null-Lagrangian invariance under compact perturbations.) There is a single full-$\mu$-measure set of profiles $H$ on which, for every continuous compactly supported function $\psi \in C_c(\mathbb R^2)$ with $\psi \le 0$,*
$$
\int_{\mathbb R^2} \Big(V\big(\tau_y (H + \psi)\big) - V(\tau_y H)\Big)\,dy = 0.
\tag{6.4}
$$

*(d) (Exact boundary determination.) For every $R \ge 1$, let $\mathcal F_{\rm out}(B_{0.9R}) := \sigma(H(x) - H(x_0) : x, x_0 \notin B_{0.9R})$ and $\mathcal F_{\rm in}(B_{1.1R}) := \sigma(H(x) - H(0) : x \in B_{1.1R})$ be the exterior and interior profile sigma-algebras, and put $X_R := R^{-1} \int_{B_R} V(\tau_y H)\,dy$. Then:*
1. *$\liminf_{R \to \infty} \|X_R\|_{L^2(\mu)}^2 \ge c_1 L_* > 0$,*
2. *$\mathbb E[\mathrm{Var}(X_R \mid \mathcal F_{\rm out}(B_{0.9R}))] \le C R^{-10}$ and $\mathbb E[\mathrm{Var}(X_R \mid \mathcal F_{\rm in}(B_{1.1R}))] \le C R^{-10}$.*

*In particular, $V$ cannot be any spatial divergence $\mathrm{div}\, J(H)$ with $J \in L^2(\mu)$, nor any Jacobian null Lagrangian $\nabla H \cdot \nabla^\perp \phi(H)$ with $\phi \in L^2(\mu)$; it would have to be an emergent conserved density with non-$L^2$ (2D-GFF-type) flux potential.*

*Proof.*
**(a)** By Theorem 4(c), $K_b^n(F - \mu F) = \sum_{j=1}^r \lambda_j^n V_j + O_{\mathcal X_{6,14}}(b^{-n(1+\delta)})$ with distinct $\lambda_j$ on $|\lambda| = b^{-1}$ and $V_j = P_{\lambda_j} F$. For any fixed $R \ge 1$ and any $\lambda = \lambda_j$, the Cesàro average $N^{-1} \sum_{n=1}^N \lambda^{-n} K_b^n(F - \mu F)$ converges in $\mathcal X_{6,14}$ (hence in $L^2(\mu)$) to $V_j$. Applying the contraction $g_R *$ gives
$$
\|g_R * V_j\|_{L^2(\mu)} \le \limsup_{n \to \infty} b^n \|g_R * (K_b^n(F - \mu F))\|_{L^2(\mu)}.
$$
At $t_n = b^{nz} - 1$ ($W_n = w(t_n) \sim b^n$), scaling back to original units gives
$$
\|g_R * (K_b^n(F - \mu F))\|_{L^2(\mu)}^2
= \int_{\mathbb R^2} e^{-(R b^n)^2 |k|^2}\,d\sigma_{t_n}^F(k)
\le \int_{\mathbb R^2} e^{-(R b^n)^2 |k|^2}\,d\sigma_0^F(k),
$$
by (5.6). Multiplying by $(R b^n)^2$ and taking $\limsup_{n\to\infty}$ yields $R^2 \|g_R * V_j\|_{L^2(\mu)}^2 \le C_0(F)$ for every $R \ge 1$. On the finite-dimensional eigenspace at $\lambda$ (which is $K_c$-invariant and spanned by $P_\lambda F$ for finitely many $F$, or simply passing to the $\{K_c\}$-cyclic subspace of $V_j$ where every joint eigenvector $V$ is a linear combination of $K_c V_j$, hence still obeys $R^2 \|g_R * V\|_2^2 \le C_V < \infty$), monotonicity from (5.3) at $d_* = 1$ gives $f(1) \le f(R) \uparrow L_* < \infty$. Finally $f(1) > 0$ because $V \ne 0$ in $L^2(\mu)$ (by Track 159 (33)) and $e^{-|k|^2} > 0$ everywhere.

**(b)** Fix $c > 1$, $t = 1 - c^{-z} \in (0, 1)$, and $r_0 > 0$. By (5.3) and (6.2),
$$
\lim_{R \to \infty} R^2\,\mathbb E_\mu\Big[\mathrm{Var}\big(G_R(S_c T_{0,t} H) \mid H\big)\Big]
= \lim_{R \to \infty} \big(f(R) - f(R/c)\big) = L_* - L_* = 0.
\tag{6.5}
$$
Change variables $x = cy$ in $G_R(S_c T_{0,t} H)$ using $\tau_{cy} S_c = S_c \tau_y$:
$$
G_R(S_c T_{0,t} H) = \int_{\mathbb R^2} g_{R/c}(y)\,V(S_c \tau_y T_{0,t} H)\,dy.
$$
Set $L_0 := 4 r_0$, and for $R \gg c L_0$ let $\{x_1, \dots, x_N\} = L_0 \mathbb Z^2 \cap B_{R/(2c)}$, so $N \asymp (R / (c L_0))^2$. Define $Z_j := \mathcal D([0, t], \overline B(x_j, r_0))$. Because the closed balls $\overline B(x_j, r_0)$ have pairwise distance at least $2 r_0 > 0$, *Braids* Lemma `space` implies that $Z_1, \dots, Z_N$ are mutually independent and independent of $H$. Consequently, the closed subspaces $\mathcal H_j := \{Y \in L^2(\sigma(H, Z_j)) : \mathbb E[Y \mid H] = 0\}$ ($j = 1, \dots, N$) are mutually orthogonal in $L^2$ and orthogonal to $L^2(\sigma(H))$. By Bessel's inequality,
$$
\mathbb E_\mu\Big[\mathrm{Var}\big(G_R(S_c T_{0,t} H) \mid H\big)\Big]
\ge \sum_{j=1}^N \big\|\Delta_j(R)\big\|_{L^2}^2,
\tag{6.6}
$$
where $\Delta_j(R) := \int_{\mathbb R^2} g_{R/c}(y)\,\delta_j(y)\,dy$ and
$$
\delta_j(y) := \mathbb E\big[V(S_c \tau_y T_{0,t} H) \mid H, Z_j\big] - \mathbb E\big[V(S_c \tau_y T_{0,t} H) \mid H\big].
$$
We verify the $L^2$ tail decay $\|\delta_j(y)\|_{L^2} \le C(1 + |y - x_j|)^{-6}$. Write an atomic representation $V = \sum_{\rho \text{ dyadic}} a_\rho F_\rho$ with $\sum_\rho |a_\rho| \rho^6 \le 2 \|V\|_{\mathcal X_{6,14}}$. For every dyadic $\rho$, $S_c \tau_y T_{0,t} H \stackrel{\rm law}{=} H \sim \mu$, and by self-similarity of $\mu$, $\|E_\rho(H)\|_{L^4(\mu)} = \|E_1(H)\|_{L^4(\mu)} = C_4 < \infty$ uniformly in $\rho$. Set $d := |y - x_j| \ge 8 r_0$.
- **Large atoms ($\rho > c d / 4$):** Their sum contributes at most $C_4 \sum_{\rho > cd/4} |a_\rho| \le C_4 (cd/4)^{-6} \sum |a_\rho| \rho^6 \le C' d^{-6}$ in $L^2$.
- **Small atoms ($\rho \le c d / 4$):** For these $\rho$, $F_\rho(S_c \tau_y T_{0,t} H)$ depends only on $T_{0,t} H$ on $B(y, \rho/c) \subset B(y, d/4)$. Let $T_{0,t}^{\rm out} H$ denote the evolution restricted to paths avoiding the open ball $B(x_j, 2 r_0)$ during $[0, t]$. By *Braids* Lemma `space`, $T_{0,t}^{\rm out} H$ is independent of $Z_j = \mathcal D([0, t], \overline B(x_j, r_0))$ given $H$, so replacing $T_{0,t} H$ by $T_{0,t}^{\rm out} H$ annihilates the conditional difference. On $B(y, d/4)$, the distance to $B(x_j, 2 r_0)$ is at least $d/4$. By quadratic domination, Track 159 (1), and stationary tails of $H$, the probability that any optimizer of $T_{0,t} H$ ending in $B(y, d/4)$ visits $B(x_j, 2 r_0)$ is $O(\exp(-c' d^{c'}))$. By Cauchy-Schwarz against the uniform $L^4$ bound on $E_\rho$, these atoms contribute $O(\exp(-c'' d^{c'}))$ in $L^2$.

Thus $\|\delta_j(y)\|_{L^2} \le C(1 + |y - x_j|)^{-6}$, so $\mathcal I_j := \int_{\mathbb R^2} \delta_j(y)\,dy$ converges absolutely in $L^2$, with $\|\mathcal I_j\|_{L^2} = \|\mathcal I_0\|_{L^2}$ by stationarity. For $|x_j| \le R/(2c)$, $|g_{R/c}(y) - g_{R/c}(x_j)| \le C c^3 R^{-3} |y - x_j|$ gives $\|\Delta_j(R) - g_{R/c}(x_j) \mathcal I_j\|_{L^2} \le C' R^{-3}$, while $g_{R/c}(x_j) \ge c_1 c^2 R^{-2}$. Summing over $N \asymp (R / (c L_0))^2$ sites in (6.6) and multiplying by $R^2$ yields
$$
R^2\,\mathbb E_\mu\Big[\mathrm{Var}\big(G_R(S_c T_{0,t} H) \mid H\big)\Big]
\ge c_2(c, r_0)\,\|\mathcal I_0\|_{L^2}^2 - O(R^{-1}).
$$
Sending $R \to \infty$ and applying (6.5) forces $\mathcal I_0 = 0$ a.s. Since $\mathbb E[V(S_c \tau_y T_{0,t} H) \mid H] = (K_c V)(\tau_y H) = c^{-\Delta} V(\tau_y H)$, this proves (6.3).

**(c)** Fix a ball $B_M$ ($M \ge 1$) and a deterministic continuous $\psi \in C_c(B_M)$ with $\psi \le 0$. Take $r_0 := M + 2$. For any small $\delta > 0$ and $\epsilon \in (0, \delta/4)$, let $\{z_1, \dots, z_k\}$ be a finite $\epsilon$-net of $\{z \in B_M : \psi(z) < -\delta\}$. For small $t \in (0, 1/2)$ (putting $c = (1-t)^{-1/z} \downarrow 1$), form the confined prescribed-wells event $\mathcal E_{t,\epsilon} \in \sigma(Z_0)$ inside $\overline B(0, M + 2)$ as in Track 159 (34):
- At each $z_i$, impose a confined crossing in $[0, t] \times \overline B(z_i, r_i)$ of saving $|\psi(z_i)| = -\psi(z_i) > 0$, where $H_i = |\psi(z_i)|/q(t) \to \infty$ and $r_i = H_i w(t) = |\psi(z_i)| t^{(1-\kappa)/2} \to 0$ as $t \downarrow 0$, together with the confined lower bound kinetic minus $|\psi(z_i)| + \epsilon$ inside $\overline B(z_i, 3 r_i)$.
- On $\overline B(0, M+2) \setminus \bigcup_{i=1}^k B(z_i, r_i)$, impose the ordinary lower bound Track 159 (1) with a fixed large constant $K_1$.

For $t$ small enough, the tubes $\overline B(z_i, 3 r_i)$ are pairwise disjoint inside $B(0, M + 1)$, so $\mathbb P(\mathcal E_{t,\epsilon}) > 0$ by *Pairs* and separated-action independence (*Braids* Lemma `space`). Taking conditional expectation of (6.3) on $\sigma(H, \mathbf 1_{\mathcal E_{t,\epsilon}})$ gives, for $\mu$-a.e. $H$:
$$
\int_{\mathbb R^2} \Big(\mathbb E\big[V(S_c \tau_y T_{0,t} H) \mid H, \mathcal E_{t,\epsilon}\big] - c^{-\Delta} V(\tau_y H)\Big)\,dy = 0.
\tag{6.7}
$$
On $\mathcal E_{t,\epsilon}$ intersected with the ordinary exterior event outside $B(0, M+2)$ (which has conditional probability $1 - o_t(1)$ given $\mathcal E_{t,\epsilon}$ by separation), any path exiting an enlarged tube $\overline B(z_i, 3 r_i)$ after visiting $B(z_i, r_i)$ incurs excursion kinetic excess $\ge 2 H_i^2 q(t) = 2 |\psi(z_i)|^2 / q(t) \to \infty$ as $t \downarrow 0$, while paths missing all tubes have cost $\ge |y-x|^2/(2t) - o_t(1)$. Hence for every fixed dyadic $J$ and every continuous price $f$ on $B_J$,
$$
\inf_{B_J}(T_{0,t} H + f) \xrightarrow{t \downarrow 0} \min\Big\{\inf_{B_J}(H + f),\ \min_{1 \le i \le k}\big(H(z_i) + \psi(z_i) + f(z_i)\big)\Big\}
$$
in conditional probability, with uniform global lower growth bound $T_{0,t} H(x) \ge -C_H(1+|x|)^a - \|\psi\|_\infty$. Sending $t \downarrow 0$ and then $\epsilon, \delta \downarrow 0$ gives convergence in the exact sense of Track 159 (34) to $H + \psi$ (using $\psi \le 0$). Because $V = \lambda^{-1} K_b V$ lies in the image of $K_b$, Track 159 line 655 ensures pointwise convergence $\lim_{\epsilon,\delta \downarrow 0}\lim_{t \downarrow 0} \mathbb E[V(S_c \tau_y T_{0,t} H) \mid H, \mathcal E_{t,\epsilon}] = V(\tau_y (H + \psi))$ for every $y \in \mathbb R^2$. Moreover, for $|y| \ge 2M + 4$, paths from $B(0, M+1)$ to $B(y, |y|/4)$ during $[0, t]$ pay kinetic cost $\ge c |y|^2/t \gg \|\psi\|_\infty$, and the atom tail $\rho \ge |y|/4$ is bounded by $C(H, \|\psi\|_\infty)(1 + |y|)^{-6}$ uniformly in $t, \epsilon, \delta$. Dominated convergence in (6.7) proves (6.4) for each deterministic $\psi \le 0$. Passing to a countable uniformly dense subset of $\{\psi \in C_c(B_M) : \psi \le 0\}$ for each integer $M \ge 1$ and using the same continuity and $O(|y|^{-6})$ domination yields (6.4) simultaneously for all $\psi \in C_c(\mathbb R^2)$ with $\psi \le 0$ on one full-$\mu$-measure set of $H$.

**(d)** Let $\widetilde H$ be an independent conditional copy of $H$ inside $B_{0.9R}$ given $\mathcal F_{\rm out}(B_{0.9R})$, so $\widetilde H \sim \mu$ marginally and $\widetilde H \equiv H$ outside $B_{0.9R}$. Define $h_{\rm min}(x) := \min(H(x), \widetilde H(x))$. Then $\psi_H := h_{\rm min} - H \le 0$ and $\psi_{\widetilde H} := h_{\rm min} - \widetilde H \le 0$ are both continuous and supported in $\overline B_{0.9R}$. Applying (6.4) to $(H, \psi_H)$ and to $(\widetilde H, \psi_{\widetilde H})$ (both lying in the full-$\mu$-measure set simultaneously a.s.) and subtracting gives
$$
\int_{\mathbb R^2} \Big(V(\tau_y \widetilde H) - V(\tau_y H)\Big)\,dy = 0 \qquad \text{almost surely.}
\tag{6.8}
$$
Splitting $\mathbb R^2 = B_R \cup B_R^c$:
$$
\int_{B_R} V(\tau_y \widetilde H)\,dy - \int_{B_R} V(\tau_y H)\,dy
= -\int_{|y| \ge R} \Big(V(\tau_y \widetilde H) - V(\tau_y H)\Big)\,dy.
$$
For $|y| \ge R$, $\widetilde H$ and $H$ agree identically on $B(y, |y| - 0.9R)$, so every atom $F_\rho$ in $V = \sum_\rho a_\rho F_\rho$ with $\rho < |y| - 0.9R$ cancels identically. The remaining atoms have $L^2$ norm bounded by $C (|y| - 0.9R)^{-6}$. By Minkowski's inequality,
$$
\left\|\int_{|y| \ge R} \Big(V(\tau_y \widetilde H) - V(\tau_y H)\Big)\,dy\right\|_{L^2}
\le C \int_{|y| \ge R} (|y| - 0.9R)^{-6}\,dy \le C'\, R^{-4}.
$$
Dividing by $R$ gives $2\,\mathbb E[\mathrm{Var}(X_R \mid \mathcal F_{\rm out}(B_{0.9R}))] = \|X_R(\widetilde H) - X_R(H)\|_{L^2}^2 \le (C')^2 R^{-10}$. The identical atom-tail bound with $H$ replaced outside $B_{1.1R}$ gives $\mathbb E[\mathrm{Var}(X_R \mid \mathcal F_{\rm in}(B_{1.1R}))] \le C R^{-10}$.

For item (1), let $\mu_R(du) := R^2 \sigma_V(du/R)$. By (5.2) at $d_* = 1$, $\mu_R(E)$ is nondecreasing in $R$ and bounded by $C_0(F)$ on compact sets (via (6.2)), so $\mu_R \uparrow \sigma_\infty$ vaguely to a nonzero scale-invariant Radon measure ($\sigma_\infty(cE) = c^2 \sigma_\infty(E)$) with $\int e^{-|u|^2}\,d\sigma_\infty(u) = L_* > 0$. By Fatou and $|\widehat{\mathbf 1_{B_1}}(0)| = \pi > 0$,
$$
\liminf_{R \to \infty} \|X_R\|_{L^2(\mu)}^2
= \liminf_{R \to \infty} \int_{\mathbb R^2} \big|\widehat{\mathbf 1_{B_1}}(u)\big|^2\,d\mu_R(u)
\ge \int_{\mathbb R^2} \big|\widehat{\mathbf 1_{B_1}}(u)\big|^2\,d\sigma_\infty(u) \ge c_1 L_* > 0.
$$

Finally, if $V = \mathrm{div}\, J$ with $J \in L^2(\mu)$, then $R^2 \|g_R * V\|_{L^2(\mu)}^2 \le \int_{\mathbb R^2} (R^2 |k|^2 e^{-R^2 |k|^2})\,d\sigma_J(k) \to 0$ as $R \to \infty$ by dominated convergence (since $u e^{-u} \le e^{-1}$ and vanishes pointwise at $u = 0$ and $u = \infty$), contradicting $f(R) \ge f(1) > 0$. Similarly, for a discrete Jacobian null Lagrangian $V(h) = \nabla h \cdot \nabla^\perp \phi(h) = \mathrm{div}(h \nabla^\perp \phi(h))$ with $\phi \in L^2(\mu)$, Green's theorem and integration by parts around $\partial B_R$ express $X_R = -R^{-1} \int_{\partial B_R} (\partial_s H(y))\,\phi(\tau_y H)\,ds(y)$ as a $1/R$-normalized 1D boundary integral of a centered stationary $L^2(\mu)$ field (with any constant mean cancelling around the closed loop); spatial mixing of $\mu$ (*Rays* Proposition `cone`) forces $\|X_R\|_{L^2(\mu)}^2 \to 0$, again contradicting item (1). $\square$

---

## 7. Exact Minimal Remaining Open Inequalities for $d = 1$ and $d = \beta$

Our theorems isolate the **exact minimal remaining geometric/analytic inequalities** needed to break $d = 1$ and $d = \beta = 11/9$ in 2+1D, and clarify why $d = 1$ and $d = \beta$ require genuinely different inputs.

### 7.1. Minimal Open Problems for the $d = 1$ CLT Barrier ($\liminf_{W\to\infty} W^2 \mathcal I(W) = 0$)

Two distinct clean pathways remain open:

1. **Pathway I (Static-CLT + No Hidden Conserved $d=1$ Density, via Theorems 4–5).**
   To prove $\liminf_{W\to\infty} W^2 \mathcal I(W) = 0$ (and hence whole-ball (TI) at $W^{-1-\epsilon}$), it suffices to prove the two inputs:
   - **(O1-Static-CLT):** For each $F_j$ in the countable affine-invariant determining family, the time-zero stationary field has bounded CLT variance:
     $$
     \limsup_{L \to \infty} L^2 \int_{\mathbb R^2} e^{-L^2 |k|^2}\,d\sigma_0^{F_j}(k) < \infty.
     \tag{7.1}
     $$
     *(This alone kills all eigenvalues of $K_b$ with $|\lambda| > b^{-1}$ and all nontrivial Jordan blocks on $|\lambda| = b^{-1}$.)*
   - **(O2-No-Conserved-GFF-Mode):** Exclude any nonzero simple eigenvector $V \in \mathcal V_1^{\rm aff}$ of $\{K_c : c \ge 1\}$ with $\mathrm{Re}(\Delta) = 1$, tilt-translation covariance $V(H + v\cdot \mathrm{id}) = V(\tau_{-v} H)$, exact local conservation (6.3), null-Lagrangian invariance (6.4), and boundary determination Theorem 5(d). *(In particular, note that a 2D biharmonic field $\Psi$ with $\Delta \Psi = \xi$ (2D white noise) and $\nabla \Psi$ a 2D GFF formally satisfies (6.4) and Theorem 5(d) even in the $O(2)$-invariant scalar sector; ruling out such a mode in 2+1D FPP must use the dynamic min-plus conservation equation (6.3) or the roughness $\alpha = 7/18 > 0$ together with tilt-translation covariance (5.5).)*

2. **Pathway II (Direct Signed First-Variation Cancellation, via Theorem 1).**
   Prove directly that for each $F_j$,
   $$
   \liminf_{W \to \infty} W^\alpha \big\|\mathcal R_W^{F_j}(H)\big\|_{L^2(\mu)} = 0
   \qquad \text{(at } \kappa = 7/29:\ o(W^{-7/18})\text{)}.
   \tag{7.2}
   $$
   As Theorem 2(c) proves, any proof of (7.2) must extract **strictly more than $\alpha = 7/18$ powers of signed cancellation** beyond the unsigned shock-count bound (and even proving $o(1)$, which clears $d = \gamma = 11/18$, already requires overcoming the unproved upper bound $p_{\rm shock}(W) = O(W^{-1})$ or cancelling without bounding $p_{\rm shock}$ first).

### 7.2. Why $d = \beta = 11/9$ Cannot Follow from Static CLT Alone

Even if (0.1) closes completely at $d = 1$ (giving whole-ball (TI) at $W^{-1-\epsilon}$), **Pathway I cannot cross $d = 1$ toward $d = \beta = 11/9$**. The obstruction is elementary and already visible in 1+1D Brownian motion $B$: for the smooth bounded affine-invariant observable $F(h) = \cos(h(1) - 2h(0) + h(-1))$, the time-zero covariance $\mathrm{Cov}(\cos X(0), \cos X(x)) = e^{-2}(\cosh R(x) - 1)$ is nonnegative, compactly supported on $[-2, 2]$, and strictly positive near $0$. Hence $L \int e^{-L^2 k^2} d\sigma_0^F(k) \to c > 0$. Likewise in 2+1D, whenever (TI) holds past $d = 1$, $\mathrm{Cov}_\mu(F(\tau_0 H), F(\tau_z H))$ is absolutely integrable (since it decays as $O(|z|^{-2-2\epsilon})$ by the martingale splitting at lag $w(s) \asymp |z|/(\log|z|)^C$), so generically $L^2 \int e^{-L^2 |k|^2} d\sigma_0^F(k) \to S_F(0; 0)/(4\pi) \in (0, \infty)$. Consequently, for every $d > 1$,
$$
W^{2d} \int_{\mathbb R^2} e^{-W^2 |k|^2}\,d\sigma_0^F(k) \asymp W^{2(d - 1)} \longrightarrow +\infty.
$$
Thus clearing the window $d \in (1, \beta]$ ($1 < d \le 11/9$) necessarily requires **dynamic** cancellation of $M_t F$ itself — equivalently:
- via Theorem 1: $\liminf_{W \to \infty} W^\gamma \|\mathcal R_W^{F_j}(H)\|_{L^2(\mu)} = 0$ (strictly more than $\gamma = 11/18$ powers of cancellation in $\mathcal R_W^F$); or
- via the second-order tilt-shear identity $t^2 \Delta_x (M_t F)(\tau_x H) = \Delta_v (M_t F)(\tau_x H_v)|_{v=0}$ (differentiating (2.5) twice in $v$), where $t^2 / W^2 = W^{2\gamma} = W^{\beta}$ (so squaring gives $W^{2\beta} \int W^4 |k|^4 e^{-W^2 |k|^2}\,d\sigma_t^F(k)$), so clearing $d = \beta$ becomes the **zero-margin** second-variation condition
  $$
  \liminf_{W \to \infty} \left\|\int_{\mathbb R^2} g_W(x)\,\Delta_v (M_t F_j)(\tau_x H_v)\Big|_{v=0}\,dx\right\|_{L^2(\mu)} = 0,
  \tag{7.3}
  $$
  whose analysis requires controlling the distributional dipole $\sum_i f_i \mathrm{div}_v Z_v(x+x_i)$ across the fractal competition interface.

---

## 8. Scope and Dependency Audit

- **Read-only inputs used:** Continuum model axioms, Theorem 2.1, (7), (33), (34), Theorem 7.1, Corollary 7.2, (36a)–(36b), (38), (41)–(41a), and Lemma 7.5 of Track 159; Theorems 2.1, 3.1, and §§3–4 of Track 138; Theorems 1 and 6 of `response.tex`; Proposition `cone`, Lemma `profiles`, Theorem A, and Theorem C of *Rays*; Lemma `space` and §§6–10 of *Braids*; Proposition `count` of *Midpoints*; and the confined cheap-crossing lemma of *Pairs*.
- **Retired dead ends respected:** None of the retired dead ends (realized-velocity mixtures from Track 138 Theorem 2.1, unbounded half-line independence from `response.tex` Theorem 6, unweighted full-state $a_3$ from Track 159 Proposition 5.1) were revived.
- **Verification status:** All five theorems above are proved analytically within the stated continuum inputs. No numerical computations were performed. The main target $\liminf_{W\to\infty} W^2 \mathcal I(W) = 0$ remains open, reduced cleanly to (O1)+(O2) or (7.2).

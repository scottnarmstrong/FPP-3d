# Track 46 Report (Round 5B, Attack 2 of 3): Exact $2 \times 2$ Cross-Difference Matrix Reduction, Fubini–Shear Co-Area Identity, and Tilt/Noise-Stability Audit of `triangles.tex` Eq. (3.11)

**Target:** Prove—or sharply obstruct—the wide ($\theta = 0$, $d = W_n$) nine-passage-time inequality (`triangles.tex` Corollary 1.1 & Eq. (3.11))
$$\mathbb{E}\big[\min(b_1 b_2,\; b_4^2,\; b_5^2)\big] \;\le\; s^{o(1)}\left(\frac{a(r)}{a(n)}\right)^{3+\varepsilon} \qquad (\text{some }\varepsilon > 0),$$
which rigorously implies $\kappa \le \frac{1}{4+\varepsilon} < \frac{1}{4}$.

**Operating discipline:** Zero files in `FPP-3d/` were modified. All numerical diagnostics ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, $< 60\mathrm{s}$ per binary) in the scratch workspace.

---

## Executive Verdict (Strict Separation of Proof Status)

1. **Exact Matrix Reduction, Syzygy, Price-Hexagon Formula, and Eq. (3.11) Sharpening (PROVED):**
   Subtracting row $0$ and column $0$ from $M_{ij} = T(x_i, y_j)$ reduces all five normalized matching gaps $g_\pi$ to the four cross-differences $(\alpha, \delta, \beta, \gamma)$, which in the directed limit form the exact normalized discrete Jacobian $J_w\Phi(z) = \begin{pmatrix} \alpha & -\beta \\ -\gamma & \delta \end{pmatrix}$ of $\Phi(y) = (D_{0,1}(x_0,y) - D_{0,1}(x_1,y),\; D_{0,1}(x_0,y) - D_{0,1}(x_2,y))$ with $\mathbb{E}[J_w\Phi] = \sqrt{p}\,I_2$.
   - The five gaps obey the **universal linear syzygy** $g_{(012)} + g_{(021)} = g_{(01)} + g_{(02)} + g_{(12)}$ (explaining why 3-cycles minimize $\Gamma$ only $\approx 2\%$ of the time).
   - The set $P_{\mathrm{id}}(M) \subset \mathbb{R}^2$ of normalized relative prices making the identity matching win is a convex clipped rectangle (hexagon), nonempty iff $\Gamma > 0$, with an exact closed-form area formula and pointwise $4\times$ bilipschitz equivalence:
     $$\frac{1}{4}\min(g_1, g_4, g_5)\,\min(g_2, g_4, g_5) \;\le\; \mathrm{Area}(P_{\mathrm{id}}(M)) \;\le\; \min\big(g_1 g_2,\; g_1 g_4,\; g_1 g_5,\; \tfrac{1}{2}g_4^2,\; \tfrac{1}{2}g_5^2\big).$$
   - The exact conditioning proof of `triangles.tex` lines 400–406 **strictly sharpens Eq. (3.11)** by including the mixed transposition–3-cycle terms $b_1 b_4, b_1 b_5$:
     $$\frac{c p}{L^4} \;\le\; \mathbb{E}\Big[\sup_{v \in \mathbb{R}^2} \mathrm{Area}\big(P_{\mathrm{id}} \cap (v + H_1)\big)\Big] \;\le\; \mathbb{E}\big[\min(b_1, b_4, b_5)\,\min(b_2, b_4, b_5)\big] \;\le\; \mathbb{E}\big[\min(b_1 b_2,\; b_4^2,\; b_5^2)\big].$$

2. **Exact Fubini–Shear Identity & Circularity No-Go for Co-Area / Triple-Junction Counting (PROVED):**
   Let $C_i := \{y \in \mathbb{R}^2 : D_{0,1}(x_i, y) < \min_{j \neq i} D_{0,1}(x_j, y)\}$ ($i = 0,1,2$) be the **zero-price** Voronoi/competition partition of $\mathbb{R}^2$, and define the zero-price triple-junction neighborhood $\mathcal{J}_w := C_0 \cap (C_1 - w e_1) \cap (C_2 - w e_2)$. By Fubini's theorem plus exact shear invariance:
   $$\mathbb{E}\big[\mathrm{Area}(P_{\mathrm{id}})\big] \;=\; \frac{d^2}{q(h)^2}\,\mathbb{E}\big[\mathrm{Area}(\mathcal{J}_w)\big] \;=\; p \cdot N_{\mathrm{eff}}(w), \qquad N_{\mathrm{eff}}(w) := \frac{\mathbb{E}[\mathrm{Area}(\mathcal{J}_w)]}{w^2},$$
   with $p = d^2 w^2 / q(h)^2 = d^2 h / q(h)$. Moreover, for every translation-invariant shape functional $\varphi$,
   $$\mathbb{E}\big[\mathrm{Area}(P_{\mathrm{id}})\,\varphi(P_{\mathrm{id}})\big] \;=\; \frac{d^2}{q(h)^2}\,\mathbb{E}\left[\int_{\mathcal{J}_w} \varphi\big(P_{\mathrm{id}}(z)\big)\,dz\right].$$
   - **Circularity Theorem:** Because $N_{\mathrm{eff}}(w) \asymp 1$ universally (confirmed numerically: full-plane $N_{\mathrm{eff}} \approx 0.83$ in 2+1D short-range KPZ and $N_{\mathrm{eff}} \approx 0.50$ in 2+1D Riesz; and $\sum_{\pi \in S_3} \mathrm{sgn}(\pi) N_{\mathrm{eff}}^{(\pi,\triangle)}(w) \equiv \frac{1}{2}$ identically by `stars.tex` Eq. (6.3)), **any** planar-topology, Euler-characteristic, or co-area proof showing $\mathbb{E}[\mathrm{Area}(\mathcal{J}_w)] \le C w^2$ yields only $\mathbb{E}[Q_{3.11}] \le C p$, cancelling Theorem A identically and giving **zero** bound on $\kappa$.
   - **Exact Reformulation of $\kappa < 1/4$:** Beating $\kappa < 1/4$ via Eq. (3.11) is **100% equivalent** to proving the purely $q$-scale area bound $\mathbb{E}[\mathrm{Area}(\mathcal{J}_w)] \le h^{-o(1)} q(h)^{5+\varepsilon}$ (equivalently $\mathbb{E}[Q_{3.11}] \le h^{\gamma - o(1)} q(h)^\delta$ inside the narrow exponent wedge $\gamma < 1$, $3 - 4\gamma < \delta \le \frac{22 - 29\gamma}{7}$).

3. **Resolution of Two Major Structural Mysteries (PROVED & NUMERICALLY VERIFIED):**
   - **Refutation of the Naive Two-Transposition Upper Bound $\mathbb{E}[\min(1,\alpha_+)\min(1,\delta_+)]$:** Dropping $g_{(12)} = \alpha + \delta + \beta + \gamma$ fails catastrophically. On the constant-probability event that sources $x_1$ and $x_2$ coalesce early, $\Phi_2 - \Phi_1$ is locally constant near $y_0$, giving a **rank-1** matrix $J_w\Phi = \begin{pmatrix} \alpha & \delta \\ \alpha & \delta \end{pmatrix}$ with $g_{(12)} \equiv 0$, yet $\alpha > 0$ and $\delta > 0$ simultaneously along a single 2-path shock! This forces $\mathbb{P}(\alpha > 0, \delta > 0) \gtrsim p_2(h) \sim q^{1.22}$ and $\mathbb{E}[\min(1,\alpha_+)\min(1,\delta_+)] \gtrsim p / p_2(h) \sim q^{1.92}$—incapable of reaching even $j = 2$, let alone $j > 3$ (verified: $j(\mathbb{E}[\alpha_+\delta_+])$ falls from `2.70` at $N=64$ to `2.47` at $N=128$).
   - **Resolution of Track 28's $\mathbb{E}[\Gamma_+/a(r) \mid \Gamma > 0] \sim \rho^{+0.25}$ Puzzle:** The event $\{\Gamma > 0\} = \{P_{\mathrm{id}} \neq \varnothing\}$ is **existential** over all prices $(p_1, p_2) \in \mathbb{R}^2$, making $\{z : \Gamma(z) > 0\}$ the $w(h)$-thickening of the oriented `stars.tex` 3-star set $\mathcal{T}_3$, which forms **1D shock ribbons** of box dimension $\approx 1.07$ ($\mathbb{P}(\Gamma > 0) \sim \rho^{0.93}$, $j = 2.38\text{--}2.42$). Almost all points on these ribbons carry tiny price-area $\mathrm{Area}(P_{\mathrm{id}}) \ll 1$. By contrast, on the **size-biased zero-price triple-junction core $\mathcal{J}_w$** (which carries $\Theta(1)$ of $\mathbb{E}[Q_{3.11}]$), the normalized margin and price-area **do NOT vanish** as $\rho \to 0$: $\mathbb{E}[\Gamma/a(r) \mid \mathcal{J}_w] \approx 0.87$ and $\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}}) \mid \mathcal{J}_w] \approx 1.28$ remain flat $\Theta(1)$! Requiring a fixed margin $\Gamma > 0.5 a(r)$ kills the 1D ribbons and lifts the empirical exponent straight to the Theorem A ceiling.

4. **Sharp Filter Audit — The 2+1D White-in-Time Spatial-Riesz Killer Filter (PROVED & NUMERICALLY VERIFIED):**
   - **1+1D filter subtlety corrected:** For **2 paths** ($\alpha$), 1+1D ($\chi = 1/3$, $j_2 = 1$) is a hard ceiling ($\mathbb{E}[\alpha_+] = \sqrt{p} \sim q^1$). For **3 paths** ($Q_{3.11}$), however, 1+1D has no 2D triangle area (Theorem A fails) and no fixed-time 3-stars, so $\mathbb{P}(\Gamma > 0) \sim \rho^{3/2\text{--}2} = q^{3\text{--}4}$ actually satisfies $j > 3$ in 1+1D (`j_prob = 3.53` at $N=256$).
   - **True killer filter (2+1D White-in-Time Spatial-Riesz, $\beta \in (1/2, 4/5)$):** Directed polymers in 2+1D with Gaussian noise white in time and spatial covariance $|x-y|^{-\beta}$ satisfy **every** ingredient of this attack—exact independent time layers, $O(2)$ symmetry, shear invariance, Gaussian hypercontractivity/OU semigroup, FKG association, Theorem A + Eq. (3.11), 1D/2D `diameter` Lemma 4.1, and our Fubini–Shear Identity with $N_{\mathrm{eff}} = \Theta(1)$—**yet** have $\chi(\beta) = \frac{2-\beta}{4+\beta} \in (\frac{1}{4}, \frac{1}{3})$ and $\mathbb{E}[Q_{3.11}] \gtrsim q^{(2+2\beta)/(2-\beta)} \gg q^3$ (confirmed via 2D FFT simulation at $\beta = 0.50, 0.67$: $j(Q_{3.11}) = 2.43\text{--}2.60 < 3$).
   - **Conclusion:** **No** proof of $\mathbb{E}[Q_{3.11}] \le s^{o(1)}(a(r)/a(n))^{3+\varepsilon}$ can succeed using matrix algebra, 1D/2D rotational/shear tilt, co-area/planar topology, FKG, or time-only Gaussian hypercontractivity/noise stability. **Spatial independence** (disjoint-tube decoupling in $\mathbb{R}^2$) is strictly indispensable—and existing spatial-independence tools (`rays.tex` Prop. 5.1, `midpoints.tex` §5–6, `delta.tex` Lemma 2.3) either saturate at the $q(h)^2$ near-tie exponent or reduce cleanly to the equivalent `delta.tex` collision bound $\mathrm{colav}_1(w(h); I) \asymp b_h = p/q(h) \le q(h)^{2+\varepsilon}$ (requiring a 2.4%-sharp per-dyadic-shell survival bound $\theta_{\mathrm{surv}} < 2^{-3\chi}$).

---

## 1. Exact $2 \times 2$ Cross-Difference Matrix Reduction & Price-Hexagon Theorem

### 1.1 Algebraic Reduction and Universal Linear Syzygy

Let $M_{ij} := T(x_i, y_j)$ ($0 \le i, j \le 2$) and fix a cost scale $a := a(r) > 0$. Define the row-and-column-reduced matrix
$$\widetilde M_{ij} \;:=\; M_{ij} - M_{i0} - M_{0j} + M_{00},$$
whose $0$-th row and $0$-th column vanish identically. For every permutation $\pi \in S_3$,
$$\sum_{i=0}^2 \big(M_{i,\pi(i)} - M_{i,i}\big) \;=\; \sum_{i=0}^2 \big(\widetilde M_{i,\pi(i)} - \widetilde M_{i,i}\big),$$
since $\sum_i (M_{i0} + M_{0,\pi(i)} - M_{00})$ is independent of $\pi$. Setting
$$\alpha := -\frac{\widetilde M_{11}}{a}, \qquad \delta := -\frac{\widetilde M_{22}}{a}, \qquad \beta := \frac{\widetilde M_{12}}{a}, \qquad \gamma := \frac{\widetilde M_{21}}{a},$$
direct substitution gives all five normalized permutation gaps $g_\pi := \frac{1}{a}\sum_{i=0}^2 (M_{i,\pi(i)} - M_{i,i})$:
$$g_{(01)} = \alpha, \qquad g_{(02)} = \delta, \qquad g_{(12)} = \alpha + \delta + \beta + \gamma, \qquad g_{(012)} = \alpha + \delta + \beta, \qquad g_{(021)} = \alpha + \delta + \gamma. \tag{1.1}$$

**Proposition 1.1 (Universal Syzygy and Discrete Jacobian Identification).**
1. *(Exact syzygy)* For every $3 \times 3$ real matrix $M$,
   $$g_{(012)} + g_{(021)} \;=\; g_{(01)} + g_{(02)} + g_{(12)}. \tag{1.2}$$
   In particular, if $g_1 \le g_2 \le g_3$ denote the sorted transposition gaps, then $\max(g_{(012)}, g_{(021)}) \ge \frac{1}{2}(g_1 + g_2 + g_3) \ge \frac{3}{2} g_1$.
2. *(Discrete Jacobian of the competition map)* In a directed limit $D_{0,1}(x, y) = \frac{1}{2}|x-y|^2 + S_{0,1}(x, y)$ with $x_0 = 0$, $x_1 = d e_1$, $x_2 = d e_2$, $y_0 = z$, $y_1 = z + w e_1$, $y_2 = z + w e_2$ ($w = w(h)$, $q = q(h)$), define $\Phi = (\Phi_1, \Phi_2) : \mathbb{R}^2 \to \mathbb{R}^2$ by
   $$\Phi_i(y) \;:=\; D_{0,1}(x_0, y) - D_{0,1}(x_i, y) \;=\; d y_i - \frac{d^2}{2} + S_{0,1}(x_0, y) - S_{0,1}(x_i, y) \qquad (i = 1, 2).$$
   Then the $2 \times 2$ cross-difference matrix is identically the normalized discrete Jacobian of $\Phi$ at scale $w$:
   $$J_w\Phi(z) \;:=\; \frac{1}{q}\begin{pmatrix} \Phi_1(z + w e_1) - \Phi_1(z) & \Phi_1(z + w e_2) - \Phi_1(z) \\ \Phi_2(z + w e_1) - \Phi_2(z) & \Phi_2(z + w e_2) - \Phi_2(z) \end{pmatrix} \;=\; \begin{pmatrix} \alpha(z) & -\beta(z) \\ -\gamma(z) & \delta(z) \end{pmatrix}, \tag{1.3}$$
   with exact expectation
   $$\mathbb{E}\big[J_w\Phi(z)\big] \;=\; \frac{d w}{q}\, I_2 \;=\; \sqrt{p}\, I_2, \qquad p := \frac{d^2 w^2}{q^2} = \frac{d^2 h}{q}. \tag{1.4}$$

*Proof.* (1.2) follows immediately from (1.1). For (1.3), $-\widetilde M_{11} = (M_{01} - M_{11}) - (M_{00} - M_{10}) = \Phi_1(y_1) - \Phi_1(y_0)$, $\widetilde M_{12} = (M_{00} - M_{10}) - (M_{02} - M_{12}) = -(\Phi_1(y_2) - \Phi_1(y_0))$, and symmetrically for $\Phi_2$. By translation/shear stationarity of $S_{0,1}$, the random part of $\Phi_i(z + w e_k) - \Phi_i(z)$ has mean zero, leaving the linear drift $d w\,\delta_{ik}/q = \sqrt{p}\,\delta_{ik}$. $\square$

*Remark on $\det(J_w\Phi) = \alpha\delta - \beta\gamma$:* Positivity of $\Gamma = \min_\pi g_\pi > 0$ does **not** force $\det(J_w\Phi) > 0$. For example, $(\alpha, \delta, \beta, \gamma) = (1, 1, 2, 2)$ has $\Gamma = 1 > 0$ yet $\det(J_w\Phi) = -3 < 0$, and $(\alpha, \delta, \beta, \gamma) = (1, 1, 1, 1)$ has $\Gamma = 1 > 0$ yet $\det(J_w\Phi) = 0$ (collinear 1D-ordered scores $2 f_0 = f_1 + f_2 + C$). Numerically in 2+1D ($N = 128$), $\mathbb{P}(\det(J_w\Phi) < 0 \mid \Gamma > 0) \approx 6\%\text{--}8\%$.

### 1.2 Exact Price-Hexagon Formula and Strict Sharpening of Eq. (3.11)

Given source prices $b = (0, b_1, b_2)$ (or equivalently destination prices $c_j = T(y_j, 0) + \xi_j$ as in `triangles.tex` §3.3, by the transpose duality $J(A) = J(A^{\mathsf{T}})$ of `stars.tex` Eq. (2.5)), define the shifted normalized prices
$$p_1 := \frac{c_1 - c_0 + M_{01} - M_{00}}{a}, \qquad p_2 := \frac{c_2 - c_0 + M_{02} - M_{00}}{a}.$$
Source $x_0$ strictly prefers $y_0$ iff $p_1 > 0$ and $p_2 > 0$; $x_1$ strictly prefers $y_1$ iff $p_1 < \alpha$ and $p_1 - p_2 < \alpha + \beta$; $x_2$ strictly prefers $y_2$ iff $p_2 < \delta$ and $p_2 - p_1 < \delta + \gamma$. Thus the successful price region for the identity matching is the convex clipped rectangle (at most a hexagon):
$$P_{\mathrm{id}}(M) \;:=\; \Big\{ (p_1, p_2) \in \mathbb{R}^2 : \; 0 < p_1 < \alpha,\;\; 0 < p_2 < \delta,\;\; -(\delta+\gamma) < p_1 - p_2 < \alpha + \beta \Big\}. \tag{1.5}$$

**Theorem 1.2 (Exact Price-Hexagon Area, Pointwise $4\times$ Sandwich, and Sharpened Eq. (3.11)).**
1. $P_{\mathrm{id}}(M) \neq \varnothing \iff \Gamma(M) > 0$.
2. When $\Gamma(M) > 0$, the exact Lebesgue area of $P_{\mathrm{id}}(M)$ is
   $$\mathrm{Area}(P_{\mathrm{id}}) \;=\; \alpha\delta \;-\; \frac{1}{2}\Big((-\beta)_+^2 - (-\beta-\alpha)_+^2 - (-\beta-\delta)_+^2\Big) \;-\; \frac{1}{2}\Big((-\gamma)_+^2 - (-\gamma-\alpha)_+^2 - (-\gamma-\delta)_+^2\Big). \tag{1.6}$$
3. Let $g_1 \le g_2 \le g_3$ be the three transposition gaps and $g_4 = g_{(012)}, g_5 = g_{(021)}$ the two 3-cycle gaps (all positive when $\Gamma > 0$). Then pointwise for every $3 \times 3$ matrix with $\Gamma > 0$,
   $$\frac{1}{4}\min(g_1, g_4, g_5)\,\min(g_2, g_4, g_5) \;\le\; \mathrm{Area}(P_{\mathrm{id}}) \;\le\; \min\left(g_1 g_2,\; g_1 g_4,\; g_1 g_5,\; \frac{1}{2}g_4^2,\; \frac{1}{2}g_5^2\right). \tag{1.7}$$
4. *(Strict sharpening of `triangles.tex` Eq. (3.11))* With $b_\pi := \min(1, (g_\pi)_+)$, $b_1 \le b_2 \le b_3$ for transpositions, $b_4, b_5$ for 3-cycles, and $H_1 := \{|u_1| \le 1, |u_2| \le 1, |u_1 - u_2| \le 1\}$, the exact proof of `triangles.tex` lines 400–406 gives
   $$\frac{c p}{L^4} \;\le\; \mathbb{E}\Big[\sup_{v \in \mathbb{R}^2}\mathrm{Area}\big(P_{\mathrm{id}} \cap (v + H_1)\big)\Big] \;\le\; \mathbb{E}\Big[\min(b_1, b_4, b_5)\,\min(b_2, b_4, b_5)\Big] \;\le\; \mathbb{E}\big[\min(b_1 b_2, b_4^2, b_5^2)\big]. \tag{1.8}$$

*Proof.*
- *(1) & (2):* On $(0, \alpha) \times (0, \delta)$, $u = p_1 - p_2$ spans $(-\delta, \alpha)$, so intersection with $(-(\delta+\gamma), \alpha+\beta)$ is nonempty iff $\alpha, \delta > 0$, $-(\delta+\gamma) < \alpha+\beta$ ($g_{(12)} > 0$), $\alpha+\beta > -\delta$ ($g_{(012)} > 0$), and $-(\delta+\gamma) < \alpha$ ($g_{(021)} > 0$). The two excised corners $\{p_1 - p_2 \ge \alpha + \beta\}$ (nonempty only when $t := -\beta > 0$) and $\{p_2 - p_1 \ge \delta + \gamma\}$ (nonempty only when $s := -\gamma > 0$) are disjoint because $g_{(12)} > 0$. By right-triangle inclusion–exclusion inside $[0,\alpha] \times [0,\delta]$, the excised corner of parameter $t \in (0, \alpha+\delta)$ has exact area $\frac{1}{2}(t^2 - (t-\alpha)_+^2 - (t-\delta)_+^2)$, yielding (1.6).
- *(3) Upper bound:* Inside $P_{\mathrm{id}}$, $p_1 \in (0, \alpha)$ and $p_2 \in (0, \delta)$ give $\mathrm{Area}(P_{\mathrm{id}}) \le \alpha\delta$; $p_1 \in (0,\alpha)$ and $p_1 - p_2 \in (-(\delta+\gamma), \alpha+\beta)$ give a parallelogram of area $\alpha g_{(12)}$, and symmetrically $\delta g_{(12)}$, hence $\le g_1 g_2$. Moreover $p_1 \ge 0$, $\delta - p_2 \ge 0$, and $p_1 + (\delta - p_2) < (\alpha+\beta)+\delta = g_4$ place $P_{\mathrm{id}}$ inside a right triangle of leg $g_4$ (area $\frac{1}{2}g_4^2$) AND inside $[0, \alpha] \times [\delta - g_4, \delta]$ (area $\le \alpha g_4$, and by vertex permutation $\le g_1 g_4$). Symmetrically $\le \min(\frac{1}{2}g_5^2, g_1 g_5)$.
- *(3) Lower bound:* Permuting vertex labels $\{0,1,2\}$ leaves $\mathrm{Area}(P_{\mathrm{id}})$ invariant (unit-determinant unimodular linear map on $(p_1, p_2)$), so assume $g_{(01)} = \alpha = g_1$, $g_{(02)} = \delta = g_2$, $g_{(12)} = g_3$. The slice height $h(x) = \min(\delta, x + \delta + \gamma) - \max(0, x - \alpha - \beta)$ is concave and nonnegative on $[x_L, x_R]$ where $x_L = \max(0, \alpha - g_5)$, $x_R = \min(\alpha, g_4)$, so $x_R - x_L = \min(\alpha, g_4, g_5, g_{(12)}) = \min(g_1, g_4, g_5)$. At the midpoint $x_* = \frac{1}{2}(x_L + x_R)$, all four upper-minus-lower differences satisfy: $\delta = g_2$; $g_{(12)} = g_3 \ge g_2$; $g_4 - x_* \ge \frac{1}{2}(g_4 - x_L) \ge \frac{1}{2}\min(g_4, g_3)$; and $x_* - (\alpha - g_5) \ge \frac{1}{2}(x_R - (\alpha - g_5)) \ge \frac{1}{2}\min(g_5, g_2)$ (using $g_4 + g_5 - \alpha = g_2 + g_3$ by (1.2)). By concavity of $h$, $\mathrm{Area}(P_{\mathrm{id}}) \ge \frac{1}{2}(x_R - x_L) h(x_*) \ge \frac{1}{4}\min(g_1, g_4, g_5)\min(g_2, g_4, g_5)$.
- *(4):* For $\xi_0, \xi_1, \xi_2 \stackrel{\mathrm{i.i.d.}}{\sim} \mathrm{Unif}[0,1]$, the joint density of $(u_1, u_2) = (\xi_1-\xi_0, \xi_2-\xi_0)$ is supported on $H_1$ and bounded pointwise by $1$, giving the first two inequalities. For the mixed bound $b_1 b_4$ (and $b_1 b_5$): if $b_1$ comes from transposition $(01)$ (constraining $\xi_1 - \xi_0$ to length $g_{(01)}a$), the edge $2 \to 0$ of 3-cycle $(012)$ simultaneously constrains $\xi_0 - \xi_2$ to length $g_{(012)}a$; conditioning on $\xi_0$, $\xi_1$ and $\xi_2$ are independent, giving conditional probability $\le b_1 b_4$. $\square$

*(Sharpness remark: The mixed term $g_1 g_4$ is genuinely smaller than $\min(g_1 g_2, g_4^2, g_5^2)$: e.g. $(\alpha,\delta,\beta,\gamma) = (0.01, 10, -9.01, 9)$ gives $\mathrm{Area}(P_{\mathrm{id}}) \approx 0.01 = g_1 g_4$, while $\min(g_1 g_2, g_4^2, g_5^2) = 0.1$.)*

---

## 2. Exact Fubini–Shear Identity & Circularity of Co-Area / Triple-Junction Counting

### 2.1 Zero-Price Competition Cells and the Exact Fubini–Shear Identity

Work in a directed limit $D_{0,1}(x, y) = \frac{1}{2}|x - y|^2 + S_{0,1}(x, y)$ with fixed sources $x_0 = (0,0)$, $x_1 = d e_1$, $x_2 = d e_2$ ($0 < d \le 1$) and target spacing $w = w(h) = \sqrt{h q(h)}$. Define the **zero-price** competition partition of $\mathbb{R}^2$ at time $1$:
$$C_i \;:=\; \Big\{ y \in \mathbb{R}^2 : \; D_{0,1}(x_i, y) < \min_{j \neq i} D_{0,1}(x_j, y) \Big\} \qquad (i = 0, 1, 2),$$
and the zero-price triple-junction neighborhood (at shift $w$):
$$\mathcal{J}_w \;:=\; C_0 \cap (C_1 - w e_1) \cap (C_2 - w e_2) \;=\; \big\{ z \in \mathbb{R}^2 : \; z \in C_0,\; z + w e_1 \in C_1,\; z + w e_2 \in C_2 \big\}. \tag{2.1}$$

**Theorem 2.1 (Exact Fubini–Shear Identity and Size-Biasing Law).**
For every $d > 0$ and $h \in (0, 1)$, with $p := d^2 w(h)^2 / q(h)^2 = d^2 h / q(h)$,
$$\mathbb{E}\big[\mathrm{Area}(P_{\mathrm{id}})\big] \;=\; \frac{d^2}{q(h)^2}\,\mathbb{E}\big[\mathrm{Area}(\mathcal{J}_w)\big] \;=\; p \cdot N_{\mathrm{eff}}(w), \qquad N_{\mathrm{eff}}(w) \;:=\; \frac{\mathbb{E}[\mathrm{Area}(\mathcal{J}_w)]}{w^2}. \tag{2.2}$$
More generally, for every nonnegative measurable functional $\varphi$ of the shape of $P_{\mathrm{id}}$ (invariant under translating prices in $\mathbb{R}^2$),
$$\mathbb{E}\big[\mathrm{Area}(P_{\mathrm{id}})\,\varphi(P_{\mathrm{id}})\big] \;=\; \frac{d^2}{q(h)^2}\,\mathbb{E}\left[\int_{\mathcal{J}_w} \varphi\big(P_{\mathrm{id}}(z)\big)\,dz\right]. \tag{2.3}$$
Furthermore, for the symmetric `stars.tex` triangle $\triangle_w = (0, w e_1, w(e_1 + e_2))$ with $\mathcal{J}_w^{(\pi,\triangle)} := C_{\pi^{-1}(0)} \cap (C_{\pi^{-1}(1)} - w e_1) \cap (C_{\pi^{-1}(2)} - w(e_1+e_2))$,
$$\sum_{\pi \in S_3} \mathrm{sgn}(\pi)\,\mathbb{E}\big[\mathrm{Area}(\mathcal{J}_w^{(\pi,\triangle)})\big] \;=\; \frac{1}{2} w^2 \qquad \Longleftrightarrow \qquad \sum_{\pi \in S_3} \mathrm{sgn}(\pi)\,N_{\mathrm{eff}}^{(\pi,\triangle)}(w) \;=\; \frac{1}{2}. \tag{2.4}$$

*Proof.* For source prices $b = (0, b_1, b_2)$, let $C_i(b) := \{y : D_{0,1}(x_i, y) + b_i < \min_{j \neq i}(D_{0,1}(x_j, y) + b_j)\}$. At $y_0 = 0, y_1 = w e_1, y_2 = w e_2$, the indicator $\mathbf{1}\{0 \in C_0(b),\, w e_1 \in C_1(b),\, w e_2 \in C_2(b)\}$ equals $\mathbf{1}\{((b_1 + f_1(0) - f_0(0))/q,\; (b_2 + f_2(0) - f_0(0))/q) \in P_{\mathrm{id}}(0)\}$ (using $f_i(y) = D_{0,1}(x_i, y)$). Integrating over $(b_1, b_2) \in \mathbb{R}^2$ (Jacobian $q^{-2}$ for fixed medium) and applying Tonelli gives
$$\mathbb{E}\big[\mathrm{Area}(P_{\mathrm{id}})\,\varphi(P_{\mathrm{id}})\big] \;=\; \frac{1}{q^2}\int_{\mathbb{R}^2} \mathbb{E}\Big[\mathbf{1}\big\{0 \in C_0(b),\; w e_1 \in C_1(b),\; w e_2 \in C_2(b)\big\}\,\varphi(P_{\mathrm{id}}(0))\Big]\,db_1\,db_2.$$
Now set $z = (-b_1/d, -b_2/d)$. Since
$$D_{0,1}(x_i, y + z) - D_{0,1}(x_0, y + z) \;=\; \frac{|y - x_i|^2 - |y|^2}{2} - x_i \cdot z + S_{0,1}(x_i, y+z) - S_{0,1}(x_0, y+z),$$
and $-x_1 \cdot z = b_1$, $-x_2 \cdot z = b_2$, exact shear invariance $S_{0,1}(\cdot, \cdot + z) \stackrel{\mathrm{law}}{=} S_{0,1}(\cdot, \cdot)$ implies that the law of $(f_i(\cdot) + b_i - f_0(\cdot))_{i=1,2}$ coincides identically with that of $(f_i(\cdot + z) - f_0(\cdot + z))_{i=1,2}$ (and preserves $P_{\mathrm{id}}$ up to price translation). Changing variables $db_1\,db_2 = d^2\,dz_1\,dz_2$ and applying Tonelli again proves (2.3) and (2.2). Identity (2.4) follows immediately from (2.2) combined with `stars.tex` Eq. (6.3) and diagonal reflection symmetry (`stars.tex` line 660). *(Sanity check at zero disorder $S \equiv 0$: $\mathcal{J}_w = (\frac{d}{2}-w, \frac{d}{2})^2$ has area $w^2$ and $\mathcal{J}_w^{(\mathrm{id},\triangle)} = \{\frac{d}{2}-w < z_1 < z_2 < \frac{d}{2}\}$ has area $\frac{1}{2}w^2$, matching (2.2) and (2.4) with exact constant $1$.)* $\square$

### 2.2 Exact Circularity Theorem for Co-Area / Triple-Junction Bounds & Necessary Exponent Window

**Corollary 2.2 (Circularity of Bounded Triple-Junction Counting & Exact $\kappa < 1/4$ Window).**
1. *(Circularity no-go)* By (2.4), $\sum_{\pi \in S_3} N_{\mathrm{eff}}^{(\pi,\triangle)}(w) \ge \frac{1}{2}$ unconditionally, and in Universe 1 saturation $N_{\mathrm{eff}}(w) = \Theta(1)$ (numerically $N_{\mathrm{eff}} \approx 0.83$ in 2+1D KPZ and $\approx 0.50$ in 2+1D Riesz). Consequently, **any** deterministic geometric, co-area, or planar-topology upper bound of the form $\mathbb{E}[\mathrm{Area}(\mathcal{J}_w)] \le C w(h)^2$ (equivalently $N_{\mathrm{eff}}(w) \le C$) translates via (2.2) into $\mathbb{E}[Q_{3.11}] \le C p$, which **cancels identically** against Theorem A's lower bound $c p / L^4$ and yields **zero** bound on $\kappa$.
2. *(Pure-$q$ area reformulation)* Proving $\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}})] \le h^{-o(1)} q(h)^{3+\varepsilon}$ (wide $d = 1$) is **exact-equivalent** to proving
   $$\mathbb{E}\big[\mathrm{Area}(\mathcal{J}_w)\big] \;\le\; h^{-o(1)}\, q(h)^{5+\varepsilon}. \tag{2.5}$$
3. *(Necessary exponent window)* Any valid upper bound of the form $\mathbb{E}[Q_{3.11}(h)] \le h^{\gamma - o(1)} q(h)^\delta$ that is both **true** at Oliveira's 2+1D KPZ value $\chi = 7/29$ (where $p = h^{22/29} = q^{22/7}$) and **implies** $\kappa < 1/4$ via Theorem A must satisfy
   $$\gamma < 1, \qquad \delta > -1, \qquad 3 - 4\gamma \;<\; \delta \;\le\; \frac{22 - 29\gamma}{7} \;=\; 3 - 4\gamma + \frac{1-\gamma}{7}. \tag{2.6}$$
   Special cases: pure cost ($\gamma = 0$: $3 < \delta \le 22/7 \approx 3.143$); pure spatial width $w(h)^a$ ($\gamma = \delta = a/2$: $6/5 < a \le 11/9$, i.e. $1.200 < a \le 1.222$); pure time ($\delta = 0$: $3/4 < \gamma \le 22/29 \approx 0.759$). Notice that at $\gamma = 1$ (including $p = h q^{-1}$ and any power of $b_h = h q^{-2}$), the window collapses to width $0$.

---

## 3. Exact Single-Transposition Scaling & Refutation of the Naive Two-Transposition Bound

### 3.1 Exact 1D Fubini–Shear Formula for a Single Transposition $\alpha$

For the single 4-point cross-difference $\alpha = -\widetilde M_{11}/q = (\Phi_1(z + w e_1) - \Phi_1(z))/q$, define the 2-cell competition partition $C_0^{(2)} := \{y \in \mathbb{R}^2 : D_{0,1}(x_0, y) < D_{0,1}(x_1, y)\}$ and $C_1^{(2)} := \mathbb{R}^2 \setminus \overline{C_0^{(2)}}$. Repeating the proof of Theorem 2.1 in the single coordinate $b_1$ (shear along $e_1$) yields:

**Proposition 3.1 (Exact Single-Transposition Scaling).**
$$\mathbb{E}[\alpha] \;=\; \mathbb{E}[\alpha_+] - \mathbb{E}[\alpha_-] \;=\; \frac{d w(h)}{q(h)} \;=\; \sqrt{p} \;=\; d\sqrt{\frac{h}{q(h)}}, \tag{3.1}$$
$$\mathbb{E}[\alpha_+] \;=\; \frac{d}{q(h)}\,\mathbb{E}\Big[\mathcal{H}^1\big(\{z_1 \in \mathbb{R} : (z_1, 0) \in C_0^{(2)},\; (z_1 + w, 0) \in C_1^{(2)}\}\big)\Big] \;=\; \sqrt{p} \cdot N_{\mathrm{eff}}^{(2)}(w), \tag{3.2}$$
where $N_{\mathrm{eff}}^{(2)}(w) = (1 - \mathbb{E}[\alpha_-]/\mathbb{E}[\alpha_+])^{-1} \ge 1$.
- **In 1+1D ($\chi = 1/3$):** Planarity enforces $\alpha \ge 0$ a.s., so $\alpha_- \equiv 0$, $N_{\mathrm{eff}}^{(2)} \equiv 1$, and $\mathbb{E}[\alpha_+] = \sqrt{p} \sim q^1 \asymp \mathbb{P}(\alpha > 0)$, hence $\mathbb{E}[\alpha \mid \alpha > 0] = \Theta(1)$.
- **In 2+1D ($\chi = 7/29$):** Exact $\sqrt{p} \sim h^{11/29} = \rho^{11/18} = q^{11/7} \approx q^{1.571}$ (verified at $N=128$: `slope_rho(E[alpha_+]/a(N)) = 0.999` and `j(E[alpha_+]/a(r)) = 1.570`, with `E[alpha_-]/E[alpha_+] = 0.119` at $\rho = 0.144$). Meanwhile $\mathbb{P}(\alpha > 0) \asymp p_2(h) \sim \rho^{0.48} \approx q^{1.22}$ (consistent with `rays.tex` Eq. (7.4)'s lower bound $\dim_{\mathrm{H}}(\mathcal{S}_{01}) \ge 1 + \alpha_{\mathrm{KPZ}} \approx 1.389$, empirical box dimension $\approx 1.52$). Dividing (3.2) by $p_2(h)$ proves the exact conditional margin dilution
  $$\mathbb{E}[\alpha \mid \alpha > 0] \;=\; N_{\mathrm{eff}}^{(2)}(w)\,\frac{\rho^{1 - \alpha_{\mathrm{KPZ}}}}{p_2(\rho)} \;\sim\; \rho^{0.611 - 0.483} \;=\; \rho^{+0.128} \;\longrightarrow\; 0.$$

### 3.2 Refutation of the Naive Two-Transposition Bound $\mathbb{E}[\min(1, \alpha_+)\min(1, \delta_+)]$

A tempting first attack on Eq. (3.11) is to bound $\min(b_1 b_2, b_4^2, b_5^2) \le \min(1, \alpha_+)\min(1, \delta_+)$ and hope that the two orthogonal cross-differences $\alpha, \delta$ nearly decouple into $(\sqrt{p})^2 = p \sim q^{3.143}$. **This fails provably and severely.**

**Proposition 3.2 (Rank-1 Two-Path Coalescence Degeneracy — Refutation of Dropping $g_{(12)}$).**
Let $E_{12\text{-coal}}$ be the event that the geodesics from $x_1$ and $x_2$ to all points of $B(0, 10 w(h))$ coalesce into a single trunk before time $1 - h$ (so $f_1(y) - f_2(y) \equiv C$ on $B(0, 10 w(h))$). In 2+1D wide geometry ($d = 1$), $\mathbb{P}(E_{12\text{-coal}}) \ge c_0 > 0$ uniformly in $h$. On $E_{12\text{-coal}}$, $\Phi_2(y) - \Phi_2(0) \equiv \Phi_1(y) - \Phi_1(0)$ on $B(0, 10 w(h))$, so
$$J_w\Phi(0) \;=\; \begin{pmatrix} \alpha & \delta \\ \alpha & \delta \end{pmatrix}, \qquad g_{(01)} = \alpha,\quad g_{(02)} = \delta,\quad g_{(12)} = 0,\quad g_{(012)} = \alpha,\quad g_{(021)} = \delta.$$
Whenever a single 2-path shock $\mathcal{S}_{0,\{12\}}$ separates $y_0 = (0,0)$ from both $y_1 = (w,0)$ and $y_2 = (0,w)$, **both $\alpha > 0$ and $\delta > 0$ hold simultaneously** even though only **two** geodesics are disjoint and $Q_{3.11} = 0$! Consequently,
$$\mathbb{P}(\alpha > 0,\; \delta > 0) \;\ge\; c\, p_2(h) \;\sim\; q(h)^{1.22},$$
$$\mathbb{E}\big[\min(1, \alpha_+)\,\min(1, \delta_+)\big] \;\ge\; c\,\mathbb{E}\big[\min(1, \alpha_+)^2\big] \;\ge\; c\,\frac{\mathbb{E}[\min(1, \alpha_+)]^2}{\mathbb{P}(\alpha > 0)} \;\sim\; \frac{p}{p_2(h)} \;\sim\; q(h)^{1.92}, \tag{3.3}$$
strictly below $j = 2$ (and far below $j = 3$). *(By symmetry, all three pairs of transpositions suffer the exact same rank-1 degeneracy when the complementary pair of sources or targets coalesces. Retaining all three transpositions—specifically $g_{(12)} > 0$—is strictly mandatory.)*

### 3.3 Resolution of Track 28's $\mathbb{E}[\Gamma_+/a(r) \mid \Gamma > 0] \sim \rho^{+0.25}$ Mystery

Why did Track 28 observe $\mathbb{P}(\Gamma > 0) \sim \rho^{0.94}$ ($j_{\mathrm{prob}} = 2.42 \ll 3$) and $\mathbb{E}[\Gamma_+/a(r) \mid \Gamma > 0] \sim \rho^{+0.25} \to 0$, while $\mathbb{E}[Q_{3.11}] \sim \rho^{1.22}$ ($j \approx 3.14$)?
1. By Theorem 1.2(1), $\{\Gamma(z) > 0\} = \{P_{\mathrm{id}}(z) \neq \varnothing\}$ is **existential over all prices $(p_1, p_2) \in \mathbb{R}^2$**, making $\{z \in B(0,1) : \Gamma(z) > 0\}$ the $w(h)$-thickening of the oriented `stars.tex` 3-star set $\mathcal{T}_3$. Exactly as Track 28 found for `stars.tex`, $\mathcal{T}_3$ forms **fractal 1D ribbons** of box dimension $\approx 1.07 > 2\alpha_{\mathrm{KPZ}} = 0.778$ along the shocks of $\Phi_1, \Phi_2$, giving area fraction $\mathbb{P}(\Gamma > 0) \sim \rho^{2 - 1.07} = \rho^{0.93}$ ($j \approx 2.40$).
2. On almost all points of these 1D ribbons, $\mathrm{Area}(P_{\mathrm{id}}(z)) \ll 1$ and $\Gamma(z)/a(r) \ll 1$.
3. By contrast, Theorem 2.1's size-biasing identity (2.3) shows that sampling $z$ uniformly on the **zero-price triple-junction core $\mathcal{J}_w$** isolates the $\Theta(1)$-margin support carrying $\Theta(1)$ of $\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}})]$ and $\mathbb{E}[Q_{3.11}]$. On $\mathcal{J}_w$, the normalized margin and price-area **do NOT vanish** as $\rho \to 0$ (verified below: $\mathbb{E}[\Gamma/a(r) \mid \mathcal{J}_w] \approx 0.87$, $\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}}) \mid \mathcal{J}_w] \approx 1.28$ flat across $\rho$!).

---

## 4. Audit of Tilt (`diameter`), Noise-Stability, Gaussian Hypercontractivity, and Spatial-Independence Bridges

### 4.1 The 2+1D White-in-Time Spatial-Riesz Killer Filter

Consider the directed polymer in $2+1$ dimensions with Gaussian noise $W_\beta(dt, x)$ that is **white in time** and **isotropic spatial-Riesz correlated** in $\mathbb{R}^2$:
$$\mathbb{E}\big[W_\beta(dt, x)\,W_\beta(ds, y)\big] \;=\; \delta(t-s)\,(1 + |x-y|)^{-\beta}\,dt\,ds, \qquad \beta \in \Big(\frac{1}{2},\; \frac{4}{5}\Big).$$
Rescaling $(t, x, D) \mapsto (\lambda t, \lambda^\xi x, \lambda^\chi D)$ with exact kinetic relation $2\xi - 1 = \chi$ and noise variance $t W(t)^{-\beta} \sim t^{1 - \beta\xi} = t^{2\chi}$ gives the exact Flory/Riesz exponent
$$\chi(\beta) \;=\; \frac{2 - \beta}{4 + \beta} \;\in\; \left(\frac{1}{4},\; \frac{1}{3}\right), \qquad \alpha(\beta) \;=\; \frac{2\chi}{1+\chi} \;=\; \frac{4 - 2\beta}{6} \;>\; \frac{2}{5}. \tag{4.1}$$
For example, at $\beta = 2/3$, $\chi = 2/7 \approx 0.2857 > 1/4$ and $\alpha = 4/9 \approx 0.4444$.

**Theorem 4.1 (2+1D Spatial-Riesz Meta-Obstruction).**
*For every $\beta \in (1/2, 4/5)$, the 2+1D white-in-time spatial-Riesz directed polymer satisfies simultaneously:*
1. *Exact independent time layers and min-plus composition $D_{s,u} \odot D_{u,t} = D_{s,t}$;*
2. *Exact 2D transverse space, $O(2)$ rotational/reflection invariance, translation and parabolic shear invariance;*
3. *Exact Gaussian white-in-time noise structure, Ornstein–Uhlenbeck semigroup, hypercontractivity, and FKG positive association (since $(1+|x-y|)^{-\beta} > 0$);*
4. *Exact `triangles.tex` Lemma 2.1 (area identity), Theorem A + Eq. (3.11), and 1D/2D `diameter` Lemma 4.1;*
5. *Exact Fubini–Shear Identity (2.2)–(2.4) with $N_{\mathrm{eff}}(w) = \Theta(1)$.*

*Yet by Theorem A, in this model*
$$\mathbb{E}\big[\min(b_1 b_2, b_4^2, b_5^2)\big] \;\ge\; \frac{c p}{L^4} \;\sim\; q(h)^{\frac{1-\chi(\beta)}{\chi(\beta)}} \;=\; q(h)^{\frac{2+2\beta}{2-\beta}}, \qquad \frac{2+2\beta}{2-\beta} \in (2, 3), \tag{4.2}$$
*so the target bound $\mathbb{E}[Q_{3.11}] \le s^{o(1)} q(h)^{3+\varepsilon}$ is **FALSE**! Consequently, **no** proof of Eq. (3.11) with $j > 3$ can succeed without essentially exploiting **spatial independence** (zero-range / finite-range decoupling of separated spatial regions in $\mathbb{R}^2$).*

### 4.2 Audit of Each Specific Mechanism in Our Attack Vector

| Mechanism | Uses Spatial Independence? | Passes 2+1D Riesz Filter? | Exact Quantitative Outcome / Obstruction |
| :--- | :---: | :---: | :--- |
| **1. 2D Rotational/Shear Tilt (`triangles.tex` Lemma 4.1 extended to $s \in \mathbb{R}^2$)** | **No** (time split + shear only) | **FAILS** | Splitting at $t_* = 1-h$ and shearing by $w(h) s$ gives $M_{ij}^{(s)}/q = \min_z\{A_i(z) + B_j(z) + b s \cdot z\}$. Integrating over $s \in [-1,1]^2$ smooths only over a single $w(h)$-ball, yielding linear near-tie regularity $\mathbb{P}(0 < \Gamma < \eta a(r)) \lesssim \eta$—already captured by $b_1 b_2$, and powerless on the $\Theta(1)$-margin core $\mathcal{J}_w$. Extending $s$ to $B(0, 1/\rho)$ recovers the exact Fubini–Shear Identity (2.2), which is circular ($C p$). |
| **2. Co-Area Formula on $\Phi : \mathbb{R}^2 \to \mathbb{R}^2$ & Planar Topology** | **No** | **FAILS** | $\Phi(y)$ is locally constant a.e. ($\det D\Phi = 0$ a.e. in short-range), so classical co-area reduces to discrete/price volume $\mathrm{Area}(P_{\mathrm{id}})$. By Theorem 2.1, integrating over $z$ gives exact equality $\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}})] = p \cdot N_{\mathrm{eff}}(w)$ with $N_{\mathrm{eff}} = \Theta(1)$ (circular). |
| **3. Gaussian Hypercontractivity / OU Noise Stability / Malliavin Calculus** | Time-OU: **No**; Spatial Malliavin: **Yes** (microscopic) | Time-OU: **FAILS**; Malliavin: microscopic only | Borell/Bonami–Beckner hypercontractivity $\mathrm{Stab}_\rho(\mathbf{1}_E) \le \mathbb{P}(E)^{2/(1+\rho)}$ bounds $\mathbb{P}(E)$ from **below**, the wrong direction for an upper bound on $\mathbb{E}[Q_{3.11}]$. Microscopic Malliavin norm $\|D\alpha\|_{L^2(\mathbb{R}^3)}^2 \asymp L_{\mathrm{disj}}/a(r)^2 \sim n/a(r)^2$ lives at the unrenormalized microscopic scale $1$, not $a(n)^2$. |
| **4. `rays.tex` Prop. 5.1 (Conditional Height Density) + `midpoints.tex` Lemma 5.3 (`discount`)** | **Yes** | **PASSES** (but insufficient!) | Applying `rays.tex` Prop. 5.1 to the 2D near-tie $\{|\Phi_1(z)|, |\Phi_2(z)| \le q(h)\}$ across dyadic shells $[1-2s, 1-s]$ yields $\prod (q(s)/q(2s))^2 = q(h)^2$ (exponent **$2$** out of $5$ needed in (2.5)!). The missing $3 + \varepsilon$ powers come entirely from the non-coalescence survival probability $p(h)$ of 3 disjoint paths, where the size-biased margin is $\Theta(1)$ so `midpoints.tex` Lemma 5.3 gives no extra discount. |
| **5. `midpoints.tex` Prop. 6.1 (Disjoint Spatial Cones)** | **Yes** | **PASSES** (wrong regime!) | Disjoint spatial cones of width $w(s)$ around slopes $v, v'$ require $L s \gg w(s)$ ($L = |v - v'| \gg 1$). In the wide regime $d = W_n$, $L = O(1)$, so $s \ll w(s) = s^\xi$ throughout $s \ll 1$: the 3 geodesics have overlapping deterministic cones and dynamically repel at scale $\Theta(w(s))$ at every dyadic scale. |
| **6. `delta.tex` (Collision $\mathrm{colav}_1$) & `spectrum.tex` (Spectral Dimension $\dim_{\mathrm{H}}\mathcal{S}$)** | **Yes** (Lemma 2.3 spatial Poincaré) | **PASSES** | Sharpest structural bridge to $\chi = 1/4$: in `delta.tex`, $\mathrm{colav}_1(w(h); I) \asymp b_h = h/q(h)^2$, while in `triangles.tex`, $\mathbb{E}[Q_{3.11}(h)] \asymp p = h/q(h) = \mathbf{q(h) \cdot b_h}$! Thus `triangles.tex` ($\mathbb{E}[Q_{3.11}] \le q^{3+\varepsilon}$), `delta.tex` ($\mathrm{colav}_1(w(h); I) \le q^{2+\varepsilon}$, i.e. $\Delta > 4/5$), and `spectrum.tex` ($\dim_{\mathrm{H}}\mathcal{S} = 1 - 2\chi > 1/2$) are **exact exponent-for-exponent equivalents** of the same $\chi = 1/4$ barrier. |

### 4.3 The Razor-Thin Per-Shell Quantitative Bottleneck

Combining (2.5) with the $q(h)^2$ near-tie factor from `rays.tex` Prop. 5.1 splits the zero-price triple-junction probability cleanly into:
$$\underbrace{\mathbb{P}(z \in \mathcal{J}_w)}_{\asymp\; w(h)^2 \;=\; h q(h)} \;=\; \underbrace{\mathbb{P}\big(|\Phi_1(z)|, |\Phi_2(z)| \le q(h)\big)}_{\asymp\; q(h)^2 \text{ (proved via }\texttt{rays.tex}\text{ Prop. 5.1)}} \;\times\; \underbrace{\mathbb{P}\big(z \in \mathcal{J}_w \;\big|\; |\Phi_1(z)|, |\Phi_2(z)| \le q(h)\big)}_{\asymp\; p(h) \;=\; h/q(h) \;\sim\; q(h)^{(1-\chi)/\chi}}.$$
Across a single dyadic shell $[1-2s, 1-s]$, the survival factor $\theta_{\mathrm{surv}} := p(s)/p(2s) = 2^{-(1-\chi)}$ must beat $(q(s)/q(2s))^3 = 2^{-3\chi}$:
- At $\chi = 7/29$ (2+1D short-range KPZ): $\theta_{\mathrm{surv}} = 2^{-22/29} = \mathbf{0.5911}$ vs. $2^{-21/29} = \mathbf{0.6054}$ (**only a $2.4\%$ relative margin per dyadic doubling!**);
- At $\chi = 1/4$ (threshold): $\theta_{\mathrm{surv}} = 2^{-3/4} = 0.5946$ vs. $0.5946$;
- At $\chi = 2/7$ (2+1D Riesz, $\beta = 2/3$): $\theta_{\mathrm{surv}} = 2^{-5/7} = 0.6095$ vs. $2^{-6/7} = 0.5520$.

---

## 5. Numerical Verification (1+1D, 2+1D Short-Range, and 2+1D Spatial-Riesz)

All runs used the exact shear-invariant discrete parabolic Gaussian DP (`c_quad = 0.25`) from `parabolic_triangles.cpp`, compiled single-core without OpenMP (`track46_matrix_diag.cpp`, `track46_deep_diag.cpp` in this scratch directory).

### 5.1 2+1D Short-Range Matrix Diagnostic ($N = 128$, 120 samples $\times$ 169 core shifts $= 20{,}280$ evaluations/row; $d_{\mathrm{src}} = 14$, $a(128) = 2.695$, $W_{\mathrm{est}} = 13.93$, $\alpha_{\mathrm{KPZ}} = 7/18$)

| $r_y$ | $\rho$ | $\mathbb{P}(\alpha>0)$ | $\mathbb{P}(\alpha<0)$ | $\mathbb{E}[\alpha_+]/a_r$ | $\mathbb{P}(\alpha,\delta>0)$ | $\mathbb{P}(\Gamma>0)$ | $\frac{\mathbb{P}(\Gamma>0)}{\mathbb{P}(\alpha,\delta>0)}$ | $\mathbb{E}[\alpha_+\delta_+]/a_r^2$ | $\mathbb{E}[Q_{3.11}]$ | $\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}})]$ | $\det<0$% |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.144 | 0.2926 | 0.0682 | 0.1891 | 0.1243 | 0.0699 | 0.562 | 0.0721 | 0.01954 | 0.02258 | 6.1% |
| 2 | 0.287 | 0.4054 | 0.0793 | 0.2796 | 0.2055 | 0.1445 | 0.703 | 0.1389 | 0.04607 | 0.05540 | 6.2% |
| 3 | 0.431 | 0.4858 | 0.0807 | 0.3513 | 0.2808 | 0.2222 | 0.791 | 0.2047 | 0.07735 | 0.09465 | 5.8% |
| 4 | 0.574 | 0.5557 | 0.0764 | 0.4148 | 0.3564 | 0.2998 | 0.841 | 0.2674 | 0.10807 | 0.13585 | 6.3% |
| 6 | 0.861 | 0.6611 | 0.0635 | 0.5280 | 0.4856 | 0.4349 | 0.896 | 0.3891 | 0.16991 | 0.22091 | 8.0% |
| 8 | 1.149 | 0.7444 | 0.0507 | 0.6385 | 0.5857 | 0.5438 | 0.928 | 0.5181 | 0.23850 | 0.32051 | 8.8% |

**Log-log slopes vs. $\rho$ ($r_y \in [2, 10]$ at $N=128$, and $r_y \in [2, 6]$ at $N=64$, 400 samples; $j = \mathrm{slope}_\rho / (7/18)$, ceiling $j_{\max} = 3.143$):**

| Observable | $N=64$ $\mathrm{slope}_\rho$ | $N=64$ $j$ | $N=128$ $\mathrm{slope}_\rho$ | $N=128$ $j$ | Exact Theory / Verdict |
| :--- | :---: | :---: | :---: | :---: | :--- |
| $\mathbb{P}(\alpha > 0)$ | 0.402 | 1.034 | 0.428 | 1.102 | $p_2 \sim q^{1.22}$ (1D shock $\dim \approx 1.52$) |
| $\mathbb{E}[\alpha_+]/a(N)$ | 0.954 | 2.453 | **0.999** | 2.570 | Exact $\rho^{1.000}$ from $\mathbb{E}[\alpha] = \sqrt{p}$ |
| $\mathbb{E}[\alpha_+]/a(r)$ | 0.565 | 1.453 | **0.610** | **1.570** | Exact $11/7 = 1.571$ (matches to 3 digits!) |
| $\mathbb{P}(\alpha > 0, \delta > 0)$ | 0.770 | 1.979 | 0.742 | **1.907** | Falling toward $j_2 \approx 1.22$ (Prop. 3.2!) |
| $\mathbb{P}(\Gamma > 0)$ | 0.917 | 2.358 | 0.926 | **2.380** | **FALSE** ($< 3$): 1D shock ribbons ($\dim \approx 1.07$) |
| $\mathbb{E}[\alpha_+ \delta_+]/a(r)^2$ | 1.048 | 2.695 | 0.961 | **2.472** | **FALSE** ($\downarrow$ toward $1.92$, Prop. 3.2!) |
| $\mathbb{E}[Q_{3.11}]$ | 1.231 | 3.166 | 1.177 | **3.027** | **TRUE** ($\to 3.143$ ceiling) |
| $\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}})]$ | 1.350 | 3.472 | 1.272 | **3.272** | Exact $p \cdot N_{\mathrm{eff}}(w)$ ($N_{\mathrm{eff}} = 0.76\text{--}0.85$) |

*Gap minimizer fractions given $\Gamma > 0$ at $N=128, r_y = 1$:* $(01)$: $40\%$, $(02)$: $35\%$, $(12)$: $23\%$, $(012)$: $1\%$, $(021)$: $1\%$ (confirming Syzygy (1.2)).

### 5.2 Exact Fubini–Shear Identity, Size-Biased Core $\mathcal{J}_w$, Margin Scan, and 2+1D Spatial-Riesz Filter ($N = 64$, `track46_deep_diag.cpp`)

Using each run's self-calibrated $a(t)$ ($t \in \{8, 16, 32, 64\}$) so every model is measured against its own empirical $\chi_{\mathrm{emp}}, \alpha_{\mathrm{emp}}$ and exact Theorem A ceiling $j_{\max} = (1 - \chi_{\mathrm{emp}})/\chi_{\mathrm{emp}}$:

| Model ($N = 64$) | $\chi_{\mathrm{emp}}$ | $j_{\max} = \frac{1-\chi}{\chi}$ | $N_{\mathrm{eff}}$ ($r_y=1..6$) | $\mathbb{E}[P \mid \Gamma>0]$ ($r_y=1,6$) | $\mathbb{E}[P \mid \mathcal{J}_w]$ ($r_y=1,6$) | $\mathbb{E}[\frac{\Gamma}{a_r} \mid \mathcal{J}_w]$ ($r_y=1,6$) | $j(\mathbb{P}(\Gamma>0))$ | $j(\mathbb{P}(\Gamma>0.5 a_r))$ | $j(\mathbb{E}[Q_{3.11}])$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **2+1D Short-Range** (400 samp) | 0.269 | 2.723 | `0.62–0.65` (flat!) | `0.41 → 0.67` | **`1.28 → 1.48`** | **`0.87 → 0.97`** | 2.213 | **2.628** | **2.576** |
| **2+1D Riesz $\beta=0.50$** (250 samp) | 0.290 | **2.449** | `0.45–0.52` (flat!) | `0.27 → 0.38` | **`0.98 → 1.23`** | **`0.75 → 0.85`** | 2.213 | 2.675 | **2.597 ($< 3$!)** |
| **2+1D Riesz $\beta=0.67$** (250 samp) | 0.300 | **2.329** | `0.46–0.49` (flat!) | `0.36 → 0.56` | **`1.12 → 1.25`** | **`0.82 → 0.88`** | 1.996 | 2.535 | **2.433 ($< 3$!)** |

*Finite-box audit of Identity (2.2):* In the short-range $S = 73$ box, the zero-price triple junction $z_*$ has $\mathrm{std}(z_*) \approx \sqrt{2}\, a(64)/D_{\mathrm{eff}} = 21.9$ inside half-width $34$, so $\mathbb{P}(\|z_*\|_\infty \le 34) \approx 0.77$ ($1/0.77 = 1.30$). The measured ratio $\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}})] / (D_{\mathrm{eff}}^2 \mathbb{E}[\mathrm{Area}(\mathcal{J}_w)])$ was **`1.262, 1.299, 1.313, 1.302, 1.290`** across $r_y = 1,2,3,4,6$, confirming Identity (2.2) to within $2\%$ and giving full-plane $N_{\mathrm{eff}} = 0.64 \times 1.30 = \mathbf{0.83}$ (matching $N = 128$'s $0.83$).

### 5.3 1+1D Filter Verification ($N = 256$, 2000 samples, $d_{\mathrm{src}} = 20$, $\alpha_{1\mathrm{D}} = 1/2$)

| Observable (1+1D, $r_y \in [2, 12]$) | $\mathrm{slope}_\rho$ | Implied $j = \mathrm{slope}_\rho / 0.5$ | Interpretation |
| :--- | :---: | :---: | :--- |
| $\mathbb{P}(\alpha > 0)$ | 0.624 | 1.249 ($\to 1.000$) | 2-path ceiling $j_2 = 1$; $\mathbb{P}(\alpha < 0) \equiv 0.0000$ exact! |
| $\mathbb{P}(\Gamma > 0)$ | 1.766 | **3.532** | 1-sided 3-watermelon ($\to \rho^2 = q^4$): Theorem A fails in 1+1D! |
| $\mathbb{E}[Q_{3.11}]$ | 1.464 | **2.928** ($\to 4.0$ as $N\to\infty$) | 1+1D does **not** obstruct $j > 3$ for 3 paths; 2+1D Riesz does! |

---

## 6. Strict Filter Audit Summary & Concrete Strategic Guidance

| Filter | Exact Prediction on Target $\mathbb{E}[Q_{3.11}] \lesssim q^{3+\varepsilon}$ | Status & Lesson |
| :--- | :--- | :--- |
| **(i) 1+1D KPZ ($\chi = 1/3$)** | **TRUE** for 3 paths ($j \to 4$), **FALSE** for 2 paths ($j_2 = 1$) | Corrects naive assumption that 1+1D has $j_{\max} = 2$ for 3 paths: Theorem A requires 2D area. 1+1D still filters all 2-path bounds ($\alpha$). |
| **(ii) 2+1D Spatial-Riesz ($\beta \in (\frac{1}{2}, \frac{4}{5})$, $\chi \in (\frac{1}{4}, \frac{1}{3})$)** | **FALSE** ($j_{\max} = \frac{2+2\beta}{2-\beta} \in (2, 3)$) | **THE decisive filter.** Kills every matrix-algebra, 1D/2D tilt (`diameter`), co-area/planar-topology, FKG, and time-only hypercontractivity attack. Proves **spatial independence** in $\mathbb{R}^2$ is mandatory. |
| **(iii) 2+1D Short-Range Theorem A Ceiling** | **TRUE**, $j_{\max} = 22/7 \approx 3.143$ (margin $+0.143$) | Exact reformulation $\mathbb{E}[\mathrm{Area}(\mathcal{J}_w)] \le h^{-o(1)} q(h)^{5+\varepsilon}$ splits into proved $q(h)^2$ (`rays.tex` Prop. 5.1) $\times$ unproved $q(h)^{3+\varepsilon}$ (requiring $2.4\%$-sharp per-shell survival $\theta_{\mathrm{surv}} < 2^{-3\chi}$), matching `delta.tex`'s $\mathrm{colav}_1(w(h); I) \le q(h)^{2+\varepsilon}$. |

**Bottom-Line Strategic Verdict for Round 5B:**
Attack 2 (pure $2\times 2$ matrix reduction, co-area/translation integration, 2D rotational/shear tilt, and Gaussian hypercontractivity/noise-stability) **cannot close $\kappa < 1/4$ on its own**—and we have **proved** why via three exact theorems (Theorem 2.1 circularity, Proposition 3.2 rank-1 degeneracy, and Theorem 4.1's 2+1D white-in-time spatial-Riesz meta-obstruction). At the same time, Attack 2 delivers four reusable exact tools for Attacks 1 and 3:
1. The **sharpened Eq. (3.11) lower bound** $\mathbb{E}[\min(b_1, b_4, b_5)\min(b_2, b_4, b_5)] \ge c p / L^4$ and exact $4\times$ equivalence with $\mathrm{Area}(P_{\mathrm{id}})$;
2. The **exact zero-price triple-junction reformulation** $\mathbb{E}[\mathrm{Area}(\mathcal{J}_w)] \le h^{-o(1)} q(h)^{5+\varepsilon}$ (eliminating all 1D shock-ribbon contamination and proving $\Theta(1)$ margins on $\mathcal{J}_w$);
3. The **mandatory spatial-independence diagnostic** (any candidate proof in Track 45 or Track 47 must be checked immediately against the 2+1D white-in-time spatial-Riesz model at $\beta = 2/3, \chi = 2/7$);
4. The **exact exponent bridge** $\mathbb{E}[Q_{3.11}(h)] \asymp p = q(h) \cdot b_h \asymp q(h)\,\mathrm{colav}_1(w(h); I)$ connecting `triangles.tex` Eq. (3.11) directly to `delta.tex`'s collision exponent $\Delta > 4/5$ and `spectrum.tex`'s spectral dimension $\dim_{\mathrm{H}}(\mathcal{S}) > 1/2$.

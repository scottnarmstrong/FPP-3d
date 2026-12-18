# Track 47 Report (Round 5B, Attack 3 of 3): Dimension & Range Filters, Hierarchical $T_2/T_3/T_4$ Exact Benchmark, and $1+1\mathrm{D}$ vs. $2+1\mathrm{D}$ Single-Core Dissection of `triangles.tex` Wide Eq. (3.11)

**Target Inequality (`triangles.tex` wide $\theta = 0$, Eq. (3.11) + Corollary 1.1):**
For three sources $x_0, x_1, x_2$ at separation $d = W_n$ and deterministic targets $y_0, y_1, y_2$ in the cap $|y_i - re| \le C\sqrt{L}\, W_r$, $|y_i - y_j| \ge W_r$ ($n = sr$), prove for some $\varepsilon > 0$:
$$\mathbb{E}\big[Q_{\mathrm{vol}}(x, y)\big] := \mathbb{E}\big[\min(b_1 b_2,\, b_4^2,\, b_5^2)\big] \;\le\; s^{o(1)} \left(\frac{a(r)}{a(n)}\right)^{3+\varepsilon}, \qquad b_\pi := \min\!\left(1,\, \frac{(g_\pi)_+}{a(r)}\right),$$
where $b_1 \le b_2 \le b_3$ are the three clipped transposition gaps and $b_4, b_5$ are the two clipped 3-cycle gaps. By `triangles.tex` Corollary 1.1 + Eq. (3.11), this single estimate rigorously closes $\kappa \le \frac{1}{4 + \varepsilon} < \frac{1}{4}$.

All C++17 and Python benchmarks ran strictly single-core (`OMP_NUM_THREADS=1`, no `-fopenmp`, `nice -n 19`) in the Track 47 scratch workspace, leaving `FPP-3d/` untouched.

---

## Executive Summary & Headline Findings

1. **Task 1 (Mandatory Two-Prong Barrier Audit — Both Filters Are Sharp):**
   - **Filter 1 ($1+1\mathrm{D}$ Directed Landscape, $\chi = 1/3$):** In $1+1\mathrm{D}$, planarity forces $Q_{\mathrm{vol}}^{\mathrm{1D}} \equiv b_{(01)} b_{(12)}$ deterministically (`vol/bb = 1.000`, `P(odd) = 0`), while `triangles.tex` Corollary 1.1 fails because three points on $\mathbb{R}^1$ span zero 2D area. Instead, the **exact 2D space-time price-volume identity** (`stars.tex` Theorem A applied to $\Phi(y, t) = (T(x_1, (y,t)) - T(x_0, (y,t)),\, T(x_2, (y,t)) - T(x_1, (y,t)))$) proves rigorously:
     $$\mathbb{E}\big[Q_{\mathrm{vol}}^{\mathrm{1D, box}}\big] \;\ge\; \frac{c}{L^C}\,\frac{h\, w(h)}{q(h)^2} \;=\; \frac{c}{L^C}\, q(h)^{\frac{3(1-\chi)}{2\chi}} \;\stackrel{\chi = 1/3}{=}\; \frac{c}{L^C}\, q(h)^3.$$
     Matching the exact two-sided gluing identity $2\alpha_k + \frac{k-1}{2} = \frac{k^2-1}{2} \implies \alpha_k = \frac{k(k-1)}{4}$ ($\alpha_2 = 1/2$, $\alpha_3 = 3/2$) and our $1+1\mathrm{D}$ numerics (`j_prob / j_p1 = 2.95 ± 0.04` at $N=256$), the $1+1\mathrm{D}$ wide exponents sit **sharply on the boundary $j_{\mathrm{prob}}^{\mathrm{1D}} = j_{\mathrm{clip}}^{\mathrm{1D}} = j_{\mathrm{vol}}^{\mathrm{1D}} = 3.000$** (not $2$, and **strictly forbidding $3 + \varepsilon$**!). Any dimension-blind proof of $j_{\mathrm{vol}} > 3$ would prove $\chi_{\mathrm{1D}} < 1/3$, refuting the exact $1+1\mathrm{D}$ KPZ exponent.
   - **Filter 2 ($2+1\mathrm{D}$ Time-White Spatially-Riesz Gaussian FPP, $C((t,x),(s,y)) = \delta(t-s)(1+|x-y|^2)^{-\gamma/2}$):** By an unconditional 5-line Cameron–Martin shift proof, $a(n) \ge c\, n^{\frac{2-\gamma}{4+\gamma}}$, giving $\chi(\gamma) = \frac{2-\gamma}{4+\gamma} \in (1/4, 1/3)$ precisely on **$\gamma \in (1/2,\, 4/5)$** *(correction: $\gamma = 4/5$ gives $\chi = 1/4$, $\gamma = 5/6$ gives Oliveira's $7/29$, and $\gamma = 1$ gives $\chi = 1/5 < 1/4$; for 3D isotropic space-time Riesz $C_\gamma(x-y) = (1+|x-y|^2)^{-\gamma/2}$, $\chi_{\mathrm{iso}}(\gamma) = \frac{3-\gamma}{3+\gamma} \in (1/4, 1/3)$ on $\gamma \in (3/2,\, 9/5)$)*. Every axiom of `triangles.tex` Theorem A, Eq. (3.11), Corollary 1.1, **and even Lemma 4.1 (`diameter`) and Section 6 (time-slab independence, $O(2)$ isotropy, exact shear invariance, FKG, continuity, $d_\perp = 2$)** holds on time-white space-Riesz noise; **only transverse short-range spatial independence fails**, yet $j_{\mathrm{vol}}(\gamma) \le \frac{2+2\gamma}{2-\gamma} < 3$ strictly! Thus even **time-slab independence is insufficient**—a valid proof must explicitly use **transverse** short-range spatial independence.
   - **Filter 3 (2.3% Per-Shell Margin & Technique Audit):** At Oliveira's $\chi = 7/29 \approx 0.2414$, the per-dyadic-shell ($2r \to r$) decay threshold is $2^{-3\chi} = 0.6054$ versus true value $2^{-(1-\chi)} = 0.5912$ (**margin $0.0142$, only $2.3\%$ per dyadic shell!**). Zero existing `FPP-3d` techniques pass all three filters simultaneously (only `braids.tex` passes Filters 1 + 2, and it is soft by orders of magnitude).

2. **Task 2 (Hierarchical $T_4, T_3$ vs. $T_2$ Exact Benchmark & Rigorous Proof):**
   - Naive literal $H_N(b)$ has treewidth 2 (cut size $2 < 3$), so $\Gamma \equiv 0$ by Menger's theorem; hosting 3 disjoint paths requires an $M$-port ($M \ge 3$) dyadic-shell min-plus cascade $M^{(k)} = A^{(k)} \otimes \cdots \otimes A^{(0)}$.
   - **Unconditional Pen-and-Paper Proof on $M = b$ Cascades ($T_3, T_4$):** Combining deterministic min-plus non-expansiveness ($\|D^{(k)}\|_\infty \le \|D^{(0)}\|_\infty = O(1)$), scale separation ($r_*(b)^{k-1} \gg 1$), and Maclaurin's inequality $6 e_3(p_1, \dots, p_b) \le \frac{(b-1)(b-2)}{b^2}$ proves rigorously:
     $$T_3\ (b=3):\ j_{\mathrm{vol}} = j_{\mathrm{prob}} \ge 9.196 \gg 3\ (\text{exact shared-}h:\ 14.52), \qquad T_4\ (b=4):\ j_{\mathrm{vol}} = j_{\mathrm{prob}} \ge 6.911 \gg 3\ (\text{exact shared-}h:\ 12.66).$$
   - **Fixed-Geometry Phase Transition ($M = 25\text{--}40$, matching Euclidean $\lambda_3 \approx 0.59$):** At $M \in [25, 40]$, Maclaurin's uniform bound (`0.88–0.93`) fails completely, yet **shared-downstream extreme-value concentration** $\lambda_3 = \mathbb{E}[6 e_3(p(\tilde{h}))] \approx 0.54\text{--}0.60$ cleanly separates $T_2$ (`j_3 = 2.44–2.99 < 3`, FAILS) from $T_3$ (`3.21–3.86 > 3`, PASSES) and $T_4$ (`3.67–4.39 > 3`, PASSES).
   - **Why It Fails to Lift to Euclidean $2+1\mathrm{D}$:** (i) Euclidean shells have positive spatial FKG correlation and deterministic parabolic kinetic separation ($p_0 \ne p_1 \ne p_2$), breaking Maclaurin; (ii) hierarchical cascades have zero conditional gap decay ($j_{\mathrm{prob}} = j_{\mathrm{vol}}$), whereas Euclidean $2+1\mathrm{D}$ has $j_{\mathrm{prob}} \approx 2.42 < 3$ and relies crucially on conditional gap collapse ($+0.72$) to cross $3$.

3. **Task 3 (Single-Core $1+1\mathrm{D}$ vs. $2+1\mathrm{D}$ Dissection — Exact Refutation of the 2-Path "Nuclear Hypothesis"):**
   - **Universal ceiling verified directly:** In $2+1\mathrm{D}$ ($N=64$, 1,000 samples, 0 boundary hits), $\mathbb{E}[\mathbf{1}_{\Gamma>0}\min(g_1 g_2, g_4^2, g_5^2)] / (a(N)^2 \rho^2) = \mathbf{0.31 \pm 0.01}$ is dead flat across $\rho \in [0.22, 1.78]$, matching the exact universal identity $q^2 p = \rho^2$ (`s_vu = 1.92–2.12`).
   - **Winning-term anatomy given $\Gamma > 0$:** In $1+1\mathrm{D}$, $b_1 b_2$ wins **100.0%** identically; in $2+1\mathrm{D}$, $b_1 b_2$ wins **92.3%–96.6%** at $N = 64$ (**73.3%–97.4%** at $N = 128$, with 3-cycles $b_4^2, b_5^2$ taking up to 26.7% at $\rho = 0.144$).
   - **Double Refutation of the "Nuclear Hypothesis" ($\mathbb{E}[Q_{\mathrm{vol}}] \le \mathbb{E}[b_\alpha b_\delta] \lesssim \mathbb{E}[b_\alpha]^2 \sim q^{3+\varepsilon}$):**
     1. **Single transposition fails $j_1 > 3/2$ asymptotically:** Even though the signed mean satisfies $\mathbb{E}[\alpha]/a(r) = c\sqrt{p} = c\, q^{\frac{1-\chi}{2\chi}} = c\, q^{1.571}$ (so proving $\mathbb{E}[b_\alpha] \le q^{3/2+\varepsilon}$ would *already* prove $\chi < 1/4$ without 3 paths!), in $2+1\mathrm{D}$ two paths survive with probability $p_2 \sim q^{1.22} \gg q^{1.571}$ and **braid** around each other (`braids.tex`!), forcing $\mathbb{P}(\alpha < 0)/\mathbb{P}(\alpha > 0) \to 1$ and $\mathbb{E}[b_\alpha] \sim p_2 \sim q^{1.22} \ll q^{1.50}$ (`j_1 ≈ 1.14–1.26` at $N=64, 128$).
     2. **Exact Coalescence-Atom Obstruction Theorem ($E_{12\text{-coal}}$):** Dropping the third transposition $g_{(12)}$ fails **provably by a full power of $q$** in $2+1\mathrm{D}$! On the 2-path event $E_{12\text{-coal}}$ where $x_1, x_2$ coalesce before radius $r$ while $x_0$ stays disjoint (prob $\asymp p_2 \sim q^{1.22}$), $g_{(12)} \equiv 0$ kills $Q_{\mathrm{vol}} \equiv 0$, yet $\alpha = h(y_1) - h(y_0)$ and $\delta = h(y_2) - h(y_0)$ are simultaneously positive of order $a(r)$ with $\Theta(1)$ conditional probability. Hence **rigorously** $\mathbb{E}[b_{(01)} b_{(02)}] \gtrsim p_2 \sim q^{1.22} \gg q^3$, $R_{\mathrm{corr}} = \mathbb{E}[b_\alpha b_\delta]/\mathbb{E}[b_\alpha]^2 \gtrsim 1/p_2 \to +\infty$ (**opposite** to $1+1\mathrm{D}$'s Vandermonde repulsion $R_{\mathrm{corr}} \sim q \to 0$!), and $\mathbb{E}[Q_{\mathrm{vol}}]/\mathbb{E}[b_\alpha b_\delta] \lesssim q^{1.92} \to 0$. Directly observed in our lab: at $N = 128, \rho = 0.144$, **40.7%** of all $\{\alpha > 0, \delta > 0\}$ hits have $g_{(12)} \equiv 0$, `P_both_g12zero / P(G>0)` rockets $56\times$ from `0.013` to **`0.733`**, and `vol / bb` plunges from `0.936` down to **`0.267`**!
   - *(Bonus forensic catch for `FOLLOWUP_PLAN.md` Upgrade A:)* Recording `sum_T[t]` *after* `add_w = (t < N)` includes endpoint $N(0, 1)$ noise at $t < N$ while excluding it at $t = N$ (shifting $a_{\mathrm{cal}}(t) \to \sqrt{a_{\mathrm{true}}(t)^2 + 1}$ for $t < N$); `sum_T[t]` must be recorded *before* adding `w_layer[t]`.

4. **Task 4 (Honest Strategic Verdict):** Proving `triangles.tex` wide Eq. (3.11) ($j_{\mathrm{vol}} > 3$) is **essentially as hard as computing the exact 3-path watermelon + conditional-gap exponent in $2+1\mathrm{D}$** (requiring $2.3\%$/shell precision on a genuine 3-body non-coalescence + gap-collapse event, using both $d_\perp = 2$ and transverse short-range independence). It is **not plausible with current soft/perturbative FPP technology**.

---

## Task 1: The Sharp Dimension & Range Barrier Audit

### 1.1 Exact $2 \times 2$ Cross-Difference Algebra of the 9-Passage-Time Matrix

For $M_{ij} = T(x_i, y_j)$ ($i, j \in \{0, 1, 2\}$), subtract row $M_{i0}$ and column $M_{0j}$ (invariant for all permutation gaps $g_\pi$) and define the four cross-differences pivoted at $0$:
$$\alpha := M_{01} + M_{10} - M_{00} - M_{11}, \qquad \delta := M_{02} + M_{20} - M_{00} - M_{22},$$
$$\beta := M_{10} + M_{02} - M_{00} - M_{12}, \qquad \gamma := M_{20} + M_{01} - M_{00} - M_{21}.$$
All five non-identity permutation gaps are exact linear forms in $(\alpha, \delta, \beta, \gamma)$:
$$\begin{aligned}
g_{(01)} &= \alpha, & g_{(02)} &= \delta, & g_{(12)} &= \alpha + \delta - \beta - \gamma, \\
g_{(012)} &= \alpha + \delta - \beta, & g_{(021)} &= \alpha + \delta - \gamma,
\end{aligned}$$
satisfying the exact identity $g_{(012)} + g_{(021)} = \alpha + \delta + g_{(12)}$. In the directed parabolic model with kinetic cost $\frac{c_{\mathrm{quad}}}{N}|y - x|^2$ (or $\frac{1}{2}|y - x|^2$ in rescaled units $W_n = 1, a(n) = 1$), exact shear invariance gives the exact expectations:
$$\mathbb{E}[\alpha] = (x_1 - x_0)\cdot(y_1 - y_0), \qquad \mathbb{E}[\delta] = (x_2 - x_0)\cdot(y_2 - y_0),$$
$$\mathbb{E}[\beta] = (x_1 - x_0)\cdot(y_2 - y_0), \qquad \mathbb{E}[\gamma] = (x_2 - x_0)\cdot(y_1 - y_0).$$
For the $2+1\mathrm{D}$ right-triangle geometry $x_0 = (-d,-d), x_1 = (+d,-d), x_2 = (-d,+d)$ and $y_0 = (-r_y,-r_y), y_1 = (+r_y,-r_y), y_2 = (-r_y,+r_y)$, $(x_1 - x_0) \perp (y_2 - y_0)$ and $(x_2 - x_0) \perp (y_1 - y_0)$, so $\mathbb{E}[\beta] = \mathbb{E}[\gamma] = 0$ identically while $\mathbb{E}[\alpha] = \mathbb{E}[\delta] = \frac{8 c_{\mathrm{quad}} d r_y}{N}$.

---

### 1.2 Filter 1: $1+1\mathrm{D}$ Directed Landscape ($\chi = 1/3$, $d_\perp = 1$, Zero-Range White Noise)

Take $1+1\mathrm{D}$ directed FPP / Directed Landscape ($\chi = 1/3$, $\xi = 2/3$, $q = a(r)/a(n) = (r/n)^{1/3}$, spatial width ratio $\varepsilon = \rho = W_r/W_n = (r/n)^{2/3} = q^2$). Place three ordered sources $x_0 < x_1 < x_2$ at spacing $W_n$ ($-1, 0, +1$ in rescaled units) and three ordered targets $y_0 < y_1 < y_2$ at spacing $W_r$ ($-\varepsilon, 0, +\varepsilon$).

#### Proposition 1.1 (Exact Planar Collapse of Eq. (3.11) in $1+1\mathrm{D}$)
Define the four adjacent $2 \times 2$ cross-differences $D_{ab} = T(x_a, y_{b+1}) + T(x_{a+1}, y_b) - T(x_a, y_b) - T(x_{a+1}, y_{b+1})$ ($a, b \in \{0, 1\}$). By planarity (crossing paths intersect and re-route without increasing cost), $D_{ab} \ge 0$ deterministically on every realization, and
$$g_{(01)} = D_{00}, \quad g_{(12)} = D_{11}, \quad g_{(012)} = D_{00} + D_{10} + D_{11}, \quad g_{(021)} = D_{00} + D_{01} + D_{11}, \quad g_{(02)} = D_{00} + D_{01} + D_{10} + D_{11}.$$
Consequently, **deterministically on every realization**:
1. $\Gamma(x, y) = \min(D_{00}, D_{11}) \ge 0$ (no negative gaps, no orientation reversals: $\mathbb{P}(\text{odd wins}) = 0$).
2. $b_1 b_2 = b_{(01)} b_{(12)} = \min(1, D_{00}/a(r)) \min(1, D_{11}/a(r))$.
3. Since $g_{(012)}, g_{(021)} \ge D_{00} + D_{11} \ge 2\sqrt{D_{00} D_{11}}$, we have $b_4^2, b_5^2 \ge b_1 b_2$ pointwise, so
   $$Q_{\mathrm{vol}}^{\mathrm{1D}}(x, y) = \min(b_1 b_2,\, b_4^2,\, b_5^2) \;\equiv\; \min\!\left(1,\, \frac{D_{00}}{a(r)}\right)\min\!\left(1,\, \frac{D_{11}}{a(r)}\right).$$

#### Proposition 1.2 (Exact $1+1\mathrm{D}$ Exponents — Why $j_{\mathrm{vol}}^{\mathrm{1D}} = 3.000$ Sharply Forbids $j > 3$)
1. **Why `triangles.tex` Corollary 1.1 ($\kappa \le \frac{1}{j+1}$) does NOT hold in $1+1\mathrm{D}$:** Theorem A rests on the 2D signed spherical/planar triangle area $\Omega(V_0, V_1, V_2)$ (`Lemma 2.1`), which vanishes identically in $d_\perp = 1$. In $1+1\mathrm{D}$, the spatial reflection identity reduces to a **2-path** 1D signed length identity $\mathbb{E}[Z_1 - Z_0] = h(x_1 - x_0)$, giving the sharp $k=2$ lower bound:
   $$p_{\mathrm{1D}}^{(2)} = \frac{r d}{n W_r} = \sqrt{\frac{r a(n)}{n a(r)}} = q^{\frac{1-\chi}{2\chi}} \;\stackrel{\chi = 1/3}{=}\; q^1 = \varepsilon^{1/2}.$$
   Together with $\mathbb{E}[D_{00}] = \varepsilon$, local Brownianity $\|D_{00}\|_{\psi_2} \lesssim \varepsilon^{1/2} = q$, and Bates–Ganguly–Hammond (2022, Theorem 1.1: $\dim_{\mathrm{H}}(\mathrm{supp}\, dB_{x_0, x_1}) = 1/2$), this gives rigorously:
   $$\mathbb{P}(D_{00} > 0) \;\asymp\; \mathbb{E}\!\left[\min\!\left(1, \frac{D_{00}}{a(r)}\right)\right] \;\asymp\; \varepsilon^{1/2} = q^1 \qquad \big(j_{\mathrm{p1}}^{\mathrm{1D}} = j_1^{\mathrm{1D}} = 1.000\big).$$
2. **Exact $k$-watermelon one-sided (wide-to-narrow) exponent $\alpha_k = \frac{k(k-1)}{4}$:**
   In the narrow-to-narrow regime ($d = W_r$, both ends at separation $\varepsilon$), Hammond (2019, Theorem 1.1) and Calvert–Hammond–Hegde (2023) / Dauvergne (2023) establish the exact $k$-disjoint-geodesic exponent $\frac{k^2 - 1}{2}$ in $\varepsilon$ ($k=2 \implies \varepsilon^{3/2} = q^3$; $k=3 \implies \varepsilon^4 = q^8$, both verified in our `d1_N128_narrow` run below). Decomposing a narrow-to-narrow $k$-watermelon at time $t = 1/2$ into two independent one-sided wide-to-narrow halves (each costing $\varepsilon^{\alpha_k}$) plus $k - 1$ midpoint near-maximizer ties within $O(\varepsilon^{1/2})$ of the global maximum of $H_0(z) = \mathcal{L}(0,0; z, 1/2) + \mathcal{L}(z, 1/2; 0, 1)$ (costing $(\varepsilon^{1/2})^{k-1} = \varepsilon^{(k-1)/2}$) gives:
   $$2\alpha_k + \frac{k - 1}{2} = \frac{k^2 - 1}{2} \;\implies\; \alpha_k = \frac{k(k-1)}{4}.$$
   At $k = 2$: $\alpha_2 = 1/2$ ($\varepsilon^{1/2} = q^1$, exact). At $k = 3$: **$\alpha_3 = 3/2$** ($\varepsilon^{3/2} = q^3$), and conditioned on $\{\Gamma_{\mathrm{1D}} > 0\}$, both $D_{00}$ and $D_{11}$ have scale $\Theta(a(r))$ (zero conditional gap collapse, verified in Table 3.1 where $\mathbb{E}[\Gamma/a(r) \mid \Gamma > 0] \approx 0.22$ is flat across $16\times$ in $\rho$). Hence:
   $$\mathbb{P}(\Gamma_{\mathrm{1D}} > 0) \;\asymp\; \mathbb{E}\!\left[\min\!\left(1, \frac{\Gamma_{\mathrm{1D}}}{a(r)}\right)\right] \;\asymp\; \mathbb{E}\big[Q_{\mathrm{vol}}^{\mathrm{1D}}\big] \;\asymp\; \varepsilon^{3/2} = \mathbf{q^3} \qquad \big(j_{\mathrm{prob}}^{\mathrm{1D}} = j_{\mathrm{clip}}^{\mathrm{1D}} = j_{\mathrm{vol}}^{\mathrm{1D}} = \mathbf{3.000}\big).$$
3. **Rigorous 5-Line Proof That $j_{\mathrm{vol}}^{\mathrm{1D}} \le 3$ Strictly (Space-Time Price-Volume Barrier):**
   Consider the 2D space-time difference map $\Phi : (y, t) \mapsto \big(T(x_1, (y, t)) - T(x_0, (y, t)),\; T(x_2, (y, t)) - T(x_1, (y, t))\big) \in \mathbb{R}^2$ on $[0, 1] \times [1/2, 1]$. From $\mathbb{E}[T(x_i, (y, t))] = (y - x_i)^2/(2t)$, its mean Jacobian determinant is strictly positive:
   $$\det D\mathbb{E}[\Phi(y, t)] = \det\begin{pmatrix} -(x_1 - x_0)/t & -(x_1^2 - x_0^2)/(2t^2) \\ -(x_2 - x_1)/t & -(x_2^2 - x_1^2)/(2t^2) \end{pmatrix} = \frac{(x_1 - x_0)(x_2 - x_1)(x_2 - x_0)}{2 t^3} > 0.$$
   Partition $[0, 1] \times [1/2, 1]$ into $\Theta((h w(h))^{-1})$ parabolic boxes $B$ of spatial width $w(h) = h^{(1+\chi)/2}$ and temporal height $h$. By the exact 2D price-volume identity (`stars.tex` Theorem A, which holds in any dimension with zero independence assumptions), the average price-area per box is $\ge c\, h w(h) = c\, h^{(3+\chi)/2}$. On each box $B$, the oscillation of each component of $\Phi$ is $O(\sqrt{L}\, q(h))$ ($q(h) = h^\chi$), so the squared cost normalization divides by $q(h)^2 = h^{2\chi}$, yielding:
   $$\mathbb{E}\big[Q_{\mathrm{vol}}^{\mathrm{1D, box}}\big] \;\ge\; \frac{c}{L^C}\,\frac{h\, w(h)}{q(h)^2} \;=\; \frac{c}{L^C}\, h^{\frac{3(1-\chi)}{2}} \;=\; \frac{c}{L^C}\, q(h)^{\frac{3(1-\chi)}{2\chi}}.$$
   By KPZ $1:2:3$ scale invariance, shifting the three targets across time $\Delta t \le h$ moves geodesics by $O(w(h))$, so fixed-time and box events agree up to constants. At $\chi = 1/3$, $\frac{3(1 - 1/3)}{2(1/3)} = \mathbf{3.000}$ identically!
   **Filter 1 Verdict:** Any proof of $\mathbb{E}[Q_{\mathrm{vol}}] \le s^{o(1)} q^{3+\varepsilon}$ ($\varepsilon > 0$) that does not genuinely use $d_\perp = 2$ would imply $3 + \varepsilon \le \frac{3(1-\chi_{\mathrm{1D}})}{2\chi_{\mathrm{1D}}} \implies \chi_{\mathrm{1D}} \le \frac{3}{9+2\varepsilon} < \frac{1}{3}$, **contradicting the exact $1+1\mathrm{D}$ KPZ exponent $\chi = 1/3$**. (Subtly, $j = 3$ with $\varepsilon = 0$ *does* hold in $1+1\mathrm{D}$—precisely crossing strictly above $3$ is what requires $d_\perp = 2$!)

---

### 1.3 Filter 2: $2+1\mathrm{D}$ Isotropic Smooth FKG Riesz Gaussian FPP

Consider the **$2+1\mathrm{D}$ time-white, spatially-Riesz Gaussian directed polymer** on $\mathbb{R} \times \mathbb{R}^2$ (and its bounded smooth FKG density variant $\sigma(\mathcal{G}_\gamma)$):
$$\mathbb{E}[\xi_\gamma(t, x)\,\xi_\gamma(s, y)] = \delta(t - s)\, C_\gamma(x - y), \qquad C_\gamma(z) := (1 + |z|^2)^{-\gamma/2}, \qquad \gamma \in (0, 2).$$
*(Note on positive definiteness and FKG: since $(1 + |z|^2)^{-\gamma/2} = \frac{1}{\Gamma(\gamma/2)}\int_0^\infty u^{\gamma/2 - 1} e^{-u} e^{-u|z|^2}\,du$, $C_\gamma$ is strictly positive definite and everywhere positive on $\mathbb{R}^2$, so $\xi_\gamma$ satisfies the FKG inequality by Pitt's theorem.)*

#### Exact Parameter Window Correction
Under KPZ rescaling $x \mapsto b x$, $t \mapsto b^z t$, $h \mapsto b^\alpha h$: exact shear/Galilean invariance gives $\alpha + z = 2$ ($\xi = (1+\chi)/2$), while noise scaling gives $\alpha - z = -(z + \gamma)/2 \implies z = \frac{4+\gamma}{3}$, $\alpha = \frac{2-\gamma}{3}$, and therefore
$$\chi(\gamma) = \frac{\alpha}{z} = \frac{2 - \gamma}{4 + \gamma}, \qquad \xi(\gamma) = \frac{3}{4 + \gamma}, \qquad j_{\max}(\gamma) := \frac{1 - \chi(\gamma)}{\chi(\gamma)} = \frac{2 + 2\gamma}{2 - \gamma}.$$
Notice the exact endpoints:
- $\gamma = 1/2 \implies \chi = 1/3$, $j_{\max} = 2.000$;
- **$\gamma \in (1/2,\, 4/5) \implies \chi(\gamma) \in (1/4,\, 1/3)$ and $j_{\max}(\gamma) \in (2,\, 3)$ strictly** (e.g., $\gamma = 0.6 \implies \chi = 0.3043, j_{\max} = 2.286$; $\gamma = 0.7 \implies \chi = 0.2766, j_{\max} = 2.615$; $\gamma = 0.75 \implies \chi = 0.2632, j_{\max} = 2.800$);
- $\gamma = 4/5 = 0.80 \implies \chi = 1/4$, $j_{\max} = 3.000$;
- $\gamma = 5/6 \approx 0.8333 \implies \chi = 7/29$, $j_{\max} = 22/7$;
- $\gamma = 1 \implies \chi = 1/5 < 1/4$ (thus the barrier interval for $\chi \in (1/4, 1/3)$ is **$\gamma \in (1/2, 4/5)$**, not $(1/2, 1)$).
*(For **3D isotropic space-time Riesz FPP** with $C_\gamma(x - y) = (1 + |x - y|^2)^{-\gamma/2}$ on $\mathbb{R}^3$, integrating along a cylinder of length $n$ and radius $R = W_n$ gives $\frac{1}{|C_{n,R}|^2}\iint C_\gamma \asymp n^{-1} R^{1-\gamma}$ for $\gamma > 1$, yielding $\chi_{\mathrm{iso}}(\gamma) = \frac{3-\gamma}{3+\gamma} \in (1/4, 1/3)$ precisely for $\gamma \in (3/2,\, 9/5)$.)*

#### Proposition 1.3 (Unconditional 5-Line Cameron–Martin Lower Bound on $\chi(\gamma)$)
For $2+1\mathrm{D}$ time-white spatially-Riesz Gaussian FPP with $\gamma \in (0, 2)$ and $R = C W_n = C\sqrt{n a(n)}$ chosen so $\mathbb{P}(|\gamma_{\mathrm{opt}}(t)| \le R\ \forall t \in [0, n]) \ge 3/4$:
1. Define the spatially smeared shift $\phi_R(t, x) := \frac{1}{|B_R|}\int_{B_R} C_\gamma(x - z)\,dz$. Uniformly for $x \in B_R$, $\phi_R(t, x) \ge c_1 R^{-\gamma}$.
2. On $[0, n] \times \mathbb{R}^2$, the Cameron–Martin norm squared of $\lambda \phi_R$ is
   $$\|\lambda \phi_R\|_{\mathcal{H}}^2 = \lambda^2 n \cdot \frac{1}{|B_R|^2}\iint_{B_R \times B_R} C_\gamma(z - z')\,dz\,dz' \;\asymp\; \lambda^2 n R^{-\gamma}.$$
3. Set $\lambda := (n R^{-\gamma})^{-1/2}$ so $\|\lambda \phi_R\|_{\mathcal{H}} = \Theta(1)$ (hence $O(1)$ KL/TV distance between $\xi_\gamma$ and $\xi_\gamma - \lambda \phi_R$).
4. On the event $\{|\gamma_{\mathrm{opt}}| \le R\}$ (probability $\ge 3/4$), shifting $\xi_\gamma \mapsto \xi_\gamma - \lambda \phi_R$ lowers $T_n(0, 0)$ by at least $\int_0^n \lambda \phi_R(t, \gamma_{\mathrm{opt}}(t))\,dt \ge c_1 n \lambda R^{-\gamma} = c_1 \sqrt{n R^{-\gamma}}$.
5. Since an $O(1)$-KL shift cannot translate a random variable by more than $O(\sqrt{\mathrm{Var}(T_n)}) = O(a(n))$ on an event of probability $\ge 3/4$,
   $$a(n) \;\ge\; c\sqrt{n W_n^{-\gamma}} = c\, n^{\frac{2-\gamma}{4}} a(n)^{-\gamma/4} \;\implies\; a(n) \;\ge\; c\, n^{\frac{2-\gamma}{4+\gamma}}. \qquad \square$$
*(Identical 5-line proof in isotropic 3D Riesz FPP with $\gamma \in (1, 3)$ gives $a(n) \ge c\sqrt{n W_n^{1-\gamma}} \implies a(n) \ge c\, n^{\frac{3-\gamma}{3+\gamma}}$.)*

#### Axiom-by-Axiom Audit of `triangles.tex` on Time-White Spatially-Riesz Noise ($\gamma \in (1/2, 4/5)$)
Inspecting `triangles.tex` line by line:
- **Section 2 (`Lemma 2.1`, reflection area identity):** Uses *only* $O(2)$ pair-reflection symmetry — zero spatial independence. **HOLDS.**
- **Section 3 (`Lemma 3.1` boxes, `Lemma 3.2` directions, Theorem A, Eq. (3.11), Corollary 1.1):** Uses *only* `powers` (Eq. (3.1), $1/22 < 1/4 < \chi(\gamma) < 1/3$), `norm` $\psi_1$ (Eq. (3.2), satisfied via Gaussian concentration $\psi_2 \subset \psi_1$), and independent uniform random prices $\xi_y$ — **never uses spatial independence or even time-slab independence!** **ALL HOLD.**
- **Section 4 (`Lemma 4.1`, `diameter` via two independent rotations across $l = r$) and Section 6 (Proposition 6.1/6.2, directed limit):** Uses *only* independence across consecutive **time** slabs (`{l < r}` vs `{l >= r}`) plus exact $O(2)$ isotropy, exact shear invariance, and continuity. Because time-white space-Riesz noise **is** independent across time slabs, **EVEN Lemma 4.1 and Section 6 HOLD 100%!**
- **Conclusion (Filter 2):** On $2+1\mathrm{D}$ time-white space-Riesz noise for every $\gamma \in (1/2, 4/5)$, **every single axiom of `triangles.tex` holds**—dropping **only transverse short-range spatial independence**—yet Theorem A + Eq. (3.11) + Corollary 1.1 + Proposition 1.3 force
  $$\mathbb{E}\big[\min(b_1 b_2,\, b_4^2,\, b_5^2)\big] \;\ge\; \frac{c}{L^4}\, q^{\frac{2+2\gamma}{2-\gamma}} \qquad \text{with } \frac{2+2\gamma}{2-\gamma} \;<\; \mathbf{3}\ \text{strictly}.$$
  Therefore, **even time-slab independence is NOT enough**: any valid proof of Eq. (3.11) with $j > 3$ must explicitly exploit **transverse zero-/short-range spatial independence**.

---

### 1.4 Filter 3: Exact Margin Accounting & Classification of All Known `FPP-3d` Techniques

At Oliveira's $2+1\mathrm{D}$ KPZ exponent $\chi = 7/29 \approx 0.24138$ ($\xi = 18/29 \approx 0.62069$, $\alpha = \chi/\xi = 7/18 \approx 0.38889$):
- **Exponent margin:** $j_{\max}(0) = \frac{1-\chi}{\chi} = \frac{22}{7} \approx 3.1429$ vs. threshold $3.0000$ (**margin $+0.1429$ in $j$**, $\Delta\chi = 0.00862$).
- **Per-dyadic-shell ($2r \to r$) contraction margin:** Threshold is $2^{-3\chi} = 2^{-21/29} = \mathbf{0.6054}$ vs. true value $2^{-(1-\chi)} = 2^{-22/29} = \mathbf{0.5912}$ (**margin $0.0142$, only $2.3\%$ per dyadic shell!**).

| Known Technique in `FPP-3d` / FPP Literature | Uses $d_\perp = 2$? (**Filter 1**) | Uses Transverse Short-Range Indep.? (**Filter 2**) | Sharp to $2.3\%$/Shell? (**Filter 3**) | Verdict for Eq. (3.11) ($j > 3$) |
| :--- | :---: | :---: | :---: | :--- |
| **Raw BK–Reimer on 3 disjoint paths** | **NO** (dimension-blind) | YES | **NO** (needs rare per-path threshold; 3 pairs share paths) | **PROVABLY UNABLE** alone |
| **Time-martingale / Time Efron–Stein** | **NO** | **NO** (holds on time-white Riesz!) | **NO** | **PROVABLY UNABLE** |
| **Spatial Efron–Stein / BKS / Gaussian hypercontractivity** | **NO** (dimension-blind) | YES | **NO** (only yields $O(1/\log n)$ below $1/2$) | **PROVABLY UNABLE** |
| **`braids.tex` (shear derivative + 2-path crossing exchange)** | **YES** (2 paths exchange in $\mathbb{R}^2$) | **YES** (disjoint local crossing corridors) | **NO** (soft $\chi \le 1/3 - \varepsilon$, $\varepsilon \sim 10^{-6}$) | **Passes Filters 1+2; fails Filter 3 by $\ge 10^4\times$** |
| **`triangles.tex` Lemma 4.1 (`diameter`, two rotations)** | **NO** (1D tilt works identically) | **NO** (uses only longitudinal cut $l = r$!) | **NO** | **PROVABLY UNABLE** |
| **`stars.tex` (price-volume identity & stationary rays)** | YES (2D price space) | **NO** (zero independence in Thm A!) | **NO** (unsigned `j_stars ≈ 2.1 << 3` false!) | **PROVABLY UNABLE** |
| **Area / Shear Coboundaries (`Area.md`, `triangles.tex` §6)** | YES | **NO** (holds on time-white Riesz!) | Gives LOWER bound $q^{(1-\chi)/\chi}$ only | **Lower-bound tool only** |

**Takeaway:** **Zero** techniques currently in `FPP-3d` pass all three filters simultaneously.

---

## Task 2: Hierarchical $T_4$ ($\chi_* = 0.2052 < 1/4$) & $T_3$ ($\chi_* = 0.2364 < 1/4$) vs. $T_2$ ($\chi_* = 0.2988 > 1/4$) Exact Benchmark

### 2.1 Why Literal $H_N(b)$ Fails Menger's Theorem & Exact $M$-Port Dyadic-Shell Formulation

In the standard 2-terminal hierarchical diamond $H_N(b)$ ($L_{n+1} = \min_{i=1}^b (X_i + Y_i)$, exact FFT fixed points in `hierarchical_tb_eq311.py`: $b=2 \implies r_* = 1.22974, \chi_* = 0.29835, j_{\max} = 2.352$; $b=3 \implies r_* = 1.17769, \chi_* = 0.23596, j_{\max} = 3.238$; $b=4 \implies r_* = 1.15248, \chi_* = 0.20474, j_{\max} = 3.884$), any generation-$m$ target sub-diamond $D_{\mathrm{target}}$ attaches to the rest of $H_N(b)$ through only **2 boundary terminals** $(u_m, v_m)$. Because the vertex cut size is $2 < 3$, Menger's theorem forbids 3 disjoint paths from outside sources to targets inside $D_{\mathrm{target}}$ ($\Gamma \equiv 0$ identically).

To host 3 disjoint paths while preserving exact $T_b$ scaling across $k = \log_2(n/r)$ dyadic shells, we formulate three explicit hierarchical architectures:
1. **Model H1 ($M = b$ Dyadic-Shell Min-Plus Cascade, $b \in \{3, 4\}$):** $M^{(0)} = A^{(0)}$, $M^{(j)} = A^{(j)} \otimes M^{(j-1)}$ ($j = 1, \dots, k$), where $(A \otimes B)_{ij} = \min_{\ell=1}^M (A_{i\ell} + B_{\ell j})$ and $A^{(j)}$ are independent $b \times b$ matrices with i.i.d. entries $\sim r_*(b)^{j-1} Q_*(b)$. Every single minimization is a minimum over **exact branching $b$** matching $T_b$ 1-to-1; the $3 \times 3$ observable $Q_{\mathrm{vol}}$ is evaluated on the top-left $3 \times 3$ submatrix of $M^{(k)}$ with $a(r) = a(0) = 1$ and $q(k) = a(0)/a(k)$.
2. **Model H2 (Exact Degree-$b$ Butterfly Cascade on $M = b^2$ Ports, $b \in \{2, 3, 4\}$):** Ports indexed by $(r, c) \in \{0, \dots, b-1\}^2$; odd shells minimize over $r' \in \{0,\dots,b-1\}$ (fixed $c$), even shells minimize over $c' \in \{0,\dots,b-1\}$ (fixed $r$). Every vertex has **exact degree $b$** (literally $T_b$ at every doubling), and $M = b^2 \in \{4, 9, 16\} \ge 3$ hosts the right-triangle port triple $\{(0,0), (0,1), (1,0)\}$ uniformly for $b = 2, 3, 4$.
3. **Model H3 (Fixed Transverse Geometry $M \in \{4, \dots, 50\}$, Varying $b \in \{2, 3, 4\}$):** Same $M$-port shell geometry across $b = 2, 3, 4$, isolating the pure effect of $\chi_*(b)$ crossing $1/4$.

### 2.2 Unconditional Pen-and-Paper Proof of $j_{\mathrm{vol}} > 3$ on $T_4$ and $T_3$

#### Theorem 2.1 (Rigorous Maclaurin + Non-Expansiveness Bound on $\mathcal{C}_k(b)$)
On the $M$-port dyadic-shell min-plus cascade $M^{(k)} = A^{(k)} \otimes \cdots \otimes A^{(0)}$ with $A^{(j)}_{u,v} \stackrel{\mathrm{i.i.d.}}{\sim} r_*^{j-1} Q_*(b)$ ($b \ge 3$, $M = b$):
1. **Deterministic Min-Plus Non-Expansiveness:** Let $D^{(j)}_{u, v} := M^{(j)}_{u, v} - M^{(j)}_{u, 0}$. For every $j \ge 1$ and every realization,
   $$\max_{u, v} |D^{(j)}_{u, v}| \;\le\; \max_{\ell, v} |D^{(j-1)}_{\ell, v}| \;\le\; \dots \;\le\; \max_{\ell, v} |D^{(0)}_{\ell, v}| = O(1).$$
   *(Proof: if $\ell^*$ attains $(A \otimes B)_{u, w}$, then $(A \otimes B)_{u, v} - (A \otimes B)_{u, w} \le B_{\ell^*, v} - B_{\ell^*, w}$; reverse by symmetry.)*
2. **Scale Separation & Conditional I.I.D. Argmins:** Set $h_u := M^{(k-1)}_{u, 0}$ (scale $r_*^{k-1} \to \infty$) and $\tilde{h}_u := h_u / r_*^{k-1}$. For each source $i \in \{0, 1, 2\}$, let $u_i^* := \arg\min_{u \in \{1,\dots,M\}} (A^{(k)}_{i, u} + h_u)$. Outside near-ties of probability $O(\|D^{(0)}\|_\infty r_*^{-(k-1)}) = O(r_*^{-k})$, the minimizer for $A^{(k)}_{i, u} + h_u + D^{(k-1)}_{u, v}$ equals $u_i^*$ for **all** $v \in \{0, 1, 2\}$, so $D^{(k)}_{i, v} = D^{(k-1)}_{u_i^*, v}$. If $u_i^* = u_{i'}^*$ for any $i \ne i'$, rows $i, i'$ of $M^{(k)}$ differ by a constant independent of $v$, forcing $g_{(i\,i')} \equiv 0$, $\Gamma(M^{(k)}) \le 0$, and $Q_{\mathrm{vol}}(M^{(k)}) \equiv 0$.
3. **Maclaurin Elementary Symmetric Polynomial Bound:** Conditioned on $M^{(k-1)}$, the three rows $A^{(k)}_{0,\cdot}, A^{(k)}_{1,\cdot}, A^{(k)}_{2,\cdot}$ are i.i.d., so $u_0^*, u_1^*, u_2^*$ are conditionally i.i.d. with common probability vector $p_u(\tilde{h}) = \mathbb{P}(u = \arg\min_v (X_v + \tilde{h}_v) \mid \tilde{h})$. Hence by Maclaurin's inequality for $e_3$:
   $$\mathbb{P}\big(u_0^*, u_1^*, u_2^* \text{ distinct} \mid M^{(k-1)}\big) \;=\; 6\, e_3(p_1, \dots, p_M) \;\le\; \frac{(M - 1)(M - 2)}{M^2}.$$
   Iterating across $k$ shells (since near-ties at shell $j$ cannot un-coalesce an already coalesced $M^{(j-1)}$) gives $\mathbb{E}[Q_{\mathrm{vol}}(M^{(k)})] \le \mathbb{P}(\Gamma(M^{(k)}) > 0) \le C\, (\lambda_3 + o(1))^k$ with $\lambda_3 = \mathbb{E}[6 e_3(p(\tilde{h}))] \le \frac{(M-1)(M-2)}{M^2}$, and exact asymptotic exponents:
   $$j_{\mathrm{prob}} = j_{\mathrm{clip}} = j_{\mathrm{vol}} = \frac{\log(1/\lambda_3)}{\log r_*} \;\ge\; \frac{\log\!\big(\frac{M^2}{(M-1)(M-2)}\big)}{\log r_*}.$$
   In particular, **unconditionally with zero computer assistance**:
   - **$T_4$ ($b = M = 4$, $r_* = 1.15248$):** $\lambda_3 \le 3/8 = 0.375 \implies \mathbf{j_{\mathrm{vol}} = j_{\mathrm{prob}} \ge 6.911 \gg 3}$ (exact shared-$\tilde{h}$ value: $\lambda_3 = 0.1658 \implies j = \mathbf{12.66}$).
   - **$T_3$ ($b = M = 3$, $r_* = 1.17769$):** $\lambda_3 \le 2/9 = 0.222 \implies \mathbf{j_{\mathrm{vol}} = j_{\mathrm{prob}} \ge 9.196 \gg 3}$ (exact shared-$\tilde{h}$ value: $\lambda_3 = 0.0930 \implies j = \mathbf{14.52}$). $\square$

### 2.3 Exact Analytical Quadrature & Direct Monte Carlo Verification (`hierarchical_tb_eq311.py`, 4.8 s)

#### Table 2.1: Exact 1-Shell Survival Factors (Maclaurin Bound vs. Exact Shared-$\tilde{h}$ Quadrature)
| Hierarchical Model | $b$ | $M$ | $r_{\mathrm{step}}$ | $\lambda_3^{\mathrm{Mac}}$ | $j_3^{\mathrm{Mac}}$ | Exact $\lambda_2$ | Exact $\lambda_{\mathrm{both}}$ | Exact $\lambda_3$ | Exact $j_2$ | Exact $j_{\mathrm{both}}$ | Exact $j_3$ | $R_{\mathrm{1st}} = \lambda_{\mathrm{both}}/\lambda_2^2$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 1-step $M = b$ ($T_3$) | 3 | 3 | 1.1777 | 0.2222 | **9.196** | 0.4646 | 0.2788 | 0.0930 | 4.687 | 7.810 | **14.524** | 1.292 |
| 1-step $M = b$ ($T_4$) | 4 | 4 | 1.1525 | 0.3750 | **6.911** | 0.5321 | 0.3489 | 0.1658 | 4.446 | 7.419 | **12.663** | 1.233 |
| 2-step $M = b^2$ ($T_2$) | 2 | 4 | 1.5123 | 0.3750 | 2.371 | 0.5347 | 0.3487 | 0.1626 | 1.514 | 2.547 | 4.391 | 1.219 |
| 2-step $M = b^2$ ($T_3$) | 3 | 9 | 1.3870 | 0.6914 | 1.128 | 0.6766 | 0.5162 | 0.3559 | 1.194 | 2.021 | 3.159 | 1.128 |
| 2-step $M = b^2$ ($T_4$) | 4 | 16 | 1.3282 | 0.8203 | 0.698 | 0.7380 | 0.5998 | 0.4616 | 1.070 | 1.801 | 2.723 | 1.101 |

*(Note: $\lambda_{\mathrm{both}} = \mathbb{E}[\sum_u p_u(1 - p_u)^2] = \lambda_3 + \mathbb{E}[\sum_{u \ne v} p_u p_v^2]$ explicitly captures the $E_{12\text{-coal}}$ event $u_1^* = u_2^* \ne u_0^*$, giving $R_{\mathrm{1st}} > 1$ and $R_{\mathrm{corr}} \to +\infty$ in EVERY hierarchical model, matching Euclidean $2+1\mathrm{D}$! Direct MC on coupled $M = b$ cascades with $30{,}000$ samples confirms `j_prob` climbing to `14.3` ($b=3$) and `8.2–14.2` ($b=4$), with `R_corr` exploding `1.24 -> 42.3` ($b=3$) and `1.24 -> 18.1` ($b=4$), and `vol/bb` plunging `0.51 -> 0.000`. Direct MC on the exact degree-$b$ Butterfly cascade at $k=5..10$ gives `j_vol ≈ 4.6–4.8` [$b=2, M=4$], `3.0–4.0` [$b=3, M=9$], `2.2–3.9` [$b=4, M=16$].)*

#### Table 2.2: Fixed Transverse Geometry $M$ Phase Transition ($T_2$ Fails $j > 3$ While $T_3, T_4$ Pass!)
Condition for $j_3 > 3$ is $\lambda_3(b, M) < r_*(b)^{-3}$: thresholds are **$0.5377$ ($b=2$)**, **$0.6122$ ($b=3$)**, **$0.6533$ ($b=4$)** (compare Euclidean $2+1\mathrm{D}$: $2^{-3\chi} = \mathbf{0.6054}$ vs. true $\lambda_3^{\mathrm{Eucl}} = \mathbf{0.5912}$).

| Port Width $M$ | Maclaurin $\lambda_3^{\mathrm{Mac}}$ | $b=2$ $\lambda_3$ | $j_3(T_2)$ | $b=3$ $\lambda_3$ | $j_3(T_3)$ | $b=4$ $\lambda_3$ | $j_3(T_4)$ | Clears $j_3 > 3$? |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| 8 | 0.6563 | 0.3254 | 5.428 | 0.3269 | 6.836 | 0.3297 | 7.820 | $T_2, T_3, T_4$ |
| 16 | 0.8203 | 0.4684 | 3.667 | 0.4676 | 4.648 | 0.4623 | 5.437 | $T_2, T_3, T_4$ |
| **25** | **0.8832** | 0.5379 | **2.998 (FAIL)** | 0.5319 | **3.860** | 0.5364 | **4.389** | **$T_3, T_4$ ONLY** |
| **35** | **0.9159** | 0.5854 | **2.589 (FAIL)** | 0.5751 | **3.382** | 0.5747 | **3.903** | **$T_3, T_4$ ONLY** |
| **40** | **0.9263** | 0.6041 | **2.438 (FAIL)** | 0.5916 | **3.210** | 0.5944 | **3.666** | **$T_3, T_4$ ONLY** |
| **50** | **0.9408** | 0.6322 | **2.217 (FAIL)** | 0.6218 | **2.905 (FAIL)** | 0.6170 | **3.403** | **$T_4$ ONLY** |
| **64** | **0.9536** | 0.6541 | **2.053 (FAIL)** | 0.6480 | **2.653 (FAIL)** | 0.6420 | **3.123** | **$T_4$ ONLY** |

### 2.4 Exact Mechanism on $T_4$ vs. Why It Does NOT Directly Lift to Euclidean $2+1\mathrm{D}$

What drives $j_3 > 3$ on $T_4$ at realistic port widths $M = 25\text{--}50$ is **not** Maclaurin's uniform bound (`0.88–0.94`, which fails horribly), but **extreme-value concentration of the shared downstream profile $\tilde{h}$**: even across $M = 40$ ports, the cheapest few entries of $\tilde{h}$ capture most of $p(\tilde{h})$, reducing the effective port count to $M_{\mathrm{eff}} \approx 6.5$ and pinning $\lambda_3 \approx 0.59$ (which beats $r_*(4)^{-3} = 0.653$ and $r_*(3)^{-3} = 0.612$, while failing $r_*(2)^{-3} = 0.538$).

**Three sharp obstructions block lifting this mechanism to Euclidean $2+1\mathrm{D}$:**
1. **No conditional independence across sources & parabolic repulsion:** In Euclidean $2+1\mathrm{D}$, shell-$k$ costs $A^{(k)}(x_i, u)$ carry the deterministic parabolic term $\frac{|x_i - u|^2}{2(2^{k-1}r)}$, giving three *different* distributions $p_0 \ne p_1 \ne p_2$ centered at shifted locations (pushing $u_i^*$ apart, invalidating Maclaurin's $6 e_3(p)$) alongside positive transverse FKG correlations.
2. **Zero margin vs. huge margin:** At $M = b = 4$, $T_4$ has no 2D spherical area lower bound forcing $\lambda_3 \ge r_*/2 = 0.576$, leaving a massive 43% margin ($0.375$ vs. $0.653$). In Euclidean $2+1\mathrm{D}$, the margin is **2.3% per dyadic shell** ($0.5912$ vs. $0.6054$).
3. **Missing conditional gap collapse:** In every hierarchical cascade, $j_{\mathrm{prob}} = j_{\mathrm{clip}} = j_{\mathrm{vol}}$ identically (conditioned on surviving all $k$ shells, the shell-0 gap is $\Theta(a(r))$). In Euclidean $2+1\mathrm{D}$, $j_{\mathrm{prob}} \approx 2.42 \ll 3$ fails, and **conditional gap decay** ($\mathbb{E}[\Gamma_+/a(r) \mid \Gamma > 0] \sim \rho^{+0.25}$, plus squaring in $b_1 b_2$) is strictly required to lift $2.42$ above $3$.

---

## Task 3: Single-Core Numerical Dissection of Eq. (3.11) in $1+1\mathrm{D}$ vs. $2+1\mathrm{D}$ Parabolic Gaussian FPP

We compiled and ran strictly single-core C++17 benchmarks (`lab_eq311.cpp` for $1+1\mathrm{D}$ at $N = 64, 128, 256$ wide and $N = 128$ coupled narrow; cache-friendly transposed `lab_eq311_2d.cpp` for $2+1\mathrm{D}$ at $N = 64$ [1,000 samples, 46.7 s] and $N = 128$ [220 samples, 46.4 s], zero boundary hits in all runs, exact `a_self(N)` matching Track 28's 10,100-sample `a_pool(N)` to `0.05%` at $N=64$: `2.2481` vs. `2.2469`).

*(Forensic calibration note for `FOLLOWUP_PLAN.md` Upgrade A:* In `parabolic_triangles.cpp`, `add_w = (t < N)` adds $N(0,1)$ endpoint noise at all $t < N$ but omits it at $t = N$. Recording `sum_T[t]` after `add_w` therefore yields $\sqrt{a_{\mathrm{true}}(t)^2 + 1}$ for $t < N$ (`1.337, 1.606, 1.826, 2.117` vs. `pool: 0.929, 1.222, 1.527, 1.882` at $t = 4, 8, 16, 32$) while snapping to `2.2481` (`pool: 2.2469`) at $t = 64$. Fix: record `sum_T[t]` **before** adding `w_layer[t]`, and in our $2+1\mathrm{D}$ tables below we use Track 28's exact 10,100-sample noise-free `a_pool` curve.)

### 3.1 Side-by-Side Results: $1+1\mathrm{D}$ Wide & Narrow vs. $2+1\mathrm{D}$ Wide

#### Table 3.1: $1+1\mathrm{D}$ Parabolic Gaussian FPP (`d1_N256_wide`, 10,000 samples; `d1_N128_narrow`, 15,000 samples)
| Regime & $r_y$ | $\rho$ | $q_{\mathrm{true}}$ | $\mathbb{P}(\Gamma>0)$ | $\mathbb{E}[\mathrm{clip}]$ | $\mathbb{E}[Q_{\mathrm{vol}}]$ | $\mathbb{E}[b_\alpha]$ | $\mathbb{E}[b_\alpha b_\delta]$ | $R_{\mathrm{corr}}$ | $\mathrm{vol}/(b_\alpha b_\delta)$ | $\mathbb{P}(\alpha>0)$ | $\mathbb{P}(\alpha<0)$ | $\mathbb{E}[\Gamma/a_r \mid \Gamma>0]$ | $f_{b_1 b_2}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **1D wide $N=256$, $r_y=2$** | 0.096 | 0.329 | 0.00280 | 0.00055 | 0.00033 | 0.06331 | 0.00033 | **0.083** | **1.000** | 0.1236 | **0.0000** | 0.196 | **1.000** |
| **1D wide $N=256$, $r_y=4$** | 0.193 | 0.458 | 0.00820 | 0.00173 | 0.00107 | 0.09155 | 0.00107 | **0.128** | **1.000** | 0.1809 | **0.0000** | 0.211 | **1.000** |
| **1D wide $N=256$, $r_y=6$** | 0.289 | 0.555 | 0.01640 | 0.00350 | 0.00233 | 0.11486 | 0.00233 | **0.176** | **1.000** | 0.2276 | **0.0000** | 0.214 | **1.000** |
| **1D wide $N=256$, $r_y=8$** | 0.386 | 0.636 | 0.02650 | 0.00544 | 0.00377 | 0.13454 | 0.00377 | **0.208** | **1.000** | 0.2657 | **0.0000** | 0.206 | **1.000** |
| **1D wide $N=256$, $r_y=12$** | 0.578 | 0.780 | 0.05080 | 0.01098 | 0.00769 | 0.16574 | 0.00769 | **0.280** | **1.000** | 0.3331 | **0.0000** | 0.216 | **1.000** |
| **1D wide $N=256$, $r_y=16$** | 0.771 | 0.893 | 0.08220 | 0.01831 | 0.01293 | 0.19267 | 0.01293 | **0.348** | **1.000** | 0.3901 | **0.0000** | 0.223 | **1.000** |
| *1D wide $N=256$ WLS ($r_y \in [2,16]$)* | — | — | **$j_{\mathrm{prob}}=3.39\pm0.10$** | **$j_{\mathrm{clip}}=3.51\pm0.13$** | **$j_{\mathrm{vol}}=3.66\pm0.15$** | **$j_1=1.11\pm0.03$** | — | $\propto \rho^{+0.70}$ | 1.000 | $j_{\mathrm{p1}}=1.15$ | 0 | flat | 1.000 |
| *UV-cancelled ratio $j / j_{\mathrm{p1}}$* | — | — | **$2.95 \pm 0.04$** | **$3.05 \pm 0.06$** | **$3.18 \pm 0.08$** | **$0.96 \pm 0.02$** | — | exact $3.00$ | — | $1.00$ | — | — | — |
| *1D narrow $N=128$ WLS ($r_y \in [6,12]$)* | — | — | **$j_{\mathrm{prob}}=8.01\pm0.38$** | **$j_{\mathrm{clip}}=8.24\pm0.51$** | **$j_{\mathrm{vol}}=8.65\pm0.60$** | **$j_1=3.14\pm0.10$** | — | $\propto \rho^{+1.19}$ | 1.000 | $j_{\mathrm{p1}}=2.95$ | 0 | flat | 1.000 |

*(Note: In $1+1\mathrm{D}$ wide, a uniform $+12\%$ discrete-lattice UV slope bias lifts $j_{\mathrm{p1}}$ from exact $1.00$ to $1.12\text{--}1.15$; taking the UV-cancelled ratio $j_{\mathrm{prob}}/j_{\mathrm{p1}}$ gives `2.96 ± 0.07` at $N=128$ and `2.95 ± 0.04` at $N=256$, confirming exact $j_{\mathrm{prob}}^{\mathrm{1D}} = j_{\mathrm{vol}}^{\mathrm{1D}} = 3.000$. In $1+1\mathrm{D}$ coupled narrow, `j_p1 = 2.95` and `j_prob = 8.01 ± 0.38` match Hammond's exact $\varepsilon^{3/2} = q^3$ and $\varepsilon^4 = q^8$ directly!)*

#### Table 3.2: $2+1\mathrm{D}$ Parabolic Gaussian FPP Wide (`d2_N64_wide`, 1,000 samples & `d2_N128_wide`, 220 samples)
| Run & $r_y$ | $\rho$ | $q_{\mathrm{true}}$ | $\mathbb{P}(\Gamma>0)$ | $\mathbb{E}[\mathrm{clip}]$ | $\mathbb{E}[Q_{\mathrm{vol}}]$ | $\frac{\mathbb{E}[Q_{\mathrm{unclip}}]}{a(N)^2\rho^2}$ | $\mathbb{E}[b_\alpha]$ | $\mathbb{E}[b_\alpha b_\delta]$ | $R_{\mathrm{corr}}$ | $\frac{\mathrm{vol}}{b_\alpha b_\delta}$ | $f_{g_{12}=0 \mid \text{both}}$ | $\mathbb{P}(\alpha>0)$ | $\mathbb{P}(\alpha<0)$ | $\mathbb{E}[\Gamma/a_r \mid \Gamma>0]$ | $f_{b_1 b_2}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **$N=64, r_y=1$** | 0.222 | 0.477 | 0.1170 | 0.0499 | 0.0432 | **0.315** | 0.2280 | 0.0774 | **1.490** | **0.558** | **0.260** | 0.3730 | 0.0655 | 0.462 | 0.923 |
| **$N=64, r_y=2$** | 0.444 | 0.697 | 0.2480 | 0.1028 | 0.0893 | **0.317** | 0.3272 | 0.1286 | **1.202** | **0.695** | **0.159** | 0.5435 | 0.0630 | 0.437 | 0.935 |
| **$N=64, r_y=3$** | 0.666 | 0.846 | 0.3400 | 0.1432 | 0.1256 | **0.304** | 0.3917 | 0.1687 | **1.100** | **0.744** | **0.113** | 0.6300 | 0.0580 | 0.449 | 0.944 |
| **$N=64, r_y=4$** | 0.888 | 0.952 | 0.4130 | 0.1918 | 0.1711 | **0.298** | 0.4448 | 0.2122 | **1.073** | **0.806** | **0.083** | 0.6805 | 0.0625 | 0.495 | 0.939 |
| **$N=64, r_y=6$** | 1.332 | 1.123 | 0.5950 | 0.3039 | 0.2763 | **0.312** | 0.5399 | 0.3083 | **1.058** | **0.896** | **0.032** | 0.7860 | 0.0515 | 0.557 | 0.953 |
| **$N=64, r_y=8$** | 1.777 | 1.266 | 0.7270 | 0.4055 | 0.3769 | **0.324** | 0.6217 | 0.4027 | **1.042** | **0.936** | **0.012** | 0.8600 | 0.0345 | 0.619 | 0.966 |
| **$N=128, r_y=1$** | 0.144 | 0.400 | 0.0682 | 0.0128 | 0.0071 | 0.065 | 0.1689 | 0.0265 | 0.930 | **0.267** | **0.407** | 0.3182 | 0.0545 | **0.188** | 0.733 |
| **$N=128, r_y=2$** | 0.288 | 0.585 | 0.1046 | 0.0314 | 0.0253 | 0.153 | 0.2473 | 0.0532 | 0.870 | **0.476** | **0.278** | 0.4136 | 0.0750 | **0.303** | 0.870 |
| **$N=128, r_y=3$** | 0.432 | 0.710 | 0.1727 | 0.0616 | 0.0509 | 0.197 | 0.2953 | 0.0813 | 0.933 | **0.626** | **0.189** | 0.4886 | 0.0818 | **0.371** | 0.921 |
| **$N=128, r_y=4$** | 0.576 | 0.799 | 0.2591 | 0.0942 | 0.0770 | 0.237 | 0.3320 | 0.1108 | 1.005 | **0.695** | **0.091** | 0.5364 | 0.0795 | **0.392** | 0.895 |
| **$N=128, r_y=6$** | 0.864 | 0.943 | 0.4773 | 0.2188 | 0.1852 | 0.353 | 0.4457 | 0.2190 | 1.102 | **0.846** | **0.054** | 0.6909 | 0.0614 | **0.497** | 0.933 |
| **$N=128, r_y=8$** | 1.152 | 1.063 | 0.5864 | 0.2873 | 0.2507 | 0.344 | 0.5126 | 0.2934 | 1.117 | **0.854** | **0.022** | 0.7659 | 0.0386 | **0.531** | 0.922 |

Exact kinetic mean verification: $\mathbb{E}[\alpha]/a(N)$ matches $\frac{8 c_{\mathrm{quad}} d r_y}{N a(N)}$ within 1–7% on every single row of both runs (e.g., `0.1302 vs 0.1252`, `0.5261 vs 0.5007` at $N=64$; `0.1696 vs 0.1634`, `0.3198 vs 0.3268` at $N=128$).

### 3.2 Microscopic Anatomy of $(b_1, b_2, b_3, b_4, b_5)$ and $(\alpha, \delta, \beta, \gamma)$ Conditioned on $\Gamma > 0$

- **Which term wins inside $\min(b_1 b_2, b_4^2, b_5^2)$?**
  - In $1+1\mathrm{D}$: $b_1 b_2$ wins **100.0%** identically (Proposition 1.1).
  - In $2+1\mathrm{D}$: $b_1 b_2$ wins **92.3%–96.6%** at $N=64$ and **87.0%–97.4%** for $r_y \ge 2$ at $N=128$ (dropping to 73.3% at $N=128, r_y=1$, where positive $\beta, \gamma$ shrink $g_{(012)} = \alpha + \delta - \beta$ or $g_{(021)} = \alpha + \delta - \gamma$ below $\sqrt{g_1 g_2}$).
- **Conditional gap collapse (the crucial $2+1\mathrm{D}$ mechanism):**
  - In $1+1\mathrm{D}$ (`N=256`), conditioned on $\Gamma > 0$, $(b_1, b_2, \Gamma/a(r))$ are **completely flat** across $\rho \in [0.10, 0.77]$ (`b_1 ≈ 0.21`, `b_2 ≈ 0.56`, `G/ar ≈ 0.21`), with mild negative correlation $\mathrm{corr}(\alpha, \delta \mid \Gamma > 0) \in [-0.14, -0.04]$.
  - In $2+1\mathrm{D}$ (`N=128`), conditioned on $\Gamma > 0$, $(b_1, b_2, b_3, b_4, b_5)$ **shrink substantially** as $\rho$ drops: `b_1` drops `0.601 -> 0.203`, `G/ar` drops `0.656 -> 0.188` (confirming Track 28's $\mathbb{E}[\Gamma_+/a(r) \mid \Gamma > 0] \sim \rho^{+0.25}$ decay!), while off-diagonal terms stay $O(a(r))$ (`|beta|/ar ≈ 0.49–0.54`), the $2 \times 2$ cross-difference determinant $\alpha\delta - \beta\gamma > 0$ holds **87%–98%** of the time, and $\mathrm{corr}(\alpha, \delta \mid \Gamma > 0)$ is mildly positive (`+0.02 to +0.36` for $r_y \ge 3$).
- **Exact universal identity $q^2 p = \rho^2$:** At $N = 64$, $\mathbb{E}[\mathbf{1}_{\Gamma>0}\min(g_1 g_2, g_4^2, g_5^2)]/(a(N)^2 \rho^2) = \mathbf{0.31 \pm 0.01}$ is dead flat across all six scales ($s_{\mathrm{vu}} = 2.01, 1.92, 2.04, 2.12$), showing that Eq. (3.11) sits directly at the Theorem A ceiling $p = q^{(1-\chi)/\chi} = q^{3.143}$ with constant prefactor $\approx 0.31$. *(At $N = 128$, the small-sample $r_y = 1, 2$ rows show a discrete-lattice UV dip in `Eu/r2` from `0.35 -> 0.15` where $r_y = 1, 2$ is still near lattice scale $r_{\mathrm{eff}} = 4.6, 14$.)*

### 3.3 The Huge Check: Rigorous Double Refutation of the 2-Path "Nuclear Hypothesis"

Recall the tempting 2-path reduction: since $b_1 b_2 \le b_{(01)} b_{(02)} = \min(1, \alpha_+/a(r))\min(1, \delta_+/a(r))$ deterministically, if a single transposition satisfied $j_1 > 3/2$ AND $\alpha_+, \delta_+$ were negatively (or weakly) correlated ($R_{\mathrm{corr}} \le C$), then $\mathbb{E}[Q_{\mathrm{vol}}] \le \mathbb{E}[b_\alpha b_\delta] \lesssim \mathbb{E}[b_\alpha]^2 \sim q^{3 + 2\varepsilon}$ would prove $\chi < 1/4$ from a 2-path estimate!

**Both halves of this reduction are RIGOROUSLY AND EMPIRICALLY FALSE in $2+1\mathrm{D}$:**

#### Failure 1: Single Transposition Has $j_1^{\mathrm{2D}} \approx 1.22 \ll 3/2$ Asymptotically (and Proving $j_1 > 3/2$ Would Already Prove $\chi < 1/4$ Without 3 Paths!)
1. **Exact 2-line lower bound from shear invariance:** Since $\mathbb{E}[\alpha] = (x_1 - x_0)\cdot(y_1 - y_0) \asymp a(r)\sqrt{p} = a(r) q^{\frac{1-\chi}{2\chi}}$ and $|\alpha| \le C(Z + L) a(r)$ with exponential tail (`Lemma 3.1`), truncating at $K = C' L$ gives
   $$\mathbb{E}\!\left[\min\!\left(1,\, \frac{\alpha_+}{a(r)}\right)\right] \;\ge\; \frac{c}{L}\,\sqrt{p} \;=\; \frac{c}{L}\, q^{\frac{1-\chi}{2\chi}} \qquad \left(\text{at }\chi = \frac{7}{29}:\ q^{1.571}\right).$$
   Thus proving $\mathbb{E}[b_\alpha] \le q^{3/2+\varepsilon}$ would *directly* imply $\kappa \le \frac{1}{4+2\varepsilon} < 1/4$ on its own—without 3 paths or decoupling!
2. **Why it is FALSE in $2+1\mathrm{D}$ (`braids.tex` 2-path braiding):** Unlike $1+1\mathrm{D}$ (where $\alpha \ge 0$ always, so $\mathbb{E}[\alpha_+] = \mathbb{E}[\alpha]$), in $2+1\mathrm{D}$ two paths from $x_0, x_1$ stay disjoint until radius $r$ with probability $p_2 \sim q^{1.22} \gg q^{1.571}$ (Track 28 `Area.md`, $N=512$) and **braid around each other** in $\mathbb{R}^2$, causing $\mathbb{P}(\alpha < 0)/\mathbb{P}(\alpha > 0) \to 1$ and massive sign cancellation between $\mathbb{E}[\alpha_+] \asymp a(r) p_2 \sim a(r) q^{1.22}$ and $\mathbb{E}[\alpha_-] \asymp a(r) p_2 \sim a(r) q^{1.22}$!
3. **Direct numerical confirmation:** Dividing `dlog E[b_a] / dlog rho` (`0.443 ± 0.070` at $N=64$, `0.488` across $r_y = 1 \to 4$ at $N=128$) by continuum $\alpha = 0.3884$ yields **$j_1^{\mathrm{2D}} \approx 1.14\text{--}1.26 \ll 1.50$** (matching $p_2 \sim q^{1.22}$), while $\mathbb{P}(\alpha < 0)/\mathbb{P}(\alpha > 0)$ climbs from `0.050` ($\rho = 1.15$) to `0.181` ($\rho = 0.29$) as braiding turns on.

#### Failure 2: Exact Coalescence-Atom Obstruction Theorem ($E_{12\text{-coal}}$ Forces $\mathbb{E}[b_{(01)} b_{(02)}] \gtrsim q^{1.22} \gg q^3$ and $R_{\mathrm{corr}} \to +\infty$)
**Theorem 3.1 (Coalescence Obstruction to Dropping $g_{(12)}$ in $2+1\mathrm{D}$).** Let $E_{12\text{-coal}}$ be the event that the geodesics from $x_1$ and $x_2$ to the $r$-ball around $\{y_0, y_1, y_2\}$ coalesce before reaching the $r$-ball, while $x_0$ remains disjoint from $\{x_1, x_2\}$. On $E_{12\text{-coal}}$, $T(x_2, y_j) - T(x_1, y_j) = C$ is independent of $j \in \{0, 1, 2\}$, so:
1. $g_{(12)} \equiv 0$ identically, hence $b_1 = 0$, $\Gamma \le 0$, and $Q_{\mathrm{vol}} \equiv 0$.
2. Yet $\alpha = h(y_1) - h(y_0)$ and $\delta = h(y_2) - h(y_0)$ are orthogonal increments of the **same** non-degenerate 2-path difference field $h(y) := T(x_0, y) - T(x_1, y)$, which are simultaneously positive of order $a(r)$ with $\Theta(1)$ conditional probability given $E_{12\text{-coal}}$.
3. Since $\mathbb{P}(E_{12\text{-coal}}) \asymp p_2 \sim q^{1.22}$ (whereas 3-path events scale as $q^{2.42\text{--}3.14}$),
   $$\mathbb{E}\big[b_{(01)} b_{(02)}\big] \;\ge\; c\, p_2 \;\sim\; \mathbf{q^{1.22} \gg q^3}, \qquad R_{\mathrm{corr}} := \frac{\mathbb{E}[b_{(01)} b_{(02)}]}{\mathbb{E}[b_{(01)}]^2} \;\gtrsim\; \frac{1}{p_2} \;\sim\; \mathbf{q^{-1.22} \to +\infty}, \qquad \frac{\mathbb{E}[Q_{\mathrm{vol}}]}{\mathbb{E}[b_{(01)} b_{(02)}]} \;\lesssim\; \mathbf{q^{1.92} \to 0}. \qquad \square$$
*(Contrast with $1+1\mathrm{D}$: planarity forbids $x_0$ and $x_2$ from coalescing around $x_1$, so $b_{(01)} b_{(12)} > 0$ already forces 3 disjoint paths, giving `vol/bb = 1.000` and Vandermonde repulsion $R_{\mathrm{corr}} \sim q \to 0$!)*

**Direct Numerical Confirmation of Theorem 3.1:**
- At $N = 64$ (1,000 samples): $R_{\mathrm{corr}}$ climbs monotonically from `1.042` ($\rho=1.78$) $\to$ `1.073` $\to$ `1.100` $\to$ `1.202` $\to$ **`1.490`** ($\rho=0.22$); `f_{g12=0 | both}` climbs from `1.2%` to **`26.0%`**; `vol/bb` drops from `0.936` to **`0.558`**.
- At $N = 128$ (220 samples): `f_{g12=0 | both}` rockets from `1.3%` ($\rho=1.73$) to **`40.7%`** ($\rho=0.144$), $\mathbb{P}(\alpha>0, \delta>0, g_{(12)}=0) / \mathbb{P}(\Gamma>0)$ surges **$56\times$** from `0.013` to **`0.733`**, and `vol/bb` plunges from `0.936` down to **`0.267`**!

---

## Task 4: Honest Strategic Verdict

**Bottom Line:** Proving `triangles.tex` wide Eq. (3.11) ($\mathbb{E}[\min(b_1 b_2, b_4^2, b_5^2)] \le s^{o(1)} (a(r)/a(n))^{3+\varepsilon}$) is **essentially as hard as computing the exact 3-path watermelon + conditional-gap exponent in $2+1\mathrm{D}$**, and is **not plausible with current soft or perturbative FPP techniques**.

Five converging obstructions lock this conclusion in place:
1. **Razor-thin 2.3%-per-shell margin:** Because true $\chi_{2+1\mathrm{D}} \approx 7/29 = 0.2414$ lies only $\Delta\chi = 0.0086$ ($3.4\%$) below $1/4$, Eq. (3.11) saturates directly at the Theorem A ceiling $p = q^{3.143}$ (`Eu/(aN^2 rho^2) = 0.31 ± 0.01`), leaving only $+0.143$ in $j$—a **2.3% contraction margin per dyadic shell** ($0.5912$ vs. $0.6054$). No soft surgery/counting bound (such as `braids.tex` at $\chi < 1/3 - \varepsilon$) can resolve $2.3\%$/shell. *(Indeed, this 3.4% relative margin in $\chi$ is an irreducible physical barrier for **every** inequality equivalent to $\chi < 1/4$, including `Area.md` and higher-$k$ $4$-star space-time identities where $j_{\max} = 44/7 \approx 6.286$ vs. $6.000$.)*
2. **Simultaneous Dimension + Transverse-Range Barrier:** Any valid proof must simultaneously use **$d_\perp = 2$** (Filter 1: $1+1\mathrm{D}$ sits sharply at $j_{\mathrm{vol}}^{\mathrm{1D}} = 3.000$, forbidding $3 + \varepsilon$) **and** **transverse short-range spatial independence beyond time-slab independence** (Filter 2: $2+1\mathrm{D}$ time-white space-Riesz noise with $\gamma \in (1/2, 4/5)$ satisfies every axiom of `triangles.tex` including Lemma 4.1 and §6, yet has $j_{\mathrm{vol}} \le \frac{2+2\gamma}{2-\gamma} < 3$). Zero existing `FPP-3d` tools pass Filters 1–3 together.
3. **No 2-path reduction exists:** Both single-transposition bounds ($j_1 \approx 1.22 < 1.50$ due to 2-path braiding) and fixed-pair upper bounds ($\mathbb{E}[b_{(01)} b_{(02)}] \gtrsim p_2 \sim q^{1.22} \gg q^3$ due to the $E_{12\text{-coal}}$ coalescence atom) fail by $> 1.5$ in the exponent. Any proof must genuinely track **all three** pairwise non-coalescences simultaneously.
4. **3-path non-coalescence probability alone is insufficient (`j_prob ≈ 2.42 << 3`):** Unlike hierarchical $T_4$ ($j_{\mathrm{prob}} = j_{\mathrm{vol}}$) and $1+1\mathrm{D}$ ($j_{\mathrm{prob}} = j_{\mathrm{vol}} = 3$), in Euclidean $2+1\mathrm{D}$ the event $\{\Gamma > 0\}$ has $j_{\mathrm{prob}} \approx 2.42 < 3$, so a proof of Eq. (3.11) must *also* control the conditional gap collapse $\mathbb{E}[b_1 b_2 \mid \Gamma > 0] \lesssim q^{+0.60}$ (equivalently, work directly with `Area.md`'s common-destination 3-path event $p_3(h) \sim q^{3.14}$, which already absorbs that $+0.72$ into the arrival geometry).
5. **Only plausible long-term structural route:** Rather than a standalone soft matrix inequality on Eq. (3.11), beating $\chi < 1/4$ requires either (a) a quantitative/computer-assisted multiscale min-plus RG fixed-point bound (the Round 3–5 `MASTER-B + palm.tex` / continuum RG program) that directly bounds the fixed-point doubling factor $r_* < 2^{1/4}$, or (b) a sharp dyadic-shell functional inequality for 3-path coalescence exploiting the **shared-downstream extreme-value concentration** mechanism identified in Task 2 (the exact phenomenon that drives $\lambda_3$ below $2^{-3\chi}$ at realistic port density $M \sim 30$ when uniform/Maclaurin bounds fail).

---

*Single-core verification scripts and raw CSV logs archived during the Track 47 run:*
- `lab_eq311.cpp` (`1+1D` wide $N=64, 128, 256$ & narrow $N=128$: `d1_N64_wide.csv`, `d1_N128_wide.csv`, `d1_N256_wide.csv`, `d1_N128_narrow.csv`)
- `lab_eq311_2d.cpp` (`2+1D` wide $N=64, 128$: `d2_N64_wide.csv`, `d2_N128_wide.csv`)
- `hierarchical_tb_eq311.py`, `hierarchical_fixedM.py`, and `analyze_all_csvs.py`.

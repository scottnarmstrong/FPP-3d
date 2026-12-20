# Track 300: Mixed-Law Singularity Stability (`Track 282 Thm 3`), Exact Gaussian/Wavelet Trichotomy, and the Spatial-Interface Super-Highway (`Track 292 Thm 5`) Against Heteroclinic Escape

## 0. Executive Verdict

**Verdict: $\kappa_- = \kappa_+$ in 3D FPP is NOT proved.** Neither local singularity stability of the conditional midpoint measure $\mu_P^{(D, E)}$ (`Track 282 Thm 3`) nor the spatial-interface super-highway $\mathcal{I}_\tau(D, E)$ / $M_{D|E}$ (`Track 292 Thm 5`) closes $\kappa_- = \kappa_+$ against heteroclinic escape $E_j \to D$ with crossover scale $h_*(j) \downarrow 0$.

Instead, auditing and attacking both throats rigorously exposes a **sharp dual semi-continuity obstruction** — and produces five concrete theorems together with live single-core verification in 1D, 2D, and 1+1D directed FPP:

1. **Full Audit & Sharpening of `Track 282 Thm 3` (Theorem 1 & Proposition 2):**
   - Every hypothesis, inequality, and direction of `Track 282 Thm 3` is **100% verified with zero sign/direction swap**: $\liminf_{h\downarrow 0} \frac{J_h(D, E)}{h\, q_D(h)^3} < \infty \implies \mu_P^{(D, E)} \ll \mathrm{Leb}_2$ for a.e. $(s, u, P)$ unconditionally (we also close two minor measurability details via the Tube Lemma and the measurable Lebesgue decomposition).
   - Combining `Track 282 Thm 3` with `Track 177 Thm 11.1` (audited in `Track 207`) immediately yields an **unconditional dichotomy**: whenever $\limsup_{r \downarrow 0} Q_D(r)/Q_E(r) > 0$, $\mu_P^{(D, E)} \perp \mathrm{Leb}_2$ a.s. and hence $\lim_{h \downarrow 0} \frac{J_h(D, E)}{h\, q_D(h)^3} = +\infty$. Thus `Track 268` Eq. (4) can fail *only* if $Q_D(r)/Q_E(r) \to 0$.
   - On the diagonal $E = D$, unifying `Track 177 Thms 10.1 & 11.1`, `Track 223 Thms 27 & 31`, `Track 260 Thm 2`, and a **new local-redraw entropy-drop proof** (Proposition 2) pins down the full multifractal profile of $\mu_P^{(D, D)}$: purely singular continuous, exact annealed correlation dimension $D_2^{\mathrm{ann}} = 2 - 3\alpha = \frac{2 - 4\kappa}{1 + \kappa} \in (1/2, 2)$ (removing `Track 282`'s conditioning caveat), uniform annealed Shannon bound $\overline{D}_1^{\mathrm{ann}}(\mu_P^{(D, D)}) \le 2 - \varepsilon_0 < 2$, and quenched mean local dimension strictly inside $(1, 2)$ for a.e. $P$:
     $$1 + \gamma \;\le\; \int_{\mathbb{R}^2} \underline{\dim}_{\mathrm{loc}}\big(\mu_P^{(D, D)}, y\big)\, d\mu_P^{(D, D)}(y) \;<\; 2 \qquad \text{for a.e. } P.$$
2. **Provable Failure of Singularity Semi-Continuity & Complete Gaussian/Wavelet Trichotomy (Theorem 3):**
   - Neither singularity ($\mu_P^{(D, E)} \perp \mathrm{Leb}_2$) nor $D_2(\mu_P^{(D, E)}) < 2$ is stable under weak convergence $E_j \to D$. The $L^2$-density energy $\mathcal{E}(D, E) = \mathbb{E}_P\int (d\mu_P^{(D, E)}/dx)^2\, dx = \sup_{r > 0} \mathbb{E}_P\|\mu_P^{(D, E)} * g_r\|_2^2$ is **lower semi-continuous** on $\mathcal{R}^2$, so $\mathcal{E}(D, E_j) \to +\infty = \mathcal{E}(D, D)$ is completely compatible with $\mathcal{E}(D, E_j) < \infty$ ($\mu_P^{(D, E_j)} \ll \mathrm{Leb}_2$) for every $j$. Furthermore, $D_2(D, E)$ is **neither** upper nor lower semi-continuous at $E = D$ ($D_2 = 2$ from the rougher side, $D_2 = 0$ from the smoother side, $D_2 \in (0, 2)$ on the diagonal).
   - We prove **from scratch** (via an exact compactly supported Cameron–Martin bump decomposition and orthogonal sum/difference decoupling) the complete trichotomy for $P = \frac{|x|^2}{2} + B_H$, $G = \frac{|x|^2}{2} + B_{H'}$ ($0 < H, H' < 1$, all $d \ge 1$), covering **both** 1D/2D fractional Brownian motion and `Track 281`'s 2D compactly supported multiscale wavelet fields:
     - $H' < H \implies \mu_P^{(H, H')} \ll \mathrm{Leb}_d$ a.s. with a **bounded Hölder continuous density** ($D_2 = d$);
     - $H' = H \implies \mu_P^{(H, H)} \perp \mathrm{Leb}_d$ a.s., **purely singular continuous** (exact $D_2 = 1/2$ for 1D BM);
     - $H' > H \implies \mu_P^{(H, H')}$ is **purely atomic** on $\mathcal{M}(P)$ ($D_2 = 0$).
   - Along both $H_j \uparrow H$ and crossover wavelets $B_{H \to H'; k_j} \to B_H$ (as well as in `Osc-Riesz` and `Osc-Pareto`), $\mu_P^{(D, E_j)} \ll \mathrm{Leb}_d$ for every $j$ while $\mu_P^{(D, D)} \perp \mathrm{Leb}_d$, with $\mathbb{E}\int p_j^2 \asymp r_j^{D_2 - d} \to \infty$ (verified live in 1D and 2D).
3. **Instantaneous $O(1)$-Scale Macroscopic Explosion of $M_{D|E}$ — and Why $h_*(j) \downarrow 0$ Still Defeats It (Theorem 4):**
   - Unlike every time-sequential observable (`Track 268` $J_h$, `Track 282` $v_{D, E}$, `Track 292` $\Pi_r, \Delta$, and fixed-$\tau$ $\mathcal{I}_\tau$), the **continuum macroscopic hybrid metric** $M_{D|E}$ at unit time $T = 1$ *does* exhibit an instantaneous $O(1)$-scale macroscopic collapse whenever $q_E(h_*)/q_D(h_*)$ (or its reciprocal) exceeds the uniform threshold $C_{\mathrm{crit}}^* = 2 C_1 / e_- < \infty$ at **any single small scale** $h_* \in (0, 1)$:
     $$\mathbb{E}\big[(M_{D|E})_{0, 1}(0, 0)\big] \;\le\; -\frac{e_-}{2}\,\frac{\max(q_D(h_*), q_E(h_*))}{h_*} \;\le\; -c\, h_*^{-(1 - \rho)} \;\xrightarrow{h_* \downarrow 0}\; -\infty.$$
     Along any heteroclinic escape sequence $E_j \to D$ ($k^*(E_j) < k_*(D)$), **$(M_{D|E_j})_{0, 1}(0, 0) = -\infty$ a.s. for every $j \ge 1$** (in fact $(M_{D|E_j})_{s, t}(x, y) \equiv -\infty$ a.s. for all $s < t, x, y$), while on the diagonal under `(A3)`, $(M_{D|D})_{0, 1}(0, 0)$ is a.s. finite with mean $\mu_D(1) \ge c_* > 0$ (we also close the $\varepsilon \downarrow 0$ half-space gluing proof of `Track 292 Thm 5(1)` via finite crossing count $m$ and monotone convergence).
   - **Why this still does not contradict $E_j \to D$:** For every fixed crossing count $N$, $\mathcal{M}_1^{(N)}(D, E) := \mathbb{E}[(M_{D|E}^{(N)})_{0, 1}(0, 0)]$ is continuous on $\mathcal{R}^2$ (so $\mathcal{M}_1^{(N)}(D, E_j) \to \mathcal{M}_1^{(N)}(D, D) \ge \mu_D(1) > 0$ as $j \to \infty$), while $\mathcal{M}_1(D, E) = \inf_{N \ge 1} \mathcal{M}_1^{(N)}(D, E)$ is **upper semi-continuous**. Jumping downward from $+\mu_D(1)$ to $-\infty$ along $E_j \to D$ satisfies $\limsup_j \mathcal{M}_1(D, E_j) \le \mathcal{M}_1(D, D)$ with zero contradiction — and **actually occurs** in `Osc-Pareto`($7.5, 8.5$) (whose continuum cost continuity and `(A1)`–`(A4)` properties we verify explicitly, dropping only `(A6)`). Moreover, even when $\kappa_- = \kappa_+$, a constant amplitude rescale $E = R_C D$ ($C > C_{\mathrm{crit}}^{\mathrm{hyb}}(D)$) already forces $(M_{D|R_C D})_{0, 1}(0, 0) = -\infty$ a.s.
4. **Bonus Exact Dichotomy for Diagonal `Riesz-Drift`($\gamma$) Interfaces (Theorem 5):**
   - For any exact-scaling `Riesz-Drift`($\gamma$) ($\gamma \in (0, d_\perp)$), Sudakov–Fernique comparison + exact scale invariance + subadditivity prove the sharp dichotomy $m_{\mathrm{hyb}}(\gamma) := \mathbb{E}[(M_{D_\gamma|D_\gamma})_{0, 1}(0, 0)] \in (0, \mu_{D_\gamma}(1)) \cup \{-\infty\}$. Live 1+1D simulations show that the unrestricted diagonal hybrid $M_{D_\gamma|D_\gamma}(0, T)$ flips to a strictly negative linear super-highway ($m_{\mathrm{hyb}}(\gamma) = -\infty$) across the entire long-range regime tested ($\gamma = 0.05, 0.15, 0.35, 0.70$, even where single-step $\mathcal{I}_\tau > 0$!), reverting to positive only at integrable $\gamma = 1.20 > 1$.

---

## 1. Line-by-Line Verification of `Track 282 Thm 3` and Exact Diagonal Structure of $\mu_P^{(D, E)}$

### 1.1 Audit of `Track 282 Thm 3` (direction, hypotheses, and measurability polish)

Recall the setup of `Track 268` and `Track 282`: fix $I = [a, 2]$ ($a \in (0, 1/10)$ sufficiently small), $(D, E) \in \mathcal{R}^2$, $(s, u) \in I^2$, and independent layers $P(x) = D_{0, s}(0, x)$, $L(x, y) = D_{s, s+h}(x, y)$, $G(y) = E_{0, u}(y, 0)$. Set
$$Z_0 = \min_y\big(P(y) + G(y)\big), \qquad Y = \arg\min_y\big(P(y) + G(y)\big), \qquad Z = \min_{x, y}\big(P(x) + L(x, y) + G(y)\big),$$
$$F(P, L) = \mathbb{E}_G[Z(P, L, G)], \qquad J_h(D, E) = \int_{I^2} \mathbb{E}_P\big[\mathbb{V}_L F(P, L)\big]\, ds\, du,$$
and define the conditional midpoint measure $\mu_P^{(s, u)}(A) := \mathbb{P}_G(Y(P, G) \in A \mid P)$.

**Theorem 1 (Verified `Track 282 Thm 3` + Unconditional `Track 177` Unification).** *Under the directed-limit inputs of `Track 268`, for every pair $(D, E) \in \mathcal{R}^2$:*
1. *(Zero sign/direction swap — unconditional):*
   $$\Lambda := \liminf_{h \downarrow 0} \frac{J_h(D, E)}{h\, q_D(h)^3} < \infty \quad \Longrightarrow \quad \mu_P^{(s, u)} \ll \mathrm{Leb}_2 \quad \text{for Lebesgue-a.e. } (s, u) \in I^2 \text{ and } \mathbb{P}_P\text{-a.e. } P.$$
2. *(Consequence of `Track 177 Thm 11.1`):* Whenever $D$ is competitive with $E$ along any subsequence of small scales,
   $$\limsup_{r \downarrow 0} \frac{Q_D(r)}{Q_E(r)} > 0 \quad \Longrightarrow \quad \mu_P^{(s, u)} \perp \mathrm{Leb}_2 \text{ a.s.} \quad \Longrightarrow \quad \lim_{h \downarrow 0} \frac{J_h(D, E)}{h\, q_D(h)^3} = +\infty.$$
   *In particular, `Track 268` Eq. (4) can fail only if $\lim_{r \downarrow 0} Q_D(r)/Q_E(r) = 0$.*

*Verification and proof audit.*
- **Direction check across all three regimes:**
  - $D = S$ (smoother), $E = R$ (rougher): $J_h(S, R) \asymp h\, q_S(h)^3$ (`Track 268` Eq. (2)), so $\Lambda < \infty$; simultaneously, `Track 177 Thm 12.1` proves $\mu_P^{(S, R)}$ has a bounded Hölder continuous density, hence $\mu_P^{(S, R)} \ll \mathrm{Leb}_2$ a.s.
  - $D = E$ (diagonal): $J_h(D, D) \asymp h \implies J_h/(h q_D^3) \asymp q_D(h)^{-3} \to +\infty$, matching $\mu_P^{(D, D)} \perp \mathrm{Leb}_2$ a.s. (`Track 177 Thm 11.1`).
  - $D = R$ (rougher), $E = S$ (smoother): $J_h(R, S) \ge c q_R(h)^2 \implies J_h/(h q_R^3) \ge c w_R(h)^{-2} \to +\infty$, matching pure atomicity of $\mu_P^{(R, S)}$ on $\mathcal{M}(P)$ (`Track 268` Contact Set Lemma / `Track 177 Thm 6.3`).
  There is **zero** sign or direction inversion.
- **Step-by-step audit of `Track 282`'s proof (lines 239–254):**
  1. *Mean-bias bound:* With $b_h = Z_0 - \mathbb{E}_L[Z]$, testing $x = y = Y$ (which is independent of $L$) yields $\mathbb{E}_L[Z] \le Z_0 + \mathbb{E}_L[L(Y, Y)] = Z_0 + \mu_D(h) \le Z_0 + C q_D(h)$, so $(b_h)_- \le C q_D(h)$ pointwise. Meanwhile $\int_{I^2} \mathbb{E}[b_h]\, ds\, du = \int_{I^2}(m(s, u) - m(s+h, u))\, ds\, du = O(h)$ by boundedness of $m(s, u)$ on $[a, 2+h] \times [a, 2]$. Since $h \ll q_D(h)$ ($\rho < 1/3 < 1$), $\int_{I^2} \mathbb{E}[(b_h)_+]\, ds\, du \le C' q_D(h)$ with $C'$ independent of $M$ and $h$, so Markov gives $\int_{I^2}\mathbb{P}(b_h > M q_D(h)/2)\, ds\, du \le 2C'/M$. Airtight.
  2. *FKG variance lower bound (`Track 268` Eq. (13)):* On the tiling $\{Q_i^{(k)}\}$ of side $w_k = w_D(h_k)$, $A_i = \{\sup_{y \in \overline{Q}_i^{(k)}} L(y, y) \le -M q_k\}$ is decreasing in $L$ with $\mathbb{P}(A_i) \ge p_M > 0$ uniformly over $\mathcal{R}$; $V_i = \mathbb{P}(A_i) - \mathbf{1}_{A_i}$ is increasing, so FKG gives $\mathbb{E}_L[Z V_i] \ge 0$ always, and on $\mathcal{G}_{h_k, M} \cap \{Y \in Q_i^{(k)}\}$ we have $\mathbb{E}_L[Z V_i] = \mathbb{E}_L[(\mathbb{E}_L Z - Z)\mathbf{1}_{A_i}] \ge p_M (M q_k - b_{h_k}) \ge p_M M q_k / 2$. Confining $A_i$ to radius $k/4$ in layer units has symmetric difference $O_N(k^{-N})$ by quadratic kinetic barrier vs. logarithmic correction bounds, yielding `Track 268` Eq. (12) $\mathbb{E}_L[(\sum_i c_i V_i)^2] \le C_M \sum_i c_i^2$. Pairing $F(P, L)$ with $\sum_i \mu_{P, h_k, M}(Q_i^{(k)}) V_i$ and applying Cauchy–Schwarz yields
     $$\int_{I^2} \mathbb{E}_P\left[\frac{1}{w_k^2}\sum_i \mu_{P, h_k, M}(Q_i^{(k)})^2\right] ds\, du \;\le\; \frac{1}{c_M}\,\frac{J_{h_k}(D, E)}{h_k q_k^3} \;\le\; \frac{\Lambda + 1}{c_M}.$$
     Airtight.
  3. *Two minor measurability polishes closed:* On the Polish product $\Omega \times \mathbb{R}^2$ ($\Omega = I^2 \times C(\mathbb{R}^2)$, $d\omega = ds\,du\,d\mathbb{P}_P$), for an open $U \subset \Omega \times B_M(0)$ containing $E \cap (\Omega \times B_M(0))$ with $\lambda(U) < \varepsilon$, define $U_\omega^{(k)}$ as the union of all half-open $w_k$-squares $Q_i^{(k)}$ whose **closure** $\overline{Q}_i^{(k)}$ is contained in $U_\omega$. By compactness of $\overline{Q}_i^{(k)}$ and the Tube Lemma, $\{\omega : \overline{Q}_i^{(k)} \subset U_\omega\}$ is open in $\Omega$, making $U^{(k)}$ explicitly Borel measurable while retaining $\mathbf{1}_{U_\omega^{(k)}} \to \mathbf{1}_{U_\omega}$ pointwise. Cauchy–Schwarz + Fatou gives $\nu(E \cap (\Omega \times B_M(0))) \le (\varepsilon(\Lambda+1)/c_M)^{1/2} + 2C'/M$; sending $\varepsilon \downarrow 0$ at fixed $M$ (fixing $c_M$) and then $M \to \infty$ gives $\nu \ll \lambda$. Finally, to pass from $\nu \ll \lambda$ to a.e. $\mu_\omega \ll \mathrm{Leb}_2$, apply the measurable Lebesgue decomposition: $f(\omega, y) := \limsup_{r \downarrow 0} \mu_\omega(B_r(y))/(\pi r^2)$ is jointly Borel measurable, and $E_{\mathrm{sing}} := \{(\omega, y) : f(\omega, y) = +\infty\}$ satisfies $\mathrm{Leb}_2((E_{\mathrm{sing}})_\omega) = 0$ and $\mu_\omega^{\mathrm{sing}}(\mathbb{R}^2 \setminus (E_{\mathrm{sing}})_\omega) = 0$ for every $\omega$; hence $\lambda(E_{\mathrm{sing}}) = 0 \implies \nu(E_{\mathrm{sing}}) = 0 \implies \mu_\omega^{\mathrm{sing}} = 0$ for $\omega$-a.e. $\omega$.
- **Part 2:** `Track 177 Thm 11.1` (which explicitly covers finite-duration columns $D_{0, s}, E_{0, u}$ as well as stationary heights; verified in `Track 207` §B.3) proves that $\limsup_{i \to \infty} a_i^U / a_i^V > 0$ implies $\mu_U \perp \mathrm{Leb}_2$ a.s. Combining with Part 1 (applied along every subsequence $h_k \downarrow 0$) forces $\lim_{h \downarrow 0} J_h(D, E)/(h q_D(h)^3) = +\infty$. $\square$

---

### 1.2 Complete Multifractal Dimension Profile of $\mu_P^{(D, D)}$ on the Diagonal

Note that `Track 282` (line 273) flagged a conditioning caveat when attempting to deduce exact diagonal minimizer collision from near-minimizer overlap. That caveat is already unconditionally resolved by `Track 177 Thm 10.1` (audited in `Track 207`). Combining `Track 177`, `Track 223`, `Track 260`, and a new local-redraw entropy bound yields the complete diagonal picture:

**Proposition 2 (Exact Dimension Window of $\mu_P^{(D, D)}$ on $\mathcal{R}$).** *For every $D \in \mathcal{R}$ and $(s, u) \in I^2$, let $\mu_P = \mu_P^{(s, u)}$ be the diagonal conditional midpoint law and $\mathcal{D}_n$ the planar dyadic grid of side $r_n = 2^{-n}$. Then:*
1. *(Pure singular continuity — `Track 177 Thm 11.1`):* $\mu_P \perp \mathrm{Leb}_2$ and $\mu_P$ is purely non-atomic a.s.
2. *(Exact annealed correlation dimension — `Track 177 Thm 10.1`):* $M_2(n) := \mathbb{E}_P\sum_{Q \in \mathcal{D}_n} \mu_P(Q)^2 \asymp r_n^2 / Q_D(r_n)^3$. When $D$ has small-time exponent $\kappa \in (0, 1/3)$ ($\alpha = \frac{2\kappa}{1+\kappa} \in (0, 1/2)$),
   $$D_2^{\mathrm{ann}}(\mu_P) = 2 - 3\alpha = \frac{2 - 4\kappa}{1 + \kappa} \in \left(\frac{1}{2},\, 2\right).$$
3. *(Strict multifractality & lower local dimension $> 1$ — `Track 223 Thms 27 & 31`, `Track 260 Thm 2`):* There exist universal $\gamma, t_*, c > 0$ such that $M_{1+t}(n) \le C 2^{-nt(1+\gamma)}$ ($0 < t \le t_*$), $M_{m+u}(n) \le C 2^{-cn}\sqrt{M_m(n) M_{m+2u}(n)}$ ($m \ge 1, u > 0$), and $\underline{\dim}_{\mathrm{loc}}(\mu_P, Y) \ge 1 + \gamma > 1$ a.s.
4. *(New: Strict upper bound $< 2$ on annealed Shannon dimension and quenched mean local dimension):* There exists a universal $\varepsilon_0 > 0$ (depending only on $\mathcal{R}$) such that for every $D \in \mathcal{R}$,
   $$\overline{D}_1^{\mathrm{ann}}(\mu_P) := \limsup_{n \to \infty} \frac{\mathbb{E}[-\log_2 \mu_P(Q_n(Y))]}{n} \;\le\; 2 - \varepsilon_0 \;<\; 2,$$
   and moreover for $\mathbb{P}_P$-a.e. $P$,
   $$1 + \gamma \;\le\; \int_{\mathbb{R}^2} \underline{\dim}_{\mathrm{loc}}(\mu_P, y)\, d\mu_P(y) \;<\; 2.$$

*Proof of Part 4 (via local conditional redraw and `Track 177 §15.3`).*
Let $H_n := \mathbb{E}[-\log_2 \mu_P(Q_n(Y))]$ and let $Q_1, Q_2, Q_3, Q_4$ denote the four dyadic children of any square $Q \in \mathcal{D}_n$ of side $r_n = 2^{-n}$, with $z_1$ the center of $Q_1$ (note $\mathrm{dist}(z_1, Q_1^c) = r_n/4$). For any $P$-measurable event $E$,
$$\mathbb{E}\Big[\mathbf{1}_{P \in E}\big(-\log_2 \mu_P(Q_{n+1}(Y)) + \log_2 \mu_P(Q_n(Y))\big)\Big] = 2\,\mathbb{P}(E) - \mathbb{E}\Big[\mathbf{1}_{P \in E}\,\mathrm{KL}_2\big(\mu_P(\cdot \mid Q_n(Y)) \;\Vert\; \mathrm{Unif}_4\big)\Big],$$
where $\mathrm{KL}_2(\pi \Vert \mathrm{Unif}_4) \ge c_1 > 0$ whenever $\pi(Q_1) \ge 3/4$.

Fix a large constant $M_0$ in $r_n$-units (cost scale $Q_D(r_n)$) and then choose a small fixed ratio $\delta > 0$ (independently of $n$ and $D \in \mathcal{R}$), setting slab duration $l_n := \delta t_{r_n}$ (where $w_D(t_{r_n}) = r_n$, so $q_D(l_n) \asymp \delta^{\kappa} Q_D(r_n)$ and $w_D(l_n) \ll r_n$). For each deterministic $Q \in \mathcal{D}_n$, set $K_2(Q) := [0, l_n] \times B(z_1, r_n/8)$ (measuring depth backwards from the cut inside $P$), and define $P^{(Q)}$ by taking a **conditional redraw** of $P$ given the avoided actions outside $K_2(Q)$ and all layers at depth $\ge l_n$ (the exact local redraw of `Delta §2` and `Track 177 §10.1` line 534). Then $P^{(Q)} \stackrel{d}{=} P$ for each fixed $Q \in \mathcal{D}_n$.

Work on the good old event $F_{\mathrm{old}}(Q)$ (capturing $\ge 3/4$ of the total weight $\sum_Q \mathbb{E}[W_Q(P)] = 1$, where $W_Q(P) := \mu_P(Q)$) that: (i) on a subset of $G$ carrying at least $9/10$ of $\mu_P(\cdot \mid Q)$, both $|G(z_1) - G(Y)| \le C_0 Q_D(r_n)$ and $(P + G)(z_1) - (P + G)(Y) \le 2 C_0 Q_D(r_n)$ (`Track 177 Thm 5.1` Eq. (10)); (ii) the depth-$l_n$ profile $P^{\mathrm{cont}}$ satisfies $P^{\mathrm{cont}}(z_1) - P(z_1) \le C_0 Q_D(r_n)$ (`Track 268` Eq. (7)); (iii) no minimizing path in $P$ to $x \in Q \setminus Q_1$ enters $K_2(Q)$ (failure $O(e^{-c/\delta})$); and (iv) every path in the unchanged exterior outside $K_2(Q)$ crossing the annulus $B(z_1, r_n/4) \setminus B(z_1, r_n/8)$ in time $\le l_n$ pays action at least $\frac{c_2}{\delta} Q_D(r_n)$ (since $\mathrm{dist}(Q_1^c, K_2(Q)) = r_n/8$ gives kinetic cost $\frac{(r_n/8)^2}{2 \delta t_{r_n}} = \frac{1}{128\delta} Q_D(r_n)$).

Choose $M_0 := 10 C_0$ **first** (independent of $\delta$), and then choose $\delta > 0$ small enough that $\frac{c_2}{\delta} > 10 M_0$. Inside the separated cylinder $K_1(Q) := [0, l_n] \times \overline{B}(z_1, r_n/16)$ (independent of the avoided actions outside $K_2(Q)$ by `(A3)`), apply the prescribed-minimum construction of `Pairs §4` / `Track 177 §15.3` (lines 1118–1124, with target cost $-2 M_0 Q_D(r_n)$ at $z_1$ and lower-bound correction control $-3 M_0 Q_D(r_n)$ inside $K_2(Q)$): this fresh event $E_{\mathrm{fast}}(Q)$ has conditional probability $\ge p_0 > 0$ uniformly in $Q, n, D \in \mathcal{R}$. On $F_{\mathrm{old}}(Q) \cap E_{\mathrm{fast}}(Q)$:
- $(P^{(Q)} + G)(z_1) \le (P + G)(Y) - M_0 Q_D(r_n)$ for all good $G$ (at least $9/10$ of $W_Q(P)$);
- for every $x \notin Q_1$, any path in $P^{(Q)}$ either avoids $K_2(Q)$ (so $P^{(Q)}(x) \ge P(x)$) or crosses the exterior annulus $B(z_1, r_n/4) \setminus B(z_1, r_n/8)$ at cost $\ge \frac{c_2}{\delta} Q_D(r_n) - 3 M_0 Q_D(r_n) > 7 M_0 Q_D(r_n)$.
Hence every good $G$ that minimized $P + G$ in $Q$ now minimizes $P^{(Q)} + G$ in $Q_1 \subset Q$, while no $G$ can switch into $Q_2 \cup Q_3 \cup Q_4$, giving both $W_Q(P^{(Q)}) \ge \frac{9}{10} W_Q(P)$ and $\mu_{P^{(Q)}}(Q_1 \mid Q) \ge \frac{3}{4}$.

Now fix any $P$-measurable event $E$ with $\mathbb{P}(E) > 0$. By the uniform stretched-exponential tails of `Track 177` Eq. (10) and `Track 268` Eq. (7), we may choose $C_0 = C_0(\mathbb{P}(E))$ (uniform in $n$ and $D \in \mathcal{R}$) large enough that $\sum_Q \mathbb{E}[W_Q(P)\mathbf{1}_{F_{\mathrm{old}}(Q)^c}] \le \frac{1}{4}\mathbb{P}(E)$ for every $n \ge 1$; this fixes $M_0$, $\delta$, and $p_0 = p_0(\mathbb{P}(E)) > 0$ independently of $n$. Next approximate $\mathbf{1}_E(P)$ in $L^1$ by $f_d(P_{\ge d}) \in [0, 1]$ depending only on layers at depth $\ge d$, choosing $d > 0$ small enough that $\|\mathbf{1}_E - f_d\|_{L^1} \le \frac{p_0}{10}\mathbb{P}(E)$. For all $n$ large enough that $l_n < d$, $f_d(P^{(Q)}_{\ge d}) = f_d(P_{\ge d})$ identically for every $Q \in \mathcal{D}_n$. Putting $R_Q(P) := \mathbf{1}_{\{\mu_P(Q_1 \mid Q) \ge 3/4\}}$, exact marginal equality $P^{(Q)} \stackrel{d}{=} P$ and $\sum_Q W_Q(P) = 1$ give
$$\begin{aligned}
\mathbb{P}\big(P \in E,\; \mu_P(Q_1 \mid Q_n(Y)) \ge 3/4\big)
&= \sum_{Q \in \mathcal{D}_n} \mathbb{E}\big[\mathbf{1}_{P^{(Q)} \in E}\, W_Q(P^{(Q)}) R_Q(P^{(Q)})\big] \\
&\ge \sum_{Q \in \mathcal{D}_n} \mathbb{E}\big[f_d(P_{\ge d})\, W_Q(P^{(Q)}) R_Q(P^{(Q)})\big] - \|\mathbf{1}_E - f_d\|_{L^1} \\
&\ge \frac{9 p_0}{10} \sum_{Q \in \mathcal{D}_n} \mathbb{E}\big[f_d(P_{\ge d})\, W_Q(P)\mathbf{1}_{F_{\mathrm{old}}(Q)}\big] - \|\mathbf{1}_E - f_d\|_{L^1} \\
&\ge \frac{9 p_0}{10}\Big(\mathbb{P}(E) - \|\mathbf{1}_E - f_d\|_{L^1} - \frac{1}{4}\mathbb{P}(E)\Big) - \|\mathbf{1}_E - f_d\|_{L^1} \;\ge\; \frac{p_0}{2}\,\mathbb{P}(E).
\end{aligned}$$
Taking $E = \Omega$ ($f_d \equiv 1$, universal $C_0, p_0 > 0$) and summing the entropy drop over $n = 1, \dots, N$ immediately gives $\overline{D}_1^{\mathrm{ann}}(\mu_P) \le 2 - \varepsilon_0 < 2$ with universal $\varepsilon_0 = c_1 p_0(1)/2 > 0$. For an arbitrary $P$-measurable event $E$ with $\mathbb{P}(E) > 0$, summing over $n$ and applying Fatou's lemma gives
$$\mathbb{E}\left[\mathbf{1}_{P \in E} \int_{\mathbb{R}^2} \underline{\dim}_{\mathrm{loc}}(\mu_P, y)\, d\mu_P(y)\right] \;\le\; \liminf_{N \to \infty} \frac{1}{N} \mathbb{E}\big[\mathbf{1}_{P \in E}(-\log_2 \mu_P(Q_N(Y)))\big] \;\le\; \left(2 - \frac{c_1 p_0(\mathbb{P}(E))}{2}\right)\mathbb{P}(E) \;<\; 2\,\mathbb{P}(E).$$
Since $\underline{\dim}_{\mathrm{loc}}(\mu_P, y) \le 2$ for $\mu_P$-a.e. $y$ (for any finite Borel measure on $\mathbb{R}^2$), testing $E := \{P : \int \underline{\dim}_{\mathrm{loc}}(\mu_P, y)\, d\mu_P(y) = 2\}$ forces $\mathbb{P}(E) = 0$, proving $\int \underline{\dim}_{\mathrm{loc}}(\mu_P, y)\, d\mu_P(y) < 2$ for $\mathbb{P}_P$-a.e. $P$. $\square$

---

## 2. Provable Failure of Singularity Semi-Continuity & Complete Gaussian/Wavelet Trichotomy

### 2.1 Why Semi-Continuity of Singularity (or of $D_2 < 2$) Cannot Hold Topologically

For any pair $(D, E) \in \mathcal{R}^2$, let $g_r(x) = \frac{1}{2\pi r^2} e^{-|x|^2/(2r^2)}$ be the planar Gaussian mollifier. By Plancherel's theorem,
$$E_r(D, E) := \mathbb{E}_P\big\|\mu_P^{(D, E)} * g_r\big\|_{L^2(\mathbb{R}^2)}^2 = \frac{1}{(2\pi)^2}\int_{\mathbb{R}^2} \mathbb{E}_P\big|\widehat{\mu_P^{(D, E)}}(\xi)\big|^2 e^{-r^2 |\xi|^2}\, d\xi$$
is strictly non-increasing in $r > 0$ and continuous in $(D, E) \in \mathcal{R}^2$ for each fixed $r > 0$. Therefore, the expected $L^2$-density energy
$$\mathcal{E}(D, E) := \mathbb{E}_P \int_{\mathbb{R}^2} \left(\frac{d\mu_P^{(D, E)}}{dx}\right)^2 dx \;=\; \sup_{r > 0} E_r(D, E) \;\in\; (0, +\infty]$$
(with $\mathcal{E}(D, E) = +\infty$ whenever $\mu_P^{(D, E)}$ fails to have an $L^2(\mathbb{P}_P \otimes \mathrm{Leb}_2)$ density, in particular whenever $\mu_P^{(D, E)} \perp \mathrm{Leb}_2$) is **lower semi-continuous** on $\mathcal{R}^2$ — never upper semi-continuous!

Consequently, along any sequence $E_j \to D$:
- Lower semi-continuity yields ONLY $\liminf_{j \to \infty} \mathcal{E}(D, E_j) \ge \mathcal{E}(D, D) = +\infty$, which is **fully satisfied** by finite smooth densities $\mu_P^{(D, E_j)} \ll \mathrm{Leb}_2$ whose $L^2$-energies diverge as $\mathcal{E}(D, E_j) \asymp q_D(h_*(j))^{-3} \to +\infty$!
- The correlation dimension $D_2(D, E) = \liminf_{r \downarrow 0} \frac{\log \mathbb{P}(|Y - Y'| \le r)}{\log r}$ is **neither upper nor lower semi-continuous** at $E = D$:
  - Approaching from rougher laws ($k^*(E_j) < k_*(D)$): $D_2(D, E_j) = 2 > D_2(D, D) = 2 - 3\alpha_D$ (fails upper semi-continuity).
  - Approaching from smoother laws ($k_*(E_j) > k^*(D)$): $D_2(D, E_j) = 0 < D_2(D, D) = 2 - 3\alpha_D$ (fails lower semi-continuity).

### 2.2 Rigorous Complete Trichotomy for Mixed 1D/2D fBM and `Track 281` Wavelet Fields

We now test this explicitly and **prove from first principles** the complete absolute-continuity / singularity trichotomy for both fractional Brownian fields and `Track 281`'s compactly supported multiscale wavelet fields.

Let $d \ge 1$ and $H, H' \in (0, 1)$. Consider two independent centered Gaussian fields $B_H, B_{H'}$ on $\mathbb{R}^d$, either:
- **(Model A: $d$-dimensional fractional Brownian field)** $\mathbb{E}[(B_H(x) - B_H(y))^2] = |x - y|^{2H}$, $B_H(0) = 0$, spectral density $|\xi|^{-d - 2H}$; or
- **(Model B: `Track 281` stationary compactly supported multiscale wavelet field)**
  $$B_H(x) = \sum_{k=0}^\infty 2^{-k H} \sum_{m \in \mathbb{Z}^d} \xi_{k, m}\, \psi\big(2^k x - m - U_k\big),$$
  where $\xi_{k, m} \stackrel{\text{i.i.d.}}{\sim} \mathcal{N}(0, 1)$, $U_k \stackrel{\text{i.i.d.}}{\sim} \mathrm{Unif}([0, 1]^d)$ independently (making $B_H$ strictly stationary in $\mathbb{R}^d$; live tests below also verify the unshifted lattice case $U_k \equiv 0$), and $\psi \in C_c^\infty(B_1(0))$ satisfies $0 \le \psi \le 1$ with $\psi \equiv 1$ on $B_{1/2}(0)$ (for Model B we may equally take $B_H(x) = \sum_{k=0}^\infty$ on $\mathbb{R}^d$ with $\frac{|x|^2}{2}$ confinement).

Set $P(x) = \frac{|x|^2}{2} + B_H(x)$, $G(x) = \frac{|x|^2}{2} + B_{H'}(x)$, $Y = \arg\min_{x \in \mathbb{R}^d}(P(x) + G(x))$, and $\mu_P^{(H, H')}(A) := \mathbb{P}_G(Y \in A \mid P)$.

**Lemma (Exact Compactly Supported Cameron–Martin Near-Tie Bound).** *Let $B_H$ be Model A (shifted to vanish at a reference point $x_{\mathrm{ref}}$ outside $B_M(0)$, which changes no minimizers) or Model B (conditioned on $U = \{U_k\}$), and let $f : \mathbb{R}^d \to \mathbb{R}$ be any deterministic continuous function with $f(x) \ge |x|^2/2 - K$. Fix any cube $I_j \subset B_M(0)$ of side $r/4$ (dyadic $r = 2^{-k}$ in Model B) and center $c_j$. Then for any $\Delta > 0$ and any $R_0 > 0$, letting $X = \arg\min(B_H + f)$:*
$$\mathbb{P}\Big(X \in I_j \text{ and } \exists z \in B_M(0) \setminus B_{r}(c_j) : (B_H + f)(z) \le (B_H + f)(X) + \Delta\Big) \;\le\; \frac{R_0 + 2}{c_0}\,\frac{\Delta}{r^H}\,\mathbb{P}(X \in I_j) + e^{-R_0^2 / 2}, \tag{1}$$
*where $c_0 = c_0(H, d, \psi) > 0$ is independent of $r, f, M, \Delta, R_0$.*

*Proof.* Construct a compactly supported bump $h_j$ in the Cameron–Martin space $\mathcal{H}_H$ of $B_H$ with $h_j \equiv c_0 r^H$ on $I_j$, $0 \le h_j \le c_0 r^H$ everywhere, $\mathrm{supp}(h_j) \subset B_{r}(c_j)$, and $\|h_j\|_{\mathcal{H}_H} = 1$:
- In **Model A (fBM)**: fix $\phi \in C_c^\infty(B_1(0))$ with $0 \le \phi \le 1$ and $\phi \equiv 1$ on $[-1/4, 1/4]^d$, and set $f_j(x) := r^H \phi((x - c_j)/r)$ (which vanishes at $x_{\mathrm{ref}} \notin B_M(0)$). Since $B_H(x) = c'_H \int_{\mathbb{R}^d} (e^{i\xi\cdot(x - x_{\mathrm{ref}})} - 1)|\xi|^{-d/2 - H}\, dW(\xi)$, putting $g_j(\xi) := (2\pi)^{-d}(c'_H)^{-1} |\xi|^{d/2 + H} \widehat{f_j}(\xi) \in L^2(\mathbb{R}^d)$ gives $f_j \in \mathcal{H}_H$ with scale-invariant norm
  $$\|f_j\|_{\mathcal{H}_H}^2 = c_{H, d} \int_{\mathbb{R}^d} |\widehat{f_j}(\xi)|^2 |\xi|^{d + 2H}\, d\xi = c_{H, d} \int_{\mathbb{R}^d} |\widehat{\phi}(\eta)|^2 |\eta|^{d + 2H}\, d\eta =: c_0^{-2} < \infty.$$
  Set $h_j := c_0 f_j$.
- In **Model B (wavelet field)**: at scale $r = 2^{-k}$, pick the lattice site $m_j$ nearest to $2^k c_j - U_k$; a single wavelet term $2^{-k H} \xi_{k, m_j} \psi(2^k x - m_j - U_k)$ (shrinking $I_j$ to side $r/8$ so $I_j \subset B_{r/2}(2^{-k}(m_j + U_k))$) already lies in $\mathcal{H}_H$ with unit norm, $0 \le h_j \le r^H$, $h_j \equiv r^H$ on $I_j$, and $\mathrm{supp}(h_j) \subset B_r(c_j)$.

In both models, define $Z_j \sim \mathcal{N}(0, 1)$ in the Gaussian Hilbert space with $\mathrm{Cov}(B_H(x), Z_j) = h_j(x)$, and set $B_H^\perp(x) := B_H(x) - Z_j h_j(x)$. Then $Z_j$ is **completely independent** of the entire process $B_H^\perp$, $B_H(x) = B_H^\perp(x)$ for all $x \notin B_r(c_j)$, and $B_H(x) = B_H^\perp(x) + c_0 r^H Z_j$ for all $x \in I_j$.

Condition on $B_H^\perp$. Set $m_{\mathrm{in}}(z) := \min_{I_j}(B_H^\perp + f) + c_0 r^H z =: A_{\mathrm{in}} + c_0 r^H z$, $m_{\mathrm{all, out}}(z) := \min_{B_M \setminus I_j}(B_H^\perp + f + z h_j)$, and $m_{\mathrm{out}} := \min_{B_M \setminus B_r(c_j)}(B_H^\perp + f)$ (independent of $z$). Because $h_j(x) \le c_0 r^H$ for all $x \notin I_j$, the difference $m_{\mathrm{all, out}}(z) - m_{\mathrm{in}}(z)$ is non-increasing in $z$, so $\{X \in I_j\} = \{Z_j \le Z_*\}$ (up to the zero-probability boundary) for a $B_H^\perp$-measurable threshold $Z_* \in [-\infty, +\infty]$. Moreover $m_{\mathrm{in}}(Z_*) = m_{\mathrm{all, out}}(Z_*) \le m_{\mathrm{out}}$, so $z^* := (m_{\mathrm{out}} - A_{\mathrm{in}})/(c_0 r^H) \ge Z_*$. On the near-tie event $\{X \in I_j \text{ and } m_{\mathrm{out}} \le m_{\mathrm{in}}(Z_j) + \Delta\}$, we must have $z^* - \delta \le Z_j \le Z_* \le z^*$ where $\delta := \Delta / (c_0 r^H)$, hence $Z_j \in [Z_* - \delta, Z_*]$.

For a standard Gaussian $Z \sim \mathcal{N}(0, 1)$ with CDF $\Phi$ and PDF $\varphi$: if $Z_* < -R_0$, then $\mathbb{P}(Z \in [Z_* - \delta, Z_*] \mid B_H^\perp) \le \Phi(-R_0) \le e^{-R_0^2 / 2}$; if $Z_* \ge -R_0$, Mill's ratio yields $\sup_{u \in [Z_* - \delta, Z_*]} \varphi(u) \le (R_0 + 2)\Phi(Z_*)$, hence $\mathbb{P}(Z \in [Z_* - \delta, Z_*] \mid B_H^\perp) \le (R_0 + 2)\delta\,\mathbb{P}(Z \le Z_* \mid B_H^\perp)$. Taking expectations over $B_H^\perp$ proves (1). $\square$

**Theorem 3 (Exact Mixed-Law Singularity Trichotomy for 1D/2D fBM and `Track 281` Wavelet Fields).** *For both Model A (fBM in any $d \ge 1$) and Model B (stationary compactly supported multiscale wavelet field in any $d \ge 1$), for all $H, H' \in (0, 1)$:*
1. **($H' < H$, smooth $P$, rough $G$):** *$\mu_P^{(H, H')} \ll \mathrm{Leb}_d$ a.s., with a **bounded Hölder continuous density** $p_P$ whose supremum and $L^2(\mathbb{R}^d)$ norm have all finite moments ($D_2 = d$).*
2. **($H' = H$, diagonal):** *$\mu_P^{(H, H)} \perp \mathrm{Leb}_d$ a.s., **purely singular continuous** (non-atomic; for 1D BM $H = 1/2$, exact $D_2 = 1/2 < 1$).*
3. **($H' > H$, rough $P$, smooth $G$):** *$\mu_P^{(H, H')}$ is **purely atomic** a.s., supported on the countable set $\mathcal{M}(P)$ of strict local minima of $P$ ($\perp \mathrm{Leb}_d$, $D_2 = 0$, $\Pi(H, H') > 0$).*
4. **($E_j \to D$ breakdown of singularity stability):** *Along any sequence $H_j \uparrow H$ ($H_j < H$) or crossover wavelet sequence $B_{H \to H'; k_j} \to B_H$ ($H' < H$, $k_j \to \infty$), $E_j \to D$ in $C(K)$ with all moments on every compact $K$, yet $\mu_P^{(D, E_j)} \ll \mathrm{Leb}_d$ a.s. with a bounded Hölder density $p_j$ for **every** $j \ge 1$, while $\mu_P^{(D, D)} \perp \mathrm{Leb}_d$ a.s.*

*Proof.*
- **Part 3 ($H' > H$):** Pick $\beta \in (H, H')$. Condition on $G$ (which has finite $C^\beta$ norm $K_G$ on $B_{M+1}(0)$ a.s.). Cover $B_M(0)$ by $O(M^d 2^{dk})$ disjoint cubes $I_j$ of side $r_k / 4$ ($r_k = 2^{-k}$) and apply (1) to $P$ with $\Delta_k := 2 K_G (2 r_k)^\beta$ and $R_0 = \sqrt{20 k \log 2}$: summing over $j$ gives
  $$\mathbb{P}_P\Big(\exists z \in B_M(0) : r_k \le |z - Y| \le 2 r_k,\; (P+G)(z) \le (P+G)(Y) + \Delta_k \;\Big|\; G\Big) \;\le\; C \sqrt{k}\, K_G\, 2^{-k(\beta - H)} + C M^d 2^{-k(10 - d)}.$$
  Since $\beta > H$, the RHS is summable in $k$. By Borel–Cantelli, a.s. for all sufficiently large $k$ and all $r_k \le |z - Y| \le 2 r_k$, $(P+G)(z) > (P+G)(Y) + 2|G(z) - G(Y)|$, hence $P(z) > P(Y)$. Thus $Y$ is a strict local minimum of $P$ a.s. Since every continuous function on $\mathbb{R}^d$ has at most countably many strict local minima (each being the unique minimum on some rational ball), $Y \in \mathcal{M}(P)$ a.s., so $\mu_P^{(H, H')}$ is purely atomic.

- **Part 1 ($H' < H$):** Pick $\beta \in (H', H)$ and condition on $P$, setting $f(x) := |x|^2 + B_H(x)$ (which has finite $C^\beta$ norm $K_P$ on $B_{M+1}(0)$ with all moments). Put $X_z := \arg\min_y (B_{H'}(y) + f(y + z))$. By stationary increments of $B_{H'}$ (Model A) or strict stationarity of $B_{H'}$ (Model B), $X_z + z \stackrel{d}{=} X_0 =: X$ given $P$. Fix $B(x, r)$ and any shift $|z| \le R := r^{1 - \delta}$ ($\delta > 0$ small). On $\{|X|, |X_z| \le M\}$ (failure $O(r^{10})$ for $M = r^{-\epsilon}$), $|f(y+z) - f(y)| \le K_P R^\beta = K_P r^{(1-\delta)\beta} =: \Delta$ on $B_M(0)$, so $X_z$ is a $2\Delta$-near-minimizer of $B_{H'} + f$. Tile $B(x, r)$ by $O(r^{-d\delta})$ disjoint cubes $I_j$ of side $s/4$ with $s = r^{1+\delta}/4$, and apply (1) to $B_{H'}$ at scale $s$ with $R_0 = \sqrt{20 \log(1/r)}$:
  $$\mathbb{P}_G\big(X \in B(x, r),\; |X_z - X| > r^{1+\delta} \;\big|\; P\big) \;\le\; C K_P \sqrt{\log(1/r)}\, \frac{r^{(1-\delta)\beta}}{r^{(1+\delta)H'}}\, \mu_P(B(x, 2r)) + C r^{10 - d\delta}.$$
  Choose $\delta > 0$ small enough that $\eta := (1-\delta)\beta - (1+\delta)H' > 0$. On the complementary event $\{|X_z - X| \le r^{1+\delta}\}$, $X_z + z \in B(x + z, r + r^{1+\delta})$, whose probability equals $p_{r + r^{1+\delta}}(x + z)$ where $p_r(x) := \mu_P(B(x, r))$. Hence for all $|z| \le r^{1-\delta}$,
  $$p_r(x) \;\le\; p_{r + r^{1+\delta}}(x + z) + C K_P r^{\eta/2} p_{2r}(x) + C r^8.$$
  Averaging over $z \in B(0, r^{1-\delta})$ reproduces `Track 177` Eq. (48)–(49) verbatim: $M(r) := \sup_x p_r(x)/(\omega_d r^d)$ satisfies $M(r) \le (1 + C K_P r^{\eta'}) \sup_{v \ge 2r} M(v) + C r^{8 - d}$, whose dyadic iteration gives $\sup_{r > 0} M(r) \le C(1 + K_P)^C$ and a Hölder continuous density $p_P$ with all moments.

- **Part 2 ($H' = H$, diagonal singularity via orthogonal decoupling + scale resampling):** Suppose for contradiction that $\mu_P^{(H, H)}$ has a non-trivial absolutely continuous part with positive probability. Then there is an event $A$ on $(P \bmod \mathbb{R}, Y)$ with $\mathbb{P}(A) > 0$ on which the restricted joint law of $(P \bmod \mathbb{R}, Y)$ has bounded density $g(P, x) \le K$ wrt $\mathbb{P}_P \otimes \mathrm{Leb}_d$, supported on $B_K(0)$.
  Decompose $B_H = P_{< k} + T_k$ into mutually independent coarse and fine scales ($r = 2^{-k}$):
  - In **Model A**: $T_k(x) := c'_H \int_{|\xi| \ge 2^k} e^{i\xi\cdot x} |\xi|^{-d/2 - H}\, dW(\xi)$ (a stationary centered Gaussian field with variance $C_H r^{2H}$, dropping the irrelevant additive constant $-T_k(0)$), independent of $P_{< k}(x) := c'_H \int_{|\xi| < 2^k} (e^{i\xi\cdot x} - 1)|\xi|^{-d/2 - H}\, dW(\xi) + \frac{|x|^2}{2}$.
  - In **Model B**: $T_k(x) := \sum_{j \ge k} 2^{-j H} \sum_m \xi_{j, m}\psi(2^j x - m - U_j)$, independent of $P_{< k} = B_H - T_k + \frac{|x|^2}{2}$.

  Resample $T_k \mapsto T'_k$ independently to obtain $P' = P_{< k} + T'_k$, $J_k := P - P' = T_k - T'_k$, $Y' = \arg\min(P' + G)$, and $A' = \{(P' \bmod \mathbb{R}, Y') \in A\}$.
  1. *Upper bound $o(r^H)$:* Optimality gives $0 \le (P' + G)(Y) - (P' + G)(Y') \le J_k(Y') - J_k(Y)$. By exchangeability of $(P, P')$, $\mathbb{E}[\mathbf{1}_{A \cap A'}(J_k(Y') - J_k(Y))] = -2\mathbb{E}[\mathbf{1}_{A \cap A'} J_k(Y)]$. Since $T'_k \perp (P, G, Y)$ has mean zero, $\mathbb{E}[\mathbf{1}_A T'_k(Y)] = 0$. Approximating $g \in L^2(\mathbb{P}_P \otimes \mathrm{Leb}_d|_{B_K})$ by $g_m(P_{< m}, x)$ (which satisfies $\mathbb{E}[g_m(P_{<m}, x) T_k(x)] = 0$ for all $k \ge m$) yields $|\mathbb{E}[\mathbf{1}_A T_k(Y)]| \le \|g - g_m\|_{L^2} \cdot C_K r^H = o(r^H)$. Finally, since $T_k, T'_k \to 0$ uniformly on compacts in probability, $\mathbb{P}(A \triangle A') \to 0$, and $\mathbb{E}[\mathbf{1}_A J_k(Y)^2] \le K \int_{B_K} \mathbb{E}[J_k(x)^2]\, dx \le C'_K r^{2H}$, so $\mathbb{E}[\mathbf{1}_{A \setminus A'}|J_k(Y)|] = o(r^H)$. Thus
     $$\mathbb{E}\Big[\mathbf{1}_{A \cap A'}\big((P' + G)(Y) - (P' + G)(Y')\big)\Big] = o(r^H).$$
  2. *Contradictory lower bound $\ge c r^H$ (zero log factor via orthogonal decoupling!):* Fix a unit vector $e \in \mathbb{R}^d$ (taking step $2r e$ in Model B so wavelets at $y$ and $y + 2re$ are separated). Set $S := (B_H + B'_H)/\sqrt{2}$ and $D := (B_H - B'_H)/\sqrt{2}$. Because $B_H, B'_H$ are i.i.d. centered Gaussian fields, **$S$ and $D$ are independent copies of $B_H$**, and $Y = \arg\min(\sqrt{2} S(x) + |x|^2)$ is **completely independent of $D$**! Hence $D(Y + re) - D(Y)$ is an unbiased centered Gaussian of standard deviation $O(r^H)$ (zero log factor!). Meanwhile, by bounded density $g \le K$ on $A$,
     $$\mathbb{E}\big[\mathbf{1}_A |P(Y + re) - P(Y)|^2\big] \le K \int_{B_K} \mathbb{E}\big[|P(x + re) - P(x)|^2\big]\, dx \le C''_K r^{2H},$$
     and identically $\mathbb{E}[\mathbf{1}_A |P_{< k}(Y + re) - P_{< k}(Y)|^2] \le C''_K r^{2H}$ (since $2 - 2H > 0$). Using $G(Y + re) - G(Y) = (P(Y + re) - P(Y)) - \sqrt{2}(D(Y + re) - D(Y))$, Markov's inequality yields a $(P, G)$-measurable subset $A_{\mathrm{good}} \subset A$ with $\mathbb{P}(A_{\mathrm{good}}) \ge \mathbb{P}(A)/2$ on which both $|P_{< k}(Y + re) - P_{< k}(Y)| \le M r^H$ and $|G(Y + re) - G(Y)| \le (1 + \sqrt{2})M r^H$.
     Conditioning on $(P, G)$ (completely independent of $T'_k$), the Gaussian increment $T'_k(Y + re) - T'_k(Y)$ has variance $\ge c_0 r^{2H}$ uniformly in $Y$ and $k$, so $\mathbb{P}(T'_k(Y + re) - T'_k(Y) < -((2+\sqrt{2})M + 1) r^H \mid P, G) \ge p_M > 0$. On this event intersected with $A_{\mathrm{good}} \cap A'$ (probability $\ge \frac{p_M}{2}\mathbb{P}(A) - \mathbb{P}(A \setminus A') \ge \frac{p_M}{4}\mathbb{P}(A)$ for large $k$), testing $Y + re$ in $P' + G$ gives $(P' + G)(Y) - (P' + G)(Y') > r^H$, contradicting $o(r^H)$. Thus $\mu_P^{(H, H)} \perp \mathrm{Leb}_d$ a.s.
  3. *Non-atomicity:* Along lacunary scales $r_j = \delta^j$, the symmetric second differences $\frac{1}{2}(B_H(x + r_j e) + B_H(x - r_j e) - 2 B_H(x))$ act as a high-pass filter with exponential cross-scale decorrelation (exact independence in Model B), ruling out all-scale cusps simultaneously for all $x \in B_M(0)$ via Borel–Cantelli; for any $P$-measurable candidate atom $x_0(P)$, Kolmogorov's 0–1 law on the independent fine tail of $G$ gives $G(x_0 + s_j r_j e) - G(x_0) < -A_0 r_j^H$ infinitely often a.s., preventing $x_0$ from minimizing $P + G$.

- **Part 4:** Apply Part 1 to each $H_j < H$ (and for crossover wavelets $B_{H \to H'; k_j}$, begin the dyadic iteration of Part 1 below the crossover scale $2^{-k_j}$). $\square$

---

## 3. Attack on the Spatial-Interface Super-Highway (`Track 292 Thm 5`) Against Heteroclinic Escape

### 3.1 Audit of `Track 292 Thm 5(1)` and Rigorous Definition of $M_{D|E}$

Fix $(D, E) \in \mathcal{R}^2$ in the canonical zero-time-constant gauge ($\lim_{t \to \infty} \mu_D(t)/t = 0$, so $c_* q_D(t) \le \mu_D(t) \le C_* q_D(t)$ uniformly on $\mathcal{R}$). Glue independent copies of $D$ on $H_- = \{x_1 \le 0\} \times \mathbb{R}$ and $E$ on $H_+ = \{x_1 \ge 0\} \times \mathbb{R}$ along the interface $\{x_1 = 0\} \times \mathbb{R}$. For each integer $m \ge 1$, define the **$m$-excursion hybrid passage time** $(M^{(m)}_{D|E})_{0, T}(0, 0)$ as the infimum over partitions $0 = t_0 < t_1 < \dots < t_m = T$, interface sites $y_1, \dots, y_{m-1} \in \{0\} \times \mathbb{R}$ ($y_0 = y_m = 0$), and side choices $\sigma_k \in \{-, +\}$ of
$$\sum_{k=1}^m A_{t_{k-1}, t_k}^{(\sigma_k)}(y_{k-1}, y_k), \qquad A^{(-)} := D^{\mathrm{left}},\quad A^{(+)} := E^{\mathrm{right}},$$
and define the **unrestricted continuum hybrid passage time** and **single-step interface energy** by
$$(M_{D|E})_{0, T}(0, 0) := \inf_{m \ge 1} (M^{(m)}_{D|E})_{0, T}(0, 0), \qquad \mathcal{I}_\tau(D, E) := \mathbb{E}\Big[\min\big(D^{\mathrm{left}}_{0, \tau}(0, 0),\, E^{\mathrm{right}}_{0, \tau}(0, 0)\big)\Big].$$

**Verification of `Track 292 Thm 5(1)` (closing the $\varepsilon \downarrow 0$ gluing step):**
For any $\varepsilon > 0$, inside a *single* copy of $D$, the confined actions on $\{x_1 \le -\varepsilon\}$ and $\{x_1 \ge +\varepsilon\}$ are **independent** by `(A3)` and have the exact same laws as $D^{\mathrm{left}}$ and $D^{\mathrm{right}}$ by translation invariance.
- For $\mathcal{I}_\tau(D, D)$: $\min(D^{\{x_1 \le -\varepsilon\}}_{0, \tau}(-\varepsilon e_1, -\varepsilon e_1), D^{\{x_1 \ge +\varepsilon\}}_{0, \tau}(+\varepsilon e_1, +\varepsilon e_1)) \ge \min(D_{0, \tau}(-\varepsilon e_1, -\varepsilon e_1), D_{0, \tau}(+\varepsilon e_1, +\varepsilon e_1))$. Taking expectations and sending $\varepsilon \downarrow 0$ (using continuity and uniform $L^2$-integrability of $D_{0, \tau}(x, x)$ at $x = 0$) gives $\mathcal{I}_\tau(D, D) \ge \mu_D(\tau) \ge c_* q_D(\tau) > 0$.
- For $(M_{D|D})_{0, T}(0, 0)$: for each **fixed** $m \ge 1$, shifting all $H_-$-excursions by $-\varepsilon e_1$ and $H_+$-excursions by $+\varepsilon e_1$ inside a single copy of $D$ and bridging each of the $m-1$ crossings across distance $2\varepsilon$ over a tiny inserted time step $\delta(\varepsilon) \downarrow 0$ (with $\varepsilon \ll w_D(\delta(\varepsilon))$) incurs bridge cost $O_m(q_D(\delta(\varepsilon))) \to 0$ as $\varepsilon \downarrow 0$, proving $\mathbb{E}[(M^{(m)}_{D|D})_{0, T}(0, 0)] \ge \mu_D(T)$ for every fixed $m$. Since $X_m := (M^{(m)}_{D|D})_{0, T}(0, 0)$ is **monotone decreasing** in $m$ and bounded above by $X_1 = \min(D^{\mathrm{left}}_{0, T}(0, 0), D^{\mathrm{right}}_{0, T}(0, 0)) \in L^1$, monotone convergence yields
  $$\mathbb{E}\big[(M_{D|D})_{0, T}(0, 0)\big] = \inf_{m \ge 1} \mathbb{E}\big[(M^{(m)}_{D|D})_{0, T}(0, 0)\big] \;\ge\; \mu_D(T) \;\ge\; c_* q_D(T) \;>\; 0, \qquad c_\infty(M_{D|D}) = 0.$$
Thus `Track 292 Thm 5(1)` is **100% rigorous under `(A3)`**.

---

### 3.2 Instantaneous $O(1)$-Scale Macroscopic Explosion vs. Upper Semi-Continuity Barrier

We now answer Mission 2 sharply: **YES**, coupling $D$ and $E$ side-by-side in space creates an **instantaneous $O(1)$-scale macroscopic collapse** whenever $E$ differs in roughness/amplitude at *any* small scale $h_*$ — **AND YET** $h_*(j) \downarrow 0$ **still** defeats $\mathcal{I}_\tau(D, E_j)$ and $M_{D|E_j}$ because the macroscopic collapse sits on the *non-contradictory* side of upper semi-continuity!

Let $e_- := \inf_{F \in \mathcal{R}} \mathbb{E}[(F^{\mathrm{right}}_{0, 1}(0, 0))_-] > 0$ (uniformly positive by `Track 292` line 274), $C_1 := \sup_{F \in \mathcal{R}} \mathbb{E}[|F^{\mathrm{left}}_{0, 1}(0, 0)|] < \infty$, and define the universal amplitude ratio threshold
$$C_{\mathrm{crit}}^* := \frac{2 C_1}{e_-} \in (1, \infty).$$

**Theorem 4 (Instantaneous Macroscopic Super-Highway Collapse & Upper Semi-Continuity Barrier).** *Assume the directed-limit inputs of `Track 292` (including `(A3)`).*
1. *(Instantaneous $O(1)$-scale macroscopic explosion from ANY single scale $h_*$):* If $(D, E) \in \mathcal{R}^2$ satisfies $\max\big(\frac{q_E(h_*)}{q_D(h_*)}, \frac{q_D(h_*)}{q_E(h_*)}\big) \ge C_{\mathrm{crit}}^*$ at a **single** scale $h_* \in (0, 1/2)$, then already at unit macroscopic time $T = 1$,
   $$\mathbb{E}\big[(M_{D|E})_{0, 1}(0, 0)\big] \;\le\; \mathbb{E}\big[(M^{(\lfloor 1/h_* \rfloor)}_{D|E})_{0, 1}(0, 0)\big] \;\le\; -\frac{e_-}{4}\,\frac{\max(q_D(h_*), q_E(h_*))}{h_*} \;\le\; -c\, h_*^{-(1 - \rho)} \;<\; 0.$$
   *In stark contrast to time-sequential observables (`Track 268` $J_h$, `Track 282` $v_{D, E}$, `Track 292` $\Pi_r, \Delta$), shrinking $h_* \downarrow 0$ makes the macroscopic $T = 1$ discrepancy **diverge to $-\infty$** rather than vanish!*
2. *(Almost-sure total collapse along every heteroclinic escape sequence $E_j \to D$):* Whenever $\limsup_{\tau \downarrow 0} \max\big(\frac{q_E(\tau)}{q_D(\tau)}, \frac{q_D(\tau)}{q_E(\tau)}\big) \ge C_{\mathrm{crit}}^*$ (in particular for **every** $E_j$ in `Track 268` Eq. (3) with $k^*(E_j) < k_*(D)$),
   $$\big(M_{D|E}\big)_{0, 1}(0, 0) \;=\; -\infty \qquad \text{almost surely}$$
   *(and in fact $(M_{D|E})_{s, t}(x, y) \equiv -\infty$ a.s. for all $s < t$ and all $x, y \in \mathbb{R}^2$), whereas on the diagonal $E = D$, $(M_{D|D})_{0, 1}(0, 0)$ is a.s. finite with $\mathbb{E}[(M_{D|D})_{0, 1}(0, 0)] \ge \mu_D(1) \ge c_* > 0$.*
3. *(Why $h_*(j) \downarrow 0$ STILL defeats $\mathcal{I}_\tau$ and $M_{D|E}$ — Upper Semi-Continuity & `Osc-Pareto`):*
   - For every fixed crossing count $N \ge 1$ (minimum step duration $1/N$), the functional $\mathcal{M}_1^{(N)}(D, E) := \mathbb{E}[(M^{(N)}_{D|E})_{0, 1}(0, 0)]$ is **continuous** on $\mathcal{R}^2$, as is $\mathcal{I}_\tau(D, E)$ for each fixed $\tau > 0$. Along $E_j \to D$ with crossover scale $h_*(j) \downarrow 0$:
     $$\lim_{j \to \infty} \mathcal{M}_1^{(N)}(D, E_j) = \mathcal{M}_1^{(N)}(D, D) \ge \mu_D(1) > 0 \quad (\forall \text{ fixed } N), \qquad \lim_{N \to \infty} \mathcal{M}_1^{(N)}(D, E_j) = -\infty \quad (\forall \text{ fixed } j).$$
   - Hence $\mathcal{M}_1(D, E) := \mathbb{E}[(M_{D|E})_{0, 1}(0, 0)] = \inf_{N \ge 1} \mathcal{M}_1^{(N)}(D, E)$ is **upper semi-continuous** on $\mathcal{R}^2$; jumping downward from $+\mu_D(1)$ at $E = D$ to $-\infty$ at every $E_j$ satisfies $\limsup_j \mathcal{M}_1(D, E_j) \le \mathcal{M}_1(D, D)$ identically, creating **zero topological contradiction**.
   - **Explicit realization in `Osc-Pareto`($7.5, 8.5$):** This continuum model satisfies `(A1)`, `(A2)`, **`(A3)` exact separated-region spatial independence**, `(A4)` exact $q=2$ shear, FKG, continuous limiting costs, and compact internally chain-transitive $\mathcal{R}_{\mathrm{OP}}$ with $\kappa_- = 0.267 < 0.308 = \kappa_+ < 1/3$ (dropping only `(A6)`), yet realizes $\mathcal{M}_1(D, D) = \mu_D(1) > 0$ alongside $(M_{D|E_j})_{0, 1}(0, 0) = -\infty$ a.s. for every heteroclinic $E_j \to D$.
   - Moreover, even if $\kappa_- = \kappa_+$, a pure constant amplitude rescale $E = R_C D$ ($q_E(\tau) = C q_D(\tau)$ for all $\tau$, identical exponents!) with any $C \ge C_{\mathrm{crit}}^*$ already satisfies $(M_{D|R_C D})_{0, 1}(0, 0) = -\infty$ a.s.

*Proof.*
- **Parts 1 & 2:** Without loss of generality let $q_E(h_*)/q_D(h_*) \ge C_{\mathrm{crit}}^*$. By `Track 292` Eq. (276),
  $$\mathcal{I}_{h_*}(D, E) = q_E(h_*)\,\mathbb{E}\!\left[\min\left(X_{h_*},\; \frac{q_D(h_*)}{q_E(h_*)} Y_{h_*}\right)\right] \le q_E(h_*)\left(-e_- + \frac{C_1}{C_{\mathrm{crit}}^*}\right) = -\frac{e_-}{2}\, q_E(h_*).$$
  Let $N := \lfloor 1/h_* \rfloor \ge 2$ and $\tau := 1/N \in [h_*, 2h_*]$ (adjusting $C_{\mathrm{crit}}^*$ by a uniform bounded factor from the two-power bounds if needed, or concatenating $N$ steps of duration $h_*$ plus a remainder $\le h_*$ of mean $O(q_E(h_*))$). Concatenating $N$ independent interface steps $X_{k, N} = \min(D^{\mathrm{left}}_{(k-1)/N, k/N}(0, 0), E^{\mathrm{right}}_{(k-1)/N, k/N}(0, 0))$ on $[0, 1]$ gives $(M_{D|E})_{0, 1}(0, 0) \le (M^{(N)}_{D|E})_{0, 1}(0, 0) \le S_N := \sum_{k=1}^N X_{k, N}$, with $\mathbb{E}[S_N] \le -\frac{e_-}{2} N q_E(1/N)$ (proving Part 1, since $q_E(h_*)/h_* \ge c h_*^{\rho - 1}$). Since $\{X_{k, N}\}_{k=1}^N$ are i.i.d. with $\mathbb{V}(X_{k, N}) \le C q_E(1/N)^2$, Chebyshev's inequality gives, for every $L > 0$,
  $$\mathbb{P}\big((M_{D|E})_{0, 1}(0, 0) > -L\big) \;\le\; \mathbb{P}(S_N > -L) \;\le\; \frac{C N q_E(1/N)^2}{\big(\frac{e_-}{2} N q_E(1/N) - L\big)^2} \;\le\; \frac{C'}{N}.$$
  Taking a sequence $N_m = \lfloor 1/\tau_m \rfloor \to \infty$ along which $q_E(\tau_m)/q_D(\tau_m) \ge C_{\mathrm{crit}}^*$ sends $C'/N_m \to 0$ for every $L > 0$, proving $(M_{D|E})_{0, 1}(0, 0) = -\infty$ a.s. Connecting arbitrary $(s, x) \to (s + \frac{t-s}{4}, 0) \to (t - \frac{t-s}{4}, 0) \to (t, y)$ yields $(M_{D|E})_{s, t}(x, y) \equiv -\infty$ a.s.
- **Part 3 (including continuum cost continuity check for `Osc-Pareto`):** Continuity of $\mathcal{M}_1^{(N)}$ at fixed $N$ follows from continuity of finite-layer composition and uniform $L^2$-integrability on $\mathcal{R}^2$. To verify that `Osc-Pareto`($7.5, 8.5$) (`Track 292` §6) genuinely satisfies continuous costs (`(A1)`) as well as `(A2)`–`(A4)`: in $d_\perp = 2$, the rescaled Poisson shortcut field on $\mathbb{R} \times \mathbb{R}^2 \times (0, \infty)$ has intensity $dt\, dx\, m^{-1-\alpha}\, dm$ ($\alpha \in [7.5, 8.5]$), yielding balance $t w(t)^2 q(t)^{-\alpha} \asymp 1 \iff \kappa(\alpha) = \frac{2 + d_\perp}{2\alpha - d_\perp} = \frac{2}{\alpha - 1}$ and typical spatial exponent $\alpha_{\mathrm{spat}}(\alpha) = \frac{2\kappa}{1+\kappa} = \frac{4}{\alpha + 1}$. Every shortcut at interior time $t_i < 1$ generates a smooth parabolic cone $\frac{|y - x_i|^2}{2(1 - t_i)} - m_i$; inside the dyadic terminal slab $[1 - 2^{-k}, 1 - 2^{-k-1}] \times B_1(0)$ (volume $O(2^{-k})$), the deepest shortcut scales as $m_{\max}(2^{-k}) \sim 2^{-k/\alpha}$, which is summable in $k$ (with finite variance $\mathbb{E}[m_{\max}^2] \sim 2^{-2k/\alpha}$ since $\alpha > 2$), and a spike of depth $m \sim \delta^{1/\alpha}$ has width $\sqrt{2m\delta} \sim \delta^{\frac{1}{2}+\frac{1}{2\alpha}}$, giving uniform local Hölder regularity of order $\frac{2}{\alpha+1} - \varepsilon > 0$ on compacts. Thus `Osc-Pareto`($7.5, 8.5$) has continuous costs, `(A1)`–`(A4)`, FKG, positive diagonal interface mean $\mu_D(1) > 0$, and $(M_{D|E_j})_{0, 1}(0, 0) = -\infty$ a.s. for every heteroclinic $E_j \to D$. $\square$

*Physical intuition for the super-highway.* Even though $E_j$ is in the canonical zero-time-constant gauge ($\mu_{E_j}(\tau) \ge +c_* q_{E_j}(\tau) > 0$), at scale $\tau \ll h_*(j)$ the smoother half-space $D$ acts as an almost zero-cost bypass lane ($O(q_D(\tau)) \ll q_{E_j}(\tau)$). An interface path cherry-picks only the negative fluctuations of $E_j$ (pocketing $-e_- q_{E_j}(\tau)$) and sidesteps into $D$ whenever $E_j$ is positive. Because the hybrid metric glues two *different* continuum rescalings $L_n \ne M_n$ side-by-side (never realized inside a single homogeneous microscopic environment), this cherry-picking produces a strictly faster interface speed — just as gluing two different lattice FPP crystals with the same bulk time constant but different fluctuation variances genuinely creates a faster interface time constant!

---

### 3.3 Bonus Exact Dichotomy for Diagonal `Riesz-Drift`($\gamma$) Interfaces

`Track 292 Thm 5(1)` noted that on `Riesz-Drift`($\gamma$) (which drops `(A3)`), cutting positive spatial correlations across $\{x_1 = 0\}$ flips $\mathcal{I}_\tau(D_\gamma, D_\gamma) < 0$ at small $\gamma$. Analyzing the **unrestricted** diagonal hybrid $M_{D_\gamma | D_\gamma}$ reveals an exact scale-invariance dichotomy that pushes the instability much further into the long-range regime (even where $\mathcal{I}_\tau(D_\gamma, D_\gamma) > 0$!):

**Theorem 5 (Diagonal `Riesz-Drift`($\gamma$) Interface Dichotomy via Sudakov–Fernique).** *Let $D_\gamma$ be the exact-scaling continuum `Riesz-Drift`($\gamma$) directed polymer metric ($\gamma \in (0, d_\perp)$) in the canonical zero-time-constant gauge, and set $m_{\mathrm{hyb}}(\gamma) := \mathbb{E}[(M_{D_\gamma | D_\gamma})_{0, 1}(0, 0)]$. Then:*
1. *(Strict Sudakov–Fernique drop):* For every UV-regularized or finite-crossing approximation, $\mathbb{E}[(M_{D_\gamma | D_\gamma})_{0, T}(0, 0)] < \mu_{D_\gamma}(T)$ strictly.
2. *(Exact zero-or-$-\infty$ speed dichotomy):*
   $$m_{\mathrm{hyb}}(\gamma) \;\in\; \big(0,\, \mu_{D_\gamma}(1)\big) \;\cup\; \{-\infty\}.$$
   *Equivalently, $c_\infty(M_{D_\gamma | D_\gamma})$ is either $0$ (if $m_{\mathrm{hyb}}(\gamma) > 0$) or $-\infty$ (as soon as ANY finite-crossing approximation has negative mean).*

*Proof.*
1. Because the Riesz potential $V_\gamma(t, x)$ is white in time, cutting spatial correlations across $\{x_1 = 0\}$ leaves the variance $\mathbb{V}(\int_0^T V(t, \gamma(t))\, dt)$ **unchanged** for every individual path $\gamma$, while strictly decreasing the covariance $\mathrm{Cov}(\int V(\gamma_1), \int V(\gamma_2))$ whenever $\gamma_1(t)$ and $\gamma_2(t)$ lie on opposite sides of $\{x_1 = 0\}$ on a set of positive measure (since $|x - y|^{-\gamma} > 0$). By the Sudakov–Fernique comparison inequality for Gaussian minima, $\mathbb{E}[(M_{D_\gamma | D_\gamma})_{0, T}(0, 0)] < \mathbb{E}[(D_\gamma)_{0, T}(0, 0)] = \mu_{D_\gamma}(T)$.
2. Because both half-spaces share the exact same scaling exponents $(t, w_\gamma(t), q_\gamma(t))$ with $\kappa(\gamma) \in (0, 1/2)$, $(M_{D_\gamma | D_\gamma})_{0, 2}(0, 0) \stackrel{d}{=} 2^{\kappa(\gamma)} (M_{D_\gamma | D_\gamma})_{0, 1}(0, 0)$. Subadditivity through $(1, 0)$ yields
   $$2^{\kappa(\gamma)} m_{\mathrm{hyb}}(\gamma) = \mathbb{E}\big[(M_{D_\gamma | D_\gamma})_{0, 2}(0, 0)\big] \;\le\; 2\,\mathbb{E}\big[(M_{D_\gamma | D_\gamma})_{0, 1}(0, 0)\big] = 2\, m_{\mathrm{hyb}}(\gamma).$$
   Since $2^{\kappa(\gamma)} < 2$, any finite negative value $m_{\mathrm{hyb}}(\gamma) \in (-\infty, 0)$ violates this inequality, forcing $m_{\mathrm{hyb}}(\gamma) = -\infty$. (Likewise $m_{\mathrm{hyb}}(\gamma) = 0$ is excluded by strict midpoint optimization gain unless $m_{\mathrm{hyb}} = -\infty$.) $\square$

---

## 4. Live Single-Core Numerical Verification

All experiments were executed strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, C compiled with `gcc -O3` and zero `-fopenmp`).

### 4.1 Experiment 1A: 1D Periodic fBM Trichotomy & Crossover Sequence ($N = 4096$, $100 \times 200$ samples)

Unbiased $U$-statistic $L^2$-density energy $\mathcal{E}_w = \frac{1}{w}\mathbb{E}_P\sum_i \mu_P(I_i)^2$, pixel atom probability $\Pi_0 = \mathbb{P}(Y = Y')$, empirical correlation dimensions $d_{2, \mathrm{crs}}$ ($w \in [16, 128]/N$), $d_{2, \mathrm{fin}}$ ($w \in [1, 8]/N$), and mid-scale Shannon dimension $d_{1, \mathrm{mid}}$ ($w \in [16, 64]/N$):

| Regime (1D periodic fBM, $N=4096$) | $\mathcal{E}_{128}$ | $\mathcal{E}_{32}$ | $\mathcal{E}_{8}$ | $\mathcal{E}_{2}$ | $\mathcal{E}_{1}$ | $\Pi_0$ | $d_{2,\mathrm{crs}}$ | $d_{2,\mathrm{fin}}$ | $d_{1,\mathrm{mid}}$ | Verdict |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| Smooth$\to$Rough $(0.65, 0.35)$ | $3.80$ | $5.09$ | $5.87$ | $6.38$ | **$6.49$** | $0.0016$ | $0.819$ | **$0.952$** | $0.713$ | Bounded density ($\ll \mathrm{Leb}_1$) |
| Diag BM $(0.50, 0.50)$ | $4.48$ | $9.01$ | $18.44$ | $38.51$ | **$54.43$** | $0.0133$ | **$0.497$** | **$0.480$** | **$0.517$** | Singular ($d_2 = 1/2$, $d_1 < 1$) |
| Diag fBM $(0.35, 0.35)$ | $4.52$ | $8.96$ | $17.72$ | $36.49$ | **$54.70$** | $0.0134$ | **$0.509$** | **$0.458$** | **$0.511$** | Singular ($d_2 < 1$, $d_1 < 1$) |
| Rough$\to$Smooth $(0.35, 0.65)$ | $6.16$ | $18.46$ | $62.67$ | $223.17$ | **$430.15$** | **$0.1050$** | $0.186$ | **$0.074$** | $0.222$ | Purely atomic ($d_2 \to 0$) |
| Seq $H_j = 0.25 \to 0.50$ | $4.04$ | $5.78$ | $7.26$ | $8.35$ | $8.82$ | $0.0022$ | $0.763$ | **$0.906$** | $0.687$ | Smooth plateau (height $8.8$) |
| Seq $H_j = 0.35 \to 0.50$ | $4.12$ | $6.78$ | $9.62$ | $13.29$ | $15.47$ | $0.0038$ | $0.672$ | $0.771$ | $0.630$ | Higher plateau ($15.5$) |
| Seq $H_j = 0.42 \to 0.50$ | $4.49$ | $7.65$ | $12.71$ | $20.19$ | $25.55$ | $0.0062$ | $0.609$ | $0.664$ | $0.585$ | Higher plateau ($25.6$) |
| Seq $H_j = 0.46 \to 0.50$ | $4.67$ | $8.62$ | $15.89$ | $29.08$ | $39.40$ | $0.0096$ | $0.554$ | $0.563$ | $0.559$ | Climbing toward $\infty$ |
| Xover $k_* = 16$ ($0.50 \to 0.20$) | $4.87$ | $8.18$ | $12.46$ | $15.93$ | $17.33$ | $0.0042$ | $0.642$ | **$0.841$** | $0.621$ | Bends to smooth below $1/16$ |
| Xover $k_* = 64$ ($0.50 \to 0.20$) | $4.39$ | $8.33$ | $14.17$ | $21.01$ | $24.62$ | $0.0060$ | $0.556$ | **$0.734$** | $0.563$ | Tracks diag above $1/64$, bends below |
| Xover $k_* = 256$ ($0.50 \to 0.20$) | $4.60$ | $8.71$ | $16.84$ | $29.69$ | $39.21$ | $0.0096$ | $0.527$ | $0.593$ | $0.522$ | Tracks diag down to $1/256$ |

### 4.2 Experiment 1B: 2D Compactly Supported Multiscale Wavelet Field (`Track 281` Benchmark 2, $64 \times 64$, $K = 6$, $32 \times 120$ samples)

Here $\mathcal{E}_w = (N/w)^2 \mathbb{E}_P\sum_i \mu_P(Q_i)^2$, with `stat` denoting stationary random-phase shifts $U_k$ and `latt` denoting unshifted lattice wavelets ($U_k \equiv 0$):

| Regime (2D wavelet field, $64 \times 64$) | $\mathcal{E}_{16}$ | $\mathcal{E}_{8}$ | $\mathcal{E}_{4}$ | $\mathcal{E}_{2}$ | $\mathcal{E}_{1}$ | $\Pi_0$ | $d_{2,\mathrm{crs}}$ | $d_{2,\mathrm{fin}}$ | Behavior |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 2D Smooth$\to$Rough $(0.65, 0.10)$ `stat` | $3.18$ | $5.36$ | $7.99$ | $10.39$ | **$13.27$** | $0.0032$ | $1.335$ | **$1.634 \to 2$** | Bounded density ($\ll \mathrm{Leb}_2$) |
| 2D Smooth$\to$Rough $(0.65, 0.10)$ `latt` | $2.70$ | $5.47$ | $7.92$ | $10.62$ | **$13.39$** | $0.0033$ | $1.224$ | **$1.621 \to 2$** | Identical without phase shift |
| 2D Diag $(0.35, 0.35)$ `stat` | $3.08$ | $6.73$ | $14.96$ | $33.04$ | **$94.10$** | $0.0230$ | **$0.859$** | **$0.674$** | Singular fractal ($d_2 < 1 < 2$) |
| 2D Diag $(0.65, 0.65)$ `stat` | $2.93$ | $6.04$ | $11.71$ | $24.24$ | **$55.59$** | $0.0136$ | **$1.000$** | **$0.876$** | Singular fractal ($d_2 < 2$) |
| 2D Rough$\to$Smooth $(0.10, 0.65)$ `stat` | $2.69$ | $7.11$ | $21.42$ | $75.17$ | **$282.44$** | **$0.0690$** | $0.502$ | **$0.139 \to 0$** | Purely atomic ($21\times$ $\Pi_0$) |
| 2D Xover $k_* = 2$ ($0.65 \to 0.10$) | $3.52$ | $5.88$ | $9.82$ | $13.90$ | $19.11$ | $0.0047$ | $1.260$ | **$1.520$** | Smooth below $2^{-2}$ |
| 2D Xover $k_* = 3$ ($0.65 \to 0.10$) | $2.88$ | $5.39$ | $8.33$ | $11.90$ | $16.83$ | $0.0041$ | $1.233$ | **$1.493$** | Smooth below $2^{-3}$ |
| 2D Xover $k_* = 4$ ($0.65 \to 0.10$) | $3.03$ | $5.75$ | $9.76$ | $15.39$ | $25.71$ | $0.0063$ | $1.155$ | **$1.301$** | Higher plateau below $2^{-4}$ |
| 2D Xover $k_* = 5$ ($0.65 \to 0.10$) | $3.29$ | $6.50$ | $11.67$ | $23.57$ | $49.12$ | $0.0120$ | $1.087$ | $0.963$ | Tracks diag $(0.65, 0.65)$ to $2^{-5}$ |

### 4.3 Experiments 2B–2D: Spatial-Interface Super-Highway $M_{D|E}$, Crossing-Frequency Cutoff $M^{(N)}_{D|E}$, and Diagonal `Riesz-Drift`($\gamma$)

Exact $O(M)$ Felzenszwalb–Huttenlocher parabolic min-plus DP ($K(x, y) = \frac{1}{4}(x - y)^2$, $M = 256$, exact calibrated zero-time-constant gauge $c_\infty$ subtracted per step):

**Table 2D-1: Horizon $T$-scaling of unrestricted hybrid $\mathbb{E}[(M_{D|E})_{0, T}(0, 0)]$ and effective speed $v = \mathbb{E}[M]/T$:**

| Interface pair $(D \mid E)$ (zero-time-constant gauge) | $T = 64$ ($v$) | $T = 128$ ($v$) | $T = 256$ ($v$) | $T = 512$ ($v$) | Regime |
|---|---:|---:|---:|---:|---|
| `Diag SR(1) \| SR(1)` | $+6.69$ ($+0.1045$) | $+8.18$ ($+0.0639$) | $+9.65$ ($+0.0377$) | **$+12.06$** ($+0.0236$) | Sublinear $+c T^{1/3}$ ($c_\infty = 0$) |
| `Amp  SR(1) \| SR(4)` | $+3.92$ ($+0.0613$) | $+1.12$ ($+0.0088$) | **$-2.64$** ($-0.0103$) | **$-11.33$** ($-0.0221$) | Flips negative ($C > C_{\mathrm{crit}}^{\mathrm{hyb}}$!) |
| `Amp  SR(1) \| SR(8)` | $-8.91$ ($-0.1392$) | $-19.87$ ($-0.1552$) | $-47.14$ ($-0.1841$) | **$-99.85$** ($-0.1950$) | Linear super-highway ($c_\infty < 0$) |
| `Mix  SR(1) \| Par(2.5)` | $-10.09$ ($-0.1577$) | $-21.68$ ($-0.1694$) | $-60.00$ ($-0.2344$) | **$-147.08$** ($-0.2873$) | Accelerating super-highway! |
| `Diag Riesz(0.35)` ($\gamma < 1$) | $-4.05$ ($-0.0633$) | $-11.20$ ($-0.0875$) | $-17.68$ ($-0.0691$) | **$-38.59$** ($-0.0754$) | Diagonal super-highway ($m_{\mathrm{hyb}} = -\infty$) |
| `Diag Riesz(0.70)` ($\gamma < 1$) | $+1.41$ ($+0.0221$) | **$-1.60$** ($-0.0125$) | **$-4.12$** ($-0.0161$) | **$-7.31$** ($-0.0143$) | Flips negative despite $\mathcal{I}_{128} = +10.55 > 0$! |
| `Diag Riesz(1.20)` ($\gamma > 1$) | $+3.17$ ($+0.0496$) | $+3.92$ ($+0.0306$) | $+2.20$ ($+0.0086$) | **$+8.54$** ($+0.0167$) | Short-range integrable ($c_\infty = 0$) |

**Table 2D-2: Crossing-frequency cutoff $\mathbb{E}[(M^{(N)}_{D|E})_{0, 256}(0, 0)]$ (interface communication allowed only every $256/N$ steps):**

| Pair $(D \mid E)$ at $T = 256$ | $N = 1$ | $N = 4$ | $N = 16$ | $N = 32$ | $N = 64$ | $N = 256$ (unrestricted) |
|---|---:|---:|---:|---:|---:|---:|
| `Diag SR(1) \| SR(1)` | $+14.10$ | $+13.56$ | $+11.68$ | $+11.77$ | $+11.64$ | **$+10.47$** (bounded $> 0$) |
| `Amp  SR(1) \| SR(8)` | $+16.33$ | $+15.97$ | $+13.85$ | $+11.30$ | $+4.45$ | **$-45.10$** (plunges $< 0$) |
| `Mix  SR(1) \| Par(2.5)` | $+15.39$ | $+9.93$ | $+0.17$ | **$-14.46$** | **$-32.09$** | **$-63.73$** (plunges $< 0$) |

*(Note two sharp quantitative findings from Table 2D-1/2D-2 and Experiment 2B/2C: (i) the unrestricted hybrid threshold $C_{\mathrm{crit}}^{\mathrm{hyb}} \approx 3.5$ is dramatically lower than the deterministic-return 1-step threshold $C_{\mathrm{crit}}^{\mathcal{I}} > 4.0$, because the unrestricted geodesic switches at optimal random times rather than paying deterministic point-to-point return penalties — already at `Amp SR(1)|SR(4)`, every $\mathcal{I}_\tau > 0$ while $M_{D|E}(0, 512) = -11.33 < 0$; (ii) on diagonal `Riesz(0.35)` and `Riesz(0.70)`, $\mathcal{I}_{128} = +9.74, +10.55 > 0$, yet the unrestricted diagonal hybrid $M_{D_\gamma|D_\gamma}$ still flips to a strictly negative linear super-highway, confirming Theorem 5!)*

---

## 5. Unified Diagnosis: Dual Semi-Continuity Walls and What Actually Remains

Placing `Track 282 Thm 3` and `Track 292 Thm 5` side by side reveals an exact mirror-image obstruction:

| Throat | Natural continuum functional | Value on diagonal $E = D$ | Value along heteroclinic $E_j \to D$ ($h_*(j) \downarrow 0$) | Semi-continuity on $\mathcal{R}^2$ | Explicit counterexample realizing the jump |
|---|---|---|---|---|---|
| **`Track 282 Thm 3`** ($\mu_P^{(D, E)}$) | $L^2$-density energy $\mathcal{E}(D, E) = \sup_{r > 0} E_r(D, E)$ | $+\infty$ ($\mu_P^{(D,D)} \perp \mathrm{Leb}_2$, $D_2 < 2$) | Finite $\asymp q_D(h_*(j))^{-3} \to +\infty$ ($\mu_P^{(D,E_j)} \ll \mathrm{Leb}_2$) | **Lower** semi-continuous ($\liminf \mathcal{E}_j \ge +\infty$ holds!) | `Track 281` 2D wavelets, 1D/2D fBM, `Osc-Riesz`, `Osc-Pareto` |
| **`Track 292 Thm 5`** ($M_{D|E}$) | Macroscopic hybrid cost $\mathcal{M}_1(D, E) = \inf_{N \ge 1} \mathcal{M}_1^{(N)}(D, E)$ | $\mu_D(1) \ge c_* > 0$ (finite under `(A3)`) | $-\infty$ a.s. for every $j \ge 1$ (explodes at $N \gg 1/h_*(j)$!) | **Upper** semi-continuous ($\limsup \mathcal{M}_{1,j} \le \mu_D(1)$ holds!) | `Osc-Pareto`($7.5, 8.5$) (has `(A1)`–`(A4)` + FKG!), plus $E = R_C D$ |

**Bottom line:**
1. **`Track 282 Thm 3` is 100% sound and sharp**, and combined with `Track 177 Thm 11.1` isolates $Q_D(r)/Q_E(r) \to 0$ as the sole possible escape channel; however, singularity of $\mu_P^{(D, E)}$ is provably **not** locally stable under $E_j \to D$ (both topologically and in explicit Gaussian/wavelet/`Osc-Pareto` models).
2. **The continuum spatial-interface hybrid metric $M_{D|E}$ (`Track 292 Thm 5`) genuinely creates an instantaneous $O(1)$-scale macroscopic collapse to $-\infty$** from *any* arbitrarily small escape scale $h_*(j) \downarrow 0$, bypassing fixed-scale continuity in the direction of **upper semi-continuity** — yet this still produces **zero contradiction** with $E_j \to D$ and is explicitly realized by `Osc-Pareto`($7.5, 8.5$) (and by trivial parabolic amplitude rescaling $R_C D$).
3. Any proof of $\kappa_- = \kappa_+$ through either throat must therefore supply an **orbital no-escape / amplitude-rigidity mechanism** (ruling out $q_{E_j}(h)/q_D(h) \to \infty$ as $h \downarrow 0$ for $E_j$ close to a recurrent $D \in \mathcal{R}$) that simultaneously deploys `(A3)` separated-region spatial independence, `(A4)` exact $q=2$ shear, and `(A6)` stretched-exponential fast tails — or directly couples the two scales inside the **same** microscopic 3D FPP environment.

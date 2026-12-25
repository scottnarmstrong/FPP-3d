# Track 330 (Round 26 · Squad 2 · Neon #6): Dynamic / Scale-Modulated Defect Competition (`Defects v1` + `switchcost.tex`)

## 0. Executive Verdict

**Verdict: $\kappa_- = \kappa_+$ is NOT proved, and NO purely single-environment modulated-tube, confinement-subadditivity, or static/periodic-defect inequality can force a non-trivial constraint between $\mathsf{c}(R_1)$ and $\mathsf{c}(R_2)$ (for $R_1 \ll R_2$) beyond the existing two-power bounds.**

Specifically, combining `papers/defects-v1/defects.tex` (`Defects v1`) with `research/gaussian-bounds/switchcost.tex` (`switchcost`) yields **five rigorous results** — three unconditional on the Lean-verified inputs `(I1)`–`(I4)` of `Defects v1`, one bridging `Defects v1` and `switchcost` at positive exponential tilt, and one sharp testbed/barrier audit against `Osc-Riesz` and `Osc-Pareto` — all verified live in single-core $2+1$D (3D) directed parabolic FPP:

| Result | Inputs Required | Status & Core Mathematical Content | Passes `Osc-Riesz`? | Passes `Osc-Pareto`? |
|---|---|---|---|---|
| **Theorem 1** (§2) | Lean `(I1)`–`(I3)` + `(I4)` (`Defects v1` only) | **Multiscale Confinement Algebra & Sparse Periodic Block-Tube Defects.** Fixes exact confinement direction ($\theta(\kappa) = \frac{2(1-\kappa)}{1+\kappa}$ is *decreasing* in $\kappa$, so rougher scales have *larger* $\mathsf{c}(R)$ at fixed $R$). Proves exact scaling across all regimes for periodic iris gates $\mathsf{c}_{\mathrm{gate}}(R, L) \asymp \min(\mathsf{c}(R), \mathsf{c}(w(L)))$, modulated sausage tubes $\mathsf{c}_{\mathrm{mod}}(R_1, L_1; R_2, L_2) \asymp \max(\frac{L_1}{P}\mathsf{c}(R_1), \mathsf{c}(R_2), \mathsf{c}_{\mathrm{gate}}(R_1, P))$, finite-length convergence $0 \le \frac{\mathbb{E}[T_R(0, n e_1)]-n}{n} - \mathsf{c}(R) \le C \frac{a(\ell_R)}{n}$ ($n \ge \ell_R$), and sparse periodic block-tube threshold $u_c(R, L, P) \asymp \max(\mathsf{c}(R), a(P)/L)$ (**local binding with global unbinding** when $\mathsf{c}(R) \ll u \ll a(P)/L$). | **Yes** (no constraint on $\kappa_- < \kappa_+$) | **Yes** (no constraint on $\kappa_- < \kappa_+$) |
| **Theorem 2** (§3) | Lean `(I1)`–`(I4)` (`Defects v1` only) | **Exact Doubling Characterization of $\kappa_- = \kappa_+$ via Power-Law Traps.** Proves that $\kappa_- = \kappa_+$ is *equivalent* to uniform small-$u$ doubling $\mathsf{g}(W_{n, 2u}^\theta) \le C(\theta)\mathsf{g}(W_{n, u}^\theta)$ holding for all $\theta \in (1, 2098/1149) \setminus \{\theta_c\}$ (with $\mathsf{g} \equiv 0$ for $\theta > \theta_c$), and $\kappa_* = \kappa^*$ is equivalent to small-$u$ doubling of $\mathsf{g}(u V_\theta)$ for all $\theta < \theta_c$. When $\kappa_- < \kappa_+$, every $\theta \in (\theta_+, \theta_-)$ exhibits super-polynomial staircase collapse $\mathsf{g}(W_{n_k, 2u_k}^\theta) / \mathsf{g}(W_{n_k, u_k}^\theta) \to +\infty$, fully consistent with convexity of $u \mapsto \mathsf{g}(u V_\theta)$. | **Yes** (staircase occurs) | **Yes** (staircase occurs) |
| **Theorem 3** (§4) | Lean `(I4)` only (`Defects v1` only — **no** `gaussian-bounds` inputs!) | **Zero-Temperature Non-Adaptive Alternation Theorem.** Eliminates exponential tilt, adaptive policies, and all `harmonic`/`terminalsites`/`sensitivity` assumptions from `switchcost`. Using a universal $\alpha_0 \in \mathbb{N}$, the **deterministic periodic alternating field** $M^{(\tau, \alpha_0)}(A, B)$ ($\alpha_0 \tau$ slabs of $A$, $\tau$ slabs of $B$) obeys $M^{(\tau, \alpha_0)}(D, D) \stackrel{d}{=} D$ ($\mathbb{E}[M^{(\tau, \alpha_0)}_{0, 1}(0, 0)] = m_D(1) > 0$) on the diagonal, yet plunges to $\mathbb{E}[M^{(\tau, \alpha_0)}_{0, 1}(0, 0)] \le -\frac{1}{4(\alpha_0+1)} \frac{a_B(\tau)}{\tau} \to -\infty$ whenever $a_A(\tau)/a_B(\tau) \le \varepsilon_*$ (with **zero** $\log(1/\tau)$ loss). Also computes the exact non-adaptive `switchcost` overlap $\Gamma_{\mathrm{det}}(A, B) = \frac{J(A, B)^2}{J(A, A) J(B, B)}$ and gives a Sidon-set counterexample to $\Gamma_{\mathrm{det}} \ge 1$. | **Yes** (asymptotic independence at large $R$) | **Yes** (**works even where `switchcost` has $p = \infty$!**) |
| **Theorem 4** (§5) | `Defects v1` + `switchcost`/`harmonic`/`given` | **Tilted Confinement Phase Diagram & Collapse of the 3D Unbinding Transition at Every $\beta > 0$.** Establishes the exact two-regime confined pressure $p_D(\lambda; R)$ (narrow tube: $-\lambda \mathsf{c}_D(R) < 0$; wide tube: $p_D(\lambda) - \frac{j_{0,1}^2}{2\lambda R^2} > 0$, universal independent of $\kappa$; zero-pressure radius $R_0(D; \lambda) \asymp (\lambda p_D(\lambda))^{-1/2}$). Proves via `switchcost`'s harmonic martingale + 2D first-return renewal that the strictly positive zero-temperature critical line strength $u_c(0) > 0$ of `Defects v1` Theorem A **collapses to $u_c(\beta) = 0$ at every positive tilt $\beta > 0$** (even for periodically sparse tubes!), with essential singularity $\Delta p(\beta; u) \ge p(\beta) e^{-C/(\beta^2 u)}$ reconciling $p(\beta; u) > p(\beta; 0)$ with $\mathsf{g}(u \mathbf{1}_{\mathcal{T}}) = \lim_{\beta \downarrow 0} \frac{\Delta p(\beta; u)}{\beta} = 0$. | **Yes** (Gaussian tails) | **Fails** ($p(\beta) = \infty$, drops `(A6)`) |
| **Theorem 5** (§6) | Structural Audit | **Barrier & Testbed Audit (`Osc-Riesz`, `Osc-Pareto`, `Osc-$q$-Shape`).** Proves that `Defects v1` Theorems A–C, Prop 3.3, Prop 3.7, Prop 5.1, Prop 5.5, and Theorems 1–3 hold on both `Osc-Riesz`($0.65, 0.80$) and `Osc-Pareto`($7.5, 8.0$); proves why confinement subadditivity, parallel-tube packing in $\mathcal{T}^{R_2}$, convexity of $p(\beta; R)$, and Proposition 3.7 cannot constrain $\mathsf{c}(R_1)$ vs $\mathsf{c}(R_2)$ or prove `switchcost`'s $\log \mathcal{V}_n(\lfloor\sqrt{n}\rfloor/n) = o(\sqrt{n})$; and isolates the exact remaining gap. | Audit | Audit |

---

## 1. Exact Scaling Direction of Confinement Cost $\mathsf{c}(R)$ and Notation

We work in the smooth isotropic 3D FPP model of [defects.tex](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/FPP-3d/papers/defects-v1/defects.tex) (§2), with normalized time constant $1$, standard deviation $a(n) = \mathrm{sd}(T(0, n e_1))$, excess mean $m(n) = \mathbb{E}[T(0, n e_1)] - n \asymp a(n)$, transverse wandering scale $w(n) = \sqrt{n\, a(n)}$, and Lean-verified two-power ratio bounds `(I1)`:
$$
c\Big(\frac{N}{n}\Big)^{\beta_0} \;\le\; \frac{a(N)}{a(n)} \;\le\; C\Big(\frac{N}{n}\Big)^{\beta_1} \qquad (N \ge n \ge N_0), \qquad \frac{50}{1099} < \beta_0 \le \beta_1 < \frac{1}{3}.
$$
We distinguish carefully between the **pointwise** log-growth exponents
$$
\kappa_* := \liminf_{n \to \infty} \frac{\log a(n)}{\log n}, \qquad \kappa^* := \limsup_{n \to \infty} \frac{\log a(n)}{\log n},
$$
and the **uniform ratio** (ergodic extremal) exponents
$$
\kappa_- := \lim_{r \to \infty} \inf_{n \ge N_0} \frac{\log(a(r n)/a(n))}{\log r}, \qquad \kappa_+ := \lim_{r \to \infty} \sup_{n \ge N_0} \frac{\log(a(r n)/a(n))}{\log r},
$$
satisfying $\beta_0 \le \kappa_- \le \kappa_* \le \kappa^* \le \kappa_+ \le \beta_1$.

### Checking the Exact Direction of $\mathsf{c}(R)$

By `Defects v1` Theorem B(1) (Proposition 5.1), for every $\ell \ge N_0'$ and $R = w(\ell) = \sqrt{\ell\, a(\ell)}$,
$$
c\,\frac{a(\ell)}{\ell} \;\le\; \mathsf{c}(R) \;\le\; C\,\frac{a(\ell)}{\ell} \;=\; C\,\frac{R^2}{\ell^2}. \tag{1.1}
$$
If $a(\ell) \approx \ell^\kappa$ near scale $\ell$, then $R = w(\ell) \approx \ell^{(1+\kappa)/2}$, so the longitudinal wall-hitting scale is $\ell(R) \approx R^{2/(1+\kappa)}$, and substituting into (1.1) yields
$$
\mathsf{c}(R) \;\approx\; \frac{R^2}{\ell(R)^2} \;\approx\; R^{-\theta(\kappa)}, \qquad \theta(\kappa) := \frac{2(1 - \kappa)}{1 + \kappa}. \tag{1.2}
$$
**Exact direction:** Because $\kappa \mapsto \theta(\kappa)$ is **strictly decreasing** on $(0, 1)$ (running from $\theta(0) = 2$ down to $\theta(1/3) = 1$), at a **fixed large radius $R$**:
- **Rough scales** ($\kappa$ larger, larger $a(\ell)$ and larger transverse wandering $w(\ell)$) have a **shorter** wall-hitting length $\ell(R) \approx R^{2/(1+\kappa)}$, smaller decay exponent $\theta_+ = \theta(\kappa_+)$, and therefore a **LARGER confinement cost $\mathsf{c}(R) \approx R^{-\theta_+}$**.
- **Flat scales** ($\kappa$ smaller, smaller $a(\ell)$ and smaller $w(\ell)$) have a **longer** wall-hitting length $\ell(R) \approx R^{2/(1+\kappa)}$, larger decay exponent $\theta_- = \theta(\kappa_-)$, and therefore a **SMALLER confinement cost $\mathsf{c}(R) \approx R^{-\theta_-}$**.

Equivalently, $\mathsf{c}(R)$ inverts the ordering of $a(\ell)$ as a function of the *decay exponent*: $a(n) \ge c n^\kappa \iff \mathsf{c}(R) \ge c' R^{-\theta(\kappa)}$ (`Defects v1` Remark 5.3). Furthermore, for any two radii $R_1 < R_2$ with $w(\ell_i) = R_i$, eliminating $\ell_2/\ell_1$ from (1.1) via $R^2 / \mathsf{c}(R) \asymp \ell(R)^2$ gives
$$
c\Big(\frac{R_2}{R_1}\Big)^{\theta(\beta_1)} \;\le\; \frac{\mathsf{c}(R_1)}{\mathsf{c}(R_2)} \;\le\; C\Big(\frac{R_2}{R_1}\Big)^{\theta(\beta_0)}, \tag{1.3}
$$
and $\kappa_- = \kappa_+$ is **100% equivalent** to equality of the two-scale ratio exponents of $\mathsf{c}(R)$:
$$
\lim_{\lambda \to \infty} \inf_{R \ge 1} \frac{\log(\mathsf{c}(R)/\mathsf{c}(\lambda R))}{\log \lambda} \;=\; \lim_{\lambda \to \infty} \sup_{R \ge 1} \frac{\log(\mathsf{c}(R)/\mathsf{c}(\lambda R))}{\log \lambda}.
$$

In any continuum directed limit field $D \in \mathcal{R}$ (`Defects v1` §2.3), defining the confined passage time $D^{(r)}_{s, t}(x, y) := \inf\{A_D(X; [s, t]) : X \in C([s, t], \overline{B}(0, r)),\, X_s = x,\, X_t = y\}$ and the **continuum confinement cost** $\mathsf{c}_D(r) := \lim_{t \to \infty} \frac{1}{t}\mathbb{E}[D^{(r)}_{0, t}(0, 0)] = \inf_{t > 0} \frac{1}{t}\mathbb{E}[D^{(r)}_{0, t}(0, 0)]$, the RG zoom $D^{[\ell]}_{s, t}(x, y) = a_D(\ell)^{-1} D_{\ell s, \ell t}(w_D(\ell) x, w_D(\ell) y)$ yields the exact identity
$$
\mathsf{c}_D\big(w_D(\ell) r\big) \;=\; \frac{a_D(\ell)}{\ell}\, \mathsf{c}_{D^{[\ell]}}(r), \qquad \mathsf{c}_E(1) \in [c_*, C_*] \subset (0, \infty) \quad \forall E \in \mathcal{R}. \tag{1.4}
$$

---

## 2. Theorem 1: Multiscale Confinement Algebra & Sparse Periodic Block-Tube Defects

We compute the exact asymptotic costs and binding thresholds of longitudinally modulated tubes, periodic iris gates, finite-length confined tubes, and sparse periodic block-tube defects, unconditionally from Lean inputs `(I1)`–`(I4)`.

### Statement of Theorem 1

Let $N_0' \ge 2 N_0$ be as in `Defects v1` Proposition 5.1 (so $w(\ell) \le \ell$ and $8 a(\ell) \le \ell$ for $\ell \ge N_0'$). For any radius $R \ge w(N_0')$, let $\ell_R \ge N_0'$ denote any solution of $w(\ell_R) = R$ (all solutions are uniformly comparable by `(I1)`).

1. **(Finite-length confinement convergence.)** Uniformly over $R \ge w(N_0')$ and $n \ge N_0'$:
   - For $n \le \ell_R$:
     $$
     0 \;\le\; \frac{\mathbb{E}[T_R(0, n e_1)] - n}{n} - \frac{m(n)}{n} \;\le\; C\,\frac{a(n)}{n}\, \exp\!\left(-c\Big(\frac{R}{w(n)}\Big)^2\right), \qquad \text{so } \frac{\mathbb{E}[T_R(0, n e_1)] - n}{n} \asymp \frac{a(n)}{n}. \tag{2.1}
     $$
   - For $n \ge \ell_R$:
     $$
     0 \;\le\; \frac{\mathbb{E}[T_R(0, n e_1)] - n}{n} - \mathsf{c}(R) \;\le\; C\,\frac{a(\ell_R)}{n}. \tag{2.2}
     $$
2. **(Periodic iris gates.)** For $R \ge w(N_0')$ and spacing $L \ge N_0'$, let $\Pi_k(R) := \{k L\} \times \overline{B}(0, R)$ and let $T_{\mathrm{gate}}(R, L; m)$ be the infimum of $\int_\gamma \rho\, ds$ over curves from $0$ to $m L e_1$ that visit $\Pi_0(R), \Pi_1(R), \dots, \Pi_m(R)$ in order. Then $m \mapsto \mathbb{E}[T_{\mathrm{gate}}(R, L; m)]$ is subadditive, and $\mathsf{c}_{\mathrm{gate}}(R, L) := \lim_{m \to \infty} \frac{\mathbb{E}[T_{\mathrm{gate}}(R, L; m)]}{m L} - 1$ satisfies
   $$
   c\,\frac{a(\max(\ell_R, L))}{\max(\ell_R, L)} \;\le\; \mathsf{c}_{\mathrm{gate}}(R, L) \;\le\; C\,\frac{a(\max(\ell_R, L))}{\max(\ell_R, L)}, \qquad \text{i.e. } \mathsf{c}_{\mathrm{gate}}(R, L) \asymp \min\!\big(\mathsf{c}(R),\, \mathsf{c}(w(L))\big). \tag{2.3}
   $$
3. **(Periodically modulated "sausage" tube.)** Let $w(N_0') \le R_1 < R_2$ (with $\ell_1 < \ell_2$), $L_1, L_2 \ge N_0'$, $P := L_1 + L_2$, and set $R(x_1) = R_1$ if $x_1 \bmod P \in [0, L_1]$ and $R(x_1) = R_2$ otherwise. Let $\mathsf{c}_{\mathrm{mod}}(R_1, L_1; R_2, L_2) := \lim_{m \to \infty} \frac{1}{m P}\mathbb{E}[T_{R(\cdot)}(0, m P e_1)] - 1$. Then uniformly across **all** regimes of $(R_1, L_1, R_2, L_2)$:
   $$
   \mathsf{c}_{\mathrm{mod}}(R_1, L_1; R_2, L_2) \;\asymp\; \max\!\left(\frac{L_1}{P}\,\mathsf{c}(R_1),\;\; \mathsf{c}(R_2),\;\; \mathsf{c}_{\mathrm{gate}}(R_1, P)\right). \tag{2.4}
   $$
4. **(Sparse periodic block-tube defect — quantitative multiscale extension of `Defects v1` Proposition 3.7.)** For $R \ge w(N_0')$, $L \ge \ell_R$, $P \ge 2 L$, and $u \in [0, \sigma_-/2]$, define the $P$-periodic block-tube defect
   $$
   W_{R, L, P, u}(x_1, x_\perp) := u \cdot \mathbf{1}_{\{|x_\perp| \le R\}} \cdot \mathbf{1}_{\{x_1 \bmod P \in [0, L]\}},
   $$
   and let $u_c(R, L, P) := \sup\{u \in [0, \sigma_-/2] : \mathsf{g}(W_{R, L, P, u}) = 0\}$. There exist constants $\varepsilon_1 > 0$ and $C_1 < \infty$ (depending only on the model) such that:
   - **(Non-binding):** Whenever $u \le \min\big(\sigma_-/2,\; \varepsilon_1 \max(\mathsf{c}(R),\, a(P)/L)\big)$, we have $\mathsf{g}(W_{R, L, P, u}) = 0$. In particular, whenever $\mathsf{c}(R) \ll u \le \varepsilon_1 a(P)/L$, the defect **locally binds** inside each active block $[mP, mP + L]$ yet **globally unbinds** ($\mathsf{g} = 0$).
   - **(Binding):** Whenever $C_1 \max(\mathsf{c}(R),\, a(P)/L) < u \le \sigma_-/2$, we have $\mathsf{g}(W_{R, L, P, u}) > 0$.

### Proof of Theorem 1

**(1) Finite-length confinement.**
- For $n \le \ell_R$: let $\mathcal{H}$ be the event of `(I3)` for $(0, n e_1)$ with $H = R / w(n) \ge c$, so $\mathbb{P}(\mathcal{H}^c) \le 2 e^{-H^2/C}$. On $\mathcal{H}$, every free geodesic of $\rho$ stays in $\mathcal{T}^R$, so $T_R(0, n e_1) = T(0, n e_1)$. Off $\mathcal{H}$, decompose $T_R(0, n e_1) - T(0, n e_1)$ using the dyadic chain of `Defects v1` Proposition 5.1 Step 1 (with $n$ in place of $\ell$ and $H_i = R / w(2^{-i} n) \ge c H 2^{i(1+\beta_0)/2}$):
  $$
  0 \;\le\; \mathbb{E}[T_R(0, n e_1) - T(0, n e_1)] \;\le\; \sum_{i=0}^{i_1} \mathbb{P}(F_i^c)^{1/2} \| \Sigma_{i+1} - n \|_2 + \sigma_+ n\,\mathbb{P}(F_{i_1}^c) \;\le\; C\, a(n)\, e^{-c (R/w(n))^2},
  $$
  giving (2.1).
- For $n \ge \ell_R$: subadditivity gives $\mathbb{E}[T_R(0, n e_1)] \ge n(1 + \mathsf{c}(R))$. For the upper bound, set $f_R(m) := \mathbb{E}[T_R(0, m e_1)] - m(1 + \mathsf{c}(R)) \ge 0$. First we establish the **confined dyadic fan bound**:
  $$
  \mathbb{E}\Big[\max_{|x| \le R} T_R\big((0, x),\, \ell_R e_1\big)\Big] \;\le\; \ell_R + C_4\, a(\ell_R). \tag{2.5}
  $$
  To prove (2.5), let $\ell_i := 2^{-i}\ell_R$ ($0 \le i \le i_1$, with $\ell_{i_1} \in [N_0, 2 N_0)$), fix a large model constant $C_0$, and define radial inward clearances $\theta_i := \min\big(\frac{1}{2},\; C_0 \sqrt{1 + i}\, \frac{w(\ell_i)}{R}\big)$ (with $\theta_0 := 1$, so $(1 - \theta_0) R = 0$). For each $|x| \le R$, put $x_0 := 0$ and for $1 \le i \le i_1$ let $x_i$ be a point of the grid $(\frac{1}{4}\theta_i R)\mathbb{Z}^2 \cap \overline{B}(0, (1 - \theta_i) R)$ closest to $(1 - \theta_i) x$, and set $P_i := (\ell_R - \ell_i, x_i) \in \mathcal{T}^R$. Notice that:
  1. *(Boundary clearance):* Every point of the segment $[P_i, P_{i+1}]$ lies at transverse distance $\ge \frac{1}{2}\theta_{i+1} R \ge c C_0 \sqrt{1 + i}\, w(\ell_{i+1})$ from $\partial \mathcal{T}^R$ for $i \ge i_0$ (for the finitely many $i < i_0$, use `Defects v1` Proposition 5.1 Step 1 inside $\mathcal{T}^R$ with $H \ge c$). Thus by `(I3)` and Proposition 5.1 Step 1, for each pair $(P_i, P_{i+1})$, $\|T_R(P_i, P_{i+1}) - |P_{i+1} - P_i|\|_{\psi_1} \le C a(\ell_{i+1}) \le C' 2^{-\beta_0 i} a(\ell_R)$, with failure probability of staying inside $\mathcal{T}^R$ bounded by $2 e^{-c C_0^2(1 + i)}$ (which beats the $C 2^{4i}$ pair count for $C_0$ large).
  2. *(Kinetic cost & entropy):* $|x_{i+1} - x_i| \le C \theta_i R \le C C_0 \sqrt{1 + i}\, w(\ell_i)$, so $|P_{i+1} - P_i| \le \ell_{i+1} + \frac{|x_{i+1} - x_i|^2}{2\ell_{i+1}} \le \ell_{i+1} + C'(1 + i) a(\ell_i) \le \ell_{i+1} + C''(1 + i) 2^{-\beta_0 i} a(\ell_R)$. Moreover, the grid mesh satisfies $\frac{1}{4}\theta_i R \ge c w(\ell_i)$, so at level $i$ there are at most $C (R/w(\ell_i))^2 \le C 2^{2i}$ grid points (and $\le C 2^{4i}$ pairs). By `Defects v1` Eq. (2.8), $\mathbb{E}[\max_{(P_i, P_{i+1})} T_R(P_i, P_{i+1})] \le \ell_{i+1} + C'''(1 + i) 2^{-\beta_0 i} a(\ell_R)$.
  3. *(Terminal segment):* At $i = i_1$, $|x - x_{i_1}| \le C \theta_{i_1} R \le C C_0 \sqrt{1 + i_1}\, w(\ell_{i_1}) \le C' \sqrt{\log \ell_R} \le C'' a(\ell_R)$, and the straight segment in $\overline{B}(0, R)$ from $(0, x)$ to $P_{i_1}$ stays in $\mathcal{T}^R$ and has cost at most $\sigma_+ (\ell_{i_1} + |x - x_{i_1}|) \le C''' a(\ell_R)$.
  Summing over $0 \le i < i_1$ and adding the terminal segment proves (2.5).

  Now let $n_0 \ge 4\ell_R$ and define the sequence $n_k := 2^k(n_0 - 2\ell_R) + 2\ell_R$, which satisfies $n_{k+1} = 2(n_k - \ell_R)$ and $n_k \asymp 2^k n_0$. Splitting a geodesic of $T_R(0, n_{k+1} e_1)$ at its first hitting point $z \in \{n_k - \ell_R\} \times \overline{B}(0, R)$ of the midplane $\{x_1 = n_k - \ell_R\}$ gives
  $$
  T_R(0, n_{k+1} e_1) \;\ge\; T_R\big(0, (n_k - \ell_R, z)\big) + T_R\big((n_k - \ell_R, z),\, n_{k+1} e_1\big).
  $$
  By the triangle inequality inside $\mathcal{T}^R$, $T_R(0, (n_k - \ell_R, z)) \ge T_R(0, n_k e_1) - \max_{|x| \le R} T_R((n_k - \ell_R, x), n_k e_1)$ and $T_R((n_k - \ell_R, z), n_{k+1} e_1) \ge T_R((n_k - 2\ell_R) e_1, n_{k+1} e_1) - \max_{|x| \le R} T_R((n_k - 2\ell_R) e_1, (n_k - \ell_R, x))$. Since $n_{k+1} - (n_k - 2\ell_R) = n_k$, taking expectations and applying stationarity together with (2.5) yields
  $$
  \mathbb{E}[T_R(0, n_{k+1} e_1)] \;\ge\; 2\,\mathbb{E}[T_R(0, n_k e_1)] - 2\ell_R - 2 C_4\, a(\ell_R).
  $$
  Subtracting $n_{k+1}(1 + \mathsf{c}(R)) = 2 n_k(1 + \mathsf{c}(R)) - 2\ell_R - 2\ell_R \mathsf{c}(R)$ from both sides cancels $-2\ell_R$ identically and (using $\mathsf{c}(R) \ge 0$) gives
  $$
  f_R(n_{k+1}) \;\ge\; 2 f_R(n_k) - 2 C_4\, a(\ell_R) \quad \Longleftrightarrow \quad \frac{f_R(n_k)}{2^k} - \frac{f_R(n_{k+1})}{2^{k+1}} \;\le\; \frac{C_4\, a(\ell_R)}{2^k}.
  $$
  Since $f_R(n_k) / n_k \to 0$ as $k \to \infty$ (definition of $\mathsf{c}(R)$) and $n_k \asymp 2^k n_0$, we have $f_R(n_k) / 2^k \to 0$. Summing over $k \ge 0$ gives $f_R(n_0) \le 2 C_4 a(\ell_R)$ for every $n_0 \ge 4\ell_R$ (and for $\ell_R \le n_0 < 4\ell_R$, subadditivity of $\ell_R$-blocks already gives $f_R(n_0) \le C a(\ell_R)$). Dividing by $n$ proves (2.2).

**(2) Periodic iris gates.** Subadditivity of $m \mapsto \mathbb{E}[T_{\mathrm{gate}}(R, L; m)]$ holds because $(k L, 0) \in \Pi_k(R)$ for every $k$, so concatenating optimal curves from $0$ to $m_1 L e_1$ and from $m_1 L e_1$ to $(m_1 + m_2) L e_1$ produces an admissible curve visiting all $\Pi_k(R)$ in order.
- *Upper bound:* Restricting to curves passing through $(k L, 0)$ gives $\mathsf{c}_{\mathrm{gate}}(R, L) \le m(L)/L \le C a(L)/L \asymp \mathsf{c}(w(L))$. Restricting to curves in $\mathcal{T}^R$ gives $T_{\mathrm{gate}}(R, L; m) \le T_R(0, m L e_1)$, hence $\mathsf{c}_{\mathrm{gate}}(R, L) \le \mathsf{c}(R)$.
- *Lower bound:* Let $s_0 \ge 1$ be the universal constant in `Defects v1` Proposition 5.1 Step 2 such that $c_1 a((s_0 + 2)\ell) - 2 C_3 a(\ell) \ge \frac{c_1}{2} a((s_0 + 2)\ell)$ for all $\ell \ge N_0'$.
  - If $L \ge s_0 \ell_R$: cutting any admissible curve at its ordered visits to $\Pi_k(R)$ gives $T_{\mathrm{gate}}(R, L; m) \ge \sum_{k=1}^m M_k$, where $M_k = \min\{T(p, q) : p \in \Pi_{k-1}(R),\, q \in \Pi_k(R)\}$. By `Defects v1` Eq. (5.4)–(5.5),
    $$
    \mathbb{E}[M_1] \;\ge\; (L + 2\ell_R) + c_1\, a(L + 2\ell_R) - 2\ell_R - 2 C_3\, a(\ell_R) \;\ge\; L + \frac{c_1}{2}\, a(L + 2\ell_R) \;\ge\; L + c'\, a(L),
    $$
    giving $\mathsf{c}_{\mathrm{gate}}(R, L) \ge c' a(L)/L$.
  - If $L < s_0 \ell_R$: put $q := \lceil s_0 \ell_R / L \rceil \ge 1$ and $L' := q L \in [s_0 \ell_R, 2 s_0 \ell_R]$. Dropping all gates except multiples of $q$ gives $\mathsf{c}_{\mathrm{gate}}(R, L) \ge \mathsf{c}_{\mathrm{gate}}(R, L') \ge c' a(L')/L' \ge c'' a(\ell_R)/\ell_R \asymp \mathsf{c}(R)$.

**(3) Periodically modulated sausage tube.**
- *Lower bound:* Every admissible curve stays in $\mathcal{T}^{R_2}$ (giving $\mathsf{c}_{\mathrm{mod}} \ge \mathsf{c}(R_2)$) and passes through $\Pi_{k P}(R_1)$ in order (giving $\mathsf{c}_{\mathrm{mod}} \ge \mathsf{c}_{\mathrm{gate}}(R_1, P)$). It remains to prove $\mathsf{c}_{\mathrm{mod}} \ge c \frac{L_1}{P} \mathsf{c}(R_1)$ when $L_1 \ge K_0 \ell_1$ (for a large universal $K_0$, since if $L_1 < K_0 \ell_1$ then $\frac{L_1}{P} \mathsf{c}(R_1) \le C \frac{a(\ell_1)}{P} \le C' \mathsf{c}_{\mathrm{gate}}(R_1, P)$ is already dominated by the third term!). When $L_1 \ge K_0 \ell_1$: split each $L_1$-interval into $r := \lfloor L_1 / (s_0 \ell_1) \rfloor$ consecutive blocks of length $s_0 \ell_1$ inside $\mathcal{T}^{R_1}$ (each contributing $\ge s_0 \ell_1 + c' a(\ell_1)$ in expectation by `Defects v1` Prop 5.1 Step 2) and bound the remaining $L_2$-interval (plus remainder $< s_0 \ell_1$) from below using the fan bound Eq. (5.4)–(5.5): $\mathbb{E}[\min_{p \in \Pi_{kP+r s_0 \ell_1}(R_1),\, q \in \Pi_{(k+1)P}(R_1)} T(p, q)] \ge (P - r s_0 \ell_1) - 2 C_3 a(\ell_1)$. Choosing $K_0$ so that $c' r \ge 4 C_3$, the $L_1$-excess absorbs $-2 C_3 a(\ell_1)$ and yields $\mathsf{c}_{\mathrm{mod}} \ge \frac{c'}{2} \frac{L_1}{P} \mathsf{c}(R_1)$.
- *Upper bound:* Construct an admissible periodic test path passing through $(k P, 0)$ and $(k P + L_1, 0)$:
  - If $P \le \ell_1$: stay inside $\mathcal{T}^{R_1}$ everywhere $\implies \mathsf{c}_{\mathrm{mod}} \le \mathsf{c}(R_1) \asymp \mathsf{c}_{\mathrm{gate}}(R_1, P)$.
  - If $\ell_1 \le P \le \ell_2$: on $[kP, kP + L_1]$ use $T_{R_1}(0, L_1 e_1)$ (excess $\le L_1 \mathsf{c}(R_1) + C a(\ell_1) \le L_1 \mathsf{c}(R_1) + C' a(P)$ by (2.1)–(2.2)); on $[kP + L_1, (k+1)P]$ (length $L_2 \le \ell_2$) use $T_{R_2}(0, L_2 e_1)$ (excess $\le C a(L_2) \le C' a(P)$ by (2.1)). Dividing by $P$ gives $\mathsf{c}_{\mathrm{mod}} \le C \big(\frac{L_1}{P}\mathsf{c}(R_1) + \frac{a(P)}{P}\big)$.
  - If $P \ge \ell_2$: use $T_{R_1}(0, L_1 e_1)$ on $[kP, kP + L_1]$ (excess $\le L_1 \mathsf{c}(R_1) + C a(\ell_1)$) and $T_{R_2}(0, L_2 e_1)$ on $[kP + L_1, (k+1)P]$ (excess $\le L_2 \mathsf{c}(R_2) + C a(\ell_2)$). Since $a(\ell_1) \le C a(\ell_2) \asymp \ell_2 \mathsf{c}(R_2) \le P \mathsf{c}(R_2)$, dividing by $P$ gives $\mathsf{c}_{\mathrm{mod}} \le C(\frac{L_1}{P}\mathsf{c}(R_1) + \mathsf{c}(R_2))$.

**(4) Sparse periodic block-tube defect.**
- *Binding ($u > C_1 \max(\mathsf{c}(R), a(P)/L)$):* Test a curve alternating confined geodesics $T_R$ from $(mP, 0)$ to $(mP + L, 0)$ inside active blocks (expected cost $\le L(1 + \mathsf{c}(R)) + C a(\ell_R) - u L \le L + C' L \mathsf{c}(R) - u L$, since $L \ge \ell_R$) and free geodesics across inactive gaps $[mP + L, (m+1)P]$ (expected cost $(P - L) + m(P - L) \le P - L + C a(P)$). The net cost per period $P$ is at most $P + C' L \mathsf{c}(R) + C a(P) - u L < P$ for $u > C_1 \max(\mathsf{c}(R), a(P)/L)$, so $\mathsf{g}(W_{R, L, P, u}) > 0$.
- *Non-binding ($u \le \min(\sigma_-/2, \varepsilon_1 \max(\mathsf{c}(R), a(P)/L))$):*
  - If $u \le \varepsilon_1 \mathsf{c}(R)$, then $W_{R, L, P, u} \le u \mathbf{1}_{\mathcal{T}^R}$, so `Defects v1` Theorem B(2) gives $\mathsf{g}(W_{R, L, P, u}) = 0$.
  - Otherwise $u \le \varepsilon_1 a(P)/L$ (and $u \le \sigma_-/2$). Run the multiscale recursion of `Defects v1` Proposition 3.3 / Proposition 3.7 along intervals $I$ with endpoints in $P\mathbb{Z}$ and lengths $\ell = \ell_0' k^j$ ($j \ge 0$), where $k, \delta, \eta', \ell_0$ are the constants of Proposition 3.3 for $\eta = \eta_0$, and $\ell_0' := m_0 P$ with a universal integer $m_0 \ge 1$ chosen so that (a) $\ell_0' \ge \ell_0$ and (b) $\delta w(\ell_0') \ge c \delta m_0^{(1+\beta_0)/2} w(\ell_R) \ge w(\ell_R) = R$ for all $P \ge 2 L \ge 2 \ell_R \ge 2 N_0'$. By $P$-periodicity of $W_{R, L, P, u}$ and finite range of dependence ($2 < P$), the variables $R_{I_i}$ have identical laws for $|I_i| = \ell$ and are mutually independent within each residue class mod $M_0 = \lceil 2\Lambda \rceil + 4$. Moreover, $W_{R, L, P, u} = 0$ outside $\mathcal{T}^R \subset \mathcal{T}_I$ for all $\ell \ge \ell_0'$, so $E_\ell \equiv 0$ at all scales.
  - *Base scale check ($\ell = \ell_0'$):* Let $\gamma$ be a geodesic of $\rho_W$ with endpoints in $\mathcal{T}_I$ ($|I| = \ell_0' = m_0 P$). Its total length is $\le 2\Lambda m_0 P$, so it meets at most $C \Lambda m_0$ active blocks $B_m = [mP, mP + L] \times \overline{B}(0, R)$. Inside each active block $B_m$, letting $a_m, b_m \in \gamma \cap B_m$ be its first and last points in $B_m$, the sub-arc of $\gamma$ from $a_m$ to $b_m$ is a geodesic of $\rho_W \in [\sigma_-/2, \sigma_+]$, hence has length at most $\Lambda |a_m - b_m| \le \Lambda(L + 2 R) \le 3\Lambda L$ (since $R = w(\ell_R) \le \ell_R \le L$). Thus deterministically $R_I \le 3 C \Lambda^2 m_0 \cdot u L$, so
    $$
    \|R_I\|_{\psi_1} \;\le\; \frac{3 C \Lambda^2 m_0}{\log 2}\, u L \;\le\; \frac{3 C \Lambda^2 m_0 \varepsilon_1}{\log 2}\, a(P) \;\le\; \eta'\, a(\ell_0')
    $$
    for $\varepsilon_1$ small enough depending only on the model. Steps 3–4 of `Defects v1` Proposition 3.3 then propagate $\|R_I\|_{\psi_1} \le \eta' a(\ell)$ to all $\ell = \ell_0' k^j$ and yield $\mathbb{E}[T^W(0, \ell e_1)] > \ell$ for all $j \ge 0$, proving $\mathsf{g}(W_{R, L, P, u}) = 0$. $\square$

---

## 3. Theorem 2: Exact Doubling Characterization of $\kappa_- = \kappa_+$ via Power-Law Traps

Recall from `Defects v1` §5.3–§5.4 the power-law trap $V_\theta(r) = (1 + r^2)^{-\theta/2}$ and its scale-shifted family (for $n \ge N_0$, $u > 0$, $\theta \in (0, 2)$):
$$
W_{n, u}^\theta(r) := u\,\frac{a(n)}{n}\left(1 + \frac{r^2}{w(n)^2}\right)^{-\theta/2}, \qquad u_\theta(n) := w(n)^\theta \frac{a(n)}{n} = \big(a(n)\, n^{-\kappa_\theta}\big)^{1+\theta/2}, \qquad \kappa_\theta = \frac{2-\theta}{2+\theta}. \tag{3.1}
$$
`Defects v1` Theorem C showed that the unbinding threshold of $u V_\theta$ detects only the lower exponent $\kappa_* = \liminf \frac{\log a(n)}{\log n}$, and Proposition 5.5 showed that uniform non-binding of $W_{n, u}^\theta$ detects only the lower ratio exponent $\kappa_-$. We now prove that the **small-$u$ doubling property** of $\mathsf{g}(W_{n, u}^\theta)$ gives an **exact, unconditional characterization of $\kappa_- = \kappa_+$** (and $\mathsf{g}(u V_\theta)$ characterizes $\kappa_* = \kappa^*$).

### Statement of Theorem 2

Let $\theta_\pm := \frac{2(1 - \kappa_\pm)}{1 + \kappa_\pm} \in (1, \frac{2098}{1149})$ and $\theta_* := \theta(\kappa_*)$, $\theta^* := \theta(\kappa^*)$. Adopt the convention $x / 0 := +\infty$ for $x > 0$.

1. **(Equality $\kappa_- = \kappa_+$ forces uniform doubling away from $\theta_c$.)** Suppose $\kappa_- = \kappa_+ =: \kappa$, with $\theta_c := \theta(\kappa)$. Then for every $\theta \in (1, \frac{2098}{1149}) \setminus \{\theta_c\}$:
   - if $\theta > \theta_c$, there exists $u_0(\theta) > 0$ such that $\mathsf{g}(W_{n, u}^\theta) = 0$ for all $n \ge N_0$ and $u \in (0, u_0(\theta)]$;
   - if $\theta < \theta_c$, there exist $u_0(\theta) > 0$ and $C(\theta) < \infty$ such that $\mathsf{g}(W_{n, u}^\theta) > 0$ and
     $$
     \mathsf{g}(W_{n, 2 u}^\theta) \;\le\; C(\theta)\, \mathsf{g}(W_{n, u}^\theta) \qquad \forall\, n \ge N_0,\;\; \forall\, u \in (0, u_0(\theta)]. \tag{3.2}
     $$
2. **(Inequality $\kappa_- < \kappa_+$ forces super-polynomial staircase collapse on a whole open interval.)** Suppose $\kappa_- < \kappa_+$. Then for **every** $\theta \in (\theta_+, \theta_-)$, there exist sequences $n_k \ge N_0$ and $u_k \downarrow 0$ with $\mathsf{g}(W_{n_k, 2 u_k}^\theta) > 0$ such that
   $$
   \frac{\mathsf{g}(W_{n_k, 2 u_k}^\theta)}{\mathsf{g}(W_{n_k, u_k}^\theta)} \;\xrightarrow{\;k \to \infty\;}\; +\infty. \tag{3.3}
   $$
   In particular, **$\kappa_- = \kappa_+$ holds if and only if the exceptional set of $\theta \in (1, \frac{2098}{1149})$ for which $W_{n, u}^\theta$ is neither uniformly non-binding nor uniformly small-$u$ doubling contains at most one point.**
3. **(Pointwise exponents via unshifted $u V_\theta$.)** If $\kappa_* < \kappa^*$, then for every $\theta \in (\theta^*, \theta_*)$, the single trap family $u V_\theta$ obeys $\mathsf{g}(u V_\theta) > 0$ for all $u > 0$ AND
   $$
   \limsup_{u \downarrow 0} \frac{\mathsf{g}(2 u V_\theta)}{\mathsf{g}(u V_\theta)} \;=\; +\infty. \tag{3.4}
   $$
   Conversely, if $\mathsf{g}(u V_\theta)$ is doubling as $u \downarrow 0$ for every $\theta \in (1, \theta_*)$, then $\kappa_* = \kappa^*$.

### Proof of Theorem 2

**(1) Case $\kappa_- = \kappa_+ = \kappa$.** If $\theta > \theta_c$, then $\kappa_\theta < \kappa = \kappa_-$, so by definition of $\kappa_-$ there exist $c' > 0, \nu' > 0$ with $a(N)/a(n) \ge c' (N/n)^{\kappa_\theta + \nu'}$ for all $N \ge n \ge N_0$; `Defects v1` Proposition 5.5 immediately gives $\mathsf{g}(W_{n, u}^\theta) = 0$ for all $n \ge N_0$ and $u \le u_0(\theta)$.

If $\theta < \theta_c$, then $\kappa_\theta > \kappa = \kappa_+$, so there exist $0 < c_0 \le C_0 < \infty$ and $0 < \nu_1 \le \nu_2 < \infty$ such that for all $N \ge n \ge N_0$:
$$
c_0 \Big(\frac{N}{n}\Big)^{-\nu_2} \;\le\; \frac{u_\theta(N)}{u_\theta(n)} \;\le\; C_0 \Big(\frac{N}{n}\Big)^{-\nu_1}. \tag{3.5}
$$
(The lower bound uses `(I1)` with $\nu_2 = (\kappa_\theta - \beta_0)(1 + \theta/2)$; the upper bound uses $\kappa_\theta > \kappa_+$ with $\nu_1 = \frac{1}{2}(\kappa_\theta - \kappa_+)(1 + \theta/2) > 0$.) Fix any $n \ge N_0$ and small $u \in (0, u_0(\theta)]$. By continuity of $u_\theta$ and (3.5), there exists $\ell_{n, u} \ge n$ solving $u_\theta(\ell_{n, u}) / u_\theta(n) = u$.
- *Upper bound on $\mathsf{g}(W_{n, u}^\theta)$:* Let $N := c' \ell_{n, u}$ with a small constant $c' \in (0, 1)$ (we may take $u_0(\theta)$ small enough that $N \ge \max(N_1, n)$). For $n' \in [N_0, n]$, $W_{n, u}^\theta(w(n')) \le u \frac{a(n)}{n} \le C u \frac{a(n')}{n'} \le \varepsilon_0 \frac{a(n')}{n'}$. For $n' \in [n, N]$, by (3.5),
  $$
  W_{n, u}^\theta(w(n')) \;\le\; u\,\frac{a(n')}{n'}\,\frac{u_\theta(n)}{u_\theta(n')} \;=\; \frac{u_\theta(\ell_{n, u})}{u_\theta(n')}\,\frac{a(n')}{n'} \;\le\; C_0 (c')^{\nu_1}\,\frac{a(n')}{n'} \;\le\; \varepsilon_0\,\frac{a(n')}{n'}
  $$
  provided $C_0 (c')^{\nu_1} \le \varepsilon_0$. Hence `Defects v1` Corollary 3.4 applies with scale $N = c' \ell_{n, u}$, yielding $\mathsf{g}(W_{n, u}^\theta) \le 2\Lambda \frac{a(N)}{N} \le C_2(\theta) \frac{a(\ell_{n, u})}{\ell_{n, u}}$.
- *Lower bound on $\mathsf{g}(W_{n, u}^\theta)$:* Apply `Defects v1` Proposition 3.2(1) at scale $\tilde{N} := k \ell_{n, u}$ with large constant $k \ge 1$. Using $w(\tilde{N}) \ge c w(n)$ and (3.5),
  $$
  \mathsf{g}(W_{n, u}^\theta) \;\ge\; c_\theta\, u\,\frac{a(n)}{n}\Big(\frac{w(\tilde{N})}{w(n)}\Big)^{-\theta} - C_2\,\frac{a(\tilde{N})}{\tilde{N}}
  \;=\; \frac{a(\tilde{N})}{\tilde{N}}\left(c_\theta\,\frac{u_\theta(\ell_{n, u})}{u_\theta(k\ell_{n, u})} - C_2\right)
  \;\ge\; \frac{a(\tilde{N})}{\tilde{N}}\Big(\frac{c_\theta}{C_0} k^{\nu_1} - C_2\Big) \;\ge\; c_2(\theta)\,\frac{a(\ell_{n, u})}{\ell_{n, u}}
  $$
  once $k$ is fixed so $\frac{c_\theta}{C_0} k^{\nu_1} \ge C_2 + 1$.
- *Doubling:* Since $u_\theta(\ell_{n, 2u}) / u_\theta(\ell_{n, u}) = 2$, (3.5) forces $\ell_{n, u} / \ell_{n, 2u} \in [c_3, C_3]$ uniformly in $n, u$. Hence by `(I1)`, $\frac{a(\ell_{n, 2u})/\ell_{n, 2u}}{a(\ell_{n, u})/\ell_{n, u}} \le C_4(\theta)$, yielding (3.2).

**(2) Case $\kappa_- < \kappa_+$.** Fix any $\theta \in (\theta_+, \theta_-)$, so $\kappa_- < \kappa_\theta < \kappa_+$. For every integer $k \ge 1$:
- Since $\kappa_- < \kappa_\theta$, there exist $n_k \ge N_0$ and $M_k' > n_k$ with $u_\theta(M_k') / u_\theta(n_k) < 1/k$.
- Since $\kappa_+ > \kappa_\theta$ (note the uniform ratio $\sup_{n \ge m} \frac{\log(a(rn)/a(n))}{\log r}$ is unchanged by taking $n \ge M_k'$, as any finite initial segment $[N_0, M_k']$ contributes bounded factors), there exist $m_k \ge M_k'$ and $N_k > m_k$ with $u_\theta(N_k) / u_\theta(m_k) > k^2$.

Define $u_k := \min_{n \in [n_k, N_k]} \frac{u_\theta(n)}{u_\theta(n_k)}$, attained at some $M_k \in [n_k, N_k]$. Then:
1. $u_k \le u_\theta(M_k') / u_\theta(n_k) < 1/k \to 0$;
2. $u_\theta(M_k) \le u_\theta(m_k)$, so $\frac{u_\theta(N_k)}{u_\theta(M_k)} \ge \frac{u_\theta(N_k)}{u_\theta(m_k)} > k^2$;
3. By `(I1)`, $\frac{u_\theta(N_k)}{u_\theta(M_k)} \le C (N_k / M_k)^{(\beta_1 - \kappa_\theta)(1+\theta/2)}$ with $\beta_1 \ge \kappa_+ > \kappa_\theta$, forcing
   $$
   \frac{N_k}{M_k} \;\ge\; c\, k^{\frac{2}{(\beta_1 - \kappa_\theta)(1+\theta/2)}} \;\xrightarrow{\;k \to \infty\;}\; +\infty. \tag{3.6}
   $$

Now compare $W_{n_k, v}^\theta$ at two strengths proportional to $u_k$:
- **At $v_k := \varepsilon_0' u_k$** (with $\varepsilon_0'$ chosen so $C \varepsilon_0' \le \varepsilon_0$): for all $n' \in [N_0, n_k]$, $W_{n_k, v_k}^\theta(w(n')) \le v_k \frac{a(n_k)}{n_k} \le C v_k \frac{a(n')}{n'} \le \varepsilon_0 \frac{a(n')}{n'}$; for all $n' \in [n_k, N_k]$, $W_{n_k, v_k}^\theta(w(n')) \le v_k \frac{a(n')}{n'} \frac{u_\theta(n_k)}{u_\theta(n')} \le \frac{v_k}{u_k} \frac{a(n')}{n'} \le \varepsilon_0 \frac{a(n')}{n'}$. For large $k$, $v_k \frac{a(n_k)}{n_k} \le \varepsilon_0$ and $N_k \ge N_1$, so `Defects v1` Corollary 3.4 gives
  $$
  \mathsf{g}\big(W_{n_k, v_k}^\theta\big) \;\le\; 2\Lambda\,\frac{a(N_k)}{N_k}. \tag{3.7}
  $$
- **At $v_k' := 2 C_\theta u_k$** (where $C_\theta := C_2 / c_\theta$ from `Defects v1` Proposition 3.2(1)): testing at scale $M_k \ge n_k$ gives
  $$
  \mathsf{g}\big(W_{n_k, v_k'}^\theta\big) \;\ge\; \frac{a(M_k)}{M_k}\left(c_\theta\, v_k'\,\frac{u_\theta(n_k)}{u_\theta(M_k)} - C_2\right) \;=\; C_2\,\frac{a(M_k)}{M_k} \;>\; 0. \tag{3.8}
  $$

Set $K_0 := 2 C_\theta / \varepsilon_0'$ and $m := \lceil \log_2 K_0 \rceil$. Dividing (3.8) by (3.7) and using `(I1)` with (3.6),
$$
\frac{\mathsf{g}(W_{n_k, 2^m v_k}^\theta)}{\mathsf{g}(W_{n_k, v_k}^\theta)} \;\ge\; \frac{C_2}{2\Lambda}\,\frac{a(M_k)/M_k}{a(N_k)/N_k} \;\ge\; c'\Big(\frac{N_k}{M_k}\Big)^{1 - \beta_1} \;\xrightarrow{\;k \to \infty\;}\; +\infty.
$$
By the pigeonhole principle over the $m$ telescoping factors $\frac{\mathsf{g}(W_{n_k, 2^{j+1} v_k}^\theta)}{\mathsf{g}(W_{n_k, 2^j v_k}^\theta)}$ ($0 \le j < m$, taking the largest $j$ with denominator $0$ if any vanishes), there exists $j_k \in \{0, \dots, m-1\}$ such that $\tilde{u}_k := 2^{j_k} v_k \to 0$ satisfies (3.3).

**(3) Pointwise exponents $\kappa_* < \kappa^*$.** Identical to (2) with $W_{n_k, u}^\theta$ replaced by the single unshifted trap $u V_\theta$, using $\liminf_{n \to \infty} u_\theta(n) = 0$ and $\limsup_{n \to \infty} u_\theta(n) = +\infty$ to pick $M_k' \to \infty$ with $u_\theta(M_k') < 1/k$, $N_k > M_k'$ with $u_\theta(N_k) \ge k$, and $u_k := \min_{n \in [N_0, N_k]} u_\theta(n) = u_\theta(M_k)$. For the converse, if $\kappa_* < \kappa^*$ then (3.4) violates doubling for every $\theta \in (\theta^*, \theta_*)$. $\square$

### Why Convexity of $u \mapsto \mathsf{g}(u V_\theta)$ Does NOT Forbid the Staircase Collapse

A natural hope is that the violent drop (3.4) might contradict convexity of $u \mapsto \mathsf{g}(u V_\theta)$. It does **not**: any supremum of affine functions $g(u) = \sup_n (c_\theta u w(n)^{-\theta} - C_2 a(n)/n)_+$ is automatically convex, nondecreasing, and satisfies $g(0) = 0$, so $g(u)/u$ is nondecreasing in $u$. When $u_\theta(n)$ oscillates with deep local minima $u_k = u_\theta(M_k)$ separated by rough plateaus $[M_k, N_{k+1}]$, the convex hull is a piecewise-linear-like staircase that drops almost vertically (with ratio $\gtrsim (N_{k+1}/M_k)^{1-\beta_1}$) across each threshold $u \approx u_k$ and then runs with nearly constant slope $w(M_k)^{-\theta}$ up to $u_{k-1}$. Section 7.1 verifies this live on an `Osc-Riesz`-like curve.

---

## 4. Theorem 3: Zero-Temperature Non-Adaptive Alternation (`switchcost` Without Tilt, Adaptivity, or `gaussian-bounds` Inputs)

In [switchcost.tex](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/FPP-3d/research/gaussian-bounds/switchcost.tex), separating two limit laws $A, B \in \mathcal{R}$ with $k_A \ne k_B$ uses (i) exponential tilt (pressure normalization $p_A(1) = p_B(1) = 1$), (ii) an **adaptive** past-observing switching policy, and (iii) the unformalized `harmonic`/`terminalsites`/`sensitivity` manuscripts. We now prove that **deterministic periodic micro-slab alternation** separates $A$ and $B$ at **zero temperature**, using **only** Lean-verified input `(I4)` (`(a)`–`(d)`, `(f)` and `Defects v1` Lemma A.1).

### Statement of Theorem 3

Let $\mathcal{R}$ be the compact set of continuum directed limit fields of `Defects v1` §2.3 (satisfying `(I4)` `(a)`–`(f)`). For any two independent fields $A, B \in \mathcal{R}$, any integer $\alpha_0 \ge 1$, and any integer $m \ge 1$, set $\tau := \frac{1}{(\alpha_0 + 1) m}$ and define the **deterministic periodic alternating field** $M^{(\tau, \alpha_0)}(A, B)$ on $[0, 1]$ by gluing (`Defects v1` Eq. (2.12)):
- $A$ on each interval $I_k^A := \big[k(\alpha_0 + 1)\tau,\; (k(\alpha_0 + 1) + \alpha_0)\tau\big]$ (length $\alpha_0 \tau$),
- $B$ on each interval $I_k^B := \big[(k(\alpha_0 + 1) + \alpha_0)\tau,\; (k+1)(\alpha_0 + 1)\tau\big]$ (length $\tau$),

for $k = 0, 1, \dots, m - 1$, extended across the rational cuts by min-plus composition.

Then there exist universal constants $\alpha_0 \in \mathbb{N}$, $\varepsilon_* > 0$, and $m_* \in \mathbb{N}$ (depending only on the model constants in `(I4)`) such that:

1. **(Exact Diagonal Invariance.)** Whenever $A \stackrel{d}{=} B = D \in \mathcal{R}$, the glued field satisfies $M^{(\tau, \alpha_0)}(A, B) \stackrel{d}{=} D$ on $[0, 1]$ for every $m \ge 1$, and therefore
   $$
   \mathbb{E}\big[M^{(\tau, \alpha_0)}_{0, 1}(A, B;\, 0, 0)\big] \;=\; m_D(1) \;\in\; [c_1, C_1] \subset (0, \infty) \qquad \forall\, m \ge 1. \tag{4.1}
   $$
2. **(Off-Diagonal Divergence to $-\infty$, Zero $\log(1/\tau)$ Loss.)** For any pair $(A, B) \in \mathcal{R}^2$ and any $m \ge m_*$ ($\tau = \frac{1}{(\alpha_0 + 1) m}$) satisfying
   $$
   \frac{a_A(\tau)}{a_B(\tau)} \;\le\; \varepsilon_*, \tag{4.2}
   $$
   one has
   $$
   \mathbb{E}\big[M^{(\tau, \alpha_0)}_{0, 1}(A, B;\, 0, 0)\big] \;\le\; -\frac{1}{4}\, m\, a_B(\tau) \;=\; -\frac{1}{4(\alpha_0 + 1)}\,\frac{a_B(\tau)}{\tau}. \tag{4.3}
   $$
   In particular, whenever $\liminf_{\tau \downarrow 0} \frac{\min(a_A(\tau), a_B(\tau))}{\max(a_A(\tau), a_B(\tau))} = 0$ (which holds whenever $k_A \ne k_B$, or $k^*(A) < k_*(B)$, etc.), swapping $(A, B)$ if needed yields $\liminf_{m \to \infty} \mathbb{E}[M^{(\tau, \alpha_0)}_{0, 1}(A, B; 0, 0)] = -\infty$ at rate $-\Omega(m^{1 - \beta_1})$.
3. **(Macroscopic Time-Constant Version.)** At any block length $L > 0$ where $a_A(L)/a_B(L) \le \varepsilon_*$, the macroscopic periodic alternation of $A$-blocks (length $\alpha_0 L$) and $B$-blocks (length $L$) has strictly negative time constant
   $$
   c_\infty(A, B;\, L, \alpha_0) := \lim_{m \to \infty} \frac{\mathbb{E}\big[(A_{\alpha_0 L} \odot B_L)^{\odot m}(0, 0)\big]}{m(\alpha_0 + 1) L} \;\le\; -\frac{1}{4(\alpha_0 + 1)}\,\frac{a_B(L)}{L} \;<\; 0, \tag{4.4}
   $$
   whereas $c_\infty(D, D; L, \alpha_0) = 0$ identically on the diagonal.

### Proof of Theorem 3

**(1)** By `(b)` of `(I4)`, restrictions of $D$ to time slabs with disjoint interiors are independent. Hence replacing $D$ by an independent copy $D'$ on the slabs $I_k^B$ preserves the joint law of the slab restrictions, and the gluing lemma of `Defects v1` §2.3 gives $M^{(\tau, \alpha_0)}(D, D') \stackrel{d}{=} D$ on $[0, 1]$. Thus (4.1) follows from `(c)`.

**(2)** Choose the universal constants once, uniformly over all $D \in \mathcal{R}$:
- By `Defects v1` Lemma A.1 (`lem:fast`) and Lemma 4.1 (`lem:uniform`), there is $r_0 \ge 1$ (uniform over $\mathcal{R}$) such that for every $D \in \mathcal{R}$, the confined passage time $D^{\mathrm{conf}, r_0}_{0, 1}(0, 0)$ (paths in $\overline{B}(0, r_0)$) satisfies
  $$
  \mathbb{P}\big(D^{\mathrm{conf}, r_0}_{0, 1}(0, 0) < -2\big) \;\ge\; p_1 := \frac{1}{2}\varphi(2) \;>\; 0.
  $$
- Let $C_2 := \sup_{D \in \mathcal{R}} \mathbb{E}[D_{0, 1}(0, 0)^2]^{1/2} < \infty$ (from `(c)`), and choose $K \in \mathbb{N}$ so large that $(1 - p_1)^K \le \frac{1}{4}$ and $C_2 (1 - p_1)^{K/2} \le \frac{1}{4}$.
- Pick $K$ deterministic points $v_1, \dots, v_K \in \overline{B}(0, R)$ with $|v_a - v_b| > 2 r_0$ for all $a \ne b$ (achievable with $R \le C r_0 \sqrt{K}$), and set $v_0 := 0 \in \overline{B}(0, R)$.
- Put $\alpha_0 := \lceil 4 R^2 \rceil \in \mathbb{N}$, so that for all $a, b \in \{0, 1, \dots, K\}$,
  $$
  \frac{|v_b - v_a|^2}{2 \alpha_0} \;\le\; \frac{(2 R)^2}{8 R^2} \;=\; \frac{1}{2}. \tag{4.5}
  $$

Now fix $m \ge 2$ and $\tau = \frac{1}{(\alpha_0 + 1) m}$. Define waypoints $w_0, w_1, \dots, w_m \in \{v_0, v_1, \dots, v_K\}$ as measurable functions of **$B$ alone** (hence completely independent of $A$):
- Put $w_0 := 0$ and $w_m := 0$.
- For each $0 \le k \le m - 2$, examine the $k$-th $B$-slab $I_k^B$ (length $\tau$). If there exists $j \in \{1, \dots, K\}$ such that $B^{\mathrm{conf}, r_0 w_B(\tau)}_{I_k^B}\big(w_B(\tau) v_j,\, w_B(\tau) v_j\big) < -2\, a_B(\tau)$, let $w_{k+1} := v_j$ for the least such $j$; otherwise put $w_{k+1} := 0$.

By min-plus composition `(a)`, routing through the physical positions $w_B(\tau) w_k$ at the start of $I_k^A$ and $w_B(\tau) w_{k+1}$ at both ends of $I_k^B$ yields the pointwise upper bound
$$
M^{(\tau, \alpha_0)}_{0, 1}(A, B;\, 0, 0) \;\le\; \sum_{k=0}^{m-1} A_{I_k^A}\big(w_B(\tau) w_k,\, w_B(\tau) w_{k+1}\big) \;+\; \sum_{k=0}^{m-1} B_{I_k^B}\big(w_B(\tau) w_{k+1},\, w_B(\tau) w_{k+1}\big). \tag{4.6}
$$
We take expectations of the two sums separately:
- **First sum ($A$-slabs):** Condition on $B$, which fixes $(w_0, \dots, w_m)$. Because $A$ is independent of $B$, shear invariance `(b)` of $A$, the identity $w_B(\tau)^2 / \tau = a_B(\tau)$, (4.5), and `(c)` give
  $$
  \mathbb{E}\Big[A_{I_k^A}\big(w_B(\tau) w_k,\, w_B(\tau) w_{k+1}\big) \;\Big|\; B\Big]
  \;=\; \frac{|w_B(\tau)(w_{k+1} - w_k)|^2}{2 \alpha_0 \tau} + m_A(\alpha_0 \tau)
  \;=\; \frac{|w_{k+1} - w_k|^2}{2 \alpha_0}\, a_B(\tau) + m_A(\alpha_0 \tau)
  \;\le\; \frac{1}{2}\, a_B(\tau) + C(\alpha_0)\, a_A(\tau). \tag{4.7}
  $$
  (Because $w_k, w_{k+1}$ depend only on $B$, no union bound over $K^2$ pairs and no $\log(1/\tau)$ factor appear!)
- **Second sum ($B$-slabs):** For each $0 \le k \le m - 2$, rescaling $B_{I_k^B}$ to $B^{[\tau]} \in \mathcal{R}$ via `(f)`, the $K$ balls $\overline{B}(v_j, r_0)$ lie at pairwise positive distance, so by spatial independence `(d)` the $K$ events $\{B^{[\tau], \mathrm{conf}, r_0}_{0, 1}(v_j, v_j) < -2\}$ are mutually independent of probability $\ge p_1$. Let $E_k$ be the event that at least one succeeds; then $\mathbb{P}(E_k^c) \le (1 - p_1)^K \le \frac{1}{4}$. On $E_k$ the slab cost is $< -2 a_B(\tau)$, while on $E_k^c$ we have $w_{k+1} = 0$, so Cauchy–Schwarz gives
  $$
  \mathbb{E}\big[B_{I_k^B}(w_B(\tau) w_{k+1},\, w_B(\tau) w_{k+1})\big]
  \;\le\; a_B(\tau)\Big(-2\big(1 - \mathbb{P}(E_k^c)\big) + C_2\, \mathbb{P}(E_k^c)^{1/2}\Big)
  \;\le\; a_B(\tau)\Big(-\frac{3}{2} + \frac{1}{4}\Big) \;=\; -\frac{5}{4}\, a_B(\tau). \tag{4.8}
  $$
  For the final slab $k = m - 1$, $\mathbb{E}[B_{I_{m-1}^B}(0, 0)] = m_B(\tau) \le C_1 a_B(\tau)$.

Adding (4.7) and (4.8) across $k = 0, \dots, m - 1$ gives
$$
\mathbb{E}\big[M^{(\tau, \alpha_0)}_{0, 1}(A, B;\, 0, 0)\big] \;\le\; -\frac{3}{4}\, m\, a_B(\tau) + C(\alpha_0)\, m\, a_A(\tau) + \Big(C_1 + \frac{5}{4}\Big) a_B(\tau).
$$
Putting $\varepsilon_* := \frac{1}{4 C(\alpha_0)}$ and $m_* := \lceil 4(C_1 + 2) \rceil$, condition (4.2) and $m \ge m_*$ immediately yield (4.3).

**(3)** Apply (4.6)–(4.8) at block length $L$ instead of $\tau$, divide by $m(\alpha_0 + 1) L$, and send $m \to \infty$ (the limit exists by subadditivity). $\square$

### Remark 4.1: Comparison with Non-Adaptive Alternation in `switchcost.tex` (and a Sidon-Set Counterexample)

What happens in the exponential-tilt setup of `switchcost.tex` ($p_A(1) = p_B(1) = 1$) if one alternates $A$ and $B$ **non-adaptively** in long deterministic blocks $(A^l B^l)^K$? Applying the exact martingale formula Eq. (4) of `switchcost.tex` and letting $l \to \infty$ first, the normalized profiles $[u]$ before the $A \to B$ and $B \to A$ switches converge to $\pi_A$ and $\pi_B$ respectively, so the pressure multiplier per $(A^l B^l)$-cycle converges to
$$
\Gamma_{\mathrm{det}}(A, B) \;=\; \left(\int r\, d\pi_A\right)\left(\int r^{-1}\, d\pi_B\right).
$$
Substituting $d\pi_A = R_A\, d\Pi_A$ and `switchcost.tex` Eq. (2)–(3) ($R_B(u) = \mathbb{E}[\sup_x u(x) e^{-H_B(x)}]$), the normalization $v(z)$ cancels inside the Palm integral, giving the symmetric overlap representation
$$
\Gamma_{\mathrm{det}}(A, B) \;=\; \frac{J(A, B)^2}{J(A, A)\, J(B, B)}, \qquad J(A, B) := \iint \left(\int_{\mathbb{R}^2} \sup_{x \in \mathbb{R}^2} u(x)\, v(x + z)\, dz\right) d\Pi_A([u])\, d\Pi_B([v]). \tag{4.9}
$$
Although $\Gamma_{\mathrm{det}}(A, B) > 1$ for isotropic unimodal profiles (e.g., Gaussians $u = e^{-a|x|^2}, v = e^{-b|x|^2}$ give $(\frac{a^{-1}+b^{-1}}{2\sqrt{a^{-1}b^{-1}}})^d > 1$, and exponentials give $\frac{\max(a,b)}{\min(a,b)} > 1$), **the inequality $J(A, B)^2 \ge J(A, A) J(B, B)$ is FALSE in general**: for indicator weights $u = \mathbf{1}_K, v = \mathbf{1}_L$, one has $I(\mathbf{1}_K, \mathbf{1}_L) = \mathrm{Leb}(L - K)$, and taking $K$ to be an $\epsilon$-thickened Sidon set of size $m \ge 3$ and $L = -K$ gives $|K - K| \approx (m^2 - m + 1)|B_{2\epsilon}|$ whereas $|L - K| = |K + K| \approx \binom{m+1}{2} |B_{2\epsilon}|$, yielding $\Gamma_{\mathrm{det}} \approx \frac{1}{4} < 1$! This explains why `switchcost.tex` at unit scale $\tau = 1$ genuinely needed an **adaptive** policy to guarantee $\gamma(A, B) > 0$, whereas our zero-temperature micro-slab alternation Theorem 3 guarantees divergence to $-\infty$ completely **non-adaptively**.

---

## 5. Theorem 4: Tilted Confinement Phase Diagram & Collapse of the 3D Line-Defect Unbinding Transition at Positive Tilt $\beta > 0$

We now directly bridge `Defects v1` (tube confinement and line defects) with `switchcost.tex` (exponential tilt / fast-trip pressure) to map the full $(u, \beta)$ phase diagram in 3D FPP.

### Statement of Theorem 4

**(A) Tilted Confinement Pressure $p_D(\lambda; R)$ (continuum and microscopic).**
For $D \in \mathcal{R}$ satisfying the `switchcost.tex` pressure assumptions ($p_D(\lambda) := \lim_{t \to \infty} \frac{1}{t}\log \mathbb{E}[e^{-\lambda D_{0, t}(0, 0)}] \in (0, \infty)$ for all $\lambda > 0$), define the **confined pressure** in $\overline{B}(0, R)$ by
$$
p_D(\lambda; R) := \lim_{t \to \infty} \frac{1}{t}\log \mathbb{E}\big[e^{-\lambda D^{(R)}_{0, t}(0, 0)}\big] \;=\; \sup_{t > 0} \frac{1}{t}\log \mathbb{E}\big[e^{-\lambda D^{(R)}_{0, t}(0, 0)}\big],
$$
which exists by superadditivity and time-slab independence `(A2)`. Let $\tau_D(\lambda)$ solve $a_D(\tau_D(\lambda)) = \lambda^{-1}$ and put $r_*(\lambda) := w_D(\tau_D(\lambda)) = \sqrt{\tau_D(\lambda)/\lambda}$. Then:
1. **(Unconfined pressure scaling):** $p_D(\lambda) \asymp \tau_D(\lambda)^{-1}$ uniformly over $D \in \mathcal{R}$ and $\lambda > 0$ (so $p_D(\lambda) \asymp \lambda^{1/\kappa}$ at exact scaling $\kappa$).
2. **(Narrow-tube regime $R \ll r_*(\lambda)$, i.e. $\lambda a_D(\ell_R) \ll 1$):** Confined paths pay the zero-temperature confinement penalty to leading order:
   $$
   p_D(\lambda; R) \;=\; -\lambda\,\mathsf{c}_D(R)\Big(1 - O\big(\lambda\, a_D(\ell_R)\big)\Big) \;<\; 0. \tag{5.1}
   $$
3. **(Wide-tube regime $R \gg r_*(\lambda)$):** Under tilt $\lambda$, exact $q = 2$ shear `(A4)` fixes the tilted diffusivity at $D_\perp(\lambda) = w_D(\tau_D(\lambda))^2 / \tau_D(\lambda) = \lambda^{-1}$ (completely independent of $D$ and $\kappa$; cf. `given.tex`). By the planar Brownian bridge limit of `given.tex`, confining to $\overline{B}(0, R)$ pays the universal 2D Dirichlet eigenvalue:
   $$
   p_D(\lambda) - p_D(\lambda; R) \;=\; \frac{j_{0, 1}^2}{2 \lambda R^2}\big(1 + o(1)\big) \qquad (R / r_*(\lambda) \to \infty), \tag{5.2}
   $$
   where $j_{0, 1} \approx 2.4048$ is the first positive zero of $J_0$.
4. **(Zero-pressure critical radius):** The unique root $R_0(D; \lambda)$ of $p_D(\lambda; R_0) = 0$ satisfies $R_0(D; \lambda) \asymp r_*(\lambda) \asymp (\lambda\, p_D(\lambda))^{-1/2}$.
5. **(Universal Jensen defect-confinement bound — unconditional on `(I1)`–`(I4)` + finite exponential moment.)** In the microscopic model $\rho$, for every $\beta > 0$, $u \in (0, \sigma_-/2]$, and $R \ge 1$, letting $p(\beta; u) := \lim_{n\to\infty} \frac{1}{n}\log \mathbb{E}[e^{-\beta(T^{u\mathbf{1}_{\mathcal{T}}}(0, n e_1) - n)}]$ and $p(\beta; 0, R) := \lim_{n\to\infty} \frac{1}{n}\log \mathbb{E}[e^{-\beta(T_R(0, n e_1) - n)}]$,
   $$
   p(\beta; u) \;\ge\; p(\beta; 0, R) + \frac{\beta u}{4 R^2}. \tag{5.3}
   $$

**(B) Collapse of the 3D Line-Defect Unbinding Transition at Every Positive Tilt $\beta > 0$.**
Let $D \in \mathcal{R}$ satisfy the `switchcost.tex` / `harmonic.tex` hypotheses (normalized so $p_D(1) = 1$, with harmonic functional $R_D$ and stationary profile law $\pi_D$) and assume the uniform 2D local return asymptotic from `given.tex` + `harmonic.tex`: for any compact set $\mathcal{K}$ of normalized shapes with $\pi_D(\mathcal{K}) > 0$ and any $M_0 < \infty$, the undisturbed tilted Markov chain $([v_m], X_m)$ under $\widehat{\mathbb{P}}^{\mathrm{free}}$ obeys
$$
\frac{\widehat{\mathbb{P}}^{\mathrm{free}}_{v_1}\big([v_m] \in \mathcal{K},\, X_m = 0\big)}{\widehat{\mathbb{P}}^{\mathrm{free}}_w\big([v_m] \in \mathcal{K},\, X_m = 0\big)} \;\xrightarrow{\;m \to \infty\;}\; 1, \qquad \widehat{\mathbb{P}}^{\mathrm{free}}_w\big([v_m] \in \mathcal{K},\, X_m = 0\big) \;\asymp\; \frac{1}{m} \tag{5.4}
$$
uniformly over $w \in \mathcal{K} \times \{0\}$ and $v_1 \in \mathcal{K}' \times \overline{B}(0, M_0)$ (for every compact $\mathcal{K}'$).

Then for **every** tube radius $r > 0$ and **every** arbitrarily small defect strength $u > 0$, the continuum tube-defect field $D^{u, r}_{s, t}(x, y) := \inf\{A_D(X; [s, t]) - u \int_s^t \mathbf{1}_{\{|X_\tau| \le r\}}\, d\tau\}$ **strictly binds at tilt $1$**:
$$
p_D(1; u, r) := \lim_{n \to \infty} \frac{1}{n} \log \mathbb{E}\big[e^{-D^{u, r}_{0, n}(0, 0)}\big] \;\ge\; 1 + \exp\!\left(-\frac{C}{\delta_0(u, r)}\right) \;>\; 1, \tag{5.5}
$$
where $\delta_0(u, r) > 0$ is the single-step harmonic boost on $\mathcal{K} \times \{0\}$. The **exact same strict binding holds for periodically sparse tube defects** (active only on $[m P, m P + 1] \times \overline{B}(0, r)$ for any period $P \ge 1$). Consequently, in microscopic 3D FPP, whereas `Defects v1` Theorem A gives a **strictly positive** zero-temperature critical line strength $u_c(0) > 0$, the tilted critical strength **collapses to $u_c(\beta) = 0$ for every $\beta > 0$**, with an essential singularity $\Delta p(\beta; u) \approx p(\beta) e^{-c/(\beta^2 u)}$ as $\beta \downarrow 0$ reconciling $p(\beta; u) > p(\beta; 0)$ with $\mathsf{g}(u \mathbf{1}_{\mathcal{T}}) = \lim_{\beta \downarrow 0} \frac{\Delta p(\beta; u)}{\beta} = 0$.

### Proof of Theorem 4

**Part (A):**
- *(1)* RG scaling $D_{0, \tau t}(0, 0) \stackrel{d}{=} a_D(\tau) D^{[\tau]}_{0, t}(0, 0)$ gives $p_D(\lambda) = \tau^{-1} p_{D^{[\tau]}}(\lambda a_D(\tau))$. Choosing $\tau = \tau_D(\lambda)$ sets $\lambda a_D(\tau) = 1$, and compactness of $\mathcal{R}$ bounds $p_{D^{[\tau]}}(1) \in [c_p, C_p]$.
- *(2)* Partition $[0, K \ell_R]$ into $K$ slabs of length $\ell_R$. Using the `Defects v1` Proposition 5.1 Step 2 slab minima $M_j$ (mutually independent by `(A2)`!), we have $D^{(R)}_{0, K s_0 \ell_R}(0, 0) \ge \sum_{j=1}^K M_j$ with $\mathbb{E}[M_j] \ge c a_D(\ell_R)$ and $\|M_j\|_{\psi_1} \le C a_D(\ell_R)$. For $\lambda a_D(\ell_R) \ll 1$, cumulant expansion gives $\log \mathbb{E}[e^{-\lambda M_j}] \le -\lambda \mathbb{E}[M_j] + C' \lambda^2 a_D(\ell_R)^2$. Matching with the subadditive lower bound $p_D(\lambda; R) \ge -\lambda \mathsf{c}_D(R)$ (by Jensen: $\frac{1}{t}\log \mathbb{E}[e^{-\lambda D^{(R)}_{0, t}}] \ge -\frac{\lambda}{t}\mathbb{E}[D^{(R)}_{0, t}] \to -\lambda \mathsf{c}_D(R)$) yields (5.1) — and in fact even the sharp leading coefficient $-\lambda \mathsf{c}_D(R)$ follows by taking blocks of length $M \ell_R$ with $M \gg 1$ fixed so that $\frac{1}{M \ell_R}\mathbb{E}[D^{(R)}_{0, M \ell_R}] = \mathsf{c}_D(R) + O(1/M)$ while the cumulant error is $O(\lambda^2 M a_D(\ell_R)^2 / (M \ell_R)) = O(\lambda^2 a_D(\ell_R)^2 / \ell_R)$!
- *(3)–(4)* Follow directly from the planar Brownian limit of `given.tex` with diffusivity $1/\lambda$ and matching (5.1) with (5.2) at $R \asymp r_*(\lambda) = \sqrt{\tau_D(\lambda)/\lambda} \asymp (\lambda p_D(\lambda))^{-1/2}$.
- *(5)* For $y \in \mathbf{B} := B(0, R)$, let $W^y(x_\perp) := u \mathbf{1}_{\{|x_\perp - y| \le 1\}}$, and let $\gamma_n$ be a geodesic of $T_R(0, n e_1)$. Since $|\gamma_n| \ge n$ and every $x \in \gamma_n$ satisfies $|x_\perp| \le R$, $\mathrm{Area}(B(x_\perp, 1) \cap B(0, R)) \ge \frac{\pi}{4}$ for $R \ge 1$, so $\frac{1}{|\mathbf{B}|}\int_{\mathbf{B}} |\gamma_n \cap \mathcal{T}_1(y)|\, dy \ge \frac{n}{4 R^2}$. Using $T^{W^y}(0, n e_1) \le T_R(0, n e_1) - u |\gamma_n \cap \mathcal{T}_1(y)|$ and Jensen's inequality over the uniform average on $\mathbf{B}$,
  $$
  \frac{1}{|\mathbf{B}|} \int_{\mathbf{B}} e^{-\beta(T^{W^y}(0, n e_1) - n)}\, dy
  \;\ge\; e^{-\beta(T_R(0, n e_1) - n)}\, \exp\!\left(+\frac{\beta u n}{4 R^2}\right).
  $$
  Taking expectations, noting $\mathbb{E}[e^{-\beta(T^{W^y}(0, n e_1) - n)}] = \mathbb{E}[e^{-\beta(T^W((0, -y), (n, -y)) - n)}] \le e^{2\beta \sigma_+ R} \mathbb{E}[e^{-\beta(T^W(0, n e_1) - n)}]$ by translation invariance and Lipschitz continuity of $T^W$, taking $\frac{1}{n}\log$, and sending $n \to \infty$ gives (5.3).

**Part (B):** Let $v_0 := e^{-\star}$ and define the defect transfer operator $\widetilde{K}_1 v(y) := e^{-1} \sup_{x \in \mathbb{R}^2} v(x) e^{-D^{u, r}_{0, 1}(x, y)} \ge K_1^D v(y)$.
1. *Reduction from $R_D(v_n)$ to point-to-point $D^{u, r}_{0, 2n+1}(0, 0)$ via time-reversal Cauchy–Schwarz:* Let $Q_i := i + [-1/2, 1/2]^2$ ($i \in \mathbb{Z}^2$). Using an independent time-reversed copy $\widetilde{v}_n$ on $[n+1, 2n+1]$ and one undisturbed connecting slab $D_{n, n+1}$, for every $i \in \mathbb{Z}^2$ the three factors below are mutually independent:
   $$
   e^{-D^{u, r}_{0, 2n+1}(0, 0) - (2n+1)} \;\ge\; e^{-1} \Big(\sup_{x \in Q_i} v_n(x)\Big)\Big(\inf_{x, y \in Q_i} e^{-D_{n, n+1}(x, y)}\Big)\Big(\sup_{y \in Q_i} \widetilde{v}_n(y)\Big).
   $$
   Taking expectations and using $\mathbb{E}[\inf_{x, y \in Q_i} e^{-D_{n, n+1}(x, y)}] = c_0 > 0$ (independent of $i$ by spatial stationarity) gives $\mathbb{E}[e^{-D^{u, r}_{0, 2n+1}(0, 0) - (2n+1)}] \ge c_0 e^{-1} \big(\mathbb{E}[\sup_{Q_i} v_n]\big)^2$. Meanwhile, for $|i| > n^2$, $v_n(x) \le e^{u n} e^{-D_{0, n}(0, x) - n}$ and shear invariance yield $\sum_{|i| > n^2} \mathbb{E}[\sup_{Q_i} v_n] \le C e^{u n - n^3 / 4} \to 0$. By comparability $R_D(v) \le C \mathsf{H}(v) = C \sum_{i \in \mathbb{Z}^2} \sup_{Q_i} v$, summing over $|i| \le n^2$ (at most $C n^4$ squares) yields
   $$
   \mathbb{E}[R_D(v_n)] \;\le\; C' n^4 \Big(\mathbb{E}\big[e^{-D^{u, r}_{0, 2n+1}(0, 0) - (2n+1)}\big]\Big)^{1/2} + o(1),
   $$
   hence $p_D(1; u, r) - 1 \ge \liminf_{n \to \infty} \frac{1}{n}\log \mathbb{E}[R_D(v_n)]$.

2. *State-truncated lower bound and exact harmonic martingale:* For any full weight $v$, let $X(v) \in \mathbb{Z}^2$ be the lexicographically first $i \in \mathbb{Z}^2$ maximizing $\sup_{Q_i} v$. Choose a compact set $\mathcal{K}$ of normalized shapes $[v]$ with $\pi_D(\mathcal{K}) \ge \frac{1}{2}$ on which $\phi(v) := \mathbb{E}[R_D(\widetilde{K}_1 v)] / R_D(v)$ satisfies $\phi(v) \ge 1 + \delta_0(u, r) > 1$ whenever $X(v) = 0$. (To verify $\delta_0(u, r) > 0$: for any $v$ with $X(v) = 0$ and $[v] \in \mathcal{K}$, the prescribed-well event of `harmonic.tex` §3 — or `Defects v1` Lemma A.1 — forces with uniformly positive probability $p(r) > 0$ that the optimal path of $D_{0, 1}$ spends time $\ge 1/2$ inside $\overline{B}(0, r)$, multiplying $\widetilde{K}_1 v / K_1^D v$ by at least $e^{u/2} > 1$ on an event of positive $R_D$-weighted probability.) Set $A := \{v : [v] \in \mathcal{K},\, X(v) = 0\}$, and define the truncated operator
   $$
   \widehat{K}_1 v := \begin{cases} \widetilde{K}_1 v & \text{if } v \in A, \\ K_1^D v & \text{if } v \notin A. \end{cases}
   $$
   Because $u \ge 0$, $\widehat{K}_1 v \le \widetilde{K}_1 v$ pointwise, so by monotonicity $\mathbb{E}[R_D(v_n)] \ge \mathbb{E}[R_D(\widehat{v}_n)]$. Defining the exact mean-$1$ martingale $\widehat{L}_n := \frac{R_D(\widehat{v}_n)}{R_D(v_0)} \prod_{j=0}^{n-1} \widehat{\phi}(\widehat{v}_j)^{-1}$ (where $\widehat{\phi}(v) = \phi(v) \ge 1 + \delta_0$ on $A$ and $\widehat{\phi}(v) = 1$ off $A$) and the tilted measure $d\widehat{\mathbb{P}} = \widehat{L}_n d\mathbb{P}$, we obtain the exact identity
   $$
   \mathbb{E}\big[R_D(\widehat{v}_n)\big] \;=\; \widehat{\mathbb{E}}\!\left[\prod_{j=0}^{n-1} \widehat{\phi}(\widehat{v}_j)\right] \;\ge\; \widehat{\mathbb{E}}\Big[(1 + \delta_0)^{N_n}\Big], \qquad N_n := \sum_{j=0}^{n-1} \mathbf{1}_{\{\widehat{v}_j \in A\}}. \tag{5.6}
   $$

3. *First-return renewal equation (2D criticality):* Let $\tau_A := \inf\{m \ge 1 : \widehat{v}_m \in A\}$. From any $v_0 \in A$:
   - On step $0 \to 1$, $\widehat{v}_1$ evolves by one step of $\widetilde{\mathsf{Q}}_1$. By tightness of one-step transitions over the compact set $A$, choose $M_0 < \infty$ and compact $\mathcal{K}'$ so large that $\inf_{v_0 \in A} \widehat{\mathbb{P}}_{v_0}([\widehat{v}_1] \in \mathcal{K}',\, |X(\widehat{v}_1)| \le M_0) \ge 1 - \frac{\delta_0}{4}$.
   - On steps $1 \le j < \tau_A$, $\widehat{v}_j \notin A$, so $\widehat{v}_j$ evolves by the **exact undisturbed** kernel $\mathsf{Q}_1^D$!
   Let $U^{\mathrm{free}}(s; v_1) := \sum_{m=0}^\infty s^m \widehat{\mathbb{P}}^{\mathrm{free}}_{v_1}(v_m \in A)$ and $U^{\mathrm{free}}_{\max}(s) := \sup_{w \in A} U^{\mathrm{free}}(s; w)$ for $s \in (0, 1)$. By the first-entrance decomposition for $\mathsf{Q}_1^D$, $U^{\mathrm{free}}(s; v_1) \le \widehat{\mathbb{E}}^{\mathrm{free}}_{v_1}[s^{\tau_A}]\, U^{\mathrm{free}}_{\max}(s)$. By (5.4), both $U^{\mathrm{free}}(s; v_1)$ and $U^{\mathrm{free}}_{\max}(s)$ diverge as $c_A \log\frac{1}{1-s} + O(1)$ with the **same** leading constant $c_A > 0$, uniformly over $v_1 \in \mathcal{K}' \times \overline{B}(0, M_0)$ and $w \in A$. Hence choosing $s_* \in (0, 1)$ with $\log\frac{1}{1 - s_*} = C / \delta_0$ guarantees $\inf_{v_1 \in \mathcal{K}' \times \overline{B}(0, M_0)} \widehat{\mathbb{E}}^{\mathrm{free}}_{v_1}[s_*^{\tau_A}] \ge 1 - \frac{\delta_0}{4}$, and therefore
   $$
   \inf_{v_0 \in A} \widehat{\mathbb{E}}_{v_0}\big[s_*^{\tau_A}\big] \;\ge\; s_*\Big(1 - \frac{\delta_0}{4}\Big)^2 \;\ge\; \frac{1}{1 + \delta_0 / 2}
   \quad \implies \quad
   (1 + \delta_0)\, \inf_{v_0 \in A} \widehat{\mathbb{E}}_{v_0}\big[s_*^{\tau_A}\big] \;>\; 1.
   $$
   Iterating the strong Markov property at successive returns to $A$ shows that the generating series $\sum_{n=0}^\infty s_*^n\, \widehat{\mathbb{E}}[(1 + \delta_0)^{N_n}]$ diverges to $+\infty$. By Cauchy–Hadamard,
   $$
   p_D(1; u, r) - 1 \;\ge\; \liminf_{n \to \infty} \frac{1}{n} \log \mathbb{E}[R_D(\widehat{v}_n)] \;\ge\; -\log s_* \;\ge\; 1 - s_* \;=\; \exp\!\left(-\frac{C}{\delta_0(u, r)}\right) \;>\; 0,
   $$
   proving (5.5). For a $P$-periodic sparse defect, the identical proof runs on the $P$-step skeleton chain $\widehat{v}_{m P}$, whose undisturbed return probability still decays as $\Theta(1/(m P))$. $\square$

---

## 6. Theorem 5: Testbed & Barrier Audit (`Osc-Riesz`, `Osc-Pareto`, `Osc-$q$-Shape`) and the Exact Remaining Gap

We test every candidate mechanism for constraining $\mathsf{c}(R_1)$ vs $\mathsf{c}(R_2)$ or proving $\kappa_- = \kappa_+$ against the three explicit oscillating testbeds (`Track 292` §6, `Track 299` §2–§3):
1. **`Osc-Riesz`($0.65, 0.80$):** white-in-time stationary isotropic Gaussian field with completely monotone spatial covariance $C(r) = \int_1^\infty e^{-r^2/(2s)} s^{-\gamma(\log s)/2}\, ds/s$, oscillating between $\kappa_- = 0.250$ and $\kappa_+ = 0.290$. Satisfies `(A1)`, `(A2)`, `(A4)` ($q = 2$ shear), `(A6)` (Gaussian tails + two-power bounds), FKG; drops **only `(A3)`** (spatial independence).
2. **`Osc-Pareto`($7.5, 8.0$):** space-time Poisson shortcuts of depth $-M$ with intensity $M^{-1-\alpha(\log M)}$ alternating between $\alpha_1 = 7.5$ ($\kappa_+ = 2/6.5 = 0.3077$) and $\alpha_2 = 8.0$ ($\kappa_- = 2/7 = 0.2857$). Satisfies `(A1)`, `(A2)`, **`(A3)`** (exact spatial independence), **`(A4)`** ($q = 2$ shear), BK inequality, and finite $L^p$ moments for all $p < 7.5$ (note $2/\kappa_- = 7.0 < 7.5$); drops **only `(A6)`** (exponential/$\psi_1$ tails).
3. **`Osc-$q$-Shape`:** drops **only `(A4)`** (exact $q = 2$ shear), while keeping `(A1)`, `(A2)`, `(A3)`, `(A6)`.

### Theorem 5 (Audit of `Defects v1`, Confinement Subadditivity, and `switchcost` Against the Testbeds)

1. **All of `Defects v1` and Theorems 1–3 survive on BOTH `Osc-Riesz`($0.65, 0.80$) and `Osc-Pareto`($7.5, 8.0$):**
   - *Proposition 5.1 ($\mathsf{c}(w(\ell)) \asymp a(\ell)/\ell$) and Theorem 1(1)–(3):* Use only `(I1)`–`(I3)` (and in `Osc-Pareto`($7.5, 8.0$), $L^p$-chaining at $p = 7.4 \in (2/\beta_0, \alpha_1)$ converges absolutely in Proposition 5.1 Step 3, while wandering tail $H^{2 - 2\alpha_1} = H^{-13}$ converges absolutely in Step 1).
   - *Proposition 3.3 (multiscale recursion), Proposition 3.7 (rare strong defects), Theorems A–C, Theorem 1(4), and Theorem 2:* Crucially, the quantity whose $\psi_1$-norm is inducted in `Defects v1` Proposition 3.3 is the **deterministic-trap reward $R_I$** (bounded at base scale by $2\Lambda W(0) \ell_0$), *not* the passage time $T$! Because time-slab independence `(A2)` and finite-length geodesic bounds hold in both `Osc-Riesz` and `Osc-Pareto`, and lines are polar in both (geodesics have zero area in $\mathbb{R}^2$), the entire recursion of Proposition 3.3 and Proposition 3.7 holds verbatim on both oscillating models!
   - *Theorem 3 (Zero-temperature alternation):* Holds directly on `Osc-Pareto` (exact `(d)` spatial independence + $L^2$ moments) and on `Osc-Riesz` (asymptotic spatial independence at large separation $R$ since $C(r) \sim r^{-\gamma} \to 0$).
   - *`switchcost.tex` and Theorem 4:* Hold on `Osc-Riesz` (Gaussian tails give finite $p_D(\lambda)$ and 2D Brownian tilted paths), while failing on `Osc-Pareto` ($p_D(\lambda) = +\infty$).

2. **Why no single-environment confinement / subadditivity / modulated-defect comparison can force a constraint between $\mathsf{c}(R_1)$ and $\mathsf{c}(R_2)$:**
   - *Subadditivity of $n \mapsto \mathbb{E}[T_R(0, n e_1)]$:* By Theorem 1(1), comparing $n \le \ell_R$ to $N \ge \ell_R$ only yields $\mathsf{c}(R) \le C a(n)/n$ (trivial since $\beta_1 < 1$).
   - *Parallel-tube packing of $\mathcal{T}^{R_2}$ by $K \asymp (R_2/R_1)^2$ disjoint $\mathcal{T}^{R_1}$-tubes (using `(A3)`!):* Over length $n$, entering a tube at distance $R_2$ costs kinetic detour $\frac{R_2^2}{n}$, forcing $n \gtrsim \ell_2$ to compete with $\mathsf{c}(R_2) \asymp R_2^2/\ell_2^2$. At $n = \ell_2$, we are deep in the 1D CLT regime $n / \ell_1 \gg \log K = 2\log(R_2/R_1)$, so the extreme-value discount across $K$ independent parallel tubes is only $\sqrt{\frac{\ell_1 \log(R_2/R_1)}{\ell_2}} \mathsf{c}(R_1) \ll \mathsf{c}(R_1)$, yielding only the trivial bound $\mathsf{c}(R_2) \le \mathsf{c}(R_1)$.
   - *Convexity of $\beta \mapsto p(\beta; R)$:* Writing $p(\beta) = e^{f(\log\beta)}$, convexity requires only $f'' + (f')^2 - f' \ge 0$. Since $f' \approx 1/\kappa_{\mathrm{loc}} \in [3, 4]$, $(f')^2 - f' \ge 6$ easily accommodates arbitrarily slow oscillations between $\kappa_-$ and $\kappa_+$.
   - *Modulated tubes / Cantor defects / block-switched tubes:* By Theorem 1(2)–(4), every deterministic or stationary-ergodic modulation of radius $R(x_1)$ or strength $W(x_1, |x_\perp|)$ produces an asymptotic cost/threshold determined up to $O(1)$ factors by the single scalar function $a(\cdot)$, hence satisfies identical bounds on `Osc-Riesz` and `Osc-Pareto`.

3. **Why `Defects v1` Proposition 3.7 (rare strong defects) does NOT prove `switchcost`'s open estimate $\log \mathcal{V}_n(\lfloor\sqrt{n}\rfloor/n) = o(\sqrt{n})$:**
   There are **three independent structural barriers**:
   1. *Codimension $2$ vs codimension $0$:* Proposition 3.7 restricts the adversarial perturbation to the codimension-$2$ tube $\mathcal{T}$ (which superdiffusive geodesics avoid); `switchcost` switches the law on the entire transverse plane $\mathbb{R}^2$ (codimension $0$), which every path must cross. Even a codimension-$1$ planar defect binds at all $u > 0$ (`Defects v1` Theorem C(3)).
   2. *Zero-temperature transience vs positive-tilt 2D recurrence:* By Theorem 4(B), as soon as one passes to the exponential tilt $\beta > 0$ of `switchcost`, even a **non-adversarial, arbitrarily weak, periodically sparse** codimension-$2$ tube defect binds strictly ($p(\beta; u) > p(\beta; 0)$)!
   3. *Heteroclinic Continuity Barrier (`Track 292` Theorem 6):* Both `switchcost` (with $\gamma(A, B) > 0$) and our Theorem 3 (with $\mathbb{E}[M^{(\tau, \alpha_0)}_{0, 1}(A, B)] \to -\infty$) separate two distinct laws $(A, B)$ with $k_A \ne k_B$, yet on `Osc-Riesz` and `Osc-Pareto` a heteroclinic sequence $E_j \to D$ simply delays the crossover scale to $h_j \downarrow 0$ while remaining continuous at every fixed $\tau > 0$ (or fixed $n$).

### Exact Remaining Gap

Closing $\kappa_- = \kappa_+$ through either the `Defects v1` or `switchcost` framework requires an estimate that **simultaneously uses `(A3)` + `(A4)` + `(A6)`** (hence fails on `Osc-Riesz`, `Osc-Pareto`, and `Osc-$q$-Shape`) and **rules out both fixed-gap heteroclinic escapes and vanishing-gap marginal continua**. In the language of our two exact reductions, the minimal open target is EITHER:
- **(Theorem 2 target — single microscopic environment):** Prove that for every $\theta \in (1, \frac{2098}{1149})$ except at most one critical value $\theta_c$, the shifted power-law trap gain $\mathsf{g}(W_{n, u}^\theta)$ is either identically zero or uniformly small-$u$ doubling as $u \downarrow 0$; OR
- **(Theorem 3 target — zero-temperature continuum pair, Lean-only):** On a positive-probability set of stationary extremal pairs $(A, B) \sim \mu_+ \otimes \mu_-$, prove that deterministic periodic alternation $M^{(\tau, \alpha_0)}(A, B)$ does **not** diverge to $-\infty$ at rate $-\frac{a_B(\tau)}{\tau}$ as $\tau \downarrow 0$ (a strictly simpler, zero-temperature, non-adaptive replacement for `switchcost`'s $\log \mathcal{V}_n(\lfloor\sqrt{n}\rfloor/n) = o(\sqrt{n})$).

---

## 7. Live Single-Core Numerical Verification (Genuine 2+1D / 3D FPP)

All simulations were executed strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, compiled with `g++ -O3 -std=c++17` without `-fopenmp`) using exact separable 1D Felzenszwalb–Huttenlocher parabolic min-plus convolution $K_c(x, y) = c|x - y|^2$ ($c = 1/2$ default, zero step-size cutoff) in [sim_track330.cpp](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track330/sim_track330.cpp), [sim_track330_addendum.cpp](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track330/sim_track330_addendum.cpp), and [verify_doubling.py](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track330/verify_doubling.py).

### 7.1 Theorem 1: 2+1D Confinement $\mathsf{c}(R)$, Periodic Iris Gates $\mathsf{c}_{\mathrm{gate}}(R, L)$, and Sparse Block-Tube Local-Binding / Global-Unbinding

On a $48 \times 48$ periodic $2+1$D `SR-Gauss` grid ($\omega \sim \mathcal{N}(0, 1)$, $v_\infty = -1.29079 \pm 0.00218$, $20 \times 400$ measured steps after $400$ burn-in):

- **Confinement cost $\mathsf{c}(R) = v_R - v_\infty$:**
  - $R = 1$: $0.4029 \pm 0.0066$; $R = 2$: $0.2311 \pm 0.0050$; $R = 3$: $0.1639 \pm 0.0044$; $R = 4$: $0.1103 \pm 0.0050$; $R = 6$: $0.0732 \pm 0.0047$; $R = 8$: $0.0475 \pm 0.0036$; $R = 12$: $0.0253 \pm 0.0032$.
  - Two-point power-law exponent on $[2, 12]$: $\hat{\theta} = \frac{\log(0.2311/0.02525)}{\log 6} = 1.236 \implies \hat{\kappa} = \frac{2 - \hat{\theta}}{2 + \hat{\theta}} = 0.236$, matching `Defects v1` Table 2 ($\theta = 1.250 \pm 0.015$).

- **Periodic Iris Gates $\mathsf{c}_{\mathrm{gate}}(R = 2, L)$ (Theorem 1(2)):**

| Spacing $L$ | $\mathsf{c}_{\mathrm{gate}}(2, L)$ | Ratio $\mathsf{c}_{\mathrm{gate}}(2, L) / \mathsf{c}(2)$ | Regime |
|---:|---:|---:|---|
| $2$ | $0.2137 \pm 0.0056$ | $0.925$ | $L \lesssim \ell_2$ (tube plateau $\asymp \mathsf{c}(2)$) |
| $4$ | $0.1968 \pm 0.0059$ | $0.852$ | $L \lesssim \ell_2$ |
| $8$ | $0.1604 \pm 0.0071$ | $0.694$ | crossover $L \asymp \ell_2$ |
| $16$ | $0.1407 \pm 0.0039$ | $0.609$ | crossover |
| $32$ | $0.1038 \pm 0.0045$ | $0.449$ | $L \gg \ell_2$ ($\asymp a(L)/L$) |
| $64$ | $0.0749 \pm 0.0038$ | $0.324$ | $L \gg \ell_2$ |
| $128$ | $0.0407 \pm 0.0044$ | $0.176$ | $L \gg \ell_2$ (slope $[32, 128] = -0.675 \approx -(1 - \kappa)$) |

- **Sparse Periodic Block-Tube Defect $W_{R=2, L=8, P, u}$ at Supercritical Full-Tube Strength $u = 1.6\,\mathsf{c}(2) = 0.3698$ (Theorem 1(4)):**

| Period $P$ | Duty $L/P$ | Global Gain $\mathsf{g}$ | Gain / Duty | Regime |
|---:|---:|---:|---:|---|
| $8$ | $1.0000$ | $+0.1679 \pm 0.0066$ | $+0.1679$ | Full tube: strong binding ($> 25\sigma$; exceeds $u - \mathsf{c}(2) = 0.1387$, confirming $u_c(2) < \mathsf{c}(2)$) |
| $16$ | $0.5000$ | $+0.0333 \pm 0.0028$ | $+0.0666$ | Diluted binding |
| $32$ | $0.2500$ | $+0.0109 \pm 0.0037$ | $+0.0436$ | Weak binding |
| $64$ | $0.1250$ | $+0.0045 \pm 0.0029$ | $+0.0359$ | Transition to global unbinding |
| $128$ | $0.0625$ | $+0.0010 \pm 0.0028$ | $+0.0165$ | **Locally binding, globally unbound ($0.4\sigma$)** |
| $256$ | $0.0313$ | $-0.0002 \pm 0.0028$ | $-0.0068$ | **Locally binding, globally unbound (exact $0$)** |

### 7.2 Theorem 2: Super-Polynomial Non-Doubling Staircase Collapse

Testing $\theta = 1.15 \in (\theta_+, \theta_-) = (1.1008, 1.2000)$ ($\kappa_\theta = 0.26984$) via the exact variational envelope $\mathsf{g}_{\mathrm{low}}(u) = \sup_n (u w(n)^{-\theta} - a(n)/n)_+$ and Corollary 3.4 upper bound $\mathsf{g}_{\mathrm{up}}(u)$ in [verify_doubling.py](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track330/verify_doubling.py):
- **Regular $\kappa = 0.25$ ($\theta < \theta_c = 1.20$):** theoretical $2^p = 1.678 \times 10^7$ ($p \approx 24.0$); measured $\mathsf{g}(2u)/\mathsf{g}(u) \in [1.56 \times 10^7, 3.08 \times 10^7]$ — **uniformly bounded**.
- **Regular $\kappa = 0.27$ ($\theta > \theta_c = 1.1496$):** $\mathsf{g}(u) \equiv 0$ for all small $u$ — **uniformly non-binding**.
- **Oscillating $[0.25, 0.29]$ (`Osc-Riesz`($0.65, 0.80$) profile, $\log n \in [0, 200]$):** doubling ratio jumps by $> 10^4\times$ to $\max \mathsf{g}(2u)/\mathsf{g}(u) = \mathbf{1.478 \times 10^{11}}$ at $\log u = -2.32$ (and diverges without bound on larger scales).

### 7.3 Theorem 3: Zero-Temperature Non-Adaptive Alternation in 2+1D (`Gauss` and `Pareto(6)`)

Using $48 \times 48$ periodic $2+1$D grids centered by their standalone time constants ($v_{\mathrm{Gauss}(1)} = -1.28798 \pm 0.00193$, $v_{\mathrm{Gauss}(2.5)} = -4.22659 \pm 0.00456$, $v_{\mathrm{Pareto}(6)} = -0.53867 \pm 0.00376$):

1. **Diagonal check** (centered `Gauss(1)` alternated with independent `Gauss(1)`): $c_\infty(A, A') = -0.0043 \pm 0.0015$ (consistent with $0$).
2. **Exact continuum kinetic alternation $g_D(1/\alpha_0) = \text{rate}(Q_{\alpha_0} \odot D_1)$** (using exact continuum stiffness $c_{\mathrm{eff}} = \frac{1}{2(1 + \alpha_0)}$; note that on discrete $\mathbb{Z}^2$, iterating unit-step $Q_1$ $\alpha_0$ times hits the discrete $\ell^1$-floor $\frac{1}{2}\|x - y\|_1$ for $|x - y| = 1$, which saturates at $-0.138$, whereas the continuum kernel $Q_{\alpha_0}$ plunges monotonically to $-\infty$):

| $\alpha_0$ ($s = 1/\alpha_0$) | $g_{\mathrm{Gauss}(1)}(s)$ | $g_{\mathrm{Pareto}(6)}(s)$ |
|---:|---:|---:|
| $0.00$ ($\infty$) | $-0.0007 \pm 0.0025$ | $-0.0009 \pm 0.0043$ |
| $0.25$ ($4.000$) | $-0.1074 \pm 0.0028$ | $-0.0731 \pm 0.0063$ |
| $0.50$ ($2.000$) | $-0.1851 \pm 0.0026$ | $-0.1278 \pm 0.0042$ |
| $1.00$ ($1.000$) | $-0.3164 \pm 0.0026$ | $-0.2264 \pm 0.0076$ |
| $2.00$ ($0.500$) | $-0.4807 \pm 0.0023$ | $-0.3414 \pm 0.0052$ |
| $4.00$ ($0.250$) | $-0.6743 \pm 0.0023$ | $-0.5191 \pm 0.0049$ |
| $8.00$ ($0.125$) | $-0.8861 \pm 0.0036$ | $-0.7333 \pm 0.0057$ |
| $16.00$ ($0.0625$) | $-1.1003 \pm 0.0036$ | $-0.9910 \pm 0.0065$ |

3. **Off-diagonal deterministic periodic alternation $(A^{\alpha_0 L}, B^L)$ (both centered to $v = 0$, including `Pareto(6)` where `switchcost`'s exponential tilt is $+\infty$!):**
   - `Gauss(1)` vs `Gauss(2.5)`: $(\alpha_0 = 1, L = 1) \implies -0.0889 \pm 0.0042$ ($-21\sigma$); $(\alpha_0 = 1, L = 4) \implies -0.0603 \pm 0.0050$ ($-12\sigma$); $(\alpha_0 = 2, L = 2) \implies -0.0640 \pm 0.0030$ ($-21\sigma$).
   - `Gauss(1)` vs `Pareto(6)`: $(\alpha_0 = 1, L = 1) \implies -0.0233 \pm 0.0047$ ($-5.0\sigma$); $(\alpha_0 = 2, L = 1) \implies -0.0176 \pm 0.0033$ ($-5.3\sigma$); $(\alpha_0 = 4, L = 1) \implies -0.0168 \pm 0.0036$ ($-4.7\sigma$).

### 7.4 Theorem 4: Confined Pressure Sign Flip Across $R_0(\beta)$ and Zero-Temp vs Positive-Tilt Line Defect

1. **Free-end confined pressure $p_T(\beta; R)$ sign flip across $R_0(\beta)$ in $2+1$D `SR-Gauss` ($T = 64$, $2000$ samples):**

| Radius $R$ | $c_T(R)$ | $p_T(\beta = 0.8; R)$ | $p_T(\beta = 1.2; R)$ |
|---:|---:|---:|---:|
| $1$ | $0.393$ | $-0.2097$ | $-0.2681$ |
| $2$ | $0.212$ | $-0.1005$ | $-0.1179$ |
| $3$ | $0.132$ | $-0.0491$ | $-0.0467$ |
| $4$ | $0.088$ | $-0.0231$ | $-0.0010$ ($R_0(1.2) \approx 4.0$) |
| $6$ | $0.039$ | $+0.0111$ ($R_0(0.8) \approx 5.2$) | $+0.0321$ |
| $8$ | $0.012$ | $+0.0200$ | $+0.0601$ |

2. **Subcritical line defect in $2+1$D `SR-Gauss` ($33 \times 33$ box, $600$ paired samples, $t \in \{16, 32, 64, 128\}$):**
   - At **zero temperature** ($\beta = 0$): for $u = 0.25$ and $u = 0.45$ (below $u_c(0) \approx 0.7$), $\mathbb{E}[Y_t^0 - Y_t^u] / \mathrm{sd}(Y_t^0)$ decays strictly ($0.304 \to 0.230$ at $u = 0.25$; $0.643 \to 0.542$ at $u = 0.45$), while growing rapidly ($2.30 \to 4.07$) at supercritical $u = 1.0$.
   - At **positive tilt** ($\beta = 0.8$, $t = 128$): the tilted mean gain per step $\mathbb{E}_\beta[Y_t^0 - Y_t^u]/t$ is $3.4\times$ larger than the zero-temperature gain per step at subcritical $u = 0.45$ ($0.0465$ vs $0.0138$) and $2.8\times$ larger at $u = 0.25$ ($0.0164$ vs $0.0059$), with $\Delta p_{128}(0.8, 0.45) = +0.0281$ and $\Delta p_{128}(0.8, 0.25) = +0.0102$, reflecting the onset of the 2D tilted pinning regime (while finite $t \le 128$ still includes $O(1/t)$ endpoint pinning alongside the small essential-singularity bulk rate $e^{-c/(\beta^2 u)}$).

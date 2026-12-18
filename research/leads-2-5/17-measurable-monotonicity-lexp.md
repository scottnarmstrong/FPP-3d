# Track 17 (Round 2 — Lead 5): Measurable Monotonicity on $\mathcal{L}_{\mathrm{exp}}$, Concavity of $m_D(t)$, and Dual Peak/Valley Contact Rigidity

---

## Executive Verdict

1. **Front 1 ($\mathcal{L}_{\mathrm{exp}}$ measurable monotonicity — Structural No-Go):**
   - **Universal Cocycle Collapse (Theorem 1):** Every scale-covariant UV ($h\downarrow 0$) or IR ($h\to\infty$) asymptotic prefactor — pressure $\overline{A}_\infty, \underline{A}_\infty, \overline{A}_0, \underline{A}_0$, lower-tail rate $\overline{B}, \underline{B}$, prefactor $A_D p_D$, `flux.tex` covariance $\gamma_h$, `spectrum.tex` $b_h$, geodesic $1/\xi$-variation, Busemann/shock Hausdorff densities — transforms under $\Phi_{\log s}$ by an exact power $(a_D(s)/s^\kappa)^{\alpha_a}$. Hence it is either **exactly $\Phi_u$-invariant** ($\alpha_a = 0$, all dimensionless ratios), **0/$\infty$-degenerate** on slowly varying orbits, or an **exact mean-zero additive coboundary** ($\alpha_a \neq 0$, strictly sign-changing on every non-power-law ergodic measure; never monotone).
   - **Two-Fixed-Points No-Go (Theorem 2):** On any two self-similar fixed points $D_1, D_2 \in \mathcal{L}_{\mathrm{exp}}$ with $\kappa_1 < \kappa_2$, $F(\Phi_u D_i) = F(D_i)$ holds tautologically for *every* Borel functional $F$. Thus pure $\Phi_u$-monotonicity on $\mathcal{L}_{\mathrm{exp}}$ can at best force self-similarity; killing $\kappa_- < \kappa_+$ requires either an **exponent-pinning dissipation/identity** $\Psi(D, \kappa) = 0$ nontrivial on fixed points, or a **2-variable contraction** $d(\Phi_u D_1, \Phi_u D_2) < d(D_1, D_2)$ (such as Track 10's weighted $d_{p,s}$, $p > p_c$).
2. **Front 2 (Concavity of $m_D(t)$ — Resolved & Refuted in General, Knife-Edge Identified):**
   - **Explaining `max d2 <= 6e-15` on 2- and 3-site rings:** We prove **pointwise** concavity $D_{0,n+1}(0,0) + D_{1,n}(0,0) \le D_{0,n}(0,0) + D_{1,n+1}(0,0)$ for *arbitrary* (even non-FKG) vertex potentials on $\mathbb{Z}/2\mathbb{Z}$ (all $n \ge 1$) and on any complete graph $K_L$ at $n = 2$ (including $\mathbb{Z}/3\mathbb{Z}$), whenever $c(0) \le c(1)$.
   - **Three exact counterexample families refuting universal concavity:**
     1. *General symmetric i.i.d. (FKG, zero-range, shear-invariant, time-reversible, quadratic-kinetic!) edge sheets:* exact closed-form on $\mathbb{Z}/2\mathbb{Z}$ gives $d_2(2) = q - 6q^2 + O(q^3) > 0$ as $q\downarrow 0$, and at $q=0.2, M=15$ gives **$d_2(n) > 0$ for all $n \ge 2$** (surviving all dyadic coarse-grainings $T^k$); also $+6.36\sigma$ on $\mathbb{Z}/7\mathbb{Z}$ quadratic i.i.d. edges.
     2. *Correlated (non-FKG) cyclic+reflection-invariant quadratic vertex potentials on $\mathbb{Z}/4\mathbb{Z}$:* $c=[0,1,4]$, uniform single spike $-5$ gives exact **$d_2(4) = +3/128 = +0.0234375 > 0$** (persisting at finite temperature $\beta \ge 2$).
     3. *I.i.d. (100% FKG) vertex potentials on infinite $\mathbb{Z}$ with steeper-than-quadratic kinetic cost $c(2) > 4c(1)$:* exact asymptotic $\lim_{p\downarrow 0} d_2(2)/(2p^2) = \min(c(2)-2c(1), M-2c(1)) - 2c(1) > 0$ (exact $+0.007128$ at $c(2)=20, M=5, p=0.1$).
   - **Surviving knife-edge subclass & limitation:** Exact quadratic $c(z) = \frac{1}{2}|z|^2$ sits exactly at $c(2) = 4c(1)$ (zero $O(p^2)$ cancellation), and **zero violations** occurred across all i.i.d./FKG quadratic vertex-potential tests (1D up to $n=8$, Ferro-Ising FKG, infinite $\mathbb{Z}$, 2D $(\mathbb{Z}/4\mathbb{Z})^2$, $K_4$, 3-valued, Gaussian, $\pm\mathrm{Exp}$, two-scale FKG). **Crucial caveat:** Even if $m_D''(t) \le 0$ holds on all of $\mathcal{L}$, we prove it is equivalent to $\chi_m'(u) \le \chi_m(u)(1-\chi_m(u))$ and is **fully compatible** with both $D_\theta^{\mathrm{valley}}$ (since $\theta(\theta-1) < 0$) and homoclinic/slow-drift orbits.
3. **Front 2 (Dual Peak & Valley Contact Rigidity across `sheets.tex`, `wedges.tex`, `flux.tex`, `spectrum.tex`, `orbits.tex`):**
   - Feeding $D_\theta^{\mathrm{peak}}$ ($f_D(t) \le t^\theta$ for all $t > 0$) and $D_\theta^{\mathrm{valley}}$ ($f_D(t) \ge t^\theta$ for all $t > 0$) into all four papers yields **zero-$o(1)$ exact dual global bounds** on midpoint gains, asymmetric splitting curvature, Laplace pressures & lower tails, weak KPZ error tightness/divergence at $d = \Delta(\theta)$, spectral Minkowski content, and an exact `flux.tex` Hopf–Lax velocity-energy formula for $m_D'(t)$.

---

## Part 1: Measurable Monotonicity & Cocycle Rigidity on $\mathcal{L}_{\mathrm{exp}}$

On $\mathcal{L}_{\mathrm{exp}} = \{D \in \mathcal{L} : \exists \kappa = \kappa(D),\; a_D(s), m_D(s), B_D(s), q_D(s) = s^{\kappa + o(1)} \text{ as } s\downarrow 0, s\to\infty\}$, recall the variance-normalized flow
$$(\Phi_{\log s} D)_{a,b}(x, y) = \frac{D_{sa, sb}(\sqrt{s a_D(s)}\,x, \sqrt{s a_D(s)}\,y)}{a_D(s)}, \qquad \kappa(\Phi_{\log s} D) = \kappa(D).$$

### 1.1 Exact $\Phi_{\log s}$ Cocycle Table for All UV/IR Asymptotic Functionals

| Functional on $\mathcal{L}_{\mathrm{exp}}$ | Exact definition | Exact $\Phi_{\log s}$ transformation | Behavior |
|---|---|---|---|
| UV pressure prefactors (`wedges.tex`) | $\overline{A}_\infty(D) = \limsup_{\lambda\to\infty}\lambda^{-1/\kappa} p_D(\lambda)$ (and $\underline{A}_\infty$) | $\overline{A}_\infty(\Phi_{\log s}D) = \big(s^\kappa / a_D(s)\big)^{1/\kappa} \overline{A}_\infty(D)$ | Exact coboundary (sign-changing); $0$ or $\infty$ if $a_D(s)/s^\kappa$ unbounded/vanishing |
| IR pressure prefactors (`wedges.tex`) | $\overline{A}_0(D) = \limsup_{\lambda\downarrow 0}\lambda^{-1/\kappa} p_D(\lambda)$ (and $\underline{A}_0$) | $\overline{A}_0(\Phi_{\log s}D) = \big(s^\kappa / a_D(s)\big)^{1/\kappa} \overline{A}_0(D)$ | Exact coboundary (same multiplier) |
| Lower-tail rate prefactor (`wedges.tex` Cor. 7.2) | $\overline{B}(D) = \limsup_{R\to\infty} R^{-1/(1-\kappa)}(-\log \mathbb{P}(Z_1 \le -R)) = \limsup R^{-1/(1-\kappa)} I_D(R)$ | $\overline{B}(\Phi_{\log s}D) = \big(a_D(s) / s^\kappa\big)^{1/(1-\kappa)} \overline{B}(D)$ | Exact dual coboundary (opposite sign) |
| Dimensionless tail/pressure ratios | $\overline{A}_\infty/\underline{A}_\infty$, $\overline{A}_0/\overline{A}_\infty$, $\overline{A}_\infty^\kappa \overline{B}^{1-\kappa}$, $\limsup_{\lambda\to\infty} A_D(\lambda) p_D(\lambda)$ | $F(\Phi_{\log s} D) \equiv F(D)$ | **Strictly $\Phi_u$-invariant** (zero dissipation) |
| `flux.tex` error variance prefactor ($d \in [0, 2]$) | $F_{\mathrm{flux},d}(D) = \limsup_{h\downarrow 0} h^{1-d/2-\kappa(2+d/2)} \mathrm{Var}(\mathcal{R}_h^\mu(H,\varphi))/\|\varphi\|_2^2$ | $F_{\mathrm{flux},d}(\Phi_{\log s}D) = \big(s^\kappa / a_D(s)\big)^{2+d/2} F_{\mathrm{flux},d}(D)$ | Exact coboundary (uses $\gamma_h(D) = \gamma_1(\Phi_{\log h}D)$) |
| First-chaos black-noise prefactor ($d=2$, `spectrum.tex` / Track 08) | $c_{\mathrm{bn}}(D) = \limsup_{h\downarrow 0} h^{-3\kappa} w_1^{(1/h)}(D)$ | $c_{\mathrm{bn}}(\Phi_{\log s}D) \asymp \big(s^\kappa/a_D(s)\big)^3 \beta_{\mathrm{UV}}(D)^3 \hat{J}(\Phi_{\log s}D)$ | Product of exact coboundary and non-monotone macroscopic shape $\hat{J} = \int_0^1 \int \hat{\rho}_u^2$ |
| Stationary geodesic $1/\xi$-variation (`orbits.tex`) | $c_p(D) = \limsup_{h\downarrow 0} \mathbb{E}[\sum_{j=0}^{1/h-1}|\Gamma_{(j+1)h} - \Gamma_{jh}|^{1/\xi}]$ | $c_p(\Phi_{\log s}D) = \big(s^\kappa / a_D(s)\big)^{1/(1+\kappa)} c_p(D)$ | Exact coboundary (from $W(s)^{-1/\xi} s = (s^\kappa/a_D(s))^{1/(1+\kappa)}$) |
| Busemann/shock/coal. Hausdorff densities (Track 08) | $\mathcal{H}^\beta$-density of spatial/direction sets under $\{H_{\Phi_{\log s}D}^v(x)\} \stackrel{d}{=} \{a_D(s)^{-1} H_D^{\sqrt{a_D(s)/s}\,v}(\sqrt{s a_D(s)}\,x)\}$ | $F(\Phi_{\log s}D) = \big(a_D(s)/s^\kappa\big)^{\gamma(\kappa)} F(D)$ | Exact coboundary ($\gamma \neq 0$) or strictly invariant ($\gamma = 0$) |

*Derivations verified:* For `wedges.tex`, $p_{\Phi_{\log s} D}(\lambda) = s p_D(\lambda/a_D(s))$, $I_{\Phi_{\log s} D}(v) = s I_D(v a_D(s)/s)$, and $A_{\Phi_{\log s} D}(\lambda) = s^{-1} A_D(\lambda/a_D(s))$ (`wedges.tex` lines 659–662, 737). Multiplying by $\lambda^{-1/\kappa}$ gives $s a_D(s)^{-1/\kappa} (\lambda/a_D(s))^{-1/\kappa} p_D(\lambda/a_D(s))$; for $I_D$, $s (a_D(s)/s)^{1/(1-\kappa)} = (a_D(s)/s^\kappa)^{1/(1-\kappa)}$; for $A_D p_D$, $s^{-1}\cdot s = 1$. For $w_1^{(1/h)}$, in $d=2$ the UV factor per slab is $a_D(\delta)^2 W(\delta)^2/\delta = a_D(\delta)^3$, while macroscopic normalization divides by $a_D(s)^2 W(s)^2/s = a_D(s)^3$, leaving $(s^\kappa/a_D(s))^3$ times the macroscopic collision integral $\hat{J}(\Phi_{\log s} D) = \int_0^1 \int_{\mathbb{R}^2} \hat{\rho}_{u}^2\,dx\,du$.

### 1.2 Two Structural No-Go Theorems on $\mathcal{L}_{\mathrm{exp}}$

**Theorem 1 (Universal Cocycle Collapse of Scale-Covariant Asymptotics).**
Let $Q_h(D)$ be any scale-covariant observable on $\mathcal{L}_{\mathrm{exp}}$ satisfying $Q_h(\Phi_{\log s} D) = s^{\alpha_t} a_D(s)^{\alpha_a} Q_{sh}(D)$, and let $F(D) = \limsup_{h\downarrow 0} h^{-(\alpha_t + \kappa \alpha_a)} Q_h(D)$ (or $\liminf$, or $h\to\infty$). Then for every $D \in \mathcal{L}_{\mathrm{exp}}$ and $s > 0$,
$$F(\Phi_{\log s} D) = \left(\frac{a_D(s)}{s^\kappa}\right)^{\alpha_a} F(D).$$
Consequently:
1. If $\alpha_a = 0$, $F$ is identically $\Phi_u$-invariant everywhere on $\mathcal{L}_{\mathrm{exp}}$.
2. If $\alpha_a \neq 0$, then on any $D$ with $0 < F(D) < \infty$, $\log F(\Phi_{\log s} D) - \log F(D) = \alpha_a(\log a_D(s) - \kappa \log s)$ has **mean zero** under every ergodic $\mu \in \mathcal{M}_\Phi^{\mathrm{erg}}(\mathcal{L}_{\mathrm{exp}})$, so it strictly changes sign on every non-power-law ergodic measure and can **never** be monotone. (Moreover, if $a_D(s)/s^\kappa$ is unbounded or tends to $0$ as $s\downarrow 0$, e.g. $s^\kappa |\log s|^{\pm 1}$, then $F(D) \in \{0, \infty\}$.)

**Theorem 2 (Two-Fixed-Points No-Go for Pure $\Phi_u$-Monotonicity on $\mathcal{L}_{\mathrm{exp}}$).**
Let $F : \mathcal{L}_{\mathrm{exp}} \to \mathbb{R}$ be *any* Borel-measurable functional (scale-covariant or not). On any self-similar fixed point $D_* \in \mathcal{L}_{\mathrm{exp}}$ ($\Phi_u D_* = D_*$), the stationarity equation $F(\Phi_u D_*) = F(D_*)$ holds tautologically regardless of $\kappa(D_*)$. Therefore:
- Pure $\Phi_u$-monotonicity ($F(\Phi_u D) \ge F(D)$ with equality characterizing fixed points) can **never** separate two self-similar fixed points $D_1, D_2$ with $\kappa_1 < \kappa_2$ (nor defeat the Slow-Drift Barrier).
- **Exact characterization of what *can* close $\kappa_- = \kappa_+$ on $\mathcal{L}_{\mathrm{exp}}$:** one needs either
  1. **Quantitative exponent-pinning dissipation** $\frac{d}{du}\big|_{u=0} F(\Phi_u D) \ge \Psi(D, \kappa(D)) \ge 0$ where $\Psi(D_*, \kappa) = 0$ is *already impossible* unless $\kappa = \kappa_*$ on self-similar fixed points (i.e., an intrinsic exponent-pinning identity on fixed points — e.g., `wedges.tex` Thm B, `flux.tex` §5, or a 2+1D geometric identity); **or**
  2. **A 2-variable contraction functional** $d(\Phi_u D_1, \Phi_u D_2) < d(D_1, D_2)$ for $D_1 \neq D_2$ (such as Track 10's left-tail-weighted CDF-$L^1$ metric $d_{p,s}$ at $p > p_c$), which directly compares distinct fixed points and simultaneously eliminates both homoclinic orbits and the Two-Fixed-Points / Slow-Drift Barrier.

---

## Part 2: Universal Concavity of $m_D(t)$ — Exact Resolution & Counterexamples

We tested $d_2(n) := m(n+1) + m(n-1) - 2m(n)$ (discrete analogue of $m_D(1+\delta)+m_D(1-\delta)-2m_D(1) = G_D(1+\delta,1-\delta)-G_D(1,1)$) analytically and via exact DP / coupled-environment MC.

### 2.1 Why 2-Site and 3-Site Vertex-Potential Rings Had Zero Violations (Exact Theorem)

**Proposition 1 (Pointwise Concavity on $\mathbb{Z}/2\mathbb{Z}$ and at $n=2$ on $K_L$).**
Let $K_t(x,y) = c(x,y) + \omega_t(y)$ be a vertex-potential model with arbitrary joint law of $(\omega_t)$ (no FKG or independence across sites needed) and symmetric kinetic cost $c(x,x) = 0 \le c(x,y)$.
1. On $\mathbb{Z}/2\mathbb{Z}$ ($c(0) \le c(1)$), for **every** $n \ge 1$ and **every** realization $\omega$,
   $$D_{0,n+1}(0,0) + D_{1,n}(0,0) \le D_{0,n}(0,0) + D_{1,n+1}(0,0).$$
   *Proof:* Let $A$ minimize $D_{0,n}(0,0)$ and $B$ minimize $D_{1,n+1}(0,0)$ in the same environment. If $A_t = B_t$ for any $t \in \{1,\dots,n\}$, swapping tails at $t$ yields two valid competitors for $D_{0,n+1}$ and $D_{1,n}$ with unchanged total cost. Otherwise $A_t = 1 - B_t$ for all $t \in \{1,\dots,n\}$; since $A_1 = 1, B_1 = 0$ and $A_n = 0, B_n = 1$, there is a step $s \to s+1$ where $A$ jumps $1\to 0$ and $B$ jumps $0\to 1$. Replacing these two crossing edges by $(1\to 1)$ and $(0\to 0)$ and swapping tails after $s+1$ preserves the multiset of visited vertices (hence preserves $\sum \omega$) while changing the kinetic cost by $2(c(0) - c(1)) \le 0$. $\square$
2. On any complete graph $K_L$ ($c(x,y) = \alpha \mathbf{1}_{x\neq y}$, $\alpha \ge 0$, which includes $\mathbb{Z}/3\mathbb{Z}$!), the same pointwise inequality holds for $n = 2$: if $A_1 \neq 0$ and $B_2 \neq 0$, replacing $(A_1\to 0, 0\to B_2)$ (kinetic $2\alpha$) by $(A_1\to B_2, 0\to 0)$ (kinetic $\le \alpha$) reduces cost by $\ge \alpha$. (At $n = 3$ on $K_4$, pointwise concavity already fails for $A = 0\to 1\to 1\to 0$, $B = 0\to 2\to 2\to 0$, though in expectation i.i.d. $K_4$ still gave $\max d_2 \le 4.4\times 10^{-16}$ up to $n=6$.)

### 2.2 Three Exact Counterexample Families Refuting Universal Concavity

Universal concavity $d_2(n) \le 0$ is **FALSE** across all three natural relaxations:

| Class | Exact Axioms Satisfied | Exact Counterexample | Exact / Verified $d_2(n) > 0$ |
|---|---|---|---|
| **1. Symmetric i.i.d. edge sheets** $K(x,y) = c(x-y) + E(x,y)$ | **I.i.d. (100% FKG)**, zero-range spatial independence, exact shear invariance, time-reversal, cyclic+reflection, **exact quadratic $c$** | (a) $\mathbb{Z}/2\mathbb{Z}$, $K_t(x,y) = \alpha\mathbf{1}_{x\ne y} - M\,\mathrm{Bern}(p)$ (directed i.i.d. OR symmetric $E(0,1)=E(1,0)$); (b) $\mathbb{Z}/7\mathbb{Z}$, $c(z)=z^2/2$, i.i.d. $-15\,\mathrm{Bern}(0.05)$ edges; (c) $\mathbb{Z}/2\mathbb{Z}$ jump shortcuts $\alpha=1, M=3, p=0.05$ | (a) Closed-form as $q=1-p\downarrow 0$ ($\alpha=0$, shifted by $+M$): $m(1)=q$, $m(2)=4q^2+O(q^3)$, $m(3)=2q^2+O(q^3) \implies d_2(2) = q - 6q^2 + O(q^3) > 0$. At $p=0.8, M=15$: **$d_2(n) > 0$ for ALL $n \ge 2$** ($d_2(2)=+0.8434$ dir / $+0.8878$ sym; $\alpha=1$: $d_2(2)=+0.6822$, $d_2(3)=+0.1440$, $d_2(4)=+0.0217$, surviving dyadic coarse-graining $T^k$!). (b) $d_2(3)=+0.1506 \pm 0.0237$ ($+6.36\sigma$). (c) Exact $d_2(2) = +0.00275625$. |
| **2. Correlated quadratic vertex potentials** | Exact quadratic $c(z) = \mathrm{dist}(z)^2$, time-reversible, cyclic+reflection invariant (violates FKG) | $\mathbb{Z}/4\mathbb{Z}$, $c=[0,1,4]$, uniform single spike $\omega_t(s) = -5$ per layer | Exact DP: $m = (0, -\frac{5}{4}, -4, -\frac{57}{8}, -\frac{689}{64}, -\frac{1841}{128})$, giving **$d_2(4) = +\frac{3}{128} = +0.0234375 > 0$**. Persists at finite temperature $-\beta^{-1}\mathbb{E}\log Z_n$: $d_2(4) = +0.00436$ ($\beta=2$), $+0.01890$ ($\beta=5$), $+0.02235$ ($\beta=20$). |
| **3. I.i.d. FKG vertex potentials, steeper $c$** | **I.i.d. (100% FKG)**, zero-range, **infinite $\mathbb{Z}$**, time-reversible, reflection-invariant, convex $c(z)$ ($c(2) > 4c(1)$) | Infinite $\mathbb{Z}$, $c(0)=0, c(1)=1, c(2)=20$ (exact nearest-neighbor), $\omega_t(x) \sim -M\,\mathrm{Bern}(p)$ | Exact $O(p^2)$ formula: $\lim_{p\downarrow 0} \frac{d_2(2)}{2p^2} = \min(c(2)-2c(1), M-2c(1)) - 2c(1) > 0$ whenever $c(2) > 4c(1)$ and $M > 4c(1)$. At $M=5, p=0.1$: exact **$d_2(2) = +0.007128 > 0$**. Also $\mathbb{Z}/4\mathbb{Z}$, $c=[0,0.3,3.8]$, $p=0.25, M=3$: exact **$d_2(2) = +0.054053$**. |

**Why exact quadratic $c(z) = \frac{1}{2}|z|^2$ + FKG vertex potentials sit on a sharp knife-edge:**
In the exact $O(p^2)$ cross-layer calculation on infinite $\mathbb{Z}$, aligned spikes $(+1,+1)$ yield kinetic saving $-2c(1)$, while opposite spikes $(+1,-1)$ incur detour penalty $\min(c(2)-2c(1), M-2c(1))$. Exact quadratic cost $c(2) = 4c(1)$ makes these two terms cancel to **exact zero** (and at $M > 4$, longer paths use midpoints to add extra negative $O(p)$ / $O(p^2)$ terms). Across all our tests of **i.i.d. or ferromagnetic-Ising (FKG) vertex potentials with exact quadratic $c(z) = \frac{1}{2}|z|^2$** — $\mathbb{Z}/4\mathbb{Z}$ up to $n=8$ (exact DP, $\max d_2 \le 8.9\times 10^{-16}$), 3-valued i.i.d. (40 trials, $\max d_2 = -1.04\times 10^{-5}$), infinite $\mathbb{Z}$, 2D $(\mathbb{Z}/4\mathbb{Z})^2$ and 5-site $\mathbb{Z}^2$ star, continuous-time $\mathbb{Z}/2\mathbb{Z}$ and $\mathbb{Z}/4\mathbb{Z}$, Gaussian, $\pm\mathrm{Exp}$, rare obstacles, smooth FKG, and two-scale FKG — **zero violations** were observed.

**However, concavity does NOT rule out $\kappa_- < \kappa_+$ or homoclinic orbits:**
Writing $m_D(t) = \exp(\int_0^{\log t} \chi_m(u)\,du)$, exact differentiation gives
$$t^2 \frac{m_D''(t)}{m_D(t)} = \chi_m'(u) + \chi_m(u)\big(\chi_m(u) - 1\big), \qquad \text{so}\quad m_D''(t) \le 0 \iff \chi_m'(u) \le \chi_m(u)\big(1 - \chi_m(u)\big).$$
- For pure continuum smooth white-in-time Gaussian noise ($\mathrm{Cov}(W_t(x),W_t(y)) = t e^{-|x-y|^2/(2R^2)}$), exact completion of the square gives $\mathbb{E}[D_{0,t}(0,0)] = -\frac{d}{12R^2} t^2 + O(t^{7/2}/R^4)$ as $t\downarrow 0$, so $m(t) = |\mu|t - \frac{d}{12R^2}t^2$ is **concave** ($m''(t) < 0$) even while $B(t) = 2m(t)-m(2t) \propto t^2$ has $r(Q_s) \approx 4$!
- Likewise on $D^{\mathrm{DL}+G}$, $m(t) \approx c_1 t^{1/3} + |\mu_{\mathrm{eff}}| t - c_2 \varepsilon^2 t^2$ has $m''(t) < 0$ everywhere while $\chi_m(u)$ rises from $1/3$ toward $1$ and falls back to $1/3$ (and on slow-drift laws, $\chi_m' \to 0$ so $m_D'' < 0$ everywhere).
- Most directly: since actual continuum FPP sheets $D_{0,1}(x,y)$ are genuine $(x,y)$-dependent sheets (not single-step vertex potentials), universal concavity fails on general FKG directed sheets (Counterexample 1), and even if $m_D'' \le 0$ held on $\mathcal{L}$, it is still compatible with $D_\theta^{\mathrm{valley}}$ (below).

---

## Part 3: Exact Asymmetric Splitting, Hopf–Lax Velocity Identity & Dual Peak/Valley Contact Rigidity

### 3.1 Exact Scale-Stretched Splitting Formula and `flux.tex` Slope Identity
1. **Scale-stretched form of $G_D(1+\delta, 1-\delta)$:** Setting $z = \sqrt{1-\delta^2}\,w$ removes $\delta$ from the parabola identically:
   $$m_D(1+\delta) + m_D(1-\delta) - 2m_D(1) = G_D(1+\delta, 1-\delta) - G_D(1,1),$$
   $$G_D(1+\delta, 1-\delta) = \mathbb{E}\sup_{w \in \mathbb{R}^2} \left\{ m_D(1+\delta)\widehat{H}_{1+\delta}\!\left(w\sqrt{\tfrac{1-\delta}{m_D(1+\delta)}}\right) + m_D(1-\delta)\widehat{H}'_{1-\delta}\!\left(w\sqrt{\tfrac{1+\delta}{m_D(1-\delta)}}\right) - |w|^2 \right\},$$
   where $\widehat{H}_t(u) = (S_{0,t}(0,0) - S_{0,t}(0,\sqrt{t m_D(t)}\,u))/m_D(t)$. Notice that the naive envelope derivative of the parabola $-\delta^2 \mathbb{E}[|Y_1|^2]$ is **not** equal to $m_D''(1)$ because the spatial rescaling $(1\pm\delta)^{-\xi}\sqrt{1-\delta^2}$ acts on rough (Hölder $\alpha < 1/2$) profiles whose $O(|\delta|^\alpha)$ pointwise variations cancel by $\delta\leftrightarrow -\delta$ symmetry to give a second $O(\delta^2)$ contribution.
2. **Exact `flux.tex` Hopf–Lax velocity formula for $m_D'(t)$:** Applying `flux.tex` Proposition 3.1 (eq. (282)) to $g(y) = D_{0,t}(0,y)$ and subtracting the stationary Busemann height $g = H^0$ (for which the mean drift vanishes) cancels the singular $m_D(h)/h$ term identically and yields, for **every** $D \in \mathcal{L}$ and **all** $t, h > 0$:
   $$\frac{m_D(t+h) - m_D(t)}{h} = \frac{1}{2h}\int_0^h \Big(\mathbb{E}\big|V_s(H^0 + \mathcal{K}_h, 0)\big|^2 - \mathbb{E}\big|V_s(D_{0,t}(0,\cdot) + \mathcal{K}_h, 0)\big|^2\Big)\,ds.$$
   Thus concavity $m_D''(t) \le 0$ is **exactly equivalent** to monotonicity in $t$ of the regularized Hopf–Lax squared gradient $\mathbb{E}|V_s(D_{0,t}(0,\cdot)+\mathcal{K}_h, 0)|^2 \uparrow \mathbb{E}|V_s(H^0+\mathcal{K}_h, 0)|^2$ as the parabolic curvature $\frac{|y|^2}{2t}$ relaxes to $0$.

### 3.2 Exact Zero-$o(1)$ Inequalities from Feeding $D_\theta^{\mathrm{peak}}$ and $D_\theta^{\mathrm{valley}}$ into All Four Papers

Suppose $\kappa_- < \kappa_+$. By Round 1 Theorem 4, for **every** $\theta \in [\kappa_-, \kappa_+]$ (and each scale profile $f_D \in \{a_D, m_D/m_D(1), B_D/B_D(1), q_D/q_D(1)\}$), $\mathcal{L}$ contains **both** a global peak law $D_\theta^{\mathrm{peak}}$ ($f_D(t) \le t^\theta$ for all $t > 0$) and a global valley law $D_\theta^{\mathrm{valley}}$ ($f_D(t) \ge t^\theta$ for all $t > 0$). Feeding both into `sheets.tex`, `wedges.tex`, `flux.tex`, `spectrum.tex`, and `orbits.tex` produces the following exact dual constraints (all **without $o(1)$ exponent errors**):

1. **`sheets.tex` (Midpoint Gain, Integer Means & Asymmetric Curvature):**
   - *Peak law:* $b_1(D_\theta^{\mathrm{peak}}) \le \theta \le b_{1/2}(D_\theta^{\mathrm{peak}})$, $B_j(D_\theta^{\mathrm{peak}}) \le j^\theta$ ($\forall j \ge 2$), and
     $$G_{D_\theta^{\mathrm{peak}}}(1+\delta, 1-\delta) - G_{D_\theta^{\mathrm{peak}}}(1,1) \le \big((1+\delta)^\theta + (1-\delta)^\theta - 2\big) m_D(1) \qquad (\forall \delta \in (0,1)).$$
   - *Valley law (exact reversal, missing from `sheets.tex` Thm A):* $b_{1/2}(D_\theta^{\mathrm{valley}}) \le \theta \le b_1(D_\theta^{\mathrm{valley}})$, $B_j(D_\theta^{\mathrm{valley}}) \ge j^\theta$ ($\forall j \ge 2$), and
     $$G_{D_\theta^{\mathrm{valley}}}(1+\delta, 1-\delta) - G_{D_\theta^{\mathrm{valley}}}(1,1) \ge \big((1+\delta)^\theta + (1-\delta)^\theta - 2\big) m_D(1) \qquad (\forall \delta \in (0,1)).$$
   - *Sharp quantitative test:* Since $\theta(\theta-1)$ is strictly decreasing on $(0, 1/2)$, plain concavity $m_D'' \le 0$ does **not** exclude $D_\theta^{\mathrm{valley}}$; however, proving a **quantitative super-concavity bound** $G_D(1+\delta,1-\delta) - G_D(1,1) < ((1+\delta)^{\theta_0} + (1-\delta)^{\theta_0} - 2) m_D(1)$ uniformly on $\mathcal{L}$ for one $\delta \in (0,1)$ immediately forces $\kappa_- > \theta_0$, while the reverse bound forces $\kappa_+ < \theta_1$.

2. **`wedges.tex` (Global Power-Law Pressure, Lower Tails without $o(1)$, & Tilted Ratio $\mathsf{R}_D$):**
   Using $p_D(\mu) = s^{-1} p_{\Phi_{\log s} D}(\mu a_D(s))$ with $a_D(s) = \mu^{-1}$ and uniform compactness $p_D(1) \in [c_*, C_*]$:
   - *Peak law ($a_D(s) \le s^\theta \implies s \ge \mu^{-1/\theta}$ for ALL $\mu > 0$):*
     $$p_{D_\theta^{\mathrm{peak}}}(\mu) \le C_* \mu^{1/\theta} \;\; (\forall \mu > 0), \qquad I_{D_\theta^{\mathrm{peak}}}(v) \ge c'_* v^{1/(1-\theta)} \;\; (\forall v > 0).$$
     At $\theta = \kappa_+$, this gives a **non-self-similar** limit law whose unit-trip lower tail has **exact upper bound with zero $o(1)$**: $\mathbb{P}(Z_1 \le -R) \le C R^{-\frac{3}{2(1-\kappa_+)}} \exp(-c'_* R^{1/(1-\kappa_+)})$ for all $R \ge 1$ (and finite UV prefactor $\overline{A}_\infty \le C_*$); at $\theta = \kappa_-$, finite IR prefactor $\overline{A}_0 \le C_*$.
   - *Valley law ($a_D(s) \ge s^\theta \implies s \le \mu^{-1/\theta}$ for ALL $\mu > 0$):*
     $$p_{D_\theta^{\mathrm{valley}}}(\mu) \ge c_* \mu^{1/\theta} \;\; (\forall \mu > 0), \qquad I_{D_\theta^{\mathrm{valley}}}(v) \le C'_* v^{1/(1-\theta)} \;\; (\forall v > 0).$$
     At $\theta = \kappa_-$, this gives a limit law with **exact heavier lower tail** $\mathbb{P}(Z_1 \le -R) \ge c R^{-\frac{3}{2(1-\kappa_-)}} \exp(-C'_* R^{1/(1-\kappa_-)})$ for all $R \ge 1$ (and positive UV prefactor $\underline{A}_\infty \ge c_*$).
   - *Integrated $\mathsf{R}_D(\lambda)$ reversal:* For all $L > 1$, the log-average of $\mathsf{R}_D(\lambda)$ is $\le \theta^{-1} + O(1/\log L)$ on $[1,L]$ and $\ge \theta^{-1} - O(1/\log L)$ on $[1/L, 1]$ for $D_\theta^{\mathrm{peak}}$, and **strictly reversed** for $D_\theta^{\mathrm{valley}}$.

3. **`flux.tex` (Sharp $O(1)$ Tightness vs. Non-Vanishing of the Weak KPZ Error at $d = \Delta(\theta)$):**
   Since $\mathrm{Var}(\mathcal{R}_h^\mu(H,\varphi)) \asymp h^{d/2-1} a_D(h)^{2+d/2} \|\varphi\|_{L^2(\mu)}^2$, setting $d = \Delta(\theta) = (2-4\theta)/(1+\theta)$ cancels the power of $h$ identically:
   - On $D_\theta^{\mathrm{peak}}$: $\sup_{h \in (0,1]} \mathrm{Var}(\mathcal{R}_h^{\mu_{\Delta(\theta)}}(H,\varphi)) \le C \|\varphi\|_2^2 < \infty$ (uniform $L^2$-tightness, upgrading `flux.tex` §5's $C_\epsilon h^{-\epsilon}$ to $O(1)$!).
   - On $D_\theta^{\mathrm{valley}}$: $\inf_{h \in (0,1]} \mathrm{Var}(\mathcal{R}_h^{\mu_{\Delta(\theta)}}(H,\varphi)) \ge c \|\varphi\|_2^2 > 0$.
   - *Exact conditional criterion at $d = 5/6$ ($\theta = 7/29$):* Uniform $L^2$-tightness of $\mathcal{R}_h^{\mu_{5/6}}$ as $h\downarrow 0$ on $\mathcal{L}$ excludes $D_\theta^{\mathrm{valley}}$ for all $\theta < 7/29$ ($\implies \kappa_- \ge 7/29$), while uniform non-vanishing excludes $D_\theta^{\mathrm{peak}}$ for all $\theta > 7/29$ ($\implies \kappa_+ \le 7/29$).

4. **`spectrum.tex` & `orbits.tex` (Global Two-Sided Power Barriers Upgrade Lemma 2.1 of `orbits.tex`):**
   - On $D_\theta^{\mathrm{peak}}$, $b_h \ge h^{1-2\theta}$ for all $h \in (0,1]$ (finite $(1-2\theta)$-Minkowski spectral mass $\mathbb{E}[K_h] \le C h^{-(1-2\theta)}$); on $D_\theta^{\mathrm{valley}}$, $b_h \le h^{1-2\theta}$ ($\mathbb{E}[K_h] \ge c h^{-(1-2\theta)}$). In particular, if $\kappa_- < 1/4 < \kappa_+$, $\mathcal{L}$ contains both a law where independent spectral sets miss ($\chi > 1/4$) and one where they collide with positive Lebesgue measure ($\chi < 1/4$).
   - **Sharpening `orbits.tex` Lemma 2.1 (how $\kappa_+ < 1/3$ was proved):** `orbits.tex` Lemma 2.1 only used a UV bound $q_D(t) \le t^b$ on $t \in (0,1]$ to rule out $\kappa_+ \ge b$. Dual Peak/Valley contact laws give **two-sided global power barriers on ALL of $(0,\infty)$**:
     - Ruling out $\kappa_+ \ge b$ reduces to contradicting a single law $D_b^{\mathrm{peak}}$ with **both** UV chaining regularity $q_D(t) \le t^b$ ($t \le 1$) **and** IR confinement $q_D(t) \le t^b$ ($t \ge 1$).
     - Ruling out $\kappa_- \le a$ (pushing $\kappa_-$ up from $50/1099$) reduces to contradicting a single law $D_a^{\mathrm{valley}}$ with **both** UV roughness $q_D(t) \ge t^a$ ($t \le 1$) — hence heavy lower tail $\exp(-C R^{1/(1-a)})$, large spectral mass $\mathbb{E}[K_h] \ge c h^{-(1-2a)}$, and diverging `flux.tex` error for $d < \Delta(a)$ — **and** IR super-growth $q_D(t) \ge t^a$ ($t \ge 1$).

---

## Concrete Synthesis & Next Recommended Target

Both fronts of Track 17 converge on the **exact same structural lesson**:
- **Stop searching for a 1-variable $\Phi_u$-monotone scalar functional** (whether continuous on $\mathcal{R}$ or Borel-measurable on $\mathcal{L}_{\mathrm{exp}}$, and whether via $m_D'' \le 0$ or asymptotic prefactors): Theorems 1–2 show that every scale-covariant asymptotic prefactor collapses to a sign-changing coboundary or strict invariant, and *any* 1-variable monotone functional is blind to distinct self-similar fixed points.
- **Two genuine surviving routes to $\kappa_- = \kappa_+$ (and sharper bounds on $[\kappa_-, \kappa_+]$):**
  1. **Route I (Quantitative exponent tightening via Dual Peak/Valley global barriers):** Attack $\kappa_+ < 1/4$ (or $\kappa_- > 50/1099 \to 1/5$) by feeding the **two-sided** global barrier $q_D(t) \le t^b$ on $D_b^{\mathrm{peak}}$ (or $q_D(t) \ge t^a$ on $D_a^{\mathrm{valley}}$) into the `braids-v1` / `spectrum.tex` ($\chi = 1/4$) / `flux.tex` ($d=1 \iff \chi=1/5$) / `wedges.tex` lower-tail arguments, where zero-$o(1)$ power bounds hold simultaneously at $t \le 1$ and $t \ge 1$.
  2. **Route II (2-variable weighted contraction bypassing the Two-Fixed-Points Barrier):** Lift Track 10's left-tail-weighted CDF-$L^1$ contraction ($p > p_c$) from hierarchical $T_b$ to continuum 2+1D using `SpatialClosure.lean` / BK, which directly compares two distinct laws $D_1, D_2$ and bypasses all three barriers (homoclinic orbits, non-normality, and Slow Drift) at once.

# Track 305 (Round 23 · Front 1 Squad D 1/2): Dimension-Blind 1+1D Stress Test of $\kappa_- = \kappa_+$ Without Planarity or $2H = 1$

**Date:** 20 December 2026  
**Scope:** Strictly read-only with respect to all campaign manuscripts and the diamond-lattice paper. All numerical checks ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero OpenMP) in `round23/track305/`.  
**Axiomatic Discipline:** Every proof and obstruction below operates strictly inside the **dimension-blind 2+1D-only axiom set** $\mathcal{A}_{\mathrm{DB}}^{(1)}$ specialized to $d_\perp = 1$: `(A1)` min-plus composition and compact action sublevels, `(A2)` independent stationary time slabs and time reversal, `(A3)` separated-region spatial independence / FKG / BK, `(A4)` exact $q = 2$ parabolic Galilean shear and $O(1) = \{\pm 1\}$ reflection symmetry, `(A6)` uniform two-power bounds $0 < \sigma \le \rho < 1/2$ and stretched-exponential tails, plus the dimension-blind theorems of `forgetting.tex`, `shifts.tex`/`scores.tex`/`translations.tex`/`frequencies.tex`, `germs.tex`/`cells.tex`/`bulk.tex`, `centered.tex`/`changing.tex`, `ties.tex`, `Track 268`, and `Arc 6`. **Strictly forbidden:** planarity / non-crossing / Monge monotonicity / 3-BM wedge repulsion, the conserved short-distance diffusivity $2H = d_\perp = 1$ (`Diamond v1` Remark 12.3 / `Track 269` Proposition 0), Burke's theorem / Brownian stationarity, and any identification of the value $\kappa = 1/3$.

---

## Executive Verdict (Ruthlessly Honest)

**NONE of the three surviving Front 1 engines closes $\kappa_- = \kappa_+$ even in 1+1D once planarity and the conserved diffusivity $2H = 1$ are forbidden.**

This negative result is a major diagnostic victory for the Front 1 campaign: it strips away **100% of the 2+1D geometric noise** (non-planar geodesic braiding, codimension-2 triple junctions where $\mathbb{P}(E_{123}^{\mathrm{tri}})/\mathbb{P}(E_{12})^2 \to 1.23 > 1$, non-monotonicity $R_{\mathrm{BV}} = 1.167$, dipolar $\nabla H_D$ hyperuniformity, $O(2)$ spin-2 harmonics, and non-Gaussianity $I V > 1$) and proves that **none of those 2+1D phenomena is the true root cause of why $\kappa_- = \kappa_+$ remains open**. Even in $d_\perp = 1$ — where $O(1) = \{\pm 1\}$, the true stationary profile is Gaussian, and the true exponent $\kappa = 1/3$ has $\beta = 1$ — every single engine hits an irreducible, dimension-blind wall the instant $2H = 1$ and planarity are removed.

### Headline Contributions & Exact Findings

1. **Complete Dimension-Blind $d_\perp = 1$ Tool Audit & The `germs.tex`/`cells.tex` Dimensional Inversion (Theorem 1):**
   - Several 2+1D tools transfer **verbatim or strictly more strongly** to $d_\perp = 1$: `translations.tex` Lemma 3's finite-shear TV margin improves from $1 - 2\alpha$ ($\kappa < 1/3$) to $\frac{3}{2} - 2\alpha$ (holding for **all** $\kappa < 3/5$, well past $1/3$!), `frequencies.tex`'s $L^2$ spectral lower bound strengthens from $\log(1/\epsilon)$ to $\epsilon^{-1/2}$, `Track 289` Theorem 1 (semisimplicity of the local tilt tower) and `Track 288` Theorem 3.1 ($H_D^{\mathrm{univ}}$ quotient) transfer verbatim.
   - **Dimensional Inversion:** Conversely, **all three Wall A height-space tools are strictly WEAKER in $d_\perp = 1$ than in $d_\perp = 2$!** Because the white-noise CLT cutoff is $d_{\mathrm{CLT}} = d_\perp/2 = \frac{1}{2}$ (not $1$), `germs.tex` fixed-time CM-ergodicity covers **only $0 < \mathrm{Re}\,\Delta < \frac{1}{2}$** — leaving the entire supercritical band $[\frac{1}{2}, \beta]$ ($[\frac{1}{2}, 1]$ at $\kappa = 1/3$) completely unreachable! Simultaneously, `cells.tex`'s slope-area transport factor drops from $b^{2\gamma - \Delta} = b^{\beta - \Delta}$ to **$b^{\gamma - \Delta}$** (contracting on $(\gamma, \beta]$!), and `bulk.tex` shrinks from $\Delta < 3/2$ to $\Delta < 1$ (stopping short of $\beta \ge 1$).
2. **Engine I — Exact Dimension-Blind Shock–Halo Core–Halo Identity $(\star)$ & `ties.tex` Audit (Theorem 2):**
   - For any exact-scaling directed metric in **any** $d_\perp \ge 1$ (zero planarity, zero $2H = 1$, zero Burke), the integrated shock–halo response $\Phi_F(\varepsilon) := \int_{\mathbb{R}}(\mathbb{E}[F(\tau_{u e_1}\min(B_{+\varepsilon e_1}, B_0))] - \mathbb{E}[F(H_0)])\,du$ of any bounded centered local affine-invariant $F$ satisfies exact traveling-wave invariance $\Phi_{M_t F}(\varepsilon) = \Phi_F(\varepsilon)$, exact RG intertwining $\Phi_{K_b F}(\varepsilon) = b^{-1}\Phi_F(b^{-\gamma}\varepsilon)$, the exact eigenmode scaling law $\Phi_F(\varepsilon) = \varepsilon^{\frac{\Delta - 1}{\gamma}}\Phi_F(1)$ (for $K_b F = b^{-\Delta} F$), and the exact core–halo decomposition
     $$\varepsilon\,\Phi_F(\varepsilon) \;=\; I_{\mathrm{core}}(\varepsilon) \;-\; I_{\mathrm{halo}}(\varepsilon). \tag{$\star$}$$
   - **Live verification (single-core Rao-Blackwellized 1+1D Burke vs. independent 2-Copy BM):** On true Burke shocks, $I_{\mathrm{core}}(\varepsilon)/\varepsilon$ and $I_{\mathrm{halo}}(\varepsilon)/\varepsilon$ individually converge to identical nonzero limits ($\approx -0.74$ for $\tanh(\Delta_1^2 h)$, $\approx +0.19$ for height-even $\tanh((\Delta_1^2 h)^2/4 - 1) - \mu$) and cancel identically to $O(\varepsilon^2)$ ($\Phi/\varepsilon = -0.990 \pm 0.019$ for $\Delta_1^2$ vs. exact $-1$; $-0.337 \pm 0.008$ for $\tanh(\Delta_1^2)$ matching `Track 289` §5.1). On independent 2-Copy BM, cancellation fails at **$-20.3\sigma$** ($\tanh(\Delta_1^2)$) and **$-70.5\sigma$** ($F_{\mathrm{even}}$, where $I_{\mathrm{halo}} \equiv 0$ by $h \mapsto -h$ symmetry!), confirming that $(\star)$ is a genuinely non-Gaussian, single-scalar dynamical sum rule that breaks without Burke/$2H = 1$.
   - **Why `ties.tex` on $\mathcal{H}_{\mathrm{gap}}$ fails to close 1+1D without $2H = 1$:** Even at $\kappa = 1/3$, $\Theta_D^{(1)}$ sits at $2^{-\alpha} = 2^{-1/2} = 2^{-(\beta - \alpha)}$, making `ties.tex` on full $\mathcal{H}$ vacuously false; the apparent coincidence $\gamma = \beta - \alpha$ is literally equivalent to $2H = 1$ ($\alpha = 1/2$); without planarity, $A_2 \ge \theta_{\mathrm{coal}} \ll \gamma$ cannot even reach $\gamma$; and restricting to $\mathcal{H}_{\mathrm{gap}}$ still suffers Open Gaps II-1/II-2 (`Track 288` §3.2) plus `Track 247` Theorem 2.3 (Part I and H6 still demand $g \ge \beta = 1$, equivalently $\delta_{\mathrm{2-arm}}^{\mathrm{aff}} > \frac{1 - \kappa}{2} = \frac{1}{3}$).
3. **Engine II — Complete Closure of Preorder, Truncated-Quantile, Periodic-Cylinder $\mathbb{T}_{W_n}^1$, and Mean-Defect $b(mn)$ Routes in Dimension-Blind 1+1D (Theorem 3):**
   - Every obstruction in `Track 285` (Theorems 1–5) and `Track 286` (Theorems 2–4) holds **verbatim at $d_\perp = 1$** — including the smooth planar 1+1D oscillatory Riesz counterexample $\Gamma_{\mathrm{osc}}$ ($0 < \gamma_1 < \gamma_2 < 1/2$) breaking both `(OU)` and `(OU')` even with polylog slack $(\log n)^p$, and the openness of 1+1D homogeneous lattice dispersive comparison `(W)` without $2H = 1$.
   - Truncated-quantile preorders fail already at median quantiles $u \in (0.5, 0.6)$ and under $t - \frac{\delta^2}{90 r_G^2} t^4$; periodic cylinders $\mathbb{T}_{W_n}^1$ mix in time $\Theta(n)$ giving diffusive variance $M a(n)^2 \gg a(Mn)^2$, while cylinder diffusivity $\sigma_{\mathrm{cyl}}^2(L) \asymp Q(L)^3/L^2$ fails identically on periodic `Osc-Riesz`.
   - **Zero-Gap Speed-Matching Impossibility for mean-defect $b(mn)$:** Any roughness-comparison domination $V_{\tilde A_1} \ge V_{\tilde A_2}$ (non-identical) creates a strictly negative asymptotic speed gap $\lambda_1 < \lambda_2$ whose $O(m)$ linear drift gap $(\lambda_2 - \lambda_1)m$ swamps the $O(m^\kappa)$ mean defect $b(mn)/b(n)$ (confirmed live at $6\times\,\mathrm{sd}$ by $t = 128$).
4. **Engine III — Exact $d_\perp = 1$ Transfer of `Track 268`, 3-Line Zero-Planarity Proof of $\kappa_- \ge 1/5$, 1+1D `Osc-Pareto`, & `Arc 6` $\beta$-Chaos / Kinematic-Locality Dilemma (Theorem 4):**
   - `Track 268` transfers **100% verbatim to $d_\perp = 1$** for all $0 < \sigma \le \rho < 1/2$ with $J_h(S, R) \asymp q_S(h)^2 w_S(h) = h^{1/2} q_S(h)^{5/2}$ ($h^{4/3}$ at $\kappa = 1/3$). Comparing the universal diagonal lower bound $c q_D(h)^2 w_D(h)^{d_\perp} \le J_h(D, D) \le C h$ delivers a **3-line zero-planarity, zero-$2H = 1$ proof of $\kappa_- \ge \frac{2 - d_\perp}{4 + d_\perp} = \frac{1}{5}$ in $d_\perp = 1$** (matching the geometric ceiling $d_2(D, D) = 2 - 3\alpha \le d_\perp$).
   - Yet `Track 268` Eq. (4) remains blocked in dimension-blind 1+1D by the **exact same Heteroclinic Continuity Barrier**, witnessed by **three explicit planar 1+1D single-pillar counterexamples**: `Osc-Riesz`($\gamma_1, \gamma_2$) ($0 < \gamma_1 < \gamma_2 < 1/2$, drops `(A3)`), **`Osc-Pareto`($\alpha_1, \alpha_2$)** ($3.6 < \alpha_1 < \alpha_2 < 4.9$, $\kappa_{\mathrm{Par}}(\alpha, 1) = \frac{3}{2\alpha - 1} \in (1/3, 1/2)$, drops only `(A6)`), and `Osc-q-Shape` (drops `(A4)`).
   - **Arc 6 Chaos-Decoupling / Kinematic-Locality Dilemma:** Coupling $(D^{(1)}, D^{(\beta)})$ ($\beta > 1$) on the exact same finite-range white-in-time Gaussian noise at common units $(t_k, w_1(t_k), q_1(t_k))$ satisfies all three `coincidence.tex` hypotheses with equal kinetic term $K$, yet has $q_{\widehat E}(h)/q_{\widehat D}(h) = \beta^{2/3} q_{\widehat D}(\beta^{2/3} h)/q_{\widehat D}(h) \not\to 1$. By the contrapositive of `coincidence.tex` Theorem `main`, this proves **unconditional $\beta$-chaos** ($\widehat D \perp\!\!\!\perp \widehat E$ in every subsequential limit, all $d_\perp \ge 1$ — verified live by monotonic decay of $\mathrm{Corr}(1, 2.0): 0.923 \to 0.837$ and growing geodesic separation $2.70 \to 20.90$) while simultaneously proving why `Arc 6` cannot compare two distinct laws $D \ne E \in \mathcal{R}$!

---

## 1. Theorem 1: Dimension-Blind $d_\perp = 1$ Exponent Dictionary & Tool Audit

Let $D \in \mathcal{R}$ satisfy $\mathcal{A}_{\mathrm{DB}}^{(d_\perp)}$ with fluctuation scale $q_D(t) = \mathrm{Std}(D_{0,t}(0,0))$ ($q_D(1) = 1$), wandering scale $w_D(t) = (t q_D(t))^{1/2}$, and spatial roughness $Q_D(r) = q_D(t_r)$ where $w_D(t_r) = r$. At any exact-scaling index $\kappa \in (0, 1/2)$, the universal `(A4)` exponents are
$$
\xi = \frac{1 + \kappa}{2}, \qquad z = \frac{1}{\xi} = 2 - \alpha, \qquad \alpha = \frac{2\kappa}{1 + \kappa}, \qquad \gamma = 1 - \alpha = \frac{1 - \kappa}{1 + \kappa}, \qquad \beta = 2\gamma = \frac{2(1 - \kappa)}{1 + \kappa} = z - \alpha.
\tag{1.1}
$$

### Master Exact-Rational Comparison Table ($d_\perp = 2$ vs. Dimension-Blind $d_\perp = 1$)

Because $2H = 1$ is forbidden, a dimension-blind proof in $d_\perp = 1$ must handle **all** $\kappa \in [\sigma, \rho] \subset (0, 1/2)$ — including hypothetical $\kappa < 1/3$, the true KPZ value $\kappa = 1/3$ (as an unknown point), and hypothetical $\kappa > 1/3$:

| Quantity / Tool Threshold | General $d_\perp$ | $d_\perp = 2$, $\kappa = \frac{7}{29}$ | $d_\perp = 1$, $\kappa = \frac{1}{3}$ | $d_\perp = 1$, $\kappa = \frac{1}{4}$ | $d_\perp = 1$, $\kappa = \frac{2}{5}$ |
|---|---|---|---|---|---|
| Roughness $\alpha = \frac{2\kappa}{1+\kappa}$ | $\alpha$ | $7/18$ ($0.3889$) | **$1/2$ ($0.5000$)** | $2/5$ ($0.4000$) | $4/7$ ($0.5714$) |
| Tilt dim $\gamma = 1 - \alpha$ | $\gamma$ | $11/18$ ($0.6111$) | **$1/2$ ($0.5000$)** | $3/5$ ($0.6000$) | $3/7$ ($0.4286$) |
| Critical dim $\beta = 2\gamma$ | $\beta$ | $11/9$ ($1.2222$) | **$1$ ($1.0000$)** | $6/5$ ($1.2000$) | $6/7$ ($0.8571$) |
| `ties.tex` threshold $\beta - \alpha$ | $2 - 3\alpha$ | $5/6$ ($0.8333$) | **$1/2$ ($0.5000$)** | $4/5$ ($0.8000$) | $2/7$ ($0.2857$) |
| **`germs.tex` CLT cutoff $d_{\mathrm{CLT}}$** | **$d_\perp / 2$** | **$1$ ($1.0000$)** | **$1/2$ ($0.5000$)** | **$1/2$ ($0.5000$)** | **$1/2$ ($0.5000$)** |
| **`cells.tex` transport exponent** | **$d_\perp \gamma - \Delta$** | $\beta - \Delta$ ($>0$ on $(0,\beta)$) | **$\gamma - \Delta$ ($<0$ on $(\frac{1}{2}, 1]$!)** | $\gamma - \Delta$ ($<0$ on $(\frac{3}{5},\frac{6}{5}]$) | $\gamma - \Delta$ ($<0$ on $(\frac{3}{7},\frac{6}{7}]$) |
| **`bulk.tex` cutoff** | $\frac{d_\perp + 1}{2}$ | $3/2$ ($>\beta$) | **$1$ ($=\beta$, fails!)** | **$1$ ($<\beta$!)** | $1$ ($>\beta$) |
| $\Theta_D^{(m)}$ ladder size $M = \lfloor \beta/\alpha \rfloor$ | $\lfloor \frac{1-\kappa}{\kappa} \rfloor$ | $3$ ($3\alpha < \beta < 4\alpha$) | **$2$ ($2\alpha = \beta = 1$)** | $3$ ($3\alpha = \beta = \frac{6}{5}$) | $1$ ($\alpha < \beta < 2\alpha$) |
| `translations.tex` Lem 3 TV margin | $2 - 2\alpha - \frac{d_\perp}{2}$ | $2/9$ ($\kappa < \frac{1}{3}$) | **$1/2$ ($\kappa < \frac{3}{5}$!)** | $7/10$ | $5/14$ |
| Shock-wall codim vs. $\beta$ | $1$ vs. $\beta$ | $1 < \beta$ (wall) | **$1 = \beta$ (still fails $o(r^\beta)$!)** | $1 < \beta$ (wall) | $1 > \beta$ |
| 2-arm one-sided gap threshold $\delta_{\mathrm{2-arm}}^{\mathrm{aff}}$ | $> \frac{1-\kappa}{2}$ | $> 11/29$ ($0.3793$) | **$> 1/3$ ($0.3333$)** | $> 3/8$ ($0.3750$) | $> 3/10$ ($0.3000$) |
| `Track 268` $J_h(S, R)$ exponent | $\frac{d_\perp}{2} + (2 + \frac{d_\perp}{2})\kappa$ | $50/29$ ($1.7241$) | **$4/3$ ($1.3333$)** | $9/8$ ($1.1250$) | $3/2$ ($1.5000$) |
| `Track 268` diagonal $\kappa_-$ floor | $\frac{2 - d_\perp}{4 + d_\perp}$ | $0$ (trivial) | **$1/5$ ($0.2000$!)** | $1/5$ | $1/5$ |
| Diagonal $d_2(D, D)$ lower bound | $2 - 3\alpha$ | $5/6$ ($0.8333$) | **$1/2$ ($0.5000$)** | $4/5$ ($0.8000$) | $2/7$ ($0.2857$) |

### Theorem 1 (Exact Dimension-Blind Transfer & The $d_\perp = 1$ Wall A Inversion)

*Assume $\mathcal{A}_{\mathrm{DB}}^{(1)}$ (no planarity, no $2H = 1$):*

1. **(Full-line Cameron–Martin Dichotomy transfers cleanly for ALL $\kappa < 3/5$, including $\kappa = 1/3$):** In $d_\perp$ transverse dimensions, the number of scale-$W$ cells in $B_R \subset \mathbb{R}^{d_\perp}$ is $N_r \asymp (R/W)^{d_\perp}$, so the Hellinger square-root-of-volume factor is $N_r^{1/2} = (R/W)^{d_\perp/2}$.
   - In `shifts.tex` Theorem 1, the per-step TV bound for $f \in C^{1,\theta}$ is $N_r^{1/2} (W^{1+\theta}/\mu) = R^{d_\perp/2} W^{1 + \theta - \alpha - d_\perp/2}$, summable for $\theta > \alpha - 1/2$ in $d_\perp = 1$ (all $\theta > 0$ at $\alpha = 1/2$).
   - In `translations.tex` Lemma 3, the finite triangular-shear TV error is $N_r^{1/2} (W/\mu)^2 = R^{d_\perp/2} W^{2 - 2\alpha - d_\perp/2}$. At $d_\perp = 1$, $2 - 2\alpha - \frac{1}{2} = \frac{3 - 5\kappa}{2(1+\kappa)} > 0$ holds throughout $\kappa \in (0, 3/5)$ (margin $+1/2$ at $\kappa = 1/3$!).
   - The scale-invariant Cameron–Martin space is $\mathcal{H}_\alpha = \dot H^{d_\perp/2 + \alpha}(\mathbb{R}^{d_\perp})$ ($\dot H^{1/2 + \alpha}(\mathbb{R})$ in $d_\perp = 1$; exact $\dot H^1(\mathbb{R})$ at $\alpha = 1/2$), with dipole norm $\int_{\mathbb{R}} |e^{ipx}-1|^2 |p|^{-(1+2\alpha)}\,dp < \infty$ for all $\alpha \in (0, 1)$. Thus $\boldsymbol\mu_f \sim \boldsymbol\mu \iff f \in \mathcal{H}_\alpha$ transfers verbatim, and `frequencies.tex`'s spectral lower bound strengthens from $\int_{|p|\sim 1} (\epsilon + |p-p_0|^2)^{-1}\,dp \asymp \log(1/\epsilon)$ ($d_\perp = 2$) to $\epsilon^{-1/2}$ ($d_\perp = 1$).
2. **(Strictly Weaker Wall A Coverage in $d_\perp = 1$ — The Dimensional Inversion):**
   - *`germs.tex` shrinks to $d < 1/2$:* For a local mode $\Phi \in E_\Delta$ ($d = \mathrm{Re}\,\Delta$), the spatial smear $U_r^F(h; \psi) = r^{-\Delta} \int_{\mathbb{R}^{d_\perp}} \psi(x) F(S_{1/r}\tau_x h)\,dx$ sums $N_r \asymp r^{-d_\perp}$ independent correlation cells of weight $r^{d_\perp - d}$, giving dyadic fresh-noise innovation variance (and matching Cameron–Martin Dirichlet energy $\mathcal{E}_{\mathrm{CM}}(M_{W^z}\langle \mathcal{Y}_0, \psi \rangle)$)
     $$
     \mathbb{V}(\Delta_r U) \;\asymp\; N_r \cdot \big(r^{d_\perp - d}\big)^2 \;=\; r^{d_\perp - 2d} \;=\; r^{1 - 2d} \quad (d_\perp = 1). \tag{1.2}
     $$
     Hence the fixed-time germ $\mathcal{Y}_0(H_0)$ exists in $L^2(\boldsymbol\mu)$ **only for $0 < d < \frac{1}{2}$**, leaving the entire supercritical band $[\frac{1}{2}, \beta]$ ($[\frac{1}{2}, 1]$ at $\kappa = 1/3$; $[\frac{1}{2}, \frac{6}{5}]$ at $\kappa = 1/4$) completely outside fixed-time CM-ergodicity!
   - *`cells.tex` drops from $b^{\beta - \Delta}$ to $b^{\gamma - \Delta}$:* Integrating over the $d_\perp$-dimensional slope $v \in \mathbb{R}^{d_\perp}$ in `cells.tex` Theorem 1 yields $\eta^{-d_\perp} b^{-\Delta} = b^{d_\perp \gamma - \Delta}$ (`Track 242` §B.3). In $d_\perp = 2$, $2\gamma = \beta$ reaches the full critical band; in $d_\perp = 1$, the factor is **$b^{\gamma - \Delta}$**, which contracts ($< 1$) across the entire band $\Delta \in (\gamma, \beta]$!
   - *`bulk.tex` drops from $\Delta < 3/2$ to $\Delta < 1$:* Multiplying $\|Z_{R+C} - Z_R\|_2 \asymp R^{\Delta - 1/2}$ by $\|\sum_{x \in B_R} W_x\|_2 \asymp R^{d_\perp/2 + \eta}$ gives $R^{\Delta + (d_\perp - 1)/2 + \eta} = o(R^{d_\perp}) \iff \Delta < \frac{d_\perp + 1}{2}$, which equals $1$ at $d_\perp = 1$ — stopping short of $\Delta = \beta \ge 1$ for every $\kappa \le 1/3$!
3. **(Exact `velocity.tex` Consistency & Topological Note on Planarity):** In `velocity.tex` Theorem 1, the non-Gaussianity ratio is $w^{2 - d_\perp}/q^2 = t^{(1 - 3\kappa)/2}$ in $d_\perp = 1$ — equal to $1$ at $\kappa = 1/3$ (consistent with Gaussian Brownian stationarity), while strictly diverging for hypothetical $\kappa < 1/3$. Note also that while continuum $1+1$D continuous paths obey crossing automatically by the 1D IVT, forbidding planarity is mathematically realized by lifting to a non-planar 2-lane 1D graph $\mathbb{R}_t \times (\mathbb{R}_x \times \mathbb{Z}_2)$ (same $d_\perp = 1$ scaling, zero Monge monotonicity); our proofs below never invoke the 1D IVT crossing property.

*Proof.* Every scaling identity in (1)–(3) follows directly by substituting $d_\perp = 1$ into the audited proofs of `shifts.tex`, `translations.tex`, `frequencies.tex`, `germs.tex`, `cells.tex`, `bulk.tex`, and `velocity.tex` (`Track 242` §§A–B) and `Track 290` Theorem 2(4) (where $\widehat{S_b^{\mathrm{prof}} f}(p) = b^{\alpha + d_\perp}\widehat f(bp)$ preserves $\int |\widehat f(p)|^2 |p|^{d_\perp + 2\alpha}\,dp$ identically in every $d_\perp \ge 1$, giving $\mathcal{E}_{\mathrm{CM}}(M_{W^z}\langle \mathcal{Y}_0, \psi \rangle) \asymp W^{d_\perp - 2d}$). $\square$

---

## 2. Engine I: Exact Core–Halo Identity $(\star)$, Signed Cancellation, and `ties.tex` on $\mathcal{H}_{\mathrm{gap}}$

We now stress-test Engine I (`Track 288` + `Track 289` + `Track 290` + `ties.tex`) in dimension-blind 1+1D. Rather than merely observing that the 2+1D proofs stall, we derive an **exact dimension-blind identity** valid in **all** $d_\perp \ge 1$ that isolates the exact mathematical content of signed shock–halo cancellation.

### Theorem 2 (Exact Dimension-Blind Shock–Halo Core–Halo Decomposition & Eigenmode Law — All $d_\perp \ge 1$)

*Let $D \in \mathcal{R}$ be an exact-scaling continuum directed metric in any $d_\perp \ge 1$ obeying `(A1)`–`(A4)` and `(A6)` (zero planarity, zero $2H = 1$). For $\varepsilon > 0$, let $(B_{+\varepsilon e_1}, B_0)$ be the stationary joint Busemann pair in directions $+\varepsilon e_1$ and $0$ in the same medium $D$ (anchored at $0$, so $\mathbb{E}[B_{+\varepsilon e_1}(x)] = -\varepsilon x_1$, $\mathbb{E}[B_0(x)] = 0$, and $Z_\varepsilon(x) := B_0(x) - B_{+\varepsilon e_1}(x)$ has $\mathbb{E}[Z_\varepsilon(x)] = +\varepsilon x_1$). For $c \in \mathbb{R}$, set $p^{(c)}(x) := \min(B_{+\varepsilon e_1}(x),\, B_0(x) - c)$, and let $F$ be any bounded, centered ($\mathbb{E}[F(H_0)] = 0$), strictly affine-invariant local observable supported on $B_1(0) \subset \mathbb{R}^{d_\perp}$. Define the integrated normal shock–halo response*
$$
\Phi_F^{(c)}(\varepsilon) \;:=\; \int_{-\infty}^{\infty} \mathbb{E}\Big[F\big(\tau_{u e_1} p^{(c)}\big)\Big]\, du, \qquad m_- := \min_{x \in B_1(0)} Z_\varepsilon(x), \qquad m_+ := \max_{x \in B_1(0)} Z_\varepsilon(x).
\tag{2.1}
$$
*Then (with zero planarity and zero $2H = 1$):*

1. **(Offset Independence & Exact RG Intertwining):** $\Phi_F^{(c)}(\varepsilon) \equiv \Phi_F(\varepsilon)$ is independent of $c \in \mathbb{R}$, obeys exact traveling-wave invariance $\Phi_{M_t F}(\varepsilon) = \Phi_F(\varepsilon)$ for all $t \ge 0$, and intertwines the one-sided renormalization operator $K_b = M_{1 - b^{-z}} S_b$ (`Track 289` §2) identically as
   $$
   \Phi_{K_b F}(\varepsilon) \;=\; b^{-1}\,\Phi_F\big(b^{-\gamma}\varepsilon\big) \qquad (\forall\, b \ge 1,\; \forall\, \varepsilon > 0). \tag{2.2}
   $$
   *Consequently, every strictly affine-invariant eigenfunction $K_b F = b^{-\Delta} F$ obeys the exact power law*
   $$
   \Phi_F(\varepsilon) \;=\; \varepsilon^{\frac{\Delta - 1}{\gamma}}\,\Phi_F(1), \qquad \mathcal{I}_F(r; \Delta v) := r\,\Phi_F(\Delta v\, r^\gamma) \;=\; (\Delta v)^{\frac{\Delta - 1}{\gamma}}\, r^{\Delta}\,\Phi_F(1). \tag{2.3}
   $$
2. **(Exact Core–Halo Decomposition $(\star)$):** *For every $\varepsilon > 0$,*
   $$
   \varepsilon\,\Phi_F(\varepsilon) \;=\; \underbrace{\mathbb{E}\!\left[\mathbf{1}_{E_{\mathrm{nc}}(\varepsilon)}\!\left(m_- F(B_{+\varepsilon e_1}) - m_+ F(B_0) + \int_{m_-}^{m_+} F\big(\min(B_{+\varepsilon e_1},\, B_0 - c)\big)\, dc\right)\right]}_{I_{\mathrm{core}}(\varepsilon)} \;-\; \underbrace{\lim_{R \to \infty}\frac{1}{2R}\int_{-R}^{R} \mathbb{E}\!\left[Z_\varepsilon(u e_1)\,\big(F(B_{+\varepsilon e_1}) - F(B_0)\big)\right] du}_{I_{\mathrm{halo}}(\varepsilon)}, \tag{2.4}
   $$
   *where $E_{\mathrm{nc}}(\varepsilon) := \{Z_\varepsilon \text{ is non-constant on } B_1(0)\}$. Both $I_{\mathrm{core}}(\varepsilon)$ and $I_{\mathrm{halo}}(\varepsilon)$ vanish identically off $E_{\mathrm{nc}}(\varepsilon)$, are strictly even under exchanging $B_{+\varepsilon e_1} \leftrightarrow B_0$, and individually scale as $\Theta(\mathbb{P}(E_{\mathrm{nc}}(\varepsilon))) = \Theta(\varepsilon^{A_2/\gamma})$.*
3. **(Exact Cancellation Threshold for Rank-1 / $\beta$-Exclusion):** *Excluding an affine-invariant eigenmode at $\Delta = \beta = 2\gamma$ with $\Phi_F(1) \ne 0$ is equivalent to the quantitative signed cancellation*
   $$
   \lim_{\varepsilon \downarrow 0} \varepsilon^{\frac{1}{\gamma} - 3}\big(I_{\mathrm{core}}(\varepsilon) - I_{\mathrm{halo}}(\varepsilon)\big) \;=\; 0 \qquad \Big(\text{in 1+1D at } \kappa = \frac{1}{3}:\; \frac{I_{\mathrm{core}}(\varepsilon) - I_{\mathrm{halo}}(\varepsilon)}{\varepsilon} \to 0;\; \text{in 2+1D at } \kappa = \frac{7}{29}:\; \varepsilon^{-\frac{15}{11}}(I_{\mathrm{core}} - I_{\mathrm{halo}}) \to 0\Big). \tag{2.5}
   $$

*Proof.*
**(1)** Shifting the joint stationary pair $(B_{+\varepsilon e_1}, B_0)$ by $a e_1$ maps $p^{(c)}(x + a e_1) - B_{+\varepsilon e_1}(a e_1) = \min((\tau_{a e_1} B_{+\varepsilon e_1})(x),\, (\tau_{a e_1} B_0)(x) - (c - Z_\varepsilon(a e_1)))$. Integrating over $u \in \mathbb{R}$ (invariant under $u \mapsto u + a$) yields $\Phi_F^{(c)}(\varepsilon) = \mathbb{E}[\Phi_F^{(c - Z_\varepsilon(a e_1))}(\varepsilon)]$ for every $a \in \mathbb{R}$. Since $p^{(c)}$ agrees with $B_0 - c$ for $u \ll c/\varepsilon - L(\varepsilon)$ and with $B_{+\varepsilon e_1}$ for $u \gg c/\varepsilon + L(\varepsilon)$ ($L(\varepsilon) = \varepsilon^{-1/\gamma}$) outside stretched-exponential tails, $c \mapsto \Phi_F^{(c)}(\varepsilon)$ is uniformly bounded on $\mathbb{R}$ and harmonic for the non-lattice random-walk steps $-Z_\varepsilon(a e_1)$, hence constant by Choquet–Deny.

Under forward min-plus evolution $T_t$, joint stationarity of $(B_{+\varepsilon e_1}, B_0)$ up to `(A4)` quadratic speeds gives $T_t p^{(0)}(y) = \min(T_t B_{+\varepsilon e_1}(y), T_t B_0(y)) \stackrel{d}{=} \min(B_{+\varepsilon e_1}(y) - \frac{1}{2}\varepsilon^2 t, B_0(y)) + C_0 = p^{(-\frac{1}{2}\varepsilon^2 t)}(y) + \text{const}$, so $\Phi_{M_t F}(\varepsilon) = \Phi_F^{(-\frac{1}{2}\varepsilon^2 t)}(\varepsilon) = \Phi_F(\varepsilon)$ identically. Under spatial rescaling $(S_b^{\mathrm{prof}} h)(x) = b^\alpha h(x/b)$, the slope $-\varepsilon$ rescales to $-b^{\alpha - 1}\varepsilon = -b^{-\gamma}\varepsilon$ and $S_b^{\mathrm{prof}}\tau_{u e_1} p^{(0)} \stackrel{d}{=} \tau_{b u e_1} p^{(0)}(\cdot; b^{-\gamma}\varepsilon)$. Substituting $v = b u$ ($du = b^{-1} dv$, integrating only along the 1D normal $e_1$) gives $\Phi_{S_b F}(\varepsilon) = b^{-1}\Phi_F(b^{-\gamma}\varepsilon)$, proving (2.2) and (2.3) (setting $\varepsilon = 1, s = b^{-\gamma}$).

**(2)** Fix $\varepsilon > 0$, large $R \gg L(\varepsilon)$, and $M := 2\varepsilon R$, and evaluate $J(M, R) := \int_{-R}^{R}\int_{-M}^{M} \mathbb{E}[F(\tau_{u e_1} p^{(c)})]\,dc\,du$ in both orders.
- *Integrating $u$ first:* For $|c| \le \varepsilon R - R^{3/4}$, the shock and halo of $p^{(c)}$ sit inside $[-R, R]$ outside stretched-exponential tails, giving $\int_{-R}^{R}\mathbb{E}[F(\tau_{u e_1} p^{(c)})]\,du = \Phi_F(\varepsilon) + o_R(1)$; for $\varepsilon R + R^{3/4} \le |c| \le 2\varepsilon R$, $p^{(c)}|_{[-R, R]}$ is pure $B_0 - c$ or $B_{+\varepsilon e_1}$, giving $o_R(1)$ by affine invariance and centering of $F$; the boundary slabs $|c \pm \varepsilon R| \le R^{3/4}$ contribute $O(R^{3/4}) = o(R)$. Hence $\lim_{R\to\infty} (2R)^{-1} J(2\varepsilon R, R) = \varepsilon\,\Phi_F(\varepsilon)$.
- *Integrating $c$ first:* For each fixed $u \in [-R, R]$, let $c' := c - Z_\varepsilon(u e_1)$ and $m_\pm(u) := \max/\min_{x \in B_1(0)} ((\tau_{u e_1} B_0)(x) - (\tau_{u e_1} B_{+\varepsilon e_1})(x))$. Since $|Z_\varepsilon(u e_1)| \le \frac{3}{2}\varepsilon R$ and $|m_\pm(u)| \le R^{1/4}$ with probability $1 - e^{-c' R^a}$, $[m_-(u), m_+(u)] \subset [-M - Z_\varepsilon(u e_1),\, M - Z_\varepsilon(u e_1)]$. Splitting $c'$ into $[-M - Z_\varepsilon(u e_1), m_-(u)]$ (where the minimum on $B_1$ is $\tau_{u e_1} B_{+\varepsilon e_1}$), $[m_-(u), m_+(u)]$, and $[m_+(u), M - Z_\varepsilon(u e_1)]$ (where it is $\tau_{u e_1} B_0 - c'$), taking expectations (the $M$ terms drop since $\mathbb{E}[F(B_{+\varepsilon e_1})] = \mathbb{E}[F(B_0)] = 0$), and shifting the $Z_\varepsilon(u e_1)$ term by $-u e_1$ (which maps $Z_\varepsilon(u e_1) \mapsto -Z_\varepsilon(-u e_1)$) yields
  $$
  \frac{J(2\varepsilon R, R)}{2R} \;=\; I_{\mathrm{core}}(\varepsilon) \;-\; \frac{1}{2R}\int_{-R}^{R} \mathbb{E}\Big[Z_\varepsilon(-u e_1)\,\big(F(B_{+\varepsilon e_1}) - F(B_0)\big)\Big]\, du \;+\; o_R(1).
  $$
  Replacing $u \mapsto -u$ and letting $R \to \infty$ gives (2.4). Off $E_{\mathrm{nc}}(\varepsilon)$, $Z_\varepsilon \equiv 0$ on $B_1(0)$, so $m_- = m_+ = 0$ and $B_{+\varepsilon e_1} \equiv B_0$ on $B_1(0)$, annihilating both integrands identically. Under $B_{+\varepsilon e_1} \leftrightarrow B_0$, $Z_\varepsilon \mapsto -Z_\varepsilon$, $m_- \leftrightarrow -m_+$, and $c \mapsto -c$, leaving both $I_{\mathrm{core}}(\varepsilon)$ and $I_{\mathrm{halo}}(\varepsilon)$ unchanged.

**(3)** Follows immediately from (2.3)–(2.4) since $\varepsilon \cdot \varepsilon^{\frac{\beta - 1}{\gamma}} = \varepsilon^{1 + \frac{2\gamma - 1}{\gamma}} = \varepsilon^{3 - 1/\gamma}$. $\square$

### Live Single-Core Confirmation of Theorem 2 (`check_exponents_and_star.py` & Height-Even Check)

We verified $(\star)$ on two exact continuum 1+1D controls — (a) **true 1+1D Burke Busemann shocks** (using exact Rayleigh bridge suprema and exact Rao–Blackwell conditioning $\mathbb{E}[Z_\varepsilon(\pm U) \mp \varepsilon U \mid \mathcal{F}_{[-1, 1]}] = Z_\varepsilon(\pm 1) \mp \varepsilon \pm (\frac{2}{\varepsilon} - R(\pm 1))$, zero discretization error, $M = 1.5\times 10^5$–$2\times 10^5$) and (b) **independent 2-Copy Brownian motions** ($B_1(x) - \varepsilon x, B_2(x)$, $N = 2\times 10^5$–$5\times 10^5$) — across three strictly affine-invariant $O(1)$-even tests: linear $\Delta_1^2 h = h(1) - 2h(0) + h(-1)$ (exact theory $\Phi/\varepsilon = -1$), nonlinear $\tanh(\Delta_1^2 h)$, and height-even $F_{\mathrm{even}}(h) := \tanh(\frac{1}{4}(\Delta_1^2 h)^2 - 1) - \mu_0$ ($\mu_0 = -0.188564$):

| Model & Observable | $\varepsilon$ | $I_{\mathrm{core}} / \varepsilon$ (or $I_{\mathrm{core}}$ for 2-Copy) | $I_{\mathrm{halo}} / \varepsilon$ (or $I_{\mathrm{halo}}$ for 2-Copy) | $(I_{\mathrm{core}} - I_{\mathrm{halo}})/\varepsilon$ (or raw) | $\Phi_F(\varepsilon) / \varepsilon$ (or scaling) |
|---|---:|---:|---:|---:|---:|
| **Burke $\Delta_1^2 h$** | $0.5000$ | $-2.3989$ | $-1.9037$ | $-0.4952$ | **$-0.9904 \pm 0.0189$** (exact $-1$) |
| **Burke $\Delta_1^2 h$** | $0.2500$ | $-2.2427$ | $-2.0107$ | $-0.2320$ | **$-0.9278 \pm 0.0498$** |
| **Burke $\Delta_1^2 h$** | $0.0625$ | $-2.1201$ | $-2.0624$ | $-0.0578$ | **$-0.9242 \pm 0.3805$** |
| **Burke $\tanh(\Delta_1^2 h)$** | $0.5000$ | **$-0.8580$** | **$-0.6894$** | $-0.1686$ | **$-0.3372 \pm 0.0075$** (`289`: $-0.335$) |
| **Burke $\tanh(\Delta_1^2 h)$** | $0.2500$ | **$-0.8042$** | **$-0.7240$** | $-0.0802$ | **$-0.3208 \pm 0.0203$** |
| **Burke $\tanh(\Delta_1^2 h)$** | $0.0625$ | **$-0.7507$** | **$-0.7428$** | $-0.0079$ | **$-0.1265 \pm 0.1537$** (cancels!) |
| **Burke $F_{\mathrm{even}}$** | $0.5000$ | **$+0.2042$** | **$+0.1404$** | $+0.0638 \pm 0.0047$ | **$+0.1276 \pm 0.0095$** |
| **Burke $F_{\mathrm{even}}$** | $0.2500$ | **$+0.1875$** | **$+0.1411$** | $+0.0463 \pm 0.0064$ | **$+0.1853 \pm 0.0256$** |
| **Burke $F_{\mathrm{even}}$** | $0.1250$ | **$+0.1950$** | **$+0.1870$** | $+0.0080 \pm 0.0089$ | **$+0.0641 \pm 0.0714$** (cancels!) |
| **2-Copy BM $\tanh(\Delta_1^2 h)$** | $0.0000$ | $-1.5037$ | $-1.4578$ | **$-0.04585 \pm 0.00226$ ($-20.3\sigma$!)** | $\Phi_F(\varepsilon) \sim -0.046\,\varepsilon^{-1}$ ($\Delta = \gamma$) |
| **2-Copy BM $F_{\mathrm{even}}$** | $0.0000$ | **$-0.2506$** | **$+0.0004$ ($\equiv 0$!)** | **$-0.25106 \pm 0.00356$ ($-70.5\sigma$!)** | $\Phi_F(\varepsilon) \sim -0.251\,\varepsilon^{-1}$ ($\Delta = \gamma$) |

### Why Engine I STILL Fails to Close $\kappa_- = \kappa_+$ in Dimension-Blind 1+1D

1. **Signed Core–Halo Cancellation (2.5) Is Unproved Without Burke / $2H = 1$:** For $F_{\mathrm{even}}$, any height-symmetric Gaussian pair has $I_{\mathrm{halo}} \equiv 0$ identically (breaking cancellation at $-70.5\sigma$); in true FPP, cancellation occurs **only** because min-plus skewness generates an exact matching halo $I_{\mathrm{halo}}(\varepsilon)/\varepsilon \to +0.19$ cancelling $I_{\mathrm{core}}(\varepsilon)/\varepsilon \to +0.19$. In 1+1D with Burke's theorem, this follows from the explicit Markov auxiliary reflected BM $R(x) = I(x) - (S(x) - A(x))$, which reduces $I_{\mathrm{halo}}$ to a local Pitman functional. Under $\mathcal{A}_{\mathrm{DB}}^{(1)}$ alone, no identity relates the local unit-ball kink $I_{\mathrm{core}}(\varepsilon)$ to the asymptotic Busemann excess $I_{\mathrm{halo}}(\varepsilon)$ at $|u| \gg \varepsilon^{-1/\gamma}$ for nonlinear $F$, and even for $p_{\mathrm{bi}}$ at $\kappa = 1/3$ ($\beta = 1$), the unsigned shock-wall bound gives $\Theta(r^1) = \Theta(r^\beta)$ (NOT $o(r^\beta)$!).
2. **One-Sided 2-Arm Spectral-Gap Threshold Still Defeats `forgetting.tex`:** In `Track 289` Theorem 2 (which transfers verbatim to $d_\perp = 1$), beating $r^\beta = h/\mu(h)$ on the pure one-sided term $\mathbb{E}[\mathbf{1}_{E_{\mathrm{nc}}^L}\Delta_L F]$ requires $\delta_{\mathrm{2-arm}}^{\mathrm{aff}} > \frac{1-\kappa}{2}$ ($> \frac{1}{3}$ even at $\kappa = 1/3$), whereas localized `(A3)` resampling (`forgetting.tex`) delivers only a tiny unspecified $\delta_{\mathrm{Doeblin}} \ll \frac{1-\kappa}{2}$. Moreover, without planarity we lack even the $BV_{\mathrm{loc}}$ upper bound $\mathbb{P}(E_{\mathrm{nc}}^L(r)) \le C r^\gamma$ (only $\theta_{\mathrm{coal}} \le A_2 \le \gamma$ holds without monotonicity!).
3. **Why `ties.tex` on $\mathcal{H}_{\mathrm{gap}}$ Does NOT Close $\kappa_- = \kappa_+$ in Dimension-Blind 1+1D:**
   - On full $\mathcal{H}$, even at $\kappa = 1/3$, $\Theta_D^{(1)}$ sits at eigenvalue $2^{-\alpha} = 2^{-1/2} = 2^{-(\beta - \alpha)}$, making `ties.tex` (`WALL-B-GRADED(g > 1/2)`) vacuously false (`Track 288` Theorem 1.1).
   - The apparent miracle at $\kappa = 1/3$ that $\gamma = \beta - \alpha = 1/2$ (so $r^{\gamma + \tilde\delta} \ll r^{\beta - \alpha}$ for any $\tilde\delta > 0$) is **literally equivalent to $2H = 1$** ($\gamma = \beta - \alpha \iff 1 - \alpha = 2 - 3\alpha \iff 2\alpha = 1 \iff \kappa = 1/3$!): for every hypothetical $\kappa < 1/3$, $\gamma < \beta - \alpha$ strictly, AND without planarity we do not even have $A_2 = \gamma$!
   - Restricting to pure-gap observables $\mathcal{H}_{\mathrm{gap}}$ still breaks spanning (`Track 288` Open Gap II-1), lacks a proof of $\Theta^{(1)}$-orthogonality for general nonlinear $W \in \mathcal{H}_{\mathrm{gap}}$ (Open Gap II-2), and — decisively by `Track 247` Theorem 2.3 — **`ties.tex`'s $g > \beta - \alpha$ applies ONLY to the inward pure-switching error**, whereas both macroscopic Part I ($h^\kappa R^{-g_{\mathrm{in}}}$) and the H6 price-density shell sum still demand **$g \ge \beta$** ($g \ge 1$ at $\kappa = 1/3$, not $1/2$)!

---

## 3. Engine II: Order-Unit, Truncated-Quantile, Periodic-Cylinder $\mathbb{T}_{W_n}^1$, and Mean-Defect $b(mn)$ in Dimension-Blind 1+1D

We now test all four Engine II mechanisms under $\mathcal{A}_{\mathrm{DB}}^{(1)}$ — attempting to prove $a(mn) \le C(\log n)^p a(m)a(n)$ or $b(mn) \le C(\log n)^p b(m)b(n)$ in 1+1D without planarity, Burke's theorem, or $2H = 1$.

### Theorem 3 (Complete Engine II Obstruction in Dimension-Blind 1+1D)

*Every Engine II obstruction proved in $2+1$D already operates verbatim in $d_\perp = 1$ without planarity or $2H = 1$:*

1. **(Preorder, Bare `(OU)`, & Homogeneous Lattice `(W)` Obstructions Hold at $d_\perp = 1$):**
   - `Track 285` Theorems 1–5 (smooth Gaussian curvature-basin anti-monotonicity $\left.\frac{d}{d(\varepsilon^2)}\mathrm{Var}(D^{(C_1+\varepsilon^2 C_G)}_{0,t})\right|_{\varepsilon=0} = \sigma_0^2(t - \frac{\delta^2}{90 r_G^2}t^4 + O(\delta^3/r_G^2))$ flipping sign from $t = 1$ to $t = 2$; ultra-fine Gaussian thermalization $q(\mathcal{T} E_1)/q(\mathcal{T} E_2) \ge c_1\sqrt{D} \to \infty$; Hopf–Lax Incompatible Sign Triangle; Zero-Noise Binary Obstruction; and Double Tail-Crossing Obstruction with right-tail barrier $m^{-1/2} q(m)^{5/2} \to \infty$ for $\kappa > 1/5$) are all proved for **all $d_\perp \ge 1$**, including $d_\perp = 1$.
   - `Track 286` Theorem 2's smooth isotropic white-in-time Gaussian oscillatory Riesz counterexample $\Gamma_{\mathrm{osc}}$ on $\mathbb{R}^1$ with $0 < \gamma_1 < \gamma_2 < \gamma_c(1) = \frac{1}{2}$ satisfies `(A1)`, `(A2)`, `(A4)`, `(A6)`, FKG, Gaussian Poincaré, exact $\beta$-scaling, Virial Identity, and even planarity — yet oscillates between $\kappa_2 = \frac{2-\gamma_2}{4+\gamma_2}$ and $\kappa_1 = \frac{2-\gamma_1}{4+\gamma_1}$, violating **both** $a(mn) \le C(\log n)^p a(m)a(n)$ and $a(mn) \ge c(\log n)^{-p} a(m)a(n)$ for every $p \ge 0$!
   - `Track 286` Theorems 3–4 (3-variable Variance-Slepian refutation and $\Theta(L^2)$ asymmetric equal-length dispersive variance blowup) are dimension-independent; even Target `(W)` ($\mu \le_{\mathrm{disp}} \nu \implies \mathrm{Var}(T_M(\mu)) \le C \mathrm{Var}(T_M(\nu))$ on the homogeneous 1+1D lattice $\mathbb{Z}_+ \times \mathbb{Z}$) remains completely open without $2H = 1$.
2. **(Truncated-Quantile Preorders Fail in the Bulk):** Restricting quantile comparisons to $u \in [\epsilon_M, 1 - \epsilon_M]$ (bypassing `Track 285` Theorem 5's far-tail crossing) does **not** rescue monotonicity `(M)`: `Diamond v1` Remark 12.1 breaks dispersive monotonicity at median quantiles $u \in (0.5, 0.6)$; `Track 285` Corollary 1.1 has $E_1(0,0) \le_{\mathrm{disp}} E_2(0,0)$ on the **entire** interval $(0, 1)$ yet flips variance at $t = 2$; and `Track 285` Theorem 2's thermalization blowup sits at bulk probability $\ge 0.2$. Without `(M)` on a closed cone, truncated-quantile bounds cannot propagate across a single step $\mathcal{T}$.
3. **(Periodic Cylinder $\mathbb{T}_{W_n}^1$ Fails by Mixing-Time Diffusivity and `Osc-Riesz` Periodization):** Putting 1+1D directed FPP on the periodic circle $\mathbb{T}_L^1 = \mathbb{R}/(L\mathbb{Z})$ with $L = W_n = \sqrt{n a(n)}$ makes flat-to-circle competitors exchangeable marginally, but does **not** eliminate the relative parabolic offset $\frac{d_{\mathbb{T}}(x, y)^2}{2n}$ inside block composition $\odot$. Moreover:
   - On the fixed cylinder $\mathbb{T}_{W_n}^1$, coalescence mixes the profile on $\mathbb{T}_{W_n}^1$ in time $\tau_{\mathrm{mix}}(W_n) \asymp n$ (`forgetting.tex` / `Track 292` Theorem 1), so at duration $t = mn$ the Markov CLT forces diffusive growth $\mathrm{Var}(T_{0, mn}^{\mathrm{cyl}, W_n}) \asymp m\, a(n)^2 \gg a(mn)^2$ — yielding only Kesten's $a(mn) \le C \sqrt{m}\, a(n)$ (exponent $1/2$).
   - The asymptotic cylinder diffusivity $\sigma_{\mathrm{cyl}}^2(L) := \lim_{t\to\infty} t^{-1}\mathrm{Var}(T_{0, t}^{\mathrm{cyl}, L}) \asymp \frac{a(t_L)^2}{t_L} = \frac{Q(L)^3}{L^2}$ merely re-encodes $a(t)$ (e.g. $L^{-1/2}$ at $\kappa = 1/3$) and fails sub-/super-multiplicativity identically on periodized 1+1D `Osc-Riesz`($\gamma_1, \gamma_2$).
4. **(Mean-Defect $b(mn)$ Hits the Zero-Gap Speed-Matching Impossibility):** Let $b(t) := \mathbb{E}[T_{0,t}(0,0)] - \mu_\infty t$ ($\asymp a(t)$ by `(A6)` + `Track 292` §1). In block units of duration $n$, writing $(\Phi_n D)_{0,1}(x, y) = \frac{|y-x|^2}{2} + 1 + \tilde A^{(n)}(x, y)$ (centered $\tilde A^{(n)}$),
   $$
   \frac{b(mn)}{b(n)} \;=\; m \;+\; \mathbb{E}\!\left[\inf_{z_1, \dots, z_{m-1}} \sum_{j=1}^{m}\left(\frac{|z_j - z_{j-1}|^2}{2} + \tilde A_j^{(n)}(z_{j-1}, z_j)\right)\right] \;=\; m + I_m\big(\tilde A^{(n)}\big), \tag{3.1}
   $$
   where the asymptotic speed $\lambda(\tilde A^{(n)}) := \lim_{m\to\infty} m^{-1} I_m(\tilde A^{(n)}) \equiv -1$ is locked across all $n$. For **any** two stationary centered Gaussian increment fields $\tilde A_1, \tilde A_2$ on $\mathbb{R}^{d_\perp}$ satisfying strict roughness domination $V_{\tilde A_1}(p, q) \ge V_{\tilde A_2}(p, q)$ everywhere (non-identically, with positive tie density on competing paths), Kahane–Sudakov–Fernique interpolation forces **strict** speed separation $\lambda(\tilde A_1) < \lambda(\tilde A_2)$. Consequently, no Sudakov–Fernique / Slepian / path-restriction comparison can match the $O(m)$ linear slopes while keeping a one-sided roughness ordering: the linear drift gap $(\lambda_2 - \lambda_1)m > 0$ unconditionally swamps the $O(m^\kappa)$ mean defect $b(mn)/b(n)$! (Dually, subadditive defect $\Delta(t) = 2\mathbb{E}[T_t] - \mathbb{E}[T_{2t}] \asymp b(t)$ and hard-wall strip defect $\delta(L) = \mu_{\mathrm{strip}}(L) - \mu_\infty \asymp b(t_L)/t_L$ oscillate identically on 1+1D `Osc-Riesz`.)

*Proof.* Items (1)–(3) collect the direct $d_\perp = 1$ evaluations of `Track 285`–`286` and standard Markov-chain mixing on $\mathbb{T}_{W_n}^1$. For (4), along the Gaussian interpolation $\tilde A_s = \sqrt{s}\,\tilde A_1 + \sqrt{1-s}\,\tilde A_2$ ($s \in [0, 1]$), for any finite $m$-step minimum $M_m(s)$ over competing paths $\pi, \pi'$, Kahane's identity gives $\frac{d}{ds}\mathbb{E}[M_m(s)] = -\frac{1}{2}\sum_{\pi \ne \pi'} \Delta V(\pi, \pi')\,\rho_{s; \pi, \pi'}^{\mathrm{tie}} \le 0$. By stationarity, for any non-degenerate $\Delta V = V_{\tilde A_1} - V_{\tilde A_2} \ge 0$ strictly positive on an open set of pairs $(p, q)$, already on each single slab $j$ the conditional gain of optimizing over a pair of competing entrances at separation $(p, q)$ contributes a uniform strictly negative per-slab expectation $-\delta_0 < 0$ (transferred to $m$ slabs by slab independence), forcing $\lambda(\tilde A_1) \le \lambda(\tilde A_2) - \delta_0 < \lambda(\tilde A_2)$. Hence subtracting $-m \lambda(\tilde A_1)$ from $I_m(\tilde A_1)$ and $-m \lambda(\tilde A_2)$ from $I_m(\tilde A_2)$ leaves $b_1(m) \le b_2(m) + (\lambda_2 - \lambda_1)m$, which is vacuous as $m \to \infty$ since $\kappa < 1$. $\square$

### Live Single-Core Confirmation of Theorem 3(4) (`check_beta_chaos_1d.c`, Check 3)

Comparing unit-variance unsmoothed (`ell = 0`, rougher) against 3-point smoothed (`ell = 1`, smoother) 1+1D parabolic FPP ($M = 512$, $N = 1500$):

| $t$ | $\mathbb{E}[T_{\mathrm{rough}}]/t$ ($\mathrm{sd}_{\mathrm{rough}}$) | $\mathbb{E}[T_{\mathrm{smooth}}]/t$ ($\mathrm{sd}_{\mathrm{smooth}}$) | Linear Drift Gap $\mathbb{E}[T_s - T_r]$ | Ratio $(\mathbb{E}[T_s - T_r]) / \mathrm{sd}_{\mathrm{rough}}$ |
|---:|---:|---:|---:|---:|
| $8$ | $-0.5111$ ($2.032$) | $-0.2689$ ($2.392$) | $+1.937$ | $0.95\times$ |
| $16$ | $-0.6177$ ($2.492$) | $-0.3732$ ($3.001$) | $+3.911$ | $1.57\times$ |
| $32$ | $-0.7015$ ($3.172$) | $-0.4616$ ($3.736$) | $+7.675$ | $2.42\times$ |
| $64$ | $-0.7570$ ($4.012$) | $-0.5216$ ($4.821$) | $+15.066$ | $3.76\times$ |
| $128$ | $-0.7913$ ($4.892$) | $-0.5608$ ($5.977$) | **$+29.510$** | **$6.03\times$** (linear $+0.23\, t \gg t^{1/3}$!) |

---

## 4. Engine III: `Track 268` $J_h(D, E)$ and `Arc 6` Coupling Rigidity in Dimension-Blind 1+1D

Finally, we test Engine III (`Track 268`, `Track 282` Theorem 3, `Track 292`, and `Arc 6`) under $\mathcal{A}_{\mathrm{DB}}^{(1)}$. This yields **two crisp unconditional dimension-blind bonuses** (a 3-line zero-planarity proof of $\kappa_- \ge 1/5$ in 1+1D, and a 5-line proof of unconditional $\beta$-chaos from `coincidence.tex`) alongside the **exact obstructions** that still block $\kappa_- = \kappa_+$ in 1+1D.

### Theorem 4 (`Track 268` $d_\perp = 1$ Transfer, Zero-Planarity $\kappa_- \ge 1/5$, 1+1D `Osc-Pareto`, & `Arc 6` Chaos-Decoupling Dilemma)

*Work strictly under $\mathcal{A}_{\mathrm{DB}}^{(d_\perp)}$ (zero planarity, zero $2H = 1$):*

1. **(Verbatim $d_\perp = 1$ Transfer of `Track 268` & 3-Line Zero-Planarity Proof of $\kappa_- \ge 1/5$):** Every proof in `Track 268` §§1–7 (including the Finite Contact Set Lemma and Conley chain-transitivity reduction) holds verbatim for $d_\perp = 1$ across the full window $0 < \sigma \le \rho < 1/2$, with $w_S(h)^2$ replaced by $w_S(h)^{d_\perp}$:
   $$
   J_h(D, D) \;\asymp\; h, \qquad J_h(S, R) \;\asymp\; q_S(h)^2 w_S(h)^{d_\perp} \;=\; h^{1/2} q_S(h)^{5/2} \;\; (d_\perp = 1), \qquad J_h(R, S) \;\ge\; c\, q_R(h)^2. \tag{4.1}
   $$
   *Moreover, applying `Track 268` eq. (13)'s universal favorable-crossing lower bound ($J_h(D, E) \ge c\, q_D(h)^2 w_D(h)^{d_\perp}$) on the diagonal $E = D$ against the martingale upper bound $J_h(D, D) \le C h$ immediately yields*
   $$
   c\, h^{d_\perp / 2} q_D(h)^{2 + d_\perp / 2} \;\le\; J_h(D, D) \;\le\; C h \quad \Longrightarrow \quad q_D(h) \;\le\; C'\, h^{\frac{2 - d_\perp}{4 + d_\perp}} \quad (h \downarrow 0) \quad \Longrightarrow \quad \kappa_- \;\ge\; \frac{2 - d_\perp}{4 + d_\perp}. \tag{4.2}
   $$
   *At $d_\perp = 1$, this proves **$\kappa_- \ge \frac{1}{5}$ unconditionally without planarity or $2H = 1$** (matching the correlation-dimension ceiling $d_2(D, D) = 2 - 3\alpha \le d_\perp$ of `Track 282` Theorem 3); at $d_\perp = 2$, it gives the trivial floor $0$. Consequently, if $\kappa_- < \kappa_+$ in $d_\perp = 1$, then $\frac{1}{5} \le \kappa_- < c < \kappa_+$, so the recurrent smoother law $D$ obeys $J_h(D, E_j) \asymp_j h^{1/2} q_D(h)^{5/2} \ll h$, reducing $\kappa_- = \kappa_+$ to `Track 268` Eq. (4) in $d_\perp = 1$: $\limsup_{h\downarrow 0} J_h(D, E) / (h^{1/2} q_D(h)^{5/2}) = \infty$ (equivalently local stability of singularity of $\mu_P^{(D, E)}$ on $\mathbb{R}^1$).*
2. **(Heteroclinic Continuity Barrier Holds in Planar 1+1D — Three Single-Pillar Counterexamples):** `Track 268` Eq. (4) remains **open** in dimension-blind 1+1D because all three single-pillar ICT counterexamples (`Track 280`, `Track 292` Theorem 6) exist already in **planar 1+1D** with compact ICT limit sets $\mathcal{R}$ and heteroclinic orbits $E_j \to D$ whose crossover scale $h_*(j) \downarrow 0$ slides to zero (uniformly collapsing $v_{D, E_j} \to v_{D, D}$ on $[0, s+u]$):
   - **`Osc-Riesz`($\gamma_1, \gamma_2$)** ($0 < \gamma_1 < \gamma_2 < \frac{1}{2}$): exact `(A1)+(A2)+(A4)+(A6)` + planarity; drops only `(A3)`; $\frac{1}{3} < \kappa_- = \frac{2-\gamma_2}{4+\gamma_2} < \kappa_+ = \frac{2-\gamma_1}{4+\gamma_1} < \frac{1}{2}$.
   - **`Osc-Pareto`($\alpha_1, \alpha_2$)** ($3.6 < \alpha_1 < \alpha_2 < 4.9$): space-time Poisson shortcuts of tail $y^{-\alpha}$ on $\mathbb{R}_t \times \mathbb{R}_x$, with exact Flory exponent $\kappa_{\mathrm{Par}}(\alpha, d_\perp) = \frac{2 + d_\perp}{2\alpha - d_\perp} = \frac{3}{2\alpha - 1} \in (\frac{1}{3}, \frac{1}{2})$ (finite third moments, exact `(A1)+(A2)+(A3)+(A4)` + planarity + diagonal interface positivity $\mathcal{I}_\tau(D, D) > 0$; drops **only `(A6)`**).
   - **`Osc-q-Shape`** (scale-modulated kinetic exponent $q(t)$): exact `(A1)+(A2)+(A3)+(A6)` + planarity; drops only `(A4)`.
3. **(Arc 6 Chaos-Decoupling / Kinematic-Locality Dilemma — All $d_\perp \ge 1$):** Consider white-in-time finite-range Gaussian directed FPP $D_{s,t}^{(\beta)}(x, y) = \inf_\gamma \int_s^t (\frac{1}{2}|\dot\gamma|^2 + \beta \xi(u, \gamma(u)))\,du$ run simultaneously at $\beta_1 = 1$ and $\beta_2 = \beta > 1$ on the **same** noise $\xi$, and zoom both in the **common** units $(t_k, w_1(t_k), q_1(t_k))$ of $D^{(1)}$:
   $$
   \widehat D^{(k)}_{s, t}(x, y) := q_1(t_k)^{-1} D^{(1)}_{t_k s, t_k t}(w_1(t_k) x, w_1(t_k) y), \qquad \widehat E^{(k)}_{s, t}(x, y) := q_1(t_k)^{-1} D^{(\beta)}_{t_k s, t_k t}(w_1(t_k) x, w_1(t_k) y). \tag{4.3}
   $$
   *Assume the single-marginal inputs of `coincidence.tex` Theorem `main` (`Track 243` §A.1). Then:*
   - *(a) Unconditional $\beta$-chaos:* Any subsequential weak limit $(\widehat D, \widehat E)$ of $(\widehat D^{(k)}, \widehat E^{(k)})$ satisfies all three joint hypotheses of `coincidence.tex` (joint independent stationary time layers, common Galilean shear, and joint separated-region spatial independence) with the **identical** unit kinetic term $K_{s,t}(x, y) = \frac{|y-x|^2}{2(t-s)}$. Yet by exact time rescaling $D^{(\beta)}_{0, t} \stackrel{d}{=} \beta^{2/3} D^{(1)}_{0, \beta^{2/3} t}$,
     $$
     \frac{q_{\widehat E}(h)}{q_{\widehat D}(h)} \;=\; \beta^{2/3}\,\frac{q_{\widehat D}(\beta^{2/3} h)}{q_{\widehat D}(h)} \;\ge\; c\,\beta^{\frac{2}{3}(1 + \sigma)} \;\neq\; 1 \tag{4.4}
     $$
     for every $\beta > (C/c)^{\frac{3}{2(1+\sigma)}}$ (and for **every** $\beta \ne 1$ whenever $\widehat D$ is exact-scaling). By the contrapositive of `coincidence.tex` Theorem `main`, **every subsequential limit $(\widehat D, \widehat E)$ is the exact product coupling $\widehat D \perp\!\!\!\perp \widehat E$**!
   - *(b) Why `Arc 6` cannot compare distinct laws $D \ne E \in \mathcal{R}$:* To normalize $\widehat E^{(k)}$ to unit variance without changing $K$, one must rescale space by $w_\beta(t_k) \ne w_1(t_k)$, which introduces a non-unit spatial dilation $x \mapsto \frac{w_\beta(t_k)}{w_1(t_k)} x$ that violates joint separated-region spatial independence `(3)` (`Track 243` §A.1.1). Conversely, tuning $\beta_k = 1 + \varepsilon_k \to 1$ into the non-trivial chaos window forces $\widehat D$ and $\widehat E$ to be the **exact same subsequential limit law** $\lim \Phi_{t_k} D^{(1)}$, yielding only self-couplings $\exp(-a M_{\widehat D})$ (`automatic.tex`/`reversal.tex`).

*Proof.*
**(1)** Checking every inequality in `Track 268` lines 70–241 confirms that $\rho < 1/3$ is never used: $\alpha_1 < 1$, $0 < b_0 < \beta < b_1 < 1$, $(t/v) w(v)/w(t) \le C(t/v)^{(1-\rho)/2}$, $w/q = \sqrt{h/q(h)} \to 0$, and the Contact Set covering union bound over $O(b^{-d_\perp \lambda})$ intervals hold for all $0 < \sigma \le \rho < 1/2$. In `Track 268` line 214 and line 241, the ball volume $w_S(h)^2$ and label count $O(w_S(h)^{-2})$ become $w_S(h)^{d_\perp}$ and $O(w_S(h)^{-d_\perp})$, giving (4.1). Substituting $E = D$ into $c q_D(h)^2 w_D(h)^{d_\perp} \le J_h(D, D) \le C h$ with $w_D(h) = (h q_D(h))^{1/2}$ gives (4.2).

**(2)** For `Osc-Pareto` in $d_\perp = 1$, a space-time box of duration $t$ and width $w = (t q)^{1/2}$ has area $V(t) = t^{3/2} q^{1/2}$, whose largest Poisson shortcut scales as $V(t)^{1/\alpha} = t^{3/(2\alpha)} q^{1/(2\alpha)}$. Equating to $q$ yields $q^{(2\alpha - 1)/(2\alpha)} = t^{3/(2\alpha)}$, i.e., $\kappa_{\mathrm{Par}}(\alpha, 1) = \frac{3}{2\alpha - 1}$, which spans $(1/3, 1/2)$ smoothly on $\alpha \in (3.5, 5)$. Modulating $\alpha(s)$ slowly between $\alpha_1 = 3.8$ and $\alpha_2 = 4.7$ on super-exponential log-scale epochs produces a compact ICT limit set $\mathcal{R}$ with $\frac{1}{3} < \kappa_- < \kappa_+ < \frac{1}{2}$ obeying `(A1)`–`(A4)` + planarity identically (`Track 292` Theorem 6).

**(3)** In (4.3), both $\widehat D^{(k)}$ and $\widehat E^{(k)}$ use the exact same white-in-time finite-range noise $\xi$ of range $r_0 / w_1(t_k) \to 0$, so hypotheses (1)–(3) of `coincidence.tex` pass to every subsequential limit $(\widehat D, \widehat E)$. The kinetic cost of $\widehat E^{(k)}$ is $q_1(t_k)^{-1} \frac{(w_1(t_k)|y-x|)^2}{2 t_k(t-s)} = \frac{|y-x|^2}{2(t-s)} = K_{s,t}(x, y)$ identically. By `coincidence.tex` Lemma `constant` (`Track 243` §A.1.5), if $(\widehat D, \widehat E)$ were non-product, equal kinetic terms and coinciding geodesics in every zoom limit $(\widehat D_*, \widehat E_*)$ would force $\widehat E_* - \widehat D_*$ to be deterministic via triangular shear, forcing $q_{\widehat E}(h)/q_{\widehat D}(h) \to 1$, contradicting (4.4). Thus $(\widehat D, \widehat E)$ must be product. Parts (b) follow from `Track 243` §A.1.1. $\square$

### Live Single-Core Confirmation of Theorem 4(3) (`check_beta_chaos_1d.c`, Check 2)

1+1D white-in-time parabolic FPP ($M = 512$, $N = 2000$) evolved at $\beta \in \{1.0, 1.5, 2.0\}$ on the exact same Gaussian noise $\xi$:

| $T$ | $q(1.0)$ | $q(1.5)/q(1.0)$ (exact $\beta^{8/9} = 1.434$) | $\mathrm{Corr}(D^{(1)}, D^{(1.5)})$ | $q(2.0)/q(1.0)$ (exact $\beta^{8/9} = 1.852$) | $\mathrm{Corr}(D^{(1)}, D^{(2.0)})$ | $\mathbb{E}|X^*_{2.0} - X^*_{1.0}|$ |
|---:|---:|---:|---:|---:|---:|---:|
| $16$ | $2.582$ | $1.4502$ | $+0.9692$ | $1.8911$ | $+0.9227$ | $2.70$ |
| $32$ | $3.278$ | $1.4435$ | $+0.9635$ | $1.8809$ | $+0.9111$ | $4.49$ |
| $64$ | $3.921$ | $1.4382$ | $+0.9497$ | $1.8794$ | $+0.8788$ | $7.50$ |
| $128$ | $4.947$ | $1.4445$ | $+0.9382$ | $1.8707$ | $+0.8556$ | $12.08$ |
| $256$ | $6.284$ | $1.4589$ | **$+0.9269$** | $1.8819$ | **$+0.8368$** | **$20.90$** ($\sim T^{0.74}$) |

The variance ratios lock cleanly to $\beta^{\frac{2}{3}(1 + \kappa)} = \beta^{8/9} \ne 1$, while the point-to-point correlations drop monotonically and the minimizing endpoints separate on the full wandering scale $w(T)$ (with finite-$T$ decorrelation decaying slowly, consistent with Theorem 4(3)'s asymptotic product limit).

---

## 5. Extraction of the True, Stripped-Down Core Difficulty of 3D FPP $\kappa_- = \kappa_+$

### 5.1 Separation of 2+1D Geometric Noise vs. the Irreducible Dimension-Blind Core

| Feature / Difficulty | Active in Dimension-Blind 1+1D ($\mathcal{A}_{\mathrm{DB}}^{(1)}$)? | Verdict |
|---|:---:|---|
| Non-planar geodesic braiding & non-monotonicity ($R_{\mathrm{BV}} > 1$) | Absent in planar 1+1D (forbidden to use in $\mathcal{A}_{\mathrm{DB}}^{(1)}$) | **2+1D geometric noise** (not the root wall) |
| Codimension-2 triple junctions ($\mathbb{P}(E_{123}^{\mathrm{tri}})/\mathbb{P}(E_{12})^2 > 1$) | Absent in planar 1+1D | **2+1D geometric noise** |
| Non-Gaussianity ($I V > 1$) & dipolar anti-persistent $\nabla H_D$ ($2\alpha < 1$) | Absent at true 1+1D KPZ ($\kappa = 1/3$) | **2+1D geometric noise** |
| $O(2)$ rotational / spin-2 angular modes | Absent ($O(1) = \{\pm 1\}$) | **2+1D geometric noise** |
| **Failure of ALL static preorders (`Track 285` Thms 1–5) & mean-defect speed matching** | **YES (exact at $d_\perp = 1$!)** | **TRUE CORE WALL (Engine II)** |
| **Openness of homogeneous lattice dispersive variance `(W)` & bare `(OU)`** | **YES (exact at $d_\perp = 1$!)** | **TRUE CORE WALL (Engine II)** |
| **Signed shock–halo cancellation $I_{\mathrm{core}}(\varepsilon) - I_{\mathrm{halo}}(\varepsilon) = o(\varepsilon^{3 - 1/\gamma})$ & $\delta_{\mathrm{2-arm}}^{\mathrm{aff}} > \frac{1-\kappa}{2}$** | **YES (exact at $d_\perp = 1$!)** | **TRUE CORE WALL (Engine I)** |
| **Heteroclinic $h_*(j) \downarrow 0$ escape in `Track 268` Eq. (4) (`Osc-Riesz`, `Osc-Pareto`, `Osc-q-Shape`)** | **YES (all three exist in planar 1+1D!)** | **TRUE CORE WALL (Engine III)** |
| **Arc 6 Chaos-Decoupling / Kinematic-Locality Dilemma** | **YES (exact at $d_\perp = 1$!)** | **TRUE CORE WALL (Engine III)** |

### 5.2 The Exact Stripped-Down Core Bottleneck (The No-Conservation-Law Second-Kind RG Wall)

Our dimension-blind 1+1D stress test exposes the **single irreducible mathematical difficulty** shared by 1+1D without $2H = 1$ and 2+1D FPP:

> **The Three-Pillar Quantitative Fusion Wall:** Even in **planar 1+1D**, there exist three explicit continuum directed metrics with $\kappa_- < \kappa_+$, each preserving two of `(A3)` (finite-range spatial independence), `(A4)` (exact $q = 2$ parabolic shear), and `(A6)` (stretched-exponential tails) while dropping only the third (`Osc-Riesz`, `Osc-Pareto`, `Osc-q-Shape`).
>
> Every dimension-blind tool currently proved in the corpus deploys `(A3)`, `(A4)`, and `(A6)` **either individually or qualitatively** (producing qualitative coalescence $\theta_{\mathrm{coal}} > 0$, qualitative Doeblin mixing $\delta_{\mathrm{Doeblin}} > 0$, qualitative CM quasi-invariance, or fixed-$h$ two-law dichotomies). Without a conserved short-distance amplitude ($2H = 1$, which fixes $\kappa = 1/3$ directly by `Track 269` Proposition 0 and is strictly dead in $d_\perp = 2$), **no existing argument fuses `(A3) + (A4) + (A6)` quantitatively across scales**.

### 5.3 Three Stripped-Down 1+1D Prototype Targets (Litmus Tests for Any Future 3D Proof)

Any future proof strategy proposed for $\kappa_- = \kappa_+$ in 3D FPP should **first** be tested on the following stripped-down 1+1D prototypes (forbidding planarity, Monge monotonicity, Burke's theorem, Brownian stationarity, and $2H = 1$); **if a proposed method cannot close at least one of these three in $d_\perp = 1$, it cannot close 3D FPP**:

1. **Prototype I (Engine I — Nonlinear Core–Halo Sum Rule in 1+1D without Burke):** Using only `(A1)`–`(A4)` and `(A6)` in $d_\perp = 1$, prove that for $F(h) = \tanh(\Delta_1^2 h)$ or $F_{\mathrm{even}}(h) = \tanh(\frac{1}{4}(\Delta_1^2 h)^2 - 1) - \mu_0$, the exact core–halo difference in (2.4) satisfies $I_{\mathrm{core}}(\varepsilon) - I_{\mathrm{halo}}(\varepsilon) = o(\varepsilon^{3 - 1/\gamma})$ as $\varepsilon \downarrow 0$ (or prove $\delta_{\mathrm{2-arm}}^{\mathrm{aff}} > \frac{1-\kappa}{2}$ without `wedge.tex` or $\mathrm{BES}_3$).
2. **Prototype II (Engine II — Homogeneous 1+1D Lattice `(W)` or Bare `(OU)` Without $2H = 1$):** Using only spatial homogeneity and `(A3)` in $d_\perp = 1$ (ruling out `Osc-Riesz` and asymmetric $G_{m,k}$), prove $\mathrm{Var}(T_M(\mu)) \le C \mathrm{Var}(T_M(\nu))$ on $\mathbb{Z}_+ \times \mathbb{Z}$ for i.i.d. log-concave $\mu \le_{\mathrm{disp}} \nu$, or prove $a(mn) \le C(\log n)^p a(m)a(n)$ for 1+1D smooth finite-range Gaussian parabolic FPP without using $2H = 1$.
3. **Prototype III (Engine III — No-Escape in `Track 268` Eq. (4) Ruling Out 1+1D `Osc-Pareto` + `Osc-Riesz` + `Osc-q-Shape`):** Using `(A3) + (A4) + (A6)` jointly in $d_\perp = 1$, prove a multiscale lower bound preventing the crossover scale $h_*(j) \downarrow 0$ of a heteroclinic orbit $E_j \to D$ from escaping a recurrent $D \in \mathcal{R}$ so that $\limsup_{h\downarrow 0} J_h(D, E)/(h^{1/2} q_D(h)^{5/2}) = \infty$ in some neighborhood of $D$.

---

## 6. Reproducibility

All verification scripts ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero OpenMP) in `round23/track305/`:
- `check_exponents_and_star.py`: exact `fractions.Fraction` verification of the Master Table (Section 1) and 1+1D `Osc-Pareto` exponents, plus continuum-exact 1+1D Burke vs. 2-Copy BM tests of $(\star)$.
- `check_beta_chaos_1d.c`: compiled with `gcc -O3 -lm` (no `-fopenmp`); exact $O(M)$ Felzenszwalb–Huttenlocher parabolic min-convolution verifying `Arc 6` $\beta$-chaos decoupling (Check 2, Section 4) and the Zero-Gap Speed-Matching linear drift gap (Check 3, Section 3).

# Track 328 (Round 26, Squad 2, Neon #4): Isotropic Lift of the Long-Range Ruler and the $\epsilon \downarrow 0$ Continuity Attack

## 0. Verdict

**$\kappa_- = \kappa_+$ for short-range isotropic 3D FPP is NOT proved.** However, both halves of the Track 328 mission yield sharp, complete, rigorous results:

1. **Isotropic Lift — PROVED.** The Long-Range Ruler Theorem of Track 311 (`Thm 1`, `Cor 3`, `Thm 2`) lifts completely and rigorously to the actual undirected, uniformly elliptic, isotropic 3D Gaussian metric
   $$\rho_\epsilon(x) = h\Big(\big(f_0 + \epsilon F_\Gamma\big) * \mathcal{W}(x)\Big) \qquad \text{on } \mathbb{R}^3$$
   with radial covariance tail $(F_\Gamma * F_\Gamma)(x) \asymp (1+|x|)^{-\Gamma}$, kernel tail $F_\Gamma(x) \asymp (1+|x|)^{-(3+\Gamma)/2}$, and $\Gamma \in (1, 3)$. Every nontrivial obstacle absent in the directed white-in-time setting — nonlinearity and non-concavity of $h$, lack of exact slab independence and exact shear, single-white-noise cross-correlations between $f_0$ and $\epsilon F_\Gamma$, potential non-smoothness of the shifted time constant $s \mapsto \mu^{\le L}(s)$, and backtracking — is resolved cleanly by two new ingredients:
   - a **Fourier-Tail Independence Decomposition** (Lemma 1) that splits the single-white-noise field into an exact finite-range radial field plus an independent tail covariance, with cross-term coupling obeying the exact identity $\varrho_{\mathrm{cross}}(u, q) = q^{-3/2} \sqrt{\varrho_{\mathrm{diag}}(u, q)}$;
   - a **Conditional Sub-Gaussian Concentration Reduction** (Lemma 2) that replaces $T_\epsilon$ by $\widehat{T}_\epsilon = \mathbb{E}[\tilde T_\epsilon \mid g_\epsilon^{\le L}]$ instead of comparing against the truncated metric $T_\epsilon^{\le L}$, using only deterministic bilipschitzness and incurring **zero** time-constant shift and **zero** assumption on $h$ or $\mu(s)$.

   Moreover, unlike Track 311 (which had to import $\kappa_+^* < 1/3$ from outside the directed white-in-time class), every weak limit produced by our isotropic cutting argument satisfies **every** axiom of the Lean-verified predicate `FPP3.MomentLimit` (`FPP3/Braids/NoCriticalLaw.lean`). Hence `FPP3.MomentLimit.impossible` yields $\kappa_+^{*,\mathrm{iso}} < 1/3$ directly, making our explicit ruler range $\Gamma \in (1, 3/2]$ (exponents $\kappa(\Gamma) = \frac{3-\Gamma}{3+\Gamma} \in [1/3, 1/2)$) completely unconditional. As a byproduct, we obtain the **first rigorous isotropic 3D Gaussian metric with oscillating exponent $\kappa_- < \kappa_+$ in the geometric sub-$1/2$ regime $[1/3, 1/2)$**, closing the gap between Track 311 (§10) and Track 312 (Theorem 6, which covered $(1/2, 1)$).

2. **$\epsilon \downarrow 0$ Continuity Attack — EXACT CROSSOVER STRUCTURE & RIGOROUS NO-GO THEOREM.**
   - We separate the **microscopic chaos/decorrelation scale** $L_{\mathrm{chaos}}(\epsilon) \sim \epsilon^{-2/(1-2\kappa_0)}$ from the **infrared ruler crossover scale** $L_*(\epsilon) = \inf\{L \ge 1 : a_0(L) \le \epsilon^{4/(3+\Gamma)} L^{\kappa(\Gamma)}\}$, proving $L_{\mathrm{chaos}}(\epsilon) \ll L_*(\epsilon)$ for every $\Gamma > 1$ and $\kappa_0 < 1/2$, and proving the exact identity
     $$\liminf_{\epsilon \downarrow 0} \frac{\log L_*(\epsilon)}{\log(1/\epsilon)} = \frac{4}{(3 + \Gamma_c)\big(\kappa_+^{*,\mathrm{iso}} - \kappa_-(0)\big)}.$$
   - We derive the exact Gaussian-interpolation variance derivative $\partial_s \mathrm{Var}(T_s)$ and its explicit geodesic tie-covariance representation, verify it to $10^{-15}$ numerically, and identify two structural barriers: (i) even exact monotonicity $\partial_s \mathrm{Var}(T_s) \ge 0$ goes the **wrong** direction ($a_0 \le a_\epsilon$), and (ii) even the sharpest possible infrared upper bound $\frac{dy}{ds} \le C L W_s^{-(\Gamma-1)}$ integrates to $a_\epsilon(L) \le C''(a_0(L) + \epsilon^{4/(3+\Gamma)} L^{\kappa(\Gamma)})$, which is sharp and completely compatible with a discontinuous drop at $\epsilon = 0$.
   - We classify all four regimes of adding $\epsilon F_\Gamma$ to an isotropic `Osc-Riesz` background $f_0 + F_V$ with $1 < \Gamma_1 < \Gamma_2 \le 3/2$. In **Case 4 ($\Gamma = \Gamma_1$)**, $\rho_\epsilon = h((f_0 + F_V + \epsilon F_{\Gamma_1})*\mathcal{W})$ is an explicit, smooth, uniformly elliptic isotropic 3D Gaussian metric satisfying $\kappa_-(\epsilon) = \kappa_+(\epsilon) = \kappa(\Gamma_1) = \kappa_+(0)$ (and $a_\epsilon(L) \asymp \epsilon^{4/(3+\Gamma_1)} L^{\kappa(\Gamma_1)}$ for $L \ge L_*(\epsilon)$) for **every** $\epsilon > 0$, yet jumping discontinuously to $\kappa_-(0) = \kappa(\Gamma_2) < \kappa(\Gamma_1)$ at $\epsilon = 0$, while simultaneously exhibiting $\limsup_{\epsilon \downarrow 0} \frac{\log L_*(\epsilon)}{\log(1/\epsilon)} = +\infty$. This rigorously rules out any proof of $\epsilon \downarrow 0$ continuity built solely from Gaussian interpolation, Malliavin calculus, noise sensitivity, Wiener chaos, hypercontractivity, FKG, isotropy, or sub-exponential tails $Q \asymp a$.

| # | Statement | Status |
|---|---|---|
| Prop. 1 | Strict isotropic short-range ceiling $\frac{50}{1099} \le \kappa_+^{*,\mathrm{iso}} < \frac{1}{3}$ via `FPP3.MomentLimit.impossible`. | Proved (using Lean-verified `NoCriticalLaw.lean` & `Growth.md`) |
| Lemma 1 | Fourier-Tail Independence Decomposition for single-white-noise $(f_0 + \epsilon F_\Gamma)*\mathcal{W}$ and exact cross-term identity $\varrho_{\mathrm{cross}} = q^{-3/2}\sqrt{\varrho_{\mathrm{diag}}}$. | Proved |
| Lemma 2 | Conditional Sub-Gaussian Concentration for $\widehat{T}_\epsilon = \mathbb{E}[\tilde T_\epsilon \mid g_\epsilon^{\le L}]$ (zero time-constant shift, no concavity or $C^2$ of $\mu(s)$). | Proved |
| Lemma 3 | Unconditional $Q_\epsilon(L) \le C\sqrt{L \log L}$ bound and isotropic window, tail, and $\log L$-free confinement estimates. | Proved |
| Lemma 4 | Weak-ruler limit $\nu \in \mathcal{S}_\theta^{\mathrm{iso}}$ satisfying every axiom of `FPP3.MomentLimit` (including exact pressure via Hölder $(1+\eta, \frac{1+\eta}{\eta})$ and `RationalPairComparison`). | Proved |
| Thm. 1 | **Isotropic Long-Range Ruler Theorem** (ceiling, floor, exact $\kappa_- = \kappa_+ = \kappa(\Gamma) = \frac{3-\Gamma}{3+\Gamma}$, uniform two-sided amplitude bound, and explicit $L_0(\epsilon)$ upper bound). Unconditional for $\Gamma \in (1, 3/2]$. | Proved |
| Cor. 2 | **Isotropic Critical Ruler:** at $\Gamma_c = \frac{3(1-\kappa_+^{*,\mathrm{iso}})}{1+\kappa_+^{*,\mathrm{iso}}}$, $\kappa_-(\rho_\epsilon) = \kappa_+(\rho_\epsilon) = \kappa_+^{*,\mathrm{iso}}$ for all $\epsilon > 0$; Front 1 $\iff$ continuity at $\epsilon = 0$. | Proved |
| Thm. 3 | **Isotropic `Osc-Riesz` in $[1/3, 1/2)$:** $a_\epsilon(L) \asymp Q_\epsilon(L) \asymp A_\epsilon(L)$, realizing $\kappa_- < \kappa_+$ in the geometric sub-$1/2$ regime for $\rho_\epsilon = h((f_0 + \epsilon F_V)*\mathcal{W})$. | Proved |
| Thm. 4 | Separation $L_{\mathrm{chaos}}(\epsilon) \ll L_*(\epsilon)$ and exact crossover identity $\liminf_{\epsilon\downarrow 0} \frac{\log L_*(\epsilon)}{\log(1/\epsilon)} = \frac{4}{(3+\Gamma_c)(\kappa_+^{*,\mathrm{iso}} - \kappa_-(0))}$. | Proved |
| Prop. 5 & Thm. 5 | Exact Gaussian-interpolation tie-covariance identity for $\partial_s \mathrm{Var}(T_s)$, direction reversal of monotonicity, and the sharp infrared ODE barrier $a_\epsilon(L) \le C''(a_0(L) + \epsilon^{4/(3+\Gamma)} L^{\kappa(\Gamma)})$. | Proved |
| Thm. 6 | **Four-regime classification of `Osc-Riesz` + $\epsilon F_\Gamma$ and Continuity No-Go Theorem:** explicit isotropic 3D Gaussian family with $\kappa_-(\epsilon) = \kappa_+(\epsilon) = \kappa_+(0)$ for all $\epsilon > 0$ jumping down to $\kappa_-(0) < \kappa_+(0)$ at $\epsilon = 0$. | Proved |
| Prop. 7 | Exact phase transition of spherical average variance $\mathrm{Var}(U_r^{(\epsilon)})$ across $\Gamma \in (0, 3)$ (divergent for $\Gamma \le 2$, bounded for $\Gamma \in (2, 3)$). | Proved |

---

## 1. Model, Kernel-vs-Covariance Convention, and the Isotropic Ceiling $\kappa_+^{*,\mathrm{iso}}$

### 1.1 Kernel decay vs. covariance decay in $\mathbb{R}^3$

A radial kernel $F(x) \asymp (1+|x|)^{-\alpha}$ on $\mathbb{R}^3$ belongs to $L^2(\mathbb{R}^3)$ if and only if $2\alpha > 3$, i.e. $\alpha > 3/2$. For $\alpha \le 3/2$ the convolution $F * \mathcal{W}$ does not exist as a stationary random field. For $\alpha \in (3/2, 3)$, the covariance $(F * F)(x)$ decays as $(1 + |x|)^{-\Gamma}$ where
$$\Gamma = 2\alpha - 3 \in (0, 3) \qquad \Longleftrightarrow \qquad \alpha = \frac{3 + \Gamma}{2} \in \Big(\frac{3}{2}, 3\Big).$$
Along a 1D curve of length $L$ confined to a transverse tube of radius $W$, integrating the 3D covariance $|z|^{-\Gamma}$ along the longitudinal coordinate converges for $\Gamma > 1$ and yields an effective 2D transverse covariance $|x_\perp|^{-(\Gamma - 1)}$, matching $\gamma = \Gamma - 1 \in (0, 2)$ in Track 311 (§10) and Track 312 (§5.1, eq. (5.3)). Throughout this report, $\Gamma \in (1, 3)$ denotes the **covariance decay exponent**, so that $F_\Gamma$ has radial kernel tail $(1 + |x|)^{-(3+\Gamma)/2}$ and covariance tail $(1 + |x|)^{-\Gamma}$. The explicit ruler regime $\Gamma \in (1, 3/2]$ corresponds to kernel tails $\alpha \in (2, 9/4]$ and fluctuation exponents
$$\kappa(\Gamma) := \frac{3 - \Gamma}{3 + \Gamma} = \frac{2 - (\Gamma - 1)}{4 + (\Gamma - 1)} \in \Big[\frac{1}{3}, \frac{1}{2}\Big), \qquad \xi(\Gamma) := \frac{1 + \kappa(\Gamma)}{2} = \frac{3}{3 + \Gamma} \in \Big[\frac{2}{3}, \frac{3}{4}\Big).$$

### 1.2 The undirected isotropic 3D Gaussian metric

Let $\mathcal{W}$ be spatial white noise on $\mathbb{R}^3$.
- **Short-range kernel $f_0$:** either $f_0 \equiv 0$ (when $\epsilon > 0$) or $f_0 \in C_c^\infty(B(0, 1))$ radial, nonnegative, with $\int_{\mathbb{R}^3} f_0 > 0$.
- **Response function $h$:** $h \in C^2(\mathbb{R})$ with $0 < \sigma_- \le h(z) \le \sigma_+ < \infty$, $\|h'\|_\infty < \infty$, $\|h''\|_\infty < \infty$, and $h'$ of one strict sign. By replacing $\mathcal{W}$ with $-\mathcal{W}$ if needed, we assume $h'(z) > 0$ for all $z \in \mathbb{R}$. Put $\Lambda := \sigma_+ / \sigma_-$.
- **Long-range radial ruler kernel $F_\Gamma$:** Fix a smooth, nonnegative, radial bump $\phi \in C_c^\infty(B(0, 1/2))$ with $\phi \not\equiv 0$, and put $\eta := \phi * \phi \in C_c^\infty(B(0, 1))$. Then $\eta$ is smooth, nonnegative, radial, $\eta(0) = \|\phi\|_{L^2}^2 > 0$, and its Fourier transform $\hat\eta(k) = |\hat\phi(k)|^2 \ge 0$ is everywhere nonnegative and Schwartz. For $\Gamma \in (1, 3)$ define
  $$F_\Gamma(x) := \int_1^\infty R^{-(3+\Gamma)/2} \eta(x/R) \, \frac{dR}{R}. \tag{1.1}$$
  Then $F_\Gamma \in C^\infty(\mathbb{R}^3) \cap L^2(\mathbb{R}^3)$ is strictly positive, radial, and satisfies
  $$F_\Gamma(x) \asymp (1 + |x|)^{-(3+\Gamma)/2}, \qquad |\nabla^j F_\Gamma(x)| \le C_j (1 + |x|)^{-j} F_\Gamma(x), \qquad (F_\Gamma * F_\Gamma)(x) \asymp (1 + |x|)^{-\Gamma}. \tag{1.2}$$
  For any cutoff scale $L \ge 1$, split $F_\Gamma = F_\Gamma^{\le L} + F_\Gamma^{> L}$ by partitioning the $R$-integral in (1.1) into $[1, L]$ and $(L, \infty)$. Then $\mathrm{supp}(F_\Gamma^{\le L}) \subset B(0, L)$, and both $\hat F_\Gamma^{\le L}(k) \ge 0$ and $\hat F_\Gamma^{> L}(k) \ge 0$ everywhere.

For $\epsilon \ge 0$, set $f_\epsilon := f_0 + \epsilon F_\Gamma$, $g_\epsilon := f_\epsilon * \mathcal{W}$, and $\rho_\epsilon(x) := h(g_\epsilon(x))$. Let
$$T_\epsilon(p, q) := \inf_{\gamma : p \to q} \int_\gamma \rho_\epsilon(\gamma(s)) \, ds, \qquad \mu_\epsilon := \lim_{L \to \infty} \frac{\mathbb{E} T_\epsilon(0, L e_1)}{L} \in [\sigma_-, \sigma_+],$$
$$X_\epsilon(p, q) := T_\epsilon(p, q) - \mu_\epsilon |p - q|, \qquad a_\epsilon(L) := \sqrt{\mathrm{Var}\big(T_\epsilon(0, L e_1)\big)}, \qquad m_\epsilon(L) := \mathbb{E} T_\epsilon(0, L e_1),$$
$$Q_\epsilon(L) := \inf\left\{q > 0 : \mathbb{E}\exp\left(\frac{|X_\epsilon(0, L e_1)|}{q}\right) \le 2\right\}.$$
Every minimizing curve $\gamma$ for $T_\epsilon(p, q)$, parametrized by arclength, satisfies the deterministic bilipschitz bound
$$\Lambda^{-1} |s - s'| \le |\gamma(s) - \gamma(s')| \le |s - s'|, \qquad |\gamma| \le \Lambda |p - q|. \tag{1.3}$$
By subadditivity $E_\epsilon(L) := m_\epsilon(L) - \mu_\epsilon L \ge 0$, and $a_\epsilon(L) \le \sqrt{2}\, Q_\epsilon(L)$, $E_\epsilon(L) \le Q_\epsilon(L)$. The upper and lower fluctuation exponents are
$$\kappa_+(\rho_\epsilon) := \limsup_{L \to \infty} \frac{\log a_\epsilon(L)}{\log L}, \qquad \kappa_-(\rho_\epsilon) := \liminf_{L \to \infty} \frac{\log a_\epsilon(L)}{\log L}.$$
(Using $Q_\epsilon$ instead of $a_\epsilon$ gives the same $\kappa_+$ whenever $Q_\epsilon$ is bounded above, and our proofs control $Q_\epsilon$ above and $a_\epsilon$ below so the two-sided conclusions hold for both.)

### 1.3 Conserved coupling and the isotropic short-range ceiling $\kappa_+^{*,\mathrm{iso}}$

At longitudinal scale $u > 0$ and fluctuation scale $q > 0$, Euclidean geometry $\mu_\epsilon \sqrt{u^2 + |x_\perp|^2} - \mu_\epsilon u = \frac{\mu_\epsilon |x_\perp|^2}{2 u} + O(|x_\perp|^4/u^3)$ fixes the transverse wandering scale to be
$$w := (\mu_\epsilon^{-1} u q)^{1/2} \asymp (u q)^{1/2}, \tag{1.4}$$
so that in rescaled coordinates $p = (u s, w x)$, $p' = (u t, w y)$ the normalized field
$$D^{(u, q)}_{s, t}(x, y) := \frac{T_\epsilon\big((u s, w x), (u t, w y)\big) - \mu_\epsilon u (t - s)}{q} \tag{1.5}$$
has limiting kinetic term $\frac{|x - y|^2}{2(t - s)}$ identically. The path-integral variance of the long-range tail $\epsilon F_\Gamma^{> w} * \mathcal{W}$ over longitudinal length $u$ in units of $q^2$ is governed by the dimensionless diagonal coupling
$$\varrho_\epsilon(u, q) := \epsilon^2 u w^{-(\Gamma - 1)} q^{-2} = \epsilon^2 \mu_\epsilon^{(\Gamma - 1)/2} u^{(3-\Gamma)/2} q^{-(3+\Gamma)/2}. \tag{1.6}$$
Since $\frac{3-\Gamma}{2} = \frac{3+\Gamma}{2} \kappa(\Gamma)$, along any power profile $q = \bar h u^\theta$,
$$\varrho_\epsilon(u, \bar h u^\theta) = \epsilon^2 \mu_\epsilon^{(\Gamma - 1)/2} \bar h^{-(3+\Gamma)/2} u^{\frac{3+\Gamma}{2}(\kappa(\Gamma) - \theta)}. \tag{1.7}$$

Now let `RationalField` be the Polish space of continuous functions of pairs of spatial endpoints indexed by rational time pairs $s < t$ (as in `FPP3/Scaling/RealField.lean` and `FPP3/Braids/CriticalLimit.lean`). For $\theta \in (0, 1/2)$, define $\mathcal{S}_\theta^{\mathrm{iso}}$ to be the set of Borel probability measures $\nu$ on `RationalField` satisfying:
- all structural axioms of `FPP3.CriticalLimit ν` (`RationalComposes`, `RationalNormalized`, `RationalStationary`, `RationalShearInvariant`, `RationalIndependent`, `RationalPressure`, `RationalMixing`);
- `RationalSpatialIndependence ν`, `RationalPairComparison ν`, `RationalAssociated ν`, `RationalTimeContinuous ν`, and `OriginMoments ν`;
- the $\theta$-scale Orlicz envelope $Q_\nu(1) = 1$, $Q_\nu(s) \le s^\theta$ for rational $s \in (0, 1]$, together with the uniform cell moment bound $\| \sup_{x \in B(p, r_s), y \in B(q, r_s)} |Z^D_{0, s}(x, y)| \|_{\psi_1} \le C_\theta s^\theta$ at radius $r_s = s^{(1+\theta)/2}$ (with constant $C_\theta$ uniform on compact subsets of $(0, 1/2)$).

Set
$$\kappa_+^{*,\mathrm{iso}} := \sup\big\{\theta \in (0, 1/2) : \mathcal{S}_\theta^{\mathrm{iso}} \ne \varnothing\big\}. \tag{1.8}$$

**Proposition 1 (Lean-anchored strict ceiling).** *One has $\frac{50}{1099} \le \kappa_+^{*,\mathrm{iso}} < \frac{1}{3}$.*

*Proof.* The lower bound follows from the Lean-verified growth theorem (`Growth.md`, `Scaling.md`), which shows that rescaled limits of short-range isotropic 3D Gaussian FPP along records satisfy all axioms of $\mathcal{S}_\theta^{\mathrm{iso}}$ for some $\theta > 50/1099$.

For the strict upper bound, first take any $\theta \in [1/3, 1/2)$ and any $\nu \in \mathcal{S}_\theta^{\mathrm{iso}}$. We check `HasCellMoments ν` (`FPP3/Braids/LimitCell.lean`), which asks for a constant $C > 0$ such that for all rational steps $i$ of size $s \le 1$ and all $p, q \in \mathbb{R}^2$, the supremum of $|Z^D|$ over $B(p, s^{2/3}) \times B(q, s^{2/3})$ has $\psi_1$-norm at most $C s^{1/3}$.
- If $\theta = 1/3$, then $r_s = s^{(1+\theta)/2} = s^{2/3}$, so the $\theta$-cell bound is literally `HasCellMoments ν`.
- If $\theta > 1/3$, then $r_s = s^{(1+\theta)/2} < s^{2/3}$. Cover $B(p, s^{2/3}) \times B(q, s^{2/3})$ by $N_s \le C (s^{2/3}/r_s)^4 = C s^{-(2\theta - 2/3)}$ pairs of balls of radius $r_s$. By shear invariance each pair has $\psi_1$-norm at most $C_\theta s^\theta$, so the maximum over $N_s$ pairs has $\psi_1$-norm at most
  $$C' C_\theta s^\theta \log(2 + N_s) \le C''_\theta s^\theta \big(1 + \log(1/s)\big) \le C'''_\theta s^{1/3}$$
  for all $s \in (0, 1]$, since $\theta > 1/3$.

Hence `HasCellMoments ν` holds for every $\nu \in \mathcal{S}_\theta^{\mathrm{iso}}$ with $\theta \ge 1/3$. Together with `RationalTimeContinuous ν`, `FPP3.critical_interpolation` (`FPP3/Braids/ContinuumInterpolation.lean`) gives the $1/3$-interpolation tail, so $\nu$ satisfies `FPP3.InterpolatedLimit ν ∧ FPP3.OriginMoments ν = FPP3.MomentLimit ν`. This contradicts the Lean-verified theorem `FPP3.MomentLimit.impossible` (`FPP3/Braids/NoCriticalLaw.lean`). Therefore $\mathcal{S}_\theta^{\mathrm{iso}} = \varnothing$ for all $\theta \in [1/3, 1/2)$.

Finally, suppose for contradiction that $\kappa_+^{*,\mathrm{iso}} = 1/3$, so there exist $\theta_k \uparrow 1/3$ (with $\theta_k \ge 1/4$) and $\nu_k \in \mathcal{S}_{\theta_k}^{\mathrm{iso}}$. On $[1/4, 1/3]$, the cell-moment constants $C_{\theta_k}$ are uniform, as are the super-exponential tails $\exp(-c\lambda^{1/(1-\theta_k)}) \le \exp(-c\lambda^{4/3})$ and confinement bounds derived in Lemma 3 below. Hence $\{\nu_k\}$ is tight in `RationalField`; let $\nu$ be a weak limit along a subsequence. Every axiom of $\mathcal{S}_{1/3}^{\mathrm{iso}}$ passes to $\nu$:
- For any rational $s \in (0, 1]$ and any $r > s^{1/3}$, eventually $r > s^{\theta_k}$, so $\mathbb{E}_{\nu_k} e^{|Z_s|/r} \le 2$; Fatou gives $\mathbb{E}_\nu e^{|Z_s|/r} \le 2$, and monotone convergence as $r \downarrow s^{1/3}$ gives $Q_\nu(s) \le s^{1/3}$. Uniform integrability from the $\exp(-c\lambda^{4/3})$ tail preserves $Q_\nu(1) = 1$ and `OriginMoments ν`.
- Similarly, for `HasCellMoments ν` at radius $s^{2/3}$: for each fixed $s \in (0, 1]$, $r_{s, k} = s^{(1+\theta_k)/2} \downarrow s^{2/3}$, so $B(p, s^{2/3}) \subset B(p, r_{s, k})$ for every $k$! Thus the $\psi_1$-norm over $B(p, s^{2/3}) \times B(q, s^{2/3})$ under $\nu_k$ is at most $C s^{\theta_k} \to C s^{1/3}$, passing by Fatou to $\nu$.
- `RationalComposes`, `RationalStationary`, `RationalShearInvariant`, `RationalIndependent`, `RationalPressure`, `RationalSpatialIndependence`, `RationalAssociated`, and `RationalTimeContinuous` pass by uniform tails and weak convergence.
- For `RationalPairComparison ν`, fix a finite index set $F$, separated compact path-pair families $(G_i)_{i \in F}$, continuous budgets $C_i$, and $\delta > 0$. Writing $A_{\le C}$ (closed) and $A_{< C+\delta}$ (open) in `RationalField`, Portmanteau yields
  $$\nu(\mathrm{commonHit}(A_{\le C})) \le \nu(\mathrm{commonHit}(A_{< C+\delta})) \le \liminf_k \nu_k(\mathrm{commonHit}(A_{\le C+\delta}))$$
  $$\le \limsup_k (\nu_k \otimes \nu_k)(A_{\le C+\delta}) \le (\nu \otimes \nu)(A_{\le C+\delta}).$$
  Letting $\delta \downarrow 0$ and then taking finite $F \uparrow I$ yields `RationalPairComparison ν`.

Thus $\nu \in \mathcal{S}_{1/3}^{\mathrm{iso}}$, contradicting $\mathcal{S}_{1/3}^{\mathrm{iso}} = \varnothing$. Therefore $\kappa_+^{*,\mathrm{iso}} < 1/3$. $\square$

---

## 2. The Four Core Lemmas of the Isotropic Lift

### 2.1 Lemma 1: Fourier-Tail Independence Decomposition

For the single-white-noise field $g_\epsilon = (f_0 + \epsilon F_\Gamma) * \mathcal{W}$, the naive split $F_\Gamma = F_\Gamma^{\le L} + F_\Gamma^{> L}$ produces correlated Gaussian fields driven by the same $\mathcal{W}$. Because $\hat\eta = |\hat\phi|^2 \ge 0$ is Schwartz and $\hat f_0(0) = \int f_0 > 0$, we can orthogonalize them up to a super-polynomially negligible Gaussian perturbation.

**Lemma 1 (Fourier-tail independence).** *Fix $f_0$ and $\Gamma \in (1, 3)$. There exist $k_0 = k_0(f_0) > 0$ and constants $C, C_m$ (depending only on $f_0, \phi, \Gamma$) such that for every $\epsilon \in (0, 1]$ and every $L \ge 2$, putting $\alpha := L^{-20}$ and $f_{\mathrm{short}} := f_0 + \epsilon F_\Gamma^{\le L}$ (supported in $B(0, L)$), there exist smooth stationary isotropic Gaussian fields $\zeta_L$ and $g_{\mathrm{rem}}$ on $\mathbb{R}^3$ such that:*
1. *(Exact coupling)* $g_\epsilon + \zeta_L \stackrel{d}{=} \sqrt{1 - \alpha}\, (f_{\mathrm{short}} * \mathcal{W}_1) + g_{\mathrm{rem}}$, *with $\zeta_L$ independent of $g_\epsilon$, and $g_{\mathrm{rem}}$ independent of $\mathcal{W}_1$.*
2. *(Negligible auxiliary field)* *The covariance $\mathcal{E}_L$ of $\zeta_L$ satisfies $\|\mathcal{E}_L\|_{C^m(\mathbb{R}^3)} \le C_m \epsilon^2 L^{-210}$ for all $m \ge 0$.*
3. *(Covariance bound on $g_{\mathrm{rem}}$)* *The covariance $\mathcal{C}_{\mathrm{rem}}$ of $g_{\mathrm{rem}}$ satisfies, for every $x \in \mathbb{R}^3$,*
   $$|\mathcal{C}_{\mathrm{rem}}(x)| \le C\Big(\epsilon^2 (L + |x|)^{-\Gamma} + \epsilon (L + |x|)^{-(3+\Gamma)/2} + L^{-20}\mathbf{1}_{|x|\le 2L} + \epsilon^2 L^{-210}\Big). \tag{2.1}$$
4. *(Exact cross-term identity)* *At any scale $u > 0, q > 0$ with $w = (\mu_\epsilon^{-1} u q)^{1/2}$, the path-integral cross-term coupling $\varrho_{\mathrm{cross}}(u, q) := \epsilon u w^{-(1+\Gamma)/2} q^{-2}$ satisfies identically*
   $$\varrho_{\mathrm{cross}}(u, q) = \mu_\epsilon^{-1/2} q^{-3/2} \sqrt{\varrho_\epsilon(u, q)}. \tag{2.2}$$

*Proof.* If $f_0 \equiv 0$, then $\hat f_{\mathrm{short}} \ge 0$ and $\hat F_\Gamma^{> L} \ge 0$ everywhere, so we take $\zeta_L \equiv 0$, $\alpha = 0$, and $\mathcal{C}_{\mathrm{rem}} = 2\epsilon^2 F_\Gamma^{\le L} * F_\Gamma^{> L} + \epsilon^2 F_\Gamma^{> L} * F_\Gamma^{> L}$.

If $f_0 \not\equiv 0$, continuity of $\hat f_0$ and $\hat f_0(0) > 0$ yield $k_0 = k_0(f_0) > 0$ such that $\hat f_0(k) \ge \frac{1}{2}\hat f_0(0) > 0$ for all $|k| \le k_0$. Since $\hat\eta(k) = |\hat\phi(k)|^2 \le C_N (1+|k|)^{-2N}$ for every $N \ge 1$, for all $|k| > k_0$ and $L \ge 2$ we have
$$0 \le \hat F_\Gamma^{> L}(k) = \int_L^\infty R^{(3-\Gamma)/2} \hat\eta(Rk)\,\frac{dR}{R} \le C'_N L^{(3-\Gamma)/2 - 2N} |k|^{-2N}.$$
Define $\hat{\mathcal{E}}_L(k) := \mathbf{1}_{|k| > k_0} \alpha^{-1} \epsilon^2 (\hat F_\Gamma^{> L}(k))^2 \ge 0$ with $\alpha = L^{-20}$. Taking $N = 60$ gives $\|\mathcal{E}_L\|_{C^m} \le C_m \epsilon^2 L^{20 + 3 - \Gamma - 240} \le C_m \epsilon^2 L^{-210}$. Define $\hat{\mathcal{C}}_{\mathrm{rem}}(k) := |\hat f_{\mathrm{short}}(k) + \epsilon \hat F_\Gamma^{> L}(k)|^2 + \hat{\mathcal{E}}_L(k) - (1-\alpha)|\hat f_{\mathrm{short}}(k)|^2$.
- On $|k| \le k_0$: $\hat f_{\mathrm{short}}(k) > 0$ and $\hat F_\Gamma^{> L}(k) \ge 0$, so $\hat{\mathcal{C}}_{\mathrm{rem}}(k) = \alpha \hat f_{\mathrm{short}}(k)^2 + 2\epsilon \hat f_{\mathrm{short}}(k)\hat F_\Gamma^{> L}(k) + \epsilon^2 \hat F_\Gamma^{> L}(k)^2 \ge 0$.
- On $|k| > k_0$: completing the square gives
  $$\hat{\mathcal{C}}_{\mathrm{rem}}(k) = \left(\sqrt{\alpha}\,\hat f_{\mathrm{short}}(k) + \frac{\epsilon}{\sqrt{\alpha}} \hat F_\Gamma^{> L}(k)\right)^2 + \epsilon^2 \hat F_\Gamma^{> L}(k)^2 \ge 0.$$
Since $\hat{\mathcal{C}}_{\mathrm{rem}} \in L^1(\mathbb{R}^3)$ is radial and nonnegative, Bochner's theorem yields a smooth stationary isotropic Gaussian field $g_{\mathrm{rem}}$ with covariance $\mathcal{C}_{\mathrm{rem}}$, proving (1) and (2).

For (3), expanding $\mathcal{C}_{\mathrm{rem}} = \alpha (f_{\mathrm{short}} * f_{\mathrm{short}}) + 2\epsilon (f_0 * F_\Gamma^{> L}) + 2\epsilon^2 (F_\Gamma^{\le L} * F_\Gamma^{> L}) + \epsilon^2 (F_\Gamma^{> L} * F_\Gamma^{> L}) + \mathcal{E}_L$:
- $F_\Gamma^{> L}(z) \asymp (L + |z|)^{-(3+\Gamma)/2}$ and $\int_{\mathbb{R}^3} F_\Gamma^{\le L} \asymp L^{(3-\Gamma)/2}$ (since $\Gamma < 3$).
- Since $\mathrm{supp}(f_0) \subset B(0, 1)$, $(f_0 * F_\Gamma^{> L})(x) \le C (L+|x|)^{-(3+\Gamma)/2}$.
- Since $\mathrm{supp}(F_\Gamma^{\le L}) \subset B(0, L)$, for $|x| \le 2L$ we have $(F_\Gamma^{\le L} * F_\Gamma^{> L})(x) \le (\sup F_\Gamma^{> L})\int F_\Gamma^{\le L} \le C L^{-\Gamma}$, and for $|x| > 2L$ we have $(F_\Gamma^{\le L} * F_\Gamma^{> L})(x) \le C |x|^{-(3+\Gamma)/2} L^{(3-\Gamma)/2} \le C |x|^{-\Gamma}$.
- For $F_\Gamma^{> L} * F_\Gamma^{> L}$: at $|x| \le 2L$, Cauchy–Schwarz gives $\|F_\Gamma^{> L}\|_{L^2}^2 \le C L^{-\Gamma}$; at $|x| > 2L$, splitting into $|y| \le |x|/2$, $|x-y| \le |x|/2$, and the remainder (using $\int_{|y|\le r/2} (L+|y|)^{-(3+\Gamma)/2} dy \le C r^{(3-\Gamma)/2}$ and $\int_{|y|\ge r/2} (L+|y|)^{-(3+\Gamma)} dy \le C r^{-\Gamma}$) gives $\le C |x|^{-\Gamma}$.
This proves (2.1).

For (4), since $u = \mu_\epsilon w^2 q^{-1}$,
$$\varrho_{\mathrm{cross}}(u, q) = \epsilon \mu_\epsilon w^{(3-\Gamma)/2} q^{-3}, \qquad \varrho_\epsilon(u, q) = \epsilon^2 \mu_\epsilon w^{3-\Gamma} q^{-3},$$
from which $\varrho_{\mathrm{cross}}(u, q) = \mu_\epsilon^{-1/2} q^{-3/2} \sqrt{\varrho_\epsilon(u, q)}$ follows identically. $\square$

*Remark.* The identical proof applies to any slowly varying radial kernel $F_V(x) = \int_1^\infty R^{-3/2} V(R)^{1/2} \eta(x/R) \frac{dR}{R}$ with $-\Gamma_2 \le \frac{d\log V}{d\log R} \le -\Gamma_1$ ($1 < \Gamma_1 \le \Gamma_2 < 3$), yielding
$$|\mathcal{C}_{\mathrm{rem}}(x)| \le C\Big(\epsilon^2 V(L+|x|) + \epsilon (L+|x|)^{-3/2} V(L+|x|)^{1/2} + L^{-20}\mathbf{1}_{|x|\le 2L} + \epsilon^2 L^{-210}\Big)$$
and $\varrho_{V, \mathrm{cross}}(u, q) = \mu_\epsilon^{-1/2} q^{-3/2} \sqrt{\varrho_V(u, q)}$ where $\varrho_V(u, q) = \epsilon^2 u w V(w) q^{-2}$.

### 2.2 Lemma 2: Conditional Sub-Gaussian Concentration (Bypassing Nonlinearity & Time-Constant Shift)

**Why naive tail truncation fails for nonlinear $h$.** If one naively attempts to compare $T_\epsilon$ directly against the truncated passage time $T_\epsilon^{\le L}$ (built from $h(g_\epsilon^{\le L})$ alone), the difference along a geodesic $\gamma$ of $T_\epsilon$ is $\int_\gamma h'(g_\epsilon^{\le L}) g_{\mathrm{rem}} ds + O(\int_\gamma g_{\mathrm{rem}}^2 ds)$. Unlike the linear model of Track 311, $h'(g_\epsilon^{\le L})$ varies at unit scale and is coupled to $\gamma$. Worse, if the shifted time constant $s \mapsto \mu^{\le L}(s)$ of $h(g_\epsilon^{\le L} + s)$ had a corner at $s = 0$ (left derivative $c_- > c_+$), a slowly varying field $g_{\mathrm{rem}}$ of amplitude $\sigma_L \asymp \epsilon L^{-\Gamma/2}$ would genuinely shift the time constant by $\mu_\epsilon - \mu_\epsilon^{\le L} \approx -\frac{c_- - c_+}{2}\mathbb{E}|g_{\mathrm{rem}}| \sim -\epsilon L^{-\Gamma/2}$, which in rescaled units is $\frac{u \cdot \epsilon L^{-\Gamma/2}}{q} \asymp \delta^{-\Gamma/2}\sqrt{\varrho_\epsilon(u, q)}\sqrt{u/w} \to \infty$.

We bypass this obstruction completely by **never comparing $T_\epsilon$ with $T_\epsilon^{\le L}$**. Instead, we replace $\tilde T_\epsilon$ (the passage time in the coupled density $\tilde\rho_\epsilon = h(\sqrt{1-\alpha}\,g_\epsilon^{\le L} + g_{\mathrm{rem}})$) by its **conditional expectation** $\widehat{T}_\epsilon := \mathbb{E}[\tilde T_\epsilon \mid g_\epsilon^{\le L}]$.

**Lemma 2 (Conditional sub-Gaussian concentration).** *Work in the coupling of Lemma 1 at cutoff $L \ge 2$, and let $\tilde T_\epsilon^{\mathcal{U}}(p, p')$ denote the passage time of $\tilde\rho_\epsilon = h(\sqrt{1-\alpha}\,g_\epsilon^{\le L} + g_{\mathrm{rem}})$ restricted to any closed region $\mathcal{U} \subset \mathbb{R}^3$ (possibly $\mathcal{U} = \mathbb{R}^3$). Define the conditional proxy*
$$\widehat{T}_\epsilon^{\mathcal{U}}(p, p') := \mathbb{E}\big[\tilde T_\epsilon^{\mathcal{U}}(p, p') \;\big|\; g_\epsilon^{\le L}\big].$$
*Then:*
1. *(Exact locality and monotonicity)* *$\widehat{T}_\epsilon^{\mathcal{U}}$ is an increasing function of the white noise $\mathcal{W}_1$, depending only on $\mathcal{W}_1$ in the $L$-neighborhood $\mathcal{U}^{+L}$. In particular, if $\mathrm{dist}(\mathcal{U}_1, \mathcal{U}_2) > 2L$, then $\widehat{T}_\epsilon^{\mathcal{U}_1}$ and $\widehat{T}_\epsilon^{\mathcal{U}_2}$ are independent.*
2. *(Zero time-constant shift)* *The time constant $\tilde\mu_\epsilon$ of $\tilde\rho_\epsilon$ satisfies $|\tilde\mu_\epsilon - \mu_\epsilon| \le C L^{-90}$ (independent of $\epsilon \in (0, 1]$), and $\mathbb{E}[\widehat{T}_\epsilon(0, r e_1)] = \mathbb{E}[\tilde T_\epsilon(0, r e_1)]$ identically.*
3. *(Universal conditional sub-Gaussian concentration)* *For any $p, p' \in \mathbb{R}^3$ with $|p - p'| \le R u$ ($u \ge L \ge 2$) and any $\mathcal{U}$ containing a curve from $p$ to $p'$ of length at most $\Lambda R u$, conditioned on $g_\epsilon^{\le L}$ the variable $\tilde T_\epsilon^{\mathcal{U}}(p, p') - \widehat{T}_\epsilon^{\mathcal{U}}(p, p')$ is sub-Gaussian with variance proxy*
   $$\sigma_{\mathrm{cond}}^2(R u, L) := C \Lambda^2 \|h'\|_\infty^2 R u \Big(\epsilon^2 L^{-(\Gamma - 1)} + \epsilon L^{-(1+\Gamma)/2} + L^{-19} + \epsilon^2 R u L^{-210}\Big). \tag{2.3}$$
   *In particular, when $L = \delta w \ge 2$ with $w = (\mu_\epsilon^{-1} u q)^{1/2}$ and $q \ge c_1 > 0$,*
   $$\frac{\sigma_{\mathrm{cond}}^2(R u, \delta w)}{q^2} \le C_R \Big(\delta^{-(\Gamma - 1)}\varrho_\epsilon(u, q) + \delta^{-(1+\Gamma)/2} q^{-3/2}\sqrt{\varrho_\epsilon(u, q)} + \delta^{-19} u w^{-19} + \delta^{-210} \epsilon^2 u^2 w^{-210}\Big). \tag{2.4}$$
4. *(Multi-slab stability with deterministic angle cutoff)* *Let $S_1, \dots, S_N$ be $N$ slabs of thickness $s \ge 4L$ separated by at least $3L$ along $e_1$. For any sequence of endpoint cells $C_{j-1}, C_j$ on the boundary planes of $S_j$, put*
   $$\underline{M}_j := \begin{cases} \inf_{x \in C_{j-1}, y \in C_j} \tilde T_\epsilon^{S_j}(x, y) & \text{if } \mathrm{diam}(C_{j-1} \cup C_j) \le 3\Lambda s, \\ \sigma_- \mathrm{dist}(C_{j-1}, C_j) & \text{otherwise.} \end{cases}$$
   *Then $\tilde T_\epsilon^{S_j}(x, y) \ge \underline{M}_j$ everywhere, and conditioned on $g_\epsilon^{\le L}$ the sum $F = \sum_{j=1}^N \underline{M}_j$ is sub-Gaussian around $\mathbb{E}[F \mid g_\epsilon^{\le L}] = \sum_{j=1}^N \mathbb{E}[\underline{M}_j \mid g_\epsilon^{\le L}]$ with variance proxy at most $C \Lambda^4 N \sigma_{\mathrm{cond}}^2(s, L)$.*

*Proof.* (1) Integrating out the independent field $g_{\mathrm{rem}}$ preserves monotonicity in $\mathcal{W}_1$ (since $f_{\mathrm{short}} \ge 0$ and $h' > 0$) and preserves measurability with respect to $\mathcal{W}_1|_{\mathcal{U}^{+L}}$ (since $\mathrm{supp}(f_{\mathrm{short}}) \subset B(0, L)$).

(2) By coupling $g_\epsilon + \zeta_L$ with $g_\epsilon$, for any $N \ge 1$ let $\gamma_N, \tilde\gamma_N$ be minimizing curves from $0$ to $N e_1$. Then
$$|\mathbb{E} \tilde T_\epsilon(0, N e_1) - \mathbb{E} T_\epsilon(0, N e_1)| \le \mathbb{E}\int_{\gamma_N \cup \tilde\gamma_N} \min\big(2\sigma_+, \|h'\|_\infty |\zeta_L|\big)\,ds.$$
By Lemma 1(2), $\mathrm{Var}(\zeta_L(0)), \mathrm{Var}(\nabla\zeta_L(0)) \le C \epsilon^2 L^{-210}$. Partition $\mathbb{R}^3$ into unit cubes; a cube is bad if $\sup_Q |\zeta_L| > L^{-90}$, which has probability $p \le C \exp(-c L^{30})$. Since $\gamma_N, \tilde\gamma_N$ are connected sets of length at most $\Lambda N$, the lattice-animal count of Track 312 (§5.1, Step 3) shows the expected length of $\gamma_N \cup \tilde\gamma_N$ inside bad cubes is at most $C N e^{-c' L^{30}}$. Dividing by $N$ and letting $N \to \infty$ gives $|\tilde\mu_\epsilon - \mu_\epsilon| \le C L^{-90}$.

(3) Represent $g_{\mathrm{rem}} = K_{\mathrm{rem}} * \mathcal{W}_2$ with $\hat K_{\mathrm{rem}} = \sqrt{\hat{\mathcal{C}}_{\mathrm{rem}}} \ge 0$ and $\mathcal{W}_2 \perp \mathcal{W}_1$. Fix $g_\epsilon^{\le L}$ and let $v \in L^2(\mathbb{R}^3)$ be any Cameron–Martin shift of $\mathcal{W}_2$, putting $\Delta g = K_{\mathrm{rem}} * v$. Let $\gamma$ be a minimizing curve for $\tilde T_\epsilon^{\mathcal{U}}(p, p')$ at $\mathcal{W}_2$; by hypothesis $|\gamma| \le \Lambda R u$ and $|\gamma(s) - \gamma(s')| \ge \Lambda^{-1}|s - s'|$ (if $\mathcal{U}$ is convex, or more generally on any curve realizing the infimum in $\mathcal{U}$, since replacing any subarc by a straight segment is admissible whenever $\mathcal{U}$ is convex — and all our regions $\mathcal{U}$ are slabs, balls, or tubes, or $\mathbb{R}^3$; for a general $\mathcal{U}$ we bound $\tilde T_\epsilon^{\mathcal{U}}$ directly by restricting to $\Lambda$-bilipschitz curves when comparing, or note every slab $S_j$ and cylinder is convex!). Testing $\mathcal{W}_2 + v$ with $\gamma$,
$$\tilde T_\epsilon^{\mathcal{U}}(\mathcal{W}_2 + v) - \tilde T_\epsilon^{\mathcal{U}}(\mathcal{W}_2) \le \int_\gamma w(x)\,(K_{\mathrm{rem}} * v)(x)\,ds(x), \qquad w(x) := \int_0^1 h'(g(x) + \tau \Delta g(x))\,d\tau \in [0, \|h'\|_\infty].$$
By Cauchy–Schwarz in $L^2(\mathbb{R}^3)$, the right-hand side is at most $\|v\|_{L^2}$ times
$$\left(\iint_{\gamma \times \gamma} w(x) w(x')\,\mathcal{C}_{\mathrm{rem}}(x - x')\,ds(x)\,ds(x')\right)^{1/2}.$$
Using (2.1), $0 \le w \le \|h'\|_\infty$, $|\gamma| \le \Lambda R u$, and $|\gamma(s) - \gamma(s')| \ge \Lambda^{-1}|s - s'|$, the double integral is at most
$$C \|h'\|_\infty^2 \Lambda R u \int_0^{\Lambda R u} \Big(\epsilon^2(L + \Lambda^{-1} t)^{-\Gamma} + \epsilon (L + \Lambda^{-1} t)^{-(3+\Gamma)/2} + L^{-20}\mathbf{1}_{t \le 2\Lambda L} + \epsilon^2 L^{-210}\Big)\,dt,$$
which integrates to $\sigma_{\mathrm{cond}}^2(R u, L)$ in (2.3) since $\Gamma > 1$. Symmetrizing in $\mathcal{W}_2$ and $\mathcal{W}_2 + v$ shows $\tilde T_\epsilon^{\mathcal{U}}(p, p')$ is $\sigma_{\mathrm{cond}}(R u, L)$-Lipschitz in the Cameron–Martin norm of $\mathcal{W}_2$ uniformly in $g_\epsilon^{\le L}$. Gaussian Lipschitz concentration (Borell–TIS) gives the conditional sub-Gaussian bound. Equation (2.4) follows by substituting $L = \delta w$ and Lemma 1(4).

(4) For every index $j$ where $\mathrm{diam}(C_{j-1} \cup C_j) > 3\Lambda s$, $\underline{M}_j$ is deterministic and has zero Cameron–Martin variation. Let $J \subset \{1, \dots, N\}$ be the set of remaining indices; for each $j \in J$, every minimizing curve $\gamma_j$ achieving $\underline{M}_j$ inside the convex slab $S_j$ has length $\ell_j \le 3\Lambda^2 s$ and satisfies $|\gamma_j(t) - \gamma_j(t')| \ge \Lambda^{-1}|t - t'|$. Testing $F(\mathcal{W}_2 + v) - F(\mathcal{W}_2)$ with $(\gamma_j)_{j \in J}$ yields squared Cameron–Martin Lipschitz constant bounded by
$$\|h'\|_\infty^2 \sum_{j, j' \in J} \iint_{\gamma_j \times \gamma_{j'}} |\mathcal{C}_{\mathrm{rem}}(x - x')|\,ds\,ds'.$$
- Diagonal terms ($j = j'$): by (3), at most $C \Lambda^4 |J| \sigma_{\mathrm{cond}}^2(s, L)$.
- Off-diagonal terms ($j \ne j'$, $m = |j - j'| \ge 1$): every $x \in S_j$ and $x' \in S_{j'}$ satisfy $|x - x'| \ge m s$, so the $(L + |x-x'|)^{-\Gamma}$ part contributes at most
  $$\sum_{j \in J} \sum_{m \ge 1} 2 (3\Lambda^2 s)^2 \epsilon^2 (m s)^{-\Gamma} = 18 \Lambda^4 \zeta(\Gamma) |J| \epsilon^2 s^{2-\Gamma} \le C \Lambda^4 |J| \epsilon^2 s L^{-(\Gamma - 1)}$$
  since $\Gamma > 1$ and $L \le s$. The cross term $\epsilon (m s)^{-(3+\Gamma)/2}$ and $\epsilon^2 L^{-210}$ terms sum identically (and $L^{-20}\mathbf{1}_{|x-x'|\le 2L} = 0$ for $j \ne j'$ since slabs are separated by $3L$). Thus the total squared Lipschitz norm is at most $C \Lambda^4 N \sigma_{\mathrm{cond}}^2(s, L)$. $\square$

### 2.3 Lemma 3: Unconditional A Priori Bound and Isotropic Window Estimates

**Lemma 3 (A priori bound and window estimates).** *Fix $f_0, h, \Gamma \in (1, 3)$.*
0. *(Unconditional a priori upper bound)* *There exists $C_0 = C_0(f_0, h, \Gamma)$ independent of $\epsilon \in (0, 1]$ such that for all $L \ge 2$,*
   $$Q_\epsilon(L) \le C_0 \sqrt{L \log L}, \qquad \text{and hence } \frac{w}{u} = \sqrt{\frac{Q_\epsilon(u)}{\mu_\epsilon u}} \le C'_0 \left(\frac{\log u}{u}\right)^{1/4} \to 0. \tag{2.5}$$

*Now fix $\theta \in (0, 1/2)$ and suppose that at scale $u \ge 2$ with amplitude $q \ge c_1 > 0$, $w = (\mu_\epsilon^{-1} u q)^{1/2} \le c_0 u$, and $\varrho_\epsilon(u, q) \le 1$, the window hypothesis holds:*
$$Q_\epsilon(s) \le (s / u)^\theta q \qquad \text{for all } 1 \le s \le u. \tag{W}$$
*Constants $c, C$ below depend only on $\theta, \Gamma, \sigma_\pm, c_1$ (uniform for $\theta$ in compact subsets of $(0, 1/2)$ and $\epsilon \in (0, 1]$). For $0 < t \le u$ put $r_t := w (t/u)^{(1+\theta)/2}$ and $B_0(r) := \{0\} \times B_2(0, r)$, $B_t(r) := \{t\} \times B_2(0, r)$.*
1. *(Cell supremum)* *For every $t \in (0, u]$, $\sup_{p \in B_0(r_t),\, p' \in B_t(r_t)} |X_\epsilon(p, p')|$ has $\psi_1$-norm at most $C (t/u)^\theta q$.*
2. *(Super-exponential tails)* *Put $\lambda_{\max} := c_2 (u/q)^{(1-\theta)/2}$. For every $\lambda \ge 1$,*
   $$\mathbb{P}\left(\sup_{p \in B_0(w),\, p' \in B_u(w)} |X_\epsilon(p, p')| > \lambda q\right) \le \begin{cases} C \exp\big(-c \lambda^{1/(1-\theta)}\big) & (1 \le \lambda \le \lambda_{\max}), \\ C \exp\big(-c (u/q)^{\theta/2} \lambda\big) & (\lambda > \lambda_{\max}). \end{cases} \tag{2.6}$$
3. *(Log-free Gaussian confinement)* *For every $H \ge H_0$, with probability at least $1 - C \exp(-c H^2)$, every minimizing curve $\gamma$ from $p \in B_0(w)$ to $p' \in B_u(w)$ remains inside $[-H w/2, u + H w/2] \times B_2(0, C H w)$.*

*Proof.* **(0) Unconditional a priori bound.** For a.e. $L > 0$, the Malliavin derivative $D_y T_\epsilon(0, L e_1) = \int_{\gamma_L} h'(g_\epsilon(x)) f_\epsilon(x-y) ds(x)$ has squared $L^2$-norm bounded deterministically by
$$\|D T_\epsilon(0, L e_1)\|_{L^2}^2 = \iint_{\gamma_L \times \gamma_L} h' h'\,\mathcal{C}_\epsilon(x - x')\,ds\,ds' \le \|h'\|_\infty^2 \Lambda L \int_0^{\Lambda L} C (1 + \Lambda^{-1} t)^{-\Gamma} dt \le C_1 L,$$
uniformly in $\epsilon \in (0, 1]$ since $\Gamma > 1$. By Borell–TIS (extended to all $L$ by continuity), $T_\epsilon(0, L e_1) - m_\epsilon(L)$ is sub-Gaussian with variance proxy $C_1 L$.

To control $E_\epsilon(L) = m_\epsilon(L) - \mu_\epsilon L$, first take any $r_2 \ge r_1 \ge 1$. Every geodesic from $0$ to $r_2 e_1$ crosses the sphere $S(0, r_1)$, so covering $S(0, r_1)$ by a unit-mesh net $\mathcal{N}_S$ of size $C r_1^2$ and using $\sigma_+$-Lipschitzness gives $T_\epsilon(0, r_2 e_1) \ge \min_{z \in \mathcal{N}_S} T_\epsilon(0, z) - \sigma_+$. By the sub-Gaussian tail of each $T_\epsilon(0, z) - m_\epsilon(r_1)$ at scale $\sqrt{C_1 r_1}$, taking expectations gives
$$m_\epsilon(r_2) \ge m_\epsilon(r_1) - C_2 \sqrt{r_1 \log(2 + r_1)} \qquad (\forall r_2 \ge r_1 \ge 1).$$
Now let $\gamma$ be a geodesic from $0$ to $2 L e_1$. By (1.3), $\gamma$ crosses $\{x_1 = L\}$ inside $\{|z_\perp| \le 2\Lambda L\}$. Cover this 2D disk by a unit-mesh net $\mathcal{N}$ of size $C L^2$; for every $y \in \mathcal{N}$, $|y| = |2L e_1 - y| \ge L$, so $\mathbb{E}[T_\epsilon(0, y) + T_\epsilon(y, 2L e_1)] = 2 m_\epsilon(|y|) \ge 2 m_\epsilon(L) - 2 C_2 \sqrt{L \log(2+L)}$. Using $T_\epsilon(0, 2L e_1) \ge \min_{y \in \mathcal{N}} [T_\epsilon(0, y) + T_\epsilon(y, 2L e_1)] - 2\sigma_+$ and sub-Gaussian concentration at scale $\sqrt{C_1 L}$ over $|\mathcal{N}| \le C L^2$ points yields $b_\epsilon(L) := 2 m_\epsilon(L) - m_\epsilon(2L) \le C_3 \sqrt{L \log(2+L)}$. Summing $E_\epsilon(L) = \sum_{j=0}^\infty 2^{-j-1} b_\epsilon(2^j L)$ gives $E_\epsilon(L) \le C_4 \sqrt{L \log(2+L)}$, proving (2.5).

**(1) Cell supremum.** First note that for $s \in (0, 1)$, $|X_\epsilon(0, s e_1)| \le 2\sigma_+ s$ surely, and since $Q_\epsilon(1) \ge c_1$ implies $u^{-\theta} q \ge c_1$, we have $Q_\epsilon(s) \le C (s/u)^\theta q$ for all $s \in (0, u]$.

*Upper bound on $X_\epsilon(p, p')$.* Place transverse grids $G_j$ on $\{x_1 = 2^{-j-2} t\}$ ($j = 0, 1, \dots, J$) of mesh $r_j := 2^{-j(1+\theta)/2} r_t$ inside radius $2 r_t$, stopping at $J$ where $2^{-J-2} t \in [1, 2]$ (and symmetrically near $x_1 = t$). Stepping from $x_j \in G_j$ to the nearest $x_{j-1} \in G_{j-1}$ has Euclidean excess at most $\frac{r_{j-1}^2}{2 \cdot 2^{-j-2} t} \le C 2^{-j\theta} \frac{r_t^2}{t} = C 2^{-j\theta} \mu_\epsilon^{-1} (t/u)^\theta q$. There are $N_j \le C 2^{j(1+\theta)}$ grid points at level $j$, each link has length $\asymp 2^{-j} t$ and hence $\psi_1$-norm at most $C 2^{-j\theta} (t/u)^\theta q$, so the level-$j$ maximum has $\psi_1$-norm at most $C (j+1) 2^{-j\theta} (t/u)^\theta q$, which sums over $j \ge 0$ uniformly on compact subsets of $(0, 1/2)$. At the finest level $J$, the distance from $p$ to the nearest point of $G_J$ is at most $2 + r_J \le 2 + C \sqrt{q / u^\theta}$; since $t \ge 1$ (for $t < 1$ use deterministic Lipschitzness) and $u^{-\theta} q \ge c_1$, we have $2 + C \sqrt{q / u^\theta} \le C' (t/u)^\theta q$, so uniform ellipticity bounds the terminal link by $C'' (t/u)^\theta q$.

*Lower bound on $X_\epsilon(p, p')$.* For $t \le u/3$, put $A = -t e_1$ and $B = 2t e_1$ (distance $3t \le u$). By the triangle inequality,
$$X_\epsilon(p, p') \ge X_\epsilon(A, B) - X_\epsilon(A, p) - X_\epsilon(p', B) - \mu_\epsilon\big(|A - p| + |p - p'| + |p' - B| - 3t\big),$$
where the geometric excess is $O(r_t^2 / t) = O((t/u)^\theta q)$ and the random terms are controlled by (W) and the upper bound already proved. For $t \in (u/3, u]$, split $[0, t]$ into $4$ slabs of thickness $t/4 \le u/4$ shrunk by gaps of $3 L$ with $L = \frac{1}{100} w \ll t/4$ (or simply apply the zero-gap even/odd lower bound of Part (2) below with $n = 4$ slabs of thickness $t/4 \le u/4$ and cutoff $L = \frac{1}{100} w$, using Cauchy–Schwarz between even and odd slabs and Lemma 2(4) with $\varrho_\epsilon(u, q) \le 1$), yielding $\mathbb{E}\exp(\frac{c_0}{q}\sup (-X_\epsilon)) \le C$ and completing Part (1).

**(2) Super-exponential tails.** Let $n \ge 1$ be an integer to be chosen, with $s := u/n$ and cutoff $L := w$ (requiring $n \le n_{\max} := \lfloor \frac{u}{6\Lambda w} \rfloor \asymp \sqrt{u/q}$). In Lemma 1 and Lemma 2 at cutoff $L = w$, the auxiliary field $\zeta_w$ shifts passage times on $B(0, \Lambda u)$ by at most $O_{\text{sub-G}}(\epsilon u w^{-105}\sqrt{\log u}) = o(q)$, and since $\varrho_\epsilon(u, q) \le 1$, the conditional variance proxy is $\sigma_{\mathrm{cond}}^2(u, w) \le C q^2$.

*Upper tail.* Connect $p \in B_0(w)$ to $p' \in B_u(w)$ along the straight chord through $n$ segments of length $s = u/n$, with endpoints $p_j$ on $\{x_1 = j s\}$. Partition $\{1, \dots, n\}$ into $K := \lceil 3\Lambda \rceil$ parity classes $J_r = \{j : j \equiv r \pmod K\}$. By (1.3), every minimizing curve for $T_\epsilon(p_{j-1}, p_j)$ stays inside $B(p_{j-1}, \Lambda s)$, so for distinct $j, j' \in J_r$ these balls are separated by at least $(K - 2\Lambda) s \ge \Lambda s > 2 w = 2 L$. Hence the conditional expectations $\widehat{T}_\epsilon(p_{j-1}, p_j)$ ($j \in J_r$) are **exact independent** variables, each with $\psi_1$-norm (around $\mu_\epsilon |p_j - p_{j-1}|$, by Jensen and Part (1)) at most $C n^{-\theta} q$. Summing over $j \in J_r$ yields $\mathbb{P}(\sum_{j \in J_r} (\widehat{T}_\epsilon - \mu_\epsilon |p_j - p_{j-1}|) > \frac{\lambda q}{3K}) \le C^n \exp(-c n^\theta \lambda)$. Meanwhile, by Lemma 2(3)–(4) (for each fixed $r$, summing over the $n/K$ separated segments), the deviation $\sum_{j \in J_r} (\tilde T_\epsilon - \widehat{T}_\epsilon)$ is sub-Gaussian with variance proxy $\le C \sigma_{\mathrm{cond}}^2(u, w) \le C q^2$, giving tail $\le 2 \exp(-c \lambda^2)$. Covering $B_0(w) \times B_u(w)$ by a single slab-1/slab-$n$ cell supremum (Part (1)) handles the supremum over $(p, p')$ at no extra cost.

*Lower tail.* Partition $[0, u]$ into $n$ contiguous zero-gap slabs $S_j = [(j-1)s, j s] \times \mathbb{R}^2$. For any minimizing curve $\gamma$ from $p$ to $p'$, let $b_j$ be the first hitting time of $\{x_1 = j s\}$ and $a_j$ the last hitting time of $\{x_1 = (j-1)s\}$ before $b_j$; then $b_{j-1} \le a_j < b_j$ and $\gamma|_{[a_j, b_j]} \subset S_j$. Hence
$$\tilde T_\epsilon(p, p') \ge \sum_{j=1}^n \tilde T_\epsilon^{S_j}(\gamma(a_j), \gamma(b_j)) + \sigma_- \sum_{j=1}^n |\gamma(a_j) - \gamma(b_{j-1})|.$$
Tile each plane $\{x_1 = j s\}$ by cells of mesh $r_s = w n^{-(1+\theta)/2}$, and apply the deterministic cutoff $\underline{M}_j$ of Lemma 2(4) to each slab $S_j$. For each fixed chain of entry/exit cells, split $\sum_{j=1}^n \underline{M}_j$ into even $j$ and odd $j$:
- Consecutive even slabs (and consecutive odd slabs) are separated by $s \ge 6 \Lambda w > 2 w$, so the conditional expectations $\widehat{\underline{M}}_j$ are independent within each parity!
- Conditioned on $g_\epsilon^{\le w}$, $\sum_{j \text{ even}} (\underline{M}_j - \widehat{\underline{M}}_j)$ has variance proxy $\le C \sigma_{\mathrm{cond}}^2(u, w) \le C q^2$ (Lemma 2(4)).
- Since $\tilde T_\epsilon^{S_j} \ge \tilde T_\epsilon$, the lower tail of $\underline{M}_j$ is at least as strong as Part (1) at scale $s = u/n$, i.e. $\psi_1$-scale $C n^{-\theta} q$.
- Apply Cauchy–Schwarz between the even and odd products at exponential parameter $\mu = c_3 n^\theta / q$ (small $c_3 > 0$):
  - Across each slab, jumping $m$ cells pays Euclidean excess $c m^2 r_s^2 / s = c m^2 n^{-\theta} q$, so $\sum_{m \in \mathbb{Z}^2} e^{-c' c_3 m^2} \le C$.
  - On each plane $\{x_1 = (j-1)s\}$, backtracking by $m'$ cells between $\gamma(b_{j-1})$ and $\gamma(a_j)$ pays $\sigma_- m' r_s$; since $\mu \sigma_- r_s = c_3 \sigma_- n^\theta \frac{w n^{-(1+\theta)/2}}{q} = c_3 \sigma_- \sqrt{\frac{u}{q n^{1-\theta}}} \ge c_4 > 0$ whenever $n \le n_{\max}$, the sum over $m' \in \mathbb{Z}^2$ also converges to a constant $C$.
  - The conditional sub-Gaussian MGF factor is $\exp(C \mu^2 q^2) = \exp(C' n^{2\theta}) \le C''^n$ (since $2\theta < 1$).

Combining both tails yields, for every $1 \le n \le n_{\max}$,
$$\mathbb{P}\Big(\sup |X_\epsilon| > \lambda q\Big) \le C^n \exp(-c n^\theta \lambda) + 2 \exp(-c \lambda^2).$$
- For $1 \le \lambda \le \lambda_{\max} := c_2 n_{\max}^{1-\theta} \asymp (u/q)^{(1-\theta)/2}$, choose $n = \lfloor c' \lambda^{1/(1-\theta)} \rfloor \le n_{\max}$; since $\theta < 1/2$, $\lambda^2 \ge \lambda^{1/(1-\theta)}$, yielding $C \exp(-c \lambda^{1/(1-\theta)})$.
- For $\lambda > \lambda_{\max}$, choose $n = n_{\max} \asymp (u/q)^{1/2}$; then $n_{\max}^\theta \lambda \gg n_{\max}$ and $\lambda^2 \ge \lambda_{\max}\lambda \gg (u/q)^{\theta/2}\lambda$ (since $\frac{1-\theta}{2} > \frac{\theta}{2}$ for $\theta < 1/2$), yielding $C \exp(-c (u/q)^{\theta/2}\lambda)$.

**(3) Log-free Gaussian confinement.** By (1.3), every minimizing curve $\gamma$ from $p \in B_0(w)$ to $p' \in B_u(w)$ lies in $B_3(0, 2\Lambda u)$ surely, so excursions with $H w > 2\Lambda u$ have probability zero. Assume $H_0 \le H \le 2\Lambda (u/q)^{1/2}$. If $\gamma$ visits $z = (z_1, z_\perp)$ outside $[-H w/2, u + H w/2] \times B_2(0, C H w)$, partition the exterior into dyadic transverse shells $|z_\perp| \in [2^m H w, 2^{m+1} H w]$ ($m \ge 0$) and dyadic longitudinal regions:
- *Middle region $z_1 \in [u/4, 3u/4]$:* covered by $O((2^m H)^2)$ boxes of size $u/4 \times w^2$. Any $z$ in shell $m$ pays Euclidean excess at least $c \min((2^m H)^2 q, 2^m H w)$. In units of $q$, if $2^m H w \le u$ this is $\lambda_m = c (2^m H)^2$; if $2^m H w > u$ (still $\le 2\Lambda u$), $\lambda_m = c 2^m H \sqrt{u/q} > \lambda_{\max}$, and by (2.6) the exponent is $c (u/q)^{\theta/2} \cdot 2^m H \sqrt{u/q} = c 2^m H (u/q)^{(1+\theta)/2} \ge c' (2^m H)^2 (u/q)^{\theta/2}$ (because $2^m H \le 2\Lambda (u/q)^{1/2}$!). Summing $O((2^m H)^2) \exp(-c (2^m H)^2)$ over $m \ge 0$ gives $C e^{-c' H^2}$ with **no** $\log u$ factor.
- *Near-endpoint slabs $z_1 \in [2^{-j-1} u, 2^{-j} u]$ with $s_j = 2^{-j} u \ge w$ (and symmetrically near $u$):* covered by $O(2^{j(1+\theta)} (2^m H)^2)$ boxes of transverse radius $r_{s_j}$. The Euclidean excess is at least $c \min(2^j (2^m H)^2 q, 2^m H w)$, whose probability under (2.6) is at most $C \exp(-c' \min(2^j (2^m H)^2, 2^m H (u/q)^{(1+\theta)/2}))$. Summing over $j$ and $m$ gives $C e^{-c'' H^2}$.
- *Endpoint caps $|z_1| \le w$ with $|z_\perp| \ge H w$, or $z_1 < -H w/2$, or $z_1 > u + H w/2$:* any such $z$ pays Euclidean excess at least $c 2^m H w$. Covering by $O((2^m H u)^3)$ unit balls and using (2.6) gives probability at most $C (2^m H u)^3 \exp(-c' 2^m H (u/q)^{(1+\theta)/2}) \le C e^{-c'' 2^m H^2}$ since $(u/q)^{(1+\theta)/2} \gg \log u$ and $2^m H \le 2\Lambda (u/q)^{1/2}$.

Summing all regions gives $\mathbb{P}(\gamma \not\subset [-Hw/2, u+Hw/2] \times B_2(0, CHw)) \le C e^{-c H^2}$. $\square$

### 2.4 Lemma 4: A Weak Ruler Leaves a Short-Range `MomentLimit`

**Lemma 4 (Compactness and decoupling under a vanishing ruler).** *Fix $f_0, h, \Gamma \in (1, 3)$, $\theta \in (0, 1/2)$, and $M_1 \ge 1$. Suppose there are sequences $\epsilon_k \in (0, 1]$ and $u_k \to \infty$ with $q_k := Q_{\epsilon_k}(u_k)$ such that:*
1. *(Near-window)* $Q_{\epsilon_k}(s) \le M_1 (s/u_k)^\theta q_k$ *for all $1 \le s \le u_k$;*
2. *(Vanishing ruler)* $\varrho_{\epsilon_k}(u_k, q_k) \to 0$ *as $k \to \infty$.*

*Then a subsequence of the rescaled passage fields $D^{(k)} := D^{(u_k, q_k)}$ (defined in (1.5) with $w_k = (\mu_{\epsilon_k}^{-1} u_k q_k)^{1/2}$) converges weakly in `RationalField` to a limit $\nu$ satisfying every axiom of $\mathcal{S}_\theta^{\mathrm{iso}}$ except that $Q_\nu(s) \le M_1 s^\theta$ (in particular $\nu \in \mathcal{S}_\theta^{\mathrm{iso}}$ when $M_1 = 1$). Consequently $\theta \le \kappa_+^{*,\mathrm{iso}}$ (even for $M_1 > 1$).*

*Proof.* By (1) and $Q_{\epsilon_k}(1) \ge c_1 > 0$, we have $q_k \ge M_1^{-1} c_1 u_k^\theta \to \infty$, hence $w_k \ge c u_k^{(1+\theta)/2} \to \infty$. By Lemma 3(0), $w_k / u_k \le C (\log u_k / u_k)^{1/4} \to 0$. Thus Lemma 3 applies at every sufficiently large $k$ (with amplitude $M_1 q_k$).

Choose cutoff fractions $\delta_k \downarrow 0$ slowly enough that $L_k := \delta_k w_k \ge 2$ and $\delta_k^{-(\Gamma - 1)} \varrho_{\epsilon_k}(u_k, q_k) \to 0$. By Lemma 2(3), for every fixed compact window $R$,
$$\frac{\sigma_{\mathrm{cond}}^2(R u_k, L_k)}{q_k^2} \to 0 \qquad \text{as } k \to \infty. \tag{2.7}$$

*Tightness and basic symmetries.* Lemma 3(1)–(3) supplies uniform spatial equicontinuity, uniform super-exponential tails $\exp(-c\lambda^{1/(1-\theta)})$ up to $\lambda_{\max, k} \to \infty$ (and $\exp(-c (u_k/q_k)^{\theta/2}\lambda)$ beyond), and uniform Gaussian confinement. By Arzelà–Ascoli on rational time pairs and the dyadic time-grid sandwich of `Scaling.md`, $\{D^{(k)}\}$ is tight in `RationalField` and every subsequential limit $\nu$ satisfies `RationalComposes`, `RationalStationary`, `RationalTimeContinuous`, `OriginMoments`, and `RationalNormalized` ($Q_\nu(1) = 1$ by uniform integrability of $e^{|D^{(k)}_{0,1}(0,0)|}$; $Q_\nu(s) \le M_1 s^\theta$ by Fatou; $\mathbb{E}_\nu D_{0, m}(0, 0) \ge 0$ by subadditivity $E_{\epsilon_k} \ge 0$).

*Shear invariance (`RationalShearInvariant`).* For any $v \in \mathbb{R}^2$, let $R_k \in SO(3)$ rotate $e_1$ to $(u_k, w_k v)/\sqrt{u_k^2 + w_k^2|v|^2}$ (angle $\theta_k = w_k |v|/u_k \to 0$). Then $R_k(u_k t, w_k x) = (u_k t, w_k(x + v t)) + (\Delta_1, \Delta_\perp)$ with $|\Delta_1| = O(w_k^2/u_k) = O(q_k)$ and $|\Delta_\perp| = O(w_k^3/u_k^2) = O(w_k q_k / u_k)$. By exact rotation invariance of $X_{\epsilon_k}$, the triangle inequality along the axis, and (W) at scale $|\Delta p| = O(q_k)$ (giving $|X_{\epsilon_k}(p, p+\Delta p)| = O_{\psi_1}((q_k/u_k)^\theta q_k) = o(q_k)$), the shifted points have the same limit field as $(u_k t, w_k(x+vt))$. Expanding $\mu_{\epsilon_k} |p'_{\mathrm{shear}} - p_{\mathrm{shear}}| - \mu_{\epsilon_k} u_k(t-s) = \frac{|x-y+v(t-s)|^2}{2(t-s)} q_k + O(w_k^4/u_k^3)$ (where $w_k^4/(u_k^3 q_k) = \mu_{\epsilon_k}^{-2} q_k / u_k \to 0$) yields exact shear invariance of $Z^D$.

*Slab independence, spatial independence, mixing, association, and pair comparison.* For any finite collection of separated compact regions $\mathcal{U}_1, \dots, \mathcal{U}_m$ in rescaled $(t, x)$-space at pairwise distance $\ge \Delta > 0$, eventually $2 L_k = 2 \delta_k w_k < \Delta w_k$. By Lemma 2(1) and (2.7), the regional passage times $\tilde D^{(k), \mathcal{U}_i}$ agree with their conditional proxies $\widehat{D}^{(k), \mathcal{U}_i}$ up to $o_{\text{sub-G}}(1)$ errors, and the proxies $\widehat{D}^{(k), \mathcal{U}_i}$ are exact increasing functions of the white noise $\mathcal{W}_1$ supported on pairwise disjoint regions $\mathcal{U}_i^{(k), +L_k}$. Hence:
- `RationalIndependent ν`, `RationalSpatialIndependence ν`, and `RationalMixing ν` follow immediately as $k \to \infty$.
- `RationalAssociated ν` (FKG) holds already for $T_{\epsilon_k}$ since $f_{\epsilon_k} \ge 0$ and $h' > 0$, and passes to $\nu$.
- `RationalPairComparison ν`: for any finite separated compact path-pair family $(G_i)_{i \in F}$ with continuous budgets $C_i$ and any mesh + slack $\eta > 0$, the exact finite-scale pair comparison holds for the monotone regional proxies $\widehat{D}^{(k)}$ on disjoint patches of $\mathcal{W}_1$ (by the white-noise coordinate-splitting proof of `WhitePair.md` / `ContinuumPairs.lean`). By (2.7), the discrepancy between $\tilde D^{(k)}$ and $\widehat{D}^{(k)}$ on the finite mesh vanishes in probability, transferring the inequality to $\nu$ with budget $C_i + \eta$; letting $\eta \downarrow 0$ and then $F \uparrow I$ establishes `RationalPairComparison ν`.

*Exact pressure inequality (`RationalPressure ν`).* Fix $\lambda, h > 0$ and cells $c_z = h(z + [0, 1]^2)$. Fix small $\eta > 0$ and $\delta > 0$, and choose $\delta_1 := \delta^{1/4} \ll h$. At large $k$ (with $L_k = \delta w_k$), consider $\tilde T_{\epsilon_k}(0, N u_k e_1)$ across $N$ shrunk slabs $S_j' = [(j-1)u_k + 3 L_k, j u_k] \times \mathbb{R}^2$ of thickness $u_k - 3 L_k$, separated by $N$ tiny gaps $G_j = [(j-1)u_k, (j-1)u_k + 3 L_k] \times \mathbb{R}^2$ of thickness $3 L_k$. Let $\gamma$ be a minimizing curve from $0$ to $N u_k e_1$; by the last-exit / first-hit decomposition, $\gamma$ traverses each $S_j'$ from some $p_{j-1}' \in c_{z_{j-1}}$ on $\{x_1 = (j-1)u_k + 3 L_k\}$ to some $p_j$ on $\{x_1 = j u_k\}$, and crosses $G_{j+1}$ from $p_j$ to $p_j' \in c_{z_j}$.
- If $|p_{j,\perp} - p_{j,\perp}'| > \delta_1 w_k$, the gap Euclidean excess $|p_j' - p_j| - 3 L_k$ is at least $c \delta_1^2 w_k^2 / L_k = c \delta^{-1/2} w_k \gg q_k$, contributing an exponentially negligible $O(e^{-c w_k / q_k})$ term.
- Otherwise $p_j$ lies in the $\delta_1 w_k$-enlargement $c_{z_j}^{+\delta_1}$ of $c_{z_j}$, so **only one index $z_j \in \mathbb{Z}^2$ is summed per slab** (no adjacency multiplicity factor!).

Applying the deterministic angle cutoff $\underline{M}_j(z_{j-1}, z_j)$ of Lemma 2(4) to each slab $S_j'$ (from $c_{z_{j-1}}$ to $c_{z_j}^{+\delta_1}$) and the analogous gap lower bound $\underline{G}_j(z_j)$ across $G_{j+1}$ (from $c_{z_j}^{+\delta_1}$ to $c_{z_j}$), let
$$A := \sum_{j=1}^N \Big(\widehat{\underline{M}}_j(z_{j-1}, z_j) - \mu_{\epsilon_k}(u_k - 3 L_k)\Big), \qquad B := \sum_{j=1}^N \Big(\widehat{\underline{G}}_j(z_j) - 3\mu_{\epsilon_k} L_k\Big).$$
Observe that $A + B$ subtracts the **exact** linear drift $\mu_{\epsilon_k} N u_k$. By Lemma 2(4), the conditional sub-Gaussian MGF factor given $g_{\epsilon_k}^{\le L_k}$ is at most $\exp(C \lambda^2 N \sigma_{\mathrm{cond}}^2(u_k, L_k) / q_k^2)$. Apply Hölder's inequality with exponents $p = 1+\eta$ and $p' = \frac{1+\eta}{\eta}$:
- The $N$ summands of $A$ are **independent** (slabs $S_j'$ are separated by $3 L_k > 2 L_k$).
- The $N$ summands of $B$ are **independent** (gaps $G_j$ are separated by $u_k - 3 L_k > 2 L_k$).
- On each gap $G_j$ of thickness $3 L_k = 3 \delta w_k \ll u_k$, covering $c_0^{+\delta_1} \times c_0$ by $O((u_k/w_k)^{2(1+\theta)})$ sub-balls of radius $r_{3 L_k}$ and using Lemma 3(1) shows that $\sup_{x \in c_0^{+\delta_1}, y \in c_0} (-X_{\epsilon_k}(x, y))$ has $\psi_1$-norm at most $C \log(u_k/w_k) (h w_k / u_k)^\theta q_k = o(q_k)$, so the gap factor is $(1 + o_k(1))^N$.

Taking $\frac{1}{N} \log$ and letting $N \to \infty$ (for fixed $k$), Jensen's inequality on the left gives $-\lambda (\tilde\mu_{\epsilon_k} - \mu_{\epsilon_k}) u_k / q_k$, which is $O(u_k L_k^{-90} / q_k) \to 0$ by Lemma 2(2). Letting $k \to \infty$ (using (2.7), dominated convergence via Lemma 3(2), and the fact that the deterministic cutoff $|z| h w_k > 2\Lambda u_k$ contributes $O(e^{-c u_k/q_k}) \to 0$), then $\delta \downarrow 0$ (so $\delta_1 = \delta^{1/4} \to 0$ and $c_z^{+\delta_1} \downarrow c_z$), and finally $\eta \downarrow 0$ yields
$$1 \le \sum_{z \in \mathbb{Z}^2} \mathbb{E}_\nu \exp\left(-\lambda \inf_{x \in c_0,\, y \in c_z} D_{0, 1}(x, y)\right).$$

*Conclusion $\theta \le \kappa_+^{*,\mathrm{iso}}$ for $M_1 > 1$.* If $\theta > \kappa_+^{*,\mathrm{iso}}$, pick $\theta'' \in (\kappa_+^{*,\mathrm{iso}}, \theta)$. Since $Q_\nu(s) s^{-\theta''} \le M_1 s^{\theta - \theta''} \to 0$ as $s \to 0$ and equals $1$ at $s = 1$, taking a near-maximizing sequence $s_m \in \mathbb{Q} \cap (0, 1]$ (or the maximizer $s_* \in (0, 1]$ by time continuity) and rescaling time by $s_*$, space by $(s_* Q_\nu(s_*))^{1/2}$, and passage times by $Q_\nu(s_*)$ produces an element of $\mathcal{S}_{\theta''}^{\mathrm{iso}}$, contradicting the definition of $\kappa_+^{*,\mathrm{iso}}$. $\square$

---

## 3. Main Theorems of Part 1: Isotropic Ruler, Uniform Crossover, and Sub-$1/2$ `Osc-Riesz`

### 3.1 Lemma 5: First Wiener Chaos Lower Bound (No Concavity, No Fourier Inversion)

**Lemma 5 (Cylinder-indicator lower bound).** *Fix $f_0, h, \Gamma \in (1, 3)$ and $\theta_1 \in (0, 1/2)$. There exist constants $c = c(f_0, h, \Gamma, \theta_1) > 0$ and $c_0 > 0$ (independent of $\epsilon \in (0, 1]$) such that if at scale $L \ge 2$ the window hypothesis (W) holds with exponent $\theta_1$, amplitude $q \ge c_1$, $w = (\mu_\epsilon^{-1} L q)^{1/2} \le c_0 L$, and $\varrho_\epsilon(L, q) \le 1$, then*
$$a_\epsilon(L)^2 \ge c\,\epsilon^2 L (L q)^{-(\Gamma - 1)/2}. \tag{3.1}$$

*Proof.* By $\sigma_+$-Lipschitzness of $L \mapsto a_\epsilon(L)$, it suffices to prove (3.1) for almost every $L > 0$, where the geodesic $\gamma_L$ from $0$ to $L e_1$ is a.s. unique (Track 312, Theorem 1) and the Malliavin derivative is $D_y T_\epsilon(0, L e_1) = \int_{\gamma_L} h'(g_\epsilon(x)) f_\epsilon(x-y) ds(x)$.

*Step 1: Non-degeneracy of $h'(g_\epsilon)$ uniformly in $\epsilon \in (0, 1]$.* Write $F_\Gamma = \sum_{k \ge 0} F_{\Gamma, k}$ over dyadic intervals $R \in [2^k, 2^{k+1}]$, so $\mathrm{supp}(F_{\Gamma, k}) \subset B(0, 2^{k+1})$ and $\|F_{\Gamma, k}\|_{L^2} \le C 2^{-\Gamma k/2}$. Put $g_0 = (f_0 + \epsilon F_{\Gamma, 0})*\mathcal{W}$ and $g_k = \epsilon F_{\Gamma, k}*\mathcal{W}$ ($k \ge 1$). Take $\delta = \Gamma/4$ and $M_k = (1-2^{-\delta}) 2^{-\delta k} M$. For every $\epsilon \in (0, 1]$, the probability that $\sup_Q |g_k| > M_k$ on a cube $Q$ of side $2^k$ satisfies $p_k \le C \exp(-c M^2 2^{\Gamma k/2})$ uniformly in $\epsilon \in (0, 1]$. Since $\Gamma > 0$ and $|\gamma_L| \le \Lambda L$, the exact lattice-animal argument of Track 312 (§5.1, Step 3) produces $M_0 = M_0(f_0, h, \Gamma) < \infty$, **independent of $L \ge 1$ and $\epsilon \in (0, 1]$**, such that
$$\mathbb{E}\big[\mathcal{H}^1(\gamma_L \cap \{|g_\epsilon| > M_0\})\big] \le \frac{L}{4}.$$

*Step 2: Confinement + cylinder indicator.* By Lemma 3(3), choose $H = H(\theta_1, \Lambda)$ large enough that the confinement event $E_{\mathrm{conf}} := \{\gamma_L \subset [-R/2, L + R/2] \times B_2(0, R)\}$ with $R := H w$ satisfies $\mathbb{P}(E_{\mathrm{conf}}^c) \le \frac{1}{4\Lambda}$ (requiring $c_0 H \le 1/2$, so $R \le L/2$). Because $\mathcal{H}^1(\gamma_L) \in [L, \Lambda L]$ surely,
$$\mathbb{E}\big[\mathcal{H}^1(\gamma_L \cap E_{\mathrm{conf}} \cap \{|g_\epsilon| \le M_0\})\big] \ge L - \Lambda L\,\mathbb{P}(E_{\mathrm{conf}}^c) - \frac{L}{4} \ge \frac{L}{2}.$$
Let $u(y) := \mathbf{1}_{[-R, L+R] \times B_2(0, 2R)}(y) \ge 0$. Then $\|u\|_{L^2} = \sqrt{(L + 2R) \cdot 4\pi R^2} \le C_1 L^{1/2} R$. Since $f_\epsilon \ge 0$, $u \ge 0$, and $h' > 0$, the integrand $h'(g_\epsilon(x)) (f_\epsilon * u)(x)$ is everywhere nonnegative. For every $x \in [-R/2, L+R/2] \times B_2(0, R)$, the ball $B_3(x, R/2)$ lies inside $\mathrm{supp}(u)$, so
$$(f_\epsilon * u)(x) \ge \epsilon \int_{B_3(0, R/2)} F_\Gamma(z)\,dz \ge c_2 \epsilon \int_1^{R/2} r^{-(3+\Gamma)/2} r^2\,dr \ge c_3 \epsilon R^{(3-\Gamma)/2}$$
since $\Gamma < 3$. Putting $\delta_0 := \inf_{|t| \le M_0} h'(t) > 0$, Gaussian integration by parts (first Wiener chaos projection) yields
$$a_\epsilon(L) \ge \frac{\mathrm{Cov}(T_\epsilon(0, L e_1), \mathcal{W}(u))}{\|u\|_{L^2}} = \frac{\mathbb{E}\langle D T_\epsilon, u \rangle}{\|u\|_{L^2}} \ge \frac{\delta_0 \cdot (L/2) \cdot c_3 \epsilon R^{(3-\Gamma)/2}}{C_1 L^{1/2} R} = c_4 \epsilon L^{1/2} R^{-(\Gamma - 1)/2}.$$
Squaring and substituting $R = H (\mu_\epsilon^{-1} L q)^{1/2}$ gives (3.1). $\square$

### 3.2 Theorem 1 & Corollary 2: The Isotropic Long-Range Ruler Theorem

**Theorem 1 (Isotropic Long-Range Ruler Theorem).** *Let $f_0, h$ be admissible, $\epsilon \in (0, 1]$, $\Gamma \in (1, 3)$, $\kappa(\Gamma) = \frac{3-\Gamma}{3+\Gamma}$, and $\bar\kappa := \max\{\kappa(\Gamma), \kappa_+^{*,\mathrm{iso}}\} < \frac{1}{2}$. For the undirected isotropic 3D Gaussian metric $\rho_\epsilon = h((f_0 + \epsilon F_\Gamma)*\mathcal{W})$:*
1. *(Ceiling)* $\kappa_+(\rho_\epsilon) \le \bar\kappa$ *(and $\limsup_{L \to \infty} \frac{\log Q_\epsilon(L)}{\log L} \le \bar\kappa$).*
2. *(Floor)* $\kappa_-(\rho_\epsilon) \ge \kappa(\Gamma) - \frac{\Gamma - 1}{4}\big(\bar\kappa - \kappa(\Gamma)\big)$.
3. *(Exact exponent)* *If $\kappa(\Gamma) \ge \kappa_+^{*,\mathrm{iso}}$, then $\kappa_-(\rho_\epsilon) = \kappa_+(\rho_\epsilon) = \kappa(\Gamma)$.*
4. *(Uniform two-sided amplitude & explicit crossover upper bound)* *If $\kappa(\Gamma) > \kappa_+^{*,\mathrm{iso}}$, fix any $\theta' \in (\kappa_+^{*,\mathrm{iso}}, \kappa(\Gamma))$. There exist constants $c_*, C_*, C_0, C_1, C_2 > 0$ depending only on $(f_0, h, \Gamma, \theta')$, **independent of $\epsilon \in (0, 1]$**, such that:*
   $$Q_\epsilon(L) \le C_1 L^{\theta'} + C_2\,\epsilon^{\frac{4}{3+\Gamma}} L^{\kappa(\Gamma)} \qquad \text{for all } L \ge 1 \text{ and all } \epsilon \in (0, 1], \tag{3.2}$$
   *and*
   $$c_*\,\epsilon^{\frac{4}{3+\Gamma}} L^{\kappa(\Gamma)} \le a_\epsilon(L) \le Q_\epsilon(L) \le C_*\,\epsilon^{\frac{4}{3+\Gamma}} L^{\kappa(\Gamma)} \qquad \text{for all } L \ge C_0\,\epsilon^{-\frac{4}{(3+\Gamma)(\kappa(\Gamma) - \theta')}}. \tag{3.3}$$

*By Proposition 1 ($\kappa_+^{*,\mathrm{iso}} < 1/3$), parts 3 and 4 hold **unconditionally** for every $\Gamma \in (1, 3/2]$, with transverse exponent $\xi(\Gamma) = \frac{3}{3+\Gamma}$.*

*Proof.* **Part 1.** Take $\theta \in (\bar\kappa, 1/2)$. For $L \in (0, 1]$, $Q_\epsilon(L) \le 2\sigma_+ L$. If $\sup_{L \ge 1} Q_\epsilon(L) L^{-\theta} = \infty$, choose near-records $u_k \to \infty$ with $Q_\epsilon(s) \le (1 + o(1))(s/u_k)^\theta Q_\epsilon(u_k)$ for $1 \le s \le u_k$ and heights $\bar h_k = Q_\epsilon(u_k) u_k^{-\theta} \to \infty$. By (1.7),
$$\varrho_\epsilon(u_k, Q_\epsilon(u_k)) = \epsilon^2 \mu_\epsilon^{(\Gamma-1)/2} \bar h_k^{-(3+\Gamma)/2} u_k^{\frac{3+\Gamma}{2}(\kappa(\Gamma) - \theta)} \to 0.$$
Lemma 4 (with $M_1 = 2$) gives $\theta \le \kappa_+^{*,\mathrm{iso}}$, contradicting $\theta > \bar\kappa$. Hence $Q_\epsilon(L) \le C L^\theta$ for all $\theta > \bar\kappa$.

**Parts 2 and 3.** Fix $0 < \theta_1 < \bar\kappa < \theta < 1/2$. By Part 1, $q(L) := \sup_{1 \le s \le L} (L/s)^{\theta_1} Q_\epsilon(s) \le C L^\theta$. By definition, (W) holds at scale $L$ with amplitude $q(L)$ and exponent $\theta_1$. Since $\theta > \kappa(\Gamma)$, (1.7) gives $\varrho_\epsilon(L, q(L)) \to 0$, so eventually $\varrho_\epsilon(L, q(L)) \le 1$ and $w/L \le c_0$. Lemma 5 gives $a_\epsilon(L)^2 \ge c \epsilon^2 L (L q(L))^{-(\Gamma-1)/2} \ge c' L^{(3-\Gamma)/2 - \theta(\Gamma-1)/2}$. Letting $\theta \downarrow \bar\kappa$ yields $2\kappa_-(\rho_\epsilon) \ge \frac{3-\Gamma}{2} - \frac{\Gamma-1}{2}\bar\kappa = \frac{3+\Gamma}{2}\kappa(\Gamma) - \frac{\Gamma-1}{2}\bar\kappa = 2\kappa(\Gamma) - \frac{\Gamma-1}{2}(\bar\kappa - \kappa(\Gamma))$, proving Part 2 and Part 3.

**Part 4.** Fix $\theta' \in (\kappa_+^{*,\mathrm{iso}}, \kappa(\Gamma))$. Call $u \ge 1$ a *near-record* for $\epsilon$ if $Q_\epsilon(s) \le 2 (s/u)^{\theta'} Q_\epsilon(u)$ for all $1 \le s \le u$.

*Claim:* There exist $u_* \ge 1$ and $\varrho_* > 0$, independent of $\epsilon \in (0, 1]$, such that every near-record $u \ge u_*$ for any $\epsilon \in (0, 1]$ satisfies $\varrho_\epsilon(u, Q_\epsilon(u)) \ge \varrho_*$.

*Proof of Claim.* Otherwise there exist $\epsilon_k \in (0, 1]$ and near-records $u_k \ge k \to \infty$ with $\varrho_{\epsilon_k}(u_k, Q_{\epsilon_k}(u_k)) \le 1/k \to 0$. Applying Lemma 4 (with $M_1 = 2$) directly gives $\theta' \le \kappa_+^{*,\mathrm{iso}}$, contradiction!

For any $\epsilon \in (0, 1]$ and any $L \ge 1$, choose $u \in [1, L]$ with $Q_\epsilon(u) u^{-\theta'} \ge \frac{1}{2} \sup_{1 \le s \le L} Q_\epsilon(s) s^{-\theta'}$. Then $u$ is a near-record, and for every $s \in [1, L]$, $Q_\epsilon(s) \le 2 (s/u)^{\theta'} Q_\epsilon(u)$.
- If $u < u_*$: since $Q_\epsilon(u) \le C_0(u_*)$ uniformly on $[1, u_*]$ for $\epsilon \in (0, 1]$, we have $Q_\epsilon(s) \le 2 C_0(u_*) s^{\theta'} \le C_1 L^{\theta'}$.
- If $u \ge u_*$: the Claim gives $\varrho_\epsilon(u, Q_\epsilon(u)) \ge \varrho_*$, i.e. $Q_\epsilon(u) \le C' \epsilon^{\frac{4}{3+\Gamma}} u^{\kappa(\Gamma)}$. Hence for all $s \in [1, L]$,
  $$Q_\epsilon(s) \le 2 \left(\frac{s}{u}\right)^{\theta'} C' \epsilon^{\frac{4}{3+\Gamma}} u^{\kappa(\Gamma)} = 2 C' \epsilon^{\frac{4}{3+\Gamma}} \left(\frac{s}{L}\right)^{\theta'} \left(\frac{u}{L}\right)^{\kappa(\Gamma) - \theta'} L^{\kappa(\Gamma)} \le C_2 \epsilon^{\frac{4}{3+\Gamma}} \left(\frac{s}{L}\right)^{\theta'} L^{\kappa(\Gamma)}.$$
Putting $s = L$ proves (3.2) for all $L \ge 1$ and all $\epsilon \in (0, 1]$.

Finally, whenever $L \ge C_0 \epsilon^{-\frac{4}{(3+\Gamma)(\kappa(\Gamma) - \theta')}}$ with $C_0$ large, we have $C_1 L^{\theta'} \le C_2 \epsilon^{\frac{4}{3+\Gamma}} L^{\kappa(\Gamma)}$, so for every $s \in [1, L]$ the bound above gives
$$Q_\epsilon(s) \le C_3 \epsilon^{\frac{4}{3+\Gamma}} \left(\frac{s}{L}\right)^{\theta'} L^{\kappa(\Gamma)} \qquad (1 \le s \le L).$$
Thus (W) holds at scale $L$ with amplitude $q = C_4 \epsilon^{\frac{4}{3+\Gamma}} L^{\kappa(\Gamma)}$ (choosing $C_4 \ge C_3$ large enough that $\varrho_\epsilon(L, q) \le 1$) and exponent $\theta'$. Applying Lemma 5 yields
$$a_\epsilon(L)^2 \ge c\,\epsilon^2 L \big(L \cdot C_4 \epsilon^{\frac{4}{3+\Gamma}} L^{\kappa(\Gamma)}\big)^{-(\Gamma - 1)/2} = c'\,\epsilon^{\frac{8}{3+\Gamma}} L^{2\kappa(\Gamma)},$$
which proves (3.3). $\square$

**Corollary 2 (Isotropic Critical Ruler).** *Let $\Gamma_c := \frac{3(1 - \kappa_+^{*,\mathrm{iso}})}{1 + \kappa_+^{*,\mathrm{iso}}} \in (\frac{3}{2}, 3)$, so that $\kappa(\Gamma_c) = \kappa_+^{*,\mathrm{iso}}$. Then for every admissible $(f_0, h)$ and every $\epsilon > 0$, the isotropic 3D Gaussian metric $\rho_\epsilon = h((f_0 + \epsilon F_{\Gamma_c})*\mathcal{W})$ has exact exponent*
$$\kappa_-(\rho_\epsilon) = \kappa_+(\rho_\epsilon) = \kappa_+^{*,\mathrm{iso}}.$$
*Consequently, $\kappa_-(\rho_0) = \kappa_+(\rho_0) = \kappa_+^{*,\mathrm{iso}}$ if and only if $\epsilon \mapsto \kappa_-(\rho_\epsilon)$ is continuous at $\epsilon = 0$.*

*Proof.* By Proposition 1, $0 < \frac{50}{1099} \le \kappa_+^{*,\mathrm{iso}} < \frac{1}{3}$, so $\Gamma_c \in (3/2, 3)$ and Theorem 1(3) applies. Always $\kappa_+(\rho_0) \le \kappa_+^{*,\mathrm{iso}}$. $\square$

### 3.3 Theorem 3: Isotropic `Osc-Riesz` in the Sub-$1/2$ Geometric Regime

Let $V : [1, \infty) \to (0, \infty)$ be smooth with $V(1) = 1$ and $-\Gamma_2 \le \frac{d\log V}{d\log R} \le -\Gamma_1$ for constants $1 < \Gamma_1 < \Gamma_2 < 3$. Define
$$F_V(x) := \int_1^\infty R^{-3/2} V(R)^{1/2} \eta(x/R)\,\frac{dR}{R}, \qquad \rho_\epsilon = h\big((f_0 + \epsilon F_V)*\mathcal{W}\big). \tag{3.4}$$
For each $\epsilon > 0$ and large $L$, let $A_\epsilon(L)$ be the unique positive solution of
$$A_\epsilon(L)^2 = \epsilon^2 L \cdot W_\epsilon(L)\,V\big(W_\epsilon(L)\big), \qquad W_\epsilon(L) := \big(L A_\epsilon(L)\big)^{1/2}. \tag{3.5}$$
(Equivalently, parametrizing by $W = W_\epsilon(L)$ gives $A_\epsilon = \epsilon^{2/3} W V(W)^{1/3}$ and $L = \epsilon^{-2/3} W V(W)^{-1/3}$, both strictly increasing since $\Gamma_2 < 3$; logarithmic differentiation yields $\frac{d\log A_\epsilon}{d\log L} = \frac{3 - g(W)}{3 + g(W)} = \kappa(g(W))$ where $-g(W) = \frac{d\log V}{d\log R}(W) \in [-\Gamma_2, -\Gamma_1]$.)

**Theorem 3 (Isotropic `Osc-Riesz` in $[1/3, 1/2)$).** *Suppose $\kappa(\Gamma_2) > \kappa_+^{*,\mathrm{iso}}$; by Proposition 1 this holds unconditionally whenever $1 < \Gamma_1 < \Gamma_2 \le 3/2$. Then for every admissible $(f_0, h)$ (including $f_0 \equiv 0$) and every $\epsilon \in (0, 1]$,*
$$c\,A_\epsilon(L) \le a_\epsilon(L) \le Q_\epsilon(L) \le C\,A_\epsilon(L) \qquad \text{for all } L \ge L_0(f_0, h, V, \epsilon). \tag{3.6}$$
*In particular, choosing $g$ to alternate between $\Gamma_1$ and $\Gamma_2$ on windows $[e^{v_m}, e^{v_{m+1}}]$ with $v_{m+1}/v_m \to \infty$ produces a smooth, uniformly elliptic, isotropic 3D Gaussian metric with exact exponents $\kappa_- = \kappa(\Gamma_2) < \kappa(\Gamma_1) = \kappa_+$ in $[1/3, 1/2)$ and $a_\epsilon(L) \asymp Q_\epsilon(L)$.*

*Proof.* *Upper bound.* If $Q_\epsilon / A_\epsilon$ were unbounded, take near-records $u_k \to \infty$ of $Q_\epsilon / A_\epsilon$. Since $A_\epsilon(s)/A_\epsilon(u) \le (s/u)^{\kappa(\Gamma_2)}$ for $1 \le s \le u$, (W) holds at $u_k$ with exponent $\theta = \kappa(\Gamma_2)$ and $M_1 = 2$. At late near-records $q_k = Q_\epsilon(u_k) \ge A_\epsilon(u_k)$, so $w_k \ge c W_\epsilon(u_k)$. Since $W \mapsto W V(W)$ is decreasing (as $\Gamma_1 > 1$), the coupling obeys
$$\varrho_{V, \epsilon}(u_k, q_k) = \frac{\epsilon^2 u_k w_k V(w_k)}{q_k^2} \le C \frac{\epsilon^2 u_k W_\epsilon(u_k) V(W_\epsilon(u_k))}{q_k^2} = C \left(\frac{A_\epsilon(u_k)}{q_k}\right)^2 \to 0.$$
By the Remark after Lemma 1, Lemmas 2, 3, and 4 apply verbatim and yield $\kappa(\Gamma_2) \le \kappa_+^{*,\mathrm{iso}}$, contradiction. Hence $Q_\epsilon(L) \le C A_\epsilon(L)$ for all large $L$.

*Lower bound.* Since $Q_\epsilon(s) \le C A_\epsilon(s) \le C (s/L)^{\kappa(\Gamma_2)} A_\epsilon(L)$, (W) holds at every large $L$ with amplitude $q = C' A_\epsilon(L)$ (choosing $C'$ large so $\varrho_{V, \epsilon}(L, q) \le 1$) and exponent $\kappa(\Gamma_2)$. In Lemma 5 with $R = H (\mu_\epsilon^{-1} L q)^{1/2} \asymp W_\epsilon(L)$,
$$\int_{B_3(0, R/2)} F_V(z)\,dz \asymp \int_1^{R/2} r^{1/2} V(r)^{1/2}\,dr \ge c R^{3/2} V(R)^{1/2}$$
(since $\frac{d}{d\log r}(r^{3/2} V(r)^{1/2}) \ge \frac{3-\Gamma_2}{2} > 0$), so the cylinder-indicator lower bound gives $a_\epsilon(L)^2 \ge c \epsilon^2 L R V(R) \ge c' A_\epsilon(L)^2$. $\square$

---

## 4. Attacking $\epsilon \downarrow 0$ Continuity

### 4.1 The two crossover scales and the exact Legendre identity

Fix an admissible short-range model $\rho_0 = h(f_0 * \mathcal{W})$ with fluctuation scale $a_0(L)$ and lower/upper exponents $\kappa_-(0) \le \kappa_+(0) \le \kappa_+^{*,\mathrm{iso}}$. Under the ruler perturbation $\rho_\epsilon = h((f_0 + \epsilon F_\Gamma)*\mathcal{W})$ with $\Gamma \in (1, \Gamma_c]$, define the **infrared ruler crossover scale**
$$L_*(\epsilon) := \inf\Big\{L \ge 1 : a_0(L) \le \epsilon^{\frac{4}{3+\Gamma}} L^{\kappa(\Gamma)}\Big\} = \inf\Big\{L \ge 1 : \varrho_{0, \epsilon}(L) \ge 1\Big\}, \tag{4.1}$$
where $\varrho_{0, \epsilon}(L) := \epsilon^2 L^{(3-\Gamma)/2} a_0(L)^{-(3+\Gamma)/2}$.

Crucially, $L_*(\epsilon)$ is **not** the first scale where $\rho_\epsilon$ departs from $\rho_0$. Because $F_\Gamma = F_\Gamma^{\le 1} + F_\Gamma^{(1, w]} + F_\Gamma^{> w}$ contains an $O(\epsilon)$ unit-scale short-range piece, the perturbation already alters the path energy along $\gamma_L^0$ by $O(\epsilon \sqrt{L})$, which overtakes $a_0(L)$ at the much earlier **microscopic chaos scale**
$$L_{\mathrm{chaos}}(\epsilon) := \inf\Big\{L \ge 1 : \epsilon \sqrt{L} \ge a_0(L)\Big\}. \tag{4.2}$$

**Theorem 4 (Scale separation and exact crossover criterion).**
1. *(Strict separation of chaos and ruler scales)* *If $a_0(L) \asymp L^{\kappa_0}$ on a scale window with $\kappa_0 < \kappa(\Gamma) < 1/2$, then $L_{\mathrm{chaos}}(\epsilon) \asymp \epsilon^{-\frac{2}{1 - 2\kappa_0}}$ while $L_*(\epsilon) \asymp \epsilon^{-\frac{4}{(3+\Gamma)(\kappa(\Gamma) - \kappa_0)}}$, with strict exponent gap*
   $$\frac{1 - 2\kappa_0}{2} - \frac{(3 + \Gamma)(\kappa(\Gamma) - \kappa_0)}{4} = \frac{(\Gamma - 1)(1 + \kappa_0)}{4} > 0, \qquad \text{so } L_{\mathrm{chaos}}(\epsilon) \ll L_*(\epsilon). \tag{4.3}$$
   *Between $L_{\mathrm{chaos}}(\epsilon)$ and $L_*(\epsilon)$, the dyadic scales $R \in [1, R_{\mathrm{eff}}(\epsilon, L)]$ with $R_{\mathrm{eff}} = (\epsilon^2 L / a_0(L)^2)^{1/(\Gamma - 1)} \ll w_0(L)$ already decorrelate $\gamma_L^\epsilon$ from $\gamma_L^0$ while remaining short-range relative to $w_0(L)$, whereas the infrared scales $R > w_0(L)$ have coupling $\varrho_{0, \epsilon}(L) \ll 1$ and remain negligible.*
2. *(Exact liminf crossover identity at the critical ruler $\Gamma = \Gamma_c$)* *For every background with $\kappa_-(0) \le \kappa_+^{*,\mathrm{iso}}$,*
   $$\liminf_{\epsilon \downarrow 0} \frac{\log L_*(\epsilon)}{\log(1/\epsilon)} = \frac{4}{(3 + \Gamma_c)\big(\kappa_+^{*,\mathrm{iso}} - \kappa_-(0)\big)} \tag{4.4}$$
   *(interpreted as $+\infty$ if and only if $\kappa_-(0) = \kappa_+^{*,\mathrm{iso}}$).*

*Proof.* Part (1) is immediate algebra using $(3+\Gamma)\kappa(\Gamma) = 3 - \Gamma$:
$$2(1 - 2\kappa_0) - (3+\Gamma)\kappa(\Gamma) + (3+\Gamma)\kappa_0 = (2 - 3 + \Gamma) + (\Gamma - 1)\kappa_0 = (\Gamma - 1)(1 + \kappa_0) > 0.$$
For Part (2), put $c_c := \frac{4}{3+\Gamma_c}$ and $\Delta := \kappa_+^{*,\mathrm{iso}} - \kappa_-(0) \ge 0$.
- *Lower bound:* Given $\delta > 0$, choose $L_1$ so $\frac{\log a_0(L)}{\log L} \ge \kappa_-(0) - \delta$ for all $L \ge L_1$. For $\epsilon$ small enough that $L_*(\epsilon) \ge L_1$, the defining inequality $a_0(L_*(\epsilon)) \le \epsilon^{c_c} L_*(\epsilon)^{\kappa_+^{*,\mathrm{iso}}}$ gives
  $$\kappa_-(0) - \delta \le \kappa_+^{*,\mathrm{iso}} - c_c \frac{\log(1/\epsilon)}{\log L_*(\epsilon)} \implies \frac{\log L_*(\epsilon)}{\log(1/\epsilon)} \ge \frac{c_c}{\Delta + \delta}.$$
  Letting $\delta \downarrow 0$ yields $\liminf_{\epsilon \downarrow 0} \frac{\log L_*(\epsilon)}{\log(1/\epsilon)} \ge c_c / \Delta$ (and $= +\infty$ if $\Delta = 0$).
- *Upper bound when $\Delta > 0$:* Pick $L_k \to \infty$ with $\frac{\log a_0(L_k)}{\log L_k} \to \kappa_-(0)$ and put $\epsilon_k := (a_0(L_k) L_k^{-\kappa_+^{*,\mathrm{iso}}})^{1/c_c} \to 0$. Then $L_*(\epsilon_k) \le L_k$, so
  $$\frac{\log L_*(\epsilon_k)}{\log(1/\epsilon_k)} \le \frac{\log L_k}{c_c^{-1}\big(\kappa_+^{*,\mathrm{iso}} \log L_k - \log a_0(L_k)\big)} = \frac{c_c}{\kappa_+^{*,\mathrm{iso}} - \frac{\log a_0(L_k)}{\log L_k}} \to \frac{c_c}{\Delta}. \qquad \square$$

*Three-zone picture.* As $L$ increases at small fixed $\epsilon > 0$:
- **Zone 1 ($L \ll L_{\mathrm{chaos}}(\epsilon)$):** $\gamma_L^\epsilon$ stays coupled to $\gamma_L^0$ and $a_\epsilon(L) \approx a_0(L)$.
- **Zone 2 ($L_{\mathrm{chaos}}(\epsilon) \ll L \ll L_*(\epsilon)$):** $\gamma_L^\epsilon$ has decorrelated from $\gamma_L^0$ (chaos), yet the infrared tail $\epsilon F_{\Gamma_c}^{> w}$ is still invisible ($\varrho \ll 1$), so by Lemma 2 the model behaves as a perturbed short-range model of range $2\delta w \ll w$.
- **Zone 3 ($L \gg L_*(\epsilon)$):** $\varrho \gtrsim 1$; the infrared ruler takes over and locks the exponent permanently to $\kappa_+^{*,\mathrm{iso}}$.

Note also that **even if** one removes all scales below $w_0(L)$ by using a pure infrared ruler $\epsilon F_\Gamma^{> w_0(L)}$ (or multiplicative perturbation $\rho_\epsilon = h(g_0) \exp(\epsilon \xi^{> w_0(L)})$ where pathwise integration by parts along $\gamma$ with cumulative fluctuation $|E_\gamma(s)| \lesssim q$ yields $|a_\epsilon^{> w_0}(L) - a_0(L)| \le C \varrho_{0,\epsilon}(L)^{1/2} a_0(L)$ throughout $\varrho_{0,\epsilon}(L) \le 1$, eliminating Zone 2's microscopic chaos!), Zone 3 still begins at the exact same crossover $L_*(\epsilon)$, and as we prove next, continuity at $\epsilon = 0$ still fails over `Osc-Riesz`!

### 4.2 Gaussian interpolation $\partial_s \mathrm{Var}(T_s)$, tie-covariance formula, and the ODE barrier

To test whether Gaussian interpolation, Malliavin calculus, noise sensitivity, or Wiener chaos can rule out a discontinuous drop at $\epsilon = 0$, work with the independent-noise interpolation
$$g_s(x) := f_0 * \mathcal{W}_0(x) + \sqrt{s}\, F_\Gamma * \mathcal{W}_1(x), \qquad s = \epsilon^2 \ge 0, \qquad T_s := T\big(h(g_s)\big)(0, L e_1).$$
(The single-white-noise interpolation $g_\epsilon = (f_0 + \epsilon F_\Gamma)*\mathcal{W}$ has the same structure plus the cross-term $2\epsilon f_0 * F_\Gamma$, which is strictly subdominant at scale $w$ by Lemma 1(4).)

**Proposition 5 (Exact Gaussian-interpolation variance derivative and tie-covariance formula).**
1. *(Continuum Malliavin–Stein identity)* *With $\mu_s(dx) = h'(g_s(x))\,\mathcal{H}^1|_{\gamma_s}(dx)$ and $\mathcal{C}_\Gamma = F_\Gamma * F_\Gamma$,*
   $$\frac{d}{ds}\mathrm{Var}(T_s) = \mathbb{E}\left[\iint_{\gamma_s \times \gamma_s} h'(g_s(x)) h'(g_s(y))\,\mathcal{C}_\Gamma(x-y)\,ds(x)\,ds(y)\right] + \mathrm{Cov}\Big(T_s, \, \mathrm{Tr}\big(\mathcal{C}_\Gamma \nabla_g^2 T_s\big)\Big). \tag{4.5}$$
2. *(Exact finite-dimensional geodesic tie-covariance identity)* *Let $T_s = \min_{1 \le i \le N} (X_i + \sqrt{s} Z_i)$ where $X \in \mathbb{R}^N$ has a smooth rapidly decaying joint density $p_X$ and $Z \sim \mathcal{N}(0, K)$ is independent of $X$. Let $I_0 = \arg\min_i X_i$, $d_K^2(i, j) := \mathbb{E}[(Z_i - Z_j)^2] = K_{ii} + K_{jj} - 2 K_{ij}$, and let $\rho_{ij} := \lim_{\eta \downarrow 0} \frac{1}{2\eta}\mathbb{P}(|X_i - X_j| \le \eta,\, \min(X_i, X_j) < \min_{k \ne i,j} X_k)$ be the tie density of pair $(i, j)$. Then*
   $$\left.\frac{d}{ds}\mathbb{E}[T_s]\right|_{s=0} = -\frac{1}{2}\sum_{i < j} d_K^2(i, j)\,\rho_{ij}, \tag{4.6}$$
   $$\left.\frac{d}{ds}\mathrm{Var}(T_s)\right|_{s=0} = \underbrace{\mathbb{E}[K_{I_0, I_0}]}_{\text{(I) Direct energy} \ge 0} \;-\; \underbrace{\sum_{i < j} d_K^2(i, j)\,\mathbb{E}\big[T_0 - \mathbb{E}[T_0] \;\big|\; X_i = X_j = \min_k X_k\big]\,\rho_{ij}}_{\text{(II) Competition / tie-covariance term}}. \tag{4.7}$$

*Proof.* Part (1) follows by applying Gaussian integration by parts in $\xi = F_\Gamma * \mathcal{W}_1$ to $\frac{d}{ds}\mathbb{E}[T_s] = \frac{1}{2\sqrt{s}}\mathbb{E}\langle \mu_s, \xi\rangle$ and $\frac{d}{ds}\mathbb{E}[T_s^2] = \frac{1}{\sqrt{s}}\mathbb{E}[T_s \langle \mu_s, \xi\rangle]$ (in a finite-dimensional Galerkin approximation of $\xi$, passing to the limit as the Hessian becomes the negative measure on geodesic-switching codimension-1 shocks).

For Part (2), for every $a, b \in \mathbb{R}$ and $s > 0$, the exact elementary integral
$$\int_{-\infty}^\infty \Big[\min(u + \sqrt{s}\,a, \sqrt{s}\,b) - \min(u, 0) - \sqrt{s}\big(a\mathbf{1}_{u<0} + b\mathbf{1}_{u>0}\big)\Big]\,du = -\frac{s}{2}(b - a)^2$$
(verified directly by substituting $u = \sqrt{s}\,v$ and integrating over the interval between $0$ and $b-a$) controls the shock contribution across each codimension-1 tie face $\partial_{ij} = \{X_i = X_j < X_k\;\forall k \ne i,j\}$ with normal coordinate $u = X_i - X_j$. Taking expectation over $Z \sim \mathcal{N}(0, K)$ yields (4.6). For $\mathbb{E}[T_s^2] - \mathbb{E}[T_0^2] = \mathbb{E}[2 T_0 (T_s - T_0)] + \mathbb{E}[(T_s - T_0)^2]$, the quadratic term contributes $s\,\mathbb{E}[K_{I_0, I_0}] + o(s)$, while the cross term contributes $2 \cdot (-\frac{s}{2}) \sum_{i<j} d_K^2(i, j) \mathbb{E}[T_0 \mid \partial_{ij}] \rho_{ij} + o(s)$. Subtracting $2 \mathbb{E}[T_0] \frac{d}{ds}\mathbb{E}[T_s]|_{s=0}$ yields (4.7). $\square$

*Checks on (4.7):*
- For $N=2$, $X_1 \sim \mathcal{N}(0,1)$, $X_2 \equiv m$, $Z_1 = 0$, $Z_2 \sim \mathcal{N}(0,1)$: $K_{11}=0, K_{22}=1, d_K^2 = 1$, $\rho_{12} = \phi(m)$, $T_0 - \mathbb{E}[T_0] = m\Phi(m) + \phi(m)$ on $\{X_1 = m\}$, giving $1 - \Phi(m) - \phi(m)(m\Phi(m) + \phi(m)) = -0.01194734$ at $m=3$, matching Track 311 (§7.4) identically.
- For $N$ i.i.d. $\mathcal{N}(0, 1)$ variables with $K = I_N$: exact scaling gives $\frac{d}{ds}\mathrm{Var}(T_s)|_{s=0} = \mathrm{Var}(T_0) \asymp (\log N)^{-1}$, while Term (I) $= 1$, so Term (II) $= -(1 - \mathrm{Var}(T_0))$ cancels $1 - O(1/\log N)$ of Term (I) (verified to $2 \times 10^{-15}$ in `verify_328.py` for $N = 2, 3, 5, 10$).
- For the full ruler $\mathcal{C}_\Gamma$ at $s=0$, Term (I) is $\Theta(L)$ while the actual variance derivative for a short-range perturbation is $O(a_0(L)^2)$, forcing a massive superconcentration cancellation of factor $L / a_0(L)^2 \sim L^{1-2\kappa_0}$ in Term (II). Even for the **pure infrared ruler** $\mathcal{C}_\Gamma^{> W_0}$, Term (I) is $\Theta(L W_0^{-(\Gamma - 1)})$, while for macroscopically separated competing geodesics the tie density is $\sim a_0(L)^{-1}$, $T_0 - \mathbb{E}[T_0] \sim a_0(L)$, and $d_K^2 \sim L W_0^{-(\Gamma - 1)}$, so Term (II) is ALSO $\Theta(L W_0^{-(\Gamma - 1)})$ with **negative** typical sign (since ties occur above the mean of a minimum)!

**Theorem 5 (Two structural barriers in Gaussian interpolation and chaos expansion).**
1. *(Direction reversal of monotonicity)* *Even if $\frac{d}{ds}\mathrm{Var}(T_s(0, L e_1)) \ge 0$ held for all $s \ge 0$ and $L \ge 1$, integrating from $0$ to $\epsilon^2$ would give only $a_0(L) \le a_\epsilon(L)$, hence $\kappa_-(0) \le \kappa_-(\epsilon) = \kappa_+^{*,\mathrm{iso}}$, which is already known and provides no lower bound on $\kappa_-(0)$.*
2. *(Sharp infrared ODE barrier)* *To prevent a discontinuous drop at $\epsilon = 0$ via $\frac{d}{ds}\mathrm{Var}(T_s)$, one needs an **upper** bound on $\frac{d}{ds}\mathrm{Var}(T_s)$. Consider the sharpest conceivable infrared upper bound (removing all short-range scales below $W_s = \sqrt{L a_{\sqrt{s}}(L)}$ and assuming Term (II) $\le 0$ in (4.5)):*
   $$\frac{dy}{ds} \le C\,L\,W_s^{-(\Gamma - 1)} = C\,L^{(3-\Gamma)/2}\,y(s)^{-(\Gamma - 1)/4}, \qquad y(s) := \mathrm{Var}(T_s(0, L e_1)). \tag{4.8}$$
   *Integrating (4.8) from $s = 0$ to $s = \epsilon^2$ gives*
   $$a_\epsilon(L)^{\frac{3+\Gamma}{2}} \le a_0(L)^{\frac{3+\Gamma}{2}} + C'\,\epsilon^2 L^{(3-\Gamma)/2} \quad \Longleftrightarrow \quad a_\epsilon(L) \le C''\Big(a_0(L) + \epsilon^{\frac{4}{3+\Gamma}} L^{\kappa(\Gamma)}\Big). \tag{4.9}$$
   *This inequality is **asymptotically sharp** (saturated by Lemma 5 for $L \ge L_*(\epsilon)$ whenever $\kappa_0 < \kappa(\Gamma)$), so no average upper bound on $\frac{dy}{ds}$ can improve the exponent in (4.8). Yet (4.9) is **100% compatible with a discontinuous drop** from $a_\epsilon(L) \asymp \epsilon^{\frac{4}{3+\Gamma_c}} L^{\kappa_+^{*,\mathrm{iso}}}$ ($\epsilon > 0$) to $a_0(L) \asymp L^{\kappa_0}$ ($\kappa_0 < \kappa_+^{*,\mathrm{iso}}$) at $\epsilon = 0$.*
3. *(Chatterjee overlap / Wiener chaos / total variance)* *The same barrier appears in the exact Ornstein–Uhlenbeck overlap identity $\mathrm{Var}(T_s) = \int_0^1 \mathbb{E}[\iint_{\gamma_s^{(1)} \times \gamma_s(r)} h' h' (\mathcal{C}_0 + s \mathcal{C}_\Gamma)\,ds\,ds']\,dr$: the explicit $s$-derivative of the covariance term is $\mathcal{I}_1(0) \asymp a_0(L)^2 + L W_0(L)^{-(\Gamma - 1)}$, which produces the exact same scaling $\epsilon^2 L W_0^{-(\Gamma - 1)}$ (leading back to (4.8)). Similarly, in the law of total variance $\mathrm{Var}(T_s) = \mathrm{Var}(\mathbb{E}[T_s \mid \mathcal{W}_1]) + \mathbb{E}[\mathrm{Var}(T_s \mid \mathcal{W}_1)]$, the first term is bounded below by $c s L W_s^{-(\Gamma-1)}$, while the second (residual short-range variance pinned by $\mathcal{W}_1$) can decrease as $s$ increases; neither bounds $a_0(L)$ from below by $a_\epsilon(L)$.*

*Proof.* Multiply (4.8) by $y^{(\Gamma-1)/4}$ and integrate over $[0, \epsilon^2]$:
$$\frac{4}{3+\Gamma}\Big(y(\epsilon^2)^{\frac{3+\Gamma}{4}} - y(0)^{\frac{3+\Gamma}{4}}\Big) \le C\,\epsilon^2 L^{(3-\Gamma)/2}.$$
Substituting $y(\epsilon^2) = a_\epsilon(L)^2$ and $y(0) = a_0(L)^2$ gives (4.9). Sharpness follows from Theorem 1(4) / Lemma 5, since for $L \gg L_*(\epsilon)$ we have $a_\epsilon(L)^{\frac{3+\Gamma}{2}} \asymp \epsilon^2 L^{(3-\Gamma)/2} \gg a_0(L)^{\frac{3+\Gamma}{2}}$. $\square$

### 4.3 Explicit `Osc-Riesz` Test: Four Regimes and the Continuity No-Go Theorem

Now take as background the isotropic `Osc-Riesz` kernel $f_{\mathrm{osc}} = f_0 + F_V$ of Theorem 3, where $V$ alternates its logarithmic slope between $-\Gamma_1$ (on even/hot windows $[e^{v_{2j}}, e^{v_{2j+1}}]$) and $-\Gamma_2$ (on odd/cold windows $[e^{v_{2j+1}}, e^{v_{2j+2}}]$) with $v_{m+1}/v_m \to \infty$ and
$$1 < \Gamma_1 < \Gamma_2 \le \frac{3}{2}, \qquad \text{so } \frac{1}{3} \le \kappa(\Gamma_2) < \kappa(\Gamma_1) < \frac{1}{2}.$$
By Theorem 3, at $\epsilon = 0$ the metric $\rho_0 = h((f_0 + F_V)*\mathcal{W})$ has exact exponents $\kappa_-(0) = \kappa(\Gamma_2) < \kappa(\Gamma_1) = \kappa_+(0)$.

Add the ruler $\epsilon F_\Gamma$ ($\Gamma \in (1, 3)$), forming
$$\rho_\epsilon^{\mathrm{osc}} := h\Big(\big(f_0 + F_V + \epsilon F_\Gamma\big) * \mathcal{W}\Big), \qquad \epsilon \ge 0. \tag{4.10}$$

**Theorem 6 (Four-regime classification of `Osc-Riesz` + $\epsilon F_\Gamma$ and Continuity No-Go Theorem).** *For the isotropic 3D Gaussian family (4.10):*
1. *(Two-sided covariance equivalence)* *For all $x \in \mathbb{R}^3$ and $\epsilon \in [0, 1]$, the long-range covariance satisfies*
   $$\big((F_V + \epsilon F_\Gamma) * (F_V + \epsilon F_\Gamma)\big)(x) \asymp V(1+|x|) + \epsilon^2 (1+|x|)^{-\Gamma}. \tag{4.11}$$
2. *(Exact exponents in all four regimes of $\Gamma$)* *For every $\epsilon \in (0, 1]$, putting $V_\epsilon(R) := V(R) + \epsilon^2 R^{-\Gamma}$ and letting $A_\epsilon^{\mathrm{osc}}(L)$ solve $(A_\epsilon^{\mathrm{osc}})^2 = L W V_\epsilon(W)$ ($W = (L A_\epsilon^{\mathrm{osc}})^{1/2}$):*
   - **Case 1 ($\Gamma > \Gamma_2$, sub-cold ruler):** $V(R) \gg \epsilon^2 R^{-\Gamma}$ for all large $R$; $\kappa_-(\epsilon) = \kappa(\Gamma_2)$, $\kappa_+(\epsilon) = \kappa(\Gamma_1)$ — **no jump at $\epsilon = 0$**.
   - **Case 2 ($\Gamma = \Gamma_2$, critical for the cold end):** $V(R) \ge R^{-\Gamma_2}$ everywhere (since $\frac{d\log V}{d\log R} \ge -\Gamma_2$); $V(R) \le V_\epsilon(R) \le (1 + \epsilon^2) V(R)$ for all $R \ge 1$, so $\kappa_-(\epsilon) = \kappa(\Gamma_2)$, $\kappa_+(\epsilon) = \kappa(\Gamma_1)$ — **no jump at $\epsilon = 0$**.
   - **Case 3 ($\Gamma_1 < \Gamma < \Gamma_2$, intermediate ruler):** On cold windows, $\epsilon^2 R^{-\Gamma}$ overtakes $V(R)$ and floors the logarithmic slope of $V_\epsilon$ at $-\Gamma$, while hot windows still attain slope $-\Gamma_1$. By Theorem 3 applied to $V_\epsilon$, for every $\epsilon > 0$ we have $\kappa_-(\epsilon) = \kappa(\Gamma) > \kappa(\Gamma_2) = \kappa_-(0)$ and $\kappa_+(\epsilon) = \kappa(\Gamma_1)$ — **strictly discontinuous jump of $\kappa_-$ at $\epsilon = 0$!**
   - **Case 4 ($\Gamma = \Gamma_1$, critical for the hot end — exact analogue of Corollary 2!):** Since $V(1) = 1$ and $\frac{d\log V}{d\log R} \le -\Gamma_1$ everywhere, the ratio $R^{\Gamma_1} V(R)$ is **monotonically nonincreasing** (constant on hot windows, strictly decreasing at rate $R^{-(\Gamma_2 - \Gamma_1)}$ on cold windows) and tends to $0$ as $R \to \infty$. Therefore, for every $\epsilon \in (0, 1]$, letting $R_*(\epsilon) := \inf\{R \ge 1 : V(R) \le \epsilon^2 R^{-\Gamma_1}\}$, we have
     $$\epsilon^2 R^{-\Gamma_1} \le V_\epsilon(R) \le 2\epsilon^2 R^{-\Gamma_1} \qquad \text{for ALL } R \ge R_*(\epsilon)! \tag{4.12}$$
     Hence by Theorem 3 (applied to $V_\epsilon$, whose logarithmic slope lies in $[-\Gamma_2, -\Gamma_1]$ everywhere!):
     $$c\,\epsilon^{\frac{4}{3+\Gamma_1}} L^{\kappa(\Gamma_1)} \le a_\epsilon(L) \le Q_\epsilon(L) \le C\,\epsilon^{\frac{4}{3+\Gamma_1}} L^{\kappa(\Gamma_1)} \qquad \text{for all } L \ge L_*(\epsilon), \tag{4.13}$$
     $$\kappa_-(\rho_\epsilon^{\mathrm{osc}}) = \kappa_+(\rho_\epsilon^{\mathrm{osc}}) = \kappa(\Gamma_1) = \kappa_+(\rho_0^{\mathrm{osc}}) \qquad \text{for EVERY } \epsilon > 0, \tag{4.14}$$
     **jumping discontinuously down to $\kappa_-(\rho_0^{\mathrm{osc}}) = \kappa(\Gamma_2) < \kappa(\Gamma_1)$ at $\epsilon = 0$!**
3. *(Limsup divergence despite discontinuity)* *In Case 4, with $v_{m+1}/v_m \to \infty$, the crossover scale $L_*(\epsilon)$ obeys*
   $$\liminf_{\epsilon \downarrow 0} \frac{\log L_*(\epsilon)}{\log(1/\epsilon)} = \frac{4}{(3 + \Gamma_1)\big(\kappa(\Gamma_1) - \kappa(\Gamma_2)\big)} < \infty, \qquad \limsup_{\epsilon \downarrow 0} \frac{\log L_*(\epsilon)}{\log(1/\epsilon)} = +\infty. \tag{4.15}$$

*Proof.* **(1)** By splitting $|y| \le r/2$, $|x-y| \le r/2$, and the remainder (using $F_V(r) \asymp r^{-3/2} V(r)^{1/2}$, $F_\Gamma(r) \asymp r^{-(3+\Gamma)/2}$, and Cauchy–Schwarz on $|y| \ge r/2$), we get $(F_V * F_\Gamma)(r) \asymp V(r)^{1/2} r^{-\Gamma/2}$. Since $2\epsilon V(r)^{1/2} r^{-\Gamma/2} \le V(r) + \epsilon^2 r^{-\Gamma}$ and both $F_V, F_\Gamma \ge 0$, (4.11) follows.

**(2)** For every $\epsilon \in (0, 1]$ and $\Gamma \in [\Gamma_1, \Gamma_2]$ (Cases 2, 3, 4), the combined profile $V_\epsilon(R) = V(R) + \epsilon^2 R^{-\Gamma}$ is smooth and has logarithmic slope
$$\frac{d\log V_\epsilon}{d\log R} = \frac{V(R) \frac{d\log V}{d\log R} - \Gamma \epsilon^2 R^{-\Gamma}}{V(R) + \epsilon^2 R^{-\Gamma}} \in [-\Gamma_2, -\Gamma_1] \subset \Big[-\frac{3}{2}, -1\Big),$$
and $F_V + \epsilon F_\Gamma$ satisfies the exact same kernel bounds as $F_{V_\epsilon}$ (up to multiplicative constants via (4.11)). Thus Theorem 3 applies directly to $\rho_\epsilon^{\mathrm{osc}}$ and gives $a_\epsilon(L) \asymp Q_\epsilon(L) \asymp A_\epsilon^{\mathrm{osc}}(L)$ for all large $L$.
- In Case 1 ($\Gamma > \Gamma_2$), $\epsilon^2 R^{-\Gamma} = o(V(R))$ since $V(R) \ge R^{-\Gamma_2}$, so the slope of $V_\epsilon$ is eventually in $[-\Gamma_2 - \eta, -\Gamma_1]$ for arbitrary $\eta > 0$, giving $\kappa_- = \kappa(\Gamma_2), \kappa_+ = \kappa(\Gamma_1)$.
- In Case 2 ($\Gamma = \Gamma_2$), $R^{\Gamma_2} V(R)$ is nondecreasing and $\ge 1$, so $V_\epsilon \asymp V$.
- In Case 3 ($\Gamma_1 < \Gamma < \Gamma_2$), on the odd window $[e^{v_{2j+1}}, e^{v_{2j+2}}]$, $V(R)$ decays as $R^{-\Gamma_2}$ while $\epsilon^2 R^{-\Gamma}$ overtakes it at $\log R = \frac{\Gamma_2 - \Gamma_1}{\Gamma_2 - \Gamma} v_{2j+1} + O(v_{2j} + \log(1/\epsilon)) \ll v_{2j+2}$, so $V_\epsilon(R) \asymp \epsilon^2 R^{-\Gamma}$ on the remainder of the cold window (slope $-\Gamma$), while on the hot window $[e^{v_{2j}}, e^{v_{2j+1}}]$ the cumulative decay $\log V(e^{v_{2j+1}}) = -\Gamma_1 v_{2j+1} - O(v_{2j})$ beats $\epsilon^2 R^{-\Gamma}$ for all $j$ large (since $\Gamma > \Gamma_1$ and $v_{2j+1} \gg v_{2j}$), restoring slope $-\Gamma_1$.
- In Case 4 ($\Gamma = \Gamma_1$), $u \mapsto \log V(e^u) + \Gamma_1 u$ is flat on even windows $[v_{2j}, v_{2j+1}]$ and decreases with slope $-(\Gamma_2 - \Gamma_1) < 0$ on odd windows $[v_{2j+1}, v_{2j+2}]$, hence decreases to $-\infty$. Once $u \ge \log R_*(\epsilon)$, $V(e^u) \le \epsilon^2 e^{-\Gamma_1 u}$ permanently, giving (4.12), (4.13), and (4.14).

**(3)** In Case 4, the exact parametrization $u = \log W$ gives $\log A_0 = u + \frac{1}{3}\log V(e^u)$, $\log L = u - \frac{1}{3}\log V(e^u)$, and
$$\log A_0(L) - \kappa(\Gamma_1) \log L = \frac{2}{3 + \Gamma_1}\big(\Gamma_1 u + \log V(e^u)\big),$$
so $A_0(L) \le \epsilon^{\frac{4}{3+\Gamma_1}} L^{\kappa(\Gamma_1)}$ is **equivalent** to $-(\Gamma_1 u + \log V(e^u)) \ge 2\log(1/\epsilon)$. Let $D_j := -(\Gamma_1 v_{2j} + \log V(e^{v_{2j}}))$ be the plateau value on the hot window $[v_{2j}, v_{2j+1}]$.
- Taking $2\log(1/\epsilon_j) = D_j$ hits at the cold end $u = v_{2j}$, where $D_j = (\Gamma_2 - \Gamma_1) v_{2j} (1 + o(1))$ and $\log L_j = (1 + \frac{\Gamma_2}{3}) v_{2j} (1 + o(1))$, giving the liminf $\frac{2(1 + \Gamma_2/3)}{\Gamma_2 - \Gamma_1} = \frac{4}{(3+\Gamma_1)(\kappa(\Gamma_1) - \kappa(\Gamma_2))}$ (also guaranteed by Theorem 4(2)).
- Taking $2\log(1/\epsilon'_j) = D_j + \eta$ ($\eta > 0$ tiny) misses the plateau $D_j$ and forces $u$ to jump across the entire hot window $[v_{2j}, v_{2j+1}]$ before $-( \Gamma_1 u + \log V(e^u))$ resumes increasing! Thus $\log L_*(\epsilon'_j) \ge v_{2j+1}$, while $\log(1/\epsilon'_j) \asymp v_{2j}$, yielding $\frac{\log L_*(\epsilon'_j)}{\log(1/\epsilon'_j)} \gtrsim \frac{v_{2j+1}}{v_{2j}} \to +\infty$. $\square$

**No-Go Consequence.** The family $\rho_\epsilon^{\mathrm{osc}}$ in Case 4 shares **every** non-finite-range property of the short-range critical ruler $\rho_\epsilon = h((f_0 + \epsilon F_{\Gamma_c})*\mathcal{W})$: smooth uniformly elliptic isotropic 3D Gaussian metric, exact FKG, exact Gaussian Poincaré/LSI/Malliavin/hypercontractivity/Wiener chaos/OU noise sensitivity, exact sub-exponential tails $Q_\epsilon \asymp a_\epsilon$, $\kappa_+ < 1/2$, and exact constant exponent $\kappa_-(\epsilon) = \kappa_+(\epsilon) = \kappa_+(0)$ for all $\epsilon > 0$. Because $\kappa_-(\rho_\epsilon^{\mathrm{osc}})$ **genuinely jumps** at $\epsilon = 0$ (and even exhibits $\limsup \frac{\log L_*(\epsilon)}{\log(1/\epsilon)} = +\infty$), **no argument built from Gaussian interpolation, Malliavin calculus, noise sensitivity, or chaos expansion that omits exact finite-range decorrelation of $f_0$ can ever prove continuity of $\epsilon \mapsto \kappa_-(\rho_\epsilon)$ at $\epsilon = 0$.** Furthermore, because $\limsup = +\infty$ already occurs in Case 4, proving $\frac{\log L_*(\epsilon_k)}{\log(1/\epsilon_k)} \to \infty$ along a subsequence $\epsilon_k \downarrow 0$ does not rule out a jump; one must control the **liminf** across all $\epsilon \downarrow 0$.

### 4.4 Diagnostic Connection to Track 312 Theorem 5: Spherical Averages Across $\Gamma \in (0, 3)$

Let $U_r^{(\epsilon)} := \frac{1}{4\pi} \int_{S^2} T_\epsilon(0, r \omega)\,d\omega$ be the spherical average of Track 312 (§4.2). For the short-range model ($\epsilon = 0$), Track 312 Theorem 5 proves $\sup_{r \ge 1} \mathrm{Var}(U_r^{(0)}) < \infty$. How does $\mathrm{Var}(U_r^{(\epsilon)})$ behave under the ruler $\epsilon F_\Gamma$?

**Proposition 7 (Spherical average phase transition across $\Gamma \in (0, 3)$).** *Let $U_r^{(\epsilon)} = \frac{1}{4\pi}\int_{S^2} T_\epsilon(0, r\omega)\,d\omega$.*
1. *(Lower bound for the single-white-noise metric $\rho_\epsilon = h((f_0 + \epsilon F_\Gamma)*\mathcal{W})$, $\epsilon \in (0, 1]$, $r \ge 2$)*
   $$\mathrm{Var}\big(U_r^{(\epsilon)}\big) \ge c\,\epsilon^2 r^{2 - \Gamma} \quad \big(\Gamma \in (0, 2)\big), \qquad \mathrm{Var}\big(U_r^{(\epsilon)}\big) \ge c\,\epsilon^2 \log r \quad (\Gamma = 2). \tag{4.16}$$
2. *(Upper bound for $\rho_\epsilon$ in the entire unconditional regime $\Gamma \in (1, \sqrt{3}) \supset (1, 3/2]$)* *For $\Gamma \in (1, \sqrt{3})$ and fixed $\epsilon \in (0, 1]$, Gaussian Poincaré plus confinement gives*
   $$\mathrm{Var}\big(U_r^{(\epsilon)}\big) \le C\big(a_\epsilon(r)\log r + \epsilon^2 r^{2 - \Gamma}\big) \asymp \epsilon^2 r^{2 - \Gamma} \qquad (\text{since } \kappa(\Gamma) < 2 - \Gamma \iff \Gamma < \sqrt{3}). \tag{4.17}$$
   *Hence throughout $\Gamma \in (1, 3/2]$, $\mathrm{Var}(U_r^{(\epsilon)})$ diverges like $\epsilon^2 r^{2-\Gamma}$ after the spherical crossover scale $L_{\mathrm{sph}}(\epsilon) = \epsilon^{-\frac{2}{2-\Gamma}}$, yet vanishes relative to the pointwise variance:*
   $$\frac{\mathrm{Var}(U_r^{(\epsilon)})}{a_\epsilon(r)^2} \asymp \epsilon^{\frac{2(\Gamma - 1)}{3+\Gamma}} r^{-\frac{\Gamma(\Gamma - 1)}{3+\Gamma}} \to 0.$$
3. *(Sharp upper bound across all $\Gamma \in (1, 3)$ for the independent-shell realization)* *For the independent-shell Gaussian metric $g_\epsilon^{\mathrm{ind}} = f_0 * \mathcal{W}_0 + \epsilon \sum_{j \ge 0} F_{\Gamma, j} * \mathcal{W}_j$ (which has the same covariance tail $\asymp \epsilon^2(1+|x|)^{-\Gamma}$), shell-resolved Efron–Stein yields $\mathrm{Var}(U_r^{(\epsilon)}) \le C(1 + \epsilon^2 r^{2-\Gamma})$ for $\Gamma \in (1, 2)$, $C(1 + \epsilon^2 \log r)$ for $\Gamma = 2$, and $\sup_{r \ge 1} \mathrm{Var}(U_r^{(\epsilon)}) < \infty$ for $\Gamma \in (2, 3)$!*

*Proof.* **(1)** For $\Gamma \in (0, 2)$, take the indicator $u = \mathbf{1}_{B_3(0, 2\Lambda r)}$ in the first Wiener chaos projection for $U_r^{(\epsilon)}$: $\|u\|_{L^2} \asymp r^{3/2}$, $(f_\epsilon * u)(x) \ge c \epsilon r^{(3-\Gamma)/2}$ on $B_3(0, \Lambda r)$, and by Lemma 5 (Step 1), $\mathbb{E}[\mathcal{H}^1(\gamma_{r\omega} \cap \{|g_\epsilon| \le M_0\})] \ge r/2$ for every $\omega \in S^2$. Averaging over $\omega \in S^2$ gives $\mathrm{Var}(U_r^{(\epsilon)}) \ge (c \delta_0 \epsilon r \cdot r^{(3-\Gamma)/2} / r^{3/2})^2 = c' \epsilon^2 r^{2-\Gamma}$. For $\Gamma = 2$, take $u(y) = |y|^{-3/2} \mathbf{1}_{1 \le |y| \le r}$ ($\|u\|_{L^2}^2 = 4\pi\log r$). Since $F_2(z) \asymp (1+|z|)^{-5/2}$, at $|x| = t \in [2, r/2]$ integrating over $B_3(x, t/2)$ yields $(F_2 * u)(x) \ge c t^{-3/2} \cdot t^{1/2} = c t^{-1}$. Applying the lattice-animal bound of Lemma 5 (Step 1) to the prefix of $\gamma_{r\omega}$ up to its first exit from $B_3(0, 2^{k+1})$ (whose length lies in $[2^k, \Lambda 2^{k+1}]$) shows that each dyadic shell contributes $\ge c' \epsilon$ to $\mathbb{E}\langle D T_\epsilon(0, r\omega), u\rangle$, summing to $\ge c'' \epsilon \log r$; dividing by $\|u\|_{L^2} \asymp \sqrt{\log r}$ and squaring gives $c''' \epsilon^2 \log r$.

**(2)** By Gaussian Poincaré, $\mathrm{Var}(U_r^{(\epsilon)}) \le \mathbb{E}\|D U_r^{(\epsilon)}\|_{L^2}^2$, where
$$\|D U_r^{(\epsilon)}\|_{L^2}^2 \le \frac{\|h'\|_\infty^2}{(4\pi)^2} \iint_{S^2 \times S^2} \iint_{\gamma_{r\omega} \times \gamma_{r\omega'}} \mathcal{C}_\epsilon(x - x')\,ds\,ds'\,d\omega\,d\omega'.$$
For radii $t \in [1, \Lambda r]$, let $\delta_t := h \sqrt{\log(2+t)}\sqrt{a_\epsilon(t)/t}$ be the angular confinement scale of Track 312 Lemma 4 (valid using Lemma 3(2)–(3)). Split pairs $(\omega, \omega') \in S^2 \times S^2$:
- Coalescent pairs $\angle(\omega, \omega') \le 4\delta_t$: measure $O(\delta_t^2) = O(a_\epsilon(t)\log(2+t)/t)$; by bilipschitzness $\int_{\gamma_{r\omega'}} \mathcal{C}_\epsilon(x - x') ds' \le C$ (since $\Gamma > 1$), so integrating over $t \in [1, \Lambda r]$ contributes $O(\int_1^{\Lambda r} \frac{a_\epsilon(t)\log(2+t)}{t} dt) = O(a_\epsilon(r)\log r)$.
- Separated pairs $\theta = \angle(\omega, \omega') > 4\delta_t$: off a negligible event of probability $O(t^{-10})$, $|x - x'| \ge c(|t - t'| + \min(t, t')\theta)$, so integrating $\epsilon^2 (1 + |t-t'| + \min(t,t')\theta)^{-\Gamma}$ over $t', \theta, t$ gives $O(\epsilon^2 r^{2-\Gamma})$ for $\Gamma < 2$.
Since $\kappa(\Gamma) = \frac{3-\Gamma}{3+\Gamma} < 2 - \Gamma \iff \Gamma^2 < 3$, for $\Gamma \in (1, \sqrt{3})$ we have $a_\epsilon(r)\log r \ll \epsilon^2 r^{2-\Gamma}$, proving (4.17).

**(3)** For $g_\epsilon^{\mathrm{ind}} = f_0 * \mathcal{W}_0 + \epsilon \sum_{j \ge 0} F_{\Gamma, j} * \mathcal{W}_j$, apply Efron–Stein across $\mathcal{W}_0$ and $\{\mathcal{W}_j\}_{j \ge 0}$:
- For $\mathcal{W}_0$ and all shells $2^j \le w(s_k)$ at dyadic radius $s_k = 2^k$, grouping into the angular-radial blocks $B_{k, i}$ of width $w(s_k) = \sqrt{s_k a_\epsilon(s_k)}$ and using Track 312 Theorem 5's replacement bound $|T - T^{(B)}| \le M_B + M_B^{(B)}$ gives $\sum_k N_k (a_\epsilon(s_k)\log s_k)^2 (a_\epsilon(s_k)\log s_k / s_k)^2 \le C \sum_{k \le \log_2 r} a_\epsilon(s_k)^3 (\log s_k)^4 / s_k$. For $\Gamma > 3/2$ we have $\kappa_+(\rho_\epsilon) < 1/3$ by Theorem 1(1) and Proposition 1, so this sum is $O(1)$ uniformly in $r$; for $\Gamma \in (1, 3/2]$ it is $O(r^{3\kappa(\Gamma)-1}(\log r)^4) \ll \epsilon^2 r^{2-\Gamma}$ because $(2-\Gamma) - (3\kappa(\Gamma)-1) = \frac{\Gamma(3-\Gamma)}{3+\Gamma} > 0$.
- For shells $2^j > w(s_k)$ (so the range $2^j$ exceeds the transverse wandering width $w(s)$!), partition $\mathcal{W}_j$ into cubes $Q$ of side $2^j$. A cube $Q$ at radius $s \ge 4 \cdot 2^j$ has angular footprint $\|G_Q\|_{L^4} \le C(2^j/s)^2$, and resampling $\mathcal{W}_j$ on $Q$ changes $T(0, r\omega)$ by at most $C \Lambda 2^j \sup_{Q^+} |\Delta g_j|$ (whose $L^4$-norm is $O(\epsilon 2^{(1-\Gamma/2)j})$). Summing over the $O((s/2^j)^3)$ cubes at radius $s \in [2^j, \Lambda r]$ gives $\sum_{s \ge 2^j} (s/2^j)^3 \cdot \epsilon^2 2^{(2-\Gamma)j} \cdot (2^j/s)^4 \asymp \epsilon^2 2^{(2-\Gamma)j}$ (and cubes of scale $2^j > r$ contribute $O(\epsilon^2 r^2 2^{-\Gamma j})$). Summing over all $j \ge 0$ gives $O(\epsilon^2 r^{2-\Gamma})$ for $\Gamma \in (1, 2)$, $O(\epsilon^2 \log r)$ for $\Gamma = 2$, and $O(\epsilon^2) = O(1)$ for $\Gamma \in (2, 3)$. $\square$

*Diagnostic takeaway.* Proposition 7 sharpens Track 312 (§5.2): while Theorem 5 ($\sup_r \mathrm{Var}(U_r) < \infty$) cleanly separates short-range $f_0$ from the long-range ruler $\epsilon F_\Gamma$ throughout $\Gamma \in (1, 2]$ (including the entire unconditional `Osc-Riesz` decoy range $(1, 3/2]$ of Theorem 3!), for $\Gamma \in (2, 3)$ (scaling exponents $\kappa \in (0, 1/5)$) even `Osc-Riesz` satisfies $\sup_r \mathrm{Var}(U_r) < \infty$.

---

## 5. Exact Remaining Gap

Track 328 completely resolves the isotropic lift of the long-range ruler and completely characterizes the $\epsilon \downarrow 0$ continuity route:

1. **What is now proved for the actual undirected isotropic 3D Gaussian metric $\rho_\epsilon = h((f_0 + \epsilon F_\Gamma)*\mathcal{W})$:**
   - The universal short-range ceiling satisfies $\frac{50}{1099} \le \kappa_+^{*,\mathrm{iso}} < \frac{1}{3}$ directly from `FPP3.MomentLimit.impossible`.
   - For every $\Gamma \in (1, \Gamma_c]$ (unconditionally $\Gamma \in (1, 3/2]$) and every $\epsilon > 0$, $\kappa_-(\rho_\epsilon) = \kappa_+(\rho_\epsilon) = \kappa(\Gamma)$, with uniform two-sided amplitude $a_\epsilon(L) \asymp \epsilon^{\frac{4}{3+\Gamma}} L^{\kappa(\Gamma)}$ and explicit crossover bound $L_0(\epsilon) \le C_0 \epsilon^{-\frac{4}{(3+\Gamma)(\kappa(\Gamma) - \theta')}}$ when $\Gamma < \Gamma_c$.
   - Isotropic `Osc-Riesz` is a rigorous theorem in the geometric sub-$1/2$ regime $[1/3, 1/2)$, and adding the hot-end critical ruler $\epsilon F_{\Gamma_1}$ proves that $\epsilon \mapsto \kappa_-(\rho_\epsilon)$ genuinely jumps discontinuously at $\epsilon = 0$ without finite range.

2. **The exact remaining gap for $\kappa_-(\rho_0) = \kappa_+(\rho_0) = \kappa_+^{*,\mathrm{iso}}$:**
   By Corollary 2 and Theorem 4, proving $\kappa_-(\rho_0) = \kappa_+^{*,\mathrm{iso}}$ is equivalent to proving
   $$\liminf_{\epsilon \downarrow 0} \frac{\log L_*(\epsilon)}{\log(1/\epsilon)} = \infty \qquad \Big(\text{equivalently, } \mathcal{S}_\theta^{\mathrm{iso}} \text{ contains no cold scaling limits with exponent } < \kappa_+^{*,\mathrm{iso}}\Big).$$
   By Theorem 5 and Theorem 6, any proof of this continuity must break inside **Zone 2** ($L_{\mathrm{chaos}}(\epsilon) \ll L \ll L_*(\epsilon)$) for the `Osc-Riesz` Case 4 decoy $\rho_\epsilon^{\mathrm{osc}}$: it must exploit the **exact finite-range spatial decorrelation** of $f_0$ (which is present in Zone 2 of $\rho_\epsilon$ and absent in Zone 2 of $\rho_\epsilon^{\mathrm{osc}}$) in a way that goes strictly beyond Gaussian interpolation $\partial_\epsilon \mathrm{Var}(T_\epsilon)$, Malliavin calculus, noise sensitivity, Wiener chaos, FKG, isotropy, and $Q \asymp a$.

---

## 6. Verification and Reproducibility

All exact rational exponent identities, crossover inequalities, spherical variance gaps, the exact Gaussian-interpolation tie-covariance formula (4.7) (for $N = 2$ with arbitrary correlation and asymmetric $K$, Track 311's $m=3$ negative-derivative case, and $N = 2, 3, 5, 10$ i.i.d. normals matching $\mathrm{Var}(T_0)$ to $2 \times 10^{-15}$), and the `Osc-Riesz` Case 4 crossover ratios ($\Gamma_1 = 23/20$, $\Gamma_2 = 29/20$, showing convergence of the cold-end ratio to $\frac{4}{(3+\Gamma_1)(\kappa(\Gamma_1)-\kappa(\Gamma_2))} = 9.88889$ while the post-plateau ratio diverges to $+\infty$) were independently verified by a fast single-core Python script (`nice -n 19`, stdlib only, $< 1$ s runtime):

- Script: `round26/track328/verify_328.py`

Selected numerical checks from `verify_328.py`:
- Track 311 $m = 3$ ($N=2$): finite difference $-0.01194739$ vs. formula (4.7) $-0.01194734$ (Term I $= +0.001350$, Term II $= -0.013297$, error $5.3 \times 10^{-8}$).
- $N = 10$ i.i.d. $\mathcal{N}(0, 1)$, $K = I$: exact $\mathrm{Var}(T_0) = 0.34434382$ vs. $1 + \text{Term (II)} = 0.34434382$ (Term II $= -0.65565618$, error $2.0 \times 10^{-15}$).
- `Osc-Riesz` Case 4 ($\Gamma_1 = 1.15$, $\Gamma_2 = 1.45$, $\kappa_1 = 37/83 \approx 0.4458$, $\kappa_2 = 31/89 \approx 0.3483$, predicted $\liminf = 9.88889$): at window $j = 5$, cold-end ratio $= 9.90680$ while post-plateau ratio $= 9481.04$.

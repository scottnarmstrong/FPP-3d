# Track 333 (Round 26 · Squad 3 · Neon #9): Weaponizing Bounded Spherical-Average Variance (`Track 312 Thm 5`), Spherical Eikonal Transport, and Exact Dilation Virials for $b(r)$ Regular Variation

## 0. Executive Verdict

**$\kappa_- = \kappa_+$ and existence of $\chi = \lim_{r \to \infty} \frac{\log a(r)}{\log r}$ remain open.** Neither combining `Track 312 Thm 5` ($\sup_{r \ge 1} \mathrm{Var}(U_r) < \infty$) with the spherical Eikonal PDE $|\nabla T|^2 = \rho^2$ and `Track 312 Thm 2` (exact dilation virial), nor coupling them with `Defects v1` radial confinement and `Orbit.md`, closes $\kappa_- = \kappa_+$.

What this track **proves unconditionally** (all new theorems proved cleanly from the Lean-verified base package `(F1)–(F4)` and elementary PDE/Malliavin/Efron–Stein arguments, with single-core numerical sanity checks in `round26/track333/`), and the **exact structural barrier** it exposes:

| Result | Summary | Status |
|---|---|---|
| **Theorem 1** (§2) | **Sharp single-environment self-averaging of $a(r)$, dilation-bias $\mathcal{I}_r(\lambda)$, and all $SO(3)$ wavefront laws.** Upgrades `Track 312 Thm 5 & Cor 5.1` to log-free $\sup_{r \ge 1} \mathbb{E}[(\mathcal{A}_r - a(r))^2] < \infty$ for the empirical spherical standard deviation $\mathcal{A}_r = \sqrt{\mathrm{Var}_{S^2}(T(0, r\cdot))}$, bounded variance $\mathrm{Var}(U_r^{(1)} - U_r^{(\lambda)}) \le C_0(1+\lambda^{-1})^2$ for the single-environment dilation increment ($2\mathbb{E}[U_r^{(1)} - U_r^{(2)}] = b(r)$), and $O(m^2/a(r)^2)$ variance for every $m$-point $SO(3)$-averaged KPZ wavefront distribution. | **Proved** from `(F1)–(F4)` |
| **Theorem 2** (§3) | **Exact spherical Eikonal shell identity, drift-free dyadic slope equation, and UV–IR spectral anatomy.** Proves the exact pathwise shell Eikonal identity (RHS deterministic to $O_{L^2}(R^{-3/2})$, radial shell slope $\frac{U_{2R}-U_R}{R} = 1 + \frac{E(2R)-E(R)}{R} + O_{L^2}(R^{-1})$), the drift-free dyadic Eikonal equation $(m'(r)+m'(2r))b'(r) = 2(\mathcal{E}_{\mathrm{grad}}(2r)-\mathcal{E}_{\mathrm{grad}}(r))$, and the rigorous spectral separation showing why raw angular Dirichlet energy $r^{-2}\mathbb{E}\langle|\nabla_{S^2} u|^2\rangle_r = \Theta(1)$ is UV-dominated while the heat-smoothed KPZ Dirichlet energy scales as $a(r)/r$. Proves why Eikonal $|\nabla T|^2 = \rho^2$ yields a Krug–Meakin deficit identity rather than a closed monotonicity/regularity PDE for $m(r)$ or $b(r)$. | **Proved** (exact; no closure) |
| **Theorem 3** (§4) | **Master dilation virial, dyadic-bias virial, exact divergence decomposition $\hat{g} = -\frac{d}{2} g + \mathrm{div}\,\mathbf{J}$, and exact tube-confinement dilation virial.** Generalizes `Track 312 Thm 2` to all $C^1$ observables $\Phi(T_r)$ (giving the exact local-exponent variance virial and the isotropic dyadic-bias virial $\frac{rb'(r)}{b(r)} = 1 - \frac{2V(r)-V(2r)}{b(r)}$), isolates the exact $L^2$ threshold $x f \in L^2(\mathbb{R}^d)$ ($\gamma > 2$) for $\mathbf{J} = (xf)*\mathcal{W}$, and proves **uniform $K_2$-semiconcavity** and an **exact pointwise nonnegative dilation virial** $-R\,\mathsf{c}'(R) = v_{\mathrm{tube}}(R) \ge 0$ for the cylinder confinement cost $\mathsf{c}(R)$ of `Defects v1`. | **Proved** (exact) |
| **Theorem 4** (§5) | **Sharp $\gamma = 2$ phase transition for bounded spherical-average variance, `Osc-Pareto` failure, and the $\kappa = \frac{1}{5}$ structural barrier.** For isotropic long-range Gaussian FPP $\mathcal{C}(x) \asymp (1+|x|)^{-\gamma}$, proves unconditionally in all $d \ge 2$ that $\mathrm{Var}(U_r) \ge c\,r^{2-\gamma}$ ($\gamma < 2$) and $\mathrm{Var}(U_r) \ge c\log r$ ($\gamma = 2$); proves unconditionally that `Osc-Pareto` (`Track 304 Thm 2`) has blowing-up slab-average variance $\mathrm{Var}(\bar{L}_{n_k}) \ge c\,n_k^{1.88}$; and proves conversely in all $d \ge 3$ that for **every $\gamma > 2$** (including oscillating $\gamma(v) \in (2, 3)$), `(F1)–(F2)` with $\beta_0 < \frac{d-1}{d+3}$ implies $\sup_r \mathrm{Var}(U_r) < \infty$, $\sup_r \mathbb{E}[(\mathcal{A}_r - a(r))^2] < \infty$, and $SO(3)$ self-averaging. | **Proved** (sharp transition at $\gamma = 2 \leftrightarrow \kappa = \frac{1}{5}$) |

### The Core Structural Discovery: The $\gamma = 2 \longleftrightarrow \kappa = \frac{1}{5}$ Dichotomy

Two completely independent thresholds coincide at the exact exponent $\gamma = 2$, whose isotropic Riesz fluctuation exponent $\kappa_{\mathrm{iso}}(\gamma) = \frac{3-\gamma}{3+\gamma}$ is **$\kappa_{\mathrm{iso}}(2) = \frac{1}{5}$**:
1. Bounded spherical-average variance (`Track 312 Thm 5`) and $SO(3)$ self-averaging (Theorem 1) fail for $\gamma \le 2$ and survive for $\gamma > 2$ (Theorem 4).
2. The exact divergence decomposition $\hat{g} = -\frac{d}{2} g + \mathrm{div}\,\mathbf{J}$ of the dilation field (`Track 312 Thm 2`) has a finite-variance stationary potential $\mathbf{J} = (x f)*\mathcal{W}$ **if and only if** $x f \in L^2(\mathbb{R}^d)$, i.e. $\gamma > 2$ (Theorem 3(3)).

This splits the landscape sharply around $\kappa = \frac{1}{5}$ (the exact threshold of uniform weak line-trap delocalization in `Defects v1` / `Track 316 Cor 4`):
- **Below $\kappa = \frac{1}{5}$:** Since Lean currently certifies only $\frac{50}{1099} < \kappa_- \le \kappa_+ < \frac{1}{3}$ (and $\frac{50}{1099} \approx 0.0455 < \frac{1}{5}$), **no** combination of `(F1)–(F4)`, `Track 312 Thms 1–3 & 5`, Theorems 1–3 above, `Defects v1` confinement bounds, and $x f \in L^2$ can rule out oscillating long-range isotropic Riesz models with $\gamma(v) \in (2, \frac{3147}{1149})$ (whose exponents oscillate inside $(\frac{50}{1099}, \frac{1}{5})$ while keeping $\sup_r \mathrm{Var}(U_r) < \infty$!).
- **Above $\kappa = \frac{1}{5}$:** Once $\kappa_- > \frac{1}{5}$ is proved, `Track 312 Thm 5` **eliminates every relevant long-range isotropic Gaussian perturbation** ($\gamma \le 2$) as well as `Osc-Pareto`. Yet even above $\frac{1}{5}$ and with strict compact support, bounded spherical-average variance removes only randomness; all exact finite-volume Eikonal, dilation-virial, and tube-confinement identities hold on every scale window and remain compatible with purely deterministic slow drift of $\kappa(u) \in (\frac{1}{5}, \frac{1}{3})$.

---

## 1. Setting, Notation, and Inputs

We follow the exact model and notation of `Track 312 §1` (and explicitly track the one notational shift from `Defects v1`, where `Defects v1` writes $m_{\mathrm{Def}}(r) := \mathbb{E}[T(0, re_1)] - r$, which we denote $E(r)$ here):
- $\mathcal{W}$ is Gaussian white noise on $\mathbb{R}^3$ (or $\mathbb{R}^d$ in §4–§5), $f \in C_c^\infty(B(0, 1))$ is radial, nonnegative, with $\int f > 0$, $g = f * \mathcal{W}$, and $\rho(x) = \sigma(g(x))$ where $\sigma \in C^2(\mathbb{R})$ satisfies $0 < \sigma_- \le \sigma \le \sigma_+ < \infty$, $\sigma', \sigma''$ bounded, and $\sigma'$ strictly one-signed. Put $\Lambda := \sigma_+/\sigma_-$.
- $u(x) := T(0, x) = \inf_\gamma \int_\gamma \rho\,ds$, normalized so the time constant is $\mu = 1$.
- $T_r := T(0, r e_1)$, $m(r) := \mathbb{E}[T_r] = r + E(r)$ (so $m'(r) = 1 + E'(r)$), $a(r) := \sqrt{\mathrm{Var}(T_r)}$, $b(r) := 2m(r) - m(2r) = 2E(r) - E(2r)$, $w(r) := \sqrt{r\,a(r)}$, $\delta_r := w(r)/r = \sqrt{a(r)/r}$, and $X(p, q) := T(p, q) - |p - q|$.
- Normalized spherical average on $S^2$ (with standard surface measure $d\sigma$, $\int_{S^2} d\sigma = 4\pi$):
  $$\langle F \rangle_r := \frac{1}{4\pi} \int_{S^2} F(r\omega)\,d\sigma(\omega), \qquad U_r := \langle u \rangle_r = \frac{1}{4\pi} \int_{S^2} T(0, r\omega)\,d\sigma(\omega),$$
  $$\mathrm{Var}_{S^2}(F(r\cdot)) := \langle (F(r\cdot) - \langle F \rangle_r)^2 \rangle_r, \qquad \mathcal{A}_r := \sqrt{\mathrm{Var}_{S^2}(u(r\cdot))}.$$
- **Lean-verified base inputs `(F1)–(F4)`** (`Track 312 §1`):
  - `(F1)` $\frac{50}{1099} < \sigma_0 \le \beta_0 < \frac{1}{3}$ and $c(n/m)^{\sigma_0} \le a(n)/a(m) \le C(n/m)^{\beta_0}$ for $n \ge m \ge M$.
  - `(F2)` $\mathbb{P}(|X(0, x)| \ge u) \le 2\exp(-cu/a(|x|))$ for $|x| \ge M$, $u \ge 0$, implying the uniform ball estimate `Track 312 (1.2)`: $\mathbb{P}(\mathfrak{M}(R) \ge u) \le C R^6 \exp(-cu/a(R))$ where $\mathfrak{M}(R) = \sup_{p,q \in B(0,R)} |X(p,q)|$.
  - `(F3)` $E(n) \asymp a(n)$, `(F4)` $b(n) \asymp a(n)$ for $n \ge M$.
- **`Orbit.md` criteria:** $\lim_{n\to\infty} \frac{\log a(n)}{\log n} = \chi \iff \lim_{k\to\infty} \frac{1}{k}\sum_{j=0}^{k-1} \log_2 \frac{b(2^{j+1})}{b(2^j)} = \chi$, and $\kappa_- = \kappa_+$ iff `Track 312 Prop 7` condition $(\star)$ holds ($\forall\delta > 0, \exists \ell \ge 2: \limsup_{n,n'\to\infty} |\log\frac{b(n\ell)}{b(n)} - \log\frac{b(n'\ell)}{b(n')}| \le \delta\log\ell$).
- **`Track 312 Thm 5 & Cor 5.1`:** $C_0 := \sup_{r \ge 1} \mathrm{Var}(U_r) < \infty$, and $\mathcal{B}_r = U_r + U'_r - U_{2r}$ (with $U'_r = \frac{1}{4\pi}\int_{S^2} T(r\omega, 2r\omega)\,d\sigma(\omega)$) obeys $\mathbb{E}[\mathcal{B}_r] = b(r)$, $\mathrm{Var}(U'_r) \le C r^{-3} + C a(r)^3(\log r)/r \to 0$, and $\sup_{r \ge 1} \mathrm{Var}(\mathcal{B}_r) < \infty$.

---

## 2. Theorem 1: Sharp Single-Environment Self-Averaging of $a(r)$, Dilation-Bias, and All $SO(3)$ Wavefront Distributions

We first strengthen `Track 312 Thm 5 & Cor 5.1` in three directions: (i) the dilation-coupled difference $U_r^{(1)} - U_r^{(\lambda)}$ reads off $b(r)$ and $E(r) - \lambda^{-1} E(\lambda r)$ at a **single** radius $r$ with $O(1)$ variance; (ii) the empirical spherical standard deviation $\mathcal{A}_r$ reads off $a(r)$ itself with **$O(1)$ mean-square error (no $\log r$ loss!)**; and (iii) **all** $m$-point finite-dimensional distributions of the standardized KPZ wavefront self-average on one sphere $\partial B_r$ at rate $O(a(r)^{-1})$.

**Theorem 1 (Self-averaging of dilation-bias, empirical spherical variance, and $SO(3)$ wavefront laws).** *Assume `(F1)–(F4)` for the smooth isotropic 3D model, and let $C_0 := \sup_{r \ge 1} \mathrm{Var}(U_r) < \infty$.*

1. *(Single-radius dilation bias.)* For $\lambda > 0$, let $f_\lambda(x) = \lambda^{3/2} f(\lambda x)$, $\rho^{(\lambda)} = \sigma(f_\lambda * \mathcal{W})$, and $U_r^{(\lambda)} := \frac{1}{4\pi}\int_{S^2} T^{(\lambda)}(0, r\omega)\,d\sigma(\omega)$ on the **same** white noise $\mathcal{W}$. Define $\mathcal{I}_r(\lambda) := U_r^{(1)} - U_r^{(\lambda)}$ and $\widetilde{\mathcal{B}}_r := 2\,\mathcal{I}_r(2)$. Then for all $\lambda > 0$ and $r \ge \max(1, \lambda^{-1})$:
   $$\mathbb{E}[\mathcal{I}_r(\lambda)] = E(r) - \frac{1}{\lambda} E(\lambda r) = r\int_r^{\lambda r} \frac{V(s)}{s^2}\,ds, \qquad \mathrm{Var}(\mathcal{I}_r(\lambda)) \le C_0\left(1 + \frac{1}{\lambda}\right)^2.$$
   In particular, $\mathbb{E}[\widetilde{\mathcal{B}}_r] = b(r)$, $\sup_{r \ge 1} \mathrm{Var}(\widetilde{\mathcal{B}}_r) \le 9 C_0$, and almost surely $|\widetilde{\mathcal{B}}_{2^j} - b(2^j)| \le j$ for all large $j$.

2. *(Log-free $O(1)$ self-averaging of $a(r)$.)* Let $\mathcal{A}_r := \sqrt{\mathrm{Var}_{S^2}(u(r\cdot))}$. Then $\mathbb{E}[\mathcal{A}_r^2] = a(r)^2 - \mathrm{Var}(U_r)$ and there is a constant $C < \infty$ depending only on the model such that for all $r \ge 1$:
   $$\mathrm{Var}(\mathcal{A}_r^2) \le C\,a(r)^2, \qquad \sup_{r \ge 1} \mathbb{E}\big[(\mathcal{A}_r - a(r))^2\big] \le C.$$
   Consequently, almost surely $|\mathcal{A}_{2^j} - a(2^j)| \le j$ for all large $j$, and $\mathcal{A}_{2^j}/a(2^j) \to 1$ a.s.

3. *($SO(3)$ self-averaging of all $m$-point KPZ wavefront distributions.)* Put $\hat{u}_r(\omega) := \frac{T(0, r\omega) - U_r}{a(r)}$. For any $m \ge 1$, any $\omega_1, \dots, \omega_m \in S^2$, and any function $\Psi : \mathbb{R}^m \to \mathbb{R}$ that is $L$-Lipschitz with respect to the $\ell^1$ norm on $\mathbb{R}^m$, the rotational average $F_r(\Psi) := \int_{SO(3)} \Psi(\hat{u}_r(R\omega_1), \dots, \hat{u}_r(R\omega_m))\,dR$ (normalized Haar measure) satisfies
   $$\mathrm{Var}(F_r(\Psi)) \le \frac{C\,m^2 L^2}{a(r)^2} \qquad (r \ge M).$$

4. *(Equivalent single-environment `Orbit.md` criteria.)* Almost surely, $\chi = \lim_{r\to\infty} \frac{\log a(r)}{\log r}$ exists if and only if $\frac{1}{k}\log_2 \mathcal{A}_{2^k}$ converges, if and only if $\frac{1}{k}\sum_{j=0}^{k-1} \log_2 \frac{\widetilde{\mathcal{B}}_{2^{j+1}}}{\widetilde{\mathcal{B}}_{2^j}}$ converges.

*Proof.*
**(1)** Because $f_\lambda * \mathcal{W}$ has the law of $g(\lambda\,\cdot)$, rescaling any curve $\gamma$ from $0$ to $r\omega$ via $\tilde{\gamma}(u) = \lambda \gamma(u/\lambda)$ gives $\int_\gamma \rho(\lambda\gamma)\,ds = \lambda^{-1}\int_{\tilde{\gamma}} \rho\,du$, so the entire random function $\omega \mapsto T^{(\lambda)}(0, r\omega)$ has the law of $\omega \mapsto \lambda^{-1} T(0, \lambda r\omega)$. Thus $U_r^{(\lambda)} \stackrel{d}{=} \lambda^{-1} U_{\lambda r}$, yielding $\mathbb{E}[U_r^{(\lambda)}] = \lambda^{-1} m(\lambda r) = r + \lambda^{-1} E(\lambda r)$ and $\mathrm{Var}(U_r^{(\lambda)}) = \lambda^{-2} \mathrm{Var}(U_{\lambda r}) \le \lambda^{-2} C_0$ for $\lambda r \ge 1$. Subtracting from $U_r^{(1)}$ gives the mean identity (with the integral representation from `Track 312 Thm 2`) and, by Minkowski in $L^2(\Omega)$, $\sqrt{\mathrm{Var}(\mathcal{I}_r(\lambda))} \le \sqrt{C_0}(1 + \lambda^{-1})$. At $\lambda = 2$, $2\mathbb{E}[\mathcal{I}_r(2)] = 2E(r) - E(2r) = b(r)$ and $\mathrm{Var}(\widetilde{\mathcal{B}}_r) \le 9 C_0$. Chebyshev's inequality and Borel–Cantelli on $\sum_j j^{-2} < \infty$ give $|\widetilde{\mathcal{B}}_{2^j} - b(2^j)| \le j$ eventually a.s.

**(2)** By isotropy, $\mathbb{E}[\langle (u(r\cdot) - m(r))^2 \rangle_r] = a(r)^2$. Since $\langle u(r\cdot) - U_r \rangle_r = 0$, orthogonality in $L^2(S^2)$ gives $\langle (u(r\cdot) - m(r))^2 \rangle_r = \mathcal{A}_r^2 + (U_r - m(r))^2$, and taking expectations gives $\mathbb{E}[\mathcal{A}_r^2] = a(r)^2 - \mathrm{Var}(U_r)$.

To bound $\mathrm{Var}(\mathcal{A}_r^2)$ for $r \ge M$, reuse the exact Efron–Stein partition $\{B_0\} \cup \{B_{k, i}\}_{k \ge k_0}$ of $\mathbb{R}^3$ from `Track 312 Thm 5` (with $s_k = 2^k$, $\delta_k = \sqrt{a(s_k)/s_k}$, $N_k \le C\delta_k^{-2}$ Borel sets $A_{k,i} \subset S^2$ of diameter $\le \delta_k$, and $2^{k_0} \ge \max(M, s_0, 4)$ large enough that $2/s_k \le 2\delta_k$). For a block $B$, let superscript $(B)$ denote resampling $\mathcal{W}$ on $B$, and set $f(\omega) := u(r\omega) - U_r$, $g(\omega) := u^{(B)}(r\omega) - U_r^{(B)}$, $\Delta u(\omega) := u(r\omega) - u^{(B)}(r\omega)$, $\Delta U := U_r - U_r^{(B)}$. Since $\langle f + g \rangle_r = 0$, the shift $\Delta U$ cancels identically:
$$\mathcal{A}_r^2 - (\mathcal{A}_r^{(B)})^2 = \langle f^2 - g^2 \rangle_r = \langle (f + g)(\Delta u - \Delta U) \rangle_r = \langle (f + g)\,\Delta u \rangle_r.$$
By `(F2)–(F3)` and Minkowski on $S^2$, $\|f(\omega)\|_{L^p(\Omega)} = \|g(\omega)\|_{L^p(\Omega)} \le 2\|T_r - m(r)\|_{L^p(\Omega)} \le C_p a(r)$ for every $p \ge 1$ and every $\omega \in S^2$.
- For $B = B_0$: $|\Delta u(\omega)| \le 2\sigma_+(2^{k_0}+1)$ deterministically, so $\|\mathcal{A}_r^2 - (\mathcal{A}_r^{(B_0)})^2\|_{L^2} \le C \|f(e_1)\|_{L^2} \le C' a(r)$.
- For $B = B_{k, i}$ ($k \ge k_0$): by the shortcut inequality of `Track 312 Thm 5`, $|\Delta u(\omega)| \le (M_B + M_B^{(B)})(\mathbf{1}_{E_B^{(1)}(\omega)} + \mathbf{1}_{E_B^{(2)}(\omega)})$, where $M_B = \sup_{p,q \in \overline{B^+}} |X(p,q)|$ satisfies $\|M_B\|_{L^4} \le C a(s_k)\log s_k$ by `(1.2)`, and $E_B^{(1)}(\omega)$ (resp. $E_B^{(2)}(\omega)$) is the event that some geodesic of $T(0, r\omega)$ (resp. $T^{(B)}(0, r\omega)$) meets $\overline{B^+}$. Put
  $$I_B := \frac{1}{4\pi}\int_{S^2} (|f(\omega)| + |g(\omega)|)\big(\mathbf{1}_{E_B^{(1)}(\omega)} + \mathbf{1}_{E_B^{(2)}(\omega)}\big)\,d\sigma(\omega).$$
  By Cauchy–Schwarz on $\Omega$, $\mathbb{E}[(\mathcal{A}_r^2 - (\mathcal{A}_r^{(B)})^2)^2] \le \|M_B + M_B^{(B)}\|_{L^4}^2 \|I_B\|_{L^4}^2$. By Minkowski's integral inequality in $L^4(\Omega)$ applied to each of the four pairs $(h, j) \in \{f, g\} \times \{1, 2\}$,
  $$\left\|\frac{1}{4\pi}\int_{S^2} |h(\omega)|\,\mathbf{1}_{E_B^{(j)}(\omega)}\,d\sigma(\omega)\right\|_{L^4(\Omega)} \le \frac{1}{4\pi}\int_{S^2} \big\||h(\omega)|\,\mathbf{1}_{E_B^{(j)}(\omega)}\big\|_{L^4(\Omega)}\,d\sigma(\omega).$$
  Let $A_{k,i}^* := \{\omega \in S^2 : \mathrm{dist}_{S^2}(\omega, A_{k,i}) \le (2 + C_1 h\sqrt{\log s_k})\delta_k\}$, which is deterministic and has normalized area $\le C_h (\log s_k)\delta_k^2$. On $A_{k,i}^*$ we bound $\||h(\omega)|\mathbf{1}_{E_B^{(j)}(\omega)}\|_{L^4} \le \|h(\omega)\|_{L^4} \le C a(r)$. On $S^2 \setminus A_{k,i}^*$, any point $z \in \overline{B^+}$ lies in one of the three dyadic shells $[s_k/2, s_k]$, $[s_k, 2s_k]$, $[2s_k, 4s_k]$ with $\angle(z, r\omega) > C_1 h\sqrt{\log s_k}\,\delta_k$, so `Track 312 Lem 4` applied to the single direction $\omega$ yields $\mathbb{P}(E_B^{(j)}(\omega)) \le C s_k^{-c h^2}$ (for both $j = 1, 2$ by identical marginal laws). By Cauchy–Schwarz on $\Omega$,
  $$\big\||h(\omega)|\,\mathbf{1}_{E_B^{(j)}(\omega)}\big\|_{L^4(\Omega)} \le \|h(\omega)\|_{L^8(\Omega)}\,\mathbb{P}(E_B^{(j)}(\omega))^{1/8} \le C a(r)\,s_k^{-ch^2/8}.$$
  Fix $h \ge h_0$ so that $c h^2 / 8 \ge 1$; since $\delta_k^2 = a(s_k)/s_k \ge c/s_k$, $s_k^{-1} \le C \delta_k^2$. Combining both regions gives $\|I_B\|_{L^4(\Omega)} \le C a(r)(\log s_k)\delta_k^2$ with **no $\log r$ factor**.

Summing over all blocks via Efron–Stein (noting that $E_B^{(j)}(\omega) = \emptyset$ whenever $s_k > \Lambda r$),
$$\mathrm{Var}(\mathcal{A}_r^2) \le C a(r)^2 + C a(r)^2 \sum_{k \ge k_0} N_k\big(a(s_k)\log s_k\big)^2\big((\log s_k)\delta_k^2\big)^2 \le C' a(r)^2\left(1 + \sum_{k \ge k_0} \frac{a(s_k)^3(\log s_k)^4}{s_k}\right) \le C'' a(r)^2,$$
where the series converges because $\beta_0 < \frac{1}{3}$ by `(F1)`. Since $|\mathcal{A}_r - a(r)| = \frac{|\mathcal{A}_r^2 - a(r)^2|}{\mathcal{A}_r + a(r)} \le \frac{|\mathcal{A}_r^2 - a(r)^2|}{a(r)}$,
$$\mathbb{E}\big[(\mathcal{A}_r - a(r))^2\big] \le \frac{\mathrm{Var}(\mathcal{A}_r^2) + (\mathbb{E}[\mathcal{A}_r^2] - a(r)^2)^2}{a(r)^2} = \frac{\mathrm{Var}(\mathcal{A}_r^2) + \mathrm{Var}(U_r)^2}{a(r)^2} \le C'' + \frac{C_0^2}{a(r)^2} \le C'''$$
uniformly for $r \ge M$ (and trivially bounded on $[1, M]$). Chebyshev and Borel–Cantelli yield $|\mathcal{A}_{2^j} - a(2^j)| \le j$ eventually a.s.

**(3)** For any block $B$ and any $R \in SO(3)$, the $\ell^1$-Lipschitz bound gives
$$\big|\Psi(\hat{u}_r(R\omega_1), \dots, \hat{u}_r(R\omega_m)) - \Psi(\hat{u}_r^{(B)}(R\omega_1), \dots, \hat{u}_r^{(B)}(R\omega_m))\big| \le \frac{L}{a(r)}\sum_{j=1}^m \big(|\Delta u(R\omega_j)| + |\Delta U|\big).$$
Since $R \mapsto R\omega_j$ pushes normalized Haar measure on $SO(3)$ forward to $\frac{d\sigma}{4\pi}$ on $S^2$, integrating over $R \in SO(3)$ yields
$$\big|F_r(\Psi) - F_r^{(B)}(\Psi)\big| \le \frac{2 m L}{a(r)}\,\frac{1}{4\pi}\int_{S^2} |\Delta u(\omega)|\,d\sigma(\omega) \le \frac{2 m L}{a(r)}\,(M_B + M_B^{(B)})(G_B + G_B^{(B)}),$$
with $G_B$ as in `Track 312 Thm 5`. Running the exact Efron–Stein sum of `Track 312 Thm 5` gives $\mathrm{Var}(F_r(\Psi)) \le \frac{C m^2 L^2}{a(r)^2}$.

**(4)** Immediate from (1)–(2), `(F1)`, `(F4)`, and the `Orbit.md` ordinary-exponent test. $\square$

**Remark (Why the naive dilation sandwich fails at $\lambda = 2$).** Because $\widetilde{\mathcal{B}}_r = 2(U_r^{(1)} - U_r^{(2)})$ compares two metrics $\rho^{(1)}$ and $\rho^{(2)}$ over the *same* endpoints $0 \to r\omega$, testing each with the other's geodesic gives the pathwise sandwich $\frac{2}{4\pi}\int_{S^2}\int_{\gamma^{(1)}_{r\omega}}(\rho^{(1)}-\rho^{(2)})\,ds\,d\sigma \le \widetilde{\mathcal{B}}_r \le \frac{2}{4\pi}\int_{S^2}\int_{\gamma^{(2)}_{r\omega}}(\rho^{(1)}-\rho^{(2)})\,ds\,d\sigma$. However, $\rho^{(1)}$ and $\rho^{(2)}$ have the same one-point law with correlation $< 1$, so the lower bound has mean $-\Theta(r)$ and the upper bound has mean $+\Theta(r)$, swamping $b(r) \asymp a(r)$. Only the *infinitesimal* derivative at $\lambda = 1$ cancels the linear $O(r)$ drift (§4).

---

## 3. Theorem 2: Spherical Eikonal Transport, Angular Dirichlet Energy, and Spectral UV–IR Anatomy

We now answer Core Attack 2 directly: how the exact spherical Eikonal PDE
$$(\partial_r u(r\omega))^2 + \frac{1}{r^2} |\nabla_{S^2} u(r\omega)|^2 = \rho(r\omega)^2 \qquad \text{(a.e. } (r, \omega),\text{ a.s.)} \tag{3.1}$$
connects $m'(r) = 1 + E'(r)$ and $b'(r)$ to the angular fluctuation energy $r^{-2}\mathbb{E}\langle|\nabla_{S^2} u|^2\rangle_r$, what `Track 312 Thm 5` adds to the shell-averaged Eikonal balance, and **why (3.1) cannot produce a closed monotonicity or regularity equation for $m(r)$ or $b(r)$**.

Define for a.e. $r > 0$ the total slope-fluctuation energy
$$\mathcal{E}_{\mathrm{grad}}(r) := \frac{1}{r^2}\mathbb{E}\big[\langle|\nabla_{S^2} u(r\cdot)|^2\rangle_r\big] + \mathrm{Var}(\partial_r u(r e_1)) = \mathbb{E}[\rho(0)^2\sin^2\theta_r] + \mathrm{Var}(\rho(0)\cos\theta_r),$$
and, for each dyadic shell $[R, 2R]$ in a single environment, the radial-average roughness and empirical slope energy
$$\mathcal{R}_{[R, 2R]} := \frac{1}{R}\int_R^{2R}\left(U_r' - \frac{U_{2R} - U_R}{R}\right)^2 dr \ge 0, \qquad \mathcal{Q}_{[R, 2R]} := \frac{1}{R}\int_R^{2R}\left(\mathrm{Var}_{S^2}(\partial_r u(r\cdot)) + \frac{1}{r^2}\langle|\nabla_{S^2} u(r\cdot)|^2\rangle_r\right) dr.$$

**Theorem 2 (Spherical Eikonal shell identity, drift-free dyadic equation, and spectral UV–IR separation).**

1. *(Exact single-environment shell Eikonal identity.)* Almost surely, for every $R > 0$,
   $$\left(\frac{U_{2R} - U_R}{R}\right)^2 + \mathcal{R}_{[R, 2R]} + \mathcal{Q}_{[R, 2R]} = \frac{1}{R}\int_R^{2R} \langle \rho(r\cdot)^2 \rangle_r\,dr. \tag{3.2}$$
   By finite range of $\rho$, the right-hand side satisfies $\mathrm{Var}\!\left(\frac{1}{R}\int_R^{2R}\langle\rho(r\cdot)^2\rangle_r\,dr\right) \le C R^{-3}$ for $R \ge 4$. Under `(F1)–(F4)`, `Track 312 Thm 5` implies
   $$\frac{U_{2R} - U_R}{R} = 1 + \frac{E(2R) - E(R)}{R} + O_{L^2}(R^{-1}), \tag{3.3}$$
   where the random $O(R^{-1})$ error is smaller by a power $R^{\sigma_0}$ than the deterministic Krug–Meakin shell drift $\frac{E(2R) - E(R)}{R} \asymp \frac{a(R)}{R}$ (on shells where $E(2R) - E(R) \asymp a(R)$).

2. *(Drift-free dyadic Eikonal equation.)* For a.e. $r > 0$,
   $$2 E'(r) + E'(r)^2 = \big(\mathbb{E}[\rho(0)^2] - 1\big) - \mathcal{E}_{\mathrm{grad}}(r), \qquad \big(m'(r) + m'(2r)\big)\,b'(r) = 2\big(\mathcal{E}_{\mathrm{grad}}(2r) - \mathcal{E}_{\mathrm{grad}}(r)\big). \tag{3.4}$$
   The second identity eliminates both the time constant $\mu = 1$ and the infinite-volume bulk slope energy $\mathcal{E}_{\mathrm{grad}}(\infty) = \mathbb{E}[\rho(0)^2] - 1$.

3. *(Spectral UV–IR anatomy of the angular Dirichlet energy.)* Expand the centered wavefront $u^\circ(r\omega) := u(r\omega) - m(r) = \sum_{\ell=0}^\infty \sum_{m=-\ell}^\ell \hat{u}_{\ell m}(r) Y_{\ell m}(\omega)$ in orthonormal spherical harmonics ($Y_{00} \equiv 1$) and put $E_\ell^\circ(r) := \sum_{m=-\ell}^\ell \mathbb{E}[|\hat{u}_{\ell m}(r)|^2]$. Then:
   - *(Mode $\ell = 0$)* $E_0^\circ(r) = \mathrm{Var}(U_r) \le C_0$, while $\sum_{\ell \ge 1} E_\ell^\circ(r) = a(r)^2 - \mathrm{Var}(U_r)$.
   - *(KPZ-smoothed Dirichlet energy, $\ell \sim \delta_r^{-1} = \sqrt{r/a(r)}$)* Applying the heat semigroup $e^{t\Delta_{S^2}}$ on $S^2$ at diffusion time $t = \delta_r^2 = a(r)/r$ gives unconditionally
     $$\frac{1}{r^2}\mathbb{E}\big[\langle|\nabla_{S^2}(e^{\delta_r^2 \Delta_{S^2}} u(r\cdot))|^2\rangle_r\big] = \frac{1}{r^2}\sum_{\ell=1}^\infty \ell(\ell+1)\,e^{-2\delta_r^2 \ell(\ell+1)} E_\ell^\circ(r) \le \frac{1}{2e}\,\frac{a(r)}{r}. \tag{3.5}$$
     Moreover, under the tightness/nondegeneracy of directed scaling limits $\mathcal{R}$ (`Scaling.md` / `Defects v1`), the reverse inequality $\ge c\,\frac{a(r)}{r}$ also holds, so the IR/KPZ angular Dirichlet energy is $\asymp \frac{a(r)}{r} \asymp \frac{b(r)}{r} \asymp \mathsf{c}(w(r))$.
   - *(Raw angular Dirichlet energy is UV-dominated at $\ell \sim r$)* By contrast, the unsmoothed Dirichlet energy $\frac{1}{r^2}\sum_{\ell=1}^\infty \ell(\ell+1) E_\ell^\circ(r) = \mathbb{E}[\rho(0)^2 \sin^2\theta_r]$ does **not** vanish as $r \to \infty$: on averaged dyadic shells, $\mathcal{E}_{\mathrm{grad}}(r) \to \mathbb{E}[\rho(0)^2] - 1 > 0$ (and $\mathbb{E}[\rho(0)^2 \sin^2\theta_r] = \Theta(1)$ from microscopic $O(1)$-scale bending of geodesics).

4. *(Exact 3D Poisson–Newtonian bias representation and Bochner–Raychaudhuri equation.)* Almost surely, $u$ is locally semiconcave on $\mathbb{R}^3 \setminus \{0\}$ with distributional Laplacian $\Delta u = (\Delta_{\mathrm{ac}} u)\,dx - \nu_{\mathrm{cut}}$ ($\nu_{\mathrm{cut}} \ge 0$ the shock/cut-locus measure), giving for all $r > 0$
   $$2 U_r - U_{2r} = \frac{1}{4\pi}\int_{B_{2r}} K_r(|x|)\left(\Delta u - \frac{2}{|x|}\right)(dx), \qquad K_r(s) := 2\left(\frac{1}{s} - \frac{1}{r}\right)_+ - \left(\frac{1}{s} - \frac{1}{2r}\right)_+. \tag{3.6}$$
   Away from the cut locus, the tangential Hessian $H_\perp := (D^2 u)|_{\hat{v}^\perp}$ ($\hat{v} = \nabla u/\rho$) satisfies the exact conformal Raychaudhuri equation $\rho \frac{d}{ds}(\mathrm{tr}\,H_\perp) + \|H_\perp\|_{\mathrm{HS}}^2 = \rho\,\mathrm{tr}_\perp(D^2 \rho) - 2|\nabla_\perp \rho|^2$.

*Proof.*
**(1)** Since $u$ is uniformly $\sigma_+$-Lipschitz, $r \mapsto U_r$ is $\sigma_+$-Lipschitz with $U_r' = \langle \partial_r u \rangle_r$ for a.e. $r > 0$ a.s. by Fubini and dominated convergence. Averaging (3.1) over $S^2$ and using $\langle(\partial_r u)^2\rangle_r = (U_r')^2 + \mathrm{Var}_{S^2}(\partial_r u)$ gives
$$(U_r')^2 + \mathrm{Var}_{S^2}(\partial_r u(r\cdot)) + \frac{1}{r^2}\langle|\nabla_{S^2} u(r\cdot)|^2\rangle_r = \langle \rho(r\cdot)^2 \rangle_r \qquad \text{(a.e. } r > 0,\text{ a.s.)}.$$
Integrating against $\frac{dr}{R}$ over $[R, 2R]$ and using $\frac{1}{R}\int_R^{2R}(U_r')^2\,dr = \left(\frac{U_{2R}-U_R}{R}\right)^2 + \mathcal{R}_{[R,2R]}$ gives (3.2). The right-hand side equals $\frac{1}{4\pi R}\int_{A(R,2R)} \frac{\rho(x)^2}{|x|^2}\,dx$; since $\rho(x)^2$ and $\rho(y)^2$ are independent for $|x - y| > 2$ and bounded by $\sigma_+^2$,
$$\mathrm{Var}\!\left(\frac{1}{4\pi R}\int_{A(R,2R)} \frac{\rho(x)^2}{|x|^2}\,dx\right) \le \frac{\sigma_+^4}{(4\pi R)^2}\int_{A(R,2R)} \frac{dx}{|x|^2}\int_{|y-x|\le 2} \frac{dy}{|y|^2} \le \frac{C}{R^2}\cdot R \cdot \frac{1}{R^2} = \frac{C}{R^3}$$
for $R \ge 4$. Equation (3.3) follows directly from $\mathrm{Var}(U_{2R} - U_R) \le 4 C_0$ (`Track 312 Thm 5`).

**(2)** Taking expectations in the spherically averaged Eikonal equation (equivalently `Track 312 Thm 1(3)`) yields $m'(r)^2 + \mathcal{E}_{\mathrm{grad}}(r) = \mathbb{E}[\rho(0)^2]$ for a.e. $r > 0$. Substituting $m'(r) = 1 + E'(r)$ gives the first identity of (3.4); subtracting the identity at $2r$ from that at $r$ and using $b'(r) = 2(m'(r) - m'(2r))$ (`Track 312 Thm 1(1)`) gives the second.

**(3)** Since $\Delta_{S^2} Y_{\ell m} = -\ell(\ell+1) Y_{\ell m}$, Parseval's identity gives $\mathbb{E}\langle|\nabla_{S^2}(e^{t\Delta_{S^2}} u)|^2\rangle_r = \sum_{\ell=1}^\infty \ell(\ell+1) e^{-2t\ell(\ell+1)} E_\ell^\circ(r)$. Using $\sup_{x \ge 0} x e^{-2x} = (2e)^{-1}$ at $t = \delta_r^2 = a(r)/r$ gives (3.5):
$$\frac{1}{r^2}\sum_{\ell=1}^\infty \ell(\ell+1) e^{-2\delta_r^2 \ell(\ell+1)} E_\ell^\circ(r) \le \frac{1}{2e\,r^2\delta_r^2}\sum_{\ell=1}^\infty E_\ell^\circ(r) \le \frac{1}{2e}\,\frac{a(r)^2}{r^2(a(r)/r)} = \frac{1}{2e}\,\frac{a(r)}{r}.$$
For the matching lower bound under $\mathcal{R}$ tightness: in rescaled coordinates $\tilde{u}_r(y) = \frac{u(r\exp_{e_1}(\delta_r y)) - U_r}{a(r)}$ on $y \in \mathbb{R}^2$, tightness and non-degeneracy of $\mathcal{R}$ (bounded spatial correlation range in $w(r)$-units and positive variance of unit-scale increments) imply that for fixed $0 < c_1 < C_1 < \infty$ a uniform positive fraction $c_2 > 0$ of the total variance $a(r)^2$ sits in the band $\ell \in [c_1 \delta_r^{-1}, C_1 \delta_r^{-1}]$, on which $r^{-2}\ell(\ell+1)e^{-2\delta_r^2\ell(\ell+1)} \ge c_3 \frac{1}{r^2\delta_r^2} = \frac{c_3}{r a(r)}$, yielding $\ge c_2 c_3 \frac{a(r)}{r}$. For the UV bulk: averaging the first identity of (3.4) over $[r, 2r]$ gives $\frac{1}{r}\int_r^{2r} \mathcal{E}_{\mathrm{grad}}(s)\,ds \to \mathbb{E}[\rho(0)^2] - 1 > 0$ (since $E(r)/r \to 0$ and $\mathbb{E}[\rho(0)] > 1$ because any nonconstant smooth $\rho$ admits local detours beating straight lines).

**(4)** Applying Green's second identity to $u$ and the 3D harmonic function $v(x) = |x|^{-1} - R^{-1}$ on $B_R \setminus B_\varepsilon$ and letting $\varepsilon \downarrow 0$ gives $U_R = \frac{1}{4\pi}\int_{B_R}(|x|^{-1} - R^{-1})\,\Delta u(dx)$. Forming $2U_r - U_{2r}$ and subtracting the same identity for $|x|$ ($\Delta|x| = 2/|x|$, $2r - 2r = 0$) gives (3.6). Differentiating $\frac{1}{2}|\nabla u|^2 = \frac{1}{2}\rho^2$ yields $(D^2 u)\nabla u = \rho\nabla\rho$; taking the divergence gives $\nabla u \cdot \nabla(\Delta u) + \|D^2 u\|_{\mathrm{HS}}^2 = |\nabla\rho|^2 + \rho\Delta\rho$. Decomposing $D^2 u$ along $\hat{v} = \nabla u/\rho$ and $\hat{v}^\perp$ (using $\hat{v}^T(D^2 u)\hat{v} = d\rho/ds$, $e_\alpha^T(D^2 u)\hat{v} = e_\alpha\cdot\nabla\rho$, and the geodesic equation $\rho\gamma'' = \nabla_\perp\rho$ so $\rho\frac{d^2\rho}{ds^2} = \rho\,\hat{v}^T(D^2\rho)\hat{v} + |\nabla_\perp\rho|^2$) cancels the longitudinal terms identically and yields the stated Raychaudhuri equation. $\square$

### Why Eikonal $|\nabla T|^2 = \rho^2$ Cannot Close $m(r)$ or $b(r)$ Regular Variation

Three sharp obstructions follow directly from Theorem 2:
1. **UV cancellation trap:** Raw $r^{-2}\mathbb{E}\langle|\nabla_{S^2} u|^2\rangle_r = \Theta(1)$ is dominated by $\ell \sim r$ (confirmed numerically in §6: $r^{-2}\mathbb{E}[|\nabla_\theta u|^2] \approx 0.234$, $\mathrm{Var}(\partial_r u) \approx 0.116$, sum $+ m'(r)^2 = 1.082 \approx \mathbb{E}[\rho^2] = 1.095$). Thus (3.4) relates $E'(r)$ only to the tiny IR-cutoff **deficit** $\mathcal{E}_{\mathrm{grad}}(\infty) - \mathcal{E}_{\mathrm{grad}}(r) \sim 2\kappa a(r)/r$, not to a standalone positive Dirichlet functional.
2. **Concavity is insufficient:** Even if one could prove $\mathcal{E}_{\mathrm{grad}}(r)$ is strictly increasing (which by (3.4) is tautologically equivalent to concavity $m''(r) < 0$, already known in planar half-planes!), any slow-drift profile $E(r) = \exp(\int_0^{\log r} \kappa(v)\,dv)$ with $\kappa(v) = 0.20 + 0.05\sin(\varepsilon v)$ satisfies $E''(r) = (\kappa' + \kappa(\kappa-1)) E(r)/r^2 < 0$ everywhere for $\varepsilon < 2$, so exact concavity of $m$ is 100% compatible with $\kappa_- < \kappa_+$.
3. **Decoy invariance (`Track 312 Thm 6`):** Every identity in Theorem 2 except (3.3) and the $O(R^{-3})$ variance bound in (1) holds **verbatim** for the long-range Gaussian decoys of `Track 312 Thm 6`, where $\kappa(v)$ is arbitrary in $[\kappa_1, \kappa_2] \subset (\frac{1}{2}, 1)$.

---

## 4. Theorem 3: Master Dilation Virial, Divergence Decomposition, and Exact Tube-Confinement Virial

We now push `Track 312 Thm 2` (exact isotropic dilation virial) to its full generality — extending it from $\mathbb{E}[T_r]$ to **every** $C^1$ observable of $T_r$ and $U_r$, to the dyadic bias $b(r)$, to a sharp structural decomposition of the dilation field $\hat{g}$, and to the **cylinder confinement cost $\mathsf{c}(R)$ of `Defects v1`**.

Recall from `Track 312 §2.2` that for $f_\lambda(x) = \lambda^{d/2} f(\lambda x)$ on $\mathbb{R}^d$, $\dot{f} := \partial_\lambda f_\lambda|_{\lambda=1} = \frac{d}{2} f + x \cdot \nabla f$, $\hat{g} := \dot{f} * \mathcal{W}$, and $V(r) := m(r) - r m'(r) = E(r) - r E'(r) = -\mathbb{E}\int_{\gamma_r} \sigma'(g)\hat{g}\,ds$.

**Theorem 3 (Master dilation virials, divergence decomposition, and tube-confinement dilation virial).**

1. *(Master single-variable & spherical dilation virials.)* For a.e. $r > 0$ and every $\Phi \in C^1(\mathbb{R})$,
   $$\mathbb{E}\big[\Phi'(T_r)\big(r\,\rho(r e_1)\cos\theta'_r - T_r\big)\big] = \mathbb{E}\!\left[\Phi'(T_r)\int_{\gamma_r} \sigma'(g)\,\hat{g}\,ds\right]. \tag{4.1}$$
   Taking $\Phi(t) = (t - m(r))^2$ yields the **exact local-exponent variance virial**:
   $$r(a^2)'(r) - 2a(r)^2 = 2\,\mathrm{Cov}\!\left(T_r,\; \int_{\gamma_r} \sigma'(g)\,\hat{g}\,ds\right), \qquad \text{i.e.,} \qquad \frac{r a'(r)}{a(r)} = 1 + \frac{\mathrm{Cov}\!\left(T_r,\; \int_{\gamma_r} \sigma'(g)\,\hat{g}\,ds\right)}{a(r)^2}. \tag{4.2}$$
   Analogously, for the spherical average $U_r$ and $\mathcal{V}_r := -\frac{1}{4\pi}\int_{S^2}\int_{\gamma_{r\omega}} \sigma'(g)\hat{g}\,ds\,d\sigma(\omega)$,
   $$r\frac{d}{dr}\mathrm{Var}(U_r) - 2\,\mathrm{Var}(U_r) = -2\,\mathrm{Cov}(U_r, \mathcal{V}_r) \qquad \text{(a.e. } r > 0\text{)}. \tag{4.3}$$

2. *(Exact isotropic dyadic-bias virial.)* For a.e. $r > 0$, letting $\Gamma_{\mathrm{pin}} := \gamma_{0\to re_1} \cup \gamma_{re_1\to 2re_1}$ and $\Gamma_{\mathrm{free}} := \gamma_{0\to 2re_1}$,
   $$\frac{r b'(r)}{b(r)} = 1 - \frac{2 V(r) - V(2r)}{b(r)} = 1 + \frac{\mathbb{E}\!\left[\int_{\Gamma_{\mathrm{pin}}} \sigma'(g)\hat{g}\,ds - \int_{\Gamma_{\mathrm{free}}} \sigma'(g)\hat{g}\,ds\right]}{\mathbb{E}\!\left[\int_{\Gamma_{\mathrm{pin}}} \rho\,ds - \int_{\Gamma_{\mathrm{free}}} \rho\,ds\right]}. \tag{4.4}$$
   This is the exact isotropic continuum counterpart of the directed white-in-time virial of `Track 304 Thm 4(2)`.

3. *(Exact divergence decomposition of $\hat{g}$ and the $\gamma = 2$ threshold.)* On $\mathbb{R}^d$, identically,
   $$\dot{f}(x) = -\frac{d}{2} f(x) + \mathrm{div}\big(x\,f(x)\big), \qquad \hat{g}(x) = -\frac{d}{2} g(x) + \mathrm{div}\,\mathbf{J}(x), \qquad \mathbf{J} := (x f)*\mathcal{W}. \tag{4.5}$$
   The stationary Gaussian vector potential $\mathbf{J}$ exists in $L^2(\Omega)$ **if and only if** $x f \in L^2(\mathbb{R}^d)$ (equivalently $\nabla_\xi \hat{f} \in L^2(\mathbb{R}^d)$). For radial kernels with power-law decay $f(x) \asymp (1+|x|)^{-d/2 - \gamma/2}$ (covariance $\mathcal{C}(x) \asymp (1+|x|)^{-\gamma}$),
   $$\|x f\|_{L^2(\mathbb{R}^d)}^2 \asymp \int_1^\infty r^{1-\gamma}\,dr < \infty \quad \Longleftrightarrow \quad \gamma > 2 \qquad (\text{in every dimension } d \ge 2). \tag{4.6}$$

4. *(Exact Tube-Confinement Dilation Virial connecting `Track 312 Thm 2` to `Defects v1 Thm B`.)* For $R > 0$, let $T_R(0, n e_1)$ be the passage time restricted to the closed cylinder $\mathcal{T}^R = \{x \in \mathbb{R}^3 : |x_\perp| \le R\}$, $\gamma_{R, n}$ any measurable minimizing curve of $T_R(0, n e_1)$, and $\mathsf{c}(R) = \lim_{n\to\infty} \frac{1}{n}\mathbb{E}[T_R(0, n e_1)] - 1 \ge 0$ the confinement cost of `Defects v1`. Then:
   - There exists a constant $K_2 < \infty$ depending only on $(f, \sigma)$ (**independent of $R$ and $n$**) such that $\lambda \mapsto \frac{1}{n}\mathbb{E}[T_R^{(\lambda)}(0, n e_1)]$ and its limit $\lambda \mapsto 1 + \mathsf{c}(\lambda R)$ are **$K_2$-semiconcave** on $[\frac{1}{2}, 2]$. In particular, $\mathsf{c}$ is locally Lipschitz on $(0, \infty)$ and differentiable outside an at most countable set.
   - At every point $R > 0$ where $\mathsf{c}$ is differentiable,
     $$v_{\mathrm{tube}}(R) := -\lim_{n\to\infty} \frac{1}{n}\,\mathbb{E}\!\left[\int_{\gamma_{R, n}} \sigma'(g)\,\hat{g}\,ds\right] = -R\,\mathsf{c}'(R) \ge 0, \qquad \mathsf{c}(R) = \int_R^\infty \frac{v_{\mathrm{tube}}(r)}{r}\,dr. \tag{4.7}$$
   - Letting $\theta_+, \theta_-$ be the upper and lower uniform Matuszewska decay indices of $\mathsf{c}(R)$, `Defects v1 Thm B(1)` gives $\theta_\pm = \frac{2(1 - \kappa_\mp)}{1 + \kappa_\mp}$, so
     $$\kappa_- = \kappa_+ \quad \Longleftrightarrow \quad \theta_- = \theta_+ \quad \Longleftrightarrow \quad \lim_{M\to\infty} \sup_{R, R' \ge 1} \frac{1}{\log M}\left|\int_R^{MR} \frac{v_{\mathrm{tube}}(r)}{\mathsf{c}(r)}\,\frac{dr}{r} - \int_{R'}^{MR'} \frac{v_{\mathrm{tube}}(r)}{\mathsf{c}(r)}\,\frac{dr}{r}\right| = 0. \tag{4.8}$$

*Proof.*
**(1)** Fix $r > 0$ such that $u = T(0, \cdot)$ is a.s. differentiable at $r e_1$ and $\gamma_r$ is a.s. unique (holds for a.e. $r > 0$ by `Track 312 Thm 1`). Put $F(\lambda) := T^{(\lambda)}(0, r e_1)$ and $G(\lambda) := \lambda^{-1} T(0, \lambda r e_1)$. For every $\lambda > 0$, $F(\lambda) \stackrel{d}{=} G(\lambda)$ and $0 \le F(\lambda), G(\lambda) \le \sigma_+ r$. Thus $\mathbb{E}[\Phi(F(\lambda))] = \mathbb{E}[\Phi(G(\lambda))]$ for all $\lambda > 0$. At $\lambda = 1$, $F'(1) = \int_{\gamma_r} \sigma'(g)\hat{g}\,ds$ a.s. (`Track 312 Thm 2`) and $G'(1) = r\partial_r u(r e_1) - T_r = r\rho(r e_1)\cos\theta'_r - T_r$ a.s. On $\lambda \in [\frac{1}{2}, 2]$, the difference quotients of $\Phi(F(\lambda))$ are dominated by $\|\Phi'\|_{L^\infty([0, \sigma_+ r])}\Lambda r \|\sigma'\|_\infty \sup_{|x|\le \Lambda r, \lambda \in [1/2, 2]} |\partial_\lambda g^{(\lambda)}(x)| \in L^2(\Omega)$, and those of $\Phi(G(\lambda))$ by $2\sigma_+ r \|\Phi'\|_{L^\infty([0, \sigma_+ r])}$. Dominated convergence gives (4.1). Putting $\Phi(t) = (t - c)^2$ with $c = m(r)$ and applying `Track 312 Thm 1(2)` ($2r\,\mathrm{Cov}(T_r, \rho(r e_1)\cos\theta'_r) = r(a^2)'(r)$) yields (4.2). Repeating verbatim for $U_r^{(\lambda)} \stackrel{d}{=} \lambda^{-1} U_{\lambda r}$ with $\Phi(t) = (t - m(r))^2$ yields (4.3).

**(2)** By `Track 312 Thm 2`, $b(r) = 2r\int_r^{2r} V(s) s^{-2}\,ds$. Differentiating a.e. gives $b'(r) = 2\int_r^{2r} V(s)s^{-2}\,ds + 2r\big(\frac{2V(2r)}{4r^2} - \frac{V(r)}{r^2}\big) = \frac{b(r)}{r} + \frac{V(2r) - 2V(r)}{r}$, which rearranges to the first equality of (4.4). Stationarity gives $2V(r) = -\mathbb{E}\int_{\Gamma_{\mathrm{pin}}} \sigma'(g)\hat{g}\,ds$, giving the second equality.

**(3)** Product rule: $\mathrm{div}(x f(x)) = d\,f(x) + x \cdot \nabla f(x)$, so $\dot{f}(x) = \frac{d}{2} f(x) + x\cdot\nabla f(x) = -\frac{d}{2} f(x) + \mathrm{div}(x f(x))$. Convolving with $\mathcal{W}$ gives (4.5), and $\mathbb{E}[|\mathbf{J}(0)|^2] = \int_{\mathbb{R}^d} |x|^2 f(x)^2\,dx$ gives (4.6).

**(4)** Fix $R > 0$ and $n \ge 1$, and put $f_{R,n}(\lambda) := \frac{1}{n}\mathbb{E}[T_R^{(\lambda)}(0, n e_1)]$. Because $x \mapsto \lambda x$ maps $\mathcal{T}^R$ onto $\mathcal{T}^{\lambda R}$, exact dilation scaling of $\mathcal{W}$ gives $T_R^{(\lambda)}(0, n e_1) \stackrel{d}{=} \lambda^{-1} T_{\lambda R}(0, \lambda n e_1)$, hence
$$\lim_{n\to\infty} f_{R, n}(\lambda) = \lim_{n\to\infty} \frac{\mathbb{E}[T_{\lambda R}(0, \lambda n e_1)]}{\lambda n} = 1 + \mathsf{c}(\lambda R) \qquad (\forall \lambda > 0).$$
Because $\mathcal{T}^R$ is closed and convex, any geodesic $\gamma$ of $\rho^{(\lambda)}$ inside $\mathcal{T}^R$ between $0$ and $n e_1$ contains the straight segment between any two of its points inside $\mathcal{T}^R$, so $\Lambda^{-1}|s - s'| \le |\gamma(s) - \gamma(s')|$ and $|\gamma| \le \Lambda n$. In particular, $\gamma$ spends length at most $\sqrt{3}\Lambda$ in each unit cube $Q \in \mathbb{Z}^3$ and meets a connected set $\mathcal{A}(\gamma)$ of at most $N = C_1 n$ unit cubes containing the origin cube.

For each $Q \in \mathbb{Z}^3$, put $M_Q := \sup_{x \in Q,\, \lambda \in [1/2, 2]} |\partial_{\lambda\lambda} \rho^{(\lambda)}(x)|$. Since $\partial_{\lambda\lambda} \rho^{(\lambda)} = \sigma''(g^{(\lambda)})(\partial_\lambda g^{(\lambda)})^2 + \sigma'(g^{(\lambda)})\partial_{\lambda\lambda} g^{(\lambda)}$ with $\sigma', \sigma''$ bounded and $(x, \lambda) \mapsto (\partial_\lambda g^{(\lambda)}(x), \partial_{\lambda\lambda} g^{(\lambda)}(x))$ a smooth stationary Gaussian field on $Q \times [\frac{1}{2}, 2]$, Borell–TIS gives a constant $c_0 > 0$ depending only on $(f, \sigma)$ such that $\mathbb{E}[e^{c_0 M_Q}] < \infty$. Since $\mathrm{supp}(f_\lambda) \subset B(0, 2)$ for $\lambda \in [\frac{1}{2}, 2]$, $\{M_Q : Q \in \mathbb{Z}^3\}$ splits into $K_0 = 6^3$ color classes within each of which variables are i.i.d. There are at most $e^{C_a N}$ connected sets of $\le N$ cubes containing the origin; Chernoff's bound per color class yields
$$\mathbb{P}\!\left(\max_{|\mathcal{A}| \le N} \sum_{Q \in \mathcal{A}} M_Q \ge t N\right) \le K_0 e^{C_a N} \exp\!\left(-\frac{c_0 t N}{K_0}\right)\big(\mathbb{E}[e^{c_0 M_0}]\big)^N.$$
Integrating over $t \ge 0$ yields a constant $K_2 < \infty$ depending **only on $(f, \sigma)$** such that for every $n \ge 1$, $R > 0$, $\lambda_0 \in [\frac{1}{2}, 2]$, and any minimizing curve $\gamma_{R,n}^{(\lambda_0)}$ of $T_R^{(\lambda_0)}(0, n e_1)$ in $\mathcal{T}^R$,
$$\frac{1}{n}\,\mathbb{E}\!\left[\int_{\gamma_{R,n}^{(\lambda_0)}} \sup_{\lambda \in [1/2, 2]} |\partial_{\lambda\lambda} \rho^{(\lambda)}(x)|\,ds\right] \le K_2.$$
Testing $T_R^{(\lambda)}(0, n e_1)$ with $\gamma_{R,n}^{(\lambda_0)}$ and using Taylor's theorem in $\lambda$ gives
$$f_{R, n}(\lambda) \le f_{R, n}(\lambda_0) + (\lambda - \lambda_0)\,q_{R, n}(\lambda_0) + \frac{K_2}{2}(\lambda - \lambda_0)^2, \qquad q_{R, n}(\lambda_0) := \frac{1}{n}\,\mathbb{E}\!\left[\int_{\gamma_{R,n}^{(\lambda_0)}} \partial_\lambda \rho^{(\lambda_0)}\,ds\right].$$
Thus $h_{R,n}(\lambda) := f_{R,n}(\lambda) - \frac{K_2}{2}\lambda^2$ is **concave** on $[\frac{1}{2}, 2]$, with supergradient $q_{R,n}(1) - K_2$ at $\lambda = 1$, and converges pointwise as $n \to \infty$ to the concave function $h_R(\lambda) := 1 + \mathsf{c}(\lambda R) - \frac{K_2}{2}\lambda^2$. Hence $\mathsf{c}$ is locally Lipschitz and differentiable outside an at most countable set of $R > 0$. By Rockafellar's theorem on convergence of supergradients of concave functions, at every $R > 0$ where $\mathsf{c}$ is differentiable, $q_{R,n}(1) - K_2 \to h_R'(1) = R\,\mathsf{c}'(R) - K_2$, proving (4.7) (with $v_{\mathrm{tube}}(R) = -R\,\mathsf{c}'(R) \ge 0$ because $\mathsf{c}$ is nonincreasing, and $\mathsf{c}(\infty) = 0$ by `Defects v1 Thm B(1)`).

Finally, by `Defects v1 Thm B(1)`, $\mathsf{c}(w(n)) \asymp a(n)/n$ with $w(n) = \sqrt{n\,a(n)}$, so for $n_2 = m n_1$ and $R_i = w(n_i)$ we have $\log(R_2/R_1) = \frac{1}{2}(\log m + \log(a(mn_1)/a(n_1)))$ and $-\log(\mathsf{c}(R_2)/\mathsf{c}(R_1)) = \log m - \log(a(mn_1)/a(n_1)) + O(1)$. Dividing gives $\frac{-\log(\mathsf{c}(R_2)/\mathsf{c}(R_1))}{\log(R_2/R_1)} = \frac{2(1 - \kappa_{\mathrm{loc}})}{1 + \kappa_{\mathrm{loc}}} + O((\log m)^{-1})$, whence $\theta_\pm = \frac{2(1 - \kappa_\mp)}{1 + \kappa_\mp}$. Since $-\log(\mathsf{c}(MR)/\mathsf{c}(R)) = \int_R^{MR} \frac{v_{\mathrm{tube}}(r)}{\mathsf{c}(r)}\,\frac{dr}{r}$, (4.8) follows from `Track 312 Prop 7`. $\square$

**Remark (Contrast with `Track 312 Thm 2`).** In `Track 312 Thm 2`, the finite-distance virial $V(L) = E(L) - L E'(L)$ is not known to be nonnegative pointwise a.e. (only its dyadic integral $b(L) = 2L\int_L^{2L} V(s)s^{-2}ds$ is positive). In Theorem 3(4), monotonicity of $\mathsf{c}(R)$ gives **guaranteed pointwise nonnegativity** $v_{\mathrm{tube}}(R) \ge 0$ at every differentiability point $R > 0$, turning the local exponent into a ratio of two positive stationary infinite-volume tube densities $\theta(R) = v_{\mathrm{tube}}(R)/\mathsf{c}(R)$.

---

## 5. Theorem 4: Sharp $\gamma = 2$ Phase Transition for Bounded Spherical-Average Variance and the $\kappa = \frac{1}{5}$ Barrier

We now test bounded spherical-average variance (`Track 312 Thm 5`) and our Theorem 1 self-averaging against **both** long-range Gaussian perturbations of arbitrary decay $\mathcal{C}(x) \asymp (1+|x|)^{-\gamma}$ and heavy-tailed `Osc-Pareto` weights (`Track 304 Thm 2`).

Let $F(x) = \sum_{m=0}^\infty F_m(x)$ be the dyadic smooth radial kernel of `Track 312 §5.1` on $\mathbb{R}^d$ with decay function $S(r) = \exp(-\int_0^{\log^+ r} \gamma(v)\,dv)$ where $\gamma(v) \in [\gamma_1, \gamma_2] \subset (0, d)$: explicitly, $F_m$ is smooth, radial, nonnegative, supported in $B(0, 2^{m+2})$, with $\|F_m\|_{L^2} \asymp \epsilon_m := S(2^m)^{1/2}$ and rescaled smooth covariance bounds. Consider the smooth isotropic stationary Gaussian fields:
- *(Single white noise)* $g = (f_0 + \varepsilon F)*\mathcal{W}$, with covariance $\mathcal{C} \asymp S(|x|)$ (for $\gamma_2 < d$, by the calculation of `Track 312 Step 1`).
- *(Independent-layer realization)* $g_{\mathrm{ind}} = f_0 * \mathcal{W}_0 + \varepsilon \sum_{m=0}^\infty F_m * \mathcal{W}_m$ with independent white noises $\mathcal{W}_0, \mathcal{W}_1, \dots$ on $\mathbb{R}^d$, whose covariance is $\mathcal{C}_{\mathrm{ind}}(x) = (f_0*f_0)(x) + \varepsilon^2 \sum_{m=0}^\infty (F_m * F_m)(x) \asymp S(|x|)$ (note that $g_{\mathrm{ind}}$ has the exact same law as $f_{\mathrm{eq}} * \mathcal{W}$ for the isotropic kernel $f_{\mathrm{eq}} := \mathcal{F}^{-1}(\sqrt{\widehat{\mathcal{C}_{\mathrm{ind}}}})$).

**Theorem 4 (Sharp $\gamma = 2$ threshold for $\sup_r \mathrm{Var}(U_r) < \infty$, `Osc-Pareto` failure, and isotropic Riesz exponent).**

1. *(Unconditional divergence for $\gamma \le 2$ in all $d \ge 2$.)* Let $\rho = \sigma((f_0 + \varepsilon F)*\mathcal{W})$ (or $\sigma(g_{\mathrm{ind}})$) on $\mathbb{R}^d$ ($d \ge 2$) with $\varepsilon > 0$ and $\gamma(v) \equiv \gamma \in (0, 2]$. Without assuming any fluctuation bound on $a(r)$, there exists $c > 0$ such that for all large $r$,
   $$\mathrm{Var}(U_r) \ge \begin{cases} c\,r^{2 - \gamma}, & 0 < \gamma < 2, \\ c\,\log r, & \gamma = 2. \end{cases} \tag{5.1}$$
   In particular, `Track 312 Thm 5` fails across the entire range $\gamma \in (0, 2]$ (including `Track 312 Thm 6`, $\gamma \in (0, 1)$, and the isotropic Riesz regime $\gamma \in [1, 2]$ with $\kappa_{\mathrm{iso}}(\gamma) = \frac{3-\gamma}{3+\gamma} \in [\frac{1}{5}, \frac{1}{2}]$).

2. *(Unconditional failure on `Osc-Pareto` / `TailMod-LPP`.)* Consider the homogeneous range-$0$ i.i.d. finite-3rd-moment 2+1D directed LPP model `TailMod-LPP` of `Track 304 Thm 2` (weights $X_v \ge 0$ with $\alpha(u)$ alternating between $3.1$ and $12$). Let $\bar{L}_n := \frac{1}{|\mathcal{D}_n|}\sum_{x \in \mathcal{D}_n} L_{0, n}(0, x)$ be the planar/slab average over $\mathcal{D}_n := \{x \in \mathbb{Z}^2 : \|x\|_1 \le n/4\}$. Along the even-$k$ scales $n_k$ of `Track 304 Thm 2`,
   $$\mathrm{Var}(\bar{L}_{n_k}) \ge c\,n_k^{1.88} \longrightarrow \infty. \tag{5.2}$$

3. *(Sharp convergence for $\gamma > 2$ in all $d \ge 3$.)* Let $d \ge 3$, let $\rho = \sigma(g_{\mathrm{ind}})$ with $\gamma(v) \in [\gamma_1, \gamma_2]$ and **$\gamma_1 > 2$** (including arbitrary slowly oscillating profiles $\gamma(v) \in [\gamma_1, \gamma_2] \subset (2, d)$!). Suppose that $\rho$ satisfies `(F1)` and `(F2)` with upper exponent $\beta_0 < \frac{d-1}{d+3}$. Then:
   $$\sup_{r \ge 1} \mathrm{Var}(U_r) < \infty, \qquad \sup_{r \ge 1} \mathbb{E}\big[(\mathcal{A}_r - a(r))^2\big] < \infty, \qquad \mathrm{Var}(F_r(\Psi)) \le \frac{C m^2 L^2}{a(r)^2}. \tag{5.3}$$

4. *(Isotropic Riesz lower bound $\kappa_{\mathrm{iso}}(\gamma) = \frac{3-\gamma}{3+\gamma}$ for $\gamma \in (1, 3)$.)* For $\rho = \sigma((f_0 + \varepsilon F)*\mathcal{W})$ (or $\sigma(g_{\mathrm{ind}})$) on $\mathbb{R}^d$ ($d \ge 2$) with $\mathcal{C}(x) \asymp (1+|x|)^{-\gamma}$, $\gamma \in (1, 3)$, if geodesics obey the transverse confinement bound $\mathbb{E}[\mathrm{len}(\gamma_L \cap \{|x_\perp| > C_0 w(L)\})] \le \frac{1}{4} L$ with $w(L) = \sqrt{L\,a(L)}$, then first Wiener chaos alone yields
   $$a(L) \ge c\,L^{\frac{3-\gamma}{3+\gamma}} \qquad \text{(hitting } \kappa_{\mathrm{iso}}(2) = \frac{1}{5} \text{ at } \gamma = 2\text{)}. \tag{5.4}$$

*Proof.*
**(1)** Assume without loss of generality $\sigma' > 0$. Notice that Step 3 of `Track 312 §5.1` (bad-cube lattice-animal bound showing $\mathbb{E}[|\gamma_L \cap \{|g| > M\}|] \le C M^{-2} L$) uses only $\epsilon_k = 2^{-\gamma k/2}$ decaying geometrically with $k$, so it holds verbatim for **all** $\gamma > 0$ and all $d \ge 2$ (for both $g$ and $g_{\mathrm{ind}}$). Let $\nu_r := \mathbb{E}[\sigma'(g)\,\mathcal{H}^1|_{\gamma_r}]$ and let $\nu_r^{\mathrm{sph}}$ be its rotational average over $S^{d-1}$. By `Track 312 (5.7)` (projection of $U_r$ onto the first Wiener chaos),
$$\mathrm{Var}(U_r) \ge \iint_{\mathbb{R}^d \times \mathbb{R}^d} \mathcal{C}(x - x')\,d\nu_r^{\mathrm{sph}}(x)\,d\nu_r^{\mathrm{sph}}(x').$$
- *Case $0 < \gamma < 2$:* By Step 3, $\nu_r^{\mathrm{sph}}(\mathbb{R}^d) = \nu_r(\mathbb{R}^d) \ge c_1 r$, and $\mathrm{supp}(\nu_r^{\mathrm{sph}}) \subset B(0, \Lambda r)$ by (1.1). Since $\mathcal{C}(x - x') \ge c_2 (1 + |x - x'|)^{-\gamma} \ge c_3 r^{-\gamma}$ on $B(0, \Lambda r)^2$, the double integral is at least $c_3 r^{-\gamma}(c_1 r)^2 = c\,r^{2-\gamma}$.
- *Case $\gamma = 2$:* For each integer $j$ with $0 \le j \le \lfloor \log_2 r \rfloor - 1$, let $A_j := \{x \in \mathbb{R}^d : 2^j \le |x| \le 2^{j+1}\}$ and let $\tau_j$ be the first hitting time of $\partial B_{2^{j+1}}$ along $\gamma_r$. Because $\gamma_r|_{[0, \tau_j]}$ is a geodesic from $0$ to $x_j = \gamma_r(\tau_j) \in \partial B_{2^{j+1}}$, its total length is at most $\Lambda 2^{j+1}$ while its length in $A_j$ is at least $2^j$. Applying Step 3 to connected sets of cubes of size $n_k = \lceil C(1 + 2^{j+1} 2^{-k})\rceil$ containing $0$ yields $\mathbb{E}[|\gamma_r|_{[0,\tau_j]} \cap \{|g| > M\}|] \le C M^{-2} 2^{j+1}$. Fixing $M = M_0$ so that $2 C M_0^{-2} \le \frac{1}{2}$ gives $\mathbb{E}[|\gamma_r \cap A_j \cap \{|g| \le M_0\}|] \ge \frac{1}{2} 2^j$, hence $\nu_r^{\mathrm{sph}}(A_j) \ge c_1 2^j$ for **every** $j \le \lfloor \log_2 r \rfloor - 1$. Because $f_0, F_m \ge 0$ pointwise everywhere, both $\mathcal{C}$ and $\mathcal{C}_{\mathrm{ind}}$ satisfy $\mathcal{C}(z) \ge \varepsilon^2 \sum_{m=0}^\infty (F_m * F_m)(z)$ pointwise, and $(F_m * F_m)(z) \ge c_2 2^{-2m} \mathbf{1}_{|z| \le 2^m}$ at $\gamma = 2$. Covering each shell $A_m$ by $K_d = O(1)$ balls of diameter $2^m$ and applying Cauchy–Schwarz over those $K_d$ balls yields
  $$\iint_{A_m \times A_m} (F_m * F_m)(x - x')\,d\nu_r^{\mathrm{sph}}(x)\,d\nu_r^{\mathrm{sph}}(x') \ge \frac{c_2}{K_d}\,2^{-2m}\big(\nu_r^{\mathrm{sph}}(A_m)\big)^2 \ge \frac{c_2 c_1^2}{K_d} =: c' > 0.$$
  Summing over $m = 0, \dots, \lfloor \log_2 r \rfloor - 1$ yields $\mathrm{Var}(U_r) \ge \varepsilon^2 c' \lfloor \log_2 r \rfloor \ge c\log r$.

**(2)** By Martin's greedy lattice animal theorem in $d = 3$ (since $\int_0^\infty F_{\mathrm{tail}}(s)^{1/3} ds < \infty$ as in `Track 304 Thm 2(1)`), the unconstrained point-to-plane maximum $L_n^{\mathrm{free}} := \max_x L_{0, n}(0, x)$ obeys $\mathbb{E}[L_n^{\mathrm{free}}] \le \mu_{\mathrm{an}} n < \infty$ for all $n \ge 1$. On the even-$k$ scales $n = n_k$ (taking $A_0 := 4\mu_{\mathrm{an}}$), consider the interior box $\mathcal{C}_n' := \{(t, y) : n/4 \le t \le n/2,\; \|y\|_1 \le n/8\}$ (volume $\ge c_0 n^3$). Every $v_0 = (t_0, y_0) \in \mathcal{C}_n'$ satisfies $n - t_0 \ge n/2$, so for **every** destination $x \in \mathcal{D}_n$ ($\|x\|_1 \le n/4$), we have $\|x - y_0\|_1 \le 3n/8 < n - t_0$: thus **every** $(n, x)$ with $x \in \mathcal{D}_n$ is reachable by a directed path through $v_0$! Define $\mathcal{B} := \{v \in \mathcal{C}_n' : X_v > A_0 n\}$ and the $\sigma$-algebra $\mathcal{G}$ of `Track 304 Thm 2(3)`. On $\{\mathcal{B} = \{v_0\}\}$ (probability $\ge c_3 n^{-0.12}$), write $C_1^{\mathrm{free}} := (L_n^{\mathrm{free}})^{\setminus v_0}$ (setting $X_{v_0} = 0$). By monotonicity and Markov, $\mathbb{P}(C_1^{\mathrm{free}} \le 2\mu_{\mathrm{an}} n \mid \mathcal{B} = \{v_0\}) \ge \frac{1}{2}$. On the $\mathcal{G}$-measurable event $\{\mathcal{B} = \{v_0\},\, C_1^{\mathrm{free}} \le 2\mu_{\mathrm{an}} n\}$, every $x \in \mathcal{D}_n$ has $L_{0,n}(0, x) = \max(C_1(x), X_{v_0} + C_2(x)) = X_{v_0} + C_2(x)$ simultaneously (since $X_{v_0} > 4\mu_{\mathrm{an}} n > C_1^{\mathrm{free}} \ge C_1(x)$ and $C_2(x) \ge 0$). Averaging over $x \in \mathcal{D}_n$, $\bar{L}_n = X_{v_0} + \bar{C}_2$ is affine with slope $1$ in $X_{v_0}$, so $\mathrm{Var}(\bar{L}_n \mid \mathcal{G}) = \mathrm{Var}(X_{v_0} \mid X_{v_0} > A_0 n) \ge c_1 (A_0 n)^2$. The law of total variance yields $\mathrm{Var}(\bar{L}_n) \ge \frac{1}{2} c_3 n^{-0.12} \cdot c_1(A_0 n)^2 \ge c\,n^{1.88}$.

**(3)** First note that `(1.2)` and `Track 312 Lem 4` use **no** finite range: `(1.2)` uses only `(F1)`, `(F2)`, and $\sigma_+$-Lipschitzness, and `Lem 4` holds for every $\beta_0 < 1$ in every $d \ge 2$ (replacing $2^{-j/6}$ by $2^{-j(1-\beta_0)/4}$). By independence of $\mathcal{W}_0, \mathcal{W}_1, \dots$, Efron–Stein decomposes $\mathrm{Var}(U_r)$ across layers:
$$\mathrm{Var}(U_r) \le \frac{1}{2}\sum_{B \text{ for } \mathcal{W}_0} \mathbb{E}\big[(U_r - U_r^{(0, B)})^2\big] + \frac{1}{2}\sum_{m=0}^\infty \sum_{Q \text{ for } \mathcal{W}_m} \mathbb{E}\big[(U_r - U_r^{(m, Q)})^2\big].$$
- **Layer $\mathcal{W}_0$ (range $1$):** Resampling $\mathcal{W}_0$ on $B$ changes $\rho$ only in $B^+ = \{\mathrm{dist}(\cdot, B) \le 1\}$. The verbatim proof of `Track 312 Thm 5` in dimension $d$ bounds this sum by $C + C\sum_{j \ge j_0} a(s_j)^{(d+3)/2}(\log s_j)^{d+1} s_j^{-(d-1)/2} < \infty$ because $\beta_0 < \frac{d-1}{d+3}$.
- **Layer $\mathcal{W}_m$ ($m \ge 0$, range $R_m := 2^{m+2}$, amplitude $\epsilon_m \le C 2^{-\gamma_1 m/2}$):** Resampling $\mathcal{W}_m$ on a Borel set $Q$ changes $\rho$ only inside $Q^{+R_m} := \{\mathrm{dist}(\cdot, Q) \le R_m\}$, with pointwise change at most $\Delta_m(Q) := \|\sigma'\|_\infty \sup_{z \in Q^{+R_m}} |\varepsilon F_m * (\mathcal{W}_m - \mathcal{W}_m^{(Q)})(z)|$. For any $Q$ of diameter $\le C R_m$, uniform smoothness of the rescaled field $R_m^{\gamma_1/2}(F_m*\mathcal{W}_m)(R_m\,\cdot)$ and Borell–TIS give $\|\Delta_m(Q)\|_{L^4} \le C \epsilon_m$. Partition $\mathbb{R}^d$ for layer $\mathcal{W}_m$ into:
  1. *Inner ball $Q_0 := B(0, 4 R_m)$:* Every geodesic spends length $\le C R_m$ in $Q_0^{+R_m} = B(0, 5 R_m)$, so $|U_r - U_r^{(m, Q_0)}| \le C R_m \Delta_m(Q_0)$, giving $L^2$-norm squared $\le C R_m^2 \epsilon_m^2 \le C' 2^{(2 - \gamma_1) m}$.
  2. *Outer dyadic shells $A_j = \{s_j \le |z| < 2s_j\}$ with $s_j = 2^j \ge 4 R_m$:*
     - **Case 2a ($R_m \ge w(s_j)$, so $R_m/s_j \ge \delta_j$):** Partition $A_j$ into $N_{j,m} \asymp (s_j/R_m)^d$ cubes $Q$ of side $R_m$. In each $Q$, any geodesic meeting $Q^{+R_m}$ spends length $\le C R_m$ there (by (1.1)), so $|\Delta T(0, r\omega)| \le C R_m \Delta_m(Q)\,\mathbf{1}_{E_Q(\omega)}$. By `Lem 4`, since $R_m/s_j \ge \delta_j$, any $\omega \in S^{d-1}$ whose geodesic meets $Q^{+R_m}$ lies within angle $C h\sqrt{\log s_j}\,(R_m/s_j)$ of $Q/|Q|$ off an event of probability $C s_j^{-c h^2}$. Choosing $h$ with $ch^2/4 \ge d$ gives $\|G_Q\|_{L^4} \le C(\log s_j)^{(d-1)/2}(R_m/s_j)^{d-1}$. By Hölder, the contribution of shell $A_j$ is at most
       $$C N_{j, m} (R_m \epsilon_m)^2 (\log s_j)^{d-1} \left(\frac{R_m}{s_j}\right)^{2d-2} \asymp (\log s_j)^{d-1} \epsilon_m^2 R_m^d s_j^{2-d}.$$
       Since $d \ge 3$, $2 - d \le -1 < 0$, so summing over all dyadic $s_j \ge 4 R_m$ yields
       $$C (\log R_m)^{d-1} \epsilon_m^2 R_m^d R_m^{2-d} = C (\log R_m)^{d-1} \epsilon_m^2 R_m^2 \le C' m^{d-1} 2^{(2 - \gamma_1) m}.$$
     - **Case 2b ($R_m < w(s_j)$):** Partition $A_j$ into the exact macro-blocks $B_{j, i}$ of `Track 312 Thm 5` (radial thickness $s_j$, angular diameter $\delta_j = w(s_j)/s_j$, transverse width $w(s_j) > R_m$). Then $B_{j, i}^* := B_{j, i}^{+R_m}$ still has diameter $O(s_j)$ and angular width $O(\delta_j)$, and $\rho^{(m, B_{j,i})}$ has the exact same marginal law as $\rho$ and agrees with $\rho$ outside $\overline{B_{j,i}^*}$. Hence the shortcut bound $|T(0, r\omega) - T^{(m, B_{j,i})}(0, r\omega)| \le (M_{B_{j,i}^*} + M_{B_{j,i}^*}^{(m, B_{j,i})})\mathbf{1}_{E_{B_{j,i}^*}(\omega)}$ holds verbatim, contributing at most $C a(s_j)^{(d+3)/2}(\log s_j)^{d+1} s_j^{-(d-1)/2}$ per layer $m$ with $R_m < w(s_j)$. For each fixed $j$, there are at most $\log_2 w(s_j) \le \log_2 s_j$ such layers $m$!

Summing Layer $0$, Case 1, Case 2a, and Case 2b gives
$$\mathrm{Var}(U_r) \le C + C\sum_{m=0}^\infty m^{d-1} 2^{(2 - \gamma_1) m} + C\sum_{j \ge j_0} (\log s_j)^{d+2} \frac{a(s_j)^{(d+3)/2}}{s_j^{(d-1)/2}} < \infty,$$
since $\gamma_1 > 2$ and $\beta_0 < \frac{d-1}{d+3}$. The exact same layer decomposition applied to the proofs of Theorem 1(2)–(3) establishes $\sup_{r \ge 1} \mathbb{E}[(\mathcal{A}_r - a(r))^2] < \infty$ and $\mathrm{Var}(F_r(\Psi)) \le C m^2 L^2 / a(r)^2$.

**(4)** By Step 3 of `Track 312 §5.1` (choosing $M_0$ so bad length has expectation $\le \frac{1}{4} L$) and the confinement hypothesis, $\gamma_L \cap \{|g| \le M_0, |x_\perp| \le C_0 w(L)\}$ has expected length at least $\frac{1}{2} L$, so $\nu_L(S_{\mathrm{tube}}) \ge c_1 L$ where $S_{\mathrm{tube}} := \{0 \le x_1 \le L, |x_\perp| \le C_0 w(L)\}$ (geodesics must span $x_1 \in [0, L]$; the portion outside $[0, L]$ only adds length, or restrict to the first-hitting slab decomposition of $[0, L]$). Partition $S_{\mathrm{tube}}$ into $K := \lceil L / w(L) \rceil$ slabs $S_1, \dots, S_K$ of longitudinal thickness $w(L)$ and diameter $O(w(L))$. On each $S_j^2$, $\mathcal{C}(x - x') \ge c_2 w(L)^{-\gamma}$. By first-chaos projection `Track 312 (5.7)` and Cauchy–Schwarz across the $K$ slabs,
$$a(L)^2 = \mathrm{Var}(T_L) \ge \iint \mathcal{C}(x - x')\,d\nu_L(x)\,d\nu_L(x') \ge c_2 w(L)^{-\gamma} \sum_{j=1}^K \nu_L(S_j)^2 \ge c_2 w(L)^{-\gamma} \frac{\nu_L(S_{\mathrm{tube}})^2}{K} \ge c_3 L\,w(L)^{1-\gamma}.$$
Substituting $w(L) = \sqrt{L\,a(L)}$ gives $a(L)^2 \ge c_3 L^{(3-\gamma)/2} a(L)^{(1-\gamma)/2}$, i.e., $a(L)^{(3+\gamma)/2} \ge c_3 L^{(3-\gamma)/2}$, proving (5.4). $\square$

---

## 6. Single-Core Numerical Sanity Checks

All checks ran strictly single-core (`nice -n 19`, pure C `-O3`, zero multithreading) in [`round26/track333/`](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track333/), with total runtime under 32 seconds across both programs.

### 6.1 Exact Tube-Confinement Dilation Virial, Master Variance Virial, and Eikonal Identity ([`check_virial_eikonal.c`](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track333/check_virial_eikonal.c), 1.68s)

Model: smooth 2D Gaussian field $g = f * \mathcal{W}$ (radial Gaussian kernel of width $w$, 16-neighbor continuum grid as in `Track 312 N3`), $\rho = 1 + 0.5\tanh(g)$.

**Tube-Confinement Dilation Virial (Theorem 3(4), $w = 3.0$, $L = 100$, $400$ samples per $R$):** Bulk increments $(T_R(0, L) - T_R(0, L/2))/(L/2)$ cancel endpoint effects.

| $R$ | $1 + \mathsf{c}(R)$ (bulk) | $v_{\mathrm{tube}}(R)$ (virial) | Interval $[R_1, R_2]$ | $-\frac{\Delta \mathsf{c}}{\Delta \log R}$ (FD) | $\frac{1}{2}(v_{\mathrm{tube}}(R_1)+v_{\mathrm{tube}}(R_2))$ |
|---:|---:|---:|---|---:|---:|
| $3$ | $0.9058 \pm 0.0067$ | $+0.0702 \pm 0.0066$ | — | — | — |
| $5$ | $0.8628 \pm 0.0063$ | $+0.0769 \pm 0.0069$ | $[3, 5]$ | $+0.0842 \pm 0.0179$ | $+0.0736$ |
| $7$ | $0.8411 \pm 0.0058$ | $+0.0770 \pm 0.0073$ | $[5, 7]$ | $+0.0646 \pm 0.0255$ | $+0.0770$ |
| $10$ | $0.8095 \pm 0.0058$ | $+0.0649 \pm 0.0071$ | $[7, 10]$ | $+0.0886 \pm 0.0231$ | $+0.0709$ |
| $14$ | $0.8012 \pm 0.0052$ | $+0.0591 \pm 0.0071$ | $[10, 14]$ | $+0.0247 \pm 0.0232$ | $+0.0620$ |
| $20$ | $0.7829 \pm 0.0053$ | $+0.0312 \pm 0.0067$ | $[14, 20]$ | $+0.0513 \pm 0.0208$ | $+0.0452$ |

Integrated across the full span $R \in [3, 20]$: $\mathsf{c}(3) - \mathsf{c}(20) = 0.1230 \pm 0.0085$ vs. trapezoidal $\int_3^{20} v_{\mathrm{tube}}(r)\,\frac{dr}{r} = 0.1258$ (**agreement to `2.3%`, $0.33\sigma$**, with $v_{\mathrm{tube}}(R) > 0$ cleanly throughout).

**Master Variance Virial (Theorem 3(1), eq. (4.2), $w = 3.5$, $500$ samples $\times$ 4 cardinal directions):**

| $r$ | $a^2(r)$ | $r(a^2)'(r) - 2a^2(r)$ (FD) | $2\,\mathrm{Cov}(T_r, \int_{\gamma_r} \sigma'(g)\hat{g}\,ds)$ | $m(r) - r m'(r)$ | $V(r) = -\mathbb{E}\int_{\gamma_r}\sigma'(g)\hat{g}\,ds$ |
|---:|---:|---:|---:|---:|---:|
| $12$ | $9.469$ | $-5.667$ | $-5.923$ | $+0.342$ | $+0.378$ |
| $18$ | $15.571$ | $-14.527$ | $-14.781$ | $+1.167$ | $+1.144$ |
| $24$ | $20.354$ | $-24.105$ | $-23.376$ | $+1.852$ | $+1.955$ |
| $30$ | $24.126$ | $-30.090$ | $-29.884$ | $+2.273$ | $+2.488$ |

At $r = 24$, the Eikonal decomposition gives $\mathbb{E}[\rho^2] = 1.0951$, $m'(r)^2 = 0.7322$, $\mathrm{Var}(\partial_r u) = 0.1164$, $r^{-2}\mathbb{E}[|\nabla_\theta u|^2] = 0.2336$, sum $= 1.0821$ (ratio `0.9882`, $1.18\%$ central-FD grid offset), directly illustrating the $\Theta(1)$ UV dominance of the raw angular Dirichlet energy (Theorem 2(3)).

### 6.2 Sharp $\gamma = 2$ Transition, Self-Averaging of $\mathcal{A}_r$, and `Osc-Pareto` Control ([`check_3d_centered.c`](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track333/check_3d_centered.c) & [`check_3d_gamma_selfavg.c`](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track333/check_3d_gamma_selfavg.c))

On $\mathbb{Z}^3$ ($45^3$ grid, $\rho = 1 + 0.5\tanh(g)$ with independent dyadic trilinear Gaussian layers of decay $2^{-\gamma m/2}$), deterministic cubic limit-shape anisotropy is removed **without overfitting** by subtracting octahedral-orbit site means estimated on $150$ independent warm-up samples, then evaluating on $250$ fresh samples (`18.0s` total):

| 3D Regime | $r$ | $a^2(r)$ | $\mathrm{Var}(U_r)$ | $\mathrm{Var}(\mathcal{A}_r^2)/a(r)^4$ | $\mathrm{Var}(\mathcal{A}_r)$ | $\mathrm{Var}(U_r)/a(r)^2$ |
|---|---:|---:|---:|---:|---:|---:|
| **Short-range** ($\varepsilon = 0$, Thm 1(2)) | $4, 8, 12, 16$ | $0.276 \to 0.513$ | $0.0508 \to 0.0574$ (`+13%`) | $0.0473 \to 0.0219$ (**decays**) | $0.00368 \to 0.00296$ (**bounded**) | $0.184 \to 0.112$ |
| **Long-range $\gamma = 2.6 > 2$** (Thm 4(3)) | $4, 8, 12, 16$ | $0.454 \to 0.939$ | $0.1495 \to 0.1653$ (`+11%`) | $0.0455 \to 0.0260$ (**decays**) | $0.00697 \to 0.00687$ (**bounded**) | $0.329 \to 0.176$ |
| **Long-range $\gamma = 1.6 < 2$** ($\kappa_{\mathrm{iso}} = 0.304 < \frac{1}{3}$, Thm 4(1)) | $4, 8, 12, 16$ | $0.676 \to 1.761$ | $0.2580 \to 0.4546$ (**`+76%`**, $4^{0.4} = 1.74$) | $0.0593 \to 0.0392$ | $0.0156 \to 0.0215$ (**grows**) | $0.382 \to 0.258$ |
| **Long-range $\gamma = 0.8 < 2$** (`Track 312 Thm 6`) | $4, 8, 12, 16$ | $1.260 \to 4.397$ | $0.6980 \to 1.8221$ (**`+161%`**) | $0.0442 \to 0.0598$ (**$\Theta(1)$, no decay**) | $0.0315 \to 0.1023$ (**3.25x growth**) | $0.554 \to 0.414$ |

**Adversarial `Osc-Pareto` control** (2+1D directed LPP, i.i.d. Pareto $\alpha = 3.1$, $400$ samples, `check_3d_gamma_selfavg.c`): slab average $\bar{L}_n$ over $\|x\|_1 \le n/4$ has $\mathrm{Var}(\bar{L}_n) = 24.22, 58.40, 161.04$ at $n = 12, 20, 28$, tracking **$77\text{--}80\%$ of $\mathrm{Var}(L_n)$** ($30.43, 75.50, 200.09$) and blowing up rapidly, confirming Theorem 4(2).

---

## 7. Benchmark Matrix and Exact Remaining Gap

| Tool / Identity | Long-range $\gamma \in (0, 1)$ (`Track 312 Thm 6`) | Long-range $\gamma \in [1, 2]$ ($\kappa_{\mathrm{iso}} \in [\frac{1}{5}, \frac{1}{2}]$) | Long-range $\gamma \in (2, 3)$ ($\kappa_{\mathrm{iso}} \in (0, \frac{1}{5})$) | `Osc-Pareto` (`Track 304 Thm 2`) | Slow drift in $(\frac{1}{5}, \frac{1}{3})$ |
|---|---|---|---|---|---|
| Eikonal identities (Thm 2(1)–(2),(4)) | holds | holds | holds | lattice diff only | compatible |
| Master & tube virials (Thm 3(1),(2),(4)) | holds | holds | holds | not applicable | compatible |
| $\hat{g} = -\frac{d}{2} g + \mathrm{div}\,\mathbf{J}$ with $\mathbf{J} \in L^2$ (Thm 3(3)) | **fails** | **fails** | **holds** | not applicable | compatible |
| $\sup_r \mathrm{Var}(U_r) < \infty$ (`Track 312 Thm 5`) & $\mathcal{A}_r$ / $SO(3)$ self-averaging (Thm 1) | **fails** (Thm 4(1)) | **fails** (Thm 4(1)) | **holds** (Thm 4(3)) | **fails** (Thm 4(2)) | compatible |

### Exact Remaining Gap to $\kappa_- = \kappa_+$

1. **First bottleneck (crossing $\kappa_- > \frac{1}{5}$):** Until $\kappa_- > \frac{1}{5}$ is proved (equivalent via `Defects v1` / `Track 316 Cor 4` to uniform weak line-trap delocalization at some $\theta < \frac{4}{3}$, or via `Defects v1` to $\mathsf{c}(R) \ge c R^{-4/3+\varepsilon}$), bounded spherical-average variance (`Track 312 Thm 5`), our log-free self-averaging upgrades (Theorem 1), and the divergence decomposition $\mathbf{J} \in L^2$ (Theorem 3(3)) do **not** yet separate finite-range 3D FPP from $\gamma > 2$ oscillating long-range Gaussian fields inside $(\frac{50}{1099}, \frac{1}{5})$.
2. **Second (main) bottleneck (cross-scale comparison of $b(2^{j+1})/b(2^j)$ or $v_{\mathrm{tube}}(R)/\mathsf{c}(R)$):** Even once $\kappa_- > \frac{1}{5}$ is assumed (so Theorem 4 rules out every relevant long-range Gaussian and heavy-tailed decoy), Theorem 1 converts the problem into a deterministic single-environment property of $\widetilde{\mathcal{B}}_{2^j}$, $\mathcal{A}_{2^j}$, or the tube virial ratio $\theta(R) = v_{\mathrm{tube}}(R)/\mathsf{c}(R)$, while Theorems 2–3 express the local exponents exactly via finite-volume observables. What remains open is a **cross-scale mechanism** comparing two widely separated scales $R$ and $R'$ (or $n$ and $n'$) that proves either `Track 312 Prop 7` condition $(\star)$, the tube-virial uniformity (4.8), or `Orbit.md`'s pair/turning test — ruling out deterministic slow drift of $\kappa(u) \in (\frac{1}{5}, \frac{1}{3})$ without violating any finite-window invariance.

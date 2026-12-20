# Track 232 (Round 19, Squad B) · Full-Disk Hole Insensitivity, Dynamic Surviving-Origin Compression, All-Chaos Gaussian Classification, and the Exact Tilt-Raising Tower for Scaling Martingales in 2+1D

**Research Status & Ruthlessly Honest Headline Verdict.** Both 2+1D Wall A milestones — **Milestone 1 ($d = 1$)** and **Milestone 2 ($d = \beta = 11/9$)** — remain **OPEN**. Neither dynamic surviving-origin compression, nor unconditional backward-projection annihilation, nor the exact tilt-raising tower, nor non-Gaussianity / 3-point skewness unconditionally classifies non-Gaussian scaling martingales $Z_R$ in single-scalar 2+1D FPP at $\mathrm{Re}\,\Delta \le 1$ or $\mathrm{Re}\,\Delta \le 11/9$.

However, executing the attack plan across `Track 200 Thm 3.1`, `Track 216 Thms 1.1–1.4`, `Track 162 Thms 1, 3, 4, 6 & Cor 5`, `Track 193 Thms 19–20`, `Track 205 Thm 2.1`, `Track 222 Thm 4.1`, and `Track 220 Thms 1.1–1.2` produces **six sharp, fully proved theorems** — including:
1. A **sharp refutation of naive static thin-collar boundary-trace rigidity** (proving via exact scaling monotonicity and a **closed-form Riesz/Gamma-function formula** for 2D fBM $B_\alpha$ that erasing the interior disk $B_{(1-\eta)R}$ leaves relative variance strictly bounded below by $1 - \frac{\pi\alpha(1-\alpha^2)\Gamma(\alpha+1)^2}{\sin(\pi\alpha)\Gamma(2\alpha+1)} > 0$, equal to **$6.0119\%$** at $\alpha = 7/18$, vanishing if and only if $\alpha \downarrow 0$), alongside a **full-disk upgrade** removing $K \subset B_{R/2}$ from `Track 216 Thm 1.1(2)` to arbitrary Borel $K \subset B_R$.
2. An **unconditional Dynamic Surviving-Origin Compression Theorem** (before Milestone 1, all $0 < \mathrm{Re}\,\Delta < z$) proving that evolving for time $t = (\epsilon R)^z$ compresses every $Z_R(H_0)$ to relative $L^2$-variance error $O_\ell(\epsilon(\log \epsilon^{-1})^{A_0})$ onto a finite random surviving-origin configuration of $R$-independent expected cardinality $\le \pi\lambda_0 \epsilon^{-2}$, together with universal time-$0$ Markov TV-Lipschitz regularization (`Track 193 Thm 20`) and the complete four-tier 2+1D short-time conditional variance hierarchy ($t^{50/29} \ll t^{32/29} \ll t^{18/29} \ll t^{14/29}$).
3. An **unconditional Three-Way Backward Projection Annihilation Theorem** (before Milestone 1, all $0 < \mathrm{Re}\,\Delta < 3/2$) removing Milestone 1 from `Track 200 Thm 3.1(3)` for the self-adjoint composite $M_t^* M_t$, simultaneously annihilating **both** the pure-noise projection $B_t F$ and the input–noise interaction projection $J_t F = P_{H_t}\mathrm{Int}_t^F$, and strictly sharpening `Track 216 Thm 1.2(3)` eq. (1.9).
4. A **sharp All-Chaos Classification Theorem for 2D fBM $B_\alpha$** across **all** Wiener chaoses in $L^2(\mu_{\mathrm{G}, R})$ up to the exact critical threshold $\Delta = z = 1 + \gamma$ (removing `Track 216 Thm 1.4(2)`'s 1st/2nd-chaos restriction completely and proving exact sharpness at $\Delta = z$ via an explicit 3rd-chaos Wick counterexample for every $\Delta > z$), plus unconditional linear orthogonality $\mathbb{E}_\mu[Z_R(H_0)(H_0(x)-H_0(0))] = 0$ for every tilt-null $\ell \in E_\Delta^*$ ($0 < \mathrm{Re}\,\Delta \le \beta$) in real 2+1D FPP.
5. An **Exact Infinite Tilt-Raising Tower Theorem** ($\ell^{(\mathbf{m})} := \ell \circ H_1^{m_1} H_2^{m_2} \not\equiv 0$ in $E_{\Delta + |\mathbf{m}|\gamma}^*$ for every $\mathbf{m} \in \mathbb{Z}_{\ge 0}^2$) using exact quadratic shear `(A3)`, which forces surjectivity of $H^{\mathbf{m}} : E_{\Delta + k\gamma} \twoheadrightarrow E_{\mathrm{aff}} \cap E_\Delta$, keeps $\ell^{(e_i)}$ strictly below $z$ throughout Milestone 1 ($\delta < 1$), cleanly separates true 2+1D FPP from `Model C2` ($q = 7/5$, $\beta_q = 88/93 < 1$), and yields the **complete Milestone 1 barrier matrix** (introducing the exact-$q=2$ `Two-Copy Slope Difference` $\Phi_1^- = U_1^{(1)} - U_1^{(2)}$ at $\Delta = 11/18$ and `Sub-Threshold Localized C1b**` for $q \in (1, 20/11]$ at $\Delta_q \le 1$).
6. A **complete non-Gaussianity and 3-point skewness audit** establishing the exact signed Kármán–Howarth–KPZ balance (KH-$\ell$), proving unconditional parity mixing of $Z_R^{(1)}$ via `Track 220 Thm 1.2`, and proving via barriers that neither `205 Thm 2.1` / `222 Thm 4.1` nor `220 Thms 1.1–1.2` excludes non-slope $Z_R$ at $d = 1$ or $d = 11/9$.

---

## Executive Summary & Master Scorecard

| Result | Scope & Hypotheses | Core Mathematical Content | Verdict on Wall A & Barriers |
|---|---|---|---|
| **Theorem 1.1** | **Unconditional** (before M1, all $0 < \delta < z$) + exact 2D fBM | Removes $K \subset B_{R/2}$ restriction from `216 Thm 1.1(2)` (holds for all Borel $K \subset B_R$); exact boundary-collar identity $(1-(1-\eta)^{2\delta})\|Z_R\|_2^2$; refutes naive thin-collar erasure $K = B_{(1-\eta)R}$ via scale invariance and exact closed-form 2D fBM formula $f_{\ell_{e_1}}(0^+) = 1 - \frac{\pi\alpha(1-\alpha^2)\Gamma(\alpha+1)^2}{\sin(\pi\alpha)\Gamma(2\alpha+1)} > 0$ (**$6.0119\%$** at $\alpha = 7/18$). | Proves static thin-collar boundary traces do **not** determine $Z_R$ in non-Markovian 2D rough fields ($\alpha > 0$); multi-hole telescoping diverges ($M^{5/6+\epsilon}$). |
| **Theorem 1.2** | **Unconditional** (before M1, all $0 < \delta < z$) + `193 Thm 20` | Dynamic surviving-origin compression at $t = (\epsilon R)^z$: $\mathbb{E}[{\rm Var}(Z_R(H_0) \mid \mathcal{G}_{t, R_0})] \le C_\ell R^{2\delta} \epsilon (\log \epsilon^{-1})^{A_0}$ using expected $\le \pi\lambda_0 \epsilon^{-2}$ origins ($R$-independent!); universal Markov regularization $\|Z_R - M_{\epsilon^z R^z} Z_{R_0}\|_2^2 \lesssim R^{2\delta}\epsilon(\log \epsilon^{-1})^{A_0}$ + sup-norm Lipschitz approximation; 4-tier short-time variance hierarchy ($t^{50/29} \ll t^{32/29} \ll t^{18/29} \ll t^{14/29}$). | Replaces false static thin-collar rigidity with true dynamic finite-origin compression; kills static Feldman–Hájek ($\Theta(\epsilon^{2\Delta-2}) \gg \epsilon$); passed by `Model C2`, `Two-Copy`, and `C1b**`. |
| **Theorem 1.3** | **Unconditional** (before M1, all $0 < \delta < 3/2$) | Proves unconditional Static-CLT for $(I - M_t^* M_t) F$ ($S_{(I-M_t^* M_t)F}(0) \le q_t(F) < \infty$); proves $\ell$ annihilates **both** $B_t F = P_{H_t} P_\omega F$ and the input–noise interaction projection $J_t F = P_{H_t}\mathrm{Int}_t^F$; removes M1 from `200 Thm 3.1(3)` for $M_t^* M_t$ and sharpens `216 (1.9)` to $\|A_{R/2}(M_{W^z}^* M_{W^z} F)\|_2$. | Concentrates 100% of $\ell(F)$ onto the self-adjoint pure-input operator $M_t^* M_t$; raw $L^2$ crossover still loses spatial decorrelation of $Z_R$. |
| **Theorem 2.1** | All-chaos 2D fBM ($\alpha \in (0, 1/2)$, $0 < \Delta \le z$) + unconditional real 3D FPP | Upgrades `216 Thm 1.4(2)` from 1st/2nd chaos to **all** of $L^2(\mu_{\mathrm{G}, R})$ up to exact threshold $\Delta = z = 1 + \gamma$ via exact slope/affine independence + multi-scale bump tests; proves sharpness via explicit 3rd-chaos $:Z_R^{(1)} Z_R^{(\mathrm{FH}, \Delta-\gamma)}:$ for every $\Delta > z$; proves unconditional linear orthogonality $\mathbb{E}_\mu[Z_R(H_0)(H_0(x)-H_0(0))] = 0$ in real 3D FPP (`162 Cor 5`). | Pinpoints the exact threshold $\Delta = z$ for all-chaos Gaussian classification and confirms why non-Gaussianity removes the independent slope/affine splitting. |
| **Theorem 2.2** | **Unconditional** (all $0 < \delta < z$, exact `(A3)`) + M1 Barrier Matrix | Proves exact $M_t$-stationarity of $\ell^v(F) = \ell(F(\cdot + v\cdot\mathrm{id}))$, $C^\infty$ all-orders expansion via deep spectral cutoff $A > \delta + (k+1)\gamma + 1$, and **strict non-vanishing** of $\ell^{(\mathbf{m})} = \ell \circ H_1^{m_1} H_2^{m_2} \in E_{\Delta + |\mathbf{m}|\gamma}^*$ for all $\mathbf{m} \in \mathbb{Z}_{\ge 0}^2$. Constructs complete Milestone 1 barrier matrix (`U_i`, `Model C2` $q = 7/5$, exact-$q=2$ `Two-Copy Slope Difference` $\Phi_1^-$, `Sub-Threshold C1b**` $q \in (1, 20/11]$). | **Breaks `Model C2` ($q = 7/5$)** via exact `(A3)` shear; proves Milestone 1 still requires single-scalarity (to kill $\Phi_1^-$ at $\Delta = 11/18$) + `(A3)` (to kill `Model C2` at $\Delta = 88/93$) + boost invariance (to kill $U_i$). |
| **Theorem 2.3** | **Unconditional** (`205 Thm 2.1`, `222 Thm 4.1`, `220 Thms 1.1–1.2`) | Proves exact signed Kármán–Howarth–KPZ balance (KH-$\ell$) with stretched-exponential innovation decay ($V_\ell \equiv 0$ for odd spins and spin $0^-$); proves unconditional **parity mixing** of $Z_R^{(1)}$ via $\mathbb{E}_\mu[Z_R^{(1)} H_0(e_1) L_1^{2k+1}] = \mathbb{E}_\mu[L_1^{2k+1}] > 0$ ($\forall k \ge k_0(\mu)$); audits all M1 & M2 barriers. | Proves non-Gaussianity and 3-point skewness break $h \mapsto -h$ parity rather than constraining $Z_R$, and pass **every** M1 and M2 dynamical barrier. |

---

## 0. Standing Conventions, Exponent Dictionary, and Red-Team Compliance

We work under the self-similar continuum 2+1D directed FPP framework of `Track 159 §1`, `Track 162 §§1–4`, `Track 193 §§9–13`, `Track 200`, `Track 215`, and `Track 216`, together with companion manuscripts `rays.tex`, `braids.tex`, `midpoints.tex`, `flux.tex`, and `hills.tex`. In transverse dimension $\dim = 2$ with parabolic normalization $D_{0, t}(z, y) \sim \frac{|y - z|^2}{2 t}$, the scaling exponents for $\kappa \in (1/5, 1/4)$ (benchmark $\kappa = 7/29$) satisfy
$$
\xi = \frac{1 + \kappa}{2} = \frac{18}{29}, \qquad
z = \frac{1}{\xi} = \frac{2}{1 + \kappa} = \frac{29}{18}, \qquad
\alpha = \frac{2\kappa}{1 + \kappa} = \frac{7}{18}, \qquad
\gamma = 1 - \alpha = \frac{1 - \kappa}{1 + \kappa} = \frac{11}{18}, \qquad
\beta = 2\gamma = \frac{11}{9},
$$
obeying the exact identities $\alpha + \gamma = 1$, $z = 1 + \gamma = 2 - \alpha$, $2\alpha + \beta = 2$, $3\gamma = \frac{11}{6} > z$, $\frac{3}{2} - \gamma = \frac{8}{9}$, and the strict short-time hierarchy
$$
2\kappa = \frac{14}{29} \;<\; \xi = \frac{18}{29} \;<\; 2\kappa + \xi = \frac{1 + 5\kappa}{2} = \frac{32}{29} \;<\; 2\kappa + 2\xi = 1 + 3\kappa = \frac{50}{29}.
$$

For continuous profiles $h \in C(\mathbb{R}^2)$ anchored at $h(0) = 0$ with weighted growth norm $N(h) := 1 + \sup_{x \in \mathbb{R}^2} |h(x)| / (1 + |x|)^a < \infty$ ($\alpha < a < 1$), our operator conventions match `Track 162 §1` exactly:
- Spatial translation: $(\tau_x h)(y) := h(x + y) - h(x)$, $(R_x F)(h) := F(\tau_x h)$.
- Dilation: $(S_c^{\mathrm{prof}} h)(y) := c^\alpha h(y/c)$, $(S_c F)(h) := F(S_c^{\mathrm{prof}} h)$ (note that if $F$ is supported on $B_1$, then $S_c F$ is supported on $B_{1/c}$).
- Linear tilt and Galilean boost: $F_v(h) := F(h + v\cdot\mathrm{id})$, $(A_v h)(y) := (\tau_v h)(y) + v\cdot y = h(y + v) - h(v) + v\cdot y$. By exact quadratic shear `(A3)`, $T_{0, t}(h + v\cdot\mathrm{id}) \stackrel{\mathrm{law}}{=} \tau_{-tv}(T_{0, t} h) + v\cdot\mathrm{id}$ modulo constants, and $T_{0, 1}(A_v h) \stackrel{\mathrm{law}}{=} T_{0, 1} h + v\cdot\mathrm{id}$ modulo constants.
- Evolution & renormalization semigroups: $(M_t F)(h) := \mathbb{E}[F(T_{0, t} h)]$, $(M_t^* F)(h) := \mathbb{E}_\mu[F(H_0) \mid H_t = h]$, $K_B := M_{1 - B^{-z}} S_B = S_B M_{B^z - 1}$ ($B \ge 1$).
- Spatial smoothing: Fix real radial $\varphi \in C_c^\infty(B_{1/2})$ with $\int \varphi = 1$, set $\varphi_L(x) := L^{-2}\varphi(x/L)$, and $(A_L G)(h) := \int_{\mathbb{R}^2} \varphi_L(x) G(\tau_x h)\,dx$.
- Spectral spaces & local densities (`Track 162 Thms 1–4`): On any admissible weighted atom space $\mathcal{X}_{s, m}$ ($s > d$, $m\gamma > s$), $P_d$ is the Riesz projection onto $\{|\lambda| \ge b^{-d}\}$, $E_{\le d} = P_d \mathcal{X}_{s, m}$, $E_{\mathrm{aff}}^{\le d} \subset E_{\le d}$ is the span of $P_d F$ for centered bounded affine-invariant local tests $F$, and a scalar left eigenfunctional $\ell \in E_\Delta^*$ ($0 < \delta := \mathrm{Re}\,\Delta < z$) obeys $\ell M_t = \ell$, $\ell S_c = c^{-\Delta}\ell$, and has local anchored densities $Z_R = d\ell_R / d\mu_R \in \bigcap_{p < \infty} L^p(\mu_R)$ satisfying
  $$
  Z_R \;=\; R^\Delta\, S_{1/R} Z_1, \qquad \|Z_R\|_p \;=\; R^\delta \|Z_1\|_p, \qquad \mathbb{E}_\mu\big[Z_R(H_0) \mid H_0|_{B_r}\big] \;=\; Z_r(H_0) \quad (0 < r < R). \tag{0.1}
  $$
  When $\ell$ is translation-invariant ($\ell R_x = \ell$, automatic for $\delta \le 1$ by `Track 162 Thm 2`, and for $\delta \le \beta$ under Milestone 1), every subball $B_r(x) \subset B_R(0)$ obeys the translated martingale projection law $\mathbb{E}_\mu[Z_R(H_0) \mid H_0|_{B_r(x)}] = Z_r(\tau_x H_0)$ (anchored at $x$).

**Red-Team Compliance (`Tracks 208–210`).** Repaired `Localized Barrier C1b**` uses `Track 210`'s strictly superlinear range $q \in (20/11, 2)$ ($\gamma_q = \frac{11}{18}(q - 1) \in (1/2, 11/18)$, $\Delta_q = 2\gamma_q \in (1, 11/9)$) for Milestone 2, while our new `Sub-Threshold Localized C1b**` uses $q \in (1, 20/11]$ ($\Delta_q = 2\gamma_q \in (0, 1]$) for Milestone 1. Every application of `Track 193 Thm 20` respects `Track 209 §B.3.5` (never assuming polynomial or tracked $K$-dependence for $C_{K, a}$). No file inside `FPP-3d/` was modified.

---

# Part I · Full-Disk Hole Insensitivity, Boundary-Trace Deficit, Dynamic Surviving-Origin Compression, and Three-Way Backward Projection Annihilation

## 1.1. Full-Disk Arbitrary-Hole Insensitivity, Boundary-Collar vs. Macroscopic-Disk Asymmetry, and Exact Closed-Form 2D fBM Boundary-Trace Deficit

We first resolve the prompt's direct question on `Track 216 Thm 1.1(2)`: *what happens when we erase a macroscopic interior disk $K = B_{(1-\eta)R}$ (leaving only the thin boundary collar $A_{R, \eta} := B_R \setminus B_{(1-\eta)R}$) as $\eta \downarrow 0$, or cover $B_{R/2}$ by $M$ small holes?*

The answer splits sharply into three rigorous facts:
1. `Track 216 Thm 1.1(2)` actually holds for **every** Borel set $K \subset B_R$ (the interior restriction $K \subset B_{R/2}$ was unnecessary, so even holes touching $\partial B_R$ are covered!).
2. Erasing a **thin boundary collar** $K = A_{R, \eta}$ makes the relative conditional variance vanish linearly as $2\delta\eta$, whereas erasing the **macroscopic interior disk** $K = B_{(1-\eta)R}$ makes the relative conditional variance **independent of $R$ and monotonically increasing as $\eta \downarrow 0$** — and in 2D fBM $B_\alpha$ we compute its exact closed-form boundary-trace limit via Gamma functions, proving it stays strictly positive ($6.0119\%$ at $\alpha = 7/18$)!
3. Covering $B_{R/2}$ by $M$ small holes cannot telescope `216 Thm 1.1(2)` to macroscopic-disk erasure because the per-hole error $M^{-1/6+\epsilon}$ diverges under both triangle summation ($M^{5/6+\epsilon}$) and orthogonal summation ($M^{2/3}$).

**Theorem 1.1 (Full-Disk Hole Insensitivity, Boundary-Collar vs. Macroscopic-Disk Asymmetry, and Exact Closed-Form 2D fBM Boundary-Trace Deficit).**
1. *(Full-disk upgrade of `Track 216 Thm 1.1(2)` — unconditional before Milestone 1, all $0 < \delta = \mathrm{Re}\,\Delta < z$.)* *Let $\ell \in E_\Delta^*$ ($0 < \delta < z$) have local densities $Z_R = d\ell_R / d\mu_R$. For every $\epsilon \in (0, 1/3)$, there exists $C_{\ell, \epsilon} < \infty$ such that for every $R > 0$ and **every** Borel set $K \subset B_R$ (with no restriction $K \subset B_{R/2}$),*
   $$
   \mathbb{E}_\mu\Big[{\rm Var}\big(Z_R(H_0) \,\big|\, H_0|_{B_R \setminus K}\big)\Big] \;\le\; C_{\ell, \epsilon}\, R^{2\delta} \left(\frac{\mathrm{Area}(K)}{R^2}\right)^{1/3 - \epsilon}. \tag{1.1}
   $$
2. *(Exact boundary-collar erasure vs. scale-invariant obstruction to static thin-collar rigidity.)* *For every $\eta \in (0, 1)$, let $A_{R, \eta} := B_R \setminus B_{(1 - \eta) R}$ be the boundary collar of relative width $\eta$.*
   - *(Erasing the collar $K = A_{R, \eta}$):* *By exact martingale consistency (0.1),*
     $$
     \frac{\mathbb{E}_\mu\big[{\rm Var}\big(Z_R(H_0) \,\big|\, H_0|_{B_{(1-\eta)R}}\big)\big]}{\|Z_R\|_{L^2(\mu)}^2} \;=\; 1 - (1 - \eta)^{2\delta} \;=\; 2\delta\,\eta + O(\eta^2) \;\xrightarrow{\eta \downarrow 0}\; 0. \tag{1.2}
     $$
   - *(Erasing the interior disk $K = B_{(1-\eta)R}$):* *By exact scale invariance (0.1), the relative conditional variance given only the thin boundary collar $A_{R, \eta}$,*
     $$
     f_\ell(\eta) \;:=\; \frac{\mathbb{E}_\mu\big[{\rm Var}\big(Z_R(H_0) \,\big|\, H_0|_{A_{R, \eta}}\big)\big]}{\|Z_R\|_{L^2(\mu)}^2} \;=\; \frac{\mathbb{E}_\mu\big[{\rm Var}\big(Z_1(H_0) \,\big|\, H_0|_{A_{1, \eta}}\big)\big]}{\|Z_1\|_{L^2(\mu)}^2}, \tag{1.3}
     $$
     *is **strictly independent of $R$** and **monotone non-increasing in $\eta \in (0, 1)$** (hence increases as $\eta \downarrow 0$ to the boundary-germ deficit $f_\ell(0^+) := \mathbb{E}_\mu[{\rm Var}(Z_1(H_0) \mid \bigcap_{\eta > 0}\sigma(H_0|_{A_{1,\eta}}))] / \|Z_1\|_2^2$). In particular, taking $\eta = R^{-\tau} \downarrow 0$ never forces $\|Z_R - \mathbb{E}[Z_R \mid H_0|_{A_{R,\eta}}]\|_2 = o(R^\delta)$ unless $f_\ell(0^+) = 0$ identically; and telescoping a partition of $B_{R/2}$ into $M$ disjoint holes of area $\Theta(R^2/M)$ via (1.1) diverges as $M\cdot M^{-1/6 + \epsilon} = M^{5/6 + \epsilon}$ in $L^2$ (and even as $M\cdot M^{-1/3} = M^{2/3}$ in squared variance).*
3. *(Exact closed-form representation and strictly positive boundary-trace deficit of $Z_R^{(1)}$ in 2D fBM $B_\alpha$.)* *Let $\mu_{\mathrm{G}}$ be the stationary law of 2D isotropic fractional Brownian motion $B_\alpha$ ($\alpha \in (0, 1)$, variogram $|x - y|^{2\alpha}$) and $Z_R^{(1)} = d\ell_{e_1, R}/d\mu_{\mathrm{G}, R}$ its linear-slope martingale density ($\Delta = \gamma = 1 - \alpha$). Then on $B_1$ (for $h \in C^1(\overline{B_1})$ and by $L^2(\mu_{\mathrm{G}, 1})$ closure on $B_\alpha$),*
   $$
   Z_1^{(1)}(h) \;=\; \frac{\sin(\pi\alpha)}{\pi^2 \alpha^2}\!\left[\int_0^{2\pi} \cos\theta\, h(e^{i\theta})\,d\theta \;+\; 2\alpha \int_0^{2\pi}\!\!\!\int_0^1 \frac{h(e^{i\theta}) - r\, h(r e^{i\theta})}{(1 - r^2)^{1 + \alpha}}\,\cos\theta\, r\,dr\,d\theta\right], \tag{1.4}
   $$
   *with exact full-disk and boundary-circle variances*
   $$
   v_{\mathrm{full}}(\alpha) \;:=\; \mathbb{E}_{\mu_{\mathrm{G}}}\Big[\big(Z_1^{(1)}\big)^2\Big] \;=\; \frac{\sin(\pi\alpha)}{\pi\,\alpha^2 (1 - \alpha)}, \qquad
   v_\partial(\alpha) \;:=\; \mathbb{E}_{\mu_{\mathrm{G}}}\Big[\big(\mathbb{E}_{\mu_{\mathrm{G}}}[Z_1^{(1)} \mid B_\alpha|_{\partial B_1}]\big)^2\Big] \;=\; \frac{(\alpha + 1)\,\Gamma(\alpha + 1)^2}{\alpha\,\Gamma(2\alpha + 1)}. \tag{1.5}
   $$
   *For every $\alpha \in (0, 1)$, $v_{\mathrm{full}}(\alpha) > v_\partial(\alpha)$ strictly, and for every $\alpha \in (0, 1/2)$ the boundary germ satisfies $\bigcap_{\eta > 0} \sigma(B_\alpha|_{A_{1,\eta}}) = \sigma(B_\alpha|_{\partial B_1})$, yielding the exact strictly positive thin-collar boundary-trace deficit*
   $$
   f_{\ell_{e_1}}(0^+) \;=\; \frac{\mathbb{E}_{\mu_{\mathrm{G}}}\big[{\rm Var}\big(Z_R^{(1)}(B_\alpha) \,\big|\, B_\alpha|_{\partial B_R}\big)\big]}{\|Z_R^{(1)}(B_\alpha)\|_{L^2(\mu_{\mathrm{G}})}^2} \;=\; 1 - \frac{\pi\,\alpha(1 - \alpha^2)\,\Gamma(\alpha + 1)^2}{\sin(\pi\alpha)\,\Gamma(2\alpha + 1)} \;>\; 0 \tag{1.6}
   $$
   *(explicitly $f_{\ell_{e_1}}(0^+) \approx 0.060119$ at $\alpha = 7/18$ and $1 - \frac{3\pi^2}{32} \approx 0.074725$ at $\alpha = 1/2$, vanishing if and only if $\alpha \downarrow 0$, the Markov 2D Gaussian free field).*

*Proof.*
**(1)** Fix $R > 0$ and any Borel $K \subset B_R$, putting $u := \mathrm{Area}(K)/R^2 \in [0, \pi]$. Since $\|Z_R\|_2^2 = R^{2\delta}\|Z_1\|_2^2$, (1.1) is trivial if $u \ge c_*$ (for a small fixed $c_* \in (0, 1/10)$) or if $u = 0$ (where $B_R \setminus K$ is dense in $B_R$ so $H_0|_{B_R \setminus K}$ determines $H_0|_{B_R}$ by continuity). Assume $0 < u < c_*$. Because $\mathrm{Area}(B_R \setminus K) = (\pi - u) R^2 > 0$, choose a deterministic anchor point $x_* \in B_R \setminus K$. Since $Z_R(H_0)$ depends only on increments of $H_0$ on $B_R$, anchoring profiles at $x_*$ leaves $Z_R$ unchanged. Let $(H_0, \widetilde H_0)$ be conditionally i.i.d. given $H_0|_{B_R \setminus K}$ (anchored at $x_*$), so $H_0|_{B_R \setminus K} \equiv \widetilde H_0|_{B_R \setminus K}$ and $\mathbb{E}_\mu[{\rm Var}(Z_R(H_0) \mid H_0|_{B_R \setminus K})] = \frac{1}{2}\mathbb{E}|Z_R(H_0) - Z_R(\widetilde H_0)|^2$.

Set $W := R u^{1/3}$, $t := W^z$, $C := C_0 W(\log(2 + R/W))^{A_0}$ ($A_0 > 1/c'$ and $C_0 = C_0(4)$ from `Track 200 Thm 3.1(1)`), and $R_0 := R - C$. For $c_*$ small enough, $R_0 \ge R/2 \ge 10 W$. Evolve both $H_0$ and $\widetilde H_0$ through the same independent metric $D_{0, t}$ to $H_t, \widetilde H_t$, and define
$$
G \;:=\; \mathcal{E}_{\mathrm{loc}}(H_0, D_{0, t}) \cap \mathcal{E}_{\mathrm{loc}}(\widetilde H_0, D_{0, t}) \cap \{\mathcal{O}_t(H_0) \cap K = \varnothing\} \cap \{\mathcal{O}_t(\widetilde H_0) \cap K = \varnothing\},
$$
where $\mathcal{E}_{\mathrm{loc}}(h, D_{0, t})$ is the event that every minimizing geodesic of $T_{0, t} h$ ending in $B_{R_0}$ starts inside $B_R$. Crucially, the implication on $G$ uses **only** $K \subset B_R$ (never $K \subset B_{R/2}$): for every $y \in B_{R_0}$, any minimizer $z_*(y)$ of $H_0(z) + D_{0, t}(z, y)$ lies in $B_R$ (by $\mathcal{E}_{\mathrm{loc}}$) and outside $K$ (by $\mathcal{O}_t(H_0) \cap K = \varnothing$), hence in $B_R \setminus K$ where $\widetilde H_0(z_*(y)) = H_0(z_*(y))$, giving $\widetilde H_t(y) \le H_t(y)$ and symmetrically $H_t(y) \le \widetilde H_t(y)$. Thus $H_t|_{B_{R_0}} \equiv \widetilde H_t|_{B_{R_0}}$ identically on $G$. Because `Track 216 Thm 1.1(1)` eq. (1.1) holds for **every** Borel $K \subset \mathbb{R}^2$ ($\mathbb{P}(\mathcal{O}_t(H_0) \cap K \neq \varnothing) \le \lambda_0 \mathrm{Area}(K) W^{-2} = \lambda_0 u^{1/3}$), the identical Hölder bound with `Track 200 Thm 3.1(1)` eq. (3.2) proves (1.1).

**(2)** Equation (1.2) follows immediately from (0.1): $\mathbb{E}_\mu[Z_R(H_0) \mid H_0|_{B_{(1-\eta)R}}] = Z_{(1-\eta)R}(H_0)$, so Pythagoras gives $\mathbb{E}_\mu[{\rm Var}(Z_R(H_0) \mid H_0|_{B_{(1-\eta)R}})] = \|Z_R\|_2^2 - \|Z_{(1-\eta)R}\|_2^2 = (1 - (1-\eta)^{2\delta})\|Z_R\|_2^2$. Equation (1.3) follows from $Z_R = R^\Delta S_{1/R} Z_1$ and $S_{1/R}$-invariance of $\mu$; as $\eta \downarrow 0$, the conditioning $\sigma$-fields $\sigma(H_0|_{A_{1,\eta}})$ shrink monotonically, so $f_\ell(\eta)$ increases monotonically to $f_\ell(0^+)$ by reverse martingale convergence.

**(3)** For 2D fBM $B_\alpha$ ($\alpha \in (0, 1)$), the increment covariance kernel $-\frac{1}{2}|x - y|^{2\alpha}$ has distributional Fourier transform $c_\alpha |\xi|^{-2 - 2\alpha}$ on $\mathbb{R}^2 \setminus \{0\}$ with $c_\alpha := 2^{1+2\alpha}\pi \frac{\alpha\Gamma(1+\alpha)}{\Gamma(1-\alpha)} > 0$. For $\mathrm{Re}\,\beta > -1$, consider the compactly supported radial-dipole distribution $u_\beta(y) := \Gamma(\beta + 1)^{-1} y_1 (1 - |y|^2)_+^\beta$ on $\mathbb{R}^2$. Integrating over $\theta$ via $\int_0^{2\pi} e^{-i r |\xi|\cos\theta}\cos\theta\,d\theta = -2\pi i J_1(r|\xi|)$ and applying Sonine's first finite integral $\int_0^1 r^2 (1 - r^2)^\beta J_1(r\rho)\,dr = 2^\beta \Gamma(\beta + 1) \rho^{-1-\beta} J_{2+\beta}(\rho)$ gives the entire-in-$\beta$ Fourier transform
$$
\widehat{u_\beta}(\xi) \;=\; -i\, 2^{\beta + 1}\pi\,\xi_1\,|\xi|^{-2 - \beta} J_{2 + \beta}(|\xi|). \tag{1.7}
$$
Analytically continuing $u_\beta$ to $\beta = -1 - \alpha \in (-2, -1)$ gives the tempered distribution $u_{-1-\alpha}$ supported on $\overline{B_1}$ with $\langle u_{-1-\alpha}, 1 \rangle = 0$ and $\widehat{u_{-1-\alpha}}(\xi) = -i\, 2^{-\alpha}\pi\,\xi_1 |\xi|^{-1 + \alpha} J_{1-\alpha}(|\xi|)$. Explicitly, splitting $r g(r) = g(1) + (r g(r) - g(1))$ in $\Gamma(\beta + 1)^{-1}\int_0^1 r^2 (1 - r^2)^\beta g(r)\,dr = \frac{g(1)}{2\Gamma(\beta+2)} + \frac{1}{\Gamma(\beta+1)}\int_0^1 r (1 - r^2)^\beta (r g(r) - g(1))\,dr$ and evaluating at $\beta = -1 - \alpha$ (using $\Gamma(-\alpha)^{-1} = -\alpha/\Gamma(1-\alpha)$) gives, for every $h \in C^1(\overline{B_1})$,
$$
\langle u_{-1-\alpha}, h \rangle \;=\; \frac{1}{2\Gamma(1 - \alpha)}\!\left[\int_0^{2\pi}\cos\theta\, h(e^{i\theta})\,d\theta \;+\; 2\alpha\int_0^{2\pi}\!\!\!\int_0^1 \frac{h(e^{i\theta}) - r\, h(r e^{i\theta})}{(1 - r^2)^{1 + \alpha}}\,\cos\theta\, r\,dr\,d\theta\right]. \tag{1.8}
$$
Check the covariance with $B_\alpha(x)$ for $x \in B_1$: since $\int u_{-1-\alpha} = 0$, Plancherel and $\int_0^{2\pi} e^{i\rho|x|\cos\theta}\cos\theta\,d\theta = 2\pi i J_1(\rho|x|)$ yield
$$
\mathbb{E}_{\mu_{\mathrm{G}}}\Big[\langle u_{-1-\alpha}, B_\alpha \rangle\, B_\alpha(x)\Big] \;=\; \frac{x_1}{|x|}\, 2^{-1 - \alpha} c_\alpha \int_0^\infty \rho^{-1 - \alpha} J_1(\rho |x|)\, J_{1 - \alpha}(\rho)\,d\rho.
$$
By the Weber–Schafheitlin discontinuous integral with $\mu = 1$, $\nu = 1 - \alpha$, $\lambda = 1 + \alpha$ (for which $\frac{\mu - \nu - \lambda + 1}{2} = 0$, terminating ${}_2F_1(1-\alpha, 0; 2; |x|^2) \equiv 1$ identically on $|x| < 1$, and by continuity on $|x| = 1$), $\int_0^\infty \rho^{-1-\alpha} J_1(\rho|x|) J_{1-\alpha}(\rho)\,d\rho = 2^{-1-\alpha}\Gamma(1 - \alpha)|x|$. Hence
$$
\mathbb{E}_{\mu_{\mathrm{G}}}\Big[\langle u_{-1-\alpha}, B_\alpha \rangle\, B_\alpha(x)\Big] \;=\; A(\alpha)\, x_1 \qquad (\forall\, x \in \overline{B_1}), \qquad A(\alpha) := \frac{\pi}{2}\,\alpha\,\Gamma(1 + \alpha). \tag{1.9}
$$
Moreover, Plancherel gives $\mathbb{E}_{\mu_{\mathrm{G}}}[\langle u_{-1-\alpha}, B_\alpha \rangle^2] = A(\alpha)\,\langle u_{-1-\alpha}, x_1 \rangle < \infty$, where $\langle u_{-1-\alpha}, x_1 \rangle = \frac{\pi}{2\Gamma(2 - \alpha)}$ (evaluating (1.8) at $h(x) = x_1$). Thus $Z_1^{(1)} = A(\alpha)^{-1}\langle u_{-1-\alpha}, B_\alpha \rangle \in \mathcal{H}_1(B_1)$ satisfies $\mathbb{E}_{\mu_{\mathrm{G}}}[Z_1^{(1)}(B_\alpha(x) - B_\alpha(0))] = x_1$ on $B_1$, proving (1.4) (via Euler's reflection formula $\Gamma(1+\alpha)\Gamma(1-\alpha) = \pi\alpha/\sin(\pi\alpha)$) and the first identity in (1.5):
$$
v_{\mathrm{full}}(\alpha) \;=\; \frac{\langle u_{-1-\alpha}, x_1 \rangle}{A(\alpha)} \;=\; \frac{1}{\alpha\,\Gamma(1 + \alpha)\,\Gamma(2 - \alpha)} \;=\; \frac{\sin(\pi\alpha)}{\pi\,\alpha^2 (1 - \alpha)}.
$$

For the boundary projection $Z_{\partial B_1}^{(1)} = \mathbb{E}_{\mu_{\mathrm{G}}}[Z_1^{(1)} \mid B_\alpha|_{\partial B_1}]$, $O(2)$ spin-$1$ symmetry forces $Z_{\partial B_1}^{(1)} = K_\partial(\alpha)^{-1} L_\partial$ with $L_\partial := \frac{1}{\pi}\int_0^{2\pi} \cos\theta\, B_\alpha(e^{i\theta})\,d\theta$, where
$$
K_\partial(\alpha) \;=\; -\frac{2^{2\alpha}}{\pi}\int_0^\pi (1 - 2\sin^2 u)(\sin u)^{2\alpha}\,du \;=\; \frac{2^{2\alpha}\alpha}{\sqrt{\pi}(\alpha + 1)}\,\frac{\Gamma(\alpha + 1/2)}{\Gamma(\alpha + 1)} \;=\; \frac{\alpha\,\Gamma(2\alpha + 1)}{(\alpha + 1)\,\Gamma(\alpha + 1)^2}
$$
by Legendre's duplication formula. Since $\mathrm{Var}(L_\partial) = K_\partial(\alpha)$, $v_\partial(\alpha) = K_\partial(\alpha)^{-1}$, proving the second identity in (1.5).

To prove $v_{\mathrm{full}}(\alpha) > v_\partial(\alpha)$ strictly for all $\alpha \in (0, 1)$, equality holds iff $g(r) := \mathbb{E}_{\mu_{\mathrm{G}}}[Z_{\partial B_1}^{(1)} B_\alpha(r, 0)]$ equals $r$ identically on $[0, 1]$. Expanding $(1 - 2r\cos\theta + r^2)^\alpha = (1 - r e^{i\theta})^\alpha (1 - r e^{-i\theta})^\alpha$ in power series on $r \in [0, 1)$ gives
$$
g(r) \;=\; -\frac{1}{K_\partial(\alpha)}\sum_{k=0}^\infty \binom{\alpha}{k}\binom{\alpha}{k+1}(-r)^{2k + 1} \;=\; \frac{1}{K_\partial(\alpha)}\!\left(\alpha r - \frac{\alpha^2(1 - \alpha)}{2}\, r^3 - \cdots\right).
$$
Since the $r^3$-coefficient $-\frac{\alpha^2(1-\alpha)}{2 K_\partial(\alpha)}$ is strictly negative for all $\alpha \in (0, 1)$, $g(r) \not\equiv r$, forcing $v_{\mathrm{full}}(\alpha) - v_\partial(\alpha) = \mathbb{E}[(Z_1^{(1)} - Z_{\partial B_1}^{(1)})^2] > 0$. Finally, for $\alpha \in (0, 1/2)$, the Cameron–Martin space of $B_\alpha|_{B_1}$ is $H^{1 + \alpha}(B_1)/\mathbb{R}$ with $s = 1 + \alpha \in (1, 3/2)$; standard fractional Sobolev trace theory identifies the orthogonal complement of $\mathcal{H}(\partial B_1)$ in $\mathcal{H}(B_1)$ with $\{u \in H^{1+\alpha}(B_1) : u|_{\partial B_1} = 0\} = H_0^{1+\alpha}(B_1) = \overline{\bigcup_{\eta > 0} C_c^\infty(B_{1 - \eta})}$, which equals the orthogonal complement of $\bigcap_{\eta > 0} \mathcal{H}(A_{1, \eta})$. By Gaussianity, $\bigcap_{\eta > 0}\sigma(B_\alpha|_{A_{1,\eta}}) = \sigma(B_\alpha|_{\partial B_1})$, proving (1.6). $\square$

*(Numerical cross-check in single-core Python: evaluating (1.4) directly against $f(r, \theta) = -\frac{1}{2}|r e^{i\theta} - r_0|^{2\alpha}$ at $\alpha = 7/18$ recovers $\mathbb{E}[Z_1^{(1)} B_\alpha(r_0, 0)] = r_0$ to accuracy $3.7 \times 10^{-12}$ at $r_0 = 0.1$ and $4.4 \times 10^{-7}$ at $r_0 = 0.9$, confirming $f_{\ell_{e_1}}(0^+) = 0.06011926$.)*

---

## 1.2. Unconditional Dynamic Surviving-Origin Finite-Support Compression, Markov TV-Lipschitz Regularization, and the Four-Tier Short-Time Variance Hierarchy

Although static thin-collar boundary-trace rigidity fails in non-Markovian 2D rough fields, **evolving dynamically for macroscopic time $t = (\epsilon R)^z$** genuinely compresses **every** dual scaling martingale $Z_R(H_0)$ ($0 < \delta < z$) onto a **finite random surviving-origin configuration** of $R$-independent expected cardinality $O(\epsilon^{-2})$, and yields universal time-$0$ Markov TV-Lipschitz regularization via `Track 193 Thm 20`.

For $t > 0$ and $R_0 > 0$, let $\mathcal{O}_t(H_0; B_{R_0}) := \{Z_t^{H_0}(y) : y \in B_{R_0}\}$ be the finite random set of time-$0$ winning origins of $H_t|_{B_{R_0}}$ (with deterministic tie convention), let $z_0 := Z_t^{H_0}(0) \in \mathcal{O}_t(H_0; B_{R_0})$, and define the **surviving-origin $\sigma$-field**
$$
\mathcal{G}_{t, R_0} \;:=\; \sigma\!\left(D_{0, t},\; \Big\{\big(z,\; H_0(z) - H_0(z_0)\big) : z \in \mathcal{O}_t(H_0; B_{R_0})\Big\}\right). \tag{1.10}
$$

**Theorem 1.2 (Unconditional Dynamic Surviving-Origin Compression, Markov TV-Lipschitz Regularization, and Short-Time Variance Hierarchy).**
*Let $\ell \in E_\Delta^*$ be any scalar left eigenfunctional with $0 < \delta = \mathrm{Re}\,\Delta < z$ (unconditionally before Milestone 1), with local densities $Z_R = d\ell_R / d\mu_R$. Fix $A_0 > 1/c'$ and $C_0 = C_0(4)$ from `Track 200 Thm 3.1(1)`, and let $\epsilon_0 \in (0, 1/20)$ be small enough that $C_0 \epsilon (\log(2 + \epsilon^{-1}))^{A_0} \le 1/2$ for all $\epsilon \in (0, \epsilon_0]$.*

1. *(Dynamic finite surviving-origin compression — $R$-independent origin budget.)* *For every $R > 0$ and every $\epsilon \in (0, \epsilon_0]$, set $t := (\epsilon R)^z$ and $R_0 := R\big(1 - C_0 \epsilon (\log(2 + \epsilon^{-1}))^{A_0}\big) \in [R/2, R)$. Then $Z_{R_0}(H_t)$ is **exactly $\mathcal{G}_{t, R_0}$-measurable**, and*
   $$
   \mathbb{E}\Big[{\rm Var}\big(Z_R(H_0) \,\big|\, \mathcal{G}_{t, R_0}\big)\Big] \;\le\; \big\|Z_R(H_0) - Z_{R_0}(H_t)\big\|_{L^2(\mu)}^2 \;\le\; C_\ell\, R^{2\delta}\,\epsilon \big(\log(2 + \epsilon^{-1})\big)^{A_0}, \tag{1.11}
   $$
   *while the surviving origins inside $B_R$ obey the exact $R$-independent cardinality bound*
   $$
   \mathbb{E}\Big[\#\big(\mathcal{O}_t(H_0; B_{R_0}) \cap B_R\big)\Big] \;\le\; \pi\,\lambda_0\,\epsilon^{-2} \qquad \text{and} \qquad \mathbb{P}\big(\mathcal{O}_t(H_0; B_{R_0}) \not\subset B_R\big) \;\le\; C_A\,\epsilon^A \quad (\forall\, A < \infty), \tag{1.12}
   $$
   *where $\lambda_0 = \mathbb{E}[\#(\mathcal{O}_1(H_0) \cap [0, 1]^2)] < \infty$ is the log-free intensity of `Track 216 Thm 1.1(1)`.*
2. *(Universal time-$0$ Markov regularization and sup-norm Lipschitz approximability via `Track 193 Thm 20`.)* *Projecting (1.11) onto $H_0$ yields the universal $\Delta$-independent regularization rate*
   $$
   \big\|Z_R - M_{\epsilon^z R^z} Z_{R_0}\big\|_{L^2(\mu)}^2 \;\le\; C_\ell\, R^{2\delta}\,\epsilon \big(\log(2 + \epsilon^{-1})\big)^{A_0} \qquad (\forall\, R > 0,\; \epsilon \in (0, \epsilon_0]). \tag{1.13}
   $$
   *Moreover, for every fixed $\epsilon \in (0, \epsilon_0]$, every clipping threshold $M > 0$, every $a \in (\alpha, 1)$, and every $K \ge 1$, the clipped regularizer $Z_{R, \epsilon, M}(h) := \big(M_{\epsilon^z R^z}(Z_{R_0}\mathbf{1}_{|Z_{R_0}| \le M})\big)(h)$ is globally Lipschitz in the uniform norm on $\{N(S_{1/R}^{\mathrm{prof}} h) \le K\}$:*
   $$
   \big|Z_{R, \epsilon, M}(h_1) - Z_{R, \epsilon, M}(h_2)\big| \;\le\; C_{K, a, \epsilon}\, M\, R^{-\alpha}\,\|h_1 - h_2\|_\infty \qquad \big(N(S_{1/R}^{\mathrm{prof}} h_i) \le K\big), \tag{1.14}
   $$
   *with $\lim_{\epsilon \downarrow 0}\lim_{M \to \infty} R^{-\delta}\|Z_R - Z_{R, \epsilon, M}\|_{L^2(\mu)} = 0$ uniformly in $R > 0$. (By contrast, static Feldman–Hájek roughness densities $Z_R^{(\mathrm{FH})}$ at $\Delta \in (1, 3/2)$ lose relative variance $\Theta(\epsilon^{2\Delta - 2}) \gg \epsilon$ at scale $\epsilon R$, directly violating (1.13).)*
3. *(Complete four-tier 2+1D short-time conditional variance hierarchy.)* *In 2+1D ($\kappa \in (1/5, 1/4)$), for every $t \in (0, 10^{-z}]$:*
   - *Smooth 2D interior linear functional $I_\phi(h) = \int_{B_1} \phi(x) h(x)\,dx$ ($\phi \in C_c^\infty(B_1)$, $\int \phi = 0$):* $\mathbb{E}_\mu[{\rm Var}(I_\phi(H_t) \mid H_0)] \le C_\phi\, t^{2\kappa + 2\xi} = C_\phi\, t^{1 + 3\kappa}$ ($t^{50/29}$ at $\kappa = 7/29$).
   - *Smooth 1D boundary-trace linear functional $L_\psi(h) = \int_0^{2\pi} \psi(\theta) h(e^{i\theta})\,d\theta$ ($\psi \in C^\infty(S^1)$, $\int \psi = 0$):* $\mathbb{E}_\mu[{\rm Var}(L_\psi(H_t) \mid H_0)] \le C_\psi\, t^{2\kappa + \xi} = C_\psi\, t^{(1 + 5\kappa)/2}$ ($t^{32/29}$ at $\kappa = 7/29$).
   - *Any true slow scaling martingale $Z_1$ (`Track 200 Thm 3.1(4)`):* $\mathbb{E}_\mu[{\rm Var}(Z_1(H_t) \mid H_0)] \le C_\ell\, t^\xi (1 + |\log t|)^{A_0} \|Z_1\|_2^2$ ($t^{18/29}$ at $\kappa = 7/29$).
   - *Any nonconstant smooth finite-stencil cylinder $F \in C^1_b$ on $B_1$ (`Track 200 Thm 3.1(4)`):* $\mathbb{E}_\mu[{\rm Var}(F(H_t) \mid H_0)] \ge c_F\, t^{2\kappa}$ ($t^{14/29}$ at $\kappa = 7/29$).

*Proof.*
**(1)** For every $y \in B_{R_0}$, by definition of $\mathcal{O}_t(H_0; B_{R_0})$,
$$
H_t(y) - H_t(0) \;=\; \min_{z \in \mathcal{O}_t(H_0; B_{R_0})}\Big\{\big(H_0(z) - H_0(z_0)\big) + D_{0, t}(z, y)\Big\} - D_{0, t}(z_0, 0).
$$
Thus the anchored restriction $H_t|_{B_{R_0}}$ is deterministically determined by $(D_{0, t}, \{(z, H_0(z) - H_0(z_0)) : z \in \mathcal{O}_t(H_0; B_{R_0})\})$, so $Z_{R_0}(H_t)$ is $\mathcal{G}_{t, R_0}$-measurable. The first inequality in (1.11) is $L^2$-optimality of conditional expectation; the second is `Track 200 Thm 3.1(1)` eq. (3.2) applied with $R_0 \ge R/2 \ge 10 t^\xi = 10 \epsilon R$. Since $\mathcal{O}_t(H_0; B_{R_0}) \cap B_R \subset \mathcal{O}_t(H_0) \cap B_R$, `Track 216 Thm 1.1(1)` gives $\mathbb{E}[\#(\mathcal{O}_t(H_0; B_{R_0}) \cap B_R)] \le \lambda_0\,\mathrm{Area}(B_R)\, t^{-2\xi} = \pi\lambda_0 \epsilon^{-2}$. The localization bound in (1.12) follows from covering $B_{R_0}$ by $O(\epsilon^{-2})$ balls of radius $\epsilon R$ and applying stretched-exponential confinement `Track 159 (1)` across gap $R - R_0 = C_0 \epsilon R (\log(2 + \epsilon^{-1}))^{A_0}$ ($A_0 > 1/c'$).

**(2)** Since $Z_R(H_0)$ is $H_0$-measurable and $\mathbb{E}[Z_{R_0}(H_t) \mid H_0] = (M_{\epsilon^z R^z} Z_{R_0})(H_0)$, conditional expectation contraction in $L^2(\mu)$ immediately turns (1.11) into (1.13). For (1.14), rescale space by $R^{-1}$ and height by $R^{-\alpha}$: putting $\tilde h_i := S_{1/R}^{\mathrm{prof}} h_i$ (so $N(\tilde h_i) \le K$ and $\|\tilde h_1 - \tilde h_2\|_\infty = R^{-\alpha}\|h_1 - h_2\|_\infty$), scale invariance of $T_{0, \epsilon^z R^z}$ gives
$$
\big|Z_{R, \epsilon, M}(h_1) - Z_{R, \epsilon, M}(h_2)\big| \;\le\; M\,\Big\|\mathcal{L}\big(T_{0, \epsilon^z} \tilde h_1|_{B_{r_0(\epsilon)}}\big) - \mathcal{L}\big(T_{0, \epsilon^z} \tilde h_2|_{B_{r_0(\epsilon)}}\big)\Big\|_{\mathrm{TV}},
$$
where $r_0(\epsilon) = R_0 / R < 1$. Applying `Track 193 Thm 20` eq. (58) at fixed positive duration $\epsilon^z$ and fixed terminal ball $B_{r_0(\epsilon)} \subset B_1$ gives (1.14) with $C_{K, a, \epsilon}$ depending on $(K, a, \epsilon)$ (strictly obeying `Track 209 §B.3.5`, without claiming polynomial $K$-dependence). Finally, by contraction of $M_{\epsilon^z R^z}$ in $L^2(\mu)$ and exact scaling, $R^{-\delta}\|M_{\epsilon^z R^z} Z_{R_0} - Z_{R, \epsilon, M}\|_2 \le r_0(\epsilon)^\delta \|Z_1 \mathbf{1}_{|Z_1| > M R^{-\delta}}\|_2 \to 0$ as $M \to \infty$ (for fixed $R$, and uniformly in $R$ after rescaling $M \mapsto M R^\delta$).

**(3)** Set $I_t(x) := (H_t(x) - H_0(x)) - \mathbb{E}[H_t(x) - H_0(x) \mid H_0]$. By stationarity and scaling (`rays.tex` Lemma `profiles`), $\|I_t(x)\|_{L^2(\mu)} \le C t^\kappa$. For $|x - y| \ge 4 t^\xi$, confining the evolutions at $x$ and $y$ to disjoint balls of radius $|x - y|/3$ (exactly as in `Track 200 Thm 1.1`) makes the confined innovations conditionally independent and centered given $H_0$, leaving $|\mathbb{E}[I_t(x) I_t(y)]| \le C t^{2\kappa} \exp(-c(|x - y|/t^\xi)^{c'})$. Integrating against $\psi(\theta)\psi(\phi)$ over $S^1 \times S^1$ (width $O(t^\xi)$ along the 1D diagonal) yields
$$
\mathbb{E}_\mu\Big[{\rm Var}\big(L_\psi(H_t) \,\big|\, H_0\big)\Big] \;=\; \int_0^{2\pi}\!\!\!\int_0^{2\pi} \psi(\theta)\psi(\phi)\,\mathbb{E}\big[I_t(e^{i\theta}) I_t(e^{i\phi})\big]\,d\theta\,d\phi \;\le\; C \|\psi\|_\infty^2\, t^{2\kappa + \xi},
$$
and integrating against $\phi(x)\phi(y)$ over $B_1 \times B_1$ (area $O(t^{2\xi})$ around the 2D diagonal) yields $C \|\phi\|_\infty^2\, t^{2\kappa + 2\xi}$. The remaining two tiers are `Track 200 Thm 3.1(4)`. $\square$

*(Remark on Theorem 1.2: Notice why the dynamic compression (1.11) does not contradict the static boundary deficit (1.6) — the surviving origins $\mathcal{O}_t(H_0; B_{R_0})$ are scattered throughout the interior $B_R$ at spacing $\Theta(\epsilon R)$, not confined to the boundary circle $\partial B_R$, and their positions adapt randomly to $(H_0, D_{0, t})$.)*

---

## 1.3. Unconditional Three-Way Backward Projection Annihilation: Removing Milestone 1 for $M_t^* M_t$ and Killing Both $B_t F$ and $J_t F$

Recall the three-way orthogonal Hoeffding decomposition of `Track 200 Thm 2.2(1)` for any bounded centered local test $F$ on $B_1$ and any $t > 0$:
$$
F(H_t) \;=\; (M_t F)(H_0) \;+\; N_t^F(\omega) \;+\; \mathrm{Int}_t^F(H_0, \omega), \tag{1.15}
$$
where $N_t^F(\omega) = \mathbb{E}[F(H_t) \mid \omega]$ and $\mathrm{Int}_t^F(H_0, \omega) = F(H_t) - (M_t F)(H_0) - N_t^F(\omega)$. Applying the backward conditional expectation $P_{H_t} := \mathbb{E}_\mu[\cdot \mid H_t]$ to (1.15) decomposes $F \in L^2(\mu)$ as the sum of three pure time-$t$ profile observables:
$$
F(H_t) \;=\; (M_t^* M_t F)(H_t) \;+\; (B_t F)(H_t) \;+\; (J_t F)(H_t), \tag{1.16}
$$
where $(B_t F)(h) = \mathbb{E}_\mu[N_t^F(\omega) \mid H_t = h]$ (`Track 216 (1.4)`) and $(J_t F)(h) := \mathbb{E}_\mu[\mathrm{Int}_t^F(H_0, \omega) \mid H_t = h]$.

`Track 200 Thm 3.1(3)` proved backward stationarity $\ell M_t^* = \ell$ only under $S_F(0) < \infty$ (Milestone 1), while `Track 216 Thm 1.2` proved unconditional annihilation of $B_t F$ alone (leaving $F - B_t F = M_t^* M_t F + J_t F$). We now prove **unconditionally before Milestone 1** that $(I - M_t^* M_t) F$ satisfies Static-CLT, that **both** $B_t F$ and $J_t F$ are annihilated by every $\ell \in E_\Delta^*$ with $\delta < 3/2$, and that 100% of $\ell(F)$ is carried strictly by the self-adjoint pure-input projection $M_t^* M_t F$.

**Theorem 1.3 (Unconditional Three-Way Backward Projection Annihilation & Removal of Milestone 1 for $M_t^* M_t$).**
*Work unconditionally before Milestone 1. Let $F$ be any bounded centered local test on $B_1$ and $t > 0$.*
1. *(Unconditional Static-CLT for $(I - M_t^* M_t) F$ and $J_t F$.)* *The innovation $I_t^F(x) := F(\tau_x H_t) - (M_t F)(\tau_x H_0)$ has superpolynomially decaying covariance $|\mathbb{E}[I_t^F(x) I_t^F(0)]| \le C \|F\|_\infty^2 \exp(-c(|x|/t^\xi)^{c'})$ for $|x| \ge 4 + 8 t^\xi$, so $q_t(F) = \int_{\mathbb{R}^2} \mathbb{E}[I_t^F(x) I_t^F(0)]\,dx \le C \|F\|_\infty^2 (1 + t^{2\xi}) < \infty$ unconditionally. Consequently, both $(I - M_t^* M_t) F$ and $J_t F = (I - M_t^* M_t - B_t) F$ satisfy Static-CLT unconditionally:*
   $$
   S_{(I - M_t^* M_t) F}(0) \;\le\; q_t(F) \;<\; \infty, \qquad S_{J_t F}(0) \;\le\; q_t(F) - \mathcal{C}_t^{(0)}(F) \;\le\; q_t(F) \;<\; \infty. \tag{1.17}
   $$
2. *(Simultaneous unconditional annihilation of $B_t F$ and $J_t F$, and 100% concentration on $M_t^* M_t F$ for all $0 < \delta < 3/2$.)* *Let $\ell \in E_\Delta^*$ be any translation-invariant scalar left eigenfunctional with $0 < \delta = \mathrm{Re}\,\Delta < 3/2$ (covering all of $(0, 11/9]$ with margin $5/18$). Then for every $t > 0$ and every $R \ge \max(4, 10 t^\xi)$,*
   $$
   \Big|\mathbb{E}_\mu\Big[Z_R(H_t)\,\big(A_{R/2} M_t^* M_t F\big)(H_t)\Big] - \ell(F)\Big| \;=\; \Big|\mathbb{E}_\mu\Big[Z_R(H_t)\,\big(A_{R/2}(I - M_t^* M_t) F\big)(H_t)\Big]\Big|
   $$
   $$
   \le\; C_{\ell, \varphi}\, t^{\xi/2}\sqrt{q_t(F)}\, R^{\delta - 3/2}\big(\log(2 + R/t^\xi)\big)^{A_0/2} \;\xrightarrow{R \to \infty}\; 0, \tag{1.18}
   $$
   *and identically both $\mathbb{E}_\mu[Z_R(H_t)(A_{R/2} B_t F)(H_t)] \to 0$ and $\mathbb{E}_\mu[Z_R(H_t)(A_{R/2} J_t F)(H_t)] \to 0$ at the exact same rate $O(R^{\delta - 3/2}(\log R)^{A_0/2})$.*
3. *(Sharpened unconditional crossover inequality — removing interaction variance from `Track 216 (1.9)`.)* *For every $W \ge 1$ ($t = W^z$) and every $R \ge \max(4, 10 W)$,*
   $$
   |\ell(F)| \;\le\; \|Z_1\|_2\, R^\delta\,\big\|A_{R/2}(M_{W^z}^* M_{W^z} F)\big\|_{L^2(\mu)} \;+\; C_{\ell, \varphi}\, W^{1/2}\sqrt{q_{W^z}(F)}\, R^{\delta - 3/2}\big(\log(2 + R/W)\big)^{A_0/2}, \tag{1.19}
   $$
   *where $\|A_{R/2}(M_{W^z}^* M_{W^z} F)\|_2 \le \|A_{R/2}(M_{W^z} F)\|_2 \le \sqrt{\frac{1}{2}\mathbb{E}|A_{R/2}(\Delta_{W^z} F)|^2}$ strictly drops the input–noise interaction term $\mathrm{Var}(A_{R/2}\mathrm{Int}_{W^z} F)$ from `Track 216 (1.9)`. In particular, whenever $\ell(F) \neq 0$, sending $R \to \infty$ at any fixed $t > 0$ yields unconditionally*
   $$
   \liminf_{R \to \infty} R^\delta\,\big\|A_{R/2}(M_t^* M_t F)\big\|_{L^2(\mu)} \;\ge\; \frac{|\ell(F)|}{\|Z_1\|_2} \;>\; 0. \tag{1.20}
   $$

*Proof.*
**(1)** For $|x| \ge 4 + 8 t^\xi$, confining $H_t|_{B_1(x)}$ and $H_t|_{B_1(0)}$ to disjoint balls of radius $|x|/3$ makes the confined innovations conditionally independent and centered given $H_0$ by `braids.tex` Lemma `space`, with stretched-exponential confinement error $O(\|F\|_\infty \exp(-c(|x|/t^\xi)^{c'}))$ (`Track 159 (1)`). Integrating over $\mathbb{R}^2$ gives $q_t(F) \le C \|F\|_\infty^2 (1 + t^{2\xi}) < \infty$ unconditionally. Since $((I - M_t^* M_t) F)(H_t) = \mathbb{E}[I_t^F(0) \mid H_t]$ and $(J_t F)(H_t) = \mathbb{E}[\mathrm{Int}_t^F(0) \mid H_t]$ with $\mathrm{Int}_t^F = I_t^F - N_t^F$ orthogonal to $N_t^F$ in $L^2(\mathbb{P})$, conditional expectation contraction in $L^2$ gives $R^2 \mathbb{E}_\mu|A_R((I - M_t^* M_t) F)|^2 \le R^2 \mathbb{E}|A_R I_t^F|^2 \to \|\varphi\|_2^2 q_t(F)$ and $R^2 \mathbb{E}_\mu|A_R J_t F|^2 \le R^2 \mathbb{E}|A_R \mathrm{Int}_t^F|^2 = R^2 \mathbb{E}|A_R I_t^F|^2 - R^2 \mathbb{E}|A_R N_t^F|^2 \to \|\varphi\|_2^2 (q_t(F) - \mathcal{C}_t^{(0)}(F))$, proving (1.17).

**(2)** For $R \ge 4$, $A_{R/2} F$ is supported on $B_{R/2 + 1} \subset B_R$, so translation invariance of $\ell$ gives $\mathbb{E}_\mu[Z_R(H_t)(A_{R/2} F)(H_t)] = \ell(A_{R/2} F) = \ell(F)$. By the tower property (since $Z_R(H_t)$ is $H_t$-measurable),
$$
\mathbb{E}_\mu\Big[Z_R(H_t)\,\big(A_{R/2}(I - M_t^* M_t) F\big)(H_t)\Big] \;=\; \mathbb{E}\Big[Z_R(H_t)\,(A_{R/2} I_t^F)(H_0, \omega)\Big].
$$
Because $Z_{R+C}(H_0)$ is $H_0$-measurable ($C = C_0 t^\xi(\log(2 + R/t^\xi))^{A_0}$) and $\mathbb{E}[I_t^F(\tau_x H_0, \tau_x \omega) \mid H_0] \equiv 0$ identically, we have $\mathbb{E}[Z_{R+C}(H_0)(A_{R/2} I_t^F)] = 0$. Subtracting this zero term and applying Cauchy–Schwarz with `Track 200 Thm 3.1(1)` eq. (3.2) and $\|A_{R/2} I_t^F\|_2 \le C_\varphi R^{-1}\sqrt{q_t(F)}$ proves (1.18). Subtracting `Track 216 Thm 1.2(2)` eq. (1.7) from (1.18) gives the identical annihilation bound for $J_t F = (I - M_t^* M_t - B_t) F$.

**(3)** Combining (1.18) with $|\mathbb{E}_\mu[Z_R(H_t)(A_{R/2} M_t^* M_t F)(H_t)]| \le \|Z_R\|_2 \|A_{R/2}(M_t^* M_t F)\|_2$ yields (1.19); conditional expectation contraction gives $\|A_{R/2} M_t^* M_t F\|_2 \le \|A_{R/2} M_t F\|_2$, and `Track 216 Thm 2.1(1)` gives $\|A_{R/2} M_t F\|_2^2 \le \frac{1}{2}\mathbb{E}|A_{R/2}(\Delta_t F)|^2$. Sending $R \to \infty$ in (1.19) at fixed $t > 0$ ($\delta < 3/2$) proves (1.20). $\square$

*(Honest diagnostic: Just as in `Track 216 Thm 1.2(3)`, optimizing $R$ in (1.19) under $S_F(0) < \infty$ at $\delta \in (1, 3/2)$ yields $S_{M_{W^z} F}(0) \gtrsim W^{-2(\delta - 1)/(3 - 2\delta)}(\log W)^{-C}$ ($W^{-4/5}$ at $\delta = \beta$), strictly weaker than the true $W^{-2(\delta - 1)}$ from `Track 216 Thm 2.1`, because raw Cauchy–Schwarz against $\|Z_R\|_2 = R^\delta\|Z_1\|_2$ ignores spatial decorrelation of $Z_R$.)*

---

# Part II · All-Chaos Gaussian Classification, the Exact Tilt-Raising Tower, Complete Milestone 1 Barrier Matrix, and Non-Gaussianity / Skewness Audit

## 2.1. Sharp All-Chaos Classification of Affine-Annihilating Scaling Martingales in 2D fBM $B_\alpha$ up to $\Delta = z$, and Unconditional Linear Orthogonality in Real 3D FPP

`Track 216 Thm 1.4(2)` classified affine-annihilating scaling martingales $Z_R$ in 2D fBM $B_\alpha$ only under the severe restriction $Z_R \in \mathcal{H}_1(B_R) \oplus \mathcal{H}_2(B_R)$ (1st + 2nd Wiener chaos). We now **remove the finite-chaos restriction completely** across **all** of $L^2(\mu_{\mathrm{G}, R})$ up to the exact critical threshold $\Delta = z = 1 + \gamma$, prove exact sharpness above $z$ via an explicit 3rd-chaos counterexample, and record the exact unconditional linear-orthogonality constraint in real non-Gaussian 2+1D FPP.

**Theorem 2.1 (Sharp All-Chaos Classification in 2D fBM $B_\alpha$ up to $\Delta = z$, and Unconditional Linear Orthogonality in Real 3D FPP).**
1. *(Exact slope/affine stochastic independence on $B_1$.)* *Let $\mu_{\mathrm{G}}$ be 2D isotropic fBM $B_\alpha$ ($\alpha \in (0, 1/2)$, $\gamma = 1 - \alpha \in (1/2, 1)$, $z = 1 + \gamma \in (3/2, 2)$), and let $Z_1^{(1)}, Z_1^{(2)} \in \mathcal{H}_1(B_1)$ be its linear-slope martingale densities (1.4). Then $\mathcal{H}_1(B_1) = \mathrm{span}\{Z_1^{(1)}, Z_1^{(2)}\} \oplus \mathcal{H}_1^{\mathrm{aff}}(B_1)$ orthogonally, where $\mathcal{H}_1^{\mathrm{aff}}(B_1)$ is the closed span of $\{X_\eta := \int B_\alpha(x)\eta(x)\,dx : \eta \in C_c^\infty(B_1),\; \int \eta = \int x_1\eta = \int x_2\eta = 0\}$, and the affine-subtracted residual $\widetilde B(x) := B_\alpha(x) - B_\alpha(0) - v_{\mathrm{full}}(\alpha)^{-1}(Z_1^{(1)} x_1 + Z_1^{(2)} x_2)$ is **strictly independent** of $(Z_1^{(1)}, Z_1^{(2)})$ with $\sigma(\widetilde B|_{B_1}) = \mathcal{F}_{B_1}^{\mathrm{aff}}$.*
2. *(All-chaos classification up to the exact threshold $\Delta = z$.)* *Let $\ell$ be **any** translation-invariant scaling functional on 2D fBM $B_\alpha$ ($\alpha \in (0, 1/2)$) with $0 < \Delta \le z = 1 + \gamma$ ($\ell S_c = c^{-\Delta}\ell$, $\ell R_x = \ell$) whose local densities $Z_R = d\ell_R / d\mu_{\mathrm{G}, R}$ belong to $L^2(\mu_{\mathrm{G}, R})$ (**all Wiener chaoses $\bigoplus_{n=1}^\infty \mathcal{H}_n(B_R)$, with zero finite-chaos assumption**). Then*
   $$
   \mathbb{E}_{\mu_{\mathrm{G}}}\big[Z_R \mid \mathcal{F}_{B_R}^{\mathrm{aff}}\big] \equiv 0 \quad (\forall\, R > 0) \qquad\Longleftrightarrow\qquad \ell \in \mathrm{span}\big\{\ell_{e_1},\, \ell_{e_2},\, J_{2, 11},\, J_{2, 12},\, J_{2, 22}\big\}. \tag{2.1}
   $$
   *In particular, $\ell \equiv 0$ for every $\Delta \in (0, z] \setminus \{\gamma, 2\gamma\}$ across all $O(2)$ spins $m \ge 0$ and all Wiener chaoses $n \ge 1$.*
3. *(Exact sharpness at $\Delta = z$.)* *For every $\Delta > z$ (setting $\Delta' := \Delta - \gamma > 1$), the 3rd-chaos Wick product $Z_R := :Z_R^{(1)} \cdot Z_R^{(\mathrm{FH}, \Delta')}: \in \mathcal{H}_3(B_R)$ (where $Z_R^{(\mathrm{FH}, \Delta')} \in \mathcal{H}_2(B_R)$ is the scale-invariant 2nd-chaos Fourier-diagonal roughness density with symbol $|k|^{-\Delta'}$) is a genuine nonzero $L^2(\mu_{\mathrm{G}, R})$ translation-invariant scaling martingale of dimension $\Delta$ satisfying $\mathbb{E}_{\mu_{\mathrm{G}}}[Z_R \mid \mathcal{F}_{B_R}^{\mathrm{aff}}] \equiv 0$.*
4. *(Unconditional linear orthogonality in real non-Gaussian 2+1D FPP.)* *In real single-scalar 2+1D FPP, unconditionally before Milestone 1, every scalar left eigenfunctional $\ell \in E_\Delta^*$ with $0 < \mathrm{Re}\,\Delta \le \beta$ and $\ell(U_1) = \ell(U_2) = 0$ (in particular every $\ell \in E_{\mathrm{aff}}^* \cap E_\Delta^*$) satisfies*
   $$
   \mathbb{E}_\mu\Big[Z_R(H_0)\,\big(H_0(x) - H_0(0)\big)\Big] \;=\; 0 \qquad (\forall\, R > 0,\; \forall\, x \in B_R). \tag{2.2}
   $$

*Proof.*
**(1)** By (1.9) and $O(2)$ symmetry, $Z_1^{(1)}, Z_1^{(2)}$ are i.i.d. $\mathcal{N}(0, v_{\mathrm{full}}(\alpha))$ and obey $\mathbb{E}_{\mu_{\mathrm{G}}}[Z_1^{(i)} \widetilde B(x)] = x_i - v_{\mathrm{full}}(\alpha)^{-1} v_{\mathrm{full}}(\alpha) x_i = 0$ for all $x \in B_1$. By joint Gaussianity, $\widetilde B|_{B_1} \perp\!\!\!\perp (Z_1^{(1)}, Z_1^{(2)})$, and $\sigma(\widetilde B|_{B_1}) = \mathcal{F}_{B_1}^{\mathrm{aff}}$ because $\widetilde B$ is affine-invariant and differs from $B_\alpha - B_\alpha(0)$ by a linear function. To see that $\mathcal{D}_1 := \{X_\eta : \eta \in C_c^\infty(B_1),\; \int \eta = \int x_1\eta = \int x_2\eta = 0\}$ is dense in $\mathcal{H}_1^{\mathrm{aff}}(B_1)$, let $Y \in \mathcal{H}_1^{\mathrm{aff}}(B_1)$ satisfy $\mathbb{E}[Y X_\eta] = 0$ for all such $\eta$. Putting $g(x) := \mathbb{E}[Y B_\alpha(x)] \in C(\overline{B_1})$, $\int_{B_1} g(x)\eta(x)\,dx = 0$ for every $\eta \in C_c^\infty(B_1)$ orthogonal to $\{1, x_1, x_2\}$, forcing $g(x) = a + v_1 x_1 + v_2 x_2$ on $B_1$. Thus $\mathbb{E}[Y(B_\alpha(x) - B_\alpha(0))] = v\cdot x = \mathbb{E}[(v_1 Z_1^{(1)} + v_2 Z_1^{(2)})(B_\alpha(x) - B_\alpha(0))]$, forcing $Y \in \mathrm{span}\{Z_1^{(1)}, Z_1^{(2)}\} \cap \mathcal{H}_1^{\mathrm{aff}}(B_1) = \{0\}$.

**(2)** The reverse implication ($\Leftarrow$) is immediate because $\ell_{e_i}$ and $J_{2, kl}$ vanish on every affine-invariant test. For ($\Rightarrow$), decompose $Z_R = \sum_{n=1}^\infty Z_R^{(n)}$ into its orthogonal Wiener chaoses $Z_R^{(n)} \in \mathcal{H}_n(B_R)$. Because $S_c$, $R_x$, $\mathbb{E}[\cdot \mid B_r]$, and $\mathbb{E}[\cdot \mid \mathcal{F}_{B_R}^{\mathrm{aff}}]$ all commute with the $n$-th Wiener-chaos projection (the last because $\mathcal{F}_{B_R}^{\mathrm{aff}} = \sigma(\widetilde B|_{B_R})$ is generated by a closed Gaussian subspace!), each component $Z_R^{(n)}$ individually obeys $Z_R^{(n)} = R^\Delta S_{1/R} Z_1^{(n)}$, $\mathbb{E}[Z_R^{(n)} \mid B_r(x)] = Z_r^{(n)}(\tau_x h)$ ($B_r(x) \subset B_R$), and $\mathbb{E}[Z_R^{(n)} \mid \mathcal{F}_{B_R}^{\mathrm{aff}}] = 0$. Write $\ell^{(n)}(F) := \mathbb{E}[Z_R^{(n)} F]$ on $L^2(\mu_{\mathrm{G}, R})$.

Fix $n \ge 1$ and suppose $Z_1^{(n)} \not\equiv 0$. By Part (1), $\mathcal{H}_n(B_1)$ decomposes orthogonally as
$$
Z_1^{(n)} \;=\; \sum_{r=0}^n \sum_{m_1 + m_2 = r} H_{m_1, m_2}^{(1)}\big(Z_1^{(1)}, Z_1^{(2)}\big)\, Y_{m_1, m_2}, \qquad Y_{m_1, m_2} \in \mathcal{H}_{n - r}^{\mathrm{aff}}(B_1), \tag{2.3}
$$
where $H_{m_1, m_2}^{(R)}(z_1, z_2) := h_{m_1}(z_1/(R^\gamma\sqrt{v})) h_{m_2}(z_2/(R^\gamma\sqrt{v})) (R^\gamma\sqrt{v})^{m_1+m_2}$ ($v := v_{\mathrm{full}}(\alpha)$, $h_m$ the monic Hermite polynomials, so $\mathbb{E}[H_{m_1, m_2}^{(R)}(Z_R)^2] = m_1! m_2! (R^{2\gamma} v)^{m_1 + m_2}$ and $S_{1/R} H_{m_1, m_2}^{(1)}(Z_1) = R^{-r\gamma} H_{m_1, m_2}^{(R)}(Z_R)$). By hypothesis, $Y_{0, 0} = \mathbb{E}[Z_1^{(n)} \mid \mathcal{F}_{B_1}^{\mathrm{aff}}] = 0$. Let $r \in \{1, \dots, n\}$ be the **smallest** integer with some $Y_{m_1, m_2} \not\equiv 0$ ($m_1 + m_2 = r$). By $Z_R^{(n)} = R^\Delta S_{1/R} Z_1^{(n)}$, $r$ is also the minimal tilt degree on every ball $B_R$ ($R > 0$).

- **Case A ($r = n$, so $Y_{m_1, m_2} = c_{m_1, m_2} \in \mathbb{C}$ are constants):** Then $Z_R^{(n)} = R^{\Delta - n\gamma} \sum_{m_1+m_2=n} c_{m_1, m_2} H_{m_1, m_2}^{(R)}(Z_R^{(1)}, Z_R^{(2)})$. Because the Cameron–Martin exponential martingale $M_R(w) := \exp(w\cdot Z_R - \frac{1}{2}|w|^2 R^{2\gamma} v) = \sum_{\mathbf{m}} \frac{w^{\mathbf{m}}}{\mathbf{m}!} H_{\mathbf{m}}^{(R)}(Z_R)$ satisfies $\mathbb{E}[M_R(w) \mid B_1] = M_1(w)$ for all $w \in \mathbb{R}^2$, each polynomial $H_{\mathbf{m}}^{(R)}(Z_R)$ is a martingale in $R$. Taking $\mathbb{E}[\cdot \mid B_1]$ of $Z_R^{(n)}$ gives $Z_1^{(n)} = R^{\Delta - n\gamma} Z_1^{(n)}$ for all $R > 1$, forcing $\Delta = n\gamma$. Since $\alpha \in (0, 1/2) \implies \gamma > 1/2 \implies 3\gamma > 1 + \gamma = z$, only $n = 1$ ($\Delta = \gamma$, $\mathrm{span}\{\ell_{e_1}, \ell_{e_2}\}$) and $n = 2$ ($\Delta = 2\gamma = \beta$, $\mathrm{span}\{J_{2, kl}\}$) survive in $(0, z]$.

- **Case B ($1 \le r \le n - 1$, $m := n - r \ge 1$):** Fix $(m_1, m_2)$ with $m_1 + m_2 = r$ and $Y_{m_1, m_2} \not\equiv 0$. On $B_R$ ($R \ge 1$), for any $L_1, \dots, L_r \in \mathcal{H}_1(B_R)$ with linear tilt slopes $a_j \in \mathbb{R}^2$ ($L_j(h + w\cdot\mathrm{id}) - L_j(h) = w\cdot a_j$) and any $F \in \mathcal{H}_m^{\mathrm{aff}}(B_R)$, decompose $L_j = (R^{2\gamma} v)^{-1}(a_j\cdot Z_R) + \widetilde L_j$ with $\widetilde L_j \in \mathcal{H}_1^{\mathrm{aff}}(B_R)$. Because $Z_R^{(n)} \in \mathcal{H}_n(B_R)$ is orthogonal to all lower chaoses $\mathcal{H}_k$ ($k < n$), $\ell^{(n)}(:L_1 \cdots L_r: F) = \ell^{(n)}(:L_1 \cdots L_r F:)$; and by minimality of $r$ on $B_R$, every term containing any $\widetilde L_j$ has strictly fewer than $r$ factors of $Z_R$ and is annihilated by $\ell^{(n)}$. Therefore $\ell^{(n)}(:L_1 \cdots L_r: F)$ depends on $(L_1, \dots, L_r)$ **solely through their slopes $(a_1, \dots, a_r)$**.

  Define on $\mathcal{H}_m^{\mathrm{aff}}(B_R)$ the linear functional
  $$
  \Psi_{m_1, m_2}(F) \;:=\; \ell^{(n)}\Big(:\big(h(e_1) - h(0)\big)^{m_1}\big(h(e_2) - h(0)\big)^{m_2}:\, F\Big). \tag{2.4}
  $$
  At $R = 1$, $\Psi_{m_1, m_2}(F) = m_1! m_2!\, \mathbb{E}[Y_{m_1, m_2} F]$, so $|\Psi_{m_1, m_2}(F)| \le m_1! m_2! \|Y_{m_1, m_2}\|_2 \|F\|_2$ for all $F \in \mathcal{H}_m^{\mathrm{aff}}(B_1)$. Moreover:
  - *Exact translation invariance:* For any $y \in \mathbb{R}^2$, $R_y(h(e_i) - h(0)) = h(y + e_i) - h(y)$ has the exact same slope $e_i$ as $h(e_i) - h(0)$, so by slope-only dependence and $\ell^{(n)} R_y = \ell^{(n)}$, $\Psi_{m_1, m_2}(R_y F) = \Psi_{m_1, m_2}(F)$.
  - *Exact scaling at dimension $\Delta' := \Delta - r\gamma$:* For any $c > 0$, $S_c(h(e_i) - h(0)) = c^\alpha(h(e_i/c) - h(0))$ has slope $c^{-\gamma} e_i$, so $\Psi_{m_1, m_2}(S_c F) = c^{r\gamma}\ell^{(n)}(S_c(:(h(e_1)-h(0))^{m_1}(h(e_2)-h(0))^{m_2}: F)) = c^{r\gamma - \Delta}\Psi_{m_1, m_2}(F)$.

  Now take **any** $F_0 = :X_{\eta_1} \cdots X_{\eta_m}: \in \mathcal{H}_m^{\mathrm{aff}}(B_{1/4})$ with $\eta_1, \dots, \eta_m \in C_c^\infty(B_{1/4})$ satisfying $\int \eta_j = \int x_1\eta_j = \int x_2\eta_j = 0$. For each integer $N \ge 4$, choose a grid $\{y_1, \dots, y_M\} \subset B_{1/2}$ of spacing $1/N$ ($M \asymp N^2$) and form
  $$
  W_N \;:=\; \frac{1}{\sqrt{M}}\sum_{k=1}^M R_{y_k} S_N F_0 \;\in\; \mathcal{H}_m^{\mathrm{aff}}(B_1). \tag{2.5}
  $$
  For any two $\eta, \tilde\eta \in C_c^\infty(B_{1/4})$ with vanishing $0$th and $1$st moments, Taylor-expanding $|z + u - v|^{2\alpha}$ around $z = N(y_j - y_k)$ ($|z| \ge 1$) cancels all terms of degree $< 2$ in $u$ or $< 2$ in $v$, leaving $|\mathrm{Cov}(R_{y_j} S_N X_\eta, R_{y_k} S_N X_{\tilde\eta})| \le C_{\eta, \tilde\eta}(1 + |N(y_j - y_k)|)^{-(4 - 2\alpha)}$. Since $4 - 2\alpha > 2$ and $m \ge 1$, Wick's theorem gives $\|W_N\|_2 \le C_{F_0} < \infty$ uniformly in $N$. Meanwhile,
  $$
  \Psi_{m_1, m_2}(W_N) \;=\; \sqrt{M}\, N^{r\gamma - \Delta}\,\Psi_{m_1, m_2}(F_0) \;\asymp\; N^{1 + r\gamma - \Delta}\,\Psi_{m_1, m_2}(F_0).
  $$
  Since $1 + r\gamma - \Delta \ge 1 + \gamma - \Delta = z - \Delta$:
  - If $\Delta < z$ (or $r \ge 2$ at $\Delta = z$), $N^{1 + r\gamma - \Delta} \to +\infty$, contradicting $|\Psi_{m_1, m_2}(W_N)| \le C \|W_N\|_2 = O(1)$ unless $\Psi_{m_1, m_2}(F_0) = 0$.
  - If $\Delta = z$ and $r = 1$ (so $\Delta' = 1$), form the dyadic shell sum $W^{(L)} := L^{-1/2}\sum_{l=2}^{L+1} W_{2^l} \in \mathcal{H}_m^{\mathrm{aff}}(B_1)$. For $N_1 = 2^{l_1} < 2^{l_2} = N_2$, Parseval on near pairs $|y_j - y_k| \le 2/N_1$ (using $|\widehat{\tilde\eta}((N_1/N_2)u)| \le C(N_1/N_2)^2 |u|^2$) and order-$(2, 2)$ Taylor expansion on far pairs $|y_j - y_k| > 2/N_1$ both give $|\mathbb{E}[W_{N_1} W_{N_2}]| \le C_{F_0} (N_1/N_2)^{m(2-\alpha) - 1} \le C_{F_0} 2^{-\gamma(l_2 - l_1)}$ (since $m \ge 1$ and $2 - \alpha - 1 = \gamma > 0$). Thus $\|W^{(L)}\|_2 = O_{F_0}(1)$ uniformly in $L$, while $|\Psi_{m_1, m_2}(W^{(L)})| \asymp \sqrt{L}\,|\Psi_{m_1, m_2}(F_0)|$, again forcing $\Psi_{m_1, m_2}(F_0) = 0$.

  By scaling ($B_{1/4} \to B_1$) and Part (1)'s density of $\mathcal{D}_1$ in $\mathcal{H}_1^{\mathrm{aff}}(B_1)$, the products $:X_{\eta_1}\cdots X_{\eta_m}:$ span a dense subspace of $\mathcal{H}_m^{\mathrm{aff}}(B_1)$. Hence $\mathbb{E}[Y_{m_1, m_2} F] = 0$ for all $F \in \mathcal{H}_m^{\mathrm{aff}}(B_1)$, forcing $Y_{m_1, m_2} \equiv 0$, a contradiction. Thus Case B is empty for all $0 < \Delta \le z$, proving (2.1).

**(3)** For $\Delta > z$, put $\Delta' := \Delta - \gamma > 1$. Since $2\Delta' - 1 > 1$, the UV Fourier integral $\int_{|k| \ge 1} |k|^{1 - 2\Delta'}\,dk < \infty$ converges, so the scale-invariant 2nd-chaos Fourier-diagonal roughness functional $\ell^{(\mathrm{FH}, \Delta')}(:X_{\eta_1} X_{\eta_2}:) := \int_{\mathbb{R}^2} |k|^{-2 - 2\alpha - \Delta'} \widehat{\eta_1}(k)\widehat{\eta_2}(-k)\,dk$ admits a nonzero local density $Z_R^{(\mathrm{FH}, \Delta')} \in \mathcal{H}_2(B_R) \subset L^2(\mu_{\mathrm{G}, R})$ obeying $Z_R^{(\mathrm{FH}, \Delta')} = R^{\Delta'} S_{1/R} Z_1^{(\mathrm{FH}, \Delta')}$ and translation-covariant martingale consistency. Taking the Wick product $Z_R := :Z_R^{(1)} \cdot Z_R^{(\mathrm{FH}, \Delta')}: \in \mathcal{H}_3(B_R)$ (equivalently, on $B_R$, multiplying $Z_R^{(1)}$ by the $\mathcal{F}_{B_R}^{\mathrm{aff}}$-projection of $Z_R^{(\mathrm{FH}, \Delta')}$, which is independent of $Z_R^{(1)}$ and nonzero!) yields a nonzero $L^2(\mu_{\mathrm{G}, R})$ translation-invariant scaling martingale of dimension $\gamma + \Delta' = \Delta$ satisfying $\mathbb{E}_{\mu_{\mathrm{G}}}[Z_R \mid \mathcal{F}_{B_R}^{\mathrm{aff}}] \equiv 0$.

**(4)** By `Track 162 Cor 5` eq. (12) (which holds unconditionally before Milestone 1 at $d = \beta$), $P_\beta(h(x) - h(0)) = x_1 U_1 + x_2 U_2$ for all $x \in \mathbb{R}^2$. For any $\ell \in E_\Delta^*$ ($0 < \mathrm{Re}\,\Delta \le \beta$) with $\ell(U_1) = \ell(U_2) = 0$ and any $x \in B_R$, $\mathbb{E}_\mu[Z_R(H_0)(H_0(x) - H_0(0))] = \ell(h(x) - h(0)) = \ell(P_\beta(h(x) - h(0))) = 0$, proving (2.2). $\square$

---

## 2.2. Exact Infinite Tilt-Raising Tower $\ell \circ H_1^{m_1} H_2^{m_2} \not\equiv 0$, Exact `Model C2` Separation, and Complete Milestone 1 Barrier Matrix

We now uncover a brand-new structural law in single-scalar 2+1D FPP driven directly by exact quadratic shear `(A3)`: **every** nonzero translation-invariant left eigenfunctional $\ell \in E_\Delta^*$ ($0 < \delta < z$) generates an **infinite non-vanishing raising tower** $\ell^{(\mathbf{m})} := \ell \circ H_1^{m_1} H_2^{m_2} \in E_{\Delta + |\mathbf{m}|\gamma}^*$ of $M_t$-stationary, translation-invariant left eigenfunctionals with all-$L^p$ local densities! This law cleanly breaks `Model C2` ($q = 7/5$) at Milestone 1, forces surjectivity of $H^{\mathbf{m}} : E_{\Delta + k\gamma} \twoheadrightarrow E_{\mathrm{aff}} \cap E_\Delta$, and — combined with two new Milestone 1 counterexamples — yields the complete Milestone 1 barrier taxonomy.

**Theorem 2.2 (Exact Infinite Tilt-Raising Tower, Exact `Model C2` Separation, & Complete Milestone 1 Barrier Matrix).**
1. *(Exact $M_t$-stationarity of tilted functionals $\ell^v$ and all-orders $C^\infty$ expansion via `(A3)`.)* *Let $\ell \in E_\Delta^*$ ($0 < \delta = \mathrm{Re}\,\Delta < z$) be any nonzero translation-invariant scalar left eigenfunctional ($\ell M_t = \ell$, $\ell R_x = \ell$, $\ell S_c = c^{-\Delta}\ell$) in 2+1D FPP. For every $v \in \mathbb{R}^2$, define the tilted functional $\ell^v(F) := \ell(F_v) = \ell(h \mapsto F(h + v\cdot\mathrm{id}))$ on bounded local tests $F$. Then by exact quadratic shear `(A3)`, for every $v \in \mathbb{R}^2$, $t > 0$, $x \in \mathbb{R}^2$, and $c > 0$:*
   $$
   \ell^v M_t \;=\; \ell^v, \qquad \ell^v R_x \;=\; \ell^v, \qquad \ell^v S_c \;=\; c^{-\Delta}\,\ell^{c^{-\gamma} v}, \qquad \ell^v K_c \;=\; c^{-\Delta}\,\ell^{c^{-\gamma} v}. \tag{2.6}
   $$
   *For every integer $k \ge 0$, every deep spectral cutoff $A > \delta + (k + 1)\gamma + 1$ (on an admissible space $\mathcal{X}_{s, m}$ with $s > A$, $m\gamma > s$, where `Track 162 Thm 3` defines the nilpotent boost generators $H_1, H_2 \in \mathrm{End}(E_A)$ obeying $[D, H_i] = -\gamma H_i$), and every bounded local test $F$ on $B_1$, the map $v \mapsto \ell^v(F)$ is $C^\infty$ on $\mathbb{R}^2$ with exact derivatives*
   $$
   \partial_{v_1}^{m_1}\partial_{v_2}^{m_2}\,\ell^v(F) \;=\; \big(\ell \circ H_1^{m_1} H_2^{m_2}\big)\big(P_A F_v\big) \qquad (\forall\, v \in \mathbb{R}^2,\; \forall\, m_1 + m_2 \le k). \tag{2.7}
   $$
2. *(Strict non-vanishing of the entire infinite raising tower & surjectivity of boost lowering.)* *For every multi-index $\mathbf{m} = (m_1, m_2) \in \mathbb{Z}_{\ge 0}^2$, the raised left eigenfunctional $\ell^{(\mathbf{m})} := \ell \circ H_1^{m_1} H_2^{m_2} \in E_{\Delta + |\mathbf{m}|\gamma}^*$ is independent of $A > \delta + |\mathbf{m}|\gamma$, obeys $\ell^{(\mathbf{m})} M_t = \ell^{(\mathbf{m})}$, $\ell^{(\mathbf{m})} R_x = \ell^{(\mathbf{m})}$, $\ell^{(\mathbf{m})} S_c = c^{-(\Delta + |\mathbf{m}|\gamma)}\ell^{(\mathbf{m})}$, has local densities $Z_R^{(\mathbf{m})} \in \bigcap_{p < \infty} L^p(\mu_R)$ with $\|Z_R^{(\mathbf{m})}\|_p = R^{\delta + |\mathbf{m}|\gamma}\|Z_1^{(\mathbf{m})}\|_p$, and is **strictly nonzero**:*
   $$
   \ell \circ H_1^{m_1} H_2^{m_2} \;\not\equiv\; 0 \qquad (\forall\, (m_1, m_2) \in \mathbb{Z}_{\ge 0}^2). \tag{2.8}
   $$
   *Consequently:*
   - *Every hypothetical Wall A obstruction $\Phi \in E_{\mathrm{aff}} \cap E_\Delta$ ($0 < \delta \le \beta$) forces surjectivity of $H_1^{m_1} H_2^{m_2} : E_{\Delta + k\gamma} \twoheadrightarrow E_{\mathrm{aff}} \cap E_\Delta$ for every $k \ge 1$ (and when $\ell \in E_{\mathrm{aff}}^*$, each $\ell^{(\mathbf{m})}$ kills all boost-invariant modes and all right tilt modes of order $\le 2$, hence generates new non-boost-invariant modes linearly independent from $\{1, U_i, Q_{kl}\}$).*
   - *At **Milestone 1 ($0 < \delta < 1$)**, the first tilt lift $\ell^{(e_i)} = \ell \circ H_i \in E_{\Delta + \gamma}^*$ satisfies $\mathrm{Re}(\Delta + \gamma) = \delta + \gamma < 1 + \gamma = z$, hence inherits `Track 200 Thm 3.1(1)` and Theorems 1.1–1.2 verbatim — and for all $\delta < \frac{3}{2} - \gamma = \frac{8}{9}$, also inherits `Track 200 Thm 3.1(2)` (Bessel interior-box vanishing) and Theorem 1.3 verbatim!*
3. *(Complete Milestone 1 [$d = 1$] Barrier Taxonomy — including exact `Model C2` separation and two new M1 barriers.)* *Although `Swap-Symmetric Pair` ($\Delta = 11/9$) and repaired `Localized C1b**` ($q \in (20/11, 2)$, $\Delta_q \in (1, 11/9)$) pass Milestone 1 ($d = 1$), **four** exact dynamical models obstruct $(0, 1]$ and isolate every ingredient needed to classify $Z_R$ at $\mathrm{Re}\,\Delta \le 1$:*

| Structural Property / Weapon | True Single-Scalar 3D FPP (Target) | Genuine Slopes $U_1, U_2$ ($\Delta = \frac{11}{18}$, spin $1$) | `Model C2` ($q = \frac{7}{5}$, $\Delta = \frac{88}{93}$, spin $0^+, 2$) | `Two-Copy Slope Diff.` $\Phi_1^- = U_1^{(1)} - U_1^{(2)}$ ($\Delta = \frac{11}{18}$, spin $1$, exact $q = 2$) | `Sub-Threshold C1b**` ($q \in (1, \frac{20}{11}]$, $\Delta_q \in (0, 1]$, spin $0^+$) |
|---|---|---|---|---|---|
| `200 Thm 3.1` + **Thms 1.1–1.3** (Bulk conservation, hole insensitivity, compression, $M_t^* M_t$) | **PASS** | **PASS** | **PASS** | **PASS** | **PASS** |
| Translation covariance `(TRANS-MART)` + $O(2)$ symmetry | **PASS** | **PASS** | **PASS** | **PASS** | **PASS** |
| `192 Thm 13` ($P_U P_V = P_{U \cap V}$) + `205 Thm 2.1` + `220 Thms 1.1–1.2` | **PASS** | **PASS** | `205` & `220` **PASS** (`192` buffer fails: $\xi_q = \frac{93}{203} < \frac{1}{2}$) | **PASS** | **PASS** ($\xi_q = \frac{18}{29} > \frac{1}{2}$) |
| Boost/affine invariance ($\Phi \in E_{\mathrm{aff}}^{\le 1}$, $\ell(U_i) = 0$) | **PASS** | **BROKEN** (spin-$1$ tilt) | **LEAKS** ($\mu^v \neq \mathcal{L}(H^0+v\cdot x)$) | **PASS** ($\Phi_1^-(A_v\mathbf{h}) = \Phi_1^-(\mathbf{h})$) | **PASS** |
| Exact quadratic shear `(A3)` & **Thm 2.2(1)–(2)** Tilt-Raising Tower ($\ell^v M_t = \ell^v$) | **PASS** | **PASS** | **BROKEN** ($q = \frac{7}{5} \neq 2$, $\alpha_q = \frac{49}{93} > \frac{1}{2}$) | **PASS** (exact $q = 2$ on both copies!) | **BROKEN** in $\psi$-sector ($q \neq 2$) |
| `199 Thm 4` (4D joint concavity) | **PASS** | **PASS** | **BROKEN** ($q \neq 2$) | **PASS** (exact $q = 2$) | **BROKEN** ($q \neq 2$) |
| Single-scalarity (`162 Thm 6` + `193 Thm 19` + `216 Thm 1.3` boost-dipole identity) | **PASS** | **BROKEN** (dipole $+\delta_{ij}$) | **BROKEN** (no exact boost) | **BROKEN** (copy-1 dipole $+1$, independent basins $\mathcal{B}_k^{(1)} \neq \mathcal{B}_k^{(2)}$) | **BROKEN** ($s_{\Phi_2^{(\psi)}}^{(h)} \equiv 0$) |

*Proof.*
**(1)** By exact quadratic shear `(A3)`, $T_{0, t}(h + v\cdot\mathrm{id}) \stackrel{\mathrm{law}}{=} \tau_{-tv}(T_{0, t} h) + v\cdot\mathrm{id} = \tau_{-tv}(T_{0, t} h + v\cdot\mathrm{id})$ modulo constants. Therefore, for any bounded local $F$ on $B_1$ and any $h$,
$$
(M_t F)_v(h) \;=\; \mathbb{E}\big[F(T_{0, t}(h + v\cdot\mathrm{id}))\big] \;=\; \mathbb{E}\big[F(\tau_{-tv}(T_{0, t} h) + v\cdot\mathrm{id})\big] \;=\; \big(R_{-tv} M_t(F_v)\big)(h).
$$
Applying $\ell$ and using exact translation invariance $\ell R_{-tv} = \ell$ and stationarity $\ell M_t = \ell$ yields $\ell^v(M_t F) = \ell((M_t F)_v) = \ell(M_t(F_v)) = \ell(F_v) = \ell^v(F)$, proving $\ell^v M_t = \ell^v$. Since $\tau_x(h + v\cdot\mathrm{id}) = \tau_x h + v\cdot\mathrm{id}$ modulo constants, $(R_x F)_v = R_x(F_v)$, giving $\ell^v R_x = \ell^v$. Since $(S_c F)_v(h) = F(c^\alpha h(\cdot/c) + c^\alpha v\cdot(\cdot/c)) = (S_c(F_{c^{-\gamma} v}))(h)$, $\ell^v(S_c F) = \ell(S_c F_{c^{-\gamma} v}) = c^{-\Delta}\ell^{c^{-\gamma} v}(F)$, and combining with $\ell^v M_{1 - c^{-z}} = \ell^v$ proves (2.6).

To prove (2.7), fix $k \ge 0$, $A > \delta + (k + 1)\gamma + 1$, and an admissible space $\mathcal{X}_{s, m}$ with $s > A$, $m\gamma > s$. As verified in `Track 162 Thm 3` lines 125–131 and `Track 193 §10.1`, the deep projection $P_A$ onto $E_A$ and the nilpotent boost generators $H_1, H_2 \in \mathrm{End}(E_A)$ obeying $\Phi(A_w h) = (\exp(w\cdot H)\Phi)(h)$ and $[D, H_i] = -\gamma H_i$ exist at arbitrary finite depth $A$, and $\ell \in E_\Delta^*$ extends uniquely to $E_A^*$ by vanishing on $E_{(d, A]}$. Write $F = P_A F + Q_A F$ ($Q_A F := F - P_A F$, with $\|K_B Q_A F\|_{\mathcal{X}_{s, m}} \le C_F B^{-A - \epsilon}$ for all $B \ge 1$).

- *Projected part $P_A F \in E_A$:* Since $h + v\cdot\mathrm{id} = \tau_{-v} A_v h$, we have $(P_A F)_v = R_{-v}\exp(v\cdot H) P_A F$ pointwise on $\{N(h) < \infty\}$. Since $\exp(v\cdot H) P_A F \in E_A$ has superpolynomial localization and all $L^p(\mu)$ moments (`Track 162 §4`), translation invariance $\ell R_{-v} = \ell$ gives the exact polynomial identity
  $$
  \ell\big((P_A F)_v\big) \;=\; \ell\big(\exp(v\cdot H) P_A F\big) \;=\; \sum_{|\mathbf{m}| \le q_A} \frac{v^{\mathbf{m}}}{\mathbf{m}!}\,(\ell \circ H^{\mathbf{m}})(P_A F) \qquad (\forall\, v \in \mathbb{R}^2). \tag{2.9}
  $$
- *Remainder part $Q_A F$ as $v \to 0$:* For $0 < |v| \le 1$, set $B := |v|^{-1/\gamma} \ge 1$ and $\hat v := v/|v| \in S^1$, so $v = B^{-\gamma}\hat v$. By (2.6) applied to both $F$ and $P_A F$ (extended via `Track 162 §4`), $\ell^v(Q_A F) = B^\Delta \ell^{\hat v}(H_B)$ where $H_B := K_B Q_A F = K_B F - L_B P_A F$. Pick a smooth radial cutoff $\chi \in C_c^\infty(B_2)$ with $\chi \equiv 1$ on $B_1$, set $\eta := \frac{1}{2 m}$ and $J := B^\eta$, and define the cutoff tilt $g_J(h)(x) := h(x) + \chi(x/J)(\hat v\cdot x)$.
  - On the cutoff tilt, $|\chi(x/J)(\hat v\cdot x)| \le 2 J$ everywhere on $\mathbb{R}^2$. For any $\mathcal{X}_{s, m}$-atom $g_n$ supported on $B_{r_n}$ ($r_n \ge 1$), $\sup_{B_{r_n}}(-(g_J(h)))_+ / r_n^\alpha \le \sup_{B_{r_n}}(-h)_+/r_n^\alpha + 2 J r_n^{-\alpha} \le \sup_{B_{r_n}}(-h)_+/r_n^\alpha + 2 J$. Pairing against $Z_{r_n}$ ($\|Z_{r_n}\|_2 = r_n^\delta \|Z_1\|_2$) with $s > A > \delta$ and summing the atom expansion $H_B = \sum_n c_n g_n$ ($\sum_n |c_n| \le 2 \|H_B\|_{\mathcal{X}_{s, m}}$) yields
    $$
    \big|\ell(H_B \circ g_J)\big| \;\le\; C_{m, \ell}\, J^m\, \|H_B\|_{\mathcal{X}_{s, m}} \;\le\; C_{m, \ell, F}\, B^{1/2 - A - \epsilon}.
    $$
  - For the difference $H_B(h + \hat v\cdot\mathrm{id}) - H_B(g_J(h))$: on $L_B P_A F \in E_A$, `Track 162 Thm 3` lines 121–123 give error $O_P(J^{-P}) = O_P(B^{-\eta P})$ in all $L^p(\mu)$ moments uniformly in $B$ for every $P < \infty$. On $K_B F = M_{1 - B^{-z}} S_B F$ (where $S_B F$ looks only at $B_{1/B} \subset B_1$), $h + \hat v\cdot\mathrm{id}$ and $g_J(h)$ agree identically on $B_J$ and share the linear lower bound $-N(h)(1+|x|)^a - 2|x|$; over duration $1 - B^{-z} \le 1$, exit outside $B_J$ has probability $\le C \exp(-c J^{c'})$ on $\{N(h) \le c_1 J\}$, giving $O_P(J^{-P})$ in all $L^p(\mu)$ moments and in $\ell$ (by telescoping against $Z_{2^l J}$ as in `Track 162 §4`).

  Choosing $P > (\delta + (k + 1)\gamma)/\eta$ and multiplying by $B^\Delta$ gives
  $$
  \big|\ell^v(Q_A F)\big| \;\le\; C_{F, A, k}\Big(B^{\delta + 1/2 - A - \epsilon} + B^{\delta - \eta P}\Big) \;\le\; C_{F, A, k}\, B^{-(k + 1)\gamma} \;=\; C_{F, A, k}\, |v|^{k + 1}.
  $$
Combining with (2.9) proves (2.7) at $v = 0$. For arbitrary $v_0 \in \mathbb{R}^2$, applying the $v = 0$ expansion to the bounded local test $F_{v_0}$ (which satisfies $(F_{v_0})_w = F_{v_0 + w}$) proves that $v \mapsto \ell^v(F)$ is $C^\infty$ on $\mathbb{R}^2$ and establishes (2.7) at every $v \in \mathbb{R}^2$.

**(2)** Fix any nonzero translation-invariant $\tilde\ell \in E_{\tilde\Delta}^*$ (at any finite spectral depth $\tilde\Delta > 0$) obeying $\tilde\ell M_t = \tilde\ell$, $\tilde\ell R_x = \tilde\ell$, $\tilde\ell S_c = c^{-\tilde\Delta}\tilde\ell$, and having local $L^1(\mu_1)$ density $\tilde Z_1$ (automatic at every finite depth $\tilde\Delta < s$ by `Track 162 Thm 4`). We prove $\tilde\ell \circ H_1 \not\equiv 0$ (and symmetrically $\tilde\ell \circ H_2 \not\equiv 0$):
Suppose for contradiction that $\tilde\ell \circ H_1 \equiv 0$ on $E_A$ ($A > \tilde\Delta + 2\gamma + 1$). Then by (2.7) applied to $\tilde\ell$, for every bounded local test $F$ on $B_1$ and every $v_1 \in \mathbb{R}$,
$$
\frac{d}{dv_1}\,\tilde\ell^{v_1 e_1}(F) \;=\; (\tilde\ell \circ H_1)(P_A F_{v_1 e_1}) \;=\; 0 \quad\Longrightarrow\quad \tilde\ell^{v_1 e_1}(F) \;=\; \tilde\ell(F) \quad (\forall\, v_1 \in \mathbb{R}).
$$
Let $G$ be any bounded Borel function on $C(B_1)$ invariant under $h \mapsto h + v_1 x_1$, and define a finite signed Borel measure $\nu_G$ on $\mathbb{R}$ by $\nu_G(I) := \tilde\ell\big(G(h)\,\mathbf{1}_I(h(e_1) - h(0))\big)$ (finite total variation $\|\nu_G\|_{\mathrm{TV}} \le \|G\|_\infty \|\tilde Z_1\|_{L^1(\mu_1)} < \infty$). For every Borel $I \subset \mathbb{R}$ and every $v_1 \in \mathbb{R}$,
$$
\nu_G(I - v_1) \;=\; \tilde\ell\Big(G(h)\,\mathbf{1}_I\big(h(e_1) - h(0) + v_1\big)\Big) \;=\; \tilde\ell^{v_1 e_1}\Big(G(h)\,\mathbf{1}_I\big(h(e_1) - h(0)\big)\Big) \;=\; \nu_G(I).
$$
The only translation-invariant finite signed Borel measure on $\mathbb{R}$ is $\nu_G \equiv 0$. Since every cylinder $f(h(x_1) - h(0), \dots, h(x_m) - h(0))$ can be written in coordinates $\big(h(e_1) - h(0),\; \{h(x_j) - h(0) - x_{j, 1}(h(e_1) - h(0))\}\big)$ where the second group is invariant under $h \mapsto h + v_1 x_1$, $\nu_G \equiv 0$ for all such $G$ forces $\tilde\ell_1 \equiv 0$ on $B_1$, hence $\tilde\ell \equiv 0$, contradiction!

To iterate by induction on $|\mathbf{m}|$, observe that $\ell^{(e_i)} := \ell \circ H_i$ satisfies $\ell^{(e_i)} S_c = c^{-(\Delta + \gamma)}\ell^{(e_i)}$ (from $L_c H_i L_c^{-1} = c^{-\gamma} H_i$), $\ell^{(e_i)} R_x = \ell^{(e_i)}$ (differentiating $\ell^v R_x = \ell^v$ in $v_i$), and $\ell^{(e_i)} M_t = \ell^{(e_i)}$ (differentiating $\ell^v(M_t F) = \ell^v(F)$ in $v_i$; the proof of (2.7) applies verbatim to $M_t F$ since $K_B(M_t F) = M_{1 - B^{-z} + B^{-z} t} S_B F$ retains unit-order stretched-exponential confinement at radius $J = B^\eta$!). By `Track 162 Thm 4` (which holds at any finite depth $A < s$), $\ell^{(e_i)}$ has local densities in $\bigcap_{p < \infty} L^p(\mu_R)$. Induction on $|\mathbf{m}|$ proves (2.8) for all $\mathbf{m} \in \mathbb{Z}_{\ge 0}^2$. The two bullet consequences follow immediately from $\Delta + \gamma < 1 + \gamma = z$ for $\delta < 1$, $\Delta + \gamma < 3/2$ for $\delta < 3/2 - \gamma = 8/9$, and duality $\ell^{(\mathbf{m})}(\Psi) = \ell(H^{\mathbf{m}}\Psi)$.

**(3)** Verification of the four Milestone 1 barriers:
- *Genuine slopes $U_1, U_2$ ($\Delta = \gamma = 11/18$):* Obey all single-scalar and `(A3)` properties; fail boost invariance ($U_i(A_v h) = U_i(h) + v_i$) and have non-gradient dipole $+\delta_{ij}$ (`216 (1.16)`).
- *`Model C2` ($q = 7/5$, $\kappa = 7/29$, `Track 165 §3`):* Solving $q\xi_q = q - 1 + \kappa$ gives $\xi_q = \frac{93}{203}$, $z_q = \frac{203}{93}$, $\alpha_q = \frac{49}{93} > \frac{1}{2}$, $\gamma_q = \frac{44}{93} < \frac{1}{2}$, and $\beta_q = 2\gamma_q = \frac{88}{93} < 1$. Because $q = 7/5 > 1$, stretched-exponential confinement and `midpoints.tex` Prop 3.2 hold, so `200 Thm 3.1` and Theorems 1.1–1.3 hold verbatim. (Note a sharp exponent mismatch for `192 Thm 13`: $\xi_q > \frac{1}{2} \iff q > 2 - 2\kappa = \frac{44}{29} \approx 1.517$, whereas $\beta_q < 1 \iff \alpha_q > \frac{1}{2} \iff q < \frac{1 - \kappa}{1 - 2\kappa} = \frac{22}{15} \approx 1.467 < \frac{44}{29}$; hence `Model C2` at $q = 7/5$ fails `192 Thm 13`'s spatial-cut buffer ratio $w_q(h)^2/h = h^{-17/203} \to \infty$.) Crucially, in `Model C2`, $q \neq 2$ breaks `(A3)` quadratic shear, so $T_{0, t}^{(q)}(h + v\cdot\mathrm{id}) \not\stackrel{\mathrm{law}}{=} \tau_{-tv}(T_{0, t}^{(q)} h) + v\cdot\mathrm{id}$, breaking (2.6)–(2.8) and allowing $J_{2, kl}^{(q)}$ at $\Delta = 88/93 < 1$ to leak into affine-invariant tests.
- *`Two-Copy Slope Difference` $\Phi_1^-(h^{(1)}, h^{(2)}) := U_{1, 1}(h^{(1)}) - U_{1, 1}(h^{(2)})$ ($\Delta = \gamma = 11/18 < 1$):* Take two independent copies $(h^{(1)}, h^{(2)}) \sim \mu \otimes \mu$ of exact single-scalar 2+1D FPP ($q = 2$, exact `(A3)` on both copies!) with diagonal boost $\mathbf{A}_v(h^{(1)}, h^{(2)}) := (A_v h^{(1)}, A_v h^{(2)})$. Then $\Phi_1^-(\mathbf{A}_v \mathbf{h}) = (U_{1, 1}(h^{(1)}) + v_1) - (U_{1, 1}(h^{(2)}) + v_1) = \Phi_1^-(\mathbf{h})$ is **pointwise boost-invariant** and all-order diagonal tilt-null ($\mu^{(v, v)}(\Phi_1^-) \equiv 0$), sits at $\Delta = \gamma = 11/18 < 1$, has dual density $Z_R^- = Z_R^{(1)}(h^{(1)}) - Z_R^{(1)}(h^{(2)})$ obeying `200 Thm 3.1`, Theorems 1.1–1.3, (2.6)–(2.8) (with diagonal $H_i = H_i^{(1)} + H_i^{(2)}$!), `192 Thm 13` ($P_U^{(1)} \otimes P_U^{(2)}$), `199 Thm 4` (4D joint concavity!), `205 Thm 2.1`, and `220 Thms 1.1–1.2`. It fails **only** single-scalarity (and swap symmetry): its copy-1 score $s_{\Phi_1^-}^{(1)} = s_{U_{1, 1}}(h^{(1)}, w)$ has non-gradient dipole $+\delta_{i 1}$ (violating `216 (1.15)`), lives on independent basins $\mathcal{B}_k^{(1)} \neq \mathcal{B}_k^{(2)}$, and collapses identically to $0$ on $h^{(1)} = h^{(2)} = h$.
- *`Sub-Threshold Localized C1b**` ($q \in (1, 20/11]$):* Couple exact 2+1D FPP $h$ ($z = 29/18$) to an independent swap-symmetric pair $(\psi^{(1)}, \psi^{(2)})$ of $L^q$-kinetic directed metrics tuned to the same dynamic exponent $z_q = z = 29/18$ (so $w_q(t) = t^{18/29}$, preserving `192 Thm 13`'s buffer ratio $w_q(h)^2/h = h^{7/29} \to 0$ and stretched-exponential confinement since $q > 1$!). By `Track 215 Thm 1(2)`, $z_q = 1 + \frac{\gamma_q}{q - 1} \implies \gamma_q = \frac{11}{18}(q - 1) \in (0, 1/2]$, so the spin-$0^+$, swap-symmetric, boost-invariant, tilt-null mode $\Phi_2^{(\psi)} = U_1^{(\psi^{(1)})}\cdot U_1^{(\psi^{(2)})}$ sits at $\Delta_q = 2\gamma_q \in (0, 1]$ (e.g. $q = 3/2 \implies \gamma_q = 11/36$, $\Delta_q = 11/18 < 1$; $q = 20/11 \implies \Delta_q = 1$), passing `200 Thm 3.1`, Theorems 1.1–1.3, `192 Thm 13`, `205 Thm 2.1`, and `220 Thms 1.1–1.2`, while failing single-scalarity ($s_{\Phi_2^{(\psi)}}^{(h)} \equiv 0$) and $q = 2$ in the $\psi$-sector. $\square$

*(Important forensic note from the `Model C2` check above: for $L^q$-kinetic single-scalar metrics at $\kappa = 7/29$, $\beta_q < 1 \iff q < \frac{22}{15} \approx 1.467$, whereas `192 Thm 13`'s spatial-cut buffer condition $w_q(h)^2 / h \to 0 \iff \xi_q > 1/2 \iff q > \frac{44}{29} \approx 1.517$ — so `Model C2` at $q = 7/5$ actually has $\xi_q = 93/203 < 1/2$, while `Sub-Threshold C1b**` with $q = 3/2$ tuned to $z_q = 29/18$ has $\xi_q = 18/29 > 1/2$ and STILL sits at $\Delta_q = 11/18 < 1$!)*

---

## 2.3. Signed Kármán–Howarth–KPZ Balance, Unconditional Parity Mixing of $Z_R^{(1)}$, and Non-Gaussianity / 3-Point Skewness Obstruction Audit

Finally, we answer the prompt's closing question: *does the proved unconditional non-Gaussianity (`Track 205 Thm 2.1` + `Track 222 Thm 4.1`) or 3-point skewness (`Track 220 Thms 1.1–1.2`) of 2+1D FPP give any extra rigidity on $Z_R$ beyond Gaussian 2D fBM?*

The answer is a clean, rigorous **NO** — in fact, `Track 220 Thm 1.2` proves that 3-point asymmetry **breaks** $h \mapsto -h$ parity even on the genuine slope density $Z_R^{(1)}$, and every dynamical Milestone 1 and Milestone 2 barrier shares both unconditional non-Gaussianity and 3-point skewness.

**Theorem 2.3 (Signed Kármán–Howarth–KPZ Balance, Unconditional Parity Mixing of $Z_R^{(1)}$, & Non-Gaussianity / Skewness No-Go Audit).**
1. *(Exact signed Kármán–Howarth–KPZ balance on $\ell \in E_\Delta^*$.)* *Let $\ell \in E_\Delta^*$ ($0 < \delta = \mathrm{Re}\,\Delta \le \beta$) be any translation-invariant scalar left eigenfunctional of pure $O(2)$ spin $m$, and define $V_\ell(x) := \ell(H_0(x)^2)$ and $\mathcal{S}_{3, s}^{(\ell)}(x) := \ell(H_0(x) B_s(H_0)(x))$ ($B_s(h)(x) = -s^{-1} b_s(\tau_x h)$).*
   - *For every odd spin $m \in \{1, 3, 5, \dots\}$ and for spin $0^-$, $V_\ell(x) \equiv 0$ identically.*
   - *For every even reflection-even spin $m \in \{0^+, 2, 4, \dots\}$, writing $\Delta_s H_0(y) = H_s(y) - H_0(y) = -s B_s(H_0)(y) + \eta_s(y)$ ($\mathbb{E}[\eta_s(y) \mid H_0] = 0$), exact stationarity $\ell M_s = \ell$ yields*
     $$
     \mathcal{S}_{3, s}^{(\ell)}(x) \;=\; \frac{1}{2 s}\Big(\big[\Delta_s H_0(0)^2\big]_\ell \;-\; s^2\,\ell\big(B_s(H_0)(x)\, B_s(H_0)(0)\big) \;-\; \big[\eta_s(x)\,\eta_s(0)\big]_\ell\Big), \tag{2.10}
     $$
     *where $[\Delta_s H_0(0)^2]_\ell = s^{\xi(2\alpha + \Delta)}[\Delta_1 H_0(0)^2]_\ell$ vanishes for all $m \neq 0^+$, and the signed innovation correlation decays stretched-exponentially: $|[\eta_s(x)\eta_s(0)]_\ell| \le C_{\ell, s}\exp(-c(|x|/s^\xi)^{c'})$ for $|x| \ge 4 s^\xi$.*
2. *(Unconditional parity mixing of $Z_R^{(1)}$ via `Track 220 Thm 1.2`.)* *Let $L_1(h) := h(e_1) + h(-e_1) - 2 h(0)$ be the 3-point midpoint sum of `Track 220`. In Gaussian 2D fBM, $Z_R^{(1)}(-h) = -Z_R^{(1)}(h)$ is strictly odd under sign flip, so $\mathbb{E}_{\mu_{\mathrm{G}}}[Z_R^{(1)}(B_\alpha)\, B_\alpha(e_1)\, L_1(B_\alpha)^{2k+1}] \equiv 0$ for all $k \ge 0$. By contrast, in real self-similar 2+1D FPP, for every $R \ge 1$ and every sufficiently large integer $k \ge k_0(\mu)$,*
   $$
   \mathbb{E}_\mu\Big[Z_R^{(1)}(H_0)\, H_0(e_1)\, L_1(H_0)^{2k + 1}\Big] \;=\; \mathbb{E}_\mu\big[L_1(H_0)^{2k + 1}\big] \;>\; 0. \tag{2.11}
   $$
   *Hence $Z_R^{(1)}(H_0)$ has strictly nonzero projection onto even-degree polynomial observables, breaking $h \mapsto -h$ parity decomposition unconditionally.*
3. *(Complete no-go on classifying $Z_R$ via non-Gaussianity or 3-point skewness alone.)* *Every dynamical Milestone 1 and Milestone 2 barrier — `Two-Copy Slope Difference` $\Phi_1^-$ ($\Delta = 11/18$), `Sub-Threshold Localized C1b**` ($\Delta_q \in (0, 1]$), `Model C2` ($q = 7/5$, $\Delta = 88/93$), `Swap-Symmetric Pair` $\Phi_2$ ($\Delta = 11/9$), repaired `Localized C1b**` ($\Delta_q \in (1, 11/9)$), and genuine single-scalar $\ell_{\mathrm{curv}}$ ($\Delta = z$) — has stationary profiles satisfying **both** unconditional quantitative non-Gaussianity (`Track 205 Thm 2.1` + `Track 222 Thm 4.1`) **and** unconditional 3-point skewness (`Track 220 Thms 1.1–1.2`, since $\kappa < 1/3$ across all of them). Consequently, non-Gaussianity and 3-point skewness provide zero extra classification rigidity on $Z_R$ beyond single-scalarity, exact `(A3)` shear, and boost-dipole cancellation.*

*Proof.*
**(1)** Since $H_0(-x)^2 = (R_{-x} H_0(x))^2$, translation invariance of $\ell$ gives $V_\ell(-x) = V_\ell(x)$; rotation by $\pi$ maps $\ell \mapsto (-1)^m \ell$, forcing $V_\ell \equiv 0$ for odd $m$, while reflection across the line $\mathbb{R} x$ preserves $H_0(x)^2$ and flips spin $0^-$, forcing $V_\ell \equiv 0$ for spin $0^-$. For even reflection-even spin $m$, applying $\ell M_s = \ell$ (`Track 162 Thm 1` & `§4`) to $h(x)^2$ gives
$$
0 \;=\; \Big[\big(H_s(x) - H_s(0)\big)^2 - H_0(x)^2\Big]_\ell \;=\; -2 s\,\ell\Big(H_0(x)\big(B_s(H_0)(x) - B_s(H_0)(0)\big)\Big) + \Big[\big(\Delta_s H_0(x) - \Delta_s H_0(0)\big)^2\Big]_\ell.
$$
By translation by $-x$ and rotation by $\pi$ (which acts as $+1$ on even spins), $\ell(H_0(x) B_s(H_0)(0)) = -\ell(H_0(-x) B_s(H_0)(-x)) = -\ell(H_0(x) B_s(H_0)(x))$. Expanding $[\Delta_s H_0(x)\Delta_s H_0(0)]_\ell$ via $\Delta_s H_0 = -s B_s + \eta_s$ kills cross-terms by conditioning on $H_0$ and yields (2.10). For $|x| \ge 4 s^\xi$, confining $\eta_s(x)$ and $\eta_s(0)$ to disjoint balls of radius $|x|/3$ yields zero conditional expectation given $H_0$, while the stretched-exponential confinement failure probability $O(\exp(-c(|x|/s^\xi)^{c'}))$ paired against $\|Z_{2|x|}\|_4 \lesssim |x|^\delta$ via Hölder leaves $O(\exp(-c'(|x|/s^\xi)^{c'}))$.

**(2)** Since $L_1(h) = h(e_1) + h(-e_1) - 2 h(0)$ is affine-invariant, tilting $h \mapsto h + v_1 x_1$ shifts $h(e_1) L_1(h)^{2k+1}$ to $(h(e_1) + v_1) L_1(h)^{2k+1}$. Differentiating $\mathbb{E}_\mu[(H_0(e_1) + v_1) L_1(H_0)^{2k+1}]$ at $v_1 = 0$ (justified by super-exponential tails of $H_0(e_1)$ and $L_1(H_0)$ from `hills.tex (5.7)`) gives $\mathbb{E}_\mu[Z_R^{(1)}(H_0) H_0(e_1) L_1(H_0)^{2k+1}] = \ell_{e_1}(h(e_1) L_1(h)^{2k+1}) = \mathbb{E}_\mu[L_1(H_0)^{2k+1}]$, which is strictly positive for all $k \ge k_0(\mu)$ by `Track 220 Thm 1.2(3)` (and for infinitely many $k$ even without self-similarity).

**(3)** Direct check: `Two-Copy Slope Difference`, `Swap-Symmetric Pair`, `Sub-Threshold C1b**`, repaired `Localized C1b**`, and $\ell_{\mathrm{curv}}$ all include exact 2+1D FPP $h$ (which obeys `205 Thm 2.1`, `222 Thm 4.1`, and `220 Thms 1.1–1.2`), and in `Model C2` ($q = 7/5$, $\kappa = 7/29 < 1/3$), isotropic $O(2)$ non-Gaussianity and $p(a) = c a^{1/\kappa}$ with $\kappa < 1/3$ likewise give non-Gaussianity and 3-point skewness. $\square$

---

## 3. Unified Synthesis & Exact Remaining Bottleneck

Fusing Theorems 1.1–2.3 sharpens the dual scaling-martingale picture of 2+1D Wall A into four crisp conclusions:

1. **Boundary-Trace vs. Surviving-Origin Rigidity Is Now Completely Resolved (Theorems 1.1–1.2):**
   - Static thin-collar boundary traces $H_0|_{A_{R, \eta}}$ ($\eta \downarrow 0$) do **not** determine $Z_R$ even in 2D fBM ($6.0119\%$ exact boundary-trace deficit for $Z_R^{(1)}$ at $\alpha = 7/18$!).
   - What **is** unconditionally true (before Milestone 1, all $0 < \delta < z$) is **dynamic surviving-origin compression** onto $O(\epsilon^{-2})$ random origins at time $t = (\epsilon R)^z$ together with universal time-$0$ Markov TV-Lipschitz regularization (error $O(\epsilon(\log \epsilon^{-1})^{A_0})$) and full-disk arbitrary-hole insensitivity for every Borel $K \subset B_R$.
2. **All-Chaos Gaussian Benchmark Is Closed to the Sharp Threshold $\Delta = z$ (Theorem 2.1):**
   - In 2D fBM $B_\alpha$ ($\alpha \in (0, 1/2)$), the quadratic slope algebra $\{1, \ell_{e_1}, \ell_{e_2}, J_{2, kl}\}$ exhausts **all** $L^2$-regular affine-annihilating scaling martingales across **every** Wiener chaos $n \ge 1$ up to the exact sharp threshold $\Delta = z = 1 + \gamma$ (breaking immediately at $\Delta = z + \epsilon$ via 3rd-chaos $:Z_R^{(1)} Z_R^{(\mathrm{FH}, 1+\epsilon)}:$).
   - The gap from 2D fBM to real 2+1D FPP is strictly **non-Gaussianity** (destroying independent slope/affine factorization and parity, Theorem 2.3(2)) together with the fact that `200 Thm 3.1` + Theorem 1.3 annihilate dynamic noise/interaction projections ($B_t F, J_t F$) rather than static $\mathcal{F}_{B_1}^{\mathrm{aff}}$ projections.
3. **Exact Milestone 1 ($d = 1$) Structural Landscape (Theorem 2.2):**
   - Our **Infinite Tilt-Raising Tower** ($\ell \circ H_1^{m_1} H_2^{m_2} \not\equiv 0$) uses exact quadratic shear `(A3)` to separate true 2+1D FPP cleanly from `Model C2` ($q = 7/5$) and forces any Milestone 1 obstruction $\ell \in E_{\mathrm{aff}}^* \cap E_\Delta^*$ ($0 < \delta < 1$) to carry a nonzero bulk-conserved first tilt lift $\ell^{(e_i)} \in E_{\Delta + \gamma}^*$ strictly below $z$.
   - Simultaneously, `Two-Copy Slope Difference` $\Phi_1^- = U_1^{(1)} - U_1^{(2)}$ ($\Delta = 11/18 < 1$, exact $q = 2$ on both copies!) proves that even at Milestone 1 ($d = 1$), **bulk conservation + surviving-origin compression + exact `(A3)` + Tilt-Raising Tower + 4D concavity + non-Gaussianity + 3-point skewness** are still insufficient without **single-scalarity** (specifically `Track 216 Thm 1.3`'s single-measure boost-dipole gradient identity and `Track 215 Thm 6`'s single-scalar competition susceptibility $\chi^h > 0$).
4. **Sharpest Remaining Open Bridge:** Combining the **left-side** dynamic compression & three-way annihilation (Theorems 1.2–1.3) and Tilt-Raising Tower (Theorem 2.2) with the **right-side** single-scalar boost-dipole quadrupole cancellation (`Track 216 Thm 1.3`, `Track 215 Thm 5`) — or directly proving finite-range macroscopic-annulus cancellation $I_{\mathrm{off}}(W) = o(1)$ in `Track 216 Thms 2.1–2.2` for Milestone 1 (where sub-macroscopic clearance $A_{\mathrm{nc}} > 0$ is already unconditional!).

### Verification Notes
- All exact rational identities ($\xi = 18/29$, $z = 29/18$, $\alpha = 7/18$, $\gamma = 11/18$, $\beta = 11/9$, $3\gamma = 11/6 > z$, $\frac{3}{2} - \gamma = 8/9$, four-tier short-time hierarchy $14/29 < 18/29 < 32/29 < 50/29$, `Model C2` $q = 7/5 \implies \alpha_q = 49/93, \beta_q = 88/93, \xi_q = 93/203$, and `Sub-Threshold C1b**` $q \in (1, 20/11] \implies \Delta_q \in (0, 1]$) were independently checked in exact rational arithmetic (`fractions.Fraction`) in single-core Python.
- The closed-form 2D fBM density formula (1.4) and boundary-trace deficit (1.6) were verified numerically in single-core Python against both direct quadrature of $\mathbb{E}[Z_1^{(1)} B_\alpha(r_0, 0)] = r_0$ (max interior error $3.7 \times 10^{-12}$ to $4.4 \times 10^{-7}$) and discrete radial matrix inversion.
- Strict hygiene compliance verified; zero read-only files modified.

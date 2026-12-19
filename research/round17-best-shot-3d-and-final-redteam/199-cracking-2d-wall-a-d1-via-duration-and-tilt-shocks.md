# Track 199 · Attacking 2+1D Wall A Milestone 1 ($d = 1$) via Duration TV Smoothing, Tilt-Shock Concavity, and the Closed Galilean Ladder

## 0. Executive Summary and Ruthlessly Honest Verdict

**Target.** Break Wall A Milestone 1 ($d = 1$) in the self-similar 2+1D ($d_\perp = 2$) continuum directed FPP model of Track 159 §1 — unlocking unconditional strict super-CLT whole-ball affine-quotient total variation mixing $O_{L^p}(W^{-1-\epsilon})$ in every finite $L^p$ — by fusing three Round 16 breakthroughs:
1. Astra #1's duration TV smoothing and area-order Static-CLT theorem for $b_1(H_0) = \mathbb{E}[Z_1(0) \mid \mathcal{F}_0]$ (Track 176 Theorems 15 and 28; see also Track 177 Theorem 8.1);
2. Track 179's unconditional kill of critical $|\lambda| = b^{-1}$ null-Lagrangian modes (Theorem A) and test-by-test Gaussian sublogarithmic static dichotomy (Theorem B);
3. Track 181's unconditional codimension-1 tilt-shock bound (Theorem 3, via the 6-line Concave-Laplacian Lemma) together with Track 178 Theorem 5 ($L^1$ shear-gradient bound), Track 180's closed Galilean Ladder (Theorems A.1–A.2, B.2), and Track 183 §6.2's 2+1D kink-scale margin observation.

**Ruthlessly Honest Verdict.** **Wall A Milestone 1 ($d = 1$) remains OPEN and DOES NOT close from either Attack 1 (duration TV smoothing / nonlinear functions of $Z_1$) or Attack 2 (codimension-1 tilt shocks + $L^1$ shear-gradient + Galilean ladder + kink-scale margin).** Rather than leaving heuristic gaps, we prove **five sharp, completely rigorous theorems** that:
- extract the **full unconditional strength** of both duration TV smoothing and tilt-shock concavity (including log-free $C^\infty$ duration derivatives for every bounded local observable, Static-CLT on $(M_t - I) L^\infty(B_1)$, a 5-line duration-smoothing proof of Track 162 Theorem 1, an exact closed-form law for $q_t(\Phi)$ across all $t > 0$ and $\delta \in (0, 1]$, a 3-line concavity proof of $O(W^{-z})$ decay for all linear affine-invariant observables, a 4D joint-concavity bound, and a 10-line log-free $O(W^{z/2})$ moment bound and $O(W^{-\alpha}(\log W)^C)$ shock bound for true unsmoothed 2+1D spatial origin jumps);
- prove **exact structural obstructions** showing why neither attack can cross $d = 1$ (and why an unsigned spatial-shock argument cannot even reach $\gamma = 11/18$), while reconciling the exact tension between Track 183 §6.2 and Track 181 Theorems 1–6.

### Master Scorecard of Proved Results

| # | Result | Scope | Status | Exact Impact on Wall A ($d = 1$) |
| --- | --- | --- | --- | --- |
| **Theorem 1** (§2) | Log-free $C^\infty$ duration derivatives $\|\partial_a^j M_a G\|_p \le C_{j,p}\|G\|_\infty a^{-j}$, Static-CLT ($|C_{F_G}(x)| \le C(1+|x|)^{-2z}$) on all $(M_t - I) L^\infty(B_1)$, 5-line proof of Track 162 Thm 1, & exact spectral orthogonality barrier | Uniform over normalized $D$ (no self-similarity for (a)–(b)); self-similar for (c) | **Proved** | Generalizes Track 176 Thm 28 to all time-difference observables; proves **exact barrier** why duration smoothing (and nonlinear $F_{\rm nl}(Z_1)$ or conditional variance $V_1$) cannot close Track 179 Thm B |
| **Theorem 2** (§3) | $C^\infty$ scale-time generator identity $\mathcal{L}\Phi = -\xi(\Delta + \mathcal{D}_{\rm scale})\Phi$ and exact closed-form innovation law $q_t(\Phi)$ for all $t \ge 0$, $\delta \in (0, z)$ | Self-similar 2+1D FPP | **Proved** | Unifies Track 179 Cor C ($\delta=1$) and Track 182 Thm 3.1 ($\delta>1$); proves universal negative subleading integral $\int (C_\Phi(z) - A_0|z|^{-2\delta})\,dz = -\kappa_\Phi/(2\xi(1-\delta)) < 0$ for $\delta \in (0, 1)$ |
| **Theorem 3** (§4) | 3-line tilt-concavity proof of $\nabla_y^2 u_t(h; y) \preceq t^{-1} I_2$ and $\|M_t L\|_{L^1} = O(t^{-1}) = O(W^{-z})$ for all linear affine-invariant $L$; explicit deterministically semiconcave counterexample $u = A g$ violating Static-CLT | General normalized $D$ (part (a)); unconditional static field (part (b)) | **Proved** | Gives elementary 3-line linear $O(W^{-z})$ bound without variograms or self-similarity; proves exact semiconcavity $\nabla^2 u \preceq I_2$ + compactly supported linear covariance cannot imply Static-CLT for nonlinear tests |
| **Theorem 4** (§5) | 4D joint concavity of $\Phi_{t,s}(u, v)$ ($\mathbb{E}|z_*(u) - z_*(0)| \le \sqrt{2(t/s + 1)}|u|$) and 10-line Tilt-Concavity + Reconnection bound on true unsmoothed 2+1D spatial jumps: log-free $\mathbb{E}[D_r^p] \le C_p w(t)^p (q(s_r)/q(t))^{p/2}$ ($0 < p < 2$) and $\mathbb{P}(D_r \ge \eta w(t)) \le C \eta^{-2} (\log)^C q(s_r)/q(t)$ | General normalized $D$ (no self-similarity, no Monge, no cone/bend lemmas!) | **Proved** | Pushes Track 181 Thm 3 to true spatial jumps: yields log-free $\mathbb{E}[D_1] = O(W^{z/2}) = O(W^{29/36}) \ll W$ and $O(W^{-\alpha}(\log W)^C)$ shock tail in 10 lines; pinpoints exact $W^{+\gamma}$ chasm between tilt and spatial shocks |
| **Theorem 5** (§6) | Exact reconciliation of Track 183 §6.2, Track 181 Thms 1–6, Track 178 Thm 5, Track 180 Galilean Ladder, & Model C2 tilt-concavity barrier | Self-similar 2+1D FPP & Model C2 | **Proved** | Shows unsigned spatial jumps cap Track 178 Thm 5 at $\delta \ge A \le \gamma - \eta < \gamma$; shows Track 183's kink-scale margin survives iff $A > \alpha = 7/18$ AND still needs $\Theta(1)$ crease cancellation; upgrades full-space boost-invariance to $\mathcal{N}_{\gamma+A}$ |

---

## 1. Setup and Exact Exponent Dictionary

We work in the 2+1D ($d_\perp = 2$) continuum directed FPP framework of Track 159 §1 (and the uniform normalized-limit family $\{D\}$ of Track 159 §7.3 and Track 176 §15, where $w_D(t)^2 = t q_D(t)$ and $0 < k_- < k_+ < 1/3$ bound the cost-scale growth powers). In the exact self-similar setting ($\kappa \in (1/5, 1/4)$, benchmark $\kappa = 7/29$):
$$
q(t) = t^\kappa, \qquad w(t) = t^\xi, \qquad 2\xi = 1 + \kappa, \qquad
z = \frac{1}{\xi} = 1 + \gamma = 2 - \alpha, \qquad
\alpha = \frac{2\kappa}{1 + \kappa}, \qquad \gamma = 1 - \alpha, \qquad \beta = 2\gamma.
\tag{1.1}
$$
At the benchmark $\kappa = 7/29$:
$$
(\xi, z, \alpha, \gamma, 1, \beta) = \left(\frac{18}{29},\, \frac{29}{18},\, \frac{7}{18},\, \frac{11}{18},\, \frac{18}{18},\, \frac{22}{18}\right),
\qquad
\frac{z}{2} = \frac{29}{36}, \qquad 1 - \frac{z}{2} = \frac{\alpha}{2} = \frac{7}{36}, \qquad 2\alpha - z = -\frac{5}{6}.
\tag{1.2}
$$
Denote $(T_{s,t} h)(y) = \inf_{x \in \mathbb{R}^2}(h(x) + D_{s,t}(x, y))$ with $D_{s,t}(x, y) = \frac{|y - x|^2}{2(t - s)} + S_{s,t}(x, y)$, $(\tau_x h)(y) = h(x + y) - h(x)$, $(S_c^{\rm prof} h)(y) = c^\alpha h(y/c)$, $(R_x F)(h) = F(\tau_x h)$, $(S_c F)(h) = F(S_c^{\rm prof} h)$, $(T_v F)(h) = F(h + v\cdot \mathrm{id})$, $(A_v h)(x) = h(x + v) - h(v) + v\cdot x$, $(M_t F)(h) = \mathbb{E}[F(T_{0,t} h)]$, and $K_b = M_{1 - b^{-z}} S_b = S_b M_{b^z - 1}$ ($b > 1$). Let $\mu = \mu_D$ be the unique zero-slope stationary increment law (*Rays* Theorem A), $H(t, x)$ the stationary space-time height with $H_t = \tau_0 H(t, \cdot) \sim \mu$, $Z_t(x) = H(t, x) - H(0, x)$, and $b_t(h) = \mathbb{E}[T_{0,t} h(0) - h(0)]$. Let $E_d = P_d \mathcal{X}_{s,m}$ be the spectral subspace $\{|\lambda| \ge b^{-d}\}$ on Track 159's Banach space $\mathcal{X}_{s,m}$ ($m\gamma > s > d$), $\mathcal{N}_d = E_d \cap \ker J$, and $E_{\rm aff}^{\le d} = \mathrm{span}\{P_d F : F \text{ bounded centered affine-invariant on } B_1\}$.

---

## 2. Attack 1 Dissection: Log-Free Duration Smoothing, Static-CLT for All Time Differences, and the Exact Spectral Barrier

Why did Track 176 Theorem 28 succeed unconditionally in proving an area-order Static-CLT bound $O(R^2)$ for the static predictor $b_1(H_0) = \mathbb{E}[Z_1(0) \mid \mathcal{F}_0]$, while Track 178 Theorem 4 showed that naive dyadic past martingales cannot prove Static-CLT for arbitrary affine-invariant tests $F$?

The exact answer splits into a strong positive theorem (generalizing Track 176 Theorem 28 from the single observable $b_1$ to the entire infinite-dimensional space $(M_t - I) L^\infty(B_1)$ with zero $\epsilon$-loss) and a sharp spectral obstruction showing why duration TV smoothing cannot bridge to $E_{\rm aff}^{\le 1}$ — not even via nonlinear functionals of $Z_1$ or conditional variances.

### Theorem 1 (Log-Free $C^\infty$ Duration Derivatives, Static-CLT on $(M_t - I) L^\infty(B_1)$, and Exact Spectral Orthogonality Barrier)

*Relative to the continuum inputs of Track 159 §1, §7.3, and Track 176 Theorem 15:*

*(a) (Log-free $C^\infty$ duration-derivative bounds, no self-similarity required.) For every bounded measurable observable $G$ supported on $B_1$ (requiring no continuity, smoothness, or affine invariance), every integer $j \ge 1$, every $p \in [1, \infty)$, and every normalized limiting law $D$, the curve $a \mapsto (M_a G)(H_0)$ is $C^\infty$ on $(0, \infty)$ in $L^p(\mu_D)$, with scale-invariant bounds uniform in $D$ and $G$:*
$$
\big\|\partial_a^j (M_a G)\big\|_{L^p(\mu_D)} \;\le\; C_{j, p}\,\|G\|_\infty\,a^{-j} \qquad (\forall a \ge 1),
\tag{2.1}
$$
*and consequently, for all $a \ge 1$ and $0 \le t \le a$,*
$$
\big\|M_{a + t} G - M_a G\big\|_{L^p(\mu_D)} \;\le\; C_{1, p}\,\|G\|_\infty\,\frac{t}{a}.
\tag{2.2}
$$
*(More generally, if $G$ is supported on $B_R$, (2.1)–(2.2) hold uniformly whenever $w_D(a) \ge R$.)*

*(b) (Unconditional Static-CLT and $|x|^{-2z}$ covariance for all time-difference observables.) For every bounded measurable $G$ on $B_1$ and every $t > 0$, define the static observable $F_G(h) := (M_t G)(h) - G(h)$ (or $(M_{s+t} G)(h) - (M_s G)(h)$ for any $s \ge 0$). Then uniformly over normalized limits $D$, its static two-point covariance $C_{F_G}(x) := \mathrm{Cov}_{\mu_D}(F_G(H_0), F_G(\tau_x H_0))$ satisfies*
$$
\int_{\mathbb{R}^2} \big|C_{F_G}(x)\big|\,dx \;\le\; C\,\|G\|_\infty^2\,(1 + t^2) \;<\; \infty,
\qquad
\sup_{R \ge 1} R^2\,\mathbb{E}_{\mu_D}\big|A_R F_G\big|^2 \;\le\; C'\,\|G\|_\infty^2\,(1 + t^2).
\tag{2.3}
$$
*Under exact self-similarity, $C_{F_G}$ decays pointwise as*
$$
\big|C_{F_G}(x)\big| \;\le\; C_t\,\|G\|_\infty^2\,(1 + |x|)^{-2z} \qquad \Big(\text{at } \kappa = \frac{7}{29},\; (1 + |x|)^{-29/9}\Big).
\tag{2.4}
$$

*(c) (5-line proof of Track 162 Theorem 1 and exact spectral orthogonality barrier against Track 179 Theorem B.) Under exact self-similarity:*
1. *(Direct proof of $P_d M_t = P_d$):* *For every $d < z$ and every $t > 0$, $\|K_W(M_t G - G)\|_{L^2(\mu)} \le C_{1,2} t \|G\|_\infty W^{-z} = o(W^{-d})$ for all bounded local $G$, forcing $P_d(M_t - I) = 0$ on $\mathcal{X}_{s,m}$ (recovering Track 162 Theorem 1 directly from duration smoothing without time-averaged probes).*
2. *(Exact blindness of time-difference observables):* *Every observable in $(M_t - I) L^\infty(B_1)$ and every centered linear height-increment predictor $b_t - \mu(b_t)$ (which obeys $\|M_a(b_t - \mu b_t)\|_{L^2(\mu)} \le C t q(a)/a = C t W^{-\beta}$ by Track 176 (60)) lies identically in $\ker P_1$, hence carries zero information on $E_{\rm aff}^{\le 1}$.*
3. *(Exact failure of duration smoothing on nonlinear functionals of $Z_1$ and conditional variances):* *For any static observable $F \in \mathcal{X}_{s,m}$ — in particular any nonlinear functional of unit height increments $F_{\rm nl}(h) := \mathbb{E}[\psi(\Delta_2(T_{0,1} h - h))]$ or the boost-invariant conditional height variance $V_1(h) := \mathrm{Var}(T_{0,1} h(0) \mid h) - \mu(V_1)$ — if $P_1 F \ne 0$, then Jordan form forces $\|P_a^F\|_{L^2(\mu)} = \|M_a F\|_{L^2(\mu)} \ge c_F W^{-\mathrm{Re}\,\Delta} \ge c_F W^{-1}$, so the dyadic past martingale sum of Track 176 Theorem 28 diverges at least as $c \log R$. Moreover:*
   - *$F_{\rm nl}$ fails affine invariance under pure tilts $h \mapsto h + v\cdot\mathrm{id}$ (since $\Delta_2(T_{0,1}(h + v\cdot\mathrm{id}) - (h + v\cdot\mathrm{id}))(0) \stackrel{\rm law}{=} \Delta_2(T_{0,1} h)(-v) - \Delta_2 h(0)$), and its past expectation $P_a^{F_{\rm nl}} = M_a F_{\rm nl}$ depends on the **joint** law of $(H_0, H_1)$ coupled through $[-a, 0]$ rather than a marginal difference $M_{a+1} - M_a$;*
   - *for $V_1(h) = \mathrm{Var}(T_{0,1} h(0) \mid h)$, the law of total variance gives*
     $$
     M_a V_1 + M_a(b_1^2) + 2\,\mathrm{Cov}\big(H(0,0),\, b_1(H_0) \mid \mathcal{F}_{-a}\big) - (P_a^{b_1})^2
     \;=\; \mathrm{Var}(H(1,0) \mid \mathcal{F}_{-a}) - \mathrm{Var}(H(0,0) \mid \mathcal{F}_{-a}),
     \tag{2.5}
     $$
     *whose right-hand side is bounded via duration smoothing only by $O(q(a)^2/a) = O(W^{2\alpha - z}) = O(W^{-5/6}) \gg W^{-1}$ (and already in exact 1+1D KPZ, $R_{a+1} - R_a = \Theta(W^{-1/2}) \gg O(W^{-3/2}) = M_a(V_1 - \mu V_1)$ because the two-time negative covariance $2\,\mathrm{Cov}(H(0,0), b_1(H_0) \mid \mathcal{F}_{-a})$ fluctuates at order $W^{2\alpha - z}$).*

*Proof.*
**(a)** By linearity assume $\|G\|_\infty \le 1$. Fix $a \ge 1$ and rescale to units of $a$ (space divided by $W := w_D(a) \ge 1$, time by $a$, height by $q_D(a)$, moving to the normalized law $D' := \Phi_a D$ with stationary profile $\tilde H \sim \mu_{D'}$). In these units, $G$ becomes $G_W(\tilde h) := G(q_D(a)\,\tilde h(\cdot / W))$, which is measurable on $B_{1/W} \subset B_1$ with $\|G_W\|_\infty = \|G\|_\infty \le 1$, and for $u \in [1/2, 5/2]$ we have $(M_{au} G)(H_0) \stackrel{\rm law}{=} f_W(u; \tilde H)$, where
$$
f_W(u; \tilde h) := \mathbb{E}_{D'}\big[G_W(T_{0, u} \tilde h)\big].
$$
Let $N(\tilde H) := \sup_{x \in \mathbb{R}^2} (1 + |x|)^{-a_0} |\tilde H(x)|$ (for fixed $a_0 \in (k_+ / \xi_-, 1)$ where $\xi_- = (1 + k_-)/2$, uniform over normalized limits $D'$). By *Rays* Lemma `profiles` and uniform stretched-exponential profile tails (Track 159 §7.3), $\mathbb{P}(N(\tilde H) > \lambda) \le C_0 \exp(-c_0 \lambda^{c_1})$ with constants independent of $D'$. Fix $j \ge 1$, $p \in [1, \infty)$, and $P := 2(j + 2)$. Choose $H_0$ large enough that $c_1 H_0 \ge 2$, so for dyadic $r = 2^k \ge 2$ the good-profile event $E_r := \{N(\tilde H) \le (1 + \log r)^{H_0}\}$ satisfies $\mathbb{P}(E_r^c) \le C_{p, P} r^{-P p}$. Next choose $H > \max(2 H_0, 2/c_{\rm tail})$ large enough that for every deterministic $\tilde h \in E_r$ and every $u \in [1/2, 5/2]$, setting $M_r := (1 + \log r)^H$, the probability that any minimizer of $T_{0, u} \tilde h(y)$ for $y \in B_1$ starts outside $B_{M_r}$ is at most $C_P r^{-P}$ (comparing the trial at $x = 0$ costing $\le 1 + C U_u$ with the kinetic lower bound $\frac{(|x| - 1)^2}{5} - N(\tilde h)(1 + |x|)^{a_0} - C U_u(1 + \log(2 + |x|))^C$ for $|x| > M_r$, using the uniform stretched-exponential tail of $U_u$ over $u \in [1/2, 5/2]$).

Define the truncated expectation
$$
f_{W, r}(u; \tilde h) := \mathbf{1}_{E_r}(\tilde h)\,\mathbb{E}_{D'}\big[G_W\big(T_{0, u}^{(B_{M_r})} \tilde h\big)\big], \qquad u \in [1/2, 5/2],
$$
where $T_{0, u}^{(B_{M_r})} \tilde h(y) = \inf_{x \in B_{M_r}}(\tilde h(x) + L_{0, u}(x, y))$ for $y \in B_1$. For each $\tilde h \in E_r$, the map $(L_{0, u}(x, y))_{x, y \in B_{M_r}} \mapsto G_W(T_{0, u}^{(B_{M_r})} \tilde h)$ is a fixed measurable function bounded by $1$, independent of $u$. Applying Track 176 Theorem 15 on $[1/2, 5/2]$ with aperture $M_r = (1 + \log r)^H$ and $\epsilon = 1/4$ (uniform over normalized laws $D'$) yields, for every $\tilde h$ and every $0 \le l \le j + 1$,
$$
\sup_{u \in [1/2, 5/2]} \big|\partial_u^l f_{W, r}(u; \tilde h)\big| \;\le\; C_{l, H}\,r^{1/4}.
\tag{2.6}
$$
Compare $g_r(u; \tilde h) := f_{W, 2r}(u; \tilde h) - f_{W, r}(u; \tilde h)$ on $[1/2, 5/2]$:
- On $E_r \subset E_{2r}$: both indicators equal $1$, and the $B_{M_r}$- and $B_{M_{2r}}$-restricted profiles agree on $B_1$ off the escape event of probability $\le C_P r^{-P}$, so $\|g_r(\cdot; \tilde h)\|_{L^\infty([1/2, 5/2])} \le 2 C_P r^{-P}$. Combining with $\|\partial_u^{j+1} g_r(\cdot; \tilde h)\|_\infty \le 2 C_{j+1, H} r^{1/4}$ via the 1D Landau–Kolmogorov inequality on $[1/2, 5/2]$ ($\|g^{(j)}\|_\infty \le C_j(\|g\|_\infty + \|g\|_\infty^{1/(j+1)}\|g^{(j+1)}\|_\infty^{j/(j+1)})$) gives
  $$
  \sup_{u \in [1/2, 5/2]} \big|\partial_u^j g_r(u; \tilde h)\big|
  \;\le\; C'_{j, H}\,r^{-\frac{P}{j+1} + \frac{j}{4(j+1)}}
  \;\le\; C'_{j, H}\,r^{-7/4} \qquad (\forall \tilde h \in E_r).
  $$
- On $E_{2r} \setminus E_r$: $|\partial_u^j g_r(u; \tilde h)| = |\partial_u^j f_{W, 2r}(u; \tilde h)| \le C_{j, H} (2r)^{1/4}$, while $\mathbb{P}(E_r^c)^{1/p} \le C_{p, P}^{1/p} r^{-P}$, contributing at most $C'' r^{1/4 - P} \le C'' r^{-7/4}$ in $L^p(\mu_{D'})$.
- On $E_{2r}^c$: $g_r \equiv 0$.

Summing over dyadic $r = 2^k \ge 2$ shows that $\partial_u^j f_{W, r}(\cdot; \tilde H)$ converges uniformly on $[1/2, 5/2]$ in $L^p(\mu_{D'})$ to $\partial_u^j f_W(\cdot; \tilde H)$ with $\sup_{u \in [1/2, 5/2]} \|\partial_u^j f_W(u; \tilde H)\|_{L^p(\mu_{D'})} \le C_{j, p}$, uniformly in $W \ge 1, D', G$. Changing back to $a$-units divides the $j$-th time derivative by $a^j$, proving (2.1). Integrating (2.1) at $j = 1$ from $a$ to $a + t$ yields (2.2).

**(b)** Set $T_0 := \max(1, t)$, $P_a(x) := \mathbb{E}[F_G(\tau_x H_0) \mid \mathcal{F}_{-a}] = (M_{a+t} G - M_a G)(\tau_x H_{-a})$ for $a \ge T_0$, and decompose orthogonally into $F_G - P_{T_0}$ plus $Y_a := P_a - P_{2a}$ for $a = 2^m T_0$ ($m \ge 0$). By (2.2), $\|P_a(x)\|_{L^p(\mu_D)} \le C_{1,p} \|G\|_\infty t / a \to 0$ as $a \to \infty$, so $F_G = (F_G - P_{T_0}) + \sum_{m=0}^\infty Y_{2^m T_0}$ in $L^2(\mu_D)$. To preserve the factor $t/a$ in the spatial covariance tail of $Y_a$, work in units of $a$ ($\Delta := t/a \in (0, 1]$) and apply the exact local forward-difference method of Track 176 (line 954): for $L \ge 2$, define the $B_L$-confined approximation $f_{W, \rm loc}(u)$ by confining the exposed slab $[-2a, -a]$ to $B_L$ (computing the time-$(-a)$ profile on $B_{L/8}$ from initial data on $B_L$) and restricting the independent future evolution on $[0, u]$ to starts in $B_{L/8}$. Since $\|G_W\|_\infty \le \|G\|_\infty$, no clipping is required, and confinement yields $\|f_{W, \rm loc}(u) - f_W(u)\|_{L^2} \le C_K \|G\|_\infty L^{-K}$ for any prescribed $K$. Taking a forward difference of step $L^{-M}$ ($M > N$) gives
$$
D_{L, M}(u) := L^M\big(f_{W, \rm loc}(u + L^{-M}) - f_{W, \rm loc}(u)\big).
$$
Choosing $K = N + M$, comparing $D_{L, M}(u)$ to $L^M(f_W(u + L^{-M}) - f_W(u))$ costs $O_N(\|G\|_\infty L^{-N})$ in $L^2$, and comparing that unrestricted forward difference to $\partial_u f_W(u)$ costs $L^{-M} \sup_{v \in [1, 2]} \|\partial_v^2 f_W(v)\|_{L^2} \le C_{2,2}\|G\|_\infty L^{-M}$ by (2.1) at $j = 2$. Integrating $D_{L, M}(u)$ over $u \in [1, 1 + \Delta]$ and conditionally centering on $\mathcal{F}_{-2a}$ yields a $B_L$-confined approximation $\widetilde Y_{a, L}$ to $Y_a$ with $\|Y_a - \widetilde Y_{a, L}\|_{L^2} \le C_N \|G\|_\infty (t/a) L^{-N}$. For $|x| > 2 L w_D(a)$, $\widetilde Y_{a, L}(0)$ and $\widetilde Y_{a, L}(x)$ use disjoint exposed regions on $[-2a, -a]$ and are conditionally centered given $\mathcal{F}_{-2a}$, hence orthogonal. Setting $L := |x|/(3 w_D(a))$ and applying Cauchy–Schwarz with $\|Y_a\|_{L^2} \le C \|G\|_\infty t / a$ yields, for every $N < \infty$,
$$
\big|\mathbb{E}[Y_a(0)\,\overline{Y_a(x)}]\big| \;\le\; C_N\,\|G\|_\infty^2\,\left(\frac{t}{a}\right)^2\,\left(1 + \frac{|x|}{w_D(a)}\right)^{-N}.
\tag{2.7}
$$
The recent term $F_G - P_{T_0}$ similarly has covariance $O_N(\|G\|_\infty^2(1 + |x|/w_D(T_0))^{-N})$ by confinement on $[-T_0, t]$. Integrating (2.7) over $x \in \mathbb{R}^2$ gives at most $C \|G\|_\infty^2 t^2 w_D(a)^2 / a^2 = C \|G\|_\infty^2 t^2 q_D(a) / a$ (using $w_D(a)^2 = a q_D(a)$). Since $q_D(a)/a \le C' a^{k_+ - 1}$ with $k_+ < 1/3 < 1$, summing over dyadic $a = 2^m T_0$ converges absolutely and uniformly in $D$, proving (2.3). Under self-similarity ($w(a) = a^\xi$, $a = w(a)^z$), for $|x| \ge 2 w(T_0)$ let $a_* = |x|^z$; choosing $N > 2z$ in (2.7), $\sum_{a \ge a_*} a^{-2} \asymp |x|^{-2z}$ and $\sum_{a < a_*} a^{-2}(|x|/a^\xi)^{-N} \lesssim |x|^{-2z}$, proving (2.4).

**(c)** (1) For any bounded measurable $G$ on $B_1$, $W \ge 2$, and $a = W^z - 1 \ge 1$ ($W^z \ge 2$), scaling $K_W = S_W M_{W^z - 1}$ and unitarity of $S_W$ on $L^2(\mu)$ give $\|K_W(M_t G - G)\|_{L^2(\mu)} = \|M_{W^z - 1 + t} G - M_{W^z - 1} G\|_{L^2(\mu)} \le C_{1,2} t \|G\|_\infty (W^z - 1)^{-1} = O(W^{-z})$ by (2.2) (splitting $t$ into $\lceil t \rceil$ unit steps if $t > a$). For any $d < z$, $W^d \|K_W(M_t G - G)\|_{L^2(\mu)} \to 0$. Since $\|\cdot\|_{L^2(\mu)}$ is a norm on the finite-dimensional space $E_d$ (Track 159 (33)) and every eigenvalue of $K_b|_{E_d}$ has modulus $\ge b^{-d}$, finite Jordan form forces $P_d(M_t G - G) = 0$. Since bounded local tests span $E_d$ (Track 180 Lemma A.0), $P_d M_t = P_d$.

(2) Immediate from (1) and Track 176 (60) ($\|K_W(b_t - \mu b_t)\|_{L^2(\mu)} \le C t W^{-\beta} = o(W^{-1})$ since $\beta = 11/9 > 1$).

(3) If $P_1 F \ne 0$, then $\|M_a F\|_{L^2(\mu)} = \|K_W F\|_{L^2(\mu)} \ge c_1 W^{-1}$ for large $W = (1 + a)^\xi$ by Jordan form and $L^2(\mu)$-norm equivalence on $E_1$; the $\log R$ divergence of the dyadic martingale sum is Track 179 Theorem B. For $F_{\rm nl}$, exact parabolic shear gives $T_{0,1}(h + v\cdot\mathrm{id})(y) \stackrel{\rm law}{=} (T_{0,1} h)(y - v) + v\cdot y - \frac{1}{2}|v|^2$ jointly in $y$, so subtracting $h(y) + v\cdot y$ leaves $(T_{0,1} h)(y - v) - h(y) - \frac{1}{2}|v|^2$ (not tilt-invariant). For $V_1(h) = \mathrm{Var}(T_{0,1} h(0) \mid h)$, the law of total variance applied to $H(1,0) = H(0,0) + Z_1(0)$ conditioned on $\mathcal{F}_0 \supset \mathcal{F}_{-a}$ yields
$$
\mathrm{Var}(H(1,0) \mid \mathcal{F}_{-a})
= \mathbb{E}\big[\mathrm{Var}(H(1,0) \mid \mathcal{F}_0) \mid \mathcal{F}_{-a}\big]
+ \mathrm{Var}\big(H(0,0) + b_1(H_0) \mid \mathcal{F}_{-a}\big).
$$
Expanding the second variance and subtracting $\mathrm{Var}(H(0,0) \mid \mathcal{F}_{-a})$ gives (2.5). In units of $a$, $\mathrm{Var}(H(1,0) \mid \mathcal{F}_{-a}) - \mathrm{Var}(H(0,0) \mid \mathcal{F}_{-a}) = q(a)^2 (R_{1+1/a}(\tilde H) - R_1(\tilde H))$ where $R_u(\tilde h) := \mathrm{Var}(T_{0, u} \tilde h(0) \mid \tilde h)$; duration TV smoothing bounds its $L^p(\mu)$-norm by $C_p q(a)^2 / a = C_p W^{2\alpha - z} = C_p W^{-5/6}$ (with exact positive mean $\asymp q(a)^2 / a$ by Track 177 Theorem 9.1 eq. (30)). In 1+1D KPZ ($\alpha = 1/2, z = 3/2$), $q(a)^2/a = W^{-1/2}$, whereas $V_1(h) - \mu(V_1)$ is boost-invariant and tilt-null ($\mu^v(V_1) = \mu(V_1)$ for all $v$), so $M_a(V_1 - \mu V_1) = O(W^{-3/2})$, confirming that the two-time negative correlation $2\,\mathrm{Cov}(H(0,0), b_1(H_0) \mid \mathcal{F}_{-a}) + M_a(b_1^2)$ fluctuates at order $W^{2\alpha - z}$ and cannot be dropped. $\square$

**Remark (Why telescoping $G = \sum (M_{2^k} G - M_{2^{k+1}} G)$ fails to lift (2.2) to $G$).** Applying (2.2) to a dyadic doubling step $M_{2a} G - M_a G$ sets $t = a$, where the ratio $t/a = 1$ gives $O(1)$ with zero decay in $a$. Duration smoothing contracts fixed-time differences $t \ll a$, not self-similar scale doublings $t \asymp a$.

---

## 3. Exact $C^\infty$ Scale-Time Generator Identity and Closed-Form Innovation Law $q_t(\Phi)$

Even though duration smoothing cannot directly eliminate $E_{\rm aff}^{\le 1}$, fusing Theorem 1 with Track 179 Theorem A ($q_t(\Phi) > 0$) yields two exact structural laws governing every hypothetical obstructing eigenvector $\Phi \in E_{\rm aff}^{\le 1}$.

### Theorem 2 (Exact Scale-Time Generator Identity and Universal Closed-Form Innovation Law)

*Assume the exact self-similar continuum inputs of Track 159 §1. Let $\Phi \in E_d \setminus \{0\}$ ($0 < d < s$) be any joint eigenvector of $\{K_c : c > 1\}$ with $K_c \Phi = c^{-\Delta} \Phi$ and $\delta := \mathrm{Re}\,\Delta > 0$. Then:*

*(a) ($C^\infty$ time and scale regularity in every $L^p(\mu)$.) Both $t \mapsto M_t \Phi$ on $[0, \infty)$ and $c \mapsto S_c \Phi$ on $(0, \infty)$ are $C^\infty$ with values in every $L^p(\mu)$ ($1 \le p < \infty$). Their generators $\mathcal{L}\Phi := \partial_t|_{t=0} M_t \Phi$ and $\mathcal{D}_{\rm scale}\Phi := \partial_c|_{c=1} S_c \Phi$ belong to $\bigcap_{1 \le p < \infty} L^p(\mu)$ and satisfy*
$$
\mathcal{L}\Phi \;=\; -\xi\big(\Delta + \mathcal{D}_{\rm scale}\big)\Phi,
\qquad
\big\|M_a(\mathcal{L}\Phi)\big\|_{L^p(\mu)} \;=\; \xi\,(1 + a)^{-1 - \xi\delta}\,\big\|(\Delta + \mathcal{D}_{\rm scale})\Phi\big\|_{L^p(\mu)} \;\asymp\; W^{-(z + \delta)},
\tag{3.1}
$$
*with static covariance $|C_{\mathcal{L}\Phi}(x)| \le C_\Phi (1 + |x|)^{-2(z + \delta)} \in L^1(\mathbb{R}^2)$ and pointwise Dirichlet rate*
$$
\lim_{t \downarrow 0} \frac{\mathbb{E}\big|I_t(\Phi)(0)\big|^2}{t} \;=\; 2\xi\,\delta\,\|\Phi\|_{L^2(\mu)}^2.
\tag{3.2}
$$

*(b) (Exact closed-form innovation variance density across all $t \ge 0$ and all $\delta \in (0, z)$.) The zero-frequency innovation variance density $q_t(\Phi) = \int_{\mathbb{R}^2} \mathbb{E}[I_t(\Phi)(x)\overline{I_t(\Phi)(0)}]\,dx$ satisfies the exact cocycle identity*
$$
q_{t_1 + t_2}(\Phi) \;=\; q_{t_1}(\Phi) + (1 + t_1)^{2\xi(1 - \delta)}\,q_{\frac{t_2}{1 + t_1}}(\Phi) \qquad (\forall t_1, t_2 \ge 0),
\tag{3.3}
$$
*and is therefore given uniquely by*
$$
q_t(\Phi) \;=\; \begin{cases}
\kappa_\Phi\,\dfrac{(1 + t)^{2\xi(1 - \delta)} - 1}{2\xi(1 - \delta)}, & \delta \ne 1, \\[10pt]
\kappa_\Phi\,\log(1 + t), & \delta = 1,
\end{cases}
\qquad \text{where } \kappa_\Phi := \lim_{t \downarrow 0} \frac{q_t(\Phi)}{t} \ge 0.
\tag{3.4}
$$
*Whenever $\Phi \in E_{\rm aff}^{\le 1} \setminus \{0\}$ (or $\Phi \in E_{\rm aff}^{\le \beta} \setminus \{0\}$ under Milestone 1), Track 179 Theorem A (and Track 162 Theorem 10) guarantees $\kappa_\Phi > 0$ strictly. Moreover, decomposing the isotropic covariance of $\Phi$ (Track 178 Theorem 3(a)) as $C_\Phi(z) = A_0 |z|^{-2\delta} + \widetilde C_\Phi(z)$ (with $\widetilde C_\Phi(z) = O_N(|z|^{-N})$ for $|z| \ge 2$):*
1. *for $\delta \in (0, 1)$, $\widetilde C_\Phi \in L^1(\mathbb{R}^2)$ satisfies the exact negative integral identity*
   $$
   \int_{\mathbb{R}^2} \Big(C_\Phi(z) - A_0\,|z|^{-2\delta}\Big)\,dz \;=\; -\frac{\kappa_\Phi}{2\xi(1 - \delta)} \;<\; 0;
   \tag{3.5}
   $$
2. *at $\delta = 1$, $A_0 = \frac{z\kappa_\Phi}{2\pi} > 0$ (reproducing Track 179 Corollary C);*
3. *for $\delta \in (1, z)$, $S_\Phi(0) = \int_{\mathbb{R}^2} C_\Phi(z)\,dz \in (0, \infty)$ satisfies $\kappa_\Phi = 2\xi(\delta - 1) S_\Phi(0)$ (reproducing Track 182 Theorem 3.1, with $2\xi(\beta - 1) = 1 - 3\kappa = 8/29$).*

*Proof.*
**(a)** Fix $b = 2$ and $t_0 := 1 - b^{-z} > 0$. From $K_b \Phi = M_{t_0}(S_b \Phi) = b^{-\Delta} \Phi$ we obtain $\Phi = b^\Delta M_{t_0}(S_b \Phi)$, and hence $M_t \Phi = b^\Delta M_{t + t_0}(S_b \Phi)$ for all $t \ge 0$. Because $\Phi \in \bigcap_{s' > \beta} \mathcal{X}_{s', m'(s')}$ (Track 162 §9.1), for dyadic $r = 2^k \ge 2$ the $B_{M_r}$-truncated atomic expansion of $S_b \Phi$ clipped at $(1 + \log r)^{K_0}$ approximates $S_b \Phi$ to error $O_P(r^{-P})$ in every $L^p(\mu)$ (for $s', H, K_0$ chosen large), while its sup norm is at most $(1 + \log r)^{K_0}$ (absorbed into the $r^{1/4}$ derivative factor of Track 176 Theorem 15). Repeating the dyadic Landau–Kolmogorov interpolation of Theorem 1(a) on $u = t + t_0 \in [t_0/2, t_0 + 2]$ proves that $t \mapsto M_t \Phi$ is $C^\infty$ on $[0, \infty)$ in every $L^p(\mu)$. Since $K_c = S_c M_{c^z - 1}$ implies
$$
M_t \Phi \;=\; (1 + t)^{-\xi\Delta}\,S_{(1 + t)^{-\xi}} \Phi \qquad (\forall t \ge 0),
\tag{3.6}
$$
$c \mapsto S_c \Phi$ is $C^\infty$ on $(0, \infty)$ in every $L^p(\mu)$. Differentiating (3.6) at $t = 0$ yields $\mathcal{L}\Phi = -\xi(\Delta + \mathcal{D}_{\rm scale})\Phi$, and differentiating at $t = a$ (using unitarity of $S_{(1+a)^{-\xi}}$ on $L^p(\mu)$) gives (3.1); the $O(|x|^{-2(z+\delta)})$ static covariance bound follows identically to Theorem 1(b). Finally, $\mathbb{E}|I_t(\Phi)(0)|^2 = \|\Phi\|_2^2 - \|M_t \Phi\|_2^2 = (1 - (1+t)^{-2\xi\delta})\|\Phi\|_2^2$ by (3.6), whose derivative at $t = 0$ is (3.2).

**(b)** For any $t_1, t_2 \ge 0$, write
$$
I_{t_1 + t_2}(\Phi)(x)
= \underbrace{\Big(\Phi(\tau_x H_{t_1 + t_2}) - (M_{t_1}\Phi)(\tau_x H_{t_2})\Big)}_{A(x)}
+ \underbrace{\Big((M_{t_1}\Phi)(\tau_x H_{t_2}) - (M_{t_1 + t_2}\Phi)(\tau_x H_0)\Big)}_{B(x)}.
$$
Because $B(y)$ is $\mathcal{F}_{t_2}$-measurable while $\mathbb{E}[A(x) \mid \mathcal{F}_{t_2}] = 0$, $\mathbb{E}[A(x)\overline{B(y)}] = 0$ for all $x, y \in \mathbb{R}^2$. By time stationarity, $A(\cdot) \stackrel{\rm law}{=} I_{t_1}(\Phi)(\cdot)$, contributing $q_{t_1}(\Phi)$. For $B$, put $c := (1 + t_1)^\xi$ ($c^z = 1 + t_1$) and $\widetilde H_s := S_{1/c} H_{c^z s} \stackrel{\rm law}{=} H_s$. By (3.6),
$$
B(x) = (1 + t_1)^{-\xi\Delta}\Big(\Phi(\tau_{x/c}\widetilde H_{t_2/(1+t_1)}) - \mathbb{E}\big[\Phi(\tau_{x/c}\widetilde H_{t_2/(1+t_1)}) \mid \widetilde{\mathcal{F}}_0\big]\Big)
\stackrel{\rm law}{=} (1 + t_1)^{-\xi\Delta}\,I_{\frac{t_2}{1 + t_1}}(\Phi)\!\left(\frac{x}{c}\right).
$$
Integrating $\mathbb{E}[B(x)\overline{B(0)}]$ over $x \in \mathbb{R}^2$ with $u = x/c$ ($dx = c^2 du = (1+t_1)^{2\xi} du$) gives $(1+t_1)^{2\xi(1-\delta)} q_{t_2/(1+t_1)}(\Phi)$, proving (3.3). Setting $g(s) := q_{e^s - 1}(\Phi)$ ($s \ge 0$) converts (3.3) to
$$
g(s_1 + s_2) = g(s_1) + e^{\lambda s_1} g(s_2) \qquad (\lambda := 2\xi(1 - \delta),\quad s_1, s_2 \ge 0),
$$
with $g \ge 0$ nondecreasing and $g(0) = 0$. If $\lambda = 0$ ($\delta = 1$), Cauchy's equation for a nondecreasing function gives $g(s) = \kappa_\Phi s$. If $\lambda \ne 0$, equating $g(s_1 + s_2) = g(s_2 + s_1)$ gives $g(s_1)(e^{\lambda s_2} - 1) = g(s_2)(e^{\lambda s_1} - 1)$, forcing $g(s) = c(e^{\lambda s} - 1)$ with $c = \kappa_\Phi / \lambda$. Substituting $s = \log(1 + t)$ proves (3.4).

For (3.5), fix $\delta \in (0, 1)$. Since $2\delta < 2$ and $C_\Phi(z) = A_0 |z|^{-2\delta} + O_N(|z|^{-N})$ for $|z| \ge 2$ (Track 178 Theorem 3(a)), $\widetilde C_\Phi(z) := C_\Phi(z) - A_0 |z|^{-2\delta}$ lies in $L^1(\mathbb{R}^2)$. Putting $f(R) := R^2 \mathbb{E}|g_R * \Phi|^2 = \frac{1}{4\pi}\int_{\mathbb{R}^2} e^{-|z|^2/(4R^2)} C_\Phi(z)\,dz$ and substituting $u = r^2 / (4R^2)$ in the radial integral of $A_0 |z|^{-2\delta}$ gives
$$
f(R) = A_0\,4^{-\delta}\,\Gamma(1 - \delta)\,R^{2 - 2\delta} + \frac{1}{4\pi}\int_{\mathbb{R}^2} \widetilde C_\Phi(z)\,dz + o(1) \qquad (R \to \infty).
$$
On the other hand, by (3.6) at $t = c^z - 1$ ($c > 1$) and Track 179 Lemma 1.1,
$$
f(R) - c^{2 - 2\delta} f(R/c) = R^2\,\mathbb{E}\big|g_R * I_t(\Phi)\big|^2 \xrightarrow{R \to \infty} \frac{q_t(\Phi)}{4\pi}.
$$
The $R^{2 - 2\delta}$ terms cancel identically on the left, leaving
$$
\frac{1 - c^{2 - 2\delta}}{4\pi}\int_{\mathbb{R}^2} \widetilde C_\Phi(z)\,dz = \frac{q_{c^z - 1}(\Phi)}{4\pi} = \frac{\kappa_\Phi}{4\pi}\cdot\frac{c^{2 - 2\delta} - 1}{2\xi(1 - \delta)},
$$
which simplifies to (3.5). Items (2)–(3) follow directly from (3.4) and $S_\Phi(0) = \lim_{t\to\infty} q_t(\Phi)$ for $\delta > 1$. $\square$

*(Physical consistency check on $q_t(\Phi) = \kappa_\Phi t + O(t^2)$ vs Track 176 Theorem 28: For the stationary height increment $Z_t(x) = H(t,x) - H(0,x)$, the fresh spatial covariance integral scales as $t q(t)^3 = t^{1+3\kappa} \ll t$, whereas for a unit-scale evolved observable such as $Q_{\rm tr}$ or $\Phi = b^\Delta M_{t_0}(S_b \Phi)$, the thin slab $[0, t]$ sits at depth $t_0 \asymp 1$ below the observation time; by Track 177 Theorem 10.1, the geodesic collision probability on cells of width $w(t)$ at depth $t_0 \asymp 1$ is $\asymp t / q(t)^2$, multiplying the $q(t)^2$ cell noise variance to $(t / q(t)^2) \cdot q(t)^2 = t$. Thus $q_t(\Phi) \asymp t$ is completely consistent with both Track 176 Theorem 28 and Track 177 Theorems 9.1 and 10.1.)*

---

## 4. Universal Semiconcavity of Mean Evolved Profiles vs. Nonlinear Static Barrier

Before turning to spatial origin jumps, we isolate the cleanest direct application of single-point tilt concavity (Track 181 Theorem 3) to $M_t$: it yields a 3-line proof of $O(t^{-1}) = O(W^{-z})$ decay for all linear affine-invariant observables (without self-similarity, variograms, or shock geometry), together with an explicit counterexample proving that exact semiconcavity cannot lift this linear bound to nonlinear observables.

### Theorem 3 (3-Line Tilt-Concavity Bound for Linear Observables and Semiconcave Nonlinear Counterexample)

*(a) (Universal mean-profile semiconcavity and linear $O(t^{-1})$ decay.) For every normalized limiting metric $D$ (no self-similarity required), every sublinearly lower-bounded continuous profile $h \in \Omega_a$, and every $t > 0$, the expected evolved profile $u_t(h; y) := \mathbb{E}_D[(T_{0,t} h)(y) - h(0)]$ satisfies:*
1. *$y \mapsto u_t(h; y) - \frac{|y|^2}{2t}$ is **exact concave** on $\mathbb{R}^2$, hence $\nabla_y^2 u_t(h; y) \preceq \frac{1}{t} I_2$ pointwise everywhere;*
2. *for $H \sim \mu_D$, $\mathbb{E}_{\mu_D}|\nabla_y^2 u_t(H; y)|_{\rm F} \le \frac{2 + \sqrt{2}}{t} < \frac{4}{t}$ for all $y \in \mathbb{R}^2$;*
3. *for every linear affine-invariant functional $L(h) = \sum_{i=1}^m c_i h(x_i)$ ($\sum c_i = 0$, $\sum c_i x_i = 0$) on $B_1$,*
   $$
   \big\|M_t L\big\|_{L^1(\mu_D)} \;\le\; \frac{2}{t}\sum_{i=1}^m |c_i|\,|x_i|^2 \;=\; O\!\left(t^{-1}\right) \qquad \big(\text{under self-similarity},\; O(W^{-z}) = O(W^{-29/18})\big).
   \tag{4.1}
   $$

*(b) (Sharp semiconcavity barrier against nonlinear Static-CLT.) For every $\delta \in (0, 1]$, there exists an explicit stationary, centered, $C^\infty$ random field $u$ on $\mathbb{R}^2$ such that:*
1. *$\nabla^2 u(y) \preceq I_2$ **deterministically** at every $y \in \mathbb{R}^2$ (so $y \mapsto u(y) - \frac{1}{2}|y|^2$ is strictly concave everywhere);*
2. *$\mathbb{E}[\nabla^2 u(y)] = 0$, and the linear covariance $\mathrm{Cov}(\nabla^2 u(0), \nabla^2 u(x)) = 0$ vanishes **identically** for all $|x| \ge 2$;*
3. *yet for both $F_2(u) := (\Delta u(0))^2$ and the bounded smooth affine-invariant cylinder $F_{\rm bdd}(u) := \exp(-(\Delta u(0))^2)$, there exists $c > 0$ such that*
   $$
   \mathrm{Cov}\big(F(u),\, F(\tau_x u)\big) \;\ge\; c\,|x|^{-2\delta} \qquad (|x| \ge R_0),
   \tag{4.2}
   $$
   *so $C_F \notin L^1(\mathbb{R}^2)$ and $R^2\,\mathbb{E}|A_R F|^2 \gtrsim R^{2 - 2\delta}$ (or $\log R$ at $\delta = 1$).*

*Proof.*
**(a)** Fix $h \in \Omega_a$, $t > 0$, and $y \in \mathbb{R}^2$. By exact parabolic shear invariance on $[0, t]$ ($(s, x) \mapsto (s, x - \frac{s}{t} y)$, which fixes $s = 0$ and sends $(t, y) \mapsto (t, 0)$), we have $(S_{0,t}(z, y))_{z \in \mathbb{R}^2} \stackrel{\rm law}{=} (S_{0,t}(z, 0))_{z \in \mathbb{R}^2}$. Hence
$$
u_t(h; y) - \frac{|y|^2}{2t}
= \mathbb{E}_D\left[\inf_{z \in \mathbb{R}^2}\left(h(z) + \frac{|z|^2}{2t} + S_{0,t}(z, 0) - \frac{y\cdot z}{t}\right) - h(0)\right].
\tag{4.3}
$$
For every realization of $S_{0,t}(\cdot, 0)$, the infimum inside $\mathbb{E}_D$ is a pointwise infimum of affine functions of $y$, hence concave in $y$; taking expectations preserves concavity. Since $u_t(h; \cdot)$ is $C^\infty$ by Track 159 Theorem 2.1, $\nabla_y^2 u_t(h; y) \preceq \frac{1}{t} I_2$ pointwise. Since $M := \frac{1}{t} I_2 - \nabla_y^2 u_t(H; y) \succeq 0$ a.s., $|M|_{\rm F} \le \mathrm{tr}(M)$, so $|\nabla_y^2 u_t(H; y)|_{\rm F} \le \frac{\sqrt{2}}{t} + \mathrm{tr}(M)$. By spatial stationarity of $H_t$, $\mathbb{E}_{\mu_D}[\nabla_y^2 u_t(H; y)] = 0$, giving $\mathbb{E}_{\mu_D}[\mathrm{tr}(M)] = \frac{2}{t}$ and hence $\mathbb{E}_{\mu_D}|\nabla_y^2 u_t(H; y)|_{\rm F} \le \frac{2 + \sqrt{2}}{t}$. Expanding $M_t L(h) = \sum_i c_i \int_0^1 (1 - s)\,x_i^\top \nabla_y^2 u_t(h; s x_i)\,x_i\,ds$ (using $\sum c_i = 0, \sum c_i x_i = 0$) and taking $L^1(\mu_D)$-norm proves (4.1) (using $\frac{1}{2}(2 + \sqrt{2}) < 2$).

**(b)** Fix a radial bump $\chi \in C_c^\infty(B_{1/3})$ with $\max(\|\chi\|_\infty, \|\nabla \chi\|_\infty, \|\nabla^2 \chi\|_\infty) \le 1/20$ and $c_2 := \int_{B_{1/3}} (\Delta \chi(y))^2\,dy > 0$. Let $(\varepsilon_n)_{n \in \mathbb{Z}^2}$ be i.i.d. Rademacher ($\pm 1$) variables and $U \sim \mathrm{Unif}([0, 1)^2)$ independent, and set $g(y) := \sum_{n \in \mathbb{Z}^2} \varepsilon_n \chi(y - n - U)$. Because the balls $B(n + U, 1/3)$ are pairwise disjoint, $g \in C^\infty(\mathbb{R}^2)$ is stationary, centered, obeys $\max(|g|, |\nabla g|, |\nabla^2 g|) \le 1/20$ everywhere, and $g(0), g(x)$ (with all derivatives) are independent for $|x| \ge 2$. Independently of $((\varepsilon_n), U)$, let $Z$ be a smooth centered stationary Gaussian field on $\mathbb{R}^2$ with covariance $C_Z(x) = (1 + |x|^2)^{-\delta}$ (positive definite since $(1+|x|^2)^{-\delta} = \Gamma(\delta)^{-1}\int_0^\infty s^{\delta-1} e^{-s - s|x|^2}\,ds$ is a positive Gaussian mixture, with exponentially decaying spectral density, hence $Z \in C^\infty$). Fix a smooth radial probability density $\rho \in C_c^\infty(B_1)$ with $\rho \ge 0$, $\int \rho = 1$, set $\rho_L(x) := L^{-2}\rho(x/L)$ for $L \ge 1$ sufficiently large that $\|\nabla \rho_L\|_{L^1} \le 1$ and $\|\nabla^2 \rho_L\|_{L^1} \le 1$, and define
$$
Y(y) := \big(\rho_L * \mathrm{sgn}(Z)\big)(y) \in [-1, 1],
\qquad
A(y) := \frac{1}{2} + \frac{1}{4} Y(y) \in \Big[\frac{1}{4},\, \frac{3}{4}\Big],
\qquad
u(y) := A(y)\,g(y).
$$
Then $|\nabla A| \le 1/4$ and $|\nabla^2 A|_{\rm op} \le 1/4$ deterministically everywhere, so by the product rule $|\nabla^2 u(y)|_{\rm op} \le (\frac{3}{4} + \frac{2}{4} + \frac{1}{4})\cdot\frac{1}{20} = \frac{3}{40} < 1$, proving (1). Independence of $g$ and $A$ and disjointness of indices at $|x| \ge 2$ give (2). For (3), Grothendieck's arcsine identity gives $\mathrm{Cov}(\mathrm{sgn}(Z(0)), \mathrm{sgn}(Z(x))) = \frac{2}{\pi}\arcsin(C_Z(x)) = \frac{2}{\pi} |x|^{-2\delta} + O(|x|^{-6\delta})$, hence $\mathrm{Cov}(Y(0), Y(x)) \sim \frac{2}{\pi}|x|^{-2\delta}$, while $\mathrm{sgn}(Z) = \sum_{k \ge 0} a_{2k+1} H_{2k+1}(Z)$ sits purely in odd Wiener chaoses of $Z$. For $F_2(u) = (\Delta u(0))^2$, parity of radial $\chi$ yields
$$
\mathbb{E}\big[(\Delta u(0))^2 \mid A\big]
= \frac{c_2}{4} + \frac{c_2}{4} Y(0) - \frac{c_1}{4}\Delta Y(0) + E(0),
$$
where $c_1 = \int |\nabla \chi|^2 > 0$ and $E(0) = \frac{c_2}{16} Y(0)^2 + \frac{c_{11}}{4}|\nabla Y(0)|^2 + \frac{c_0}{16}(\Delta Y(0))^2 - \frac{c_1}{8} Y(0)\Delta Y(0)$ lies purely in even Wiener chaoses $\ge 2$ of $Z$. By Hermite orthogonality, $E$ is orthogonal to $Y$ and $\Delta Y$ and obeys $|\mathrm{Cov}(E(0), E(x))| \le C |x|^{-4\delta}$, while $|\mathrm{Cov}(Y(0), \Delta Y(x))| = O(|x|^{-2\delta - 2})$. For $|x| \ge 2$, conditional independence of $g(0), g(x)$ given $A$ yields $\mathrm{Cov}(F_2(u), F_2(\tau_x u)) = \mathrm{Cov}(\mathbb{E}[F_2(u)\mid A], \mathbb{E}[F_2(\tau_x u)\mid A]) \sim \frac{c_2^2}{8\pi}|x|^{-2\delta}$. For $F_{\rm bdd}(u) = \exp(-(\Delta u(0))^2)$, taking $L$ large makes $|\nabla A| = O(L^{-1})$ and $|\Delta A| = O(L^{-2})$, so $\mathbb{E}[F_{\rm bdd}(u) \mid A] = \psi(A(0)) + O(L^{-1})$ where $\psi(a) := \mathbb{E}[e^{-a^2 (\Delta g(0))^2}]$ satisfies $\psi'(1/2) = -\mathbb{E}[(\Delta g(0))^2 e^{-(\Delta g(0))^2/4}] < 0$; projecting $\mathbb{E}[F_{\rm bdd}(u) \mid A]$ onto the first Wiener chaos of $Z$ yields a strictly nonzero coefficient of $Y$ for large $L$, giving $\mathrm{Cov}(F_{\rm bdd}(u), F_{\rm bdd}(\tau_x u)) \sim c' |x|^{-2\delta}$ with $c' > 0$. $\square$

---

## 5. Attack 2 Breakthrough: 4D Joint Concavity and a 10-Line Universal Tilt-Concavity Bound on True 2+1D Spatial Origin Jumps

We now push Track 181 Theorem 3's codimension-1 tilt-shock technology as far as it can rigorously go toward **spatial** origin jumps $Z_H(y_1) - Z_H(y_2)$ in 2+1D. We establish two new unconditional geometric theorems — valid for **every** normalized limiting law $D$ without self-similarity, Monge ordering, *Midpoints* `count`/`twins`/`discount`, or *Rays* `cone` — and pinpoint the exact $W^{+\gamma}$ mechanism separating tilt shocks from spatial shocks.

### Theorem 4 (4D Joint Concavity of Two-Slab Legendre Potentials & 10-Line Universal Bound on True 2+1D Spatial Origin Jumps)

*Let $D$ be any normalized 2+1D limiting metric with stationary zero-slope profile $H_0 \sim \mu_D$ independent of $D_{0, t+s}$ ($w_D(t)^2 = t q_D(t)$).*

*(a) (Exact 4D joint concavity of the two-slab Legendre potential.) For any $t > 0$ and $s > 0$, define on $(u, v) \in \mathbb{R}^2 \times \mathbb{R}^2 = \mathbb{R}^4$:*
$$
\Phi_{t, s}(u, v) := \inf_{z, w \in \mathbb{R}^2}\left(H_0(z) + D_{0, t}(z, w) + \frac{|w|^2}{2s} + S_{t, t+s}(w, 0) - \frac{u\cdot w}{s} + v\cdot z\right),
\tag{5.1}
$$
*with a.s. unique minimizer $(z_*(u, v), w_*(u, v))$. Then:*
1. *$(u, v) \mapsto \Phi_{t, s}(u, v)$ is **exact jointly concave** on $\mathbb{R}^4$ with supergradient $(-w_*(u, v)/s,\; z_*(u, v))$;*
2. *its distributional Hessian $-\mathrm{Hess}\,\Phi_{t, s}$ is a strictly $\mathbb{R}^4$-translation-stationary positive semidefinite $4 \times 4$ matrix-valued Radon measure with exact mean*
   $$
   \mathbb{E}\big[-\mathrm{Hess}\,\Phi_{t, s}(E)\big] \;=\; \mathrm{Vol}_4(E)\,\begin{pmatrix} s^{-1} I_2 & -I_2 \\ -I_2 & (t + s) I_2 \end{pmatrix} \succ 0;
   \tag{5.2}
   $$
3. *consequently, for every $t > 0$, $s > 0$, and $u \in \mathbb{R}^2$,*
   $$
   \mathbb{E}\big|z_*(u, 0) - z_*(0, 0)\big| \;\le\; \sqrt{2\left(\frac{t}{s} + 1\right)}\,|u|.
   \tag{5.3}
   $$

*(b) (10-line Tilt-Concavity + Reconnection bound for true unsmoothed 2+1D spatial origin jumps.) Fix any $t \ge 2$ and any $r \in (0, w_D(t)/2]$ (let $s_r > 0$ satisfy $w_D(s_r) = r$, so $s_r \le t/2$; for $r = 1$, $s_1 = 1$, $q_D(s_1) = 1$). Let $Z_H(y)$ be the a.s. unique minimizing time-$0$ origin for $(T_{0,t} H_0)(y)$ and set $D_r := \sup_{y_1, y_2 \in B(0, r)} |Z_H(y_1) - Z_H(y_2)|$. Define the unit-scale reconnection random variable*
$$
L_r := \sup_{y \in B(0, r)}\big(H_t(y) - H_t(0)\big) + \sup_{y \in B(0, r)}\Big(D_{t - s_r, t}(w(y), 0) - D_{t - s_r, t}(w(y), y)\Big) \;\ge\; 0,
\tag{5.4}
$$
*where $w(y)$ is the position at time $t - s_r$ of the minimizing geodesic from $(0, Z_H(y))$ to $(t, y)$. Then $L_r / q_D(s_r)$ has a stretched-exponential tail uniform over $D, t, r$, and for **every** $M > 0$ and $L > 0$,*
$$
\mathbb{P}\big(D_r \ge M,\; L_r \le L\big) \;\le\; \frac{4\pi^2\,L\,t}{M^2}.
\tag{5.5}
$$
*Consequently:*
1. *(Log-free $p$-moment bound for all $p \in (0, 2)$):*
   $$
   \mathbb{E}\big[D_r^p\big] \;\le\; C_p\,\big(q_D(s_r)\,t\big)^{p/2} \;=\; C_p\,w_D(t)^p\,\left(\frac{q_D(s_r)}{q_D(t)}\right)^{p/2} \qquad (\forall p \in (0, 2)).
   \tag{5.6}
   $$
   *In particular, under exact self-similarity at $r = 1$ ($W = w(t)$) and $p = 1$, we obtain the log-free sub-ballistic spatial-jump bound*
   $$
   \mathbb{E}\Big[\sup_{y_1, y_2 \in B(0, 1)} \big|Z_H(y_1) - Z_H(y_2)\big|\Big] \;\le\; C\,W^{z/2} \;=\; C\,W^{29/36} \;=\; C\,W^{1 - \alpha/2} \;\ll\; W.
   \tag{5.7}
   $$
2. *(Macroscopic spatial-shock probability bound in 10 lines):* *For every $\eta > 0$,*
   $$
   \mathbb{P}\Big(\sup_{y_1, y_2 \in B(0, r)} \big|Z_H(y_1) - Z_H(y_2)\big| \ge \eta\,w_D(t)\Big)
   \;\le\; \frac{C}{\eta^2}\,\Big(1 + \log\frac{q_D(t)}{q_D(s_r)}\Big)^{C_0}\,\frac{q_D(s_r)}{q_D(t)}
   \tag{5.8}
   $$
   *(under exact self-similarity at $r = 1$: $O(\eta^{-2} (\log W)^{C_0} W^{-\alpha}) = O(\eta^{-2} (\log W)^{C_0} W^{-7/18})$).*

*Proof.*
**(a)** (1) $\Phi_{t, s}(u, v)$ is a pointwise infimum of affine functions of $(u, v) \in \mathbb{R}^4$, hence concave with supergradient $(-w_*/s, z_*)$.

(2) For any $u_0 \in \mathbb{R}^2$, substituting $(z, w) = (z' + u_0, w' + u_0)$ in $\Phi_{t, s}(u + u_0, v)$ uses spatial stationarity of increments of $H_0$, $D_{0,t}$, and $S_{t, t+s}(\cdot, 0)$ (by shear + translation invariance) to give $\Phi_{t, s}(u + u_0, v) \stackrel{\rm law}{=} \Phi_{t, s}(u, v) + \text{affine}(u, v)$ jointly in $(u, v)$, with $(z_*, w_*)$ shifting by $(+u_0, +u_0)$. For any $v_0 \in \mathbb{R}^2$, substituting $w = w' + t v_0$ (keeping $z$ fixed) in $\Phi_{t, s}(u, v + v_0)$ uses
$$
\frac{|w' + t v_0 - z|^2}{2t} + v_0\cdot z + \frac{|w' + t v_0|^2}{2s} - \frac{u\cdot(w' + t v_0)}{s}
= \frac{|w' - z|^2}{2t} + \frac{|w'|^2}{2s} - \frac{(u - (t+s)v_0)\cdot w'}{s} + \frac{t(t+s)}{2s}|v_0|^2 - \frac{t}{s} u\cdot v_0,
$$
together with exact parabolic shear invariance $(S_{0,t}(z, w' + t v_0))_{z, w'} \stackrel{\rm law}{=} (S_{0,t}(z, w'))_{z, w'}$ (via $(r, x) \mapsto (r, x - r v_0)$) and $(S_{t, t+s}(w' + t v_0, 0))_{w'} \stackrel{\rm law}{=} (S_{t, t+s}(w', 0))_{w'}$, to yield
$$
\Phi_{t, s}(u, v + v_0) \stackrel{\rm law}{=} \Phi_{t, s}\big(u - (t + s)v_0,\, v\big) + \text{affine}(u, v) \qquad \text{jointly in } (u, v) \in \mathbb{R}^4.
$$
Combining both shifts proves strict $\mathbb{R}^4$-stationarity of $-\mathrm{Hess}\,\Phi_{t, s}$. By reflection symmetry $\mathbb{E}[w_*(0,0)] = \mathbb{E}[z_*(0,0)] = 0$, the shift rules yield $\mathbb{E}[w_*(u, v)] = u - s v$ and $\mathbb{E}[z_*(u, v)] = u - (t + s) v$, whose Jacobian proves (5.2).

(3) Convolve $\Phi_{t, s}$ with a smooth radial mollifier $\rho_\varepsilon$ on $\mathbb{R}^4$ ($\varepsilon \downarrow 0$). At every point, $-\mathrm{Hess}\,\Phi_\varepsilon = \begin{pmatrix} A_{11} & A_{12} \\ A_{12}^\top & A_{22} \end{pmatrix} \succeq 0$ with $A_{12} = -D_u z_{*,\varepsilon}^\top$. Writing $A_{12} = A_{11}^{1/2} K A_{22}^{1/2}$ with $\|K\|_{\rm op} \le 1$, every unit vector $\hat u \in \mathbb{R}^2$ obeys $|A_{12}^\top \hat u| \le \|A_{22}^{1/2}\|_{\rm op} |A_{11}^{1/2} \hat u| \le \sqrt{\mathrm{tr}(A_{22})\,(\hat u^\top A_{11} \hat u)}$. Taking expectation via Cauchy–Schwarz and (5.2) gives
$$
\mathbb{E}\big|D_{\hat u} z_{*, \varepsilon}(0, 0)\big|
\;\le\; \sqrt{\mathbb{E}[\mathrm{tr}(A_{22})]\,\mathbb{E}[\hat u^\top A_{11} \hat u]}
\;=\; \sqrt{2(t + s)\,s^{-1}}
\;=\; \sqrt{2\!\left(\frac{t}{s} + 1\right)}.
$$
Integrating along $[0, u]$ at $v = 0$, using $\mathbb{R}^4$-stationarity, and applying Fatou's lemma as $\varepsilon \downarrow 0$ proves (5.3).

**(b)** Consider the concave tilt potential at $y = 0$:
$$
\Phi_0(v) := \big(T_{0,t}(H_0 + v\cdot\mathrm{id})\big)(0) = \inf_{z \in \mathbb{R}^2}\big(H_0(z) + D_{0,t}(z, 0) + v\cdot z\big).
$$
As in Track 181 Theorem 3, $\Phi_0$ is concave on $\mathbb{R}^2$ with $\mathbb{E}[\int_{\overline B(0, R)} (-\Delta_v \Phi_0)(dv)] = 2\pi R^2 t$ for every $R > 0$. For every $y \in B(0, r)$ and $v \in \mathbb{R}^2$, testing $z = Z_H(y)$ inside $\Phi_0(v)$ and splitting the optimizing geodesic from $(0, Z_H(y))$ to $(t, y)$ at time $t - s_r$ (position $w(y)$) gives $D_{0,t}(Z_H(y), 0) - D_{0,t}(Z_H(y), y) \le D_{t - s_r, t}(w(y), 0) - D_{t - s_r, t}(w(y), y)$ by the triangle inequality, hence
$$
\begin{aligned}
\Phi_0(v) - \Phi_0(0)
&\le \big(H_0(Z_H(y)) + D_{0,t}(Z_H(y), y)\big) - (T_{0,t} H_0)(0) + \big(D_{0,t}(Z_H(y), 0) - D_{0,t}(Z_H(y), y)\big) + v\cdot Z_H(y) \\
&\le \big(H_t(y) - H_t(0)\big) + \big(D_{t - s_r, t}(w(y), 0) - D_{t - s_r, t}(w(y), y)\big) + v\cdot Z_H(y) \\
&\le L_r + v\cdot Z_H(y).
\end{aligned}
\tag{5.9}
$$
At $y = 0$, both terms in (5.4) vanish, so $L_r \ge 0$. Rescaling to units of $s_r$ ($B(0, r) \to B(0, 1)$, duration $s_r \to 1$, height divided by $q_D(s_r)$) sends $H_t \sim \mu_D$ to a stationary profile in $\Phi_{s_r} D$ and $w(y)$ to the unit-depth backward geodesic position from $y \in B(0, 1)$; uniform stationary profile tails and unit-depth geodesic motion bounds (*Rays* Lemma `profiles`, Track 159 §7.3) give a stretched-exponential tail $\mathbb{P}(L_r / q_D(s_r) > \lambda) \le C \exp(-c \lambda^{c'})$ uniform over $D, t, r$.

Now suppose $D_r \ge M > 0$ and $L_r \le L$ ($L > 0$). For any $\epsilon' \in (0, 1/2)$, pick $y_1, y_2 \in B(0, r)$ with $\eta := |z_1 - z_2| \ge (1 - \epsilon') M$, where $z_i := Z_H(y_i)$. Rotate coordinates so $z_1 - z_2 = \eta e_1$, and define the concave function $\widetilde\psi(v) := \Phi_0(v) - \Phi_0(0) - \frac{z_1 + z_2}{2}\cdot v$. Then $\widetilde\psi(0) = 0$, $-\Delta \widetilde\psi = -\Delta \Phi_0$, and (5.9) at $y_1, y_2$ gives $\widetilde\psi(v) \le L - \frac{\eta}{2}|v_1|$ for all $v \in \mathbb{R}^2$. Integrating over the circle $|v| = R_v$ gives the circular average bound
$$
g(R_v) - g(0) \;\le\; L - \frac{\eta R_v}{\pi}.
$$
Choose $R_v := 2\pi L / \eta$ (which minimizes $R_v^2 / (g(0) - g(R_v))$), so $g(0) - g(R_v) \ge L$. By concavity of $\rho \mapsto g(\rho)$ and Gauss's divergence theorem (as in Track 181 Lemma 3.1, mollifying $\widetilde\psi$ if needed),
$$
\int_{\overline B(0,\, 2\pi L / ((1-\epsilon')M))} (-\Delta_v \Phi_0)(dv)
\;\ge\; \int_{\overline B(0, R_v)} (-\Delta_v \widetilde\psi)(dv)
\;=\; 2\pi R_v(-g'(R_v))
\;\ge\; 2\pi(g(0) - g(R_v))
\;\ge\; 2\pi L.
$$
By Markov's inequality and $\mathbb{E}[\int_{\overline B(0, R)} (-\Delta_v \Phi_0)] = 2\pi R^2 t$,
$$
\mathbb{P}\big(D_r \ge M,\; L_r \le L\big)
\;\le\; \frac{2\pi (2\pi L / ((1-\epsilon')M))^2\,t}{2\pi L}
\;=\; \frac{4\pi^2 L\,t}{(1 - \epsilon')^2 M^2}.
$$
Letting $\epsilon' \downarrow 0$ proves (5.5).

For (1), set $p_0 := 1$ and $p_k := \mathbb{P}(L_r / q_D(s_r) > 2^{k-1}) \le C e^{-c 2^{c' k}}$ ($k \ge 1$). Partitioning $L_r / q_D(s_r)$ into $I_0 = [0, 1]$ and $I_k = (2^{k-1}, 2^k]$ ($k \ge 1$), (5.5) yields $\mathbb{P}(D_r \ge M,\ L_r / q_D(s_r) \in I_k) \le \min(p_k, A_k / M^2)$ with $A_k := 4\pi^2 2^k q_D(s_r) t$. For any $p \in (0, 2)$, integrating $p M^{p-1}$ over $M \in (0, \infty)$ (splitting at $M_k = \sqrt{A_k / p_k}$) gives
$$
\mathbb{E}[D_r^p]
\;\le\; \sum_{k=0}^\infty \frac{2}{2 - p}\,p_k^{1 - p/2} A_k^{p/2}
\;=\; \frac{2}{2 - p}\,(4\pi^2 q_D(s_r) t)^{p/2} \sum_{k=0}^\infty 2^{p k/2}\,p_k^{1 - p/2}
\;=\; C_p\,\big(q_D(s_r) t\big)^{p/2}.
$$
Substituting $t = w_D(t)^2 / q_D(t)$ proves (5.6) and (5.7). For (2), taking $M = \eta w_D(t)$ and $L = C_1 q_D(s_r)(1 + \log(q_D(t)/q_D(s_r)))^{1/c'}$ in (5.5) with $\mathbb{P}(L_r > L) \le C q_D(s_r)/q_D(t)$ proves (5.8). $\square$

*(Sharp structural diagnosis of the tilt-vs-space chasm: Comparing Track 181 Theorem 3 with (5.5)–(5.8) pinpoints the exact factor separating tilt shocks from spatial shocks. For tilt shocks at radius $b = 1/t$, the reconnection cost is $L_{\rm tilt} = 0$, allowing $R_v = 2\pi / t$ and yielding probability $O(W^{-1})$. For spatial shocks on $B(0, 1)$, the terminal noise $S_{0,t}(z, y) - S_{0,t}(z, 0)$ creates an irreducible reconnection cost $L_1 = \Theta(1)$, forcing the tilt radius up to $R_v = 2\pi L_1 / M \asymp W^{-1} = W^{+\gamma} \cdot (1/t)$ and inflating the shock probability from $W^{-1}$ by exactly $W^{+\gamma}$ to $W^{-\alpha}(\log W)^C$. Note also that by Track 181 Theorem 2(2), adding 4-slab decoupling + the bend lemma gains the additional factor $Q_{\rm disj}(W^{-1}) \sim W^{-A}$ on top of $W^{-\alpha}$, reaching $W^{-(\alpha + A)}$.)*

---

## 6. Exact Reconciliation of Track 183 §6.2, Track 181, Track 178 Theorem 5, Track 180, and Model C2

We now bring together Attack 2's ingredients — Track 178 Theorem 5 ($L^1$ shear-gradient bound), Track 181 Theorems 1–6 (fractal spatial shocks vs. codimension-1 tilt shocks), Track 180's closed Galilean Ladder, and Track 183 §6.2 (kink-scale margin) — to establish the exact quantitative reach and exact barriers of every route below $d = 1$.

### Theorem 5 (Exact Reconciliation: Unsigned Spatial-Jump Ceiling, Survival Condition for Track 183's Kink-Scale Margin, Model C2 Tilt-Concavity Barrier, and Full-Space $\mathcal{N}_{\gamma + A}$ Boost Upgrade)

*Assume the exact self-similar 2+1D continuum inputs of Track 159 §1. Let $A = \gamma B \in [c_1, \gamma - \eta]$ be the Rays Theorem C coalescence exponent ($c_1 = z c_{\rm cone} > 0$, $\eta > 0$ from Track 181 Theorem 1), and let $\sigma_{\rm sh} := \liminf_{W\to\infty} (-\log p_{\rm shock}(W))/\log W$ be the true spatial shock codimension.*

*(a) (Exact ceiling of unsigned spatial-jump bounds in Track 178 Theorem 5.) If $p_{\rm shock}(W) \le C_\epsilon W^{-\sigma + \epsilon}$ for all $\epsilon > 0$, then Hölder's inequality with stretched-exponential origin tails gives $\sup_{|y|\le 1} \mathbb{E}|Z_H(y) - Z_H(0)| \le C_\epsilon W^{1 - \sigma + \epsilon}$, and Track 178 Theorem 5(a) eq. (6.2) yields the minimal affine-quotient spectral dimension bound*
$$
\delta \;\ge\; \gamma - (1 - \sigma) \;=\; \sigma - \alpha.
\tag{6.1}
$$
*In particular:*
1. *inserting our 10-line tilt-concavity bound (5.8) ($\sigma = \alpha$) gives $\delta \ge 0$ (exact threshold);*
2. *inserting Track 181 Theorem 2(2) ($\sigma \ge \alpha + c_1$, or $\sigma \ge \alpha + A_{\rm disj}$) gives $\delta \ge c_1 = z c_{\rm cone}$ (matching direct cone coalescence with zero gain);*
3. *by Track 181 Theorem 1 ($\sigma_{\rm sh} \le 1 - \eta$, and $\sigma_{\rm sh} = \alpha + A \le 1 - \eta$ under coarea scaling), **no unsigned spatial-jump bound in Track 178 Theorem 5 can ever exceed $\delta = \gamma - \eta$** (strictly below $\gamma = 11/18$ and far below $d = 1$).*

*(b) (Exact reconciliation and two-fold correction of Track 183 §6.2's 2+1D kink-scale margin.) Write $\eta_{\rm sh} := 1 - \sigma_{\rm sh} \in [\eta, \gamma - c_1]$ (with $\eta_{\rm sh} = \gamma - A$ when $\sigma_{\rm sh} = \alpha + A$). Then:*
1. *(Survival condition for the kink-scale margin):* *In Track 163's coarea criterion $(H_{\rm bd}(\theta))$, clearing $d = 1$ requires a signed cancellation gain $\theta > \alpha + \eta_{\rm sh}$ over the unsigned coarea bound $W^{-\gamma + \eta_{\rm sh}}$ (Track 181 §6.1). Thus the 2+1D kink-scale margin $\theta_{\rm req}(d = 1) < \gamma$ survives the disproof of $(H_{\rm sh})$ **if and only if***
   $$
   \eta_{\rm sh} \;<\; \gamma - \alpha \;=\; \frac{2}{9}
   \qquad \Longleftrightarrow \qquad
   \sigma_{\rm sh} \;>\; 2\alpha \;=\; \frac{7}{9}
   \qquad \Big(\text{for } \sigma_{\rm sh} = \alpha + A:\; A \;>\; \alpha = \frac{7}{18},\; B \;>\; \frac{7}{11}\Big),
   \tag{6.2}
   $$
   *which is currently open (only $c_1 < A \le \gamma - \eta$ is unconditionally proved).*
2. *(Breakdown of the unsigned "unit window sees only an $O(W^{-\gamma})$ kink" heuristic):* *Even in exact 1+1D KPZ (where $\eta_{\rm sh} = 0$ and $(H_{\rm sh})$ holds!), a unit window centered at a shock sees a **$\Theta(1)$ concave crease** relative to the stationary bulk law $\mu$ — not an $O(W^{-\gamma})$ kink: for $D_2(h) = h(1) + h(-1) - 2 h(0)$, the $\mu = 0$ 3D Bessel shock $H_{\rm shock}^{(0)} = \frac{1}{\sqrt 2}(W_+ - R^{(0)}(|\cdot|))$ satisfies $\mathbb{E}[D_2(H_{\rm shock}^{(0)})] = -4/\sqrt{\pi} \ne 0 = \mathbb{E}_\mu[D_2]$. In 1+1D, this $\Theta(1)$ crease cancels only inside the **signed** cut functional $Q$ via Monge ordering and exact shear ($\tilde\mu(Q) = 0$, Track 138 Lemma 3.2 / Track 183 Theorem 3.1). In 2+1D, exact parabolic shear cancels only the 0th spatial moment (Track 181 Theorem 5(2)), whereas Track 162's $\mathcal{Q}_r$ and Track 163's $\mathfrak{b}_F(t)$ probe the 1st spatial moment $\int u\,q(u)\,du = -W^\gamma\int(\mathcal{E}(u) - \mathcal{E}(\infty))\,du$ (Track 181 (5.3)–(5.4)), where eliminating the $\Theta(1)$ fractal-wall crease requires coupled $S$-$g$ signed cancellation (Track 181 Theorem 6).*

*(c) (Sharp Model C2 barrier against tilt-concavity-only attacks on $d = 1$.) In Track 165's dynamical counterexample **C2** ($L^q$-kinetic isotropic min-plus metric $|y - x|^q / (q (t - s)^{q-1})$ at $q = 7/5, \kappa = 7/29$, where $\alpha_q = 49/93 > 1/2$ and $\beta_q = 88/93 < 1$), the single-point tilt potential $\Phi_t^{(q)}(v) := (T_{0,t}^{(q)}(h + v\cdot\mathrm{id}))(0)$ remains **exact concave** in $v \in \mathbb{R}^2$ (with even sparser tilt shocks near $v = 0$, obeying $\mathbb{E}[\sup_{v_1, v_2 \in B(0, b)} |Z_t^{(q)}(v_1) - Z_t^{(q)}(v_2)|] \le C_q t b^{p-1}$ for $p = q/(q-1) = 7/2 > 2$), yet $d = 1$ fails ($\beta_q = 88/93 < 1$). Consequently, tilt concavity (Track 181 Theorem 3) alone can never exclude $E_{\rm aff}^{\le 1}$ without actively invoking exact quadratic shear (A3) and $\alpha < 1/2$.*

*(d) (Unconditional full-space boost-invariance upgrade via Track 180 + coalescence.) Combining Track 180 Theorem A.1(3) with the unconditional cone-coalescence bound $\mathcal{N}_{a_1} = 0$ ($a_1 \ge c_1 = z c_{\rm cone} > 0$, or $\mathcal{N}_A = 0$ whenever whole-ball coalescence mixing holds at rate $W^{-A}$), **every** tilt-null generalized eigenfunction in the full Banach space $\mathcal{N}_{\gamma + a_1}$ (not merely $\mathcal{N}_\gamma$ or $E_{\rm aff}^{\le \beta}$) is unconditionally boost-invariant:*
$$
\mathcal{N}_{\gamma + a_1} \;\subset\; \ker H_1 \cap \ker H_2.
\tag{6.3}
$$

*Proof.*
**(a)** Write $|Z_H(y) - Z_H(0)| = |Z_H(y) - Z_H(0)|\,\mathbf{1}_{\{Z_H \text{ nonconstant on } B_1\}}$. Since $\|Z_H(y) - Z_H(0)\|_{L^p(\mu)} \le C_p W$ for all $p < \infty$ (stretched-exponential origin localization), Hölder's inequality with $p$ large yields $\sup_{|y|\le 1} \mathbb{E}|Z_H(y) - Z_H(0)| \le C_\epsilon W^{1 - \sigma + \epsilon}$. Substituting into Track 178 Theorem 5(a) eq. (6.2) gives $\delta \ge \gamma - (1 - \sigma) = \sigma - \alpha$. Items (1)–(3) follow directly from Theorem 4(b), Track 181 Theorem 2(2), and Track 181 Theorem 1.

**(b)** (1) By Track 181 §6.1, the unsigned coarea bound in Track 163 (2.9) is $W^{\alpha - \sigma_{\rm sh}} = W^{-\gamma + \eta_{\rm sh}}$, so clearing $d = 1$ requires $\gamma - \eta_{\rm sh} + \theta > 1$, i.e. $\theta > 1 - \gamma + \eta_{\rm sh} = \alpha + \eta_{\rm sh}$. This lies strictly below $\gamma$ iff $\alpha + \eta_{\rm sh} < \gamma \iff \eta_{\rm sh} < \gamma - \alpha = 2/9 \iff \sigma_{\rm sh} > 2\alpha = 7/9$; for $\sigma_{\rm sh} = \alpha + A$, this reads $A > \alpha = 7/18 \iff B = A/\gamma > 7/11$.

(2) For the 1+1D 3D Bessel shock $H_{\rm shock}^{(0)}(x) = \frac{1}{\sqrt 2}(W_+(x) - R^{(0)}(|x|))$, $D_2(H_{\rm shock}^{(0)}) = \frac{1}{\sqrt 2}(W_+(1) + W_+(-1)) - \frac{1}{\sqrt 2}(R_+^{(0)}(1) + R_-^{(0)}(1))$. Since $R_\pm^{(0)}(1) \sim \chi_3$ has exact mean $\mathbb{E}[\chi_3] = 2\sqrt{2/\pi}$, we get $\mathbb{E}[D_2(H_{\rm shock}^{(0)})] = -\frac{2}{\sqrt 2}\cdot 2\sqrt{2/\pi} = -4/\sqrt{\pi} \ne 0$. The 2+1D comparison follows directly from Track 181 Theorems 5 and 6.

**(c)** In Model C2, $\Phi_t^{(q)}(v) = \inf_z(h(z) + \frac{|z|^q}{q t^{q-1}} + S_{0,t}(z, 0) + v\cdot z)$ is an infimum of affine functions of $v$, hence concave for every $q > 1$. For $h \sim \mu^{(q)}$, spatial isotropy and the $L^q$ Legendre dual $\frac{|v|^p}{p}$ ($p = q/(q-1) = 7/2$) give $\mathbb{E}[Z_t^{(q)}(v)] = -c_q t |v|^{p-2} v$ (by scaling $(T_{0,t}^{(q)} h_v)(0) \sim -c'_q t |v|^p$). Integrating $-\Delta_v \Phi_t^{(q)}$ over $B(0, 8b)$ via Gauss's divergence theorem gives $\mathbb{E}[\int_{B(0, 8b)}(-\Delta_v \Phi_t^{(q)})] = 2\pi c_q t (8b)^p$; dividing by $2\pi b$ in Track 181 Lemma 3.1 gives $\mathbb{E}[\sup_{v_1, v_2 \in B(0, b)} |Z_t^{(q)}(v_1) - Z_t^{(q)}(v_2)|] \le C_q t b^{p-1}$. Yet Track 165 §3 proves Model C2 has an affine-invariant mode at $\Delta = \beta_q = 88/93 < 1$.

**(d)** By Track 180 Theorem A.1(3), $H_i$ maps $\mathcal{N}_d$ into $\mathcal{N}_{d - \gamma}$ for every $d < \min(s, 3\gamma)$. Since $a_1 \le \gamma$, $\gamma + a_1 \le 2\gamma < 3\gamma$, so $H_i(\mathcal{N}_{\gamma + a_1}) \subset \mathcal{N}_{a_1} = \{0\}$ (where $\mathcal{N}_{a_1} = 0$ holds unconditionally by *Rays* Proposition `cone` / Track 159 §7.2). $\square$

---

## 7. Sharp Synthesis: Exact Surviving Frontier for 2+1D Wall A Milestone 1 ($d = 1$)

Our five theorems close both Round 17 attacks cleanly and narrow the surviving frontier for 2+1D Wall A Milestone 1 ($d = 1$) to two completely sharp, non-circular targets:

1. **Permanently retired routes for $d = 1$:**
   - *Duration TV smoothing / time-difference Static-CLT (Theorem 1):* Proves Static-CLT with $O(|x|^{-2z})$ covariance for **every** time-difference observable $M_t G - G$ and linear height increment $b_t$, but every such observable lies in $\ker P_1$; nonlinear functions of $Z_1$ and conditional variances $V_1$ depend on joint $(H_0, H_1)$ correlations that duration smoothing does not contract below $W^{-1}$.
   - *Mean-profile semiconcavity alone (Theorem 3):* Proves linear $O(W^{-z})$ decay in 3 lines, but exact deterministic semiconcavity $\nabla^2 u \preceq I_2$ plus compactly supported linear covariance cannot prevent $|x|^{-2\delta}$ nonlinear covariances.
   - *Unsigned tilt-to-space shock bounds in Track 178 Theorem 5 (Theorems 4 and 5):* Tilt concavity alone reaches only $O(W^{-\alpha}(\log W)^C)$ spatial shocks ($\delta \ge 0$), adding 4-slab decoupling + bend lemma reaches only $\delta \ge c_1$, and even the true fractal shock codimension caps unsigned spatial-jump bounds at $\delta \le \gamma - \eta < 11/18 < 1$. Moreover, tilt concavity holds verbatim in Model C2 where $d = 1$ fails.
   - *Naive 2+1D kink-scale shortcut (Theorem 5(b)):* Fails both because $(H_{\rm sh})$ is false (kink-scale margin survives iff $A > 7/18$) and because a unit window at a shock sees a $\Theta(1)$ concave crease rather than an $O(W^{-\gamma})$ kink.

2. **Exact minimal open targets for cracking 2+1D Wall A Milestone 1 ($d = 1$):**
   - **Route I (Purely static time-$0$ sublogarithmic variance — Track 179 Theorem B):** Prove for each bounded centered smooth affine-invariant determining test $F_j$ on $B_1$ that $\liminf_{R\to\infty} \frac{R^2}{\log R}\int e^{-R^2|k|^2}\,d\sigma_0^{F_j}(k) = 0$ (equivalently, $\liminf_{W\to\infty}\mathcal{E}(W) = 0$ in Track 162 Corollary 12). Any valid proof must use **both** causal min-plus dynamics (to rule out Static Counterexamples S1, $H_{\rm border}$, and our semiconcave $u = Ag$) **and** exact quadratic shear (A3) with $\alpha < 1/2$ (to rule out Model C2), plus height–geodesic self-coupling (to rule out passive cocycles).
   - **Route II (Coupled $S$-$g$ signed shock-wall cancellation — Track 162 Theorem 8 + Track 181 Theorem 6):** Prove $\mathcal{Q}_r(F_j) = o(r^\alpha) = o(r^{7/18})$ directly by extracting signed cancellation between the branch-average/gap cross term $2\langle D_S\,\Delta_{\rm disc}\Phi(g)\rangle$ and the pure-gap cubic excess $-\frac{1}{4} r^{2\alpha}\langle\rho'(g_0)\mathcal{K}(t_1, t_{-1})\rangle$ on fractal shock walls, bypassing $(H_{\rm sh})$ altogether.

---

## 8. Verification and Dependency Audit

- **Read-only inputs used:** Track 159 (§1, Theorem 2.1, §7.1–7.3, (29), (33)); Track 162 (Theorems 1–4, 8, 10–11, Corollary 12); Track 163 (§§2, 4); Track 165 (§1, §3 Models C1a–C2); Track 176 (§8 Theorem 15, §15 Theorem 28); Track 177 (§§8–10 Theorems 8.1, 9.1, 10.1); Track 178 (Theorems 1–5); Track 179 (Theorems A–B, Corollary C); Track 180 (Lemma A.0, Theorems A.1–A.2, Corollary A.3, Theorem B.2); Track 181 (Theorems 1–6, Lemma 3.1); Track 182 (Theorem 3.1); Track 183 (§§2–6, Theorems 2.1, 3.1, 4.1, 5.1); *Rays* (Theorem A, Theorems B–C, Lemma `profiles`, Proposition `cone`).
- **Verification:** All five theorems and all explicit counterexamples are proved completely analytically. Every rational exponent identity in (1.2) and (6.2) was cross-checked in exact rational arithmetic via single-core Python (`fractions.Fraction`). No read-only files were modified.

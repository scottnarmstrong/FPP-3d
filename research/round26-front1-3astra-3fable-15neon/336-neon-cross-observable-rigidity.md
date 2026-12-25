# Track 336 (Round 26 · Squad 4 · Neon #12): Cross-Combining December 24 Single-Law Invariants — Exact Cross-Identities, `Osc-Pareto`/`Osc-Riesz` Diagnostics, and the Case B Commutation Meta-Obstruction

---

## §0. Executive Verdict

We systematically cross-combined all six exact single-law invariants from the December 24 suite (`disks.tex`, `storms.tex`, `turns.tex`, `strongtail.tex`/`interior.tex`/`content.tex`, `shells.tex`/`rates.tex`, and `switchcost.tex`/`harmonic.tex`, together with `quantiles.tex`, `sides.tex`, `entropy.tex`, `sensitivity.tex`, and `varianceclock.tex`) to test whether linking distinct nonlinear functions of $\kappa_\pm$ — such as $1/\kappa$, $3\kappa/(1-2\kappa)$, $2\kappa/(1+\kappa)$, $3\kappa$, $4\kappa - 1$, $\gamma_{1/\kappa}$, $\beta_{1/\kappa}$, and the profile-switching slope $\gamma(A, B)$ — can produce a cross-law contradiction of $\kappa_- < \kappa_+$, or conversely forces a sharp meta-obstruction.

**Headline verdict: NO cross-combination of the six December 24 invariants (single-law or pairwise) can contradict $\kappa_- < \kappa_+$.** On the positive side, cross-combining them yields **four genuinely new exact structural theorems** — including an exact 2-site Mellin inversion bridging `switchcost.tex` to `disks.tex`/`storms.tex`/`turns.tex`, an exact $1$-Wasserstein continuity bound refuting discontinuous separation of $\gamma(A, B)$, complete monotonicity of $A_D, Q_D$, and a surprising separation proving that the December 24 suite **already kills both `Osc-Pareto` and `Osc-Riesz`** (even without exponential tilts for `rates.tex`/`shells.tex`!). On the negative side, we prove an **unconditional realizability theorem** and a **Case B Commutation Meta-Obstruction** showing why every relation in the 6-invariant algebra commutes identically with any Case B continuum of exact-scaling fixed points inside $\mathcal{C}_{\mathrm{axioms}}$.

| Result | Status | Core Statement |
|---|---|---|
| **Theorem 1 (§2)** | **Proved** (exact, conditional on Dec 24 inputs) | **Three-Tier Cross-Observable Lattice:** (a) Tier I (`disks`/`storms`/`turns`/`entropy`/`persistence`) collapses to pure functionals of $p_D$: $1 - 2 m_D(\log\lambda) \equiv a_D(\lambda)$, shared harmonic function $A_D \equiv I_D$ forces the strict pointwise ordering $\frac{1}{2} < \gamma_D(x) < \beta_D(x) < 1$, `quantiles.tex` forces the pointwise upper bound $a_D(\lambda)^2 \le \frac{r_D(\log\lambda)}{2 r_D(\log\lambda) - 1} = \frac{2 r_D^{\mathrm{ent}}(\lambda)}{2 r_D^{\mathrm{ent}}(\lambda) + 1} < \frac{2}{3}$ (hence $m_D(x) > \frac{1}{2}(1 - \sqrt{2/3})$), and the continuous log-tilt flow $S_x$ gives strict non-scaling Jensen gaps $\overline{a^2}(\mu) \ge \frac{2k_\mu}{1+k_\mu}$ with equality iff $p_D$ is a pure power. (b) Tier II (`strongtail`/`interior` $\leftrightarrow$ `rates`/`shells`/`varianceclock` $\leftrightarrow$ $p_D$) locks onto $p_D$ via uniform scale-free inversions $\lambda^3 Q_D(p_D(\lambda)/\lambda^2) \asymp 1$, $p_D(\lambda) \asymp \lambda^2 Q_D^{-1}(\lambda^{-3})$, $\frac{h\,m_D(h)}{H_D(h,0)^{4/3}} \asymp 1$, and $Q_D(H_D(h,0)^{2/3}/h) \asymp H_D(h,0)$; moreover $A_D(s)$ and $Q_D(s)$ are **completely monotone** on $(0, \infty)$ ($s\theta_D'(s) \le \theta_D(s)$). |
| **Theorem 2 (§3)** | **Proved** (exact, conditional on Dec 24 inputs) | **Mellin Recovery & Wasserstein Continuity of `switchcost.tex`:** (a) Exact 2-site Mellin identities recover $\mathbb{E}[e^{-b H_D(R e_1)}]$ ($b \in (0,1)$) and $\mathbb{E}[e^{\eta H_D(R e_1)}]$ ($\eta > 0$) from $R_D(f_{R e_1, s})$, strictly strengthening `switchcost.tex` Thm 2 to **2-site lists alone** (recovering all of $G_D$ and $p_D$ without `terminalsites.tex`) with quantitative bound $|G_B(-b) - G_A(-b)| \le C_b / \log(2 + 1/\gamma_{2\text{-site}}(A, B))$ and orbit-averaged $|1/\kappa_- - 1/\kappa_+|$ control. (b) Conversely, uniform $9$-Lipschitzness of $\Phi(u, [w])$ in the quotient cell norm $d_{\mathsf{H}}$ yields $0 \le \gamma(A, B) \le C_{\mathcal{R}} W_1(\overline{\Pi}_A, \overline{\Pi}_B)$, proving **joint continuity of $\gamma(A, B)$ on $\mathcal{R} \times \mathcal{R}$** ($\gamma(A, B_j) \to 0$ as $B_j \to A$ even when $d_{\mathrm{TV}}(H_A, H_{B_j}) = 1$). |
| **Theorem 3 (§4)** | **Proved** (unconditional for the two models) | **`Osc-Pareto` & `Osc-Riesz` Diagnostic Separation:** (a) **`Osc-Pareto` / `Adiabatic-Pareto` fails ALL SIX invariants:** $p_D \equiv +\infty$ kills #1–#4 and #6; `content.tex` Eq. (161) blows up for $p > 1/\kappa$; and even without exponential tilts, `rates.tex`/`shells.tex` (#5) diverges as $C_T(1, 0) \gtrsim q_T^3 \sim T^{3\kappa} \to +\infty$ via macroscopic slab shortcuts. (b) **`Osc-Riesz` / `Adiabatic-Riesz` splits the suite:** it satisfies `quantiles.tex` and the exact variational law $p_D(\lambda) \asymp \lambda^{(4+\gamma)/(2-\gamma)} = \lambda^{1/\kappa(\gamma)}$ (so all pure-$p_D$ formulas of #1–#3 are finite and self-consistent), while failing `sides.tex` for $\gamma \le 1$, failing #4 via $\Theta(1)$ 1st-chaos linear variance (atomic spectral mass), and failing #5 at finite $T$ ($K_T(I, 0) \ge c t \int_{\mathbb{R}^2} (W_T + |z|)^{-\gamma}\,dz = +\infty$ for $\gamma \le 2$). |
| **Theorem 4 (§5)** | **Proved** (Part A unconditional; Part B exact on any Case B continuum) | **Unconditional 6-Observable Consistency & Case B Commutation Meta-Obstruction:** (a) An explicit analytic 1-parameter family $\{\mathcal{O}_\theta : \theta \in (0, 1/3)\}$ — featuring $H_\theta(t, v) = 3\theta \int_0^t u^{3\theta-1} e^{-\frac{1}{2}u^{1-\theta}|v|^2}\,du$, which matches `shells.tex` Cor. 1 to the exact constant $a_D = \pi(1-k)Q_D(0, e) = \frac{3\pi}{2}$ at $k = 1/4$ — satisfies every equation, convexity, complete-monotonicity, and positive-definiteness constraint of Invariants #1–#5 simultaneously across all $\theta \in (0, 1/3)$. (b) On any Case B continuum $\{D_\theta : \theta \in [\kappa_-, \kappa_+]\}$ in $\mathcal{C}_{\mathrm{axioms}}$, all six invariants commute identically, $\gamma(D_\theta, D_{\theta'}) \to 0$ and $L_{\mathcal{P}}(D_\theta, D_{\theta'}) \to 0$ continuously as $\theta' \to \theta$, and even `strongtail.tex`'s $\exp(-e^{c L_b})$ concentration has sublinear relative-entropy radius $\exp(o(L_b)) \ll T = \exp((1+\eta) L_b)$. |

---

## §1. Structural Taxonomy and Parabolic Covariance of the Six Invariants

Let $\mathcal{R}$ denote the compact family of unit-normalized directed scaling limits $D_{s,t}(x, y)$ ($x, y \in \mathbb{R}^2$) of smooth isotropic Gaussian 3D FPP with axial standard deviation $q_D(t) = \mathbb{E}[(D_{0,t}(0,0) - \mathbb{E} D_{0,t}(0,0))^2]^{1/2}$ ($q_D(1) = 1$), transverse wandering scale $W_D(t) = \sqrt{t q_D(t)}$, characteristic speed $r_D(t) = W_D(t)/t = \sqrt{q_D(t)/t}$, time-mass scale $b_D(t) = t/q_D(t)^2$, and uniform two-power bounds $c(t/s)^{\sigma_0} \le q_D(t)/q_D(s) \le C(t/s)^{\rho_0}$ ($0 < \sigma_0 \le \rho_0 < 1/3$, $t \ge s > 0$).

Exact $q = 2$ parabolic shear invariance ($K_t(x, y) = |x-y|^2/(2t)$) couples spatial scaling to time and cost via $W = \sqrt{t q}$, generating a **two-parameter parabolic unit-change group** $G_{\mathrm{par}} \cong \mathbb{R}_{>0}^2$:
$$
\big(U_{t, q} D\big)_{s_1, s_2}(x, y) := \frac{1}{q}\, D_{t s_1, t s_2}\big(\sqrt{t q}\, x,\; \sqrt{t q}\, y\big) \qquad (t > 0,\; q > 0). \tag{1.1}
$$
Two distinguished 1-parameter RG flows sit inside $G_{\mathrm{par}}$:
- The **axial-SD flow** $\Phi_h(D) := D^{[h]} = U_{h, q_D(h)} D$ on $\{q_D(1) = 1\}$;
- The **pressure-1 flow** $X_T(D) := U_{T, c_D(T)} D$ on $\mathcal{R}_1 := \{p_D(1) = 1\}$, where $c_D(T) = 1/p_D^{-1}(1/T) \asymp q_D(T)$ (`sensitivity.tex` Eq. (77)), and its analytic **log-tilt reparametrization** $S_x(D) := U_{p_D(e^x)^{-1},\, e^{-x}} D$ ($x \in \mathbb{R}$).

Every observable in the six December 24 papers is strictly covariant under $G_{\mathrm{par}}$ with exact scaling weight $(a_I, b_I)$ (meaning the observable transforms by $t^{a_I} q^{b_I}$ under $U_{t, q}$, with arguments rescaled according to their physical units):

| Tier | Paper(s) | Exact Single-Law / Pairwise Observable | $U_{t, q}$-Covariance Law | Exact-Scaling Value ($q_D(h) = h^k$, $r = 1/k > 3$) |
|---|---|---|---|---|
| **I** (Pure $p_D$) | `disks.tex` | $\gamma_D(\log b) = b/\lambda$ ($p_D'(b) = p_D(\lambda)/\lambda$); $m_D(\log b)$ | $\gamma_{U_{t,q} D}(x) = \gamma_D(x - \log q)$; $m_{U_{t,q} D}(x) = m_D(x - \log q)$ | $\gamma_r = r^{-1/(r-1)} = k^{k/(1-k)}$; $\frac{2}{(1-2m)^2} - 1 = r = \frac{1}{k}$ |
| **I** (Pure $p_D$) | `storms.tex` | $\beta_D(\log b_\lambda) = b_\lambda/\lambda$ from $L_\lambda''(v_\lambda)$ jump | $\beta_{U_{t,q} D}(x) = \beta_D(x - \log q)$ | $\beta_r$: root of $(r+1-\beta)\beta^r + (1-\beta)^{r+1} = 1$ |
| **I** (Pure $p_D$) | `turns.tex` | $a_D(\lambda)^2 = \frac{2 p_D'(\lambda)}{2 p_D'(\lambda) + \lambda p_D''(\lambda)}$ | $a_{U_{t,q} D}(\lambda) = a_D(\lambda/q)$ | $a^2 = \frac{2k}{1+k} = \frac{2}{r+1}$ |
| **I** (aux) | `entropy.tex`, `persistence.tex`, `sides.tex` | $r_D^{\mathrm{ent}}(\lambda) = \frac{\lambda p_D'(\lambda)}{2(\lambda p_D'(\lambda)-p_D(\lambda))}$, $\beta_D^{\mathrm{pers}}(\lambda)$, $G_D(s)$ | $p_{U_{t,q} D}(\lambda) = t\,p_D(\lambda/q)$ (weight $(1, 0)$ at $\lambda \mapsto \lambda/q$) | $r^{\mathrm{ent}} = \frac{1}{2(1-k)}$, $\beta^{\mathrm{pers}} = b(\sqrt{2k/(1-k)})$ |
| **II** (Time-mass & midpoint cov) | `strongtail.tex`, `interior.tex`, `ordinary.tex`, `crossing.tex` | $A_D(s) = \lim_T \int \mathbb{P}_{P_s}(X(0) = X'_z(0))\,dz$, $Q_D(s) = \int_s^\infty A_D(u)\,du$, $L_b = \frac{4\pi}{a^3 Q_D(2b)}$ | $A_{U_{t,q} D}(s t/q^2) = (tq)^{-1} A_D(s)$; $Q_{U_{t,q} D}(s t/q^2) = q^{-3} Q_D(s)$ (weight $(0, 3)$ at $s \sim q^2/t$) | $Q_D(s) = Q_D(1)\, s^{-\frac{3k}{1-2k}}$; $\frac{\log L_b}{\log b} \to \frac{3k}{1-2k}$ |
| **II** (Midpoint cov & shells) | `rates.tex`, `shells.tex`, `varianceclock.tex` | $H_D(u, v) = \partial_u C_D(u, v)$; $m_D^{\mathrm{shell}}(u) = \int (H_D(\lambda u, v) - H_D(u, v))\,dv$; $V_D'(u)$ | $H_{U_{t,q} D}(u/t, v/\sqrt{q/t}) = q^{-3} H_D(u, v)$; $m_{U_{t,q} D}^{\mathrm{shell}}(u/t) = (t/q^4) m_D^{\mathrm{shell}}(u)$ | $H_D(u, 0) = H_D(1,0)\, u^{3k}$; $m_D^{\mathrm{shell}}(u) = m_D^{\mathrm{shell}}(1)\, u^{4k-1}$ |
| **III** (Profile space) | `switchcost.tex`, `harmonic.tex` | $R_D(f) = \mathbb{E}[\sup_x e^{-f(x)-H_D(x)}]$ on $\mathcal{R}_1$; $\gamma(A, B) = \frac{1}{2}\log(r_+/r_-)$ | Dimensionless on $\mathcal{R}_1 = \{p_D(1)=1\}$; $R_D$ determines $\mathrm{Law}(H_D)$ | $a(H_D) = \frac{2k}{1+k}$; $\gamma(A, B) > 0$ if $k_A \ne k_B$ |

---

## §2. Theorem 1: Exact Cross-Observable Identities, Inequalities, and Complete Monotonicity

Write $P_D(x) := \log p_D(e^x)$, $P_D(s, t) := P_D(t) - P_D(s)$, and define the first and second log-elasticities of the fast pressure:
$$
r_D(x) := P_D'(x) = \frac{e^x p_D'(e^x)}{p_D(e^x)}, \qquad s_D(x) := \frac{d}{dx}\log p_D'(e^x) = \frac{e^x p_D''(e^x)}{p_D'(e^x)} = r_D(x) - 1 + \frac{r_D'(x)}{r_D(x)}. \tag{2.1}
$$

### Theorem 1 (Exact Cross-Couplings of Tiers I and II)

*Under the December 24 directed-limit hypotheses on $\mathcal{R}$ (with no exact-scaling assumption):*

1. **(Exact Tier I Collapse and Strict Pointwise Ordering.)** For every $D \in \mathcal{R}$, every $\lambda > 0$, and every $x = \log b \in \mathbb{R}$:
   - *(Exact `disks`–`turns` identity):*
     $$
     1 - 2 m_D(\log \lambda) \;\equiv\; a_D(\lambda) \;=\; \sqrt{\frac{2}{2 + s_D(\log \lambda)}}. \tag{2.2}
     $$
     Likewise `persistence.tex`'s exponent $\beta_D^{\mathrm{pers}}(\lambda) = b\big(a_D(\lambda)/\sqrt{1 - a_D(\lambda)^2}\big)$ is a strictly increasing deterministic bijection of $a_D(\lambda)$.
   - *(Shared harmonic eigenfunction & strict `disks`–`storms` ordering):* Both `disks.tex` Eq. (713) and `storms.tex` Eq. (367) have the **identical** positive increasing harmonic function $A_D(x) \equiv I_D(x) = e^x p_D'(e^x) - p_D(e^x) = (r_D(x) - 1) p_D(e^x)$ for their jump kernels $\widetilde{K}_{\gamma_D(x)}$ and $K_{\beta_D(x)}$, and obey the strict pointwise separation
     $$
     \frac{1}{2} \;<\; \gamma_D(x) \;<\; \beta_D(x) \;<\; 1 \qquad \forall D \in \mathcal{R},\; \forall x \in \mathbb{R}. \tag{2.3}
     $$
   - *(Pointwise `quantiles`–`turns`–`entropy`–`disks` bound):* Combining `quantiles.tex` Theorem C with `turns.tex`, `disks.tex`, and `entropy.tex` gives the unconditional pointwise bounds
     $$
     a_D(\lambda)^2 \;\le\; \frac{r_D(\log\lambda)}{2 r_D(\log\lambda) - 1} \;=\; \frac{2 r_D^{\mathrm{ent}}(\lambda)}{2 r_D^{\mathrm{ent}}(\lambda) + 1} \;<\; \frac{2}{3}, \qquad m_D(x) \;>\; \frac{1}{2}\!\left(1 - \sqrt{\frac{2}{3}}\right) \approx 0.09175. \tag{2.4}
     $$
2. **(Exact Single-Law Non-Scaling Jensen Gaps via the Continuous Log-Tilt Flow $S_x$.)** On the pressure-1 slice $\mathcal{R}_1$, $S_x(D) := U_{p_D(e^x)^{-1},\, e^{-x}} D$ is a continuous 1-parameter flow ($S_{x+y} = S_x \circ S_y$). For any $S$-ergodic measure $\tilde{\mu}$ on $\mathcal{R}_1$ with pressure growth rate $\lim_{L\to\infty} P_D(0, L)/L = 1/k_{\tilde\mu}$ ($k_{\tilde\mu} \in [\kappa_-, \kappa_+]$), for $\tilde\mu$-a.e. $D$:
   $$
   \lim_{L\to\infty} \frac{1}{L}\int_0^L a_D(e^x)^2\,dx \;\ge\; \frac{2 k_{\tilde\mu}}{1 + k_{\tilde\mu}}, \qquad \lim_{L\to\infty} \frac{1}{L}\int_0^L r_D^{\mathrm{ent}}(e^x)\,dx \;\ge\; \frac{1}{2(1 - k_{\tilde\mu})}, \tag{2.5}
   $$
   with equality in either inequality if and only if $p_B(\lambda) \equiv \lambda^{1/k_{\tilde\mu}}$ for every $B \in \mathrm{supp}(\tilde{\mu})$.
3. **(Exact Scale-Free Tier I $\leftrightarrow$ Tier II Inversions.)** There exist uniform constants $0 < c_i \le C_i < \infty$ ($i = 1, \dots, 6$) over $\mathcal{R}$ such that for **every** $D \in \mathcal{R}$, every $\lambda > 0$, and every $h > 0$:
   $$
   \lambda^3\, Q_D\!\left(\frac{p_D(\lambda)}{\lambda^2}\right) \in [c_1, C_1] \quad \Longleftrightarrow \quad p_D(\lambda) \asymp \lambda^2\, Q_D^{-1}(\lambda^{-3}), \tag{2.6}
   $$
   $$
   \frac{h\, m_D^{\mathrm{shell}}(h)}{H_D(h, 0)^{4/3}} \in [c_2, C_2], \qquad \frac{Q_D\!\big(H_D(h, 0)^{2/3}/h\big)}{H_D(h, 0)} \in [c_3, C_3], \qquad \frac{V_D'(h)}{H_D(h, 0)} \in [c_4, C_4], \tag{2.7}
   $$
   $$
   \lambda^3 H_D\!\left(\frac{1}{p_D(\lambda)}, 0\right) \in [c_5, C_5], \qquad \frac{\lambda^4}{p_D(\lambda)}\, m_D^{\mathrm{shell}}\!\left(\frac{1}{p_D(\lambda)}\right) \in [c_6, C_6]. \tag{2.8}
   $$
   In particular, in `strongtail.tex`/`ordinary.tex`, the contact threshold $L_b(a) = \frac{4\pi}{a^3 Q_D(2b)}$ obeys $L_{p_D(a)/(2a^2)}(a) \asymp 1$ uniformly over all $D \in \mathcal{R}$ and $a > 0$.
4. **(Complete Monotonicity of $A_D$ and $Q_D$.)** For every $D \in \mathcal{R}$, both $s \mapsto A_D(s)$ and $s \mapsto Q_D(s) = \int_s^\infty A_D(u)\,du$ are **completely monotone** on $(0, \infty)$ (hence $\log A_D$ and $\log Q_D$ are convex). Consequently, the local interior-noise exponent $\theta_D(s) := -s Q_D'(s)/Q_D(s) = s A_D(s)/Q_D(s)$ satisfies
   $$
   s \theta_D'(s) \;\le\; \theta_D(s) \qquad \forall s > 0 \qquad \big(\text{i.e., } s \mapsto A_D(s)/Q_D(s) \text{ is non-increasing}\big). \tag{2.9}
   $$

### Proof of Theorem 1

**(1)** Identity (2.2) is immediate from comparing `disks.tex` Eq. (118) with `turns.tex` Eq. (64) and (2.1). For (2.3), fix $b = e^x$ and let $h(z) := p_D(z)/z$. By `quantiles.tex` Thm C and strict convexity of $p_D$, $h$ is strictly increasing and strictly convex on $(0, \infty)$. In `disks.tex`, $\lambda_{\mathrm{disk}} > b$ solves $h(\lambda_{\mathrm{disk}}) = p_D'(b)$ with $\gamma_D(x) = b/\lambda_{\mathrm{disk}} > 1/2$. In `storms.tex` Eq. (291), $\lambda_{\mathrm{storm}} \in (b, 2b)$ solves
$$
h(\lambda_{\mathrm{storm}}) = p_D'(b) - \frac{1}{2} c_b^2, \qquad c_b^2 = \frac{2(\lambda_{\mathrm{storm}} - b)}{\lambda_{\mathrm{storm}} b}\big(p_D(\lambda_{\mathrm{storm}}) - p_D(b) - p_D(\lambda_{\mathrm{storm}} - b)\big) > 0,
$$
where strict positivity follows from $p_D(0) = 0$ and $p_D'' > 0$. Hence $h(\lambda_{\mathrm{storm}}) < p_D'(b) = h(\lambda_{\mathrm{disk}})$, giving $\lambda_{\mathrm{storm}} < \lambda_{\mathrm{disk}}$ and $\gamma_D(x) = b/\lambda_{\mathrm{disk}} < b/\lambda_{\mathrm{storm}} = \beta_D(x) < 1$. Comparing `disks.tex` Eq. (707) and `storms.tex` Eq. (341) confirms $A_D(x) \equiv I_D(x) = e^x p_D'(e^x) - p_D(e^x)$.

For (2.4), `quantiles.tex` Thm C Eq. (156)–(157) gives $r_D(x) > 2$ and $a^2 p_D''(a) \ge 2(a p_D'(a) - p_D(a))$ pointwise (since $p_D$ is real analytic on $(0, \infty)$). Dividing by $a p_D'(a) > 0$ yields $s_D(x) \ge 2(1 - 1/r_D(x)) > 1$, whence
$$
a_D(e^x)^2 = \frac{2}{2 + s_D(x)} \le \frac{2}{2 + 2(1 - 1/r_D(x))} = \frac{r_D(x)}{2 r_D(x) - 1} < \frac{2}{3},
$$
because $r \mapsto r/(2r - 1)$ is strictly decreasing on $(1/2, \infty)$. Substituting $r_D^{\mathrm{ent}} = \frac{r_D}{2(r_D - 1)} \iff r_D = \frac{2 r_D^{\mathrm{ent}}}{2 r_D^{\mathrm{ent}} - 1}$ (`entropy.tex` Eq. (155)) yields $\frac{r_D}{2 r_D - 1} = \frac{2 r_D^{\mathrm{ent}}}{2 r_D^{\mathrm{ent}} + 1}$.

**(2)** Direct substitution in (1.1) verifies $p_{S_x D}(\lambda) = p_D(\lambda e^x)/p_D(e^x)$ (hence $p_{S_x D}(1) = 1$) and $S_y \circ S_x = S_{x+y}$. Let $y_D(x) := \frac{2}{a_D(e^x)^2} - 1 = 1 + s_D(x) = y_{S_x D}(0)$. By compactness of $\mathcal{R}_1$ and $s_D > 1$, $y_B(0)$ is continuous and ranges in a compact subinterval $[y_{\min}, y_{\max}] \subset (2, \infty)$. On this interval $\phi(y) := \frac{2}{y+1}$ satisfies $\phi''(y) = \frac{4}{(y+1)^3} \ge c_0 > 0$. By `turns.tex` Eq. (162) and Birkhoff's ergodic theorem for $(\mathcal{R}_1, S, \tilde\mu)$, for $\tilde\mu$-a.e. $D$:
$$
\lim_{L\to\infty} \frac{1}{L}\int_0^L y_D(x)\,dx = \frac{1}{k_{\tilde\mu}}, \qquad \lim_{L\to\infty} \frac{1}{L}\int_0^L a_D(e^x)^2\,dx - \frac{2 k_{\tilde\mu}}{1 + k_{\tilde\mu}} \ge \frac{c_0}{2}\int_{\mathcal{R}_1}\!\big(y_B(0) - 1/k_{\tilde\mu}\big)^2\,d\tilde{\mu}(B).
$$
Equality forces $y_B(0) = 1/k_{\tilde\mu}$ on $\mathrm{supp}(\tilde\mu)$, hence by $S$-invariance $\frac{d}{dx}\log(e^x p_B'(e^x)) \equiv 1/k_{\tilde\mu}$ for all $x \in \mathbb{R}$, so $p_B(\lambda) = \lambda^{1/k_{\tilde\mu}}$ (using $p_B(0) = 0$ and $p_B(1) = 1$). The proof for $r_D^{\mathrm{ent}}(e^x) = \frac{1}{2} + \frac{1}{2(r_D(x)-1)}$ is identical, using strict convexity of $r \mapsto \frac{1}{2(r-1)}$ and $\frac{1}{L}\int_0^L r_D(x)\,dx = P_D(0, L)/L \to 1/k_{\tilde\mu}$.

**(3)** Given $D \in \mathcal{R}$ and $\lambda > 0$, choose $h > 0$ with $q_D(h) = 1/\lambda$ (possible by continuity and uniform power bounds on $q_D$). In $D^{[h]}$ units, $p_D(\lambda) = h^{-1} p_{D^{[h]}}(1) \in [c_p h^{-1}, C_p h^{-1}]$ by compactness of $\mathcal{R}$. With $s(h) := q_D(h)^2/h = \lambda^{-2} h^{-1}$, we have $p_D(\lambda)/\lambda^2 \in [c_p s(h), C_p s(h)]$. Since $0 < c \le -u Q_D'(u)/Q_D(u) \le C$ uniformly (`crossing.tex` Eq. (91)), $Q_D(c' u) \asymp Q_D(u)$ uniformly for $c' \in [c_p, C_p]$. By `interior.tex` Eq. (96), $Q_D(s(h)) = q_D(h)^3 Q_{D^{[h]}}(1) \asymp \lambda^{-3}$, proving $\lambda^3 Q_D(p_D(\lambda)/\lambda^2) \in [c_1, C_1]$; inverting the strictly decreasing bijection $Q_D$ (again using uniform power bounds on $Q_D$) gives $p_D(\lambda) \asymp \lambda^2 Q_D^{-1}(\lambda^{-3})$. Similarly, `rates.tex` Eq. (111), `shells.tex` Eq. (97), and `varianceclock.tex` Eq. (94) give $H_D(h, 0) = q_D(h)^3 H_{D^{[h]}}(1, 0)$, $m_D^{\mathrm{shell}}(h) = (q_D(h)^4/h)\, m_{D^{[h]}}(1)$, and $V_D'(h) = q_D(h)^3 a(D^{[h]})$, where $H_B(1,0), m_B^{\mathrm{shell}}(1), a(B)$ are continuous and bounded above and away from zero on $\mathcal{R}$. Eliminating $q_D(h)$ yields (2.7), and evaluating at $h' = 1/p_D(\lambda) \in [C_p^{-1} h, c_p^{-1} h]$ (so $q_D(h') \asymp q_D(h) = \lambda^{-1}$) yields (2.8).

**(4)** Fix $D \in \mathcal{R}$ and finite $T > 0$, and let $X_z$ denote the axial geodesic from $(-T, z)$ to $(T, z)$ in field $F$. For $\epsilon \in (0, 1]$, define the nonnegative observable
$$
g_{\epsilon, T}(F) := \int_{\mathbb{R}^2} \mathbf{1}_{\{X_z(0) \in B_\epsilon(0)\}}\,dz.
$$
By spatial translation invariance of the coupled pair $(F, G) \sim P_s = e^{-s M}$ (setting $z = z_2 - z_1$, $u = -z_1$):
$$
\frac{1}{\pi\epsilon^2} \langle g_{\epsilon, T},\, e^{-s M} g_{\epsilon, T} \rangle = \int_{\mathbb{R}^2} \mathbb{E}_{P_s}\!\left[\frac{\mathrm{Area}\big(B_\epsilon(X_0(0)) \cap B_\epsilon(X'_z(0))\big)}{\pi \epsilon^2}\right] dz.
$$
At $s = 0$, the integrand is bounded by $\mathbf{1}_{\{|X_0(0) - X_z(0)| \le 2\epsilon\}}$, which has finite integral over $z \in \mathbb{R}^2$ by stretched-exponential confinement of $X_0(0)$ and $X_z(0) - z$; hence $g_{\epsilon, T} \in L^2$. For every $s > 0$ and $\epsilon \in (0, 1]$, the integrand is dominated by $\mathbb{P}_{P_s}(|X_0(0) - X'_z(0)| \le 2) \in L^1(\mathbb{R}^2)$ and decreases pointwise to $\mathbf{1}_{\{X_0(0) = X'_z(0)\}}$ as $\epsilon \downarrow 0$. Dominated convergence gives
$$
A_{D, T}(s) := \int_{\mathbb{R}^2} \mathbb{P}_{P_s}\big(X_0(0) = X'_z(0)\big)\,dz = \lim_{\epsilon \downarrow 0} \frac{1}{\pi\epsilon^2} \langle g_{\epsilon, T},\, e^{-s M} g_{\epsilon, T} \rangle.
$$
Because $M \ge 0$ is self-adjoint (`content.tex` Thm 1(4)), each $\frac{1}{\pi\epsilon^2} \langle g_{\epsilon, T}, e^{-s M} g_{\epsilon, T} \rangle$ is completely monotone on $(0, \infty)$. Pointwise limits preserve complete monotonicity (Bernstein's theorem), so $A_D(s) = \lim_{T\to\infty} A_{D, T}(s)$ and $Q_D(s) = \int_s^\infty A_D(u)\,du$ are completely monotone on $(0, \infty)$. By Hölder's inequality on the representing measure $\nu_D$ ($Q_D(s) = \int_0^\infty e^{-sm}\,d\nu_D(m)$), $\log Q_D$ is convex, i.e., $\frac{d}{ds}(-Q_D'(s)/Q_D(s)) \le 0$, which is $\frac{d}{ds}(\theta_D(s)/s) \le 0 \iff s \theta_D'(s) \le \theta_D(s)$. $\square$

---

## §3. Theorem 2: Exact 2-Site Mellin Inversion and $1$-Wasserstein Continuity of `switchcost.tex`

Work on the pressure-1 slice $\mathcal{R}_1 = \{p_D(1) = 1\}$. Recall from `switchcost.tex` §1–2 that $R_D(f) = \mathbb{E}[\sup_x e^{-f(x) - H_D(x)}]$ with $H_D(0) = 0$ and $\mathbb{E}[e^{-H_D(x)}] = 1$ for all $x \in \mathbb{R}^2$ (`sides.tex` Eq. (61)). For $x \in \mathbb{R}^2 \setminus \{0\}$ and $s > 0$, let $f_{x, s}$ be the **2-site price list** offering cost $0$ at $x$, cost $-\log s$ at $0$, and $+\infty$ elsewhere. Define the restricted 2-site switching slope:
$$
\gamma_{2\text{-site}}(A, B) := \frac{1}{2}\log\frac{\sup_{x \ne 0,\, s > 0} R_B(f_{x, s})/R_A(f_{x, s})}{\inf_{x \ne 0,\, s > 0} R_B(f_{x, s})/R_A(f_{x, s})} \;\le\; \gamma(A, B). \tag{3.1}
$$
Also let $\overline{\Pi}_D := \Pi_{D, 1}/\Pi_{D, 1}(1)$ be the normalized incoming profile probability law on the quotient metric space $(\mathcal{W}, d_{\mathsf{H}})$ of normalized weights $[w]$ ($\mathsf{H}(w) = \sum_{i \in \mathbb{Z}^2} \sup_{C_i} w = 1$) modulo $\mathbb{Z}^2$-translations, with $d_{\mathsf{H}}([w_1], [w_2]) := \inf_{k \in \mathbb{Z}^2} \mathsf{H}(|w_1(\cdot + k) - w_2|)$, and let $W_1(\overline{\Pi}_A, \overline{\Pi}_B)$ be its $1$-Wasserstein distance.

### Theorem 2 (Mellin Recovery, Quantitative Lower Bound, and Joint Continuity of $\gamma(A, B)$)

1. **(Exact 2-Site Mellin Identities.)** For every $D \in \mathcal{R}_1$, every $x \in \mathbb{R}^2$, every $b \in (0, 1)$, and every $\eta > 0$:
   $$
   \mathbb{E}\big[e^{-b H_D(x)}\big] = b(1-b)\int_0^\infty s^{b-2}\big(1 + s - R_D(f_{x, s})\big)\,ds, \tag{3.2}
   $$
   $$
   \mathbb{E}\big[e^{\eta H_D(x)}\big] = \mathbb{E}\big[e^{-(1+\eta) H_D(x)}\big] = \eta(\eta+1)\int_0^\infty s^{\eta-1}\big(R_D(f_{x, s}) - s\big)\,ds. \tag{3.3}
   $$
2. **(2-Site Recovery of All Tier I Invariants & Quantitative Lower Bound.)**
   - $\gamma_{2\text{-site}}(A, B) = 0 \implies R_A(f_{x, s}) \equiv R_B(f_{x, s}) \implies G_A \equiv G_B$ on $\mathbb{R} \implies p_A \equiv p_B$ on $(0, \infty)$, recovering all of $\gamma_D, m_D, \beta_D, a_D, k_D$ directly from 2-site lists without multi-site lists or `terminalsites.tex`.
   - Quantitatively, for any $A, B \in \mathcal{R}_1$ with $\gamma_{2\text{-site}}(A, B) \le \frac{1}{2}$, every $R > 0$, and every $b \in (0, 1)$:
     $$
     \big|\mathbb{E}[e^{-b H_B(R e_1)}] - \mathbb{E}[e^{-b H_A(R e_1)}]\big| \;\le\; 10\, \gamma_{2\text{-site}}(A, B)^{\min(b, 1-b)}, \tag{3.4}
     $$
     whence for each $b \in (0, 1)$ (assuming the uniform prefactor bounds in `sides.tex` Eq. (91) over $\mathcal{R}_1$):
     $$
     \big|G_B(-b) - G_A(-b)\big| \;\le\; \frac{C_b}{\log\big(2 + 1/\gamma_{2\text{-site}}(A, B)\big)}. \tag{3.5}
     $$
     In particular, setting $b = \frac{1}{2}$ (so $G_D(-1/2) = -\sqrt{(1 - 2 p_D(1/2))/2}$) and averaging along the rescaled log-tilt orbits $A_k = S_{k\log 2} A$, $B_k = S_{k\log 2} B$ for typical extremal laws $A \sim \mu_+$, $B \sim \mu_-$ yields
     $$
     \left|\frac{1}{\kappa_-} - \frac{1}{\kappa_+}\right| \;\le\; C \liminf_{N\to\infty} \frac{1}{N} \sum_{k=1}^N \frac{1}{\log\big(2 + 1/\gamma_{2\text{-site}}(A_k, B_k)\big)}. \tag{3.6}
     $$
   - Furthermore, evaluating $R_D(\mathbf{0}_{B_R})$ as $R \to \infty$ gives the explicit macroscopic lower bound $\gamma(A, B) \ge \frac{1}{2}\big|\log(A_{\mathrm{eff}}(A)/A_{\mathrm{eff}}(B))\big|$, where $A_{\mathrm{eff}}(D) := \frac{\int (\int_{\mathbb{R}^2} e^{-f(z)}\,dz)\,d\Pi_{D,1}(f)}{\int e^{-\min f}\,d\Pi_{D,1}(f)}$.
3. **(Sharp $1$-Wasserstein Upper Bound and Joint Continuity of $\gamma$.)** There is a uniform constant $C_{\mathcal{R}} < \infty$ such that for **every** $A, B \in \mathcal{R}_1$:
   $$
   0 \;\le\; \gamma(A, B) \;\le\; C_{\mathcal{R}}\, W_1\big(\overline{\Pi}_A,\; \overline{\Pi}_B\big). \tag{3.7}
   $$
   Moreover, $\gamma$ is a pseudometric ($\gamma(A, C) \le \gamma(A, B) + \gamma(B, C)$) and is **jointly continuous** on $\mathcal{R}_1 \times \mathcal{R}_1$. In particular, whenever $B_j \to A$ in $\mathcal{R}_1$, we have $\gamma(A, B_j) \to 0$ even if $k_{B_j} \ne k_A$ and $d_{\mathrm{TV}}(\mathrm{Law}(H_A), \mathrm{Law}(H_{B_j})) = 1$ for every $j$.

### Proof of Theorem 2

**(1)** Let $X := e^{-H_D(x)} > 0$; by `sides.tex` Eq. (61), $\mathbb{E}[X] = 1$, and $R_D(f_{x, s}) = \mathbb{E}[\max(s, X)]$. For any $x_0 > 0$ and $b \in (0, 1)$, direct integration gives $b(1-b)\int_0^\infty s^{b-2} \min(x_0, s)\,ds = x_0^b$, and for $\eta > 0$, $\eta(\eta+1)\int_0^\infty s^{\eta-1}(x_0 - s)_+\,ds = x_0^{1+\eta}$. Applying Tonelli's theorem together with $\mathbb{E}[\min(X, s)] = 1 + s - R_D(f_{x, s})$, $\mathbb{E}[(X - s)_+] = R_D(f_{x, s}) - s$, and the symmetry $\mathbb{E}[e^{-(1+\eta)H_D(x)}] = \mathbb{E}[e^{\eta H_D(-x)}] = \mathbb{E}[e^{\eta H_D(x)}]$ (`sides.tex` Eq. (61) & reflection invariance) proves (3.2)–(3.3).

**(2)** Since $s \le R_D(f_{x, s}) \le s + 1$, we have $\lim_{s \to \infty} R_B(f_{x, s})/R_A(f_{x, s}) = 1$, so $1$ lies inside the closure of the 2-site ratios. Hence $\gamma := \gamma_{2\text{-site}}(A, B)$ satisfies $e^{-2\gamma} \le R_B(f_{x, s})/R_A(f_{x, s}) \le e^{2\gamma}$ for all $x \ne 0, s > 0$. If $\gamma = 0$, then $R_A(f_{x, s}) = R_B(f_{x, s})$ everywhere; taking $\lim_{R\to\infty} R^{-1}\log(\cdot)$ in (3.2)–(3.3) gives $G_A \equiv G_B$ on $\mathbb{R}$, and differentiating `sides.tex` Eq. (82) ($\frac{d}{d\eta}\frac{G_D(\eta)}{1+\eta} = \frac{\sqrt{2 p_D'(1+\eta)}}{1+\eta}$) recovers $p_D'$ on $[1, \infty)$, hence $p_D$ everywhere by analyticity and $p_D(0) = 0$.

For $\gamma \le 1/2$, we have simultaneously $|R_B(f_{x, s}) - R_A(f_{x, s})| \le (e^{2\gamma} - 1) R_A(f_{x, s}) \le 4\gamma(1 + s)$ and $|R_B(f_{x, s}) - R_A(f_{x, s})| = |\mathbb{E}[\min(X_A, s)] - \mathbb{E}[\min(X_B, s)]| \le \min(1, s)$. Splitting the integral in (3.2) into $(0, \gamma)$, $(\gamma, \gamma^{-1})$, and $(\gamma^{-1}, \infty)$ gives:
$$
\big|\mathbb{E}[e^{-b H_B(R e_1)}] - \mathbb{E}[e^{-b H_A(R e_1)}]\big| \le b(1-b)\!\left[\frac{\gamma^b}{b} + 4\gamma\!\left(\frac{\gamma^{b-1}}{1-b} + \frac{\gamma^{-b}}{b}\right) + \frac{\gamma^{1-b}}{1-b}\right] \le 10\,\gamma^{\min(b, 1-b)},
$$
proving (3.4). Writing $m_D := -G_D(-b) \in [m_{\min}, m_{\max}] \subset (0, \infty)$ with $m_A \le m_B$ without loss of generality, and using the uniform `sides.tex` Eq. (91) bounds $c_1 R^{-1/2} e^{-m_D R} \le \mathbb{E}[e^{-b H_D(R e_1)}] \le C_1 R^{-1/2} e^{-m_D R}$ ($R \ge 1$), set $R := \frac{\min(b, 1-b)}{2 m_{\max}} \log(1/\gamma)$ for small $\gamma$. Then $10 \gamma^{\min(b, 1-b)} / (c_1 R^{-1/2} e^{-m_A R}) \le \frac{1}{2}$, so $\frac{C_1}{c_1} e^{-(m_B - m_A)R} \ge \frac{1}{2}$, yielding $m_B - m_A \le \frac{2 m_{\max}\log(2 C_1/c_1)}{\min(b, 1-b)\log(1/\gamma)}$, which proves (3.5). At $b = 1/2$, $p_{S_x D}(1/2) = e^{-P_D(x - \log 2, x)}$ lies in a compact subset of $(0, 1/8)$ (since $p_D(\lambda)/\lambda^2$ increases and $p_D$ grows at rate $> 2$), so $|P_B(x - \log 2, x) - P_A(x - \log 2, x)| \asymp |G_{S_x B}(-1/2) - G_{S_x A}(-1/2)|$; summing over $x = k\log 2$ gives (3.6). For $R_D(\mathbf{0}_{B_R})$, Fubini gives $R_D(\mathbf{0}_{B_R}) = N_D^{-1}\int (\int_{\mathbb{R}^2} \sup_{y \in B_R(z)} e^{-f(y)}\,dz)\,d\Pi_{D,1}(f) \sim \pi R^2 / A_{\mathrm{eff}}(D)$ as $R \to \infty$, giving $\gamma(A, B) \ge \frac{1}{2}|\log(A_{\mathrm{eff}}(A)/A_{\mathrm{eff}}(B))|$.

**(3)** For any weight $u = e^{-f} \ge 0$ with $\mathsf{H}(u) = 1$ and any normalized profile $w \in \mathcal{W}$ ($\mathsf{H}(w) = 1$), `harmonic.tex` Eq. (172) gives $R_D(u) = \overline{\Phi}_D(u) / \overline{N}_D$, where $\overline{\Phi}_D(u) := \int \Phi(u, [w])\,d\overline{\Pi}_D([w])$, $\overline{N}_D := \int \Phi(\delta_0, [w])\,d\overline{\Pi}_D([w])$, and
$$
\Phi(u, [w]) := \int_{\mathbb{R}^2} \sup_{y \in \mathbb{R}^2} u(y - z) w(y)\,dz
$$
is manifestly invariant under all spatial translations of $w$. For any $w_1, w_2 \in \mathcal{W}$ and any $k \in \mathbb{Z}^2$, writing $C_j = j + [-1/2, 1/2]^2$:
$$
|\Phi(u, w_1) - \Phi(u, w_2)| = |\Phi(u, w_1(\cdot + k)) - \Phi(u, w_2)| \le \sum_{j \in \mathbb{Z}^2} \left(\sup_{y \in C_j} |w_1(y + k) - w_2(y)|\right) \int_{\mathbb{R}^2} \sup_{y \in C_j} u(y - z)\,dz.
$$
Tiling $z \in \mathbb{R}^2$ into unit cells $C_m$, whenever $y \in C_j$ and $z \in C_m$ we have $y - z \in (j - m) + [-1, 1]^2 \subset \bigcup_{\|a\|_\infty \le 1} C_{j - m + a}$ ($9$ cells). Hence
$$
\int_{\mathbb{R}^2} \sup_{y \in C_j} u(y - z)\,dz \le \sum_{m \in \mathbb{Z}^2} \sum_{\|a\|_\infty \le 1} \sup_{C_{j - m + a}} u = 9\,\mathsf{H}(u) = 9.
$$
Taking the infimum over $k \in \mathbb{Z}^2$ shows that $[w] \mapsto \Phi(u, [w])$ is **uniformly $9$-Lipschitz** in $d_{\mathsf{H}}$ (and bounded by $9$) **independently of $u$**; likewise $\Phi(\delta_0, [w]) = \int w$ is $1$-Lipschitz in $d_{\mathsf{H}}$. By Kantorovich–Rubinstein duality, $|\overline{\Phi}_B(u) - \overline{\Phi}_A(u)| \le 9\, W_1(\overline{\Pi}_A, \overline{\Pi}_B)$ and $|\overline{N}_B - \overline{N}_A| \le W_1(\overline{\Pi}_A, \overline{\Pi}_B)$. Since $0 < c_0 \le R_D(u) \le C_0$ and $0 < c_1 \le \overline{N}_D \le C_1$ uniformly on $\mathcal{R}_1 \times \{\mathsf{H}(u) = 1\}$, we obtain $\sup_{\mathsf{H}(u) = 1} |R_B(u)/R_A(u) - 1| \le \frac{9(1+c_1)}{c_0 c_1^2} W_1(\overline{\Pi}_A, \overline{\Pi}_B)$, yielding (3.7). The submultiplicativity $r_+(A, C) \le r_+(A, B) r_+(B, C)$ and $r_-(A, C) \ge r_-(A, B) r_-(B, C)$ gives $\gamma(A, C) \le \gamma(A, B) + \gamma(B, C)$. By `sensitivity.tex` lines 186–203, $D \mapsto \overline{\Pi}_D$ is weakly continuous on $(\mathcal{W}, d_{\mathsf{H}})$ with $\mathrm{diam}(\mathcal{W}, d_{\mathsf{H}}) \le 2$ and uniform tightness on the separable subspace of continuous exponentially decaying weights; hence $B_j \to A \implies W_1(\overline{\Pi}_{B_j}, \overline{\Pi}_A) \to 0 \implies \gamma(A, B_j) \to 0$, proving joint continuity on $\mathcal{R}_1 \times \mathcal{R}_1$. $\square$

---

## §4. Theorem 3: Explicit Diagnostic Audit of `Osc-Pareto` and `Osc-Riesz`

Earlier counterexamples (`Track 292` §6, `Track 299` Thm 4) constructed two explicit continuum $2+1$D directed models with compact internally chain-transitive $\mathcal{R}$ and $0 < \kappa_- < \kappa_+ < 1/3$:
- **`Osc-Pareto`($\alpha_1, \alpha_2$) / `Adiabatic-Pareto`:** Space-time Poisson point process of negative micro-shortcuts of depth $-M$ on $\mathbb{R} \times \mathbb{R}^2$ with intensity $M^{-1-\alpha(\log M)} dM\,dt\,dx$, $\alpha \in [7.5, 8.5]$, $\kappa(\alpha) = \frac{2}{\alpha - 1} \in [0.267, 0.308] \subset (0, 1/3)$ (drops ONLY `(A6)`).
- **`Osc-Riesz`($\gamma_1, \gamma_2$) / `Adiabatic-Riesz`:** White-in-time stationary isotropic Gaussian field $\eta(t, x)$ on $\mathbb{R} \times \mathbb{R}^2$ with completely monotone spatial covariance $C(r) = \int_1^\infty e^{-r^2/(2s)} s^{-\gamma(\log s)/2}\frac{ds}{s} \sim c r^{-\gamma}$, $\gamma \in [0.65, 0.80]$, $\kappa(\gamma) = \frac{2-\gamma}{4+\gamma} \in [0.250, 0.290] \subset (0, 1/3)$ (drops ONLY `(A3)`).

While both models defeat all coalescing-tree, Busemann, two-future collision, and thin-layer variance tests (`Track 292`), **the six December 24 invariants reject BOTH models at the single-law level — for sharp, structurally revealing reasons**:

### Theorem 3 (Diagnostic Separation of `Osc-Pareto` and `Osc-Riesz`)

1. **`Osc-Pareto` / `Adiabatic-Pareto` is killed by ALL SIX December 24 invariants:**
   - *(Tier I, Tier III, and #4 `strongtail`):* Power-law negative tails $\mathbb{P}(D_{0,t}(0,0) < -M) \asymp t W_t^2 M^{-\alpha}$ force $p_D(\lambda) \equiv +\infty$ for every $\lambda > 0$, immediately invalidating `disks.tex`, `storms.tex`, `turns.tex`, `strongtail.tex`, and `switchcost.tex`.
   - *(Untitled time-mass spectrum `content.tex` behind #4):* Resampling a uniform $h$-cell hits a macroscopic depth-$\Theta(1)$ winning shortcut of $Z_1$ with probability $\asymp h$, causing `content.tex` Eq. (161) to diverge for every $p > 1/\kappa$:
     $$
     \frac{1}{1/h}\sum_{i=1}^{1/h} \mathbb{E}\big[|\Delta_i Z_1 / q(h)|^p\big] \;\gtrsim\; h\, q(h)^{-p} \;\asymp\; h^{1 - p\kappa} \;\longrightarrow\; +\infty \qquad (h \downarrow 0). \tag{4.1}
     $$
     Equivalently, the Poisson jump times give atomic classical spectral mass rather than a diffuse measure $\mathfrak{m}_D$.
   - *(New tilt-free blow-up of #5 `rates.tex`/`shells.tex`):* Even though `Osc-Pareto` has $6+$ finite moments and uses no exponential tilts, the fixed-slab integrated covariance $C_T(1, 0)$ of `rates.tex` Eq. (79) **diverges as $T \to \infty$**:
     $$
     C_T(1, 0) \;=\; \frac{1}{T}\int_{\mathbb{R}} \int_{\mathbb{R}^2} \mathrm{Cov}\big(\mathbb{E}[Z^{0,0} \mid \mathcal{F}_{[a-1, a]}],\; \mathbb{E}[Z^{z, 0} \mid \mathcal{F}_{[a-1, a]}]\big)\,dz\,da \;\gtrsim\; q_T^3 \;\sim\; T^{3\kappa} \;\longrightarrow\; +\infty. \tag{4.2}
     $$
2. **`Osc-Riesz` / `Adiabatic-Riesz` survives the Tier I $p_D$-algebra (#1–#3) but is killed by Tier II (#4 and #5):**
   - *(Exact continuum pressure & Tier I survival):* Because `Osc-Riesz` is a Gaussian field and $-T_t$ is convex in $\eta$, `quantiles.tex` Theorems A–C hold unconditionally by Ehrhard's inequality. Moreover, on `Riesz-Drift`($\gamma$) ($0 < \gamma < 2$), the tube-confinement variational balance between confinement drift loss $\sim \lambda \tilde{w}^{-(2+2\gamma)/3}$ and coherent Gaussian variance $\sim \frac{1}{2}\lambda^2 \tilde{w}^{-\gamma}$ is maximized at $\tilde{w}_* \asymp \lambda^{-3/(2-\gamma)}$ (since $\frac{2+2\gamma}{3} - \gamma = \frac{2-\gamma}{3} > 0$), giving a finite, analytic, strictly convex continuum pressure
     $$
     p_D(\lambda) \;\asymp\; \lambda^{\frac{4+\gamma}{2-\gamma}} \;=\; \lambda^{1/\kappa(\gamma)} \;<\; \infty \qquad (\lambda > 0). \tag{4.3}
     $$
     Consequently, all pure-$p_D$ formulas ($\gamma_D, m_D, \beta_D, a_D, r_D^{\mathrm{ent}}, \beta_D^{\mathrm{pers}}$) and every Tier I relation in Theorem 1(1)–(2) hold identically on `Adiabatic-Riesz`. *(By contrast, the disjoint-occurrence profile step of `sides.tex` fails for $\gamma \le 1$ because two rays separating linearly have integrated spatial covariance $\int_0^\infty (R + cs)^{-\gamma}\,ds = \infty$, and `harmonic.tex` `wells` relies on `(A3)`.)*
   - *(Killed by #4 `content`/`interior`/`strongtail`):* By `Track 299` Thm 1, the 1st Wiener chaos (linear noise) carries $\Theta(1)$ of $\mathbb{E}[(Z_T - \mathbb{E} Z_T)^2]$, creating singleton spectral atoms and violating the diffuse black-noise measure $\mathfrak{m}_D$ of `content.tex` and pure power-law $Q_D(s)$ of `interior.tex`.
   - *(Killed by #5 `rates.tex`/`shells.tex` and `varianceclock.tex` at finite $T$):* The 1st Wiener chaos alone forces
     $$
     K_T([a-t, a], 0) \;\ge\; c t \int_{\mathbb{R}^2} (W_T + |z|)^{-\gamma}\,dz \;=\; +\infty \qquad \forall \gamma \le 2,\; \forall t > 0,\; \forall T > 0. \tag{4.4}
     $$

### Proof of Theorem 3

For (4.2) on `Pareto`($\alpha$) (where $q_T = T^{2/(\alpha-1)}$, $W_T^2 = T q_T$, so $T^2 q_T^{1-\alpha} = 1$), fix $I = [a-1, a] \subset [T/4, 3T/4]$ and let $E_M$ be the event that the Poisson process has a shortcut $(s_*, x_*, M_*)$ with $s_* \in I$, $|x_*| \le W_T/2$, and $M_* \in [20 q_T, 40 q_T]$. The expected count of such shortcuts is $\lambda_T \asymp 1 \cdot W_T^2 \cdot q_T^{-\alpha} = T q_T^{1-\alpha} = T^{-1}$, so $\mathbb{P}(E_M) \asymp T^{-1}$. Conditioned on $E_M$, any trip $Z^{z, 0}$ with $|z - x_*| \le W_T/2$ can detour through $(s_*, x_*)$ at extra kinetic cost $\frac{|x_* - z|^2}{2 s_*} + \frac{|x_* - z|^2}{2(T - s_*)} \le \frac{4 W_T^2}{T} = 4 q_T$ while saving $M_* \ge 20 q_T$; hence $\mathbb{E}[Z^{z, 0} - \mu_T \mid \mathcal{F}_I] \le -10 q_T$ simultaneously for $z = 0$ and for every $z \in B_{W_T/2}(x_*)$ (area $\frac{\pi}{4} W_T^2$). By positive association (FKG for the Poisson process),
$$
K_T(I, 0) \;\ge\; \mathbb{P}(E_M) \cdot \mathrm{Area}(B_{W_T/2}) \cdot (10 q_T)^2 \;\gtrsim\; \frac{1}{T} \cdot (T q_T) \cdot q_T^2 \;=\; q_T^3 \;\sim\; T^{3\kappa}.
$$
Averaging over $a \in [T/4, 3T/4]$ proves (4.2).

For (4.3) on `Riesz-Drift`($\gamma$), confine paths of duration $L$ to a spatial tube of width $w = \tilde{w} L^\xi$ ($\xi = \frac{3}{4+\gamma}$, $\kappa = \frac{2-\gamma}{4+\gamma}$). Confinement raises the mean drift by $\mu_{\mathrm{tube}}(w) - \mu_\infty \asymp q(t_w)/t_w = q(t_w)^2/w^2 \asymp w^{-(2+2\gamma)/3}$ (where $W(t_w) = w$), while Gaussian modes at scale $s \ge w^2$ are coherent across the tube with variance $V_{\ge w^2} = \int_{w^2}^\infty s^{-\gamma/2}\frac{ds}{s} \asymp w^{-\gamma}$ per unit time. Evaluating at $\lambda_L = \lambda L^{-\kappa}$, both terms are exact $O(1)$ in $L$ since $1 - \kappa - \xi\frac{2+2\gamma}{3} = 0$ and $1 - 2\kappa - \gamma\xi = 0$:
$$
\log\mathbb{E}\big[e^{-\lambda_L (T_L - \mu_\infty L)}\big] \;\ge\; \sup_{\tilde{w} > 0}\!\left(-c_1 \lambda \tilde{w}^{-\frac{2+2\gamma}{3}} + \frac{c_2}{2}\lambda^2 \tilde{w}^{-\gamma}\right) \;\asymp\; \lambda^{\frac{4+\gamma}{2-\gamma}} = \lambda^{1/\kappa(\gamma)}.
$$
Exact scaling $D_{0, t}(0,0) \stackrel{d}{=} t^{\kappa(\gamma)} D_{0, 1}(0, 0)$ (and the matching upper bound from Gaussian concentration of $\sup$ over paths at width $\tilde{w}_*$) locks $p_D(\lambda) = c_p(\gamma)\lambda^{1/\kappa(\gamma)}$. Finally, for (4.4), projecting $\mathbb{E}[Z^{z, 0} \mid \mathcal{F}_{[a-t, a]}]$ onto the 1st Wiener chaos gives $Y_{\mathrm{lin}}^z = \int_{a-t}^a \int \rho_T(u, x - z)\eta(u, x)\,dx\,du$, where $\rho_T$ is the geodesic midpoint density (spread over radius $\asymp W_T$). By orthogonality of Wiener chaoses and nonnegativity of the higher-chaos covariances (FKG), $\mathrm{Cov}(\mathbb{E}[Z^{0,0} \mid \mathcal{F}_I], \mathbb{E}[Z^{z, 0} \mid \mathcal{F}_I]) \ge \mathrm{Cov}(Y_{\mathrm{lin}}^0, Y_{\mathrm{lin}}^z) \asymp t (W_T + |z|)^{-\gamma}$, whose integral over $z \in \mathbb{R}^2$ diverges for every $\gamma \le 2$. $\square$

---

## §5. Theorem 4: Unconditional 6-Observable Consistency & Case B Commutation Meta-Obstruction

Theorem 3 shows that `Osc-Pareto` and `Osc-Riesz` are already excluded by the December 24 hypotheses (`(A3)+(A4)+(A6)` + pure black noise). Why, then, can cross-combining all six December 24 invariants **still** never prove $\kappa_- = \kappa_+$? We establish this in two stages: first **unconditionally** at the level of the observable algebra (without assuming any Case B continuum exists as a random metric!), and then on any Case B continuum inside $\mathcal{C}_{\mathrm{axioms}}$.

### Theorem 4A (Unconditional Realizability of the Complete 5-Observable Algebra Across $(0, 1/3)$)

*Define the single-law December 24 observable tuple*
$$
\mathcal{O}(D) := \big(q_D,\; p_D,\; \gamma_D,\; m_D,\; \beta_D,\; a_D,\; r_D^{\mathrm{ent}},\; \beta_D^{\mathrm{pers}},\; G_D,\; A_D^{\mathrm{int}},\; Q_D,\; H_D,\; m_D^{\mathrm{shell}},\; V_D\big).
$$
*For every $\theta \in (0, 1/3)$ (putting $r = 1/\theta > 3$), the explicit analytic exact-scaling tuple $\mathcal{O}_\theta$ given by:*
- $q_\theta(t) = t^\theta$, $W_\theta(t) = t^{(1+\theta)/2}$, $r_\theta(t) = t^{-(1-\theta)/2}$;
- $p_\theta(\lambda) = \lambda^{1/\theta}$, with $\gamma_\theta \equiv \theta^{\theta/(1-\theta)}$, $\beta_\theta \equiv \beta_{1/\theta}$, $a_\theta^2 \equiv \frac{2\theta}{1+\theta}$, $m_\theta \equiv \frac{1}{2}(1 - a_\theta)$, $r_\theta^{\mathrm{ent}} \equiv \frac{1}{2(1-\theta)}$, $\beta_\theta^{\mathrm{pers}} \equiv b(\sqrt{2\theta/(1-\theta)})$, and $G_\theta$ from `sides.tex` Eq. (82)–(84);
- $Q_\theta(s) = s^{-\frac{3\theta}{1-2\theta}}$ and $A_\theta^{\mathrm{int}}(s) = \frac{3\theta}{1-2\theta} s^{-\frac{1+\theta}{1-2\theta}}$;
- $H_\theta(t, v) := 3\theta \int_0^t u^{3\theta - 1} \exp\!\big(-\frac{1}{2} u^{1-\theta} |v|^2\big)\,du$ and $m_\theta^{\mathrm{shell}}(t) := \int_{\mathbb{R}^2} (H_\theta(\lambda t, v) - H_\theta(t, v))\,dv$;
- $V_\theta(t) = t^{1 + 3\theta}$, $V_\theta'(t) = (1 + 3\theta) t^{3\theta}$,

*satisfies **simultaneously and identically** every scaling law, harmonic identity, convexity/Ehrhard inequality (`quantiles.tex`), complete-monotonicity law (Theorem 1(4)), strict positive-definiteness law (`rates.tex` Thm 2), velocity-shell integrability and exact $k=1/4$ identity (`shells.tex` Thm 1 & Cor. 1), contact-threshold condition $L_b \ll b^3$ (`strongtail.tex`), and every cross-identity in Theorem 1(1)–(4).*

*Proof.* Only $H_\theta(t, v)$ requires non-trivial checking (the remaining entries follow by direct substitution and $\theta < 1/3 < 1/2$). Substituting $u = t \tau$ yields $H_\theta(t, v) = t^{3\theta} \phi_\theta(v / r_\theta(t))$ with $\phi_\theta(0) = 1$, matching `rates.tex` Eq. (111). For any $0 \le a < b$, the 2D Fourier transform of $K_\theta(a, b; v) = H_\theta(b, v) - H_\theta(a, v)$ is
$$
\widehat{K}_\theta(a, b; p) = 6\pi\theta \int_a^b u^{4\theta - 2} \exp\!\left(-\frac{|p|^2}{2 u^{1-\theta}}\right) du \;>\; 0 \qquad \forall p \in \mathbb{R}^2,
$$
proving strict positive definiteness with smooth strictly positive Fourier density (`rates.tex` Thm 2) and the lower bound $\widehat{K}_\theta(t, \lambda t; p) \ge e^{-1/2} m_\theta^{\mathrm{shell}}(t)$ for $|r_\theta(t) p| \le 1$ (`shells.tex` Eq. (86)). Setting $p = 0$ gives `shells.tex` Eq. (114) identically with $a_D = 6\pi\theta$:
$$
m_\theta^{\mathrm{shell}}(t) = 6\pi\theta \int_t^{\lambda t} u^{4\theta - 1}\,\frac{du}{u},
$$
and every moment $\int_{\mathbb{R}^2} |v/r_\theta(t)|^\epsilon K_\theta(t, \lambda t; v)\,dv = C_{\theta, \lambda, \epsilon} t^{4\theta - 1} < \infty$ (`shells.tex` Eq. (84)). For $v \ne 0$, letting $t \to \infty$ gives $Q_\theta^{\mathrm{sep}}(0, v) = \frac{3\theta}{1-\theta}\Gamma\!\big(\frac{3\theta}{1-\theta}\big)\big(\frac{|v|^2}{2}\big)^{-\frac{3\theta}{1-\theta}}$, which reproduces all three regimes of `shells.tex` Cor. 1 ($\theta > 1/4$, $\theta < 1/4$, and at $\theta = 1/4$: $\pi(1 - \frac{1}{4}) Q_{1/4}^{\mathrm{sep}}(0, e) = \frac{3\pi}{4}\cdot 2 = \frac{3\pi}{2} = 6\pi(\frac{1}{4}) = a_D$ to the exact constant!). Finally, all dimensionless cross-ratios in (2.6)–(2.8) equal $1$ identically across all $\theta \in (0, 1/3)$:
$$
\lambda^3 Q_\theta\!\left(\frac{p_\theta(\lambda)}{\lambda^2}\right) \equiv 1, \qquad \lambda^3 H_\theta\!\left(\frac{1}{p_\theta(\lambda)}, 0\right) \equiv 1, \qquad \frac{Q_\theta(H_\theta(h, 0)^{2/3}/h)}{H_\theta(h, 0)} \equiv 1. \quad \square
$$

**Immediate Corollary (Unconditional Algebraic-Analytic Obstruction):** *No proof manipulating only the single-law observables $\mathcal{O}(D)$ and $\mathcal{O}(E)$ (and any algebraic, differential, Legendre, convexity, Mellin, complete-monotonicity, or positive-definiteness relations among them) can ever contradict $\kappa_- < \kappa_+$, nor improve either bound on $\kappa_\pm$ inside $(0, 1/3)$.*

### Theorem 4B (Full 6-Invariant Case B Commutation Meta-Obstruction)

*Let $\mathcal{M}_{\mathrm{CaseB}} = \{D_\theta : \theta \in [\kappa_-, \kappa_+]\}$ ($\kappa_- < \kappa_+ < 1/3$) be any continuous 1-parameter Case B continuum of exact-scaling fixed points inside $\mathcal{C}_{\mathrm{axioms}}$ ($\Phi_t|_{\mathcal{M}_{\mathrm{CaseB}}} \equiv \mathrm{id}$, compact and internally chain transitive; cf. `Track 299` Thm 4). Then:*
1. *(Zero non-scaling obstructions):* Every $D_\theta \in \mathcal{M}_{\mathrm{CaseB}}$ realizes the exact-scaling tuple $\mathcal{O}_\theta$ (up to smooth positive constants $c_p(\theta), c_Q(\theta), c_H(\theta)$), so every non-scaling Jensen gap in Theorem 1(2) vanishes identically, and every cross-law comparison inequality (`disks.tex` Thm 2, `storms.tex` Thm 2, `turns.tex`, `strongtail.tex`, `shells.tex`, `rates.tex`) holds consistently with exact positive slack proportional to $1/\kappa_- - 1/\kappa_+$, $\frac{3\kappa_+}{1-2\kappa_+} - \frac{3\kappa_-}{1-2\kappa_-}$, etc.
2. *(Complete collapse of Tier III and continuous pairwise tests near the diagonal):* By Theorem 2(3), even `switchcost.tex`'s global supremum $\gamma(A, B)$ over all finite lists is **jointly continuous** on $\mathcal{R}_1 \times \mathcal{R}_1$, so $\gamma(D_\theta, D_{\theta'}) \to 0$ as $\theta' \to \theta$ (despite $\gamma(D_\theta, D_{\theta'}) > 0$ and $d_{\mathrm{TV}}(H_{D_\theta}, H_{D_{\theta'}}) = 1$ for every $\theta \ne \theta'$). Likewise, in `sensitivity.tex`, $p_{D_{\theta_1}}(b) - p_{D_{\theta_2}}(b) = b^{1/\theta_1} - b^{1/\theta_2}$ automatically changes sign at $b = 1$, forcing $L_{\mathcal{P}}(D_{\theta_1}, D_{\theta_2}) > 0$ consistently with `sensitivity.tex` Thm 1 while $L_{\mathcal{P}}(D_\theta, D_{\theta'}) \to 0$ as $\theta' \to \theta$. The same continuity holds for `twolayers.tex` ($A_h, B_h$ at fixed $h$) and `fastjoin.tex` ($J_{DE}(\lambda)$ at fixed $\lambda$), with crossover scales $h_*(\theta, \theta') = e^{-\Theta(1/|\theta-\theta'|)} \downarrow 0$ and $\lambda_*(\theta, \theta') = e^{\Theta(1/|\theta-\theta'|)} \uparrow \infty$.
3. *(Sublinear relative-entropy radius of `strongtail.tex`):* Although `strongtail.tex` achieves doubly-exponential concentration $\mathbb{P}(R(F) \notin [e^{-(1+\epsilon)L_b}, e^{-(1-\epsilon)L_b}]) \le \exp(-e^{c L_b})$ and therefore transfers to observation laws within relative entropy $\exp(o(L_b))$, the contact threshold itself requires duration $T \ge \exp((1+\eta) L_b)$. Thus the entropy budget $\exp(o(L_b)) = o(T^{c/(1+\eta)})$ is **strictly sublinear in the number of independent unit layers $T$**, so `strongtail.tex` cannot rule out an adiabatic pre-limit drift $\theta(\log\log\log s)$ whose local exponent is virtually constant over windows of log-length $b^3$ yet traverses all of $[\kappa_-, \kappa_+]$ over ultra-long scales.

---

## §6. Single-Core Numerical Verification

All exact identities, inequalities, root comparisons, Mellin inversions, and explicit `shells.tex`/`rates.tex` constants were verified numerically in pure single-core Python (`OMP_NUM_THREADS=1 nice -n 19`, zero external dependencies):

| Check | Parameters | Numerical Result | Theoretical Prediction |
|---|---|---|---|
| **Tier I exact-scaling table** ($k \in [0.05, 1/3)$) | $k = 0.05, 0.20, 0.25, 0.30, 0.3332$ | $\gamma_r = 0.8541, 0.6687, 0.6300, 0.5969, 0.5774$; $\beta_r = 0.8606, 0.7168, 0.6937, 0.6762, 0.6667$ | $\frac{1}{2} < \gamma_r < \beta_r < 1$ and $a_r^2 < \frac{r}{2r-1} < \frac{2}{3}$ everywhere ($\beta_3 = 2/3$, $\gamma_3 = 1/\sqrt{3}$) |
| **Non-power-law $p(\lambda) = \lambda^3 + c\lambda^5$** | $c = 0, 0.5, 5.0$, $b \in [0.1, 5.0]$ | Harmonic identity rel. err $\le 3.12 \times 10^{-11}$; $\min(\beta - \gamma) \ge 0.0481 > 0$; $\max(a^2 - \frac{r}{2r-1}) \le -0.1000 < 0$ | Exact match to Theorem 1(1) Eqs. (2.3)–(2.4) |
| **2-site Mellin identities (3.2)–(3.3)** | Lognormal $X$ ($\sigma = 0.8, \mathbb{E}X = 1$), $b \in \{0.2, 0.5, 0.8\}$, $\eta \in \{0.3, 1.0, 1.5\}$ | Max error $8.22 \times 10^{-15}$ ($b=0.5$), $9.99 \times 10^{-15}$ ($\eta=0.3$), $\le 2.12 \times 10^{-10}$ across all six cases | Exact identities (3.2)–(3.3) |
| **Explicit $H_\theta(t, v)$ model (Thm 4A)** | $\theta \in \{0.20, 0.25, 0.30\}$ | $m_\theta^{\mathrm{shell}}(1)$ matches $6\pi\theta\int_1^2 u^{4\theta-2}du$ to $\le 9.7 \times 10^{-8}$; at $\theta = 0.25$: $\pi(1-\theta)Q_{1/4}^{\mathrm{sep}}(0, e) = 4.71238898 = \frac{3\pi}{2} = a_D$ | Exact match to `shells.tex` Cor. 1 |
| **Non-scaling Jensen gaps (Thm 1(2))** | Periodic $r(x) = 4 + \cos x$ ($k_\mu = 1/4$) | $\overline{a^2} = 0.408852 > 0.400000$ ($+0.008852$); $\overline{r^{\mathrm{ent}}} = 0.676777 > 0.666667$ ($+0.010110$) | Strictly positive Jensen gaps (2.5) |

---

## §7. Exact Remaining Gap: Breaking Out of the 6-Observable Wall

The synthesis of Theorems 1–4 pinpoints with complete precision why **every** paper in the December 24 suite — individually and in arbitrary cross-combination — hits the same wall, and what exact structural ingredient lies strictly outside it:

1. **What the December 24 suite DOES accomplish:** Together, Tier I (`quantiles`/`disks`/`storms`/`turns`), Tier II (`content`/`interior`/`strongtail`/`rates`/`shells`), and Tier III (`switchcost`/`harmonic`) completely eliminate BOTH classical storage-tape counterexamples (`Osc-Pareto` and `Osc-Riesz`, Theorem 3) and tie all six single-law exponents tightly together through exact parabolic dimensional covariance (Theorem 1) and 2-site Mellin inversion (Theorem 2).
2. **Why cross-combining them CANNOT close $\kappa_- = \kappa_+$:** Every single-law observable is covariant under the 2-parameter parabolic group $G_{\mathrm{par}}$ with exact-scaling realizations $\mathcal{O}_\theta$ valid for every $\theta \in (0, 1/3)$ (Theorem 4A), and every pairwise comparison functional — **including `switchcost.tex`'s global profile supremum $\gamma(A, B)$** (Theorem 2(3)) — is jointly continuous on $\mathcal{R} \times \mathcal{R}$ and vanishes smoothly as $B \to A$. Thus every conceivable cross-combination commutes identically with a Case B continuum $\mathcal{M}_{\mathrm{CaseB}} \subset \mathcal{C}_{\mathrm{axioms}}$ (Theorem 4B).
3. **The exact irreducible targets strictly beyond single-law cross-combination:**
   - **Target A (Fixed-Point / Ergodic Exponent Rigidity — Killing Case B inside $\mathcal{C}_{\mathrm{axioms}}$):** Prove directly from the continuum black-noise dynamics `(A1)+(A2)+(A3)+(A4)+(A6)` (plus Ehrhard convexity `quantiles.tex`) that the space $\mathcal{C}_{\mathrm{axioms}}$ cannot support a continuous 1-parameter marginal family $\{D_\theta\}$ of exact-scaling fixed points (i.e., the ergodic exponent spectrum $\Sigma_{\mathrm{erg}}(\mathcal{C}_{\mathrm{axioms}})$ has empty interior — e.g., by ruling out non-gauge marginal tangent directions in the linearized RG / `sensitivity.tex` differential $\mathcal{L}_{D, b}$ around a fixed point $D$).
   - **Target B (Genuinely Coupled Pre-Limit / Single-Realization Comparison):** Obtain an upper bound such as `switchcost.tex`'s $o(\sqrt{n})$ excess pressure with $\lfloor \sqrt{n} \rfloor$ switches, or a uniform sublogarithmic bound $(A_h)_+/B_h = o(\log(1/h))$ in `twolayers.tex`, using the **pre-limit microscopic coupling** of two scales $L_n \ll M_n$ inside the **same** smooth isotropic Gaussian 3D FPP environment $\omega$ rather than comparing independent limits $(D, E) \in \mathcal{R} \times \mathcal{R}$.

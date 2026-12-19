# Track 180 · Rigorous Closure of the Galilean Ladder and Attack on Boost-Invariant Tilt-Null Eigenvectors in $(1, 11/9]$

**Status summary (ruthlessly honest):**
- **Part A (Closing Track 163 Lemma 2.4 & the Galilean Ladder):** **100% CLOSED AND STRENGTHENED** in both 1+1D and 2+1D, relative to the exact self-similar continuum axioms of Track 159 §1. We document the exact $a < 1$ domain failure and unbounded-atom TV-smoothing failure of Track 163's original sketch (matching Wave-2 Red Team Track 175 §1.3), and give a complete, gap-free proof of the repaired **Galilean Ladder Theorem (Theorem A.1)** via Track 162 Theorem 3's cutoff-at-infinity extension (verified `PASS` in Track 174 §1.3), upgraded with: (i) arbitrary spectral cutoffs $0 < d < s$ in both $\dim \in \{1,2\}$; (ii) an explicit polynomial bound $\|e_g\|_{E^*} \le C(1+N)^{2m}$ and shifted point-state evaluation $e_{\delta_{-v}}$; (iii) exact projection intertwining $H_i P_\lambda F = P_{b^\gamma \lambda} \mathcal G_i F$ via Vandermonde interpolation and Theorem 2.1 TV continuity; and (iv) a new **5-line $M_1 F$ proof (Theorem A.2)** showing that **every** spectral projection $P_{\ge d} F$ ($d < z$) of **every** bounded affine-invariant local test $F$ is **unconditionally boost-invariant** ($H_i P_{\ge d} F = 0$) even *before* clearing $d = 1$.
- **Part B (Boost-Invariant Tilt-Null Eigenvectors in $(1, 11/9]$):** **SIGNIFICANT NEW STRUCTURE & PARTIAL EXCLUSIONS PROVED; FULL EXCLUSION OF $(1, 11/9]$ REMAINS OPEN.** We prove:
  1. **Parabolic Conjugation (Proposition B.1):** Boost-invariance $\mathcal G_v \Phi \equiv \Phi$ is equivalent to exact translation-invariance of $\widetilde\Phi(\widetilde h) := \Phi(\widetilde h - \frac{1}{2}|\cdot|^2)$ on continuous profiles and dependence only on relative positions and relative parabolic prices $\widetilde p_j = p_j + \frac{1}{2}|z_j|^2$ on finite wells.
  2. **Exact Dual Galilean Tower (Theorem B.2):** Every nonzero translation-invariant left eigenfunctional $\ell \in E_\Delta^*$ ($\mathrm{Re}\,\Delta < z$) generates an **infinite, strictly non-vanishing** tower $\ell_{\mathbf k} = (H^*)^{\mathbf k}\ell \in (E'_{\Delta+k\gamma})^*$ that remains **strictly stationary in ordinary time** ($\ell_{\mathbf k} M_t = \ell_{\mathbf k}$ for all $t \ge 0$, bypassing Track 162 Theorem 1's $d < z$ barrier!) and **strictly translation-invariant**, with $(v\cdot H^*)^k \ell \ne 0$ for every $v \ne 0$.
  3. **Signed Virial & Geodesic-Response Identities (Theorem B.3):** Exact vanishing of the spin-1 geodesic response $[Z_{t,i}]_\ell = 0$ and of $(M, A, B)$ along the entire $k \ge 1$ dual tower, plus a new **exact two-point differential virial identity** obtained by price-differentiating Track 162 Theorem 6. We prove via explicit calculation that the two-point differential virial identity alone cannot exclude $\Delta \in (1, 11/9]$ (it is satisfied identically by static Feldman–Hájek covariance perturbations).
  4. **Exact Parabolic-Orbit & Two-Well Analysis (Propositions B.4–B.5):** Exact closed-form mean height $u_t(h_A; y) = \frac{1}{2}y^\top A(I+tA)^{-1}y$, exact orbit equation $(M_t\Phi)(h_A) = (1+t)^{-\xi\Delta}\Phi(h_{(1+t)A})$, exact two-well scaling $(M_t\Phi)(h_{d,s}) = (1+t)^{-\xi\Delta}\psi((1+t)^{-\xi}d, (1+t)^{-\kappa}s)$, and a sharp proof of why neither the parabolic orbit nor Lemma 7.5 alone excludes $\Delta \in (1, 11/9]$.
  5. **Nonlinear Height-Drift Exclusion of All Additive Self-Similar / Feldman–Hájek Roughness Perturbations (Theorem B.6):** Identifying $(\dim/2, \beta)$ (i.e. $(1/2, 1]$ in 1+1D and $(1, 11/9]$ in 2+1D) as the **exact Feldman–Hájek / Cheridito equivalence window** of $B_\alpha$, we prove unconditionally (using only Track 159 Lemma 7.5 on the true non-Gaussian 2+1D FPP profile $H^0$) that **every** independent centered non-zero $H$-self-similar stationary-increment perturbation $H^0 + \sqrt\epsilon W$ ($H \in (\alpha, 1)$, $\Delta = 2(H-\alpha) \in (0, \beta)$) produces a strictly negative sublinear height drift $\le -c_W \epsilon\, t^{\xi(\alpha+\Delta)}$ ($\xi(\alpha+\Delta) < 1$), violating $M_t$-stationarity (Track 162 Corollary 5).

---

## 0. Conventions and Exact Exponents

Throughout, $\dim \in \{1, 2\}$ is the transverse dimension, and we assume the exact self-similar continuum directed metric inputs of Track 159 §1 with
$$
2\xi = 1 + \kappa, \qquad z = \frac{1}{\xi}, \qquad \alpha = \frac{\kappa}{\xi} = \frac{2\kappa}{1+\kappa}, \qquad \gamma = 1 - \alpha, \qquad \beta = 2\gamma.
$$
The single scaling relation used everywhere in the Galilean ladder is
$$
z = 1 + \gamma = 2 - \alpha, \qquad \xi\beta = 1 - \kappa, \qquad \xi(\alpha + \beta) = 1, \qquad \xi(2 + \beta) = 2. \tag{0.1}
$$
At the two reference benchmarks:
- **1+1D ($\dim = 1$, $\kappa = 1/3$):** $(\xi, z, \alpha, \gamma, \beta) = (2/3,\, 3/2,\, 1/2,\, 1/2,\, 1)$.
- **2+1D ($\dim = 2$, $\kappa \in (1/5, 1/4)$, benchmark $\kappa = 7/29$):** $(\xi, z, \alpha, \gamma, \beta) = (18/29,\, 29/18,\, 7/18,\, 11/18,\, 11/9)$; note $(1, \beta] = (18/18, 22/18]$ shifts under $\Delta \mapsto \Delta - \gamma$ to $(7/18, 11/18] \subset (0, 1)$, and under $\Delta \mapsto \Delta + \gamma$ to $(29/18, 11/6] = (z, 3\gamma]$.

Profiles $h : \mathbb R^{\dim} \to \mathbb R$ are taken modulo additive constants (normalized by anchoring $h(0) = 0$ when finite). Set:
- Evolution: $T_{0,t} h(y) := \inf_x \{h(x) + D_{0,t}(x,y)\}$, $(M_t F)(h) := \mathbb E[F(T_{0,t} h)]$.
- Scaling: $(S_c^{\rm prof} h)(x) := c^\alpha h(x/c)$ and $(S_c F)(h) := F(S_c^{\rm prof} h)$ for $c > 0$ (to avoid any clash with tilt operators, we write $S_c$ for parabolic rescaling as in Track 162, $R_x F(h) := F(\tau_x h)$ with $\tau_x h(y) := h(x+y) - h(x)$ for spatial translation, and $\Theta_v F(h) := F(h + v\cdot\mathrm{id})$ for pure linear tilt).
- Renormalization operator: for $c > 1$, $t_c := 1 - c^{-z}$ and
  $$
  (K_c F)(h) := \mathbb E\Big[F\big(c^\alpha (T_{0,t_c} h)(\cdot/c)\big)\Big] = (M_{t_c} S_c F)(h), \qquad K_b K_c = K_{bc}.
  $$
- Galilean boost group: for $v \in \mathbb R^{\dim}$ and any continuous anchored profile $h$,
  $$
  (A_v h)(x) := h(x + v) - h(v) + v\cdot x = (\tau_v h)(x) + v\cdot x, \qquad (\mathcal G_v F)(h) := F(A_v h) = (R_v \Theta_v F)(h).
  $$
  Direct substitution gives the exact abelian group law $A_w \circ A_v = A_{v+w}$, $A_0 = \mathrm{id}$, $A_{-v} = A_v^{-1}$.
- Banach space $\mathcal X_{s,m}$ (Track 159 §7.1): fix $s > 0$, an integer $m$ with $m\gamma > s$, and a lower-growth exponent $\alpha < a < \alpha + s/m$. The state space is $\Omega_a \cup \{\delta_0\}$, where $\Omega_a := \{h \in C(\mathbb R^{\dim}) : h(0) = 0,\ \exists N \ge 0,\ h(x) \ge -N(1+|x|)^a\}$ and $\delta_0$ is the point state ($0$ at $0$, $+\infty$ elsewhere). Atoms at dyadic $R \ge 1$ are Borel functions of $h|_{B_R}$ bounded by $E_R(h) := (1 + R^{-\alpha}\sup_{B_R}(-h))^m$, and $\mathcal X_{s,m}$ is the pointwise quotient of the weighted $\ell^1$ sum with norm bounded by $\sum_R |a_R| R^s$. Every $F \in \mathcal X_{s,m}$ satisfies $|F(h)| \le 2\|F\|_{\mathcal X_{s,m}} \sup_R R^{-s} E_R(h)$ (Track 159 (29)).
- Spectral objects: fix $b \ge 2$ and any cutoff $0 < d < s$. By Track 159 Theorem 7.1 (which holds verbatim in $\dim \in \{1, 2\}$, Track 163 §3.1), $r_{\rm ess}(K_b|_{\mathcal X_{s,m}}) \le b^{-s}$. Write $P = P_{\ge d}$ for the Riesz projection onto $\{|\lambda| \ge b^{-d}\}$, $E = E_{\ge d} := P\mathcal X_{s,m}$ ($\dim E < \infty$), $L := K_b|_E \in \mathrm{GL}(E)$, and $P_\lambda$ for the Riesz projection onto the generalized eigenspace $E_\lambda$. As in Track 163 Lemma 1.1 and Track 162 (4), $K_c|_E = L_c = \exp(-D\log c)$ ($c > 1$) extends uniquely to a continuous homomorphism $L_c = \exp(-D\log c)$ for all $c > 0$, whose eigenvalues are $c^{-\Delta}$ ($\Delta \in \sigma(D)$). Write $J = (J_0, J_1, J_2)$ for the stationary mean and first/second mean tilt responses (Track 159 §7.3, Track 162 Corollary 5), and $\mathcal N_d := E_{\ge d} \cap \ker J$.

---

## Part A · Rigorous Closure of Track 163 Lemma 2.4 and the Galilean Ladder

### A.1. Exact Diagnosis of Why Track 163's Original Lemma 2.4 Sketch Fails on $\mathcal X_{s,m}$

Track 163 Lemma 2.4 (lines 157–160) proposed to define $(\mathcal G_v \Phi)(h) := \lambda^{-1}(K_b \mathcal G_{b^{-\gamma}v}\Phi)(h)$ for $\Phi \in E_\lambda$ and to prove differentiability and membership $\mathcal G\Phi \in \mathcal X_{s,m'}$ by differentiating Track 159 (31) using Track 159 Theorem 2.1 on the last unit slab. As independently confirmed by Wave-2 Red Team Track 175 §1.3, that direct route has **three genuine gaps**:

1. **Fatal domain exit ($a < 1$):** The parameter restrictions of Track 159 §7.1 are $m\gamma > s$ and $\alpha < a < \alpha + s/m$. Combining these forces
   $$
   a < \alpha + \frac{s}{m} < \alpha + \gamma = 1.
   $$
   Consequently, for any state $g \in \Omega_a$ and any nonzero $w \in \mathbb R^{\dim}$, the boosted profile $A_w g(x) = g(x+w) - g(w) + w\cdot x$ grows linearly in the $-w$ direction ($A_w g(-R\hat w) \approx -|w|R$), so **$A_w g \notin \Omega_a$**. Hence $\mathcal G_{b^{-\gamma}v}\Phi(g) = \Phi(A_{b^{-\gamma}v}g)$ is **literally undefined** on the output of $K_b$ without first constructing a canonical extension of $\Phi$ beyond $\Omega_a$.
2. **Non-uniformity of Theorem 2.1 across unbounded atoms:** Track 159 Theorem 2.1 proves total-variation smoothness of the cost array on $B_M \times B_M$ with derivative bounds $C_{H,j} L^{Cj}$ for $M \le (\log L)^H$. Attempting to redo Track 159 (31) for the boost-differentiated kernel $\partial_{v_i}|_{v=0}(K_b^{2J} - K_b^J)F_R(A_v h)$ requires TV derivatives on $B_{2J} \times B_{2J}$ as $J \to \infty$ (where the escape alternative $\sup_{B_{2J}}(-h) \ge cJ^2$ holds with probability $1$ on deterministic states with deep wells!), destroying the uniform geometric decay $(r/J)^{m\gamma}$ unless Theorem 2.1 is re-proved with explicit polynomial $M$-dependence and $m$ is raised above an uncomputed witness exponent.
3. **Minor structural slips:** Writing $\lambda^{-1} K_b \cdots$ fails on nontrivial Jordan blocks in $E_\lambda$ (it must be $K_b \cdots L^{-1}$), and the point state $\delta_0 \in \Omega_a \cup \{\delta_0\}$ is not continuous, so $A_v \delta_0 = \delta_{-v}$ is not anchored at $0$.

**The complete repair** replaces the unbounded-atom differentiation route with Track 162 Theorem 3's **cutoff-at-infinity extension on the finite-dimensional space $E = E_{\ge d}$** (verified `PASS` in Track 174 §1.3), where Theorem 2.1 is used only on a **single fixed compact ball** $B_{R_0}$, and adds: (i) arbitrary $0 < d < s$ in both $\dim \in \{1,2\}$; (ii) explicit evaluation bounds and shifted point states $\delta_{-v}$; (iii) the full **projection intertwining** $H_i P_\lambda F = P_{b^\gamma \lambda} \mathcal G_i F$ via Vandermonde polynomial interpolation; and (iv) a 5-line $M_1 F$ proof of unconditional boost-invariance for affine-invariant tests.

---

### A.2. Preparatory Lemmas: Smooth-Boost Spanning and TV Continuity on Any State

**Lemma A.0 (Smooth-boost spanning of $E_{\ge d}$).** *Fix $\dim \in \{1,2\}$, $b \ge 2$, and $0 < d < s$. Let $\mathcal F_{\rm sm}$ be the space of bounded local Borel observables $F$ on $\Omega_a \cup \{\delta_0\}$ (each supported on some ball $B_R$) such that $v \mapsto \mathcal G_v F$ is $C^\infty$ in the uniform sup norm on $C(\mathbb R^{\dim})$, with $\partial_v^\alpha \mathcal G_v F$ supported on $B_{R+|v|+1}$ for every multi-index $\alpha$. Then $P(\mathcal F_{\rm sm}) = E_{\ge d}$.*

*Proof.* Let $V_{\rm sm} := P(\mathcal F_{\rm sm}) \subset V_{\rm bl} := \mathrm{span}\{PF : F \text{ bounded local}\} \subset E$.
1. *Point-state irrelevance:* For every state $h \in \Omega_a \cup \{\delta_0\}$, the positive-time profile $T_{0,t_b} h$ is almost surely continuous (since $D_{0,t_b}$ is continuous and coercive). Thus $K_b \mathbf 1_{\{\delta_0\}} \equiv 0$ at every state, and since $P = L^{-1} P K_b$, modifying any test solely at $\delta_0$ leaves $K_b F$ and $PF$ unchanged.
2. *$V_{\rm sm} = V_{\rm bl}$:* Take any bounded continuous cylinder $F$ supported on $B_R$, fix $\eta \in C_c^\infty(B_1)$ with $\int \eta = 1$, set $\eta_\delta(w) := \delta^{-\dim}\eta(w/\delta)$, and define
   $$
   F_\delta(h) := \int_{\mathbb R^{\dim}} \eta_\delta(w) F(A_w h)\,dw \quad (h \in \Omega_a), \qquad F_\delta(\delta_0) := 0.
   $$
   For $\delta \in (0,1)$, $F_\delta$ is supported on $B_{R+\delta}$, bounded by $\|F\|_\infty$, and by $A_w \circ A_v = A_{w+v}$ obeys $(\mathcal G_v F_\delta)(h) = \int \eta_\delta(u-v) F(A_u h)\,du$, which is $C^\infty$ in $v$ in $\|\cdot\|_\infty$ with support in $B_{R+|v|+\delta}$; hence $F_\delta \in \mathcal F_{\rm sm}$. As $\delta \downarrow 0$, $F_\delta(h) \to F(h)$ pointwise on every continuous profile $h$ (by local uniform continuity of $w \mapsto A_w h$) with $|F_\delta| \le \|F\|_\infty$. By Track 159 Corollary 7.2's proof (relative compactness of $\{K_b G : |G| \le C,\ \mathrm{supp}(G) \subset B_{R+1}\}$ in $\mathcal X_{s,m}$ together with dominated convergence at every state $h$, using a.s. continuity of $T_{0,t_b}h$), we obtain $K_b F_\delta \to K_b F$ in $\mathcal X_{s,m}$, hence $PF_\delta = L^{-1}PK_b F_\delta \to PF$ in $E$. Since $V_{\rm sm}$ is finite-dimensional (hence closed), $PF \in V_{\rm sm}$. By the monotone class theorem applied via the same bounded-pointwise-to-norm-convergence property of $K_b$, $P G \in V_{\rm sm}$ for every bounded Borel $G$ on $B_R$, proving $V_{\rm sm} = V_{\rm bl}$.
3. *$V_{\rm bl} = E$:* For any bounded local $F$ on $B_R$, each restricted prediction $K_b^J F$ is bounded (by $\|F\|_\infty$) and supported on $B_J$, and $K_b^J F \to K_b F$ in $\mathcal X_{s,m}$ by Track 159 (31) (since $\sum_J J^{s-m\gamma} < \infty$). Thus $L(PF) = PK_b F = \lim_J P(K_b^J F) \in V_{\rm bl}$. Since $L$ is invertible on finite-dimensional $E$, $L(V_{\rm bl}) = V_{\rm bl}$. Now let $F_R$ be any atom at radius $R$ ($|F_R| \le E_R$), and for $B = b^n$ define the clipped test $F_{R,B} := \max(-B, \min(B, F_R)) \in \mathcal F_{\rm bl}$. Crucially, $|F_{R,B}| \le |F_R| \le E_R$, so $\|F_{R,B}\|_{\mathcal X_{s,m}} \le R^s$ **uniformly in $B$**. Writing $K_B G = L^n PG + O_{\mathcal X}(B^{-d-\epsilon}\|G\|_{\mathcal X})$ (with $\epsilon > 0$ from Track 159 Theorem 7.1) and using $L^1(\mu)$-contraction of $K_B$ together with all finite stationary moments of $E_R(H^0)$, we get for any $p > d + \epsilon$:
   $$
   \|K_B F_R - K_B F_{R,B}\|_{L^1(\mu)} \le \|F_R - F_{R,B}\|_{L^1(\mu)} \le B^{-p}\mathbb E_\mu[E_R^{p+1}] = O_{R,p}(B^{-p}).
   $$
   Since $L^1(\mu)$ is an equivalent norm on $E$ (Track 159 (33)), it follows that $\mathrm{dist}_E(L^n PF_R, V_{\rm bl}) \le \|L^n PF_R - L^n PF_{R,B}\|_E = O_R(B^{-d-\epsilon}) = o(B^{-d})$. Passing to the quotient $E/V_{\rm bl}$, the induced operator $\bar L$ has spectrum contained in $\sigma(L) \subset \{|\lambda| \ge b^{-d}\}$, so $\|\bar L^n \overline{PF_R}\| = o(b^{-nd})$ forces $\overline{PF_R} = 0$, i.e. $PF_R \in V_{\rm bl}$. Density of finite atomic sums in $\mathcal X_{s,m}$ and continuity of $P$ yield $E = V_{\rm bl} = V_{\rm sm}$. $\square$

**Lemma A.1 (Pointwise TV continuity of output boosts at every state).** *Fix $\dim \in \{1,2\}$, $b \ge 2$, any radius $R_1 \ge 1$, and any state $h \in \Omega_a \cup \{\delta_0\}$. Let $g := b^\alpha (T_{0,t_b} h)(\cdot/b)$ (anchored at $0$). Then*
$$
\lim_{w \to 0} \big\|\mathcal L\big((A_w g)|_{B_{R_1}}\big) - \mathcal L\big(g|_{B_{R_1}}\big)\big\|_{\rm TV} = 0. \tag{A.1}
$$

*Proof.* On $x \in B_{R_1}$, $A_w g(x) = g(x+w) - g(w) + w\cdot x$ is a deterministic measurable functional of the unrescaled profile $y \mapsto (T_{0,t_b} h)(y + d) + u\cdot y$ (modulo constants) restricted to $y \in B_{R_1/b}$, where $d = w/b \to 0$ and $u = b^{1-\alpha} w = b^\gamma w \to 0$. Fix $\eta > 0$. Because $h \in \Omega_a \cup \{\delta_0\}$ has $a < 1$ (or is $\delta_0$), quadratic localization and Track 159 (1) furnish a deterministic radius $J = J(h, R_1, \eta) \ge R_1 + 2$ such that with probability at least $1 - \eta$, every minimizer for $T_{0,t_b} h(y)$ over all $y \in B_{R_1/b + 1}$ starts inside $B_J$. For $|d| \le 1$, on this event both $T_{0,t_b} h(\cdot)$ and $T_{0,t_b} h(\cdot + d) + u\cdot\mathrm{id}$ on $B_{R_1/b}$ coincide with the $B_J$-restricted infima
$$
\inf_{x \in B_J}\Big\{h(x) + \big(D_{0,t_b}(x, y+d) + u\cdot y\big)\Big\},
$$
which is a deterministic measurable functional of the continuous cost array $(x, y) \mapsto D_{0,t_b}(x, y+d) + u\cdot y$ on $B_J \times B_J$. By Track 159 Theorem 2.1 (rescaled to the fixed duration $t_b \in [1/2, 1)$), the law of this array on $B_J \times B_J$ is smooth—hence continuous—in total variation as $(d, u) \to (0, 0)$. By the data-processing inequality,
$$
\limsup_{w\to 0} \big\|\mathcal L\big((A_w g)|_{B_{R_1}}\big) - \mathcal L\big(g|_{B_{R_1}}\big)\big\|_{\rm TV} \le 2\eta.
$$
Sending $\eta \downarrow 0$ proves (A.1). $\square$

---

### A.3. Main Theorem of Part A: Complete Repaired Galilean Ladder (Closing Track 163 Lemma 2.4)

**Theorem A.1 (Complete Galilean Ladder on $\mathcal X_{s,m}$ in 1+1D and 2+1D).** *Assume the continuum axioms of Track 159 §1 in transverse dimension $\dim \in \{1, 2\}$. Fix $b \ge 2$, any spectral cutoff $0 < d < s$, $m\gamma > s$, $\alpha < a < \alpha + s/m$, and set $E := E_{\ge d} \subset \mathcal X_{s,m}$, $P := P_{\ge d}$, $L := K_b|_E$, $L_c = \exp(-D\log c)$ ($c > 0$), and $q := \lfloor d/\gamma \rfloor$. Then:*

1. **(Canonical cutoff extension beyond $\Omega_a$):** *Every continuous anchored profile $g \in C(\mathbb R^{\dim})$ with a linear lower bound $g(x) \ge -N(1+|x|)$ admits a canonical evaluation functional $e_g \in E^*$, obtained as $e_g = \lim_{J\to\infty} e_{g[J]}$ where $g[J] := \chi_J g$ multiplies $g$ by a radial cutoff $\chi_J \in C_c(B_{2J})$ equal to $1$ on $B_J$. The limit is independent of the cutoff, agrees with pointwise evaluation $\Phi \mapsto \Phi(g)$ for every $g \in \Omega_a$, and obeys the uniform polynomial growth bound*
   $$
   \|e_g\|_{E^*} \le C_{E, m} (1 + N)^{2m}. \tag{A.2}
   $$
2. **(Exact boost polynomial and commuting nilpotent ladder operators on $E$ itself):** *There exist commuting nilpotent endomorphisms $H_1, \dots, H_{\dim} \in \mathrm{End}(E)$ (requiring no space enlargement $m \to m'$) such that every degree-$(q+1)$ monomial in $H_1, \dots, H_{\dim}$ vanishes, and for every continuous linearly lower-bounded profile $h$, every $\Phi \in E$, and every $v \in \mathbb R^{\dim}$,*
   $$
   e_{A_v h}(\Phi) = \Big(\exp\Big(\sum_{i=1}^{\dim} v_i H_i\Big)\Phi\Big)(h) = \sum_{k=0}^{q} \frac{1}{k!}\Big(\big(\textstyle\sum_i v_i H_i\big)^k \Phi\Big)(h). \tag{A.3}
   $$
   *In particular, $v \mapsto (\mathcal G_v \Phi)(h) := e_{A_v h}(\Phi)$ is a polynomial (hence $C^\infty$) in $v$ of degree $\le q$, with derivative $\partial_{v_i}|_{v=0}(\mathcal G_v \Phi)(h) = (H_i \Phi)(h)$, and satisfies the exact consistency identity $(\mathcal G_v \Phi)(h) = \mathbb E[e_{A_{b^{-\gamma}v} g}(L^{-1}\Phi)]$ for $g = b^\alpha (T_{0,t_b}h)(\cdot/b)$ at every state $h \in \Omega_a \cup \{\delta_0\}$. At shifted point states $\delta_{-v}$, defining the positive-time evaluation $e_{\delta_{-v}}(\Phi) := \mathbb E[e_{A_{b^{-\gamma}v} g_0}(L^{-1}\Phi)]$ ($g_0 = b^\alpha (T_{0,t_b}\delta_0)(\cdot/b)$) yields $e_{\delta_{-v}}(\Phi) = (\exp(v\cdot H)\Phi)(\delta_0)$.*
3. **(Exact intertwining and tilt-nullity preservation):** *For every $c > 0$ and $i \in \{1, \dots, \dim\}$,*
   $$
   L_c H_i = c^\gamma H_i L_c, \qquad [D, H_i] = -\gamma H_i. \tag{A.4}
   $$
   *Consequently, $H_i$ maps each generalized eigenspace $E_\lambda$ ($|\lambda| \ge b^{-d}$) into $E_{b^\gamma \lambda}$ (zero if $|b^\gamma \lambda| > 1$), lowering every joint eigen-exponent $\Delta \mapsto \Delta - \gamma$. Moreover, the stationary tilt-derivative functionals $J_k$ ($k \in \{0,1,2\}$) satisfy $(J_k \Phi)_{i_1\dots i_k} = \mu(H_{i_1}\cdots H_{i_k}\Phi)$ on $E$; hence for $d < \min(s, 3\gamma)$, $H_i$ maps $\mathcal N_d$ into $\mathcal N_{d-\gamma}$ (in particular, $\mathcal N_\gamma \subset \bigcap_i \ker H_i$).*
4. **(Exact projection intertwining for boost-differentiable local tests):** *Let $F$ be any bounded local Borel test supported on $B_R$ such that the boost difference quotients $\Delta_{\epsilon,i} F(h) := \epsilon^{-1}(F(A_{\epsilon e_i}h) - F(h))$ are uniformly bounded on $C(\mathbb R^{\dim})$ for $0 < |\epsilon| \le 1$ and converge pointwise on $C(\mathbb R^{\dim})$ as $\epsilon \to 0$ to $\mathcal G_i F$ (in particular, whenever $DF$ and $\nabla F$ are bounded). Then for every $|\lambda| \ge b^{-d}$,*
   $$
   H_i (P_\lambda F) = P_{b^\gamma \lambda}(\mathcal G_i F) \qquad (i = 1, \dots, \dim). \tag{A.5}
   $$

*Proof.* We give all four parts cleanly with every estimate verified.

**Part 1 (Cutoff extension and bound (A.2)).** By Lemma A.0, pick a linear section $T : E \to \mathcal F_{\rm sm}$ of $P$ ($PT = I_E$). Since $\dim E < \infty$, all tests in $T(E)$ are supported on a single ball $B_{R_0}$ and $w \mapsto \mathcal G_w T$ is $C^\infty$ in $\|\cdot\|_\infty$ with support in $B_{R_0+1}$ for $|w| \le 1$.

Let $g \in C(\mathbb R^{\dim})$ satisfy $g(0) = 0$ and $g(x) \ge -N(1+|x|)$. For $J \ge 1$, $g[J] := \chi_J g \in \Omega_a$ satisfies $g[J](x) \ge -N(1+\min(|x|, 2J))$ everywhere, so for every dyadic $R \ge 1$:
$$
R^{-s} E_R(g[J]) = R^{-s}\Big(1 + R^{-\alpha}\sup_{B_R}(-g[J])\Big)^m \le \big(1 + N(1 + 2J)\big)^m, \tag{A.6}
$$
using $R^{-s} \le 1$ and $R^{-\alpha} \le 1$. For any $B = b^n \ge 2$ and any bounded test $F$ supported on $B_{R_0+1}$, compare $(K_B F)(g)$ and $(K_B F)(g[J])$. For terminal points $y \in B_{(R_0+1)/B} \subset B_{R_0+1}$, the zero trial gives $T_{0,t_B} g(y) \le D_{0,t_B}(0, y) \le C(R_0^2 + U(1+\log(2+R_0))^C)$, and identically for $g[J]$ since $g[J](0) = 0$. Any path from $|x| \ge J$ to $y \in B_{R_0+1}$ costs at least $-N(1+|x|) + (|x|-R_0-1)^2/(2t_B) - U(1+\log(2+|x|+R_0))^C$ for either $g$ or $g[J]$. Hence once $J \ge C_0(1 + R_0 + N)$, any optimizing start for $y \in B_{R_0+1}$ escapes $B_J$ only if $U \ge c_1 J^2/(1+\log J)^C \ge c_2 J^{3/2}$. By the stretched exponential tail of $U$ in Track 159 (1), there exist constants $c_3, c_4 > 0$ (independent of $B \ge 2$, $g$, and $F$) such that
$$
\big|(K_B F)(g) - (K_B F)(g[J])\big| \le 2\|F\|_\infty C \exp(-c_3 J^{c_4}) \qquad \forall J \ge C_0(1 + R_0 + N). \tag{A.7}
$$
The same estimate compares $g[J]$ with $g[J']$ for $J \le J' \le 2J$. Fix $p > 1/c_4$, let $J \ge J_0 := \lceil C_0(1+R_0+N) \rceil$, and set $n := \lfloor J^{1/p} \rfloor$, $B := b^n$. By Track 159 Theorem 7.1, $K_B T = L^n + O_{\mathcal X}(B^{-d-\epsilon})$ on $E$ for some $\epsilon > 0$. Evaluating at $g[J]$ and $g[J']$, using (29) and (A.6), and multiplying on the right by $L^{-n}$ (which obeys $\|L^{-n}\| \le C B^d (1+n)^C$ since $\sigma(L) \subset \{|\lambda| \ge b^{-d}\}$) yields
$$
\|e_{g[J]} - e_{g[J']}\|_{E^*} \le C B^d (1+n)^C \exp(-c_3 J^{c_4}) + C (1+N)^m (1+2J)^m (1+n)^C B^{-\epsilon}. \tag{A.8}
$$
Because $J^{c_4} \asymp n^{p c_4}$ with $p c_4 > 1$, the first term is super-exponentially small in $n$, and since $J \asymp n^p$, the second term is $O((1+N)^m (1+n)^{pm+C} b^{-\epsilon n})$. Summing (A.8) over dyadic radii $J_k = 2^k J_0$ ($k \ge 0$) converges absolutely to a bound $C'(1+N)^m$, proving that $e_g := \lim_{J\to\infty} e_{g[J]}$ exists in $E^*$ independently of the cutoff, agrees with $e_h$ when $h \in \Omega_a$ (comparing $h$ directly to $h[J]$ via the same bound), and satisfies
$$
\|e_g\|_{E^*} \le \|e_{g[J_0]}\|_{E^*} + C'(1+N)^m \le C''\big(1 + N(1 + 2J_0)\big)^m + C'(1+N)^m \le C_{E,m}(1+N)^{2m},
$$
since $J_0 \asymp 1 + N$. This proves (A.2).

**Part 2 (Constructing $H_i \in \mathrm{End}(E)$ and (A.3)).** Let $h \in C(\mathbb R^{\dim})$ obey $h(x) \ge -N(1+|x|)$ and fix $v \in \mathbb R^{\dim}$. Then $A_v h(x) \ge -N'(1+|x|)$ with $N' = N(1+|v|) + |h(v)| + |v|$. For $B = b^n$ and $J = n^p$ ($n$ large enough that $|B^{-\gamma}v| \le 1$ and $J \ge C_0(1 + R_0 + N + N')$), apply the exact boost covariance identity (Track 163 Lemma 2.2 / Track 162 (6), which holds on all bounded local tests and all linearly lower-bounded continuous $h$ by $z = 1 + \gamma$):
$$
(K_B T)(A_v h) = \big(K_B (\mathcal G_{B^{-\gamma}v} T)\big)(h). \tag{A.9}
$$
Because $w \mapsto \mathcal G_w T$ is $C^\infty$ in $\|\cdot\|_\infty$ with support in $B_{R_0+1}$ for $|w| \le 1$, it is $C^\infty$ in $\mathcal X_{s,m}$ (every remainder is supported on $B_{R_0+1}$, so its $\mathcal X_{s,m}$-norm is at most $(R_0+1)^s$ times its sup norm). Taylor-expanding $P(\mathcal G_w T) \in \mathrm{End}(E)$ to degree $q = \lfloor d/\gamma \rfloor$ gives homogeneous degree-$k$ matrix polynomials $C_k(v) \in \mathrm{End}(E)$ ($C_0 = PT = I_E$) with
$$
P(\mathcal G_{B^{-\gamma}v} T) = \sum_{k=0}^q B^{-k\gamma} C_k(v) + O_E\big(|v|^{q+1} B^{-(q+1)\gamma}\big).
$$
Apply (A.7), $K_B = L^n P + O_{\mathcal X}(B^{-d-\epsilon})$, and (A.6) to both sides of (A.9), and multiply on the right by $L^{-n}$. Note that $\|L^n\| \le C$ uniformly in $n \ge 0$ (because $K_b$ is an $L^1(\mu)$-contraction and $L^1(\mu)$ is an equivalent norm on $E$ by Track 159 (33)). Hence the Taylor remainder contributes at most $O_{h,v}(n^{pm} \cdot 1 \cdot B^{-(q+1)\gamma} \cdot B^d n^C) = O_{h,v}(n^{pm+C} B^{d-(q+1)\gamma}) \to 0$, because $(q+1)\gamma > d$! All cutoff and spectral remainder terms vanish by (A.8), giving
$$
e_{A_v h} = \lim_{n\to\infty} e_{h[J]} M_n(v), \qquad M_n(v) := \sum_{k=0}^q B^{-k\gamma} L^n C_k(v) L^{-n} \in \mathrm{End}(E). \tag{A.10}
$$
By Track 159 (33), evaluation functionals $\{e_h : h \in \Omega_a\}$ separate $E$ (since $\mu(\Omega_a) = 1$), so there exist $r = \dim E$ continuous states $h_1, \dots, h_r \in \Omega_a$ whose rows $e_{h_1}, \dots, e_{h_r}$ form a basis of $E^*$. As $n \to \infty$, the $r \times r$ matrix $W_n$ with rows $e_{h_j[J]}$ converges to the invertible matrix $W$ with rows $e_{h_j}$. By (A.10), $W_n M_n(v)$ converges to the matrix with rows $e_{A_v h_j}$, so $M_n(v) \to C(v) \in \mathrm{End}(E)$ pointwise for every $v \in \mathbb R^{\dim}$. Since each $M_n(v)$ is a polynomial in $v$ of degree $\le q$, so is $C(v)$, and (A.10) becomes $e_{A_v h} = e_h C(v)$ for all linearly lower-bounded continuous $h$. Testing $e_h C(v+w) = e_{A_{v+w}h} = e_{A_w(A_v h)} = e_h C(v) C(w)$ on the basis $\{h_j\}$ gives the polynomial homomorphism law $C(v+w) = C(v) C(w)$ with $C(0) = I_E$. Therefore $H_i := \partial_{v_i}|_{v=0} C(v) \in \mathrm{End}(E)$ commute, satisfy $C(v) = \exp(\sum_i v_i H_i)$, and every degree-$(q+1)$ monomial in $H_1, \dots, H_{\dim}$ vanishes (as $C(v)$ has degree $\le q$).

**Part 3 (Intertwining (A.4), consistency, shifted $\delta_{-v}$, and tilt-nullity).** Repeating the proof of (A.10) with $B = c b^n$ for any fixed $c \ge 2$ replaces $L^n$ by $L_c L^n$ and $L^{-n}$ by $L^{-n} L_c^{-1}$ (since $K_c$ is bounded on $\mathcal X_{s,m}$ and commutes with $P$), giving
$$
e_{A_v h} = \lim_{n\to\infty} e_{h[J]} L_c M_n(c^{-\gamma}v) L_c^{-1} = e_h L_c C(c^{-\gamma}v) L_c^{-1}.
$$
Testing on $\{h_j\}$ yields $C(v) = L_c C(c^{-\gamma}v) L_c^{-1}$ for all $c \ge 2$, hence for all $c > 0$ by ratios. Differentiating at $v = 0$ gives $L_c H_i = c^\gamma H_i L_c$, and differentiating in $c$ at $c = 1$ gives $[D, H_i] = -\gamma H_i$, proving (A.4).

For consistency at any $h \in \Omega_a \cup \{\delta_0\}$, set $g := b^\alpha (T_{0,t_b} h)(\cdot/b)$. Almost surely $g \in \Omega_a$ with a random growth constant $N_g$ having all moments (by Track 159 (1) and quadratic domination), so $e_{A_{b^{-\gamma}v} g}(L^{-1}\Phi) = (C(b^{-\gamma}v) L^{-1}\Phi)(g)$ is integrable by (A.2), and
$$
\mathbb E\big[e_{A_{b^{-\gamma}v} g}(L^{-1}\Phi)\big] = \big(K_b C(b^{-\gamma}v) L^{-1}\Phi\big)(h) = \big(L C(b^{-\gamma}v) L^{-1}\Phi\big)(h) = (C(v)\Phi)(h).
$$
At $h = \delta_0$, shear and translation invariance of $D_{0,t_b}$ give $T_{0,t_b}\delta_{-v}(y) = D_{0,t_b}(-v, y) \stackrel{\rm law}{=} D_{0,t_b}(0, y + (1-t_b)v) + v\cdot y$ (modulo constants), whose $b$-rescaling has the exact law of $A_{b^{-\gamma}v} g_0$; hence $e_{\delta_{-v}}(\Phi) = (C(v)\Phi)(\delta_0)$.

Finally, for $h \sim \mu$, $A_v h$ has law $\mu^v$ by translation invariance of $\mu$ modulo constants. By Track 162 Corollary 5 (cutoff comparison at radius $|v|^{-1/\gamma}$), $\mu^v(\Phi) = \mu(C(v)\Phi) = \sum_{k=0}^q \frac{1}{k!} \mu((v\cdot H)^k \Phi)$ for $\Phi \in E$, so $(J_k \Phi)_{i_1\dots i_k} = \mu(H_{i_1}\cdots H_{i_k}\Phi)$ for $k \in \{0, 1, 2\}$. If $\Phi \in \mathcal N_d$ with $d < \min(s, 3\gamma)$, then $J_0(H_i \Phi) = \mu(H_i \Phi) = (J_1 \Phi)_i = 0$, $(J_1(H_i \Phi))_j = (J_2 \Phi)_{ij} = 0$, and $(J_2(H_i \Phi))_{jk} = \mu(H_j H_k H_i \Phi) = 0$ because $H_j H_k H_i$ maps $E_{\ge d}$ into $E_{\ge d - 3\gamma} = \{0\}$ (as $d < 3\gamma$ and no eigenvalue has $|\lambda| > 1$ by cone coalescence / $L^1(\mu)$-contraction). For $\Phi \in \mathcal N_\gamma$, $H_i \Phi \in E_{\ge 0} = E_1 = \mathbb C \cdot 1$ (since $K_b$ has no nonconstant eigenvalues on $|\lambda| = 1$ by cone convergence, Track 162 §1), hence $H_i \Phi = \mu(H_i \Phi)\cdot 1 = (J_1 \Phi)_i \cdot 1 = 0$.

**Part 4 (Projection intertwining (A.5)).** *Step 4a ($\mathcal G$-smooth $F \in \mathcal F_{\rm sm}$):* Suppose first that $F \in \mathcal F_{\rm sm}$ (supported on $B_R$, $v \mapsto \mathcal G_v F$ $C^\infty$ in $\|\cdot\|_\infty$ with support in $B_{R+1}$ for $|v| \le 1$). For $B = b^n$ and $J = n^p$ large, expand $\mathcal G_{B^{-\gamma}v} F$ in $\mathcal X_{s,m}$ to degree $q$:
$$
\mathcal G_{B^{-\gamma}v} F = \sum_{k=0}^q \frac{B^{-k\gamma}}{k!} (v\cdot \mathcal G)^k F + O_{\mathcal X}\big(|v|^{q+1} B^{-(q+1)\gamma}\big).
$$
Equate $(K_B F)(A_v h)$ and $(K_B \mathcal G_{B^{-\gamma}v} F)(h)$ via (A.7), $K_B = L^n P + O_{\mathcal X}(B^{-d-\epsilon})$, and $e_{A_v h} L^n = e_h C(v) L^n = e_h L^n C(B^{-\gamma}v)$:
- Left side: $e_h L^n \sum_{k=0}^q \frac{B^{-k\gamma}}{k!} (v\cdot H)^k PF + O_{h,v}(n^{pm} B^{-d-\epsilon} + e^{-cn})$.
- Right side: $e_h L^n \sum_{k=0}^q \frac{B^{-k\gamma}}{k!} P((v\cdot \mathcal G)^k F) + O_{h,v}(n^{pm} B^{-(q+1)\gamma} + n^{pm} B^{-d-\epsilon} + e^{-cn})$, using $\|L^n\| \le C$.

Put $\Delta_k(v) := (v\cdot H)^k PF - P((v\cdot \mathcal G)^k F) \in E$ ($\Delta_0 = 0$). Since $(q+1)\gamma > d$ and $d + \epsilon > d$, testing the difference on the basis $h_1, \dots, h_r$ of $E^*$ gives
$$
\sum_{k=1}^q \frac{B^{-k\gamma}}{k!} L^n \Delta_k(v) = o_v(B^{-d}) \qquad (n \to \infty)
$$
for every $v \in \mathbb R^{\dim}$. Evaluating at $v = t w$ for $t = 1, 2, \dots, q$ and inverting the fixed $q \times q$ Vandermonde matrix separates every homogeneous degree $k \in \{1, \dots, q\}$ individually! For $k = 1$ (with $v = e_i$):
$$
L^n\big(H_i PF - P(\mathcal G_i F)\big) = o\big(B^{-(d-\gamma)}\big).
$$
By the finite-dimensional Jordan normal form of $L$ on $E$, every spectral component of $H_i PF - P(\mathcal G_i F)$ at $|\mu| \ge b^{-(d-\gamma)}$ must vanish. Setting $\mu = b^\gamma \lambda$ for any $|\lambda| \ge b^{-d}$ (so $|\mu| \ge b^{-(d-\gamma)}$) and using $P_{b^\gamma \lambda} H_i P = H_i P_\lambda$ (from (A.4)) proves $H_i P_\lambda F = P_{b^\gamma \lambda}(\mathcal G_i F)$.

*Step 4b (General boost-differentiable local $F$):* Now let $F$ be bounded local on $B_R$ with $|\Delta_{\epsilon,i} F| \le M$ on $C(\mathbb R^{\dim})$ for $0 < |\epsilon| \le 1$ and $\Delta_{\epsilon,i} F \to \mathcal G_i F$ pointwise on $C(\mathbb R^{\dim})$. Define the boost mollification $F_\delta(h) := \int \eta_\delta(w) F(A_w h)\,dw \in \mathcal F_{\rm sm}$ (default $0$ at $\delta_0$) for $\delta \in (0, 1)$. By Step 4a, $H_i P_\lambda F_\delta = P_{b^\gamma \lambda}(\mathcal G_i F_\delta)$. By commutativity of $A_w$ and dominated convergence (as $|\Delta_{\epsilon,i} F| \le M$),
$$
(\mathcal G_i F_\delta)(h) = \int \eta_\delta(w) (\mathcal G_i F)(A_w h)\,dw \qquad \forall h \in C(\mathbb R^{\dim}),
$$
which is supported on $B_{R+1}$ and uniformly bounded by $M$. For **every** state $h \in \Omega_a \cup \{\delta_0\}$, writing $g := b^\alpha (T_{0,t_b} h)(\cdot/b)$, Fubini and Lemma A.1 (with $R_1 = R+2$) give
$$
\big|K_b F_\delta(h) - K_b F(h)\big| \le \|F\|_\infty \sup_{|w|\le\delta} \big\|\mathcal L((A_w g)|_{B_{R_1}}) - \mathcal L(g|_{B_{R_1}})\big\|_{\rm TV} \longrightarrow 0 \quad (\delta \downarrow 0),
$$
and identically $|K_b(\mathcal G_i F_\delta)(h) - K_b(\mathcal G_i F)(h)| \to 0$ at every state $h$. Since $F_\delta$ and $\mathcal G_i F_\delta$ are uniformly bounded and supported on $B_{R+1}$, relative compactness of $K_b$ (Track 159 Corollary 7.2) upgrades pointwise convergence at every state to norm convergence in $\mathcal X_{s,m}$: $K_b F_\delta \to K_b F$ and $K_b(\mathcal G_i F_\delta) \to K_b(\mathcal G_i F)$. Applying the bounded projections $P_\lambda = (L|_{E_\lambda})^{-1} P_\lambda K_b$ and $P_{b^\gamma \lambda} = (L|_{E_{b^\gamma \lambda}})^{-1} P_{b^\gamma \lambda} K_b$ yields $H_i P_\lambda F = P_{b^\gamma \lambda}(\mathcal G_i F)$. $\square$

---

### A.4. Unconditional Boost-Invariance via a 5-Line $M_1 F$ Proof and Exact Payoff

We now prove a result strictly cleaner and more general than Track 163 Theorem 2.5 (requiring **zero** translation decay $a_1 > 0$ and **zero** mollification $\phi_\epsilon * F$ on the entire range $d < z$, which covers both $d = 1$ and $d = \beta$ in 1+1D and 2+1D!).

**Theorem A.2 (Unconditional Boost-Invariance of All Affine-Quotient Projections).**
1. *(Zero-dependency $M_1 F$ proof, all $d < z$):* *Let $0 < d < \min(s, z)$ (covering $d = \beta = 11/9 < 29/18$ in 2+1D and $d = \beta_{1D} = 1 < 3/2$ in 1+1D). For **every** bounded Borel affine-invariant local test $F$ supported on any ball $B_R$,*
   $$
   H_i (P_{\ge d} F) = 0 \qquad (i = 1, \dots, \dim), \tag{A.11}
   $$
   *i.e., $P_{\ge d} F$ is unconditionally boost-invariant ($\mathcal G_v(P_{\ge d} F) \equiv P_{\ge d} F$).*
2. *(Extended range $d < z + a_1$, repairing Track 163 Theorem 2.5):* *For every bounded Borel affine-invariant local test $F$ and every $|\lambda| \ge b^{-d}$ with $d < \min(s, z + a_1)$ (where $a_1 > 0$ is the unconditional cone-coalescence gap of Track 159 §7.2), $H_i(P_\lambda F) = 0$ for all $i$.*

*Proof.*
1. Put $G := M_1 F$. By Track 162 Theorem 1, $M_1$ is bounded on $\mathcal X_{s,m}$ and $P G = P M_1 F = PF$ because $d < \min(s, z)$. By scaling $S_B M_1 = M_{B^{-z}} S_B$, we have the exact identity
   $$
   K_B G = M_{1-B^{-z}} S_B M_1 F = M_{1-B^{-z}} M_{B^{-z}} S_B F = M_1 (S_B F) \qquad (\forall B \ge 1).
   $$
   By shear and translation invariance of $D_{0,1}$ at duration $t = 1$,
   $$
   T_{0,1}(A_v h)(y) \stackrel{\rm law}{=} (T_{0,1} h)(y + (1 - 1)v) + v\cdot y = (T_{0,1} h)(y) + v\cdot y \pmod{\text{const}}
   $$
   jointly in $y \in \mathbb R^{\dim}$. Since $F$ is affine-invariant on $B_R$, $S_B F$ is bounded affine-invariant on $B_{R/B} \subset B_R$ with $\|S_B F\|_\infty = \|F\|_\infty$, so $(K_B G)(A_v h) = (M_1 S_B F)(A_v h) = (M_1 S_B F)(h) = (K_B G)(h)$ **identically** for every linearly lower-bounded continuous $h$ and every $v \in \mathbb R^{\dim}$! Moreover, since $S_B F$ is supported on $B_R$ with uniform bound $\|F\|_\infty$, the cutoff estimate (A.7) at duration $t = 1$ applies identically to $K_B G = M_1(S_B F)$. Applying $K_B G = L^n P G + O_{\mathcal X}(B^{-d-\epsilon}) = L^n PF + O_{\mathcal X}(B^{-d-\epsilon})$ at $(A_v h)[J]$ and $h[J]$ ($B = b^n$, $J = n^p$) and using $e_{A_v h} = e_h C(v)$ gives
   $$
   e_h\big(C(v) - I\big) L^n PF = O_{h,v}(n^{pm} B^{-d-\epsilon} + e^{-cn}) = o_{h,v}(B^{-d}).
   $$
   Testing on the basis $\{h_j\}$ of $E^*$ yields $\sum_{k=1}^q \frac{1}{k!}(v\cdot H)^k L^n PF = o_v(B^{-d})$. Vandermonde interpolation in $v$ extracts $k = 1$: $H_i L^n PF = o(B^{-d})$. By (A.4), $H_i L^n = B^{-\gamma} L^n H_i$, so $L^n(H_i PF) = o(B^{-(d-\gamma)})$. Because $H_i(E_{\ge d}) \subset E_{\ge d-\gamma}$, Jordan normal form forces $H_i PF = 0$.
2. For $d < \min(s, z + a_1)$ (covering e.g. $\Delta = z$), convolve $F$ with a **compactly supported** smooth bump $\psi_\epsilon \in C_c^\infty(B_\epsilon)$ ($\int \psi_\epsilon = 1$, replacing Track 163's unbounded Gaussian $\phi_\epsilon$): $F_\epsilon(h) := \int \psi_\epsilon(y) F(\tau_y h)\,dy$ on $\Omega_a$ ($0$ at $\delta_0$). Then $F_\epsilon$ is bounded, affine-invariant, local on $B_{R+\epsilon}$, and $C^\infty$ under boosts with $\mathcal G_i F_\epsilon = \nabla_i F_\epsilon = -\int (\partial_i \psi_\epsilon)(y)(\tau_y F - F)\,dy$. By Track 162 Theorem 2 (since the lowest nonconstant eigenvalue has $\mathrm{Re}\,\Delta \ge a_1$), every left eigenfunctional with $\mathrm{Re}\,\Delta' < 1 + a_1$ is strictly translation-invariant, so $P_{b^\gamma\lambda}(\tau_y F - F) = 0$ whenever $\mathrm{Re}(\Delta - \gamma) < 1 + a_1$ (i.e. $\mathrm{Re}\,\Delta < 1 + \gamma + a_1 = z + a_1$). Thus Theorem A.1(4) gives $H_i P_\lambda F_\epsilon = P_{b^\gamma\lambda}(\nabla_i F_\epsilon) = 0$. Sending $\epsilon \downarrow 0$ via Lemma A.1 and Track 159 Corollary 7.2 gives $K_b F_\epsilon \to K_b F$ in $\mathcal X_{s,m}$, hence $P_\lambda F_\epsilon \to P_\lambda F$ and $H_i P_\lambda F = 0$. $\square$

**Corollary A.3 (Exact Payoff of the Closed Galilean Ladder in 1+1D and 2+1D).**
1. *(Precision range of Track 163 Proposition 1.3):* For $0 < d < \min(s, 1+\gamma, 3\gamma)$ (fixing Track 163's upper cap from $3\gamma$ to $\min(1+\gamma, 3\gamma)$ as required by Track 159 §6.2 line 533), whole-ball (TI) strictly past $d$ holds if and only if $\mathcal N_d = 0$ (using Track 159 §6.2 Steps 1–2 for $d \le \beta$).
2. *(1+1D — Track 163 Corollary 3.3 is now unconditional):* Combining Track 163 Theorem 3.2 ($\mathcal N_{1/2+\varepsilon} = 0$, verified `PASS` in Track 175 §1.6) with Theorem A.1(3), **every** $\Phi \in \mathcal N_{1+\varepsilon}$ is boost-invariant ($H\Phi = 0$). Hence 1+1D (TI) strictly past $\beta_{1D} = 1$ holds iff there is no nonzero boost-invariant tilt-null joint eigenvector with $1/2 + \varepsilon < \mathrm{Re}\,\Delta \le 1$.
3. *(2+1D — Unconditional affine-quotient reduction + conditional full-space ladder kill):*
   - **Unconditionally (before clearing $d = 1$):** By Theorem A.2(1), the entire affine-quotient obstruction space $E_{\rm aff}^{\le \beta} := \mathrm{span}\{P_{\ge \beta} F : F \text{ bounded centered affine-invariant on } B_1\}$ satisfies $E_{\rm aff}^{\le \beta} \subset \mathcal N_\beta \cap \ker H_1 \cap \ker H_2$.
   - **On the full tilt-null space $\mathcal N_\beta$:** Every $\Phi \in \mathcal N_\gamma$ ($\mathrm{Re}\,\Delta \le 11/18$) is unconditionally boost-invariant. Every non-boost-invariant $\Phi \in \mathcal N_\beta$ with $1 < \mathrm{Re}\,\Delta \le 11/9$ maps via $H_i$ to a nonzero boost-invariant element of $\mathcal N_{\Delta - \gamma}$ with $\mathrm{Re}(\Delta - \gamma) \in (7/18, 11/18] \subset (0, 1)$. Consequently, once Milestone 1 ($\mathcal N_1 = 0$, e.g. via Track 162 Theorem 11's sublogarithmic static variance bound) — or even $\mathcal N_\gamma = 0$ — is proved, **every non-boost-invariant tilt-null mode in $(1, 11/9]$ is immediately killed**, leaving **only boost-invariant ($\mathcal G_v \Phi \equiv \Phi$) tilt-null eigenvectors** in $(1, 11/9]$.

---

## Part B · Attack on Boost-Invariant Tilt-Null Eigenvectors in $(1, 11/9]$

We now put maximum mathematical firepower onto the irreducible obstruction class isolated by Part A: a hypothetical nonzero joint eigenvector $\Phi \in E_\Delta \subset \bigcap_{s} \mathcal X_{s,m(s)}$ satisfying
$$
K_c \Phi = c^{-\Delta} \Phi \quad (\forall c > 1), \qquad 1 < \mathrm{Re}\,\Delta \le \beta = \frac{11}{9}, \qquad J\Phi = 0, \qquad H_1 \Phi = H_2 \Phi = 0, \tag{B.0}
$$
together with a dual left eigenfunctional $\ell \in E_\Delta^*$ ($\ell S_c = c^{-\Delta}\ell$, $\ell M_t = \ell$ by Track 162 Theorem 1, and $\ell R_x = \ell$ under Milestone 1 by Track 162 Theorem 2).

### B.1. Exact Pointwise Classification of Boost-Invariance and the Relativization Reality Checks

**Proposition B.1 (Parabolic Conjugation Characterization of $\mathcal G_v \Phi \equiv \Phi$).** *Define the parabolic lift $\widetilde h(x) := h(x) + \frac{1}{2}|x|^2$ on continuous linearly lower-bounded anchored profiles $h$, and for any finite well list $(z_0, \dots, z_k; p_0, \dots, p_k)$ define the parabolic prices $\widetilde p_j := p_j + \frac{1}{2}|z_j|^2$. Then:*
1. *For every $v \in \mathbb R^{\dim}$, $\widetilde{A_v h} = \tau_v \widetilde h$ identically modulo constants. Hence $\Phi \in E$ is boost-invariant ($H_i \Phi = 0$ for all $i$) if and only if $\widetilde\Phi(\widetilde h) := e_{\widetilde h - \frac{1}{2}|\cdot|^2}(\Phi)$ is **translation-invariant**: $\widetilde\Phi(\tau_v \widetilde h) = \widetilde\Phi(\widetilde h)$ for all $v \in \mathbb R^{\dim}$.*
2. *On finite well lists $h_{z,p}$ (evaluated via steep-well approximation as in Track 162 §7), $A_v$ maps $(z_j, p_j) \mapsto (z_j - v, p_j + v\cdot z_j)$ modulo constants, leaving all relative positions $z_j - z_0$ and all relative parabolic prices $\widetilde p_j - \widetilde p_0$ invariant. Hence a boost-invariant $\Phi$ evaluated on finite well lists depends solely on $\{(z_j - z_0,\ \widetilde p_j - \widetilde p_0)\}_{j=1}^k$.*
3. *Under ordinary time evolution $M_t$ ($t \ge 0$), defining the $t$-boost $(A_v^{(t)} h)(x) := h(x + tv) - h(tv) + v\cdot x$, we have $T_{0,t}(A_v^{(1+t)} h) \stackrel{\rm law}{=} A_v(T_{0,t} h)$ modulo constants, and $S_{t^{-\xi}} A_v^{(t)} = A_{t^{\xi\gamma}v} S_{t^{-\xi}}$. Hence every boost-invariant $\Phi \in E_\Delta$ satisfies*
   $$
   (M_t \Phi)(h) = (1+t)^{-\xi\Delta}\Phi\big(S_{(1+t)^{-\xi}} h\big), \qquad (M_t \Phi)\big(A_v^{(1+t)} h\big) = (M_t \Phi)(h) \qquad (\forall t \ge 0,\ \forall v \in \mathbb R^{\dim}). \tag{B.1}
   $$

*Proof.* Direct algebra: $(A_v h)(x) + \frac{1}{2}|x|^2 = h(x+v) - h(v) + v\cdot x + \frac{1}{2}|x|^2 = \widetilde h(x+v) - \widetilde h(v) = (\tau_v \widetilde h)(x)$. On steep wells $h^{(M)}(x) = \min_j(p_j + M|x - z_j|)$, $(A_v h^{(M)})(x)$ has minima at $x_j = z_j - v$ with values $p_j + v\cdot(z_j - v) \equiv p_j + v\cdot z_j \pmod{\text{const}}$, and $(p_j + v\cdot z_j) + \frac{1}{2}|z_j - v|^2 = \widetilde p_j + \frac{1}{2}|v|^2$. For (3), shear invariance gives $T_{0,t}(A_v^{(1+t)} h)(y) \stackrel{\rm law}{=} (T_{0,t} h)(y + (1+t)v - tv) + v\cdot y = (T_{0,t} h)(y + v) + v\cdot y = A_v(T_{0,t} h)(y)$ modulo constants; taking expectations and using $\Phi \circ A_v = \Phi$ gives (B.1). $\square$

**Two sharp reality checks constraining any valid exclusion proof in $(1, 11/9]$:**
1. *Passive-scalar relativization (`C1a/C1b`, calibrated with Track 174 §4.5):* Wave-2 Red Team Track 174 §4.5 showed that Track 165's passive-scalar models `C1a/C1b` are **not** counterexamples to single-scalar (TI) (because $h$-only observables form a closed $K_b$-invariant subspace, Lemma 7.5 fails for the pair $(h,\psi)$, `C1a` has $\psi \notin L^2$, `C1b`'s noise covariance requires $|x-y|^{-(z-2\alpha_\psi)}$ with $\alpha_\psi < 29/36$, and $\Phi_{\rm curv}^{(\psi)}$ is not doubly affine-invariant). Nevertheless, the **relativization lesson** stands: on the pair $(h,\psi)$, $\Phi_{\rm curv}^{(\psi)}$ at $\Delta = 43/36$ or $6/5 \in (1, 11/9)$ is boost-invariant under $(h,\psi) \mapsto (A_v h, \tau_v \psi)$, tilt-null for $h$-tilts, short-range-correlating, and non-conserved ($q_t > 0$). Hence any proof excluding (B.0) must use that $\Phi$ (and its dual $\ell$) is **determined by $h$-observables alone** (height–geodesic self-coupling).
2. *The genuine single-scalar modes at $\Delta = z$:* In **true** single-scalar FPP, the curvature eigenfunctions $G_{ij}(h) := \partial_{x_i}\partial_{x_j}|_{x=0}\mathbb E[T_{0,1}h(x) - T_{0,1}h(0)]$ at $\Delta = z = 1+\gamma$ ($29/18$ in 2+1D, $3/2$ in 1+1D) are **genuine, nonzero, boost-invariant** ($G_{ij}(A_v h) = G_{ij}(h)$ because $T_{0,1}(A_v h) \stackrel{\rm law}{=} T_{0,1}h + v\cdot\mathrm{id}$!), **tilt-null** ($J G_{ij} = 0$) eigenfunctions of $K_c$ (note: as Track 174 §4.2 emphasized, $G_{ij}$ is boost-invariant and tilt-covariant, *not* pointwise affine-invariant, and its dual is *not* $\partial_c \mathcal L(H^0 + \frac{c}{2}|x|^2)$!). What separates $(1, 11/9]$ (under Milestone 1) from $G_{ij}$ at $\Delta = z$ are three properties that hold on $(1, 11/9]$ and fail for $G_{ij} = \partial_j U_i$: (i) exact ordinary-time stationarity $\ell M_t = \ell$ (Track 162 Theorem 1, $d < z$); (ii) exact dual translation-invariance $\ell R_x = \ell$ (Track 162 Theorem 2); and (iii) strictly positive innovation density $q_t(\Phi) > 0$ (Track 162 Theorem 10, whereas $q_t(G_{ij}) = 0$).

---

### B.2. The Dual Galilean Tower (Raising Ladder on Left Eigenfunctionals)

While $H_i$ lowers right dimension $\Delta \mapsto \Delta - \gamma$ (killing non-boost-invariant right eigenvectors), its adjoint $H_i^*$ raises left dimension $\Delta \mapsto \Delta + \gamma$ and forces an **infinite, strictly non-degenerate, ordinary-time-stationary tower** above every translation-invariant left eigenfunctional.

**Theorem B.2 (Dual Galilean Tower — Unconditional).** *Let $\ell \in E_\Delta^*$ be any nonzero translation-invariant left eigenfunctional of $K_b$ with $0 \le \mathrm{Re}\,\Delta < z$ (so $\ell M_t = \ell$ by Track 162 Theorem 1 and $\ell R_x = \ell$; recall this holds unconditionally for all $\mathrm{Re}\,\Delta \le 1$, and for all $\mathrm{Re}\,\Delta \le \beta$ under Milestone 1). For every integer $k \ge 0$ and every multi-index $\mathbf k$ of order $k$, define $\ell_{\mathbf k} := (H^*)^{\mathbf k}\ell$ on a deep space $\mathcal X_{s', m'}$ with $s' > d' > \mathrm{Re}\,\Delta + k\gamma$ (using Track 162 Theorem 4's consistency across cutoffs and Theorem A.1 at cutoff $d'$). Then:*
1. *(Exact scaling & translation invariance):* *$\ell_{\mathbf k} \in (E'_{\Delta + k\gamma})^*$, $\ell_{\mathbf k} K_c = c^{-(\Delta + k\gamma)}\ell_{\mathbf k}$ for all $c > 1$, and $\ell_{\mathbf k} R_x = \ell_{\mathbf k}$ for all $x \in \mathbb R^{\dim}$.*
2. *(Exact ordinary-time stationarity beyond $z$):* *For **every** $k \ge 0$ and **every** $t \ge 0$ (even when $\mathrm{Re}\,\Delta + k\gamma \ge z$, bypassing Track 162 Theorem 1's cutoff $d < z$!),*
   $$
   \ell_{\mathbf k} M_t = \ell_{\mathbf k}, \qquad \ell_{\mathbf k} S_c = c^{-(\Delta + k\gamma)} \ell_{\mathbf k} \qquad (\forall c > 0). \tag{B.2}
   $$
3. *(Strict directional non-degeneracy):* *For every nonzero vector $v \in \mathbb R^{\dim} \setminus \{0\}$ and every $k \ge 0$,*
   $$
   (v \cdot H^*)^k \ell \ne 0. \tag{B.3}
   $$
   *In particular, any extraneous eigenvalue $\Delta \in (1, 11/9]$ (under Milestone 1) generates an infinite arithmetic progression of eigenvalues $\Delta + k\gamma$ ($k = 0, 1, 2, \dots$) of $K_b$, each carrying strictly non-boost-invariant right eigenvectors for $k \ge 1$.*

*Proof.* We prove the induction step $\ell \mapsto \ell_i := H_i^* \ell$ assuming $\ell \ne 0$, $\ell R_x = \ell$, $\ell M_t = \ell$, and $\ell S_c = c^{-\Delta}\ell$; induction on $k$ yields all claims.

1. *Scaling and translation invariance:* By Theorem A.1(3)–(4) at cutoff $d' > \mathrm{Re}\,\Delta + \gamma$, $H_i$ maps $E'_{\Delta+\gamma} \to E'_\Delta$ and satisfies $H_i P'_{\Delta+\gamma} F = P'_\Delta(\mathcal G_i F)$ on every bounded local $(\tau, \Theta)$-smooth test $F$ (obtained by convolving a bounded continuous cylinder with smooth compactly supported bumps in both translation $R_y$ and tilt $\Theta_w$). Thus $\ell_i(F) = \ell(\mathcal G_i F) = \partial_{v_i}|_{v=0}\ell(\mathcal G_v F)$ and $\ell_i K_c = c^{-(\Delta+\gamma)}\ell_i$. Because $R_x$ commutes with $\mathcal G_v$, $\ell_i(R_x F) = \partial_{v_i}|_{v=0}\ell(R_x \mathcal G_v F) = \partial_{v_i}|_{v=0}\ell(\mathcal G_v F) = \ell_i(F)$. Since $(\tau, \Theta)$-smooth bounded local tests span $E'_{\ge d'}$ (by the proof of Lemma A.0), $\ell_i R_x = \ell_i$.

2. *Exact ordinary-time stationarity (B.2):* Let $F$ be a bounded local $(\tau, \Theta)$-smooth test on $B_R$, and fix $t > 0$. By shear and translation covariance of $T_{0,t}$,
   $$
   \mathcal G_v(M_t F) = \Theta_v R_v M_t F = \Theta_v M_t R_v F = M_t\big(\Theta_v R_{(1-t)v} F\big).
   $$
   Because $v \mapsto \Theta_v R_{(1-t)v} F$ is $C^\infty$ in $\mathcal X_{s',m'}$ (supported on $B_{R+1+t}$ for $|v| \le 1$) and $M_t : \mathcal X_{s',m'} \to \mathcal X_{s',m'}$ is bounded linear (Track 162 Theorem 1, valid for every $s'$), $v \mapsto \mathcal G_v(M_t F)$ is $C^\infty$ in $\mathcal X_{s',m'}$ with derivative $\mathcal G_i(M_t F) = M_t(D_i F + (1-t)\nabla_i F)$. Moreover, $K_B(M_t F) = M_{1+(t-1)B^{-z}}(S_B F)$ satisfies both exact boost covariance and the cutoff-at-infinity bound (A.7) (uniformly for duration $1 + (t-1)B^{-z} \in [1/2, 1+t]$). Hence Step 4a of Theorem A.1 applies verbatim to $G = M_t F$, giving
   $$
   H_i P'_{\Delta+\gamma}(M_t F) = P'_\Delta\big(M_t(D_i F + (1-t)\nabla_i F)\big).
   $$
   Applying $\ell$ and using $\ell M_t = \ell$ and $\ell \nabla_i = 0$ (translation invariance!) yields
   $$
   \ell_i(M_t F) = \ell\big(M_t(D_i F + (1-t)\nabla_i F)\big) = \ell(D_i F) = \ell(\mathcal G_i F) = \ell_i(F).
   $$
   Since such $F$ span $E'_{\ge d'}$ and $M_t$ is bounded, $\ell_i M_t = \ell_i$ on $\mathcal X_{s',m'}$. Then $\ell_i K_c = \ell_i M_{t_c} S_c = \ell_i S_c$ gives $\ell_i S_c = c^{-(\Delta+\gamma)}\ell_i$ for $c > 1$, hence for all $c > 0$ by ratios.

3. *Strict directional non-degeneracy (B.3):* Suppose $(v\cdot H^*)\ell = 0$ for some $v \in \mathbb R^{\dim} \setminus \{0\}$. For every $(\tau, \Theta)$-smooth bounded local test $F$ on $B_1$ and every $u \in \mathbb R$, $\mathcal G_{uv} F$ is also $(\tau, \Theta)$-smooth bounded local (on $B_{1+|u||v|}$), so by translation invariance of $\ell$,
   $$
   \partial_u \ell(\Theta_{uv} F) = \partial_u \ell(\mathcal G_{uv} F) = \big((v\cdot H^*)\ell\big)(\mathcal G_{uv} F) = 0 \qquad (\forall u \in \mathbb R).
   $$
   Integrating from $0$ to $t$ gives $\ell(\Theta_{tv} F) = \ell(F)$ for all $t \in \mathbb R$. By Track 162 Theorem 4, the restriction $\ell|_{B_1}$ is a finite complex Borel measure with density $Z_1 \in L^p(\mu_1)$; approximating any bounded continuous cylinder on $B_{1/2}$ by $(\tau, \Theta)$-mollifications on $B_1$ and applying dominated convergence and the monotone class theorem yields $\ell_{1/2}(\Theta_{tv} F) = \ell_{1/2}(F)$ for **every** bounded Borel $F$ on $B_{1/2}$ and all $t \in \mathbb R$. Fix $e := \frac{1}{4}\frac{v}{|v|} \in B_{1/2}$, set $s_v(h) := (h(e) - h(0))/|v|$ (so $s_v(h + 4tv\cdot\mathrm{id}) = s_v(h) + t$), and write $\pi_v h(x) := h(x) - 4 s_v(h) \frac{v\cdot x}{|v|}$. For every Borel set $A$ of $\pi_v h$, the pushforward
   $$
   \nu_A(B) := \ell_{1/2}\big(\{h : \pi_v h \in A,\ s_v(h) \in B\}\big)
   $$
   is a **finite** complex Borel measure on $\mathbb R$ invariant under all translations $B \mapsto B - t$, hence $\nu_A \equiv 0$. Since these product sets generate the Borel $\sigma$-algebra of $C(B_{1/2})/\mathbb R$, $\ell_{1/2} \equiv 0$. Scaling $\ell S_c = c^{-\Delta}\ell$ gives $\ell_R \equiv 0$ for all $R > 0$, contradicting $\ell \ne 0$. $\square$

*(Remark on passive-scalar compatibility:* Model `C1b` also possesses the raised tower $\partial_v^{\mathbf k}\ell_\psi^v$ at $\Delta + k\gamma$ obeying (B.2)–(B.3), confirming that Theorem B.2 is a rigid structural constraint rather than an exclusion by itself.)*

---

### B.3. Weapon (i): Track 162 Theorem 6 (Signed Virial Identity) on Boost-Invariant / Tilt-Null Modes

Because Track 162 Theorem 6 acts on min-type functionals $\min_{y \in K}\{a H(e^l y) + g(y)\}$ of the single scalar $h$ alone — which **completely determine** $\ell$ in single-scalar FPP (Track 162 §5) while annihilating any passive-scalar perturbation $\ell_\psi$ — it is a genuine single-scalar weapon. Applying it together with Theorem B.2 yields exact constraints on geodesic positions, the entire dual tower, and one-point height marginals.

**Theorem B.3 (Signed Geodesic-Response Vanishing and Two-Point Differential Virial Identity).** *Let $\ell \in E_\Delta^*$ be a translation-invariant, tilt-null left eigenfunctional with $0 < \mathrm{Re}\,\Delta \le \beta$ (so $\ell(1) = 0$, $\ell(U_i) = 0$, $\ell(b_t) = 0$, $\ell M_t = \ell$, and $\ell R_x = \ell$). Then:*
1. *(Exact vanishing of spin-1 geodesic response and all $k \ge 1$ column virial invariants):* *For every $t > 0$ and $i \in \{1, \dots, \dim\}$, the stationary backward ray position $Z_t$ satisfies*
   $$
   [Z_{t,i}]_\ell = -t\,\ell(U_i) = 0. \tag{B.4}
   $$
   *Moreover, on the single column $g(y) = D_{0,t}(y,0)$, the column invariants $(M, A, B)$ of Track 162 (14) satisfy $\xi(2+\Delta) M_\ell(1) = \alpha A_\ell(1)$, $B_\ell(t) \equiv 0$, and **vanish identically** on the entire $k \ge 1$ dual Galilean tower:*
   $$
   M_{\ell_{\mathbf k}}(t) = A_{\ell_{\mathbf k}}(t) = B_{\ell_{\mathbf k}}(t) \equiv 0 \qquad (\forall |\mathbf k| \ge 1,\ \forall t > 0). \tag{B.5}
   $$
2. *(Exact two-point differential virial identity):* *Under the short-slab inputs of `response.tex` §§1–3, for every $y \in \mathbb R^{\dim}$ and every $\Psi \in C^\infty(\mathbb R)$ with $\Psi' \in C_c^\infty(\mathbb R)$ (and for all polynomials $\Psi(u) = u^p$, $p \ge 1$, by moment truncation),*
   $$
   \Delta \big[\Psi(H(y))\big]_\ell = \lim_{h\downarrow 0} \Big[\Psi'(H(y))\Big(y \cdot \frac{y - X_h(y)}{h} - \alpha H(y)\Big)\Big]_\ell, \tag{B.6}
   $$
   *where $X_h(y)$ is the time-$(-h)$ predecessor of the stationary backward geodesic from $y$. In particular,*
   $$
   \lim_{h\downarrow 0}\Big[y\cdot\frac{y - X_h(y)}{h}\Big]_\ell = 0, \qquad \Big(\frac{\Delta}{2} + \alpha\Big)\big[H(y)^2\big]_\ell = \lim_{h\downarrow 0}\Big[H(y)\,y\cdot\frac{y - X_h(y)}{h}\Big]_\ell. \tag{B.7}
   $$

*Proof.*
1. For the tilted signed law $\ell^v(F) := \ell(\Theta_v F)$ (with derivatives $\partial_v^{\mathbf k}|_{v=0}\ell^v = \ell_{\mathbf k}$ by translation invariance of $\ell$), compute $f_{\ell^v}(0,1) = [\min_x \{H(x) + v\cdot x + D_{0,t}(x,0)\}]_\ell$ in two ways. First, differentiating under the minimum via the envelope theorem (uniqueness of $Z_t$ under $\mu$ and local $L^p$-densities $Z_R$) gives $\partial_{v_i}|_{v=0} f_{\ell^v}(0,1) = [Z_{t,i}]_\ell$. Second, completing the square $x = x' - tv$ and using shear invariance of $S_{0,t}$ yields
   $$
   \mathbb E\big[T_{0,t}(h + v\cdot\mathrm{id})(0) - h(0)\big] = b_t(\tau_{-tv} h) + \big(h(-tv) - h(0)\big) - \frac{t}{2}|v|^2.
   $$
   Pairing with $\ell$ and using $\ell R_{-tv} = \ell$, $\ell(1) = 0$, and Track 162 Corollary 5 ($Ph(x) = x\cdot U$) gives $B_{\ell^v}(t) = B_\ell(t) - t v\cdot\ell(U) = 0$ identically in $v$. Comparing first derivatives proves $[Z_{t,i}]_\ell = -t\ell(U_i) = 0$ (note: for $\ell = \mu_j$ at $\Delta = \gamma$, this recovers $[Z_{t,i}]_{\mu_j} = -t\delta_{ij}$; for tilt-null $\ell$, it kills the spin-1 ray response identically). Likewise, under $h \mapsto h + v\cdot\mathrm{id}$, shear gives $Z_t^{(v)}(h) \stackrel{\rm law}{=} Z_t^{(0)}(\tau_{-tv}h) - tv$ and $D_{-t,0}(Z_t^{(v)}, 0) \stackrel{\rm law}{=} D_{-t,0}(Z_t^{(0)}(\tau_{-tv}h), 0) - v\cdot Z_t^{(0)}(\tau_{-tv}h) + \frac{t}{2}|v|^2$. Pairing with $\ell$ (using $\ell R_{-tv} = \ell$, $\ell(1) = 0$, $[Z_t]_\ell = 0$) gives $M_{\ell^v}(t) \equiv M_\ell(t)$ and $A_{\ell^v}(t) \equiv A_\ell(t)$ identically in $v$; differentiating in $v$ yields (B.5). (The relation $\xi(2+\Delta)M_\ell(1) = \alpha A_\ell(1)$ is Track 162 (14) with $B_\ell = 0$.)
2. Apply Track 162 Theorem 6 (eq. (13), verified `PASS-WITH-MINOR-FIXES` in Track 174 §1.5; note that the minor fix F162-2 vanishes here because $\ell(C) = 0$!) to the two-point compact set $K = \{0, y\}$ with $l = 0, a = 1$ and prices $g(0) = s \in [-M, M]$, $g(y) = 0$. Since $H(0) = 0$, the winner is $Y = y$ when $H(y) < s$ and $Y = 0$ when $H(y) > s$ (the boundary $H(y) = s$ has $\mu$-measure zero, hence $|\ell|$-measure zero). Thus Track 162 (13) reads, uniformly for $s \in [-M, M]$:
   $$
   \Delta \big[\min(s, H(y))\big]_\ell = \Big[\mathbf 1_{\{H(y) < s\}}\Big(y\cdot\frac{y - X_h(y)}{h} - \alpha H(y)\Big)\Big]_\ell + O_M(h^{\eta'}). \tag{B.8}
   $$
   Fix any $\psi = \Psi' \in C_c^\infty((-M, M))$ with $\Psi(u) = c + \int_{-M}^u \psi(s)\,ds$. Multiply (B.8) by $\psi'(s)$ and integrate over $s \in [-M, M]$ (Fubini holds by local $L^p$-densities $Z_R$ and finite moments of $H(y), X_h(y)$). Integration by parts gives, for every $u \in \mathbb R$:
   $$
   \int_{-M}^M \psi'(s)\min(s, u)\,ds = -\int_{-M}^{\min(u, M)} \psi(s)\,ds = -(\Psi(u) - c),
   \qquad
   \int_{-M}^M \psi'(s)\mathbf 1_{\{u < s\}}\,ds = -\psi(u) = -\Psi'(u).
   $$
   Since $\ell(c) = 0$, cancelling the minus sign and sending $h \downarrow 0$ yields (B.6). Approximating $u^p$ by smooth cutoffs (using polynomial moments of $H(y)$, $X_h(y)$, and $Z_R$) gives (B.7) at $p = 1, 2$ (with $[H(y)]_\ell = 0$ by Track 162 Corollary 5). $\square$

*(Exact sanity checks and honest limitation of Theorem B.3:)*
- **Checks:** On $\mu$ ($\Delta = 0$) in 1+1D Brownian motion ($\alpha = 1/2$, $y = 1$), given $B(1) = u$, the left slope on $[0,1]$ is $u$ and the right slope on $[1,\infty)$ is $0$, so the average local slope is $\frac{1}{2} u = \alpha B(1)$ and both sides of (B.6) vanish. On $\mu_1$ ($\Delta = 1/2$) and $\mu_{11}$ ($\Delta = 1$) in 1+1D BM, under $\mu^v$ the average local slope given $H^v(1) = u$ is $\frac{1}{2}(u+v)$, so $\partial_v^k|_{v=0}\mathbb E[\Psi'(Z+v)\frac{v}{2}] = \frac{k}{2}\mathbb E[\Psi^{(k)}(Z)] = \Delta[\Psi(B(1))]_{\mu^{(k)}}$, matching (B.6) exactly!
- **Why Theorem B.3 alone does NOT exclude $\Delta \in (1, 11/9]$:** Consider the **non-stationary** static Feldman–Hájek perturbation $H_\epsilon = B_\alpha + \sqrt\epsilon \widetilde B_H$ where $B_\alpha$ is fractional BM of roughness $\alpha$ and $\widetilde B_H$ is an independent fractional BM with $H = \alpha + \frac{\Delta}{2} \in (\alpha + \frac{\dim}{4}, 1)$ (so $\Delta \in (\dim/2, \beta)$). Its two-point covariance with increments at $y$ satisfies $\mathrm{Cov}(\widetilde B_H(y+s) - \widetilde B_H(y), \widetilde B_H(y)) = H |y|^{2H-2} y\cdot s + o(|s|)$, shifting the radial conditional velocity at $y$ by $\epsilon(H-\alpha)u = \epsilon\frac{\Delta}{2}u$. Hence the RHS of (B.6) evaluates to $\frac{\Delta}{2}\mathbb E[\Psi'(B_\alpha(y)) B_\alpha(y)] = \frac{\Delta}{2}\mathbb E[\Psi''(B_\alpha(y))]$, which equals $\Delta\,\partial_\epsilon|_{\epsilon=0}\mathbb E[\Psi(H_\epsilon(y))]$ **identically for every $\Delta \in (\dim/2, \beta)$**! Thus the signed virial identity (B.6) carries $\Delta$ explicitly and kills spin-1 geodesic responses, but **does not obstruct any $\Delta \in (1, 11/9]$ without invoking $M_t$-stationarity** (which is exactly what Theorem B.6 below exploits!).

---

### B.4. Weapon (ii): Exact Parabolic-Orbit Evaluation $h_A(x) = \frac{1}{2} x^\top A x$

We next evaluate a boost-invariant eigenvector $\Phi \in E_\Delta$ explicitly on the quadratic family $h_A(x) := \frac{1}{2} x^\top A x$ ($A$ real symmetric $\dim \times \dim$ with $A \succeq 0$, so $h_A \in \Omega_a$ with $N = 0$), and in particular the 1-parameter isotropic parabolic family $h_a(x) := \frac{a}{2}|x|^2$ ($a \ge 0$).

**Proposition B.4 (Exact Dynamics and Boost-Invariance on the Quadratic Orbit $h_A$).** *Let $\Phi \in E_\Delta$ satisfy $K_c \Phi = c^{-\Delta}\Phi$ and $H_i \Phi = 0$ ($i = 1,\dots,\dim$).*
1. *(Exact tilt-invariance on every quadratic state):* *Since $(A_v h_A)(x) = h_A(x) + ((A+I)v)\cdot x$ and $A + I \succ 0$ is invertible for all $A \succeq 0$, boost-invariance $\Phi \circ A_v = \Phi$ forces*
   $$
   \Phi\Big(\frac{1}{2} x^\top A x + w\cdot x\Big) = \Phi(h_A) \qquad (\forall A \succeq 0,\ \forall w \in \mathbb R^{\dim}). \tag{B.9}
   $$
2. *(Exact scaling, orbit equation, and boundary limits):* *Because $2 - \alpha = z$, parabolic rescaling acts on $h_A$ by $S_c^{\rm prof} h_A = h_{c^{-z} A}$, hence $S_{(1+t)^{-\xi}}^{\rm prof} h_A = h_{(1+t)A}$. Writing $\varphi(A) := \Phi(h_A)$, the Markov scaling identity (B.1) becomes*
   $$
   (M_t \Phi)(h_A) = (1+t)^{-\xi\Delta} \varphi\big((1+t) A\big) \qquad (\forall t \ge 0,\ \forall A \succeq 0), \tag{B.10}
   $$
   *with exact boundary limits (by Track 159 (33)–(34) and uniform nonnegativity $h_A \ge 0$):*
   $$
   \lim_{A \to 0} \varphi(A) = \Phi(0) \quad (\text{flat state}), \qquad \lim_{A \to +\infty I} \varphi(A) = \Phi(\delta_0) \quad (\text{point state}). \tag{B.11}
   $$
3. *(Exact closed-form mean profile on $h_A$):* *For every $t > 0$ and $A \succ -t^{-1} I$, the mean height profile $u_t(h_A; y) := \mathbb E[T_{0,t} h_A(y) - T_{0,t} h_A(0)]$ is **exactly quadratic**:*
   $$
   u_t(h_A; y) = \frac{1}{2} y^\top A(I + tA)^{-1} y. \tag{B.12}
   $$
   *Consequently, the genuine boost-invariant curvature eigenfunctions $G_{ij}(h) = \partial_{x_i}\partial_{x_j} u_1(h; 0)$ ($\Delta = z$) satisfy $G_{ij}(h_A) = [A(I+A)^{-1}]_{ij}$ and verify (B.10) identically at $\xi\Delta = 1$.*
4. *(Derivative at flat input vs. shock density):* *For any smooth bounded affine-invariant cylinder $F(h) = f((h(x_j))_j)$ on $B_1$ (with $\sum_j \partial_j f = 0$), differentiating along $h_a(x) = \frac{a}{2}|x|^2$ at $a = 0$ gives*
   $$
   \partial_a|_{a=0} \mathbb E\big[F(T_{0,t} h_a)\big] = \frac{1}{2}\mathbb E\Big[\sum_j \partial_j f\big((T_{0,t} 0(x_k))_k\big)\,\big(|Z_t(x_j)|^2 - |Z_t(x_1)|^2\big)\Big], \tag{B.13}
   $$
   *which vanishes off the multiple-origin event $\mathcal M_t$ and obeys the bound $O_F(W^2 (\log W)^C \mathbb P(\mathcal M_t)^{1-1/p})$ for every $p < \infty$. Under the codimension-1 shock-density hypothesis $\mathbb P(\mathcal M_t) \le C_\epsilon W^{-1+\epsilon}$ (proved in 1+1D by Track 163 Thm 3.4; `(H_sh)` in 2+1D), (B.13) is $O(W^{1+\epsilon})$, whereas a smooth parabolic derivative $\varphi'(0)$ of a spin-$0^+$ eigenfunction in (B.10) grows as $W^{z-\Delta}$. Since $z - \Delta > 1 \iff \Delta < \gamma$, this forces $\varphi'(0) = 0$ only for $\Delta < \gamma$ (already excluded under `(H_sh)` by Track 163 Cor. 4.1(3) repaired via Track 175 §1.5), and gives **no contradiction** on $[1, \beta]$, where $z - \Delta \in [\alpha, \gamma] = [7/18, 11/18] < 1$.*

*Proof.*
1. $(A_v h_A)(x) = \frac{1}{2}(x+v)^\top A(x+v) - \frac{1}{2} v^\top A v + v\cdot x = \frac{1}{2}x^\top A x + ((A+I)v)\cdot x$.
2. $(S_c^{\rm prof} h_A)(x) = c^\alpha \frac{1}{2} c^{-2} x^\top A x = \frac{1}{2} c^{-z} x^\top A x = h_{c^{-z} A}(x)$. Since $h_A \ge 0$, for every continuous $f$ on $B_J$, $\inf_{B_J}(h_A + f) \to \inf_{B_J}(0 + f)$ as $A \to 0$ and $\to f(0) = \inf_{B_J}(\delta_0 + f)$ as $A \to +\infty I$ uniformly with a common lower bound $0$; Track 159 (33)–(34) and $\Phi = b^\Delta K_b \Phi$ yield (B.11).
3. In $T_{0,t} h_A(y) = \inf_x \{\frac{1}{2}x^\top A x + \frac{1}{2t}|y-x|^2 + S_{0,t}(x,y)\}$, set $x = x' + (I+tA)^{-1} y$. Completing the square gives
   $$
   \frac{1}{2} x^\top A x + \frac{1}{2t}|y - x|^2 = \frac{1}{2t} (x')^\top (I + tA) x' + \frac{1}{2} y^\top A(I+tA)^{-1} y.
   $$
   Translating space by $-(I+tA)^{-1}y$ and applying a constant-velocity shear with velocity $v = -t^{-1}(y - (I+tA)^{-1}y) = -A(I+tA)^{-1}y$ gives $S_{0,t}(x' + (I+tA)^{-1}y, y) \stackrel{\rm law}{=} S_{0,t}(x', 0)$ jointly in $x'$ for each fixed $y$. Hence $T_{0,t} h_A(y) \stackrel{\rm law}{=} \frac{1}{2} y^\top A(I+tA)^{-1} y + T_{0,t} h_A(0)$ for each fixed $y$; taking expectations proves (B.12).
4. Differentiating $T_{0,t} h_a(x_j) = \inf_x\{\frac{a}{2}|x|^2 + D_{0,t}(x, x_j)\}$ at $a = 0$ via the envelope theorem gives $\frac{1}{2}|Z_t(x_j)|^2$ a.s.; subtracting $\frac{1}{2}|Z_t(x_1)|^2 \sum_j \partial_j f = 0$ proves (B.13), and Hölder with $|Z_t(x_j)| = O(W\log^C W)$ in all moments gives $O_F(W^2 (\log W)^C \mathbb P(\mathcal M_t)^{1-1/p})$. $\square$

*(Honest verdict on Weapon (ii):)* **The parabolic orbit $h_a$ cannot exclude $\Delta \in (1, 11/9]$.** First, every $O(2)$-representation with spin $\ne 0^+$ vanishes identically on $h_a$ (and odd spins vanish on all $h_A$). Second, even in the spin-$0^+$ sector, $T_{0,t} h_a$ is a random droplet rather than deterministic $h_{a/(1+at)}$, and even in the noiseless Hopf–Lax limit (where $T_{0,t} h_a = h_{a/(1+at)}$ *is* deterministic!), eq. (B.10) has the exact solution $\varphi_{\rm free}(a) = C\big(\frac{a}{1+a}\big)^{\xi\Delta}$ for **every** $\Delta > 0$! In random FPP, the non-boost-invariant spin-$0^+$ eigenfunction $C(h) = \partial_t b_t$ at $\Delta = \beta = 11/9$ explicitly realizes $\varphi_C(a) = \kappa b_1(h_a) + a b_1'(h_a)$ with $\varphi_C(0) \ne 0$, $\varphi_C'(0) = \frac{\kappa+1}{2}\mathbb E[|Z_1^{\rm flat}|^2] \ne 0$, and smooth behavior at $0$, confirming that (B.10) imposes no algebraic obstruction on $\Delta \in (1, 11/9]$.

---

### B.5. Weapon (iii): Two-Well / Multi-Well Evaluation, Lemma 7.5, Boost-Quotient Coupling, and Nonlinear Height-Drift Exclusion of All Additive Self-Similar / Feldman–Hájek Perturbations

#### B.5.1. Exact Boost-Reduced Two-Well Dynamics and Relation to Track 162 Theorem 8 & Lemma 7.5

By Proposition B.1(2), on any single well $\delta_z$ a boost-invariant $\Phi \in E_\Delta$ is constant: $\Phi(\delta_z) = \Phi(\delta_0)$. On any two-well state $h_{\{z_0, z_1\}, \{p_0, p_1\}}$, applying the midpoint boost $v = \frac{z_0 + z_1}{2}$ places the two wells symmetrically at $\pm \frac{d}{2}$ ($d := z_1 - z_0$) with price difference $s := \widetilde p_1 - \widetilde p_0 = p_1 - p_0 + \frac{1}{2}(|z_1|^2 - |z_0|^2)$, reducing $\Phi$ to a single function
$$
\psi(d, s) := \Phi(h_{d, s}), \qquad h_{d, s} := \delta_{-d/2} \wedge (s + \delta_{+d/2}),
$$
obeying $\psi(-d, -s) = \psi(d, s)$ and $\lim_{s\to\pm\infty}\psi(d, s) = \lim_{d\to 0}\psi(d, s) = \Phi(\delta_0)$.

**Proposition B.5 (Exact Two-Well Scaling Identity).** *Under parabolic rescaling $S_r^{\rm prof} h(x) = r^\alpha h(x/r)$, the symmetric two-well state satisfies $S_r^{\rm prof}(h_{d, s}) = h_{r d,\ r^\alpha s}$ (with $r = (1+t)^{-\xi} = W^{-1}$ shrinking separation $d \mapsto W^{-1} d$ and price gap $s \mapsto W^{-\alpha} s$). Hence every boost-invariant $\Phi \in E_\Delta$ obeys*
$$
\mathbb E\big[\Phi(T_{0,t} h_{d, s})\big] = (1+t)^{-\xi\Delta}\,\psi\big(W^{-1} d,\ W^{-\alpha} s\big), \qquad W := (1+t)^\xi, \tag{B.14}
$$
*and equivalently, for macroscopically separated wells at distance $W \hat d$ with price gap $W^\alpha \hat s$,*
$$
\mathbb E\big[\Phi(T_{0,t} h_{W\hat d,\ W^\alpha \hat s})\big] = W^{-\Delta}\,\psi(\hat d, \hat s). \tag{B.15}
$$
*(Sanity check on $G = \Delta_y u_1$ at $\Delta = z$: for small $|d| \ll 1$, the two paths from $\pm d/2$ to $0$ coalesce at time $O(|d|^z)$ with action difference $X_d = O(|d|^\alpha)$, putting the shock at distance $O(|d|^{-\gamma})$ with density $O(|d|^\gamma)$ and kink slope jump $|d|$, so $\psi_G(d, 0) = \dim - c|d|^{1+\gamma} = \dim - c|d|^z$. Plugging $d = W^{-1}$ into (B.14) gives $(1+t)^{-1}(\dim - c(1+t)^{-1}) = \dim(1+t)^{-1} - c(1+t)^{-2}$, matching the exact large-$t$ Laplacian decay of $T_{0,t} h_{1,0}$ to every power.)*

**Exact roles of Track 162 Theorem 8, Lemma 7.5, and Boost-Quotient Coupling:**
- *Multi-well visibility (Track 162 Theorem 8):* If $\psi(d, s)$ is nonconstant in $s$, integrating (B.15) against $\rho'(\hat s)$ immediately yields $\mathcal Q_r \asymp r^{\Delta - \gamma}$ in Track 162 (19)–(21); if $\psi(d, s) \equiv \Phi(\delta_0)$, Track 162 Theorem 8 proves there exists some $k$-well configuration ($k \ge 3$) whose exposed-well deletion shifts $\Phi$ nontrivially.
- *Why Lemma 7.5 alone cannot clear $(1, 11/9]$:* Track 159 Lemma 7.5 gives only a unit-scale positive-probability ($p(K,a) > 0$) coupling of two branches modulo constants on $B_1$, yielding a tiny contraction exponent $c_0 \ll 1$, and gives no signed control over the gap-weighted switch $\mathcal Q_r$ in Track 162 (25).
- *Boost-quotient coupling (Track 163 Open Problem 5):* Because every obstructing mode in $E_{\rm aff}^{\le \beta}$ is now rigorously proved to be **boost-invariant** (Theorem A.2), coupling two independent evolutions $T_{0,t} H^{(1)}, T_{0,t} H^{(2)}$ to agree **modulo a boost** $A_w$ ($H_t^{(2)} = A_w H_t^{(1)}$ on $B_{(\log W)^C}$ with $|w| \le W^{o(1)}$) with failure $O(W^{-c})$ excludes all $\mathrm{Re}\,\Delta < c$. Unlike agreement modulo constants (which hits an unavoidable hard barrier at $W^{-\gamma}$ due to $U_i$, Track 159 §7.4), boost-quotient coupling annihilates both $U_i$ ($\Delta = \gamma$) and $Q_{ij}$ ($\Delta = \beta$) and has its natural single-scalar floor at $\Delta_{\rm curv} = z = 29/18 > \beta$. However, executing such a coupling at rate $o(W^{-\beta})$ still requires coupling across a shock of probability $\Theta(W^{-1})$ with kink amplitude $W^{-\gamma}$ at TV error $o(W^{-11/18})$ — the exact same local shock-kink Palm problem `(H_bd(\theta))` of Track 163 §4.3.

---

#### B.5.2. The Exact Feldman–Hájek Equivalence Window $(\dim/2, \beta)$ and Unconditional Nonlinear Height-Drift Exclusion (Theorem B.6)

Why is the open dynamical window $(1, 11/9]$ in 2+1D — and identically $(1/2, 1]$ in 1+1D — qualitatively invisible to static correlation bounds and even to the two-point differential virial identity (B.6)?

For a self-similar isotropic rough Gaussian field $B_\alpha$ on $\mathbb R^{\dim}$ with variogram $|x|^{2\alpha}$ (spectral density $S_0(k) \asymp |k|^{-\dim - 2\alpha}$), consider perturbing its variogram by $\delta V(x) = \epsilon |x|^{2\alpha + \Delta}$, i.e., adding an independent fractional Gaussian field $\sqrt\epsilon \widetilde B_H$ of Hurst exponent $H = \alpha + \frac{\Delta}{2} \in (\alpha, 1)$ (so $\Delta = 2(H - \alpha) \in (0, \beta)$). The relative spectral perturbation is $\delta S(k)/S_0(k) \asymp |k|^{-\Delta}$, so the Fisher information (squared $L^2$-norm of the Radon–Nikodym martingale $Z_R = d\ell_R/d\mu_R$ on $B_R$) scales as
$$
\|Z_R\|_2^2 \asymp \mathrm{Vol}(B_R)\int_{|k| \ge 1/R} |k|^{-2\Delta}\,d^{\dim} k \asymp R^{\dim}\int_{1/R}^\infty k^{\dim - 1 - 2\Delta}\,dk.
$$
- **UV convergence ($k \to \infty$) holds iff $2\Delta > \dim \iff \Delta > \dim/2$!** For $\Delta \le \dim/2$, the perturbed law is mutually singular to $B_\alpha$ on $B_1$ (no $L^2(\mu_1)$ density $Z_1$ exists). For $\Delta \in (\dim/2, \beta)$ — i.e., **$(1/2, 1)$ in 1+1D** (Cheridito's $H \in (3/4, 1)$ theorem for $B + \sqrt\epsilon B_H$) and **$(1, 11/9)$ in 2+1D** ($H \in (8/9, 1)$) — Feldman–Hájek equivalence holds, yielding a genuine, $O(\dim)$-invariant, translation-invariant, tilt-null, $L^p$-all-finite scaling martingale $Z_R^{(\Delta)}$ with $\|Z_R^{(\Delta)}\|_2 = R^\Delta \|Z_1^{(\Delta)}\|_2$!
- **Why this static family CANNOT survive single-scalar min-plus FPP dynamics:** Unlike Track 165's passive scalar `C1b` (which decouples from geodesic selection) or the static virial identity (B.6) (which $B_\alpha + \sqrt\epsilon \widetilde B_H$ satisfies identically!), **single-scalar min-plus minimization strictly lowers the expected passage time under every independent additive self-similar roughness perturbation**, generating a strictly negative **sublinear** height drift that breaks $M_t$-stationarity (Track 162 Corollary 5)!

**Theorem B.6 (Nonlinear Height-Drift Exclusion of All Additive Self-Similar / Feldman–Hájek Perturbations — Unconditional, Both 1+1D and 2+1D).** *Assume the continuum axioms of Track 159 §1 in $\dim \in \{1, 2\}$, and let $H^0 \sim \mu$ be the true (non-Gaussian) stationary profile. Let $W$ be **any** centered, nonzero, isotropic (or more generally, satisfying $\inf_{|e|=1}\mathbb E[W(e)_+] > 0$, continuous in law on $S^{\dim-1}$) stationary-increment random field on $\mathbb R^{\dim}$ independent of $(H^0, D)$, satisfying exact self-similarity $W(cx) \stackrel{\rm law}{=} c^H W(x)$ with $\alpha < H < 1$ and sublinear tail growth $|W(x)| \le U_W(1+|x|)^{H'}$ for some $H' \in (H, 1)$ with $\mathbb E[U_W^2] < \infty$ (in particular, any isotropic fractional Brownian motion $\widetilde B_H$ with $\alpha < H < 1$). Set $\Delta := 2(H - \alpha) \in (0, \beta)$. Then there exists a constant $c_W > 0$ such that for all $t > 0$ and all $\epsilon \in (0, 1)$,*
$$
\mathbb E\big[T_{0,t}(H^0 + \sqrt\epsilon W)(0)\big] - \mathbb E\big[T_{0,t} H^0(0)\big] \le -c_W\,\epsilon\,t^{\xi(\alpha + \Delta)}. \tag{B.16}
$$
*Because $\Delta < \beta = z - \alpha$, the time exponent $\xi(\alpha + \Delta)$ is **strictly less than $1$** (in 2+1D for $\Delta \in (1, 11/9)$, $\xi(\alpha + \Delta) \in (25/29, 1)$; in 1+1D for $\Delta \in (1/2, 1)$, $\xi(\alpha + \Delta) \in (2/3, 1)$). Consequently, the infinitesimal perturbation $\ell_W^{(\Delta)} := \partial_\epsilon|_{\epsilon=0}\mathcal L(H^0 + \sqrt\epsilon W)$ has height drift $B_{\ell_W^{(\Delta)}}(t) \le -c_W t^{\xi(\alpha+\Delta)} < 0$, violating Track 162 Corollary 5 ($B_\ell(t) \equiv 0$ for all $\Delta < \beta$), and therefore **cannot** be an $M_t$-stationary left eigenfunctional of $K_b^*$ anywhere in $(0, \beta)$.*

*(Sharpness at the endpoint $H = 1$, $\Delta = \beta$: when $H = 1$, $W(x) = Z\cdot x$ is a random linear tilt, $\xi(\alpha + \beta) = 1$, and the drift $-c_W \epsilon t$ becomes **linear** in $t$, matching the genuine quadratic tilt mode $Q$ at $\Delta = \beta$!)*

*Proof.* By exact self-similarity of $(H^0, D_{0,t}, W)$:
$$
H^0(t^\xi x) + \sqrt\epsilon W(t^\xi x) + D_{0,t}(t^\xi x, 0) \stackrel{\rm law}{=} t^\kappa\Big(H^0(x) + \sqrt{\epsilon t^{\xi(2H-2\alpha)}} W(x) + D_{0,1}(x, 0)\Big).
$$
Since $\kappa + \xi(2H - 2\alpha) = \xi(\alpha + \Delta)$, it suffices to prove (B.16) at $t = 1$ (and in fact at any fixed duration $T > 0$, by rescaling $T \mapsto 1$).

*Step 1 (Linear lower bound on near-tied separated competitors from Track 159 Lemma 7.5):* Fix $a \in (\alpha, 1)$ and $K < \infty$ large enough that $\mathbb P(\mathcal A_K) \ge 1/2$, where $\mathcal A_K := \{|H^0(x)| \le K(1+|x|)^a\ \forall x \in \mathbb R^{\dim}\}$. Run the exact three-layer construction of Track 159 Lemma 7.5 (lines 787–804) on the fixed duration $T = T(K, a) > 0$ (choosing $t_0$ small enough that the kinetic cost $1/(8t_0)$ forces every optimizer reaching the small neighborhood of $-e_1$ to start in $\{x_1 \le -1/2\}$ and every optimizer reaching the small neighborhood of $+e_1$ to start in $\{x_1 \ge +1/2\}$). Conditionally on $H^0 \in \mathcal A_K$, on the base event $\mathcal E_{\rm base}$ (having uniform probability $p_{\rm base} > 0$), translating the middle layer by $\theta e_1$ ($\theta \sim \mathrm{Unif}[-1/10, 1/10]$ independent of $(H^0, D_{0,T})$) preserves the exact unconditional law of $D_{0,T}$, confines all near-minimizers for destination $y = 0$ to the two constant-label branches $C_\pm(H^0, \theta, 0)$, and has gap function $G_{H^0}(\theta) := C_+(H^0, \theta, 0) - C_-(H^0, \theta, 0)$ whose secant slopes all lie in $[3/d, 5/d]$ and whose image covers $[-1, 1]$ (Track 159 line 804). Thus $\{\theta \in [-1/10, 1/10] : |G_{H^0}(\theta)| \le \delta\}$ has Lebesgue measure at least $2\delta/(5/d) = 2d\delta/5$, so dividing by the interval length $1/5$ and averaging over $\theta \sim \mathrm{Unif}[-1/10, 1/10]$ gives, for every $\delta \in (0, 1)$,
$$
\mathbb P(E_\delta^{(T)}) \ge \frac{1}{2} p_{\rm base} \cdot 2d\delta =: c_0'\delta,
$$
where $E_\delta^{(T)}$ is the $(H^0, D_{0,T})$-measurable event that the global minimizer $X_1$ of $L_T(x) := H^0(x) + D_{0,T}(x, 0)$ admits a competing point $X_2$ (also measurable in $(H^0, D_{0,T})$, namely the minimizer of the opposite label) satisfying $|X_1 - X_2| \ge 1$ and $0 \le L_T(X_2) - L_T(X_1) \le \delta$. Rescaling duration $T \mapsto 1$ gives $r_0 := T^{-\xi} > 0$, $\delta_0 := T^{-\kappa} > 0$, and $c_0 := c_0' T^\kappa > 0$ such that for $L(x) := H^0(x) + D_{0,1}(x, 0)$ and every $\delta \in (0, \delta_0)$, the $(H^0, D_{0,1})$-measurable event
$$
E_\delta := \big\{\exists\text{ measurable }(X_1, X_2):\ L(X_1) = \inf L,\ |X_1 - X_2| \ge r_0,\ 0 \le L(X_2) - L(X_1) \le \delta\big\}
$$
obeys $\mathbb P(E_\delta) \ge c_0 \delta$.

*Step 2 (Two-competitor comparison against independent $W$):* By hypothesis $\inf_{|e|=1}\mathbb E[W(e)_+] > 0$ (automatic by isotropy for any centered nonzero $W$, since $\mathbb E[W(e)] = 0$ and $W(e) \not\equiv 0$ imply $\mathbb E[W(e)_+] > 0$ independently of $e$), so for a sufficiently small fixed $c' \in (0, \delta_0)$ we have $\inf_{|e|=1}\mathbb E[(r_0^H W(e) - c')_+] =: c_2 > 0$. For any $\epsilon \in (0, 1)$, set $\delta := c'\sqrt\epsilon \in (0, \delta_0)$ and compare $\inf_x \{L(x) + \sqrt\epsilon W(x)\}$ with $L(X_1)$:
- Off $E_\delta$: test at $x = X_1$, giving $\inf(L + \sqrt\epsilon W) - \inf L \le \sqrt\epsilon W(X_1)$.
- On $E_\delta$: test at $x \in \{X_1, X_2\}$, giving
  $$
  \inf(L + \sqrt\epsilon W) - \inf L \le \sqrt\epsilon W(X_1) + \min\Big(0,\ L(X_2) - L(X_1) + \sqrt\epsilon(W(X_2) - W(X_1))\Big)
  $$
  $$
  \le \sqrt\epsilon W(X_1) - \sqrt\epsilon\Big(\big(W(X_1) - W(X_2)\big) - c'\Big)_+.
  $$
Take conditional expectation over $W$ given $(H^0, D_{0,1})$ first (integrability holds by quadratic localization and the sublinear growth $H' < 1$ of $W$). Since $W$ is independent of $(H^0, D_{0,1})$ and centered, $\mathbb E[W(X_1) \mid H^0, D_{0,1}] = 0$. On $E_\delta$, stationary increments and $H$-self-similarity give $W(X_1) - W(X_2) \stackrel{\rm law}{=} |X_1 - X_2|^H W(e)$ with $|X_1 - X_2|^H \ge r_0^H$, so
$$
\mathbb E\Big[\big(W(X_1) - W(X_2) - c'\big)_+ \,\Big|\, H^0, D_{0,1}\Big] \ge c_2 > 0 \qquad \text{on } E_\delta.
$$
Taking unconditional expectation yields
$$
\mathbb E\big[T_{0,1}(H^0 + \sqrt\epsilon W)(0)\big] - \mathbb E\big[T_{0,1} H^0(0)\big] \le -\sqrt\epsilon\,c_2\,\mathbb P(E_{c'\sqrt\epsilon}) \le -(c_0 c' c_2)\,\epsilon.
$$
Rescaling to arbitrary $t > 0$ proves (B.16) with $c_W := c_0 c' c_2 > 0$. $\square$

---

### B.6. Complete Synthesis: What Is Proved vs. What Remains Open for Boost-Invariant Modes in $(1, 11/9]$

| Target / Claim | Dimension | Status | Exact Mechanism / Verdict |
|---|---|---|---|
| **Track 163 Lemma 2.4** (domain & boost differentiation of $E_{\ge d}$) | 1+1D & 2+1D | **100% CLOSED** (Thm A.1) | Original sketch broken by $a < 1$ and unbounded atoms; completely repaired via Track 162 Thm 3 + uniform bound $\|e_g\| \le C(1+N)^{2m}$ + shifted $\delta_{-v}$ + Vandermonde projection intertwining $H_i P_\lambda F = P_{b^\gamma\lambda}\mathcal G_i F$. |
| **Galilean Ladder** ($K_c H_i = c^\gamma H_i K_c$, $\mathcal N_d \to \mathcal N_{d-\gamma}$) | 1+1D & 2+1D | **100% PROVED** (Thm A.1) | Acts as commuting nilpotent endomorphisms on $E_{\ge d} \subset \mathcal X_{s,m}$ itself (no $m \to m'$ enlargement); kills all non-boost-invariant modes in $(1, 11/9]$ once $\mathcal N_\gamma = 0$ (a fortiori once Milestone 1, $\mathcal N_1 = 0$, holds). |
| **Boost-invariance of affine-quotient projections** ($H_i P_{\ge d} F = 0$) | 1+1D & 2+1D | **100% PROVED** (Thm A.2) | New 5-line $M_1 F$ proof works **unconditionally** for all $d < z$ (before clearing $d = 1$, no $a_1 > 0$, no mollification); repaired Track 163 Thm 2.5 extends to $d < z + a_1$ with compactly supported $\psi_\epsilon$. |
| **Parabolic Conjugation** ($\widetilde{A_v h} = \tau_v \widetilde h$) | 1+1D & 2+1D | **100% PROVED** (Prop B.1) | $\mathcal G_v \Phi \equiv \Phi \iff \widetilde\Phi(\widetilde h) = \Phi(\widetilde h - \frac{1}{2}|\cdot|^2)$ is translation-invariant; on finite wells, depends only on relative positions and relative parabolic prices $\widetilde p_j = p_j + \frac{1}{2}|z_j|^2$. |
| **Dual Galilean Tower** ($\ell_{\mathbf k} = (H^*)^{\mathbf k}\ell$) | 1+1D & 2+1D | **100% PROVED** (Thm B.2) | Every translation-invariant $\ell \in E_\Delta^*$ ($\mathrm{Re}\,\Delta < z$) generates an infinite non-vanishing tower at $\Delta + k\gamma$ with **exact** $\ell_{\mathbf k} M_t = \ell_{\mathbf k}$ (beyond $z$!) and $(v\cdot H^*)^k \ell \ne 0$ for all $v \ne 0$. |
| **Signed Virial & Two-Point Differential Identity** | 1+1D & 2+1D | **100% PROVED** (Thm B.3) | Proves $[Z_{t,i}]_\ell = 0$ (kills spin-1 ray response), $M_{\ell_{\mathbf k}} = A_{\ell_{\mathbf k}} = B_{\ell_{\mathbf k}} \equiv 0$ ($k \ge 1$), and exact (B.6). **Does not alone exclude $(1, 11/9]$** (satisfied by static Feldman–Hájek perturbations). |
| **Parabolic-Orbit & Two-Well Evaluation** ($h_A, h_{d,s}$) | 1+1D & 2+1D | **100% PROVED** (Props B.4–B.5) | Exact $u_t(h_A; y) = \frac{1}{2}y^\top A(I+tA)^{-1}y$, tilt-invariance $\Phi(h_A + w\cdot x) = \Phi(h_A)$, and scaling identities (B.10), (B.14). **Does not alone exclude $(1, 11/9]$** (spin $\ne 0^+$ vanishes; spin $0^+$ compatible with every $\Delta > 0$). |
| **Exclusion of ALL Additive Self-Similar / Feldman–Hájek Roughness Perturbations** | 1+1D & 2+1D | **100% PROVED** (Thm B.6) | Identifies $(\dim/2, \beta)$ as the exact Feldman–Hájek equivalence window; uses single-scalar min-plus self-coupling + Lemma 7.5 to prove $B_{\ell_W}(t) \le -c_W t^{\xi(\alpha+\Delta)} < 0$, killing every independent additive $H$-self-similar perturbation ($H \in (\alpha, 1)$) via Corollary 5. |
| **Full Exclusion of Boost-Invariant Tilt-Null $\Phi$ in $(1, 11/9]$** (or $(1/2, 1]$ in 1+1D) | 1+1D & 2+1D | **OPEN** | Any surviving $\Phi \in E_\Delta$ ($1 < \mathrm{Re}\,\Delta \le 11/9$, under Milestone 1) must be a boost-invariant, tilt-null, $q_t(\Phi) > 0$, **signed height-drift-cancelling** ($B_\ell \equiv 0$) $M_t$-stationary correlation with $\mathcal E(W) \gtrsim W^{2-2\mathrm{Re}\,\Delta} \ge W^{-4/9}$, failing `(H_bd(\theta))` at $\theta > 11/18$ and failing multi-well switch decay (Track 162 Thm 8) at $r^{11/18}$. |

**The sharpest remaining dynamical bottleneck (identical in structure across 1+1D $(1/2, 1]$ and 2+1D $(1, 11/9]$):**
Part A + Track 162 Theorems 1, 2, 10 + Theorem B.6 have stripped away every non-boost-invariant mode, every non-translation-invariant dual (under Milestone 1), every null-Lagrangian / zero-innovation mode ($q_t = 0$), every spin-1 geodesic response ($[Z_t]_\ell = 0$), and every additive self-similar / Feldman–Hájek roughness perturbation ($H^0 + \sqrt\epsilon W$). What remains in $(1, 11/9]$ (and in $(1/2, 1]$ in 1+1D without Brownian/Airy integrability) is a genuinely **signed, height-drift-cancelling ($B_\ell \equiv 0$), positive-innovation ($q_t > 0$), boost-invariant** mode whose exclusion is equivalent to any one of three sharp dynamical inequalities:
1. Track 162 Corollary 12: $\liminf_{W\to\infty} W^{4/9}\mathcal E(W) = 0$ (zero-frequency variance contraction past $W^{-4/9}$);
2. Track 162 Theorem 8 / Track 163 Theorem 4.4: signed multi-well switch cancellation $\mathcal Q_r = o(r^{11/18})$ (equivalently `(H_bd(\theta))` at $\theta > 11/18$, i.e. local shock-kink cancellation beyond the bare $W^{-11/18}$ slope-jump order);
3. Track 163 Open Problem 5: boost-quotient coupling of $T_{0,t} H^{(1)}, T_{0,t} H^{(2)}$ modulo $A_w$ on $B_{(\log W)^C}$ with failure $o(W^{-11/9})$.

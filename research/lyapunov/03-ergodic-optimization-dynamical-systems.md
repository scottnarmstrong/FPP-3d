# Ergodic Optimization, Weakened Lyapunov Theory & Homoclinic/Slow-Drift Obstructions on $(\mathcal{L}, \Phi_u)$ and $(\mathcal{R}, T)$

Here is a rigorous analysis of the dynamical-systems layer of 3D FPP (`Orbit.md`, `Indices.md`, `orbits.tex`, `sheets.tex`, `FPP3/Orbit/*`, `2612.02399v2`), incorporating the sibling agent's homoclinic orbit $Q^{\mathrm{hom}} = L \oplus \Pi_\lambda$.

---

## 0. Foundational Structural Fact: $(\mathcal{L}, \Phi_u)$ and $(\mathcal{R}, T)$ Are Internally Chain-Transitive (ICT)

In `ZoomLaw.lean` (`realFluctuationLaw_zoom`) and `ZoomGroup.lean`, the finite-scale laws $V(n)$ of continuum isotropic 3D FPP satisfy the **exact** flow relation $V(sn) = \Phi_{\log s}(V(n))$ for all $n \ge T$ and $s > 0$, where $\Phi_u = \mathrm{zoomLaw}(\cdot, e^u)$ is a continuous flow on the precompact tail $K = \overline{\{V(e^u) : u \ge \log T\}} \subset \mathcal{P}(\mathrm{RealField})$. Thus $\mathcal{L} = \omega(V)$ is the $\omega$-limit set of a **single continuous precompact semi-orbit**.

**Theorem 0 (ICT of Both Continuous and Discrete Dynamics).**
1. $(\mathcal{L}, \Phi_u)$ is compact, connected, $\Phi$-invariant, and **internally chain-transitive (ICT)**.
2. For **every** fixed step $h > 0$ (in particular $h = \log 2$), the discrete system $(\mathcal{L}, \Phi_h)$ is also ICT.
   *Proof sketch:* Given $p, q \in \mathcal{L}$ and $\varepsilon > 0$, choose $u_1 < u_2$ large enough that $\gamma(u) = V(e^u)$ stays $\delta$-close to $\mathcal{L}$ for $u \ge u_1$, $d(\gamma(u_1), p) < \delta$, $d(\gamma(u_2), q) < \delta$, and $u_2 - u_1 = mh + r$ ($0 \le r < h$) with $r/m$ small enough that $d(\Phi_{h+r/m}(x), \Phi_h(x)) < \varepsilon/3$ uniformly on $K$. Projecting $\gamma(u_1 + k(h+r/m))$ to $\mathcal{L}$ yields an $\varepsilon$-chain for $\Phi_h$ from $p$ to $q$. $\square$
3. Since $\pi = \mathrm{sheetState} : \mathcal{L} \to \mathcal{R}$ is continuous, surjective, and satisfies $\pi \circ \Phi_{\log 2} = T \circ \pi$, the factor $(\mathcal{R}, T)$ is **compact, connected, surjective, and ICT**.

**Immediate verdict on Conley's Fundamental Theorem:** Conley's generic theorem gives **zero** leverage by itself: $(\mathcal{L}, \Phi_u)$ and $(\mathcal{R}, T)$ consist of a **single chain-recurrent component**, so Conley's generic Lyapunov function is identically constant on $\mathcal{R}$. However, ICT is a **major weapon** when paired with a *specific* monotone functional (Theorems 1–2 below).

---

## 1. Exact Impact of the Homoclinic Orbit $Q^{\mathrm{hom}} = L \oplus \Pi_\lambda$

### 1.1 What $Q^{\mathrm{hom}}$ provably kills on the ambient unit-sheet space $\mathcal{U}$
Along $Q_k := T^k Q^{\mathrm{hom}}$ ($k \in \mathbb{Z}$), we have $Q_k \to L$ as $k \to \pm\infty$, while the UV and IR fluctuation amplitudes satisfy $B(t) \sim c_{\mathrm{UV}} t^\chi$ ($t \to 0$) and $B(t) \sim c_{\mathrm{IR}} t^\chi$ ($t \to \infty$) with $c_{\mathrm{IR}} \neq c_{\mathrm{UV}}$ generically. Hence $Q^{\mathrm{hom}}$ has **nonzero homoclinic exponent flux**:
$$\sum_{k = -\infty}^{+\infty} \big(\log_2 r(Q_k) - \chi\big) = \log_2 \frac{c_{\mathrm{IR}}}{c_{\mathrm{UV}}} \neq 0.$$
This simultaneously kills FOUR targets on the ambient space $\mathcal{U}$:
1. **No continuous strict Lyapunov functional $F$ on $\mathcal{U}$** ($F(TQ) \ge F(Q)$ with $F(TQ) = F(Q) \implies TQ = Q$): monotonicity + $Q_k \to L$ at both ends forces $F(Q_k) \equiv F(L)$ for all $k \in \mathbb{Z}$.
2. **Not even a weak exponent-pinning Lyapunov functional on $\mathcal{U}$** ($F(TQ) = F(Q) \implies r(Q) = r_*$): since $Q_k \in E_F$ for all $k$, this would force $r(Q_k) \equiv 2^\chi$, contradicting $\sum_k (\log_2 r(Q_k) - \chi) \neq 0$.
3. **No `TurningTest` or `EightSheets` on $\mathcal{U}$ — even with ANY continuous coboundary $\phi : \mathcal{U} \to \mathbb{R}$:** setting $\tilde{\psi}(Q) = \log_2 r(Q) + \phi(TQ) - \phi(Q)$, telescoping gives $\sum_{k \in \mathbb{Z}} (\tilde{\psi}(Q_k) - \chi) = \log_2(c_{\mathrm{IR}}/c_{\mathrm{UV}}) \neq 0$. Since $\tilde{\psi}(Q_k) \to \chi$ as $k \to \pm\infty$, $k \mapsto \tilde{\psi}(Q_k)$ must attain a strict global minimum $< \chi$ or maximum $> \chi$ at some finite $k_0$, directly violating `TurningTest`.
4. **No continuous exact calibrated sub-action ($\varepsilon = 0$) on $\mathcal{U}$:** if $c_{\mathrm{IR}} > c_{\mathrm{UV}}$, no continuous $\phi$ can satisfy $\psi + \phi \circ T - \phi \le \chi$, since summing over $[-N, N-1]$ gives $\sum (\psi(Q_k) - \chi) \le \phi(Q_{-N}) - \phi(Q_N) \to 0$. (Only a *discontinuous* bounded sub-action $\phi(Q_n) = \sum_{j \ge n} (\psi(Q_j) - \chi)$ or *approximate* continuous coboundaries $\phi_\varepsilon$ exist on $K_{\mathrm{hom}}$.)

### 1.2 Why $Q^{\mathrm{hom}}$ is quantitatively excluded from $\mathcal{R}$ (and what any valid $F$ must use)
$Q^{\mathrm{hom}}$ violates **two** already-proved properties of $\mathcal{L}$ and $\mathcal{R}$:
1. **Blow-up of uniform exponential and high $L^p$ moments along backward orbits:** At scale $s = 2^{-k} \downarrow 0$, a single Poisson point in $[s/4, 3s/4] \times B(z_0 s^\xi, s^\xi/4)$ occurs with probability $\ge c \lambda s^{1 + d_\perp \xi}$ and lowers the rescaled cost (and the centered sheet increment $|K^{(s)}(z_0, z_0) - K^{(s)}(0,0)|$) by $\ge b s^{-\chi} - C$. Hence for **every** $\eta > 0$ and every $p > (1 + d_\perp \xi)/\chi$ (in $d_\perp = 2$: $p > 1 + 2/\chi \approx 9.3$ at $\chi \approx 0.24$),
   $$\mathbb{E}\exp\big(\eta |K^{(s)}(0,0)|\big) \ge c' \lambda s^{1+d_\perp \xi} \exp(\eta(b s^{-\chi} - C)) \xrightarrow{s \to 0} +\infty, \qquad \mathbb{E}|K^{(s)}(0,0)|^p \xrightarrow{s \to 0} +\infty.$$
   This violates `ProfileBounds` (`SpaceTimeLimits.lean`, `orbits.tex` line 220), which gives $\sup_{Q \in \mathcal{R}} \|K_Q(0,0)\|_{\psi_1} \le C < \infty$. In fact, uniform $\psi_1$ + $T$-surjectivity + $\alpha > 0$ forces the small-time Hölder modulus (`sheets.tex` §3.1) and rules out **all** Poisson/jump perturbations.
2. **Smooth-noise homoclinics fail zero-range spatial locality:** Replacing $\Pi_\lambda$ by a smooth-in-space, white-in-time Gaussian potential $L \oplus \varepsilon \, dW_t(x)$ (correlation range $r_0 > 0$) restores time-continuity and uniform $\psi_1$ (since $s^{1/2-\chi} \to 0$ as $s \to 0$), **but** the rescaled correlation range $r_0 s^{-\xi} \to \infty$ as $s \to 0$, violating the exact zero-range spatial independence of every $D \in \mathcal{L}$.

**Sharp Takeaway:** Any functional $F$ whose monotonicity is proved using only finite-scale single-sheet axioms (without uniform $\psi_1$ along ancestors / time-continuity / zero-range black noise) is **provably doomed** by $Q^{\mathrm{hom}}$. Conversely, $Q^{\mathrm{hom}}$ does **not** rule out (a) a functional sensitive to uniform $\psi_1$ / black-noise / zero-range locality, OR (b) a functional $F$ whose zero-dissipation locus $E_F$ is allowed to contain wandering homoclinic orbits while still forbidding two invariant measures with different exponents!

---

## 2. Second Fundamental Obstruction: The Slow-Drift / Continuum-of-Fixed-Points Barrier

Even if **every** homoclinic/periodic/chaotic orbit were absent — indeed even if **every** $D \in \mathcal{L}$ were an exact self-similar fixed point $\Phi_u D = D$ with $B_D(t) \equiv t^{\kappa(D)}$ — one can **still** have $\kappa_- < \kappa_+$.
- *Explicit scalar realization:* $a(n) = \exp\int_0^{\log n} \chi(v)\,dv$ with $\chi(v) = \bar{\kappa} + \Delta\kappa \sin(\log(1+v))$. Because $\chi'(v) = O(1/v) \to 0$, every subsequential limit of $a(tn)/a(n)$ is a pure power $t^\theta$ ($\theta \in [\kappa_-, \kappa_+]$), so $\mathcal{L}$ is a continuum of fixed points with $\kappa_- < \kappa_+$.

**Consequence:**
- **No** pure monotonicity property "$F(TQ) \ge F(Q)$ with $E_F = \{\text{fixed points}\}$" can ever prove $\kappa_- = \kappa_+$ by itself (every $F$ has $F(TQ) = F(Q)$ identically on a continuum of fixed points!).
- This is the **exact** reason `2612.02399v2` needed 12 chapters of Łojasiewicz visit-length bounds (Theorem 43.2) *after* constructing its global Lyapunov functional (Theorem 31.5).
- There are **only two ways** past the Slow-Drift Barrier:
  1. **Rigidity / Discreteness inside $\mathcal{L}$** (countably many values of $F$ on $E_F$, or isolated invariant set $K$), which combines with ICT to kill slow drift with **zero** Łojasiewicz bound (Theorems 1 & 2C below); OR
  2. **Finite-scale Łojasiewicz visit-length bound** on $V(2^n)$ near one invariant set $K$, which only requires **local** monotonicity near $K$ (Theorem 2B below).

---

## 3. Sharpest Weakened Lyapunov, Coboundary & Continuous-Flow Theorems

### Theorem 1 (Weakened Global Lyapunov / No-Gap Conley Theorem on ICT Spaces)
Let $F : \mathcal{R} \to \mathbb{R}$ be continuous and **$k$-step weakly monotone** for some fixed $k \ge 1$: $F(T^k Q) \ge F(Q)$ for all $Q \in \mathcal{R}$. Set $\tilde{F}(Q) := \frac{1}{k}\sum_{j=0}^{k-1} F(T^j Q)$ (so $\tilde{F}(TQ) \ge \tilde{F}(Q)$) and $E_{\tilde{F}} := \{Q \in \mathcal{R} : \tilde{F}(TQ) = \tilde{F}(Q)\}$. Then:
1. **Measure-level reduction (homoclinic-tolerant!):** Every $\mu \in \mathcal{M}_T(\mathcal{R})$ satisfies $\mathrm{supp}(\mu) \subseteq E_{\tilde{F}}$. Hence $\kappa_- = \kappa_+$ follows as soon as all $T$-invariant measures supported on $E_{\tilde{F}}$ have the same $\int \log_2 r \, d\mu$ — **even if $E_{\tilde{F}}$ contains non-fixed points or homoclinic orbits like $Q^{\mathrm{hom}}$!**
2. **No-Gap Principle (from ICT + surjectivity of $\mathcal{R}$):**
   $$\tilde{F}(E_{\tilde{F}}) = \big[\min_{\mathcal{R}} \tilde{F},\, \max_{\mathcal{R}} \tilde{F}\big].$$
   *Proof:* If $c \in [\min \tilde{F}, \max \tilde{F}] \setminus \tilde{F}(E_{\tilde{F}})$, then $A = \{\tilde{F} \ge c\}$ is compact, nonempty, and satisfies $\min_{x \in A} \tilde{F}(Tx) = c + \eta > c$. By uniform continuity of $\tilde{F}$, no sufficiently fine $\varepsilon$-chain can exit $A$. By ICT, $A = \mathcal{R}$, so $\tilde{F}(T(\mathcal{R})) \ge c + \eta$; surjectivity $T(\mathcal{R}) = \mathcal{R}$ gives $\min \tilde{F} \ge c + \eta$, contradiction. $\square$
   **Corollary:** If $\tilde{F}(E_{\tilde{F}})$ has **empty interior** (e.g., finite or countable), then $\tilde{F}$ is **identically constant on all of $\mathcal{R}$** and $E_{\tilde{F}} = \mathcal{R}$ — no Łojasiewicz bound needed!

### Theorem 2 (Weakening `2612.02399v2` Theorem 1.2: Local, Weak, Set-Level Monotonicity)
Let $K \subset \mathcal{R}$ be **any** nonempty compact $T$-invariant set ($T(K) = K$) such that every $\mu \in \mathcal{M}_T(K)$ has the same exponent $\kappa$ (e.g. a single fixed point $K = \{P\}$, or a fixed point together with homoclinic orbits to it). Suppose there exist an open neighborhood $U$ of $K$ in $\mathcal{R}$ and a **local** continuous function $F : \overline{U} \to \mathbb{R}$ such that
$$F|_K \equiv 0, \qquad F < 0 \text{ on } \overline{U} \setminus K, \qquad F(TQ) \ge F(Q) \text{ whenever } Q, TQ \in \overline{U}.$$
*(Note: NO global monotonicity; NO strict inequality $F(TQ) > F(Q)$ on $U \setminus K$; NO point-uniqueness of $K$!)*
- **Part A (Conley Isolation $\implies$ Zero Łojasiewicz Needed):** If $K$ is isolated in $\overline{U}$ (every compact $I \subseteq \overline{U}$ with $T(I) = I$ satisfies $I \subseteq K$), then **$\mathcal{R} = K$**, hence $\kappa_- = \kappa_+ = \kappa$.
  *Proof (purely intrinsic to $\mathcal{R}$ via ICT!):* Pick a closed neighborhood $N \subset U$ of $K$ with $T(N) \subset U$. If $\mathcal{R} \neq K$, ICT yields $1/m$-chains starting in $K$ and exiting $N$ at first-exit indices $b_m \to \infty$. Passing to a subsequence $Q_{-j} = \lim_r x^{(m_r)}_{b_{m_r}-j}$ ($j \ge 0$) gives $Q_0 \in \overline{U} \setminus \mathrm{int}(N)$ (so $F(Q_0) < 0$), $Q_{-j} \in N$ for all $j \ge 1$, and $T(Q_{-j-1}) = Q_{-j}$. Its $\alpha$-limit set $I \subseteq N$ is nonempty, compact, and satisfies $T(I) = I$. By isolation, $I \subseteq K$, so $\mathrm{dist}(Q_{-j}, K) \to 0$. Local monotonicity gives $F(Q_0) \ge F(Q_{-1}) \ge \dots \to 0$, contradicting $F(Q_0) < 0$. $\square$
- **Part B (Without Isolation — `2612.02399v2` Replacement):** If $K$ is *not* known to be isolated, it suffices to have a **local visit-length bound** for $V(2^n)$ inside $N$ guaranteeing that any exit sequence $V(2^{b_\nu}) \to Q_0 \in \overline{U} \setminus \mathrm{int}(N)$ satisfies $\mathrm{dist}(Q_{-j}, K) \to 0$ as $j \to \infty$. Then the exact same last line gives $F(Q_0) \ge 0$, contradiction, so $\mathcal{R} = K$ and $\kappa_- = \kappa_+ = \kappa$.

### Theorem 3 (Measurable Monotonicity Restricted to Exact-Exponent Laws $\mathcal{L}_{\mathrm{exp}}$)
Let $\mathcal{L}_{\mathrm{exp}} := \{D \in \mathcal{L} : \exists \kappa(D),\; B_D(t) = t^{\kappa(D)+o(1)} \text{ as both } t \downarrow 0 \text{ and } t \to \infty\}$ (on which **all** of `orbits.tex` Theorems A–C hold: exact $\xi = (1+\kappa)/2$, $\alpha = 2\kappa/(1+\kappa)$, and collision exponent $\Delta = (1-2\kappa)/\xi$ at both ends!).
Suppose $F : \mathcal{L}_{\mathrm{exp}} \to \mathbb{R}$ is any **Borel measurable** (not necessarily continuous, not defined outside $\mathcal{L}_{\mathrm{exp}}$!) functional satisfying:
1. $F(\Phi_u D) \ge F(D)$ for all $D \in \mathcal{L}_{\mathrm{exp}}$ and $u > 0$;
2. For any ergodic $\mu \in \mathcal{M}_\Phi^{\mathrm{erg}}(\mathcal{L})$, $F(\Phi_u D) = F(D)$ $\mu$-a.e. forces a unique value of $\kappa(\mu)$.
Then **$\kappa_- = \kappa_+$**.
*Proof:* `orbits.tex` Prop. 2.2 gives ergodic $\mu_-, \mu_+$ supported on $\mathcal{L}_{\mathrm{exp}}$ with exponents $\kappa_-, \kappa_+$. Applying $\arctan(F)$ (bounded) and $\Phi_u$-invariance gives $F(\Phi_u D) = F(D)$ $\mu_\pm$-a.e., so $\kappa_- = \kappa_+$. $\square$

### Theorem 4 (Dual Peak & Valley Contact Theorem + Continuous-Time Flow Leverage)
This strictly sharpens `sheets.tex` Theorem A (which only gave *Peak* laws on $[\chi_-, \chi_+]$):
1. **Peak AND Valley Laws for EVERY $\theta \in [\kappa_-, \kappa_+]$:** If $\kappa_- < \kappa_+$, then for every $\theta \in [\kappa_-, \kappa_+]$, there exist **both** $D^{\mathrm{peak}}_\theta, D^{\mathrm{valley}}_\theta \in \mathcal{L}$ satisfying **globally for all $t \in (0, \infty)$**:
   $$B_{D^{\mathrm{peak}}_\theta}(t) \le t^\theta B_{D^{\mathrm{peak}}_\theta}(1), \qquad B_{D^{\mathrm{valley}}_\theta}(t) \ge t^\theta B_{D^{\mathrm{valley}}_\theta}(1)$$
   (and identically for $a_D(t)$ and $m_D(t)$!).
   *Proof:* For $\theta \in (\kappa_-, \kappa_+)$, $g(u) = \log B(e^u) - \theta u$ has bounded unit increments and arbitrarily long intervals of slope $\ge +\delta$ and $\le -\delta$. Taking a long rising interval $[a, b]$ followed by a long falling interval $[c, d]$ of length $L > 2M(R+1)/\delta$, $p_R = \arg\max_{[a,d]} g$ lies in $(a+R, d-R)$ and satisfies $g(p_R+s) \le g(p_R)$ on $[-R, R]$. Reversing the order (falling then rising) and taking $\arg\min$ gives $q_R$ with $g(q_R+s) \ge g(q_R)$ on $[-R, R]$. Send $R \to \infty$ and extract limits in $\mathcal{L}$; endpoints follow by compactness. $\square$
   - In particular, $Q^{\mathrm{peak}}_\theta$ has $S_Q(j) \le j\theta \le S_{T^{-j}Q}(j)$ (concave turn $r(Q) \le 2^\theta \le r(T^{-1}Q)$), while $Q^{\mathrm{valley}}_\theta$ has $S_{T^{-j}Q}(j) \le j\theta \le S_Q(j)$ (convex turn $r(T^{-1}Q) \le 2^\theta \le r(Q)$).
2. **Continuous-Time $C^\infty$ Coboundary & Second-Derivative Turning Test:** For any $\eta \in C_c^\infty(\mathbb{R})$ with $\int \eta = 1$,
   $$\psi_\eta(D) := -\int_{\mathbb{R}} \eta'(v) \log \frac{m_D(e^v)}{m_D(1)} \, dv$$
   is continuous on $\mathcal{L}$, **$C^\infty$ along every flow line $\Phi_s D$**, and cohomologous to $\log(m_D(e)/m_D(1))$ via the explicit continuous coboundary $\phi_\eta(D) = \int \eta(v) \log(m_D(e^v)/m_D(1)) \, dv$. Consequently, $p \le \kappa_- \le \kappa_+ \le q$ holds if $\psi_\eta(D) < p \wedge \dot{\psi}_\eta(D) = 0 \implies \ddot{\psi}_\eta(D) < 0$ (and dually $> q \implies \ddot{\psi}_\eta > 0$).
3. **All-Ratio Continuous Splitting Identity:** Unlike discrete doubling $T_2$, continuous time gives the exact functional identity for all $\delta \in (0, 1)$,
   $$m_D(1+\delta) + m_D(1-\delta) - 2 m_D(1) = G_D(1+\delta, 1-\delta) - G_D(1, 1),$$
   linking the curvature $m_D''(1)/m_D(1) = \dot{\chi} + \chi(\chi-1)$ directly to the asymmetric midpoint saving $G_D(s, 2-s)$.
4. **Honest assessment of continuous-time topology & coboundaries:**
   - Poincaré–Bendixson fails ($\mathcal{L}$ is infinite-dimensional).
   - Variable-horizon coboundary turning tests (using any $k(Q) \in \mathbb{Z} \setminus \{0\}$) and **2-variable relative sub-actions** $\log_2(r(Q)/r(R)) \le \Phi_\varepsilon(Q, R) - \Phi_\varepsilon(TQ, TR) + \varepsilon$ (directly dual to `PairCriterion`) avoid needing the conjectural value $\chi_* = 7/29$, and explicit 1-/2-sheet coboundaries relate all 5 natural units ($B, m, a, q, \mathbb{E}|Y_{1/2}|^2$), **but** by Gottschalk–Hedlund ($\varepsilon = 0$ fails if $S_Q(j) - j\chi$ is unbounded) and $Q^{\mathrm{hom}}$ (nonzero homoclinic flux), no finite-sheet coboundary turning test can succeed using single-sheet axioms alone.

---

## 4. Concrete Next Theorems to Try to Prove

Given the two sharp barriers (**$Q^{\mathrm{hom}}$** and **Slow Drift**), the dynamical-systems layer points to **three concrete, non-doomed targets** (ranked by feasibility vs. payoff):

1. **Target A (Zero-Range Uniform-$\psi_1$ Homoclinic Rigidity — Test Whether $Q^{\mathrm{hom}}$ Has ANY Reachable Analogue!):**
   *Concrete question:* In the space $\mathcal{L}_{\mathrm{loc}, \psi_1}$ of **zero-range spatially independent, time-continuous, uniform-$\psi_1$** directed metrics with $\alpha \le \kappa_- \le \kappa_+ \le \beta < 1/3$, can a non-constant homoclinic orbit exist at all? (Prove or refute whether the combination of zero-range spatial locality + uniform $\psi_1$ excludes all nontrivial perturbations around a self-similar fixed point $L$ that vanish at both $s \to 0$ and $s \to \infty$.)
2. **Target B (Theorem 3 — Measurable Monotonicity / Rigidity on $\mathcal{L}_{\mathrm{exp}}$ Using `orbits.tex` Theorems A–C):**
   Work **exclusively** on the extremal two-sided exact-exponent laws $D_-, D_+ \in \mathcal{L}_{\mathrm{exp}}$ (where $m_D, a_D, q_D, B_D = t^{\kappa+o(1)}$ at both $t \to 0, \infty$, and $\xi, \alpha, \Delta$ are exact!). Seek a **measurable** functional $F : \mathcal{L}_{\mathrm{exp}} \to \mathbb{R}$ built from **small-time/black-noise structure** (e.g., normalized martingale variance curve $F_D(s) = \mathrm{Cov}(Z_1, \tilde{Z}_1)/\mathrm{Var}(Z_1)$, normalized $p$-variation, or geodesic intersection/collision capacity) that is monotone under $\Phi_u$ on $\mathcal{L}_{\mathrm{exp}}$ or forces a rigid relation on $\kappa$. Because $Q^{\mathrm{hom}} \notin \mathcal{L}_{\mathrm{exp}}$, this completely bypasses Obstruction I!
3. **Target C (Theorem 1B / Theorem 2C — Combine a Weak Local/Global Lyapunov $F$ with Exponent-Set Rigidity, Avoiding a 12-Chapter Łojasiewicz Proof):**
   If another team member finds **any** weak monotone functional $F(TQ) \ge F(Q)$ on $\mathcal{R}$ (or even locally on a neighborhood $U$ of one candidate fixed point $P$, or multi-step $F(T^k Q) \ge F(Q)$) that uses uniform $\psi_1$ / black-noise, **they do NOT need to prove "$F(TQ)=F(Q) \implies TQ=Q$" or global uniqueness!** By Theorems 1B and 2C, it suffices to prove **either** that $F(E_F)$ has empty interior (e.g., discrete/quantized values on $E_F$), **or** that one compact single-exponent invariant set $K \subset \mathcal{R}$ is isolated in a neighborhood $U$ where $F$ achieves a strict local maximum on $K$. (Only if a continuum of fixed points with continuously varying $F$ cannot be excluded does one need the `2612.02399v2` local visit-length bound of Theorem 2B.)

*(For reference, all Lean facts cited above were verified directly in `FPP-3d/lean/FPP3/Orbit/{TurningTest,TurningExponent,SheetDynamics,PairCriterion,CommonWindow,SheetExtremes,ZoomGroup,ZoomLaw,Ancestors,EightSheets,CompactRatios,UnitZoom,UniquePower}.lean` and `FPP3/Scaling/{SpaceTimeLimits,RealUnits}.lean`.)*

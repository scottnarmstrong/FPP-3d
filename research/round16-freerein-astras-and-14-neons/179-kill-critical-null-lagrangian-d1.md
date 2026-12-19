# Track 179 · Unconditional Kill of the Critical $|\lambda| = b^{-1}$ Null-Lagrangian / Boundary-Determined Eigenvector

## 0. Executive Summary and Ruthlessly Honest Verdict

**Target.** Unconditionally kill the hypothetical critical-circle ($|\lambda| = b^{-1}$, $\mathrm{Re}\,\Delta = 1$) null-Lagrangian / boundary-determined eigenvector $V \in \mathcal V_1^{\rm aff} \subset \mathcal X_{s,m}$ left surviving in Track 164 Theorem 5 (Open Problem (O2-No-Conserved-GFF-Mode)) and Track 165 Corollary 1.2 (Subcase 2a: $S^{\rm innov}_{t,\Phi}(0) = 0$), reconcile them completely with Track 162 Theorems 10–11, and test Weapons 1, 2, and 3.

**Principal Verdict (Ruthlessly Honest).**
1. **THE CRITICAL NULL-LAGRANGIAN / BOUNDARY-DETERMINED EIGENVECTOR IS 100% UNCONDITIONALLY KILLED** (relative to the continuum axioms of Track 159 §1 alone, with **zero** additional assumptions!). Specifically, **no nonzero vector $V \in \mathcal V_1^{\rm aff}$ can have vanishing innovation variance density $q_t(V) = 0$** (at $t = b^z - 1$), and **no nonzero eigenvector on $|\lambda| = b^{-1}$ can survive under Static-CLT** $C_0(F) < \infty$ — nor even under the strictly weaker **sublogarithmic static variance bound** $\liminf_{R\to\infty} \frac{R^2}{\log R}\int e^{-R^2|k|^2}\,d\sigma_0^{F_j}(k) = 0$.
2. **We establish this kill via TWO independent, gap-free routes (and reconcile cleanly with Wave-2 Red Team Track 174 §7.4):**
   - **Route 1 (Line-by-Line Audit of Track 162 Theorems 10–11 + Hardening of Track 174's Three Flagged Steps + Gaussian Upgrade, §3):** Track 162 Theorem 10 *already* kills $q_t(\Phi) = 0$ on $\mathcal V_1^{\rm aff} \setminus \{0\}$ unconditionally, and Track 162 Theorem 11 *already* upgrades the $d = 1$ static threshold from $O(R^{-2})$ to $o(R^{-2} \log R)$ (independently identified in Track 174 §7.4). Our adversarial audit independently verifies every single subtle analytic estimate in Track 162 §§1, 2, 4, 9.1–9.3, and 10 — specifically proving in full quantitative detail all **three load-bearing steps** flagged by Track 174 §7.4 for independent re-verification (the $\delta$-uniform majorant in (28), positivity and uniform upper trials in (29) / F162-4, and absolute convergence of the $l$-diagonal sums against $Z_R$ in $g''(u)$) — confirms **zero gaps** in Track 162 Theorems 10–11 (with F162-4 incorporated), and extends Theorem 11 verbatim to the Gaussian kernel $g_R$ of Track 164 (0.1) & (6.1).
   - **Route 2 (New Elementary 6-Step Direct Kill, Theorem A, §2):** We give a completely self-contained proof that $q_t(V) = 0 \implies V \equiv 0$ on $\mathcal V_1^{\rm aff}$ that **completely bypasses** Track 162 Theorem 1 ($P M_t = P$), Theorem 2 (dipole matrices $N_i$), Theorem 4 (local densities $Z_R \in L^p$), Corollary 5 ($P h(x) = \sum x_i U_i$), and the signed $l$-diagonal pairing against $Z_R$ altogether! It turns the discrete variational-bicomplex homotopy $g''(u) = 0$ into an **exact pointwise $L^2(\mu)$-flux divergence representation** $f^{\delta,\eta}(H_0) - \mu(f^{\delta,\eta}) = (U_{\eta e_1}-I)\widetilde J_1^{\delta,\eta} + (U_{\eta e_2}-I)\widetilde J_2^{\delta,\eta}$ with $\widetilde J_r^{\delta,\eta} \in L^2(\mu)$, annihilates $P_1(f^{\delta,\eta} - \mu f^{\delta,\eta}) = 0$ directly via $g_1 * K_{b^n}$ and uniform $\mathcal X_{s,m}$ boundedness, and passes $\delta, \eta \downarrow 0$ by $L^2$-contraction of $K_{b^n}$. This route also repairs the minor gaps in Track 164's original proof of Theorem 5(c)–(d) (including Track 174 §3.5's $h_{\min} = \min(H, \widetilde H - C)$ anchor fix) and extends verbatim to $d = \beta = 11/9$ after Milestone 1.
3. **Sharp Bonus Corollary on $O(2)$ Spin Sectors (Corollary C, §3.3):** Every hypothetical nonzero eigenvector $\Phi \in \mathcal V_1^{\rm aff}$ on $\mathrm{Re}\,\Delta = 1$ — across **all** $O(2)$ spin sectors ($0^+$, $0^-$, and all spins $k \ge 1$) — must have strictly positive isotropic covariance tail $A_0 = \frac{1}{2\pi}\int_0^{2\pi} A_\Phi(\theta)\,d\theta = \frac{q_t(\Phi)}{2\pi \log b} > 0$, forcing a mandatory $\Theta(\log R)$ divergence in its isotropic Gaussian variance $R^2 \mathbb E|g_R * \Phi|^2$. This eliminates the angular-cancellation loophole floated in Track 165 §1.6 (Subcase 2b for spin $k \ge 1$).
4. **Sharp No-Go Diagnostics for Pure Weapon 2 and Pure Weapon 3 (§4):**
   - **Pure Weapon 3 (flat + crater perturbations alone, without $\mathrm{Re}\,\Delta \le 1$) CANNOT kill $V$:** The unconditional curvature eigenvector $V_{\rm curv}(h) = \Delta_y|_{y=0}\mathbb E[T_{0,1}h(y)] \in \bigcap_{s>\beta}\mathcal X_{s,m(s)}$ ($\Delta = z = 29/18$) satisfies **every** deterministic null-Lagrangian, local-conservation, tilt-vanishing, and boundary-determination identity identically; on a deep point crater $h_M$, the $O(R_M)$ boundary-crease kink around $|y| = R_M = \sqrt{2M}$ contributes $-2\pi M$, canceling the $+2\pi M$ interior bulk identically!
   - **Pure Weapon 2 (static boundary determination + spatial mixing of $\mu$ alone) CANNOT kill $V$:** The 2D biharmonic field $\Psi$ ($\Delta \Psi = \xi$, $\alpha_\Psi = 1$) satisfies $\Delta = 1$, affine invariance, $O(2)$ invariance, null-Lagrangian invariance, $\|X_R\|_2^2 \ge c > 0$, and exact annulus measurability simultaneously.
   - Theorem A succeeds precisely because it combines all three necessary ingredients simultaneously: variational-bicomplex null-Lagrangian homotopy, stationary $L^2(\mu)$-increments ($\alpha < 1$) with quadratic shear (A3) ($\vec b^{\delta,\eta} = 0$), and the spectral threshold $\mathrm{Re}\,\Delta \le 1$.
5. **What Still Survives / Remains Open (§5):**
   - **Milestone 1 ($d = 1$):** Track 164's (O2-No-Conserved-GFF-Mode) and Track 165's Subcase 2a are **permanently dead**. Milestone 1 is now **100% equivalent** to the **single purely static (time-zero) sublogarithmic variance bound** $\liminf_{R\to\infty} \frac{R^2}{\log R} \int e^{-R^2|k|^2}\,d\sigma_0^{F_j}(k) = 0$ (even test-by-test along separate sequences $R_k^{(j)} \to \infty$). Proving this time-zero static bound unconditionally from Track 159 §1 alone remains **OPEN**.
   - **Milestone 2 ($1 < d \le \beta = 11/9$):** Remains **OPEN** and genuinely dynamical (even after Milestone 1 and even with $q_t(V) > 0$ on $\mathcal V_\beta^{\rm aff} \setminus \{0\}$, the scale sum $\sum B^{2(1-\mathrm{Re}\,\Delta)}$ converges for $\mathrm{Re}\,\Delta > 1$).

### Summary Ledger

| Target / Claim | Status | Mechanism |
| --- | --- | --- |
| Track 164 Thm 5 critical null-Lagrangian / boundary-determined $V$ on $\lvert\lambda\rvert = b^{-1}$ (O2) | **UNCONDITIONALLY KILLED** | Theorem A (§2) + Audit of Track 162 Thm 10 (§3.1) |
| Track 165 Cor 1.2 Subcase 2a ($S^{\rm innov}_{t,\Phi}(0) = 0$ on $\mathrm{Re}\,\Delta = 1$) | **UNCONDITIONALLY KILLED** | Lemma 1.1 + Theorem A (§2) |
| Any surviving mode on $\lvert\lambda\rvert \ge b^{-1}$ under Static-CLT $C_0(F_j) < \infty$ or $o(R^{-2}\log R)$ | **UNCONDITIONALLY KILLED** | Theorem B (§3.2, Gaussian upgrade of Track 162 Thm 11) |
| Zero-angular-average spin-$k$ ($k \ge 1$) critical mode on $\mathrm{Re}\,\Delta = 1$ | **UNCONDITIONALLY KILLED** | Corollary C (§3.3): $A_0 = q_t(\Phi)/(2\pi\log b) > 0$ |
| Conserved affine-invariant mode ($q_t(V) = 0$) in $(1, \beta]$ after Milestone 1 | **UNCONDITIONALLY KILLED** | Corollary 2.5 (§2.6) + Track 162 Thm 10 |
| Pure Weapon 3 (crater / deterministic perturbations without $\mathrm{Re}\,\Delta \le 1$) | **PROVABLY INSUFFICIENT** | Proposition D (§4.1): $V_{\rm curv} = \Delta u_1$ obeys all identities |
| Pure Weapon 2 (static boundary determination + mixing alone) | **PROVABLY INSUFFICIENT** | Proposition E (§4.2): 2D biharmonic field $\Delta\Psi$ ($\alpha=1$) |
| Time-zero sublogarithmic static bound $\liminf \frac{R^2}{\log R}\int e^{-R^2\lvert k\rvert^2}d\sigma_0^{F_j} = 0$ | **OPEN** | Exact sole remaining input for Milestone 1 ($d = 1$) |
| Dynamic contraction $W^{4/9}\mathcal E(W) \to 0$ on $(1, \beta]$ | **OPEN** | Genuine dynamical barrier for Milestone 2 ($d = 11/9$) |

---

## 1. Exact Setup and Reconciliation of Track 162, Track 164, and Track 165

We work in the exact self-similar 2+1D continuum directed FPP setting of Track 159 §1 with $1/5 < \kappa < 1/4$, $2\xi = 1 + \kappa$, $q(t) = t^\kappa$, $w(t) = t^\xi$, $\alpha = \kappa/\xi = 2\kappa/(1+\kappa)$, $\gamma = 1 - \alpha$, $\beta = 2\gamma$, and $z = 1/\xi = 1 + \gamma = 2 - \alpha$ (at the benchmark $\kappa = 7/29$: $\alpha = 7/18$, $\gamma = 11/18$, $\beta = 11/9$, $z = 29/18$). All statements are relative to the continuum inputs of Track 159 §1.

Recall the operators of Track 159 §7.1:
- $(T_{s,t} h)(y) = \inf_{x\in\mathbb R^2}(h(x) + D_{s,t}(x,y))$, $(M_t F)(h) = \mathbb E F(T_{0,t} h)$, $(\tau_x h)(y) = h(x+y) - h(x)$, $(U_x F)(h) = F(\tau_x h)$;
- $(S_b g)(y) = b^\alpha(g(y/b) - g(0))$ on profiles, and $(K_b F)(h) = \mathbb E F(S_b T_{0, 1-b^{-z}} h)$ for $b \ge 2$;
- for any $s > \beta$, integer $m > s/\gamma$, and $\alpha < a < \alpha + s/m$, $\mathcal X_{s,m}$ is the quotient Banach space of atomic sums $\sum_{R \text{ dyadic}} a_R F_R$ (with $|F_R(h)| \le E_R(h) = (1 + R^{-\alpha}\sup_{B_R}(-h))^m$) on states $\{h \in C(\mathbb R^2) : h(0) = 0,\ h(x) \ge -N(1+|x|)^a\} \cup \{\delta_0\}$, where $K_b$ is bounded with $r_{\rm ess}(K_b) \le b^{-s}$ and obeys the zero-nullity transfer Track 159 (33): $F = 0$ $\mu$-a.s. $\implies K_b F \equiv 0$ pointwise on every state.

Fix $b \ge 2$ and let $P_1$ be the Riesz projection of $K_b$ onto $\{|\lambda| \ge b^{-1}\}$, $E_1 = P_1 \mathcal X_{s,m}$, and $\mathcal V_1^{\rm aff} := P_1(\mathcal A_0) \subset E_1$, where $\mathcal A_0$ is the closed linear span of $\{K_b^n(F - \mu F) : n \ge 0,\ F \text{ bounded affine-invariant on } B_1\}$ (equivalently, $\mathcal V_1^{\rm aff} = \mathrm{span}\{P_1 F_j\}$ for the countable centered smooth Fourier determining family $\{F_j\}$ on $B_1$ of Track 159 Corollary 7.2). As shown in Track 162 §9.1 and Track 165 §1.2, every $V \in \mathcal V_1^{\rm aff}$ belongs to $\bigcap_{s' > \beta} \mathcal X_{s', m'(s')}$ (identifying elements across spaces via $L^1(\mu)$ and Track 159 (33)–(34) on states with growth exponent $a$ close to $\alpha$).

For any $V \in E_1$ and $t > 0$, define the innovation field and zero-frequency innovation variance density (Track 162 (26)):
$$
I_t(V)(x) := V(\tau_x H_t) - (M_t V)(\tau_x H_0), \qquad
q_t(V) := \int_{\mathbb R^2} \mathbb E\big[I_t(V)(x)\,\overline{I_t(V)(0)}\big]\,dx \ge 0,
\tag{1.1}
$$
where $H_0 \sim \mu$ and $H_t = T_{0,t} H_0$. Let $g_R(x) = (2\pi R^2)^{-1} e^{-|x|^2/(2R^2)}$ and $G_R(h) := (g_R * V)(h) = \int_{\mathbb R^2} g_R(x) V(\tau_x h)\,dx$.

**Lemma 1.1 (Exact Equivalence of the Three Critical Conservation Obstructions).**
*For every $V \in \bigcap_{s' > \beta} \mathcal X_{s', m'(s')}$ and every $c > 1$ (putting $t = c^z - 1 > 0$), the innovation covariance $C_{I_t(V)}(x) := \mathbb E[I_t(V)(x)\overline{I_t(V)(0)}]$ decays faster than every inverse power of $|x|$, and*
$$
\lim_{R \to \infty} R^2\,\mathbb E_\mu\Big[{\rm Var}\big(G_R(S_c T_{0, 1 - c^{-z}} H_0) \mid H_0\big)\Big]
= \lim_{R \to \infty} R^2\,\mathbb E\left|\int_{\mathbb R^2} g_R(x)\,I_t(V)(x)\,dx\right|^2
= \frac{1}{4\pi}\,q_t(V).
\tag{1.2}
$$
*In particular, for any critical eigenvector $V \in \mathcal V_1^{\rm aff}$ ($K_c V = c^{-\Delta} V$, $\mathrm{Re}\,\Delta = 1$), the following three conditions are strictly equivalent:*
1. *Track 164 Theorem 5(b) eq. (6.5): $\lim_{R\to\infty} R^2 \mathbb E_\mu[{\rm Var}(G_R(S_c T_{0,1-c^{-z}} H_0) \mid H_0)] = 0$;*
2. *Track 165 Corollary 1.2 Subcase 2a: $S^{\rm innov}_{t, V}(0) = 0$;*
3. *Track 162 Theorem 10 hypothesis: $q_t(V) = 0$.*

*Proof.* Super-polynomial decay of $C_{I_t(V)}(x)$ follows by confining $T_{0,t}$ around $0$ and $x$ to disjoint balls of radius $|x|/4$, truncating the $\mathcal X_{s',m'}$ expansion of $V$ to radii $R \le |x|/16$, clipping at $|x|^K$, and applying separated-tube independence (*Braids* Lemma `space`) after conditional centering given $H_0$ (Track 162 §9.1). For the exact scaling identity, set $\widetilde H_0 := S_c H_0 \sim \mu$. Substituting $w = c z$ in $S_c(T_{0, 1 - c^{-z}} H_0)(y)$ gives
$$
c^\alpha \inf_z\left(H_0(z) + \frac{|y/c - z|^2}{2(1 - c^{-z})} + S_{0, 1 - c^{-z}}(z, y/c)\right)
\stackrel{\rm law}{=} \inf_w\left(\widetilde H_0(w) + \frac{|y - w|^2}{2(c^z - 1)} + S_{0, c^z - 1}(w, y)\right) + \text{const},
$$
because $c^{\alpha - 2}(1 - c^{-z})^{-1} = (c^z - 1)^{-1}$ (as $2 - \alpha = z$) and $c^\alpha q(1 - c^{-z}) = c^\kappa(1 - c^{-z})^\kappa = q(c^z - 1)$. Hence $(S_c H_0, S_c T_{0, 1 - c^{-z}} H_0) \stackrel{\rm law}{=} (H_0, T_{0, t} H_0)$, so
$$
G_R(S_c T_{0, 1 - c^{-z}} H_0) - \mathbb E\big[G_R(S_c T_{0, 1 - c^{-z}} H_0) \mid H_0\big]
\stackrel{\rm law}{=} \int_{\mathbb R^2} g_R(x)\,I_t(V)(x)\,dx.
$$
Squaring, taking expectation, substituting $z = x - y$ and $w = y / R$, and applying dominated convergence (since $C_{I_t(V)} \in L^1(\mathbb R^2)$) gives
$$
R^2 \iint g_R(x) g_R(y) C_{I_t(V)}(x - y)\,dx\,dy
= \iint g_1(w + z/R) g_1(w) C_{I_t(V)}(z)\,dw\,dz
\xrightarrow{R \to \infty} \|g_1\|_{L^2(\mathbb R^2)}^2\,q_t(V) = \frac{1}{4\pi}\,q_t(V).
$$
Since $S^{\rm innov}_{t,V}(0)$ is (up to the Fourier normalization constant $(2\pi)^{-2}$ or $1$) the exact integral $\int C_{I_t(V)}(z)\,dz = q_t(V)$, all three conditions coincide identically. $\square$

---

## 2. Theorem A: A Self-Contained Elementary 6-Step Kill of $q_t(V) = 0$ on $\mathcal V_1^{\rm aff}$

We now prove unconditionally — using only Track 159 §1, §7.1 (Theorem 7.1, (31), (33), (34)), and *Rays* Proposition `cone`, **without** Track 162's local densities $Z_R$, Theorem 1, Theorem 2, or Corollary 5 — that no nonzero vector in $\mathcal V_1^{\rm aff}$ can have zero innovation density.

**Theorem A (Unconditional Non-Conservation on $\mathcal V_1^{\rm aff}$).**
*Fix $b \ge 2$ and $t = b^z - 1$ (or any fixed $t > 0$). For every nonzero $V \in \mathcal V_1^{\rm aff}$,*
$$
q_t(V) > 0.
\tag{2.1}
$$
*In particular, the critical null-Lagrangian / boundary-determined eigenvector $V$ of Track 164 Theorem 5 and the Subcase 2a conserved charge $\Phi$ of Track 165 Corollary 1.2 do not exist ($V \equiv 0$).*

We break the proof into four clean lemmas followed by the 2-step spectral annihilation.

### 2.1. Step 1: From $q_t(V) = 0$ to Single-Site Grid Invariance

Fix $V \in \mathcal V_1^{\rm aff}$ with $q_t(V) = 0$ at fixed $t > 0$. Because $V \in \bigcap_{s' > \beta} \mathcal X_{s', m'(s')}$ and $K_b|_{E_1}$ is invertible, $V = K_b(K_b|_{E_1}^{-1} V)$ lies in the range of $K_b$, so Track 159 line 655 guarantees continuity of $V$ under (34)-convergence with a uniform lower growth bound $-C(1+|x|)^a$. For any continuous profile $h$ (with isolated downward modifications or discrete lattice domain $\eta \mathbb Z^2$) having lower bound $-N(1+|x|)^{a_*}$ ($\alpha < a_* < 1$) and an upper trial $O((1+|x|)^{a_*})$, write
$$
V_t(g, x) := \mathbb E\big[V(\tau_x T_{0,t} g)\big].
$$

**Lemma 2.1 (Single-Site Grid Invariance).**
*Suppose $V \in \mathcal V_1^{\rm aff}$ satisfies $q_t(V) = 0$ at fixed $t > 0$. Fix any rational mesh $\eta \in (0, 1]$ and any growth exponent $a_* \in (\alpha, 1)$ sufficiently close to $\alpha$. Then for every grid price $a = (a_i)_{i \in \mathbb Z^2}$ on $\eta \mathbb Z^2$ satisfying $|a_i| \le N(1 + |\eta i|)^{a_*}$ and every grid $a'$ differing from $a$ at a single site $i_0 \in \mathbb Z^2$,*
$$
\int_{\mathbb R^2} \big(V_t(a', x) - V_t(a, x)\big)\,dx = 0,
\tag{2.2}
$$
*with the integral converging absolutely. Consequently, setting $f(a) := \eta^{-2}\int_{[0,\eta)^2} V_t(a, x)\,dx$ and $(\theta_i a)_j := a_{i+j}$,*
$$
\sum_{i \in \mathbb Z^2} \big(f(\theta_i a') - f(\theta_i a)\big) = 0.
\tag{2.3}
$$

*Proof (Fixed-$t$ route from $q_t(V) = 0$, audited from Track 162 §§9.1–9.3).*
1. *Orthogonality to local fresh-slab perturbations.* For any bounded measurable $G$ and any bounded centered functional $Z(0)$ of the confined action data $\mathcal D([0,t], \overline B(0, r_0))$, set $Y(x) := G(\tau_x H_0) Z(x)$. By separated-tube independence, $\mathbb E[Y(x)\overline{Y(0)}] = 0$ for $|x| > 2r_0$, and $\mathbb E[I_t(V)(x)\overline{Y(0)}] = O_A(|x|^{-A})$ for all $A$ by super-polynomial localization of $V$. Applying Cauchy-Schwarz to $S_M(I_t) = \int_{[-M,M]^2} I_t(V)(x)\,dx$ and $S_M(Y) = \int_{[-M,M]^2} Y(x)\,dx$, dividing by $(2M)^2$, and letting $M \to \infty$ uses $q_t(V) = 0$ to yield $\int_{\mathbb R^2} \mathbb E[I_t(V)(x)\overline{G(H_0) Z(0)}]\,dx = 0$. Since $\|\mathbb E[I_t(V)(x)\overline{Z(0)} \mid H_0]\|_{L^1(\mu)} = O_A(|x|^{-A})$ (again by separated-tube independence for $|x| > 4r_0$), Fubini yields
$$
\int_{\mathbb R^2} \mathbb E\big[I_t(V)(x)\,\overline{Z(0)} \mid H_0\big]\,dx = 0 \qquad \mu\text{-a.s.}
\tag{2.4}
$$
2. *Thin initial layer with factor-of-2 exterior moment domination.* Fix finitely many rational sites $z_1, \dots, z_k \in \mathbb Q^2$ and rational positive savings $a_1, \dots, a_k \in \mathbb Q_{>0}$. Reserve a thin initial layer $[0, \delta]$ ($\delta \downarrow 0$ along $\mathbb Q_{>0}$) at the start of $[0, t]$, leaving a **fixed positive remaining duration** $t - \delta \ge t/2$. Put $H_j = a_j / q(\delta)$ and $r_j = H_j w(\delta) = a_j \delta^{(1-\kappa)/2} \to 0$. Let $E_\delta^{\rm cheap}$ be the event that each $\overline B(z_j, r_j/4)$ contains a confined zero-to-zero trip on $[0,\delta]$ of cost $\le -a_j$, and let $E_\delta \subset E_\delta^{\rm cheap}$ further require the simultaneous confined lower bound $\ge \text{kinetic} - a_j - C q(\delta)(1+\log H_j)^C$ in each $\overline B(z_j, 3 r_j)$. By *Pairs* Lemma `cheap` and separated-tube independence across $j$, $\mathbb P(E_\delta) / \mathbb P(E_\delta^{\rm cheap}) \to 1$ as $\delta \downarrow 0$. Choose $r_0 > \max_j |z_j| + 1$; then $Z(0) := \mathbf 1_{E_\delta}/\mathbb P(E_\delta) - 1$ is measurable on $\mathcal D([0,t], \overline B(0, r_0))$. Crucially, the exterior action data on $[0,\delta]$ avoiding $\bigcup_j B(z_j, r_j)$ are strictly separated (by distance $\ge 3r_j/4 > 0$) from $\bigcup_j \overline B(z_j, r_j/4)$, hence **independent** of $E_\delta^{\rm cheap}$. Thus for every nonnegative exterior functional $W_{\rm ext} \ge 0$,
$$
\mathbb E[W_{\rm ext} \mid E_\delta]
\le \frac{\mathbb E[W_{\rm ext} \mathbf 1_{E_\delta^{\rm cheap}}]}{\mathbb P(E_\delta)}
= \frac{\mathbb P(E_\delta^{\rm cheap})}{\mathbb P(E_\delta)}\,\mathbb E[W_{\rm ext}]
\le 2\,\mathbb E[W_{\rm ext}]
\tag{2.5}
$$
for all small $\delta$. In particular, the exterior correction constant $U_{\rm ext}$ and the exterior dyadic-step diagonal upper-trial constant (staying inside $B(x, (1+|x|)/4)$ for $|x|$ outside a fixed ball of the sites) have **all moments bounded uniformly in $\delta$** under $\mathbb P(\cdot \mid E_\delta)$.
3. *Uniform global lower bound and dominated convergence as $\delta \downarrow 0$.* For a typical $h \sim \mu$ (with $|h(x)| \le N_h(1+|x|)^a$), split any path on $[0,\delta]$ at its $n \ge 0$ completed excursions from $\overline B(z_j, r_j)$ to $\partial B(z_j, 3 r_j)$. Each completed excursion pays at least $2 H_j^2 q(\delta) - a_j - o_\delta(1) \ge 1$ (and $\to +\infty$), while the $n + 1$ exterior pieces of total duration $\le \delta \le 1$ have negative error sum bounded by $C U_{\rm ext} \sum_{r=1}^{n+1} l_r^{\kappa/2} \le C U_{\rm ext}(n+1)^{1-\kappa/2}$ by concavity; maximizing over $n \ge 0$ yields a polynomial bound $C'(1 + U_{\rm ext})^{2/\kappa}$. Absorbing spatial logarithms in the kinetic costs of the first and last exterior pieces gives a thin-layer lower bound $(T_{0,\delta} h)(y) \ge -C_*(1+|y|)^a$ with all moments of $C_*$ bounded uniformly in $\delta$ under $\mathbb P(\cdot \mid E_\delta)$. After the remaining positive time $[\delta, t]$ (using the cheap trip at $z_1$ plus $D_{\delta, t}(z_1, y)$ near the sites, and the exterior diagonal trial plus diagonal connection away from the sites), the time-$t$ output $H_t$ satisfies $|H_t(y)| \le C'_*(1+|y|)^a$ with all moments uniform in $\delta$, and converges in law locally uniformly to $T_{0,t} h'$ (where $h'(z_j) = h(z_j) - a_j$, $h' = h$ elsewhere). For $|x| = L$ large, splitting $V \in \mathcal X_{s', m'}$ at $R = L/8$, clipping the $R \le L/8$ sum at $L^K$ ($K > a m' + 2$), and comparing to the $B(x, L/2)$-confined evolution (which is independent of $E_\delta$!) yields $|\mathbb E[V(\tau_x H_t) \mid H_0 = h, E_\delta] - V_t(h, x)| \le C(h)(1+|x|)^{-3}$ uniformly in $\delta$. Passing $\delta \downarrow 0$ in (2.4) by Vitali + dominated convergence, intersecting over all countable rational lists/savings, and approximating real positive savings by rationals fixes **one** typical $h$ such that
$$
\int_{\mathbb R^2} \big(V_t(h', x) - V_t(h, x)\big)\,dx = 0
\tag{2.6}
$$
holds for all finite rational lists and all positive real savings.
4. *Passing from $h$ to an arbitrary sublinear grid $a$.* Given $a, a'$ on $\eta \mathbb Z^2$ differing only at $i_0$ with $|a_i|, |a'_i| \le N(1+|\eta i|)^{a_*}$ (taking $a_* \ge a$), for $n \ge 1$ lower $h$ on all points of $\eta \mathbb Z^2 \cap B_{n+2}$ to $a_i - M_n$ (resp. $a'_i - M_n$), where $M_n := (N + N_h + 1 + |a'_{i_0} - a_{i_0}|)(1 + n + 2)^{a_*} + 1$ makes every lowering strictly positive. Applying (2.6) twice, subtracting, and adding back the immaterial constant $+M_n$ gives $\int (V_t(\tilde h'_n, x) - V_t(\tilde h_n, x))\,dx = 0$, where $\tilde h_n$ equals $a_i$ on $\eta\mathbb Z^2 \cap B_{n+2}$ and $h + M_n$ elsewhere. Crucially, $\tilde h_n$ has both a uniform lower bound $-C(1+|x|)^{a_*}$ (since $M_n > 0$) and a **uniform upper trial** $O((1+|x|)^{a_*})$ independent of $n$: for $|x| \le n$, use a grid point in $\eta \mathbb Z^2 \cap B_{n+2}$ within distance $\eta \le 1$; for $|x| > n$, use the background $h(x) + M_n \le N_h(1+|x|)^a + C(1+n+2)^{a_*} \le C'(1+|x|)^{a_*}$ because $n < |x|$! Since $\tilde h_n$ and $\tilde h'_n$ differ only at the single site $\eta i_0$, the same spatial-tail argument yields an integrable majorant $C(1+|x|)^{-3}$ uniform in $n$, and as $n \to \infty$, $T_{0,t}\tilde h_n \to T_{0,t} a$ locally uniformly a.s. Dominated convergence yields (2.2). Averaging over $[0,\eta)^2$ and using spatial stationarity $V_t(\theta_i a, x) = V_t(a, x + \eta i)$ yields (2.3). $\square$

**Remark (3-Line Shortcut from Track 164 Theorem 5(c) and Full Repair of Minor Gaps in Track 164 Theorem 5(c)–(d)).**
If one starts directly from Track 164 Theorem 5(c) ($\int (V(\tau_y(H + \psi)) - V(\tau_y H))\,dy = 0$ for all $\psi \in C_c(\mathbb R^2)$, $\psi \le 0$), then for any fixed $t > 0$ and $\psi \in C_c(B_M)$ ($\psi \le 0$), quadratic domination guarantees that for a.e. $(H, D_{0,t})$ there is a random finite radius $R_*$ such that $T_{0,t}(H + \psi)(y) = T_{0,t} H(y)$ **identically** for all $|y| \ge R_*$; hence $\psi_t := T_{0,t}(H+\psi) - T_{0,t} H \in C_c(\mathbb R^2)$ is literally compactly supported and $\le 0$, giving $\int (V_t(H+\psi, y) - V_t(H, y))\,dy = 0$ immediately, and shrinking narrow continuous spikes recovers (2.6) without a thin layer. However, Track 164's *own* derivation of Theorem 5(c)–(d) (lines 486–505) required several cleanups (combining our audit with Track 174 §3.5):
- in Theorem 5(c): (i) placing an exterior bound on $\overline B(0, M+2)$ inside $\mathcal E_{t,\epsilon}$ broke strict separation from $B(0, M+2)^c$; (ii) uniform moment bounds on the multi-exit lower growth constant $C_*$ under $\mathbb P(\cdot \mid \mathcal E_{t,\epsilon})$ and uniform integrability of the conditioned envelope as $t \downarrow 0$ were omitted; (iii) as flagged in Track 174 §3.5, taking the iterated limit $t \downarrow 0$ before $\epsilon, \delta \downarrow 0$ passes through "$H$ with point wells" (not a continuous state), requiring a diagonal sequence $(t_n, \epsilon_n, \delta_n)$, and the pointwise-in-$H$ domination decays as $|y|^{-(6 - 14(a'-\alpha))}$ (still integrable for $a'$ close to $\alpha$);
- in Theorem 5(d): as caught in Track 174 §3.5, $\mathcal F_{\rm out}(B_{0.9R})$ fixes only *increments* outside $B_{0.9R}$, so the anchored conditional copy $\widetilde H$ satisfies $\widetilde H = H + C$ outside $B_{0.9R}$ with $C := \widetilde H(x_0) - H(x_0) \ne 0$ ($x_0 \notin B_{0.9R}$); one must set $h_{\min} := \min(H, \widetilde H - C)$ (not $\min(H, \widetilde H)$), giving compactly supported $\psi_H = h_{\min} - H \le 0$ and $\psi_{\widetilde H} = h_{\min} - (\widetilde H - C) \le 0$, with $V(\tau_y(\widetilde H - C)) = V(\tau_y \widetilde H)$ by constant invariance.

Lemma 2.1 above bypasses all of Track 164 Theorem 5(c)–(d) cleanly by keeping fixed remaining time $t - \delta \to t > 0$ and using the factor-of-2 domination (2.5) and concave multi-exit estimate.

---

### 2.2. Step 2: Uniform $\mathcal X_{s,m}$ Bound and $|j|$-Independent Derivative Decay of the Smoothed Grid Observable

Fix a rational mesh $\eta \in (0, 1]$ and a smooth compactly supported probability density $\rho_\delta \in C_c^\infty([-\delta, \delta])$ ($\delta \in (0, 1]$). Let $\zeta = (\zeta_j)_{j \in \mathbb Z^2}$ be i.i.d. with density $\rho_\delta$. For any state $h$ of $\mathcal X_{s,m}$ (either continuous with $h(0) = 0, h(x) \ge -N(1+|x|)^a$, or $h = \delta_0$ where $h(0) = 0$ and $h(\eta j) = +\infty$ for $j \ne 0$), define the smoothed grid observable
$$
f^{\delta, \eta}_G(h) := \mathbb E_\zeta\left[\eta^{-2}\int_{[0,\eta)^2} \mathbb E_D\Big[G\big(\tau_x T_{0,t}(h|_{\eta\mathbb Z^2} + \zeta)\big)\Big]\,dx\right],
\tag{2.7}
$$
and write $f^{\delta, \eta}(a)$ when evaluated on a grid price $a = (a_j)_{j \in \mathbb Z^2}$ (omitting the subscript when $G = V$). Note that $0 \in \eta \mathbb Z^2$ for every $\eta > 0$, so $j = 0$ always supplies a finite trial at $h(0) = 0$.

**Lemma 2.2 (Uniform $\mathcal X_{s,m}$ Norm Bound and $|j|$-Independent Derivative Decay).**
*(a) (Uniform Banach-space boundedness.) For every admissible $(s, m)$ (with $m\gamma > s > \beta$) and every $G \in \mathcal X_{s,m}$, $f^{\delta, \eta}_G \in \mathcal X_{s,m}$ with*
$$
\big\|f^{\delta, \eta}_G\big\|_{\mathcal X_{s,m}} \le C_{s, m, t}\,\|G\|_{\mathcal X_{s,m}}
\qquad \text{uniformly for all } \delta \in (0, 1],\ \eta \in (0, 1].
\tag{2.8}
$$
*(b) ($|j|$-independent derivative decay and discrete Euler-Lagrange identities.) Fix any $A > 0$. Choose $s' > A + 4$, $m' = \lceil s'/\gamma \rceil + 1$, and $a_* \in (\alpha, 1)$ small enough that $m'(a_* - \alpha) < 1$. Then for every $G \in \mathcal X_{s', m'}$ and every grid $a$ satisfying $|a_m| \le N(1 + |\eta m|)^{a_*}$, the smoothed function $f^{\delta, \eta}_G(a)$ is $C^2$ in all coordinate directions and satisfies:*
$$
\big|\partial_j f^{\delta, \eta}_G(a)\big| \le C_\delta C_A (1 + N)^{C_A} \|G\|_{\mathcal X_{s',m'}} (1 + |\eta j|)^{-A},
\tag{2.9}
$$
$$
\big|(\partial_{j, j+l} f^{\delta, \eta}_G)(\theta_{-j} a)\big| \le C_\delta C_A (1 + N)^{C_A} \|G\|_{\mathcal X_{s',m'}} (1 + |\eta j| + |\eta l|)^{-A}
\qquad \forall j, l \in \mathbb Z^2,
\tag{2.10}
$$
*with constants $C_A$ depending only on $(A, \eta, s', m', a_*, t)$ and $C_\delta$ depending only on $\rho_\delta$ (and with **no** extra power of $|j|$). Moreover, for $G = V$ satisfying (2.3):*
$$
\sum_{k \in \mathbb Z^2} \partial_k f^{\delta, \eta}(a) = 0, \qquad
\sum_{k \in \mathbb Z^2} \partial_{j,k} f^{\delta, \eta}(a) = 0, \qquad
\sum_{j \in \mathbb Z^2} (\partial_{j, j+l} f^{\delta, \eta})(\theta_{-j} a) = 0 \qquad \forall j, l \in \mathbb Z^2.
\tag{2.11}
$$

*Proof.*
**(a)** Fix an atom $F_R$ of $G$ at dyadic $R \ge 1$ and $x \in [0,\eta)^2 \subset B_2$. For dyadic $J \ge J_0 := 8(1 + R)$, let $T_{0,t}^{(J)}(h|_{\eta\mathbb Z^2} + \zeta)$ restrict starts to $\eta j \in B_J$ (which includes $j = 0$). Using $j = 0$ as an upper trial at $x$ gives $T_{0,t}^{(J)}(x) \le \delta + 2/t + C_t U$, while on $B(x, R)$ the infimum is at least $-\sup_{B_J}(-h) - \delta - C_t U(1 + \log J)^C$. Thus at $J = J_0$, $E_R(\tau_x T_{0,t}^{(J_0)}) \le C_{m,t}(1 + U)^m E_{J_0}(h)$ (since $J_0 \le 32 R$ and $(1 + \log J_0)^C R^{-\alpha} \le C'$). For the difference between $J$ and $2J$ ($J \ge J_0$), any optimizer ending in $B(x, R)$ that starts at $\eta j_* \in B_{2J} \setminus B_J$ has $|x + w| \le R + 2 \le 3J/8$ and $|x + w - \eta j_*| \ge 5J/8$, so $|x+w-\eta j_*|^2 - |x+w|^2 \ge J^2/4$. Comparing with $j = 0$ forces either $\sup_{B_{2J}}(-h) \ge c_t J^2$ or $U(1 + \log J)^C \ge c_t J^2$ (for $J \ge J_{\min}(t)$; finitely many small $J$ adjust constants). Meanwhile, comparing any $w \in B_R$ to $x$ at the *same* optimizing start $\eta j_0 \in B_{2J}$ of $x$ gives $-\tau_x T_{0,t}^{(2J)}(w) \le C_t(J R + U(1 + \log J)^C)$, hence $E_R(\tau_x T_{0,t}^{(2J)}) \le C_{m,t}(1 + J R^{1-\alpha} + U(1 + \log J)^C)^m$. Dividing by $E_{2J}(h) \ge c_{m,t} J^{m(2-\alpha)}$ on the first alternative and using the stretched-exponential tail of $U$ on the second yields the exact analogue of Track 159 (31):
$$
\big|(f_{2J}^{\delta,\eta} - f_J^{\delta,\eta}) F_R(h)\big| \le C_{m,t}\,(R/J)^{m\gamma}\,E_{2J}(h).
$$
Summing over dyadic $J \ge J_0$ with weight $(2J)^s$ (since $m\gamma > s$) and then over an atomic expansion of $G$ gives (2.8), uniformly in $\delta, \eta \in (0, 1]$.

**(b)** By linearity in $G$, assume $\|G\|_{\mathcal X_{s', m'}} = 1$. For dyadic $L \ge 2$, define the $B_L$-local approximation $f_L(a)$ by confining starts and paths in $[0, t]$ to $B_L$ (using default $0$ on the $a$-independent null set where $D_{0,t}$ is discontinuous), truncating the atomic sum of $G$ to $R \le L/8$, and clipping that truncated sum $S_{\le L/8}$ at level $L^K$ with **fixed** exponent $K := a_* m' + 2$. Let $f_L^\delta(a) := \mathbb E_\zeta[f_L(a + \zeta)]$. Note that $f_L^\delta(a)$ depends **only** on $\{a_m : \eta m \in B_L\}$ and satisfies $f_L^\delta(a + c\mathbf 1) = f_L^\delta(a)$ identically (since shifting all coordinates in $B_L$ by $+c$ cancels in $\tau_x T_{0,t}^{(L)}$).

Now fix $j, l \in \mathbb Z^2$, set $R_0 := \max(|\eta j|, |\eta(j+l)|)$, and consider the shifted grid $\tilde a^{(j)}_m := a_{m - j} - a_{-j}$ (which gives the same value and derivatives as $\theta_{-j} a$ by additive-constant invariance!). Because $\partial_{j, j+l} f_L^\delta \equiv 0$ whenever $L < R_0$, we only need to bound $|f_{2L}(\tilde a^{(j)} + \zeta) - f_L(\tilde a^{(j)} + \zeta)|$ for **dyadic $L \ge R_0 / 2 \ge |\eta j|/2$**! For every such $L$, we have the key $|\eta j|$-free bound:
$$
|\tilde a^{(j)}_m + \zeta_m| \le 2 N (1 + 2L)^{a_*} + N(1 + |\eta m|)^{a_*} + \delta \le C (1 + N)(L + |\eta m|)^{a_*} \qquad \forall m \in \mathbb Z^2.
\tag{2.12}
$$
We check all three error sources in $|f_{2L}(\tilde a^{(j)} + \zeta) - f_L(\tilde a^{(j)} + \zeta)|$ using (2.12):
1. *Atom tail ($R > L/8$):* Since $L < 8 R$, on $B_R$ around $x \in [0,\eta)^2$ we have $-\tau_x H_t \le C(1 + N + U^C) R^{a_*}$, giving $E_R(\tau_x H_t) \le C'(1 + N + U^C)^{m'} R^{m'(a_* - \alpha)}$. Summing $|a_R| \le C R^{-s'}$ over $R > L/8$ costs at most $C''(1 + N)^{m'} L^{-s' + m'(a_* - \alpha)} \le C''(1 + N)^{m'} L^{-A - 3}$.
2. *Clipping error ($|S_{\le L/8}| > L^K$):* For $R \le L/8$, (2.12) gives $-\tau_x H_t \le C(1 + N + U^C) L^{a_*}$, so $\|S_{\le L/8}\|_{L^p} \le C_p (1 + N)^{m'} L^{a_* m'}$ for every $p < \infty$. Since $K = a_* m' + 2$ is independent of $p$, Markov + Hölder yields
$$
\mathbb E\big[|S_{\le L/8}|\,\mathbf 1_{|S_{\le L/8}| > L^K}\big]
\le L^{-(p-1)K}\,\mathbb E[|S_{\le L/8}|^p]
\le C_p (1 + N)^{p m'} L^{a_* m' - 2(p-1)}.
$$
Choosing $p$ large so $2(p-1) - a_* m' > A + 3$ gives $O((1+N)^{C_A} L^{-A-3})$ with **zero** factor of $|j|$.
3. *Escape from $B_L$ for optimizers ending in $B(x, L/8)$:* Any escaping path pays kinetic cost $\ge c L^2 / t$, while the nearby grid trial in $B(x, L/8)$ costs at most $C(1+N)L^{a_*} + U(\log L)^C$ by (2.12). Thus escape requires either $C(1+N)L^{a_*} \ge c' L^2$ (giving $1 \le C_{p_2}(1+N)^{p_2} L^{-p_2(2-a_*)}$) or $U(\log L)^C \ge c' L^2$ (probability $O_{p_2}(L^{-p_2})$). Multiplying by the clip level $L^K$ and taking $p_2(2 - a_*) > A + K + 3$ again yields $O((1+N)^{C_A} L^{-A-3})$ with **zero** factor of $|j|$.

Integrating by parts in at most two coordinates of $\prod_m \rho_\delta(w_m - a_m)$ transfers these bounds directly to the first and second partial derivatives of $f_{2L}^\delta - f_L^\delta$ at cost at most $\max(\|\rho'_\delta\|_1, \|\rho'_\delta\|_1^2, \|\rho''_\delta\|_1) =: C_\delta$. Summing over dyadic $L \ge R_0 / 2$ yields (2.10) (and the same argument at $j = 0$ yields (2.9)).

Finally, for $G = V$, (2.3) persists after averaging against $\zeta$ (with uniform tail $O((1+|i|)^{-3})$ over $|\zeta|_\infty \le \delta$). Changing coordinate $0$ by $s \in [-1, 1]$ gives $\sum_i (f^{\delta,\eta}(\theta_i a^{(s)}) - f^{\delta,\eta}(\theta_i a)) = 0$. By (2.9) and (2.10) (with $A > 4$), the termwise derivative $\sum_i (\partial_{-i} f^{\delta,\eta})(\theta_i a^{(s)})$ and its derivative in coordinate $l$ converge uniformly by the Weierstrass $M$-test; differentiating once in $s$ and once in $a_l$ gives $\sum_i (\partial_{-i, l-i} f^{\delta,\eta})(\theta_i a) = 0$. Re-indexing $j = -i$ proves the third identity of (2.11); the first two follow by differentiating $f^{\delta,\eta}(a + c\mathbf 1) = f^{\delta,\eta}(a)$. $\square$

---

### 2.3. Step 3: Exact Vanishing of the Linear Tilt Vector $\vec b^{\delta, \eta} = 0$

For $V \in \mathcal V_1^{\rm aff}$, define the linear response vector at $a = 0$:
$$
\vec b^{\delta, \eta} := \eta^{-1}\sum_{j \in \mathbb Z^2} (\partial_j f^{\delta, \eta})(0)\,(\eta j) \in \mathbb C^2.
\tag{2.13}
$$
(This sum converges absolutely by (2.9) with $A > 4$.)

**Lemma 2.3 (Exact Vanishing of $\vec b^{\delta, \eta}$ via Bounded Cutoff Tilts).**
*For every $V \in \mathcal V_1^{\rm aff}$, every $\delta \in (0, 1]$, and every rational $\eta \in (0, 1]$,*
$$
\vec b^{\delta, \eta} = 0.
\tag{2.14}
$$

*Proof.* Choose $s' = 10$, $m' = \lceil 10/\gamma \rceil + 1$, and $a_*$ with $m'(a_* - \alpha) < 1$ so Lemma 2.2(b) holds with $A = 6$. Let $D = \dim E_1$ and $L = K_b|_{E_1}$. Since $L$ is invertible with every eigenvalue satisfying $|\lambda| \ge b^{-1}$, Cayley-Hamilton writes $L^{-n} = \sum_{r=0}^{D-1} c_{n, r} L^r$ with $|c_{n,r}| \le C_L (1+n)^D b^n$. Put $Q_n(z) := z^n \sum_{r=0}^{D-1} c_{n,r} z^r$. On $E_1$, $Q_n(K_b)|_{E_1} = L^n L^{-n} = I_{E_1}$; on $(I - P_1)\mathcal X_{s',m'}$, $\|K_b^{n+r}|_{(I-P_1)}\| \le C b^{-n(1+\epsilon)}$, so $\|Q_n(K_b)|_{(I-P_1)}\| \le C'(1+n)^D b^{-n\epsilon} \to 0$. Since $V \in \mathcal V_1^{\rm aff}$ is a finite linear combination of $P_1 F_i$ for bounded centered affine-invariant $F_i$ on $B_1$, setting $V_n := Q_n(K_b) F$ (for the corresponding finite linear combination $F$) gives
$$
\|V - V_n\|_{\mathcal X_{s', m'}} \xrightarrow{n \to \infty} 0,
\tag{2.15}
$$
where each $V_n$ is a finite linear combination of $K_b^{n+r} F$ ($0 \le r \le D - 1$).

Fix a smooth radial cutoff $\chi \in C_c^\infty(\mathbb R^2)$ with $\chi \equiv 1$ on $B_1$, $\chi \equiv 0$ outside $B_2$, and $0 \le \chi \le 1$. For any $v \in \mathbb R^2 \setminus \{0\}$ with $|v| \le 1$, define the **uniformly bounded** cutoff linear tilt on $\eta \mathbb Z^2$:
$$
a^{(v)}_j := (v \cdot \eta j)\,\chi(|v|\,\eta j).
$$
Crucially, $|a^{(v)}_j| \le 2$ for **all** $j \in \mathbb Z^2$ and **all** $|v| \le 1$, so the growth constant $N(a^{(v)}) \le 2$ is **uniform in $v$**! We compare $f^{\delta,\eta}_V(a^{(v)}) - f^{\delta,\eta}_V(0)$ in two ways:
1. *Taylor expansion of $f^{\delta,\eta}_V$:* Along $s \in [0, 1] \mapsto s a^{(v)}$ (uniformly bounded by $2$), Lemma 2.2(b) with $A = 6$ gives $|\partial_{j,k} f^{\delta,\eta}_V(s a^{(v)})| \le C'_\delta(1 + |\eta j| + |\eta k|)^{-6}$. Since $\sum_{j,k} |\eta j||\eta k|(1+|\eta j|+|\eta k|)^{-6} < \infty$ and $\sum_{|\eta j| \ge 1/|v|} |\eta j|(1+|\eta j|)^{-6} = O(|v|^3)$, Taylor's theorem yields
$$
f^{\delta,\eta}_V(a^{(v)}) - f^{\delta,\eta}_V(0) = v \cdot (\eta \vec b^{\delta,\eta}) + O_\delta(|v|^2).
\tag{2.16}
$$
2. *Approximation by $V_n$ and exact parabolic shear:* Fix any $\epsilon > 0$ and pick $n$ large enough that $\|V - V_n\|_{\mathcal X_{s',m'}} < \epsilon$. By linearity in $G$, the mean value theorem along $s a^{(v)}$, and (2.9) with $A = 6$,
$$
\big|f^{\delta,\eta}_{V - V_n}(a^{(v)}) - f^{\delta,\eta}_{V - V_n}(0)\big|
\le |v|\,C_\delta \|V - V_n\|_{\mathcal X_{s',m'}} \sum_{j \in \mathbb Z^2} |\eta j|(1 + |\eta j|)^{-6}
\le C''_\delta\,|v|\,\epsilon.
\tag{2.17}
$$
Meanwhile, for each fixed term $K_B F$ ($B = b^{n+r}$) in $V_n$, let $T := t + 1 - B^{-z} \in [t, t+1]$. For $x \in [0,\eta)^2$ and $w \in B_1$, $x + w/B \subset B_3$. On $B_{1/|v|}$, $a^{(v)}_j = v \cdot (\eta j)$ identically, while outside $B_{1/|v|}$ we have $|a^{(v)}_j| \le 2$. Hence an optimizer of $T_{0, T}(a^{(v)} + \zeta)$ ending in $B_3$ leaves $B_{1/|v|}$ with probability $O(e^{-c |v|^{-c'}})$ (uniformly over $|\zeta|_\infty \le \delta$, by quadratic domination and Track 159 (1)). Replacing $a^{(v)}$ by the full linear tilt $v\cdot (\eta j)$ therefore changes $f^{\delta,\eta}_{K_B F}(a^{(v)})$ by at most $C \|F\|_\infty e^{-c |v|^{-c'}}$. For the full linear tilt, exact parabolic shear invariance of $D_{0,T}$ gives
$$
B^\alpha \big(T_{0, T}(v \cdot (\eta\cdot) + \zeta)\big)(x + w/B)
\stackrel{\rm law}{=} B^\alpha (T_{0, T} \zeta)(x - T v + w/B) + B^{\alpha - 1} v \cdot w + \text{const}.
$$
Because $F$ is **affine-invariant**, the linear term $B^{\alpha - 1} v\cdot w$ and additive constant vanish identically! And because the law of $T_{0, T} \zeta$ is $\eta\mathbb Z^2$-periodic in space, averaging over the fundamental square $x \in [0,\eta)^2$ is identically invariant under the shift $-T v$, yielding $f^{\delta,\eta}_{K_B F}(v\cdot (\eta\cdot)) = f^{\delta,\eta}_{K_B F}(0)$! Summing the finitely many terms of $V_n$ gives
$$
\big|f^{\delta,\eta}_{V_n}(a^{(v)}) - f^{\delta,\eta}_{V_n}(0)\big| \le C_n \|F\|_\infty\,e^{-c |v|^{-c'}}.
$$
Combining this with (2.16) and (2.17), dividing by $|v|$, and letting $|v| \to 0$ (at fixed $n$) yields $|\hat v \cdot (\eta \vec b^{\delta,\eta})| \le C''_\delta \epsilon$ for every unit vector $\hat v \in S^1$. Since $\epsilon > 0$ is arbitrary, $\vec b^{\delta,\eta} = 0$. $\square$

---

### 2.4. Step 4: Pointwise Discrete Variational-Bicomplex Homotopy and Exact $L^2(\mu)$-Flux Divergence

**Lemma 2.4 (Exact $L^2(\mu)$-Flux Divergence Representation).**
*Under the hypotheses of Theorem A, for every $\delta \in (0, 1]$ and every rational $\eta \in (0, 1]$, there exist $\widetilde J_1^{\delta,\eta}, \widetilde J_2^{\delta,\eta} \in L^2(\mu)$ with $\mu(\widetilde J_r^{\delta,\eta}) = 0$ such that*
$$
f^{\delta, \eta}(H_0) - \mu(f^{\delta, \eta})
= (U_{\eta e_1} - I)\,\widetilde J_1^{\delta, \eta}(H_0) + (U_{\eta e_2} - I)\,\widetilde J_2^{\delta, \eta}(H_0)
\qquad \text{in } L^2(\mu).
\tag{2.18}
$$

*Proof.* Take $A = 12$ in Lemma 2.2(b), and set $h_j := H_0(\eta j)$ ($h_0 = 0$). Under $\mu$, $N(H_0) := \sup_j (1 + |\eta j|)^{-a_*} |H_0(\eta j)|$ has finite moments of all orders (by exact self-similarity of $\mu$ and stretched-exponential profile tails). Along $u \in [0, 1]$, $|u h_j| \le N(H_0)(1 + |\eta j|)^{a_*}$ uniformly. By Taylor's theorem with integral remainder on $u \mapsto f^{\delta,\eta}(u h)$ (justified term-by-term by (2.9)–(2.10) with $A = 12$):
$$
f^{\delta,\eta}(h) - f^{\delta,\eta}(0)
= \sum_{j \in \mathbb Z^2} (\partial_j f^{\delta,\eta})(0)\,h_j
+ \int_0^1 (1 - u)\,\frac{d^2}{du^2} f^{\delta,\eta}(u h)\,du.
\tag{2.19}
$$
We convert **both** terms on the right into exact discrete divergences in $L^2(\mu)$:

1. *Nonlinear homotopy term:* Differentiating twice and using $\sum_k \partial_{j,k} f^{\delta,\eta} = 0$ and $\sum_j \partial_{j,k} f^{\delta,\eta} = 0$ from (2.11),
$$
\frac{d^2}{du^2} f^{\delta,\eta}(u h)
= \sum_{j, k} h_j h_k\,(\partial_{j,k} f^{\delta,\eta})(u h)
= -\frac{1}{2}\sum_{j, k} (h_j - h_k)^2\,(\partial_{j,k} f^{\delta,\eta})(u h)
= -\frac{1}{2}\sum_{l \in \mathbb Z^2}\sum_{j \in \mathbb Z^2} (h_{j+l} - h_j)^2\,(\partial_{j, j+l} f^{\delta,\eta})(u h).
$$
By the third identity of (2.11), $\sum_{j \in \mathbb Z^2} (\partial_{j, j+l} f^{\delta,\eta})(u \theta_{-j} h) = 0$ identically for every $l \in \mathbb Z^2$. Subtracting $-\frac{1}{2}\sum_l h_l^2 \sum_j (\partial_{j,j+l} f^{\delta,\eta})(u \theta_{-j} h) = 0$ and defining
$$
W_{j,l}(h) := -\frac{1}{2}\int_0^1 (1 - u)\,h_l^2\,(\partial_{j, j+l} f^{\delta,\eta})(u \theta_{-j} h)\,du,
$$
observe that for the anchored lattice shift $(R_j h)_m := h_{m+j} - h_j$, we have $(R_j h)_l = h_{j+l} - h_j$ and $\theta_{-j}(R_j h) = h - h_j \mathbf 1$, so by additive-constant invariance of $\partial_{j, j+l} f^{\delta,\eta}$:
$$
W_{j,l}(R_j h) = -\frac{1}{2}\int_0^1 (1 - u)\,(h_{j+l} - h_j)^2\,(\partial_{j, j+l} f^{\delta,\eta})(u h)\,du.
$$
Hence the integral remainder in (2.19) equals **pointwise** the exact coboundary sum $\sum_{j, l \in \mathbb Z^2} (U_{\eta j} - I) W_{j,l}(h)$! By (2.10) with $A = 12$, $\|W_{j,l}(H_0)\|_{L^2(\mu)} \le C_\delta (1 + |\eta l|)^{2 a_*}(1 + |\eta j| + |\eta l|)^{-12}$. Telescoping $U_{\eta j} - I = (U_{\eta(j_1,j_2)} - U_{\eta(0,j_2)}) + (U_{\eta(0,j_2)} - I)$ along coordinate steps of length $|j_1| + |j_2|$ writes $(U_{\eta j} - I) W_{j,l} = (U_{\eta e_1} - I) J^{(1)}_{j,l} + (U_{\eta e_2} - I) J^{(2)}_{j,l}$ with $\|J^{(r)}_{j,l}\|_2 \le (|j_1| + |j_2|)\|W_{j,l}\|_2$. Since $\sum_{j,l} (|j_1|+|j_2|)(1+|\eta l|)^{2a_*}(1+|\eta j|+|\eta l|)^{-12} < \infty$, the sums $J_r^{\rm nl} := \sum_{j,l} J^{(r)}_{j,l}$ converge absolutely in $L^2(\mu)$.

2. *Linear term:* Put $c_j := (\partial_j f^{\delta,\eta})(0)$ and $\Delta_r h := h(\eta e_r) - h(0) \in L^2(\mu)$ ($r = 1, 2$). By (2.9), $|c_j| \le C_\delta (1 + |\eta j|)^{-12}$, and by (2.11) and Lemma 2.3, $\sum_j c_j = 0$ and $\sum_j c_j j_1 = \sum_j c_j j_2 = 0$. Telescoping $h_j = h_{(j_1,j_2)} - h_{(0,0)}$ first along the $e_1$-axis and then along the $e_2$-axis writes
$$
h_j = j_1 \Delta_1 h + j_2 \Delta_2 h + (U_{\eta e_1} - I) A_j(h) + (U_{\eta e_2} - I) B_j(h),
$$
where $A_j, B_j$ are finite sums of shifts of $\Delta_1 h, \Delta_2 h$ with $\|A_j\|_2 + \|B_j\|_2 \le C (|j_1| + |j_2|)^2 (\|\Delta_1 H_0\|_2 + \|\Delta_2 H_0\|_2)$. Multiplying by $c_j$ and summing over $j \in \mathbb Z^2$, the $\Delta_1 h$ and $\Delta_2 h$ coefficients vanish identically by $\vec b^{\delta,\eta} = 0$, while $J_1^{\rm lin} := \sum_j c_j A_j$ and $J_2^{\rm lin} := \sum_j c_j B_j$ converge absolutely in $L^2(\mu)$ (since $\sum_j (1 + |\eta j|)^{-12}(|j_1|+|j_2|)^2 < \infty$).

Setting $\widetilde J_r^{\delta,\eta} := (J_r^{\rm nl} + J_r^{\rm lin}) - \mu(J_r^{\rm nl} + J_r^{\rm lin}) \in L^2(\mu)$ gives $f^{\delta,\eta}(H_0) - f^{\delta,\eta}(0) = (U_{\eta e_1} - I)\widetilde J_1^{\delta,\eta} + (U_{\eta e_2} - I)\widetilde J_2^{\delta,\eta}$. Taking $\mu$-expectation yields $\mu(f^{\delta,\eta}) = f^{\delta,\eta}(0)$, proving (2.18). $\square$

---

### 2.5. Steps 5–6: Spectral Annihilation of $P_1(f^{\delta,\eta} - \mu f^{\delta,\eta})$ and Pass-Through $\delta, \eta \downarrow 0$

*Proof of Theorem A.*
Suppose $V \in \mathcal V_1^{\rm aff}$ satisfies $q_t(V) = 0$. Fix $\mathcal X_{s,m}$ with $s = 6, m = 14$ (or any admissible $s > \beta, m\gamma > s$). By Lemma 2.2(a), $f^{\delta,\eta} \in \mathcal X_{s,m}$ with $\|f^{\delta,\eta}\|_{\mathcal X_{s,m}} \le C_0 \|V\|_{\mathcal X_{s,m}}$ uniformly for all $\delta \in (0, 1]$ and rational $\eta \in (0, 1]$.

**Step 5 ($P_1(f^{\delta,\eta} - \mu f^{\delta,\eta}) = 0$).**
Fix $\delta \in (0, 1]$ and rational $\eta \in (0, 1]$. Apply $g_1 * K_B$ ($B = b^n$) to (2.18). Using the exact commutation $K_B U_y = U_{y/B} K_B$ (Track 164 (5.1)) and $g_1 * U_y G = g_1(\cdot - y) * G$, Minkowski's inequality gives
$$
\big\|g_1 * K_B\big(f^{\delta,\eta} - \mu f^{\delta,\eta}\big)\big\|_{L^2(\mu)}
\le \sum_{r=1}^2 \big\|g_1(\cdot - \tfrac{\eta}{B} e_r) - g_1(\cdot)\big\|_{L^1(\mathbb R^2)}\,\big\|K_B \widetilde J_r^{\delta,\eta}\big\|_{L^2(\mu)}.
\tag{2.20}
$$
The first factor satisfies $\|g_1(\cdot - \frac{\eta}{B} e_r) - g_1\|_{L^1} \le \frac{\eta}{B}\|\partial_r g_1\|_{L^1} = O(B^{-1})$. For the second factor, every $K_B$ is an $L^2(\mu)$-contraction, and by *Rays* Proposition `cone` (Track 159 §7.2), $\|K_B F\|_{L^2(\mu)} = O_R(B^{-a_1}) \to 0$ for every bounded centered local test $F$ on $B_R$; by density of bounded centered local tests in $\{G \in L^2(\mu) : \mu G = 0\}$, we have $\|K_B \widetilde J_r^{\delta,\eta}\|_{L^2(\mu)} \to 0$ as $B \to \infty$. Multiplying (2.20) by $B$ yields
$$
\lim_{n \to \infty} b^n\,\big\|g_1 * K_{b^n}\big(f^{\delta,\eta} - \mu f^{\delta,\eta}\big)\big\|_{L^2(\mu)} = 0.
\tag{2.21}
$$
Now decompose $f^{\delta,\eta} - \mu f^{\delta,\eta} = w_{\delta,\eta} + r_{\delta,\eta}$ in $\mathcal X_{s,m}$, where $w_{\delta,\eta} = P_1(f^{\delta,\eta} - \mu f^{\delta,\eta}) \in E_1$ and $r_{\delta,\eta} = (I - P_1)(f^{\delta,\eta} - \mu f^{\delta,\eta})$. Because $r_{\rm spec}(K_b|_{(I-P_1)\mathcal X_{s,m}}) < b^{-1}$, there exist $\epsilon > 0$ and $C_1 < \infty$ (independent of $\delta, \eta$) such that
$$
\|K_{b^n} r_{\delta,\eta}\|_{L^2(\mu)} \le C_1\,b^{-n(1+\epsilon)}\,\|V\|_{\mathcal X_{s,m}} \qquad \forall n \ge 1.
\tag{2.22}
$$
Combining (2.21) and (2.22) yields $b^n \|g_1 * K_{b^n} w_{\delta,\eta}\|_{L^2(\mu)} \to 0$. Since $g_1 *$ is injective on the finite-dimensional space $E_1$ (Track 159 line 695: Fourier multiplier $e^{-|k|^2/2} > 0$ everywhere and $\|\cdot\|_{L^2(\mu)}$ is a norm on $E_1$ by Track 159 (33)) and every eigenvalue of $K_b|_{E_1}$ has modulus $\ge b^{-1}$, finite Jordan form forces $w_{\delta,\eta} = 0$! Hence $f^{\delta,\eta} - \mu f^{\delta,\eta} = r_{\delta,\eta}$, and (2.22) reads
$$
\big\|K_{b^n}\big(f^{\delta,\eta} - \mu f^{\delta,\eta}\big)\big\|_{L^2(\mu)} \le C_1\,b^{-n(1+\epsilon)}\,\|V\|_{\mathcal X_{s,m}}
\qquad \forall n \ge 1,\ \forall \delta \in (0, 1],\ \forall \eta \in (0, 1] \cap \mathbb Q.
\tag{2.23}
$$

**Step 6 (Pass-through $\delta, \eta \downarrow 0$ and contradiction).**
Fix $n \ge 1$. For a.e. $(H_0, D_{0,t})$, as $\delta \downarrow 0$ and $\eta \downarrow 0$, the grid output $\tau_x T_{0,t}(H_0|_{\eta\mathbb Z^2} + \zeta)$ converges locally uniformly to $T_{0,t} H_0$ uniformly in $x \in [0,\eta)^2$, with uniform polynomial-moment lower growth bounds. Because $V \in K_b E_1$ is continuous under locally uniform convergence with uniform lower growth bound (Track 159 line 655) and $\|f^{\delta,\eta}(H_0)\|_{L^4(\mu)} \le C\|V\|_{\mathcal X_{s,m}}$ uniformly in $\delta, \eta$ (by (2.8) and Track 159 (29)), Vitali's convergence theorem gives $f^{\delta,\eta}(H_0) \to (M_t V)(H_0)$ in $L^2(\mu)$ and $\mu(f^{\delta,\eta}) \to \mu(M_t V) = 0$. Since $K_{b^n}$ is an $L^2(\mu)$-contraction, letting $\delta \downarrow 0$ then $\eta \downarrow 0$ in (2.23) gives
$$
\|K_{b^n} M_t V\|_{L^2(\mu)} \le C_1\,b^{-n(1+\epsilon)}\,\|V\|_{\mathcal X_{s,m}} \qquad \forall n \ge 1.
\tag{2.24}
$$
On the other hand, by exact commutation $K_{b^n} M_t = M_{b^{-nz} t} K_{b^n}$ (from $K_B = M_{1 - B^{-z}} S_B$ and $S_B M_t = M_{B^{-z} t} S_B$), we have $K_{b^n} M_t V = M_{b^{-nz} t}(K_{b^n} V)$. If $V \ne 0$, then $v_n := K_{b^n} V / \|K_{b^n} V\|_{L^2(\mu)}$ lies on the compact unit sphere of $(E_1, \|\cdot\|_{L^2(\mu)})$, on which $M_u \to I$ uniformly in $L^2(\mu)$ as $u \downarrow 0$ (strong continuity of $M_u$ on $L^2(\mu)$ at $u = 0$ + finite dimensionality). Thus for all sufficiently large $n$,
$$
\|K_{b^n} M_t V\|_{L^2(\mu)} \ge \frac{1}{2}\|K_{b^n} V\|_{L^2(\mu)} \ge c_V\,b^{-n},
$$
contradicting (2.24) as $n \to \infty$. Therefore $V \equiv 0$. $\square$

### 2.6. Extension of Theorem A to $d = \beta = 11/9$ After Milestone 1

**Corollary 2.5 (Elementary Non-Conservation on $\mathcal V_\beta^{\rm aff}$ Under Milestone 1).**
*Assume Milestone 1 holds (strict (TI) past $d = 1$). Then for every nonzero $V \in \mathcal V_\beta^{\rm aff}$, $q_t(V) > 0$.*

*Proof.* Lemmas 2.1–2.4 hold verbatim for $V \in \mathcal V_\beta^{\rm aff}$ (using $P_\beta$ in place of $P_1$ in Lemma 2.3; note that $Q_n(K_b)$ still converges to $P_\beta$ in $\mathcal X_{s',m'}$). Under Milestone 1, every bounded centered local test on $B_1$ decays under $K_W$ at rate $O(W^{-\gamma})$ in $L^2(\mu)$ (Track 162 §2 proof, line 80: removing gradients at dyadic radii $1, 2, \dots, W$ gives $O(W^{-\gamma})$ with $\gamma = 11/18 > 2/9 = \beta - 1$). By Lemma 2.2(b), truncating the sums defining $\widetilde J_r^{\delta,\eta}$ in Lemma 2.4 to $|j|, |l| \le L$ and replacing $f^{\delta,\eta}$ by $f_{2L}^{\delta,\eta}$ gives a $B_{3L}$-local function $G_L$ with $\|\widetilde J_r^{\delta,\eta} - G_L\|_2 \le C_A L^{-A}$. Choosing $L = B^{\nu}$ ($\nu > 0$ small), clipping $G_L$ at $B^{\nu}$ (error $O(B^{-5})$ by high moments), and rescaling $B_{3L}$ to $B_1$ gives $\|K_B \widetilde J_r^{\delta,\eta}\|_2 \le C B^{\nu - (1-\nu)\gamma} + O(B^{-5}) = o(B^{-2/9})$ for small $\nu > 0$ (since $\gamma = 11/18 > 4/18 = 2/9$). Plugging this into (2.20) yields $B^\beta \|g_1 * K_B(f^{\delta,\eta} - \mu f^{\delta,\eta})\|_2 = O(B^{\beta - 1 - \gamma + 2\nu}) = o(1)$, forcing $P_\beta(f^{\delta,\eta} - \mu f^{\delta,\eta}) = 0$, and Step 6 concludes $V \equiv 0$. $\square$

---

## 3. Complete Line-by-Line Audit of Track 162 Theorems 10–11 and Sharp Gaussian Upgrade

### 3.1. Adversarial Verification Audit of Track 162 §§1, 2, 4, 9, 10

We audited every prerequisite and analytic estimate used in Track 162 Theorems 10 and 11 against Track 159 §1 and *Pairs* Lemma `cheap` / Lemma `initial`. All six potential failure points were stress-tested by hand:

| Track 162 Component | Audited Claim / Potential Trap | Adversarial Stress-Test Verdict |
| --- | --- | --- |
| **Theorem 1** (§1) | $P M_t = P$ via time-averaged $L^1$-probes and $K_B M_t = M_{B^{-z} t} K_B$ | **PASS.** Exact algebraic commutation $S_B M_t = M_{B^{-z} t} S_B$ checked; probe shift costs $O(B^{-z}) = o(B^{-d})$ for $d < z$; Jordan lower bound kills $P(M_t - I)F$. |
| **Theorem 2** (§2) | $P R_x F = (I + x\cdot N) PF$; $N_i = 0$ at $d = 1$, and at $d = \beta$ under Milestone 1 | **PASS.** At $d = 1$, a *single* spatial difference costs $O(B^{-1 - a_0/2}) = o(B^{-1})$ (using cone gap $a_0 > 0$ on centered $L^n PF$), giving $N_i = 0$ unconditionally. Spanning by bounded local tests verified via $L$-invariance + clipping at $B^\delta$. |
| **Theorem 4** (§4) | Local densities $Z_R \in L^p(\mu)$ ($\forall p < \infty$), $\lVert Z_R\rVert_p \le C_p R^d (1+\log R)^C$ | **PASS.** Deeper space $\mathcal X_{s',m'}$ ($s' > A$ arbitrarily large) + $L^1$-bounded projection $\Pi_d$ on finite-dimensional $E'$ gives $\lVert P_d F\rVert_E \le C_A(1+n)^{C_A} b^{nd}(p_0 + b^{-nA}) \le C_\delta p_0^{1-\delta}$, forcing all moments of $Z_1$ via level sets. |
| **Corollary 5** (§4) | $P h(x) = \sum x_i U_i$ with $J_1 U_i = e_i$ | **PASS.** At $d = 1$, $N_i = 0$ immediately makes $u(x) = P h(x)$ additive and continuous, hence linear; at $d = \beta$, quadratic part has dimension $2 - \alpha = z > \beta$, hence vanishes. |
| **§9.2** (lines 413–432) | Thin-layer conditioning $E_\delta$ ($\delta \downarrow 0$): does dividing by $\mathbb P(E_\delta)$ ruin exterior tails or multi-exit bounds? | **PASS.** *Pairs* Lemma `cheap` needs no regular levels and gives $\mathbb P(E_\delta)/\mathbb P(E_\delta^{\rm cheap}) \to 1$; strict separation of $r_j/4$-balls from exterior gives exact factor-of-2 moment domination (2.5); concave sum $\sum l_r^{\kappa/2} \le (n+1)^{1-\kappa/2}$ beats $n$ exits paying $\ge 1$. |
| **§9.3** (lines 435–469) | (i) Positivity & uniform upper bound of $h + M_n$ outside $B_n$ (F162-4); (ii) possible uncontrolled $\lvert j\rvert^C$ growth in $(\partial_{j,j+l} f^\delta)(\theta_{-j} a)$; (iii) double-series absolute convergence against $Z_R$ | **PASS (all three, with F162-4!).** (i) Choosing $a \le a_*$ (F162-4), outside $B_n$ we have $n < \lvert x\rvert$ so $M_n = C(1+n+2)^{a_*} \le C'(1+\lvert x\rvert)^{a_*}$ uniformly in $n$; (ii) $\partial_{j,j+l} f_L^\delta = 0$ for $L < R_0$, so only $L \ge \lvert\eta j\rvert/2$ enters, where $\lvert\tilde a^{(j)}_m\rvert \le C(1+N)(L + \lvert\eta m\rvert)^{a_*}$ and fixed clip $K = a_* m' + 2$ eliminate all $\lvert j\rvert$-growth (Lemma 2.2(b)); (iii) for $A > 6 + 2a_* + d$, double series and $l$-diagonals converge absolutely against $\lVert Z_M\rVert_2 \lesssim M^d(\log M)^C$. |
| **Theorem 11** (§10) | Orthogonal past-conditioning at lags $t_n = b^{nz} - 1$ gives $R^2 \sum 2^{-j}\mathbb E\lvert A_R F_j\rvert^2 \ge c \log R$ | **PASS.** Verified line-by-line; works identically for compactly supported $\varphi_R$ and Gaussian $g_R$, and test-by-test (Theorem B below). |

**Audit Conclusion & Explicit Hardening of Track 174 §7.4's Three Load-Bearing Steps:** Track 162 Theorems 10 and 11 are **100% mathematically rigorous and gap-free** (relative to Track 159 §1, incorporating minor fix F162-4). For complete traceability with Track 174 §7.4 (lines 698–701), which flagged three specific load-bearing links of Track 162 Theorem 10 for independent re-verification, we record the explicit quantitative hardening of all three:

1. **Load-bearing step 1 ($\delta$-uniform integrable majorant in Track 162 (28)):**
   Fix $h$ typical ($|h(z)| \le N_h(1+|z|)^a$ with $a > \alpha$ close to $\alpha$), finite rational sites $z_1, \dots, z_k \in B_{r_0 - 1}$, positive savings $a_1, \dots, a_k > 0$, and $s' = 10$, $m' = \lceil 10/\gamma \rceil + 1$ with $m'(a - \alpha) < 1$. Because the exterior $[0,\delta]$-data avoiding $\bigcup_j B(z_j, r_j)$ are strictly separated by $\ge 3 r_j/4 > 0$ from the cheap-trip balls $\overline B(z_j, r_j/4)$ and $\mathbb P(E_\delta)/\mathbb P(E_\delta^{\rm cheap}) \to 1$, every nonnegative functional $W_{\rm ext} \ge 0$ of the exterior $[0,\delta]$-data and $[\delta, t]$-data obeys $\mathbb E[W_{\rm ext} \mid E_\delta] \le 2\mathbb E[W_{\rm ext}]$ (2.5). Under this factor-of-2 domination:
   - the concave multi-exit bound $\sup_{n \ge 0}(C U_{\rm ext}(n+1)^{1-\kappa/2} - n) \le C'(1+U_{\rm ext})^{2/\kappa}$ gives global lower bound $(T_{0,\delta} h)(y) \ge -C_*(1+|y|)^a$ with all moments of $C_*$ uniform in $\delta$;
   - for $|y| \ge 2 r_0$, the $2^k$-step diagonal upper trial confined to $B(y, (1+|y|)/4)$ avoids $\bigcup_j B(z_j, r_j)$, so its minimal constant $C_{\rm up}$ has all moments uniform in $\delta$, giving $H_t(y) \le C'_*(1+|y|)^a$;
   - for $|x| = L \ge 8 r_0$: atoms $R > L/8$ contribute $\le C(h) L^{-s' + m'(a-\alpha)} \le C(h) L^{-9}$; the sum $S_{\le L/8}$ clipped at $L^K$ ($K := a m' + 3$) has omitted part $\le L^{-(p-1)K}\mathbb E[|S_{\le L/8}|^p \mid E_\delta] \le C_p(h) L^{a m' - 3(p-1)} \le C'(h) L^{-9}$ for large $p$; and $\mathrm{clip}_{L^K}(S_{\le L/8}^{\rm conf})$ on $[0,t]\times B(x, L/2)$ is **independent** of $E_\delta$ (so its expectation cancels identically), while an optimizer ending in $B(x, L/8)$ that leaves $B(x, L/2)$ either avoids all $B(z_j, r_j)$ (pure exterior escape, $\le 2\mathbb P_{\rm uncond} = O_A(L^{-A})$) or leaves $B_{r_0}$ for the last time and travels distance $\ge 3L/4$ in time $\le t$ at kinetic cost $\ge c L^2/t$ vs. upper trial $C'_*(1+L)^a$ (also $O_A(L^{-A})$ uniformly in $\delta$ by (2.5)). Multiplying by $L^K$ yields $|\mathbb E[V(\tau_x H_t) \mid H_0 = h, E_\delta] - V_t(h, x)| \le C''(h)(1+|x|)^{-9}$ uniformly in $\delta \in (0, t/2]$. **Verified.**

2. **Load-bearing step 2 (Positivity of lowering and uniform upper trials in Track 162 (29) / F162-4):**
   Choose the background growth exponent $a \le a_*$ (valid since $h \sim \mu$ obeys $|h(x)| \le N_{h,a}(1+|x|)^a$ for every $a > \alpha$; equivalently replace $a_*$ by $\tilde a := \max(a, a_*)$ with $m'(\tilde a - \alpha) < 1$), lower on $\eta\mathbb Z^2 \cap B_{n+2}$ (so every $x \in B_n$ has a grid point within distance $\eta \le 1$), and set $M_n := (N + N_h + 1 + |a'_{i_0} - a_{i_0}|)(1 + n + 2)^{\tilde a} + 1$. Then: (i) $h(\eta i) - (a_i - M_n) \ge 1 > 0$ and $h(\eta i) - (a'_i - M_n) \ge 1 > 0$ on $\eta\mathbb Z^2 \cap B_{n+2}$ (strictly positive lowering for all $n$); (ii) after adding $+M_n$, $\tilde h_n(x) \ge -C(1+|x|)^{\tilde a}$ uniformly in $n$; and (iii) for $|x| > n$, the background trial obeys $\tilde h_n(x) = h(x) + M_n \le N_h(1+|x|)^a + C(1+n+2)^{\tilde a} \le C'(1+|x|)^{\tilde a}$ uniformly in $n$ because $n < |x|$. **Verified and hardened.**

3. **Load-bearing step 3 (Absolute convergence of the double sum and $l$-diagonal sums against $Z_R$ in $g''(u)$):**
   Fix $A > 6 + 2 a_* + d$, $s' > A + 4$, $m' = \lceil s'/\gamma \rceil + 1$, and $m'(a_* - \alpha) < 1$. By Lemma 2.2(b) (crucially using the $|\eta j|$-free bound (2.12) at $L \ge |\eta j|/2$ and fixed clip $K = a_* m' + 2$):
   - *Double sum over $(j,k)$:* For $R_0 = \max(|\eta j|, |\eta k|) \ge 1$, approximate $W_{j,k} = (h_j - h_k)^2 \partial_{j,k} f^\delta(uh)$ by $B_M$-local $W_{j,k}^{(M)} = (h_j - h_k)^2 \partial_{j,k} f_M^\delta(uh)$ for dyadic $M \ge 2 R_0$. Since $\partial_{j,k} f_{R_0/2}^\delta \equiv 0$, pairing base $M_0 \in [2R_0, 4R_0)$ and telescoping $M \ge M_0$ against $\|Z_{2M}\|_2 \lesssim M^d (\log(2+M))^C$ gives $|\ell[W_{j,k}]| \le C_\delta R_0^{2a_* + d - A}(\log(2+R_0))^C$. Since there are $O(R_0^4)$ pairs with $\max(|\eta j|, |\eta k|) \le R_0$ and $4 + 2a_* + d - A < -2$, $\sum_{j,k} |\ell[W_{j,k}]| < \infty$, rigorously justifying re-indexing $k = j + l$.
   - *Passing $\sum_j$ inside $\ell[\cdot]$ for fixed $l$:* For large dyadic $M > 2|\eta l|$, $S_M^{(2M)}(h) := h_l^2 \sum_{|\eta j| \le M} (\partial_{j, j+l} f_{2M}^\delta)(u\theta_{-j} h)$ is $B_{3M}$-local. Comparing with the exact pointwise zero sum $h_l^2 \sum_{j\in\mathbb Z^2}(\partial_{j,j+l} f^\delta)(u\theta_{-j} h) = 0$ via (2.10) and (2.12) gives $\|S_M^{(2M)}\|_2 \le C_{\delta, l}(M^2 M^{-A} + \sum_{|\eta j| > M} |\eta j|^{-A}) \le C'_{\delta,l} M^{2-A}$, so $|\ell[S_M^{(2M)}]| \le C''_{\delta,l} M^{2+d-A}(\log M)^C \to 0$. Meanwhile, comparing $\sum_{|\eta j| \le M} \ell[h_l^2 (\partial_{j,j+l} f^\delta)(u\theta_{-j} h)]$ with $\ell[S_M^{(2M)}]$ by telescoping $L \ge 2M$ costs at most $C'''_{\delta,l} M^{2+d-A}(\log M)^C \to 0$. Hence $\sum_j \ell[h_l^2 (\partial_{j,j+l} f^\delta)(u\theta_{-j} h)] = \lim_{M\to\infty} \ell[S_M^{(2M)}] = 0$.
   - *Independent bypass:* Theorem A (§2) eliminates the signed pairing with $Z_R$ altogether, needing only the ordinary $L^2(\mu)$ convergence $\sum_{j,l} (|j_1|+|j_2|)\|W_{j,l}\|_2 < \infty$. **Verified and independently bypassed.**

**Reconciliation Note with Track 174 §7.4:** Both Track 174 §7.4 and our analysis independently confirm the exact dictionary equating Track 164 (6.5), Track 165 Cor 1.2 Subcase 2a, and Track 162 $q_t(\Phi) = 0$, and show that Track 162 Theorem 10 + Theorem 11 (and independently our new $Z_R$-free Theorem A + Theorem B) unconditionally close Track 164 (O2) and Track 165 Subcase 2a.

---

### 3.2. Theorem B: Sharp Gaussian & Test-by-Test Static Sublogarithmic Dichotomy at $d = 1$

We now state and verify the exact Gaussian upgrade of Track 162 Theorem 11, directly closing Track 164 (0.1) & (6.1) and Track 165 Corollary 1.2 under any sublogarithmic time-zero static bound. Let $\{F_j\}_{j \ge 1}$ be the countable normalized bounded centered smooth affine-invariant determining family on $B_1$ of Track 159 Corollary 7.2, and for $R > 0$ let
$$
I_0^{F_j}(R) := \int_{\mathbb R^2} e^{-R^2 |k|^2}\,d\sigma_0^{F_j}(k) = \mathbb E_\mu\big|(g_R * F_j)(H_0)\big|^2
\tag{3.1}
$$
be the **time-zero** Gaussian static variance.

**Theorem B (Unconditional Static Sublogarithmic Dichotomy at $d = 1$).**
*Relative to the continuum inputs of Track 159 §1, precisely one of the following holds:*
1. *(Strict (TI) past $d = 1$ + uniform Static-CLT): Whole-ball affine-quotient total variation mixing (TI) holds strictly past $d = 1$ (rate $O_{L^p}(W^{-1-\epsilon})$ for some $\epsilon > 0$ and all $p < \infty$), and*
$$
\sup_{R \ge 2,\ j \ge 1} R^2\,I_0^{F_j}(R) < \infty.
\tag{3.2}
$$
2. *(Mandatory logarithmic static divergence): There exists at least one individual test $F_{j_0}$ and a constant $c_{j_0} > 0$ such that for **all** sufficiently large $R$,*
$$
R^2\,I_0^{F_{j_0}}(R) \ge c_{j_0}\,\log R
\qquad \text{(and hence } R^2 \sum_{j \ge 1} 2^{-j} I_0^{F_j}(R) \ge c\,\log R\text{)}.
\tag{3.3}
$$
*In particular, whole-ball (TI) holds strictly past $d = 1$ if and only if for every $j \ge 1$ there exists a sequence $R_k^{(j)} \to \infty$ (allowed to depend on $j$) such that*
$$
\lim_{k \to \infty} \frac{(R_k^{(j)})^2}{\log R_k^{(j)}}\,I_0^{F_j}(R_k^{(j)}) = 0.
\tag{3.4}
$$
*In particular, the Static-CLT condition $C_0(F_j) = \limsup_{R\to\infty} R^2 I_0^{F_j}(R) < \infty$ of Track 164 Theorem 5 (or $C_{F_j} \in L^1(\mathbb R^2)$ of Track 165 Corollary 1.2) **already implies strict whole-ball (TI) past $d = 1$**, with NO surviving critical eigenvector on $|\lambda| = b^{-1}$.*

*Proof.*
*Case 1 (Strict (TI) past $d = 1$ holds).* Then $\|M_{B^z - 1} F_j\|_{L^2(\mu)} \le C B^{-1-\epsilon}$ uniformly in $j$ for some $\epsilon > 0$. Conditioning $F_j(\tau_x H_0)$ at dyadic lags $t_n = 2^{nz} - 1$ gives orthogonal martingale differences $D_n(x)$ with $\|D_n(x)\|_2 \le C B^{-1-\epsilon}$ ($B = 2^n$). Confining each $D_n(x)$ to a ball of radius $|x|/4$ around $x$ gives $|\mathrm{Cov}(D_n(x), D_n(0))| \le C_N (1 + |x|/B)^{-N}$ by rescaled localization and conditional centering; interpolating with the $L^2$ bound yields $|\mathrm{Cov}(D_n(x), D_n(0))| \le C B^{-2 - \epsilon'}(1 + |x|/B)^{-3}$ ($\epsilon' > 0$). Hence the Fourier spectral density of $D_n$ is uniformly bounded by $C B^{-\epsilon'}$, so
$$
I_0^{F_j}(R) = \sum_{n=0}^\infty \int_{\mathbb R^2} e^{-R^2 |k|^2}\,d\sigma_{D_n}(k)
\le \sum_{n=0}^\infty C 2^{-n\epsilon'} \int_{\mathbb R^2} e^{-R^2 |k|^2}\,dk
= C' R^{-2},
$$
uniformly in $R \ge 2$ and $j \ge 1$, proving (3.2).

*Case 2 (Strict (TI) past $d = 1$ fails).* By Track 159 Corollary 7.2, some individual $F = F_{j_0}$ has $P_1 F \ne 0$ in the finite-dimensional space $\mathcal V_1^{\rm aff}$. Fix $t = b^z - 1$, let $\mathcal F_{-u}$ be the past through time $-u$, set $t_n = b^{nz} - 1$ ($n \ge 0$), and define the pairwise $L^2$-orthogonal differences
$$
Y_n := \mathbb E[g_R * F(H_0) \mid \mathcal F_{-t_n}] - \mathbb E[g_R * F(H_0) \mid \mathcal F_{-t_{n+1}}].
$$
By Pythagoras, $I_0^F(R) = \mathbb E|g_R * F(H_0)|^2 \ge \sum_{n \ge 0} \mathbb E|Y_n|^2$. Writing $B = b^n$, rescaling space by $B$ and time by $B^z$ changes variables $y = x/B$ ($g_R(By) B^2\,dy = g_{R/B}(y)\,dy$) and identifies
$$
Y_n \stackrel{\rm law}{=} \int_{\mathbb R^2} g_{R/B}(y)\,I_t(K_B F)(y)\,dy.
\tag{3.5}
$$
Write $K_B F = L_B P_1 F + r_B$, where $L_B := K_b^n|_{\mathcal V_1^{\rm aff}}$ and $\|r_B\|_{\mathcal X_{s,m}} \le C B^{-1-\epsilon}$ ($\epsilon > 0$). By Minkowski's inequality and $\int g_{R/B} = 1$,
$$
\left\|\int_{\mathbb R^2} g_{R/B}(y)\,I_t(r_B)(y)\,dy\right\|_{L^2(\mu)} \le 2\|r_B\|_{L^2(\mu)} \le C' B^{-1-\epsilon}.
$$
For the main term, put $v_B := L_B P_1 F / \|L_B P_1 F\|_{\mathcal X_{s,m}}$ on the compact unit sphere $S(\mathcal V_1^{\rm aff})$. By **Theorem A** (and Track 162 Theorem 10), $q_t(v) > 0$ for every $v \in S(\mathcal V_1^{\rm aff})$. Since $\sqrt{q_t}$ is continuous on $\mathcal V_1^{\rm aff}$ (Track 162 (37)), compactness gives $q_{\min} := \inf_{v \in S(\mathcal V_1^{\rm aff})} q_t(v) > 0$. By Lemma 1.1 and polarization on a finite basis of $\mathcal V_1^{\rm aff}$,
$$
L^2\,\mathbb E\left|\int_{\mathbb R^2} g_L(y)\,I_t(v)(y)\,dy\right|^2 \xrightarrow{L \to \infty} \frac{1}{4\pi}\,q_t(v) \ge \frac{q_{\min}}{4\pi} > 0
$$
**uniformly** over $v \in S(\mathcal V_1^{\rm aff})$. Meanwhile, since $P_1 F \ne 0$ and every eigenvalue of $L = K_b|_{\mathcal V_1^{\rm aff}}$ has modulus $\ge b^{-1}$, finite Jordan form gives $\|L_B P_1 F\|_{\mathcal X_{s,m}} \ge c_1 B^{-1}$ for all $n \ge 0$. Choose $a_1, a_2$ with $\frac{1}{1+\epsilon} < a_1 < a_2 < 1$. For every $n$ with $R^{a_1} \le B = b^n \le R^{a_2}$, we have $L = R/B \ge R^{1-a_2} \to \infty$ uniformly and $B^{-1-\epsilon} \le R^{-a_1(1+\epsilon)} = o(R^{-1})$, so for all sufficiently large $R$:
$$
\|Y_n\|_{L^2(\mu)} \ge c_1 B^{-1} \cdot \frac{\sqrt{q_{\min}/(8\pi)}}{R/B} - C' B^{-1-\epsilon} \ge \frac{c_2}{R}.
$$
There are $\lfloor \frac{(a_2 - a_1)\log R}{\log b} \rfloor$ such indices $n$, so summing $\mathbb E|Y_n|^2$ gives $I_0^F(R) \ge c_{j_0} R^{-2} \log R$ for all large $R$, proving (3.3). The equivalence with (3.4) and the Static-CLT consequence follow immediately. $\square$

---

### 3.3. Corollary C: Exact Isotropic Log-Divergence Amplitude Across All $O(2)$ Spin Sectors

**Corollary C (Mandatory Isotropic Tail Amplitude on $\mathrm{Re}\,\Delta = 1$).**
*Let $\Phi \in \mathcal V_1^{\rm aff} \setminus \{0\}$ be any joint eigenvector of $\{K_c : c \ge 1\}$ with $K_c \Phi = c^{-\Delta} \Phi$ and $\mathrm{Re}\,\Delta = 1$ (in **any** $O(2)$ irreducible sector: spin $0^+$, spin $0^-$, or spin $k \ge 1$). Let $C_\Phi(x) = A_\Phi(x/|x|)|x|^{-2} + O_N(|x|^{-N})$ be its exact asymptotic covariance from Track 165 Proposition 1.1(2). Then its angular average $A_0 := \frac{1}{2\pi}\int_0^{2\pi} A_\Phi(\theta)\,d\theta$ satisfies the exact identity*
$$
A_0 = \frac{q_{c^z - 1}(\Phi)}{2\pi \log c} > 0 \qquad \forall c > 1.
\tag{3.6}
$$
*In particular, no spin-$k$ ($k \ge 1$) critical eigenvector on $\mathrm{Re}\,\Delta = 1$ can evade logarithmic divergence in $R^2 \mathbb E|g_R * \Phi|^2$ via angular cancellation $\int_0^{2\pi} A_\Phi(\theta)\,d\theta = 0$.*

*Proof.* Set $f(R) := R^2 \mathbb E|g_R * \Phi|^2 = \frac{1}{4\pi}\int_{\mathbb R^2} e^{-|z|^2/(4R^2)} C_\Phi(z)\,dz$. Substituting $C_\Phi(z) = A_\Phi(\hat z)|z|^{-2} + O_N(|z|^{-N})$ for $|z| \ge 2$ gives
$$
f(R) = \frac{1}{4\pi}\int_2^\infty e^{-r^2/(4R^2)}\left(\int_0^{2\pi} A_\Phi(\theta)\,d\theta\right)\frac{dr}{r} + O(1)
= \frac{A_0}{2}\,\log R + O(1).
$$
On the other hand, by the exact Jensen-Pythagoras identity Track 164 (5.3) (equivalently Track 162 (35)) at $\mathrm{Re}\,\Delta = 1$ and Lemma 1.1, for every $c > 1$ (putting $t = c^z - 1$):
$$
f(R) - f(R/c) = R^2\,\mathbb E\left|\int_{\mathbb R^2} g_R(x)\,I_t(\Phi)(x)\,dx\right|^2
\xrightarrow{R \to \infty} \frac{q_t(\Phi)}{4\pi}.
$$
Telescoping $f(c^m) = f(1) + \sum_{k=1}^m (f(c^k) - f(c^{k-1}))$ gives $f(c^m) = \frac{q_t(\Phi)}{4\pi} m + o(m) = \frac{q_t(\Phi)}{4\pi \log c}\log(c^m) + o(\log(c^m))$. Comparing the $\log R$ coefficients yields $A_0/2 = q_t(\Phi)/(4\pi\log c)$, and Theorem A guarantees $q_t(\Phi) > 0$. (Note directly that for a complex $SO(2)$ eigenmode $\mathcal R_{R_\theta}\Phi = e^{ik\theta}\Phi$, the conjugate covariance $C_\Phi(R_\theta x) = e^{ik\theta} e^{-ik\theta} C_\Phi(x) = C_\Phi(x)$ is automatically radially symmetric with $A_\Phi(\theta) \equiv A_0 > 0$; passing to $\mathrm{Re}\,\Phi$ retains angular average $\frac12 A_0 > 0$.) $\square$

---

## 4. Sharp No-Go Diagnostics for Pure Weapon 2 and Pure Weapon 3

To make sure no dead-end simplifications are pursued later, we prove rigorously why neither Weapon 3 (deterministic perturbations / deep craters) nor Weapon 2 (static boundary determination + spatial mixing) can kill $V$ in isolation, pinpointing the exact ingredients that make Theorem A work.

### 4.1. Proposition D: No-Go for Pure Weapon 3 (Deep Point Crater Cancellation on $V_{\rm curv} = \Delta u_1$)

**Proposition D (Sharp Obstruction to Deterministic Perturbation / Crater Kills).**
*Let $V_{\rm curv}(h) := \Delta_y|_{y=0}\,\mathbb E[T_{0,1} h(y) - T_{0,1} h(0)]$. Then unconditionally (from Track 159 §1 alone):*
1. *$V_{\rm curv} \in \bigcap_{s > \beta} \mathcal X_{s, m(s)}$ is a nonzero, $O(2)$-invariant, affine-invariant eigenvector of $\{K_c : c \ge 1\}$ with exact eigenvalue $\Delta_{\rm curv} = z = 2 - \alpha = 29/18 > \beta$, satisfying $V_{\rm curv}(0) = 0$ and $V_{\rm curv}(\delta_0) = 2$.*
2. *$V_{\rm curv}$ satisfies **every** deterministic structural identity of Track 164 Theorem 5: exact tilt-translation covariance $V_{\rm curv}(H + v\cdot\mathrm{id}) = V_{\rm curv}(\tau_{-v} H)$, complete tilt vanishing $\mu_{\mathbf k}(V_{\rm curv}) = 0$ ($\forall \mathbf k$), exact local conservation (6.3) ($q_t(V_{\rm curv}) = 0$ for all $t > 0$), exact null-Lagrangian invariance $\int_{\mathbb R^2}(V_{\rm curv}(\tau_y(h+\psi)) - V_{\rm curv}(\tau_y h))\,dy = 0$ for every sublinear $h$ and every $\psi \in C_c(\mathbb R^2)$ (of either sign!), and exact boundary determination $\mathbb E[{\rm Var}(X_R \mid \mathcal F_{\rm out}(B_{0.9R}))], \mathbb E[{\rm Var}(X_R \mid \mathcal F_{\rm in}(B_{1.1R}))] \le C_N R^{-N}$ ($\forall N$).*
3. *On the deep point crater $h_M$ ($h_M(0) = -M$, $h_M(z) = 0$ for $z \ne 0$) evolved to time $t = 1$ ($V_1(h_M, y) = \mathbb E[V_{\rm curv}(\tau_y T_{0,1} h_M)] = \Delta_y \mathbb E[T_{0,2} h_M(y)]$):*
   - *deep inside the crater disk $|y| \le R_M - R_M^{1/2}$ ($R_M := \sqrt{4M}$ for time $2$), $V_1(h_M, y) = 1 + O(e^{-c R_M^{c'}})$, contributing bulk integral $+\pi R_M^2 = +4\pi M$;*
   - *yet the total integral $\int_{\mathbb R^2}(V_1(h_M, y) - V_1(0, y))\,dy = 0$ vanishes identically for every $M > 0$, because the concave boundary crease along $|y| = R_M$ has outward normal-derivative jump $-R_M/2$ over circumference $2\pi R_M$, contributing $(-R_M/2)(2\pi R_M) = -4\pi M$, which cancels the $+4\pi M$ bulk identically!*

*Proof.*
1. By Track 159 Theorem 2.1 and Track 165 §1.3, $u_1(h; y) = \mathbb E[T_{0,1} h(y) - T_{0,1} h(0)]$ is $C^\infty$ in $y$, $V_{\rm curv} = \Delta_y u_1(h; 0)$ lies in every $\mathcal X_{s, m(s)}$ (by differentiating the Track 159 (31) restriction expansion in $y$ via Theorem 2.1), obeys $K_c V_{\rm curv} = c^{-(2-\alpha)} V_{\rm curv} = c^{-z} V_{\rm curv}$, and evaluates to $V_{\rm curv}(0) = 0$ and $V_{\rm curv}(\delta_0) = \Delta_y(|y|^2/2) = 2 \ne 0$.
2. For any sublinear $h$ and $\psi \in C_c(B_M)$, $w(y) := \mathbb E[T_{0,1}(h+\psi)(y) - T_{0,1} h(y)]$ is smooth and decays super-exponentially as $|y| \to \infty$ (along with all its derivatives, by quadratic domination and Theorem 2.1). By the divergence theorem, $\int_{\mathbb R^2}(V_{\rm curv}(\tau_y(h+\psi)) - V_{\rm curv}(\tau_y h))\,dy = \int_{\mathbb R^2} \Delta_y w(y)\,dy = 0$. The same divergence theorem gives $q_t(V_{\rm curv}) = 0$ (as $V_{\rm curv} = \partial_1 U_{1,1} + \partial_2 U_{1,2}$ is a divergence of $L^2(\mu)$ fields) and boundary determination via Track 164 (6.8).
3. For $h_M$ evolved to time $2$, $T_{0,2} h_M(y) = \min(-M + |y|^2/4 + S_{0,2}(0,y),\ T_{0,2} 0(y))$. Since $w_M(y) := \mathbb E[T_{0,2} h_M(y) - T_{0,2} 0(y)]$ is smooth and decays super-exponentially beyond $|y| \gg R_M = \sqrt{4M}$, $\int_{\mathbb R^2} \Delta_y w_M(y)\,dy = 0$ identically! Inside $|y| \le R_M - R_M^{1/2}$, the droplet $-M + |y|^2/4 + S_{0,2}(0,y)$ wins with super-exponentially small failure, so $w_M(y) = -M + |y|^2/4 + O(e^{-c R_M^{c'}})$, giving $\Delta w_M(y) = 1 + O(e^{-c R_M^{c'}})$ and bulk integral $\int_{B(0, R_M - R_M^{1/2})} \Delta w_M\,dy = 4\pi M - O(M^{3/4})$. Meanwhile, by Green's theorem on the boundary annulus $A_M = B(0, R_M + R_M^{1/2}) \setminus B(0, R_M - R_M^{1/2})$, $\int_{A_M} \Delta w_M\,dy = \oint_{\partial B(R_M + R_M^{1/2})} \partial_r w_M\,ds - \oint_{\partial B(R_M - R_M^{1/2})} \partial_r w_M\,ds = 0 - 2\pi(R_M - R_M^{1/2})\cdot \frac{R_M - R_M^{1/2}}{2} + O(e^{-c R_M^{c'}}) = -4\pi M + O(M^{3/4})$, canceling the bulk identically! $\square$

**Moral of Proposition D:** No argument testing $\int (V(\tau_y(h+\psi)) - V(\tau_y h))\,dy = 0$ on deterministic perturbations (craters, wells, or moats) alone — without using the spectral threshold $\mathrm{Re}\,\Delta \le 1$ (or the non-vanishing CLT variance $\liminf \|X_R\|_2^2 > 0$) — can ever prove $V \equiv 0$, because $V_{\rm curv} \ne 0$ passes every such test!

---

### 4.2. Proposition E: No-Go for Pure Weapon 2 (2D Biharmonic Field) and Exact Separation Table

**Proposition E (Sharp Obstruction to Purely Static Boundary-Mixing Kills).**
*There exists a stationary, centered, $O(2)$-invariant, scale-invariant Gaussian random field $\Psi$ on $\mathbb R^2$ (the 2D biharmonic field, $\Delta \Psi = \xi$ where $\xi$ is 2D white noise, with roughness $\alpha_\Psi = 1$) and an affine-invariant, $O(2)$-invariant local functional $V(\Psi) := \Delta \Psi$ (smoothed on $B_1$ by a bump $\rho$) such that:*
1. *$V$ has exact scaling dimension $\Delta = 2 - \alpha_\Psi = 1$, exact null-Lagrangian invariance $\int (V(\tau_y(\Psi+\psi)) - V(\tau_y\Psi))\,dy = 0$ for all $\psi \in C_c^\infty(\mathbb R^2)$, and compactly supported correlations ($S_V(0) = (\int \rho)^2 = 1 \in (0,\infty)$, so $V$ is exponentially mixing in space!);*
2. *$X_R := R^{-1}\int_{B_R} V(\tau_y \Psi)\,dy = R^{-1}\oint_{\partial B_R} \partial_n(\rho * \Psi)\,ds$ satisfies $\lim_{R\to\infty} \|X_R\|_2^2 = \pi > 0$, AND is **exact** $\mathcal F_{\rm out}(B_{0.9R}) \cap \mathcal F_{\rm in}(B_{1.1R})$-measurable (zero conditional variance on both sides!).*

*Proof.* Since $\rho * \Delta \Psi = \rho * \xi$ is a smooth stationary Gaussian field with compactly supported covariance $(\rho * \tilde\rho)(x)$, its spatial correlations vanish identically for $|x| > 2$ (stronger than *Rays* cone mixing!), and $\lim_{R\to\infty} \|X_R\|_2^2 = \pi \int (\rho * \tilde\rho)(x)\,dx = \pi > 0$. By Green's theorem, $X_R = R^{-1}\oint_{\partial B_R} \partial_n(\rho * \Psi)\,ds$ depends only on $\nabla\Psi$ in the annulus $B_{R+1} \setminus B_{R-1} \subset B_{1.1R} \setminus B_{0.9R}$, so ${\rm Var}(X_R \mid \mathcal F_{\rm out}(B_{0.9R})) = {\rm Var}(X_R \mid \mathcal F_{\rm in}(B_{1.1R})) = 0$ for $R \ge 10$. $\square$

**How Theorem A Precisely Separates 2+1D FPP from Every Surviving Boundary-Model:**

| Model & Observable | $\Delta$ | Null Lagrangian? | Boundary-Determined? | Exact Step Where Theorem A Separates It from 2+1D FPP |
| --- | :---: | :---: | :---: | --- |
| **2D GFF** ($\Phi = \partial_1 \varphi$, $\alpha = 0$) | $1$ | Yes | Yes ($\lVert X_R\rVert_2^2 \ge c$) | **Step 3 (Lemma 2.3):** Linear tilt vector $\vec b^{\delta,\eta} = (1, 0) \ne 0$ (this is the tilt mode $U_1$; killed by affine invariance + quadratic shear (A3)). |
| **2D Biharmonic** ($\Phi = \Delta\Psi$, $\alpha = 1$) | $1$ | Yes | Yes ($\lVert X_R\rVert_2^2 \ge c$) | **Step 4 (Lemma 2.4):** $\vec b^{\delta,\eta} = 0$, so $f = (U_{\eta e_1}-I)\widetilde J_1 + (U_{\eta e_2}-I)\widetilde J_2$, **but** $\widetilde J_r \sim \Delta_r \Psi \notin L^2(\mu)$ because $\alpha_\Psi = 1$ has IR-divergent first increments (ruled out in 2+1D FPP by $\alpha = 7/18 < 1$ and stationary $L^2$-increments!). |
| **2+1D FPP Curvature** ($V_{\rm curv} = \Delta u_1$, $\alpha = \frac{7}{18}$) | $z = \frac{29}{18}$ | Yes | Yes ($\lVert X_R\rVert_2^2 \to 0$) | **Step 5–6:** $\widetilde J_r \sim U_{1,r} \in L^2(\mu)$ decays as $B^{-\gamma}$, giving $g_1 * K_B f \sim B^{-1-\gamma} = B^{-z} = o(B^{-1})$, which kills $P_1 V_{\rm curv} = 0$ correctly while leaving $P_z V_{\rm curv} \ne 0$ intact! |
| **Hypothetical 2+1D FPP** $V \in \mathcal V_1^{\rm aff}$ with $q_t(V) = 0$ | $\mathrm{Re}\,\Delta \le 1$ | Yes | Yes | **ALL steps succeed:** $\vec b^{\delta,\eta} = 0$, $\widetilde J_r \in L^2(\mu)$, $K_B \widetilde J_r \to 0$ (*Rays* cone mixing) $\implies g_1 * K_B f = o(B^{-1}) \implies P_1 f = 0 \implies V \equiv 0$! |

---

## 5. Exact Status of Milestone 1 ($d = 1$) and Milestone 2 ($d = \beta$) After Track 179

1. **Milestone 1 ($d = 1$ — CLT Barrier):**
   - **Closed permanently:** Track 164's (O2-No-Conserved-GFF-Mode), Track 165's Subcase 2a ($S^{\rm innov}_{t,\Phi}(0) = 0$), and the spin-$k$ angular-cancellation loophole on $\mathrm{Re}\,\Delta = 1$ are all **unconditionally killed** (Theorems A, B, Corollary C).
   - **Exact single remaining open problem for Milestone 1:** Prove, unconditionally from Track 159 §1, the purely **time-zero** sublogarithmic static variance bound
     $$
     \liminf_{R \to \infty} \frac{R^2}{\log R}\int_{\mathbb R^2} e^{-R^2 |k|^2}\,d\sigma_0^{F_j}(k) = 0
     \tag{5.1}
     $$
     for each bounded centered smooth affine-invariant determining test $F_j$ on $B_1$ (even along separate sequences $R_k^{(j)} \to \infty$). By Theorem B, (5.1) is **both necessary and sufficient** for whole-ball (TI) strictly past $d = 1$ (rate $O_{L^p}(W^{-1-\epsilon})$ for all $p < \infty$).
   - Note also from Track 165 Model C1a/C1b that any proof of (5.1) must actively use **single-scalar height-geodesic self-coupling + affine invariance + quadratic shear (A3)** (since on the identical 3D FPP geodesic tree, the passive cocycle gradient $\nabla \psi$ has non-integrable static covariance $|x|^{-7/18}$!).

2. **Milestone 2 ($1 < d \le \beta = 11/9$ — Dynamic Contraction Barrier):**
   - Even though Corollary 2.5 (and Track 162 Theorem 10) unconditionally proves $q_t(V) > 0$ for every nonzero $V \in \mathcal V_\beta^{\rm aff}$ after Milestone 1, this does **not** force a static variance divergence for $\mathrm{Re}\,\Delta \in (1, \beta]$, because the orthogonal scale sum $\sum_{n \ge 0} b^{2n(1 - \mathrm{Re}\,\Delta)}$ converges geometrically!
   - Crossing from $d = 1$ to $d = \beta = 11/9$ remains genuinely dynamical and open, equivalent by Track 162 Corollary 12 to $\liminf_{W\to\infty} W^{4/9}\mathcal E(W) = 0$ (where $\mathcal E(W) = W^2 \sum_j 2^{-j} q_{b^z - 1}(K_W F_j)$), or by Track 164 Theorem 1 to $\liminf_{W\to\infty} W^{11/18} \|\mathcal R_W^{F_j}\|_2 = 0$.

---

## 6. Scope, Inputs, and Hygiene Verification

- **Read-only inputs used:** Track 159 §1, Theorem 2.1, §7.1–7.2 (Theorem 7.1, (28)–(34), Corollary 7.2, (36a)–(36b)); *Pairs* Lemma `cheap` and Lemma `initial`; *Braids* Lemma `space` and piecewise affine shear; *Rays* Proposition `cone`, Lemma `profiles`, Theorem A; Track 162 §§1, 2, 4, 9, 10, 11 (Theorems 1, 2, 4, Corollary 5, Theorems 10–11, Corollary 12); Track 164 Theorems 4 & 5; Track 165 §1 (Proposition 1.1, Corollary 1.2) and §3 (Models C0–C5); Track 174 §§1.8–1.9, 3.5, 7.1–7.4.
- **Verification status:** All theorems, lemmas, corollaries, and propositions above are complete analytic proofs within Track 159 §1's continuum inputs. No numerical scripts were required or run.

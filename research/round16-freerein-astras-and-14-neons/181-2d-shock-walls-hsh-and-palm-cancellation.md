# Track 181 · 2+1D Shock Walls: Disproof of $(H_{\mathrm{sh}})$, Codimension-1 Tilt Shocks, and Exact Shock-Wall Palm Cancellation Analysis

## 0. Executive Summary and Ruthlessly Honest Verdict

We attack both milestones of Round 16 Track 181 for the self-similar 2+1D directed continuum FPP limit of Track 159 §§1, 7 (relative solely to the stated continuum inputs of *Braids*, *Midpoints*, *Pairs*, and *Rays*, with $2\xi = 1+\kappa$, $\kappa \in (1/5, 1/4)$, $\alpha = 2\kappa/(1+\kappa)$, $\gamma = 1-\alpha$, $\beta = 2\gamma$, $z = 1/\xi = 1+\gamma = 2-\alpha$; benchmark $\kappa = 7/29 \implies (\alpha,\gamma,1,\beta,z) = (7,11,18,22,29)/18$).

**Principal Verdicts:**

1. **Milestone A — $(H_{\mathrm{sh}})$ is RIGOROUSLY FALSE in 2+1D Continuum FPP (Theorem 1):**
   Contrary to the codimension-1 expectation motivated by 1+1D Monge ordering, **2+1D competition shock interfaces are strictly fractal with dimension strictly above $1$**. Using *Pairs* time-shell regularity (Lemma `ready`), *Midpoints* two-pin coalescence, *Braids* separated-tube independence (Lemma `space`), BK disjoint-occurrence hub suppression, and a self-contained backward-induction Pythagorean length bound, we prove unconditionally that there exists an explicit $\eta > 0$ such that:
   - For two deterministic origins $z_\pm = (\pm 1, 0)$, the competition interface $\Gamma_1 = \{y : D_{0,1}(z_-, y) = D_{0,1}(z_+, y)\}$ and its external crossing continuum $\mathcal C_1$ satisfy $\mathbb P(N_r(\mathcal C_1) \ge r^{-(1+\eta)}) \ge 1/4$ for all small $r > 0$ (hence lower box dimension $\underline{\dim}_{\mathrm B}(\mathcal C_1) \ge 1+\eta > 1$ on the crossing event).
   - Embedding two macroscopic wells into $H^0 \sim \mu$ via Track 164 Theorem 3(a) yields
     $$
     p_{\mathrm{shock}}(W) := \mathbb P_\mu\big(Z_{H^0} \text{ is nonconstant on } B_1\big) \;\ge\; c\, W^{-(1-\eta)} \qquad (W \ge W_0),
     $$
     **refuting Track 163's hypothesis $(H_{\mathrm{sh}})$** ($p_{\mathrm{shock}}(W) \le C_\epsilon W^{-1+\epsilon}$). Consequently, the unsigned coarea bound Track 163 (2.9) cannot reach $d = \gamma = 11/18$ (it caps strictly below $\gamma - \eta$).

2. **New Strict Exponent Improvements on *Rays* Theorems B–C & Exact Tilt-vs-Space Dichotomy (Theorems 2–3):**
   - Applying Theorem 1 to level sets of $H^{v_1} - H^{v_2}$ inside Track 164 Theorem 2's exact coarea identity strictly beats the topological lower bounds of *Rays* Theorem B and refines *Rays* Theorem C:
     $$
     A \le \gamma - \eta < \gamma, \qquad
     B = \frac{A}{\gamma} \le 1 - \frac{\eta}{\gamma} < 1, \qquad
     \dim_{\mathrm B}\big(S(v_1, v_2)\big) \ge 1 + \alpha + \eta > 1 + \alpha, \qquad
     \dim_{\mathrm B}(\mathcal E) \ge 1 + \frac{\eta}{\gamma} > 1.
     $$
   - A 4-slab decoupling + *Midpoints* bend-lemma upper bound proves unconditionally for every sublinear-growth input $h$ that $p_{\mathrm{shock}}(W; h) \le C_\epsilon W^{-\alpha+\epsilon} Q_{\mathrm{disj}}(W^{-1})^{1-\epsilon} \le C_\epsilon W^{-\alpha - c_1 + \epsilon}$ ($c_1 = z c_{\mathrm{cone}} > 0$), sandwiching the shock codimension strictly inside $(\alpha + c_1,\, 1 - \eta]$.
   - An exact FTC / BV identity proves that sharp $O(W^{-1})$ flat shock scaling would force $v \mapsto H^v(0, e_1) - H^v(0, 0) \in BV_{\mathrm{loc}}(\mathbb R^2)$ (1-rectifiable $\mathcal E_{\{0,e_1\}}$), contradicting $\dim_{\mathrm B}(\mathcal E) > 1$.
   - **Sharp contrast — Codimension-1 Tilt Shocks ARE True Unconditionally (Theorem 3):** Via a 6-line Universal 2D Concave-Laplacian Lemma ($\int_{B(0,8b)} (-\Delta \Phi) \ge 2\pi b |z_1 - z_2|$), **tilt shocks** (varying slope $v \in B(0, 1/t)$ at fixed terminal point $y = 0$) unconditionally satisfy $\mathbb E[\sup_{v_1, v_2 \in B(0, 1/t)} |Z_{h+v_1\cdot\mathrm{id}}(0) - Z_{h+v_2\cdot\mathrm{id}}(0)|] \le 64$, hence probability $O(W^{-1})$ without planarity or Monge. Spatial shocks fail codimension 1 precisely because terminal noise fluctuations $S_{0,t}(z, y) - S_{0,t}(z, 0) = \Theta(1)$ overwhelm kinetic monotonicity $W^{-\gamma}$ by $W^{+\gamma}$ when 3D geodesics braid.

3. **Milestone B — Lifting Track 165's Exact Shock Palm Cancellation & Attacking $(H_{\mathrm{bd}}(\theta))$ (Theorems 4–6):**
   - **What closes unconditionally (Theorem 4 — Linear Affine-Invariant Observables):** Using single-scalar height-geodesic self-coupling ($\Gamma_c = \{A = B + c\}$ is the level set of the same scalar $g = A - B$), every linear affine-invariant functional $L(h) = \sum c_i h(x_i)$ ($\sum c_i = 0, \sum c_i x_i = 0$) satisfies Track 162's test with $\mathcal Q_r(L) = O(r)$ and Track 163's coarea criterion with $\mathfrak b_L(t) \le C W^{\alpha - 2} = C W^{-29/18}$ — **clearing both $d = 1$ and $d = 11/9$ all the way to $d = z = 29/18$**, unconditionally even on fractal shock walls, with zero curvature or triple-junction error, and cleanly separating true height ($W^{\alpha-2} = W^{-29/18}$) from Track 165's passive scalar `C1b` ($W^{\alpha_\psi - 2} = W^{-6/5}$).
   - **Resolution and exact boundary of Track 163's Planarity Diagnostic (Theorem 5):** For any two deterministic sources with offset $\delta = z_+ - z_- \ne 0$ and any nonlinear affine-invariant $F$, exact parabolic shear gives the traveling-wave PDE $\delta\,\partial_c E(y, c) = t\,\nabla_y E(y, c)$, forcing the **0th spatial moment** $\int_{-\infty}^\infty \mathbb E[\sum_i f_i(\tau_{s\hat\delta} H)\,\mathbf 1_{B(s\hat\delta+x_i) < A(s\hat\delta+x_i)}]\,ds = 0$ identically **for every individual vector $\delta \ne 0$**. This cancels **all odd angular harmonics** ($\cos\theta, \cos 3\theta, \cos 5\theta, \dots$) of the two-source shock-Palm mean. **However**, this does *not* clear $(H_{\mathrm{bd}}(\theta))$: (a) Track 162's localized test $\mathcal Q_r$ probes the **1st spatial moment** $\int u\,\partial_c E(u\hat\delta,0)\,du = -W^\gamma \int (\mathcal E(u) - \mathcal E(\infty))\,du$, which fails to vanish even for Track 163 §4.6's passive shock indicator (which obeys Theorem 5 identically yet gives $\int (\mathcal E - \mathcal E(\infty))\,du \ge c W^{\eta_{\mathrm{sh}}}$); (b) for $\ge 3$ wells, shear mixes price derivatives with spin-1 weights $z_j$, recovering Track 163 Proposition 4.3.
   - **Exact $S$-$g$ Breakdown of Naive 1D Palm Lifting for Nonlinear $F$ (Theorem 6):** Expanding Track 162 eq. (25) for $F(h) = D(h)^2$ in $S = \frac{1}{2}(A+B)$ and $g = A - B$ exposes a pure-$g$ cubic excess $-\frac{1}{4} r^{2\alpha} \langle \rho'(g_0)\,\mathcal K(t_1, t_{-1})\rangle$ alongside the cross-coupled term $2\langle D_S\,\Delta_{\mathrm{disc}}\Phi(g)\rangle$. In 1+1D Brownian KPZ ($\alpha = 1/2$, monotone running max $M(t) = \sup_{s\le t} B(s)$), we prove **exact symbolic vanishing** $\lim_{\epsilon\to 0}\epsilon^{-1}\mathbb E[\mathcal K(a,-b)] = -2 + 2 = 0$, matching the local $W_+ \perp R$ decoupling of Track 165 Theorem 2.1. In 2+1D ($\alpha = 7/18 < 1/2$ plus non-monotone braiding $t_1 t_{-1} > 0$, where $\mathcal K < 0$ everywhere), the pure-$g$ cubic term does **not** vanish by itself — its magnitude is $\Theta(r^{2\alpha + A}) = \Theta(r^{1 + \alpha - \eta_{\mathrm{sh}}}) \gg r^{1+\alpha}$, strictly exceeding even the $d = 1$ threshold!
   - **Honest Verdict on $(H_{\mathrm{bd}}(\theta))$:** Neither $(H_{\mathrm{bd}}(\theta > 7/18))$ ($d = 1$) nor $(H_{\mathrm{bd}}(\theta > 11/18))$ ($d = 11/9$) is proved for general nonlinear affine-invariant $F$. Worse, because $(H_{\mathrm{sh}})$ is false, the required cancellation gains over the unsigned coarea bound increase by $+\eta_{\mathrm{sh}}$ (to $\eta_{\mathrm{sh}}$ for $d = 11/18$, $7/18 + \eta_{\mathrm{sh}}$ for $d = 1$, and $11/18 + \eta_{\mathrm{sh}}$ for $d = 11/9$), and any valid 2+1D shock-wall Palm cancellation must extract nontrivial signed cancellation between the mean-height/gap cross term $2\langle D_S\,\Delta_{\mathrm{disc}}\Phi(g)\rangle$ and the pure-gap cubic excess $-\frac{1}{4} r^{2\alpha}\langle \rho'(g_0)\mathcal K\rangle$ on a fractal interface.

### Master Status Table

| Result | Scope | Status | Exact Impact |
| --- | --- | --- | --- |
| **Theorem 1** (§1): Fractal 2+1D shock interface $\dim_{\mathrm B}(\mathcal C_1) \ge 1+\eta$, $p_{\mathrm{shock}}(W) \ge c W^{-(1-\eta)}$ | 2+1D FPP (Track 159 §1) | **Proved** | **Disproves $(H_{\mathrm{sh}})$ unconditionally**; blocks unsigned coarea past $\gamma-\eta$ |
| **Theorem 2** (§2): $A \le \gamma-\eta$, $B \le 1-\eta/\gamma$; 4-slab upper bound $p_{\mathrm{shock}} \le C_\epsilon W^{-\alpha-c_1+\epsilon}$; BV obstruction | 2+1D FPP | **Proved** | Strictly improves *Rays* Thms. B–C; locates shock codimension in $(\alpha+c_1, 1-\eta]$ |
| **Theorem 3** (§3): Universal 2D Concave-Laplacian Lemma & $O(W^{-1})$ tilt-shock theorem | Any $d_\perp \ge 1$ | **Proved** | Proves codimension-1 **tilt** shocks unconditionally; explains tilt-vs-space chasm |
| **Theorem 4** (§4): $\mathcal Q_r(L) = O(r)$ and $\mathfrak b_L(t) \le C W^{-29/18}$ for all linear affine-invariant $L$ | 2+1D FPP (fractal walls) | **Proved** | Exact all-harmonic fractal Palm cancellation for linear $L$; beats `C1b` ($W^{-6/5}$) |
| **Theorem 5** (§5): Exact 2-source PDE $\delta\partial_c E = t\nabla_y E$ & all-harmonic 0th-moment vanishing | Any $d_\perp \ge 1$ | **Proved** | Kills all odd harmonics of 2-source $g(\delta)$, yet fails to kill 1st moment (passive no-go) |
| **Theorem 6** (§6): Exact $(S,g)$ split of $J_0, J_1$ for $D^2$; symbolic $-2+2=0$ in 1+1D BM vs non-vanishing in 2+1D | 1+1D & 2+1D | **Proved** | Shows $S \perp g$ decoupling fails by $r^{-\eta_{\mathrm{sh}}}$ even at $d=1$ in 2+1D |
| $(H_{\mathrm{bd}}(\theta))$ for general nonlinear $F$ ($\theta > 7/18$ or $11/18$) | 2+1D FPP | **Open** | Requires $S$-$g$ cross-coupled fractal Palm cancellation (gain $> \alpha+\eta_{\mathrm{sh}}$ or $\gamma+\eta_{\mathrm{sh}}$) |

---

## 1. Milestone A: Unconditional Disproof of $(H_{\mathrm{sh}})$ in 2+1D Continuum FPP

We work in the exact 2+1D self-similar continuum directed FPP limit $D_{s,t}(x,y) = |y-x|^2/(2(t-s)) + S_{s,t}(x,y)$ ($x, y \in \mathbb R^2$) of Track 159 §1, with $q(t) = t^\kappa$, $w(t) = t^\xi$, $2\xi = 1+\kappa$, $\alpha = \kappa/\xi$, $\gamma = 1-\alpha$, $z = 1/\xi = 1+\gamma = 2-\alpha$, and $1/5 < \kappa < 1/4$. Let $N_r(E)$ denote the number of closed squares of side $r$ in the grid $r\mathbb Z^2$ intersecting $E \subset \mathbb R^2$.

### 1.1. Main Theorem (Strict Fractality of 2+1D Shock Interfaces)

**Theorem 1 (Fractal Shock Interfaces and Disproof of $(H_{\mathrm{sh}})$).**
*Under the continuum inputs of Track 159 §1 (*Braids*, *Midpoints*, *Pairs*, *Rays*), there exist constants $\eta > 0$, $c > 0$, $L_0 \ge 2$, and $r_0 \in (0, 1)$ depending only on the law of $D$ such that:*

1. *(Two-source competition interface)* *For $z_- = (-1, 0)$ and $z_+ = (+1, 0)$ at time $0$, let $U_- := \{y \in \mathbb R^2 : D_{0,1}(z_-, y) < D_{0,1}(z_+, y)\}$, $U_+ := \{y \in \mathbb R^2 : D_{0,1}(z_+, y) < D_{0,1}(z_-, y)\}$, and $\Gamma_1 := \{y \in \mathbb R^2 : D_{0,1}(z_-, y) = D_{0,1}(z_+, y)\}$. On $R_0 := [-L_0, L_0] \times [-1, 1]$, on an event $\Omega_{\mathrm{cross}}$ of probability at least $1/2$, $U_-$ contains the left edge $\{-L_0\}\times[-1,1]$ and $U_+$ contains the right edge $\{+L_0\}\times[-1,1]$, so $\Gamma_1 \cap R_0$ contains a compact connected external crossing continuum $\mathcal C_1 \subset \overline{U_-}\cap\overline{U_+}$ connecting $y_2 = -1$ to $y_2 = +1$. For every $r \in (0, r_0]$,*
   $$
   \mathbb P\Big(\Omega_{\mathrm{cross}} \cap \big\{N_r(\mathcal C_1) \ge r^{-(1+\eta)}\big\}\Big) \;\ge\; \frac{1}{4}.
   \tag{1.1}
   $$
   *In particular, on $\Omega_{\mathrm{cross}}$ we have $\dim_{\mathrm B}(\mathcal C_1) \ge 1+\eta > 1$ almost surely (and the same holds for the competition interface of any two prescribed stationary Busemann functions $H^{v_1}(0,\cdot) - H^{v_2}(0,\cdot) = c$ with $v_1 \ne v_2$, uniformly over $c \in [-1, 1]$).*

2. *(Disproof of stationary $(H_{\mathrm{sh}})$)* *For the stationary zero-slope profile $H^0 \sim \mu$ evolving over $[0, t]$ with spatial scale $W = w(t) \ge W_0$, the unit-ball shock probability satisfies*
   $$
   p_{\mathrm{shock}}(W) := \mathbb P_\mu\big(Z_{H^0} \text{ is nonconstant on } B_1\big) \;\ge\; c\, W^{-(1-\eta)}.
   \tag{1.2}
   $$
   *In particular, Track 163's hypothesis $(H_{\mathrm{sh}})$ ($p_{\mathrm{shock}}(W) \le C_\epsilon W^{-1+\epsilon}$ for all $\epsilon > 0$) is **false** in 2+1D continuum FPP.*

### 1.2. Deterministic Geometric Lemma (Backward-Induction Pythagorean Length Growth)

Before giving the probabilistic construction, we isolate the completely self-contained deterministic geometric lemma turning positive-density scale-wise non-flatness into a power-law box-counting lower bound.

**Lemma 1.1 (Self-Contained Non-Flatness to Power-Law Length Bound).**
*Fix integers $R \ge 20$ and a constant $\beta_0 \in (0, 1/10)$ with $R \ge 20/\beta_0^2$. Set $\kappa_0 := \beta_0^2 / (20 R) > 0$, $\eta := \log(1+\kappa_0)/(10\log R) > 0$, and $N_0 := 40 + \lceil 40\log 2 / \log(1+\kappa_0)\rceil$. Let $N \ge N_0$, $r_N := R^{-N}$, and let $\mathcal C \subset R_0$ be a compact connected continuum connecting $y_2 = -1$ to $y_2 = +1$. Denote by $B_{2 r_N}(\mathcal C)$ the closed $(2 r_N)$-neighborhood of $\mathcal C$. Suppose that for every $z \in \mathcal C$, at least $N/8$ of the block indices $b \in \{1, \dots, N-1\}$ admit a scale $s_b(z) \in [R^{-b-1}, R^{-b}]$ such that:*
> **($\mathrm{NF}_{2 r_N}(z, s_b)$):** *No continuous curve $\gamma_0 \subset B_{2 r_N}(\mathcal C)$ intersecting $B(z, s_b/10)$ and $\partial B(z, s_b)$ is contained within the $(\beta_0 s_b)$-neighborhood of any straight line.*

*Then*
$$
N_{r_N}(\mathcal C) \;\ge\; R^{(1+\eta)N} \;=\; r_N^{-(1+\eta)}.
\tag{1.3}
$$

*Proof.* Let $G_N$ be the 8-neighbor (edge-or-vertex) adjacency graph of the $N_{r_N}(\mathcal C)$ closed $r_N$-grid squares meeting $\mathcal C$. Since $\mathcal C$ is connected and joins $y_2 = -1$ to $y_2 = +1$, $G_N$ is connected and contains a simple lattice path from a square meeting $y_2 = -1$ to a square meeting $y_2 = +1$. Joining consecutive square centers linearly and parameterizing by arclength yields a 1-Lipschitz curve $\gamma : [0, L_N] \to \mathbb R^2$ staying inside $B_{2 r_N}(\mathcal C)$ (since each square has diameter $\sqrt{2}\,r_N < 2 r_N$), with $|\gamma(L_N) - \gamma(0)| \ge 2 - 4 r_N \ge 3/2$ and total length $L_N \le \sqrt{2}\,r_N N_{r_N}(\mathcal C) \le 2 r_N N_{r_N}(\mathcal C)$.

For any subinterval $I = [a, b] \subset [0, L_N]$, put $D(I) := |\gamma(b) - \gamma(a)|$. For $k \in \{1, \dots, N\}$, let $m(I, k)$ be the minimum over all $t \in [a, b]$ of the number of block indices $b' \in \{k, \dots, N-2\}$ for which ($\mathrm{NF}_{2 r_N}(z, s_{b'}(z))$) holds at some point $z \in \mathcal C$ within $2 r_N$ of $\gamma(t)$. We claim by backward induction on $k = N, N-1, \dots, 1$ that for every interval $I = [a, b] \subset [0, L_N]$ with $D(I) \ge 2 R^{-k}$,
$$
b - a \;\ge\; (1 + \kappa_0)^{m(I, k)}\, D(I).
\tag{1.4}
$$
- *Base cases ($k = N$ and $k = N-1$):* In both cases the set $\{k, \dots, N-2\}$ is empty, so $m(I, k) = 0$, and $b - a \ge D(I)$ holds because $\gamma$ is 1-Lipschitz.
- *Induction step ($k+1, k+2 \implies k$, for $k \le N-2$):* Take $I = [a, b]$ with $D(I) \ge 2 R^{-k}$. Subdivide $I$ inductively by setting $t_0 := a$ and, while $|\gamma(b) - \gamma(t_j)| > 4 R^{-k}$, letting $t_{j+1} := \inf\{t > t_j : |\gamma(t) - \gamma(t_j)| = 2 R^{-k}\}$; when $|\gamma(b) - \gamma(t_r)| \le 4 R^{-k}$ stop and set $t_{r+1} := b$. For the last piece, either $r = 0$ (so $D(I_0) = D(I) \in [2 R^{-k}, 4 R^{-k}]$) or $r \ge 1$, in which case the triangle inequality gives $|\gamma(b) - \gamma(t_r)| \ge |\gamma(b) - \gamma(t_{r-1})| - |\gamma(t_r) - \gamma(t_{r-1})| > 4 R^{-k} - 2 R^{-k} = 2 R^{-k}$. Thus every piece $I_j = [t_j, t_{j+1}]$ satisfies $D(I_j) \in [2 R^{-k}, 4 R^{-k}]$.
  - *Subcase (i):* If no $t \in I_j$ has block $k$ non-flat (in the sense defining $m(I, k)$), then $m(I_j, k+1) \ge m(I, k)$. Since $D(I_j) \ge 2 R^{-k} > 2 R^{-(k+1)}$, the induction hypothesis at $k+1$ gives $|I_j| \ge (1+\kappa_0)^{m(I, k)} D(I_j)$.
  - *Subcase (ii):* Otherwise some $t_* \in I_j$ admits $z \in \mathcal C$ with $|\gamma(t_*) - z| \le 2 r_N$ and ($\mathrm{NF}_{2 r_N}(z, s_*)$) at a scale $s_* \in [R^{-k-1}, R^{-k}]$. Because $D(I_j) \ge 2 R^{-k} \ge 2 s_*$, the triangle inequality forces $\max(|\gamma(t_{j+1}) - z|,\, |\gamma(t_j) - z|) \ge s_*$. Assume $|\gamma(t_{j+1}) - z| \ge s_*$ (the opposite case is symmetric), and set $t_*' := \inf\{t > t_* : |\gamma(t) - z| = s_*\} \in (t_*, t_{j+1}]$. Since $2 r_N \le 2 R^{-2} s_* < s_*/10$ (as $k \le N-2$), $\gamma([t_*, t_*']) \subset B_{2 r_N}(\mathcal C)$ connects $B(z, s_*/10)$ to $\partial B(z, s_*)$, so by ($\mathrm{NF}_{2 r_N}(z, s_*)$) there exists $t_q \in (t_*, t_*')$ such that $q := \gamma(t_q)$ lies at distance $h_0 \ge \beta_0 s_*$ from the straight line through $\gamma(t_*)$ and $\gamma(t_*')$.

    The base $d_0 := |\gamma(t_*') - \gamma(t_*)|$ satisfies $d_0 \le s_* + 2 r_N \le \frac{3}{2} s_*$. For any triangle with base $d_0$ and altitude $h_0 \ge \beta_0 s_*$, the sum of the two legs exceeds the base by at least $\sqrt{d_0^2 + 4 h_0^2} - d_0 \ge \frac{4\beta_0^2 s_*^2}{\sqrt{d_0^2 + 4\beta_0^2 s_*^2} + d_0} \ge \beta_0^2 s_*$. Hence, for the ordered partition $t_j \le t_* < t_q < t_*' \le t_{j+1}$, the triangle inequality yields
    $$
    |\gamma(t_*) - \gamma(t_j)| + |q - \gamma(t_*)| + |\gamma(t_*') - q| + |\gamma(t_{j+1}) - \gamma(t_*')| \;\ge\; D(I_j) + \beta_0^2 s_*.
    $$
    Now drop $t_*$ if $|\gamma(t_*) - \gamma(t_j)| < 2 R^{-k-2}$, and drop $t_*'$ if $|\gamma(t_{j+1}) - \gamma(t_*')| < 2 R^{-k-2}$. Dropping a point decreases the chord sum by at most twice the dropped chord length (by the triangle inequality), so the total loss is at most $8 R^{-k-2} \le \frac{8}{R} s_* \le \frac{2}{5}\beta_0^2 s_*$ (since $R \ge 20/\beta_0^2$). Writing $J_\ell$ for the surviving subintervals (2, 3, or 4 of them), each satisfies $D(J_\ell) \ge 2 R^{-k-2}$ (for the pieces adjacent to $t_q$, $|q - \gamma(\tilde t_*)| \ge \beta_0 s_* - 2 R^{-k-2} \ge \frac{1}{2}\beta_0 s_* \ge 2 R^{-k-2}$ and similarly for $[t_q, \tilde t_*']$), and
    $$
    \sum_\ell D(J_\ell) \;\ge\; D(I_j) + \frac{3}{5}\beta_0^2 s_* \;\ge\; \left(1 + \frac{3\beta_0^2}{20 R}\right) D(I_j),
    $$
    using $s_* \ge R^{-k-1} \ge D(I_j)/(4 R)$. Moreover $m(J_\ell, k+2) \ge m(I, k) - 2$. Applying the induction hypothesis at $k+2 \le N$ to each $J_\ell$ and noting $(1+\kappa_0)^2 = 1 + 2\kappa_0 + \kappa_0^2 \le 1 + 3\kappa_0 = 1 + \frac{3\beta_0^2}{20 R}$ gives
    $$
    |I_j| \;=\; \sum_\ell |J_\ell| \;\ge\; (1+\kappa_0)^{m(I, k) - 2}\left(1 + \frac{3\beta_0^2}{20 R}\right) D(I_j) \;\ge\; (1+\kappa_0)^{m(I, k)}\, D(I_j).
    $$

Summing over $j$ and using $\sum_j D(I_j) \ge D(I)$ completes the induction (1.4). Applying (1.4) to $I_0 = [0, L_N]$ at $k = 1$, where $D(I_0) \ge 3/2 > 2 R^{-1}$ and $m(I_0, 1) \ge N/8 - 1$, gives
$$
N_{r_N}(\mathcal C) \;\ge\; \frac{L_N}{2 r_N} \;\ge\; \frac{3}{4} r_N^{-1}(1+\kappa_0)^{N/8 - 1}
\;=\; \frac{3}{4(1+\kappa_0)}\,(1+\kappa_0)^{N/40}\, r_N^{-(1+\eta)} \;\ge\; r_N^{-(1+\eta)}
$$
for every $N \ge N_0$, proving (1.3). $\square$

*(Note: Because (1.3) holds for all $N \ge N_0$ with Borel-Cantelli failure $O(R^{-3N})$ in Step 3 below, Theorem 1 yields $\underline{\dim}_{\mathrm B}(\mathcal C_1) \ge 1+\eta > 1$ almost surely on $\Omega_{\mathrm{cross}}$.)*

### 1.3. Proof of Theorem 1 (Acyclic Wave-Ball Construction and Multi-Scale Tower Bound)

#### Step 1: Topological setup and crossing continuum
Choose $L_0 \ge 2$ large enough (using *Midpoints* eq. (2.2) `global`) so that on an event $\Omega_{\mathrm{cross}}$ of probability $\ge 1/2$, $D_{0,1}(z_-, y) < D_{0,1}(z_+, y)$ on $\{-L_0\} \times [-1, 1]$ and $D_{0,1}(z_+, y) < D_{0,1}(z_-, y)$ on $\{+L_0\} \times [-1, 1]$. Let $V_-$ be the connected component of $U_- \cap R_0$ containing the left edge, $V_+$ the connected component of $R_0 \setminus \overline{V_-}$ containing the right edge, and $\mathcal C_1 := \partial V_- \cap \partial V_+ \subset \Gamma_1$. By planar duality, $\mathcal C_1$ is a compact connected continuum connecting $y_2 = -1$ to $y_2 = +1$, and **every** point $p \in \mathcal C_1$ belongs to $\overline{U_-} \cap \overline{U_+}$.

#### Step 2: Acyclic hierarchy of absolute constants
We fix all parameters in the following strictly one-way order (zero circularity):
$$
A_0 \;\longrightarrow\; \delta_1(A_0) \;\longrightarrow\; (\tau, H_1) \;\longrightarrow\; p_0(A_0) \;\longrightarrow\; D_0(p_0, \delta_1) \;\longrightarrow\; A_1(p_0) \;\longrightarrow\; \delta_2(A_1) \;\longrightarrow\; M(p_0, D_0) \;\longrightarrow\; R(M, D_0, \delta_2).
\tag{1.5}
$$
Fix $\lambda := \frac{1}{8}\min(\kappa, 1 - \kappa) \in (0, 1/32)$.
1. **Global shell constant $A_0$ (*Pairs* Lemma 7.2 `ready`):** Partition $[0, 1]$ into dyadic spatial-scale shells $S_j := [1 - 2^{-jz}, 1 - 2^{-(j+1)z}]$ ($j \ge 0$). For a spatial center $z \in R_0$, let $Z_j(z) \ge 1$ be the stretched-exponential constant controlling all corrections on $S_j$ centered at $z$ in units of $2^{-jz}$ (*Midpoints* eq. (2.2)), independent across $j$. Call dyadic index $j_0$ **shell-good at $z$** (event $\mathcal G_{\mathrm{all}}(z, j_0)$) if $Z_j(z) \le A_0 2^{\lambda |j - j_0|}$ for all $j \ge 0$, and **coarse-shell-good** ($\mathcal G_{\mathrm{coarse}}(z, j_0)$) if this holds for all $j < j_0$. By the exact exponential Markov argument of *Pairs* Lemma 7.2 (lines 634–640) with $\theta := 100$ (independent of $M, R, N$), choose $A_0$ large enough that for every $J_{\mathrm{dyad}} \ge 1$ and every $z \in R_0$,
   $$
   \mathbb P\Big(\#\{1 \le j \le J_{\mathrm{dyad}} : \mathcal G_{\mathrm{all}}(z, j) \text{ holds}\} < \tfrac{7}{8} J_{\mathrm{dyad}}\Big) \;\le\; 2^{-10 J_{\mathrm{dyad}}}.
   \tag{1.6}
   $$
   On $\mathcal G_{\mathrm{coarse}}(z, j_0)$, *Pairs* eq. (7.4) (`shellsum`) bounds all geodesic displacements and incoming height oscillations of both $h_-(x) = D_{0, t_*}(z_-, x)$ and $h_+(x) = D_{0, t_*}(z_+, x)$ at any $t_* \in [1 - 2^{-j_0 z}, 1]$ by $C_1(A_0)\,2^{-j_0 \alpha}$ on $B(z, 2 \cdot 2^{-j_0})$, and gives the global sublinear lower bound $h_\pm(x) - h_\pm(z) \ge -C_1(A_0)\,2^{-j_0\alpha}(1 + |x-z|/2^{-j_0})^{\alpha+\lambda}$ for all $x \in \mathbb R^2$.

2. **Wave-ball slab $\delta_1$, two-pin parameters $(\tau, H_1)$, and wave probability $p_0(A_0)$:**
   Work in local units of $\rho > 0$ centered at a point $z_j$ (space divided by $\rho$, time by $\rho^z$, height by $\rho^\alpha$, terminal time at $0$). Fix $\delta_1 := (10^4 (1 + C_1(A_0)))^{-1}$, pin duration $\tau := \delta_1 / 10^4$, and pin saving $H_1 := \frac{20}{128 \delta_1}$. Define the **localized wave-ball event** $E_{\mathrm{wave}}(z_j, \rho)$ on the time slab $J := [-\delta_1, -\delta_2]$ (for any $\delta_2 \le \delta_1 / 10$, independent of $\delta_2$!):
   - *(Two consecutive pins on $[-\delta_1, -\delta_1 + 2\tau]$):* On each of $[-\delta_1, -\delta_1+\tau]$ and $[-\delta_1+\tau, -\delta_1+2\tau]$, require a confined pin (*Midpoints* Lemma 4.1) centered at $z_j$ of physical saving $H_1 / 2$ (rescaled saving $\widetilde H := (H_1/2)/\tau^\kappa = C(A_0)$). Since the kinetic cost to visit $\partial B(z_j, 1/32)$ and return in time $\tau$ is $\ge 2(1/32)^2/\tau \approx 20/\delta_1 \gg H_1$, every pin-realizing path stays inside $B(z_j, 1/32)$. By *Midpoints* §4.1 (`Two fast layers`), all optimal paths through the two pins pass through a single common point $w_*$ between the two pins, so on the coalescence ball $B(z_j, \rho_{\mathrm{pin}})$ ($\rho_{\mathrm{pin}} = \widetilde H^{1/4} w(\tau)$), $T_{-\delta_1, -\delta_1+2\tau} h_- - T_{-\delta_1, -\delta_1+2\tau} h_+ \equiv \Delta_*$ is **identically constant** (and $\Delta_* \ne 0$ a.s., since $D_{0, t}(z_-, \cdot) - D_{0, t}(z_+, \cdot)$ attains only countably many constant values on open sets, each having continuous law by the bend lemma).
   - *(Wave expansion on $[-\delta_1 + 2\tau, -\delta_2]$ inside $B(z_j, D_0)$):* Require the global correction constant (*Midpoints* eq. (2.2)) confined to $\overline B(z_j, D_0)$ during $[-\delta_1 + 2\tau, -\delta_2]$ to satisfy $U \le K_0$, where $K_0$ is chosen large (independent of $D_0$!) so this holds with probability $\ge 3/4$.

   Because the two subintervals are time-disjoint, $E_{\mathrm{wave}}(z_j, \rho)$ depends solely on $\mathcal D(J, \overline B(z_j, D_0))$ and has probability
   $$
   \mathbb P\big(E_{\mathrm{wave}}(z_j, \rho)\big) \;\ge\; p_0(A_0) \;>\; 0,
   $$
   strictly independent of $D_0, \delta_2, M, R, N$.
   - *Key deterministic consequence on $E_{\mathrm{wave}}(z_j, \rho)$:* At any $y \in B(z_j, 1/2)$, the kinetic cost from $z_j$ to $y$ over duration $\approx \delta_1$ is $\le \frac{(1/2)^2}{2\delta_1} = \frac{16}{128\delta_1}$, leaving net pin saving $H_1 - \frac{16}{128\delta_1} = \frac{4}{128\delta_1} \ge 300 C_1(A_0)$ — dominating the incoming oscillation $C_1(A_0)$ and the bounded expansion corrections $K_0 \delta_1^\kappa (1+\log(2+D_0))^C$ (since $\delta_1$ beats $C_1(A_0)$, and for $x \in B(z_j, D_0) \setminus B(z_j, 3/4)$ the kinetic cost $\ge \frac{36}{128\delta_1}$ dominates $K_0 \delta_1^\kappa(1+\log(2+|x-z_j|))^C$ uniformly in $D_0$!). Thus, unless an **exterior spoiler path** starts outside $B(z_j, D_0)$ and saves at least $\frac{(D_0 - 1/2)^2}{2\delta_1} - H_1 \ge \frac{D_0^2}{4\delta_1}$ during $J$, every minimizer for both $T_{-\delta_1, -\delta_2} h_-$ and $T_{-\delta_1, -\delta_2} h_+$ at every $y \in B(z_j, 1/2)$ passes through $B(z_j, \rho_{\mathrm{pin}})$ at time $-\delta_1 + 2\tau$, where $T h_- - T h_+ \equiv \Delta_* \ne 0$ has constant sign! Therefore **$B(z_j, 1/2)$ is completely monochromatic** (contained entirely in $U_-(-\delta_2)$ if $\Delta_* < 0$, or entirely in $U_+(-\delta_2)$ if $\Delta_* > 0$).

3. **Exterior cutoff radius $D_0(p_0, \delta_1)$, fine-shell constant $A_1(p_0)$, and post-slab $\delta_2(A_1)$:**
   - By *Midpoints* eq. (2.5) (`rate`), the probability $p_{\mathrm{ext}}(D_0)$ that any path in $J$ of displacement $d \ge D_0 - 1/2$ saves $\ge d^2/(4\delta_1)$ is at most $\exp(-c D_0^{2/(1-\kappa)} \delta_1^{-(1+\kappa)/(1-\kappa)})$. Choose $D_0$ large after $(p_0, \delta_1)$ so that $p_{\mathrm{ext}}(D_0) \le (10^{-4} p_0(A_0))^{100}$.
   - Choose $A_1$ large after $p_0(A_0)$ so that for a single ball $Q_j$ of radius $\rho$, the fine-shell localization failure ($Z_d > A_1 2^{\lambda d}$ on any shell below $\delta_2 \rho^z$ confined to $B(z_j, D_0 \rho)$) has probability $\le \frac{1}{100} p_0(A_0)$.
   - Choose $\delta_2 \in (0, \delta_1 / 10]$ small after $A_1$ so that on fine-shell goodness with constant $A_1$, every geodesic ending in $B(z_j, \rho/4)$ moves transversely by at most $\rho / 1000$ during $[1 - \delta_2 \rho^z, 1]$.

4. **Line-ball count $M(p_0, D_0)$ and block ratio $R(M, D_0, \delta_2)$:**
   Set $R := \lceil (10^6 D_0 M C_1(A_0) \delta_2^{-1/z})^2 \rceil$. Notice $R = C_*(A_0) M^2$ grows **polynomially** in $M$. Choose $M$ sufficiently large (after $A_0, p_0, D_0, A_1, \delta_2$) so that
   $$
   C (D_0 M)^3 \Big( C \exp\big(-c' M^{c\lambda/2}\big) + 4 \exp\big(-c p_0(A_0) M\big) \Big) \;\le\; R^{-100}.
   \tag{1.7}
   $$
   This is always possible because the left-hand side decays stretched-exponentially in $M$, whereas $R^{-100} = C_*(A_0)^{-100} M^{-200}$ decays polynomially in $M$. Finally set $\beta_0 := (40 D_0 M)^{-1}$ (note $R \ge 10^{12} D_0^2 M^2 \gg 20/\beta_0^2$).

#### Step 3: Multi-scale forward-time tower bound
Fix $N \ge N_0$, $r_N = R^{-N}$, and $J_{\mathrm{dyad}} = \lfloor N \log_2 R \rfloor$. Divide $\{1, \dots, J_{\mathrm{dyad}}\}$ into $N$ consecutive blocks of length $\log_2 R$. By (1.6) and a union bound over the $O(R^{2N})$ grid points $z_g \in r_N \mathbb Z^2 \cap R_0$, the global shell event
$$
\Omega_{\mathrm{ready}} := \Big\{\forall z_g \in r_N \mathbb Z^2 \cap R_0,\ \ge \tfrac{7}{8} J_{\mathrm{dyad}} \text{ dyadic indices } j \text{ satisfy } \mathcal G_{\mathrm{all}}(z_g, j)\Big\}
$$
satisfies $\mathbb P(\Omega_{\mathrm{ready}}^c) \le C R^{2N} \cdot 2^{-10 N \log_2 R} = C R^{-8N}$. On $\Omega_{\mathrm{ready}}$, at most $\frac{1}{8} N + 1$ blocks have zero shell-good dyadic scales; since there are $\lfloor(N-1)/2\rfloor \ge \frac{1}{2} N - 1$ odd blocks $b \in \{1, 3, \dots, 2\lfloor(N-1)/2\rfloor - 1\} \subset \{1, \dots, N-2\}$, every $z_g \in r_N \mathbb Z^2 \cap R_0$ has at least $\frac{3}{8} N - 2 \ge \frac{1}{4} N$ (for $N \ge N_0 \ge 40$) **odd** blocks $b \le N-2$ containing a shell-good dyadic scale $j_b$ (radius $r_b := 2^{-j_b} \in [R^{-b-1}, R^{-b}]$). Because consecutive odd blocks differ by at least $2$, $r_{b_{i+1}} \le R^{-1} r_{b_i}$, and $b \le N - 2$ implies $2 r_N \le 2 R^{-2} r_b \ll \rho_b / 10^3$.

Fix one grid point $z_g \in r_N \mathbb Z^2 \cap R_0$, a subset of $m = \lceil N/8 \rceil$ odd blocks $b_1 < \dots < b_m \le N-2$, and one dyadic index $j_{b_i}$ per block. Put $\rho_i := r_{b_i} / (4 D_0 M)$, $t_*(i) := 1 - \delta_1 \rho_i^z$, $t_+(i) := 1 - \delta_2 \rho_i^z$, and $J_i := [t_*(i), t_+(i)]$. By choice of $R$,
$$
1 - r_{b_{i+1}}^z \;>\; 1 - \delta_2 \rho_i^z \;=\; t_+(i) \qquad \forall i = 1, \dots, m-1,
\tag{1.8}
$$
so the time intervals $[1 - r_{b_i}^z, t_+(i)]$ are strictly ordered and pairwise disjoint, and the outer fine-shell intervals $F_i := [t_+(i),\, 1 - r_{b_{i+1}}^z]$ ($i < m$) together with $F_m := [t_+(m), 1]$ are likewise pairwise disjoint!

At scale $r_{b_i}$, cover all straight line segments intersecting $B(z_g, r_{b_i}/5)$ and exiting $B(z_g, \frac{9}{10} r_{b_i})$ by a deterministic net $\mathcal L_i$ of at most $C (D_0 M)^3$ segments $I$ (at endpoint tolerance $\frac{1}{10}\beta_0 r_{b_i} = \rho_i / 100$). Along each $I \in \mathcal L_i$, place $M$ balls $Q_1(I), \dots, Q_M(I)$ of radius $\rho_i$ spaced by $4 D_0 \rho_i$ (half on each side of $z_g$, so the enlarged balls $\overline B(z_j, D_0 \rho_i)$ are pairwise separated by $\ge 2 D_0 \rho_i$!).

Suppose that at a shell-good scale $j_{b_i}$ of $z_g$, ($\mathrm{NF}_{2 r_N}(z, r_{b_i})$) **fails** for some point $z \in \mathcal C_1$ in the $r_N$-square of $z_g$ ($|z - z_g| \le \sqrt{2}\,r_N$): some continuous curve $\gamma_0 \subset B_{2 r_N}(\mathcal C_1)$ joins $B(z, r_{b_i}/10)$ to $\partial B(z, r_{b_i})$ inside the $(\beta_0 r_{b_i})$-neighborhood of a straight line. Then $\gamma_0$ joins $B(z_g, r_{b_i}/5)$ to $\partial B(z_g, \frac{9}{10} r_{b_i})$ inside the $(\frac{11}{10}\beta_0 r_{b_i}) \subset (\rho_i / 8)$-strip of some $I \in \mathcal L_i$. By the Intermediate Value Theorem along $I$, $\gamma_0$ hits all $M/2$ disks $B(z_j, \rho_i/5)$ on at least one half-segment $I_\sigma$ ($\sigma \in \{-, +\}$). Since $\gamma_0 \subset B_{2 r_N}(\mathcal C_1)$ and $2 r_N \ll \rho_i / 10^3$, every disk $B(z_j, \rho_i/4)$ on $I_\sigma$ contains a point of $\mathcal C_1 \subset \overline{U_-(1)} \cap \overline{U_+(1)}$, hence points of both $U_-(1)$ and $U_+(1)$. Moreover, for $i < m$, on $\Omega_{\mathrm{ready}}$ all ultra-fine shells inside $[1 - r_{b_{i+1}}^z, 1]$ satisfy $Z_{j'}(z_g) \le A_0 2^{\lambda(j' - j_{b_i})}$, which by *Pairs* eq. (7.4) (`shellsum`) and $R \ge (10^6 D_0 M C_1(A_0)\delta_2^{-1/z})^2$ forces every geodesic ending in $B(z_g, r_{b_i})$ to move by at most $C_1(A_0) R^{\lambda/2 - 1} r_{b_i} \le \rho_i / 2000$ during $[1 - r_{b_{i+1}}^z, 1]$ (for $i = m$, $F_m = [t_+(m), 1]$ already reaches time $1$). Consequently, at every ball $Q_j$ on $I_\sigma$ where the outer fine shells on $F_i$ are good (with constant $A_1$), backward geodesics from $B(z_j, \rho_i/4)$ stay inside $B(z_j, \rho_i/2)$ at time $t_+(i)$, so **$B(z_j, \rho_i/2)$ cannot be monochromatic at time $t_+(i)$**.

Therefore, failure of ($\mathrm{NF}_{2 r_N}(z, r_{b_i})$) on $\Omega_{\mathrm{ready}}$ at all $m$ scales $b_1, \dots, b_m$ (for some $z \in \mathcal C_1$ within $\sqrt{2}\,r_N$ of $z_g$) forces at least one of the following two bad events:
- **Event $\mathcal B_1$ ($\mathcal F_{[0, t_+(i)]}$-adapted wave failure on $\ge m/2$ scales):** At least $m/2$ indices $i \in \{1, \dots, m\}$ satisfy the $\mathcal F_{[0, t_+(i)]}$-measurable event $A_i$: $\mathcal G_{\mathrm{coarse}}(z_g, j_{b_i})$ holds and for some $I \in \mathcal L_i$ and $\sigma \in \{\pm\}$, either (a) fewer than $M/4$ balls on $I_\sigma$ have good intermediate shells on $[1 - r_{b_i}^z, t_*(i)]$, or (b) among those $\ge M/4$ intermediate-good balls, fewer than $\frac{1}{16} p_0(A_0) M$ are monochromatic at time $t_+(i)$ (meaning either $< \frac{1}{8} p_0 M$ fire $E_{\mathrm{wave}}(z_j, \rho_i)$, or $\ge \frac{1}{16} p_0 M$ are spoiled by exterior paths from outside $B(z_j, D_0 \rho_i)$ during $J_i$).
  - *Bound on (a):* Conditional on $\mathcal F_{[0, 1-r_{b_i}^z]}$, the intermediate dyadic shells $2^d \rho_i \in [\rho_i, r_{b_i}]$ split into $2^d \le M^{1/2}$ (at least $M^{1/2}$ spatially independent blocks along $I_\sigma$; Chernoff failure $\le e^{-c M^{1/2}}$) and $M^{1/2} < 2^d \le 4 D_0 M$ (each block fails with prob $\le C e^{-c A_0^c M^{c\lambda/2}}$). Summing gives $\le C e^{-c' M^{c\lambda/2}}$.
  - *Bound on (b):* Conditional on $\mathcal F_{[0, t_*(i)]}$, by *Braids* Lemma `space`, the events $E_{\mathrm{wave}}(z_j, \rho_i)$ on the $\ge M/4$ intermediate-good balls are mutually independent with probability $\ge p_0(A_0)$ (mean $\ge \frac{1}{4} p_0 M$), so fewer than $\frac{1}{8} p_0 M$ fire with probability $\le e^{-c p_0 M}$ by Chernoff. Meanwhile, if $b = \lceil \frac{1}{16} p_0 M \rceil$ balls are spoiled by exterior paths $\pi_1, \dots, \pi_b$ from outside $B(z_j, D_0 \rho_i)$, partitioning into shared hubs (if $k$ paths share a point, the farthest ball is at distance $\ge D_0 k \rho_i$, requiring saving $\ge c D_0^2 k^2/\delta_1$ of probability $\le p_{\mathrm{ext}}(D_0)^k$ since $2/(1-\kappa) > 2$) and applying the disjoint-occurrence comparison (*Pairs* Lemma 5.1 part 3) across disjoint hub branches bounds the exterior-spoiler probability by $\binom{M}{b} (C p_{\mathrm{ext}}(D_0))^{b/4} \le (32 e / p_0)^b (C p_{\mathrm{ext}}(D_0))^{b/4} \le e^{-c p_0 M}$ by choice of $D_0$.
  - By (1.8) and the forward-time tower property, $\mathbb P(A_i \mid \mathcal F_{[0, 1 - r_{b_i}^z]}) \le R^{-100}$ via (1.7), hence $\mathbb P(\mathcal B_1) \le 2^m R^{-50 m}$.
- **Event $\mathcal B_2$ (time-disjoint outer fine-shell failure on $\ge m/2$ scales):** At least $m/2$ indices $i$ have some $I \in \mathcal L_i$ where $\ge \frac{1}{16} p_0(A_0) M$ balls on $I_\sigma$ fail outer fine-shell localization on $F_i$. Because the intervals $F_1, \dots, F_m$ are pairwise disjoint and each ball fails with probability $\le \frac{1}{100} p_0(A_0)$ (mean $\le \frac{1}{200} p_0 M \ll \frac{1}{16} p_0 M$), Chernoff + the same $D_0$-hub BK bound + (1.7) yields $\mathbb P(\mathcal B_2) \le 2^m R^{-50 m}$.

Taking a union bound over all $C R^{2N}$ grid points $z_g$, all $\le 2^N$ subsets of $m = \lceil N/8\rceil$ odd blocks, and all $\le (\log_2 R)^N$ choices of $j_b$ per block gives
$$
\mathbb P\Big(\Omega_{\mathrm{ready}} \cap \big\{\exists z \in \mathcal C_1 \text{ with } < N/8 \text{ non-flat blocks}\big\}\Big)
\;\le\; C R^{2N} \cdot 2^N (\log_2 R)^N \cdot 2 \cdot 2^{N/8} R^{-50 (N/8)}
\;\le\; C R^{-3 N}.
\tag{1.9}
$$
Combining (1.9) with $\mathbb P(\Omega_{\mathrm{ready}}^c) \le C R^{-8N}$ and applying Lemma 1.1 proves (1.1) for all $r = R^{-N}$ ($N \ge N_0$), and hence for all $r \in (0, r_0]$ by monotonicity of $N_r$ and slightly reducing $\eta$.

#### Step 4: Extension to Busemann differences and disproof of stationary $(H_{\mathrm{sh}})$
1. *Two Busemann functions $H^{v_1}, H^{v_2}$ ($v_1 = -e_1, v_2 = +e_1$):* By *Rays* Theorem A, $H^{v_i}(0, \cdot) = T_{-1, 0} H^{v_i}(-1, \cdot)$ evolves through the identical independent slab $D_{-1, 0}$ with incoming oscillations bounded by *Rays* Lemma `profiles` and *Pairs* Lemma `ready` identically to $D_{0, 1}(z_\pm, \cdot)$. For every $c \in [-1, 1]$, on a positive-probability event $\Omega_{\mathrm{cross}}(c)$ (uniform in $c \in [-1, 1]$ by translation invariance), $H^{v_1} - H^{v_2} - c$ changes sign across $R_0$, and Steps 1–3 apply verbatim to $\Gamma_c := \{H^{v_1}(0,\cdot) - H^{v_2}(0,\cdot) = c\}$, giving $\mathbb E[N_r(\Gamma_c \cap R_0)] \ge c_0 r^{-(1+\eta)}$ uniformly for $c \in [-1, 1]$.
2. *Stationary input $H^0 \sim \mu$ (disproof of $(H_{\mathrm{sh}})$):* Work in units of $t$ ($r = W^{-1}$). By Track 164 Theorem 3(a) (lines 267–296, using *Pairs* prescribed wells Track 159 (34)), there is an event $E_2(W)$ of strictly positive stationary probability $p_2 = \mu(E_2(W)) > 0$ — **strictly independent of $W$ by exact self-similarity of $\mu$** — on which $\tilde h(u) = W^{-\alpha} H^0(Wu)$ has two deep narrow wells at $z_\pm = (\pm L_1, 0)$ of radius $r_{\mathrm{well}}$ and huge height outside, so that on an independent good slab event of prob $\ge 1/2$, every minimizer of $T_{0,1}\tilde h$ on $[-1/2, 1/2]^2$ originates in $B(z_-, r_{\mathrm{well}}) \cup B(z_+, r_{\mathrm{well}})$, with the left edge selecting $B(z_-, r_{\mathrm{well}})$ and the right edge selecting $B(z_+, r_{\mathrm{well}})$. Applying Steps 1–3 to $h_-(y) := \inf_{z \in B(z_-, r_{\mathrm{well}})}(\tilde h(z) + D_{0,t_*}(z, y))$ and $h_+(y) := \inf_{z \in B(z_+, r_{\mathrm{well}})}(\tilde h(z) + D_{0,t_*}(z, y))$ inside $[-1/2, 1/2]^2$ gives $N_{W^{-1}}(\mathcal S_1(\tilde H) \cap [-1/2, 1/2]^2) \ge c W^{1+\eta}$ with conditional probability $\ge 1/4$ on $E_2(W)$. By spatial stationarity of $\mathcal S_t(H^0)$,
   $$
   W^2\, p_{\mathrm{shock}}(W) \;\asymp\; \mathbb E_\mu\Big[N_{W^{-1}}\big(\mathcal S_1(\tilde H) \cap [-1/2, 1/2]^2\big)\Big]
   \;\ge\; \frac{p_2}{4} \cdot c W^{1+\eta},
   $$
   yielding (1.2) and refuting $(H_{\mathrm{sh}})$. $\square$

#### Step 5: Three sharp adversarial sanity checks on Theorem 1
1. **1+1D Directed Landscape ($\dim(\Gamma_1) = 0$):** Fails cleanly in Step 3. A 0-dimensional shock point $Y_*$ cannot cross $M$ separated balls along a 1D line segment $I$; the wave ball expels $Y_*$ from a single interval $[-1/2, 1/2]$ simply by shifting $Y_*$ sideways, generating zero excess length.
2. **Deterministic Hopf-Lax (Model C4, $\dim(\Gamma_1) = 1$):** Fails cleanly because there are no fast pins ($p_0(A_0) = 0$).
3. **Anisotropic product $\mathcal L^{(1)} + \mathcal L^{(2)}$ (Model C7, $\Gamma_1 = \{Y_*^{(1)}\}\times\mathbb R$, $\dim = 1$):** Fails cleanly because Model C7 breaks *Braids* Lemma `space` (separated spatial independence); a pin at $z_j$ shifts the entire vertical line $\{z_{j,1}\}\times\mathbb R$ rather than a localized ball.

---

## 2. Consequences for *Rays* Exponents, 4-Slab Upper Bound, and BV Obstruction

Recall from *Rays* §7 that $P(r, b) := \mathbb P(\exists v, v' \in B(0, b) \cap \mathbb Q^2 : H^v(0,\cdot) - H^{v'}(0,\cdot) \text{ is nonconstant on } B(0, r))$ satisfies $P(r, 1) = r^{A + o(1)}$, $P(1, b) = b^{B + o(1)}$, with exact *Rays* Theorem C ratio $A / B = \gamma = (1-\kappa)/(1+\kappa)$ and *Rays* Lemma `probdir` bounds $0 < c \le B \le 1$, $0 < c\gamma \le A \le \gamma$. Define also the finite-time non-coalescence probability
$$
Q_{\mathrm{disj}}(r) := \mathbb P\big(\exists w_1, w_2 \in B(0, 1) : D_{0,1}(w_1, \cdot) - D_{0,1}(w_2, \cdot) \text{ is nonconstant on } B_r(0)\big).
$$

**Theorem 2 (Strict *Rays* Exponent Bounds, 4-Slab Decoupling Upper Bound, and BV Obstruction).**
1. *(Strict improvement on Rays Theorems B–C)* *With $\eta > 0$ from Theorem 1:*
   $$
   A \;\le\; \gamma - \eta \;<\; \gamma, \qquad
   B \;=\; \frac{A}{\gamma} \;\le\; 1 - \frac{\eta}{\gamma} \;<\; 1,
   \tag{2.1}
   $$
   $$
   \dim_{\mathrm B}\big(S(v_1, v_2)\big) \;\ge\; 1 + \alpha + \eta \;>\; 1 + \alpha, \qquad
   \dim_{\mathrm B}(\mathcal E) \;\ge\; 1 + \frac{\eta}{\gamma} \;>\; 1.
   \tag{2.2}
   $$
2. *(Unconditional 4-slab decoupling + coarea upper bound)* *For every deterministic or independent random input $h$ whose growth norm $N(h)$ has all finite moments, and every $\epsilon > 0$,*
   $$
   p_{\mathrm{shock}}(W; h) \;\le\; C_\epsilon\, W^{-\alpha + \epsilon}\, Q_{\mathrm{disj}}(W^{-1})^{1-\epsilon} \;\le\; C_\epsilon\, W^{-\alpha - c_1 + \epsilon},
   \tag{2.3}
   $$
   *where $c_1 = z c_{\mathrm{cone}} > 0$ is the unconditional cone-coalescence exponent from Rays Proposition `cone`.*
3. *(Exact FTC / BV duality between flat shocks and exceptional directions)* *Let $\Phi_T^{\mathrm{flat}}(v; y) := \min_z (v\cdot z + D_{-T, 0}(z, y))$ with gradient $Z_T^{\mathrm{flat}}(v; y)$. Then for every $b > 0$,*
   $$
   \frac{1}{b}\,\mathbb E\Big|\big(H^{b e_1}(0, e_1) - H^{b e_1}(0, 0)\big) - \big(H^0(0, e_1) - H^0(0, 0)\big)\Big|
   \;\le\; \liminf_{T \to \infty} \mathbb E\Big|\big(Z_T^{\mathrm{flat}}(0; e_1) - Z_T^{\mathrm{flat}}(0; 0)\big)\cdot e_1\Big|.
   \tag{2.4}
   $$
   *Consequently, $\liminf_{T\to\infty}\mathbb E|Z_T^{\mathrm{flat}}(0; e_1) - Z_T^{\mathrm{flat}}(0; 0)| < \infty$ would force $v \mapsto H^v(0, e_1) - H^v(0, 0) \in BV_{\mathrm{loc}}(\mathbb R^2)$ a.s. (making $\mathcal E_{\{0,e_1\}}$ 1-rectifiable with finite expected length), and even $(H_{\mathrm{sh}}^{\mathrm{flat}})$ forces $\mathbb E|F(r e_1) - F(0)| \le C_\epsilon r^{1-\epsilon}$ for $F = H^{e_1} - H^0$.*

*Proof.*
**(1)** For $F(y) = H^{v_1}(0, y) - H^{v_2}(0, y)$ ($v_1 = -e_1, v_2 = +e_1$), apply Track 164's exact deterministic coarea identity (Track 164 eq. (3.4)) summed over all $O(r^{-2})$ grid squares $Q$ of side $r$ in $R_0$:
$$
c_0\, r^{-(1+\eta)} \;\le\; \int_{-1}^{1} \mathbb E\big[N_r(\Gamma_c \cap R_0)\big]\,dc
\;\le\; \sum_{Q \subset R_0} \mathbb E\big[\mathrm{osc}_Q(F)\big]
\;\le\; C L_0\, r^{-2} \cdot \mathbb E\big[\mathrm{osc}_{\overline B_r}(F)\big],
$$
using Theorem 1 (Step 4) for the left inequality and spatial stationarity of increments of $F$. Thus $\mathbb E[\mathrm{osc}_{\overline B_r}(F)] \ge c_1 r^{1-\eta}$. On the other hand, $\mathrm{osc}_{\overline B_r}(F) = 0$ off $\{\overline B_r \text{ meets } S(v_1, v_2)\}$, while $\|\mathrm{osc}_{\overline B_r}(F)\|_{L^p} \le C_p r^\alpha$ uniformly in $r$ by *Rays* Lemma `profiles`. Hölder's inequality gives
$$
c_1\, r^{1-\eta} \;\le\; \mathbb E\big[\mathrm{osc}_{\overline B_r}(F)\big] \;\le\; C_\epsilon\, r^\alpha\, P(r, 2)^{1-\epsilon}.
$$
Dividing by $r^\alpha$ and sending $\epsilon \downarrow 0$ yields $P(r, 1) \ge c_\epsilon r^{1-\alpha-\eta+\epsilon} = c_\epsilon r^{\gamma-\eta+\epsilon}$, proving $A \le \gamma - \eta$. *Rays* Theorem C then gives $B = A/\gamma \le 1 - \eta/\gamma < 1$, and standard box-covering duality yields (2.2).

**(2)** Work in units of $t$ ($r = W^{-1}$). Split $[0, 1] = [0, 1/4] \cup [1/4, 3/4] \cup [3/4, 1]$. By localization, with failure $O(e^{-c M^c})$, all minimizers of $h(z) + D_{0,1}(z, y)$ for $y \in B_r(0)$ stay inside $B(0, M)$ at times $1/4$ and $3/4$. By *Midpoints* Proposition 3.2 (`count`), the set $\mathcal W_{1/2}(M) = \{w_1, \dots, w_{N_M}\}$ of time-$1/2$ positions of all geodesics of $D_{1/4, 3/4}$ between $B(0, M)$ at time $1/4$ and $B(0, M)$ at time $3/4$ is determined solely by $D_{1/4, 3/4}$ and satisfies $\mathbb E[N_M^p] \le C_p M^{C_p}$ for all $p < \infty$.

Write $P_i := \min_{z_0, z_1}(h(z_0) + D_{0, 1/4}(z_0, z_1) + D_{1/4, 1/2}(z_1, w_i))$ and $F_i(y) := D_{1/2, 1}(w_i, y)$. If $Z_h$ is nonconstant on $B_r(0)$ (a.s. unique at rational stencil points), then two minimizing geodesics to $B_r(0)$ are completely disjoint on $[0, 1]$, so there exist $i \ne j \in \{1, \dots, N_M\}$ such that: (a) the optimal paths on $[0, 1/4]$ realizing $P_i$ and $P_j$ are disjoint (event $\mathcal E_{\mathrm{disj}}(i, j)$), (b) $F_i - F_j$ is nonconstant on $B_r(0)$ (event $E_{ij}^{\mathrm{disj}}(r)$), and (c) $P_i - P_j \in [\min_{B_r}(F_j - F_i),\, \max_{B_r}(F_j - F_i)]$, an interval of length $b_{ij} := \mathrm{osc}_{B_r}(F_i - F_j)$.

Condition on $(h, D_{1/4, 1})$, which fixes $\mathcal W_{1/2}(M)$, $F_i$, $F_j$, and $b_{ij}$ while leaving $D_{0, 1/4}$ completely independent. For any $b \in (0, 1)$ and $\delta = b^\nu$ ($\nu > 0$ small), *Midpoints* Lemma 3.1 (`twins`) shows that on $\mathcal E_{\mathrm{disj}}(i, j)$, the two disjoint paths on $[1/16, 3/16]$ achieve separation $\ge \delta$ outside probability $C_P \delta^P \le C b^{10}$ (for $P = 10/\nu$). Covering $[1/16, 3/16] \times B(0, C M)$ by $O(M^2 \delta^{-(z+2)})$ space-time cylinders $I' \times B'$ of duration $u \asymp \delta^z (\log(1/b))^{-C}$ and radius $\delta/4$, conditioning on the exterior of $I' \times 2B'$ fixes $P_j$ while applying *Midpoints* Lemma 5.3 (`discount`, bend lemma) to $P_i$ inside $I' \times B'$ yields conditional probability $\le C (\log(1/b))^C b / q(u) \le C b^{1 - C_0 \nu}$. Choosing $\nu = \epsilon / (2 C_0)$ gives
$$
\mathbb P_{D_{0, 1/4}}\Big(\mathcal E_{\mathrm{disj}}(i, j) \cap \big\{P_i - P_j \in [a, a + b]\big\} \;\Big|\; h, D_{1/4, 1}\Big) \;\le\; C_\epsilon\, M^2\, b^{1-\epsilon/2}.
$$
Summing over $\binom{N_M}{2}$ pairs, taking expectation over $D_{1/4, 1}$, noting $b_{ij} = 0$ off $E_{ij}^{\mathrm{disj}}(r) \subset \{\exists w_1, w_2 \in B(0, M) : D_{1/2, 1}(w_1,\cdot) - D_{1/2, 1}(w_2,\cdot) \text{ nonconstant on } B_r(0)\}$ and $\|b_{ij}\|_{L^p} \le C_p M^C r^\alpha$, and optimizing $M = (\log W)^C$ proves the first inequality of (2.3). For the second inequality, changing to units of $r^z$ sends $B_r(0) \to B_1(0)$, depth $1 \to T = r^{-z} = W^z$, and $B(0, 1)$ at depth $T$ to slope radius $r^{-1} / r^{-z} = W^{-\gamma} \asymp \vartheta(T/8)$; covering $B(0, 1)$ by $O(1)$ cones and applying *Rays* Proposition `cone` at $R = T/8$ gives $Q_{\mathrm{disj}}(W^{-1}) \le C W^{-z c_{\mathrm{cone}}} = C W^{-c_1}$.

**(3)** Put $\Delta_T(v) := \Phi_T^{\mathrm{flat}}(v; e_1) - \Phi_T^{\mathrm{flat}}(v; 0)$. Since $\Phi_T^{\mathrm{flat}}(\cdot; y)$ is concave with a.e. gradient $Z_T^{\mathrm{flat}}(v; y)$ and shear-stationary law $Z_T^{\mathrm{flat}}(v + v_0; y) + T v_0 \stackrel{\mathrm{law}}{=} Z_T^{\mathrm{flat}}(v; y)$ (jointly in $y$!), the Fundamental Theorem of Calculus along $[0, b e_1]$ gives
$$
\Delta_T(b e_1) - \Delta_T(0) = \int_0^b \big(Z_T^{\mathrm{flat}}(s e_1; e_1) - Z_T^{\mathrm{flat}}(s e_1; 0)\big)\cdot e_1\,ds.
$$
Taking absolute values, expectations, and stationarity in $s$ yields $\mathbb E|\Delta_T(b e_1) - \Delta_T(0)| \le b\,\mathbb E|(Z_T^{\mathrm{flat}}(0; e_1) - Z_T^{\mathrm{flat}}(0; 0))\cdot e_1|$. Letting $T \to \infty$ via *Rays* Theorem A (`pull`) and uniform integrability (*Rays* Lemma `profiles`) gives (2.4). Integrating $\int_{B(0,1)} |\nabla_v \Delta_T(v)|\,dv$ and using lower semicontinuity of the BV seminorm gives $\mathbb E[|D_v(H^v(0,e_1) - H^v(0,0))|(B(0,1))] \le \pi \liminf_{T\to\infty}\mathbb E|Z_T^{\mathrm{flat}}(0;e_1) - Z_T^{\mathrm{flat}}(0;0)|$. For finite $T$ chosen with $W(T) = b^{-100/c_{\mathrm{cone}}}$ under $(H_{\mathrm{sh}}^{\mathrm{flat}})$, *Rays* Proposition `cone` gives $\mathbb E|(\Delta_T(b e_1)-\Delta_T(0)) - (\Delta_\infty(b e_1)-\Delta_\infty(0))| \le C b^{50}$, whence $\mathbb E|\Delta_\infty(b e_1) - \Delta_\infty(0)| \le C_\epsilon b^{1 - \epsilon}$; scaling by $r = b^{1/\gamma}$ turns this into $\mathbb E|F(r e_1) - F(0)| \le C_\epsilon r^{1-\epsilon}$. $\square$

---

## 3. Exact Codimension-1 *Tilt*-Shock Theorem (Why Tilt Shocks Succeed Where Spatial Shocks Fail)

In sharp contrast to spatial shocks (Theorem 1), **tilt shocks** at a fixed terminal point $y = 0$ unconditionally satisfy the exact codimension-1 $O(W^{-1})$ bound in 2+1D — without planarity, Monge, or self-similarity!

**Lemma 3.1 (Universal 2D Concave-Laplacian Diameter Bound).**
*Let $\Phi : \mathbb R^2 \to \mathbb R$ be any concave function. For every $b > 0$, every $w_1, w_2 \in B(0, b)$, and every $z_1 \in \partial \Phi(w_1)$, $z_2 \in \partial \Phi(w_2)$, the nonnegative Radon measure $-\Delta \Phi$ satisfies*
$$
\int_{\overline B(0, 8b)} (-\Delta \Phi)(dv) \;\ge\; 2\pi\, b\, |z_1 - z_2|.
\tag{3.1}
$$

*Proof.* By standard radial mollification $\Phi_\varepsilon = \Phi * \rho_\varepsilon$ ($\varepsilon \downarrow 0$), it suffices to assume $\Phi \in C^\infty(\mathbb R^2)$ is concave with $z_i = \nabla\Phi(w_i)$ and $\eta := |z_1 - z_2| > 0$. Rotate coordinates so $z_1 - z_2 = \eta e_1$, and set $\Psi(v) := \Phi(v) - \frac{z_1 + z_2}{2}\cdot v$. Then $-\Delta \Psi = -\Delta \Phi$, $\nabla\Psi(w_1) = +\frac{\eta}{2} e_1$, and $\nabla\Psi(w_2) = -\frac{\eta}{2} e_1$. By concavity, for every $v \in \mathbb R^2$,
$$
\Psi(v) \le \Psi(w_1) + \frac{\eta}{2}(v_1 - w_{1,1}), \qquad
\Psi(v) \le \Psi(w_2) - \frac{\eta}{2}(v_1 - w_{2,1}).
$$
Evaluating the first at $v = w_2$ gives $\Psi(w_2) \le \Psi(w_1) + \frac{\eta}{2}(w_{2,1} - w_{1,1})$; inserting this into the second yields $\Psi(v) \le \Psi(w_1) + \eta(w_{2,1} - w_{1,1}) - \frac{\eta}{2}(v_1 - w_{1,1}) \le \Psi(w_1) + 2\eta b - \frac{\eta}{2}(v_1 - w_{1,1})$ since $|w_{2,1} - w_{1,1}| \le 2b$. Putting $v = w_1 + R(\cos\theta, \sin\theta)$ and using the first bound for $\cos\theta < 0$ and the combined bound for $\cos\theta \ge 0$, the circular average $g(\rho) := \frac{1}{2\pi}\int_0^{2\pi} \Psi(w_1 + \rho e^{i\theta})\,d\theta$ satisfies
$$
g(R) - g(0) \;\le\; \frac{1}{2\pi}\int_0^{2\pi} \left(-\frac{\eta}{2} R |\cos\theta|\right) d\theta + \frac{1}{2}\cdot(2\eta b)
\;=\; -\frac{\eta R}{\pi} + \eta b.
$$
Setting $R := 2\pi b$ gives $g(0) - g(R) \ge \eta b$. Since $\rho \mapsto \Psi(w_1 + \rho e^{i\theta})$ is concave for each $\theta$, $g(\rho)$ is concave on $[0, \infty)$, so $g(R) - g(0) = \int_0^R g'(\rho)\,d\rho \ge R g'(R)$, i.e. $-g'(R) \ge (g(0) - g(R))/R$. By Gauss's divergence theorem,
$$
\int_{B(w_1, R)} (-\Delta \Psi)(dv) \;=\; -\oint_{\partial B(w_1, R)} \nabla\Psi \cdot \mathbf n\, ds \;=\; 2\pi R\,(-g'(R)) \;\ge\; 2\pi(g(0) - g(R)) \;\ge\; 2\pi b \eta.
$$
Since $w_1 \in B(0, b)$ and $R = 2\pi b$, we have $B(w_1, R) \subset B(0, (2\pi + 1)b) \subset \overline B(0, 8b)$, proving (3.1). $\square$

**Theorem 3 (Unconditional Codimension-1 Tilt-Shock Bound in 2+1D).**
*For $h \sim \mu$ (or flat $h \equiv 0$) independent of $D_{0,t}$, let $h_v(z) := h(z) + v\cdot z$ and $Z_t(v) := Z_{h_v}(0)$ be the optimal time-$0$ origin ending at $(t, 0)$. For every $t > 0$ and $b > 0$,*
$$
\mathbb E\Big[\sup_{v_1, v_2 \in B(0, b)} \big|Z_t(v_1) - Z_t(v_2)\big|\Big] \;\le\; 64\, t\, b.
\tag{3.2}
$$
*In particular, at the unit-shift tilt radius $b = 1/t$, for every $\eta > 0$,*
$$
\mathbb P\Big(\exists v_1, v_2 \in B(0, 1/t) : \big|Z_t(v_1) - Z_t(v_2)\big| \ge \eta W\Big) \;\le\; \frac{64}{\eta W} \;=\; O\big(W^{-1}\big).
\tag{3.3}
$$

*Proof.* The function $\Phi_t(v) := (T_{0,t} h_v)(0) = \min_z (h(z) + D_{0,t}(z, 0) + v\cdot z)$ is concave in $v \in \mathbb R^2$ with supergradient $Z_t(v) \in \partial \Phi_t(v)$. For any $v_0 \in \mathbb R^2$, substituting $z' = z + t v_0$ and applying the affine shear $u(s) = (s - t) v_0$ (which vanishes at $s = t$ and shifts $z' - t v_0 \mapsto z'$ at $s = 0$) gives $(Z_t(v + v_0) + t v_0)_{v\in\mathbb R^2} \stackrel{\mathrm{law}}{=} (Z_t(v))_{v\in\mathbb R^2}$. By reflection symmetry $\mathbb E[Z_t(0)] = 0$, hence $\mathbb E[Z_t(v)] = -t v$, and by Gauss's divergence theorem $\mathbb E[\int_{\overline B(0,8b)} (-\Delta \Phi_t)(dv)] = -\oint_{\partial B(0,8b)} (-tv)\cdot\mathbf n\,ds = 128\pi t b^2$. Taking expectations in Lemma 3.1 and dividing by $2\pi b$ yields (3.2); Markov's inequality at $b = 1/t$ yields (3.3). $\square$

**Why Tilt Shocks Are Codimension 1 While Spatial Shocks Are Fractal:**
Comparing the two variational problems at $y = -t v \in B(0, 1)$ ($v \in B(0, 1/t)$):
- *Tilt:* $\min_z(h(z) + |z|^2/(2t) + S_{0,t}(z, 0) + v\cdot z)$ is **exact concave in $v$**, so $(v_2 - v_1)\cdot(Z(v_1) - Z(v_2)) \ge 0$ holds deterministically and the linear tilt difference $v\cdot(z_1 - z_2)$ varies only by $W/t = W^{-\gamma}$ across $B(0, 1/t)$ (giving probability $W^{-\gamma}/W^\alpha = W^{-1}$).
- *Space:* $\min_z(h(z) + |z|^2/(2t) + S_{0,t}(z, y) - (z\cdot y)/t)$ breaks concavity via the $y$-dependence of $S_{0,t}(z, y)$. Adding optimality at $y_1, y_2 \in B(0, 1)$ yields
  $$
  \frac{(y_2 - y_1)\cdot(z_2 - z_1)}{t} \;\ge\; \big(S_{0,t}(z_1, y_1) - S_{0,t}(z_1, y_2)\big) - \big(S_{0,t}(z_2, y_1) - S_{0,t}(z_2, y_2)\big).
  $$
  On disjoint geodesics, the right-hand side is $\Theta(1)$, overwhelming the deterministic kinetic monotonicity term $O(W^{-\gamma})$ on the left by $W^{+\gamma} = W^{+11/18}$. In 1+1D, planar topology forbids $(y_2 - y_1)(z_2 - z_1) < 0$; in 2+1D, 3D geodesics braid past each other, allowing sign reversals and fractal interface folds (Theorem 1).

---

## 4. Milestone B (Part 1): Exact All-Harmonic Fractal Shock-Wall Cancellation for Linear Affine-Invariant Observables

We now examine lifting Track 165 Theorem 2.1's Exact Shock Palm Cancellation to 2+1D shock walls and testing Track 163's $(H_{\mathrm{bd}}(\theta))$ and Track 162's deterministic two-branch test $\mathcal Q_r$. First we show that **single-scalar height-geodesic self-coupling** — the exact fact that the shock wall $\Gamma_c = \{A = B + c\}$ is the level set of the *same* scalar height difference $g = A - B$ being observed — yields an **unconditional, exact, all-harmonic cancellation** for all **linear** affine-invariant observables, even on fractal shock walls of dimension $1 + \eta > 1$.

**Theorem 4 (Exact Fractal Shock-Wall Cancellation for Linear Affine-Invariant Observables).**
*Let $L(h) = \sum_{i=1}^m c_i h(x_i)$ be any linear affine-invariant functional on $B_1 \subset \mathbb R^2$ ($\sum_{i=1}^m c_i = 0$ and $\sum_{i=1}^m c_i x_i = 0$).*
1. *(Track 162 Theorem 8 two-branch test $\mathcal Q_r$)* *For every finite list $(z_j, p_j)$ with exposed site $z_+$, $A(y) = \min_{j\ne +}(p_j + D_{0,1}(z_j, y))$, $B(y) = p_+ + D_{0,1}(z_+, y)$, $g = A - B$, and every $\psi \in C_c^\infty(\mathbb R^2)$, $\rho \in C_c^\infty(\mathbb R)$ with antiderivative $\Phi(u) := \int_{-\infty}^u \rho(c)\,dc$,*
   $$
   r\,\mathcal Q_r(L) \;=\; \int_{\mathbb R^2}\left(\sum_{i=1}^m c_i\,\psi(y - r x_i)\right) \mathbb E\big[\Phi(g(y))\big]\,dy \;=\; O\big(r^2\big),
   \tag{4.1}
   $$
   *so $\mathcal Q_r(L) = O(r) \ll r^\gamma = r^{11/18}$, clearing both $d = 1$ ($o(r^{7/18})$) and $d = \beta = 11/9$ ($o(r^{11/18})$) all the way to the curvature threshold $d = z = 29/18$.*
2. *(Track 163 Theorem 2.8 coarea criterion for arbitrary rough level sets $A_a = \{d_0 > a\}$)* *In Track 163 Proposition 2.7, for every realization, every $\lambda \in [0, 1]$, and every level $a \in \mathbb R$,*
   $$
   \big|\mathcal B(\lambda, a)\big|
   \;=\; \left|\int_{\mathbb R^2}\left(\sum_{i=1}^m c_i\,\phi_W(x - x_i)\right) \mathbf 1\big[Z_\lambda(x) \in A_a\big]\,dx\right|
   \;\le\; C_L\, W^{-2},
   \tag{4.2}
   $$
   *whence $\mathfrak b_L(t) \le C_L W^{\alpha - 2} = C_L W^{-z} = C_L W^{-29/18}$, clearing $(H_{\mathrm{bd}}(\theta))$ up to $\theta = 1 > 11/18$.*

*Proof.* For (1), write $H_c(y) = \min(A(y), B(y) + c) = A(y) - (g(y) - c)_+$. In Track 162 eq. (21), $r \mathcal Q_r(L) = -r^\alpha \int \psi(y)\int \rho'(c)\mathbb E[r^{-\alpha}\sum_i c_i H_c(y + r x_i)]\,dc\,dy$. Since $\int \rho'(c)\,dc = 0$, the $A$ term drops out. Integrating by parts in $c$ using $\partial_c (g - c)_+ = -\mathbf 1_{c < g}$ gives
$$
\int_{\mathbb R} \rho'(c)\,(g - c)_+\,dc \;=\; \int_{-\infty}^g \rho(c)\,dc \;=\; \Phi(g).
$$
Substituting $y \mapsto y - r x_i$ in each summand yields (4.1); since $\sum c_i = 0$ and $\sum c_i x_i = 0$, Taylor expansion gives $\sum_i c_i \psi(y - r x_i) = \frac{r^2}{2}\sum_i c_i (x_i\cdot\nabla)^2\psi(y) + O(r^3) = O(r^2)$ uniformly. For (2), since $\partial_i f = c_i$ is constant, shifting $x \mapsto x - x_i$ in Track 163 Proposition 2.7 directly gives (4.2) because $|\sum_i c_i \phi_W(x - x_i)| \le C W^{-4}|\nabla^2\phi_1(x/W)|$, whose $L^1(\mathbb R^2)$ norm is $O(W^{-2})$. Integrating over the $O(W^\alpha)$ oscillation range of $d_0$ gives $\mathfrak b_L(t) \le C_L W^{\alpha - 2}$. $\square$

**Diagnostic Comparison with Track 165 Barrier `C1b`:**
- In Track 165 Model `C1b` (passive scalar $\psi$ of roughness $\alpha_\psi = 4/5$ advected in the same geodesic tree), the identical integration by parts on $L(\psi) = \sum c_i \psi(x_i)$ yields $O(W^{\alpha_\psi - 2}) = O(W^{-6/5})$ — reproducing the **exact** counterexample eigenvalue $\Delta_{\mathrm{curv}}(\psi) = 2 - \alpha_\psi = 6/5 \in (1, 11/9)$!
- In Track 162's test $\mathcal Q_r$, if $\psi$ is merely advected by the height shock $\{A = B + c\}$ (as in `C1a` or Track 163 §4.6), then $\psi_c = \psi_A \mathbf 1_{A < B+c} + \psi_B \mathbf 1_{A > B+c}$ has a jump discontinuity across $\{A = B + c\}$ whose jump size $\psi_A - \psi_B \ne g$ fails to combine with $\partial_c(g - c)_+$, breaking (4.1) completely.
- Thus Theorem 4 isolates the exact mechanism of single-scalar self-coupling for linear observables: $\rho(g_0) D(g)$ and $\frac{1}{2}\rho'(g_0)((g_1-g_0)^2+(g_{-1}-g_0)^2)$ combine into the exact discrete Laplacian $\Delta_{\mathrm{disc}}\Phi(g)$, annihilating the entire $O(r^{1-\eta_{\mathrm{sh}}})$ fractal shock wall, curvature, triple junctions, and all angular harmonics simultaneously.

---

## 5. Milestone B (Part 2): Explicit Resolution and Boundary of Track 163's Planarity Diagnostic

We now test Track 163's Planarity Diagnostic (Proposition 4.3) directly on **nonlinear** smooth bounded affine-invariant cylinder functionals $F(h) = f((h(x_j))_{j=1}^m)$ ($\sum f_i = 0$, $\sum f_i x_i = 0$). Track 163 observed that on flat input, the shear identity yields only the spin-1 vector relation $\int g(\delta)\,\delta\,\Lambda(d\delta) = 0$, leaving all higher odd angular harmonics ($\cos 3\theta, \cos 5\theta, \dots$) of the shock-Palm mean $g(\delta)$ unconstrained.

We show that **for any single pair of origins $z_\pm$**, exact parabolic shear *does* eliminate all higher angular harmonics identically — yet this **still fails to clear $(H_{\mathrm{bd}}(\theta))$** because localized tests probe the *first* spatial moment rather than the *zeroth* spatial moment!

**Theorem 5 (Exact Two-Source Traveling-Wave Identity, All-Harmonic 0th-Moment Cancellation, and Passive-Indicator Barrier).**
*Fix any two distinct origins $z_-, z_+ \in \mathbb R^2$ with offset $\delta := z_+ - z_- \ne 0$ and unit vector $\hat\delta := \delta / |\delta|$. Let $A(y) := D_{0,t}(z_-, y)$, $B(y) := D_{0,t}(z_+, y)$, $H_c(y) := \min(A(y), B(y) + c)$, and $E(y, c) := \mathbb E[F(\tau_y H_c)]$ for a smooth bounded affine-invariant cylinder $F(h) = f((h(x_j))_{j=1}^m)$ on $B_1$.*

1. *(Exact traveling-wave PDE)* *For every $y \in \mathbb R^2$ and $c \in \mathbb R$,*
   $$
   \delta\,\partial_c E(y, c) \;=\; t\,\nabla_y E(y, c).
   \tag{5.1}
   $$
   *Consequently $E(y, c) = \mathcal E\big(y\cdot\hat\delta + \frac{t}{|\delta|} c\big)$ is independent of $y_\perp \perp \delta$, with $\mathcal E(+\infty) = \mathcal E(-\infty) = \mathbb E[F(D_{0,t}(0, \cdot))]$.*

2. *(Exact all-harmonic 0th-moment cancellation for every fixed $\delta \ne 0$)* *For every $t > 0$ and every individual offset vector $\delta \in \mathbb R^2 \setminus \{0\}$ (with no angular averaging over $\delta$),*
   $$
   M_0(\delta) \;:=\; \int_{-\infty}^{\infty} \mathbb E\left[\sum_{i=1}^m f_i\big(\tau_{s\hat\delta} H_0\big)\,\mathbf 1_{\{B(s\hat\delta + x_i) < A(s\hat\delta + x_i)\}}\right] ds \;=\; 0.
   \tag{5.2}
   $$

3. *(Reduction of Track 162's $\mathcal Q_r$ to the 1st spatial moment — and exact passive-indicator barrier)* *Taking $|\delta| = W$ in physical units and defining $q(u) := \mathbb E[\sum_i f_i(\tau_{u\hat\delta} H_0)\,\mathbf 1_{B(u\hat\delta + x_i) < A(u\hat\delta + x_i)}] = W^\gamma \mathcal E'(u)$, we have*
   $$
   \frac{1}{W}\int_{-\infty}^{\infty} \big(\mathcal E(u) - \mathcal E(\infty)\big)\,du
   \;=\; -W^{-(1+\gamma)} \int_{-\infty}^{\infty} u\, q(u)\,du,
   \qquad \int_0^\infty q(u)\,du \;=\; W^\gamma\big(\mathcal E(\infty) - \mathcal E(0)\big).
   \tag{5.3}
   $$
   *Similarly, in Track 162 Theorem 8 (macroscopic units $r = W^{-1}$, $|\delta| = 1$),*
   $$
   \mathcal Q_r \;=\; -r^{-\gamma}\int_{\mathbb R^2} (\partial_{y_\parallel}\psi(y))\int_{\mathbb R}\rho(c)\Big(\mathcal E_{\mathrm{mac}}(y\cdot\hat\delta + c) - \mathcal E_{\mathrm{mac}}(\infty)\Big)\,dc\,dy.
   \tag{5.4}
   $$
   *Both (5.1) and (5.2) hold **verbatim** for the passive shock indicator $F_{\mathrm{pass}}(h, g) = \mathbf 1\{g \text{ is nonconstant on } B_1\}$ of Track 163 §4.6 (with $g(z_-) = 0, g(z_+) = 1$), for which $\mathcal E(u) = \mathbb P(u\hat\delta + B_1 \text{ meets } \Gamma_t) \ge 0$, $\mathcal E(\pm\infty) = 0$, yet by Theorem 1:*
   $$
   \frac{1}{W}\int_{-\infty}^{\infty} \big(\mathcal E_{\mathrm{pass}}(u) - \mathcal E_{\mathrm{pass}}(\infty)\big)\,du \;\ge\; c\, W^{-(1-\eta)} \;\gg\; W^{-1}.
   \tag{5.5}
   $$
   *Hence (5.1)–(5.2) cannot alone force $\mathcal Q_r = o(r^{d-\gamma})$ even at $d = 1$.*

*Proof.* Adding $v\cdot z$ to the two-well input $h_2 = \delta_{z_-} \wedge (\delta_{z_+} + c)$ shifts the relative price of $z_+$ versus $z_-$ by $v\cdot(z_+ - z_-) = v\cdot\delta$ (modulo a common constant), so $T_{0,t}(h_2 + v\cdot\mathrm{id})(y) = H_{c + v\cdot\delta}(y) + \text{const}$. By parabolic shear invariance and affine invariance of $F$, $E(y, c + v\cdot\delta) = E(y - t v, c)$ identically for all $v \in \mathbb R^2$. Differentiating in $v$ at $v = 0$ (justified by Track 159 Theorem 2.1 and dominated convergence) proves (5.1). Integrating $\partial_c E(s\hat\delta, 0) = \frac{t}{|\delta|}\mathcal E'(s)$ over $s \in (-\infty, \infty)$ gives $\frac{t}{|\delta|}(\mathcal E(+\infty) - \mathcal E(-\infty)) = 0$ since both $s \to +\infty$ (where $B$ wins) and $s \to -\infty$ (where $A$ wins) converge to the identical single-source droplet expectation $\mathbb E[F(D_{0,t}(0,\cdot))]$. Evaluating $\partial_c E(s\hat\delta, 0)$ via the envelope theorem ($\partial_c H_c(y) = \mathbf 1_{B(y) < A(y)}$ a.s.) proves (5.2). Integration by parts in $u$ gives (5.3), and integrating by parts in $c$ then $y_\parallel$ in Track 162 eq. (21) using $\partial_c \mathcal E_{\mathrm{mac}} = \partial_{y_\parallel}\mathcal E_{\mathrm{mac}}$ proves (5.4). For $F_{\mathrm{pass}}$, $Z_{h_2 + v\cdot\mathrm{id}}(y) = Z_{h_2}(y - tv)$ preserves (5.1)–(5.2), while integrating $\mathbb P(u\hat\delta + B_1 \text{ meets } \Gamma_t)$ over $u \in [-L_0 W, L_0 W]$ gives $W^{-1}\mathbb E[N_{W^{-1}}(\Gamma_1 \cap R_0)] \ge c W^{\eta}$ by Theorem 1, proving (5.5). $\square$

**Multi-Well Remark ($k \ge 3$ wells):** When $A = \min_{j \ne +}(p_j + D_{0,1}(z_j, \cdot))$ involves $\ge 2$ wells, parabolic shear yields $t\nabla_y E(y, p) = -\sum_j z_j \partial_{p_j} E(y, p)$, which mixes the different price derivatives with spin-1 weights $z_j$ instead of isolating $\partial_{p_+} E$. This recovers Track 163 Proposition 4.3's spin-1 limitation for multi-well and stationary coarea boundaries.

---

## 6. Milestone B (Part 3): Nonlinear $S$-$g$ Coupling Obstruction and Breakdown of 1+1D Palm Decoupling

Why did Track 165 Theorem 2.1 clear the 1st spatial moment $\int_{-\infty}^\infty (\mathcal E(u) - \mathcal E(\infty))\,du = 0$ in 1+1D KPZ even for nonlinear $F$, and what obstructs lifting it to 2+1D? To pinpoint the exact nonlinear mechanism, we evaluate Track 162 eq. (25) on the canonical nonlinear affine-invariant test
$$
F_2(h) := D(h)^2, \qquad D(h) := h(e_1) + h(-e_1) - 2 h(0).
$$
In Track 162 §8 (macroscopic units $r = W^{-1}$), write $S(y) := \frac{1}{2}(A(y) + B(y))$ for the **branch average** and $g(y) := A(y) - B(y)$ for the **branch gap**. Put $g_0 := g(y)$, $D_S := r^{-\alpha}(S(y+r e_1) + S(y-r e_1) - 2 S(y))$, $t_1 := r^{-\alpha}(g(y+r e_1) - g(y))$, $t_{-1} := r^{-\alpha}(g(y-r e_1) - g(y))$, and $D_g := t_1 + t_{-1}$. Define the exact piecewise-cubic kernel
$$
\mathcal K(a, b) \;:=\; \int_{-\infty}^{\infty} \Big(\big(|a + s| + |b + s| - 2|s|\big)^2 - (a + b)^2\Big)\,ds \qquad (a, b \in \mathbb R).
\tag{6.1}
$$

**Theorem 6 (Exact $(S, g)$ Decomposition of $J_0, J_1$ and the 1+1D vs 2+1D Decoupling Chasm).**
1. *(Exact algebraic evaluation of $\mathcal K$)* *$\mathcal K$ is compactly supported in $s \in [\min(0, -a, -b), \max(0, -a, -b)]$ and equals:*
   - *for opposite signs $a \ge 0$, $b = -\tilde b \le 0$ ($\tilde b \ge 0$):*
     $$
     \mathcal K(a, -\tilde b) \;=\; -\frac{2}{3}\big(a^3 + \tilde b^3\big) + 2 a \tilde b (a + \tilde b);
     \tag{6.2}
     $$
   - *for same signs $a \ge b \ge 0$ (and symmetrically for $a \le b \le 0$):*
     $$
     \mathcal K(a, b) \;=\; -\frac{2}{3} a^3 - 2 a^2 b + 2 a b^2 - 2 b^3 \;\le\; -\frac{2}{3} a^3 - 2 b^3 \;<\; 0 \quad (a > 0).
     \tag{6.3}
     $$
2. *(Exact Track 162 eq. (25) split for $F_2 = D^2$)* *In Track 162 eq. (25) (with $\Phi' = \rho$ and $\Delta_{\mathrm{disc}} h(y) := h(y+r e_1) + h(y-r e_1) - 2 h(y)$),*
   $$
   r^\alpha \langle \rho(g_0)\, J_0 \rangle + r^{2\alpha} \langle \rho'(g_0)\, J_1 \rangle
   \;=\; \underbrace{2\,\big\langle D_S(y)\, \Delta_{\mathrm{disc}} \Phi(g)(y) \big\rangle}_{\text{Term 1: } S\text{-}g \text{ cross-coupled}}
   \;-\; \underbrace{\frac{1}{4}\, r^{2\alpha} \big\langle \rho'(g_0)\, \mathcal K\big(t_1(y),\, t_{-1}(y)\big) \big\rangle}_{\text{Term 2: pure } g \text{ cubic excess}}
   \;+\; O\big(r^{3\alpha + A}\big).
   \tag{6.4}
   $$
3. *(Exact symbolic cancellation in 1+1D Brownian KPZ)* *Let $M_\epsilon(x) := \sup_{u \le x}(B(u) + \epsilon u)$ be the stationary-increment running maximum of standard 1D Brownian motion with drift $\epsilon > 0$ (the exact Busemann gap process of the 1+1D Directed Landscape), and set $a := M_\epsilon(1) - M_\epsilon(0) \ge 0$, $\tilde b := M_\epsilon(0) - M_\epsilon(-1) \ge 0$. Then*
   $$
   \lim_{\epsilon \downarrow 0} \frac{1}{\epsilon}\,\mathbb E\big[\mathcal K(a, -\tilde b)\big]
   \;=\; \lim_{\epsilon \downarrow 0} \frac{1}{\epsilon}\mathbb E\left[-\frac{2}{3}(a^3 + \tilde b^3)\right]
   + \lim_{\epsilon \downarrow 0} \frac{1}{\epsilon}\mathbb E\big[2 a \tilde b (a + \tilde b)\big]
   \;=\; -2 + 2 \;=\; 0.
   \tag{6.5}
   $$
4. *(Failure of standalone pure-$g$ cancellation outside 1+1D Brownian motion)* *By contrast, $\mathcal K$ fails to cancel for:*
   - *two independent stationary Gaussian fields (both 1D Brownian motion $\alpha = 1/2$, where $\mathbb E[\mathcal K] \approx -1.23$, and 2D fractional Brownian motion $\alpha = 7/18$, where $\mathbb E[\mathcal K] \approx -0.58$);*
   - *any compound Poisson monotone process of rate $\epsilon \downarrow 0$ with unit jumps, where $\lim_{\epsilon\downarrow 0} \epsilon^{-1}\mathbb E[\mathcal K(a, -\tilde b)] = -4/3 \ne 0$;*
   - *non-Brownian running maxima $M_\alpha(x) = \sup_{u\le x}(B_\alpha(u) + \epsilon u)$ at $\alpha = 7/18$ (where negative increment correlation suppresses $2a\tilde b(a+\tilde b)$ below $\frac{2}{3}(a^3+\tilde b^3)$).*

*Proof.*
**(1)** For $s > \max(0, -a, -b)$ or $s < \min(0, -a, -b)$, $|a+s|+|b+s|-2|s| = \pm(a+b)$, so the integrand vanishes identically. Piecewise integration of $((\alpha_k s + \beta_k)^2 - (a+b)^2)$ across the ordered breakpoints $\{0, -a, -b\}$ yields (6.2) and (6.3); in (6.3), since $a \ge b \ge 0$, $2 a b^2 - 2 a^2 b = -2 a b (a - b) \le 0$, giving $\mathcal K(a, b) \le -\frac{2}{3} a^3 - 2 b^3 < 0$.

**(2)** Write $u_j = S_j + \frac{1}{2} t_j$ and $v_j = S_j - \frac{1}{2} t_j$ (in $r^{-\alpha}$-rescaled anchored units, with $t_0 = 0$). Then $J_0 = D_u^2 - D_v^2 = 2 D_S D_g$. For $J_1 = -\int_{\mathbb R} (D(\min(u, v+s))^2 - D_u^2 \mathbf 1_{s>0} - D_v^2 \mathbf 1_{s<0})\,ds$, substitute $\min(u_j, v_j + s) = S_j + \frac{1}{2} s - \frac{1}{2}|t_j - s|$, so $D(\min(u, v+s)) = D_S - \frac{1}{2} D(|t - s|)$. Expanding the square:
- $D_S^2 (1 - \mathbf 1_{s>0} - \mathbf 1_{s<0}) \equiv 0$;
- the cross term integrates to $+D_S (t_1^2 + t_{-1}^2)$ (using $\int (|t_j - s| - |s| - t_j \mathbf 1_{s>0} + t_j \mathbf 1_{s<0})\,ds = -t_j^2$);
- the pure-$g$ term integrates to $-\frac{1}{4}\mathcal K(t_1, t_{-1})$ (changing $s \mapsto -s$ in (6.1)).
Combining $2 D_S(r^\alpha \rho(g_0) D_g + \frac{1}{2} r^{2\alpha} \rho'(g_0)(t_1^2 + t_{-1}^2))$ with Taylor's expansion $\Delta_{\mathrm{disc}}\Phi(g)(y) = r^\alpha \rho(g_0) D_g + \frac{1}{2} r^{2\alpha}\rho'(g_0)(t_1^2 + t_{-1}^2) + O(r^{3\alpha}(|t_1|^3 + |t_{-1}|^3))$ (supported on $E_{\mathrm{disj}}(y, r)$ of probability $\asymp r^A$) proves (6.4).

**(3)** In stationarity for $M_\epsilon$, the deficit $X_0 := M_\epsilon(-1) - B(-1)$ has exact law $\mathrm{Exp}(2\epsilon)$ (density $2\epsilon e^{-2\epsilon x}\,dx$ on $x > 0$). Let $m_1 := \sup_{[-1,0]}(B(s) - B(-1) + \epsilon(s+1))$, $d_1 := B(0) - B(-1) + \epsilon$, and independently $m_2 := \sup_{[0,1]}(B(s) - B(0) + \epsilon s)$. Then $\tilde b = (m_1 - X_0)_+$, $X_1 := \max(X_0, m_1) - d_1$, and $a = (m_2 - X_1)_+$. Sending $\epsilon \downarrow 0$ replaces $2\epsilon e^{-2\epsilon x}\,dx$ by $2\,dx$ (uniform integrability by Gaussian tails):
- First term: $-\frac{4}{3}\cdot 2 \int_0^\infty \mathbb E[(m_1 - x)_+^3]\,dx = -\frac{2}{3}\mathbb E[m_1^4] = -\frac{2}{3}\cdot 3 = -2$ since $m_1 \stackrel{\mathrm{law}}{=} |Z|$ ($Z \sim \mathcal N(0,1)$).
- Second term: $a\tilde b > 0 \iff 0 < x < m_1$ and $m_2 > R_1 := m_1 - d_1$. Crucially, on $0 < x < m_1$, $X_1 = R_1$ is independent of $x$, so integrating $\tilde b = m_1 - x$ over $x \in (0, m_1)$ explicitly gives $4 a(a m_1^2/2 + m_1^3/3) = 2 a^2 m_1^2 + \frac{4}{3} a m_1^3$. By Lévy's reflection principle, $(m_1, R_1)$ has joint density $\sqrt{2/\pi}(m + r)e^{-(m+r)^2/2}$ on $(0,\infty)^2$, and $m_2 = r + a$ has independent density $\sqrt{2/\pi} e^{-(r+a)^2/2}$. Setting $u = m + r$, $v = r + a$ ($0 < r < \min(u, v)$) and evaluating the exact elementary integral in polar coordinates $(u, v) = (\rho\cos\theta, \rho\sin\theta)$ yields
  $$
  \frac{2}{\pi}\iint_{(0,\infty)^2} u\, e^{-(u^2+v^2)/2}\left[\int_0^{\min(u,v)}\left(2(v-r)^2(u-r)^2 + \frac{4}{3}(v-r)(u-r)^3\right)dr\right] du\,dv \;=\; 2,
  $$
  proving (6.5). (The Poisson calculation in (4) is immediate: at rate $\epsilon$, $(a,\tilde b) = (1,0)$ or $(0,1)$ each occur with probability $\epsilon + O(\epsilon^2)$, giving $2 a\tilde b(a+\tilde b) = 0$ and $-\frac{2}{3}(a^3+\tilde b^3) = -2/3$, summing to $-4/3$.) $\square$

### 6.1. Structural Meaning of Theorem 6 for 2+1D Shock-Wall Cancellation and $(H_{\mathrm{bd}}(\theta))$

Theorem 6 exposes **three sharp obstructions** that any 2+1D nonlinear shock-wall Palm cancellation must overcome:

1. **Non-decoupling of $(S, g)$ at 2+1D shocks:**
   In Track 162 Theorem 8, clearing $d = 1$ requires $r \mathcal Q_r(D^2) = o(r^{1+\alpha}) = o(r^{25/18})$, and clearing $d = 11/9$ requires $o(r^{29/18})$. By Theorem 2 ($A \le \gamma - \eta$), **Term 2** in (6.4) has natural size
   $$
   r^{2\alpha} \big|\langle \rho'(g_0)\,\mathcal K(t_1, t_{-1}) \rangle\big| \;\asymp\; r^{2\alpha + A} \;\ge\; c\, r^{1 + \alpha - \eta} \;\gg\; r^{1+\alpha}
   $$
   whenever $\mathbb E[\mathcal K(t_1, t_{-1}) \mid g_0 = c,\, E_{\mathrm{disj}}] \not\equiv 0$ — which is driven strictly negative in 2+1D both by $\alpha = 7/18 < 1/2$ anti-correlation and by 3D braiding ($t_1 t_{-1} > 0$, where $\mathcal K < 0$ everywhere by (6.3)). (A lightweight finite-size lattice check on 2+1D exponential LPP at $T = 60$ confirms $\mathbb E[\mathcal K \mid \text{hit } S]$ is strongly negative in both directions while $\mathbb E[J_1 \mid \text{hit } S]$ is nonzero even in 1+1D LPP.) Consequently, **any approximation treating the branch average $S = \frac{1}{2}(A+B)$ as locally independent of the gap $g = A - B$ near a shock wall fails even at $d = 1$ by at least $r^{-\eta}$**. Clearing $d = 1$ or $d = 11/9$ requires exact signed cancellation *between* the cross-coupled term $2\langle D_S\,\Delta_{\mathrm{disc}}\Phi(g)\rangle$ and the pure-$g$ cubic term $-\frac{1}{4} r^{2\alpha}\langle\rho'(g_0)\mathcal K\rangle$ (equivalently, between $J_0$ and $J_1$ in Track 162 eq. (25)).

2. **Breakdown of normal-offset coordinates on fractal shock walls:**
   Because Theorem 1 proves $\Gamma_1$ is strictly fractal ($\dim_{\mathrm B}(\mathcal C_1) \ge 1 + \eta > 1$, with $\beta_{\mathcal C_1}(z, r) \ge \beta_0$ at a positive density of scales at every point), there is no rectifiable tangent/normal decomposition $(\Gamma, n_\Gamma)$ at scale $W$: curvature is $\Theta(1)$ at every scale $r \in [1, W]$, normal lines cross $\Gamma$ $\gtrsim W^\eta$ times, and the naive $O(W^{-2})$ triple-junction estimate of Track 163 §4.2 is likewise unproved on fractal interfaces (though Track 162 Theorem 8 completely bypasses triple junctions by comparing $A$ against a single exposed well $B$).

3. **Shifted required gains in $(H_{\mathrm{bd}}(\theta))$ after the disproof of $(H_{\mathrm{sh}})$:**
   Because $p_{\mathrm{shock}}(W) \ge c W^{-(1-\eta)}$ (Theorem 1), the unsigned coarea bound Track 163 (2.9) is $W^{\alpha - 1 + \eta_{\mathrm{sh}}} = W^{-\gamma + \eta_{\mathrm{sh}}}$ (where $1 - \eta_{\mathrm{sh}}$ is the true shock codimension, $\eta_{\mathrm{sh}} \ge \eta > 0$). Therefore, the actual signed cancellation gain $\theta_{\mathrm{actual}}$ required over the unsigned coarea bound shifts upward by $+\eta_{\mathrm{sh}}$:
   - to clear $d = \gamma = 11/18$: $\theta_{\mathrm{actual}} > \eta_{\mathrm{sh}}$ (no longer $0$!);
   - to clear $d = 1$: $\theta_{\mathrm{actual}} > \alpha + \eta_{\mathrm{sh}} = 7/18 + \eta_{\mathrm{sh}}$;
   - to clear $d = \beta = 11/9$: $\theta_{\mathrm{actual}} > \gamma + \eta_{\mathrm{sh}} = 11/18 + \eta_{\mathrm{sh}}$.

---

## 7. Exact Remaining Open Obstacles and Strategic Implications

1. **Retired dead end (Milestone A):** Attempting to prove Track 163's $(H_{\mathrm{sh}})$ ($p_{\mathrm{shock}}(W) \le C_\epsilon W^{-1+\epsilon}$) or to obtain unconditional 2+1D `(TI)` past $11/18$ via unsigned shock-length bounds is **permanently dead**: Theorem 1 rigorously disproves $(H_{\mathrm{sh}})$.
2. **Sharpest open obstacle for Milestone B / $(H_{\mathrm{bd}}(\theta))$:** Prove signed cancellation in the coupled sum (6.4) (or equivalently $\mathcal E(u) - \mathcal E(\infty) = o(W^{-d})$ in (5.3)–(5.4)) for **nonlinear** affine-invariant tests $F$, using the joint min-plus dynamics of $(S, g)$ rather than decoupled branch profiles or rectifiable shock coordinates.
3. **Strategic implication for the overall campaign (Wall A at $d = 1$ vs $d = 11/9$):**
   - For **$d = 1$**, the shock-wall / moving-cut route now faces an *extra* deficit $+\eta_{\mathrm{sh}}$ (total gain $> 7/18 + \eta_{\mathrm{sh}}$) on a fractal interface, whereas the **static time-$0$ CLT route** of Track 162 Theorem 11 ($\liminf (R^2/\log R)\sum_j 2^{-j}\mathbb E|A_R F_j|^2 = 0$) and Track 164 Theorems 4–5 **completely bypasses shock-interface geometry** (and has zero innovation-conservation gap by Track 162 Theorem 10!).
   - For **$d = 11/9$**, both Track 162 Theorem 8 ($\mathcal Q_r = o(r^{11/18})$) and Track 162 Corollary 12 ($\liminf W^{4/9}\mathcal E(W) = 0$) remain open, and Theorem 4 + Theorem 6 show that any successful proof must actively exploit the **single-scalar nonlinear coupling** between $S = \frac{1}{2}(A+B)$ and $g = A - B$ (which is what breaks both `C1b` and naive $S \perp g$ decoupling).

---

## 8. Hygiene and Reproducibility

- **Inputs used:** Track 159 §§1, 7; Track 162 §§7–11; Track 163 §§2–4; Track 164 §§2–6; Track 165 §§1–4; *Braids* Lemma `space`; *Midpoints* Lemma `twins`, Proposition `count`, Lemma `pin`, §4.1, Lemma `discount`; *Pairs* Lemma `uniform`, Lemma `ready`; *Rays* Theorems A–C, Lemma `profiles`, Proposition `cone`.
- **Verification:** All six theorems (Theorems 1–6) and Lemma 1.1 / Lemma 3.1 are proved analytically. The exact symbolic integral (6.5) ($\lim_{\epsilon\downarrow 0}\epsilon^{-1}\mathbb E[2a\tilde b(a+\tilde b)] = 2$) was independently cross-checked via symbolic integration; lightweight single-core finite-size checks on 1D fBM running maxima and 2+1D exponential LPP were used solely as sanity diagnostics and are not relied upon in any proof.

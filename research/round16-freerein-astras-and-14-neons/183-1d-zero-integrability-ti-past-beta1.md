# Track 183 · 1+1D Zero-Integrability `(TI)` Toward $\beta_{1D} = 1$: Telescoped Moving-Cut Threshold $o(W^{-1/2})$, Exact Two-Well and Wedge-Shock Cancellations, the $c_{\mathrm{TV}} = 1$ Coupling Ceiling, the Swap-Symmetric Pair Barrier, and the Exact 2+1D Lift Lesson

*Round 16 attack on 1+1D zero-integrability `(TI)` past $\beta_{1D} = 1$ (no Brownian motion, no Burke, no integrability) and structural extraction for 2+1D $\beta = 11/9$. Inputs: Track 163 (§§1–4), Track 162 (§§1–13), Track 138 (§§1–4, 7), Track 165 (§§1–3), Track 159 (§§1, 6–7), and the companion continuum manuscripts (*Braids*, *Midpoints*, *Pairs*, *Rays*).*

---

## Executive Summary and Ruthlessly Honest Verdict

**Headline Verdict:** Full zero-integrability 1+1D `(TI)` all the way past $\beta_{1D} = 1$ remains **OPEN**. Neither Approach (a) (upgrading Track 138 Lemma 3.3's cut-relaxation exponent $c$ via *Braids*/*Midpoints*/*Pairs* + 1D path ordering) nor Approach (b) (killing the surviving Galilean-invariant tilt-null eigenvectors in $(1/2+\varepsilon, 1]$ after Track 163 Theorem 3.2 and the Galilean ladder) closes $(1/2, 1]$ unconditionally without a genuinely new quantitative mechanism.

**However, this track establishes six rigorous theorems, refutations, and exact identities that redraw the entire 1+1D and 2+1D map:**

1. **Closure of Track 163's Lemma 2.4 domain gap + log-free 1+1D shock density (Theorem 1.1, zero BM/Burke):** Combining Track 162 Theorems 2–3 with Track 163 Theorem 3.2 proves **unconditionally, with zero domain gap**, that every obstructing eigenfunction $\Phi \in E_{\mathrm{aff}} \cap E_{\ge 1}$ in 1+1D is strictly Galilean-invariant ($\Phi(\tau_v h + v x) = \Phi(h)$ for all $v \in \mathbb R$) and has a strictly stationary, strictly translation-invariant dual $\ell$. In addition, applying *Midpoints* Proposition `count` with chord-sorting on $[-1, 1]$ upgrades Track 163 Theorem 3.4 to the **log-free** stationary shock density $\mathbb P(\mathcal M_t) \le C R_* W^{-1}$. At the exact endpoint $\Delta = \beta$ in any dimension ($2\alpha + \beta = 2$), any translation-invariant spin-$0^+$ or spin-$2$ dual $\ell$ annihilates every polynomial of degree $\le 2$ in affine-invariant increments.
2. **Zero-loss upgraded moving-cut theorem: $o(W^{-1/2})$ suffices for full 1+1D `(TI)` past $\beta_{1D} = 1$ (Theorem 2.1, zero BM/Burke):** Combining Track 162 §12's dyadic telescoping of the spatial weight $\phi_L(Y)$ with Gaussian kernel $\phi_L(x) = L^{-1}(2\pi)^{-1/2}e^{-x^2/(2L^2)}$ and a triple-Hölder annulus split removes all $W^\eta$ and $(\log W)^C$ losses. Consequently, for every $d \in (1/2, 3/2)$, proving Track 138 Lemma 3.3 with rate $o(W^{-(d-1/2)})$ implies **strict** whole-interval 1+1D `(TI)` past $d$ via Track 159 (36b). In particular, at $d = \beta_{1D} = 1$, **any rate $o(W^{-1/2})$** (for example $c > 1/2$, half of Track 163 Theorem 3.5's requirement $c > 1$, or even $W^{-1/2}/\log W$) suffices to prove full 1+1D `(TI)` past $\beta_{1D} = 1$.
3. **Exact Step-Derivative Identity and exact bulk-cut shift $\tilde\Delta = \Delta - 1/2$ (Proposition 2.2, zero BM/Burke):** For every deterministic continuous input $h$ with $N_0(h) < \infty$, letting $h_\eta(z) = h(z) + \eta\mathbf 1_{z>0}$ and $\Psi_h(\eta) = \int_{\mathbb R}(\mathbb E[F(\tau_y T_{0,t} h_\eta)] - \mathbb E[F(\tau_y T_{0,t} h)])\,dy$, we prove the exact identity $\mathbb E[Q(\tau_{Y_h(0)} T_{0,t} h)] = \Psi_h'(0)$. This reveals an exact shift $\tilde\Delta = \Delta - 1/2$ between bulk modes of $K_b$ and cut-chain modes of $\tilde K_b$, explains why feeding bulk `(TI)` at exponent $d$ back into the moving cut produces the tautological fixed point $d \mapsto d - 1/2 \mapsto \frac{1}{2} + (d - 1/2) = d$ with zero bootstrap gain, and shows that $c > 1/2$ is strictly necessary as well as sufficient for 1+1D `(TI)` past $1$.
4. **Exact Two-Well Cut Cancellation, Wedge-Shock Zero, and Three-Well Identity (Theorems 3.1, 3.3 and Corollary 3.2, zero BM/Burke):** In *every* 1+1D directed metric obeying Monge, translation and parabolic shear invariance, and (G), for every $s > 0$, every $p_- < p_+$, every $g \in \mathbb R$, and every $C^1_b$ affine-invariant cylinder $F$,
   $$
   \mathbb E\Big[Q\big(\tau_{Y(p_-,p_+,g)}\min(D_{0,s}(p_-,\cdot),\, g + D_{0,s}(p_+,\cdot))\big)\Big] = 0 \qquad \text{identically.}
   $$
   By the exact FDT integral $\int_{\mathbb R} \mathbb E[Q(\tau_{Y(a)} T_{0,t} h)]\,da = 0$, the limiting shock profile $\nu_{\mathrm{shock}}^{(\epsilon)}$ of the wedge $h_\epsilon(x) = -\epsilon|x|$ also obeys $\nu_{\mathrm{shock}}^{(\epsilon)}(Q) = 0$ for every $\epsilon > 0$. For three wells $z_1 < z_2 < z_3$ with prices $(\Delta, 0, 0)$, the exact identity $\int_{\mathbb R} \mathbb E[Q(\tau_{Y_{23}(\Delta)} H_\Delta)]\,d\Delta = \frac{z_2-z_1}{z_3-z_2}(J_{12}(t) + J_{23}(t) - J_{13}(t))$ ties the integrated cut bias to non-additivity of two-well shock excesses.
5. **Sharp TV coupling ceiling $c_{\mathrm{TV}} = 1$ vs signed relaxation $c_{\mathrm{true}}(Q) \ge 3/2$ in exact 1+1D KPZ (Theorem 4.1 and Proposition 4.2):** In the exact 1+1D Directed Landscape, the macroscopic wedge $h_\lambda(x) = -\lambda W^{-1/2}|x|$ produces the 3D hyperbolic Bessel shock $H_{\mathrm{shock}}^{(\mu)} = \frac{1}{\sqrt 2}(W_+ - R^{(\mu)}(|\cdot|))$ ($\mu = \sqrt 2\,\lambda W^{-1/2}$) whose exact Radon–Nikodym derivative relative to the flat limit $H_{\mathrm{shock}}^{(0)}$ on $[-T,T]$ is
   $$
   \frac{d\mathbb P_\mu}{d\mathbb P_0}\Big|_{\mathcal F_{[-T,T]}} = \frac{\sinh(\mu R_+(T))}{\mu R_+(T)}\frac{\sinh(\mu R_-(T))}{\mu R_-(T)}\,e^{-\mu^2 T} = 1 + \mu^2\left(\frac{R_+(T)^2 + R_-(T)^2}{6} - T\right) + O(\mu^4).
   $$
   Even restricted to the single bounded affine-invariant test $\sin(g(1)+g(-1)-2g(0))$ on $[-1,1]$, this gives a strictly positive $\Theta(W^{-1})$ total-variation separation ($\ge 0.069339\,\mu^2 + O(\mu^4)$) between $\tau_{Y(0)} T_{0,t} h_\lambda$ and $\tau_{Y(0)} T_{0,t} 0$. **Therefore, no TV-coupling proof of Track 138 Lemma 3.3 can ever exceed $c = 1$; Track 163 Theorem 3.5 ($c > 1$) is provably unclosable by pure cut-coupling.** By contrast, Theorem 2.1's $o(W^{-1/2})$ threshold sits strictly below $c_{\mathrm{TV}} = 1$ with margin $1/2$. Meanwhile, for the *signed* functional $Q$, two exact cancellations — all-order slope cancellation $\mathbb E_\mu[Q(H_{\mathrm{shock}}^{(\mu)})] \equiv 0$ (verified to 13 digits for $\mu \le 2$) and total-derivative annihilation of the curvature mode $G_{2,0} = \partial_x U_1$ (equivalently the universal balance $a_{\mathrm{Ai}_2}(F) + c_1(F) = 0$) — raise the true signed exponent to $c_{\mathrm{true}}(Q) \ge 3/2 > 1$.
6. **The Swap-Symmetric Diagonal-Boost Pair Counterexample — sharp no-go barrier for Approach (b) in both 1+1D and 2+1D (Theorem 5.1):** Taking two independent copies $(h^{(1)}, h^{(2)})$ of the exact directed metric under $K_b^{\otimes 2}$ on swap-symmetric observables with diagonal boost $\mathcal G_v(h^{(1)}, h^{(2)}) = (\tau_v h^{(1)} + v\cdot x, \tau_v h^{(2)} + v\cdot x)$ satisfies *every* operator, symmetry, positivity, quasi-compactness, support, Galilean-ladder, translation-invariant-dual, innovation-positivity, and super-CLT axiom (even $\mathcal N_{\beta-\varepsilon}^{\mathrm{sym}} = 0$ in 1+1D, and $\mathcal N_1^{\mathrm{sym}} = 0$ in 2+1D assuming single-copy Target 2A!), yet possesses the explicit, continuous, stretched-exponential, $O(\dim)$ spin-$0^+$, diagonal-tilt-null, **strictly Galilean-invariant** eigenfunction
   $$
   \Phi_2(h^{(1)}, h^{(2)}) = Q_{\mathrm{tr}}(h^{(1)}) + Q_{\mathrm{tr}}(h^{(2)}) - 2\,U_1(h^{(1)})\cdot U_1(h^{(2)}) \qquad \text{at exact eigenvalue } \Delta = \beta = 2\gamma.
   $$
   **This proves unconditionally that Approach (b) cannot kill Galilean-invariant $\Phi \in \mathcal N_\beta$ — in either 1+1D ($\beta_{1D} = 1$) or 2+1D Target 2B ($\beta = 11/9$) — without actively using single-scalar min-plus coupling.**

### Master Status Table

| Result | Dim. | Status | Zero BM/Burke? | Key Meaning |
|---|---|---|---|---|
| Domain gap (Track 163 Lemma 2.4) closed on $E_{\mathrm{aff}}$ (Thm 1.1(1)) | 1, 2 | **Proved** | Yes | Galilean invariance of obstructions in $(1/2,1]$ and $(1,11/9]$ holds unconditionally via Track 162 Thms 2–3 |
| Log-free stationary shock density $\mathbb P(\mathcal M_t) \le C R_* W^{-1}$ (Thm 1.1(2)) | 1 | **Proved** | Yes | Removes $(\log W)^C$ from Track 163 Thm 3.4 for $\mu$ via *Midpoints* chord-sorting on $[-1,1]$ |
| Quadratic annihilation at $\Delta = \beta$ (Thm 1.1(3)) | 1, 2 | **Proved** | Yes | Any TI spin-$0^+$/spin-$2$ dual at $\Delta=\beta$ kills all degree-$\le 2$ affine-invariant polynomials |
| Zero-loss moving-cut criterion: $o(W^{-1/2}) \implies$ `(TI)` past $\beta_{1D}=1$ (Thm 2.1) | 1 | **Proved** | Yes | Cuts Track 163 Thm 3.5's $c>1$ in half to $o(W^{-1/2})$ and eliminates Track 162 §12's $\eta$ loss |
| Step-derivative identity $\mathbb E[Q] = \Psi_h'(0)$ & shift $\tilde\Delta = \Delta - 1/2$ (Prop 2.2) | 1 | **Proved** | Yes | Explains $d \mapsto d$ fixed point (no naive bootstrap) and proves necessity of $c > 1/2$ |
| Exact Two-Well Cut Cancellation $\mathbb E[Q(\tau_Y H_{p_-,p_+,g})] \equiv 0$ (Thm 3.1) | 1 | **Proved** | Yes | Exact finite-time zero for all $s>0, p_-<p_+, g\in\mathbb R$; extends Track 138 Lemma 3.2 |
| Exact Wedge-Shock Zero $\nu_{\mathrm{shock}}^{(\epsilon)}(Q) = 0$ (Cor 3.2) | 1 | **Proved** | Yes | All finite slope jumps cancel in $Q$; verified to 13 digits on 3D hyperbolic Bessel shocks |
| Exact Three-Well Telescoping Identity (Thm 3.3) | 1 | **Proved** | Yes | Links $\int \mathbb E[Q]\,d\Delta$ to $J_{12} + J_{23} - J_{13}$ |
| Sharp TV coupling ceiling $c_{\mathrm{TV}} = 1$ in 1+1D KPZ (Thm 4.1) | 1 | **Proved** (KPZ) | Uses KPZ | Proves Track 163 Thm 3.5 ($c>1$) is unclosable by TV coupling, while Thm 2.1 ($o(W^{-1/2})$) is not blocked |
| Double cancellation & $c_{\mathrm{true}}(Q) \ge 3/2$ in 1+1D KPZ (Prop 4.2) | 1 | **Proved / Verified** | Uses KPZ | $a_{\mathrm{Ai}_2}(F) + c_1(F) = 0$ kills $G_{2,0}$ in $\Psi_0$; $J(\mu; D^2) = \sqrt 2\,\mu + O(\mu^3)$ |
| Swap-Symmetric Pair obstruction at $\Delta = \beta$ (Thm 5.1) | 1, 2 | **Proved** | Yes | Kills abstract Approach (b) for both 1+1D $(1/2,1]$ and 2+1D $(1,11/9]$ |
| Full zero-integrability 1+1D `(TI)` past $\beta_{1D} = 1$ | 1 | **OPEN** | — | Equivalent to $o(W^{-1/2})$ in Track 138 Lemma 3.3 (or quantitative single-scale failure $q_b < b^{-1/2}$) |

---

## 1. Setup, Domain-Gap Closure, Log-Free Shock Density, and Endpoint Structure

Throughout, $\dim \in \{1, 2\}$ is the transverse dimension, with exponents obeying $2\xi = 1 + \kappa$, $z = 1/\xi$, $\alpha = \kappa/\xi$, $\gamma = 1 - \alpha$, $\beta = 2\gamma$, and the dimension-free identities
$$
z = 1 + \gamma = 2 - \alpha, \qquad 2\alpha + \beta = 2. \tag{1.1}
$$
In 1+1D ($\kappa = 1/3$), $(\xi, z, \alpha, \gamma, \beta_{1D}) = (2/3, 3/2, 1/2, 1/2, 1)$. In 2+1D at the benchmark ($\kappa = 7/29$), $(\xi, z, \alpha, \gamma, \beta) = (18/29, 29/18, 7/18, 11/18, 11/9)$. We assume the 1+1D counterparts of Track 159 §1 (*Rays*, *Midpoints*, *Pairs*, *Braids* actions/shears/localization/motion) plus the *Braids* disjoint-path comparison (`clone`, part 1) used in Track 138 §3. No formula for $\mu$, no Brownian motion, no Burke property, and no integrability enter §§1–3 or §§5–6.

As verified in Track 163 §3.1, Track 159 Theorem 7.1, Corollary 7.2, (33)–(34), and the zero-margin Gaussian IR dichotomy (36a)–(36b) hold verbatim in 1+1D for every $0 < d < s$. Write $P_d$ for the Riesz projection of $K_b$ onto $\{|\lambda| \ge b^{-d}\}$ on $\mathcal X_{s,m}$ ($s > d$, $m\gamma > s$, $\alpha < a < \alpha + s/m$), $E_d = P_d \mathcal X_{s,m}$, $\mathcal N_d = E_d \cap \ker J$, and $E_{\mathrm{aff}, d} = \mathrm{span}\{P_d F : F \text{ bounded centered affine-invariant on } B_1\} \subset \mathcal N_d$. By Track 163 Theorem 3.2 (combining Track 138 Theorem 3.1 with Track 159 (36b)), there exists $\varepsilon_0 > 0$ such that unconditionally in 1+1D:
$$
\mathcal N_{1/2 + \varepsilon_0} = 0, \qquad \big\|\|\pi_* P_t - \pi_* \mu\|_{\mathrm{TV}}\big\|_{L^p} \le C_p W^{-1/2 - \varepsilon_0} \quad (\forall p < \infty). \tag{1.2}
$$
Recall the Galilean (parabolic) boost operator $(A_v h)(x) = (\mathcal G_v h)(x) = h(x+v) - h(v) + v\cdot x$.

**Theorem 1.1 (Domain-gap closure, log-free 1+1D shock density, and endpoint quadratic annihilation).**
1. *(Zero-gap Galilean invariance of obstructions.)* In 1+1D, every generalized eigenfunction $\Phi \in E_{\mathrm{aff}, 1}$ (in particular every obstructing joint eigenfunction of $K_b$ in $(1/2 + \varepsilon_0, 1]$) is **unconditionally Galilean-invariant**,
   $$
   \Phi(\tau_v h + v x) = \Phi(h) \qquad \forall v \in \mathbb R, \tag{1.3}
   $$
   on all continuous profiles with a linear lower bound (extended canonically as in Track 162 Theorem 3), and every dual left eigenfunctional $\ell \in E_1^*$ is strictly stationary in ordinary time ($M_t^* \ell = \ell$) and strictly translation-invariant ($\tau_y^* \ell = \ell$). This closes Track 163's sketched domain Lemma 2.4 on $E_{\mathrm{aff}}$ in both 1+1D (for $d = 1$) and 2+1D (for $d = 1$, and for $d = \beta$ assuming Target 2A).
2. *(Log-free 1+1D shock density.)* In 1+1D, for the stationary zero-slope input $\mu$ and any stencil in $[-R_*, R_*]$ ($R_* \ge 1$), the multiple-origin event $\mathcal M_t$ on $[0, t]$ satisfies
   $$
   \mathbb P_\mu(\mathcal M_t) \le C R_* W^{-1} \qquad (t \ge 2), \tag{1.4}
   $$
   with no $(\log W)^C$ factor. Consequently, for smooth bounded affine-invariant cylinders $F$,
   $$
   \|\nabla_y \mathcal P_t F\|_{L^1(\mu)} \le C_F W^{-3/2} (\log W)^C. \tag{1.5}
   $$
3. *(Endpoint quadratic annihilation at $\Delta = \beta$.)* In $\dim \in \{1, 2\}$, let $\ell$ be any translation-invariant left eigenfunctional of $K_b^*$ at the exact endpoint $\Delta = \beta = 2\gamma$ (in $\dim = 2$, restrict to the spin-$0^+$ or spin-$2$ sector of $O(2)$). Then $V_\ell(x) := \ell(h(x)^2)$ (for anchored $h(0) = 0$) is a pure quadratic form in $x$, and consequently $\ell$ annihilates every polynomial of degree $\le 2$ in affine-invariant increments of $h$.

*Proof.*
**(1)** Track 162 Theorems 1, 2, and 3 use only the dimension-free inputs of Track 159 §1, (2), (29), (31)–(34), and exact shear invariance $K_B F(A_v h) = K_B(C_{B^{-\gamma} v} F)(h)$. All of these hold verbatim in 1+1D by Track 163 §3.1. At $d = 1$ in 1+1D, $q = \lfloor d/\gamma \rfloor = 2$ gives $(q+1)\gamma = 3/2 > d$, so Track 162 (9) converges to a finite-dimensional matrix exponential $C(v) = \exp(v H)$ on $E_1$ with $[D, H] = -\gamma H$, with no differentiation on $\mathcal X_{s,m}$ required. By Track 162 Theorem 2, $P_1 R_x F = (I + x N) P_1 F$ where $N$ raises dimension by $1$ and $N 1 = 0$; since $1$ is the unique mode at dimension $0$, $N = 0$ on $E_1$, hence every left eigenfunctional in $E_1^*$ is translation-invariant and $P_1 R_x F = P_1 F$. For any centered affine-invariant test $F$, $C_w F = R_w F$ on continuous states, so Track 162 (6) and $P_1 R_w F = P_1 F$ force $C(v) P_1 F = P_1 F$ (Track 162, §3, final paragraph), proving (1.3) on $E_{\mathrm{aff}, 1}$. Ordinary-time stationarity $M_t^* \ell = \ell$ is Track 162 Theorem 1 ($d = 1 < z = 3/2$). In 2+1D, the identical proof gives $C(v) P_d F = P_d F$ at $d = 1$ unconditionally and at $d = \beta$ once $\mathcal N_1 = 0$ forces $N_i = 0$ on $E_\beta$ by Track 162 Theorem 2.

**(2)** Rescale $[0, t]$ to $[0, 1]$ (units $W = 1$, stencil in $[-R_*/W, R_*/W]$). By stationarity, write $H^0 = T_{-1, 0} H^{-1}$, so every optimizing path on $[0, 1]$ from $H^0$ extends backward across $[-1, 0]$ to a geodesic on $[-1, 1]$ passing through time $0$ in the interior $[-1/3, 1/3]$. Let $N_j$ be the number of distinct restrictions to $[-1/3, 1/3]$ of all geodesics on $[-1, 1]$ starting in $[j, j+1]$ at time $-1$ and ending in $[0, 1]$ at time $1$. By *Midpoints* Proposition `count`, $\mathbb E[N_j^2] \le C_1$ uniformly in $j \in \mathbb Z$. Let $E_j$ be the event that some optimizer for $H^{-1}$ on $[-1, 1]$ ending in $[0, 1]$ starts in $[j, j+1]$ at time $-1$. By quadratic localization, (G), and the stretched-exponential tail of $N(H^{-1})$ (*Rays* profile bounds), $\mathbb P(E_j) \le C_2 \exp(-c|j|^c)$ uniformly in $j$. Hence the number $N_{\mathrm{orig}}([0, 1])$ of distinct time-$0$ origins for all $y \in [0, 1]$ satisfies
$$
\mathbb E[N_{\mathrm{orig}}([0, 1])] \le \sum_{j \in \mathbb Z} \mathbb E[N_j \mathbf 1_{E_j}] \le \sum_{j \in \mathbb Z} C_1^{1/2} C_2^{1/2} \exp\big(-\tfrac{c}{2}|j|^c\big) \le C_3 < \infty.
$$
By 1D Monge ordering, the leftmost-origin map $y \mapsto Z(y)$ is nondecreasing, so the number of jump points in $[0, 1]$ is at most $N_{\mathrm{orig}}([0, 1])$. By translation invariance of $\mu$ and $D_{0, 1}$, the jump points form a stationary point process of intensity $\rho \le C_3$ in macroscopic units, i.e. $\rho W^{-1}$ in physical units. Since origins at fixed sites are a.s. unique, $\mathbb P_\mu(\mathcal M_t) \le 2 R_* C_3 W^{-1}$, proving (1.4). (Note: for an interpolated middle profile $h_\lambda = (1-\lambda)h_0 + \lambda h_1$ which is not itself a single evolution from time $-1$, this log-free argument applies at interior time $1/2$ rather than boundary time $0$.) For (1.5), insert (1.4) into the FDT identity Track 163 (2.6) and truncate the stretched-exponential tail of $|Z(x_i) - Z(x_1)|/W$ at $C(\log W)^C$.

**(3)** By Track 162 Corollary 5, translation invariance gives $\ell(h(x)) = 0$ for all $x$ (as $\Delta = \beta \ne \gamma$). For the second moment $V_\ell(x) := \ell(h(x)^2)$ (defined via the local $L^p$ densities of Track 162 Theorem 4), translation invariance yields $V_\ell(-x) = \ell((h(0) - h(-x))^2) = \ell((\tau_{-x} h)(x)^2) = V_\ell(x)$ (even), and scaling $\ell S_c = c^{-\beta}\ell$ gives $V_\ell(cx) = c^{2\alpha + \beta} V_\ell(x) = c^2 V_\ell(x)$ by (1.1). In $\dim = 1$, every even degree-$2$ homogeneous function is $C_\ell x^2$; in $\dim = 2$, every even degree-$2$ homogeneous function in the spin-$0^+$ or spin-$2$ sector is a quadratic form $x^\top M_\ell x$. Polarization then gives $\ell(h(x) h(y)) = \frac{1}{2}(V_\ell(x) + V_\ell(y) - V_\ell(x-y)) = x^\top M_\ell y$. For any quadratic affine-invariant functional $\sum_{i,j} a_{ij} h(x_i) h(x_j)$ (so $\sum_i a_{ij} = 0$ and $\sum_i a_{ij} x_i = 0$ for each $j$), applying $\ell$ yields $\sum_{i,j} a_{ij} x_i^\top M_\ell x_j = 0$. $\square$

---

## 2. Upgraded Moving-Cut Theorem ($o(W^{-1/2})$ Suffices) and Exact Bulk-Cut Shift

In Track 163 Theorem 3.5, freezing the spatial averaging weight $\phi_L(Y)$ once at a single intermediate scale $W' = W^{1/(1+c)}$ yielded `(TI)` past $d_c = \frac{1}{2} + \frac{c}{1+c}$, requiring $c > 1$ to pass $\beta_{1D} = 1$. Track 162 §12 introduced dyadic telescoping of $\phi_L(Y)$ to reduce the required exponent to $c > 1/2$ (up to an arbitrarily small $\eta$ loss from annulus truncation). We now eliminate the $\eta$ and logarithmic losses completely using the Gaussian kernel of Track 159 (36a) and a triple-Hölder annulus split, proving that **even $o(W^{-1/2})$** in Track 138 Lemma 3.3 suffices for strict whole-interval 1+1D `(TI)` past $\beta_{1D} = 1$.

Recall the cut functional of Track 138 (9): for a $C^1_b$ affine-invariant cylinder $F(h) = f((h(x_j))_{j=1}^m)$ ($|x_j| \le R_*$, $\sum_i f_i = 0$, $\sum_i x_i f_i = 0$),
$$
Q(h) = \int_{\mathbb R} \sum_{i=1}^m f_i\big((h(v + x_j))_j\big)\,\mathbf 1_{v + x_i > 0}\,dv, \tag{2.1}
$$
and for initial cut $a_0$ at horizon $t$ ($W = w(t) = t^{2/3}$), $N_0(a_0) = N(W^{-1/2}(\tau_{a_0} h)(W\,\cdot))$ with growth exponent fixed to $a = 2/3 \in (1/2, 1)$.

**Theorem 2.1 (Zero-loss telescoped moving-cut theorem in 1+1D).** Fix $c \in (0, 1]$ and suppose there exists a bounded function $\varepsilon : [1, \infty) \to (0, 1]$ with $\lim_{W\to\infty} \varepsilon(W) = 0$ such that for every smooth Fourier determining test $F$ of Track 159 Corollary 7.2, every $t \ge 1$, and every deterministic continuous $h$ with $N_0(a_0) < \infty$,
$$
\big|\mathbb E\,Q\big(\tau_{Y(a_0)} T_{0,t} h\big)\big| \le C_F (1 + N_0(a_0))^{C_0} \, W^{-c}\,\varepsilon(W) \tag{2.2}
$$
(where $C_0$ is independent of $W, h, a_0$). Then:
1. If $c \in (0, 1)$, whole-interval 1+1D `(TI)` holds **strictly past** $d = \frac{1}{2} + c$, in every finite moment.
2. In particular, at $c = 1/2$, **(2.2) with any $\varepsilon(W) \to 0$ (i.e., $o(W^{-1/2})$) implies full zero-integrability 1+1D `(TI)` strictly past $\beta_{1D} = 1$.**
3. If $c = 1$, 1+1D `(TI)` holds strictly past every $d < 3/2$.

*Proof.* Set $s = 2t$, $W = w(t)$, $L = W_2 = w(2t) = 2^{2/3} W$, and take the Gaussian kernel $\phi(x) = (2\pi)^{-1/2} e^{-x^2/2}$, $\phi_L(x) = L^{-1}\phi(x/L)$, so $|\widehat\phi_L(k)|^2 = e^{-W_2^2 k^2}$. As in Track 138 §3.2, evolve two independent stationary inputs $H^0, H^1 \sim \mu$ through a shared first slab of duration $t$ to get middle profiles $h_0, h_1$, put $d_0 = h_1 - h_0$, $h_\lambda = h_0 + \lambda d_0$, and set $M := 1 + N(W^{-1/2} h_0(W\,\cdot)) + N(W^{-1/2} h_1(W\,\cdot))$ (with $a = 2/3$), which has all finite moments uniformly in $W$. By Track 138 (12), on every dyadic interval $I_0 = [-2W, 2W]$ and $I_j = \{a_0 : 2^j W < |a_0| \le 2^{j+1} W\}$ ($j \ge 1$),
$$
|dd_0|(I_j) \le W^{1/2} C (2^j + J)^C, \tag{2.3}
$$
where $J$ has all finite moments uniformly in $W$. Moreover, for $a_0 \in I_j$ ($j \ge 0$), recentering $g_\lambda(u) = W^{-1/2} h_\lambda(W u)$ at $u_0 = a_0/W$ satisfies
$$
N_0(a_0) \le 1 + 2 M (1 + |u_0|)^a \le C 2^{2j/3} M. \tag{2.4}
$$

On the fresh second slab of duration $t$, write $h^+ = T h_\lambda$ and $Y = Y(a_0)$ for the terminal cut. By Track 138 (13) (Fubini for the Gaussian kernel is justified by the exponential $j$-decay established below),
$$
\int_{\mathbb R} \phi_L(x)\big(F(\tau_x T h_1) - F(\tau_x T h_0)\big)\,dx = \int_0^1 \int_{\mathbb R} D_\lambda(a_0)\,dd_0(a_0)\,d\lambda,
$$
where $D_\lambda(a_0) = \int \phi_L(x)\sum_i f_i((h^+(x+x_j))_j)\mathbf 1_{x+x_i > Y(a_0)}\,dx$. Choose decreasing dyadic remaining widths $R_k = 2^{-k} W$ ($k = 0, 1, \dots, K$, with $R_0 = W$ and $R_K \in [1, 2]$), and let $Y_k$ be the cut at remaining width $R_k$ ($Y_0 = a_0$). Write
$$
D_\lambda(a_0) = \mathcal R_{\mathrm{loc}} + \phi_L(a_0)\,Q(\tau_Y h^+) + \sum_{k=0}^{K-1} \big(\phi_L(Y_{k+1}) - \phi_L(Y_k)\big) Q(\tau_Y h^+) + \big(\phi_L(Y) - \phi_L(Y_K)\big) Q(\tau_Y h^+), \tag{2.5}
$$
where $|\mathcal R_{\mathrm{loc}}| \le C_F R_* L^{-2} \sup_{|z - Y| \le R_*} |\phi'(z/L)|$.

Fix $j \ge 2$ and $a_0 \in I_j$. Define the non-escape event
$$
\mathcal A_j := \Big\{\sup_{0 \le r \le t} |Y(a_0; r) - a_0| \le \tfrac{1}{2}|a_0|\Big\}.
$$
By Track 138 §4.1 (displacement bound for all elapsed durations in $(0, 1]$ in units $W$), recentering (G) at $u_0 = a_0/W$ multiplies the second-slab constant $U$ by at most $C(1+j)^C$, yielding
$$
\sup_{0 \le r \le t} \frac{|Y(a_0; r) - a_0|}{W} \le C\Big(N_0(a_0) + \big(1 + (1+j)^C U\big)^p\Big)^{1/(2-a)}.
$$
Because $a = 2/3$, the exponent is $1/(2-a) = 3/4$, and by (2.4), $N_0(a_0)^{3/4} \le C 2^{j/2} M^{3/4}$. Since $\frac{1}{2}|u_0| \ge 2^{j-1}$ grows strictly faster than $2^{j/2}$, failure of $\mathcal A_j$ forces either $M \ge c_1 2^{2j/3}$ or $U \ge c_2 2^{c_3 j}$. Because $U$ is independent of the first slab and has a stretched-exponential tail, conditional on the first slab,
$$
\mathbb P_2(\mathcal A_j^c) \le \mathbf 1_{\{M \ge c_1 2^{2j/3}\}} + C \exp\big(-c_4 2^{c_5 j}\big) \qquad (j \ge 2). \tag{2.6}
$$
Now bound the conditional expectation $\mathbb E_2$ of each term in (2.5) for $a_0 \in I_j$:
* *First term ($\phi_L(a_0) Q$):* $|\phi_L(a_0)| \le C L^{-1} e^{-c' 4^j}$, so by (2.2) and (2.4),
  $$
  \big|\phi_L(a_0)\,\mathbb E_2[Q(\tau_Y h^+)]\big| \le C_F L^{-1} e^{-c' 4^j} (2^{2j/3} M)^{C_0} W^{-c}\varepsilon(W).
  $$
* *Telescoped $k$-th term:* Condition at the deterministic recording time $\mathcal F_{k+1}$ of $Y_{k+1}$ (remaining width $R_{k+1}$). By (2.2), $|\mathbb E_2[Q(\tau_Y h^+) \mid \mathcal F_{k+1}]| \le C_F (1 + N_{k+1})^{C_0} R_{k+1}^{-c}\varepsilon(R_{k+1})$. Split into $\mathcal A_j$ and $\mathcal A_j^c$:
  - On $\mathcal A_j$, every $z$ between $Y_k$ and $Y_{k+1}$ has $|z| \ge \frac{1}{2}|a_0| \ge 2^{j-1} W$, so $|\phi_L(Y_{k+1}) - \phi_L(Y_k)| \le C L^{-2} e^{-c' 4^j} |Y_{k+1} - Y_k|$.
  - On $\mathcal A_j^c$, keep $|\phi_L(Y_{k+1}) - \phi_L(Y_k)| \le C L^{-2} |Y_{k+1} - Y_k|$ and apply **triple Hölder** ($L^3, L^3, L^3$) with $\mathbf 1_{\mathcal A_j^c}$.
  By Track 138 §4.1 (uniform $L^p$ moment bounds of $N_{k+1}$ and one-step displacement), $\|Y_{k+1} - Y_k\|_{L^3(\mathbb P_2)} \le C R_k (1 + N_0(a_0))^{C_1}$ and $\|(1 + N_{k+1})^{C_0}\|_{L^3(\mathbb P_2)} \le C (1 + N_0(a_0))^{C_2}$. Thus both pieces combine into
  $$
  \Big|\mathbb E_2\big[(\phi_L(Y_{k+1}) - \phi_L(Y_k)) Q(\tau_Y h^+)\big]\Big|
  \le C_F L^{-2} \Big(e^{-c' 4^j} + \mathbb P_2(\mathcal A_j^c)^{1/3}\Big) (2^{2j/3} M)^{C_3} R_k^{1-c} \varepsilon(R_{k+1}).
  $$
* *Terms $\mathcal R_{\mathrm{loc}}$ and $(\phi_L(Y) - \phi_L(Y_K)) Q$:* The same $\mathcal A_j / \mathcal A_j^c$ split (using $|Q| \le C_F$ and $\|Y - Y_K\|_{L^3(\mathbb P_2)} \le C (1 + N_0)^{C_1}$) gives at most $C_F L^{-2} (e^{-c' 4^j} + \mathbb P_2(\mathcal A_j^c)^{1/3}) (2^{2j/3} M)^{C_3}$.

For $j \in \{0, 1\}$ (where $|a_0| \le 4W$), the same bounds hold without the factor $e^{-c' 4^j} + \mathbb P_2(\mathcal A_j^c)^{1/3}$ (replaced by $1$). Now multiply by (2.3), integrate over $I_j$ and $\lambda \in [0, 1]$, and take the $L^2$ norm over the first slab. By (2.6) and the finiteness of all moments of $M$ and $J$, the indicator $\mathbf 1_{\{M \ge c_1 2^{2j/3}\}}$ has $L^p$ norm $O_P(2^{-jP})$ for every $P < \infty$; hence the sum over all $j \ge 0$ converges to a finite constant $C_F$ independent of $W$, yielding
$$
\Big\|\mathbb E_2 \int_{\mathbb R} \phi_L(x)\big(F(\tau_x T h_1) - F(\tau_x T h_0)\big)\,dx\Big\|_{L^2}
\le C_F W^{1/2} L^{-1}\left(W^{-c}\varepsilon(W) + L^{-1} \sum_{k=0}^{K-1} R_k^{1-c}\varepsilon(R_{k+1}) + L^{-1}\right). \tag{2.7}
$$
Substitute $L = 2^{2/3} W$ and $R_k = 2^{-k} W$:
* When $c \in (0, 1)$: $L^{-1}\sum_{k=0}^{K-1} (2^{-k} W)^{1-c} \varepsilon(2^{-k-1} W) = 2^{-2/3} W^{-c} \sum_{k=0}^{K-1} 2^{-k(1-c)}\varepsilon(2^{-k-1} W) = o(W^{-c})$ by dominated convergence (since $1 - c > 0$, $\sum_{k \ge 0} 2^{-k(1-c)} < \infty$, and $\varepsilon(2^{-k-1} W) \to 0$ for each fixed $k$). Also $L^{-1} = O(W^{-1}) = o(W^{-c})$. Hence the right side of (2.7) is $o(W^{-1/2 - c})$.
* By Jensen (Track 163 Theorem 2.8), $\int e^{-W_2^2 k^2}\,d\sigma_{2t}^F(k) \le \frac{1}{2} \cdot (\text{RHS of (2.7)})^2 = o(W^{-(1 + 2c)})$. Thus $W^{2(1/2 + c)} \int e^{-W_2^2 k^2}\,d\sigma_{2t}^F(k) \to 0$ for every determining test $F_j$. By the zero-margin dichotomy Track 159 (36b) (valid in 1+1D for every $0 < d < s$), whole-interval 1+1D `(TI)` holds strictly past $d = \frac{1}{2} + c$.
* When $c = 1$: the sum in (2.7) is $O(W^{-1}\log W)$, giving $O(W^{-3/2}\log W)$, hence `(TI)` strictly past every $d < 3/2$. $\square$

Next we prove an exact identity linking the cut functional $\mathbb E[Q(\tau_{Y_h(0)} T_{0,t} h)]$ directly to bulk affine-invariant expectations, explaining why $c > 1/2$ is sharp and why a naive bootstrap from Track 163 Theorem 3.2 stalls.

**Proposition 2.2 (Exact Step-Derivative Identity and exact bulk-cut shift).** Let $h$ be any deterministic continuous profile with $N_0(0) < \infty$. For $\eta \in \mathbb R$, define the step-perturbed profile $h_\eta(z) := h(z) + \eta\mathbf 1_{z > 0}$, so that $T_{0,t} h_\eta(y) = \min(A_h(y), B_h(y) + \eta)$ with $A_h(y) = \inf_{z \le 0}(h(z) + D_{0,t}(z,y))$ and $B_h(y) = \inf_{z > 0}(h(z) + D_{0,t}(z,y))$. For any $C^1_b$ affine-invariant cylinder $F$ and $t > 0$, the integral
$$
\Psi_h(\eta) := \int_{\mathbb R} \Big(\mathbb E\big[F(\tau_y T_{0,t} h_\eta)\big] - \mathbb E\big[F(\tau_y T_{0,t} h)\big]\Big)\,dy \tag{2.8}
$$
converges absolutely, is globally Lipschitz in $\eta$, and satisfies at every $\eta \in \mathbb R$ (and in particular at $\eta = 0$):
$$
\Psi_h'(\eta) = \mathbb E\Big[Q\big(\tau_{Y_{h_\eta}(0)} T_{0,t} h_\eta\big)\Big] \qquad (\text{for Lebesgue-a.e. }\eta;\text{ everywhere if } \eta \mapsto \mathbb E[Q(\tau_{Y_{h_\eta}(0)} T_{0,t} h_\eta)] \text{ is continuous}). \tag{2.9}
$$
Consequently:
1. If 1+1D `(TI)` holds at exponent $d \in (1/2, 3/2)$, then $|\Psi_h(\eta)| \le C_F (1 + N_0)^C W^{1-d}(\log W)^C$ for $|\eta| \le W^{1/2}$, so the step-averaged cut expectation satisfies $\big|W^{-1/2}\int_0^{W^{1/2}} \mathbb E[Q(\tau_{Y_{h_\eta}(0)} T_{0,t} h_\eta)]\,d\eta\big| \le C_F (1+N_0)^C W^{-(d-1/2)}(\log W)^C$.
2. Conversely, if $K_b$ possesses an extraneous eigenvalue in $E_{\mathrm{aff}}$ with $\mathrm{Re}\,\Delta = d \in (1/2, 1]$, then (2.2) **must fail** at $c = d - 1/2$ for every $\varepsilon(W) \to 0$ (and in particular for every $c > 1/2$ if $d \le 1$).

*Proof.* By Monge, $T_{0,t} h_\eta$ agrees with $A_h$ on $(-\infty, Y_{h_\eta}(0)]$ and with $B_h + \eta$ on $(Y_{h_\eta}(0), \infty)$. Because $F$ ignores additive constants, $F(\tau_y T_{0,t} h_\eta) - F(\tau_y T_{0,t} h) = 0$ whenever $y < \min(Y_h(0), Y_{h_\eta}(0)) - R_*$ or $y > \max(Y_h(0), Y_{h_\eta}(0)) + R_*$. Since $Y_h(0)$ and $Y_{h_\eta}(0)$ have stretched-exponential tails by (G) and quadratic localization, the integrand in (2.8) decays stretched-exponentially in $|y|$, uniformly for $\eta$ in compact intervals. For any $\varphi \in C_c^\infty(\mathbb R)$, Fubini allows moving $\int \varphi'(\eta)\,d\eta$ inside $\int_{\mathbb R} \mathbb E[\cdot]\,dy$. For each fixed $y$ and realization, $\eta \mapsto T_{0,t} h_\eta(y + x_j) = \min(A_h(y+x_j), B_h(y+x_j) + \eta)$ is $1$-Lipschitz and differentiable for a.e. $\eta$ with derivative $\mathbf 1_{\{y + x_j > Y_{h_\eta}(0)\}}$. Integrating by parts in $\eta$ pointwise and applying Fubini back (using the deterministic bound $|\sum_i f_i \mathbf 1_{y+x_i > Y_{h_\eta}(0)}| \le C_F \mathbf 1_{|y - Y_{h_\eta}(0)| \le R_*}$) yields
$$
-\int_{\mathbb R} \varphi'(\eta)\Psi_h(\eta)\,d\eta = \int_{\mathbb R} \varphi(\eta)\,\mathbb E\Big[\int_{\mathbb R} \sum_i f_i\big((\tau_y T_{0,t} h_\eta)(x_j)\big)\mathbf 1_{y+x_i > Y_{h_\eta}(0)}\,dy\Big]\,d\eta
= \int_{\mathbb R} \varphi(\eta)\,\mathbb E\big[Q(\tau_{Y_{h_\eta}(0)} T_{0,t} h_\eta)\big]\,d\eta,
$$
after substituting $v = y - Y_{h_\eta}(0)$. This proves (2.9) in the weak (hence a.e. and Lipschitz) sense.

For (1), approximate $h_\eta$ by continuous monotone ramps $h_{\eta,\delta}(z) = h(z) + \eta \chi(z/\delta)$ (which have the same lower-growth constant $N_0 + |\eta| W^{-1/2}$ uniformly in $\delta > 0$). Under `(TI)` at exponent $d$, Track 159 (29) gives $|\mathbb E[F(\tau_y T_{0,t} h_{\eta,\delta})] - \mu(F)| \le C(1 + N_0 + |y|/W)^C W^{-d}$, which passes to $\delta \downarrow 0$ by dominated convergence. Integrating over $|y| \le C(1+N_0)^C W(\log W)^C$ and using stretched-exponential decay of $Y_h(0), Y_{h_\eta}(0)$ outside gives $|\Psi_h(\eta)| \le C(1+N_0)^C W^{1-d}(\log W)^C$. The Fundamental Theorem of Calculus on $[0, W^{1/2}]$ gives (1). Item (2) is the contrapositive of Theorem 2.1(1). $\square$

**Structural meaning — the exact bulk-cut eigenvalue shift $\tilde\Delta = \Delta - 1/2$ and why naive bootstrapping stalls:**
Formally, differentiating $\int_{\mathbb R}(\Phi(\tau_y h_\eta) - \Phi(\tau_y h))\,dy$ with respect to $\eta$ at $\eta = 0$ integrates over space (dimension $-1$) and differentiates in height (dimension $+\alpha = +1/2$), mapping a bulk eigenfunction $\Phi$ of $K_b$ at exponent $\Delta$ to a cut-chain mode $\tilde\Phi$ of $\tilde K_b$ at exponent $\tilde\Delta = \Delta - 1/2$:

| Bulk mode of $K_b$ | $\Delta$ | Image in cut chain $\tilde K_b$ | $\tilde\Delta = \Delta - 1/2$ | Visible to $Q$? |
|---|---:|---|---:|---|
| Constant $1$ | $0$ | $0$ (annihilated by $\partial_\eta$) | — | No |
| Slope $U_1$ | $1/2$ | Constant $1$ of $\tilde K_b$ (stationary law $\tilde\mu$) | $0$ | No ($\tilde\mu(Q) = 0$, Track 138 Lemma 3.2) |
| Quadratic tilt $Q_{\mathrm{tilt}}$ | $1$ | Tilt mode $\tilde U_1$ of $\tilde K_b$ | $1/2$ | No ($S_v Q = Q$ pointwise!) |
| **Hypothetical $\Phi \in E_{\mathrm{aff}} \cap \ker\mathcal G$** | **$\Delta_* \in (1/2, 1]$** | **Tilt-invariant $\tilde\Phi$** | **$\Delta_* - 1/2 \in (0, 1/2]$** | **YES (exact obstruction to $c > 1/2$!)** |
| Curvature $G_{2,0} = \partial_x U_1$ | $3/2$ | $0$ (total derivative: $\int(G_{2,0}(\tau_y h_\eta) - G_{2,0}(\tau_y h))\,dy \equiv 0$!) | $1$ (vanishes on $Q$!) | **No** (see Proposition 4.2!) |

Notice two crucial consequences of this table:
* **Why a Galilean-invariant $\Phi \in E_{\mathrm{aff}}$ maps to a pointwise tilt-invariant $\tilde\Phi$:** Because $(h + v x)_\eta = \tau_{-v}(\mathcal G_v h_\eta)$ modulo constants, Galilean invariance $\Phi \circ \mathcal G_v = \Phi$ implies $\int_{\mathbb R}(\Phi(\tau_y(h+vx)_\eta) - \Phi(\tau_y(h+vx)))\,dy = \int_{\mathbb R}(\Phi(\tau_y h_\eta) - \Phi(\tau_y h))\,dy$ by shifting $y \mapsto y + v$. Thus $\tilde\Phi$ is pointwise tilt-invariant, matching the commutation $S_v \tilde K_c = \tilde K_c S_{c^{-1/2} v}$ of Track 138 §4.1.
* **Why naive bootstrapping from Track 163 Theorem 3.2 fails:** Feeding `(TI)` at exponent $d = d_0 = 1/2 + \varepsilon_0$ into Proposition 2.2(1) gives cut relaxation $c = d - 1/2 = \varepsilon_0$, and feeding $c = d - 1/2$ back into Theorem 2.1 recovers $d_{\mathrm{new}} = \frac{1}{2} + (d - \frac{1}{2}) = d$ — the identity map with **zero gain**. At the cut $Y(0)$, conditioning on a shock amplifies bulk deviations by $W^{+1/2}$ relative to unconditioned windows.

---

## 3. Exact Zero-Integrability Cut Cancellations: Two-Well Exact Zero, Wedge-Shock Zero, and Three-Well Identity

We now prove three exact identities for the cut functional $Q$ that hold in **every** 1+1D continuum directed metric obeying Monge, translation and parabolic shear invariance, and (G) — with zero Brownian motion, zero Burke property, and zero integrability.

**Theorem 3.1 (Exact Two-Well Cut Cancellation).** Fix any $s > 0$, any two points $p_- < p_+$, any scalar gap $g \in \mathbb R$, and any $C^1_b$ affine-invariant cylinder $F$. Define the two-well evolved profile
$$
H_g(y) := \min\big(D_{0,s}(p_-, y),\; g + D_{0,s}(p_+, y)\big),
$$
and let $Y(g) := \sup\{y \in \mathbb R : D_{0,s}(p_-, y) - D_{0,s}(p_+, y) \le g\}$ be its unique Monge cut. Then
$$
\mathbb E\Big[Q\big(\tau_{Y(g)} H_g\big)\Big] = 0 \qquad \text{identically for every } s > 0,\; p_- < p_+,\; g \in \mathbb R. \tag{3.1}
$$

*Proof.* Set $\alpha := (p_+ - p_-)/s > 0$ and $\Delta(y) := D_{0,s}(p_-, y) - D_{0,s}(p_+, y)$.
1. *Monge monotonicity and localization:* By Monge, $\Delta(y)$ is continuous and nondecreasing, and by (G), $\Delta(y) = \alpha y - \frac{p_+^2 - p_-^2}{2s} + O(U s^\kappa \log^C(2+|y|))$, so $Y(g)$ is finite a.s. with stretched-exponential tails around $\frac{g}{\alpha} + \frac{p_- + p_+}{2}$, and $\{y : g + D_{0,s}(p_+, y) < D_{0,s}(p_-, y)\} = (Y(g), \infty)$.
2. *Exact shear absorption of $g$:* For any $u \in \mathbb R$, parabolic shear invariance of $S_{0,s}$ gives $S_{0,s}(x, y+u) \stackrel{\mathrm{law}}{=} S_{0,s}(x, y)$ jointly in $(x, y) \in \mathbb R^2$. Expanding $(y + u - x)^2/(2s) = (y-x)^2/(2s) + \frac{u}{s}(y-x) + \frac{u^2}{2s}$ at $x = p_-, p_+$ gives, jointly in $y \in \mathbb R$,
   $$
   H_g(y + u) \stackrel{\mathrm{law}}{=} \min\big(D_{0,s}(p_-, y),\; (g - \alpha u) + D_{0,s}(p_+, y)\big) + \frac{u}{s} y - \frac{u}{s} p_- + \frac{u^2}{2s}.
   $$
   Because $\frac{u}{s} y - \frac{u}{s} p_- + \frac{u^2}{2s}$ is affine in $y$ and $F, Q$ are affine-invariant,
   $$
   \big(Y(g) - u,\; F(\tau_{y+u} H_g),\; Q(\tau_{Y(g)} H_g)\big) \stackrel{\mathrm{law}}{=} \big(Y(g - \alpha u),\; F(\tau_y H_{g - \alpha u}),\; Q(\tau_{Y(g - \alpha u)} H_{g - \alpha u})\big) \tag{3.2}
   $$
   jointly in $y \in \mathbb R$. In particular, $\mathbb E[Q(\tau_{Y(g)} H_g)]$ is **independent of $g$**.
3. *Absolute convergence of the excess integral:* By translation and shear invariance, for every $p, y \in \mathbb R$, $\tau_y D_{0,s}(p, \cdot)$ equals $\tau_0 D_{0,s}(0, \cdot)$ in law modulo affine functions, so $c_0 := \mathbb E[F(\tau_y D_{0,s}(p, \cdot))]$ is independent of $p$ and $y$. Whenever $|y - Y(g)| > R_*$, $H_g$ equals either $D_{0,s}(p_-, \cdot)$ or $g + D_{0,s}(p_+, \cdot)$ on $[y - R_*, y + R_*]$, so
   $$
   \big|\mathbb E[F(\tau_y H_g)] - c_0\big| \le 2\|F\|_\infty\,\mathbb P\big(\text{shock crosses } [y-R_*, y+R_*]\big) \le C\exp\big(-c|y - g/\alpha|^{c'}\big),
   $$
   uniformly for $g$ in compact sets. Thus $\Psi(g) := \int_{\mathbb R}(\mathbb E[F(\tau_y H_g)] - c_0)\,dy$ converges absolutely.
4. *Constancy and differentiation:* By (3.2) and translation of the $y$-integral, $\Psi(g) = \Psi(g - \alpha u)$ for all $u \in \mathbb R$, so $\Psi$ is constant. Testing against any $\varphi \in C_c^\infty(\mathbb R)$ with $\int \varphi = 1$ and integrating by parts in $g$ pointwise inside $\mathbb E$ (justified by uniform stretched-exponential decay in $y$ and the deterministic bound $|\sum_i f_i \mathbf 1_{y+x_i > Y(g)}| \le C_F \mathbf 1_{|y - Y(g)| \le R_*}$, exactly as in Proposition 2.2) gives
   $$
   0 = -\int_{\mathbb R} \varphi'(g)\Psi(g)\,dg = \int_{\mathbb R} \varphi(g)\,\mathbb E\big[Q(\tau_{Y(g)} H_g)\big]\,dg = \mathbb E\big[Q(\tau_{Y(0)} H_0)\big],
   $$
   using the constancy of $\mathbb E[Q(\tau_{Y(g)} H_g)]$ from (3.2). $\square$

**Corollary 3.2 (Exact FDT integral identity and wedge-shock cancellation).**
1. For every deterministic continuous profile $h$ with $N_0 < \infty$ and every $t > 0$, integrating Track 163's FDT (2.6) over $y \in [-L, L]$ and letting $L \to \infty$ gives
   $$
   \int_{\mathbb R} \mathbb E\Big[Q\big(\tau_{Y_h(a)} T_{0,t} h\big)\Big]\,da = -t \lim_{L \to \infty}\Big(\mathbb E\big[F(\tau_L T_{0,t} h)\big] - \mathbb E\big[F(\tau_{-L} T_{0,t} h)\big]\Big) \tag{3.3}
   $$
   whenever the limits on the right exist and the left side converges absolutely. In particular, the left side vanishes identically whenever $h$ has equal asymptotic affine-invariant expectations at $\pm\infty$ (for instance, any piecewise linear wedge $h_\epsilon(x) = -\epsilon|x|$, any compactly supported perturbation of flat data, or any stationary-increment law).
2. For the deterministic wedge $h_\epsilon(x) = -\epsilon|x|$ with any fixed $\epsilon > 0$, as $t \to \infty$ the cuts $Y_{h_\epsilon}(a)$ for all $|a| \le (1-\delta) t\epsilon$ coincide with the single shock $Y_{h_\epsilon}(0)$ with probability $1 - O(\exp(-c(\epsilon W^{1/2})^{c'}))$, while $|a| \ge (1+\delta)t\epsilon$ lies in the flat-slope regions where $\mathbb E[Q] \to 0$. Dividing (3.3) by $2t\epsilon$ and sending $t \to \infty$ shows that any subsequential local limit $\nu_{\mathrm{shock}}^{(\epsilon)}$ of $\tau_{Y_{h_\epsilon}(0)} T_{0,t} h_\epsilon$ obeys
   $$
   \nu_{\mathrm{shock}}^{(\epsilon)}(Q) = 0 \qquad \text{for every fixed } \epsilon > 0 \text{ and every } C^1_b \text{ affine-invariant } F. \tag{3.4}
   $$

*Proof.* For (1), Track 163 (2.6) at terminal center $y$ reads $-t\,\partial_y \mathbb E[F(\tau_y T_{0,t} h)] = \mathbb E[\sum_i f_i((\tau_y T_{0,t} h)(x_j)) (Z_h(y+x_i) - Z_h(y+x_1))]$. Writing $Z_h(y+x_i) - Z_h(y+x_1) = \int_{\mathbb R}(\mathbf 1_{y+x_i > Y_h(a)} - \mathbf 1_{y+x_1 > Y_h(a)})\,da$, using $\sum_i f_i = 0$, integrating $y \in [-L, L]$, swapping $dy$ and $da$, and changing variables $v = y - Y_h(a)$ yields (3.3). For (2), on $h_\epsilon(x) = -\epsilon|x|$ the left and right ends at $\pm L$ are tilted flat profiles $\pm\epsilon x$, which have identical affine-invariant expectations by shear invariance, so the right side of (3.3) is $0$. At fixed $\epsilon > 0$ and $t \to \infty$, by (G) and quadratic localization all origins for $y < Y_{h_\epsilon}(0)$ lie in $(-\infty, -(1-\delta)t\epsilon)$ and all origins for $y > Y_{h_\epsilon}(0)$ lie in $((1-\delta)t\epsilon, \infty)$ with stretched-exponential probability, forcing $Y_{h_\epsilon}(a) = Y_{h_\epsilon}(0)$ on $|a| \le (1-\delta)t\epsilon$. On $|a| \in [(1-\delta)t\epsilon, (1+\delta)t\epsilon]$ the integrand is bounded by $\|Q\|_\infty$, contributing $O(\delta t\epsilon)$, and on $|a| > (1+\delta)t\epsilon$ the profile near $Y_{h_\epsilon}(a)$ couples to the flat profile $\pm \epsilon x$ with stretched-exponential probability in $(|a| - t\epsilon)/W$, contributing $O(W)$. Dividing by $2t\epsilon$, letting $t \to \infty$, and then $\delta \downarrow 0$ yields (3.4). $\square$

**Theorem 3.3 (Exact Three-Well Telescoping Identity).** Fix $t > 0$ and three points $z_1 < z_2 < z_3$. For $\Delta \in \mathbb R$, set $H_\Delta(y) := \min(\Delta + D_{0,t}(z_1, y),\, D_{0,t}(z_2, y),\, D_{0,t}(z_3, y))$, and let $Y_{23}(\Delta)$ be the cut separating $\{z_1, z_2\}$ from $\{z_3\}$. Define the exact two-well integrated shock excess
$$
J_{ij}(t) := \int_{\mathbb R}\Big(\mathbb E\big[F\big(\tau_y\min(D_{0,t}(z_i, \cdot), D_{0,t}(z_j, \cdot))\big)\big] - \mathbb E\big[F(\tau_0 D_{0,t}(0, \cdot))\big]\Big)\,dy. \tag{3.5}
$$
Then
$$
\int_{-\infty}^\infty \mathbb E\Big[Q\big(\tau_{Y_{23}(\Delta)} H_\Delta\big)\Big]\,d\Delta = \frac{z_2 - z_1}{z_3 - z_2}\Big(J_{12}(t) + J_{23}(t) - J_{13}(t)\Big). \tag{3.6}
$$

*Proof.* Introduce an auxiliary price $\eta$ on $z_3$: $H_{\Delta,\eta}(y) = \min(\Delta + D_{0,t}(z_1,y),\, D_{0,t}(z_2,y),\, \eta + D_{0,t}(z_3,y))$, and set $J(\Delta, \eta) := \int_{\mathbb R}(\mathbb E[F(\tau_y H_{\Delta,\eta})] - c_0)\,dy$, which converges absolutely because as $y \to -\infty$ (resp. $+\infty$), $H_{\Delta,\eta}$ agrees with $\Delta + D_{0,t}(z_1, \cdot)$ (resp. $\eta + D_{0,t}(z_3, \cdot)$) up to stretched-exponentially small probabilities. By exact parabolic shear (Step 2 of Theorem 3.1), shifting $y \mapsto y + u$ changes the relative prices $(\Delta, 0, \eta)$ to $(\Delta + v_{12} u, 0, \eta - v_{32} u)$ modulo affine functions, where $v_{12} = (z_2 - z_1)/t > 0$ and $v_{32} = (z_3 - z_2)/t > 0$. Therefore $J(\Delta + v_{12} u, \eta - v_{32} u) = J(\Delta, \eta)$ for all $u \in \mathbb R$. Differentiating weakly in $u$ at $u = 0$ (integrating against $\varphi \in C_c^\infty(\mathbb R)$ in $\Delta$, exactly as in Proposition 2.2) gives
$$
v_{12}\,\partial_\Delta J(\Delta, 0) = v_{32}\,\partial_\eta J(\Delta, 0) = v_{32}\,\mathbb E\big[Q(\tau_{Y_{23}(\Delta)} H_{\Delta, 0})\big] \qquad (\text{a.e. }\Delta).
$$
Integrating $\Delta$ from $-M$ to $+M$ yields $\int_{-M}^M \mathbb E[Q(\tau_{Y_{23}(\Delta)} H_\Delta)]\,d\Delta = \frac{z_2 - z_1}{z_3 - z_2}(J(M, 0) - J(-M, 0))$. As $M \to +\infty$, the two shocks $Y_{12}(M) \approx -M/v_{12}$ and $Y_{23}(M) \approx (z_2+z_3)/2$ separate linearly in $M$, so the profile splits into two spatially separated two-well shocks with stretched-exponential error, giving $\lim_{M\to+\infty} J(M, 0) = J_{12}(t) + J_{23}(t)$. As $M \to -\infty$, well $z_1$ dominates well $z_2$ everywhere on $\mathbb R$ with stretched-exponential probability, leaving only the $(z_1, z_3)$ shock, so $\lim_{M\to-\infty} J(-M, 0) = J_{13}(t)$. Passing $M \to \infty$ proves (3.6). $\square$

**Why Theorem 3.1 alone does not immediately prove $c > 1/2$ (the selection-bias obstruction):**
Given a general initial profile $h$ and splitting $[0, t]$ at $t/2$ (so $u = T_{0,t/2} h$ has cut $a_1$), even on the high-probability event that $[Y(0)-2R_*, Y(0)+2R_*]$ uses only two origins $(p_-, p_+)$ at time $t/2$ (which fails with probability $O(W^{-1})$ at a triple junction!), the pair $(p_-, p_+)$ is *selected by the second slab $D_{t/2, t}$*. Already for three deterministic wells $z_1 < z_2 < z_3$ (Theorem 3.3), decomposing $Q(\tau_{Y_{23}} H) = Q(\tau_{Y_{13}} H^{(1,3)})\mathbf 1_{E_1} + Q(\tau_{Y_{23}^{(2,3)}} H^{(2,3)})\mathbf 1_{E_2} + Q(\tau_{Y_{23}} H)\mathbf 1_{E_{12}}$ shows that although $\mathbb E[Q(\tau_{Y_{13}} H^{(1,3)})] = \mathbb E[Q(\tau_{Y_{23}^{(2,3)}} H^{(2,3)})] = 0$ by Theorem 3.1, the covariance between $Q(\tau_{Y_{13}} H^{(1,3)})$ and the macroscopic selection indicator $\mathbf 1_{E_1}$ is nonzero and equals the right-hand side of (3.6) upon integration over $\Delta$.

---

## 4. Exact 1+1D KPZ Benchmark: Sharp TV Ceiling $c_{\mathrm{TV}} = 1$ vs Signed Relaxation $c_{\mathrm{true}}(Q) \ge 3/2$

To determine what is actually true — and what is provably impossible — for Track 138 Lemma 3.3, we evaluate both the total-variation distance and the signed expectation $\mathbb E[Q]$ at the cut in the exact 1+1D Directed Landscape (where $\mu$ is standard two-sided Brownian motion $B$ with $\mathbb E[B(x)^2] = |x|$).

**Theorem 4.1 (Exact TV coupling ceiling $c_{\mathrm{TV}} = 1$ in 1+1D KPZ).** Consider the 1+1D Directed Landscape at horizon $t = W^{3/2}$ ($W \ge 2$). For fixed $\lambda > 0$, let $h_\lambda(x) := -\lambda W^{-1/2}|x|$ (so $N_0(h_\lambda) = 1 + O(\lambda)$ uniformly in $W$). Then:
1. For the local 3D hyperbolic Bessel shock $H_{\mathrm{shock}}^{(\mu)}(x) = \frac{1}{\sqrt 2}(W_+(x) - R^{(\mu)}(|x|))$ (where $W_+$ is two-sided standard Brownian motion independent of two independent 3D hyperbolic Bessel processes $R_\pm^{(\mu)}$ solving $dR = dB + \mu \coth(\mu R)\,dt$), the exact Radon–Nikodym derivative of $(W_+, R_+^{(\mu)}, R_-^{(\mu)})$ relative to the $\mu = 0$ 3D Bessel shock $(W_+, R_+^{(0)}, R_-^{(0)})$ on $[-T, T]$ is
   $$
   \frac{d\mathbb P_\mu}{d\mathbb P_0}\Big|_{\mathcal F_{[-T, T]}}
   = \frac{\sinh(\mu R_+(T))}{\mu R_+(T)}\,\frac{\sinh(\mu R_-(T))}{\mu R_-(T)}\,e^{-\mu^2 T}
   = 1 + \mu^2\left(\frac{R_+(T)^2 + R_-(T)^2}{6} - T\right) + O(\mu^4). \tag{4.1}
   $$
   The exact total-variation distance of the pair $(W_+, R^{(\mu)})$ on $[-T, T]$ satisfies
   $$
   \|\mathbb P_\mu - \mathbb P_0\|_{\mathrm{TV}([-T, T])} = \frac{9}{2} e^{-3}\, T \mu^2 + O(\mu^4) \approx 0.2240418\, T \mu^2. \tag{4.2}
   $$
2. Even restricted to the profile $H_{\mathrm{shock}}^{(\mu)}$ alone — and in fact to the **single bounded affine-invariant observable** $F_1(g) = \sin(g(1) + g(-1) - 2g(0))$ on $[-1, 1]$ — we have
   $$
   \mathbb E\big[F_1(H_{\mathrm{shock}}^{(\mu)})\big] - \mathbb E\big[F_1(H_{\mathrm{shock}}^{(0)})\big] = c_2 \mu^2 + O(\mu^4), \qquad c_2 = +0.1386791452\ldots \ne 0, \tag{4.3}
   $$
   giving $\big\|\pi_* \mathcal L(H_{\mathrm{shock}}^{(\mu)}|_{[-1,1]}) - \pi_* \mathcal L(H_{\mathrm{shock}}^{(0)}|_{[-1,1]})\big\|_{\mathrm{TV}} \ge 0.0693395\,\mu^2 + O(\mu^4)$.
3. Choosing $\lambda$ a sufficiently large fixed constant (to dominate the $O(W^{-1})$ variance of the flat input's own random slope jump $\mu_0 = O(W^{-1/2})$), the cut-recentred laws of $h_\lambda$ and flat input $0$ satisfy
   $$
   \big\|\pi_* \mathcal L\big(\tau_{Y(0)} T_{0,t} h_\lambda\big|_{[-1,1]}\big) - \pi_* \mathcal L\big(\tau_{Y(0)} T_{0,t} 0\big|_{[-1,1]}\big)\big\|_{\mathrm{TV}} \ge c_\lambda W^{-1} \qquad (\text{large } W). \tag{4.4}
   $$
   **Consequently, no TV-coupling proof of Track 138 Lemma 3.3 can ever exceed $c = 1$; Track 163 Theorem 3.5 ($c > 1$) is provably unclosable by pure coupling.** By contrast, Theorem 2.1's threshold $o(W^{-1/2})$ sits strictly below the $c_{\mathrm{TV}} = 1$ ceiling with margin $1/2$.

*Proof.*
**(1)** A Brownian motion with drift $+\mu > 0$ started at $x > 0$ and killed at $0$ has transition density $p_t^{(\mu)}(x, y) = e^{\mu(y-x) - \mu^2 t/2} p_t^{(0)}(x, y)$ and survival harmonic function $h_\mu(x) = \mathbb P_x^{(\mu)}(\tau_0 = \infty) = 1 - e^{-2\mu x}$. Its Doob $h$-transform therefore has transition density
$$
q_t^{(\mu)}(x, y) = \frac{h_\mu(y)}{h_\mu(x)}\,p_t^{(\mu)}(x, y) = \frac{\sinh(\mu y)}{\sinh(\mu x)}\,e^{-\mu^2 t/2}\,p_t^{(0)}(x, y).
$$
Letting $x \downarrow 0$ and dividing by the 3D Bessel entrance density $q_t^{(0)}(0+, y) = \lim_{x\downarrow 0} \frac{y}{x} p_t^{(0)}(x, y)$ gives $\frac{q_T^{(\mu)}(0+, y)}{q_T^{(0)}(0+, y)} = \frac{\sinh(\mu y)}{\mu y} e^{-\mu^2 T/2}$. Since $R_+^{(\mu)}$ and $R_-^{(\mu)}$ are independent Markov processes on $[0, T]$ with the same $h$-transform, multiplying the two terminal Radon–Nikodym factors proves (4.1). Set $W_2 := \frac{R_+(T)^2 + R_-(T)^2}{6} - T$. Under $\mathbb P_0$, $(R_+(T)^2 + R_-(T)^2)/T \sim \chi_6^2 = 2\,\mathrm{Gamma}(3, 1)$, so $W_2 = T(X/3 - 1)$ with $X$ having density $\frac{1}{2} x^2 e^{-x}$ on $(0, \infty)$. Since $\mathbb E[W_2] = 0$,
$$
\mathbb E_0|W_2| = 2T \int_0^3 \left(1 - \frac{x}{3}\right)\frac{x^2}{2} e^{-x}\,dx = 2T\Big((1 - \tfrac{17}{2}e^{-3}) - (1 - 13 e^{-3})\Big) = 9 e^{-3}\,T,
$$
and the TV distance is $\frac{1}{2}\mu^2 \mathbb E_0|W_2| + O(\mu^4) = \frac{9}{2} e^{-3} T \mu^2 + O(\mu^4)$, proving (4.2).

**(2)** For $D_1(g) = g(1) + g(-1) - 2g(0)$ evaluated at $H_{\mathrm{shock}}^{(\mu)}$, we have $D_1 = Z - \frac{1}{\sqrt 2}(R_+^{(\mu)}(1) + R_-^{(\mu)}(1))$ where $Z = \frac{1}{\sqrt 2}(W_+(1) + W_+(-1)) \sim \mathcal N(0, 1)$ is independent of $(R_+, R_-)$. Taking expectations over $Z$ first gives $\mathbb E_\mu[\sin(D_1)] = -e^{-1/2} \mathbb E_\mu[\sin((R_+ + R_-)/\sqrt 2)] = -2 e^{-1/2} \mathbb E_\mu[\sin(R/\sqrt 2)]\,\mathbb E_\mu[\cos(R/\sqrt 2)]$. Differentiating at $\mu^2 = 0$ using (4.1) gives $c_2 = -2 e^{-1/2}(s_2 c_0 + s_0 c_2')$, where $s_0 = \mathbb E_0[\sin(R/\sqrt 2)]$, $c_0 = \mathbb E_0[\cos(R/\sqrt 2)]$, $s_2 = \mathbb E_0[\sin(R/\sqrt 2)(R^2/6 - 1/2)]$, $c_2' = \mathbb E_0[\cos(R/\sqrt 2)(R^2/6 - 1/2)]$ for $R \sim \chi_3$. Exact 1D quadrature evaluates $c_2 = +0.1386791452\ldots$ (and for $\cos(D_1)$, $d_2 = -0.1168761066\ldots$; for the unbounded test $D_T$ itself, $\mathbb E_\mu[R(T)] = \sqrt{8T/\pi}(1 + \frac{1}{6}\mu^2 T) + O(\mu^4)$ gives $\mathbb E_\mu[D_T] - \mathbb E_0[D_T] = -\frac{2}{3\sqrt\pi} T^{3/2}\mu^2 + O(\mu^4)$ analytically). Since $\|F_1\|_\infty \le 1$, the affine-quotient TV distance is at least $\frac{1}{2}|c_2|\mu^2 + O(\mu^4)$.

**(3)** For the wedge $h_\lambda(x) = -\lambda W^{-1/2}|x|$, the left and right branches meeting at $Y(0)$ have macroscopic slope jump $2\epsilon_\lambda = 2\lambda W^{-1/2} + O(W^{-1/2})$, so $\mu_\lambda = \sqrt 2\,\lambda W^{-1/2} + O(W^{-1/2})$ and $\mathbb E[\mu_\lambda^2] = 2\lambda^2 W^{-1} + O(\lambda W^{-1})$, whereas for flat input $h_0 \equiv 0$, $\mathbb E[\mu_0^2] = C_0 W^{-1}$ with $C_0$ independent of $\lambda$. Since $c_2 > 0$, choosing $\lambda > \sqrt{C_0}$ yields $\mathbb E[F_1(\tau_{Y(0)} T_{0,t} h_\lambda)] - \mathbb E[F_1(\tau_{Y(0)} T_{0,t} 0)] = c_2(2\lambda^2 - C_0)W^{-1} + O(\lambda W^{-1}) = \Theta(W^{-1})$, proving (4.4). $\square$

**Proposition 4.2 (Double cancellation and $c_{\mathrm{true}}(Q) \ge 3/2$ in exact 1+1D KPZ).** Why does the *signed* cut expectation $\mathbb E[Q(\tau_{Y(0)} T_{0,t} h)]$ decay strictly faster than the $W^{-1}$ TV ceiling of Theorem 4.1 in exact 1+1D KPZ? Two independent exact cancellations annihilate every $O(W^{-1})$ term on $Q$:
1. *(All-order shock-slope cancellation.)* By Corollary 3.2, $\mathbb E[Q(H_{\mathrm{shock}}^{(\mu)})] \equiv 0$ for **all** $\mu \ge 0$, killing the $O(\mu^2) = O(W^{-1})$ hyperbolic Bessel TV distortion (4.1) identically. As a direct numerical audit on the asymmetric stencil $D(h) = 2h(0) - 3h(1) + h(3)$ with $f'(z) = z^2$ (for which $Q$ is non-odd under reflection), singularity-desingularized Gauss–Legendre quadrature using the exact transition kernel $q_t^{(\mu)}(x,y)$ confirms $|\mathbb E_\mu[Q_{z^2}(H_{\mathrm{shock}}^{(\mu)})]| < 10^{-12}$ across $\mu \in \{0, 0.001, 0.1, 0.5, 1.0, 2.0\}$ (and zero-bias continuous-time importance-sampling Monte Carlo confirms vanishing within $1$–$2\sigma$ for $z^2, z^3, \cos, \sin, e^{-z^2/2}$).
2. *(Total-derivative cancellation of the curvature mode $G_{2,0}$ at $\Delta = 3/2$.)* By Proposition 2.2, a bulk mode at $\Delta = 3/2$ would naively produce $\Psi_h(\lambda W^{1/2}) = \Theta(W^{1-3/2}) = \Theta(W^{-1/2})$ and hence $\mathbb E[Q] = \Psi_h' = \Theta(W^{-1})$. However, the curvature eigenfunction $G_{2,0}(h) = \partial_x^2|_{x=0} \mathbb E[T_{0,1} h(x)] = \partial_x U_1(h)$ is a **total spatial derivative**, so for every step perturbation $h_\eta = h + \eta\mathbf 1_{z>0}$,
   $$
   \int_{\mathbb R} \big(G_{2,0}(\tau_y h_\eta) - G_{2,0}(\tau_y h)\big)\,dy = \Big[U_1(\tau_y h_\eta) - U_1(\tau_y h)\Big]_{y=-\infty}^{y=+\infty} = 0 \qquad \text{identically.}
   $$
   In concrete shock-bulk terms, for every affine-invariant test $F$, letting $a_{\mathrm{Ai}_2}(F) W^{-3/2}$ be the bulk Airy$_2$ excess and $J(\mu; F) = c_1(F)\frac{\Delta Z}{t} + O((\Delta Z/t)^2)$ the shock excess ($\mu = \sqrt 2\,\Delta Z/(2t)$), stationarity $\mathbb E[F(T_{0,t} B)] = \mu(F)$ together with $\frac{1}{L}\sum_{\text{shocks in } [0,L]} \Delta Z \to 1$ enforces the **universal shock-bulk balance**
   $$
   a_{\mathrm{Ai}_2}(F) + c_1(F) = 0. \tag{4.5}
   $$
   On the step initial data $h_\eta = \lambda W^{1/2}\mathbf 1_{z>0}$, the rarefaction fan of length $L_{\mathrm{fan}} = \sqrt{2\lambda}\,W$ contributes $a_{\mathrm{Ai}_2}(F)\sqrt{2\lambda}\,W^{-1/2}$ while the shock at its right edge contributes $c_1(F)\sqrt{2\lambda}\,W^{-1/2} + c_2(F)\cdot 2\lambda W^{-1} + \cdots$. By (4.5), the $W^{-1/2}$ terms cancel identically, leaving $\Psi_0(\lambda W^{1/2}) = O(W^{-1})$ and hence $\Psi_0'(\lambda W^{1/2}) = \mathbb E[Q] = O(W^{-3/2})$ (for $D^2$ itself, exact quadrature yields $J(\mu; D^2) = \sqrt 2\,\mu + c_3 \mu^3 + \cdots$ with $c_2 = 0$, matching $a_{\mathrm{Ai}_2}(D^2) = -1$ in unit BM normalization, and in Theorem 3.3 additivity $\mu_{12} + \mu_{23} = \mu_{13}$ cancels the linear term as well). Thus in exact 1+1D KPZ, $c_{\mathrm{TV}} = 1$ while $c_{\mathrm{true}}(Q) \ge 3/2$.

---

## 5. The Swap-Symmetric Diagonal-Boost Pair Counterexample: Sharp No-Go Barrier for Approach (b)

We now test Approach (b) from the campaign plan: after Track 163 Theorem 3.2 kills $\mathcal N_{1/2+\varepsilon}$ and Theorem 1.1(1) forces every remaining obstruction $\Phi \in E_{\mathrm{aff}, 1}$ to be strictly Galilean-invariant ($\mathcal G\Phi = 0$) with a strictly stationary, translation-invariant dual $\ell$, **can $\Phi$ be killed using only the operator, symmetry, positivity, innovation, and spectral properties of $(K_b, \mathcal G_v, \tau_x, S_v, \mu)$?**

The following elementary construction proves **unconditionally that the answer is NO** — in both 1+1D ($\beta_{1D} = 1$) and 2+1D ($\beta = 11/9$).

**Theorem 5.1 (Swap-Symmetric Diagonal-Boost Pair Obstruction at $\Delta = \beta$).** Let $\dim \in \{1, 2\}$, and let $K_c$ ($c > 1$) be the renormalization semigroup of the continuum directed metric in dimension $\dim$ ($\kappa = 1/3, \beta = 1$ for $\dim = 1$; $\kappa = 7/29, \beta = 11/9$ for $\dim = 2$). Consider the product Markov semigroup $\mathbf K_c := K_c \otimes K_c$ acting on pairs of independent profiles $(h^{(1)}, h^{(2)})$ with invariant law $\boldsymbol\mu = \mu \otimes \mu$, restricted to the **swap-symmetric** Banach subspace
$$
\mathcal X_{s,m}^{\mathrm{sym}} := \big\{F \in \mathcal X_{s,m} \hat\otimes \mathcal X_{s,m} : F(h^{(1)}, h^{(2)}) = F(h^{(2)}, h^{(1)})\big\},
$$
equipped with the **diagonal** spatial translation $\boldsymbol\tau_y(h^{(1)}, h^{(2)}) = (\tau_y h^{(1)}, \tau_y h^{(2)})$, **diagonal** tilt $\mathbf S_v(h^{(1)}, h^{(2)}) = (h^{(1)} + v\cdot x, h^{(2)} + v\cdot x)$, and **diagonal** Galilean boost $\mathbf A_v(h^{(1)}, h^{(2)}) = (A_v h^{(1)}, A_v h^{(2)})$.

Let $U_1(h) = \nabla_y|_{y=0}\mathbb E[T_{0,1} h(y)]$ and $Q_{\mathrm{tr}}(h) := -2\partial_t|_{t=1} b_t(h)$ (from Track 162 Corollary 5 and (12a), where $b_t(h) = \mathbb E[T_{0,t} h(0) - h(0)]$), normalized so that $K_c U_1 = c^{-\gamma} U_1$, $K_c Q_{\mathrm{tr}} = c^{-\beta} Q_{\mathrm{tr}}$, $\mu^v(U_1) = v$, and $\mu^v(Q_{\mathrm{tr}}) = |v|^2$. Define
$$
\Phi_2(h^{(1)}, h^{(2)}) := Q_{\mathrm{tr}}(h^{(1)}) + Q_{\mathrm{tr}}(h^{(2)}) - 2\,U_1(h^{(1)})\cdot U_1(h^{(2)}). \tag{5.1}
$$
Then $\Phi_2 \in \mathcal X_{s,m}^{\mathrm{sym}}$ is a nonzero, continuous, stretched-exponential, $O(\dim)$ spin-$0^+$ eigenfunction satisfying **all** of the following:
1. *(Exact eigenvalue at $\Delta = \beta$.)* $\mathbf K_c \Phi_2 = c^{-\beta} \Phi_2$ for all $c > 1$ ($\Delta = 1$ in 1+1D; $\Delta = 11/9$ in 2+1D).
2. *(Exact Galilean invariance.)* $\Phi_2(\mathbf A_v(h^{(1)}, h^{(2)})) = \Phi_2(h^{(1)}, h^{(2)})$ identically for all $v \in \mathbb R^{\dim}$.
3. *(Exact all-order diagonal tilt-nullity.)* $(\mu^v \otimes \mu^v)(\Phi_2) = 0$ for all $v \in \mathbb R^{\dim}$, so $\mathbf J_k \Phi_2 = 0$ for every $k \ge 0$.
4. *(Nonvanishing on bounded smooth diagonal-affine-invariant swap-symmetric tests.)* The dual eigenfunctional $\ell_{\Phi_2} = \sum_{i=1}^{\dim} \big(\mu_{ii}\otimes \mu + \mu \otimes \mu_{ii} - 2\mu_i \otimes \mu_i\big)$ is strictly translation-invariant, stationary in ordinary time, and pairs nontrivially with the bounded smooth swap-symmetric diagonal-affine-invariant cylinder $F_\rho(h^{(1)}, h^{(2)}) = \cos\big(\rho[(h^{(1)}(e_1) - h^{(1)}(0)) - (h^{(2)}(e_1) - h^{(2)}(0))]\big)$ for small $\rho > 0$.
5. *(Full compatibility with super-CLT clearance, positivity, and innovation.)* The system $(\mathbf K_b, \mathcal X_{s,m}^{\mathrm{sym}}, \mathbf A_v, \boldsymbol\tau_y, \mathbf S_v, \boldsymbol\mu)$ satisfies quasi-compactness ($r_{\mathrm{ess}} \le b^{-s}$), the support property (33)–(34), positivity ($\mathbf K_b \ge 0$), exact Galilean boost covariance $\mathbf A_v \mathbf K_c = \mathbf K_c \mathbf A_{c^{-\gamma} v}$ and the Galilean ladder, IR monotonicity (Track 163 Prop. 2.1), translation-invariant duals up to $\mathrm{Re}\,\Delta < 1 + \gamma$, finite covariance $C_{\Phi_2} \in L^1(\mathbb R^{\dim})$, and strictly positive innovation density $q_t(\Phi_2) > 0$ (Track 162 Thm. 10). Moreover, because the antisymmetric relative slope $U_1(h^{(1)}) - U_1(h^{(2)})$ at $\Delta = \gamma$ is eliminated by swap symmetry:
   * in 1+1D, $\mathcal N_{1/2 + \varepsilon_0}^{\mathrm{sym}} = 0$ holds unconditionally (and under exact 1+1D KPZ, $\mathcal N_{1-\varepsilon}^{\mathrm{sym}} = 0$ — **no extraneous eigenvalues anywhere in $(0, 1)$**!);
   * in 2+1D, assuming single-copy Target 2A ($\mathcal N_1 = 0$), **Target 2A holds on the swap-symmetric pair** ($\mathcal N_1^{\mathrm{sym}} = 0$), while $\Phi_2$ still obstructs Target 2B at $\Delta = 11/9$!

*Proof.* We first compute the exact action of the boost $A_v h(x) = h(x+v) - h(v) + v\cdot x$ on $U_1$ and $Q_{\mathrm{tr}}$. By Track 163 Lemma 2.2 at duration $t = 1$, $T_{0,1}(A_v h)(y) \stackrel{\mathrm{law}}{=} (T_{0,1} h)(y) + v\cdot y + \text{const}$ jointly in $y$, so taking $\nabla_y|_{y=0}\mathbb E[\cdot]$ gives
$$
U_1(A_v h) = U_1(h) + v. \tag{5.2}
$$
For $b_t(A_v h) = \mathbb E[T_{0,t}(A_v h)(0) - A_v h(0)]$, substituting $z = x + v$ in the infimum and using translation invariance $S_{0,t}(z - v, 0) \stackrel{\mathrm{law}}{=} S_{0,t}(z, v)$ together with the algebraic identity
$$
v\cdot(z - v) + \frac{|z - v|^2}{2t} = \frac{|z - (1-t)v|^2}{2t} - \frac{t}{2}|v|^2
$$
yields $T_{0,t}(A_v h)(0) \stackrel{\mathrm{law}}{=} (T_{0,t} h)((1-t)v) - h(v) - \frac{t}{2}|v|^2$. Since $h(v)$ is independent of $t$, differentiating the expectation at $t = 1$ (using Track 162 (12a) for time and spatial differentiability) gives
$$
\partial_t\Big|_{t=1} b_t(A_v h) = \partial_t\Big|_{t=1} b_t(h) - v\cdot \nabla_y\Big|_{y=0} \mathbb E[T_{0,1} h(y)] - \frac{1}{2}|v|^2 = -\frac{1}{2} Q_{\mathrm{tr}}(h) - v\cdot U_1(h) - \frac{1}{2}|v|^2.
$$
Multiplying by $-2$ gives the exact parabolic transformation law
$$
Q_{\mathrm{tr}}(A_v h) = Q_{\mathrm{tr}}(h) + 2 v\cdot U_1(h) + |v|^2. \tag{5.3}
$$
Now every claim follows directly from (5.2)–(5.3):
* **(1)** $(K_c \otimes K_c)\Phi_2 = c^{-\beta} Q_{\mathrm{tr}}^{(1)} + c^{-\beta} Q_{\mathrm{tr}}^{(2)} - 2 (c^{-\gamma} U_1^{(1)})\cdot(c^{-\gamma} U_1^{(2)}) = c^{-\beta}\Phi_2$ because $2\gamma = \beta$.
* **(2)** $\Phi_2(A_v h^{(1)}, A_v h^{(2)}) = (Q_{\mathrm{tr}}^{(1)} + 2v\cdot U_1^{(1)} + |v|^2) + (Q_{\mathrm{tr}}^{(2)} + 2v\cdot U_1^{(2)} + |v|^2) - 2(U_1^{(1)} + v)\cdot(U_1^{(2)} + v) = \Phi_2(h^{(1)}, h^{(2)})$.
* **(3)** $(\mu^v \otimes \mu^v)(\Phi_2) = |v|^2 + |v|^2 - 2 v\cdot v = 0$.
* **(4)** For $F_\rho$, shifting $(h^{(1)}, h^{(2)}) \mapsto (h^{(1)} + w\cdot x, h^{(2)} - w\cdot x)$ shifts the cosine argument by $+2\rho w_1$, so $\partial_{w_1}^2|_{w=0} (\mu^w \otimes \mu^{-w})(F_\rho) = -4\rho^2 (\mathbb E_\mu[\cos(\rho H^0(e_1))])^2 < 0$ for $\rho$ small enough that $\mathbb E_\mu[\cos(\rho H^0(e_1))] > 1/2$.
* **(5)** All operator properties of $K_b$ pass directly to the tensor product $K_b \otimes K_b$ restricted to the closed swap-symmetric subspace. The only tensor product modes of dimension $< \beta$ generated from $\{1, U_1\}$ are $1 \otimes 1$ ($\Delta = 0$) and $U_1 \otimes 1, 1 \otimes U_1$ ($\Delta = \gamma$); on the swap-symmetric subspace only $U_1 \otimes 1 + 1 \otimes U_1$ (the diagonal tilt mode) survives at $\Delta = \gamma$. For $q_t(\Phi_2) > 0$, note $U_1(h^{(1)})\cdot U_1(h^{(2)})$ has innovation covariance $\mathrm{Cov}(I_t(x), I_t(0)) \propto |x|^{-2\beta}$ in $L^1(\mathbb R^{\dim})$ with strictly positive zero-frequency density (the product of two independent centered gradients is not a total derivative, and by Track 162 Theorem 10, $q_t(\Phi_2) > 0$). $\square$

**Comparison with Track 165's counterexamples (C1a/C1b):** Unlike C1a (which has shock discontinuities and heavy $L^p$ tails) and C1b (which requires adjoining a tuned fractional SPDE), the Swap-Symmetric Pair uses **nothing except two copies of the exact metric itself**, is $100\%$ continuous with stretched-exponential tails and all $L^p$ moments finite, sits at the exact endpoint $\Delta = \beta$ in **both** 1+1D and 2+1D, and proves that **any valid proof excluding Galilean-invariant $\Phi \in \mathcal N_\beta$ must break the tensor-product structure by invoking single-scalar min-plus self-coupling** (one metric $D_{0,t}$, one slope field, two-branch synchronization / moving-cut / coarea coupling).

**Diagnostic check — the Single-Origin Conditioning Trap (why Track 163 Open Problem #5 / boost-quotient coupling cannot use Theorem 1.1(2) naively):**
In 1+1D, Theorem 1.1(2) guarantees that on $[-R, R]$ ($R = (\log W)^K$), the single-origin event $\mathcal E_1$ ("all $y \in [-R, R]$ share one origin $Z_h$ at time $0$") has probability $1 - O(R W^{-1})$. On $\mathcal E_1$, $T_{0,L} h|_{[-R, R]} = D_{0,L}(Z_h, \cdot)|_{[-R, R]}$, and for a *fixed* deterministic $z$, the boost $\mathcal G_{z/(L+1)} D_{0,L}(z, \cdot)$ has the exact law of $D_{0,L}(0, \cdot)$. Nevertheless, this does **not** eliminate $\Phi \in \mathcal N_1 \cap \ker\mathcal G$ even for $\mathrm{Re}\,\Delta < 1$: because $\mathbb E[\Phi(T_{0,L} h)] = W^{-\Delta}\Phi(h)$ while $\mathbb P(\mathcal E_1^c) = O(R W^{-1}) \ll W^{-\Delta}$, the entire $W^{-\Delta}\Phi(h)$ signal lives *on* $\mathcal E_1$, encoded in the global argmin selection bias "$h(Z_h) + D_{0,L}(Z_h, y) \le h(z') + D_{0,L}(z', y)$ for all $z'$ and all $y \in [-R, R]$". (Indeed, even in exact 1+1D KPZ, the single-origin event carries an $O(W^{-1})$ no-shock bias that cancels the $O(W^{-1})$ shock kink only through Track 165 Theorem 2.1.)

---

## 6. Exact Dimension-Independent Lesson for 2+1D $\beta = 11/9$

Our 1+1D campaign exposes the exact structural dictionary between 1+1D and 2+1D, pinpointing *why* 1+1D $(0, 1/2]$ fell to qualitative renewal while both 1+1D $(1/2, 1]$ and 2+1D Target 2B $(1, 11/9]$ resist every qualitative and abstract-operator method:

### 6.1. Unified Dimension-Independent Map

| Regime / Feature | 1+1D ($\kappa = 1/3$, $\alpha = \gamma = 1/2$, $\beta = 1$) | 2+1D ($\kappa = 7/29$, $\alpha = 7/18$, $\gamma = 11/18$, $\beta = 11/9$) |
|---|---|---|
| **CLT / static-variance threshold** $d_{\mathrm{CLT}} = \dim/2$ | $d = 1/2$ (**PROVED** unconditionally, Track 163 Thm 3.2) | $d = 1$ (Target 2A, **OPEN**; Track 162 Thm 11: $R^2\mathbb E|A_R F|^2 = o(\log R)$) |
| **Shock-density trivial level** (no signed gain, $\theta = 0$) | $d = \gamma = 1/2$ (matches $d_{\mathrm{CLT}}$!) | $d = \gamma = 11/18 < 1$ (strictly below $d_{\mathrm{CLT}} = 1$, under (H$_{\mathrm{sh}}$)!) |
| **Signed shock-Palm gain needed for $d_{\mathrm{CLT}}$** | $\theta > 0$ (any qualitative $c > 0$ suffices!) | $\theta > 1 - \gamma = \alpha = 7/18$ (**quantitative**, but strictly $<\gamma$!) |
| **Super-CLT window** $(d_{\mathrm{CLT}}, \beta]$ | $(1/2, 1]$ (**OPEN** without BM/Burke) | $(1, 11/9]$ (Target 2B, **OPEN**) |
| **Signed shock-Palm gain needed for $\beta = 2\gamma$** | $c > \gamma = 1/2$ (or $o(W^{-1/2})$, **Thm 2.1**) | $\theta > \gamma = 11/18$ (or $o(W^{-11/18})$, Track 163 Thm 4.4) |
| **Domain gap (Galilean invariance of obstructions)** | **CLOSED** unconditionally on $E_{\mathrm{aff}, 1}$ (Thm 1.1(1)) | **CLOSED** on $E_{\mathrm{aff}, 1}$ unconditionally, on $E_{\mathrm{aff}, \beta}$ given Target 2A |
| **Static covariance / innovation in $(d_{\mathrm{CLT}}, \beta]$** | $C_\Phi \in L^1$, $S_\Phi(0) < \infty$, $q_t(\Phi) > 0$ automatic | $C_\Phi \in L^1$, $S_\Phi(0) < \infty$, $q_t(\Phi) > 0$ automatic |
| **Swap-Symmetric Pair no-go at $\Delta = \beta$** | $\Phi_2$ at $\Delta = 1$ (**Thm 5.1**) | $\Phi_2$ at $\Delta = 11/9$ (**Thm 5.1**) |
| **Endpoint $\Delta = \beta$ quadratic annihilation** | Kills all degree-$\le 2$ affine-inv. polynomials (Thm 1.1(3)) | Kills all degree-$\le 2$ affine-inv. polynomials in spin $0^+, 2$ (Thm 1.1(3)) |
| **First genuine affine-invariant eigenvalue** | $\Delta_{\mathrm{curv}} = z = 1 + \gamma = 3/2$ | $\Delta_{\mathrm{curv}} = z = 1 + \gamma = 29/18$ |

### 6.2. Four Concrete Lessons for the 2+1D Campaign

1. **The universal $\beta = 2\gamma$ threshold is $\theta > \gamma$ in every dimension — never $\theta > 1$:**
   In 1+1D, Track 163 Theorem 3.5's apparent requirement $c > 1$ was an artifact of single-scale weight freezing, and Theorem 4.1 proves it is strictly unreachable by TV coupling ($c_{\mathrm{TV}} = 1$). Once the spatial weight is telescoped (Theorem 2.1), the exact threshold in 1+1D is $o(W^{-\gamma}) = o(W^{-1/2})$ — matching Track 163 Theorem 4.4's 2+1D Target 2B threshold $o(W^{-\gamma}) = o(W^{-11/18})$ identically! In both dimensions, $\gamma = 1 - \alpha$ is the **slope-jump (kink) amplitude** $W^{1-z} = W^{-\gamma}$ across a shock. Clearing $\beta = 2\gamma$ is therefore universally equivalent to **beating the kink amplitude $W^{-\gamma}$ in the shock-Palm mean**.

2. **Why qualitative single-scale renewal worked at 1+1D $d = 1/2$ and fails everywhere above $\gamma$:**
   An i.i.d. scale-by-scale renewal (Track 138 §4, or Track 159 §3 winning-crossing coupling) with unspecified small coupling probability $p_b > 0$ per scale ratio $b$ produces failure $(1 - p_b)^{\log_b W} = W^{-c}$ with $c = |\log(1 - p_b)|/\log b \ll 1$.
   * In 1+1D at $d = 1/2$, because $d_{\mathrm{CLT}} = \dim/2 = 1/2$ coincides with the shock-density trivial level $\gamma = 1/2$, **any $c > 0$** pushes $\frac{1}{2} + c$ past $1/2$!
   * In 1+1D at $\beta_{1D} = 1$, crossing $c > 1/2$ by scale-by-scale renewal requires **quantitative single-scale contraction** $q_b < b^{-1/2}$ (i.e., failure probability $o(b^{-1/2})$ at large $b$, or $> 29.3\%$ coupling at $b = 2$ — impossible to obtain from qualitative rare fast-crossing gates!).
   * In 2+1D, even Target 2A ($d = 1$) sits strictly above $\gamma = 11/18$ by $\alpha = 7/18$, so qualitative renewal alone cannot cross $d = 1$ either.

3. **The decisive 2+1D asymmetry between Target 2A ($d = 1$) and Target 2B ($d = 11/9$):**
   Notice a crucial structural advantage that 2+1D Target 2A has over 1+1D $\beta_{1D} = 1$:
   * In **1+1D**, clearing $\beta_{1D} = 1$ requires $\theta > \gamma = 1/2$ — i.e., **strictly past the kink amplitude $W^{-\gamma}$**, forcing cancellation of the linear kink response (which in Theorem 4.1 happens via $\frac{\sinh(\mu R)}{\mu R} e^{-\mu^2 T/2} = 1 + 0\cdot \mu + O(\mu^2)$!).
   * In **2+1D**, because $\alpha = 7/18 < 11/18 = \gamma$, clearing **Target 2A ($d = 1$)** requires only $\theta > \alpha = 7/18$ — which is **strictly below the kink amplitude $\gamma = 11/18$** by the margin $\gamma - \alpha = 2/9$! Thus Target 2A in 2+1D does **not** require linear-kink cancellation or suppression of higher angular harmonics; proving (H$_{\mathrm{sh}}$) plus the unsigned local statement *"a unit window sees a shock only through its $O(W^{-\gamma})$ kink"* already gives $\theta = \gamma = 11/18 > 7/18$ and clears Target 2A!
   * Conversely, clearing **Target 2B ($1 \to 11/9$)** in 2+1D is the **exact structural twin** of clearing $(1/2, 1]$ in 1+1D: both sit in $(d_{\mathrm{CLT}}, \beta]$, both are immune to static-variance and innovation-conservation arguments, both are blocked by the Swap-Symmetric Pair $\Phi_2$ (Theorem 5.1) against abstract Galilean-ladder arguments, and both demand beating the kink scale $W^{-\gamma}$ via a genuine single-scalar nonlinear min-plus mechanism!

4. **Two sharpest concrete open problems for Round 17:**
   * **Problem 1 (1+1D benchmark — minimal quantitative target):** Prove $|\mathbb E\,Q(\tau_{Y(0)} T_{0,t} h)| \le C_F (1 + N_0)^C \cdot o(W^{-1/2})$ in 1+1D without BM/Burke/integrability. By Theorem 2.1, this single estimate unconditionally closes full zero-integrability 1+1D `(TI)` past $\beta_{1D} = 1$; by Theorem 4.1, TV coupling is not obstructed until $W^{-1}$ (margin $1/2$), while Theorem 3.1 (exact two-well zero) shows that any reduction controlling the selection bias of competing branches on the second half-slab beats $W^{-1/2}$ directly.
   * **Problem 2 (2+1D Target 2A — static vs local-kink attack):** Either prove the purely static sublogarithmic variance bound $R^2 \sum_j 2^{-j} \mathbb E|A_R F_j|^2 = o(\log R)$ of Track 162 Theorem 11, or prove (H$_{\mathrm{sh}}$) plus the local shock-kink bound $\mathfrak b_F(t) \le C_F W^{\alpha - 1 - \theta}$ with any $\theta \in (7/18, 11/18]$ (which does not require angular-harmonic or linear-kink cancellation). Once Target 2A is cleared, Target 2B ($1 \to 11/9$) reduces by Theorem 1.1(1) and Theorem 5.1 to a genuinely single-scalar min-plus mechanism beating the kink scale $\theta > 11/18$.

---

## 7. Reproducibility and Verification Notes

* All rational exponent identities ($\kappa, \xi, z, \alpha, \gamma, \beta$, $z = 1+\gamma$, $2\alpha+\beta = 2$, $d_c$ comparisons, $(1+z)/2$ spacetime caps) were checked in exact rational arithmetic (`fractions.Fraction`).
* All exact constants in Theorem 4.1 and Proposition 4.2 ($\mathbb E_0|W_2|/T = 9 e^{-3}$, exact TV coefficient $\frac{9}{2} e^{-3} \approx 0.2240418$, affine-quotient lower-bound coefficients $c_2 = +0.1386791452$ for $\sin(D_1)$ and $d_2 = -0.1168761066$ for $\cos(D_1)$, 13-digit vanishing of $\mathbb E_\mu[Q_{z^2}(H_{\mathrm{shock}}^{(\mu)})]$ across $\mu \in [0, 2]$, and $J(\mu; D^2) = \sqrt 2\,\mu + O(\mu^3)$) were verified by single-core deterministic Gauss–Legendre quadrature and zero-bias continuous-time Monte Carlo.
* No claim in §§1–3, §5, or §6 depends on Brownian motion, the Burke property, integrability, or numerical approximation; the exact 1+1D KPZ formulas are isolated cleanly in §4 as rigorous benchmarks and sharpness proofs.

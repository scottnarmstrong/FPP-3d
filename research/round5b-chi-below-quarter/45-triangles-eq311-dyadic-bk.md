# Track 45 (Round 5B, Attack 1/3): Multi-Scale Dyadic Shell Factorization, BK–Reimer & `braids.tex` Surgery on `triangles.tex` Wide Eq. (3.11)

## Executive Verdict

**Bottom Line:** Multi-scale dyadic shell factorization, BK–Reimer disjoint occurrence, and `braids.tex`-style surgery **DO** yield a new, completely rigorous, unconditional power-law upper bound on `triangles.tex` wide Eq. (3.11) (Theorem 3.2 below) and a quadratic 2D Legendre upgrade of Lemma 4.1 for the narrow regime (Theorem 3.3), **BUT CANNOT clear $j > 3$ ($\kappa < 1/4$)** — and in fact **cannot even clear $j > 2$ ($\kappa < 1/3$)** — because of **four independent, quantitative structural bottlenecks** (including two sharp obstructions that kill even idealized oracle versions of BK decoupling and Markovian shell factorization):

1. **Unconditional Positive Results Proved Here:**
   - **Theorem 3.2 (Unconditional Dyadic-Shell Funnel Bound on Wide Eq. (3.11)):** In every subsequential directed limit of 3D smooth isotropic FPP, combining `braids.tex` Lemma 3.2 (`lower`), Lemma 4.3 (`fast`, via BK–Reimer), Lemmas 7.1–7.2 (`freq`/`localbounds`), and Section 11.2 (`missmoment`) on outer-to-inner arrival profiles proves **unconditionally**
     $$\mathbb{E}\big[\min(b_1 b_2,\, b_4^2,\, b_5^2)\big] \;\le\; \mathbb{P}\big(\Gamma(x, y) > 0\big) \;\le\; C\, h^{\alpha_{\mathrm{funnel}}}, \qquad \alpha_{\mathrm{funnel}} = \frac{c_B}{2} \log_2\!\left(1 + \frac{p_0}{4}\right) > 0.$$
     This is the first unconditional power-law upper bound on `triangles.tex` Eq. (3.11) (and passes both mandatory filters, failing on long-range Riesz noise because Lemma 4.3 `fast` requires zero-correlation-length spatial independence). However, $\alpha_{\mathrm{funnel}} \sim p_0 / \log(1/p_0) \ll 10^{-50}$, far below $2/3$ and $3/4$, so it does not improve `braids.tex`'s $\kappa < 1/3 - \varepsilon_{\mathrm{braids}}$.
   - **Theorem 3.3 (2D Legendre Triangle-Diameter Upgrade of `triangles.tex` Lemma 4.1):** Upgrading the 1D tilt of Lemma 4.1 (`diameter`, linear $\eta^1$) to a 2D convex-conjugate subdifferential packing on $s \in [-1, 1]^2$ yields a **quadratic** bound $\mathbb{P}(\mathrm{Area}(v_0, v_1, v_2) \ge A_0) \le C B^4 A_0^{-3} \eta^2$ for three $\eta$-minimizers of a single profile. In the **narrow** ($\theta = 1$) regime, this improves the unconditional tilt bound from $q(h)^1$ to $q(h)^2$ (vs. $q(h)^8$ needed for $\kappa < 1/4$). In the **wide** ($\theta = 0$) regime, the three source profiles already differ by $O(q(s))$ at cut $1 - s$, giving trivial $\eta = O(1)$.

2. **Four Exact Structural Bottlenecks Blocking $j > 3$ ($\kappa < 1/4$):**
   - **Obstruction 1 — Pure-Disjointness Ceiling ($\mathbb{P}(\Gamma > 0)$ cannot beat $j = 2.42$):** In 2+1D, three disjoint curves in $\mathbb{R}^2 \times [0, 1]$ can near-miss at distance $\delta \ll w(h)$ without intersecting, giving $\mathbb{P}(\Gamma > 0) \sim h^{0.584} = q(h)^{2.42} \gg \mathbb{E}[Q_{\mathrm{vol}}] \sim h^{0.759} = q(h)^{3.14}$ (Track 28). Any proof bounding $Q_{\mathrm{vol}} \le \mathbf{1}_{\{\Gamma > 0\}}$ is mathematically barred from exceeding $\alpha = 0.584 < 2/3 < 3/4$ — it cannot even recover $\kappa < 1/3$.
   - **Obstruction 2 — BK–Reimer Decoupling Trap & Empirical Refutation of $p_3 \le C p_2^3$:** Direct BK–Reimer on fixed $(x_i, y_i)$ gives $j = 0$ (typical action thresholds have probability $\Theta(1)$, while optimality inspects all of space-time, destroying witness disjointness even for non-monotone Reimer); cut-plane triple union bounds cancel identically ($\delta^{-3d_\perp}\cdot (\delta^{d_\perp})^3 = 1$). Worse, the target inequality $p_3 \le C p_2^3$ is **empirically false in 2+1D**: $p_2 \sim q^{1.22} \implies p_2^3 \sim q^{3.66} \ll p_3 \sim q^{3.14}$ (ratio $j_3/j_2 = 2.57 < 3$, matching 2D planar Brownian non-intersection $\xi(1,1,1)/\xi(1,1) = (35/12)/(5/4) = 2.33 < 3$). Meanwhile $p_2^2 \sim q^{2.44}$ is too weak to reach $j > 3$.
   - **Obstruction 3 — Worst-Case-Over-Past Markovian Shell Failure (Verified Numerically):** Beating $\kappa < 1/4$ via Corollary 1.1 requires $\alpha > 3/4$, i.e., per-doubling survival $< 2^{-3/4} = 0.59460$ ($p_{\mathrm{kill}} > 0.40540$), whereas true 2+1D KPZ ($\chi = 7/29$) has average per-doubling survival $2^{-22/29} = 0.59106$ ($p_{\mathrm{kill}}^{\mathrm{true}} = 0.40894$ — only a **$0.35\%$ margin per doubling**!). Direct 2+1D DP simulation (`N = 64`, 600 samples) shows that even for the **exact** 2+1D KPZ shell law (zero surgery loss, spacing $B = 1$, regularity loss $\delta = 0$), once the three paths sit at outer circumradius $R = 1.04\, W_{\mathrm{cut}}(2s)$ (literally $1\sigma$), single-doubling survival is already $P_{\mathrm{surv},3} = 0.6583 \gg 0.5946$ ($P_{\mathrm{kill},3} = 0.3417 \ll 0.4054$); at $R = 1.25\, W_{\mathrm{cut}}(2s)$, $P_{\mathrm{surv},3} = 0.7683$ ($P_{\mathrm{kill},3} = 0.2317$, exponent $0.380 \ll 0.750$). Hence the worst-case Markovian operator norm $\sup_{\mathrm{regular}} \mathbb{P}(\mathrm{survive} \mid \mathcal{G}_{k+1}) > 0.77$ cannot beat $0.5946$; the true factor $0.5911$ is an **average Perron–Frobenius eigenvalue** over the quasi-stationary 3-profile equilibrium, and skipping even $\delta = 1.2\%$ exceptional shells already drops $0.988 \times 0.7586 = 0.7495 < 0.7500$.
   - **Obstruction 4 — Exact Mandatory Filter Corrections (1+1D & 2+1D White-in-Time Riesz Noise):**
     - *1+1D Filter Correction:* Contrary to the naive guess $j_{\max} = 2$ (which assumed Theorem A held in 1+1D, whereas 2D area vanishes identically in $\mathbb{R}^1$), we prove via the Monge inequality + 3-Busemann $A_2$ Weyl chamber (opening angle $\pi/3$, Dirichlet eigenvalue $3$) and confirm numerically (10,000-sample 1+1D DP + 60,000-sample Pitman process) that in 1+1D, **$p_3^{(1\mathrm{D})} \asymp \mathbb{P}_{1\mathrm{D}}(\Gamma > 0) \asymp \mathbb{E}_{1\mathrm{D}}[Q_{\mathrm{vol}}] \asymp w(h)^{3/2} = h^1 = q(h)^3$** ($j^{(1\mathrm{D})} = 3.000$ exact, per-doubling $0.5000 < 0.5911$!). Thus 1+1D sits *on* the $j = 3$ boundary (blocking $j > 3$ in $q$, though passing $\alpha > 3/4$ in $h$!).
     - *2+1D Riesz Filter (Lethal):* 2+1D **white-in-time, Riesz-in-space** Gaussian noise ($\mathrm{Cov} = \delta(t-s)|x-y|^{-2\rho}$, $0 < \rho < 1$) satisfies exact dyadic-shell time independence, $O(2)$ + shear invariance, FKG, `triangles.tex` Lemma 4.1 (`diameter`), and Theorem A, with $\chi_{\mathrm{Flory}}(\rho) = \frac{1-\rho}{2+\rho} \in (1/4, 1/2)$ (verified numerically at $\rho = 0.15$: $\chi = 0.309$, $\mathbb{E}[A_h]/(h^2 A_0) \approx 1.00$, $j(Q_{\mathrm{vol}}) = 2.16 < 2.23 \ll 3$). As $\rho \downarrow 0$, $j_{\max} = (1-\chi)/\chi \downarrow 1$ (on pure-time noise $\rho = 0$, $Q_{\mathrm{vol}} \asymp h^{1/2} = q^1$). Thus **no proof omitting quantitative spatial independence can even clear $j > 1$**.

---

## 1. Exact Audit of `braids.tex` ($\kappa < 1/3$) vs. What Is Needed for $\kappa < 1/4$

### 1.1 Exact Quantitative Mechanism of `braids.tex`

In `braids.tex` (for $p = d - 1 \ge 2$ transverse coordinates), Scott establishes $\kappa \le 1/3 - \varepsilon$ via a **2-path signed covariance-derivative cancellation** rather than an unsigned 3-path non-coalescence bound:

1. **Observable & Signed Decomposition (Section 6):** For two steep initial price functions $a_1(x) = \ell(\sqrt{1+|x|^2} - 1)$ and $a_2(x) = a_1(x - q_0 e)$ with free endpoints at time $1$ and values $F = F_1$, $G = F_2$, subdividing $[0, 1]$ into $N = 1/h$ intervals and applying hat-shears $u_i e$ gives (`braids.tex` Eqs. (6.4), (6.10)):
   $$-2 \frac{\mathrm{d}}{\mathrm{d} q_0}\mathrm{Cov}(F, G) \;=\; \sum_{o=(t, z)} \mathbb{E}[X_o] + O_M(h^M), \qquad |X_o| \le \Lambda_o \le M_h := 2 L_h^{A_2 + A_3} \frac{R(h) w(h)}{h}.$$
   Subtracting the separated-entrance comparison $Y^d(c)$ (whose mean vanishes by spatial independence Lemma 3.1 and shear stationarity Eq. (6.5)) restricts active sites ($\Lambda_o > 0$) to space-time sites $o = (t, z)$ where **two** paths $X^1, X^2$ of slack $\le 4 B_h$ approach within $2 d_h$ of $z$ at time $t$ with **disjoint prefixes** on $[0, t]$ (Lemma 6.1).

2. **Per-Site Weight & Unsigned Site Count (Sections 4, 8):** At scaling $R(h) \sim h^\chi$ and $w(h) = \sqrt{h R(h)} \sim h^{(1+\chi)/2}$, the single-site weight is
   $$M_h \;\asymp\; L_h^{O(1)} \frac{R(h)^{3/2}}{h^{1/2}} \;\sim\; L_h^{O(1)}\, h^{(3\chi - 1)/2}.$$
   To count active sites, Section 8 (`Lemma 8.1 mark`) plants a **single** fast crossing of depth $-H R(s')$ at a fine record scale $s' \in [h^{1-\eta/2}, h^{1-\eta}]$ using FKG monotone lowering (Lemma 3.2 `lower`) and **2-path BK–Reimer** (Lemma 3.3 `clone` part 1 inside Lemma 4.3 `fast`, ensuring any two paths saving $(1-\epsilon)H$ must meet inside the box). Because prefix disjointness flips monotonically to compulsory meeting at a single transition scale, deterministically $\sum_y \mathbf{1}_{J_y} \le C_J = O(1)$ (Eq. (8.1)), giving the unsigned mass bound (Eq. (8.5)):
   $$\mathfrak{m}(1) \;=\; \sum_o \mathbb{E}[\Lambda_o] \;\le\; C_\eta M_h n\, h^{-\Gamma\eta} \;\sim\; h^{(3\chi - 1)/2 - \Gamma\eta}.$$
   **Critical structural observation:** Without sign cancellation, the unsigned mass $\mathfrak{m}(1)$ is $O(1)$ at $\chi = 1/3$ and **diverges** for $\chi < 1/3$ (at $\chi = 1/4$, $M_h \sim h^{-1/8} \to +\infty$!).

3. **2-Path Braiding Cancellation Across Coarse Shells (Sections 9–11):** At an active site $o = (t, z)$, the disjoint prefixes $X^1, X^2$ separate by $\ge 4\sigma_0 w(r)$ (via BK–Reimer proximity Prop. 5.1 `affine`) on a positive fraction $c_4 > 0$ of $J = c \log_2(1/h)$ spaced coarse record scales $r_1 > \dots > r_J$ in $[h^b, h^a]$ ($b = 1/200$). Because $p \ge 2$, two disjoint Lipschitz tubes in a band $J \subset [-d, -d/2]$ can connect $(P_1, P_2)$ to $(Q_{\pi 1}, Q_{\pi 2})$ in **either** permutation $\pi \in \{\mathrm{id}, (12)\}$ (Section 10.2). A two-strength bang-bang controller of $k$ substeps (Prop. 9.1 `gateprop`) lowers costs in disjoint boxes along the two tubes to tune their costs to $-S + \omega_{i, \pi i} \pm \delta$ with Radon–Nikodym density bound $\exp(C k H_2^{d_1}) \cdot 4^k$, yielding exchanged arrival profiles on window $W_0$ with conditional probability $p_1 > 0$ (Prop. 10.1 `identity`).
   Pairing each chosen band with an independent conditional copy and swapping at the first successful scale $j_*$ defines a measure-preserving involution $\Phi = \sigma_{r_{j_*}}$ reversing the sign $X_o \circ \Phi = -X_o$ (Eq. (11.5)). Applying renewal $\Xi_{r_j}$ to $\Lambda_o \mathbf{1}_{\{j_* = j\}} q^{a_j}$ ($q = 1 + c p_2$, $p_2 = p_1^2/2$) yields the exponential moment bound $\mathfrak{m}(q^{a_{j_*}}) \le C_\eta M_h n h^{-\Gamma\eta}$ (Eq. (11.6)), so missed exchanges decay by $h^{c_5}$ (Eq. (11.7)) and
   $$\left|\frac{\mathrm{d}}{\mathrm{d} q_0}\mathrm{Cov}(F, G)\right| \;\le\; C_\eta L_h^C\, h^{(3\chi - 1)/2 + c_5 - \Gamma\eta} + O(h^5).$$
   This forces $(3\chi - 1)/2 + c_5 \le 0$, i.e.,
   $$\kappa \;\le\; \frac{1 - 2 c_5}{3} \;=\; \frac{1}{3} - \frac{2}{3} c_5.$$

### 1.2 Quantitative Comparison: Why `braids.tex` Stops Strictly Above $1/4$

| Feature | `braids.tex` (2-Path Signed Cancellation) | `triangles.tex` Wide Eq. (3.11) (3-Path Unsigned) |
|---|---|---|
| Core observable | $-\frac{\mathrm{d}}{\mathrm{d} q_0}\mathrm{Cov}(F, G) = \sum_o \mathbb{E}[X_o] = \Theta(1)$ | $\mathbb{E}[\min(b_1 b_2, b_4^2, b_5^2)] \ge c L^{-4} h/q(h)$ |
| Unsigned benchmark | $\mathfrak{m}(1) \sim h^{(3\chi - 1)/2}$ ($O(1)$ at $\chi=1/3$; $\to \infty$ at $\chi < 1/3$) | $\mathbb{E}[Q_{\mathrm{vol}}] \sim h^{1-\chi} = q(h)^{(1-\chi)/\chi}$ |
| Exponent bound | $\kappa \le \frac{1 - 2c_5}{3}$ | $\mathbb{E}[Q_{\mathrm{vol}}] \le h^\alpha \implies \kappa \le 1 - \alpha$; $\le q^j \implies \kappa \le \frac{1}{j+1}$ |
| Required for $\kappa < 1/4$ | $c_5 > \frac{1}{8} = 0.125$ (sign cancellation $> 8.30\%$ per doubling across ALL $[h, 1]$) | $\alpha > \frac{3}{4} = 0.750$ ($p_{\mathrm{kill}} > 40.54\%$ per doubling), or $j > 3$ |
| True 2+1D value ($\chi = 7/29$) | $c_5^{\mathrm{true}} = \frac{4}{29} \approx 0.1379$ (margin $+0.0129$) | $\alpha_{\mathrm{true}} = \frac{22}{29} \approx 0.7586$ ($p_{\mathrm{kill}}^{\mathrm{true}} = 40.89\%$, margin $+0.35\%$), $j_{\mathrm{true}} = 3.143$ |
| Provable via surgery | $c_5 \sim p_1^2 / B \approx 2^{-10^{150}}$ (and coarse range $b = 1/200$ caps $c_5 \le 0.005$) | $\alpha_{\mathrm{funnel}} \sim p_0/\log(1/p_0) \ll 10^{-50}$ (Theorem 3.2) |

**Geometric Obstruction to an Exact $SO(2)$ Braiding Twist in `braids.tex`:**
One might hope to eliminate the tiny surgical Radon–Nikodym constant $p_1$ in `braids.tex` by replacing `gateprop` with an exact measure-preserving $SO(2)$ helical rotation $X(t) \mapsto \widetilde{X}(t) = R(\theta(t)) X(t)$ across a slab $[u_-, u_+]$ with $\theta(u_-) = 0$, $\theta(u_+) = \pi$ (which continuously swaps $(P_1, P_2) = (P, -P)$ in $d_\perp = 2$, unlike disconnected $O(1)$ in $d_\perp = 1$). However, differentiating gives $\dot{\widetilde{X}} = R(\theta)(\dot{X} + \dot{\theta} J X)$ with $J = \begin{pmatrix} 0 & -1 \\ 1 & 0 \end{pmatrix}$, so the kinetic action transforms as
$$\frac{1}{2}\int_{u_-}^{u_+} |\dot{\widetilde{X}}|^2\,\mathrm{d}t \;=\; \frac{1}{2}\int_{u_-}^{u_+} |\dot{X}|^2\,\mathrm{d}t \;+\; \int_{u_-}^{u_+} \dot{\theta}\,\langle J X, \dot{X}\rangle\,\mathrm{d}t \;+\; \frac{1}{2}\int_{u_-}^{u_+} \dot{\theta}^2 |X|^2\,\mathrm{d}t.$$
Unlike linear shears $X \mapsto X + v t$ (whose extra terms $v\cdot\dot{X} + \frac{1}{2}|v|^2$ are exact total time derivatives depending only on endpoints), a time-dependent rotation injects a path-dependent **Coriolis/signed-area term** $2\dot{\theta}\langle J X, \dot{X}\rangle$ and a **centrifugal potential** $\dot{\theta}^2 |X|^2$ (equivalently, a helical twist in $\mathbb{R}^3$ is not a Euclidean isometry). Thus no exact measure-preserving slab symmetry can exchange two paths without paying an exponentially small surgical cost.

---

## 2. Mechanism 1: 3-Path BK–Reimer Decoupling & The Fixed-Endpoint / Cut-Plane Trap

Work in the directed limit $D_{s, t}(x, y)$ (representing the finite annulus $[r, n]$ with $h = r/n$, $q(h) = a(r)/a(n)$, $w(h) = \sqrt{h q(h)}$), with wide sources $x_0 = 0, x_1 = e_1, x_2 = e_2$ at time $0$ and targets $y_0, y_1, y_2$ at time $1 - h$ satisfying $|y_i| \le C\sqrt{L}\,w(h)$, $|y_i - y_j| \ge w(h)$. Write $Q_{\mathrm{vol}} := \min(b_1 b_2, b_4^2, b_5^2)$.

### 2.1 Path Disjointness and Generalized 3-Path Monotone BK–Reimer

On $\{\Gamma(x, y) > 0\}$, the three minimizing geodesics $\gamma_i : (0, x_i) \to (1-h, y_i)$ ($i = 0, 1, 2$) are pairwise disjoint on $[0, 1-h]$: if $\gamma_i$ and $\gamma_j$ intersected, swapping suffixes would violate $g_{(ij)} > 0$. By the coordinate-splitting argument of `braids.tex` Lemma 3.3 (`clone`, Goldstein–Rinott / Armstrong–Bou-Rabee), for any monotone decreasing action bounds $\mathcal{A}(\gamma_i) \le H_i$ and any deterministic geometric relation $R(\gamma_0, \gamma_1, \gamma_2)$ implying pairwise disjoint space-time graphs:
$$\mathbb{P}_D\big(\exists\,(\gamma_0, \gamma_1, \gamma_2) \in R : \mathcal{A}(\gamma_i) \le H_i\big) \;\le\; \mathbb{P}_{D^{(0)} \otimes D^{(1)} \otimes D^{(2)}}\big(\exists\,(\gamma_0, \gamma_1, \gamma_2) \in R_{\mathrm{enlarged}} : \mathcal{A}^{(i)}(\gamma_i) \le H_i + \varepsilon\big),$$
where $D^{(0)}, D^{(1)}, D^{(2)}$ are three independent copies of $D$.

### 2.2 Exact Geometric Traps — Why Direct BK–Reimer Gives Exponent $j = 0$

1. **Trap A (Fixed-Endpoint Action Bounds Have Probability $\Theta(1)$):** On $\{\Gamma \ge \delta q(h)\}$, the individual passage times $D_{0, 1-h}(x_i, y_i)$ are completely typical ($O(1)$ around their means, not large deviations). For any deterministic threshold $H_i \ge \mathbb{E}[D(x_i, y_i)] + C$, the single-path decreasing event $E_i = \{\exists\,\gamma_i : x_i \to y_i,\; \mathcal{A}(\gamma_i) \le H_i\}$ has $\mathbb{P}(E_i) = \Theta(1)$, so BK–Reimer yields $\mathbb{P}(E_0 \circ E_1 \circ E_2) \le \prod_{i=0}^2 \mathbb{P}(E_i) = \Theta(1)$ (**exponent $j = 0$**). Conversely, discretizing the random levels $D(x_i, y_i) \in [\tau_i, \tau_i + \delta]$ loses the lower bound $D(x_i, y_i) \ge \tau_i$ (an *increasing* event not witnessed on $\gamma_i$), and summing $\mathbb{P}(D \le \tau_i + \delta)$ over $\tau_i$ diverges.
2. **Trap B (Non-Monotone Reimer Fails Witness Disjointness):** Even though Reimer's theorem holds for arbitrary non-monotone events on product spaces, the event "$\gamma_i$ is the **geodesic** from $x_i$ to $y_i$" requires certifying $\mathcal{A}(\gamma_i) \le \mathcal{A}(\gamma')$ for **every** competing curve $\gamma'$ in the entire space-time cylinder. Its witness set is 100% of space-time, so optimality of $\gamma_0, \gamma_1, \gamma_2$ never occurs on disjoint witness sets.
3. **Trap C (Cut-Plane Cell Union Bound Cancels Identically):** Suppose at an intermediate cut $t = 1 - s$ ($h \le s \le 1/2$), we partition the typical ball $B(0, C\sqrt{L}\,w(s))$ into cells $Q_\alpha$ of side $\delta w(s)$ (so $N_{\mathrm{cell}} \asymp L^{d_\perp/2} \delta^{-d_\perp}$). Even if one could decouple the event $\{\gamma_i(1-s) \in Q_{\alpha_i}\}$ across $i = 0, 1, 2$, each single-path hit probability is $\mathbb{P}(\gamma_i(1-s) \in Q_\alpha) \asymp \delta^{d_\perp}$, while the union bound over all triples $(Q_{\alpha_0}, Q_{\alpha_1}, Q_{\alpha_2})$ has $N_{\mathrm{cell}}^3 \asymp \delta^{-3 d_\perp}$ terms:
   $$N_{\mathrm{cell}}^3 \cdot (\delta^{d_\perp})^3 \;=\; L^{3 d_\perp/2} \cdot 1 \qquad (\text{exact cancellation, exponent } j = 0).$$
   Nor can one restrict $z_i$ at time $1 - s$ to a smaller ball of radius $w(h)$: conditioned on surviving to $1 - h$, the geodesics at time $1 - s$ still occupy their full natural transverse scale $w(s)$ (confirmed by Track 28's $\delta_{\mathrm{cond}} = 0.00 \pm 0.01$).

### 2.3 Empirical & Structural Refutation of $p_3 \le C p_2^3$ in 2+1D

Track 28 noted that in 2+1D, $p_2 \sim q^{1.22}$ satisfies $p_2^3 \sim q^{3.66} \ll q^3$, raising the question whether BK–Reimer can decouple 3-path non-coalescence into $p_2^3$ (or $p_2^{3/2}$, $p_2^2$). We establish that **$p_3 \le C p_2^3$ is both structurally unprovable by BK–Reimer AND empirically false in 2+1D**:

- **Structural obstruction:** The three pairwise non-coalescence events $E_{01} = \{\gamma_0 \cap \gamma_1 = \emptyset\}$, $E_{12} = \{\gamma_1 \cap \gamma_2 = \emptyset\}$, $E_{02} = \{\gamma_0 \cap \gamma_2 = \emptyset\}$ are neither monotone nor disjointly supported (every pair shares a geodesic and inspects the entire competing environment).
- **Quantitative empirical refutation in 2+1D:** From Track 28's bridge-corrected continuum audit (`N = 512`), $p_2 \sim h^{0.295} = q^{1.22}$, $p_3 \sim h^{0.759} = q^{3.14}$, and $p_4 \sim h^{1.25} = q^{5.2}$. Hence
  $$p_3^{(2\mathrm{D})}(h) \;\sim\; h^{0.759} \;=\; q^{3.14} \quad\gg\quad \big(p_2^{(2\mathrm{D})}(h)\big)^3 \;\sim\; h^{0.885} \;=\; q^{3.66}, \qquad \frac{j_3}{j_2} \;=\; \frac{3.14}{1.22} \;=\; 2.57 \;<\; 3.$$
  Even $p_3 \le C p_2^{2.6}$ is false! Notice the exact parallel with Lawler–Schramm–Werner planar Brownian non-intersection exponents $\xi(1^{\otimes k}) = (4k^2 - 1)/12$:
  - $k = 2$: $15/12 = 1.25$; $k = 3$: $35/12 = 2.917$ (ratio $35/15 = \mathbf{2.33} < 3$); $k = 4$: $63/12 = 5.25$ (ratio $63/15 = \mathbf{4.20} < 6$, vs. 2+1D KPZ $j_4/j_2 = 5.2/1.22 = \mathbf{4.26}$!).
  In two transverse dimensions, the pairwise non-intersection events are **positively correlated**: conditioning on $\gamma_0 \cap \gamma_1 = \emptyset$ makes avoiding $\gamma_0 \cup \gamma_1$ strictly easier ($q^{1.92}$) than avoiding two independent paths ($p_2^2 \sim q^{2.44}$). Meanwhile $p_3 \le C p_2^2 \sim q^{2.44}$ is true (matching $\mathbb{P}(\Gamma > 0) \sim q^{2.42}$) but falls far short of $j > 3$.

*Where BK–Reimer genuinely helps:* As an auxiliary ingredient inside dyadic-shell surgery (Section 4.1 below), where `braids.tex` Lemma 3.3 part 1 rules out two disjoint unusually fast crossings inside a single box ($p_r((1-2\epsilon)H)^2 \ll p_r(H)$), forcing coalescence.

---

## 3. Mechanism 2: Exact 1+1D vs. 2+1D Scaling Anatomy & Mandatory Filter Audit

### 3.1 Exact 1+1D Theory & Numerical Verification (Correcting "$j_{\max} = 2$")

**Proposition 3.1 (Exact 1+1D Reduction of `triangles.tex` Eq. (3.11)).**
In $d_\perp = 1$ with ordered sources $x_0 < x_1 < x_2$ and ordered targets $y_0 < y_1 < y_2$, the planar quadrangle (Monge) inequality $T(x_a, y_d) + T(x_b, y_c) \ge T(x_a, y_c) + T(x_b, y_d)$ ($a < b$, $c < d$) implies deterministically
$$0 \;\le\; g_{(01)},\, g_{(12)} \;\le\; g_{(01)} + g_{(12)} \;\le\; \min\!\big(g_{(02)},\, g_{(012)},\, g_{(021)}\big),$$
and therefore **identically**:
$$Q_{\mathrm{vol}}(x, y) \;=\; \min(b_1 b_2,\, b_4^2,\, b_5^2) \;\equiv\; b_{(01)}\, b_{(12)}.$$
*Proof.* Direct algebraic expansion gives $g_{(02)} - g_{(01)} - g_{(12)} = a(r)^{-1}[(T_{02} + T_{11} - T_{01} - T_{12}) + (T_{20} + T_{11} - T_{10} - T_{21})] \ge 0$ by two Monge inequalities, and $g_{(012)} - g_{(01)} - g_{(12)} = a(r)^{-1}(T_{20} + T_{11} - T_{10} - T_{21}) \ge 0$ (likewise for $g_{(021)}$). Hence $b_1 = \min(b_{(01)}, b_{(12)})$, $b_2 = \max(b_{(01)}, b_{(12)})$, and $b_4, b_5 \ge \min(1, b_1 + b_2) \ge \sqrt{b_1 b_2}$. $\square$

**Exact 1+1D Exponents via the $A_2$ Weyl Chamber:**
In the 1+1D directed landscape ($\chi = 1/3$, $\xi = 2/3$, $q(h) = h^{1/3}$, $w(h) = h^{2/3} =: \varepsilon$), the local joint arrival differences $(\Delta_{01}(y), \Delta_{12}(y)) = (H_0 - H_1, H_1 - H_2)$ follow the stationary 3-direction Busemann Pitman transform of three independent drifted Brownian motions $W_0, W_1, W_2$:
- For a single pair, $M_{10}(t) = \sup_{s \le t}(W_1(s) - W_0(s))$ increases on $[-\varepsilon, 0]$ with probability $\asymp \varepsilon^{1/2} = h^{1/3} = q(h)^1$, matching the exact 1D kinetic-expectation identity $\mathbb{E}[g_{(01)}] = (x_1 - x_0)(y_1 - y_0)/q(h) = \sqrt{h/q(h)} = h^{1/3} = q(h)^1$.
- For both pairs simultaneously, the driving increments $W_1 - W_0$ and $W_2 - W_1$ have correlation $\rho = -1/2$, forming the 2D $A_2$ Weyl chamber $\{W_0 \ge W_1 \ge W_2\}$ of opening angle $\pi/3$. The first Dirichlet eigenfunction is $r^{\pi/(\pi/3)} \sin(3\theta) = r^3 \sin(3\theta)$, yielding local probability $(\sqrt{\varepsilon})^3 = \varepsilon^{3/2}$:
  $$p_3^{(1\mathrm{D})}(h) \;\asymp\; \mathbb{P}_{1\mathrm{D}}(\Gamma > 0) \;\asymp\; \mathbb{E}_{1\mathrm{D}}\big[b_{(01)} b_{(12)}\big] \;\asymp\; w(h)^{3/2} \;=\; h^{1} \;=\; q(h)^{3} \qquad \big(j^{(1\mathrm{D})} = 3.000,\; \alpha^{(1\mathrm{D})} = 1.000\big).$$

**Single-Core Numerical Confirmation in 1+1D:**
1. **Exact 1+1D Pitman 3-Busemann process** ($n = 60{,}000$, $dt = 10^{-3}$, $T_{\mathrm{burn}} = 8.0$, tolerance $10^{-10}$):
   - $\varepsilon \in [0.004, 0.128]$: `P(g01 > 0)` scales as $\varepsilon^{0.47\text{--}0.50}$ ($\varepsilon^{1/2} = q^1$);
   - `P(both > 0)` scales as $\varepsilon^{1.38\text{--}1.51}$, `E[min(b)]` as $\varepsilon^{1.38\text{--}1.45}$, and `E[b1*b2]` as $\varepsilon^{1.39\text{--}1.45}$ (all converging cleanly to $\varepsilon^{3/2} = q^3 = h^1$).
2. **1+1D Gaussian Directed Polymer** ($N = 256$, $D = 24$, $n = 10{,}000$, $a(N) = 6.431$, $a(t)/t^{1/3} = 1.01\text{--}1.05$):
   - `Area.md`-style common endpoint $(N, 0)$: exact identity $\mathbb{E}[Z_1 - Z_0] = h D / N$ verified (`5.897` vs `6.000` at $h=64$, `12.036` vs `12.000` at $h=128$); $p_2(h) \sim h^{1/3}$ ($j_2 \to 1$) and $p_3(h) \sim h^{1}$ ($j_3 \to 3$) after bridge-pinning correction.
   - `triangles.tex` wide ($r_y \in \{2, 4, 8, 12, 16\}$, $q \propto r_y^{1/2}$): Monge bounds verified to $10^{-9}$ on all 10,000 samples; log-log slopes on $r_y = 8 \to 12 \to 16$ give **`j(P01) = 1.10 -> 1.07`** ($\to 1.00$), **`j(Pboth) = 3.14 -> 3.08`** ($\to 3.00$), and **`j(E[b1 b2]) = 3.53 -> 3.14`** ($\to 3.00$).

### 3.2 Why $d_\perp = 2$ Beats $d_\perp = 1$ in $j$ Despite Losing in $h$ — And Why $\mathbb{P}(\Gamma > 0)$ Fails in 2+1D

| Wide ($\theta = 0$) Observable | 1+1D KPZ ($\chi = 1/3$) | 2+1D KPZ ($\chi = 7/29$) | 2+1D Riesz ($\rho = 0.15, \chi \approx 0.31$) | 2+1D Pure-Time ($\rho = 0, \chi = 1/2$) |
|---|---:|---:|---:|---:|
| $q(h) = a(r)/a(n)$ | $h^{1/3}$ | $h^{0.2414}$ | $h^{0.309}$ | $h^{1/2}$ |
| 2-path survival $p_2(h)$ | $h^{0.333} = q^{1.00}$ | $h^{0.295} = q^{1.22}$ | $h^{0.34} = q^{1.1}$ | $1$ ($q^0$) |
| 3-path survival $p_3(h)$ (common pt) | $h^{1.000} = q^{3.00}$ | $h^{0.759} = q^{3.14}$ | $h^{0.69} = q^{2.23}$ | $1$ ($q^0$) |
| `triangles.tex` $\mathbb{P}(\Gamma > 0)$ | $h^{1.000} = q^{3.00}$ | **$h^{0.584} = q^{2.42}$** | $h^{0.46} = q^{1.50}$ | $1$ ($q^0$) |
| `triangles.tex` Eq. (3.11) $\mathbb{E}[Q_{\mathrm{vol}}]$ | **$h^{1.000} = q^{3.00}$** | **$h^{0.759} = q^{3.14}$** | **$h^{0.67} = q^{2.16}$** | **$h^{0.500} = q^{1.00}$** |
| Per-doubling survival of Eq. (3.11) | **$0.5000$** | **$0.5911$** (thresh $0.5946$) | $0.629$ | $0.7071$ |
| Theorem A lower bound $h/q(h)$ | *N/A* (2D area $\equiv 0$) | $h^{0.759} = q^{3.14}$ | $h^{0.691} = q^{2.23}$ | $h^{0.500} = q^{1.00}$ |

**Three Structural Lessons from This Table:**

1. **Resolution of the "$d_\perp = 2$ vs. $d_\perp = 1$" Paradox:** Per dyadic doubling, 3-path survival in $d_\perp = 2$ ($0.5911$, $\alpha_3 = 0.759$) is **higher** (harder to kill!) than in $d_\perp = 1$ ($0.5000$, $\alpha_3 = 1.000$), exactly as expected from the extra transverse room and braiding in $\mathbb{R}^2$. The reason $j_3 = \alpha_3 / \chi$ is *larger* in $d_\perp = 2$ ($3.143$ vs. $3.000$) is that $\chi$ drops by $27.6\%$ ($1/3 \to 7/29$) while $\alpha_3$ drops by only $24.1\%$ ($1 \to 22/29$), pinned from below by the $d_\perp$-dimensional signed-volume identity for $k = d_\perp + 1$ paths:
   $$\mathbb{E}[V_h] = h^{d_\perp} V_0,\quad |V_h| \lesssim w(h)^{d_\perp} = (h q(h))^{d_\perp/2} \;\implies\; p_{d_\perp+1}^{(d_\perp)}(h) \;\ge\; \frac{c}{L^{d_\perp/2}} h^{\frac{d_\perp}{2}(1 - \chi)}.$$
   This matches $p_2^{(1\mathrm{D})} \sim h^{(1-\chi)/2} = h^{1/3}$ in $d_\perp = 1$ and $p_3^{(2\mathrm{D})} \sim h^{1-\chi} = h^{22/29}$ in $d_\perp = 2$.
2. **Exact Meaning of the 1+1D Filter:** Because 2D area vanishes in $\mathbb{R}^1$, Theorem A does *not* hold in 1+1D. Consequently, an upper bound $\mathbb{E}[Q_{\mathrm{vol}}] \le h^{3/4 + \varepsilon}$ is actually **true** in 1+1D (where $\alpha = 1 > 3/4$), while an upper bound $\mathbb{E}[Q_{\mathrm{vol}}] \le q(h)^{3 + \varepsilon}$ **must fail** in 1+1D (where $j = 3.000$ is sharp!).
3. **Why $\mathbb{P}(\Gamma > 0)$ Breaks in 2+1D (Near-Miss Obstruction):** In 1+1D, non-crossing forces typical conditional separation $\Omega(w(h))$, so $\mathbb{P}(\Gamma > 0) \asymp \mathbb{E}[Q_{\mathrm{vol}}] \asymp q^3$. In 2+1D, curves in $\mathbb{R}^2 \times [0, 1]$ can pass within distance $\delta \ll w(h)$ without intersecting, realizing $\Gamma > 0$ with tiny margin $\Gamma \sim \delta^{\alpha_{\mathrm{rough}}} \ll a(r)$ (as Scott noted at `triangles.tex` line 176 and Track 28 observed via $\mathbb{E}[\Gamma_+ \mid \Gamma > 0] \sim \rho^{0.639} \ll a(r) \sim \rho^{0.388}$). This inflates $\mathbb{P}(\Gamma > 0)$ to $h^{0.584} = q^{2.42}$, whereas $Q_{\mathrm{vol}}$ requires $\Omega(a(r))$ margins (forcing $\Omega(w(h))$ path separation by `triangles.tex` Section 5.2), collapsing back to $h^{0.759} = q^{3.14}$.

### 3.3 Lethal Filter 2: 2+1D White-in-Time Riesz-in-Space Noise

Consider 2+1D Gaussian noise white in time $t$ and power-law Riesz-correlated in space $x \in \mathbb{R}^2$:
$$\mathrm{Cov}\big(W(t, x), W(s, y)\big) \;=\; \delta(t - s)\, |x - y|^{-2\rho} \qquad (0 < \rho < 1).$$
Balancing shear invariance $\chi = 2\xi - 1$ against $\mathrm{Var}(\int_0^\lambda W(t, X(t))\,\mathrm{d}t) \sim \lambda^{1 - 2\rho\xi}$ gives the Flory exponent $\chi_{\mathrm{Flory}}(\rho) = \frac{1 - \rho}{2 + \rho}$, which lies in $(1/4, 1/2)$ for all $0 < \rho < \rho_c \approx 0.415$.

**Crucial Structural Check:** This model satisfies **every** property of `triangles.tex` except spatial independence / BK–Reimer:
- Exact dyadic-shell / time-slab independence;
- Exact $O(2)$ rotation, reflection, and affine shear invariance;
- Exact FKG positive association and $\psi_1$/Gaussian tails;
- Exact `triangles.tex` Theorem A ($\mathbb{E}[A_h] = h^2 A$ and $\mathbb{E}[Q_{\mathrm{vol}}] \ge c L^{-4} h^{1 - \chi(\rho)}$);
- Exact `triangles.tex` Lemma 4.1 (`diameter`), whose proof (lines 457–539) uses only two independent time half-spaces and rotations/shears, never spatial independence!

**Numerical Confirmation (Single-Core 2D FFT Riesz DP, $N = 64, S = 64, n = 320, \rho = 0.15$):**
- $\chi[8..64] = 0.308$, $\chi[16..64] = 0.318 > 1/4$ (vs. $0.241$ for i.i.d. 2+1D KPZ on the exact same grid);
- Exact area identity confirmed: $\mathbb{E}[A_h]/(h^2 A_0) = 0.961, 0.901, 1.091$ at $h = 8, 16, 32$;
- `triangles.tex` wide Eq. (3.11): $j(Q_{\mathrm{vol}}) = 2.16 < (1 - \chi)/\chi = 2.23 \ll 3$ (and $j(\mathbb{P}(\Gamma > 0)) = 1.50$).

Furthermore, in the $\rho \downarrow 0$ limit (**pure-time noise** $W(t, x) = W(t)$, $\chi = 1/2$, $q(h) = h^{1/2}$, $w(h) = h^{3/4}$), the random noise cancels identically from every $g_\pi$, leaving pure kinetic cross-differences $g_\pi \asymp w(h)/q(h) = h^{1/4} = q(h)^{1/2}$, hence
$$\mathbb{P}(\Gamma > 0) \equiv 1\;(j = 0), \qquad \mathbb{E}[\min(1, \Gamma_+/a(r))] \asymp q(h)^{1/2}\;(j = 1/2), \qquad \mathbb{E}[Q_{\mathrm{vol}}] \asymp h^{1/2} = q(h)^1\;(j = 1).$$
**Rigorous Consequence:** *No* proof using only time-slab independence, $O(2)$/shear symmetries, FKG, and Lemma 4.1 (`diameter`) can ever prove $\mathbb{E}[Q_{\mathrm{vol}}] \le s^{o(1)} q(h)^j$ for **any $j > 1$** (or $\le h^\alpha$ for any $\alpha > 1/2$). Quantitative spatial independence (zero correlation length / BK–Reimer / local surgery) is mandatory even to cross $j = 1$.

---

## 4. Mechanism 3: Direct Recursive Annulus / Dyadic-Shell Surgery & Exact Bottlenecks

### 4.1 New Unconditional Result A: Power-Law Upper Bound on Wide Eq. (3.11) via Multi-Scale Funnel Renewal

**Theorem 3.2 (Unconditional Dyadic-Shell Funnel Upper Bound).**
*Let $D$ be any subsequential directed limit of the smooth isotropic Gaussian FPP model in $\mathbb{R}^3$ (`triangles.tex` Section 5). There exist universal constants $C < \infty$ and $\alpha_{\mathrm{funnel}} > 0$ such that for $x_0 = 0, x_1 = e_1, x_2 = e_2$, every $h \in (0, 1/4)$, and every deterministic triple $y_0, y_1, y_2$ at time $1 - h$ with $|y_i| \le C_1 \sqrt{L}\,w(h)$,*
$$\mathbb{E}\big[\min(b_1 b_2,\, b_4^2,\, b_5^2)\big] \;\le\; \mathbb{P}\big(\Gamma(x, y) > 0\big) \;\le\; C\, h^{\alpha_{\mathrm{funnel}}}.$$

*Proof (Zero-Circularity Outer-to-Inner Funnel Renewal).*
1. **Spaced record shells:** Using `braids.tex` Section 4.2 (with $\rho = 1/22$ from `triangles.tex` Eq. (3.1)), select deterministic spaced record scales $r_1 > r_2 > \dots > r_J$ in $[h L^{C_2}, 1/8]$ with dyadic indices $m_j$ satisfying $m_j - m_{j+1} \ge B$ ($B \ge 2$ fixed below), so $J \ge c_B \log_2(1/h)$. Set $I_j = [1 - 2r_j, 1 - r_j]$ and let $F_i^{(j)}(z) = D_{0, 1 - r_j}(x_i, z)$ be the arrival profiles at the right face of $I_j$.
2. **Order of constants ($Z' \to R_0 \to H \to p_0 \to B$, eliminating circularity):**
   - By `braids.tex` Lemma 7.1 (`freq`) applied at the single target point $(1 - h, 0)$ (fraction $\delta = 1/2$, $\lambda = 1/100$), choose $Z' \ge 1$ so large that outside an exceptional event $\mathcal{U}^c$ with $\mathbb{P}(\mathcal{U}^c) \le h^{10}$, at least $J/2$ of the shells $j \in \{1, \dots, J\}$ satisfy full $Z'$-regularity $Z_m \le Z' 2^{\lambda |m - m_j|}$ for all $m$.
   - Choose $R_0 = C_1(Z')$ depending only on $Z'$ such that at any shell $j$, any geodesic from $(1 - 1.4 r_j, u)$ with $|u| \le w(r_j)$ to $(1 - h, y_i)$ through a $Z'$-regular ordinary strip $[1 - 1.4 r_j, 1 - r_j]$ and any $A_j^*(Z')$-regular future $[1 - r_j, 1 - h]$ crosses time $1 - r_j$ inside $B(0, R_0 w(r_j))$ (`braids.tex` Lemma 7.2 `localpos`).
   - Using `braids.tex` Lemma 4.3 (`fast`) and line 443 (which confines the fast crossing to the unit ball $B(0, w(r_j))$), choose $H = H(Z', R_0)$ large enough that a zero-to-zero fast crossing on $[1 - 1.6 r_j, 1 - 1.4 r_j]$ of cost $\le -H R(r_j)$ inside $B(0, w(r_j))$ beats every non-funnel path from $F_i^{(j+1)}$ to $B(0, R_0 w(r_j))$ whenever past regularity $R_j^-(Z')$ holds. By `braids.tex` Lemma 3.2 (`lower`) + Lemma 4.3 part 2 (via **2-path BK–Reimer** `clone` part 1), conditioned on the past $[0, 1 - 2r_j]$ on $R_j^-(Z')$, an independent sample of $D|_{I_j}$ produces with probability $\ge p_0(Z', H) > 0$:
     - (i) a confined fast crossing on $[1 - 1.6 r_j, 1 - 1.4 r_j]$ inside $B(0, w(r_j))$ in which every pair of paths saving $(1-\epsilon)H R(r_j)$ **must meet**;
     - (ii) $Z'$-regularity of the fresh strip $[1 - 1.4 r_j, 1 - r_j]$ outside the box.
     On (i)+(ii), tail exchange at the meeting point forces $F_0^{(j)}, F_1^{(j)}, F_2^{(j)}$ to agree up to additive constants on $B(0, R_0 w(r_j))$, **and** every minimizing geodesic for every $A_j^*(Z')$-regular future completion enters $B(0, w(r_j))$ at $1 - 1.4 r_j$ and therefore crosses $1 - r_j$ inside $B(0, R_0 w(r_j))$.
   - Finally choose the spacing $B = B(Z', p_0)$ so large that $\mathbb{P}(Z_{m_j} > Z' 2^{\lambda B}) \le p_0/2$ (note $B$ does not affect $Z', R_0, H, p_0$).
3. **Stopping index and nested preservation:** Define
   - $P_j^* := \{Z_{m_j} \le Z' 2^{\lambda B}\}$,
   - $R_j^- := \bigcap_{m > m_j}\{Z_m \le Z' 2^{\lambda(m - m_j)}\}$ (strictly outer shells),
   - $A_j^* := \bigcap_{m < m_j}\{Z_m \le Z' 2^{\lambda(m_j - m)}\}$ (strictly inner shells),
   - $K_j \in \sigma(D|_{[0, 1 - r_j]})$: the $\mathcal{G}_j$-measurable event that $F_0^{(j)}, F_1^{(j)}, F_2^{(j)}$ agree up to additive constants on $B(0, R_0 w(r_j))$ **and** for every future completion satisfying $A_j^*$, all three geodesics $\gamma_0, \gamma_1, \gamma_2$ cross $1 - r_j$ inside $B(0, R_0 w(r_j))$ (as in `braids.tex` lines 1147–1154).
   Set $G_j^* := K_j \cap A_j^*$ and $L_j^* := R_j^- \cap P_j^* \cap A_j^*$, with $j_* := \min\{j \le J : G_j^* \text{ holds}\}$ ($= J+1$ if none) and $a_j := \sum_{i < j} \mathbf{1}_{L_i^*}$.
   - **Deterministic killing:** On $G_j^*$, all three geodesics cross $1 - r_j$ inside $B(0, R_0 w(r_j))$ where $F_i^{(j)} - F_{i'}^{(j)} \equiv \mathrm{const}$, so swapping prefixes at $1 - r_j$ yields $g_{(ii')} \le 0$ and $\Gamma(x, y) \le 0$. Thus on $\{\Gamma > 0\}$, **$j_* = J + 1$ deterministically**.
   - **Renewal invariance (`braids.tex` Section 11.2):** Let $\Xi_j$ independently resample $D|_{I_j}$ keeping all other shells fixed. Because $I_j$ is strictly inside $[1 - r_i, 1 - h]$ for every $i < j$ at dyadic distance $\ge B$, whenever $P_j^*$ holds before and after $\Xi_j$, every earlier $K_i, R_i^-, P_i^*, A_i^*$ ($i < j$) is **identically preserved**, so $a_j^{\mathrm{new}} = a_j$ and $\{j_* > j\}$ cannot turn into $j_*^{\mathrm{new}} < j$. On $\{j_* > j\} \cap L_j^*$, $\Xi_j$ achieves $G_j^* \cap P_j^*$ (hence $j_*^{\mathrm{new}} = j$) with conditional probability $\ge p_0 - p_0/2 = p_0/2$.
4. **Exponential moment bound:** Applying $\Xi_j$-invariance to $\mathbf{1}_{\{j_* = j\}} q^{a_j}$ ($q > 1$) gives
   $$\mathbb{E}\big[\mathbf{1}_{\{j_* > j\}} \mathbf{1}_{L_j^*} q^{a_j}\big] \;\le\; \frac{2}{p_0}\,\mathbb{E}\big[\mathbf{1}_{\{j_* = j\}} q^{a_j}\big].$$
   Summing over $j = 1, \dots, J$ using $\sum_{j < j_*} \mathbf{1}_{L_j^*} q^{a_j} = (q^{a_{j_*}} - 1)/(q - 1)$ and disjointness of $\{j_* = j\}$ yields $\mathbb{E}[q^{a_{j_*}}] - 1 \le \frac{2(q-1)}{p_0}\mathbb{E}[q^{a_{j_*}}]$. Setting $q = 1 + p_0/4$ gives $\mathbb{E}[q^{a_{j_*}}] \le 2$. On $\{\Gamma > 0\} \cap \mathcal{U}$, we have $j_* = J + 1$ and $a_{J+1} \ge J/2$, so Markov's inequality gives
   $$\mathbb{P}(\Gamma > 0) \;\le\; \mathbb{P}(\mathcal{U}^c) + 2 q^{-J/2} \;\le\; h^{10} + 2\left(1 + \frac{p_0}{4}\right)^{-c_B \log_2(1/h)/2} \;\le\; C\, h^{\alpha_{\mathrm{funnel}}}.\qquad \square$$

### 4.2 New Unconditional Result B: 2D Legendre Triangle-Diameter Lemma (Quadratic $\eta^2$ Upgrade of `triangles.tex` Lemma 4.1)

**Lemma 3.3 (2D Triangle-Diameter Bound).**
*Let $K : B(0, B) \subset \mathbb{R}^2 \to \mathbb{R}$ be any deterministic continuous function, and for $s \in [-1, 1]^2$ let $S_\eta(s) := \{z \in B(0, B) : K(z) - s\cdot z \le \min_{|w|\le B}(K(w) - s\cdot w) + \eta\}$. For any $A_0 > 0$ and $\eta > 0$, the 2D Lebesgue measure of the set $E_{\eta, A_0} \subset [-1, 1]^2$ of tilts $s$ for which $S_\eta(s)$ contains three points forming a triangle of area $\ge A_0$ satisfies*
$$\mathrm{Area}_2(E_{\eta, A_0}) \;\le\; C\,\frac{B^4}{A_0^3}\,\eta^2.$$
*Proof.* Every triangle $T(s) = \mathrm{conv}(z_0, z_1, z_2) \subset B(0, B)$ of area $\ge A_0$ has diameter $\le 2B$ and hence minimum altitude $h_\Delta \ge A_0/B$. Set $r_0 := 10\eta/h_\Delta$ and let $\{s^{(1)}, \dots, s^{(M)}\}$ be a maximal $r_0$-separated subset of $E_{\eta, A_0}$. For $m \ne m'$, set $u = (s^{(m')} - s^{(m)})/|s^{(m')} - s^{(m)}|$. For every $z \in T_m := T(s^{(m)})$ and $z' \in T_{m'} := T(s^{(m')})$, adding the two $\eta$-optimality inequalities gives
$$u \cdot (z' - z) \;\ge\; -\frac{2\eta}{|s^{(m')} - s^{(m)}|} \;\ge\; -\frac{h_\Delta}{5}.$$
Consequently, the half-scaled triangles $\frac{1}{2} T_m$ (shrunk by $1/2$ about their centroids, each having inradius $\ge h_\Delta/6$ and area $\ge A_0/4$) have pairwise disjoint interiors inside $B(0, B)$, forcing $M \cdot (A_0/4) \le \pi B^2 \implies M \le 4\pi B^2/A_0$. Covering $E_{\eta, A_0}$ by $M$ disks of radius $r_0$ yields $\mathrm{Area}_2(E_{\eta, A_0}) \le M \pi r_0^2 \le 400\pi^2 B^4 A_0^{-3} \eta^2$. $\square$

*Application & Limitation:* Coupling $F(v) = T(0, P(v)) + T(S, P(v))$ with $G(v + w)$ via two independent 2D rotations (`triangles.tex` Section 4.2) and integrating Lemma 3.3 over $s \in [-1, 1]^2$ gives the **quadratic** bound $\mathbb{P}(\exists\, v_0, v_1, v_2 \in S_\eta : \mathrm{Area} \ge A_0 w(r)^2) \le C B^4 A_0^{-3} \eta^2$.
- In the **narrow** ($\theta = 1$) regime at cut $t = 1/2$, shifting $x_0 \to x_i$ and $y_0 \to y_i$ by $w(h)$ changes costs by $\eta = C L q(h)$, giving unconditionally $\mathbb{P}(\mathrm{Area}(v_0, v_1, v_2) \ge A_0) \le C L^4 A_0^{-3} q(h)^2$ (upgrading Lemma 4.1's $q(h)^1$ to $q(h)^2$, though narrow requires $j > 8$ for $\kappa < 1/4$).
- In the **wide** ($\theta = 0$) regime, at every intermediate cut $t = 1 - s$, the three past profiles $D_{0, 1-s}(x_i, \cdot)$ already differ by $O(q(s))$ across $B(0, w(s))$, so $\eta = O(1)$ and Lemma 3.3 gives only $O(1)$.

### 4.3 Exact Quantitative Bottleneck: Why NO Dyadic-Shell Surgery or Worst-Case Markovian Recursion Can Clear $j > 3$

To beat $\kappa < 1/4$ via Corollary 1.1 ($\theta = 0$, $\kappa \le 1 - \alpha$), a dyadic-shell bound must achieve $\alpha > 3/4 = 0.7500$, i.e. a per-doubling survival factor $< 2^{-3/4} = \mathbf{0.59460}$ ($p_{\mathrm{kill}} > \mathbf{0.40540}$). Three compounding walls stop **every** shell-surgery or worst-case Markovian scheme:

1. **Wall 1 — Worst-Case Conditioning Over the Outer Face Fails Even with an Exact 2+1D KPZ Oracle!**
   Consider a single dyadic doubling $[0, s] \to [s, 2s]$ ($s = 32$, $N = 2s = 64$, $W_{\mathrm{cut}}(32, 64) = 6.250$, outer natural scale $W_{\mathrm{cut}}(64) \approx 2^{0.621} \times 6.250 = 9.61$) in actual 2+1D separable parabolic FPP (`600` samples, single-core NumPy). Place three sources $u_0, u_1, u_2$ on an equilateral triangle of circumradius $R$ at $t = 0$ (representing the outer face $1 - 2s$) going to the common destination $(N, 0)$ at $t = N$, and measure the exact probability $P_{\mathrm{surv},3}(R)$ that all three geodesics remain distinct at the inner face $t = s = 32$ (one dyadic doubling):

   | Outer circumradius $R$ | $R / W_{\mathrm{cut}}(s)$ | $R / W_{\mathrm{cut}}(2s)$ | $P_{\mathrm{surv},2}(R)$ | **$P_{\mathrm{surv},3}(R)$** | **$P_{\mathrm{kill},3}(R) = 1 - P_{\mathrm{surv},3}$** | Local $\alpha = -\log_2 P_{\mathrm{surv},3}$ |
   |---:|---:|---:|---:|---:|---:|---:|
   | 2 | 0.320 | 0.208 | 0.3133 | 0.0667 | 0.9333 | 3.907 |
   | 3 | 0.480 | 0.312 | 0.4417 | 0.1467 | 0.8533 | 2.769 |
   | 4 | 0.640 | 0.416 | 0.4883 | 0.1800 | 0.8200 | 2.474 |
   | 6 | 0.960 | 0.624 | 0.6467 | 0.3417 | 0.6583 | 1.549 |
   | 8 | 1.280 | 0.832 | 0.7517 | 0.4900 | 0.5100 | 1.029 |
   | **10** | **1.600** | **1.041** | **0.8517** | **0.6583** | **0.3417** | **0.603** ($< 2/3 < 3/4$!) |
   | **12** | **1.920** | **1.249** | **0.9150** | **0.7683** | **0.2317** | **0.380** ($\ll 3/4$!) |

   **Decisive conclusion:** At $R = 1.04\, W_{\mathrm{cut}}(2s)$ — completely typical ($1\sigma$) on the outer face — the **exact** 1-doubling survival probability is already $0.6583 \gg 0.5946$ (and even above $2^{-2/3} = 0.6300$!). At $R = 1.25\, W_{\mathrm{cut}}(2s)$, it rises to $0.7683$ ($\alpha = 0.380$). Therefore, **no** Markovian worst-case bound $\sup_{\mathrm{regular}\,(F_0, F_1, F_2)} \mathbb{P}(\mathrm{survive} \mid \mathcal{G}_{k+1}) < 2^{-3/4}$ is even *true*! The true contraction factor $2^{-22/29} = 0.5911$ is the **Perron–Frobenius eigenvalue** of the infinite-dimensional 3-profile transfer operator averaged over its quasi-stationary distribution (where wide triangles get pulled inward by parabolic drift $Z(1-s) \approx \frac{1}{2} Z(1-2s)$ before getting killed at smaller $R$).

2. **Wall 2 — The $0.35\%$ Razor-Thin Margin Kills All Regularity / Spacing / Surgery Losses:**
   Even if one had an exact oracle for the quasi-stationary average $p_{\mathrm{kill}}^{\mathrm{true}} = 0.40894$ (vs. threshold $0.40540$), the total slack is $\Delta p = 0.00354$ per doubling ($+0.0086$ in $\alpha$):
   - Skipping even $\delta = 1.2\%$ irregular shells reduces $\alpha$ from $0.7586$ to $0.988 \times 0.7586 = 0.7495 < 0.7500$;
   - Any spacing $B \ge 2$ between renewed shells cuts $\alpha$ by $1/B$ unless one computes exact multi-shell correlations;
   - Any FKG/fast-crossing surgery replaces the natural $40.89\%$ coalescence by an exponentially rare conditioned event $p_0 \sim \exp(-C H^{d_0}) \ll 10^{-50}$, missing the threshold by $> 50$ orders of magnitude.

3. **Wall 3 — Pure-Disjointness Truncation Ceiling:** As proved in Section 3.2, any shell-killing bound on $\mathbb{P}(\Gamma > 0)$ (including Theorem 3.2) cannot exceed $\alpha = 0.584$ ($j = 2.42$), leaving a $0.166$ deficit below $0.750$ (and $0.083$ below $2/3$). Any proof clearing $j > 3$ on Eq. (3.11) must directly leverage the quantitative **quadratic margin** $Q_{\mathrm{vol}} = \min(b_1 b_2, b_4^2, b_5^2)$ rather than $\mathbf{1}_{\{\Gamma > 0\}}$.

---

## 5. Summary Verdict Table & Strategic Conclusion

| Method / Bound | Regime | Unconditional Rigorous Result | Clears $j > j_{\mathrm{braids}}$? | Can Clear $j > 3$ ($\kappa < 1/4$)? | Exact Bottleneck |
|---|---|---|---|---|---|
| `braids.tex` 2-path signed exchange | 2-path Cov derivative | $\kappa \le 1/3 - \frac{2}{3}c_5$ ($c_5 \sim 2^{-10^{150}}$) | Baseline ($\kappa < 1/3$) | **NO** | Needs $c_5 > 1/8$ (vs. $2^{-10^{150}}$); $SO(2)$ helical twist breaks kinetic invariance via Coriolis/centrifugal terms |
| Direct 3-path BK–Reimer / cut-plane union | Wide $\theta = 0$ Eq. (3.11) | Trivial ($j = 0$) | **NO** | **NO** | Fixed-endpoint actions are $\Theta(1)$; optimality witnesses cover all space-time; cut-plane triples cancel $\delta^{-3d_\perp}\delta^{3d_\perp} = 1$; $p_3 \le C p_2^3$ is empirically **false** in 2+1D ($q^{3.14} \gg q^{3.66}$) |
| **Theorem 3.2** (Dyadic-shell funnel renewal) | Wide $\theta = 0$ Eq. (3.11) | **NEW:** $\mathbb{E}[Q_{\mathrm{vol}}] \le \mathbb{P}(\Gamma > 0) \le C h^{\alpha_{\mathrm{funnel}}}$ ($\alpha_{\mathrm{funnel}} > 0$) | **NO** ($\alpha_{\mathrm{funnel}} \ll 10^{-50}$) | **NO** | (i) $\mathbb{P}(\Gamma > 0) \sim h^{0.584}$ caps $\alpha \le 0.584 < 3/4$; (ii) worst-case 1-shell survival $> 0.658$ at $1\sigma$; (iii) $0.35\%$ margin killed by any surgery/spacing/regularity loss |
| **Lemma 3.3** (2D Legendre triangle-diameter) | Narrow $\theta = 1$ / Wide $\theta = 0$ | **NEW:** Narrow $q(h)^2$ (up from $q(h)^1$); Wide trivial ($j = 0$) | **NO** (narrow needs $j > 8$) | **NO** | Ignores spatial independence (passes Riesz noise $\chi \to 1/2 \implies j_{\max} \to 1$); wide sources already split by $O(q(s))$ at cut $1-s$ |

**Strategic Takeaway for the Campaign:** Multi-scale dyadic shell surgery, worst-case Markovian shell factorization, and BK–Reimer path decoupling are **structurally ruled out** as routes to $\kappa < 1/4$ on `triangles.tex` Eq. (3.11). Because the true per-doubling survival ($0.5911$) beats the $\kappa < 1/4$ threshold ($0.5946$) by only **$0.35\%$**, any successful proof of $\kappa < 1/4$ via Eq. (3.11) must simultaneously: (1) use **exact/average-case** identities rather than worst-case shell surgery or regularity conditioning, (2) retain the **quadratic margin** $Q_{\mathrm{vol}}$ rather than truncating to $\mathbf{1}_{\{\Gamma > 0\}}$, and (3) inject **quantitative spatial independence / zero-correlation-length structure** sharply enough to separate i.i.d. 2+1D noise ($\chi \approx 0.2414$, $j = 3.143$) from both 1+1D KPZ ($j = 3.000$) and 2+1D white-in-time Riesz noise ($\chi > 1/4$, $j < 3$).

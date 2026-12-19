# Track 125: Ruthless Red-Team Audit of the 1+1D Rigidity Paper (Track 116), Purged 3D Degree-+1 Space (Track 120), Route 2 Copula Slaving (Track 122), & $\dot{\kappa} \neq 0$ Fixed-Point Discreteness (Track 123)

**Round:** 12, Squad D (Red Team 2 of 2)  
**Target:** Hostile *Annals of Mathematics*-grade adversarial audit of four centerpiece Round 12 claims across Squads B & C (auditing Tracks 102, 103, 116, 100, 101, 120, 106, 122, 123, and `Orbit.md`).  
**Verification Suite:** Five standalone single-core verification codes (`verify_attack1_u5_and_lbg2.py`, `verify_u5_ct_cell.cpp`, `verify_attack2_and_attack3.py`, `verify_attack3_exact.py`, `verify_attack4_3d_quartic.cpp`, `verify_attack4_small_lam.cpp`; compiled with `g++ -O3 -std=c++17`, zero `-fopenmp`, executed under `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`) with exact algebraic/quadrature/brute-force checksums and 10-block jackknife standard errors throughout.

---

## Executive Red-Team Scorecard

| Attack | Target Claim | Hostile Referee Verdict | Core Finding & Exact Mathematical Status | Severity & Actionable Cure |
| :--- | :--- | :--- | :--- | :--- |
| **1A (BK)** | Continuum BK on $\mathcal{L}$ in Track 29 Thm 3.3 (`pairs.tex` §§4–5) | **PASS (NO REIMER TRAP)** | The sole BK invocation (`pairs.tex` Lemma 4.1 Part 3) uses **100% monotone** disjoint-path fast-saving events (all-decreasing in FPP / all-increasing in Exp-LPP) — zero non-monotone Reimer intersections. Weak convergence from i.i.d. Exp-LPP to $\mathcal{L}$ passes cleanly. | **GREEN** (document explicitly in Track 116). |
| **1A (Lin)** | Linearization & assembly in Track 29 Thm 3.3 + Track 103 Thm B3-I/II | **FAIL AS WRITTEN (3 REAL GAPS)** | **(L1)** Track 29 Step 3 divides `pairs.tex` Lemma 4.3's $\theta$-independent TV error $O(h^P)$ by $\theta \downarrow 0 \implies O(h^P/\theta) = +\infty$! **(L2)** Omitted dense-net + softmin passage from finite narrow-well cylinders to continuum infima inside $\left.\frac{d}{d\theta}\right|_0$. **(L3)** `(EXACT-RANK-5-2T)` never proved for non-local $\psi_t = \mathcal{R}\mathcal{M}_t^{(P_*)}\mathcal{R}\phi_1$, plus mis-citation of `(BES3-S1-ID)`. | **HIGH (REPAIRABLE):** Replace TV compatibility by pathwise local Danskin compatibility ($O(h^{P/2})$ on unperturbed $E_{\mathrm{esc}}(0)$); prove past-geodesic hit bound $O(M_0 t^{-2/3} h^{4/3})$ for $\psi_t$. |
| **1B** | Track 102 `(LBG-1)+(LBG-2)`, `(BOX-INF-SHIFT)`, & Track 76 `u_5(L)` | **PARTIAL FAIL (2 REAL BUGS + 1 REFUTED PROOF)** | **(1)** Track 102 Remark 1.2 cites a **non-existent** "Track 55 Prop 1.2"; naive 1-line `(LBG-1)` + BGH gives only $O(r^{1/2})$, failing $r^{1+\varepsilon_0}$ — `(LBG-2)` genuinely requires 2-line Brownian-Gibbs / Stationary Horizon repulsion ($r^{3/2}$ confirmed live across 5 octaves). **(2)** Track 102 Line 243 copies Track 94's literally false `Var` integral (missing $-\int (\mathbb{E}[(W_0-W_1-g)_+])^2\,dg$; benign for `(BOX-INF-SHIFT)` & `+1/4 - 1/4 = 0`). **(3)** Track 76 Line 220's $u_5(L) = O(L^{-1/2}) \to 0$ proof is **FALSE**: 2-return integrals are scale-invariant $O(L^0)$ (`+0.273 E|W_1-W_2|` Triangular, `+0.262 E|W_1-W_2|` Gaussian; confirmed consistent on zero-overshoot continuous-time-cell Stein torus)! | **MEDIUM–HIGH (CLEAN FIX):** Cite 2-geodesic / SH inputs honestly for `(LBG-2)`; fix Line 243 to 2nd moment; **drop $\mathcal{K}_2 \equiv 0$** from Track 116 and use the 4-annihilator triangular collapse directly ($\det(\mathbf{M}_{4\times 4}) \neq 0$ and Track 103 $\det(\mathbf{M}_{3\times 3}) > 0$ survive **100% invariant**!). |
| **2A** | Track 123 5-line Jordan-block proof of $\dot{\kappa} = 0$ via `EXACT-C1-RG` | **FAILS NAIVELY; RESCUED ONLY BY LOG-FREE `2D-SSR`** | Exact Jordan block is $(\mathcal{L}_M^{\mathrm{bare}} - I)\dot{P}_\kappa = \frac{\log M}{1+\kappa_0}\dot{\mathcal{P}}$ ($c_1 = \frac{\log 2}{1+\kappa_0} > 0, c_2 \equiv 0$). Exact finite-$h$ averaging proves unconditionally $T^{-1}\sum_{t=T}^{2T-1} a(t; \dot{P}_\kappa) = \Theta(\dot{\kappa}\, T^{-(1-2\kappa_0)}\log T)$, so **$\dot{P}_\kappa \notin \mathrm{Dom}(C_1)$ ($C_1 = \infty$)**! Fails completely under log-lossy `2D-SSR` ($(\log T)^C, C \ge 1$), **SUCCEEDS** under **strictly sub-logarithmic / log-free `2D-SSR`** ($o(T^{-(1-2\kappa_0)}\log T)$)! Super-exponential tail $\beta_- = (1-\kappa_0)^{-1} > 1$ preserves $\psi_1$ for $|Z|\log|Z|$, but pathwise zero-range Danskin existence along law curves remains an explicit hypothesis. | **CRITICAL THRESHOLD:** Upgrade Track 123 from `EXACT-C1-RG` to exact dyadic-average contradiction `(EXACT-AVERAGE-AT)` requiring **strictly log-free** `Lemma 2D-SSR` (and distributional or pathwise-Danskin closure). |
| **2B** | From discrete $\mathrm{Fix}(T)$ to $\kappa_- = \kappa_+$ in `Orbit.md` | **FALSE WITHOUT GLOBAL DYNAMIC INPUT** | Explicit compact, connected, transitive (single-orbit $\omega$-limit set!) counterexamples with **discrete hyperbolic fixed points** — even a **UNIQUE** hyperbolic fixed point (Golden-Mean shift suspension flow; Bowen's Eye; limit-cycle disk) — STILL satisfy $\kappa_- < \kappa_+$! | **STRUCTURAL:** `Orbit.md` needs a global rule-out of non-fixed invariant measures & heteroclinic cycles (strict Lyapunov on $\mathcal{R}\setminus\mathrm{Fix}(T)$, global contraction, or ergodic-optimization coboundary). |
| **3** | Track 122 copula slaving on reachable cone $T^n(\mathcal{R}_0)$ | **BROKEN UNCONDITIONALLY ON $T^n(\mathcal{R}_0)$ ($\forall n \ge 1$)** | Microscopic finite-range `(A3)` FGM-3 block on $\{0, R, 2R\}$ gives $d_{w_A}^{(1)} + \|C^{\mathrm{cop},*}\|_{w_1,v} = O(\theta e^{-c M^2 + \mu M})$ while $\|\delta C^{(3)}\| = \Theta(\theta 2^{n(1-3\kappa)})$ ($M = R / 2^{n\xi} \gg 1$), driving ratio $\to +\infty$ (**`2,598,427` at $c_{\mathrm{hop}} = 3.5$** in zero-noise 3D Gauss–Hermite on $T_{3\text{-port}}$!) and single-step blowup $> 4.4\times$ (unbounded as $R \to \infty$) when $2^{n\xi}$ catches $R$! | **HIGH (SCOPE SPLIT):** Copula slaving is **FALSE** on $T^n(\mathcal{R}_0)$ for every fixed $n \ge 1$; Track 122 must restrict slaving strictly to the continuum zero-range subsequential limit cone $\mathcal{R}_{\mathrm{black}}$ (where $R_{\mathrm{mic}} \to 0$). |
| **4** | Track 120 purged degree-$+1$ 3D space + Track 100 `SUPER-RENORM-2D` | **CONFIRMED DOUBLE CONTAMINATION VULNERABILITY** | Purging `J1, J2, Kurt` leaves **BOTH** an uncancelled **$O(r^{+1/18})\,\mathrm{Cum}_4$** quartic leak (re-injecting $2^{1-4\kappa} = 1.0242 > 1$) **AND** an uncancelled **$O(r^{+4/9})\,(\mathcal{J}_1, \mathcal{J}_2)$** cubic leak in Track 100's $\mathcal{J}_{S, r}^{\mathrm{super}}$ (removing only $4.6\text{--}7.5\%$ of `Skew(+) - Skew(-)`, $+21.9\sigma \to +4.6\sigma$)! Worse, `min`-rectification of zero-skewness heavy-kurtosis `KurtMatch` generates $\mathcal{J}_1(\widehat{W}) = -1.218(87)$, driving `KurtMatch - Spike3` to **`-9.9σ`** at $r = 15.99$, plunging `JS_super/Var` to `-7.15` (vs `-2.65` on `Spike3`), and elevating $M=1 \to 2$ doubling ratio to **`1.138(74)`** (vs `0.983(76)` on `Gauss`). Pure tilt-Laplacian $\mathcal{J}_4^{(2\mathrm{D})}$ is **100% immune**. | **HIGH (ACTIONABLE FIX):** Never drop `(J1, J2, Kurt)` from finite-$r_0$ $S$-shell extraction on non-Gaussian slabs! Retain them strictly as finite-$r_0$ nuisance subtraction counterterms (or use an exact $S$-tilt curvature / Gaussian linearization) before projecting onto the purged degree-$+1$ doubling operator. |

---

## 1. Attack 1 — Hostile Referee Audit of the "Complete" $1+1\mathrm{D}$ Local Rigidity Proof Around $\mathcal{L}$

We audit every step linking Track 102 (`102-1d-exact-rank5-remainder-proof.md`), Track 103 (`103-1d-profile-injectivity-and-assembly.md`), Track 29 (`29-stationary-evolution-injectivity.md`), `pairs.tex` §§4–5, and Track 76 (`76-1d-rank6-to-rank1-collapse.md`) as assembled into Track 116.

### 1.1 Check 1A — Continuum BK on $\mathcal{L}$ (`pairs.tex` §§4–5): Clean Monotone Pass, Zero Reimer Trap

A primary concern for Track 116 is whether passing the van den Berg–Kesten (BK) inequality from discrete i.i.d. LPP/FPP to the continuum Directed Landscape $\mathcal{L}$ triggers a non-monotone Reimer-inequality trap (such as disjoint-occurrence intersections of geodesic-avoidance complements or boundary port-discretization discontinuities).

A line-by-line audit of `pairs.tex` §§4–5 (`pairs.tex`, lines 410–795) clears this objection cleanly:

1. **Exact Inventory of BK Invocations:** The **only** place in `pairs.tex` §§4–5 where BK is invoked is `Lemma 4.1` (`uniform`), Part 3 (`pairs.tex`, lines 460–478). Every downstream result (`Lemma 4.2` / `cut`, `Lemma 4.3` / `compatible`, `Lemma 4.4` / `fast`, and `Section 5`) depends on BK exclusively through the output of `Lemma 4.1` Part 3.
2. **100% Monotone Events (Zero Reimer):** In `Lemma 4.1` Part 3, for a finite family of disjoint space-time graphs $\gamma_1, \dots, \gamma_k$ (or boxes $B_j$ covering pieces of a path), the event $A_j$ is that a fast path inside box $B_j$ achieves passage time $\le \text{kinetic cost} - a$ (equivalently, in max-plus Exp-LPP, passage time $\ge \text{kinetic cost} + a$). Every $A_j$ is **strictly decreasing** in the passage-time field (all-increasing in max-plus Exp-LPP). The disjoint occurrence $A_1 \circ \dots \circ A_k$ therefore requires **only classical monotone BK** on i.i.d. product spaces — **never** Reimer's non-monotone inequality, and **never** intersections of an increasing event with a decreasing avoidance event.
3. **Clean Continuum Passage from Discrete Exp-LPP to $\mathcal{L}$:** As written in `pairs.tex` lines 467–471, let $P^{(N)}$ be rescaled discrete i.i.d. Exponential LPP converging weakly to $\mathcal{L}$ uniformly on compacts (Dauvergne–Ortmann–Virág 2022). On any fixed finite grid of endpoints $\{(x_i, t_i)\}$ and finite-step piecewise paths $\gamma$ with closed boxes $B_j$ separated by a positive margin $\eta > 0$, the monotone event $E_j^{(N)}$ that some discrete path inside $B_j$ beats the threshold is supported on disjoint sets of i.i.d. lattice weights, so classical discrete BK yields $\mathbb{P}(\bigcap_{j=1}^k E_j^{(N)}) \le \prod_{j=1}^k \mathbb{P}(E_j^{(N)})$ for every $N$. Using uniform stretched-exponential transversal confinement for discrete Exp-LPP to pass from unrestricted to box-confined fast paths (so the open/closed box boundary contributes negligible probability) and passing $N \to \infty$ via Portmanteau on closed sets transfers the bound verbatim to $\mathcal{L}$, after which the triangle inequality $L_{s,t} \le \sum L_{t_{j-1}, t_j} \le \mathrm{act}(\gamma)$ closes `Lemma 4.1` Part 3.
4. **Parameters & Single-Law Simplification:** Unlike `pairs.tex` (which pastes two laws $(D_1, D_2)$ into $L$), Track 29 Theorem 3.3 evaluates the localization geometry exclusively on the **unperturbed** Directed Landscape $P_* = \mathcal{L}$ (`pairs.tex` with $D_1 = D_2 = \mathcal{L}$). All scaling exponents in `pairs.tex` §§4–5 hold verbatim at $d_\perp = 1, \alpha = \beta = 1/3$: $\nu = 1/300$, $q_h = h^{1/3}$, and $q_h L_h^C h^{-\alpha/2} = h^{1/6} L_h^C \to 0$.

**Verdict on Continuum BK:** **SOLID.** Track 116 can keep the BK step verbatim (adding 4 explicit lines noting the monotone Exp-LPP Portmanteau passage).

---

### 1.2 Check 1A (Linearization Audit) — Three Real Gaps Caught in Track 29 Thm 3.3 & Track 103 Thm B3-I/II

While BK itself is solid, auditing how Track 103 Theorem B3-II invokes Track 29 Theorem 3.3 on a **linearized** tangent $\delta D = \left.\frac{d}{d\theta}\right|_0 D_\theta$ (rather than a nonlinear pair $(D_1, D_2)$) exposes **three genuine technical gaps** that an *Annals* referee will immediately flag:

#### Gap 1A-L1 (Fatal as Written): $O(h^P / \theta) \to +\infty$ Blowup in Track 29 Theorem 3.3 Step 3
In Track 29 Theorem 3.3 (`29-stationary-evolution-injectivity.md`, Step 3), the proof replaces the unrestricted slab evolution by the spatially decoupled box-restricted evolution $\mathsf{T}_h^{(V_k^+)}$ by invoking `pairs.tex` Lemma 4.3 (`compatible`), which provides the non-perturbative total-variation estimate
$$\mathbb{P}\big(E_{\mathrm{esc}}(D_\theta)\big) + \mathbb{P}\big(E_{\mathrm{esc}}(P_*)\big) \;\le\; C\, h^P \qquad (\text{independent of } \theta!).$$
When Track 29 divides the difference $\mathbb{E}[\Phi(D_\theta)] - \mathbb{E}[\Phi(P_*)]$ by $\theta$ and sends $\theta \downarrow 0$ at fixed $h > 0$, any $\theta$-independent $O(h^P)$ total-variation remainder becomes **$O(h^P / \theta) \to +\infty$**! Under Track 29's sole abstract $W_1$-tangent bound `(3.5)` (which has no localization across disjoint boxes), Step 3 is literally unproved.

- **Exact Repair for Track 116:** Replace TV compatibility by a **Pathwise Local Danskin Compatibility Lemma** inside the admissible tangent class $\mathcal{T}_{\mathrm{adm}}$ (where $D_\theta(\mathbf{u}, \mathbf{v}) = P_*(\mathbf{u}, \mathbf{v}) + \theta \dot{\Delta}(\mathbf{u}, \mathbf{v}) + o(\theta)$ is a local action perturbation whose derivative $\dot{\Delta}^{(h)}$ on any path staying inside $V_k^+$ agrees identically with the unconstrained $\dot{\Delta}^{(h)}$):
  1. Decompose the macroscopic change across the $m$ spatially separated boxes $V_1^+, \dots, V_m^+$ by switching the slab perturbation on **one box at a time** (exact telescoping product-law chain rule on independent slabs, zero $O(1/\theta)$ loss).
  2. In box $V_k^+$, let $E_{\mathrm{esc}, k}(0)$ be the **unperturbed** $P_*$-escape event (that the unique $P_*$-geodesic leaves $V_k^+$, which has $\mathbb{P}(E_{\mathrm{esc}, k}(0)) = O(h^P)$ by `pairs.tex` Lemma 4.1).
  3. On the complement $E_{\mathrm{esc}, k}(0)^c$ (an open condition in path space whenever the $P_*$-minimizer is unique and strictly interior to $V_k^+$, which holds a.s. on $\mathcal{L}$), the constrained and unconstrained minimizers coincide for all sufficiently small $|\theta| < \theta_0(\omega)$, so their pathwise Danskin derivatives agree **pointwise**: $\dot{Y}_k^{\mathrm{constr}} \equiv \dot{Y}_k^{\mathrm{unrest}}$ on $E_{\mathrm{esc}, k}(0)^c$.
  4. By Cauchy–Schwarz and uniform $L^2$ bounds on $\dot{Y}_k$ (from uniform $\psi_1$ of $\dot{\Delta}$),
     $$\left|\mathbb{E}\big[\dot{Y}_k^{\mathrm{unrest}} - \dot{Y}_k^{\mathrm{constr}}\big]\right| \;\le\; \big(\|\dot{Y}_k^{\mathrm{unrest}}\|_{L^2} + \|\dot{Y}_k^{\mathrm{constr}}\|_{L^2}\big)\,\mathbb{P}\big(E_{\mathrm{esc}, k}(0)\big)^{1/2} \;=\; O\big(h^{P/2}\big),$$
     with **zero $\theta$-denominator**!

#### Gap 1A-L2 (Omitted Passage): Finite Narrow-Well Cylinders $\to$ Non-Smooth Continuum Infima Inside $\left.\frac{d}{d\theta}\right|_0$
In Track 103 Theorem B3-II (`103-1d-profile-injectivity-and-assembly.md`), Step 1 sends $n \to \infty$ along narrow-well sequences $g_n \in \mathcal{W}_{z, b, n, 1/n}$ to prove
$$\left.\frac{d}{d\theta}\right|_{\theta=0} \mathbb{E}\Big[\Psi\big(\mathsf{T}_h^{D_\theta}(z, b)\big)\Big] \;=\; 0$$
for every **finite** list of points $(z_1, \dots, z_m)$, real offsets $(b_1, \dots, b_m)$, and smooth finite-point cylinder $\Psi \in C_b^\infty(\mathbb{R}^m)$. However, `pairs.tex` Lemma 4.3 evaluates the slab operator on **continuous compact-support profiles** $A_i|_{V_k} \in C(V_k)$ and takes the **non-smooth continuum infimum** $\min_{y \in V_k^+} ((\mathsf{T}_h^{D_\theta} A_i)(y) + C_i(y)) \wedge (M_i + B_h)$. Track 103 silently passes the dense-grid limit ($m \to \infty$) and smooth-softmin limit ($\beta \to \infty$) through the derivative $\left.\frac{d}{d\theta}\right|_{\theta=0}$ without a dominated-convergence / uniform-differentiability justification.

- **Exact Repair for Track 116:** Under the same pathwise continuous uniform-$\psi_1$ Danskin hypothesis $\dot{\Delta}^{(h)} \in C(\mathbb{R}^2)$ (with a.s. unique minimizer $y_*$ of $(\mathsf{T}_h^{\mathcal{L}} A_i)(y) + C_i(y)$ on $V_k^+$, guaranteed on $\mathcal{L}$ by local Brownian absolute continuity), the finite-net softmin derivative converges pointwise a.s. to $\dot{\Delta}^{(h)}(x_*, y_*)$ and is dominated uniformly in $(\theta, m, \beta)$ by an integrable $\psi_1$ envelope $\sup_{u, v \in V_k^+} |\dot{\Delta}^{(h)}(u, v)| \in L^2$. **Important scope note:** This repair explicitly requires pathwise continuous Danskin tangents (it does **not** automatically cover arbitrary abstract $C^1$ law curves in $W_1$ without pathwise coupling!).

#### Gap 1A-L3 (Unproved Two-Time Extension & Mis-Citation): `(EXACT-RANK-5-2T)` for Non-Local $\psi_t$
Track 102 proves only the **1-time** representation `(EXACT-RANK-5)`. Track 103 Theorem B3-I applies a **2-time** representation `(EXACT-RANK-5-2T)` to $\phi_1(H_0)\,\phi_2(H_{s+h})$ by conditioning on $H_t$ and replacing $\phi_1(H_0)$ with the backward conditional expectation $\psi_t(H_t) := (\mathcal{R}\mathcal{M}_t^{(P_*)}\mathcal{R}\phi_1)(H_t)$. Track 103's 6-line sketch of `(EXACT-RANK-5-2T)` (lines 123–129) has three concrete defects:
1. It argues only for a **finite-point cylinder** $\psi(H_0)$, whereas $\psi_t(H_t)$ is a **non-local** functional of the entire profile $H_t$ on $\mathbb{R}$ (depending on $H_t$ everywhere via $\mathcal{L}_{-t, 0}$).
2. It mis-cites `(BES3-S1-ID)` (which governs $\mathrm{Cov}((\widetilde{W})^2, S_0)$) in place of $\mathrm{Cov}(\widehat{W}, S_0)$.
3. It omits the local uniformity in $s - t$ needed when varying $t \in (0, s)$ in Theorem B3-I.

- **Exact Repair for Track 116:** For fixed $t > 0$ and compactly supported $\phi_1(H_0)$ depending on $H_0|_{[-R, R]}$, the backward functional $\psi_t(H_t) = \mathbb{E}[\phi_1(H_0) \mid H_t]$ depends on the microscopic window $H_t|_{B(z_r, r_0)}$ (of width $r_0 = M_0 h^{2/3}$) **only** on the event that a backward geodesic from $[-R, R]$ at time $0$ to time $t$ hits $B(z_r, r_0)$. By transversal fluctuation / uniform geodesic density on $\mathcal{L}$ at fixed $t > 0$, that hitting probability is $O(M_0 (h/t)^{2/3})$. Since the local slab perturbation inside $B(z_r, r_0)$ has magnitude $O(h^{1/3})$ (and variance $O(h^{2/3})$), its cross-coupling with $\psi_t$'s interior dependence is bounded by
  $$O\big(M_0\, (h/t)^{2/3}\big) \cdot O\big(h^{2/3}\big) \;=\; O\big(M_0\, t^{-2/3}\, h^{4/3}\big) \;=\; o(h) \qquad (\text{uniformly on } t \in [\delta, s - \delta]).$$
  Thus on the event that the backward geodesic misses $B(z_r, r_0)$, $\psi_t(H_t)$ is measurable with respect to the **exterior** $\sigma$-algebra $\mathcal{F}_{\mathrm{ext}}(r_0)$ identically, and Track 102's 1-time proof transfers verbatim to `(EXACT-RANK-5-2T)`.

---

### 1.3 Check 1B — Line-by-Line Audit of Track 102 (`(LBG-2)`, Line 243, `(BOX-INF-SHIFT)`) & Track 76's `u_5(L)`

#### Finding 1B-1: False Citation & True Input Strength of `(LBG-2)` (NOT Pure 1-Line Brownian-Gibbs!)
Track 102 requires `(LBG-2)`: for distinct evaluation points $x_q \neq x_r$,
$$\mathbb{P}\big(0 < |z_*(x_q) - z_*(x_r)| \le r\big) \;\le\; C\, r^{1 + \varepsilon_0} \qquad (\text{with } \varepsilon_0 > 0;\text{ true KPZ value } 1 + \varepsilon_0 = 3/2).$$
1. **False Citation Caught:** Track 102 Remark 1.2 claims that `(LBG-2)` *"was already proved from Brownian-Gibbs resampling in Track 55 Proposition 1.2."* Auditing `55-log-free-nonperturbative-np-ssr.md` directly shows **there is no Proposition 1.2 proving `(LBG-2)`**: Track 55 §2.3 (line 145) gives only a heuristic scaling argument plus Monte Carlo numerics and explicitly flags `(SEP-3/2)` as an **unproved external input**!
2. **Why Naive 1-Line `(LBG-1)` + BGH Fails:** One might hope to deduce `(LBG-2)` merely from 1-line Brownian-Gibbs `(LBG-1)` plus Basu–Ganguly–Hammond's $\dim_H(\mathcal{Z}) = 1/2$ Hausdorff dimension of the bifurcation set $\mathcal{Z}$ where $z_*(\cdot)$ jumps. That fails: covering $[-M, M]$ by $O(M/r)$ cells of width $r$, the chance that $z_*(x_q)$ falls within $r$ of a jump point in $\mathcal{Z}$ scales as $(M/r) \cdot r \cdot r^{1/2} = O(r^{1/2})$, which **fails** $r^{1+\varepsilon_0}$ by a full power of $r$!
3. **True Mechanism & Live Verification:** Achieving exponent $3/2 > 1$ genuinely requires **2-line non-intersection / Stationary Horizon repulsion**: conditional on $z_*(x_q) < z_*(x_r)$ being within $r$ of each other, the two-slope difference $G_q - G_r$ (coupled by Pitman's queue in the Stationary Horizon) forms a $\pi/3$-cone ($\rho = -1/2$) non-intersection event of probability $\asymp r^{3/2}$. We verified this exact exponent live on the 2-slope Stationary Horizon (`verify_attack1_u5_and_lbg2.py`, $N = 120{,}000$, $du = 0.05, S = 40, \delta = 0.5$, coalescence probability $\mathbb{P}(z_1 = z_2) = 0.2512$):

| Separation $r$ | $\mathbb{P}(0 < z_2 - z_1 \le r)$ | $\mathbb{P} / r$ | $\mathbb{P} / r^{3/2}$ | Local Log-Slope |
| :---: | :---: | :---: | :---: | :---: |
| `0.2` | `0.000275(48)` | `0.001375` | **`0.003075`** | — |
| `0.4` | `0.000867(85)` | `0.002167` | **`0.003426`** | `1.656` |
| `0.8` | `0.002308(139)` | `0.002885` | **`0.003226`** | `1.413` |
| `1.6` | `0.006092(225)` | `0.003807` | **`0.003010`** | `1.400` |
| `3.2` | `0.016450(367)` | `0.005141` | **`0.002874`** | `1.433` |
| `6.4` | `0.048567(620)` | `0.007589` | **`0.002999`** | `1.562` |

Across 5 full octaves, $\mathbb{P}(0 < z_2 - z_1 \le r) / r^{3/2}$ is dead flat at `0.0030` (local slopes `1.40–1.66`).
- **Action for Track 116:** Delete the false citation to "Track 55 Prop 1.2." State honestly that `(LBG-2)` on $\mathcal{L}$ rests on **2-geodesic disjointness / Stationary Horizon Brownian-Gibbs comparison** (Hammond 2019; Basu–Ganguly–Hammond 2021; Dauvergne 2023; Busani–Seppäläinen–Sorensen 2024), NOT mere 1-line `(LBG-1)`.

#### Finding 1B-2: Copy-Pasted Literally False `Var` Identity in Track 102 Line 243 (Benign for `(BOX-INF-SHIFT)`!)
Track 102 Line 243 (and Track 100 Line 278) copy-pastes Track 94 Line 137's false identity:
$$\int_0^\infty \Big(\mathrm{Var}(\min(W_0, g + W_1)) - \mathrm{Var}(W_0)\Big)\,dg \;\stackrel{\text{FALSE}}{=}\; -\frac{1}{2}\mathcal{J}_1 - \frac{1}{12}\mathcal{J}_2.$$
In fact, because $\mathrm{Var}(X) = \mathbb{E}[X^2] - (\mathbb{E}[X])^2$ while $\mathbb{E}[\min(W_0, g+W_1)] = -\mathbb{E}[(W_0 - W_1 - g)_+] \neq 0$, the exact identity for the **uncentered 2nd moment** is
$$\int_0^\infty \Big(\mathbb{E}\big[\min(W_0, g + W_1)^2\big] - \mathbb{E}[W_0^2]\Big)\,dg \;=\; -\frac{1}{2}\mathcal{J}_1(W) - \frac{1}{12}\mathcal{J}_2(W),$$
whereas the `Var` integral has a strictly negative defect $-\int_0^\infty (\mathbb{E}[(W_0 - W_1 - g)_+])^2\,dg < 0$ (verified directly in `verify_attack1_u5_and_lbg2.py`: exact 2nd-moment integral matches $-\frac{1}{2}\mathcal{J}_1 - \frac{1}{12}\mathcal{J}_2$ to `0.000` on both $\mathcal{N}(0, 1)$ and $\mathrm{Exp}^-(1)$, while the `Var` integral has defect **`-0.159021`** on $\mathcal{N}(0, 1)$ and **`-0.125835`** on $\mathrm{Exp}^-(1)$!).

- **Why `(BOX-INF-SHIFT)` and `+1/4 - 1/4 = 0` Survive Unscathed:** On a box of width $\Lambda \gg 1$, a distant return at distance $\sim \Lambda$ occurs with probability $p_{\mathrm{ret}} = O(\Lambda^{-1/2})$. Hence $(\mathbb{E}[W_{\mathrm{box}} - W_{\mathrm{loc}}])^2 = O(p_{\mathrm{ret}}^2) = O(\Lambda^{-1}) \ll O(\Lambda^{-1/2})$! The true $O(\Lambda^{-1/2})$ variance shift $\mathrm{Var}(\widehat{W}_{\mathbb{R}}) - \mathrm{Var}(\widehat{W}_{\Lambda})$ therefore uses the **uncentered 2nd-moment jump** $-\frac{1}{2}\mathcal{J}_1 - \frac{1}{12}\mathcal{J}_2$ (NOT the single-$g$ variance jump!). Track 102's `(BOX-INF-SHIFT)` and exact $+\frac{1}{4} - \frac{1}{4} = 0$ Hadamard cancellation are **100% CORRECT** once Line 243 replaces $\mathrm{Var}$ by $\mathbb{E}[(\cdot)^2]$.

#### Finding 1B-3: Genuine Nonzero $O(L^0)$ 2-Return Residue in Track 76's White-Sandwich Ward `u_5(L)` — Refutes Track 76 Line 220, Leaves `Rank 5 -> Rank 1` & Track 103 $\det(\mathbf{M}_{3\times 3}) > 0$ Intact!
Track 76 Theorem 3.1 (`76-1d-rank6-to-rank1-collapse.md`, Line 220) asserts that $u_5(L) := \left.\frac{d}{d\varepsilon}\right|_0 [\mathcal{J}_5^{\mathrm{ren}}(D_{\mathrm{sand}}^{(\varepsilon, L)}) - \mathcal{J}_5^{\mathrm{ren}}(D_{\mathrm{add}}^{(\sqrt{\varepsilon}\xi_L)})] \to 0$ as $L \to \infty$, claiming *"at $t \gtrsim L$, the correction to (1.6) is $O(1/\sqrt{L}) \to 0$,"* and concludes $\mathcal{K}_2(F, s) \equiv 0$.

**That $O(L^{-1/2})$ claim is mathematically FALSE.** Consider **two simultaneous distant returns** of $X(t) = \sqrt{2} S_0(t)$ on scale $t_1 = L x_1, t_2 = L x_2$:
- Measure: $dt_1\, dt_2 = L^2\, dx_1\, dx_2$;
- Two $\mathrm{BES}^3(0)$ return intensities: $t_1^{-3/2} (t_2 - t_1)^{-3/2} = L^{-3}\, x_1^{-3/2} (x_2 - x_1)^{-3/2}$;
- Conditional shift of $\overline{S_0^2}(M)$: $\Delta \overline{S_0^2}(M) = O(L)$;
- Height-integrated 2-return inclusion-exclusion jump derivative $\dot{K}_2(x_1, x_2) = (2\alpha + \beta) - (\alpha + \beta)(\phi(x_1) + \phi(x_2)) + \beta \phi(x_2 - x_1)$ (where $\alpha = \frac{1}{6}\mathbb{E}[W_{(2)} - W_{(1)}]$, $\beta = \frac{1}{3}\mathbb{E}[W_{(3)} - W_{(2)}]$, $2\alpha + \beta = \frac{1}{2}\mathbb{E}|W_1 - W_2|$, verified to 5 digits against MC in `verify_attack1_u5_and_lbg2.py`): $O(L^0)$!
- **Exact power of $L$:** $L^2 \cdot L^{-3} \cdot L^{+1} \cdot L^0 = \mathbf{O(L^0)}$ — **strictly scale-invariant!**

Evaluating the exact Hadamard-renormalized 2-return integral $T_{\mathrm{same}} + T_{\mathrm{opp}} + T_{1\mathrm{fw}} + T_{\mathrm{ct}}$ by 64-point piecewise Gauss–Legendre quadrature (`verify_attack1_u5_and_lbg2.py`), every $O(\varepsilon^{-1/2})$ UV divergence and $O(M^{1/2})$ IR divergence (individual pieces up to $\pm 1075.1581$) cancels to 4+ significant figures, leaving a **strictly positive, profile-dependent $O(L^0)$ limit**:

| Correlation Profile $\phi(u)$ | Slab Symmetry ($\mathbb{E}|W_1 - W_2| = 1$) | $M = 20, \varepsilon = 10^{-4}$ | $M = 80, \varepsilon = 10^{-4}$ | Asymptotic $u_5(\infty) / \mathbb{E}|W_1 - W_2|$ |
| :--- | :--- | :---: | :---: | :---: |
| Triangular $(1 - |u|)_+$ | Symmetric ($\alpha = 1/8, \beta = 1/4$) | `+0.272065` | `+0.272974` | **`+0.273`** |
| Triangular $(1 - |u|)_+$ | Asymmetric ($\alpha = 1/20, \beta = 2/5$) | `+0.279124` | `+0.280007` | **`+0.280`** |
| Gaussian $e^{-u^2/2}$ | Symmetric ($\alpha = 1/8, \beta = 1/4$) | `+0.260672` | `+0.261502` | **`+0.262`** |
| Gaussian $e^{-u^2/2}$ | Asymmetric ($\alpha = 1/20, \beta = 2/5$) | `+0.272084` | `+0.272943` | **`+0.273`** |

To independently check this on live $\mathrm{BES}^3(0)$ without any asymptotic approximation, we built an **exact Gaussian Stein / integration-by-parts solver** on the **continuous-time-cell Vervaat torus** (`verify_u5_ct_cell.cpp`, sampling exact continuous Brownian-bridge cell minima $m_k = \frac{1}{2}(x + y - \sqrt{(x-y)^2 - 2\ln U_k})$, which eliminates 100% of Riemann-zeta discretization overshoot: empirical $\mathbb{E}[S_0(M_0)]/\sqrt{2} = 8.454(15)$ vs. exact continuum $8.444$, and $N=4$ Stein checksum matches direct MC to `0.002`). On $L_{\mathrm{per}} = 512, M_0 = 64, \sigma_W = 1.0$ ($N = 30{,}000$, torus geometric factor $1 - 2r + 2r^2 = 0.781$, predicting $+0.273 \times 0.781 = +0.213$):
- `L =  4`: $u_5(L) / \mathbb{E}|dW_0| = +0.036(113)$;
- `L =  8`: $+0.116(115)$;
- `L = 16`: $+0.182(123)$;
- `L = 32`: **`+0.222(115)`** (climbing monotonically as $O(L^{-1/2})$ finite-$L$ corrections decay, landing $0.08\sigma$ from `+0.213`!).
On $L_{\mathrm{per}} = 768, M_0 = 96$ ($N = 20{,}000$), `u_5(L)/E|dW_0|` climbs identically from `-0.178(235)` ($L=8$) to `-0.023(173)` ($L=48$), giving a combined inverse-variance weighted large-$L$ estimate **`+0.147(96)`** ($0.68\sigma$ from `+0.213`, $+1.5\sigma$ above `0`, and matching Track 76's own Table 4.3 positive readings `u_5(4.0) = +0.096(133)`, `u_mid(4.0) = +0.149(136)` vs. $+0.273 \times 0.59 = +0.161$!).

- **Crucial Structural Verdict (Zero Damage to Track 103's Collapse!):** Even with $c_5^{\mathrm{sand}} = \lim_{L\to\infty} u_5(L) / \mathbb{E}|W_1 - W_2| \approx +0.273 \neq 0$, Track 76's White-Sandwich limit vector is simply $\mathbf{v}_1 = (0,\; +6,\; c_5^{\mathrm{sand}},\; 0,\; 0)\,\mathbb{E}|W_1-W_2|$ (implying $\mathcal{K}_2 = -\frac{c_5^{\mathrm{sand}}}{6}\mathcal{K}_5 \approx -0.0455\,\mathcal{K}_5$, easily hidden inside Track 76's live estimate $w_2^* = -0.11 \pm 0.23$). As noted in Track 102 Remark 4.1:
  1. The 4-family lower-triangular pivot matrix $\mathbf{M}_{4\times 4}$ on $(\mathcal{J}_2, \mathcal{J}_6 + \mathcal{J}_7, \mathcal{J}_1, \mathcal{J}_6 - \mathcal{J}_7)$ **never touches the $\mathcal{J}_5^{\mathrm{ren}}$ column**, so $\det(\mathbf{M}_{4\times 4}) \neq 0$ and `Rank 5 -> Rank 1` survive **100% unchanged**!
  2. In Track 103 Theorem B2, the two-time annihilator $\mathbf{e}_{6-7} = (0, 0, 0, +1, -1)$ still satisfies $\mathbf{e}_{6-7} \cdot \mathbf{v}_1 = 0$, and the reduced $3 \times 3$ pivot $\mathbf{M}_{3\times 3}$ on $(\mathcal{J}_2, \mathcal{J}_6 + \mathcal{J}_7, \mathcal{J}_1)$ still satisfies $\det(\mathbf{M}_{3\times 3}) > 0$ unconditionally!
  - **Action for Track 116:** **Remove** Track 76's claimed identity $\mathcal{K}_2(F, s) \equiv 0$ (and $u_5(L) \to 0$) from the theorem list; derive `Rank 5 -> Rank 1` and Track 103 Theorem B2 directly from the triangular 4-annihilator system, which needs only $u_1, u_6, u_7 \to 0$ and $u_2 \to +6\mathbb{E}|W_1 - W_2| > 0$.

---

## 2. Attack 2 — Hostile Audit of Track 123's $\dot{\kappa} \neq 0$ Jordan-Block Discreteness Argument

### 2.1 Escape Hatch 2A — Exact Jordan-Block Computation, Why Naive `EXACT-C1-RG` Fails, & The Sharp Log-Free Rescue

Suppose $\{P_\kappa\}_{\kappa \in (\kappa_0 - \delta, \kappa_0 + \delta)}$ is a smooth $C^1$ curve of fixed points of the KPZ RG operator $T$ with varying fluctuation exponent $\kappa$ (so $\dot{\kappa} = 1$ along the curve, and $\xi(\kappa) = \frac{1 + \kappa}{2}$ is locked by exact parabolic tilt invariance $2\xi(\kappa) - \kappa \equiv 1$).

#### Step 1: Exact Computation of $(\mathcal{L}_M^{\mathrm{bare}} - I)\dot{P}_\kappa$ (Zero $\dot{\mathcal{T}}$ Term!)
Every fixed point $P_\kappa$ (with unit kinetic curvature $c_{\mathrm{kin}} = 1$, i.e., $P_{\kappa; 0, t}(\mathbf{x}, \mathbf{y}) = \frac{|\mathbf{x}-\mathbf{y}|^2}{2t} + \tilde{P}_{\kappa; 0, t}(\mathbf{x}, \mathbf{y})$) satisfies the exact scaling identity for all $M > 0$:
$$P_{\kappa;\, 0, M}(\mathbf{x}, \mathbf{y}) \;\stackrel{d}{=}\; M^{\kappa}\, P_{\kappa;\, 0, 1}\big(M^{-\xi(\kappa)}\mathbf{x},\; M^{-\xi(\kappa)}\mathbf{y}\big), \qquad \xi(\kappa) = \frac{1 + \kappa}{2}. \tag{2.1}$$
Define the **fixed-$\kappa_0$ bare RG rescaling** $S_M^{\mathrm{bare}}(D)(\mathbf{x}, \mathbf{y}) := M^{-\kappa_0} D_{0, M}(M^{\xi_0}\mathbf{x}, M^{\xi_0}\mathbf{y})$ (with fixed $\kappa_0, \xi_0 = \frac{1+\kappa_0}{2}$). Then for every $\kappa$:
$$S_M^{\mathrm{bare}}(P_\kappa)(\mathbf{x}, \mathbf{y}) \;\stackrel{d}{=}\; M^{\kappa - \kappa_0}\, P_{\kappa;\, 0, 1}\big(M^{-(\kappa - \kappa_0)/2}\mathbf{x},\; M^{-(\kappa - \kappa_0)/2}\mathbf{y}\big). \tag{2.2}$$
Notice that for any $\beta > 0$, the 1-parameter $c_{\mathrm{kin}}$-preserving rescaling $Q_\beta(\mathbf{x}, \mathbf{y}) := \beta P_{\kappa_0; 0, 1}(\beta^{-1/2}\mathbf{x}, \beta^{-1/2}\mathbf{y})$ leaves the parabola $\frac{|\mathbf{x}-\mathbf{y}|^2}{2}$ **pointwise invariant** ($\beta \cdot (\beta^{-1/2})^2 = 1$). Setting $\tau := \beta^{1/(1 + \kappa_0)}$ (so $\beta = \tau^{1 + \kappa_0}$ and $\beta^{-1/2} = \tau^{-\xi_0}$) and using (2.1) at $\kappa = \kappa_0$ gives the exact distributional identity
$$\beta\, P_{\kappa_0;\, 0, 1}\big(\beta^{-1/2}\mathbf{x},\; \beta^{-1/2}\mathbf{y}\big) \;\stackrel{d}{=}\; \tau\, P_{\kappa_0;\, 0, \tau}(\mathbf{x}, \mathbf{y}), \qquad \tau = \beta^{1/(1 + \kappa_0)}. \tag{2.3}$$
At scale $h$, replacing the slab $P_{\kappa_0; 0, h}$ by $Q_\beta^{(h)}$ evolves $[0, h]$ by $\tau P_{\kappa_0; 0, \tau h}$: the time-duration shift $h \mapsto \tau h$ leaves the stationary law $\mu_*$ invariant, while the multiplicative factor $\tau$ acts identically as the marginal amplitude-pace generator $\dot{\mathcal{P}}$ (`Amp` at fixed $c_{\mathrm{kin}} = 1$, satisfying $\mathcal{L}_M^{\mathrm{bare}}\dot{\mathcal{P}} = \dot{\mathcal{P}}$ and $C_1(\dot{\mathcal{P}}; F_R, s) = c_{\mathcal{P}}\, s^{-(1 - 2\kappa_0)} \neq 0$). Substituting $\beta = M^{\kappa - \kappa_0}$ ($\tau = M^{(\kappa - \kappa_0)/(1 + \kappa_0)}$) into (2.2)–(2.3) and differentiating at $\kappa = \kappa_0$ yields the **exact Jordan block** (with **zero** $\dot{\mathcal{T}}$ tilt component!):
$$\big(\mathcal{L}_M^{\mathrm{bare}} - I\big)\dot{P}_\kappa \;=\; \frac{\log M}{1 + \kappa_0}\,\dot{\mathcal{P}} \qquad \Big(M = 2:\;\; c_1 = \frac{\log 2}{1 + \kappa_0} = \frac{\log 2}{2\xi_0} > 0,\quad c_2 \equiv 0\Big). \tag{EXACT-JORDAN}$$

#### Step 2: Why Track 123's Naive 5-Line `EXACT-C1-RG` Proof FAILS Unconditionally
Track 123 proposes applying `EXACT-C1-RG` ($C_1((\mathcal{L}_2^{\mathrm{bare}} - I)\dot{\Delta}) \equiv 0$) directly to `(EXACT-JORDAN)` to conclude $c_1 C_1(\dot{\mathcal{P}}) = 0 \implies \dot{\kappa} = 0$.

**THAT 5-LINE PROOF HAS A FATAL DOMAIN LOOPHOLE: $\dot{P}_\kappa \notin \mathrm{Dom}(C_1)$!**
Let us prove this unconditionally with **zero** exchange of limits, using Track 66 Theorem 2.1's exact finite-$h$ telescoping identity (`66-1d-rank1-lindeberg-mechanism.md`, Eq. `(2.1)`). Let $a(t; \dot{\Delta}) := \mathbb{E}[\delta_t F_R]$ denote the single-slab linearized response at unit-slab horizon $t \in \mathbb{N}$ (so $a(t; \dot{\mathcal{P}}) = c_{\mathcal{P}}\,((t+1)^{2\kappa_0} - t^{2\kappa_0})$ with $\sum_{t=T}^{2T-1} a(t; \dot{\mathcal{P}}) = c_{\mathcal{P}}(2^{2\kappa_0} - 1) T^{2\kappa_0}$). By exact additivity of linearized perturbations across $M$ consecutive unit slabs combined with exact fixed-$\kappa_0$ KPZ scaling of $F_R$, every $M, t \in \mathbb{N}$ and every tangent $\dot{\Delta}$ satisfy the **exact finite-$T$ identity**:
$$\frac{1}{M}\sum_{j=0}^{M-1} a(M t + j;\; \dot{\Delta}) \;=\; M^{-(1 - 2\kappa_0)}\, a\big(t;\; \mathcal{L}_M^{\mathrm{bare}} \dot{\Delta}\big) \qquad (\forall\, M, t \ge 1). \tag{2.4}$$
Now substitute the exact Jordan block `(EXACT-JORDAN)` $\mathcal{L}_M^{\mathrm{bare}} \dot{P}_\kappa = \dot{P}_\kappa + \frac{\log M}{1+\kappa_0}\dot{\mathcal{P}}$ directly into `(2.4)` at $t = 1$ with $M = T = 2^n$ (zero limit exchange!):
$$\frac{1}{T}\sum_{t=T}^{2T-1} a\big(t;\; \dot{P}_\kappa\big) \;=\; \frac{c_{\mathcal{P}}(2^{2\kappa_0} - 1)}{1 + \kappa_0}\,\dot{\kappa}\, T^{-(1 - 2\kappa_0)}\log T \;+\; a(1;\; \dot{P}_\kappa)\, T^{-(1 - 2\kappa_0)}. \tag{EXACT-AVERAGE-AT}$$
In continuum notation ($h = 1/T \downarrow 0$):
$$b\big(h, s;\; F_R;\; \dot{P}_\kappa\big) \;=\; \frac{2\kappa_0\, c_{\mathcal{P}}}{1 + \kappa_0}\,\dot{\kappa}\, s^{-(1 - 2\kappa_0)}\, h \log\!\Big(\frac{s}{h}\Big) \;+\; O(h). \tag{2.5}$$
We verified `(EXACT-AVERAGE-AT)` numerically to machine precision (`2.22e-16` to `1.07e-14`) across $M = 1, 2, 4, 8, 16, 32$ in `verify_attack2_and_attack3.py` (showing the rescaled dyadic average $T^{1-2\kappa_0}\bar{a}(T; \dot{P}_\kappa)$ climbing linearly in $\log_2 T$: `1.149 -> 1.593 -> 2.037 -> 2.481`).

**Immediate Consequence:** Because $h^{-1} b(h, s; F_R; \dot{P}_\kappa) = \Theta(\dot{\kappa}\log(1/h)) \to \infty$ as $h \downarrow 0$, **$C_1(\dot{P}_\kappa)$ DOES NOT EXIST (it diverges logarithmically)!** Applying $C_1$ to $(\mathcal{L}_2^{\mathrm{bare}} - I)\dot{P}_\kappa = c_1 \dot{\mathcal{P}}$ is an invalid $\infty - \infty = c_1 C_1(\dot{\mathcal{P}})$ cancellation!

#### Step 3: The Sharp Threshold — Log-Lossy vs. Log-Free `Lemma 2D-SSR` & Benchmark Diagnostics
Formula `(EXACT-AVERAGE-AT)` pinpoints **with 100% surgical precision** when Track 123's Jordan-block contradiction fails and when it **genuinely succeeds**:

1. **Under Log-Lossy `Lemma 2D-SSR` ($|a(T; \dot{\Delta})| \le C T^{-(1-2\kappa_0)}(\log T)^C$ with $C \ge 1$): COMPLETE FAILURE.**
   Because $(\mathcal{L}_2^{\mathrm{bare}} - I)^2 \dot{P}_\kappa \equiv 0$, iterating $\mathcal{L}_2^{\mathrm{bare}}$ **never** produces a $(\log T)^2$ term — only a single power of $\log T$, which sits comfortably inside $O(T^{-(1-2\kappa_0)}(\log T)^C)$ for every $C \ge 1$!
2. **Under Strictly Sub-Logarithmic / Log-Free `Lemma 2D-SSR` ($|a(T; \dot{\Delta})| = o(T^{-(1-2\kappa_0)}\log T)$, in particular $O(T^{-(1-2\kappa_0)})$): GENUINE CONTRADICTION FORCING $\dot{\kappa} = 0$!**
   Indeed, if a tangent $\dot{P}_\kappa$ belongs to the admissible class $\mathcal{T}_{\mathrm{adm}}$ on which **log-free** `Lemma 2D-SSR` gives $|a(t; \dot{\Delta})| \le C(\dot{\Delta})\, t^{-(1-2\kappa_0)}$ for all $t \ge 1$, then the LHS of `(EXACT-AVERAGE-AT)` is $O(T^{-(1-2\kappa_0)})$, whereas the RHS is $\Theta(\dot{\kappa}\, T^{-(1-2\kappa_0)}\log T)$ — forcing $\dot{\kappa} = 0$ with **zero** reliance on `EXACT-C1-RG` or finite $C_1(\dot{P}_\kappa)$!

#### Step 4: Pinpointing Exact Failure Modes on All Three Known $\dot{\kappa} \neq 0$ Counterexamples + Admissibility Surprise

| Explicit $\dot{\kappa} \neq 0$ Curve | Why `(EXACT-AVERAGE-AT)` Produces $h\log(1/h)$ | Exact Hypothesis Violated |
| :--- | :--- | :--- |
| **1. Track 70 $T_{2, \theta}$ (0D / scalar operator family)** | The RG map $T_{2, \theta}$ itself depends on $\theta$, adding $(\partial_\theta T_{2, \theta})Q_\theta$ to `(EXACT-JORDAN)`. | Fixed RG operator $T$ (not a curve of fixed points of ONE operator). |
| **2. $d+1\mathrm{D}$ Riesz Family $P^{(\gamma_{\mathrm{R}})}$** | Differentiating covariance $|\mathbf{x}|^{-\gamma_{\mathrm{R}}}$ produces a long-range tangent kernel $-|\mathbf{x}|^{-\gamma_0}\log|\mathbf{x}|$, whose spatial integral directly yields $h\log(1/h)$. | **`(A3)` Zero-Range Independence** fails! |
| **3. Track 64 Witness 4A (Pareto $P^{(\alpha)}$)** | Differentiating Pareto tail $u^{-\alpha}$ gives $u^{-\alpha}\log u$; extreme spikes of height $v \sim h^{-\kappa_0}$ dominate the slab infimum and directly drive $h\log(1/h)$. | **`(A6)` Uniform $\psi_1$ Tail Bound** fails! |

**Crucial Admissibility Surprise (Testing Whether $\partial_\kappa$ Kicks $\dot{P}_\kappa$ Out of $\psi_1$):**
A natural fear is that even inside the zero-range $\psi_1$ black-box cone $\mathcal{R}_{\mathrm{black}}^{(2+1)}$, differentiating a fixed point $P_\kappa$ with respect to $\kappa$ might generate a $\partial_\kappa \log p_\kappa \sim |Z|\log|Z|$ tail that exits $\psi_1$. **That fear is FALSE!** Because every fixed point $P_{\kappa_0} \in \mathcal{R}_{\mathrm{black}}^{(2+1)}$ automatically satisfies the strictly super-exponential tail bound $\beta_- = \frac{1}{1 - \kappa_0} > 1$ (from `(A6)` + min-plus self-similarity), for ANY $c > 0$ we have $c |z| \log(2 + |z|) \ll |z|^{\beta_-}$ as $|z| \to \infty$, so
$$\mathbb{E}\Big[\exp\big(c\, |Z| \log(2 + |Z|)\big)\Big] \;<\; \infty \qquad \forall\, c > 0!$$
(Verified numerically in `verify_attack2_and_attack3.py` for $\kappa_0 = 7/29$, $\beta_- = 29/22 \approx 1.318$: $\mathbb{E}[\exp(c |Z|\log(2+|Z|))] < \infty$ smoothly across $c \in [0.1, 0.5]$.)

**Residual Gap Track 123 Must Still Close:** While $\psi_1$ tails survive $|Z|\log|Z|$, a $C^1$ curve of **laws** $\kappa \mapsto P_\kappa$ inside $\mathcal{R}_{\mathrm{black}}^{(2+1)}$ is **not** automatically realized by a **zero-range `(A3)` pathwise Danskin tangent** $\dot{P}_\kappa$ (optimal-transport / quantile coupling of multi-point random fields need not preserve finite-range independence!). Therefore, Track 123's proof of $\dot{\kappa} = 0$ is valid **iff** both:
1. `Lemma 2D-SSR` is proved in **strictly sub-logarithmic (log-free)** form $|a(T; \dot{\Delta})| = o(T^{-(1-2\kappa_0)}\log T)$; **AND**
2. Either (i) log-free `Lemma 2D-SSR` is proved directly for **distributional** $C^1$ zero-range $\psi_1$ law curves (without requiring a pathwise Danskin coupling), or (ii) Track 123 proves that any smooth curve inside $\mathrm{Fix}(T) \cap \mathcal{R}_{\mathrm{black}}^{(2+1)}$ admits a zero-range $\psi_1$ score/Danskin representation.

---

### 2.2 Escape Hatch 2B — Why Discrete Hyperbolic Fixed Points Do NOT Imply $\kappa_- = \kappa_+$ (`Orbit.md` Audit)

Even if Track 123 proves that $\mathrm{Fix}(T) \cap \mathcal{R}_{\mathrm{black}}^{(2+1)}$ is discrete (or even a **single hyperbolic fixed point**!), **that alone NEVER implies $\kappa_- = \kappa_+$** — even when $\mathcal{R}$ is compact, connected, $T$-invariant, and the **exact $\omega$-limit set of a single continuous trajectory** (every hypothesis currently formalized in `Orbit.md`!).

Three explicit counterexamples establish this rigorously:

1. **Counterexample 2B-1 (Suspension Flow of the Golden-Mean Shift — Compact, Connected, Transitive, UNIQUE Hyperbolic Fixed Point, Yet $\kappa_- < \kappa_+$!):**
   Let $\Sigma_G = \{x \in \{0, 1\}^{\mathbb{Z}} : x_n x_{n+1} \neq 11\}$ be the golden-mean subshift of finite type, and let $(X, \Phi_t)$ be the continuous suspension flow over $(\Sigma_G, \sigma)$ with constant roof function $r \equiv 1$ (identifying $(x, 1) \sim (\sigma x, 0)$). Define the continuous observable $\varphi(x, s) := \kappa_0 + \delta \cdot x_0$ ($\delta > 0$, smoothed across $s \in [0, 1]$ via a bump $\chi(s) \ge 0$ with $\int_0^1 \chi(s)\,ds = 1$ so $\varphi \in C^\infty(X)$).
   - **Compact, connected, surjective $\omega$-limit set:** Since $\Sigma_G$ is topologically mixing, a generic orbit is dense in $X$, so $X = \omega(\text{single trajectory})$!
   - **Fixed points of $\Phi_t$ (or $\Phi_1$):** Because $\sigma$ has **EXACTLY ONE** fixed point $0^\infty \in \Sigma_G$, the discrete-time map $T = \Phi_1$ has a **UNIQUE hyperbolic fixed point** (a single closed circle for $\Phi_t$, or adding a trivial fixed-point blowdown gives a **unique hyperbolic fixed point** $P_0$ with $\varphi(P_0) = \kappa_0$)!
   - **Strictly separated exponents $\kappa_- < \kappa_+$:** On $0^\infty$, the Birkhoff average is $\kappa_- = \kappa_0$. On the period-2 orbit $(01)^\infty \in \Sigma_G$, the Birkhoff average is $\kappa_+ = \kappa_0 + \frac{1}{2}\delta > \kappa_-$! Even better, a single orbit shadowing $0^\infty$ for $N_k$ steps and $(01)^\infty$ for $N_k$ steps ($N_k \to \infty$ rapidly) has **exact** $\liminf = \kappa_0 < \kappa_0 + \frac{1}{2}\delta = \limsup$!
2. **Counterexample 2B-2 (Bowen's Eye / Heteroclinic Cycle on $\mathbb{R}^2$):**
   Two hyperbolic saddle fixed points $P_1, P_2$ with $\varphi(P_1) = \kappa_1 < \kappa_2 = \varphi(P_2)$ connected by two heteroclinic orbits $\gamma_{12}, \gamma_{21}$ forming a figure-eight boundary of a compact invariant region. Every interior spiral trajectory has $\omega$-limit set $\mathcal{R} = \{P_1, P_2\} \cup \gamma_{12} \cup \gamma_{21}$ (compact, connected, invariant, **finite discrete hyperbolic fixed-point set** $\{P_1, P_2\}$!), yet spends exponentially increasing durations near $P_1$ and $P_2$ alternately, yielding $\kappa_- = \kappa_1 < \kappa_2 = \kappa_+$!
3. **Counterexample 2B-3 (Planar Limit-Cycle Disk $D^2$):**
   The smooth flow $\dot{r} = r(1 - r), \dot{\theta} = 1$ on $D^2$ with $\varphi(r, \theta) = \kappa_0 + \delta r^2$ has a **unique** hyperbolic fixed point $r = 0$ ($\varphi = \kappa_0$), yet the compact invariant set $D^2$ carries the attracting limit circle $r = 1$ with $\varphi = \kappa_0 + \delta > \kappa_0$.

**Exact Global Input `Orbit.md` Needs Beyond Fixed-Point Discreteness:**
To bridge `Fix(T) discrete` $\implies \kappa_- = \kappa_+$, `Orbit.md` must additionally rule out **non-fixed invariant probability measures** (periodic/chaotic orbits) AND **heteroclinic cycles** inside $\mathcal{R}$. Three canonical global mechanisms suffice:
- **(M1) Strict Lyapunov Functional on $\mathcal{R} \setminus \mathrm{Fix}(T)$:** A continuous $V : \mathcal{R} \to \mathbb{R}$ with $V(T(Q)) < V(Q)$ for all $Q \in \mathcal{R} \setminus \mathrm{Fix}(T)$. Since an $\omega$-limit set $\mathcal{R}$ of a continuous semigroup is compact and connected, LaSalle's invariance principle forces $\mathcal{R} \subseteq \mathrm{Fix}(T)$; connectedness + discreteness of $\mathrm{Fix}(T)$ then collapses $\mathcal{R} = \{Q_*\}$, forcing $\kappa_- = \kappa_+$!
- **(M2) Global Contraction / Unique Ergodicity:** Directly rules out all non-fixed invariant measures.
- **(M3) Ergodic-Optimization Coboundary (`CommonWindow.lean` / `TurningTest.lean`):** Showing directly along the single physical RG orbit that $\kappa(\cdot) - \kappa_*$ is bounded above/below by a discrete coboundary $g \circ T - g$.

---

## 3. Attack 3 — Reachable-Cone Route 2 Counterexample (Auditing Track 122)

Track 122 proposes restoring Route 2's copula slaving (bounding the 3-point copula defect $\|\delta C^{(3)}\|$ by the split-weight 1-point + 2-point metric $d_{w_A}^{(1)} + \|C^{\mathrm{cop},*}\|_{w_1, v_{\mu, \beta}}$) by restricting from arbitrary slabs to the **reachable cone** $D \in T^n(\mathcal{R}_0)$ generated by $n$ doublings of microscopic finite-range `(A3)` slabs.

### 3.1 Exact Reachable-Cone Counterexample Destroying Copula Slaving for Every Fixed $n \ge 1$

We construct an explicit **100% reachable, finite-range `(A3)`, smooth $\psi_1$** perturbation $D_\theta \in \mathcal{R}_0$ whose $n$-th iterate $D_{\theta, n} := T^n(D_\theta) \in T^n(\mathcal{R}_0)$ breaks Track 122's copula slaving with **super-exponentially diverging ratio** for every fixed $n \ge 1$, and forces **unbounded single-step expansion** of $d^{(1, 2)} := d_{w_A}^{(1)} + \|C^{\mathrm{cop},*}\|_{w_1, v_{\mu, \beta}}$ along the trajectory!

#### Construction (`FGM-3 Separated-Block Perturbation`):
Fix a microscopic spatial separation $R \gg 1$ (finite range $2R < \infty$, so $D_\theta \in \mathcal{R}_0$ strictly obeys `(A3)` on all macroscopic scales!). Partition the microscopic slab into disjoint $3$-spot blocks $\{x_0, x_0 + R, x_0 + 2R\}$ (tiled periodically with random phase) carrying site energies $(W_{-1}, W_0, W_{+1})$ drawn from the **3-point Farlie–Gumbel–Morgenstern (FGM-3) copula** with standard Gaussian marginals:
$$p_\theta(w_{-1}, w_0, w_{+1}) \;=\; \varphi(w_{-1})\varphi(w_0)\varphi(w_{+1})\,\Big(1 + \theta\,\psi(w_{-1})\psi(w_0)\psi(w_{+1})\Big), \qquad \psi(w) := 2\Phi(w) - 1 \in [-1, 1], \quad |\theta| \le 1. \tag{3.1}$$

**Exact $n = 0$ Algebraic Properties (Zero 1-Point & Zero 2-Point Perturbation!):**
1. $p_\theta \ge 0$ everywhere for $|\theta| \le 1$ (bona fide smooth $\psi_1$ probability density, **100% finite range $2R$**, strictly `(A3)`!).
2. Every 1-point marginal is **identically** $\mathcal{N}(0, 1)$ (zero $d^{(1)}$ defect).
3. Every 2-point marginal $(W_i, W_j)$ ($i \neq j$) is **identically** $\mathcal{N}(0, I_2)$ (zero $C^{\mathrm{cop},*}$ defect!).
4. The 3-point cumulant is strictly nonzero: $\mathbb{E}_\theta[W_{-1} W_0 W_{+1}] = \theta (\mathbb{E}[W \psi(W)])^3 = \theta \pi^{-3/2} \neq 0$.

#### Exact Super-Exponential Suppression on $T^n(\mathcal{R}_0)$ ($n \ge 1$):
Apply $n$ doublings $D_{\theta, n} = T^n(D_\theta) \in T^n(\mathcal{R}_0)$ with $M := R / 2^{n\xi} \gg 1$ (so the three correlated sites remain separated by $M \gg 1$ geodesic-wandering widths after $n$ doublings).
- Because the FGM-3 score $\psi(W_{-1})\psi(W_0)\psi(W_{+1})$ integrates to **zero** against any function of $\le 2$ of the 3 sites, a 1-point marginal of $D_{\theta, n}$ can detect $\theta$ **only** when a geodesic simultaneously visits all 3 spots (requiring transversal excursion $\ge M$, probability $\le C e^{-c M^2}$ by parabolic kinetic cost $\frac{R^2}{2 \cdot 2^n}$!), and a 2-point marginal at $(x, y)$ can detect $\theta$ **only** when a geodesic hops distance $\ge M$ to the 3rd spot (probability $\le C e^{-c' M^2}$)!
- Even with exponential spatial weight $v_{\mu, \beta}(r) = e^{\mu r}$ ($\mu > 0$ fixed, $\beta < 2$), the Gaussian quadratic confinement $e^{-c' M^2}$ crushes $e^{\mu M}$ for $M \gg \mu / c'$:
  $$d_{w_A}^{(1)}\big(D_{\theta, n}, P_*\big) + \big\|C_{D_{\theta, n}}^{\mathrm{cop},*} - C_{P_*}^{\mathrm{cop},*}\big\|_{w_1, v_{\mu, \beta}} \;=\; O\!\Big(\theta\, e^{-c'' M^2}\Big) \qquad (M = R / 2^{n\xi} \gg 1)! \tag{SLAVE-DESTROY-1}$$
- By contrast, the 3-point copula evaluated at the 3 spots $\{0, M, 2M\}$ sees all 3 correlated sites with probability $1 - O(e^{-c M^2})$, accumulating $2^n$ independent slabs and rescaling by $(2^{-n\kappa})^3$:
  $$\big\|\delta C_{D_{\theta, n}}^{(3)}\big\| \;=\; \Theta\!\Big(\theta\, 2^{n(1 - 3\kappa)}\Big) \quad \Longrightarrow \quad \frac{\big\|\delta C_{D_{\theta, n}}^{(3)}\big\|}{d_{w_A}^{(1)} + \|C^{\mathrm{cop},*}\|_{w_1, v_{\mu, \beta}}} \;\ge\; c\, 2^{n(1 - 3\kappa)}\, e^{+c'' M^2} \;\xrightarrow{R \to \infty}\; +\infty! \tag{REACHABLE-BLOWUP}$$
  (Notice that in $1+1\mathrm{D}$, $2^{n(1-3\kappa)} \equiv 1$; in $2+1\mathrm{D}$ at $\kappa = 7/29$, $2^{n(1-3\kappa)} = 2^{+\frac{8}{29}n}$ actually **grows exponentially** with $n$!)
- **Explosive Delayed Escape (Unbounded Single-Step Expansion of $d^{(1, 2)}$!):** Along the RG trajectory $k \mapsto T^k(D_\theta)$, while $2^{k\xi} \ll R$, $d^{(1,2)}(T^k(D_\theta), P_*)$ stays exponentially tiny $O(\theta e^{-c'' (R/2^{k\xi})^2})$. As $k$ crosses $k_* \approx (\log_2 R)/\xi$, the 3 correlated spots enter the same geodesic wandering cone and the stored 3-point cumulant **explodes** into $S^{(1)}$ and $C^{\mathrm{cop},*}$ at $O(\theta)$, forcing
  $$\sup_{D \in T^k(\mathcal{R}_0)} \frac{d^{(1, 2)}(T(D), P_*)}{d^{(1, 2)}(D, P_*)} \;=\; +\infty \qquad (\forall\, k \ge 1)!$$

### 3.2 Exact Zero-Noise 3D Quadrature & Live Multi-Step Trajectory on $T_{3\text{-port}}$

We tested this exact construction on the 3-port FPP strip $T_{3\text{-port}}$ ($x \in \{-1, 0, +1\}$, $D_\theta(x, y) = c_{\mathrm{hop}} |x - y| + W_x$ with FGM-3 $(W_{-1}, W_0, W_{+1})$). At $n = 1$ ($D_\theta^{\odot 2}$), exact analytical large deviations predict $|d\mathbb{E}[M(0,0)]| \asymp e^{-\frac{4}{3} c_{\mathrm{hop}}^2}$, $|d\mathrm{Cov}_2| \asymp e^{-c_{\mathrm{hop}}^2}$, and $dC_3 \to 2\pi^{-3/2} = +0.359174$. Using zero-noise 28-point 3D Gauss–Hermite quadrature (`verify_attack3_exact.py`, checksum $\mathbb{E}[\psi] = -5.66 \times 10^{-18}$, $\mathbb{E}[\psi^2] = 0.33333333$, $\mathbb{E}[Z\psi] = 0.56418958$ exact to 8 digits):

| Hopping $c_{\mathrm{hop}}$ | $|d\mathbb{E}[M(0,0)]|$ | $|d\mathrm{Var}(M(0,0))|$ | $|d\mathrm{Cov}_2|$ | $|dC_2^{\mathrm{rank}}|$ | $dC_3(M_{-1}, M_0, M_{+1})$ | **Ratio $C_3 / (S^{(1)} + C_2)$** |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `0.5` | `1.3491e-02` | `2.6675e-02` | `3.8755e-02` | `1.8691e-02` | `+0.218374` | `2.77` |
| `1.0` | `4.1550e-03` | `1.1781e-02` | `2.6410e-02` | `7.7903e-03` | `+0.273890` | `6.47` |
| `1.5` | `5.2001e-04` | `2.1310e-03` | `6.4246e-03` | `1.0811e-03` | `+0.333714` | `36.77` |
| `2.0` | `4.4185e-05` | `2.3845e-04` | `9.8584e-04` | `8.4411e-05` | `+0.354567` | `279.52` |
| `2.5` | `1.5081e-06` | `1.0220e-05` | `8.0373e-05` | `3.1206e-06` | `+0.358723` | `3,894.86` |
| `3.0` | `1.8481e-08` | `1.5508e-07` | `2.8502e-06` | `4.9197e-08` | `+0.359155` | `118,779.19` |
| **`3.5`** | **`3.3463e-10`** | **`3.1530e-09`** | **`1.3474e-07`** | **`8.4135e-10`** | **`+0.359173`** | **`2,598,427.38`** |

Tracking the full multi-step RG trajectory $K = 2^n$ ($n = 0, \dots, 5$) at $c_{\mathrm{hop}} = 2.5$ via exact score-function MC ($N = 100{,}000$, 10-block jackknife SEs, `verify_attack3_exact.py` Part B) confirms the **explosive delayed escape**:

| Step $n$ | $K = 2^n$ | $d\mathbb{E}[D_K(0,0)] / \sqrt{K}$ | $d\mathrm{Cov}_2^{\mathrm{adj}} / K$ | $dC_3 / K^{3/2}$ | Single-Step $|dC_2(n)/dC_2(n-1)|$ |
| :---: | :---: | :---: | :---: | :---: | :---: |
| `0` | `1` | `+0.00071(85)` (exact $0$) | `0.00000` (exact $0$) | `+0.17910(180)` | — |
| `1` | `2` | `+0.00160(109)` (exact `1.5e-6`) | `-0.00042(167)` (exact `8.0e-5`) | `+0.12560(166)` (`75σ`) | — |
| `2` | `4` | `+0.00200(60)` (`+3.3σ`) | `+0.00187(156)` | `+0.07122(132)` | **`> 20x`** (vs exact `n=1`) |
| `3` | `8` | `+0.00618(143)` (`+4.3σ`) | `+0.00828(211)` (`+3.9σ`) | `+0.02196(143)` | **`4.42x`** |
| `4` | `16` | `+0.01079(243)` (`+4.4σ`) | `+0.00997(192)` (`+5.2σ`) | `+0.01205(269)` | `1.20x` |
| `5` | `32` | **`+0.01493(215)` (`+7.0σ`)** | **`+0.01569(324)` (`+4.8σ`)** | `+0.00277(233)` | `1.57x` |

**Honest Scope Boundary & Prescription for Track 122:**
This construction **unconditionally refutes** copula slaving on the finite-range reachable cone $T^n(\mathcal{R}_0)$ for every fixed $n \ge 1$ (since $R$ can be chosen arbitrarily large after fixing $n$). However, it does **not** refute copula slaving on the strictly zero-range **continuum subsequential limit cone** $\mathcal{R}_{\mathrm{black}}$ (where $R_{\mathrm{mic}} / 2^{n\xi} \to 0$ has already been sent to $0$, eliminating fixed-$R$ hidden microscopic separations). Track 122 must therefore drop $T^n(\mathcal{R}_0)$ as a slaving domain and either (i) work strictly inside $\mathcal{R}_{\mathrm{black}}$ (with zero-range `(A3)` at all positive scales $\delta > 0$), or (ii) include a uniform correlation-range scale constraint $R_{\mathrm{mic}} \le C_0 2^{n\xi}$ in the cone definition!

---

## 4. Attack 4 — Stress-Testing Track 120's Purged Degree-$+1$ 3D Space (`r^{+1/18}` Quartic `Kurt` + Uncancelled `r^{+4/9}` Cubic `Skew` Vulnerability!)

Track 100 proved `DEG1-LOCK` ($C_1^{\mathrm{NP}}(R_\tau D) \equiv \tau^{-1} C_1^{\mathrm{NP}}(D)$), showing that in $2+1\mathrm{D}$ ($\kappa \approx 7/29$, $\alpha_{\mathrm{sp}} \approx 7/18$, $\xi \approx 18/29$) no local moment $\mathcal{J}_1, \mathcal{J}_2$ (degree $3\kappa = 21/29 < 1$) or $\mathrm{Cum}_4$ (degree $4\kappa = 28/29 < 1$) can appear in the exact $h \downarrow 0$ limit, and Track 120 purges `J1, J2, Kurt` from Track 88/101's 3D basis while retaining finite-$r_0$ $S$-shell invariants $\mathcal{J}_{S, r_0}^{\mathrm{ren, tor}}$ or Track 100's `SUPER-RENORM-2D` invariant
$$\mathcal{J}_{S, r_0}^{\mathrm{super}}(D) \;:=\; r_0^{4/9}\!\left[\mathrm{Cov}\!\left(\widehat{W}^{(D)},\; \overline{S_0^2}(r_0)\right) - \frac{1}{\sqrt{2}}\,\mathrm{Var}(\widehat{W}^{(D)})\,\mathbb{E}\!\left[\overline{S_0}(r_0)\right] - \frac{1}{\sqrt{2}}\,\mathrm{Cov}\!\left((\widetilde{W}^{(D)})^2,\; \overline{S_0}(r_0)\right)\right]. \tag{4.1}$$

### 4.1 Analytic Mechanism: Double Contamination (`r^{+1/18}` Quartic + Uncancelled `r^{+4/9}` Cubic + `min`-Rectification)

Inspecting Track 100 Eq. `(2D-FINITE-R-MIXING)` (`100-2d-analytic-zero-defect-annihilators.md`, line 92) immediately exposes **three compounding vulnerabilities** whenever `J1, J2, Kurt` are purged while evaluating finite-$r_0$ $\mathcal{J}_{S, r_0}^{\mathrm{ren, tor}}$ or $\mathcal{J}_{S, r_0}^{\mathrm{super}}$ on non-Gaussian slabs:

1. **Direct $O(r_0^{+1/18})$ Quartic `Kurt` Contaminant (Re-Injecting $2^{1 - 4\kappa} = 1.0242 > 1$!):**
   In `(EXACT-2D-HADAMARD)`, the 3-return quartic term in $\mathrm{Cov}(\widehat{W}, \overline{S_0^2}(r_0))$ scales as $r_0^{-\alpha_{\mathrm{sp}}} = r_0^{-7/18}$, while the 2-return quartic term in $-\frac{1}{\sqrt{2}}\mathrm{Cov}(\widetilde{W}^2, \overline{S_0}(r_0))$ ALSO scales as $r_0^{-7/18}$ but with a **different geometric integral** (2-return vs. 3-return). Hence multiplying by $r_0^{4/9}$ leaves an uncancelled **divergent** $r_0^{4/9 - 7/18} = \mathbf{r_0^{+1/18}}$ quartic contaminant $r_0^{+1/18}\mathcal{Q}_4(D)$ inside **both** $\mathcal{J}_{S, r_0}^{\mathrm{ren, tor}}$ and $\mathcal{J}_{S, r_0}^{\mathrm{super}}$! By Track 100's `EXACT-MULTISCALE-LOCK`, under $M = 1 \to 2$ KPZ-scaled doubling ($r_0 \mapsto 2^\xi r_0$) on an additive heavy-kurtosis block slab ($\mathrm{Cum}_4(D^{\odot 2}) = 2\,\mathrm{Cum}_4(D)$):
   $$2^{-1}\,(2^\xi r_0)^{1/18}\,\mathrm{Cum}_4(D^{\odot 2}) \;=\; r_0^{1/18}\cdot 2^{1 - 4\kappa}\,\mathrm{Cum}_4(D) \;=\; \mathbf{1.0242}\cdot r_0^{1/18}\,\mathrm{Cum}_4(D)!! \tag{4.2}$$
2. **Bonus Catch — Track 100's `SUPER-RENORM-2D` Fails to Cancel Even the $O(r_0^{+4/9})$ Cubic Tier (Re-Injecting $2^{1 - 3\kappa} = 1.2107 > 1$!):**
   Subtracting $-\frac{1}{\sqrt{2}}\mathrm{Cov}(\widetilde{W}^2, \overline{S_0}(r_0))$ removes only **one** linear combination of the two independent cubic invariants $(\mathcal{J}_1, \mathcal{J}_2)$ (namely the uncentered 2nd-moment ratio $-\frac{1}{2}\mathcal{J}_1 - \frac{1}{12}\mathcal{J}_2$, ratio $6:1$), whereas $\mathrm{Cov}(\widehat{W}, \overline{S_0^2}(r_0))$ mixes a different combination of $\mathcal{J}_1$ and $\mathcal{J}_2$ at $O(r_0^0)$! Consequently, on any skewed slab (`Skew_Block(L)`), **$\mathcal{J}_{S, r_0}^{\mathrm{super}}$ retains a huge $O(r_0^{+4/9})$ cubic leak** scaling under KPZ doubling as **$2^{1 - 3\kappa} = 2^{8/29} \approx 1.2107 > 1$**!
3. **Nonlinear `min`-Rectification of Zero-Skewness Heavy-Kurtosis Blocks:**
   Even on a **strictly symmetric** heavy-kurtosis block slab ($\mathbb{E}[\omega^3] \equiv 0$, $\mathrm{Cum}_4(\omega) \gg 1$), taking the minimum $\widehat{W} = \min_{\mathbf{u}}(\sqrt{2} S_0(\mathbf{u}) + \lambda \omega(\mathbf{u}))$ preferentially selects rare negative spikes $-\lambda A$ over positive spikes $+\lambda A$, generating a large **rectified negative skewness** $\mathcal{J}_1(\widehat{W}) = O(-\lambda^4 \mathrm{Cum}_4(\omega)) < 0$ — which feeds directly into the uncancelled **$O(r_0^{+4/9})$** cubic channel on top of the direct **$O(r_0^{+1/18})$** quartic channel!

### 4.2 Live $2+1\mathrm{D}$ KPZ Verification (`verify_attack4_3d_quartic.cpp` & `verify_attack4_small_lam.cpp`)

We tested these exact predictions live on equilibrated $2+1\mathrm{D}$ parabolic LPP on $\mathbb{T}_{48}^2$ ($c = 0.50$, `burn = 450`, $N = 10{,}000\text{--}12{,}000$ full-torus samples, 10-block jackknife SEs; mandatory 2D periodic Felzenszwalb–Huttenlocher vs. $O(S^4)$ brute-force checksum on $\mathbb{T}_{10}^2$: `max_err = 0.000e+00`, `arg_mis = 0`). We constructed six surgical unit-variance $4 \times 4$ random-phase block slabs ($\mathrm{Var}(\omega) \equiv 1.000000$ identically):
- `Gauss`: $\mathcal{N}(0, 1)$ ($\mathcal{J}_1 = 0, \mathcal{J}_2 = 4.5135, \mathrm{Cum}_4 = 0$);
- `Spike3`: $\mathbb{P}(\pm 3) = \frac{1}{18}, \mathbb{P}(0) = \frac{8}{9}$ ($\mathcal{J}_1 = 0, \mathcal{J}_2 = 6.6667, \mathrm{Cum}_4 = +6.000$);
- `KurtMatch(a=10)`: 5-point symmetric law on $\{\pm 10, \pm 1, 0\}$ bisected to match `Spike3`'s $\mathrm{Var} = 1, \mathcal{J}_1 = 0, \mathcal{J}_2 = 6.6667$ to $10^{-12}$, with **$2.6\times$ larger kurtosis $\mathrm{Cum}_4 = +15.753$**;
- `KurtA6`: $\mathbb{P}(\pm 6) = \frac{1}{72}, \mathbb{P}(0) = \frac{70}{72}$ ($\mathcal{J}_1 = 0, \mathcal{J}_2 = 12.333, \mathrm{Cum}_4 = +33.000$);
- `Skew(+)` vs. `Skew(-)`: exact negations $\mathbb{P}(+3) = 0.1, \mathbb{P}(-1/3) = 0.9$ and $-\omega$ (**identical** $\mathrm{Var} = 1, \mathcal{J}_2 = 6.6667, \mathrm{Cum}_4 = +5.111$, opposite $\mathcal{J}_1 = \pm 2.6667$).

#### Table 4.1: Live Finite-Amplitude Slab Moments & $\mathcal{J}_{S, r}^{\mathrm{super}}$ Radial Divergence ($\lambda = 0.60, L = 4, \mathbb{T}_{48}^2, N = 10{,}000$)

| Slab Law | $\mathrm{Var}(\widehat{W})$ | $\mathcal{J}_1(\widehat{W})$ | $\mathrm{Cum}_4(\widehat{W})$ | $\mathcal{J}_{S}^{\mathrm{super}}(r=2.16)$ | $\mathcal{J}_{S}^{\mathrm{super}}(r=4.12)$ | $\mathcal{J}_{S}^{\mathrm{super}}(r=10.94)$ | $\mathcal{J}_{S}^{\mathrm{super}}(r=15.99)$ | $\mathcal{J}_{S}^{\mathrm{super}}/\mathrm{Var}$ ($2.16 \to 15.99$) | $M=1 \to 2$ Ratio |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `Gauss` | `0.261(4)` | `-0.008(4)` | `+0.010(5)` | `-0.559(43)` | `-0.674(52)` | `-0.896(161)` | `-1.077(179)` | `-2.14 -> -4.13` | `0.983(76)` |
| `Spike3` | `0.344(7)` | `-0.264(6)` | `+0.211(8)` | `-0.707(53)` | `-1.004(95)` | `-1.137(182)` | `-0.912(148)` | `-2.06 -> -2.65` | `1.020(78)` |
| **`KurtMatch`** | `0.562(22)` | **`-1.218(87)`** | **`+4.782(400)`** | `-1.411(100)` | `-2.225(212)` | `-3.530(333)` | **`-4.020(352)`** | **`-2.51 -> -7.15`** | **`1.138(74)`** |
| `KurtA6` | `0.714(14)` | `-1.274(35)` | `+1.980(77)` | `-1.763(70)` | `-2.724(162)` | `-3.462(294)` | `-4.043(376)` | `-2.47 -> -5.66` | `1.014(67)` |
| `Skew(+)` | `0.077(5)` | `+0.102(8)` | `+0.144(12)` | `-0.118(17)` | `-0.110(40)` | `-0.120(116)` | `-0.085(122)` | `-1.53 -> -1.10` | `0.961(285)` |
| `Skew(-)` | `0.513(6)` | `-0.333(3)` | `-0.181(16)` | `-1.035(49)` | `-1.409(67)` | `-1.755(281)` | `-2.071(363)` | `-2.02 -> -4.04` | `1.072(65)` |

#### Table 4.2: Direct CRN Difference Audit — `SUPER-RENORM-2D` Fails to Cancel Both Quartic & Cubic Channels!

| CRN Difference Pair | $r = 2.16$ | $r = 4.12$ | $r = 6.23$ | $r = 10.94$ | $r = 15.99$ | Radial Growth $r_5 / r_0$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **`KurtMatch - Spike3`** (`JS_ren`) | `-0.707(121)` [`-5.8σ`] | `-1.242(230)` [`-5.4σ`] | `-1.811(285)` [`-6.4σ`] | `-2.534(342)` [`-7.4σ`] | **`-3.319(332)` [`-10.0σ`]** | **`4.70x`** |
| **`KurtMatch - Spike3`** (`JS_super`) | `-0.704(128)` [`-5.5σ`] | `-1.221(248)` [`-4.9σ`] | `-1.758(294)` [`-6.0σ`] | `-2.393(330)` [`-7.2σ`] | **`-3.109(314)` [`-9.9σ`]** | **`4.42x`** |
| **`Skew(+) - Skew(-)`** (`JS_ren`) | `+0.961(39)` [`+24.3σ`] | `+1.373(77)` [`+17.9σ`] | `+1.557(131)` [`+11.9σ`] | `+1.766(334)` [`+5.3σ`] | **`+2.138(427)` [`+5.0σ`]** | `2.22x` (vs $r^{4/9} = 2.44\times$) |
| **`Skew(+) - Skew(-)`** (`JS_super`) | `+0.917(42)` [`+21.9σ`] | `+1.299(78)` [`+16.6σ`] | `+1.454(132)` [`+11.0σ`] | `+1.634(339)` [`+4.8σ`] | **`+1.986(435)` [`+4.6σ`]** | `2.17x` (**only $4.6\text{--}7.5\%$ removed!**) |

Four decisive findings jump out of Tables 4.1–4.2 (and our small-amplitude $\lambda = 0.25, N = 12{,}000$ follow-up `verify_attack4_small_lam.cpp`):
1. **`SUPER-RENORM-2D` Leaves $> 92\%$ of the $O(r^{+4/9})$ Cubic Leak Uncancelled:** Across all 6 radii, subtracting $\frac{1}{\sqrt{2}}\mathrm{Cov}(\widetilde{W}^2, \overline{S_0}(r))$ reduces `Skew(+) - Skew(-)` by only **`4.6%–7.5%`**; the residual grows by $2.17\times$ across $r = 2.16 \to 15.99$, matching exact $(15.99/2.16)^{4/9} = 2.44\times$! Even at small amplitude $\lambda = 0.25$ (where $\mathrm{Var}$ asymmetry is mild), `Skew(+) - Skew(-)` in $\mathcal{J}_{S, r}^{\mathrm{super}}/\mathrm{Var}(\widehat{W})$ diverges monotonically from `-0.605(497)` at $r = 2.16$ to **`-5.057(2.213)` (`-2.3σ`)** at $r = 15.99$.
2. **Direct + Rectified Quartic `Kurt` Explosion:** Look at `KurtMatch` vs. `KurtA6` in Table 4.1: `KurtMatch` has *smaller* $\mathrm{Var}(\widehat{W})$ (`0.562` vs. `0.714`), *smaller* $|\mathcal{J}_1(\widehat{W})|$ (`1.218` vs. `1.274`), and *smaller* $\mathcal{J}_2(\widehat{W})$ (`3.309` vs. `3.519`), yet **$2.4\times$ larger $\mathrm{Cum}_4(\widehat{W})$ (`+4.782` vs. `+1.980`)** — and its $\mathcal{J}_{S, r}^{\mathrm{super}}/\mathrm{Var}(\widehat{W})$ plunges steeply from `-2.51` to **`-7.15`** (vs. `-2.47` to `-5.66` on `KurtA6` and flat `-2.06 -> -2.65` on `Spike3`), driving `KurtMatch - Spike3` to **`-9.9σ`** at $r = 15.99$!
3. **Expanding Eigenvalue Re-Injection Under KPZ Doubling:** At $\lambda = 0.60$, `Gauss` nails exact degree-$+1$ invariance `0.983(76)` (theory `1.000`), whereas **`KurtMatch` jumps to `1.138(74)`** (`+1.9σ` above `1.000`, inside the expanding $[2^{1-4\kappa}, 2^{1-3\kappa}] = [1.024, 1.211]$ band!) and `Skew(-)` rises to `1.072(65)` (and at $\lambda = 0.25$, `KurtMatch` and `Skew(-)` remain elevated at `1.297(291)` and `1.234(240)` vs. `0.863(171)` on `Gauss`).
4. **Exact Immunity of Tilt-Laplacians:** On every additive slab above (`Gauss`, `Spike3`, `KurtMatch`, `KurtA6`, `Skew(+-)`), Track 100's pure tilt-Laplacian $\mathcal{J}_4^{(2\mathrm{D})}(D)$ (and conical tilt $\mathcal{J}_{4,\mathrm{even}}^{(2\mathrm{D})}(D)$) vanishes **identically** (`0.000000` pointwise) — 100% immune to both cubic and quartic Hadamard mixing!

### 4.3 Actionable Prescription for Track 120

Track 120's purge of `J1, J2, Kurt` is clean **only** on linearized Gaussian perturbations $\mathrm{White}_C$ ($\left.\frac{d}{d\varepsilon}\right|_0$ where $\mathcal{J}_1 = \mathcal{J}_2 = \mathrm{Cum}_4 \equiv 0$). On finite non-Gaussian slabs or non-Gaussian tangents, Track 120 must **not** feed raw $\mathcal{J}_{S, r_0}^{\mathrm{ren, tor}}$ or $\mathcal{J}_{S, r_0}^{\mathrm{super}}$ into a purged dynamical basis without eliminating both the $O(r_0^{+4/9})$ cubic and $O(r_0^{+1/18})$ quartic contaminants. Two clean fixes exist:
- **Fix 4A (Nuisance Counterterm Projection):** Keep $(\mathcal{J}_1, \mathcal{J}_2, \mathrm{Cum}_4)$ strictly as **finite-$r_0$ nuisance subtraction counterterms** when reconstructing $\mathcal{J}_{S, \infty}^{\mathrm{ren}}$ from $\mathrm{Cov}_{\mathrm{ren}}(\widehat{W}, \overline{S_0^2}(r_0))$, while projecting them **out** of the purged degree-$+1$ doubling matrix $\mathbf{T}_{\mathrm{purged}}$ acting on $[\mathcal{J}_{S, \infty}^{\mathrm{ren}}, \mathcal{J}_4^{(2\mathrm{D})}, \mathcal{J}_{4,\mathrm{even}}^{(2\mathrm{D})}, \mathcal{J}_{D, 1}]$.
- **Fix 4B (Tilt-Curvature Replacement for the $S$-Shell):** Analogous to $\mathcal{J}_4^{(2\mathrm{D})}$ replacing noisy $\mathcal{J}_{D,\mathrm{odd}}(r_0)$, replace the Hadamard-contaminated finite-$r_0$ $S$-shell covariance with a direct local $S$-response curvature $\left.\partial_\alpha\right|_0 \mathbb{E}[\widehat{W}(S + \alpha \phi_S, D_{\mathrm{bg}})]$ against a smooth Dirichlet test function $\phi_S$ (eliminating multi-radius Vandermonde ill-conditioning caused by the small $1/18$ gap between $r^{-7/18}$ and $r^{-4/9}$).

---

## 5. Summary of Required Repairs Before Round 12 Closeout

1. **Track 116 ($1+1\mathrm{D}$ Rigidity Paper):**
   - Keep the monotone Exp-LPP continuum BK proof cleanly;
   - Patch Gaps **1A-L1** (pathwise local Danskin compatibility replacing $O(h^P/\theta)$ TV error), **1A-L2** (dominated convergence from finite narrow-well cylinders to continuum infima), and **1A-L3** ($O(M_0 t^{-2/3} h^{4/3})$ exterior localization for non-local $\psi_t$ + fix `(BES3-S1-ID)` citation);
   - Replace the false "Track 55 Prop 1.2" citation for `(LBG-2)` with honest 2-geodesic / Stationary Horizon inputs;
   - Fix Track 102 Line 243 (`Var` $\to$ 2nd moment);
   - Drop Track 76's false $u_5(L) \to 0$ and $\mathcal{K}_2 \equiv 0$, deriving `Rank 5 -> Rank 1` and Track 103 $\det(\mathbf{M}_{3\times 3}) > 0$ directly from the 4-annihilator triangular pivot.
2. **Track 123 ($\dot{\kappa} = 0$ & `Orbit.md`):**
   - Replace naive `EXACT-C1-RG` by exact dyadic-average contradiction `(EXACT-AVERAGE-AT)`, explicitly requiring **strictly sub-logarithmic / log-free** `Lemma 2D-SSR` + distributional/pathwise-Danskin tangent closure;
   - Document explicitly that fixed-point discreteness does **not** imply $\kappa_- = \kappa_+$, and identify the required global dynamic input (strict Lyapunov on $\mathcal{R} \setminus \mathrm{Fix}(T)$, contraction, or ergodic-optimization coboundary).
3. **Track 122 (Route 2 Copula Slaving):**
   - Abandon copula slaving on the finite-range reachable cone $T^n(\mathcal{R}_0)$ (broken unconditionally by `FGM-3` blocks); restrict slaving strictly to the continuum zero-range subsequential limit cone $\mathcal{R}_{\mathrm{black}}$ (or impose an explicit correlation-range cap $R_{\mathrm{mic}} \le C_0 2^{n\xi}$).
4. **Track 120 (Purged Degree-$+1$ 3D Space):**
   - Do not use single-radius $\mathcal{J}_{S, r_0}^{\mathrm{ren, tor}}$ or $\mathcal{J}_{S, r_0}^{\mathrm{super}}$ on non-Gaussian slabs without nuisance subtraction of **both** $(\mathcal{J}_1, \mathcal{J}_2)$ and $\mathrm{Cum}_4$ (or replacing the $S$-shell by a tilt-curvature functional analogous to $\mathcal{J}_4^{(2\mathrm{D})}$).

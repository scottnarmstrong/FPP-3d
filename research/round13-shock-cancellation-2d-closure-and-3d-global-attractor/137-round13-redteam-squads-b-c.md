# Track 137 (Round 13, Squad D — Wave 2 Red Team 2 of 2): Hostile *Annals*-Referee Audit of Squads B & C (Tracks 130–135)

**Auditor:** Track 137 (Round 13 Red Team — Squads B & C)
**Scope:** Line-by-line adversarial verification of all six Squad B & Squad C Wave 1 reports (`130` through `135`), cross-checked directly against the primary manuscripts (`pairs.tex`, `braids.tex`, `planar.tex`, `lpp-general.tex`, `palm.tex`, `compass.tex`), Round 12 Red Team (`125`), and three independent single-core numerical/analytic stress tests.

---

## Executive Red-Team Scorecard

| Track | Claim / Component | Verdict | Severity of Finding | Exact Diagnosis & Actionable Repair |
| :--- | :--- | :--- | :--- | :--- |
| **130** | `1A-L1`: Lemma 7.2 (Pathwise Local Danskin Telescoping Chain Rule) | **PASS (WITH 1 REAL ORDER-OF-LIMITS GAP IN DEF. 1.4(3))** | **Major (Repairable)** | Lemma 7.2 itself (4-step box telescoping, $C_0 \le 2$ independent of $P$, zero $1/\theta$ blowup) is **airtight**. **Catch 2A-1:** Def. 1.4(3) (line 170) & line 446 smuggle $\left.\frac{d}{d\theta}\right|_0 \lim_{h\downarrow 0} = \lim_{h\downarrow 0} \left.\frac{d}{d\theta}\right|_0$ as an unproved axiom because `(UNIF-REM)` (line 359) lacks a factor of $|\theta|$ (dividing by $\theta$ at fixed $h$ blows up as $O(h/\theta)$). *Fix:* differentiate $\overline{\Delta}_h(D_\theta)$ at $\theta = 0$ first via Lemma 7.2, then run Thms. 3.3–3.4 directly on the linearized integrand. |
| **130** | `1A-L2`: Lemma 7.1 (Dense-Net + Softmin DCT) | **PASS WITH MINOR PATCH** | Minor | A.s. uniqueness on $V \times V^+$ and $(n,\beta)$-uniform $L^2$ envelope pass completely. **Catch 2A-2:** Line 719's tie-event justification (*"overall Gaussian shift from $P_{*,I}(u_0,v_0)$"*) is sloppy. *Fix (3 lines):* Cameron–Martin tent-function shift $B_{\mathrm{br}} \mapsto B_{\mathrm{br}} + \theta g$ with $g \in H_0^1([a,b])$, $g \equiv 1$ on $V^+ \subset (a,b)$. |
| **130** | `1A-L3`: Sec. 3.2 & Thm. 3.4 (Non-Local `(EXACT-RANK-5-2T)` for $\psi_t$) | **PASS (WITH 3 TINY POLISH TYPOS)** | Cosmetic | Pure-`(LBG-1)` Brownian-bridge reflection hit bound $O(M_0^{11/10}\min(t,u)^{-2/5}h^{16/15}\mathrm{polylog})$ has exact scaling $\ell = (2r_0)^{2/5}\min(t,u)^{2/5}$ and **zero circularity** between $\Psi_t^{\mathrm{ext}}$ (radius $2r_0$) and Lemma 3.2(3) ($r_0^\pm \in [r_0/2, 3r_0/2]$). Polish: `4` $\to$ `16` in `(3.5)`; phrase line 424 barrier via $\mathrm{chord}_{L_1}$; log power $7/2 \to 4$ from random-time Lévy modulus. |
| **130** | `Prop 1.1`: 2D-Wedge Proof of `(LBG-2)` ($O(r^{1+1/16})$ on $\mathcal{L}$) | **SPLIT: PART (1) PASS; PART (2) FAIL AS SELF-CONTAINED** | **Major** | Part (1) (`(SH-5/4)` on 2-slope Stationary Horizon: $\alpha_R = \pi/3, \alpha_L = 2\pi/3 \implies -1 + \frac{1}{2}(3 + 3/2) = 5/4$) is **100% solid**. Part (2) (transfer to finite-$s$ $\mathcal{L}$, line 125) has **2 real gaps:** (a) mis-attributes cubic wandering tail $e^{-c N_0^3}$ to `(A6)` (under `(A6)`'s $\psi_1$/$\lambda^{3/2}$ tail, Cameron–Martin $e^{+C N_0^2}$ causes super-polynomial blowup); (b) cites Hammond 2019 / Dauvergne 2023 / BSS 2024 for an **$L^{10}$ Radon–Nikodym bound of 2-point Airy sheet directly against 2-slope SH** that none of those three papers proves. `(LBG-2)` remains an external 2-geodesic/SH property of $\mathcal{L}$. |
| **130** | `1B-2` & `1B-3`: Secs. 2.2 & 4 (Drop $u_5 \to 0$, $\mathcal{K}_2 \equiv 0$; Determinants) | **PASS (100% AIRTIGHT)** | None | Zero dangling references to `u_5(L) -> 0`, `\mathcal{K}_2 \equiv 0`, `w_2^* = 0`, or false `Track 55 Prop 1.2`. Uncentered $M_2(D) = -\frac{1}{2}\mathcal{J}_1 - \frac{1}{12}\mathcal{J}_2$, $\det(\mathbf{M}_{4\times 4}(L_1)) < 0$, $\det(\mathbf{M}_{3\times 3}(L_1)) > 0$, and $u_6(L_1) + u_7(L_1) = O(L_1^{-1/2})$ are all verified exact. |
| **131** | `Lemma A1-Patch` (10-Line Cube-Pressure) & Prop B2 (Cutoff Duhamel) & Target C | **PASS (100% AIRTIGHT)** | None | The 10-line Continuum Cube-Pressure Lemma patching $\mathbb{E}[D_{0,1}(0,0)] = 0$ without FKG/BK is a genuine gem. Cutoff Duhamel cleanly repairs both shift direction and right-Dini distributional PDE. Static Poisson no-go and Target C1–C3 fixes pass. |
| **131** | `Theorem B1-CONT` (Claimed Complete Bypass of 60-page `planar.tex`) | **PARTIAL FAIL / OVERSTATED** | **Major** | Steps 1–3 & 4-band order-preserving `gateprop` $-4S$ offset cancellation algebra are **100% exact** and genuinely eliminate ~75% of `planar.tex` (`h:cuts` through `v:sec`). **2 real bugs in Step 4:** (1) **Bug 2B-1 (line 215):** `A_{r'}^*` is **NOT** invariant under bounded-box swap $\sigma_r$ because $\mathcal{C}_r$ has width $D w(r) \ll Z' w(d_j)$, creating mixed Sample-(1)/Sample-(2) shells; `braids.tex` `Section choose` does NOT apply verbatim — `planar.tex` `Eq. (x:test)` & `Lemma x:freq` are strictly required. (2) **Bug 2B-2 (line 216):** $|\phi(\Delta\circ\sigma_{r_{j_*}}) - \phi(\Delta)| \le 4\|\phi'\|_\infty L^{a/3}$ is unproved unless `K_r` imports `planar.tex` `Eq. (x:G)`'s Item 3 $\Delta$-difference clause. |
| **132** | `Theorem 1.1` (`MICRO-FH-INSERT`), Thm. 1.2(1), Thm. 2.1, Thm. 5.1 & `lpp-general.tex` Audit | **PASS (100% AIRTIGHT)** | None | Deterministic zero-loss FH column insertion $U'(c) \le U(c)$, NN LPP proof, `SUBSEQ-EXACT-GAP`, and analytic `(R-CONT)` Poisson-wavelet refutation are all solid. Direct line-by-line spot-check of `lpp-general.tex` (`lem:concentration` line 252, `prop:formula`, `lem:mart`) **confirms zero hidden gaps**. |
| **132** | `Theorem 1.2(2)` (`MICRO-SCALE-LOCK`: $c T^{1/3} \le Q_T \le C T^{1/3}$ on FH Slabs, Zero FKG/BK) | **FAIL AS WRITTEN** | **Fatal (Without FKG+BK & Mesoscopic Scales)** | **3 concrete gaps:** (1) **Gap 2B-3:** Defining $W_T := \sqrt{T Q_T}$ gives the LHS upper bound trivially, but the RHS lower bound $\ge c W_T Q_h Q_r$ strictly requires BOTH geodesic coalescence `(COAL)` AND the actual wandering lower bound $W_T^{\mathrm{actual}} \ge c\sqrt{T Q_T}$, both requiring `FKG + BK` (contradicting line 107's "zero FKG/BK" claim). (2) **Gap 2B-4:** No proof that competition-cut jumps $|\zeta_c(t) - \zeta_c(t-1)|$ stay $O(1)$ on infinite-range FH slabs at fixed $r = h = r_0 = O(1)$ (Probe 2B live at $c_q = 0.02$ `Gauss`: $\mathbb{P}(|\Delta\zeta| > 3) = 0.253$, $\max|\Delta\zeta| = 9$). (3) **Gap 2B-5:** Mesoscopic repair under `FKG + BK` gives only $\kappa_-(D) \ge 1/3$, not sharp $c T^{1/3} \le Q_T$. |
| **133** | `Theorem 1.1` (Isolated Fix($T_2$) $\implies$ Continuously Self-Similar), Thms. 1.2, 2.2–2.4, 3.1 | **PASS (100% AIRTIGHT)** | None | Unconditional dyadic lift ($q_{D^{(k)}}(M^{-j}) = M^{-j\kappa_*}$ independent of $k \ge j$), antichain no-go, index uniqueness, 4-way dichotomy, Counterexamples 1–4, and Three-Pillar Barrier are all clean and solid. |
| **133** | `Theorem 2.1` (Global Rank-1 Ergodic-Support Collapse under `(H1)`) | **PARTIAL FAIL (LIMIT-SWAP BUG IN STEP 3)** | **Major (Repairable by Strengthening `(H1)`)** | Direct check of `palm.tex` (lines 145–181, 630–703) confirms `palm.tex` Thm. C **does** apply verbatim to unnormalized $\mathcal{P}_{A(\tau)} D$ on non-self-similar $D$. **Bug 2C-1 (lines 145–147):** Step 3 swaps $\lim_{s_1\downarrow 0, s_2\to\infty}$ past $\lim_{\tau\to 0}$ despite $(s_1, s_2)$-dependent error $o_{F, s_1, s_2}(\tau)$ (which blows up as $s_1 \downarrow 0$); repairing requires either uniform-in-$(s_1, s_2)$ `(H1)` or weak $C^1$/Lipschitz regularity of $\tau \mapsto \mu_{\Phi_\tau D}$ (contradicting "Zero $C^1$ Smoothness"). Also `(H1)` already excludes log-periodic harmonics (as admitted in Test 3). |
| **134** | `Theorem 1A` (`DIST-EXACT-AVG-F/AT`), Thms. 2A, 2B, 3A, 3B, 3C (`WEAK-LAS-BYPASS`) | **PASS (100% AIRTIGHT)** | None | Purely distributional 2-variable independent-slab chain rule (`1A`), 3 No-Go obstructions (`2A`), weak non-Lipschitzness (`3B`), and `(UNIF-WEAK-ATTR)` $\implies$ weak Lyapunov stability excluding Vinograd homoclinic escape (`3C`) all survive hostile review completely. |
| **134** | `Theorem 1B` (`LOG-FREE-FW-COLLAPSE`, Part (2)) | **FAIL (DIRECT CROSS-TRACK CONTRADICTION)** | **Fatal (Needs `PALM-FR(1)`)** | Part (1) ($m \ge 5$ decay) passes. **Bug 2C-2 (lines 58, 109, 115):** Claiming unpinned `(DETILT-MIX-TV) > 11/9` projects Palm-pinned 2-well shell fluctuations onto ONLY the 2D tilt response $(c_{\bar{\mathbf{v}}}, c_{\Delta\mathbf{v}})$ without `PALM-FR(1)` is **directly refuted by Track 135 Thm. 2.1** (Palm-Persistence Amplification Gap: $O(\lambda_r^{-2-\beta_0})$ unpinned residuals amplify by $\lambda_r^2$ on $\{S \ge 0\}$ into $r_S$ Palm-pinned $O(\lambda_r^{-\beta_0})$ modes!). When $\kappa_n \neq \kappa_0$, ONLY pure shear $\bar{\mathbf{v}}$ cancels, NOT $\Delta\mathbf{v}$ or $\mathcal{J}_S^{\mathrm{ren}}$. |
| **134** | `Theorem 1C` (`WEAK-KAPPA-ISOLATION`, Part (3) — Proof of `(ARRIVAL-CONT)`) | **FAIL (LIVE $M_1^{2-\alpha_0}$ HESSIAN BLOWUP)** | **Fatal** | Parts (1)–(2) (exact cancellation $\frac{\delta_n}{1+\kappa_n} + \xi_0(1-\alpha_{\mathrm{sp}}(\kappa_n)) \equiv \frac{1-\kappa_0}{2}$, `(1.7)`, `(EXACT-CONJ-PA)`) are **100% exact**. **Bug 2C-3 (lines 139–141, 156–161):** On $\mathbb{R}^2$, $\Psi_n(\mathbf{v}_-, \mathbf{v}_+) = -\infty$ for all $\mathbf{v}_- \neq \mathbf{v}_+$. On finite $B(\mathbf{0}, M_1)$, Probe 3B proves live that $\partial_{\Delta v}^2 \mathbb{E}[\widehat{W}_{B(0,M_1)}(\Delta v)]|_{\Delta v=0} \sim -c M_1^{2-\alpha_0} \to -\infty$ (`-0.13 M_1^{3/2}` across $M_1 = 8\dots 128$ in 1+1D; $-c M_1^{29/18}$ in 2+1D!), destroying any uniform-in-$M_1$ $C^3$ bound and invalidating the $M_1 \to \infty$ before $\theta \downarrow 0$ limit in `(1.9)`. Also omits $\mathcal{J}_S^{\mathrm{ren}}$. |
| **135** | Mission 1: $\mathcal{J}_{S,r}^{\mathrm{clean}}$ + `Joint2p` Calibration & Tables 2.2–2.3 | **PARTIAL FAIL (ILL-CONDITIONED & LEAKS UNDER `Cum_6`)** | **Major (Empirical)** | Analytic identification of `Cum_4` $r^{1/18}$ leak is valid, **but `Joint2p` fails adversarial stress-testing:** (1) $r^{1/18}$ varies by only ~10% over $r \in [2.16, 11.55]$, making `Joint2p` violently unstable across seeds (our Test A: $\alpha_1^* \in [-0.04, +1.37]$, $\alpha_4^* \in [-2.23, +0.26]$, JK SE $1.971$; matching Track 135's own $5.4\times$/$38\times$ jump between `exp1` and `exp2`); (2) noisy $\alpha_4^*$ inflates SE by $16.8\times$–$19.2\times$, disguising unresolved bias as small $z$-scores; (3) bounded $\psi_1$ slab `AdvCum6(A=9)` leaks past `Joint2p` with a **`-3.2σ` clean radial drift** (`-4.680 ± 1.441`) and collapsed `1->2` ratio `-0.200(1.766)`; (4) Table 2.3 omits main-seed `1->2` for three `CLEAN Purged` rows computed by `exp2` line 924. |
| **135** | Mission 2: Thms. 2.1, 2.2 (`EXACT-J4-SHEAR/INV`, `BARE-DIL-TAIL-KILL`), Thm. 2.3 | **PASS (WITH 1 SCOPE FIX IN `ANALYTIC-T22-KILL`)** | Moderate | Thm. 2.1 (`PALM-FR(1)` honesty catch), `EXACT-J4-SHEAR/INV`, `BARE-DIL-TAIL-KILL`, and Thm. 2.3 (analytic Rank $\to 1/2$ given `PALM-FR(1)`) are **solid passes**. **Catch 2D-3:** `ANALYTIC-T22-KILL` (line 294) falsely asserts $\mathbf{T}_2|_{\mathbb{R}^{r_*}} = \mathbf{I}_{r_*}$ and $\mathbf{T}_{12} \equiv 0$ for *general* $r_S \ge 2$ (counterexample: 1+1D `White-Sandwich` $\dot{\mathcal{J}}_5^{\mathrm{ren}}$). Under **`PALM-FR(1)` ($r_S = 1$)** specifically, it is 100% valid via `BARE-DIL-TAIL-KILL` + `EXACT-C1-RG` + `EXACT-J4-INV`. |
| **135** | Mission 2: `Theorem 2.4` (`EXACT-EIG-TELESCOPE` Killing $|\lambda| > 1$ & Rotating $|\lambda| = 1$) | **PARTS (1)–(3) GENUINE KILLER PASS; PART (4) FAIL** | **Major (Part (4) Invalid)** | **Resolution of the Relevant-Mode Paradox:** Non-circular proof by contradiction! Every nonzero $|\lambda| > 1$ mode is forced to violate `2D-SSR`, while `Lemma 2D-SSR` holds unconditionally for every $\dot{\Delta} \in \mathcal{T}_{P_*}^{(D_4)}$ via gauge annihilation — **genuinely killing all point-spectrum $|\lambda| > 1$ modes inside $\mathcal{T}_{\mathrm{adm}}^{\mathrm{Danskin},(D_4)} / \mathbb{R}\mathbf{1}$** (rotating $|\lambda| = 1, \lambda \neq 1$ needs log-free `2D-SSR`, hence `PALM-FR(1)`). **Catch 2D-1 (Lethal Banach-Space Mismatch in Part (4), lines 366–374):** Track 99 Thm. 4.3 proves $r_{\mathrm{ess}}(\mathbf{T}_2) < 1$ ONLY on the projected radial-shell Hilbert space $\mathcal{H}_\gamma^{\mathrm{deg1}}$ (which has infinite-dimensional $\ker(\Phi)$!), NOT for $\mathcal{L}_2^{\mathrm{bare}}$ on a full sheet-tangent Banach space $\mathcal{X}_{\mathrm{ir}}$. Does NOT prove $\rho(DT|_{P_*}|_{\mathcal{X}_{\mathrm{norm}}}) < 1$. **Catch 2D-2:** Line 358 cites 1D `1A-L2` without a $2+1\mathrm{D}$ replacement for `(LBG-1)`. |

---

## Attack 2A — Hostile Audit of Track 130 (829-Line "Final Patched" 1D Step 1 Proof)

Track 130 made substantial genuine progress over Round 12 (`125`), cleanly closing `1B-2`, `1B-3`, `1A-L3`, and the bulk of `1A-L1`/`1A-L2`. However, its claim of **"zero remaining gaps"** fails under *Annals*-level scrutiny: **two real mathematical gaps** (`Catch 2A-1` in Def. 1.4(3) and `Prop 1.1(2)`) and **two minor proof-level fixes** (`Catch 2A-2` in Lemma 7.1 and three polish items in Sec. 3.2/3.4) remain open.

### 1. Audit of `1A-L1` (Def. 1.4 & Lemma 7.2 — Pathwise Local Danskin Compatibility)

- **What Passes (Lemma 7.2, Lines 748–796):**
  The four-step reduction in Lemma 7.2 genuinely eliminates the $1/\theta$ blowup caught in Track 125 (`1A-L1`):
  1. **Step A (Lines 754–763):** On the finite-window confinement complement $E_{\mathrm{esc}}(0)^c$, $\mathbf{F}(\theta) \equiv \mathbf{F}^{\mathrm{constr}}(\theta)$ on a random neighborhood $|\theta| < \theta_0(\omega)$ (since the unique global minimizer lies strictly inside the open box $V_k \times V_k^+$), so $\dot{\mathbf{F}} \equiv \dot{\mathbf{F}}^{\mathrm{constr}}$ a.s. on $E_{\mathrm{esc}}(0)^c$. By `(A6)` wandering stretched-exponential tails, $\mathbb{P}(E_{\mathrm{esc}}(0)) \le C e^{-c(\log(1/h))^{3/2}} \ll h^P$, so Cauchy–Schwarz bounds the complement difference by $O(h^{P/2})$ with **zero $1/\theta$ factor**. *(Minor polish on line 761: uniform $L^2$-integrability of the difference quotients $(\mathbf{F}(\theta) - \mathbf{F}(0))/\theta$ should be justified by Vitali's theorem via the two-sided Danskin sandwich at $(u_i^*(0), v_i^*(0))$ and $(u_i^*(\theta), v_i^*(\theta))$ + `(A6)` moments, rather than bare pointwise DCT.)*
  2. **Step B (Lines 765–779):** The one-box-at-a-time telescoping product rule on the finite independent collection of slabs $\{D_{\theta, k}\}_{k=1}^{K_h}$ is exact:
     $$
     \left.\frac{d}{d\theta}\right|_0 \mathbb{E}\!\left[\Psi\!\left(\mathbf{F}^{\mathrm{constr}}(\theta)\right)\right] = \sum_{k=1}^{K_h} \left.\frac{d}{d\theta}\right|_0 \mathbb{E}\!\left[\Psi\!\left(\mathbf{F}^{\mathrm{constr}}(\theta e_k)\right)\right].
     $$
     Direct cross-check against `pairs.tex` (lines 511 and 572) confirms that for $d_\perp = 1$ a box width $R_{\mathrm{box}}(h) = (\log(1/h))^{C_0}$ with $C_0 \le 2$ (independent of $P$) already achieves stretched-exponential escape probability $\le \exp(-c (\log(1/h))^{3/2}) \ll h^P$ for every fixed $P > 0$.
  3. **Steps C–D (Lines 781–794):** Releasing the box constraint on the single perturbed slab $k$ incurs only $O(h^{P/2})$ error on $E_{\mathrm{esc},k}(0)^c$, and reducing to Lemma 7.1 gives exact identity with $\dot{\Delta}_{0, h}$ up to $O(h^{P/2})$.
  4. **Preservation under $\mathcal{L}_2^{\mathrm{bare}}$:** $\mathcal{T}_{\mathrm{adm}}^{\mathrm{Danskin}}$ is well-defined and preserved by $S_2^{\mathrm{bare}}$ on compacts (since midpoint wandering stays confined in $V_{\mathrm{mid}}$ with super-polynomial probability under `(A6)`). Moreover, Theorem 0.1(3) only invokes $\dot{\Delta}_0 \in \ker(\mathcal{L}_2^{\mathrm{bare}} - I)$ rather than iterating $\mathcal{L}_2^{\mathrm{bare}}$ on nonlinear curves.

- **REAL GAP (`Catch 2A-1` — Smuggled Order-of-Limits Cheat in Def. 1.4(3), Line 170, and Line 446):**
  Inspect Track 130's uniform remainder bound `(UNIF-REM)` (line 359):
  $$
  \sup_{\theta \in [-\theta_0, \theta_0]} \left|\overline{\Delta}_h(D_\theta) - \overline{C}_1^{\mathrm{NP}}(D_\theta) h\right| \le C h^{1+\varepsilon_0}.
  $$
  Notice there is **NO factor of $|\theta|$** on the right-hand side! If one takes the finite difference $\theta^{-1}\big(\overline{\Delta}_h(D_\theta) - \overline{\Delta}_h(P_*)\big)$ and sends $\theta \to 0$ at fixed $h > 0$, the remainder divides by $\theta$ and blows up as $O(h^{1+\varepsilon_0}/\theta) \to \infty$ — the exact order-of-limits obstruction exposed in Track 134 Theorem 1A(4).
  Track 130 tries to hide this swap by **writing the conclusion directly into Definition 1.4(3) (line 170)**: *"$D_\theta$ obeys uniform $C^1$ bounds in `(UNIF-REM)` so that $\left.\frac{d}{d\theta}\right|_0 \overline{C}_1^{\mathrm{NP}}(D_\theta) = \vec{\mathcal{K}} \cdot \dot{\vec{\mathcal{J}}}(\dot{\Delta}_0)$"*, and then citing it at line 446 (*"Linearized descent"*). As written, Definition 1.4(3) simply **assumes** the hardest analytic interchange in the linearized step!
  - **Clean Repair:** Do **not** differentiate the asymptotic expansion $\overline{\Delta}_h(D_\theta) = \overline{C}_1^{\mathrm{NP}}(D_\theta) h + O(h^{1+\varepsilon_0})$ with respect to $\theta$. Instead, differentiate $\overline{\Delta}_h(D_\theta)$ at $\theta = 0$ **first** at fixed $h > 0$ using Lemma 7.2 (obtaining the exact pathwise linearized functional $\dot{\overline{\Delta}}_h(\dot{\Delta}_0) = \mathbb{E}[\nabla\Psi(\mathbf{F}(0))\cdot \dot{\mathbf{F}}_h]$), and then apply Theorems 3.3–3.4 **directly** to the differentiated integrand $\dot{\overline{\Delta}}_h(\dot{\Delta}_0)$ to extract $\dot{\overline{\Delta}}_h(\dot{\Delta}_0) = (\vec{\mathcal{K}}\cdot\dot{\vec{\mathcal{J}}}(\dot{\Delta}_0)) h + O(h^{1+\varepsilon_0})$.
  - *(Minor order-of-deduction polish on line 820: deducing $\mathbf{w}^* \cdot \dot{\vec{\mathcal{J}}}(\dot{\Delta}_0) = 0$ from $\delta\sigma_*^2 = 0$ must first pass through Theorem 5.3's $\nu_{\dot{\Delta}_0} = \alpha \nu_{\dot{\mathcal{P}}}$, since $\delta\sigma_*^2 = 0$ alone yields $\vec{\mathcal{K}} \cdot \dot{\vec{\mathcal{J}}} = 0$, not $\mathbf{w}^* \cdot \dot{\vec{\mathcal{J}}} = 0$ directly.)*

### 2. Audit of `1A-L2` (Lemma 7.1 — Dense-Net + Softmin DCT)

- **What Passes (Lines 705–747):**
  - On the compact box $V \times V^+$, a.s. uniqueness of $(u_i^*, v_i^*)$ follows rigorously from `(LBG-1)` (Brownian-bridge law on $V^+$ has no simultaneous global minima of equal height).
  - For the $q_n$-point dense net, the softmin $\Phi_{n,\beta} \in C_b^\infty(\mathbb{R}^{q_n})$ satisfies $|\partial_{\theta} \Phi_{n,\beta}| \le \|\nabla\Psi\|_\infty \ell h^\kappa \Xi_{I, R}$ uniformly in BOTH $n$ and $\beta$, providing an $(n,\beta)$-independent $L^2$ dominating envelope. Passing $\beta \to \infty$ then $n \to \infty$ (even when $L_i = m_i$) is completely solid **provided the tie event $\mathcal{T}_i := \{M_i^* = \min(L_i, m_i)\}$ has probability zero**.

- **Minor Catch (`Catch 2A-2` — Sloppy Tie-Event Justification, Line 719):**
  Line 719 claims $\mathbb{P}(M_i^* = \min(L_i, m_i)) = 0$ by *"adding an overall Gaussian shift (from the continuous marginal law of $P_{*, I}(u_0, v_0)$)"*. That parenthetical is mathematically imprecise: $P_{*, I}(u_0, v_0)$ at one basepoint is **not** an independent additive constant shifting the entire sheet $P_{*, I}(\cdot, \cdot)$ uniformly over $V \times V^+$!
  - **Exact 3-Line Patch Using Only `(LBG-1)`:** Choose an open interval $(a, b)$ strictly containing $V^+ \subset [a', b'] \subset (a, b)$, and let $g \in H_0^1([a, b])$ be a deterministic piecewise-linear tent function with $g \equiv 1$ on $[a', b']$ and $g(a) = g(b) = 0$. Conditioned on the boundary values at $a, b$ and all exterior randomness $\mathcal{F}_{\mathrm{ext}}(a, b)$ (which completely determine $L_i$ and $m_i$!), `(LBG-1)` gives mutual absolute continuity of the sheet $X_A(\cdot) = \mathcal{L}_{0,s}(\cdot, \cdot)$ on $[a, b]$ with a Brownian bridge $B_{\mathrm{br}}$ on $[a, b]$. Under the Cameron–Martin shift $B_{\mathrm{br}} \mapsto B_{\mathrm{br}} + \theta g$, the measure remains equivalent while $M_i^* = \min_{V \times V^+} (H_{\mathrm{past}} + X_A + G_{\mathrm{fut}})$ shifts rigidly to $M_i^* + \theta$ and $\min(L_i, m_i)$ is unchanged. By Fubini's theorem, $\mathbb{P}(M_i^* = \min(L_i, m_i)) = 0$ (and identically for every finite net $M_{i,n}$).

### 3. Audit of `1A-L3` (Sec. 3.2 & Thm. 3.4 — Non-Local `(EXACT-RANK-5-2T)` for $\psi_t$)

- **Verdict: SOLID PASS (with 3 cosmetic polish items).**
  - **Dimensional & Hölder Check:** With $r_0 = M_0 h^{2/3}$, the choice $\ell = (2 r_0)^{2/5} \min(t, u)^{2/5}$ has exact spatial dimension $L^1$ ($[(L^1)^{2/5} (L^{3/2})^{2/5}] = L^{2/5 + 3/5} = L^1$). Checking the two error terms in `(3.4)`–`(3.5)`:
    $$
    \frac{\ell^{3/2}}{\min(t, u)} = \frac{(2 r_0)^{3/5} \min(t, u)^{3/5}}{\min(t, u)} = (2 r_0)^{3/5} \min(t, u)^{-2/5} = 2^{3/5} M_0^{3/5} \left(\frac{h}{\min(t, u)}\right)^{2/5},
    $$
    $$
    \frac{r_0}{\ell} = \frac{r_0}{(2 r_0)^{2/5} \min(t, u)^{2/5}} = 2^{-2/5} M_0^{3/5} \left(\frac{h}{\min(t, u)}\right)^{2/5}.
    $$
    They balance identically! Multiplying by the prefactor $M_0^{1/2} h^{2/3}$ (from the two-time Brownian-bridge excursion weight) yields
    $$
    M_0^{1/2} h^{2/3} \cdot M_0^{3/5} \min(t, u)^{-2/5} h^{2/5} = M_0^{11/10} \min(t, u)^{-2/5} h^{16/15} = o(h),
    $$
    exact to the last fraction!
  - **Zero-Circularity Check on $E_{\mathrm{hit}}(2 r_0)$:** $\Psi_t^{\mathrm{ext}}$ excises the **fixed** radius $2 r_0$, whereas Lemma 3.2(3) perturbs the inner bridge endpoints $r_0^\pm$ strictly inside $[r_0/2, \frac{3}{2} r_0] \subset (-2 r_0, 2 r_0)$. Thus $\Psi_t^{\mathrm{ext}}$ is genuinely $\mathcal{F}_{\mathrm{ext}}^{\mathrm{2T}}(2 r_0)$-measurable, completely decoupled from both the inner slab $D_h$ and the 2D backward heat equation on $(-2r_0, 2r_0)$.
  - **Three Cosmetic Polish Items:** (i) The constant `4` in `(3.5)` should be `16` because $x_0^\pm + \Delta_0 \le 2\Delta_0 \implies (x_0^\pm + \Delta_0)^2 / \ell \le 4 \Delta_0^2 / \ell$; (ii) Line 424 should state the $\mathcal{F}_{\mathrm{ext}}$-measurable barrier condition via the linear chord $\mathrm{chord}_{L_1}$ rather than $L_1$ inside $B(z_r, \ell)$; (iii) Line 437 applies the global Lévy modulus at the random hitting location $\zeta_j$, adding an extra $\sqrt{\log(s/h)}$ factor so $(\log(s/h))^{7/2}$ becomes $(\log(s/h))^4$ (still $o(h)$).

### 4. Audit of `Prop 1.1` (Track 130's New Self-Contained 2D-Wedge Proof of `(LBG-2)`)

- **Part (1) — `(SH-5/4)` on the 2-Slope Stationary Horizon (Lines 93–121): SOLID PASS.**
  Verified numerically and analytically in **Probe 1** (`verify_track137_analytic.py`):
  - Right-hand correlated pair $(U_2, X)$ has correlation $\rho_R = -1/2$, giving wedge angle $\alpha_R = \frac{\pi}{2} + \arcsin(-1/2) = \pi/3$ and persistence exponent $\nu_R = \pi/\alpha_R = 3$.
  - Left-hand correlated pair $(U_2, U_2 + X)$ has correlation $\rho_L = +1/2$, giving wedge angle $\alpha_L = \frac{\pi}{2} + \arcsin(+1/2) = 2\pi/3$ and persistence exponent $\nu_L = \pi/\alpha_L = 3/2$.
  - Summing over $O(r^{-1})$ dyadic blocks yields the exact persistence exponent
    $$
    -1 + \frac{\nu_R + \nu_L}{2} = -1 + \frac{3 + 3/2}{2} = \frac{5}{4} > 1.
    $$
  - Inequality `(1.2)` holds globally for all $z_0$ (for $\|z_0\| \ge 1$, $\mathbb{P} \le 1 \le \|z_0\|^{\pi/\alpha}$). *(Minor boundary polish: shrink test window length from $1$ to $1/2$ so $[kr - 1/2, (k+2)r + 1/2] \subset [-M, M]$ cleanly.)*

- **Part (2) — Transfer to Finite-$s$ Directed Landscape $\mathcal{L}$ (Lines 110, 123–129): FAILS SELF-CONTAINED CLAIM (2 REAL GAPS).**
  1. **Gap 2A-Prop1.1-(a) (Mis-attributed Cubic Tail vs. `(A6)` $\psi_1$ Collision):**
     Line 125 invokes *"generic `(A6)`"* for the cubic wandering tail $\mathbb{P}(|z_*(x_q)| > N_0 s^{2/3}) \le C e^{-c N_0^3}$, setting $N_0 = (\log(1/r))^{2/5}$ so that $e^{-c N_0^3} = e^{-c(\log(1/r))^{6/5}} \ll r^K$ while the Cameron–Martin $L^{20}$ shift factor $e^{+C N_0^2} = e^{+C(\log(1/r))^{4/5}} = o(r^{-\varepsilon})$ for all $\varepsilon > 0$.
     **HOWEVER**, Track 130's own `(A6)` (line 73) assumes ONLY $\psi_1$ single-point tails and $\exp(-c\lambda^{3/2})$ wandering! Under $\exp(-c N_0^{3/2})$, forcing the wandering tail $< r^{1+\varepsilon}$ requires $N_0 \ge C'(\log(1/r))^{2/3}$, making the Cameron–Martin factor $\exp(+C N_0^2) \ge \exp(+C''(\log(1/r))^{4/3}) \gg r^{-K}$ (**super-polynomial blowup**!). Even under sub-Gaussian $\exp(-c N_0^2)$ (**Probe 1** confirms at $r = 10^{-8}$: $N_0 = 3.255$, $\exp(-0.5 N_0^2) = 5.01\times 10^{-3} \gg r$, while $CM_{L^{20}} = 2.00\times 10^2$), balancing $\exp(-c N_0^2) < r^{1+\varepsilon}$ forces $\exp(+C N_0^2) \ge r^{-C(1+\varepsilon)/c}$, destroying $r^{1+1/16}$ unless $C/c < 1/16$. Thus Part (2) strictly relies on $\mathcal{L}$'s **specific cubic tail $\exp(-c N_0^3)$** (from Airy$_2$ $\exp(-\frac{4}{3}\lambda^{3/2})$ upper tail), **NOT** from `(A6)`.
  2. **Gap 2A-Prop1.1-(b) (Unproved & Mis-attributed $L^{10}$ Radon–Nikodym Bound):**
     Lines 110 and 125 cite `(Hammond 2019; Dauvergne 2023; Busani–Seppäläinen–Sorensen 2024)` for an **$L^{10}$ Radon–Nikodym bound** comparing the finite-$s$ 2-point Airy sheet $(\mathcal{L}_{0,s}(\cdot, x_q), \mathcal{L}_{0,s}(\cdot, x_r))$ directly against the 2-slope Stationary Horizon `(1.1)`. **None of those three papers proves that bound:** Hammond (2019) compares a *1-point* Airy$_2$ profile to a Brownian bridge; Dauvergne (2023) compares the *top-$k$ Airy line ensemble* to $k$ independent Brownian bridges; BSS (2024) constructs the Stationary Horizon as the semi-infinite Busemann process (infinite-horizon limit), not an $L^{10}$ density against finite-$s$ 2-point sheets. Consequently, Prop. 1.1(2) is **not** a self-contained proof of `(LBG-2)` on $\mathcal{L}$; `(LBG-2)` remains an imported external 2-geodesic/SH property of $\mathcal{L}$ (or must be proved separately via the 2-line Airy / Dauvergne–Sarkar–Virág sheet representation).

### 5. Audit of `1B-2` & `1B-3` (Secs. 2.2 & 4)

- **Verdict: 100% AIRTIGHT PASS.**
  Full-file search confirms **zero** dangling claims of $u_5(L) \to 0$, $\mathcal{K}_2 \equiv 0$, $w_2^* = 0$, or the refuted `Track 55 Prop 1.2`. The uncentered second-moment identity $M_2(D) = -\frac{1}{2}\mathcal{J}_1 - \frac{1}{12}\mathcal{J}_2$ cleanly absorbs the boundary centering shift $(\mathbb{E}[\widehat{W}_{\mathbb{R}} - \widehat{W}_{[-\Lambda,\Lambda]}])^2 = O(\Lambda^{-1}) \ll O(\Lambda^{-1/2})$. Neither $\det(\mathbf{M}_{4\times 4}(L_1)) < 0$ nor $\det(\mathbf{M}_{3\times 3}(L_1)) > 0$ touches $u_5(L_1)$, and $u_6(L_1) + u_7(L_1) = O(L_1^{-1/2})$ passes cleanly because the even cone $h_M^{\mathrm{even}}(u) - h_M^{\mathrm{even}}(v) = \pm(u - v)$ has $O(1)$ slope difference at distant returns $t \sim L_1$.

---

## Attack 2B — Hostile Audit of Tracks 131 & 132 (2D Step 2 De-Risking & Step 3 Gap I)

### 1. Track 131: `Lemma A1-Patch`, Cutoff Duhamel (Prop. B2), & `Theorem B1-CONT`

- **`Lemma A1-Patch` (10-Line Continuum Cube-Pressure Lemma, Lines 51–57): 100% AIRTIGHT PASS.**
  Partitioning $[0, 2T]$ via subadditivity $D_{0,2T}(0,0) \le D_{0,T}(0,0) + D_{T,2T}(0,0)$ combined with scale-invariance and stationarity yields $\mathbb{E}[D_{0,1}(0,0)] = 0$ in ten lines with **zero FKG/BK** and zero extra moment assumptions.
- **Prop. B2 (Cutoff Duhamel Proof, Lines 129–133) & Target C1–C3: 100% AIRTIGHT PASS.**
  The smooth cutoff Duhamel identity fixes both the inverted shift direction and the right-Dini distributional PDE objection from Round 12 cleanly. The static Poisson no-go ($H_{\mathrm{Pois}}$) and Target C1–C3 repairs also check out.
- **`Theorem B1-CONT` (Claimed Complete Bypass of 60-Page `planar.tex`, Lines 167–225): PARTIAL FAIL / OVERSTATED (2 REAL BUGS IN STEP 4).**
  - **What Genuinely Works:** Steps 1–3 cut away roughly 75% of `planar.tex` (`h:cuts`, `j:sec`, `l:sec`, `e:sec`, `o:sec`, `v:sec` — over 1,200 lines of discrete lattice topology!). Moreover, Step 3's 4-band order-preserving `Proposition gateprop` matching and $-4S$ offset-cancellation algebra (line 210) is **100% exact**: fixing the deterministic anchor slopes $s_A = -1, s_B = +1, 0$, a single draw of the 8 continuum bands simultaneously realizes all four endpoint assignments $(e, f) \in \{1, 2\}^2$, and every nuisance offset $c_0^{(e)}, c_0^{(f)}, x_J, z_A$ cancels algebraically.
  - **REAL BUG 2B-1 (`A_{r'}^*` Is NOT Invariant Under Bounded-Box Swap $\sigma_r$, Line 215):**
    Track 131 line 215 asserts that the 4-band matching *"preserve[s] all earlier inner regularity tests $A_{r'}^*$ (taking maxima over both samples!). Therefore `braids.tex` `Section choose` applies verbatim."*
    **This is literally false.** Direct comparison of `braids.tex` (lines 1143–1252) with `planar.tex` (lines 4944–4973, `Lemma x:freq`) reveals why `planar.tex` needed its entire `x:sec` machinery: the swap involution $\sigma_r$ exchanges the two samples ONLY inside the **bounded spatial rectangle** $\mathcal{C}_r = [-r, r] \times [-D w(r), D w(r)]$. For an earlier shell $I_j$ of scale $d_j$ whose spatial testing window has half-width $Z' w(d_j)$ with $Z' \gg D$, the swapped configuration $\sigma_r(\omega^{(1)}, \omega^{(2)})$ creates **hybrid mixed shells** containing Sample-(1) pieces outside $\mathcal{C}_r$ and Sample-(2) pieces inside $\mathcal{C}_r$! Taking $\max(Z_j^{(1)}, Z_j^{(2)})$ over the two *unmixed* samples is **NOT** $\sigma_r$-invariant. Restoring invariance strictly requires importing `planar.tex` `Eq. (x:test)` and `Lemma x:freq` (taking maxima over all $O(1 + r'/h_I)$ swap-mixed arrangements).
  - **REAL BUG 2B-2 (Missing Exterior-Measurable $\Delta$-Difference Clause in `K_r`, Line 216):**
    Unlike `braids.tex` (which has no macroscopic Busemann functional $\phi(\Delta)$), Track 131 line 216 claims $|\phi(\Delta \circ \sigma_{r_{j_*}}) - \phi(\Delta)| \le 4\|\phi'\|_\infty L^{a/3}$ on an arbitrary success event $G_{r_{j_*}}^*$. This inequality is **unproved** from `braids.tex` alone unless `K_r` explicitly imports `planar.tex` `Eq. (x:G)`'s Item 3 (`G_r^0 = \{\mathbb{P}(A_r \cap J_r^c \mid \mathcal{F}_r) = 0\}` together with $|\Delta^{(e,1)} - \Delta^{(e,2)}| \le 4 Q_r$), or constructs an exterior-measurable parabola proxy $\widetilde{\Delta}$.
  - **Bottom Line on `Theorem B1-CONT`:** Track 131 delivers a major simplification (cutting `planar.tex` from ~60 pages to a ~15-page continuum analogue of `y:sec` + `x:sec`), **NOT** a verbatim bypass via `braids.tex` `Section choose`.

### 2. Track 132: `MICRO-FH-INSERT`, `MICRO-SCALE-LOCK`, & `lpp-general.tex` Audit

- **What Passes (100% Airtight):**
  - **Theorem 1.1 (`MICRO-FH-INSERT`):** Deterministic zero-loss column insertion $U'(c) \le U(c)$ on parabolic Felzenszwalb–Huttenlocher slabs is completely elementary and exact.
  - **Theorem 1.2(1)** (nearest-neighbor LPP $V_D(k) \asymp k, W_T \asymp A_T^2$), **Theorem 2.1** (`SUBSEQ-EXACT-GAP`, Walls 1A–1B), and **Theorem 5.1** (`POISSON-WAVELET-NOGO`, analytic refutation of `(R-CONT)`) all pass cleanly.
  - **Spot-Check of Track 132's Audit of `lpp-general.tex` (Secs. 2–13): CONFIRMED PASS.** Direct line-by-line inspection of `lpp-general.tex` verifies all three key lemmas:
    - `lem:concentration` (line 252): already handles distributions with atoms cleanly because `(eq:residual)` (line 240) uses left limits for $t > 0$ and $F(x_i) \ge 1/2$ bounds $x_i$ from below by the median of $Y$.
    - `prop:formula` (lines 765–827): expected multiplicity $-k_F(u, v)$ and $\mathrm{TV} \le 4 U_j$ are algebraically exact.
    - `lem:mart` (lines 1139–1171): the stopping-time supermartingale gives $c_*^2/2 > c_*^2/4$ with room to spare.

- **FAIL AS WRITTEN: Theorem 1.2(2) (`MICRO-SCALE-LOCK` — Claiming $c T^{1/3} \le Q_T \le C T^{1/3}$ on Parabolic FH Slabs with ZERO FKG/BK and ZERO `(A5)`):**
  Track 132's headline claim that $Q_h Q_r / W_r \le C(\eta) Q_T^2 / W_T$ + $W_T \asymp \sqrt{T Q_T}$ + Track 60's $Q_T^2 \le C W_T$ locks $\kappa_-(D) = \kappa_+(D) = 1/3$ directly at fixed $r = h = r_0 = O(1)$ with **zero FKG/BK** fails on **three distinct mathematical gaps**:
  1. **Gap 2B-3 (Hidden `FKG + BK` Circularity in Coalescence & Actual Wandering Lower Bound):**
     Defining the curvature scale $W_T := \sqrt{T Q_T}$ (via `compass.tex` line 146) makes the LHS upper bound $v_T(R) \le 4 Q_T^2$ immediate. **HOWEVER**, the RHS switching-window lower bound $\ge c W_T Q_h Q_r$ requires the geodesics $\pi_A, \pi_B$ starting at separation $R \asymp \sqrt{T Q_T}$ to **coalesce before time $T$** with uniform positive probability `(COAL)`, which strictly requires the **actual geodesic wandering lower bound** $W_T^{\mathrm{actual}} \ge c \sqrt{T Q_T}$ (if geodesics wandered only on a smaller scale $W_T^{\mathrm{actual}} \ll \sqrt{T Q_T}$, then $\pi_A$ and $\pi_B$ would never meet at separation $R \asymp \sqrt{T Q_T}$ and the RHS would collapse to $0$!). Both `COAL` and $W_T^{\mathrm{actual}} \ge c\sqrt{T Q_T}$ in `compass.tex` / `braids.tex` strictly require **`FKG + BK`** — directly contradicting Track 132 line 107's "zero FKG/BK" claim (and Track 131's own Catch A2!).
  2. **Gap 2B-4 (Unproved Fixed-$r_0 = O(1)$ Jump Confinement of Competition Interface $\zeta_c$ on Infinite-Range FH Slabs):**
     In nearest-neighbor LPP, $|\rho(t+1) - \rho(t)| \le 1$ holds deterministically, so a fixed $r = h = 1$ window always catches the crossing. On infinite-range parabolic FH slabs, $\zeta_c(t)$ is **not** 1-Lipschitz and makes multi-site jumps. **Probe 2B** (`verify_track137_probes23.py`) demonstrates this live on $c_q = 0.02$ `Gauss(0,1)` FH slabs: at $T = 16, R = 18$, $\mathbb{P}(|\Delta\zeta| > 3) = 0.230$, $\max|\Delta\zeta| = 9$; at $T = 32, R = 29$, $\mathbb{P}(|\Delta\zeta| > 3) = 0.253$, $\max|\Delta\zeta| = 8$, $\max(\text{detour}) = 4$. Track 132 supplies **zero proof** that $\mathbb{P}(\text{detour} \le C)$ stays uniformly bounded away from $0$ as $T \to \infty$ at fixed $r = h = r_0 = O(1)$ without mesoscopic regularity (`Lemma freq`).
  3. **Gap 2B-5 (Mesoscopic Repair Only Yields $\kappa_-(D) \ge 1/3$, NOT Sharp $Q_T \ge c T^{1/3}$):**
     Even if one restores `FKG + BK` and replaces fixed $r_0 = O(1)$ with mesoscopic scales $1 \ll h \ll r \ll T$ via `Lemma freq`, the resulting bound yields only the exponent lower bound $Q_T \ge T^{1/3 - o(1)}$ ($\kappa_-(D) \ge 1/3$), **not** the claimed sharp constant-factor lock $c T^{1/3} \le Q_T \le C T^{1/3}$.

---

## Attack 2C — Hostile Audit of Tracks 133 & 134 (3D Mountains 2A & 2B)

### 1. Track 133: `Theorem 1.1` & `Theorem 2.1`

- **What Passes (100% Airtight):**
  - **Theorem 1.1** (unconditional dyadic lift: $q_{D^{(k)}}(M^{-j}) = M^{-j\kappa_*}$ verified independent of $k \ge j$; isolated fixed points of $T_2$ are automatically continuously self-similar $\Phi_\tau D = D$ for all $\tau > 0$).
  - **Theorems 1.2, 2.2** (antichain no-go), **2.3** (index uniqueness), **2.4** (4-way dichotomy), **Counterexamples 1–4**, and **Theorem 3.1** (Three-Pillar Barrier).
- **Direct Audit of `palm.tex` Thm. C for Theorem 2.1:**
  Inspecting `palm.tex` (lines 145–181 and 630–703) confirms that `palm.tex` Theorem C does **not** assume self-similarity of $D \in \mathrm{supp}(\nu)$ and **does** apply verbatim to unnormalized $\mathcal{P}_{A(\tau)} D$, because the renormalization $D^{[\varepsilon]}$ normalizes $q_{D_*}(1) \equiv 1$ while preserving $c_{\mathrm{kin}} \equiv 1$.
- **REAL BUG 2C-1 (Illegal $\lim_{s_1\downarrow 0, s_2\to\infty} \leftrightarrow \lim_{\tau\to 0}$ Limit Swap in Theorem 2.1 Step 3, Lines 145–147):**
  In Step 3 (line 145), hypothesis `(H1)` is applied on a finite dyadic window $[s_1, s_2]$ with an error term $o_{F, s_1, s_2}(\tau)$ depending explicitly on $(s_1, s_2)$. Track 133 then sends $s_1 \downarrow 0, s_2 \to \infty$ **before** $\tau \to 0$ — which is **invalid**, because as $s_1 \downarrow 0$ the single-slab truncation errors accumulate and blow up at fixed $\tau > 0$! Conversely, sending $\tau \to 0$ first at fixed $(s_1, s_2)$ fails to yield $\left.\frac{d}{d\tau}\right|_0 \widehat{F}(\mu_{\Phi_\tau D}) = 0$ unless one additionally assumes that $\tau \mapsto \mu_{\Phi_\tau D}$ is weakly Lipschitz/$C^1$ (directly contradicting Track 133's headline *"Zero $C^1$ Smoothness!"*) OR strengthens `(H1)` to $o_F(\tau)$ **uniformly over all $0 < s_1 < s_2 < \infty$**. *(Minor addition: line 146 tests `(H1)` against the unbounded observable $(H(\mathbf{e}_1) - H(\mathbf{0}))^2$, requiring a routine truncation cutoff.)*
- **Honesty Check on `(H1)`:** Does `(H1)` secretly assume self-similarity? No — it does not assume $\Phi_\tau D = D$. However, as Track 133's own Test 3 (`det = 0.0501 > 0` on log-periodic 2D FGF) demonstrates, `(H1)` **already rules out complex-dimension radial harmonics $e^{\pm i\omega \log r}$**, repackaging the core geometric difficulty of Mountain 2A into a strong input hypothesis.

### 2. Track 134: `Theorems 1A–1C`, `2A–2B`, & `3A–3C`

- **What Passes (100% Airtight):**
  - **Theorem 1A (`DIST-EXACT-AVG-F/AT`):** Purely distributional 2-variable chain rule on independent slabs — genuinely avoids pathwise Danskin completely!
  - **Theorems 2A** (Three No-Go Obstructions), **2B** (`GAP-I-3D-QUALITATIVE`), **3A**, **3B** (`WEAK-METRIC-NON-LIPSCHITZ`), and **3C (`WEAK-LAS-BYPASS`):**
    Specifically audited Theorem 3C(2): uniform weak attraction `(UNIF-WEAK-ATTR)` $\sup_{Q \in U} D_{p,s}^{\mathrm{trop}}(T^n Q, P_*) \le \eta(n) \to 0$ on a weak-open neighborhood $U \ni P_*$ combined with weak continuity of $T^0, \dots, T^{N_0-1}$ makes $W := U \cap \bigcap_{j=0}^{N_0-1} (T^j)^{-1}(B_\varepsilon(P_*))$ a genuine weak-open neighborhood of $P_*$ whose entire forward orbit remains inside $B_\varepsilon(P_*)$. This **genuinely proves weak Lyapunov stability** and rules out Vinograd's homoclinic escape without any strong Banach norm!

- **FAIL — Theorem 1B Part (2) (`LOG-FREE-FW-COLLAPSE`, Lines 58, 109, 115): REAL CROSS-TRACK CONTRADICTION WITH TRACK 135 THM. 2.1 (`Bug 2C-2`).**
  Part (1) (decay of $m \ge 5$ cumulants by $c_1^{(m-1)\alpha_0 - \beta_0} = o(1)$) passes. However, Part (2) claims that unpinned `(DETILT-MIX-TV) > 11/9` alone projects the Palm-pinned 2-well shell fluctuation $g_{j'-1}$ onto **only** the 2D tilt response $(c_{\bar{\mathbf{v}}}, c_{\Delta\mathbf{v}})$ (line 58 explicitly claims Target 1 needs **no** codimension-1 / `PALM-FR(1)` assumption!).
  - **Exact Refutation (Cross-Track Contradiction):** Track 135 **Theorem 2.1** (Palm-Persistence Amplification Gap) proves that conditioning on the Palm event $\{S \ge 0\}$ (probability $\Theta(\lambda_r^{-2})$) amplifies unpinned $O(\lambda_r^{-2-\beta_0})$ residuals by a factor of $\lambda_r^2$ into $r_S$ independent **Palm-pinned $O(\lambda_r^{-\beta_0})$ modes** (including $\mathcal{J}_S^{\mathrm{ren}}$ on pure additive slabs and on $\mathcal{P}_a P_*$!).
  - Furthermore, when $D$ and $P_*$ have different exponents ($\kappa_n \neq \kappa_0$) or different microscopic laws, shear invariance ($c_{\mathrm{kin}} = 1$) cancels **only** the common tilt $\bar{\mathbf{v}}$ — neither the slope-kink $\Delta\mathbf{v}$ nor the Palm-pinned $S$-modes cancel identically! Testing two reference slabs ($\mathcal{T}_\lambda P_*$ and $K_{\mathrm{smooth}}(\delta)$) yields only 2 equations for $r_S + 1$ putative $\log(s/h)$ coefficients, and Track 134 never even proves that $c_{\Delta\mathbf{v}}$ exists or has nonzero $2 \times 2$ determinant. Thus Theorem 1B(2) **fails without `PALM-FR(1)`**.

- **FAIL — Theorem 1C Part (3) (`WEAK-KAPPA-ISOLATION` / Proof of `(ARRIVAL-CONT)`, Lines 139–141 & 156–161): LIVE $M_1^{2-\alpha_0}$ HESSIAN BLOWUP (`Bug 2C-3`).**
  - **Parts (1)–(2) PASS 100%:** The exact algebraic cancellation `(EXACT-SLOPE-CANCEL)`
    $$
    \frac{\delta_n}{1 + \kappa_n} + \xi_0(1 - \alpha_{\mathrm{sp}}(\kappa_n)) \equiv \frac{1 - \kappa_0}{2},
    $$
    the remainder estimate `(1.7)` $a_\theta^{-2} h_n^{1+\xi_0\delta_0} = o(h_n^1)$, and conjugation `(EXACT-CONJ-PA)` are all algebraically exact.
  - **Part (3) FAILS ON THREE COUNTS:**
    1. **$\Psi_n(\mathbf{v}_-, \mathbf{v}_+)$ is literally undefined ($\infty - \infty$) on $\mathbb{R}^2$:** Whenever $\mathbf{v}_- \neq \mathbf{v}_+$, the tilted two-sided sum $H^{(\mathbf{v}_-)}(\mathbf{x}) + G^{(-\mathbf{v}_+)}(\mathbf{x})$ acquires a nonzero linear drift $-\Delta\mathbf{v} \cdot \mathbf{x}$ whose magnitude $|\Delta\mathbf{v}| |\mathbf{x}|$ strictly dominates the sublinear growth $|\mathbf{x}|^{\alpha_0}$ ($\alpha_0 = 7/18 < 1$). Thus $\inf_{\mathbb{R}^2}(H^{(\mathbf{v}_-)} + G^{(-\mathbf{v}_+)}) \equiv -\infty$ a.s.!
    2. **Finite-box Hessian blows up as $-c M_1^{2 - \alpha_0} \to -\infty$:** Truncating to a finite box $B(\mathbf{0}, M_1)$ does **not** salvage Eq. `(1.9)`! An $O(1)$ near-return of the pinned profile $S(\mathbf{x})$ at radius $|\mathbf{x}| \in [r, 2r]$ occurs with 2-well probability $\Theta(r^{-\alpha_0})$; the jump slope $\Delta v_{\mathrm{jump}} = O(1/r)$ has density $\Theta(r)$ at $\Delta v = 0$, and each jump shifts $-\partial_{\Delta v}\min$ by $\Theta(r)$. Summing annuli up to $M_1$ yields
       $$
       \left.\frac{\partial^2}{\partial (\Delta v)^2}\right|_{\Delta v = 0} \mathbb{E}\!\left[\widehat{W}_{B(\mathbf{0}, M_1)}^{(D_{\mathrm{add}})}(\Delta v)\right] \asymp -c \, M_1^{2 - \alpha_0} \longrightarrow -\infty
       $$
       (i.e. $-c M_1^{3/2}$ in $1+1\mathrm{D}$ where $\alpha_0 = 1/2$, and $-c M_1^{29/18}$ in $2+1\mathrm{D}$ where $\alpha_0 = 7/18$!).
       **Probe 3B** (`verify_track137_probes23.py`) confirmed this exact $-c M_1^{3/2}$ blowup live on exact 1D $\mathrm{BES}^3(0)$ ($8{,}000$ samples per $M_1$):
       - $M_1 = 8$: $-3.91 \pm 0.73$ (ratio $/ M_1^{3/2} = -0.173$)
       - $M_1 = 16$: $-7.64 \pm 1.89$ (ratio $/ M_1^{3/2} = -0.119$)
       - $M_1 = 32$: $-23.74 \pm 4.92$ (ratio $/ M_1^{3/2} = -0.131$)
       - $M_1 = 64$: $-74.85 \pm 14.39$ (ratio $/ M_1^{3/2} = -0.146$)
       - $M_1 = 128$: $-186.49 \pm 38.31$ (ratio $/ M_1^{3/2} = -0.129$)
       Consequently, `orchards.tex` Thm. C supplies **no** uniform-in-$M_1$ $C^3$ bound, Arzelà–Ascoli fails on $\Psi_n^{(M_1)}$, and sending $M_1 \to \infty$ before $\theta \downarrow 0$ in Eq. `(1.9)` is invalid because the $O_{M_1}(\theta^2)$ remainder diverges as $M_1^{2-\alpha_0}\theta^2$!
    3. **Missing Palm-Pinned $S$-Sector Mode:** Eq. `(1.8)` omits $\mathcal{J}_S^{\mathrm{ren}}$ entirely (even though pure shear cancels on $\mathcal{P}_{a_\theta} P_{\kappa_0} - P_{\kappa_0}$), and evaluating `(DETILT-MIX-TV)` at the random global minimizer $\mathbf{z}_*$ requires **uniform Palm-pinned `PALM-FR`**, not unpinned `(DETILT-MIX-TV)`.

---

## Attack 2D — Hostile Audit of Track 135 (`Cum_4` Fix, Analytic $\|\mathbf{T}_{22}\| < 1$, & Theorem 2.4)

### 1. Extreme-Hostility Verdict on Theorem 2.4 (`EXACT-EIG-TELESCOPE` Killing $|\lambda| > 1$ & Rotating $|\lambda| = 1$)

- **Razor-Sharp Resolution of the Relevant-Mode Paradox:**
  Suppose $\mathcal{L}_2^{\mathrm{bare}} \dot{\Delta} = \lambda \dot{\Delta}$ with $|\lambda| > 1$ (a putative relevant RG operator of dimension $< 1$). Does self-similarity force $b(2^{-m}) = \Theta(|\lambda|^m 2^{-m}) \gg h$ (violating `2D-SSR`), OR does `2D-SSR` kill $\dot{\Delta}$?
  **BOTH — forming a genuine, 100% non-circular proof by contradiction!**
  1. By `(2.21)`, any eigenmode with $|\lambda| > 1$ and $\Delta_1(F) \neq 0$ **must** violate `2D-SSR`, because
     $$
     |\lambda|^m |\Delta_1(F)| = \left|\sum_{k=0}^{2^m-1} b(2^{-m}, t_k; F; \dot{\Delta})\right| \le \sum_{k=0}^{2^m-1} C \, 2^{-m} (\log 2^m)^C = O(m^C) \ll |\lambda|^m.
     $$
  2. Crucially, `Lemma 2D-SSR` is **not** assumed for eigenmodes — it is proved **unconditionally for EVERY $\dot{\Delta} \in \mathcal{T}_{P_*}^{(D_4)}$** (zero-range `(A3)` + uniform $\psi_1$ `(A6)` + $D_4$-symmetry + zero-mean + `(DETILT-MIX-TV) > 11/9`) purely by stationary gauge annihilation of $h^{2\kappa}, h^{3\kappa}, h^{4\kappa}$ (`2D-STEIN-SHIFT-COMM` + `FW-CUMULANT-COLLAPSE`, zero spectral assumption!).
  3. **Sanity Check on Known Relevant Perturbations:** Where do genuine $|\lambda| > 1$ operators live?
     - Constant energy shift $\mathbf{1}$ ($\lambda = 2^{1-\kappa} > 1$) is explicitly quotiented out in $\mathcal{T}_{P_*}^{(D_4)} / \mathbb{R}\mathbf{1}$.
     - Supercritical long-range `Riesz` correlations break zero-range `(A3)`.
     - Heavy-tailed `Pareto` weights break uniform-$\psi_1$ `(A6)`.
     - Anisotropic kinetic-curvature perturbation $c_x \neq c_y$ breaks $D_4$-symmetry.
     - Isotropic kinetic-curvature/variance rescaling $\dot{\mathcal{P}}$ and $\dot{\mathcal{T}}$ have $\lambda = 1$ (marginal, inside $\ker(\mathcal{L}_2^{\mathrm{bare}} - I)$!).
  4. **Endpoint Singularities:** Near $t_k \to s, a, b$, the integrable singularity $(t_k(s-t_k))^{-\eta}$ with $\eta = 1 - 2\kappa < 1$ is summable in Part (2), and capped by `EXACT-HOLDER` $\delta^\kappa \log(1/\delta) \to 0$ in Part (3).
  - **Verdict on Parts (1)–(3):** **GENUINE KILLER POINT-SPECTRUM EXCLUSION THEOREM!** Inside $\mathcal{T}_{\mathrm{adm}}^{\mathrm{Danskin}, (D_4)} / \mathbb{R}\mathbf{1}$, **zero** eigenmodes with $|\lambda| > 1$ can exist (and rotating $|\lambda| = 1, \lambda \neq 1$ modes are likewise excluded once log-free `2D-SSR` holds — which per `Bug 2C-2` additionally requires `PALM-FR(1)`!).

- **FAIL — LETHAL BANACH-SPACE MISMATCH IN THEOREM 2.4 PART (4) (`Catch 2D-1`, Lines 366–374):**
  Part (4) attempts to upgrade Parts (2)–(3) into full spectral contraction $\rho(\mathcal{L}_2^{\mathrm{bare}}|_{\mathcal{X}_{\mathrm{ir}}}) < 1 \implies \rho(DT|_{P_*}|_{\mathcal{X}_{\mathrm{norm}}}) < 1$ by invoking Track 99 Thm. 4.3's essential-spectral-radius bound $r_{\mathrm{ess}}(\mathbf{T}_2) < 1$.
  **This deduction is invalid.** Track 99 Thm. 4.3 proves $r_{\mathrm{ess}}(\mathbf{T}_2) < 1$ **exclusively** for the projected radial-shell operator $\mathbf{T}_2$ acting on the Hilbert space of radial invariants $\mathcal{H}_\gamma^{\mathrm{deg1}}$ — a projection $\Phi: \mathcal{T}_{P_*}^{(D_4)} \to \mathcal{H}_\gamma^{\mathrm{deg1}}$ whose kernel $\ker(\Phi)$ is **infinite-dimensional**! It says **nothing** about the essential spectrum of $\mathcal{L}_2^{\mathrm{bare}}$ on any sheet-tangent Banach space $\mathcal{X}_{\mathrm{ir}} \subset \mathcal{T}_{\mathrm{adm}}^{\mathrm{Danskin}}$, and indeed Track 134 Thm. 3B (and Track 67) showed that **no** strong Banach space $\mathcal{X}_{\mathrm{norm}}$ on which $T$ is Fréchet-differentiable is currently known.
  - **Exact Honest Scope of Theorem 2.4:** It proves **point-spectrum exclusion**
    $$
    \sigma_p\!\left(\left.\mathcal{L}_2^{\mathrm{bare}}\right|_{\mathcal{T}_{\mathrm{adm}}^{\mathrm{Danskin},(D_4)}/\mathbb{R}\mathbf{1}}\right) \cap \{|\lambda| \ge 1\} = \{1\}, \qquad \ker(\mathcal{L}_2^{\mathrm{bare}} - I) = \mathrm{span}\{\dot{\mathcal{P}}, \dot{\mathcal{T}}\}
    $$
    (under `PALM-FR(1)` for $|\lambda|=1, \lambda\neq 1$ and `EXACT-RANK-1`), **NOT** $\rho(DT|_{P_*}|_{\mathcal{X}_{\mathrm{norm}}}) < 1$.

- **Moderate Gap (`Catch 2D-2`, Line 358):**
  Line 358 imports *"patched via Track 125 Gaps 1A-L1/L2"* directly into $2+1\mathrm{D}$, overlooking that Track 130 Lemma 7.1 (`1A-L2`) relies on 1D Brownian-Gibbs `(LBG-1)` to prove box-minimizer uniqueness and $\mathbb{P}(M_i^* = \min(L_i, m_i)) = 0$ — a property that **does not exist in $2+1\mathrm{D}$**. A $2+1\mathrm{D}$ replacement (using `orchards.tex`/`pairs.tex`-bend non-atomicity and a.s. uniqueness of geodesics on compact boxes) must be proved explicitly before Theorem 2.4's Danskin step is complete in $2+1\mathrm{D}$.

### 2. Audit of Mission 2: `PALM-FR(1)`, `BARE-DIL-TAIL-KILL`, & `ANALYTIC-T22-KILL`

- **Theorem 2.1 (`PALM-FR(1)` Honesty Catch): BRILLIANT PASS.** Exposes the exact Palm-Persistence Amplification Gap (and simultaneously refutes Track 134's unpinned claim in Thms. 1B–1C!).
- **`EXACT-J4-SHEAR`, `EXACT-J4-INV`, `BARE-DIL-TAIL-KILL` (Thm. 2.2(B)), & Theorem 2.3: SOLID PASS.** *(Minor 1-line polish on line 249: perform the expectation subtraction on the finite torus $\mathbb{T}_S^{d_\perp}$ and pass $S \to \infty$, since individual infima on $\mathbb{R}^{d_\perp}$ are $-\infty$.)*
- **Scope Bug (`Catch 2D-3` — `ANALYTIC-T22-KILL`, Line 294):**
  Line 294 asserts that $\mathbf{T}_2|_{\mathbb{R}^{r_*}} = \mathbf{I}_{r_*}$ and $\mathbf{T}_{12} \equiv \mathbf{0}$ for **general** `PALM-FR` (arbitrary $r_S \ge 1$) *"by exact $u \to \infty$ asymptotics (since finite-range UV mixing vanishes as $u \to \infty$)."*
  **Explicit Counterexample for $r_S \ge 2$:** In $1+1\mathrm{D}$ ($r_* = 5$), the fifth invariant $\dot{\mathcal{J}}_5^{\mathrm{ren}}$ is **not** fixed by $\mathcal{L}_2^{\mathrm{bare}}$ on White-Sandwich $\mathbf{v}_1(L_1)$: Slab 2's $O(1)$ background shift $\frac{1}{\sqrt{2}}\widehat{W}^{(P_{*,1,2})}$ couples nonlinearly to $\dot{\widehat{W}}$ inside the infimum and generates a nonzero $O(M_0^0)$ cross-term via `(BES3-S1-ID)`.
  - **Repair:** Restrict `ANALYTIC-T22-KILL` strictly to **`PALM-FR(1)` ($r_S = 1$)**, where $\mathbf{T}_{12} \equiv \mathbf{0}$ and $\mathbf{T}_2|_{\mathbb{R}^2} = \mathbf{I}_2$ **are** 100% rigorous — proved NOT by line 294's UV-mixing heuristic, but by combining `BARE-DIL-TAIL-KILL` + `EXACT-C1-RG` + `EXACT-J4-INV`!

### 3. Hostile Audit of Mission 1 (`\mathcal{J}_{S,r}^{\mathrm{clean}}` + `Joint2p` Calibration & Tables 2.2–2.3)

While Track 135's analytic identification of the $\mathrm{Cum}_4 \, r^{(1-4\kappa)/\xi} = \mathrm{Cum}_4 \, r^{1/18}$ residual is mathematically correct, its empirical `Joint2p` subtraction scheme **fails adversarial stress-testing** on four concrete counts:

1. **Catastrophic Ill-Conditioning & Seed Instability:**
   Across the entire ring window $r \in [2.16, 11.55]$, the `Cum_4` basis function $r^{1/18}$ varies by only **9.8%** ($1.044$ to $1.146$) and is nearly collinear with $r^{4/9} \mathcal{J}_1$ on skewed/heavy-tailed slabs. Track 135's own report already betrays this instability on the exact same $\mathbb{T}_{48}^2$ KPZ model: `exp1` fits $\alpha_1^* = +0.1354 \pm 0.3413$ ($0.4\sigma$ from $0$), $\alpha_4^* = -0.1296 \pm 0.2751$ ($0.5\sigma$ from $0$), whereas `exp2` jumps by **$5.4\times$** and **$38\times$** to $\alpha_1^* = +0.7286$, $\alpha_4^* = -0.0034$!
   Our independent single-core stress test (`adv_track135_test.cpp`, Test A, 3 independent RNG seeds on $\mathbb{T}_{32}^2$, exact FH checksum $0.000\times 10^0$) confirms violent sign-flipping instability:
   - Seed 1 ($N = 2500$): $\alpha_1^* = -0.0422 \pm 0.5392$, $\alpha_4^* = -1.0434 \pm 1.9706$
   - Seed 2 ($N = 1500$): $\alpha_1^* = +1.3689$, $\alpha_4^* = +0.2634$
   - Seed 3 ($N = 1500$): $\alpha_1^* = +0.5458$, $\alpha_4^* = -2.2320$
2. **Noise-Inflation Disguise (Variance Explosion Masking Bias):**
   Multiplying an ill-conditioned $\alpha_4^*$ ($\mathrm{SE} \approx 2$) by a large $\mathrm{Cum}_4(W)$ explodes the jackknife SE of $\mathcal{J}_{S,r}^{\mathrm{clean}}$, artificially collapsing $z$-scores without removing bias! This is visible both in Track 135's own Table 2.2 (`KurtMatch - Spike3`: bias only halved from $-2.153$ to $-1.058$, while SE inflated $+45\%$ from $0.627$ to $0.908$) and dramatically in our Test B/C (`KurtMatch`: Raw $r_4 = -2.234(0.635) \to$ Clean $r_4 = +3.961(10.656)$, a **$16.8\times$ SE explosion**; `AdvCum6(A=9)`: Raw $r_4 = -8.127(1.066) \to$ Clean $r_4 = +5.047(20.480)$, a **$19.2\times$ SE explosion**!).
3. **Live Adversarial Break (`Cum_6` Leak Straight Past `Joint2p`):**
   On the bounded, symmetric, exact mean-$0$/variance-$1$ $\psi_1$ slab `AdvCum6(A=9)` ($\pm 9$ w.p. $1/162$, $0$ w.p. $160/162$; $\mathrm{Cum}_4 = 78$, $\mathrm{Cum}_6 = 49{,}800$), higher cumulants ($m = 5, 6$, scaling as $r^{-1/3}, r^{-13/18}$) overwhelm the finite-$r$ window: **even after `Joint2p` subtraction**, `AdvCum6(A=9)` fails radial flatness at **`-3.2σ`** (`Drift_cln = -4.680 ± 1.441`), and its clean `1->2` doubling ratio collapses to **`-0.200 ± 1.766`**. On `AdvBimodSkew` ($-7$ w.p. $1/50$, $+1/7$ w.p. $49/50$; Macro $T=8$ response $+0.488(0.027)$), `Joint2p` removes only 54% of the raw $-5.042$ offset (`Clean r4 = -2.307(2.938)`) while inflating SE $3.1\times$.
4. **Selective Reporting Audit of Track 135 Table 2.3:**
   Inspection of `exp2_purged_schur_adversarial.cpp` (line 924) shows the program prints BOTH `1->2` and `1->4` Schur norms for every row. Yet Track 135 Table 2.3 silently **omits** main-seed `1->2` for `CLEAN Purged H_4 +WC`, `CLEAN Purged H_4 +WC+A4`, and `CLEAN Purged H_5 +WC+A4` (substituting an italicized *"alt RNG stream"* row at line 196), while the reported main-seed `1->4` norm has $\mathrm{SE} > \text{estimate}$ (`0.465 ± 0.481`). That empirical table cannot support a quantitative $\|\mathbf{T}_{22}\| < 1$ claim; the only solid pillar for $\|\mathbf{T}_{22}\| < 1$ in Track 135 is the **analytic** `PALM-FR(1)` proof in Mission 2!

---

## Single-Core Verification & Counterexample Ledger

All verification scripts live in `scratch/round13/track137/`, compiled with `g++ -O3 -std=c++17` (zero `-fopenmp`) and run strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, total combined runtime $< 28\text{ s}$). Zero files inside `FPP-3d/` were modified.

### 1. `verify_track137_analytic.py` & `verify_track137_probes23.py` (12 s total)
- **Probe 1 (Track 130 Prop. 1.1):** Confirmed $\rho_R = -0.5 \implies \alpha_R = \pi/3, \nu_R = 3.0$; $\rho_L = +0.5 \implies \alpha_L = 2\pi/3, \nu_L = 1.5$; SH exponent $-1 + \frac{1}{2}(3 + 1.5) = 1.250000 = 5/4$; post-$L^{10}$ Hölder $0.9 \times 5/4 = 1.125000 = 9/8$. Confirmed $\psi_1$/Gaussian tail collision with Cameron–Martin $e^{+C N_0^2}$ at $r = 10^{-2}, 10^{-4}, 10^{-8}$.
- **Probe 2 & 2B (Track 132 `MICRO-SCALE-LOCK`):** On 1D parabolic FH slabs at $c_q = 0.02$ (`Gauss(0,1)`), $T = 16, R = 18$ gives $\mathrm{coal} = 0.61$, $\mathbb{P}(|\Delta\zeta| > 3) = 0.230$, $\max|\Delta\zeta| = 9$, $\max(\text{detour}) = 4$; $T = 32, R = 29$ gives $\mathrm{coal} = 0.59$, $\mathbb{P}(|\Delta\zeta| > 3) = 0.253$, $\max|\Delta\zeta| = 8$, $\max(\text{detour}) = 4$.
- **Probe 3B (Track 134 Thm. 1C Eq. `(1.9)`):** On exact two-sided 1D $\mathrm{BES}^3(0)$ ($8{,}000$ samples per $M_1$, $\Delta v = 0.01 M_1^{-1/2}$), $\partial_{\Delta v}^2 \mathbb{E}[\widehat{W}_{[-M_1,M_1]}^{(D_{\mathrm{add}})}]|_0$ diverges cleanly as $-0.13 \, M_1^{3/2}$: $-3.91(0.73)$ ($M_1 = 8$), $-7.64(1.89)$ ($16$), $-23.74(4.92)$ ($32$), $-74.85(14.39)$ ($64$), $-186.49(38.31)$ ($128$).

### 2. `adv_track135_test.cpp` (15.5 s single-core; 2D Periodic FH Brute-Force Checksum $= 0.000 \times 10^0$)

| Law ($L=4, \lambda=0.60, \mathbb{T}_{32}^2, N=2500$) | Macro $T=8$ (SE) | $\mathrm{Cum}_4(W)$ | Raw $\mathcal{J}_{S,r_4}^{\mathrm{sup}}$ (SE) | Clean $\mathcal{J}_{S,r_4}^{\mathrm{clean}}$ (SE) | Clean Radial Drift $r_4 - r_0$ (SE) [$z$] | Clean `1->2` Ratio (SE) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `Gauss` | $+0.052(0.007)$ | $-0.001$ | $+0.204(0.428)$ | $+0.201(0.428)$ | $+0.513(0.421)$ [$+1.2\sigma$] | $0.453(0.960)$ |
| `Spike3` | $+0.060(0.007)$ | $-0.022$ | $-0.779(0.250)$ | $-0.807(0.296)$ | $-0.414(0.257)$ [$-1.6\sigma$] | $1.714(0.621)$ |
| `KurtMatch` | $+0.130(0.014)$ | $+5.311$ | $-2.234(0.635)$ | $+3.961(10.656)$ | $-0.977(0.769)$ [$-1.3\sigma$] | $0.537(0.507)$ |
| `Skew(+)` | $+0.010(0.004)$ | $+0.072$ | $-0.071(0.095)$ | $+0.021(0.216)$ | $+0.001(0.078)$ [$+0.0\sigma$] | $3.998(19.929)$ |
| `Skew(-)` | $+0.173(0.009)$ | $-0.320$ | $-1.871(0.886)$ | $-2.295(1.316)$ | $-0.997(0.838)$ [$-1.2\sigma$] | $0.971(0.376)$ |
| `AdvCum6(A=5)` | $+0.172(0.012)$ | $+1.195$ | $-0.862(0.662)$ | $+0.446(1.614)$ | $+0.066(0.719)$ [$+0.1\sigma$] | $2.277(89.874)$ |
| **`AdvCum6(A=9)`** | **$+0.421(0.030)$** | **$+11.466$** | **$-8.127(1.066)$** | **$+5.047(20.480)$** | **$-4.680(1.441)$ [$-3.2\sigma$]** | **$-0.200(1.766)$** |
| **`AdvBimodSkew`** | **$+0.488(0.027)$** | **$+2.576$** | **$-5.042(0.947)$** | **$-2.307(2.938)$** | **$-2.531(1.729)$ [$-1.5\sigma$]** | **$2.358(1.808)$** |

---

## Summary of Priority Repairs for Round 14

1. **Track 130 (Closest to 100% Complete):** Repair `Catch 2A-1` by differentiating $\overline{\Delta}_h(D_\theta)$ at $\theta = 0$ first via Lemma 7.2 and applying Thms. 3.3–3.4 to the differentiated integrand; add the 3-line Cameron–Martin tent-function patch (`Catch 2A-2`); either prove the finite-$s$ 2-point Airy vs. 2-slope SH $L^{10}$ RN density + Airy$_2$ cubic tail for `Prop 1.1(2)` or explicitly label `(LBG-2)` as an external property of $\mathcal{L}$.
2. **Track 131:** Keep the 10-line Cube-Pressure Lemma, Cutoff Duhamel Prop. B2, and 4-band $-4S$ offset-cancellation engine, but re-import continuum analogues of `planar.tex` `Eq. (x:test)`, `Lemma x:freq`, and `Eq. (x:G)` Item 3 into `Theorem B1-CONT` Step 4 (~15 pages total instead of claiming verbatim `braids.tex` `Section choose`).
3. **Track 132:** Retract the "zero FKG/BK, fixed $r_0 = O(1)$, sharp $c T^{1/3}$" claims in Theorem 1.2(2); retain `MICRO-FH-INSERT` (Thm. 1.1) and the verified `lpp-general.tex` audit, and note that mesoscopic FH scales under `FKG + BK` yield $\kappa_-(D) \ge 1/3$.
4. **Tracks 133–135 (3D Architecture):**
   - Strengthen `(H1)` in Track 133 Thm. 2.1 to uniform-in-$(s_1, s_2)$ decay (or add explicit weak-Lipschitz regularity).
   - Retract Track 134 Thms. 1B(2) and 1C(3) in their current unpinned / infinite-box $C^3$ forms — both genuinely require `PALM-FR(1)` (and a regularized non-divergent tilt formulation, not $\Delta\mathbf{v}$-differentiation on $B(\mathbf{0}, M_1)$!). Keep Track 134 Thms. 1A, 2A–2B, 3A–3C intact.
   - In Track 135, keep **Theorem 2.1**, **Theorem 2.2** (`ANALYTIC-T22-KILL` scoped strictly to `PALM-FR(1)`), **Theorem 2.3**, and **Theorem 2.4 Parts (1)–(3)** (with an explicit $2+1\mathrm{D}$ replacement for 1D `(LBG-1)` in `1A-L2`), while retracting **Theorem 2.4 Part (4)** (invalid Hilbert-to-Banach $r_{\mathrm{ess}}$ jump) and downgrading Mission 1's `Joint2p` numerics from a quantitative $\|\mathbf{T}_{22}\| < 1$ proof to an ill-conditioned finite-$r$ diagnostic.

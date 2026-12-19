# Track 175 · Wave 2 Ruthless Cross-Family Red-Team Audit (Part 2/2: Opus Flagships `163`, `169` & Squads C–D `170`–`173`)

**Audit Standard:** Hostile *Annals of Mathematics* line-by-line verification of every theorem, lemma, proposition, corollary, exponent, sign, domain/measurability step, counterexample, C++ source file, and numerical claim across six Wave-1 reports (`Tracks 163, 169, 170, 171, 172, 173`), cross-checked directly against the read-only primary sources (`Track 159`, `Track 138`, `Track 162`, `Track 164`, `palm.tex`, `pairs.tex`, `response.tex`, `wedge.tex`, and the Track 169/172 codebases).

---

## Executive Summary & Headline Catches

### What Survived Full Hostile Attack (Genuine Round 15 Breakthroughs)
1. **Track 171 Theorem 1.1 (`PARABOLIC-AMPLITUDE-LOCK`) & Corollary 1.1 — `PASS`:** 100% airtight against `palm.tex` Prop. 6.1 and `pairs.tex` Eq. `(mix)`. Runs strictly on normalized zooms $\widetilde{D}^{[\varepsilon]} \equiv D^{[\varepsilon]} \in \mathcal{R}$, locking $b = 1$ and $E = D$ from a single match $\widehat{\mu}_E = \widehat{\mu}_D$. Permanently eliminates Track 147 Step 6 AND drops recurrence from Track 159 Theorem 9.3.
2. **Track 163 Theorem 3.2 (Unconditional 1+1D Super-CLT `(TI)` Past $W^{-1/2-\varepsilon}$, Zero BM/Burke/Integrability) — `PASS`:** Airtight lift of Track 159 `Thm 7.1` + `(33)` + `Cor 7.2` + `(36b)` to 1+1D without planarity, cleanly combined with Track 138 `Thm 3.1`.
3. **Track 169 Theorem 2.1 (Product-Weight Hard Floor $\rho \ge b^{-2\beta}$) & §4 Exact 1+1D 3D/6D OU Radial Chain — `PASS`:** 10-line barrier proof has zero loopholes within independent chained pair couplings; exact symbolic eigenvalues ($1, 1/2, 1/4, 1/8, \dots$), orthogonal even deg-4 remainder $-\frac{3}{10}(u_+^4+u_-^4) + u_+^2 u_-^2$, and `CAL` covariance $6\varepsilon$ all independently verified.
4. **Track 170 Theorem 4 (`PURE-SWITCH-IBP-KILL`, Unconditional) — `PASS-WITH-MINOR-FIXES`:** Survived hostile attack for completely general non-Gaussian, dependent $(X_i, W_i)$! Fourier inversion of $\mathbb{E}[W_1 e^{i\zeta M_1}] = \frac{\Psi_1^{(1)}(\zeta)}{i\zeta\,\varepsilon}\Phi_1(\zeta)$ cancels **all** maximal-$X$ cross-cumulants $\kappa_m(X_i^{\otimes(m-1)}, W_i)$ ($m \ge 1$) identically out of $\mathbb{E}[\Delta_{\mathrm{sw}}]$ (delete invalid second proof `(4.8)` and replace formal exponential series by 4th-order Fourier truncation).
5. **Track 173 (Forensic Meta-Audit of Track 159 & `response.tex`/`wedge.tex`) — `PASS`:** Both `PASS-WITH-MINOR-FIXES` catches (`Track 159` L764 $D=6$ vs $6-14(1/2-\alpha)$; `response.tex` L78/L86–93 copy-uniqueness at $-t=-h$) and all three precision notes independently verified exact; zero missed gaps found.

### Major Gaps & Concrete Bugs Caught Across All 6 Tracks
1. **Track 163 `Lemma 2.4` — `GAP-FOUND` (fatal domain bug in sketch; repaired by Track 162 `Thm 3`):** In $\mathcal{X}_{s,m}$ (Track 159 §7.1), $m(a-\alpha) < s < m(1-\alpha)$ strictly forces **$a < 1$**, so linearly tilted profiles $g + b^{-\gamma} v\cdot x \notin \Omega_a$ ($v \neq 0$) — making the RHS $(K_b \mathcal{G}_{b^{-\gamma}v}\Phi)(h)$ literally undefined! Also 159 `Thm 2.1` smooths tilts only on fixed balls $B_R$, not across unbounded-radius atoms. **Fix:** Replace `Lemma 2.4` wholesale with Track 162 `Thm 3`.
2. **Track 163 `Theorem 2.8` Eq. `(2.9)` — `GAP-FOUND` ($L^2$ vs. $L^1$ Hölder exponent bug; repairable):** Eq. `(2.9)` bounds an **$L^2$** norm by $\mathbb{P}(\mathcal{M}_t^\lambda)^{1 - 1/p}$; Hölder in $L^2$ only yields **$\frac{1}{2} - \frac{1}{2p}$**, giving $W^{-1/9+\epsilon}$ in 2+1D (failing to beat $W^{-\gamma}$ under `H_sh`!). **Fix:** Switch $\mathfrak{b}_F(t)$ from $L^2$ to $L^1$ and invoke the $L^1$ Gaussian dichotomy.
3. **Track 163 `Theorem 4.5(3)` — `GAP-FOUND` (false Tauberian converse, refuted by explicit counterexample measure):** $\|\phi_R * \Phi\|_2 \ge R^{-\mathrm{Re}\,\Delta}\|\phi_1 * \Phi\|_2$ does NOT imply $\rho_\Phi(B_r) \ge c r^{2\mathrm{Re}\,\Delta}$ for all $r \le 1$; an explicit finite measure with gaps $(x_0^{(m)}/m, x_0^{(m)})$ and atoms $e^m (x_0^{(m)})^d \delta_{x_0^{(m)}}$ breaks it while maintaining $\int e^{-tx} d\mu \ge c t^{-d}$ for all $t \ge 1$. **Fix:** $\rho_\Phi(B_r) \ge c(r/\sqrt{\log(2/r)})^{2\mathrm{Re}\,\Delta}$. Also `Prop 1.3` overstates $0 < d < \min(s, 3\gamma)$ instead of $\min(s, 1+\gamma, 3\gamma)$.
4. **Track 169 `Proposition 1.2` — `GAP-FOUND` (explicit counterexample to stated hypothesis; fixable):** L70 tests 3 *independent* draws, while L75 ignores that $(Y'_2, Y_2)$ is a *coupled* pair. Setting $K(x_*, \cdot) = K(x_2, \cdot) = \mathrm{Unif}[0,1]\times\delta_0$ on $[0,1]\times\{0,1\}$ (differing only in a forgotten bit) satisfies L70, yet identity coupling $Y'_2 \equiv Y_2$ makes $d'(Y'_2, Y_2) \equiv 0$ and the entire LHS $\equiv 0$ ($\rho = 0$). **Fix:** Require $W_1^{d'}(K(x_*,\cdot), K(x_2,\cdot)) > 0$, non-2-point support of $K(x_*,\cdot)$, continuity of $d(x_*,\cdot)$ at $x_*$, and check all 3 pivots.
5. **Track 170 `Theorem 2` — `GAP-FOUND` on literal fixed-ball scope `(2.1)` (repairable for interior winners):** L162 falsely claims $p_i = +\infty$ outside $B_i^+ = B(c_i, \frac32 c_0 s^\xi)$ encodes $z \in B_i$; for $M_i = \inf_{z \in B_i}(H_0+G_s)$, minimizers hit $\partial B_i$ with $\Theta(1)$ probability, truncating the local ball to a half-ball and breaking Track 159 `(20)` and universal $\Pi$-scalars! Also `Theorem 1(2)` ($77/459$ barrier) is unproven unconditionally in 2+1D (`SPLIT`), and `Theorem 3`'s `PALM-MULT-SPEC` requires $\mathcal{Y}_j \hookrightarrow L^8(\pi)$ (not $L^4$).
6. **Track 171 `Lemma 0.1(2)` — `GAP-FOUND` (`SPLIT`):** Because $(\Gamma_{\bar{v}})_*\Pi \perp \Pi$ for $\bar{v} \neq 0$ and the asymptotic slope $v_\infty(H,G) = 0$ $\Pi$-a.s., every $F \in L_0^2(\Pi)_{\mathrm{even}}$ (including $|\bar{V}_r|^2$!) equals $\Pi$-a.s. the pointwise $\Gamma_{\bar{v}}$-invariant function $F(\Gamma_{-v_\infty(H,G)}(H,G))$, collapsing $\mathcal{H}_{\mathrm{even},\Gamma\text{-inv}}$ to ALL of $L_0^2(\Pi)_{\mathrm{even}}$! **Fix:** Restrict to **bounded-window local** $O(2)$-even $\Gamma_{\bar{v}}$-invariant observables. Also caught a factor-of-2 slip ($-\frac12$ vs $-\frac14$) in `Thm 2.1 (2.3)` and identical quantifier reversals in `Thm 2.1(3)` and `Thm 4.1(2)`.
7. **Track 172 `Exp 3A` ($A_0$-corrected $\hat{\kappa}=0.242$) & `Exp 2` — `GAP-FOUND`:**
   - **Circular $A_0$ fit in Exp 3A:** Track 172 fitted $A(s) = A_0 + c_A s^{\kappa_{\mathrm{fix}}}$ with **$\kappa_{\mathrm{fix}} = 7/29$ hard-coded!** Plugging $\kappa_{\mathrm{fix}} = 0.20, 7/29, 0.25$ makes `2D Unif` & `Ber+U` echo back $\hat{\kappa}_{\mathrm{vir,corr}} = 0.194/0.192$, $0.242/0.242$, $0.253/0.253$ respectively! Simultaneously, the exact same fit drops `2D Exp(1)` and `Gamma(2,1)` down to $0.202$ and $0.193$ (omitted from the headline).
   - **Code bug & subspace lower-bound bias in Exp 2:** `02_exp2_coupling.cpp` L661 hard-codes `xi2d = 11.0 / 18.0` ($\gamma$, NOT $\xi = 18/29$!); the "direct SVD" uses only a **4D linear radial-average basis** (giving a Cauchy-interlacing lower bound that misses quadratic modes, proven by 1+1D `Unif` giving $\sigma_1\sigma_2 = 0.058$ vs exact continuum $0.125$); and 2+1D runs wrap around the torus (`L=13, t_out=12` and `L=17, t_out=19`).

---

## Master Verdict Table (All 6 Tracks, Every Result)

### Track 163 (`Opus-xhigh`, Galilean Ladder & 1+1D Super-CLT — 509 lines)
| Result | Lines | Verdict | Summary of Audit Finding |
|---|---:|---|---|
| Lemma 1.1 (Spectral-Gap Dichotomy) | 22–43 | **PASS** | Valid (note: excluding $\mathrm{Re}\,\Delta = 0, \mathrm{Im}\,\Delta \neq 0$ uses cone convergence on atoms via clipping). |
| Proposition 1.2 (Invariant Subspaces & Shift) | 45–63 | **PASS** | Exact. |
| Proposition 1.3 (Tilt-Polynomial Annihilation) | 65–85 | **PASS-WITH-MINOR-FIXES** | Range error: $0 < d < \min(s, 3\gamma)$ is false for $d \ge 1+\gamma$ in 2+1D (159 §6.2 L533 caps at $1+\gamma$). Fix to $0 < d < \min(s, 1+\gamma, 3\gamma)$. |
| Proposition 2.1 (Galilean Intertwining) | 97–128 | **PASS** | Exact algebra ($\mathcal{G}_v K_c = K_c \mathcal{G}_{c^{-\gamma}v}$ via $z = 1+\gamma$); agrees with Track 162 Thm 3 & Track 164 Thm 4. |
| Lemma 2.2 (Continuum Affine Invariance) | 130–145 | **PASS** | Exact on continuous states ($\delta_0$ excluded). |
| Lemma 2.4 (Differentiability of $\mathcal{G}_v$ on $E_{\ge d}$) | 173–191 | **GAP-FOUND** | Acknowledged sketch is broken: $a < 1$ in $\mathcal{X}_{s,m}$ makes $g+b^{-\gamma}v\cdot x \notin \Omega_a$; 159 Thm 2.1 smooths tilts only on fixed $B_R$. **Fully repaired by Track 162 Thm 3.** |
| Theorem 2.3 (Galilean Ladder) | 147–171 | **PASS** *(via Track 162 Thm 3)* | Algebra, nilpotency, and tilt-null preservation airtight once Lemma 2.4 is replaced by Track 162 Thm 3. |
| Theorem 2.5 (Pure-Tilt Sector Characterization) | 193–211 | **PASS-WITH-MINOR-FIXES** *(via Track 162 Thm 3)* | Replace unbounded Gaussian $\phi_\epsilon$ by compactly supported smooth bump $\psi_\epsilon \in C_c^\infty(B_\epsilon)$; extend to bounded Borel $F$ by monotone class. |
| Corollary 2.6 (Conditional Exclusion in 2+1D) | 213–218 | **PASS** *(via Track 162 Thm 3)* | Airtight once Lemma 2.4 is replaced by Track 162 Thm 3. |
| Proposition 2.9 (Fluctuation-Dissipation) | 219–226 | **PASS** | Exact (minor: numbered out of order before Prop 2.7). |
| Proposition 2.7 (Coarea Identity) | 227–233 | **PASS** | Exact (note: general $\phi \in L^1$ uses stationarity of $\mu$). |
| Theorem 2.8 (Master Gradient Bound) | 235–265 | **GAP-FOUND** *(in `(2.9)`; fixable)* | Eq. `(2.9)` applies Hölder in $L^2$ claiming $\mathbb{P}(\mathcal{M}_t^\lambda)^{1-1/p}$; $L^2$ Hölder only gives $\frac{1}{2}-\frac{1}{2p}$ (fails to beat $W^{-\gamma}$ under `H_sh`). Fix: use $L^1$ norm $\mathfrak{b}_F^{(1)}(t)$ + $L^1$ Gaussian dichotomy. Eq. `(2.7)` is already $L^1$ and valid. |
| Theorem 3.2 (Unconditional 1+1D Super-CLT `(TI)`) | 275–298 | **PASS** | Airtight new theorem! Zero BM/Burke/integrability; clean lift of 159 §7 + Track 138 Thm 3.1. |
| Corollary 3.3 (1+1D Zero Spectrum on $[1/2,1)$) | 300–305 | **PASS** *(via Track 162 Thm 3)* | Airtight combination of Thm 3.2 + Galilean Ladder. |
| Theorem 3.4 (1+1D Shock Density & $O(W^{-3/2+\epsilon})$) | 307–331 | **PASS-WITH-MINOR-FIXES** | `(3.1)`–`(3.2)` solid (interior $[1/4,3/4]$ drops even log factors); L311 proves translation invariance of duals only on affine-invariant tests (chain Track 162 Thm 2 + Thm 3.2 to cover all dual eigenfunctionals with $\mathrm{Re}\,\Delta < 3/2$). |
| Theorem 3.5 (1+1D Sub-Diffusive Mixing $\implies \frac12+\frac{c}{1+c}$) | 333–362 | **PASS-WITH-MINOR-FIXES** | Exact exponent, but proof sets $\epsilon=0$ with unbounded Gaussian while invoking 138 §3.3's compact-support cutoff. Fix: truncate at $L = W_2^{1-\epsilon}$ and split spectral integral as in Thm 3.2. |
| Corollary 4.1 (2+1D Conditional `(TI)` Past $11/18, 11/9$) | 368–394 | **PASS-WITH-MINOR-FIXES** | Parts (1)–(2) exact via Track 162 Thm 3; Part (3) rescued by the $L^1$ repair of Thm 2.8 `(2.9)`. |
| Proposition 4.2 (Geometric Coalescence $\implies$ `H_sh`) | 396–409 | **PASS** | Exact. |
| Proposition 4.3 (2+1D Mixing Threshold $c > 11/7$) | 411–428 | **PASS** | Exact exponent $1 + (c-1)/(1+c) > 2\gamma \iff c > \gamma/(1-\gamma) = 11/7$. |
| Theorem 4.4 (Complete Wall A Landscape) | 430–442 | **PASS-WITH-MINOR-FIXES** | Summary theorem inheriting Lemma 2.4 (Track 162 Thm 3) and Thm 2.8 `(2.9)` ($L^1$) repairs. |
| Theorem 4.5 (Spectral Measure of $\Delta_{\min}$) | 444–466 | **GAP-FOUND** *(in item (3))* | Item (3) L450 Tauberian converse is **false** (explicit counterexample measure constructed in §1.8). Fix: $\rho_\Phi(B_r) \ge c(r/\sqrt{\log(2/r)})^{2\mathrm{Re}\,\Delta}$. Item (4) inherits Thm 3.4 dual-extension note. |

### Track 169 (`Opus-xhigh`, Wall B Product-Weight Floor & Exact 1D OU — 390 lines)
| Result | Lines | Verdict | Summary of Audit Finding |
|---|---:|---|---|
| Lemma 1.1 (Two-Pair Determinant Identity) | 45–63 | **PASS** | Exact 4-point algebraic cancellation. |
| Proposition 1.2 (Sum-Form Obstruction) | 65–88 | **GAP-FOUND** *(fixable hypothesis)* | L70 tests 3 *independent* draws; L75 ignores coupling of $(Y'_2, Y_2)$. Counterexample: identical rows $K(x_*,\cdot) = K(x_2,\cdot) = \mathrm{Unif}[0,1]\times\delta_0$ differing in a forgotten bit give LHS $\equiv 0$ ($\rho = 0$). Fix via $W_1^{d'}(K(x_*,\cdot), K(x_2,\cdot)) > 0$, non-2-point support, continuity of $d(x_*,\cdot)$, and all 3 pivots. |
| Theorem 2.1 (Product-Weight Hard Floor $\rho \ge b^{-2\beta}$) | 99–144 | **PASS** | Rock-solid 10-line barrier proof; zero loopholes for independent chained pair couplings. |
| Corollary (§2.3 Wall B Impossibility) | 146–157 | **PASS** | Immediate airtight corollary of Theorem 2.1. |
| Proposition 3.1 (Fiber-Preserving Necessity $e=0$) | 164–177 | **PASS** | Exact (note: admissibility forces $B > 0$). |
| Theorem 3.2 (Exact Scalar Markov Splitting) | 179–193 | **PASS-WITH-MINOR-FIXES** | Solid block-diagonalization. Minor: explicitly require fiber $L^2$-integrability $\mathbb{E}[d_\perp(x,\tilde{x})^2] \le C^2$ and clarify TV ($L^\infty \to L^2$) vs $L^2$-density ($L^2 \to L^2$) inner smoothing metric. |
| Theorem 3.3 (Robust $\Lambda^2$ Deflation Criterion) | 195–214 | **PASS-WITH-MINOR-FIXES** | Part (1) exact. In Part (2) (L206, `(3.6)`), $\Pi_{\mathcal{S}}$ need not preserve $V_{k-1}$; define blocks for $M = K_k P_{V_{k-1}}$ on $L_0^2(\mathcal{S}) \oplus L_0^2(\mathcal{S})^\perp$ (and use rank-1 $R$ with $\|A-R\|\le \sigma_2(A)+\epsilon$ for non-compact $A$). |
| §4 Exact 1+1D 3D/6D OU Chain & `verify_track169.py` | 217–266 | **PASS** | All eigenvalues, orthogonal deg-4 vector $-\frac{3}{10}(u_+^4+u_-^4)+u_+^2 u_-^2$, remainder $\sigma = 1/4$, $\sigma_1\sigma_2 = 1/8 < 1/4$, and `CAL` $= 6\varepsilon$ independently verified symbolically. |
| §5.2 Structural Caveat (2+1D $S$-$D$ Coupling) | 276–305 | **PASS** *(resolved in §7)* | Valid structural caveat if relying on $S \perp D$; now resolved unconditionally for $S_0$-tests by Track 171 Lemma 0.1(1)'s parabolic shear $\Gamma_{\bar{v}}$! |
| Propositions 6.1, 6.2, 6.3 (`sup` Inside vs Outside $L^2$) | 316–365 | **PASS** | All three solid (tiny factor-of-2 notes in Prop 6.1 $B_1$ vs $B_2$ and Prop 6.3 L352 TV $= \epsilon/2$). |

### Track 170 (`Neon`, Selected-Well Cumulants & Pure-Switch IBP Kill — 444 lines)
| Result | Lines | Verdict | Summary of Audit Finding |
|---|---:|---|---|
| Theorem 1 (`GAP1-WALLA-NOGO`) | 49–113 | **SPLIT** | **Part (1) ($R^2$-cell witness): PASS** (unconditional exact TV vs selected bias). **Part (2) ($77/459$ barrier): GAP-FOUND** as unconditional 2+1D theorem (arithmetic exact and rigorous in 1+1D $\mathrm{BES}^3$, but 2+1D near-return lower bound $\ge c J^{-\alpha}$ and calibration shift $\Theta(2^{-k\beta})$ are unproven; downgrade to conditional diagnostic). |
| Theorem 2 (`SELECTED-WELL-REDUCTION`) | 125–230 | **GAP-FOUND** *(on fixed-ball scope `(2.1)`; repairable)* | **Stage 1 (`(2.7)`): PASS** (cylinder $[-t_{\mathrm{cut}}, h+t_{\mathrm{cut}}]\times B_i^+$). **Stages 2–3:** Fatal boundary-minimizer bug on literal `(2.1)`: L162 falsely claims $p_i=+\infty$ outside $B_i^+ \supsetneq B_i$ enforces $z \in B_i$; fixed-ball minima hit $\partial B_i$ with $\Theta(1)$ probability, breaking $O(2)$ symmetry, 159 `(20)`, and universal $\Pi$-scalars! **Repair:** Restrict to strictly interior unconstrained winners (distinct terminals $y_i$ with global winners $Z_i \in B_i^\circ$); Stages 2–3 then hold cleanly. |
| Theorem 3 (`LEADING-MODE-CUMULANT`) | 232–324 | **PASS-WITH-MINOR-FIXES** | Brilliant zero-$Q=U^2$ proof of `(R0)`–`(R4)`. Minor fixes: (1) upgrade `PALM-MULT-SPEC` embedding from $L^4(\pi)$ to **$L^8(\pi)$** (for 4-fold products at $m=4$ in $L^2$); (2) state explicitly that $P_\beta$ commutes with $K_{\mathrm{Palm}}$ ($P_\beta K_{\mathrm{rem}} = K_{\mathrm{rem}} P_\beta = 0$). |
| Theorem 4 (`PURE-SWITCH-IBP-KILL`, Unconditional) | 326–395 | **PASS-WITH-MINOR-FIXES** | **Survived full hostile attack!** Unconditional CF/IBP identity cancels all $\kappa_m(X_i^{\otimes(m-1)}, W_i)$ for arbitrary non-Gaussian dependent $(X_i, W_i)$. **Fixes:** (1) Delete invalid second proof `(4.8)` (L360–364); (2) replace formal series $e^{\Psi_i(-\partial_t)}$ with finite 4th-order Fourier truncation ($W^{5,1}$ density $p_i$) and cite 121 `(2.7)` shell weight + interior-well scope explicitly. |
| Theorem 5 (`RANK2-LOG-KILL`) | 397–444 | **PASS-WITH-MINOR-FIXES** | Clarify $D_{\mathrm{adj}}$ acts linearly on subtracted expectations (not inside an infimum), state $c_S(\mathcal{P}_a P_* - P_*) \neq 0$ (`CAL`), and inherit Thm 2's interior-well scope. |

### Track 171 (`Neon`, `PARABOLIC-AMPLITUDE-LOCK`, §8.4, & `(REC-RANK-1)` — 357 lines)
| Result | Lines | Verdict | Summary of Audit Finding |
|---|---:|---|---|
| Lemma 0.1 (`POINTWISE-SHEAR-SUBSPACE`) | 36–71 | **SPLIT** *(Part (2): `GAP-FOUND`)* | **Part (1): PASS** (exact $\Gamma_{\bar{v}}$ shift $-\frac12|\bar{v}|^2$). **Part (2) (L55): GAP-FOUND!** Because $(\Gamma_{\bar{v}})_*\Pi \perp \Pi$ and $v_\infty = 0$ $\Pi$-a.s., every $F \in L_0^2(\Pi)_{\mathrm{even}}$ (incl. $|\bar{V}_r|^2$) equals $\Pi$-a.s. the $\Gamma_{\bar{v}}$-invariant map $F(\Gamma_{-v_\infty(H,G)}(H,G))$, so $\mathcal{H}_{\mathrm{even},\Gamma\text{-inv}} = L_0^2(\Pi)_{\mathrm{even}}$! **Fix:** Restrict to bounded-window **local** $O(2)$-even $\Gamma_{\bar{v}}$-invariant observables. |
| Theorem 1.1 (`PARABOLIC-AMPLITUDE-LOCK`) & Corollary 1.1 | 73–104 | **PASS** | **100% airtight major breakthrough!** Verified factor-by-factor against `palm.tex` Prop. 6.1 & `pairs.tex` `(mix)`; eliminates Track 147 Step 6 and drops recurrence from Track 159 Thm 9.3. |
| Theorem 2.1 (`UNCONDITIONAL-SIGN-TEST`) | 107–144 | **PASS-WITH-MINOR-FIXES** | (1) Factor-of-2 slip in `(2.3)` L132: $\frac14\mathrm{tr}\,Q_s = -\frac{1}{2}\kappa_0 f_1(0,a_\theta) s^{-(1-\kappa_0)}$, not $-\frac14$; (2) quantifier reversal in Part (3) L135 (fix $\delta$ before shrinking $\theta_1$ using $\partial_\theta g_\theta^{P_*}(I_0,F_0)|_0 \neq 0$ and $|g_\theta^{P_*}(I_0,F_1)| \le C_1|\theta|$). |
| Lemma 2.1 (`NESTED-ALIGNMENT`) | 146–155 | **PASS** | Airtight 3-line Hilbert-space proof (no compactness needed). |
| Theorem 2.2 (`MIXED-PAIRING-LOWER-BOUND`) | 157–181 | **PASS-WITH-MINOR-FIXES** | Inherit Lemma 0.1(2) local-domain fix; fix quantifier order ($M_1$ first, retaining $M_1^{\beta_0}$ from $(\lambda_n/M_1)^{-\beta_0}$, then $L(M_1,\theta_*)$, then $n\to\infty$); use $\widetilde{F}_0$ consistently in L160. |
| Proposition 2.3 (`BACKWARD-ORBIT-CLOSURE`) | 183–204 | **PASS** | All 5 closed items `(C1)`–`(C5)` and the Track 150 Catch 2B-4 slip verified. |
| Theorem 3.1 (`HENNION-H1-BYPASS`) | 206–232 | **PASS** | Clean bypass of Track 159 §8.2 / Track 99 §4 / Track 87. |
| Lemmas 4.1–4.2 & Proposition 4.2 | 234–310 | **PASS** | Exact cocycle `(4.1)`–`(4.3)`, exact identity $q_D(u)(w_D(u)/q_D(u))^2 \equiv u$, and scalar-vs-fixed-point separation verified. |
| Theorem 4.1 (`NON-CIRCULAR-TWO-MATCH`) | 265–299 | **PASS-WITH-MINOR-FIXES** | Part (1) exact. Part (2) L284 has the same quantifier reversal in $F_{0,R,M} + \delta F_1$ (refuted by explicit 1-line model in §4.5). Fix: assume $|k_{1,1}(I_0,F_{0,R,M})| > 0$ directly or prove $\partial_b g_{1,b}(I_0',F_{0,R,M})|_{b=1} > 0$ + uniform $b$-Lipschitz bound for $F_1$ to fix $\delta$ before shrinking $\theta_1, \epsilon_1$. |

### Track 172 (`Neon`, Four-Observable Single-Core Diagnostic Lab — 358 lines)
| Component | Lines | Verdict | Summary of Audit Finding |
|---|---:|---|---|
| §1 Calibration (`00_calib_final.cpp`) | 40–95 | **PASS** | Exact $c_{\mathrm{curv}}$ calibration (1+1D $\mathbb{Z}^2$ `Exp(1)` = $1.000 \pm 0.008$). |
| §2 Exp 1 — Wall A Infrared (`01_exp1_infrared.cpp`) | 97–170 | **PASS-WITH-MINOR-FIXES** | Exact unbiased U-statistic & exact $\mathrm{Var}_{\mu^u}(\Delta_2 H) = 16 + 12u^2 + O(u^4)$ proof! Minor catches: (1) 2+1D bakes `W_pilot` (from `L=64`, 15% too small at $t=64$) into filter while plotting against `W_actual`; (2) `fit_slope` L59 drops negative `I[i]`; (3) `F_ratio,even` still has a tiny kurtosis shift $4.5 \to 4.5 + \frac32 u^2$. |
| §3 Exp 2 — Wall B Coupling & SVD (`02_exp2_coupling.cpp`) | 172–214 | **GAP-FOUND** | (1) Code bug L661: `xi2d = 11.0/18.0` ($\gamma$, NOT $\xi = 18/29$); (2) 4D linear-radial CCA gives Cauchy-interlacing *lower bounds* missing quadratic modes (1+1D `Unif` $\sigma_1\sigma_2 = 0.058$ vs exact continuum $0.125$); (3) 2+1D torus wrapping (`L=13, t_out=12` and `L=17, t_out=19`). |
| §4.1 Exp 3A — Virial Ratio (`03_exp34_virial_crosslaw.cpp`) | 216–244 | **GAP-FOUND** *(post-hoc $A_0$ fit; raw table `PASS`)* | **Circular $A_0$ fit!** Hard-coding $\kappa_{\mathrm{fix}} = 7/29$ forces `2D Unif`/`Ber+U` to echo back $\kappa_{\mathrm{fix}}$ (0.20 $\to$ 0.194/0.192; 7/29 $\to$ 0.242/0.242; 0.25 $\to$ 0.253/0.253), while dropping `Exp(1)`/`Gamma(2,1)` to $0.202/0.193$ (omitted from headline). |
| §4.2–4.3 Exp 3B — $P_h(D\mid E)$ & $B_\nu$ (`03_exp34`, `03b`) | 245–302 | **PASS-WITH-MINOR-FIXES** | Clean DP tracing + honest $\nu=0$ white-noise floor check; minor: in-sample calibration bias, finite-$s$ reciprocity split by incoming $D$, and $3\text{–}4.4\sigma$ lattice floor at $\nu=0.15$. |
| §5 Exp 4 — Cross-Law Drift (`03_exp34_virial_crosslaw.cpp`) | 304–345 | **PASS-WITH-MINOR-FIXES** | Clean mismatch positive control ($B_{0.25}$ vs $B_{0.45}$); minor: in-sample $g(t_0,c_0)\equiv 0$ and $R_f=18$ truncation at $t=64$. |

### Track 173 (`Neon`, Forensic Audit of Track 159 & `response.tex`/`wedge.tex` — 300 lines)
| Component | Lines | Verdict | Summary of Audit Finding |
|---|---:|---|---|
| Fix 1 (`Track 159` L764: $D=6$ vs $6-14(1/2-\alpha)$) | 72–79 | **PASS** | Independently verified exact against Track 159 L755–765. |
| Fix 2 (`response.tex` L78/L86–93: copy-uniqueness at $-t=-h$) | 80–84 | **PASS** | Independently verified exact against `response.tex` L78, L86–93, L102. |
| Precision Notes 3–5 & Full 33-Row Audit | 1–300 | **PASS** | Spot-checked against Track 159 §§2–9, full `wedge.tex`, and full `response.tex`. Zero errors and zero missed gaps! |

---

## §1. Detailed Forensic Audit of Track 163 (`Opus-xhigh`, Wall A Galilean Ladder & 1+1D Super-CLT)

### 1.1 Lemma 1.1 (`PASS`), Proposition 1.2 (`PASS`), & Proposition 1.3 (`PASS-WITH-MINOR-FIXES`)
* **Lemma 1.1 (lines 22–43):** Valid. *Precision note:* ruling out peripheral eigenvalues with $\mathrm{Re}\,\Delta = 0, \mathrm{Im}\,\Delta \neq 0$ requires *Rays* cone convergence on atomic observables via clipping (as detailed in Track 162 §1 L59), not solely uniqueness of the invariant measure $\mu$.
* **Proposition 1.2 (lines 45–63):** Exact.
* **Proposition 1.3 (lines 65–85) — Genuine Range Error:**
  - Line 67 asserts that for every $0 < d < \min(s, 3\gamma)$, `(TI)` past $d$ implies $E_{\ge d} \subset \mathrm{span}\{1, U_{1,i}, Q_{1,ij}\}$.
  - **Refutation:** Track 159 §6.2 (line 533) proves the third-order telescoping estimate
    $$a_r = C\big(r^{-\gamma} l^{-\min(1,\, 2\gamma - \eta) + \epsilon'} + r^{-2\gamma} l^{-\gamma + \epsilon'} + r^{-3\gamma}\big), \qquad l = r^{1-\epsilon}.$$
    Because $\min(1, 2\gamma - \eta)$ is capped at $1$, the first term decays only at exponent **$1 + \gamma$**, NOT $3\gamma$! Whenever $\beta = 2\gamma > 1$ (which holds throughout 2+1D $\kappa \in (1/5, 1/4)$; e.g. at $\kappa = 7/29$, $1+\gamma = 29/18 < 33/18 = 3\gamma$), $1 + \gamma < 3\gamma$, so Track 159 §6.2 cannot reach $d \in [1+\gamma, 3\gamma)$. (In 1+1D, $\gamma = 1/2$, so $1+\gamma = 3\gamma = 3/2$ coincides accidentally.) Moreover, for $d < \beta$, Track 163 cites Track 159 Corollary 7.3 (which assumes `(35)` at $\beta$) rather than Steps 1–2 of Track 159 §6.2.
  - **Exact Fix:** Restrict the stated range to $0 < d < \min(s, 1+\gamma, 3\gamma)$ and for $d \le \beta$ invoke Track 159 §6.2 Steps 1–2 directly (retaining only probes of dimension $\le d$).

### 1.2 Proposition 2.1, Lemma 2.2, Proposition 2.9, Proposition 2.7 (`PASS`)
* **Proposition 2.1 (Galilean Intertwining, lines 97–128):** With $K_b = D_b^{-1} M_{b^z - 1}$ ($D_b^{-1}\Phi(h) = \Phi(\mathcal{R}_{1/b} h)$, $(\mathcal{R}_{1/b} h)(x) = b^\alpha h(x/b)$) and $\mathcal{G}_v = \tau_{-v} S_v$ (acting on profiles by $h \mapsto \tau_{-v}(h + v\cdot\mathrm{id})$, matching Track 162 Thm 3's $A_v h = \tau_v h + v\cdot x$ up to sign convention and Track 164 Thm 4's $\Phi(h + v\cdot\mathrm{id}) = \Phi(\tau_{-v} h)$):
  1. $\mathcal{R}_{1/b}(\tau_{-v} S_v h) = \tau_{-bv} S_{b^{-\gamma}v}(\mathcal{R}_{1/b} h)$ (using $\alpha - 1 = -\gamma$).
  2. Applying $M_{b^z - 1}$ to $S_{b^{-\gamma}v}$ produces the *Braids* shear shift $\tau_{(b^z - 1) b^{-\gamma} v}$.
  3. Because $z = 1 + \gamma$, the total translation shift is $-b v + (b^{1+\gamma} - 1)b^{-\gamma} v = -b^{-\gamma} v$ — exact cancellation of the $bv$ term!
  Hence $\mathcal{G}_v K_b = K_b \mathcal{G}_{b^{-\gamma}v}$ holds identically. **PASS.**
* **Lemma 2.2 (lines 130–145):** Exact on continuous states ($\delta_0$ excluded by definition of $h + v\cdot x$).
* **Proposition 2.9 (FDT, lines 219–226) & Proposition 2.7 (Coarea, lines 227–233):** Both exact (minor: Prop. 2.9 is misnumbered ahead of Prop. 2.7; Prop. 2.7 requires stationarity of $\mu$ for general $\phi \in L^1$).

### 1.3 Lemma 2.4 (Lines 173–191) — Fatal Domain Trap in Sketch (`GAP-FOUND`, Repaired by Track 162 Thm 3)
* Track 163 acknowledges `Lemma 2.4` as *"sketched; the formal Banach-space verification is straightforward"* (line 173). In fact, the sketch fails for **two fatal reasons**:
  1. **Fatal Domain Bug ($a < 1$):** In Track 159 §7.1 (line 580), $\mathcal{X}_{s,m}$ is constructed over $\Omega_a = \{h \in C(\mathbb{R}^2)/\mathbb{R} : \exists N,\ h(x) \ge -N(1+|x|)^a\}$ with $m(a - \alpha) < s < m(1-\alpha)$, which **strictly forces $a < 1$**. Thus for every $v \neq 0$, the linearly tilted profile $g + b^{-\gamma}v\cdot\mathrm{id}$ does **not** belong to $\Omega_a$, so $(\mathcal{G}_{b^{-\gamma}v}\Phi)(g)$ on the RHS of $(\mathcal{G}_v \Phi)(h) := \lambda^{-1}(K_b \mathcal{G}_{b^{-\gamma}v}\Phi)(h)$ is **literally undefined**.
  2. **Fatal Uniformity Bug (Unbounded-Radius Atoms):** Invoking Track 159 Theorem 2.1 (§6.3) on the last unit slab smooths tilted output laws in TV only on a *fixed* ball $B_R$ (with $R$-dependent constants), NOT uniformly across an unbounded $\ell^1$-series $\sum_R a_R F_R \in \mathcal{X}_{s,m}$ with $F_R \in Y_R$.
  3. **Minor Bugs:** Dividing by $\lambda^{-1}$ fails on Jordan blocks in $E_{\ge d}$, and $h = \delta_0 \in \Omega_a$ is not continuous.
* **Exact Repair (Cross-Track Resolution):** Replace `Lemma 2.4` wholesale with **Track 162 Theorem 3** (lines 108–132), which resolves the $a < 1$ domain trap by constructing canonical cutoff extensions $e_g \in E'$ for every linearly lower-bounded profile $g(x) \ge -N(1+|x|)$ via a bounded-local smooth section $T : E \to \mathcal{X}$ (where Track 159 Thm 2.1 applies uniformly on a single bounded radius!), proves $\Phi(A_v h) = [\exp(\sum_i v_i H_i)\Phi](h)$ with nilpotent lowering operators $H_i : E \to E$ (requiring no $m \to m'$ space enlargement), and derives $[D, H_i] = -\gamma H_i$ without semisimplicity. With this replacement, **Theorem 2.3, Corollary 2.6, Corollary 3.3, and Corollary 4.1(1)–(2)** are all completely rigorous.

### 1.4 Theorem 2.5 (Lines 193–211) — Minor Localization Fix (`PASS-WITH-MINOR-FIXES`)
* Line 201 convolves $F$ with an unbounded Gaussian $\phi_\epsilon(v)$, so $F_\epsilon(h) = \int \phi_\epsilon(v) F(h + v\cdot\mathrm{id})\,dv$ is not a bounded local observable on $\Omega_a$.
* **Exact Fix:** Replace $\phi_\epsilon$ with a compactly supported smooth mollifier $\psi_\epsilon \in C_c^\infty(B_\epsilon)$, establish the claim for continuous local $F$, pass to bounded Borel $F$ by the monotone class theorem (as in Track 159 Cor. 7.2), and set a measurable default at $\delta_0$.

### 1.5 Theorem 2.8 Eq. `(2.9)` (Lines 230–265) — Genuine $L^2$ vs. $L^1$ Hölder Bug (`GAP-FOUND`, Fixable)
* **The Bug:** Track 163 defines $\mathfrak{b}_F(t)$ as an **$L^2(\mu)$ norm** (lines 233, 237–243):
  $$\int e^{-W_2^2|k|^2}\,d\sigma_{2t}^F(k) \le \tfrac{1}{2}\,\mathfrak{b}_F(t)^2, \qquad \mathfrak{b}_F(t) := \sup_{\lambda \in [0,1]} \left\| \int_0^1 \big|\mathbb{E}_2[\mathcal{B}_F(\lambda, a)]\big|\,da \right\|_{L^2(\mu)},$$
  and claims in Eq. `(2.9)` (line 238):
  $$\mathfrak{b}_F(t) \le C_F\, W^\alpha (\log W)^C \sup_\lambda \mathbb{P}(\mathcal{M}_t^\lambda)^{1 - 1/p},$$
  applying Hölder's inequality to $\mathrm{osc}_{B_1}(d_0)\cdot\mathbf{1}_{\mathcal{M}_t^\lambda}$ (line 243).
* **Why `(2.9)` is FALSE:** In **$L^2(\mu)$**, Hölder with conjugate pair $(p,\, p/(p-1))$ applied to $(\mathrm{osc})^2 \mathbf{1}_{\mathcal{M}_t^\lambda}$ gives
  $$\big\| (\mathrm{osc})\cdot\mathbf{1}_{\mathcal{M}_t^\lambda} \big\|_{L^2(\mu)} = \Big(\mathbb{E}\big[(\mathrm{osc})^2 \mathbf{1}_{\mathcal{M}_t^\lambda}\big]\Big)^{1/2} \le \|\mathrm{osc}\|_{L^{2p}} \cdot \mathbb{P}(\mathcal{M}_t^\lambda)^{\frac{1}{2} - \frac{1}{2p}},$$
  NOT $\mathbb{P}(\mathcal{M}_t^\lambda)^{1 - 1/p}$!
  * Under `(H_sh)` ($\mathbb{P}(\mathcal{M}_t^\lambda) \le C_\epsilon W^{-1+\epsilon}$), the true $L^2$ Hölder bound gives only $W^{\alpha - 1/2 + \epsilon}$: in 2+1D ($\kappa = 7/29$), that is $W^{-1/9+\epsilon} \gg W^{-11/18} = W^{-\gamma}$ (and in 1+1D it is $W^{+\epsilon}$, not even decaying!), **breaking Corollary 4.1(3) and Theorem 4.4 bullet 3** as written!
  * *(Eq. `(2.7)` is already in $L^1(\mu)$, so `(2.7)` itself is unaffected.)*
* **Exact Repair (Completely Rescues Corollary 4.1(3) & Theorem 4.4 bullet 3):**
  1. Define the **$L^1$** boundary functional
     $$\mathfrak{b}_F^{(1)}(t) := \sup_{\lambda \in [0,1]} \left\| \int_0^1 \big|\mathbb{E}_2[\mathcal{B}_F(\lambda, a)]\big|\,da \right\|_{L^1(\mu)}.$$
     In $L^1(\mu)$, Hölder yields the claimed exponent $1 - 1/p$ verbatim: $\mathfrak{b}_F^{(1)}(t) \le C_F W^\alpha(\log W)^C \sup_\lambda \mathbb{P}(\mathcal{M}_t^\lambda)^{1 - 1/p}$.
  2. Since $\mathbb{E}[\Delta \mid H^0, H^1] = \phi_{W_2}*\mathcal{P}_{2t}F(H^1) - \phi_{W_2}*\mathcal{P}_{2t}F(H^0)$ is the difference of two independent centered copies, integrating out $H^0$ by Jensen yields
     $$\|\phi_{W_2} * \mathcal{P}_{2t} F\|_{L^1(\mu)} \le \|\mathbb{E}[\Delta \mid H^0, H^1]\|_{L^1} \le \|\mathbb{E}_2 \Delta\|_{L^1} \le \mathfrak{b}_F^{(1)}(t).$$
  3. Replace Track 159 `(36b)` with the **$L^1$ Gaussian dichotomy**: $\liminf_W W^d \|\phi_W * \mathcal{P}_t F\|_{L^1(\mu)} = 0 \implies$ `(TI)` past $d$. *Proof:* The proof of Track 159 `(36b)` transfers verbatim to $L^1(\mu)$ because (i) $M_u$ contracts $L^1(\mu)$, (ii) $\phi_R *$ contracts $L^1(\mu)$ by Minkowski's inequality and translation invariance of $\mu$, and (iii) on the finite-dimensional spectral subspace $E_{\ge d} \subset L^2(\mu) \subset L^1(\mu)$ (where $L^1(\mu)$ is a norm by `(33)`), $\phi_1 *$ is injective (by Stone's theorem on $L^2(\mu)$), so unit-sphere compactness gives $\|\phi_1 * u\|_{L^1(\mu)} \ge c\|u\|_{\mathcal{X}_{s,m}}$. This restores `(2.9)`, Corollary 4.1(3), and Theorem 4.4 bullet 3 completely!

### 1.6 Theorem 3.2 (Unconditional 1+1D Super-CLT `(TI)` Past $W^{-1/2-\varepsilon}$, Lines 275–298) — `PASS`
* Every step was checked against Track 159 §§2, 6, 7 and Track 138 §3:
  1. None of Track 159 `Thm 7.1`, `(33)`, `Cor 7.2`, or `(36b)` uses planarity; every ingredient follows from the 1+1D continuum axioms of Track 159 §1 (with $\kappa=1/3, \xi=2/3, \alpha=\gamma=1/2, \beta=1, z=3/2$, where $0 < \alpha < 1$, $\gamma > 0$, $z > 1$ hold strictly).
  2. Track 138 `Thm 3.1` supplies power-decaying affine-quotient mixing $O(R^{-\delta})$ ($\delta > 0$) using only *Rays* cone/mixing (zero BM/Burke/integrability). Choosing annulus cutoff $L = W_2^{1-\epsilon}$ balances the near-diagonal 1D CLT term $(L/W_2)^{1/2} = W_2^{-\epsilon/2}$ against the far-field mixing bound $W_2^{-\delta(1-\epsilon)}$, yielding $O(W_2^{-1/2 - \eta})$ with $\eta = \min(\epsilon_0, \delta/2) > 0$. Splitting $\int e^{-W_2^2 k^2} d\sigma(k)$ at $|k| = 1/L$ transfers this to $\phi_{W_2}*\mathcal{P}_t F$, feeding directly into Track 159 `(36b)` at $d = \frac12 + \frac\eta 2$. **100% airtight.**

### 1.7 Theorems 3.4 & 3.5 (Lines 307–362) — Minor Fixes (`PASS-WITH-MINOR-FIXES`)
* **Theorem 3.4 (`(3.1)`–`(3.2)`):**
  - *Sharpening note:* Applying *Midpoints* Prop `count` on an *interior* interval $[1/4, 3/4]$ (instead of "first end piece") avoids endpoint boundary effects and yields $\mathbb{P}(\mathcal{M}_t) \le C R_* W^{-1}$ without even $(\log W)^C$.
  - *Minor Gap (line 311):* The proof establishes translation invariance of dual eigenfunctionals $\ell \in E_{\ge 3/2}^*$ only when paired against **affine-invariant** tests $F$, which does not directly cover general (non-affine-invariant) local tests. **Exact Fix:** Chain Track 162 `Thm 2` (the translation lowering operators $N_i$ drop scaling dimension $\Delta \mapsto \Delta - 1$): for any dual eigenfunctional $\ell$ with $\mathrm{Re}\,\Delta < 3/2$, $N_i \ell$ has dimension $\mathrm{Re}\,\Delta - 1 < 1/2$, hence lies in $(E_{\ge 1/2})^*$; by `Thm 3.2`, $\mathcal{N}_{1/2} = 0$ and the pure-tilt sector is already translation-invariant ($N_i U_1 = 0$), forcing $N_i \ell = 0$ on ALL tests.
* **Theorem 3.5 ($d_c = \frac12 + \frac{c}{1+c}$):**
  - *Minor Bug:* Sets $\epsilon = 0$ with the unbounded Gaussian $\phi_{W_2}$ while invoking Track 138 §3.3's compact-support annulus truncation.
  - **Exact Fix:** Truncate at $L = W_2^{1-\epsilon}$ ($\epsilon > 0$ arbitrarily small) and split $\int e^{-W_2^2 k^2} d\sigma(k)$ at $|k| = 1/L$ as in `Thm 3.2`, yielding every $d < \frac{1}{2} + \frac{c}{1+c}$.

### 1.8 Propositions 4.2 & 4.3 (`PASS`) and Theorem 4.5(3) (`GAP-FOUND`)
* **Propositions 4.2 & 4.3 (lines 396–428):** Both exact; in Prop. 4.3, $d_c^{(2\mathrm{D})} = 1 + \frac{c-1}{1+c}$ exceeds $1$ for any $c > 1$ and exceeds $\beta = 2\gamma$ iff $c > \frac{\gamma}{1-\gamma} = \frac{11}{7}$ at $\kappa = 7/29$.
* **Theorem 4.5(3) (line 450) — False Tauberian Converse (`GAP-FOUND`):**
  - *False Claim:* $\|\phi_R * \Phi\|_2 \ge R^{-\mathrm{Re}\,\Delta}\|\phi_1 * \Phi\|_2$ for all $R \ge 1$ (equivalently $L(t) := \int_0^\infty e^{-tx}\,d\mu(x) \ge c t^{-d}$ for all $t \ge 1$, with $x = |k|^2$ and $d = \mathrm{Re}\,\Delta$) implies $\rho_\Phi(B_r) \ge c r^{2d}$ for all $r \le 1$.
  - **Explicit Counterexample Measure:** For any $d > 0$, set $x_0^{(m)} := e^{-e^m}$ and $x_1^{(m)} := x_0^{(m)} / m$ ($m \ge 2$), and define the finite positive Borel measure on $[0, 1]$:
    $$\mu := d\,x^{d-1}\mathbf{1}_{[0,1]\setminus \bigcup_{m=2}^\infty (x_1^{(m)}, x_0^{(m)})}\,dx \;+\; \sum_{m=2}^\infty e^m (x_0^{(m)})^d\,\delta_{x_0^{(m)}}.$$
    1. $\mu([0,1]) \le 1 + \sum_{m \ge 2} e^m e^{-d e^m} < \infty$.
    2. For every $t \in [1/(2 x_0^{(m)}),\, 1/x_1^{(m)}]$, the atom at $x_0^{(m)}$ alone contributes $t^d e^m (x_0^{(m)})^d e^{-t x_0^{(m)}} \ge \min(2^{-d} e^{m-1/2}, m^d) \ge \min(2^{-d}, 1) > 0$; outside all such intervals, the continuous density is unbroken on $[x_0^{(m)}, 1/t]$ (with $x_0^{(m)} < 1/(2t)$), contributing $\ge \int_{1/2}^1 d\,u^{d-1}e^{-u}\,du > 0$. Hence $\inf_{t \ge 1} t^d L(t) > 0$ (numerically verified $\ge 0.93$ at $d=1$ across $m=3,4,5$).
    3. Yet at $r_m^2 = x_0^{(m)}/2$, the ball $[0, r_m^2]$ misses the atom at $x_0^{(m)}$ and falls inside the gap $(x_1^{(m)}, x_0^{(m)})$, giving $\mu([0, r_m^2]) / r_m^{2d} \le 2^d m^{-d} + o(m^{-d}) \to 0$!
  - **Exact Fix:** Truncating the tail at $x = A/t$ with $A = C \log(2t)$ gives $\int_{A/t}^\infty e^{-tx} d\mu \le M e^{-A} \le \frac{c}{2} t^{-d}$, forcing $\mu([0, A/t]) \ge \frac{c}{2} t^{-d}$ and hence the sharp lower bound
    $$\rho_\Phi(B_r) \ge c\left(\frac{r}{\sqrt{\log(2/r)}}\right)^{2\mathrm{Re}\,\Delta} \qquad (0 < r \le 1/2).$$
    *(Item (4) also inherits Theorem 3.4's dual-extension note.)*

---

## §2. Detailed Forensic Audit of Track 169 (`Opus-xhigh`, Wall B Product-Weight Floor & Exact 1D OU)

### 2.1 Lemma 1.1 (`PASS`) & Proposition 1.2 (Lines 68–77) — Counterexample to Stated Hypothesis (`GAP-FOUND`, Fixable)
* **Lemma 1.1 (lines 45–63):** Exact 4-point bi-pair cancellation. **PASS.**
* **Bug in Proposition 1.2 (lines 68–75):**
  - Proposition 1.2 takes $W(x) = \min_i \prod_{j \neq i} d(x_i, x_j)$ and tests the literal sum form $\mathbb{E}[W'(Y'_2, Y_2, Y_3) + W'(Y'_2, Y_2, Y'_3)]$.
  - Line 70 assumes only that three **independent** draws from $(x_*, x_2, x_*)$ have positive mean $W'$. Line 75 then claims $\liminf \mathbb{E}[W'(Y'_2, Y_2, Y_3)]$ is at least that independent mean — **ignoring that $(Y'_2, Y_2)$ is a coupled pair, NOT independent!**
  - **Explicit Counterexample:** Let $\mathcal{X} = [0, 1] \times \{0, 1\}$ with $d((u, a), (v, b)) = |u - v| + |a - b|$ and single-step kernel $K((u, a), \cdot) = \mathrm{Unif}[0, 1] \times \delta_0$ (forgetting the bit $a$). Set $x_* = (0, 0)$ and $x_2 = (0, 1)$, so $d(x_*, x_2) = 1 > 0$.
    - Three *independent* draws from $(x_*, x_2, x_*)$ yield $\mathbb{E}[\min(|U_1-U_2||U_1-U_3|, |U_2-U_1||U_2-U_3|, |U_3-U_1||U_3-U_2|)] > 0$, satisfying line 70!
    - $K(x, \cdot)$ is constant (hence weakly continuous) and $W'$ is continuous (hence l.s.c.), satisfying line 71!
    - Yet $K(x_*, \cdot) = K(x_2, \cdot)$, so the **identity coupling** $Y'_2 \equiv Y_2$ gives $d'(Y'_2, Y_2) \equiv 0$, which forces $W'(Y'_2, Y_2, Y_3) \equiv 0$ and $W'(Y'_2, Y_2, Y'_3) \equiv 0$ identically — making the LHS identically $0$ ($\rho = 0$ works)!
  - **Exact Fix:** Replace line 70 by:
    1. $W_1^{d'}(K(x_*, \cdot), K(x_2, \cdot)) > 0$ (guaranteeing $\inf_{\pi} \mathbb{P}_\pi(d'(Y'_2, Y_2) > 0) > 0$ over ALL pair couplings $\pi$ of $K(x_*,\cdot)$ and $K(x_2,\cdot)$);
    2. $K(x_*, \cdot)$ is not supported on $\le 2$ equivalence classes of $d' = 0$ (so the independent draw $Y_3$ stays at positive $d'$-distance from both $Y'_2$ and $Y_2$ with positive probability);
    3. $x \mapsto d(x_*, x)$ is continuous at $x_*$ (so $W(x_*, x_2, x_3) \to 0$ as $x_3 \to x_*$), and repeat the test over all three pivot choices.

### 2.2 Theorem 2.1 (Product-Weight Hard Floor $\rho \ge b^{-2\beta}$, Lines 87–157) — `PASS`
* Audited every step of the 10-line proof (lines 99–144):
  1. Mode resolution $|F_0(y) - F_0(y')| \le L\,d_0(y, y')$ applied to both independent chained pair couplings $(Y_1^{(n)}, Y_2^{(n)})$ and $(Y_3^{(n)}, Y_4^{(n)})$ yields
     $$|(T_n F_0)(x_1) - (T_n F_0)(x_2)| \cdot |(T_n F_0)(x_1) - (T_n F_0)(x_3)| \le L^2 \mathbb{E}[d_0(Y_1^{(n)}, Y_2^{(n)})] \cdot \mathbb{E}[d_0(Y_3^{(n)}, Y_4^{(n)})] \le C L^2 \rho^n W_n(x)$$
     (taking $x_4 = x_1$).
  2. Integrating over $(x_1, x_2, x_3) \sim \nu^{\otimes 3}$: since $\int W_n\,d\nu^{\otimes 3} \le C$, the RHS integrates to at most $C^2 L^2 \rho^n$. On the LHS, because $\int (T_n F_0)\,d\nu = 0$, Jensen's inequality in $x_2$ and $x_3$ separately for each fixed $x_1$ gives $\int |(T_n F_0)(x_1) - (T_n F_0)(x_2)|\,d\nu(x_2) \ge |(T_n F_0)(x_1)|$, and hence integrating in $x_1$ yields
     $$\int |(T_n F_0)(x_1) - (T_n F_0)(x_2)| \cdot |(T_n F_0)(x_1) - (T_n F_0)(x_3)|\,d\nu^{\otimes 3} \ge \int |(T_n F_0)(x_1)|^2\,d\nu(x_1) = \|T_n F_0\|_{L^2(\nu)}^2 \ge c^2 b^{-2n\beta}$$
     (in fact Track 169 bounds the integral cleanly via non-concentration + Markov truncation; the Jensen observation above even eliminates the non-concentration hypothesis!).
  3. Consequently $c^2 b^{-2n\beta} \le C^2 L^2 \rho^n$ for all $n \ge 1$, forcing $\rho \ge b^{-2\beta}$.
* **Verdict:** **100% AIRTIGHT.** Zero loopholes within independent chained pair couplings. Corollary (§2.3) is immediate and exact.

### 2.3 Proposition 3.1 (`PASS`), Theorem 3.2 (`PASS-WITH-MINOR-FIXES`), & Theorem 3.3 (`PASS-WITH-MINOR-FIXES`)
* **Proposition 3.1 (lines 164–177):** Exact positive-cone equivalence of $e = 0$ (fiber preservation). *Minor note:* explicitly state that admissibility of the metric forces $B > 0$.
* **Theorem 3.2 (Exact Scalar Markov Splitting, lines 179–193):** Clean block diagonalization reducing 2-copy contraction below $b^{-\beta}$ (needed: $\sigma_1 \sigma_2 < b^{-2\beta}$). *Minor fixes:* (1) explicitly require fiber $L^2$-integrability $\mathbb{E}[d_\perp(x, \tilde{x})^2] \le C^2$; (2) clarify that the inner smoothing metric is TV ($L^\infty \to L^2$) vs. Hilbert $L^2$-density distance ($L^2 \to L^2$) when transferring to bounded vs. $L^2$ tests.
* **Theorem 3.3 (Robust $\Lambda^2$ Deflation Criterion, lines 195–214):**
  - Part (1) (lines 195–204): Exact!
  - **Minor Fix in Part (2) (line 206, Eq. `(3.6)`):** Track 169 decomposes $K_k$ as a $2\times 2$ block matrix $\begin{pmatrix} A & B \\ C & D \end{pmatrix}$ relative to $\Pi_{\mathcal{S}}$ on $V_{k-1}$. However, $\Pi_{\mathcal{S}}$ need **not** preserve the predictive subspace $V_{k-1} \subset L_0^2(\nu)$, so $\Pi_{\mathcal{S}} V_{k-1} \not\subset V_{k-1}$ in general. **Fix:** Define the $2\times 2$ block decomposition for $M := K_k P_{V_{k-1}}$ on the ambient orthogonal splitting $L_0^2(\mathcal{S}) \oplus L_0^2(\mathcal{S})^\perp$ (where $A = \Pi_{\mathcal{S}} M \Pi_{\mathcal{S}}$, $B = \Pi_{\mathcal{S}} M \Pi_{\mathcal{S}}^\perp$, $C = \Pi_{\mathcal{S}}^\perp M \Pi_{\mathcal{S}}$, $D = \Pi_{\mathcal{S}}^\perp M \Pi_{\mathcal{S}}^\perp$), and for non-compact $A$ replace the exact best rank-1 approximant by a rank-1 operator $R$ with $\|A - R\| \le \sigma_2(A) + \epsilon$ and let $\epsilon \downarrow 0$.

### 2.4 §4 Exact 1+1D 3D/6D OU Radial Chain (`PASS`) & §6 Propositions 6.1–6.3 (`PASS`)
* **§4 & `verify_track169.py` (lines 217–266):** Independently verified symbolically by hand:
  - In 1+1D $\mathrm{BES}^3$, the log-time OU radial chain $u(s) = e^{-s/2} R(e^s)$ has Laguerre eigenfunctions $L_k^{(1/2)}(u^2/2)$ with eigenvalues $b^{-k}$ ($k = 0, 1, 2, \dots$; at $b = 2$: $1, 1/2, 1/4, 1/8, \dots$).
  - For two independent arms $(u_+, u_-)$, $R^2 := u_+^2 + u_-^2$ is the exact squared radius of a **6D OU process** (exact two-sided lumpability!), with Laguerre eigenfunctions $L_k^{(2)}(R^2/2)$ and eigenvalues $b^{-k}$.
  - In the orthogonal complement of $L^2(R^2)$ within even polynomials of degree $\le 2$ in $(u_+^2, u_-^2)$: using $\mathbb{E}[u_\pm^2] = 3$, $\mathbb{E}[u_\pm^4] = 15$, $\mathbb{E}[u_\pm^6] = 105$, $\mathbb{E}[u_\pm^8] = 945$, the unique centered orthogonal complement to $\{1, R^2, R^4\}$ is **identically**
    $$\psi_\perp(u_+, u_-) = -\tfrac{3}{10}(u_+^4 + u_-^4) + u_+^2 u_-^2$$
    (every lower-order term cancels to exactly $0$!) with eigenvalue **$b^{-2} = 1/4$**!
  - Hence the leading singular value is $\sigma_1 = b^{-1} = 1/2$, the remainder top singular value is $\sigma_2 = b^{-2} = 1/4$, and $\sigma_1 \sigma_2 = b^{-3} = 0.125 < b^{-2\beta} = b^{-2} = 0.25$!
  - Calibration covariance (`CAL`): $\mathrm{Cov}(S(\varepsilon)^2/\varepsilon, S(1)^2) = 6\varepsilon$ exact!
* **Propositions 6.1, 6.2, 6.3 (`sup` inside vs outside $L^2$, lines 316–365):** All three proofs are solid. *Tiny factor-of-2 precision notes:* in Prop. 6.1, $\varepsilon = 1/r_n$ vs. $2/r_n$ depending on $B_1$ vs. $B_2$; in Prop. 6.3 (line 352), the TV distance is $\frac{1}{2}\epsilon\mathbb{E}|r_J| = \epsilon/2$ (still $\ge c\epsilon$).
* **§5.2 Structural Caveat (2+1D $S$-$D$ Coupling, lines 276–305):** Valid as a warning against assuming $S \perp D$, and **now cleanly resolved unconditionally for $S_0$-tests by Track 171 Lemma 0.1(1)'s parabolic shear $\Gamma_{\bar{v}}$** — see **§7.1 Cross-Track Synthesis**!

---

## §3. Detailed Forensic Audit of Track 170 (`Neon`, Selected-Well Cumulants & Pure-Switch IBP Kill)

### 3.1 Theorem 1 (`GAP1-WALLA-NOGO`, Lines 49–113) — `SPLIT`
* **Part (1) ($R^2$-Cell No-Go Witness, lines 55–82) — `PASS` (Unconditional):**
  - Clean, exact construction: on $N = R^2$ i.i.d. cells with conditional tilt shift $\epsilon_R = c_0 R^{-(2+\theta)}$ on a single cell (or uniformly across $R^2$ cells), the unconditional Wall A TV distance at a deterministic site is $\le 2 c_0 R^{-(2+\theta)}$, whereas the selected-minimum bias is $c_0(1 - e^{-2} + O(R^{-2})) R^{-\theta}$, separating the two by a full factor of $R^2$. Completely rigorous.
* **Part (2) (Bare-Unit-Core $J^{-\alpha/2}$ Truncation Barrier, $77/459$, lines 83–113) — `GAP-FOUND` as an Unconditional 2+1D Theorem:**
  - The optimization arithmetic $\min_J \max(J^{-\alpha/2}, (R/J)^{-\beta}) = R^{-\frac{\alpha\beta}{2\beta+\alpha}}$ with $\frac{\alpha\beta}{2\beta+\alpha} = \frac{(7/18)(11/9)}{22/9 + 7/18} = \frac{77/162}{51/18} = \frac{77}{459} \approx 0.1678$ is **exact**, and the proof is rigorous in 1+1D $\mathrm{BES}^3$ (where $m_J = \inf_{1 \le |x| \le J} S(x)$ has exact near-return probability $\asymp J^{-1/2} = J^{-\alpha}$).
  - **Gap in 2+1D:** In 2+1D, Track 170 assumes (without proof!) both (i) a **lower bound** on the Palm near-return probability $\mathbb{P}_\Pi(\inf_{1 \le |x| \le J} S(x) \le 1) \ge c J^{-\alpha}$ and (ii) a **lower bound** $\Theta(2^{-k\beta})$ on the calibration shift induced on the bare unit core. Neither lower bound is proved unconditionally in 2+1D.
  - **Exact Fix:** Downgrade Part (2) in 2+1D from an unconditional theorem to a **conditional/heuristic structural diagnostic** (valid rigorously in 1+1D $\mathrm{BES}^3$, and conditionally in 2+1D under the two stated lower bounds).

### 3.2 Theorem 2 (`SELECTED-WELL-REDUCTION`, Lines 125–230) — Fatal Boundary-Minimizer Bug on Fixed-Ball Scope `(2.1)` (`GAP-FOUND`, Repairable)
* **Stage 1 (`(2.7)`, buffered whole-well cylinder error, lines 140–158) — `PASS`:** Clean application of Track 159 §4.3 confinement (`(18a)`). *(Tiny precision note: the confined time-space cylinder is $[-t_{\mathrm{cut}}, h + t_{\mathrm{cut}}] \times B_i^+$.)*
* **Stages 2–3 (lines 159–230) — Fatal Boundary-Minimizer Bug on Literal Fixed-Ball Scope `(2.1)`:**
  - Track 170 defines $M_i := \inf_{z \in B_i}(H_0(z) + G_s(z))$ on $N$ disjoint deterministic balls $B_1, \dots, B_N$ of radius $c_0 s^\xi$ (Eq. `(2.1)`, line 127).
  - Line 162 then asserts: *"(restricting $z \in B_i$ is encoded directly in the exterior price $p_i = +\infty$ outside $B_i^+$!)"*
  - **Two Fatal Flaws:**
    1. $B_i^+ = B(c_i, \frac{3}{2} c_0 s^\xi)$ is **strictly larger** than $B_i = B(c_i, c_0 s^\xi)$, so setting $p_i = +\infty$ outside $B_i^+$ does **not** restrict $z$ to $B_i$!
    2. Far worse: even if one sets $p_i = +\infty$ outside $B_i$ itself, for a fixed ball $B_i$ of radius $c_0 s^\xi$ on the scale of the wandering length $s^\xi$, the constrained minimizer $\widetilde{Z}_i = \arg\min_{z \in B_i}(H_0(z) + G_s(z))$ lands **literally on the boundary $\partial B_i$ with $\Theta(1)$ probability**! On the $\Theta(1)$-probability event $\{\widetilde{Z}_i \in \partial B_i\}$:
       - The local neighborhood $B(\widetilde{Z}_i, M_0 h^\xi) \cap B_i$ is truncated to a **half-ball**, breaking $O(2)$ symmetry and altering the local profile $V_i^{\mathrm{loc}}$!
       - The inward transition kernel is **no longer** Track 159 Eq. `(20)` (which requires an unconstrained interior minimizer);
       - The local scaling limit is **not** the unconstrained Palm law $\Pi$, invalidating Stage 3(a) Eq. `(2.9)` and Stage 3(c)'s universal $\Pi$-scalars!
* **Exact Scope Repair:** Note that the core machinery of Stages 2–3 is genuinely solid! Specifically:
  - Stage 2's unit-modulus Jensen contraction `(2.8)` (disintegrating without ever dividing by the winning probability) is airtight;
  - Stage 3's stretched-exponential envelope tails (cleverly bootstrapped from Track 159 `(16)`'s fixed-$P$ bound $C L^{-40}$ by setting $t = (\log L)^C \implies C e^{-40 t^{1/C}}$!) and non-stationary $K_{\mathrm{exact}}$ contraction `(2.11)` are valid **provided every well minimizer is strictly interior**.
  - **Fix:** Restrict `(2.1)` to **strictly interior unconstrained winners** — either (a) $N$ distinct terminal sites $y_1, \dots, y_N$ separated by $\gg s^\xi$ whose unconstrained global winners $Z_i = \arg\min_{z \in \mathbb{R}^2}(H_0(z) + D_{0,s}(z, y_i))$ lie strictly inside $B_i^\circ$ at distance $\gg M_0 h^\xi$ from $\partial B_i$ with stretched-exponential reliability, or (b) strictly interior competing local wells in a global minimum (the exact regime of Track 121's 2-well problem!).

### 3.3 Theorem 3 (`LEADING-MODE-CUMULANT`, Lines 232–324) — `PASS-WITH-MINOR-FIXES`
* Genuinely strong, airtight proof of `(R0)`–`(R4)` without any $Q = U^2$ assumption! The initial-condition drop of $V^2, V^3, V^4$ and exact Rank-$r_\beta$ linearity in $P_\beta V$ all check out cleanly.
* **Two Minor Fixes Required:**
  1. **Upgrade Banach embedding in `PALM-MULT-SPEC` from $L^4(\pi)$ to $L^8(\pi)$:** At cumulant order $m = 4$ (lines 286–305), controlling 4-fold products such as $[B_n]_1^3 [D_n]_1$ and $[\eta]_1^4$ in $L^2(\pi)$ by generalized Hölder requires 4 factors in $L^8(\pi)$, NOT $L^4(\pi)$! Upgrade $\mathcal{Y}_j \hookrightarrow L^4(\pi)$ to $\mathcal{Y}_j \hookrightarrow L^8(\pi)$ (automatic under stretched-exponential tails).
  2. **Explicit commutation in `(PM-1)`:** State explicitly that $P_\beta$ is a semisimple spectral projection commuting with $K_{\mathrm{Palm}}$, i.e., $P_\beta K_{\mathrm{rem}} = K_{\mathrm{rem}} P_\beta = 0$ (used implicitly when decoupling leading and remainder iterations).

### 3.4 Theorem 4 (`PURE-SWITCH-IBP-KILL`, Unconditional, Lines 326–395) — `PASS-WITH-MINOR-FIXES` (Survived Full Hostile Attack!)
* **Independent Verification (Arbitrary Non-Gaussian, Dependent $(X_i, W_i)$):**
  We attempted to break Theorem 4 with arbitrary non-Gaussian, strongly dependent $(X_i, W_i)$ (e.g., $W_i = X_i^3 + \xi_i$, skewed/heavy-tailed mixtures, non-zero $\kappa_3(X, X, W)$ and $\kappa_4(X, X, X, W)$). **It survived completely!**
  - Let $M_i := M_i^{(0)} + X_i + \varepsilon W_i$ ($i = 1, 2$), where $(M_1^{(0)}, X_1, W_1) \perp (M_2^{(0)}, X_2, W_2)$ conditionally on $\mathcal{F}_{\mathrm{ext}}(r)$ (with $M_i^{(0)}$ having smooth survival function $S_i(t) = \mathbb{P}(M_i^{(0)} > t)$ and density $p_i(t) = -S_i'(t)$).
  - Define the total switching functional $T(\varepsilon) := \mathbb{E}[\min(M_1, M_2)] - \mathbb{E}[\min(M_1^{(0)} + X_1, M_2^{(0)} + X_2)]$ and the no-switch linear prediction $N(\varepsilon) := \varepsilon\,\mathbb{E}[W_1 \mathbf{1}_{\{M_1^{(0)}+X_1 < M_2^{(0)}+X_2\}} + W_2 \mathbf{1}_{\{M_2^{(0)}+X_2 < M_1^{(0)}+X_1\}}]$, so the pure-switching defect is $\Delta_{\mathrm{sw}} = N(\varepsilon) - T(\varepsilon)$ (exact sign!).
  - Let $\Phi_i(\zeta) := \mathbb{E}[e^{i\zeta(M_i^{(0)} + X_i)}]$ and $\Phi_i^{(D)}(\zeta) := \mathbb{E}[e^{i\zeta(M_i^{(0)} + X_i + \varepsilon W_i)}] = e^{\Psi_i(\zeta, \varepsilon)} \Phi_i(\zeta)$, where the conditional cumulant generating difference splits by degree in $\varepsilon W_i$:
    $$\Psi_i(\zeta, \varepsilon) = \underbrace{\varepsilon \sum_{m=1}^\infty \frac{(i\zeta)^m}{(m-1)!}\,\kappa_m(X_i^{\otimes(m-1)}, W_i)}_{=: \Psi_i^{(1)}(\zeta, \varepsilon)} \;+\; \underbrace{\sum_{a \ge 0,\, b \ge 2} \frac{(i\zeta)^{a+b}}{a!\,b!}\,\varepsilon^b\,\kappa_{a+b}(X_i^{\otimes a}, W_i^{\otimes b})}_{=: \Psi_i^{(\ge 2)}(\zeta, \varepsilon)}.$$
  - Differentiating $\Phi_1^{(D)}(\zeta) = e^{\Psi_1(\zeta, \varepsilon)}\Phi_1(\zeta)$ at $\varepsilon = 0$ gives **EXACTLY** (for arbitrary non-Gaussian, dependent $(X_1, W_1)$!):
    $$i\zeta\,\mathbb{E}\big[W_1 e^{i\zeta(M_1^{(0)} + X_1)}\big] = \left.\partial_\varepsilon \Phi_1^{(D)}(\zeta)\right|_{\varepsilon=0} = \frac{\Psi_1^{(1)}(\zeta, \varepsilon)}{\varepsilon}\,\Phi_1(\zeta)!!$$
  - By Fourier inversion on the survival functions $S_i(t) = \mathbb{P}(M_i^{(0)} + X_i > t)$ and $S_i^{(D)}(t) = \mathbb{P}(M_i > t) = e^{\Psi_i(-\partial_t, \varepsilon)} S_i(t)$,
    $$N(\varepsilon) = \int_{-\infty}^\infty \Big[\big(\Psi_1^{(1)}(-\partial_t, \varepsilon) S_1(t)\big) S_2(t) + S_1(t)\big(\Psi_2^{(1)}(-\partial_t, \varepsilon) S_2(t)\big)\Big]\,dt,$$
    whereas
    $$T(\varepsilon) = \int_{-\infty}^\infty \big(S_1^{(D)}(t) S_2^{(D)}(t) - S_1(t) S_2(t)\big)\,dt.$$
  - Expanding $S_1^{(D)} S_2^{(D)} - S_1 S_2 = \big(e^{\Psi_1} S_1\big)\big(e^{\Psi_2} S_2\big) - S_1 S_2$: the linear terms $(\Psi_1^{(1)} S_1) S_2 + S_1 (\Psi_2^{(1)} S_2)$ **CANCEL $N(\varepsilon)$ IDENTICALLY TO ALL ORDERS $m \ge 1$!**
  - Every surviving term in $\mathbb{E}[\Delta_{\mathrm{sw}}]$ comes either from $\Psi_i^{(\ge 2)}$ (already containing $\ge 2$ factors of $W_i$) or from nonlinear products of $\Psi_i^{(1)}$ such as $(\Psi_1^{(1)})^2 S_1 \cdot S_2$ or $(\Psi_1^{(1)} S_1)(\Psi_2^{(1)} S_2)$ (which also carry $\ge 2$ factors of $W$, hence $\le m - 2$ factors of $X$!). Even the $m = 4$ cross-product $(\mathrm{Cov}(X_1, W_1))^2$ fluctuates at scale $O(\lambda_r^{\alpha - \beta}) \ll O(\lambda_r^{2\alpha - \beta})$ (since $\alpha > 0$), so every surviving term beats the log-divergent $r^{-1}$ shell threshold!
* **Two Required Fixes:**
  1. **DELETE the invalid second proof `(4.8)` (lines 360–364)!** Lines 360–364 silently introduce an auxiliary independent $M_i^{\mathrm{ext}}$ with smooth density $\rho_{\mathrm{ext}}$; when conditioning on $\mathcal{F}_{\mathrm{ext}}(r)$, the exterior scores are deterministic constants, so no independent smooth $\rho_{\mathrm{ext}}$ exists! The first (Fourier/CF) proof needs none of `(4.8)`.
  2. **Rigorous finite truncation instead of formal exponential series:** Replace the formal infinite series $e^{\Psi_i(-\partial_t)}$ with a 4th-order Taylor expansion in $\zeta$ / $\varepsilon$ in Fourier space (requiring $W^{5,1}$ regularity of the conditional densities $p_i$, supplied by Track 159 `Thm 2.1` / `Prop 6.1`), and state explicitly that `(4.7)` imports Track 121 `(2.7)`'s 2-well shell weight $(r/s^\xi)^\beta r^{-(m-1)\alpha}$ together with the interior-well scope of repaired Theorem 2.

### 3.5 Theorem 5 (`RANK2-LOG-KILL`, Lines 397–444) — `PASS-WITH-MINOR-FIXES`
* The rank-2 linear elimination of the log-divergent $m \in \{2, 3, 4\}$ shell terms is algebraically valid once three clarifications are added:
  1. Clarify that $D_{\mathrm{adj}}$ acts linearly on the **subtracted expectations** $b_{\mathrm{no\text{-}slab}} - \sum_{m=2}^4 (\cdots)$ (NOT as a signed combination of slabs inside a nonlinear infimum);
  2. Explicitly state the calibration non-degeneracy hypothesis $c_S(\mathcal{P}_a P_* - P_*) \neq 0$ (`CAL`);
  3. Inherit the strictly-interior-winner scope of repaired Theorem 2.

---

## §4. Detailed Forensic Audit of Track 171 (`Neon`, `PARABOLIC-AMPLITUDE-LOCK`, §8.4, & `(REC-RANK-1)`)

### 4.1 Lemma 0.1 (`POINTWISE-SHEAR-SUBSPACE`, Lines 36–71) — `SPLIT` (Part (2): `GAP-FOUND`)
* **Part (1) (`(0.5)`–`(0.6)`, lines 39–54) — `PASS`:**
  - Under the simultaneous parabolic shear $\Gamma_{\bar{v}}(H, G) := (H + \bar{v}\cdot x,\, G - \bar{v}\cdot x)$ (which leaves the sum $S_0 = (H + G)/\sqrt{2}$ pointwise invariant and shifts $D_0 = (H - G)/\sqrt{2}$ by $\sqrt{2}\,\bar{v}\cdot x$), the two-sided *Braids* shear on $[-t, 0]$ and $[0, t]$ shifts the action of both half-slabs by $-\frac{1}{2}|\bar{v}|^2$ (same sign on both sides because time reversal reverses the velocity sign!), so the deterministic constant cancels identically in the anchored local view $\psi_{\mathrm{in}}$. Exact!
* **Part (2) (line 55) — `GAP-FOUND`!**
  - Track 171 defines the Hilbert subspace $\mathcal{H}_{\mathrm{even}, \Gamma\text{-inv}} := \{F \in L_0^2(\Pi)_{\mathrm{even}} : F \circ \Gamma_{\bar{v}} = F\text{ pointwise } \forall \bar{v} \in \mathbb{R}^2\}$ and claims it is a proper closed subspace of $L_0^2(\Pi)_{\mathrm{even}}$ that excludes $|\bar{V}_r|^2$ (the squared $D$-tilt observable).
  - **Refutation:** Under the rooted zero-slope Palm law $\Pi$, the asymptotic slope of $D = (H - G)/\sqrt{2}$ exists and vanishes $\Pi$-almost surely:
    $$v_\infty(H, G) := \lim_{R \to \infty} \frac{1}{|B_R|} \int_{B_R} \nabla D(x)\,dx = 0 \qquad \Pi\text{-a.s.},$$
    while for every $\bar{v} \neq 0$, $(\Gamma_{\bar{v}})_* \Pi$ is concentrated on $\{v_\infty = \sqrt{2}\,\bar{v}\}$, hence $(\Gamma_{\bar{v}})_* \Pi \perp \Pi$!
  - Now take **ANY** $F \in L_0^2(\Pi)_{\mathrm{even}}$ — **including $F = |\bar{V}_r|^2$ itself!** — and define
    $$\widetilde{F}(H, G) := F\big(\Gamma_{-v_\infty(H,G)/\sqrt{2}}(H, G)\big)$$
    (with $0$ when the limit $v_\infty$ fails to exist). Then:
    1. $\widetilde{F} \circ \Gamma_{\bar{v}} \equiv \widetilde{F}$ **identically pointwise for all $\bar{v} \in \mathbb{R}^2$** (since $v_\infty(\Gamma_{\bar{v}}(H,G)) = v_\infty(H,G) + \sqrt{2}\,\bar{v}$);
    2. Because $v_\infty = 0$ $\Pi$-a.s., $\widetilde{F} = F$ **$\Pi$-almost surely**!
  - Consequently, as a subspace of $L_0^2(\Pi)_{\mathrm{even}}$, $\mathcal{H}_{\mathrm{even}, \Gamma\text{-inv}}$ **collapses to ALL of $L_0^2(\Pi)_{\mathrm{even}}$** and does NOT kill $|\bar{V}_r|^2$!
  - **Exact Fix:** Replace the global $L^2(\Pi)$ subspace with **local** (bounded-window $B_{r_1}$-measurable) $O(2)$-even pointwise $\Gamma_{\bar{v}}$-invariant observables $\mathcal{F}_{\mathrm{loc}}(B_{r_1})^{\mathrm{even}, \Gamma}$! On a bounded window $B_{r_1}$, $v_\infty$ is NOT measurable; a bounded-window observable is pointwise $\Gamma_{\bar{v}}$-invariant iff it depends only on $(S_0|_{B_{r_1}},\, D_0|_{B_{r_1}} \bmod \text{linear functions})$. By Part (1), the inward transition $K$ preserves pointwise $\Gamma_{\bar{v}}$-invariance on bounded windows and kills the pure-$D$-tilt Laplacian $\Delta_{v_D}\phi_F(0) \equiv 0$ identically!

### 4.2 Theorem 1.1 (`PARABOLIC-AMPLITUDE-LOCK`) & Corollary 1.1 (Lines 73–104) — `PASS` (Major Round 15 Breakthrough!)
* We audited **every single scaling factor** ($b, a, \sqrt{b}, \varepsilon, r, T, p_*'(1), b_\lambda, \Pi_z$) directly against `palm.tex` §§4–6 (`Prop. 6.1`, `Thm C`) and `pairs.tex` §3 (`(mix)`):
  1. Suppose $\widehat{\mu}_E = \widehat{\mu}_D$ for $E, D \in \mathcal{R}$ (both normalized by `pairs.tex` `(mix)` to $q_E(1) = q_D(1) = 1$, $w_E(1) = w_D(1) = 1$, and unit kinetic term $|x|^2/(2t)$). Then there exists $b > 0$ such that $H_E(x) \stackrel{d}{=} b\,H_D(x / \sqrt{b})$.
  2. Define the rescaled metric $\widetilde{D}_{s, t}(x, y) := b\,D_{s, t}(x / \sqrt{b},\, y / \sqrt{b})$. Check its kinetic term: $b \cdot \frac{|y/\sqrt{b} - x/\sqrt{b}|^2}{2(t-s)} = \frac{|y - x|^2}{2(t-s)}$ — **unit kinetic curvature preserved!** And its stationary zero-slope profile is $H_{\widetilde{D}}(x) = b\,H_D(x/\sqrt{b}) \stackrel{d}{=} H_E(x)$!
  3. **Zero circularity on normalized zooms:** For every $\varepsilon > 0$, what is the normalized zoom $\widetilde{D}^{[\varepsilon]}$ (in units $t = \varepsilon$, $q_{\widetilde{D}}(\varepsilon) = b\,q_D(\varepsilon)$, $w_{\widetilde{D}}(\varepsilon) = \sqrt{\varepsilon\, q_{\widetilde{D}}(\varepsilon)} = \sqrt{b}\,w_D(\varepsilon)$)?
     $$\widetilde{D}^{[\varepsilon]}_{s, t}(x, y) = \frac{1}{b\,q_D(\varepsilon)}\,\widetilde{D}_{\varepsilon s, \varepsilon t}\big(\sqrt{b}\,w_D(\varepsilon) x,\, \sqrt{b}\,w_D(\varepsilon) y\big) = \frac{1}{q_D(\varepsilon)}\,D_{\varepsilon s, \varepsilon t}\big(w_D(\varepsilon) x,\, w_D(\varepsilon) y\big) \equiv D^{[\varepsilon]}_{s, t}(x, y)!!$$
     Thus **every normalized zoom $\widetilde{D}^{[\varepsilon]} \equiv D^{[\varepsilon]}$ ALREADY lies in the compact family $\mathcal{R}$** (with NO unnormalized scale distortion!).
  4. Apply `palm.tex` Prop. 6.1 to $E$ and $\widetilde{D}$: every step of `palm.tex` §§4–6 invokes the uniform bounds of $\mathcal{R}$ strictly on normalized zooms $E^{[\varepsilon]}, \widetilde{D}^{[\varepsilon]} \in \mathcal{R}$ (with the only scale factor $b$ entering the macroscopic comparison time $T$, fixed relative to $\varepsilon \downarrow 0$). Since $H_E \stackrel{d}{=} H_{\widetilde{D}}$, `palm.tex` Prop. 6.1 forces equality of the macroscopic point-to-point cost differences:
     $$E_{0, 1}(0, \cdot) - E_{0, 1}(0, 0) \stackrel{d}{=} \widetilde{D}_{0, 1}(0, \cdot) - \widetilde{D}_{0, 1}(0, 0) = b\big(D_{0, 1}(0, \cdot/\sqrt{b}) - D_{0, 1}(0, 0)\big),$$
     and passing via the `palm.tex` Theorem C additive-constant recovery (using centered increments / unit variance) locks the standard deviations:
     $$1 = q_E(1) = q_{\widetilde{D}}(1) = b\,q_D(1) = b \implies b = 1 \implies E = D!!$$
  5. **Consequence (`Cor 1.1`):** Permanently kills Track 147 Step 6 (final sheet identification from $\widehat{\mu}_E = \widehat{\mu}_D$) AND drops the recurrence hypothesis from Track 159 Theorem 9.3! **100% AIRTIGHT.**

### 4.3 Theorem 2.1 (`UNCONDITIONAL-SIGN-TEST`, Lines 107–144) — Two Real Catches (`PASS-WITH-MINOR-FIXES`)
1. **Catch 1 (Factor-of-2 Arithmetic Slip in `(2.3)`, line 132):**
   - From Track 159 §6.3, $\mathrm{tr}\,Q_s = -2\partial_s b_s$. With $b_s = s^{\kappa_0} f_1(0, a_\theta)$, $\partial_s b_s = \kappa_0 s^{\kappa_0 - 1} f_1(0, a_\theta)$, so $\mathrm{tr}\,Q_s = -2\kappa_0 s^{\kappa_0 - 1} f_1(0, a_\theta)$.
   - Therefore $\frac{1}{4}\mathrm{tr}\,Q_s = \mathbf{-\frac{1}{2}}\kappa_0 f_1(0, a_\theta) s^{-(1-\kappa_0)}$, NOT $-\frac{1}{4}\kappa_0 f_1(0, a_\theta) s^{-(1-\kappa_0)}$! (Sign is unaffected.)
2. **Catch 2 (Quantifier Reversal in Part (3), line 135):**
   - Part (3) chooses $\delta \ll c_0(\theta_1)/(1 + \|F_1\|_\infty)$ (depending on $\theta_1$!) and THEN *"shrinks $\theta_1$"* — which breaks Eq. `(2.2)` because $c_0(\theta_1) \to 0$ as $\theta_1 \to 0$!
   - **Exact Fix:** Use the non-vanishing derivative $\partial_\theta g_\theta^{P_*}(I_0, F_0)|_{\theta = 0} \neq 0$ (Part (1)) together with the Wall A uniform Lipschitz bound $|g_\theta^{P_*}(I_0, F_1)| \le C_1 |\theta|$ (Part (2)). Then for $\delta < \frac{1}{2}|\partial_\theta g_\theta^{P_*}(I_0, F_0)|_0| / C_1$ (fixed **independently of $\theta_1$**!), shrinking $\theta_1$ and then $\varepsilon_0 \ll \theta_1$ preserves `(2.2)` uniformly.

### 4.4 Lemma 2.1 (`PASS`), Theorem 2.2 (`PASS-WITH-MINOR-FIXES`), Proposition 2.3 (`PASS`), & Theorem 3.1 (`PASS`)
* **Lemma 2.1 (`NESTED-ALIGNMENT`, lines 146–155):** 3-line Hilbert-space proof — if $\|P_n v_n\| \ge c$ and $v_n$ aligns with a fixed unit vector up to $O(\rho^n)$, then nested singular vectors converge with zero compactness needed. **100% airtight.**
* **Theorem 2.2 (`MIXED-PAIRING-LOWER-BOUND`, lines 157–181):**
  - Inherit the local-domain fix of Lemma 0.1(2) ($\mathcal{F}_{\mathrm{loc}}(B_{r_1})^{\mathrm{even}, \Gamma}$);
  - **Quantifier-order fix:** Choose $M_1$ FIRST, retaining the omitted $M_1^{\beta_0}$ scaling factor from $(\lambda_n/M_1)^{-\beta_0}$ (so the inner pairing lower bound $M_1^{\beta_0} c_{\mathrm{in}}(\theta_*)$ is $M_1$-independent), THEN choose $L = L(M_1, \theta_*)$ large enough to kill the outer error, THEN send $n \to \infty$;
  - Write $\widetilde{F}_0$ consistently in line 160.
* **Proposition 2.3 (lines 183–204) & Theorem 3.1 (`HENNION-H1-BYPASS`, lines 206–232):** All 5 closed items `(C1)`–`(C5)`, the Track 150 Catch 2B-4 algebraic slip, and the clean bypass of Track 159 §8.2 / Track 99 §4 / Track 87 are all verified exact. **PASS.**

### 4.5 Lemmas 4.1–4.2 (`PASS`), Proposition 4.2 (`PASS`), & Theorem 4.1 (`NON-CIRCULAR-TWO-MATCH`, `PASS-WITH-MINOR-FIXES`)
* **Lemmas 4.1–4.2 & Proposition 4.2 (lines 234–310):** Exact cocycle `(4.1)`–`(4.3)`, exact algebraic identity $q_D(u)(w_D(u)/q_D(u))^2 = q_D(u) \cdot \frac{u q_D(u)}{q_D(u)^2} \equiv u$ `(4.4)`, and scalar-vs-fixed-point separation all verified. **PASS.**
* **Theorem 4.1 Part (2) (line 284) — Identical Quantifier Reversal (`PASS-WITH-MINOR-FIXES`):**
  - Part (1) (`(4.7)`) is exact.
  - In Part (2) (line 284), Track 171 forms $F_{\mathrm{test}} = F_{0, R, M} + \delta F_1$, picks $\delta$ small relative to $\theta_1$, and THEN shrinks $\theta_1$ — which fails!
  - **1-Line Counterexample to Line 284's Argument:** Set $\alpha(b) = (b - 1) J_D(1)$, $\beta(b) \equiv 1$, $u_\infty(b) \equiv 1$, with $g_{1,b}(I_0, F_{0,R,M}) = (b - 1)^2$ (vanishing first derivative at $b = 1$) and $g_{1,b}(I_0, F_1) = b - 1$. For any fixed $\delta > 0$, shrinking $\theta_1$ makes $|\delta(b-1)| \gg (b-1)^2$ on $|b - 1| \le \theta_1$, destroying `(4.7)`!
  - **Exact Fix:** Either (a) require $|k_{1,1}(I_0, F_{0, R, M})| > 0$ directly in `(REC-RANK-1)` (making $\delta = 0$ work with no $F_1$ perturbation), OR (b) prove $\partial_b g_{1,b}(I_0', F_{0,R,M})|_{b=1} > 0$ together with a uniform $b$-Lipschitz bound $|g_{1,b}(I_0', F_1)| \le C_1 |b - 1|$ so $\delta$ is fixed BEFORE shrinking $\theta_1$ and then $\epsilon_1 \ll \theta_1$.

---

## §5. Detailed Forensic Audit of Track 172 (`Neon`, Four-Observable Diagnostic Lab)

We read every C++ source file (`00_calib_final.cpp`, `01_exp1_infrared.cpp`, `02_exp2_coupling.cpp`, `03_exp34_virial_crosslaw.cpp`, `03b_white_noise_check.cpp`) and all output logs (`exp1_out.txt`, `exp1b_out.txt`, `exp2_out.txt`, `exp2b_out.txt`, `exp34_out.txt`).

### 5.1 §1 Calibration (`PASS`) & §2 Exp 1 — Wall A Infrared (`PASS-WITH-MINOR-FIXES`)
* **What Checks Out:**
  - `00_calib_final.cpp` calibrates $c_{\mathrm{curv}}$ cleanly (`1D(Z2) Exp(1)` = $1.000 \pm 0.008$ vs. exact $1$).
  - `01_exp1_infrared.cpp`'s U-statistic estimator (`spec_r` and `sig0` at $k = 0$, lines 246–291) is **mathematically 100% unbiased** for $\mathrm{Var}(\phi_W * P_t F)$!
  - The analytic lattice shear-breaking derivation in §2.4 (lines 163–166) is **100% exact**: on `1D(Z2) Exp(1)` with physical step $2$ between indices $i$ and $i+1$, macroscopic physical tilt $u$ satisfies $2u = \frac{1}{\frac12-\epsilon} - \frac{1}{\frac12+\epsilon} = 8\epsilon + O(\epsilon^3) \implies \epsilon = u/4 + O(u^3)$, giving exact variance
    $$\mathrm{Var}_{\mu^u}(\Delta_2 H) = 2\Big((\tfrac12+\epsilon)^{-2} + (\tfrac12-\epsilon)^{-2}\Big) = 16 + 192\epsilon^2 + O(\epsilon^4) = 16 + 12 u^2 + O(u^4).$$
* **Three Minor Catches:**
  1. **`W_pilot` vs. `W_actual` mismatch in 2+1D (`01_exp1_infrared.cpp` L401–473):** In 2+1D, `W_pilot[ti]` is estimated on a smaller torus `Lp = 64` with just `n_p = 4` evolutions from ONE initial profile and baked into `exp(-W_pilot^2 |k|^2)`, yet results are plotted and fitted against `W_actual` (measured on `L = 128`). At $t = 64$, `W_pilot` is up to **15% too small** (`2D Ber+U`: `10.30` vs `11.83`; `2D Exp(1)`: `13.42` vs `15.37`), making the Gaussian filter too wide in $k$-space and artificially inflating $W^{2\beta}\mathcal{I}$ by $(1.15)^{2\Delta} \approx 1.5\times$ at $t = 64$ (explaining the spurious uptick in `2D Gamma(2,1) F_curv2` from `0.0170` at $t=32$ to `0.0295` at $t=64$!).
  2. **Sign-clipping in `fit_slope` (line 59):** `if (I[i] <= 0.0) continue;` silently drops negative unbiased fluctuations at large $t$, biasing $\Delta_{\mathrm{eff}}$ downward and causing leave-one-out jackknife subsets to fit different point counts (explaining erratic SEs like `2.804(2.236)` and `1.992(1.681)`).
  3. **Precision note on `F_ratio, even` (line 166):** Scaling out $\sqrt{S_r}$ cancels the multiplicative variance factor $1 + \frac{3}{4}u^2$ identically, as stated, though the asymmetric rates $\lambda_1 \neq \lambda_2$ still shift the **kurtosis** of $\Delta_2 H$ from $4.5$ to $6 - 6\frac{v_1 v_2}{(v_1+v_2)^2} = 4.5 + 24\epsilon^2 + O(\epsilon^4) = 4.5 + \frac{3}{2}u^2 + O(u^4)$, leaving a tiny ($>50\times$-suppressed) $O(u^2)$ shape residual.

### 5.2 §3 Exp 2 — Wall B Coupling & SVD (`02_exp2_coupling.cpp`) — Three Real Bugs (`GAP-FOUND`)
1. **Literal Code Bug (`02_exp2_coupling.cpp` line 661):**
   ```cpp
   const double xi2d = 11.0 / 18.0;
   ```
   **$11/18 = 0.61111$ is $\gamma = 1 - \alpha$, NOT $\xi = 18/29 = 0.62069$!**
   - Impact on `b_ratio = (t_out/t_in)^xi2d` and `thresh = b_ratio^(-2*beta2d)`:
     - At $t = 12 \to 4$: buggy `b = 1.9569, thresh = 0.1938` vs. true `b = 1.9776, thresh = 0.1888` (+2.6% error);
     - At $t = 19 \to 6$: buggy `b = 2.0227, thresh = 0.1787` vs. true `b = 2.0451, thresh = 0.1740` (+2.7% error).
   - While `sigma_1 * sigma_2 = 0.098–0.125` remains well below `0.1740`, this is a literal exponent typo in the production code.
2. **Cauchy Interlacing / 4D Linear Subspace Lower-Bound Bias (`02_exp2_coupling.cpp` L448–463, L884–902):**
   - Track 172 headlines its CCA numbers as *"Direct Measurement of True $\sigma_1(K), \sigma_2(K)$"* (lines 203–204).
   - In fact, the code projects $K$ onto a **4-dimensional linear basis of radial averages of $S$** (4 radial shells!). By Cauchy interlacing, $\sigma_k(P_4 K P_4) \le \sigma_k(K)$ is only a **lower bound** on the true operator singular values!
   - **Smoking-Gun Proof Inside Track 172's Own Output (`exp2b_out.txt`):** For 1+1D `Unif[0,1]`, Track 172 measures $\sigma_1 = 0.459, \sigma_2 = 0.127, \sigma_1\sigma_2 = 0.058$ — **less than half** of Track 169's exact 1+1D $\mathrm{BES}^3$ continuum operator values $\sigma_1 = 0.500, \sigma_2 = 0.250, \sigma_1\sigma_2 = 0.125$! Why? Because the second $O(2)$-invariant eigenmode in 1+1D $\mathrm{BES}^3$ is **quadratic/quartic** ($L_2^{(1/2)}(u^2/2)$ and $-\frac{3}{10}(u_+^4+u_-^4) + u_+^2 u_-^2$), which is nearly orthogonal to a 4D linear radial-average basis of $S$! Thus 2+1D $\sigma_1\sigma_2 = 0.098\text{–}0.125$ is only a lower bound on the linear radial sector (combined with modest in-sample upward CCA bias on $N_{xy} = 100\text{–}160$).
3. **Severe Finite-Torus Wrapping in 2+1D:** `L = 13` with `t_out = 12` ($L/2 = 6.5$ vs. wandering $w(12) \approx 5.1$) and `L = 17` with `t_out = 19` (**$t_{\mathrm{out}} > L$!**), allowing paths to wrap around the periodic torus.

### 5.3 §4.1 Exp 3A — Circular $A_0$-Corrected Virial Fit (`GAP-FOUND` on Post-Hoc Fit; Raw Table `PASS`)
* **Devastating Circularity Catch (Track 172 lines 20, 236–243):**
  - The C++ code `03_exp34_virial_crosslaw.cpp` computes only raw $\mathcal{V}(s)$ (which is clean and unbiased). The "$A_0$-corrected" columns ($A_0$, $\mathcal{V}_{\mathrm{corr}}$, $\hat{\kappa}_{\mathrm{vir, corr}} = 0.242$) were computed post-hoc by ordinary least squares fitting $A(s) = A_0 + c_A s^{\kappa_{\mathrm{fix}}}$ **WITH $\kappa_{\mathrm{fix}} = 7/29 = 0.2414$ HARD-CODED!**
  - **Independent Exact Reproduction & Sensitivity Test** (exact $A(s), c_{\mathrm{curv}}, \mathbb{E}|Z_{128}|^2$ from `exp34_out.txt`):

| Model | Input $\kappa_{\mathrm{fix}} = 0.2000$ ($A_0 \to \hat{\kappa}_{\mathrm{corr}}$) | Input $\kappa_{\mathrm{fix}} = 7/29 = 0.2414$ ($A_0 \to \hat{\kappa}_{\mathrm{corr}}$) | Input $\kappa_{\mathrm{fix}} = 0.2500$ ($A_0 \to \hat{\kappa}_{\mathrm{corr}}$) |
|---|---:|---:|---:|
| `2D Unif[0,1]` | $+0.064 \to \mathbf{0.1941}$ | $+0.231 \to \mathbf{0.2421}$ *(reported)* | $+0.259 \to \mathbf{0.2526}$ |
| `2D Ber(0.5)+U` | $+0.374 \to \mathbf{0.1921}$ | $+0.650 \to \mathbf{0.2422}$ *(reported)* | $+0.696 \to \mathbf{0.2534}$ |
| `2D Exp(1)` | $-5.553 \to 0.1649$ | $-2.714 \to \mathbf{0.2023}$ *(omitted from headline!)* | $-2.241 \to 0.2103$ |
| `2D Gamma(2,1)` | $-4.191 \to 0.1570$ | $-1.388 \to \mathbf{0.1925}$ *(omitted from headline!)* | $-0.921 \to 0.2000$ |

  - **Diagnosis:** Because $A(128) - A_0 \approx \frac{A(128) - A(8)}{1 - 16^{-\kappa_{\mathrm{fix}}}}$ scales roughly inversely with $\kappa_{\mathrm{fix}}$, **whatever $\kappa_{\mathrm{fix}}$ you assume in fitting $A_0$, `2D Unif[0,1]` and `2D Ber(0.5)+U` simply echo back your assumed $\kappa_{\mathrm{fix}}$ to within $0.005$!** Simultaneously, the exact same $A_0$ subtraction drops `2D Exp(1)` and `2D Gamma(2,1)` down to **`0.2023` and `0.1925`**, yet Track 172's headline (lines 20, 243) selectively cites only the `0.242` bounded-tail numbers!
  - **Exact Fix:** Retract the circular "$A_0$-corrected $\hat{\kappa} = 0.242$" claim completely. Report only the honest raw virial spread at $s = 128$, $\mathcal{V}_{\mathrm{raw}}(128) \in [0.228, 0.327]$ ($\hat{\kappa}_{\mathrm{raw}} \in [0.151, 0.260]$), noting that bounded-tail laws approach from below and heavy-tail laws approach from above with substantial finite-$s$ dispersion.

### 5.4 §4.2–4.3 Exp 3B & §5 Exp 4 (`PASS-WITH-MINOR-FIXES`)
* **Exp 3B (`03_exp34` + `03b_white_noise_check.cpp`):** Exact backward-DP tracing and honest $\nu = 0$ white-noise lattice-floor verification (`1/(2 ln R)`) are well executed. *Minor methodological notes:* (1) `solve_cal_b_2d` calibrates $b(D, E)$ **in-sample** on the exact same 192 samples used to evaluate $P_h(D\mid E)$; (2) at $s = 64$, 2+1D cross-law $P_8(D\mid E)$ still splits strongly by incoming law $D$ ($0.27\text{–}0.30$ for bounded-tail $D$ vs. $0.36\text{–}0.51$ for heavy-tail $D$, reciprocity gap up to $0.148 \approx 1.9\sigma$); (3) in Exp 3B-Gauss at $s = 32, R_f = 18$, `nu = 0.15` sits $3.0\text{–}4.4\sigma$ above $\nu = 0.15$ (with `bdy = 5` hits for `2D Exp(1)`).
* **Exp 4:** Clean mismatch positive control ($B_{0.25}$ vs. $B_{0.45}$) and cross-law stabilization. *Minor notes:* `g(t, c0)` at $t_0$ is forced identically to $0$ by in-sample calibration, and $R_f = 18$ truncates $B_\nu$ at $t = 64$ in the positive control.

---

## §6. Detailed Forensic Meta-Audit of Track 173 (`Neon`, Audit of Track 159 & `response.tex`/`wedge.tex`)

Track 173 is an exceptionally thorough, rock-solid audit (**`PASS`** across all 33 rows and all fixes/notes):
1. **Fix 1 (`Track 159` §7.3 L764, $D = 6$ vs. $6 - 14(1/2-\alpha)$) — CONFIRMED EXACT:** Verified directly against Track 159 L755–765: $r^{1/2}/u = B^{-n(1/2-\alpha)} < 1$ (since $\alpha < 1/2$ for $\kappa < 1/3$), so `(40)` yields $C r^6 = C B^{-6n}$ ($D = 6$), strictly sharper than Track 159's conservative $6 - 14(1/2-\alpha)$.
2. **Fix 2 (`response.tex` L78 vs. L86–93, copy-uniqueness scope) — CONFIRMED EXACT:** Verified directly against `response.tex` L78, L86–93, L102: in L86, the groups $K_j$ are $\mathcal{F}_{-h}$-measurable, so at the boundary time $-t = -h$ itself the thin layer $[-h-u, -h]$ is NOT independent of $K_j$ (whereas at strictly interior times $-r \in (-h, 0)$ it works via $[-r-u, -r] \subset (-h, -r]$, and L88–93 needs only any measurable minimizer + coupling).
3. **Precision Notes 3–5 & Independent Spot-Check of High-Risk Sections — CONFIRMED ZERO MISSED GAPS:**
   - Verified `wedge.tex` (all 33 lines) from scratch: $\pi/3$ wedge, $|z| \le \sqrt{2}\epsilon \le 2\epsilon$, $|Z_t - z| \le R$ in a $\pi/3$ wedge so Girsanov $\exp(v\cdot(Z_t-z)/2 - |v|^2t/4) \le e^{BR}$ is literally exact, $u(z) = 2\mathrm{Im}(w/(1-w^2)) = 1/\sin(\arg w)$ on arc, and time-halving recursion airtight.
   - Verified `response.tex` Thm 1, Cor 2, Lemma 3, Thm 4, Prop 5, Obstruction `(6.4)`, and Thm 6 (incl. exact fourth-difference identity $\mathbb{E}[U_t W_t] = -\Delta^4[V(jr)]/(2q(t)^2)$ and dyadic $B_\nu$ modulus $U 2^{-j\nu/2}$).
   - Verified Track 159 §§2, 3, 4, 6.2–6.3, 7.1–7.4, 8.3, 9.1–9.2 directly against the source: every verdict of Track 173 stands! *(Meta-note: Track 171 `Thm 1.1` now strictly strengthens Track 159 `Thm 9.3` by removing recurrence.)*

---

## §7. Cross-Track Synthesis (Reconciling All Three Round 15 Tensions)

### 7.1 Wall B $S$-$D$ Coupling: Reconciling Track 169 §5.2 vs. Track 171 Lemma 0.1 vs. Track 172 Exp 2
* **The Tension:** Track 169 §5.2 warned that in 2+1D (where $S_0 \not\perp D_0$), the $D$-tilt mode $\mathrm{tr}\,\widetilde{Q}_D$ at scaling dimension $\beta$ could couple into $O(2)$-invariant $S$-observables ($\Delta_{v_D}\phi_F(0) \neq 0$), forcing a Rank-2 leading sector at order $\beta$ and shifting the Wall B contraction threshold from $b^{-2\beta}$ to $b^{-3\beta}$. Conversely, Track 171 Lemma 0.1 claimed pointwise parabolic shear $\Gamma_{\bar{v}}$ kills $D$-tilt completely, while Track 172 Exp 2 measured $\sigma_1\sigma_2 = 0.098\text{–}0.125 < 0.184$.
* **Exact Synthesis:**
  1. **Track 171 Lemma 0.1(1) RESOLVES Track 169 §5.2's `(SD-0)` unconditionally — WITHOUT $S \perp D$ independence!** At $t = 0$, the exact parabolic shear $\Gamma_{\bar{v}}(H_0, G_0) = (H_0 + \bar{v}\cdot x, G_0 - \bar{v}\cdot x)$ maps $\Pi \mapsto \mu_{\mathrm{Palm}}^{(\sqrt{2}\bar{v})}$ while leaving $S_0 = (H_0+G_0)/\sqrt{2}$ **pointwise invariant**. Therefore, for EVERY bounded-window $S_0$-observable $F(S_0|_{B_{r_1}})$ (and more generally every bounded-window local $\Gamma_{\bar{v}}$-invariant observable), $\phi_F(v_D) := \mathbb{E}_{\mu_{\mathrm{Palm}}^{(v_D)}}[F] \equiv \text{const}$ to ALL orders in $v_D$, forcing $\Delta_{v_D}\phi_F(0) \equiv 0$ identically! *(Caveat: $\Gamma_{\bar{v}}$ kills linear $D$-tilt, NOT a hypothetical non-tilt $D$-shape mode; however, Track 145 `(1.2)`'s $O(2)$-even $\beta$-sector contains only $\Theta_S$ and $\mathrm{tr}\,\widetilde{Q}_D$, so killing linear $D$-tilt suffices for `(SD-0)`!)*
  2. **However, Track 171 Lemma 0.1(2)'s Hilbert subspace $\mathcal{H}_{\mathrm{even}, \Gamma\text{-inv}} \subset L_0^2(\Pi)$ is VACUOUS** (because $v_\infty \equiv 0$ $\Pi$-a.s.) and MUST be restricted to **bounded-window local** $O(2)$-even $\Gamma_{\bar{v}}$-invariant observables $\mathcal{F}_{\mathrm{loc}}(B_{r_1})^{\mathrm{even},\Gamma}$.
  3. **Track 172 Exp 2 does NOT yet prove 2+1D $\sigma_1\sigma_2 < b^{-2\beta}$ numerically:** its 4D linear-radial $S$-basis CCA yields only a Cauchy-interlacing *lower bound* (underestimating 1+1D $\sigma_1\sigma_2$ by $>2\times$: $0.058$ vs. exact $0.125$ because it misses quadratic/non-radial $S$-modes), alongside the `xi2d = 11/18` typo and torus wrapping (`L=13, t=12`). To properly test Track 169's Theorem 3.3 $\Lambda^2$ threshold in 2+1D, future numerics must include **quadratic and non-radial $O(2)$-invariant $S$-features** (analogous to $-\frac{3}{10}(u_+^4+u_-^4) + u_+^2 u_-^2$) on an unwrapped torus ($L \ge 4 w(t_{\mathrm{out}})$) with `xi2d = 18.0/29.0`.

### 7.2 Selected-Well Log-Shell Closure: Reconciling Track 170 Theorem 4 vs. Track 171 Input 2 (`Gap G1/G2`)
* **Track 170 Theorem 4 (`PURE-SWITCH-IBP-KILL`, once `(4.8)` is deleted and Fourier truncation formalized) STRUCTURALLY CLOSES Track 171's Gap G2 (Part II: 2-well pure-switching log-shell cancellation) UNCONDITIONALLY** — zero Gaussianity, zero $Q = U^2$, and zero Wall B spectral gap are needed to annihilate all maximal-$X$ cross-cumulants $\kappa_m(X_i^{\otimes(m-1)}, W_i)$ from $\mathbb{E}[\Delta_{\mathrm{sw}}]$!
* **What Remains Open (`Gap G1` + Scope):**
  1. **Gap G1 (`PALM-MULT-SPEC` on weighted Banach spaces with $L^8(\pi)$ embedding)** remains completely open (it IS Wall B!) and is still strictly required by **Track 170 Theorems 2, 3, and 5** (to obtain $P_\beta$-factorization of the no-switch cumulants $m = 2, 3, 4$ and eliminate the $c_1$-polylog shell sum in Part I via `RANK2-LOG-KILL`);
  2. **Scope alignment:** Track 170 Theorem 2 (and hence Theorem 5 and the application of Theorem 4 via Track 121 `(2.7)`) MUST be restricted from fixed-ball minima `(2.1)` to **strictly interior unconstrained winners** so minimizers avoid $\partial B_i$.

### 7.3 Wall A Galilean Ladder: Reconciling Track 163 Lemma 2.4 vs. Track 162 Theorem 3 & Track 164 Theorem 4
* All three independent Round 15 tracks (Tracks 162, 163, 164) agree on the exact Galilean boost sign and scaling commutation $[D, H_i] = -\gamma H_i$ (equivalently $\mathcal{G}_v K_b = K_b \mathcal{G}_{b^{-\gamma}v}$ and $\Phi(h + v\cdot x) = \Phi(\tau_{-v} h)$).
* **Track 162 Theorem 3 completely repairs Track 163's broken Lemma 2.4 sketch** (solving the $a < 1$ $\Omega_a$-domain trap via canonical cutoff extensions $e_g$ and a bounded-local smooth section $T : E \to \mathcal{X}$), while **Track 163 Theorem 3.2** (unconditional 1+1D super-CLT `(TI)` past $W^{-1/2-\varepsilon}$) and our **$L^1$ repair of Track 163 Theorem 2.8 `(2.9)`** supply the exact analytic bridge from shock/mixing inputs to spectral exclusion!

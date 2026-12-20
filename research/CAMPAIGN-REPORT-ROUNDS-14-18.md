# 2D & 3D First-Passage Percolation Campaign Report (Rounds 14–18, Tracks 138–222)

This master report summarizes the complete state of the multi-family research campaign (`gpt-6.3-astra xhigh`, `Claude Opus xhigh`, and `Gemini Neon xhigh`) across **Rounds 14–18**, separating **independently Red-Team-certified theorems** (Rounds 14–17) from **freshly proved Round 18 theorems** (awaiting Wave-2 Red-Team verification) and **permanently retired dead ends**.

---

## 1. Zero-Integrability 2D FPP Universality — COMPLETE & ARCHIVED
- **Deliverable:** [`2d-fpp-zero-integrability-universality-proof.md`](2d-fpp-zero-integrability-universality-proof.md) (Track 161, `Opus-xhigh`, 1,535 lines, 112 equation tags, 48-page clean LaTeX compilation, 39-module Lean 4 formalization blueprint).
- **Status:** Complete standalone proof of four-parameter zero-integrability universality (`Undirected 2D FPP under (U) = Directed NN 2D LPP = \mathcal{P}_{\mathrm{univ}}` in $C_{\mathrm{loc}}(\mathbb{R}^4_\uparrow)$), incorporating all Round 14 Red-Team Track 149 fixes and 12 source repairs.
- **Round 17 Bonus (`Track 193 Thms 1–5, 11–12`, `20/20 PASS` by Opus `Track 209`):** Using Brownian stationary increments (proved without integrability in Track 161) and deriving exact two-time reversal `(R)` without transition formulas or Burke (`Thm 3`), Astra #2 proved the **sharp $W^{-3/2}$ whole-interval TV prediction rate** (beating $\beta_{1D} = 1$ by a full half-power!) and the exact 1+1D spectrum through dimension $3/2$ (multiplicities `1, 1, 1, 2`). *(Direct Brownian-free 1+1D `(TI)` past $\beta_{1D} = 1$ remains open per `Track 198` & `Track 193 §14.1`.)*

---

## 2. 3D FPP Flagship Targets — Honest Bottom Line

| Target | Current Status | Closest Verified Equivalent / Surviving Bottleneck |
|---|---|---|
| **$\kappa_- = \kappa_+$** (Existence of a single fluctuation exponent) | **OPEN** | Reduced to: **(Wall A)** ruling out slow modes in $(0, 11/9]$ (now reduced to binary-interface cancellation or finite-range two-copy ANOVA); **(Wall B)** regression-adjusted matched-$R_{\mathrm{rad}}$ 2-copy contraction past $b_{\mathrm{eff}}^{-\beta}$ (local `(M-Loc)` closed in `218`!); or **(Direct Global)** ruling out a smooth black-noise fixed-point arc $\{P_\kappa\}$ (`Branch II`, `196 Thm 4.3`) / locking microscopic area medians (`192 Thm 25`). |
| **$\kappa_- > 1/5$** (Lower bound strictly above $1/5$) | **OPEN** | Unified onto the single $d_\perp$-dependent curve $\kappa_{\mathrm{crit}}(d_\perp) = \frac{4 - d_\perp}{8 + d_\perp} = (1/3, 1/5, 1/11, 0)$ via 4 exact faces: zero $C_0$-spatial returns of $\Gamma_D^Z$ (`192 Thm 28` + `222 Thm 2.3`), $4$-subharmonicity $\Delta_4 V_D > 0$ (`194 Thm 4.1`), 4-copy difference singularity $\nu_{H_D} \notin L^2(\mathbb{R}^2)$ (`194 Thm 5.1`), and $\limsup \mathbb{P}(|Y-Y'|\le r \mid |e\cdot(Y-Y')|\le r) > 0$ (`194 Thm 2.1`). **Cylindrical Projection Barrier** (`213 Thm 4`) isolates the genuine 2D min-plus cut-plane bottleneck as the sole separating axiom from 3+1D FPP; **Midpoint Shannon Bound** (`214 Thm 3.1`) proves $\kappa_- > 1/5$ forces strict multifractality $D_2^{\mathrm{ann}} < 1 \le \underline{D}_1^{\mathrm{ann}}$. |
| **$\kappa_+ < 1/4$** (Upper bound strictly below $1/4$) | **OPEN** | Equivalent with zero margin to: **(a)** annealed winner correlation dimension $\overline{D}_2^{\mathrm{ann}}(\mu_{H_D}) > 4/5$ (`177 Cor 17.2`, `195 Thm 1`, where *Delta* already knocks out 3/5 adversarial filters and `211 Thm 5` gives the exact dyadic 2-copy Palm telescoping threshold `< 0.57435`); **(b)** double times $B_2(\Gamma_D^Z) \neq \varnothing$ on the single unit axial cost (`192 Cor 19` + `222 Thm 2.3`) $\iff$ fixed-clock independent time-spectrum collision $\pi(D) > 0$ (`192 Cor 11`); **(c)** Gap-$a$ fresh-innovation bound $\liminf_{a\to\infty} a^{1/4}(1 - \rho_*(a)) < 0.438153$ (`212 Thm 2.2`, upgrading `197 Thm 1.2` after `212` & `221` showed raw $a=0$ likely falls below `0.445109`). |

---

## 3. Independently Red-Team-Certified Theorems (Rounds 14–17)

Every Astra monograph across Rounds 14–17 achieved a **100% clean sweep** under hostile independent cross-family refereeing (`Track 173`: 33/33; `Track 174`: 100%; `Track 207`: 63/63; `Track 209 Opus XHigh`: **50/50** — **160+ consecutive results, zero fatal gaps!**):

1. **Full Space-Time Commutation & Compact Spectral Set $\Gamma$ (`Track 192`, `30/30 PASS` by Opus `209`):**
   - Proved $P_U P_V = P_V P_U = P_{U \cap V}$ for **every** pair of overlapping open space-time sets (`Thm 13`, settling `traces.tex` §2 unconditionally without numerical assumptions on $\kappa$).
   - Constructed the exact compact space-time spectral set $\Gamma \subset [0,1]\times\mathbb{R}^2$ (`Thm 16`, 0-dim spatial fibers), proved Hausdorff convergence of microscopic Gaussian white-noise chaos samples to $\Gamma$ (`Thm 23`), established the unified $\Gamma$-dictionary for $\kappa_+ < 1/4$, $\kappa_- > 1/5$, and $\kappa_- = \kappa_+$ (`Thms 18, 20–22, 24–25, 28, 30`; `Cors 2, 11–12, 19`), and proved complete asymptotic independence in bounded-degree layer-graph couplings under any exponent gap (`Thm 26, Cor 27`).
2. **Deterministic Off-Graph Recovery, Single-Winner $L^p$ Derivative Scores, & Whole-Window TV Lipschitz (`Track 193`, `20/20 PASS` by Opus `209`):**
   - Exact deterministic moving-plane off-graph recovery criteria for $\kappa_- > 1/5$, $\kappa_+ < 1/4$, and $\kappa_- = \kappa_+$ (`Thms 6, 8–9`, `Cors 7, 10`, `(65)`), equal to $\mathbb{P}(\Gamma \cap \mathrm{graph}(f+u) \neq \varnothing)$ (`209 §C.1`).
   - Removed ALL price-gap and spatial averaging from Wall A (`Thm 13`), proved alternative-block positive-measure domination $m'(E) \le C m(E) + C u^{P_0}$ (`Lem 16`), represented every Wall A right slow mode injectively as an all-$L^p$ single-winner gradient score $s_\Phi \in \bigcap L^p(\nu)$ obeying $\mathcal{T}_b s_\Phi = b^{-\alpha} s_{K_b \Phi}$ and closed-polygon conservation (`Thms 15, 17, 19`), and proved whole-window sup-norm TV Lipschitz regularity $\|\mathcal{L}(T_1 h_1|_{B_1}) - \mathcal{L}(T_1 h_2|_{B_1})\|_{\mathrm{TV}} \le C_{K,a}\|h_1 - h_2\|_\infty$ in 2+1D (`Thm 20`).
3. **Unconditional Non-Gaussianity of Every Continuum 2+1D Stationary FPP Profile $H_D$ (`Track 205 Thm 2.1 & Cors 2.2–2.3`, `100% PASS` by `210`):**
   - With zero self-similarity, Stein + SoftMax Mehler + $C^2$ variogram (`167 Thm 4.1`) + radial Cesàro ODE (`188 Thm 5.3(3)`) uniquely select $\alpha = 1/2$ in $d_\perp = 1$ and **unconditionally rule out Gaussianity in every $d_\perp \ge 2$** (plus non-stationarity of every $c B_\nu$).
4. **Winner Phase Transition, $C^\infty$ Duration TV, Gaussian fBM Trace, & 1D Projection Bounds (`Tracks 176–177`, `63/63 PASS` by `207`):**
   - $C^\infty$ duration TV smoothness (`176 Thm 15`, `177 Thm 8.1`), Gaussian fBM limit $\mathcal{H} = (1+3\kappa)/2$ (`176 Thms 28–29`), atomicity / singular-continuity / Hölder-density winner phase transition (`177 Thms 2.1, 11–14`), exact deterministic-cut collision $\asymp h/q(h)^2$ (`177 Thm 10.1`), and sharp 1D-projection equivalences (`177 Cor 17.2 (85)`).
5. **Wall A & Wall B Verified Infrastructure (`Tracks 162, 166, 178–180, 184, 186 Part B, 187–189, 194–196, 199–204`):**
   - Permanent elimination of `Half 2A` (`186 Part B`, `PASS` by `208`); unconditional kill of critical $|\lambda| = b^{-1}$ modes (`179 Thm A`); 100% closed Galilean ladder & 5-line boost invariance (`180`); unconditional Dual $L^2$ Bulk Conservation & Bessel vanishing across $\mathrm{Re}\,\Delta < 3/2$ (`200 Thm 3.1`); unconditional $\Gamma_v$-invariant `CAL` under $\Pi$ & Product-Weight Barrier (`202 Thm A.2`, repairing `185 Thm B.1`); complete clearance of `176 Thms 25–27`'s even continuous strip as an infinite-aperture artifact (`201`, `203`); stationary `(LYAP)` & `BANACH-SCHUR-KATO` (`203`, repaired in `210` & `218`); 6-line proof that 2D tilt shocks are codim-1 (`181 Thm 3`, while fractal interfaces are confirmed live at $>23\text{–}49\sigma$ in `206`); 3-copy triple-junction area & Connectedness Propagation (`187 Thms 3.3, 4.1–4.2`).

---

## 4. Brand-New Round 18 Highlights *(pending Wave-2 Red Team)*

- **Wall B Local `(M-Loc)` Closed Unconditionally (`Track 218`):** Full-plane 2-face weighted lift of `Track 193 Thm 20` + unconditional bounded density $\rho_p^{(h)}$ at winner $= 0$ closes local `(M-Loc)`, `(M-Lip-L1)`, and `(SC-1)–(SC-3)` on all of $\Omega_0$, plus local linear positive-power contraction $b_{\mathrm{eff}}^{-c_3/3}$.
- **Analytic Breakthrough Past $2/3$ on Gaussian $B_\alpha$ (`Track 211`) + Live `+6.0 sigma` Confirmation (`Track 221 Exp 1`):** Barycenter-shifted Gaussian LSI + $\rho^2$-hypercontractivity ($8/5$) proves $\underline{D}_2^{\mathrm{ann}}(B_\alpha, 2) > 2/3$ analytically for all $\alpha \in (0, 1/2]$; exact Stein circulant-embedding numerics confirm $D_2^{\mathrm{ann}}(B_{2/5}, 2) = 0.951 \pm 0.025$ ($+6.0\sigma > 4/5$!).
- **Unconditional Single-Scalar 3-Point Sign-Flip Asymmetry & Infinitely Many Positive Odd Moments (`Track 220`):** Upgrades `hills.tex Cor asym` to $L_r(D) = H_D(re) + H_D(-re) - 2 H_D(0) \not\stackrel{\mathrm{law}}{=} -L_r(D)$ and $\mathbb{E}[L_r(D)^{2k+1}] > 0$ for infinitely many $k$.
- **Single-Observable $\Gamma_D^Z$ Upgrade & Quantitative Non-Gaussianity Without Static-CLT (`Track 222`):** Upgrades BOTH `192 Cor 19` and `Thm 28` to the single axial cost $Z = D_{0,1}(0,0)$ alone, proves $q_D(h)^3$ kink enhancement, and gives a 5-line Mehler-free reproof of `205 Thm 2.1(3)`.
- **Sharpest Structural Barriers & Empirical Calibrations (`Tracks 212–217, 219, 221`):** Cylindrical Projection Barrier (`213`), Midpoint Shannon Bound $\underline{D}_1^{\mathrm{ann}} \ge d_\perp/2$ & dual benchmark $D_2(B_{1/3}, 2) < 1$ (`214`), Boost-Dipole Gradient Identity piercing all 3 Wall A barriers + sub-codim-2 Binary-Interface Reduction (`215–216`), Conditional $L^1$-Amplification Obstruction (`217`), Black-Noise Coupling No-Go (`219`), and live 5-prediction confirmations (`221`: 2+1D vs. 3+1D $J_4$/$\Theta_D$ split, $-40\text{–}75\%$ off-diagonal 2-copy ANOVA cancellation, and $\rho_{\mathrm{fresh}}(0)$ caution at $L=128$).

---

## 5. Permanently Retired Dead Ends (Do Not Revisit)
1. Realized-velocity mixtures (`138 Thm 2.1`); unbounded half-line independence (`response.tex Thm 6`); unweighted full-state $a_3$ (`159 Prop 5.1`); naive product weights in `(21)` (`169 Thm 2.1`, now unconditional via `202 Thm A.2`).
2. Unrestricted time-face $L^2(\Pi)$ finite-rank Palm (`176 Thms 25–27`; cleared for bounded windows by `201` & `203`).
3. 2+1D codim-1 spatial competition shock walls `(H_sh)` (`181 Thm 1`, confirmed fractal $\dim_B \approx 1.14\text{–}1.17$ at $>23\text{–}49\sigma$ in `206`, vs. flat $1.00$ tilt shocks).
4. Naive local $L^2$-AC micro-bridge `185 (3.15)` (`202 Thm A.1`), naive $V_{\mathrm{naive}}$ and linear $F_{\mathrm{out}}$ (`203`), unsigned conditional-$L^1$ resampling bounds on `193 Thm 13` (`217 Thm 3`), unregularized 1-sided Fekete $\implies \kappa_- = \kappa_+$ (`204 Thm 2.1`), aligned $L = 1$ white-noise couplings (`219 Thm 2.3`), and $d_\perp$-blind Class I moving-plane/line arguments for $\kappa_- > 1/5$ (`213 Thm 1`).

---

## 6. Sharpest Open Targets for Next Phase
1. **Quick Audit First:** Run a 2-agent Cross-Family Red-Team audit (`Opus XHigh` + `Neon XHigh`) on Round 18's headline breakthroughs (`211`, `218`, `220`, `222`, `213–217, 219, 221`).
2. **$\kappa_+ < 1/4$ (Highest Immediate Leverage):** Crack the standalone Gaussian benchmark $D_2^{\mathrm{ann}}(B_{2/5}, 2) > 4/5$ (upgrading `211 Thm 1`'s $\ell_2$-ball sharp `8/5 = 1.60` to `b_* > 1.74` on the $\ell_\infty$ positivity cone, where numerics sit at `0.951 ± 0.025`!), and attack `211 Thm 5`'s dyadic 2-copy Palm split-collision `< 0.57435` + `222 Thm 2.3`'s single-observable double times $B_2(\Gamma_D^Z)$.
3. **$\kappa_- > 1/5$:** Couple the **genuine 2D min-plus cut-plane bottleneck** (`213 Thm 4`) to $\Delta_4 V_D > 0$ ($\mathcal{S}_{\mathrm{NG}} > 2/3$, `214 Thm 1.1`) or the clean dual Gaussian benchmark $D_2^{\mathrm{ann}}(B_{1/3}, 2) < 1$ (`214 Thm 6.1`).
4. **$\kappa_- = \kappa_+$ (Wall A & Wall B):**
   - **Wall A (Milestone 1 $d = 1$ first, where no $\eta < 1/6$ knife-edge exists!):** Exploit `215–216`'s Boost-Dipole Gradient Identity + Binary-Interface Reduction + `193 (56)` closed-polygon PDE + `216 Thm 2.1`'s finite-range two-copy ANOVA (where `221 Exp 5` sees `-40%` to `-75%` off-diagonal negative cancellation!).
   - **Wall B:** Build a **regression-adjusted matched-$R_{\mathrm{rad}}$ 2-copy coupling** cancelling the leading mode past $b_{\mathrm{eff}}^{-\beta}$ (`218 Thm B.4`) and close the remote-well amplitude sensitivity for $C_{\mathrm{int}}^{\mathrm{mark}} \in \mathcal{Y}_1^{\mathrm{def}}$ (`218 Thm B.3`).

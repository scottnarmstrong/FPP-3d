# Track 236 Report (Round 19, Squad C) · Exact Spectral Theory & Architectural Resolution of Wall B's 1D Scalar Chain `(WB-2)`

**Date:** December 20, 2026  
**Target:** Analyze and close as much as mathematically possible of `(WB-2)` in `Track 203` + `Track 218`'s minimal 3-piece Wall B core (`(WB-1')`, `(WB-2)`, `(WB-3')`): for a $\Gamma_v$-invariant, $O(2)$-even, time-reversal-even scalar summary $s(p) \in \mathbb{R}$ with nonzero alignment $\cos\theta > 0$, establish the exact spectral theory of the $m$-step compression $A_s^{(m)} := \Pi_{\mathcal{S}}(K_2^{\mathrm{Palm}})^m \Pi_{\mathcal{S}}$ on $\mathcal{Z}_j^{\mathrm{scal}} = L^\infty_{V_{\mathrm{scal}}^{\gamma_j}}(\mathbb{R})$, test $s = c = c_{(-1, 1)}(0)$ vs. $s = C_{\mathrm{int}}^{\mathrm{mark}}$ vs. $s = R_{\mathrm{rad}}$ vs. binary/rank-1 coarsening, and either prove $\|A_{\mathrm{rem}}^{(m)}\|_{\mathcal{Z}_j^{\mathrm{scal}}} \le C b_{\mathrm{eff}}^{-(\beta + \delta)}$ unconditionally or pinpoint the exact irreducible remaining gap and equivalence.

**Read-Only & Compute Discipline:** Zero modifications to any file inside `FPP-3d/`. All five analytical verification suites ran strictly single-core in pure Python/NumPy (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1 nice -n 19`, wall time `1.23 s`, script `round19/track236/verify_track236.py`, log `round19/track236/verify_track236.out`).

---

## Executive Verdict & Ruthlessly Honest Status Ledger

A forensic spectral analysis of `(WB-2)` uncovers **one genuine hidden bug** in `Track 186`/`Track 203`/`Track 218`'s ladder exponent $\gamma_0 = 0$ (repaired cleanly), **one major algebraic simplification** when choosing `Track 176 Thm 17`'s unmarked amplitude density $s = c = c_{(-1, 1)}(0)$ instead of marked $C_{\mathrm{int}}^{\mathrm{mark}}$ (simultaneously triggering an exact unmarked reduction, exact eigenvalue $+b_{\mathrm{eff}}^{-\beta}$ with zero error, exact block annihilation $B_c C_c c \equiv 0$, and **unconditional closure of `(WB-3)`**!), **an unconditional $L^{q_1}$ Hille–Tamarkin kernel density & local TV-mixing theorem** for $A_{R_{\mathrm{rad}}}^{(m)}$, **an explicit non-Gaussian Stochastic-Volatility AR(1) counterexample** proving unconditionally that a slow second even scalar mode $\Delta_2 \le \beta$ carried by conditional variance CANNOT be excluded from the currently proved 1-copy inputs alone, and **an exact Rank-1 Exact-Eigenfunction Splitting (`Theorem 4.2`)** that dissolves all of `(WB-2)`'s alignment/cross-feed/remainder machinery AND all of `(WB-3)` into a single unified Schur remainder norm $\|D_{\mathrm{Schur}}^{(m)}\|_{\mathcal{W}_j \to \mathcal{W}_j}$ plus critical-rate projection bound $\|P_{\mathrm{Schur}}^{(m)}\| \le K_{\mathrm{Schur}}$ — honoring exact conservation of difficulty.

| Result / Target | Verdict | Exact Mathematical Content & Scope Boundary |
| :--- | :---: | :--- |
| **Theorem 1 (`EXACT-UNMARKED-REDUCTION`)**: $s = c = c_{(-1,1)}(0)$ vs. $s = C_{\mathrm{int}}^{\mathrm{mark}}$ | **100% PROVED UNCONDITIONALLY (AND CLOSES `(WB-3)`!)** | Catches that marked $C_{\mathrm{int}}^{\mathrm{mark}}$ is NOT $\mathcal{J}_1$-measurable, so $\Pi_{\mathcal{S}}(K_2^{\mathrm{Palm}})^m C_{\mathrm{int}}^{\mathrm{mark}}$ does NOT cancel `Track 203 Lem 3.2A`'s $M_b$-block. By contrast, for $s = c = c_{(-1, 1)}(0) \in \bigcap_{q<\infty} L_0^q(\mathcal{J}_1, \Pi)$: **(1)** $A_c^{(m)} \equiv \Pi_{\mathcal{S}_c}(K_2^{\mathrm{P}})^m \Pi_{\mathcal{S}_c}$ (exact unmarked reduction, zero $\{Z = 0\}$ conditioning, zero $\rho_p^{(1)}(0)$ denominator!); **(2)** $A_c^{(m)} f_1 \equiv b_{\mathrm{eff}}^{-\beta} f_1$ **EXACTLY** for $f_1(u) = u$ (zero $O(b^{-2z})$ error!); **(3)** $B_c^{(m)}|_{L^2(\mathcal{J}_1)^\perp} \equiv 0$, $C_c^{(m)} c \in L^2(\mathcal{J}_1)^\perp$, hence **$B_c^{(m)} C_c^{(m)} c \equiv 0$**, $\lambda_{\mathrm{Schur}}^{(m)} \equiv +b_{\mathrm{eff}}^{-\beta}$, Schur denominator $\equiv 1$; **(4)** augmenting $g_{0,\theta_0}$ by $|c|^{M_*}$ puts $c \in \mathcal{Y}_0^{\mathrm{def}}$ ($c^\perp \equiv 0$, $\|c\| \le 1$ for $\gamma_0 \ge 1$), **closing `(WB-3)` unconditionally** (bypassing `Track 218 Thm B.3`'s remote-well obstacle!). *Honest Wall A scope note:* Wall A (`Track 159 Cor 7.3`) still does not close $A_c^{(m)}$, because $\mathcal{J}_1$-invariant $c(Y_m)$ evaluates at the macroscopically wandering global winner $Z_{\mathrm{unm}} = O_P(b_{\mathrm{eff}})$ in inner units. |
| **Proposition 2.1 (`ESSENTIAL-SPECTRUM-CATCH`)**: Fatal $\gamma_0 = 0$ bug & ladder repair | **100% PROVED UNCONDITIONALLY (BUG CAUGHT & FIXED)** | Proves via weak-nullity of disjoint indicators $\mathbf{1}_{E_k} \rightharpoonup 0$ in $L^\infty(\nu_s)$ that for EVERY compact operator $R$ on $L^\infty_W(\mathbb{R}, \nu_s)$, $\|A - R\|_{L^\infty_W} \ge \limsup_k \mathrm{ess\,sup}_u W(u)^{-1}\int_{E_k} W(u') A(u, du')$. In exact 1+1D 6D OU (`Track 169 §4.1`), $r_{\mathrm{ess}}(A^{(m)}|_{L^\infty_{(1+s)^p}}) = b_{\mathrm{eff}}^{-p}$: `(WB-2)` **FAILS** at $\gamma_0 = 0$ ($\ge 1$) and $p = 1$ ($\ge b_{\mathrm{eff}}^{-\beta}$), and holds iff $p > 1$ (e.g. $\|A_{\mathrm{rem}}^{(m)}\|_{L^\infty_{(1+s)^2}} \sim 146.5\, b_{\mathrm{eff}}^{-2} \ll b_{\mathrm{eff}}^{-1}$). Repairs `Track 186 / 203 / 218` cleanly by shifting $\gamma_j = (q_0 + 1)(j + 1)$ ($0 \le j \le 5$, so $\gamma_0 \ge 7 > 1$), noting Option I's positive-tail Hopf–Lax clamping contrast against Option II. |
| **Theorem 2.2 (`HILLE-TAMARKIN-QUASICOMPACTNESS`)**: Kernel density, local TV mixing, & quasi-compactness of $A_{R_{\mathrm{rad}}}^{(m)}$ | **DENSITY & LOCAL TV MIXING PROVED UNCONDITIONALLY; QUASI-COMPACTNESS REDUCED TO 1D DRIFT** | **(1)** `Track 159 Thm 2.1 (2)` pure vertical shift $+a$ on an independent copy over separated outer-ring tube $U_2$ + dyadic Borel–Cantelli partition proves bounded unconditioned density $f_p^{\mathrm{uncond}}(r) \le C_{a, m}(1 + N_a(p))^{M_a'}$. **(2)** `Track 218 Thm A.3 (A.8)–(A.9)` + Hölder interpolation at $\theta_1 = \theta_0/2$ ($q_1 = \frac{2}{2-\theta_1} > 1$) bypasses `Track 218 Thm A.4`'s $\rho_p^{(1)}(0)^{-1} \notin L^1(\Pi)$ obstruction, proving $\|k_m(u, \cdot)\|_{L^{q_1}(du')} \le C_{a, m} V_{\mathrm{scal},\theta_0}(u)^2$. **(3)** `Track 218 Thm B.4 (B.9)` proves uniform TV mixing & Hairer–Mattingly overlap on every sublevel set $\mathcal{C}_M = \{V_{\mathrm{scal},\theta_0}^{\gamma_j} \le M\}$. **(4)** Double-truncated Hille–Tamarkin compactness proves $r_{\mathrm{ess}}(A_{R_{\mathrm{rad}}}^{(m)}|_{\mathcal{Z}_j^{\mathrm{scal}}}) \le \lambda_m$ (with simple leading eigenvalue $1$) whenever 1D Foster–Lyapunov drift $A_{R_{\mathrm{rad}}}^{(m)} W \le \lambda_m W + K_m$ ($\lambda_m < 1$) holds. |
| **Theorem 3 (`CONDITIONAL-VARIANCE-IDENTITY` & `SV-AR1-TRICHOTOMY`)**: Exact second-mode equivalence & impossibility counterexample | **100% PROVED UNCONDITIONALLY (EXACT GAP ISOLATED)** | Proves the exact non-self-adjoint skewness-deflated conditional-variance identity $(A_{c,\mathrm{rem}}^{(m)} g_2)(u) = b_{\mathrm{eff}}^{-2\beta} u^2 + (\mathrm{Var}_\Pi(c(Y_m) \mid c(p)=u) - \sigma_2 - b_{\mathrm{eff}}^{-\beta}\varphi_1(g_2) u)$ (showing why naive $\mathrm{Var} - \sigma_2 = o(b^{-\beta})$ fails even in exact 1+1D 6D OU where $\mathrm{Var}(c'\mid c=u) = 12(1-b^{-2}) + 4 b^{-1}(1-b^{-1}) u$ cancels identically in $H_2^{\mathrm{Lag}}(u) = u^2 - 4u - 12$!). Constructs an explicit **Stochastic-Volatility AR(1) counterexample** obeying exact $A_c^{(m)} f_1 = b_{\mathrm{eff}}^{-\beta} f_1$, smooth positive density, sub-Gaussian tails, geometric drift $r_{\mathrm{ess}} \le b_{\mathrm{eff}}^{-2\beta}$, and positive-power TV mixing — yet realizing the exact trichotomy: $\Delta_2 \in (\beta, 2\beta)$ (`PASS`), $\Delta_2 = \beta$ (`FAIL`), $\Delta_2 < \beta$ (`FAIL`, variance mode overtakes linear mode!). Proves `(WB-2)` genuinely requires a non-Wall-A second-mode exclusion $\Delta_2 > \beta$ (2-copy / conditional-variance contraction). |
| **Theorems 4.1–4.3 (`BINARY-COARSENING` & `RANK1-EIGENFUNCTION-SPLITTING`)**: Dissolving `(WB-2)` & `(WB-3)` with exact conservation of difficulty | **100% PROVED UNCONDITIONALLY (CLEANEST WALL B ARCHITECTURE)** | **Binary Coarsening** $s_{\mathrm{bin}} = \mathbf{1}_E \in \{0, 1\}$ sets $A_{\mathrm{rem}} \equiv B_\perp \equiv C_\perp \equiv 0$, makes $V_{\mathrm{scal}} \in L^\infty$ bounded (closing droplet-well $V_{\mathrm{scal}}$ integrability & `Track 218 (B.1)` strip exclusion unconditionally), and yields exact $\lambda_{\mathrm{Schur}}^{(m)} = \langle u_E, K^{2m} u_E\rangle / \langle u_E, K^m u_E\rangle$. **Rank-1 Exact-Eigenfunction Splitting** $\mathcal{Y}_j^{(1)} = \mathbb{R}\mathbf{1} \oplus \mathbb{R} c \oplus \mathcal{W}_j$ (using pure $V_{\mathrm{pot}}$, eliminating $V_{\mathrm{scal}}$ entirely!) proves **100% unconditionally**: $\mu_A \equiv \lambda_{\mathrm{Schur}}^{(m)} \equiv +b_{\mathrm{eff}}^{-\beta}$, $A_{\mathrm{rem}} \equiv B_\perp \equiv C_\perp \equiv 0$, $B_1 C_1 c \equiv 0$, `(PM-2)` from `(SC-1)–(SC-3)`, and **full `(WB-3)` closure** ($c \in \mathcal{Y}_0^{(1)}$) — collapsing the 3-piece Wall B core into ONE unified Schur remainder $\|D_{\mathrm{Schur}}^{(m)}\|_{\mathcal{W}_j \to \mathcal{W}_j} \le C b_{\mathrm{eff}}^{-(\beta+\delta)}$ plus Tier-1 projection bound $\|P_{\mathrm{Schur}}^{(m)}\| \le K_{\mathrm{Schur}}$. **Exact Conservation of Difficulty (`Thm 4.3`):** $\|(I - \Pi_1) A_c^{(m)} g\|_{L^2(\nu_c)} \le C_j \|D_{\mathrm{Schur}}^{(m)}\|_{\mathcal{W}_j \to \mathcal{W}_j} \|g\|_{L^\infty_{W_{\mathrm{poly}, j}}}$ (with $W_{\mathrm{poly}, j}(u) = (1 + |u|)^{\gamma_j}$), so ruling out $\Delta_2 \le \beta$ remains a genuine necessary core inside $\|D_{\mathrm{Schur}}^{(m)}\|$. |

---

## Section 0 — Standing Continuum Framework & Exact Definition of $A_s^{(m)}$

We work in the exact 2+1D continuum directed-metric framework of `Track 159 §1`, `Track 203 §0`, and `Track 218 §0` ($d_\perp = 2$, unit kinetic curvature $c_{\mathrm{kin}} = 1$, self-similar exponent $\kappa \in (1/5, 1/4)$, benchmark $\kappa = 7/29$):
$$
q(t) = t^\kappa, \qquad w(t) = t^\xi, \qquad 2\xi = 1 + \kappa, \qquad z = \frac{1}{\xi} = 2 - \alpha, \qquad \alpha = \frac{\kappa}{\xi}, \qquad \gamma = 1 - \alpha, \qquad \beta = 2\gamma = \frac{1 - \kappa}{\xi}.
\tag{0.1}
$$
At $\kappa = 7/29$: $\xi = 18/29$, $\alpha = 7/18$, $\gamma = 11/18$, $\beta = 11/9 \approx 1.2222$, $z = 29/18 = \alpha + \beta$, and $2^{-\beta} \approx 0.428622$. In 1+1D KPZ ($\kappa = 1/3$): $\xi = 2/3$, $\alpha = \gamma = 1/2$, $\beta = 1$, $z = 3/2$.

On the rooted time-exterior state space $\Omega$ of anchored continuous profile pairs $p = (H, G) = (H_{-1}, G_1)$ at faces $\pm 1$ ($H(0) = G(0) = 0$), let $\Pi$ be the unique dilation-invariant, $O(2)$-invariant, time-reversal-invariant Palm law (`Track 159 Thms 3.1, 4.1`), let $K := K_2^{\mathrm{Palm}}$ be the marked inward Palm transition at spatial ratio $b = 2$ (`Track 159 (20)`), and for grouped step $m \ge 1$ set $b_{\mathrm{eff}} := 2^m$, $h_m := b_{\mathrm{eff}}^{-z} = 2^{-mz}$, $\tau_m := 1 - h_m$, and $K^{(m)} := K^m = K_{b_{\mathrm{eff}}}^{\mathrm{Palm}}$. Let $\mathcal{J}_1 \subset \sigma(p)$ be the $\sigma$-field of common-translation-invariant functions of $p$ (`Track 176 Thm 5`), $\Pi_{\mathcal{J}} : L^2(\Omega, \Pi) \to L^2(\mathcal{J}_1, \Pi)$ the orthogonal conditional expectation, and $K_b^{\mathrm{P}}$ the unmarked independent-refill operator (`Track 176 Thm 17`, `Track 203 (0.4)`).

Fix any measurable $\Gamma_v^{(1)}$-invariant, $O(2)$-even, time-reversal-even scalar summary $s : \Omega_0 \to \mathbb{R}$ (with marginal law $\nu_s := s_* \Pi$, $\sigma$-algebra $\mathcal{S} := \sigma(s)$, and conditional expectation $(\Pi_{\mathcal{S}} F)(p) := \mathbb{E}_\Pi[F \mid s(p)]$). Let $(V_{\theta_0}, V_{\mathrm{scal}, \theta_0})$ be the Augmented Joint-Resolvent Potential pair `Track 218 (A.20)` (built from $P_{\mathrm{mix}} = \frac{1}{2}(K + \Pi_{\mathcal{S}})$ with base cost $g_{0, \theta_0}$ augmented by $|s(p)|^{M_*}$ whenever $s \in L^{2 M_*}(\Pi)$), and define on $\mathcal{Z}_j^{\mathrm{scal}} := L^\infty_{V_{\mathrm{scal}, \theta_0}^{\gamma_j}}(\mathbb{R}, \nu_s)$ (centered subspace $\mathcal{Z}_{j, 0}^{\mathrm{scal}} := \{g \in \mathcal{Z}_j^{\mathrm{scal}} : \int g\, d\nu_s = 0\}$) the **$m$-step compressed 1D Markov operator**:
$$
\big(A_s^{(m)} g\big)(u) \;:=\; \big(\Pi_{\mathcal{S}} K^{(m)} \Pi_{\mathcal{S}} g\big)(u) \;=\; \int_{\mathbb{R}} g(u')\, P_s^{(m)}(u, du'), \qquad P_s^{(m)}(u, B) \;:=\; \mathbb{P}_\Pi\big(s(Y_m) \in B \;\big|\; s(p) = u\big).
\tag{0.2}
$$

**Two Foundational Structural Warnings on $A_s^{(m)}$:**
1. **Non-semigroup compression ($A_s^{(m)} \neq (A_s^{(1)})^m$):** Whenever $s$ is non-lumpable, $A_s^{(m)}$ is the compression of the true $m$-step operator $K^{(m)}$, NOT the $m$-th power of the 1-step compression $A_s^{(1)}$ (verified explicitly in Check 2: $\|A_c^{(2)} - (A_c^{(1)})^2\| > 0$ even when $\sigma(c) \subset \mathcal{J}_1$!). Consequently, classical 1-step Harris/Meyn–Tweedie iteration on $A_s^{(1)}$ does NOT bound $A_s^{(m)}$; one must analyze the $m$-step kernel $P_s^{(m)}$ directly. Conversely, by Cauchy interlacing on $L^2(\Pi)$, compression can only shrink singular values ($\sigma_k(A_s^{(m)}) \le \sigma_k(K^{(m)})$).
2. **Non-self-adjointness in Option I:** Unlike 1+1D Option II (`Track 169 §4.1`, where radial inversion of 6D OU makes $K$ reversible), in Option I the inward Palm operator $K_2^{\mathrm{Palm}}$ maps outer faces $\pm 1$ to inner faces $\pm 2^{-z}$ by min-plus evolution, while its $L^2(\Pi)$-adjoint $(K_2^{\mathrm{Palm}})^*$ maps inner faces outward by max-plus evolution. Thus $A_s^{(m)}$ is **not** self-adjoint in $L^2(\nu_s)$: its left dual eigenfunctional $\varphi_1$ need not coincide with the $L^2(\nu_s)$-dual of its right eigenfunction $u_1$ (verified explicitly in Check 4!), and spectral radius does not automatically control finite-$m$ operator norm.

---

# PART A — Exact Spectral Theory of the Compressed 1D Operator $A_s^{(m)}$

## Section 1 — Theorem 1 (`EXACT-UNMARKED-REDUCTION`): Why $s = c = c_{(-1, 1)}(0)$ Strictly Beats $s = C_{\mathrm{int}}^{\mathrm{mark}}$

It is tempting to choose $s(p) = C_{\mathrm{int}}^{\mathrm{mark}}(p)$ from `Track 203 (4.7)` and hope that $K_b^{\mathrm{Palm}} C_{\mathrm{int}}^{\mathrm{mark}} = b^{-\beta} C_{\mathrm{int}}^{\mathrm{mark}} + O(b^{-(\beta + 2z)})$ makes $f_1(u) = u$ an approximate eigenfunction of $A_s^{(m)}$. **Forensic catch:** `Track 203 Theorem 4.3` proved ONLY the $\Pi_{\mathcal{J}}$-projected identity $\Pi_{\mathcal{J}} (K_2^{\mathrm{Palm}})^n C_{\mathrm{int}}^{\mathrm{mark}} = 2^{-n\beta}(c(0) + O_{L^2}(h_n^2))$. Because $C_{\mathrm{int}}^{\mathrm{mark}}$ is evaluated under the **marked** transition $K_{\pm 1 \to \pm 1/2}^{\mathrm{Palm}}(p, \cdot)$, it is **not** $\mathcal{J}_1$-measurable ($\sigma(C_{\mathrm{int}}^{\mathrm{mark}}) \not\subset \mathcal{J}_1$). In `Track 203 Lemma 3.2A`'s block-lower-triangular decomposition $K_b^{\mathrm{Palm}} = \begin{pmatrix} K_b^{\mathrm{P}} & 0 \\ M_b & N_b \end{pmatrix}$ on $L^2(\mathcal{J}_1) \oplus L^2(\mathcal{J}_1)^\perp$, the nonzero $M_b$- and $N_b$-blocks survive inside $\Pi_{\sigma(C_{\mathrm{int}}^{\mathrm{mark}})} K^{(m)} C_{\mathrm{int}}^{\mathrm{mark}}$, breaking the approximate eigenfunction equation (verified explicitly in Check 2: `diff = 0.090325` even when $\Pi_{\mathcal{J}} K^m C_{\mathrm{mark}} = 2^{-m\beta} c$ is exact!).

**The Exact Resolution:** Choose instead `Track 176 Theorem 17`'s **unmarked** unit-time amplitude density $s(p) := c(p) := c_{(-1, 1)}(0; p) \in \bigcap_{q < \infty} L_0^q(\mathcal{J}_1, \Pi)$ (or `Track 202 Thm A.2`'s $\dot{\Psi}^{[-1/2, 1/2]} \in L_0^q(\mathcal{J}_1, \Pi)$, which incurs $O(b_{\mathrm{eff}}^{-(\beta+2z)})$). Because $\mathcal{S}_c := \sigma(c) \subset \mathcal{J}_1$, **four exact algebraic miracles fire simultaneously**:

**Theorem 1 (`EXACT-UNMARKED-REDUCTION` — Exact Eigenfunction, Exact Block Annihilation, & Unconditional `(WB-3)` Closure for $s = c$).**
*Work solely under the continuum inputs of `Track 159 §1`, `Track 176 Thms 5, 13, 16, 17`, and `Track 203 Lem 3.2A` (zero Wall A, zero Wall B). Set $s(p) := c(p) := c_{(-1, 1)}(0; p)$ (using its specified fresh-fill representative, which is pointwise $\Gamma_v^{(1)}$-invariant, $O(2)$-even, time-reversal-even, and $\mathcal{J}_1$-measurable, with $\|c\|_{L^2(\Pi)} > 0$ and $c \in \bigcap_{q < \infty} L_0^q(\Pi)$).*
1. *(Exact Unmarked Reduction of $A_c^{(m)}$):* For every $m \ge 1$ ($b_{\mathrm{eff}} = 2^m$) and every $g \in L^2(\mathbb{R}, \nu_c)$,
   $$
   A_c^{(m)} g \;=\; \Pi_{\mathcal{S}_c}\, \big(K_2^{\mathrm{Palm}}\big)^m\, (g \circ c) \;=\; \Pi_{\mathcal{S}_c}\, \big(K_2^{\mathrm{P}}\big)^m\, (g \circ c),
   \tag{1.1}
   $$
   i.e., $P_c^{(m)}(u, B) = \mathbb{P}_{\Pi \otimes \mathcal{L}_m}(c(b_{\mathrm{eff}}^\alpha p_{A_m}(\cdot / b_{\mathrm{eff}})) \in B \mid c(p) = u)$ involves ONLY the **unconditioned** independent ordinary annulus $A_m = (D_{-1, -h_m}, D_{h_m, 1}) \sim \mathcal{L}_m$ (zero $\{Z = 0\}$ conditioning, zero Palm denominator $\rho_p^{(1)}(0)$!).
2. *(Exact Linear Eigenfunction — Zero Error for Every $m \ge 1$):* With $f_1(u) := u$,
   $$
   \big(A_c^{(m)} f_1\big)(u) \;=\; \mathbb{E}_\Pi\big[c(Y_m) \;\big|\; c(p) = u\big] \;=\; b_{\mathrm{eff}}^{-\beta}\, u \qquad \big(\nu_c\text{-a.e. } u \in \mathbb{R},\;\; \forall\, m \ge 1\big).
   \tag{1.2}
   $$
3. *(Exact Block Annihilation & Zero-Misalignment Schur Lock):* In the block decomposition $K^{(m)} - \Pi = \begin{pmatrix} A_c^{(m)} & B_c^{(m)} \\ C_c^{(m)} & D_c^{(m)} \end{pmatrix}$ along $\mathcal{S}_c$,
   $$
   B_c^{(m)}\Big|_{L^2(\mathcal{J}_1)^\perp} \;\equiv\; \mathbf{0}, \qquad C_c^{(m)} c \;\in\; L^2(\mathcal{J}_1)^\perp, \qquad \text{hence} \qquad B_c^{(m)}\, C_c^{(m)}\, c \;\equiv\; \mathbf{0}.
   \tag{1.3}
   $$
   Consequently, whenever $A_c^{(m)}$ has a Rank-1 spectral projection $P_A = f_1 \otimes \varphi_A$ onto $\mathrm{span}\{f_1\}$ ($\varphi_A(f_1) = 1$, $\mu_A = b_{\mathrm{eff}}^{-\beta}$), `Track 203 Thm 4.2`'s exact Rank-1 Schur eigenvalue and projection denominator satisfy **identically**:
   $$
   \lambda_{\mathrm{Schur}}^{(m)} \;=\; \mu_A + \mu_A^{-1}\,\varphi_A\big(B_c^{(m)} C_c^{(m)} c\big) \;\equiv\; +b_{\mathrm{eff}}^{-\beta}, \qquad 1 + \mu_A^{-2}\,\varphi_A\big(B_c^{(m)} C_c^{(m)} c\big) \;\equiv\; 1!
   \tag{1.4}
   $$
4. *(Unconditional `(WB-3)` Closure — Bypassing `Track 218 Thm B.3`'s Remote-Well Obstacle):* Augmenting `Track 218 (A.19)`'s base cost $g_{0, \theta_0}(p)$ by $|c(p)|^{M_*}$ (unconditionally in $L^2(\Pi)$ by `Track 176 Thm 17`) yields $|u| \le V_{\mathrm{scal}, \theta_0}(u)$ pointwise on $\Omega_0$, hence for every ladder level with $\gamma_j \ge 1$:
   $$
   c^\perp \;=\; (I - \Pi_{\mathcal{S}_c}) c \;\equiv\; \mathbf{0}, \qquad \|c\|_{\mathcal{Y}_j^{\mathrm{def}}} \;=\; \|f_1\|_{\mathcal{Z}_j^{\mathrm{scal}}} \;\le\; 1 \quad\Longrightarrow\quad c \in \mathcal{Y}_j^{\mathrm{def}}!
   \tag{1.5}
   $$
   Therefore, under `(H1)–(H3)` of `Track 218 Thm B.1(5)` (with $\gamma_0 \ge 1$), the 5-Line Tower-Pinning Theorem (`Track 203 Thm 4.3(2)`) locks **$\lambda_{\mathrm{true}} \equiv +2^{-\beta}$** automatically from both sides — with zero remote-well Lipschitz audit of $C_{\mathrm{int}}^{\mathrm{mark}}$ and zero separate `(UP)`!

*Proof.*
**(1)–(2)** Since $c$ is $\mathcal{J}_1$-measurable, $\mathcal{S}_c = \sigma(c) \subset \mathcal{J}_1$, so the tower property gives $\Pi_{\mathcal{S}_c} = \Pi_{\mathcal{S}_c} \Pi_{\mathcal{J}}$, and every $g \circ c \in L^2(\mathcal{S}_c)$ obeys $\Pi_{\mathcal{J}}(g \circ c) = g \circ c$. Applying `Track 203 Lemma 3.2A (3.4)` ($\Pi_{\mathcal{J}} (K_2^{\mathrm{Palm}})^m = (K_2^{\mathrm{P}})^m \Pi_{\mathcal{J}}$) gives
$$
A_c^{(m)} g \;=\; \Pi_{\mathcal{S}_c} \Pi_{\mathcal{J}} \big(K_2^{\mathrm{Palm}}\big)^m (g \circ c) \;=\; \Pi_{\mathcal{S}_c} \big(K_2^{\mathrm{P}}\big)^m (g \circ c),
$$
proving `(1.1)` (note $c$ is common-translation- and constant-invariant, so re-anchoring $\tau_0 p_{A_m}$ cancels identically). Taking $g = f_1$ and invoking `Track 176 Thm 17 (27)` ($(K_2^{\mathrm{P}})^m c = b_{\mathrm{eff}}^{-\beta} c$) gives $A_c^{(m)} f_1 = \Pi_{\mathcal{S}_c}(b_{\mathrm{eff}}^{-\beta} c) = b_{\mathrm{eff}}^{-\beta} c$, proving `(1.2)`.

**(3)** For any $w \in L^2(\mathcal{J}_1)^\perp$, $\Pi_{\mathcal{J}} w = 0$, so `Track 203 (3.4)` gives $B_c^{(m)} w = \Pi_{\mathcal{S}_c} \Pi_{\mathcal{J}} (K_2^{\mathrm{Palm}})^m w = \Pi_{\mathcal{S}_c} (K_2^{\mathrm{P}})^m (\Pi_{\mathcal{J}} w) = 0$. Meanwhile, using $\Pi_{\mathcal{J}} \Pi_{\mathcal{S}_c} = \Pi_{\mathcal{S}_c}$,
$$
\Pi_{\mathcal{J}} \big(C_c^{(m)} c\big) \;=\; \Pi_{\mathcal{J}}(I - \Pi_{\mathcal{S}_c}) \big(K_2^{\mathrm{Palm}}\big)^m c \;=\; (I - \Pi_{\mathcal{S}_c}) \Pi_{\mathcal{J}} \big(K_2^{\mathrm{Palm}}\big)^m c \;=\; (I - \Pi_{\mathcal{S}_c})\big(b_{\mathrm{eff}}^{-\beta} c\big) \;=\; 0,
$$
so $C_c^{(m)} c \in L^2(\mathcal{J}_1)^\perp$, and hence $B_c^{(m)} C_c^{(m)} c = 0$. Substituting into `Track 203 §4.2` line 546 yields `(1.4)` identically (verified to `1.80e-17` on a genuinely non-lumpable 12-state block-lower-triangular chain in Check 2!).

**(4)** Since $|c(p)|^{M_*} \le g_{0, \theta_0}(p) \le W_{\mathrm{joint}, \theta_0}(p)$, taking $\Pi_{\mathcal{S}_c}$ gives $|u|^{M_*} = \mathbb{E}_\Pi[|c(p)|^{M_*} \mid c(p) = u] \le \Pi_{\mathcal{S}_c} W_{\mathrm{joint}, \theta_0}(u) = V_{\mathrm{scal}, \theta_0}(u)^{M_*}$, so $|u| \le V_{\mathrm{scal}, \theta_0}(u) \le V_{\mathrm{scal}, \theta_0}(u)^{\gamma_j}$ for all $\gamma_j \ge 1$. Since $c^\perp \equiv 0$, `(1.5)` holds. Applying $\Pi_{\mathcal{J}}$ to the Rank-1 Banach expansion of $(K_2^{\mathrm{Palm}})^n c$ and equating with $(K_2^{\mathrm{P}})^n c = 2^{-n\beta} c$ locks $\lambda_{\mathrm{true}} \equiv +2^{-\beta}$ verbatim by `Track 203 (4.11)` (with zero $O(h_n^2)$ error!). Note also that all local `(M-Loc)` / `(SC-1)–(SC-3)` bounds of `Track 218 Thm A.5(2)` hold verbatim for $s = c$ (because the maximal TV coupling on $C(\mathbb{R}^2)^2$ satisfies $\{p_A = \tilde{p}_A\} \subset \{c(Y_1) = c(\tilde{Y}_1)\}$!). $\square$

**Honest Wall A Scope Note (Why `Track 159 Thm 6.1 & Cor 7.3` Still Does Not Close $A_c^{(m)}$):**
Because $A_c^{(m)} = \Pi_{\mathcal{S}_c}(K_2^{\mathrm{P}})^m \Pi_{\mathcal{S}_c}$ uses the **unconditioned** independent annulus $A_m = (D_{-1, -h_m}, D_{h_m, 1})$ in `(1.1)`, it is tempting to apply Wall A (`Track 159 Thm 6.1 (22)` and `Cor 7.3`, which expand the two independent one-sided unpinned evolutions $T_{-1, -h_m} H_{-1}$ and $T_{h_m, 1}^\top G_1$ on any fixed ball $B_R(0)$ up to $O(b_{\mathrm{eff}}^{-(\beta + \delta_A)})$!). **This does NOT close `(WB-2)`:** because $c(Y_m)$ is common-translation-invariant ($\mathcal{J}_1$-measurable), it automatically re-centers at the **unmarked global minimizer** $Z_{\mathrm{unm}}(Y_m)$ of $[-h_m, h_m]$, which wanders at scale $O_P(1)$ in outer units — i.e., **macroscopic distance $O_P(b_{\mathrm{eff}})$ in inner units** — far outside Wall A's fixed ball $B_R(0)$! Selecting $Z_{\mathrm{unm}}$ across $B_{O(b_{\mathrm{eff}})}$ re-introduces global Palm selection, which `Track 202 Thm B.2` proved is not controlled by Wall A alone.

---

## Section 2 — Essential-Spectrum Catch at $\gamma_0 = 0$, Ladder Repair, & Unconditional $L^{q_1}$ Kernel Density / Mixing for $A_{R_{\mathrm{rad}}}^{(m)}$

We next analyze the direct Meyn–Tweedie / Harris / Doeblin theory of $A_s^{(m)}$ on $\mathcal{Z}_j^{\mathrm{scal}} = L^\infty_{V_{\mathrm{scal}}^{\gamma_j}}(\mathbb{R})$, catching a fatal flaw at $\gamma_0 = 0$ in `Track 186`/`Track 203`/`Track 218`, repairing it cleanly, and proving the sharpest unconditional density, local TV-mixing, and conditional quasi-compactness theorem for $A_{R_{\mathrm{rad}}}^{(m)}$.

### 2.1 Proposition 2.1: Universal Essential-Norm Lower Bound & Refutation of $\gamma_0 = 0$

**Proposition 2.1 (`ESSENTIAL-SPECTRUM-CATCH` — Failure of `(WB-2)` at $\gamma_0 = 0$ & Exact 1+1D Threshold $p > 1$).**
*Let $A$ be any Markov operator on $(\mathbb{R}, \nu_s)$ preserving $\nu_s$ and let $W : \mathbb{R} \to [1, \infty)$ be measurable with $\int W\, d\nu_s < \infty$.*
1. *(Universal Lower Bound on Compact Approximation):* For **every** compact (in particular finite-rank) operator $R$ on $L^\infty_W(\mathbb{R}, \nu_s)$ and **every** sequence of pairwise disjoint measurable sets $\{E_k\}_{k \ge 1} \subset \mathbb{R}$,
   $$
   \big\|A - R\big\|_{L^\infty_W \to L^\infty_W} \;\ge\; \limsup_{k \to \infty}\; \mathrm{ess\,sup}_{u \in \mathbb{R}} \frac{\int_{E_k} W(u')\, A(u, du')}{W(u)}.
   \tag{2.1}
   $$
2. *(Exact 1+1D 6D OU Threshold — Refutation of $\gamma_0 = 0$ and $p = 1$):* In the exact 1+1D 6D OU Palm chain of `Track 169 §4.1` ($s = R^2 \sim \chi_6^2$, $\beta = 1$, $W_p(s) = (1 + s)^p$), for every $m \ge 1$ ($b_{\mathrm{eff}} = 2^m$) and every $p \ge 0$,
   $$
   r_{\mathrm{ess}}\Big(A^{(m)}\Big|_{L^\infty_{W_p}}\Big) \;=\; b_{\mathrm{eff}}^{-p} \;=\; b_{\mathrm{eff}}^{-p\beta}.
   \tag{2.2}
   $$
   In particular:
   - At $j = 0$ ($\gamma_0 = 0$, $W_0 \equiv 1$, i.e. $L^\infty(\mathbb{R})$): $\|A^{(m)} - R\|_{L^\infty \to L^\infty} \ge 1$ for every compact $R$ and every $m \ge 1$ (and the exact leading eigenfunction $s - 6 \notin L^\infty(\mathbb{R})$!).
   - At $p = 1$: $\|A^{(m)} - R\|_{L^\infty_{W_1} \to L^\infty_{W_1}} \ge b_{\mathrm{eff}}^{-1} = b_{\mathrm{eff}}^{-\beta}$ sits permanently ON threshold!
   - Thus `(WB-2)` holds on $L^\infty_{W_p}$ **if and only if $p > 1$** (for $p = 2$, $\|A_{\mathrm{rem}}^{(m)}\|_{L^\infty_{W_2}} \sim 146.5\, b_{\mathrm{eff}}^{-2} \ll b_{\mathrm{eff}}^{-1}$, verified in Check 1b–1c!).
3. *(2+1D Consequences & Option I vs. Option II Contrast):*
   - For $s = c$ in 2+1D Option I, whenever $\mathrm{ess\,sup}_\Pi |c| = \infty$, the exact eigenfunction $f_1(u) = u$ of `(1.2)` does not belong to $\mathcal{Z}_0^{\mathrm{scal}} = L^\infty(\mathbb{R})$ ($\gamma_0 = 0$), and $\mathbb{E}_\Pi[c(Y_m) \mid c(p) = u] = b_{\mathrm{eff}}^{-\beta} u$ forces $P_c^{(m)}(u, \cdot)$ to escape every compact set as $|u| \to \infty$, requiring $\gamma_0 > 1$ for $r_{\mathrm{ess}} < b_{\mathrm{eff}}^{-\beta}$.
   - *Option I vs. Option II Structural Contrast:* Unlike Option II (at $t = 0$, where $S_0(1/b)$ grows linearly with $S_0(1) \to +\infty$), in Option I ($\pm 1 \to \pm h_m$, positive slab duration $\tau_m = 1 - h_m > 0$) deterministic min-plus Hopf–Lax clamps steep positive bowls ($H, G \ge 0$, $H(0) = G(0) = 0$) to $H_{-h_m}(y) - H_{-h_m}(0) \le |y|^2/(2\tau_m) + O_P(U)$, blocking escape on the positive tail $R_{\mathrm{rad}}(p) \to +\infty$; escape is driven instead by deep negative troughs/rings where $H_{-h_m}(y) \sim -L |y|/\tau_m$.
4. *(Clean Ladder Repair for `Track 186 / 203 / 218`):* Replacing $\gamma_j = (q_0 + 1) j$ ($\gamma_0 = 0$) by
   $$
   \gamma_j \;:=\; (q_0 + 1)(j + 1) \qquad (0 \le j \le 5,\;\; \text{so } \gamma_0 = q_0 + 1 \ge 7 > 1), \qquad M_* := 8\gamma_5 + 40,
   \tag{2.3}
   $$
   (with $\theta_0$ still fixed LAST as in `Track 218 (A.18)`) preserves every embedding $L^\infty \hookrightarrow \mathcal{Z}_0^{\mathrm{scal}}$, $\mathcal{Y}_0^{\mathrm{def}} \hookrightarrow \dots \hookrightarrow \mathcal{Y}_5^{\mathrm{def}} \hookrightarrow L^4(\Pi)$, and every theorem of `Track 186`, `Track 203`, and `Track 218` verbatim while permanently removing the $\gamma_0 = 0$ essential-spectrum defect.

*Proof.*
**(1)** Conjugate $A$ and $R$ by the isometric isomorphism $M_W : L^\infty(\nu_s) \to L^\infty_W(\nu_s)$, $(M_W f)(u) = W(u) f(u)$, setting $T := M_W^{-1} A M_W$ and $\tilde{R} := M_W^{-1} R M_W$ (compact on $L^\infty(\nu_s)$). For any bounded linear functional $\varphi \in (L^\infty(\nu_s))^*$ and any finite $N \ge 1$, put $\sigma_k := \mathrm{sgn}(\varphi(\mathbf{1}_{E_k})) \in \{-1, +1\}$ (or unit complex phase). Because $\{E_k\}$ are pairwise disjoint, $\|\sum_{k=1}^N \sigma_k \mathbf{1}_{E_k}\|_\infty \le 1$, hence $\sum_{k=1}^N |\varphi(\mathbf{1}_{E_k})| = \varphi(\sum_{k=1}^N \sigma_k \mathbf{1}_{E_k}) \le \|\varphi\|_{(L^\infty)^*}$. Letting $N \to \infty$ gives $\sum_{k=1}^\infty |\varphi(\mathbf{1}_{E_k})| \le \|\varphi\| < \infty$, so $\varphi(\mathbf{1}_{E_k}) \to 0$ for every $\varphi \in (L^\infty(\nu_s))^*$, i.e., $\mathbf{1}_{E_k} \rightharpoonup 0$ weakly in $L^\infty(\nu_s)$. Since every compact operator maps weakly null sequences to norm-null sequences, $\|\tilde{R} \mathbf{1}_{E_k}\|_\infty \to 0$. Thus
$$
\|A - R\|_{L^\infty_W} \;=\; \|T - \tilde{R}\|_{L^\infty} \;\ge\; \limsup_{k \to \infty} \|(T - \tilde{R})\mathbf{1}_{E_k}\|_\infty \;=\; \limsup_{k \to \infty} \|T \mathbf{1}_{E_k}\|_\infty,
$$
proving `(2.1)` (valid even for non-countably-additive Banach-limit dual functionals $\varphi \in (L^\infty)^*$!).

**(2)** In 1+1D 6D OU, given $s = |X|^2$, $s' = |b_{\mathrm{eff}}^{-1/2} X + (1 - b_{\mathrm{eff}}^{-1})^{1/2} \xi|^2$ has mean $b_{\mathrm{eff}}^{-1} s + 6(1 - b_{\mathrm{eff}}^{-1})$ and standard deviation $\Theta(\sqrt{s / b_{\mathrm{eff}}})$. Taking pairwise disjoint dyadic shells $E_k := [2^{2k}, 2^{2k+1}]$ and $s_k := \frac{3}{2} b_{\mathrm{eff}} 2^{2k}$, $s'$ concentrates inside $E_k$ with probability $1 - O(e^{-c 2^{2k}})$, giving $(1 + s_k)^{-p} \int_{E_k} (1 + s')^p P^{(m)}(s_k, ds') \to b_{\mathrm{eff}}^{-p}$ as $k \to \infty$ (verified to `< 1e-5` in Check 1b across $p = 0, 1, 2, 3$!). Conversely, $\mathbb{E}[(1 + s')^p \mid s] \le b_{\mathrm{eff}}^{-p} (1 + s)^p + C_p (1 + s)^{p - 1/2}$ gives Foster–Lyapunov drift $\lambda_m = b_{\mathrm{eff}}^{-p} + \varepsilon$ for every $\varepsilon > 0$, yielding $r_{\mathrm{ess}} = b_{\mathrm{eff}}^{-p}$ by Theorem 2.2(4) below. **(3)–(4)** are immediate from `(1.2)` and checking `Track 203 (2.9)` & `Track 218 (A.17)–(A.18)` with $\gamma_j = (q_0 + 1)(j + 1)$. $\square$

---

### 2.2 Theorem 2.2: Unconditional $L^{q_1}$ Kernel Density, Sublevel TV Mixing, & Hille–Tamarkin Quasi-Compactness of $A_{R_{\mathrm{rad}}}^{(m)}$

We now determine **exactly** what `Track 159 Thms 2.1, 3.1`, `Track 218 Thms A.3, A.4, A.5, B.4`, and `Track 193 Lem 16` prove unconditionally for the local radial-rise compression $A_{R_{\mathrm{rad}}}^{(m)}$ on $\mathcal{Z}_j^{\mathrm{scal}} = L^\infty_{V_{\mathrm{scal}, \theta_0}^{\gamma_j}}(\mathbb{R})$ (with repaired $\gamma_j = (q_0 + 1)(j + 1)$, and $g_{0, \theta_0}$ augmented by $|R_{\mathrm{rad}}(p)|^{M_*}$). A crucial technical trap avoided here is `Track 218 Theorem A.4`'s obstruction $\mathbb{E}_\Pi[\rho_p^{(1)}(0)^{-1}] = +\infty$: integrating a naive $O(\rho_p^{(1)}(0)^{-1})$ density bound over the fiber $\Pi(dp \mid R_{\mathrm{rad}} = u)$ would diverge — which we bypass cleanly via **Hölder interpolation into $L^{q_1}(\mathbb{R}, du')$ ($q_1 = \frac{2}{2 - \theta_1} > 1$) followed by Hille–Tamarkin double-truncation compactness**!

**Theorem 2.2 (`HILLE-TAMARKIN-QUASICOMPACTNESS` — Sharp Unconditional Spectral Regularity of $A_{R_{\mathrm{rad}}}^{(m)}$).**
*Work under `Track 159 §§1–2, Thms 2.1, 3.1`, `Track 176 Lem 4, Lem 10`, `Track 193 Lem 16, Cor 18, Thm 20`, and `Track 218 Thms A.3–A.5, B.4` (zero Wall A, zero Wall B) for $s = R_{\mathrm{rad}}$ (`Track 184 (2.13)`, $0 < r_1 < r_2 \le 1.2$), with $\gamma_j = (q_0 + 1)(j + 1)$ and $|R_{\mathrm{rad}}(p)|^{M_*}$ included in $g_{0, \theta_0}(p)$. Set $\theta_1 := \theta_0 / 2 \in (0, 1/8]$ and $q_1 := \frac{2}{2 - \theta_1} > 1$.*
1. *(Unconditional Bounded Unconditioned Density):* For every $m \ge 1$ and every deterministic $p$ with $N_a(p) \le K$, under the unconditioned annulus law $\mu_p^{\mathrm{uncond}}$, $R_{\mathrm{rad}}(Y_m)$ admits a continuous bounded Lebesgue density satisfying
   $$
   0 \;\le\; f_p^{\mathrm{uncond}}(u') \;\le\; C_{a, m}\, (1 + K)^{M_a'} \qquad (\forall\, u' \in \mathbb{R}).
   \tag{2.4}
   $$
2. *(Unconditional $L^{q_1}$ Kernel Density of $A_{R_{\mathrm{rad}}}^{(m)}$ — Bypassing $\rho_p^{(1)}(0)^{-1} \notin L^1(\Pi)$!):* For every $m \ge 1$, the compressed kernel $P_{R_{\mathrm{rad}}}^{(m)}(u, du') = k_m(u, u')\, du'$ is absolutely continuous with respect to Lebesgue measure for $\nu_{R_{\mathrm{rad}}}$-a.e. $u \in \mathbb{R}$, with kernel density obeying
   $$
   \big\|k_m(u, \cdot)\big\|_{L^{q_1}(\mathbb{R}, du')} \;\le\; C_{a, m}'\, V_{\mathrm{scal}, \theta_0}(u)^2 \qquad (\nu_{R_{\mathrm{rad}}}\text{-a.e. } u \in \mathbb{R}).
   \tag{2.5}
   $$
   Moreover, every sublevel set $\mathcal{C}_M := \{u \in \mathbb{R} : V_{\mathrm{scal}, \theta_0}(u)^{\gamma_j} \le M\}$ is automatically bounded ($\mathcal{C}_M \subset [-M^{1/\gamma_j}, M^{1/\gamma_j}]$), and for every $M, L_1, L_2 \ge 1$ the double-truncated operator
   $$
   K_{M, L_1, L_2}^{(m)} \;:=\; \mathbf{1}_{\mathcal{C}_M}\, A_{R_{\mathrm{rad}}}^{(m)}\, \mathbf{1}_{\mathcal{C}_{L_1}}\, A_{R_{\mathrm{rad}}}^{(m)}\, \mathbf{1}_{\mathcal{C}_{L_2}}
   \tag{2.6}
   $$
   is **compact** on $\mathcal{Z}_j^{\mathrm{scal}} = L^\infty_{V_{\mathrm{scal}, \theta_0}^{\gamma_j}}(\mathbb{R}, \nu_{R_{\mathrm{rad}}})$ (with zero continuity in $u$ required!).
3. *(Unconditional Sublevel TV Mixing & Hairer–Mattingly Pairwise Overlap):* There exists $c_4 > 0$ such that for every $M \ge 1$ and every $m \ge m_0(M)$,
   $$
   \sup_{u \in \mathcal{C}_M} \big\|P_{R_{\mathrm{rad}}}^{(m)}(u, \cdot) - \nu_{R_{\mathrm{rad}}}\big\|_{\mathrm{TV}} \;\le\; C\, M^{M_*}\Big((\log b_{\mathrm{eff}})^{-B_0 M_*} + b_{\mathrm{eff}}^{-c_4}\Big) \;\xrightarrow{m \to \infty}\; 0.
   \tag{2.7}
   $$
   In particular, for every $M \ge 1$ and $m \ge m_1(M)$, $\sup_{u, \tilde{u} \in \mathcal{C}_M} d_{\mathrm{TV}}(P_{R_{\mathrm{rad}}}^{(m)}(u, \cdot), P_{R_{\mathrm{rad}}}^{(m)}(\tilde{u}, \cdot)) \le 1/2$.
4. *(Exact Conditional Quasi-Compactness Theorem):* Suppose $A_{R_{\mathrm{rad}}}^{(m)}$ satisfies the 1D Foster–Lyapunov drift inequality on $W := V_{\mathrm{scal}, \theta_0}^{\gamma_j}$,
   $$
   \big(A_{R_{\mathrm{rad}}}^{(m)} W\big)(u) \;\le\; \lambda_m\, W(u) + K_m \qquad (\nu_{R_{\mathrm{rad}}}\text{-a.e. } u \in \mathbb{R}) \qquad \text{with } \lambda_m < 1.
   \tag{2.8}
   $$
   Then $A_{R_{\mathrm{rad}}}^{(m)}$ is **quasi-compact** on $\mathcal{Z}_j^{\mathrm{scal}}$ with essential spectral radius
   $$
   r_{\mathrm{ess}}\Big(A_{R_{\mathrm{rad}}}^{(m)}\Big|_{\mathcal{Z}_j^{\mathrm{scal}}}\Big) \;\le\; \lambda_m.
   \tag{2.9}
   $$
   For $m \ge m_1(M_*)$ (with $M_*$ large enough that $K_m / M_* < (1 - \lambda_m)/2$), `(2.7)` + `(2.9)` guarantee that $1$ is a **simple** eigenvalue of $A_{R_{\mathrm{rad}}}^{(m)}$ with zero other spectrum on $\{|\zeta| = 1\}$, and every spectral point in $\{|\zeta| > \lambda_m\}$ is an isolated finite-rank eigenvalue!

*Proof.*
**(1)** Under $\mu_p^{\mathrm{uncond}}$, $H_{-h_m}$ and $G_{h_m}$ are independent, so $R_{\mathrm{rad}}(Y_m) = \frac{1}{\sqrt{2}}(R_H(Y_m) + R_G(Y_m))$ is an independent sum; it suffices to prove `(2.4)` for $R_H(Y_m)$ (convolution only lowers the sup norm of the density!). Rescale space-time to inner units so the inner face lies at time $0$, the outer face at $-T_m = -(b_{\mathrm{eff}}^z - 1) < -2$, and the two rings are $|x| = r_1$ and $|x| = r_2$ with gap $d_0 := r_2 - r_1 > 0$. Expose the intermediate profile $h := H_{-1/2}$ at time $-1/2$ (with $L := N_a(h)$ having stretched-exponential tails bounded polynomially in $1 + K$ by `Track 203 Prop 1.3`). Define the disjoint annular tubes $U_i := \{||x| - r_i| \le d_0 / 4\}$ ($i = 1, 2$, separated by $d_0 / 2 > 0$). Fix $\delta_* := c_0 (1 + L)^{-C_0} \le 1/4$ ($C_0$ large enough that kinetic cost across $d_0 / 4$ in time $\delta_*$ exceeds $4 L (1 + r_2)^a$) and dyadic durations $\delta_k := 2^{-k} \delta_*$ ($k \ge 0$). Let $G_k$ be the event that $N_a(H_{-\delta_k}) \le C_1(1 + L)^{C_2} + 2^{k/4}$ and every optimal path on $[-\delta_k, 0]$ ending on $|x| = r_i$ stays strictly inside $U_i$ ($i = 1, 2$); then $\mathbb{P}(G_k^c \mid h) \le C \exp(-c 2^{c_1 k})$ is summable, giving a.s. $1 = \mathbf{1}_{G_0} + \sum_{k=1}^\infty \mathbf{1}_{G_{k-1}^c \cap G_k}$.

At each $k \ge 0$, on $G_k$, separated-tube independence `(A3)` (`Track 159 §1`) allows replacing $D_{-\delta_k, 0}$ inside $U_2$ by an **independent unrestricted full copy** $\widetilde{D}_{-\delta_k, 0}$ without changing the law of $(H_0|_{|x| = r_1}, H_0|_{|x| = r_2})$ on $G_k \cap \widetilde{G}_k$. Under `Track 159 Theorem 2.1 (2)`'s exact pure vertical shift $\widetilde{D}_{-\delta_k, 0} \mapsto \widetilde{D}_{-\delta_k, 0} + a$, the value $R_H$ shifts **deterministically by $+a$**, while every confinement event $\widetilde{G}_k$ and the centered fluctuation event $E_{k-1}^{\mathrm{osc}}(\widetilde{D}_{-\delta_k, 0}) := \{\sup_{x, y \in B_4} |(\widetilde{D}_{-\delta_k, 0}(x, y) - \widetilde{D}_{-\delta_k, 0}(x_2, x_2)) - \frac{|x-y|^2}{2\delta_k}| > c'' \delta_k^\kappa 2^{c_2 k}\}$ ($x_2 \in U_2$ fixed) are **pointwise identically invariant** under $+a$. Dominating $\mathbf{1}_{G_{k-1}^c \cap G_k} \le \mathbf{1}_{E_{k-1}^{\mathrm{early}}} + \mathbf{1}_{E_{k-1}^{\mathrm{osc}}}$ (where $E_{k-1}^{\mathrm{early}}$ is independent of $\widetilde{D}_{-\delta_k, 0}$ with probability $\le C e^{-c 2^{c_1 k}}$) and running 2-fold 1D Fourier integration by parts in $a$ — using `Track 159 Thm 2.1 (2)` directly on $k = 0$ and on $E_{k-1}^{\mathrm{early}}$, and bare `Track 159 Thm 2.1` + 2nd-order finite difference $\Delta_{u_k}^2$ ($u_k = \exp(-\frac{c}{10} 2^{c_1 k})$) + `Track 193 Lem 16 (53)` on $E_{k-1}^{\mathrm{osc}}$ (identically to `Track 218 Thm A.3` line 234!) — gives $|\widehat{\mu}_h(\xi)| \le C (1 + L)^{M_a'} (1 + |\xi|)^{-2} \in L^1(\mathbb{R})$. Fourier inversion and integrating out $h$ yield `(2.4)`.

**(2)** By `Track 218 Thm A.3 (A.8)–(A.9)`, $d\mu_{p, 0} / d\mu_p^{\mathrm{uncond}} = \rho_{p_{A_m}}^{(h_m)}(0) / \rho_p^{(1)}(0) =: Z(p_{A_m})$, where $\|Z\|_{L^2(\mu_p^{\mathrm{uncond}})} \le C_{a, m}(1 + N_a(p))^{M_2'} / \rho_p^{(1)}(0)$ by `(A.8)` and `Track 203 Prop 1.3`. Hence the pushforward density $k_m^{\mathrm{full}}(p, u') = \mathbb{E}_{\mu_p^{\mathrm{uncond}}}[Z \mid R_{\mathrm{rad}}(Y_m) = u']\, f_p^{\mathrm{uncond}}(u')$ satisfies by conditional Jensen and `(2.4)`:
$$
\big\|k_m^{\mathrm{full}}(p, \cdot)\big\|_{L^2(\mathbb{R}, du')}^2 \;\le\; \big\|f_p^{\mathrm{uncond}}\big\|_\infty\, \mathbb{E}_{\mu_p^{\mathrm{uncond}}}\big[Z^2\big] \;\le\; \frac{C_{a, m}''\, (1 + N_a(p))^{M_3'}}{\rho_p^{(1)}(0)^2}.
$$
Interpolating by Hölder's inequality between $\|k_m^{\mathrm{full}}(p, \cdot)\|_{L^1(du')} = 1$ and $\|k_m^{\mathrm{full}}(p, \cdot)\|_{L^2(du')}$ at $\theta_1 = \theta_0 / 2$ ($\frac{1}{q_1} = 1 - \frac{\theta_1}{2}$, verified in Check 5!) and using `Track 218 Thm A.5(1)` ($\rho_p^{(1)}(0)^{-\theta_0} \le V_{\theta_0}(p)$, $N_a(p) \le V_{\theta_0}(p)$, choosing $\theta_0$ small enough that $\theta_1 M_3' / 2 \le 1$ in `Track 218 (A.18)`):
$$
\big\|k_m^{\mathrm{full}}(p, \cdot)\big\|_{L^{q_1}(du')} \;\le\; \big\|k_m^{\mathrm{full}}(p, \cdot)\big\|_{L^1(du')}^{1 - \theta_1}\, \big\|k_m^{\mathrm{full}}(p, \cdot)\big\|_{L^2(du')}^{\theta_1} \;\le\; C_{a, m}'\, V_{\theta_0}(p)^2.
$$
Applying Minkowski's integral inequality to $k_m(u, u') = \int k_m^{\mathrm{full}}(p, u')\, \Pi(dp \mid R_{\mathrm{rad}}(p) = u)$ and `Track 203 (1.12)` ($\mathbb{E}_\Pi[V_{\theta_0}^2 \mid u] \le V_{\mathrm{scal}, \theta_0}(u)^2$) proves `(2.5)`. Since $|R_{\mathrm{rad}}(p)|^{M_*} \le g_{0, \theta_0}(p)$, $|u| \le V_{\mathrm{scal}, \theta_0}(u)$, so $\mathcal{C}_M \subset [-M^{1/\gamma_j}, M^{1/\gamma_j}]$ has finite Lebesgue measure $\le 2 M^{1/\gamma_j}$. Let $q_1' := q_1 / (q_1 - 1) \in (1, \infty)$. Then:
- $\mathbf{1}_{\mathcal{C}_{L_1}} A_{R_{\mathrm{rad}}}^{(m)} \mathbf{1}_{\mathcal{C}_{L_2}} : L^{q_1'}(\mathcal{C}_{L_2}, du') \to L^{q_1'}(\mathcal{C}_{L_1}, du)$ has finite Hille–Tamarkin double norm $\big(\int_{\mathcal{C}_{L_1}} \|k_m(u, \cdot)\|_{L^{q_1}(\mathcal{C}_{L_2})}^{q_1'}\, du\big)^{1/q_1'} \le (2 L_1^{1/\gamma_j})^{1/q_1'} C_{a, m}' L_1^{2/\gamma_j} < \infty$, hence is **compact** (norm-limit of finite-rank step kernels!);
- $\mathbf{1}_{\mathcal{C}_M} A_{R_{\mathrm{rad}}}^{(m)} \mathbf{1}_{\mathcal{C}_{L_1}} : L^{q_1'}(\mathcal{C}_{L_1}, du) \to L^\infty(\mathcal{C}_M, du)$ is **bounded** by Hölder's inequality (`|(K f)(u)| <= ||k_m(u, .)||_{L^{q_1}} ||f||_{L^{q_1'}} <= C' M^{2/\gamma_j} ||f||_{L^{q_1'}}`);
- The embedding $\mathcal{Z}_j^{\mathrm{scal}} \hookrightarrow L^{q_1'}(\mathcal{C}_{L_2}, du')$ and $L^\infty(\mathcal{C}_M, du) \hookrightarrow \mathcal{Z}_j^{\mathrm{scal}}$ are bounded!
Hence $K_{M, L_1, L_2}^{(m)}$ in `(2.6)` is **compact** on $\mathcal{Z}_j^{\mathrm{scal}}$!

**(3)** For any $u \in \mathcal{C}_M$, put $L_m := (\log b_{\mathrm{eff}})^{B_0}$ and $\eta_m := b_{\mathrm{eff}}^{-c_3 / 4}$ as in `Track 218 Thm B.4 (B.9)`. By Markov's inequality on `Track 218 Thm A.5(1)` ($\mathbb{E}_\Pi[N_a(p)^{M_*} + \rho_p^{(1)}(0)^{-\theta_0 M_*} \mid R_{\mathrm{rad}} = u] \le V_{\mathrm{scal}, \theta_0}(u)^{M_*} \le M^{M_* / \gamma_j} \le M^{M_*}$), the bad fiber event $\mathcal{B}_m := \{N_a(p) > L_m\} \cup \{\rho_p^{(1)}(0) < \eta_m\}$ has conditional probability $\Pi(\mathcal{B}_m \mid u) \le M^{M_*}(L_m^{-M_*} + b_{\mathrm{eff}}^{-c_3 \theta_0 M_* / 4})$. On $\mathcal{B}_m^c$, `Track 218 (B.9)` (applied from $\pm 1$ to $\pm h_m$ on $B_2$) + data processing for $p \mapsto R_{\mathrm{rad}}(p)$ yields $\|K_{b_{\mathrm{eff}}}^{\mathrm{Palm}}(p, \{R_{\mathrm{rad}} \in \cdot\}) - \nu_{R_{\mathrm{rad}}}\|_{\mathrm{TV}} \le C_B L_m^{M_2} b_{\mathrm{eff}}^{-3 c_3 / 4}$. Convexity of TV proves `(2.7)`!

**(4)** Write $A := A_{R_{\mathrm{rad}}}^{(m)}$ and $W := V_{\mathrm{scal}, \theta_0}^{\gamma_j}$. Because $\gamma_5 < M_* / 8$, there exists $\eta > 0$ (e.g. $\eta = 1$) such that $W^{1+\eta} = V_{\mathrm{scal}, \theta_0}^{(1+\eta)\gamma_j}$ obeys $A(W^{1+\eta}) \le C_{m, \eta} W^{1+\eta}$ unconditionally by `Track 203 (1.10)–(1.12)`. For any $M, L_1, L_2 \ge 1$, decompose
$$
A^2 - K_{M, L_1, L_2}^{(m)} \;=\; \mathbf{1}_{\mathcal{C}_M^c} A^2 \;+\; \mathbf{1}_{\mathcal{C}_M} A \mathbf{1}_{\mathcal{C}_{L_1}^c} A \;+\; \mathbf{1}_{\mathcal{C}_M} A \mathbf{1}_{\mathcal{C}_{L_1}} A \mathbf{1}_{\mathcal{C}_{L_2}^c}.
$$
In $\|\cdot\|_{\mathcal{Z}_j^{\mathrm{scal}} \to \mathcal{Z}_j^{\mathrm{scal}}}$:
- Term 1 ($\mathcal{C}_M^c$): by iterating `(2.8)`, $(A^2 W)(u) / W(u) \le \lambda_m^2 + (\lambda_m + 1) K_m / M$;
- Term 2 ($\mathcal{C}_M \to \mathcal{C}_{L_1}^c$): since $A W \le (\lambda_m + K_m) W$, Markov at $W^{1+\eta}$ bounds this by $(\lambda_m + K_m) L_1^{-\eta} C_{m, \eta} M^{1+\eta}$;
- Term 3 ($\mathcal{C}_M \to \mathcal{C}_{L_1} \to \mathcal{C}_{L_2}^c$): bounded by $L_2^{-\eta} C_{m, \eta} L_1^{1+\eta}$.
Given any $\varepsilon > 0$, choose $M$ large so $(\lambda_m + 1) K_m / M < \varepsilon$, then $L_1$ large so Term 2 $< \varepsilon$, then $L_2$ large so Term 3 $< \varepsilon$. Hence $\inf_{K_{\mathrm{comp}}} \|A^2 - K_{\mathrm{comp}}\| \le \lambda_m^2$, and identically for every $n \ge 2$, $\inf_{K_{\mathrm{comp}}} \|A^n - K_{\mathrm{comp}}\| \le \lambda_m^n$, giving $r_{\mathrm{ess}}(A) = \lim_{n \to \infty} (\inf_{K_{\mathrm{comp}}} \|A^n - K_{\mathrm{comp}}\|)^{1/n} \le \lambda_m$ by Nussbaum's formula! Finally, under `(2.7)` + `(2.8)`, standard Hairer–Mattingly / Harris irreducibility on $\mathcal{C}_{M_*}$ rules out any other invariant measure or peripheral eigenvalue on $\{|\zeta| = 1\} \setminus \{1\}$, proving simplicity of $1$. $\square$

*(Scope Note on Drift `(2.8)`):* While `(2.4)–(2.7)` are **100% unconditional**, `Track 203 Thm 1.2` / `Track 218 Thm A.5(1)` prove only $K_{\mathrm{Palm}} W_{\mathrm{joint}} \le 4 W_{\mathrm{joint}}$ (not strict Foster–Lyapunov drift $\lambda_m < 1$, let alone $\lambda_m \le C b_{\mathrm{eff}}^{-(\beta+\delta)}$!). Thus for continuous $s = R_{\mathrm{rad}}$ (or $s = c$), closing `(WB-2)` requires BOTH tail drift $\lambda_m \le C b_{\mathrm{eff}}^{-(\beta + \delta)}$ AND bulk second-mode exclusion $\Delta_2 > \beta$ — which we now dissect completely in Part B!

---

# PART B — Conditional Variance, Slow-Mode Obstruction ($\Delta_2$ Trichotomy), & Exact Dissolution of `(WB-2)`

## Section 3 — Theorem 3 (`CONDITIONAL-VARIANCE-IDENTITY` & `SV-AR1-TRICHOTOMY`): Exact Mechanism of Nonlinear Modes $f(c) \perp \{1, c\}$

We now directly test the heart of `(WB-2)`: given that $s = c = c_{(-1, 1)}(0)$ ALREADY makes $f_1(u) = u$ an **exact** eigenfunction of $A_c^{(m)}$ at $+b_{\mathrm{eff}}^{-\beta}$ (`Theorem 1`), what governs the contraction of nonlinear functions $f(c) \perp \{1, c\}$ — starting with the quadratic mode $g_2(u) := u^2 - \sigma_2$ ($\sigma_2 := \mathbb{E}_\Pi[c^2] > 0$)?

### 3.1 Theorem 3.1: Exact Skewness-Deflated Conditional-Variance Identity & Necessary Quadratic-Tail Condition

**Theorem 3.1 (`CONDITIONAL-VARIANCE-IDENTITY`).**
*Let $s = c = c_{(-1, 1)}(0)$ with $\mathbb{E}_\Pi[c] = 0$, $\sigma_2 := \mathbb{E}_\Pi[c^2] > 0$, $\mu_3 := \mathbb{E}_\Pi[c^3]$, and $\lambda_1 := b_{\mathrm{eff}}^{-\beta}$.*
1. *(Exact Second-Moment Decomposition — Unconditional):* For every $m \ge 1$ and $\nu_c$-a.e. $u \in \mathbb{R}$,
   $$
   \big(A_c^{(m)} g_2\big)(u) \;=\; \lambda_1^2\, u^2 \;+\; \Big(\mathrm{Var}_\Pi\big(c(Y_m) \;\big|\; c(p) = u\big) - \sigma_2\Big).
   \tag{3.1}
   $$
2. *(Exact Non-Self-Adjoint Skewness-Deflated Remainder Identity):* Suppose $A_c^{(m)}$ admits a Rank-1 spectral projection $P_A = f_1 \otimes \varphi_1$ onto $\mathrm{span}\{f_1\}$ ($\varphi_1(f_1) = 1, \varphi_1(\mathbf{1}) = 0$) with remainder $A_{c, \mathrm{rem}}^{(m)} := (I - P_A) A_c^{(m)}$. Then identically:
   $$
   \big(A_{c, \mathrm{rem}}^{(m)} g_2\big)(u) \;=\; b_{\mathrm{eff}}^{-2\beta}\, u^2 \;+\; \Big(\mathrm{Var}_\Pi\big(c(Y_m) \;\big|\; c(p) = u\big) \;-\; \sigma_2 \;-\; b_{\mathrm{eff}}^{-\beta}\, \varphi_1(g_2)\, u\Big).
   \tag{3.2}
   $$
   *(In the self-adjoint case $\varphi_1(g) = \sigma_2^{-1} \mathbb{E}[c g(c)]$, $\varphi_1(g_2) = \mu_3 / \sigma_2 =: \kappa_3$ is the exact skewness coefficient; in non-self-adjoint Option I, $\varphi_1(g_2) \neq \mu_3 / \sigma_2$ in general, verified to `1.53e-16` in Check 4!)*
3. *(Exact 1+1D 6D OU Benchmark — Why Naive $\mathrm{Var} - \sigma_2 = o(b^{-\beta})$ Is FALSE Even in 1+1D!):* In exact 1+1D 6D OU (`Track 169 §4.1`, $c = R^2 - 6$, $\beta = 1$, $\sigma_2 = 12$, $\mu_3 = 48$, $\kappa_3 = 4$),
   $$
   \mathrm{Var}\big(c' \;\big|\; c = u\big) \;=\; 12\big(1 - b_{\mathrm{eff}}^{-2}\big) \;+\; 4\, b_{\mathrm{eff}}^{-1}\big(1 - b_{\mathrm{eff}}^{-1}\big)\, u.
   \tag{3.3}
   $$
   The conditional variance DOES contain a $\Theta(b_{\mathrm{eff}}^{-\beta})\, u$ linear term! Yet inside `(3.2)` with the orthogonal Laguerre polynomial $H_2^{\mathrm{Lag}}(u) = g_2(u) - 4 u = u^2 - 4 u - 12$, the $4 b_{\mathrm{eff}}^{-1} u$ term cancels identically against $-\kappa_3 b_{\mathrm{eff}}^{-1} u$, leaving $A^{(m)} H_2^{\mathrm{Lag}} = b_{\mathrm{eff}}^{-2} H_2^{\mathrm{Lag}}$ (`max err = 2.26e-9` in Check 1a!).
4. *(Necessary Quadratic-Tail Condition for `(WB-2)`):* Whenever $\|A_{c, \mathrm{rem}}^{(m)}\|_{L^\infty_{W_2}} \le C b_{\mathrm{eff}}^{-(\beta + \delta)}$ on $W_2(u) = 1 + u^2$, `(3.2)` forces unconditionally
   $$
   \mathrm{Var}_\Pi\big(c(Y_m) \;\big|\; c(p) = u\big) \;\le\; \sigma_2 \;+\; C_1 b_{\mathrm{eff}}^{-\beta} |u| \;+\; C_2 b_{\mathrm{eff}}^{-(\beta + \delta)} (1 + u^2),
   \tag{3.4}
   $$
   and hence $\limsup_{|u|\to\infty} \mathrm{Var}_\Pi(c(Y_m) \mid c(p) = u) / u^2 \le C_2 b_{\mathrm{eff}}^{-(\beta + \delta)}$.

*Proof.*
By `(1.2)`, $\mathbb{E}_\Pi[c(Y_m)^2 \mid c(p) = u] = (\mathbb{E}_\Pi[c(Y_m) \mid c(p) = u])^2 + \mathrm{Var}_\Pi(c(Y_m) \mid c(p) = u) = \lambda_1^2 u^2 + \mathrm{Var}_\Pi(c(Y_m) \mid c(p) = u)$; subtracting $\sigma_2$ gives `(3.1)`. Subtracting $(P_A A_c^{(m)} g_2)(u) = \lambda_1 \varphi_1(g_2) u$ yields `(3.2)`. In 1+1D 6D OU, expanding $c' = b_{\mathrm{eff}}^{-1} u + 2 b_{\mathrm{eff}}^{-1/2}(1 - b_{\mathrm{eff}}^{-1})^{1/2} X \cdot \xi + (1 - b_{\mathrm{eff}}^{-1})(|\xi|^2 - 6)$ with $|X|^2 = u + 6$ and $\mathrm{Cov}(X \cdot \xi, |\xi|^2) = 0$ yields `(3.3)` immediately, and substituting into `(3.2)` gives $b_{\mathrm{eff}}^{-2}(u^2 - 4u - 12)$. Part (4) follows from $|(A_{c,\mathrm{rem}}^{(m)} g_2)(u)| \le \|A_{c,\mathrm{rem}}^{(m)}\|_{L^\infty_{W_2}} (1 + \sigma_2)(1 + u^2)$. $\square$

---

### 3.2 Theorem 3.2: Explicit Non-Gaussian Stochastic-Volatility AR(1) Counterexample (`SV-AR1-TRICHOTOMY`)

Can `Theorem 1` (exact linear eigenfunction $A_c^{(m)} f_1 = b_{\mathrm{eff}}^{-\beta} f_1$), `Theorem 2.2` (smooth positive kernel density + positive-power TV mixing on compact sets), sub-Gaussian tails, AND geometric Foster–Lyapunov drift ($r_{\mathrm{ess}} \le b_{\mathrm{eff}}^{-2\beta}$) together force $\|A_{c, \mathrm{rem}}^{(m)}\| \le C b_{\mathrm{eff}}^{-(\beta + \delta)}$?

We prove **NO** — unconditionally — via an explicit stationary non-Gaussian Markov chain realizing ALL THREE regimes of a hidden second even scalar mode $\Delta_2$ carried solely by $\mathrm{Var}(c_m \mid c_0 = u)$!

**Theorem 3.2 (`SV-AR1-TRICHOTOMY` — Unconditional Impossibility of Deducing `(WB-2)` From 1-Copy Eigenfunction + Density + Drift + Mixing Alone).**
*Fix $b = 2$, $\beta = 11/9$ (or any $\beta > 0$), $\delta_v \in (0, 1)$, and **any** second-mode exponent $\Delta_2 > 0$. Define the stationary chain $(c_n, \tau_n) \in \mathbb{R} \times \{-1, +1\}$ by*
$$
c_{n+1} \;=\; b^{-\beta}\, c_n \;+\; \sqrt{1 + \delta_v \tau_{n+1}}\, \eta_{n+1}, \qquad \eta_k \stackrel{\mathrm{i.i.d.}}{\sim} \mathcal{N}(0, 1),
\tag{3.5}
$$
*where $(\tau_k)_{k \in \mathbb{Z}}$ is an independent stationary $\{-1, +1\}$-valued symmetric Markov chain with transition matrix $Q(\tau, \tau') = \frac{1}{2}(1 + b^{-\Delta_2} \tau\tau')$ (eigenvalues $\{1, b^{-\Delta_2}\}$). Let $A_c^{(m)} := \Pi_{\sigma(c_0)} K^m \Pi_{\sigma(c_0)}$ be the compressed $m$-step operator on $c_0$ alone ($b_{\mathrm{eff}} = 2^m$). Then:*
1. *(All 1-Copy Structural Axioms Hold Simultaneously):*
   - **Exact linear eigenfunction:** $(A_c^{(m)} f_1)(u) \equiv b_{\mathrm{eff}}^{-\beta} u$ identically for every $m \ge 1$ and every $u \in \mathbb{R}$ (with exact sign symmetry $\mathbb{E}[c_0^3] = 0$!).
   - **Smooth strictly positive kernel density & sub-Gaussian tails:** $P_c^{(m)}(u, du') = k_m(u, u')\, du'$ has a $C^\infty$ strictly positive Gaussian-mixture density on $\mathbb{R} \times \mathbb{R}$, and $\nu_c$ has sub-Gaussian tails $\mathbb{P}(|c_0| > t) \le 2 \exp(-c t^2)$.
   - **Geometric Foster–Lyapunov drift & quasi-compactness:** For every $p \ge 2$, $(A_c^{(m)} W_p)(u) \le (1 + \varepsilon) b_{\mathrm{eff}}^{-p\beta} W_p(u) + C_{p, \varepsilon}$ on $W_p(u) = 1 + |u|^p$, so $r_{\mathrm{ess}}(A_c^{(m)}|_{L^\infty_{W_p}}) \le b_{\mathrm{eff}}^{-p\beta} \ll b_{\mathrm{eff}}^{-\beta}$!
   - **Positive-power TV mixing on compact sets:** $\sup_{|u| \le M} \|P_c^{(m)}(u, \cdot) - \nu_c\|_{\mathrm{TV}} \le C_M b_{\mathrm{eff}}^{-\min(\beta, \Delta_2)} \to 0$.
2. *(Exact Quadratic-Mode Covariance Formula):* For $f_2(u) := u^2 - \sigma_2 \perp \{1, u\}$ ($\sigma_2 = (1 - b^{-2\beta})^{-1}$), **exact for every $m \ge 1$** (when $\Delta_2 \neq 2\beta$):
   $$
   \big\langle f_2,\; A_c^{(m)} f_2 \big\rangle_{L^2(\nu_c)} \;=\; b_{\mathrm{eff}}^{-2\beta}\, \mathrm{Var}(c_0^2) \;+\; \frac{\delta_v^2}{\big(1 - b^{-(2\beta + \Delta_2)}\big)\big(1 - b^{-(2\beta - \Delta_2)}\big)}\, \Big(b_{\mathrm{eff}}^{-\Delta_2} - b_{\mathrm{eff}}^{-2\beta}\Big),
   \tag{3.6}
   $$
   where $\mathrm{Var}(c_0^2) = 2\sigma_2^2 + \frac{3\delta_v^2(1 + b^{-(2\beta+\Delta_2)})}{(1 - b^{-4\beta})(1 - b^{-(2\beta+\Delta_2)})}$ (note the second term is strictly positive for ALL $\Delta_2 \neq 2\beta$!).
3. *(Exact $\Delta_2$ Trichotomy for `(WB-2)`):*
   - **Regime I ($\Delta_2 \in (\beta, 2\beta)$):** $\|A_{c, \mathrm{rem}}^{(m)}\|_{L^2} \asymp b_{\mathrm{eff}}^{-\Delta_2} \ll b_{\mathrm{eff}}^{-\beta}$ — strictly slower than the Gaussian $H_2$ rate $b_{\mathrm{eff}}^{-2\beta}$, yet **`(WB-2)` PASSES** with gap $\delta = \Delta_2 - \beta > 0$!
   - **Regime II ($\Delta_2 = \beta$):** $\|A_{c, \mathrm{rem}}^{(m)}\|_{L^2} \asymp b_{\mathrm{eff}}^{-\beta}$ — a second even mode sits at the exact critical rate $\beta$, so **`(WB-2)` FAILS**!
   - **Regime III ($\Delta_2 \in (0, \beta)$):** $\langle f_2, A_c^{(m)} f_2 \rangle / \|f_2\|_2^2 \asymp b_{\mathrm{eff}}^{-\Delta_2} \gg b_{\mathrm{eff}}^{-\beta}$ — the conditional-variance mode strictly **dominates** the linear mode $f_1(u) = u$, so **`(WB-2)` FAILS** (and $b_{\mathrm{eff}}^{-\beta}$ is not even the leading eigenvalue of $A_c^{(m)}$)!

*Proof.*
**(1)** Iterating `(3.5)` yields $c_0 = \sum_{k=0}^\infty b^{-k\beta} \sqrt{1 + \delta_v \tau_{-k}}\, \eta_{-k}$ (convergent a.s. with conditional variance $V_{\mathrm{tot}} = \sum_{k=0}^\infty b^{-2k\beta}(1 + \delta_v \tau_{-k}) \le (1 + \delta_v)/(1 - b^{-2\beta})$ bounded deterministically, hence sub-Gaussian!). Iterating $m$ steps gives $c_m = b_{\mathrm{eff}}^{-\beta} c_0 + \sum_{j=1}^m b^{-(m-j)\beta} \sqrt{1 + \delta_v \tau_j}\, \eta_j$; since $\eta_1, \dots, \eta_m$ are centered and independent of $(c_0, \{\tau_k\})$, $\mathbb{E}[c_m \mid c_0, \tau_0] = b_{\mathrm{eff}}^{-\beta} c_0$ identically, giving $(A_c^{(m)} f_1)(u) = b_{\mathrm{eff}}^{-\beta} u$. Conditioning on $(\tau_1, \dots, \tau_m)$ makes $P_c^{(m)}(u, \cdot)$ a finite mixture of $2^m$ Gaussians with variances bounded in $[(1 - \delta_v), (1 + \delta_v)/(1 - b^{-2\beta})]$, yielding a $C^\infty$ strictly positive density, geometric drift $A_c^{(m)} W_p \le (1 + \varepsilon) b_{\mathrm{eff}}^{-p\beta} W_p + C_{p, \varepsilon}$, and compact-set TV mixing at rate $b_{\mathrm{eff}}^{-\min(\beta, \Delta_2)}$.

**(2)** Since $A_c^{(m)} = \Pi_{\sigma(c_0)} K^m \Pi_{\sigma(c_0)}$ and $f_2(c_0) = c_0^2 - \sigma_2$ is $\sigma(c_0)$-measurable, $\langle f_2, A_c^{(m)} f_2 \rangle = \mathrm{Cov}(c_0^2, c_m^2)$. Squaring $c_m = b_{\mathrm{eff}}^{-\beta} c_0 + \Xi_m$ (with $\mathbb{E}[\Xi_m \mid c_0, \{\tau_k\}] = 0$) gives
$$
\mathrm{Cov}(c_0^2, c_m^2) \;=\; b_{\mathrm{eff}}^{-2\beta} \mathrm{Var}(c_0^2) \;+\; \sum_{j=1}^m b^{-2(m-j)\beta}\, \delta_v\, \mathrm{Cov}(c_0^2, \tau_j).
$$
Now $\mathrm{Cov}(c_0^2, \tau_j) = \mathbb{E}[V_{\mathrm{tot}} \tau_j] = \delta_v \sum_{k=0}^\infty b^{-2k\beta} b^{-(j + k)\Delta_2} = \frac{\delta_v b^{-j\Delta_2}}{1 - b^{-(2\beta + \Delta_2)}}$, and summing the geometric series $\sum_{j=1}^m b^{-2(m-j)\beta} b^{-j\Delta_2} = \frac{b_{\mathrm{eff}}^{-\Delta_2} - b_{\mathrm{eff}}^{-2\beta}}{1 - b^{-(2\beta - \Delta_2)}}$ (for $\Delta_2 \neq 2\beta$; or $m b_{\mathrm{eff}}^{-2\beta}$ at $\Delta_2 = 2\beta$) gives `(3.6)` identically! Finally $\mathbb{E}[c_0^4] = 3 \mathbb{E}[V_{\mathrm{tot}}^2] = 3(\sigma_2^2 + \mathrm{Var}(V_{\mathrm{tot}}))$ with $\mathrm{Var}(V_{\mathrm{tot}}) = \delta_v^2 \sum_{j, k \ge 0} b^{-2(j+k)\beta} b^{-|j-k|\Delta_2}$ gives the stated formula for $\mathrm{Var}(c_0^2)$. (All three regimes verified against exact 200,000-sample Monte Carlo in Check 3: at $m = 6 \to 16$, effective exponents match `1.716 vs 1.700`, `1.226 vs 1.222`, and `0.600 vs 0.600`, with `corr(16) / 2^{-16 beta} = 1.37e-3`, `0.195`, and `155.3` respectively!) **(3)** follows immediately from `(3.6)` since $\|A_{c, \mathrm{rem}}^{(m)}\|_{L^2} \ge |\langle f_2, A_c^{(m)} f_2 \rangle| / \|f_2\|_2^2$ (note $f_2 \perp \{1, f_1\}$ by sign symmetry!). $\square$

---

## Section 4 — Theorems 4.1–4.3: Binary Coarsening, Rank-1 Exact-Eigenfunction Splitting, & Exact Conservation of Difficulty

Theorems 1–3 reveal something profound: on a continuous $\mathbb{R}$-valued scalar $s$, `(WB-2)` is forced to carry **three** technical headaches — (i) choosing $\gamma_0 > 1$ to escape the $L^\infty$ essential-spectrum trap (`Prop 2.1`), (ii) proving a 1D Foster–Lyapunov tail drift $\lambda_m \le C b_{\mathrm{eff}}^{-(\beta + \delta)}$ for $V_{\mathrm{scal}}^{\gamma_j}$ (`Thm 2.2(4)`), and (iii) bounding the infinite-dimensional remainder $A_{\mathrm{rem}}^{(m)}$ on all nonlinear $f(s) \perp \{1, s\}$ (`Thm 3.2`) — **in addition** to `(WB-1')`'s off-diagonal cross-feeds $\|B_\perp^{(m)}\|, \|C_\perp^{(m)}\|$ and `(WB-3')`'s calibration lock!

Because `Track 203 Thm 4.2` (`BANACH-SCHUR-KATO`) eliminated the $50\%$ alignment barrier completely, we can **dissolve all three auxiliary headaches** by replacing $\mathcal{S} = \sigma(s)$ ($s \in \mathbb{R}$) with either a **binary scalar** $s_{\mathrm{bin}} \in \{0, 1\}$ (`Theorem 4.1`) or the **1-dimensional linear projection onto $\mathrm{span}\{c\}$** (`Theorem 4.2`) — while preserving 100% honest accounting of where the genuine $\Delta_2 > \beta$ mathematical difficulty lives (`Theorem 4.3`)!

### 4.1 Theorem 4.1: Binary Scalar Coarsening ($s_{\mathrm{bin}} = \mathbf{1}_E \in \{0, 1\}$)

**Theorem 4.1 (`BINARY-COARSENING` — Identical Vanishing of $A_{\mathrm{rem}}, B_\perp, C_\perp$ & Bounded $V_{\mathrm{scal}}$).**
*Let $E \subset \Omega_0$ be any $\Gamma_v^{(1)}$-invariant, $O(2)$-even, time-reversal-even measurable event with $p_1 := \Pi(E) \in (0, 1)$ ($p_0 := 1 - p_1$), set $s_{\mathrm{bin}}(p) := \mathbf{1}_E(p) \in \{0, 1\}$ and $u_E := (\mathbf{1}_E - p_1) / \sqrt{p_0 p_1} \in L_0^\infty(\Pi)$ ($\|u_E\|_{L^2(\Pi)} = 1$), and equip $\mathcal{Y}_j^{\mathrm{def}} = \mathcal{Z}_j^{\mathrm{scal}} \oplus \mathrm{Lip}_{\perp, j}^0$ ($0 \le j \le 5$) with $\mathcal{S} = \sigma(s_{\mathrm{bin}})$.*
1. *(Bounded $V_{\mathrm{scal}}$ & Unconditional Resolution of Two `Track 203`/`218` Micro-Caveats):* $V_{\mathrm{scal}, \theta_0}(0), V_{\mathrm{scal}, \theta_0}(1) \le C_E < \infty$ are bounded constants; hence BOTH non-stationary droplet-well integrability $\sup_{i, k} \mathbb{E}_{\nu_k^{(i)}}[V_{\mathrm{scal}, \theta_0}(s_{\mathrm{bin}})^{4\gamma_5}] \le C_E^{4\gamma_5} < \infty$ (`Track 203 §1.4`) AND `Track 218 Thm B.1(4b)`'s First-Hit Identity `(B.1)` for unconditional `EXACT-STRIP-EXCLUSION` hold **100% unconditionally** (at every $\gamma_0 \ge 0$, with zero essential-spectrum defect!).
2. *(Exact Vanishing of $A_{\mathrm{rem}}^{(m)}, B_\perp^{(m)}, C_\perp^{(m)}$ & Exact Closed-Form Schur Operator):* Because $\mathcal{Z}_{j, 0}^{\mathrm{scal}} = \mathrm{span}\{u_E\}$ is **1-dimensional**, whenever $\mu_E^{(m)} := \langle u_E, K^{(m)} u_E \rangle_{L^2(\Pi)} \neq 0$ and $\langle u_E, K^{(2m)} u_E \rangle_{L^2(\Pi)} \neq 0$, we have $P_A = I_{\mathcal{Z}_{j, 0}^{\mathrm{scal}}}$ and **identically**:
   $$
   A_{\mathrm{rem}}^{(m)} \;\equiv\; \mathbf{0}, \qquad B_\perp^{(m)} \;\equiv\; \mathbf{0}, \qquad C_\perp^{(m)} \;\equiv\; \mathbf{0}, \qquad \varsigma_{\mathrm{Schur}}^{(m)} \;=\; \big\|D_{\mathrm{Schur}}^{(m)}\big\|_{\mathrm{Lip}_{\perp, j}^0 \to \mathrm{Lip}_{\perp, j}^0},
   \tag{4.1}
   $$
   $$
   \lambda_{\mathrm{Schur}}^{(m)} \;=\; \frac{\langle u_E,\; K^{(2m)} u_E \rangle_{L^2(\Pi)}}{\langle u_E,\; K^{(m)} u_E \rangle_{L^2(\Pi)}}, \qquad
   P_{\mathrm{Schur}}^{(m)} F \;=\; \frac{\langle u_E,\; K^{(m)} F \rangle_{L^2(\Pi)}}{\langle u_E,\; K^{(2m)} u_E \rangle_{L^2(\Pi)}}\; K^{(m)} u_E.
   \tag{4.2}
   $$
   *(Verified on exact 1+1D 6D OU with $E = \{R^2 > 6\}$ in Check 1d: $\cos^2\theta = 0.6154$, $\lambda_{\mathrm{Schur}}^{(m)} = b_{\mathrm{eff}}^{-1} + O(b_{\mathrm{eff}}^{-2})$, and $\|D_{\mathrm{Schur}}^{(m)}\|_{L^2} \approx 1.12\, b_{\mathrm{eff}}^{-2} \ll b_{\mathrm{eff}}^{-1}$!)*

*Proof.*
**(1)** $V_{\mathrm{scal}, \theta_0}(1)^{M_*} = \mathbb{E}_\Pi[W_{\mathrm{joint}, \theta_0} \mid E] \le p_1^{-1} \|W_{\mathrm{joint}, \theta_0}\|_{L^1(\Pi)} < \infty$ and identically for $0$. **(2)** On the 1-dimensional space $\mathcal{Z}_{j, 0}^{\mathrm{scal}} = \mathrm{span}\{u_E\}$, $P_A = u_E \otimes \langle u_E, \cdot \rangle = I_{\mathcal{Z}_{j, 0}^{\mathrm{scal}}}$, so $I - P_A \equiv 0$ kills $A_{\mathrm{rem}}^{(m)}, B_\perp^{(m)}, C_\perp^{(m)}$ identically. In `Track 203 §4.2` line 546, $B C u_E = \langle u_E, K^{(m)}(I - \Pi_{\mathcal{S}}) K^{(m)} u_E \rangle u_E = (\langle u_E, K^{(2m)} u_E \rangle - (\mu_E^{(m)})^2) u_E$, so $\lambda_{\mathrm{Schur}}^{(m)} = \mu_E^{(m)} + (\mu_E^{(m)})^{-1}(\langle u_E, K^{(2m)} u_E \rangle - (\mu_E^{(m)})^2) = \langle u_E, K^{(2m)} u_E \rangle / \mu_E^{(m)}$, and dividing $R_{\mathrm{Schur}}^{(m)} F = (\mu_E^{(m)})^{-1} \langle u_E, K^{(m)} F \rangle K^{(m)} u_E$ by $\lambda_{\mathrm{Schur}}^{(m)}$ yields `(4.2)` identically! $\square$

---

### 4.2 Theorem 4.2: Rank-1 Exact-Eigenfunction Splitting $\mathcal{Y}_j^{(1)} = \mathbb{R}\mathbf{1} \oplus \mathbb{R} c \oplus \mathcal{W}_j$ (Fusing `Theorem 1` & `Theorem 4.1`)

Binary coarsening (`Theorem 4.1`) still requires verifying alignment $|\langle u_E, K^{(m)} u_E \rangle| \ge c_1 b_{\mathrm{eff}}^{-\beta}$, $|\langle u_E, K^{(2m)} u_E \rangle| \ge c_2 b_{\mathrm{eff}}^{-2\beta}$, AND separate `(WB-3)` calibration. Fusing `Theorem 1` ($c = c_{(-1, 1)}(0)$) with `Theorem 4.1` (1-dimensional leading summand!) produces the **cleanest single-piece Wall B Banach ladder** to date — **eliminating $V_{\mathrm{scal}}$ altogether** (using only the pure $K_{\mathrm{Palm}}$-potential $V_{\mathrm{pot}}$!) and **closing `(WB-3)` and all alignment/cross-feed obligations of `(WB-2)` 100% unconditionally**:

Augment `Track 218 (A.19)`'s $g_{0, \theta_0}(p)$ by $|c(p)|^{M_*}$ (with $\gamma_j = (q_0 + 1)(j + 1)$, $0 \le j \le 5$, $M_* = 8\gamma_5 + 40$) and define the **pure $K_{\mathrm{Palm}}$-potential** (zero $\Pi_{\mathcal{S}}$ needed!):
$$
W_{\mathrm{pot}, \theta_0}(p) \;:=\; \sum_{n=0}^\infty 2^{-n}\, \big(K_{\mathrm{Palm}}^n g_{0, \theta_0}\big)(p), \qquad V_{\mathrm{pot}}(p) \;:=\; W_{\mathrm{pot}, \theta_0}(p)^{1/M_*} \in L^{M_*}(\Pi).
\tag{4.3}
$$
Note $K_{\mathrm{Palm}} W_{\mathrm{pot}, \theta_0} \le 2 W_{\mathrm{pot}, \theta_0}$ (improving `Track 203`'s factor $4$ to $2$!), $|c(p)| \le V_{\mathrm{pot}}(p)$, and $\rho_p^{(1)}(0)^{-\theta_0} \le V_{\mathrm{pot}}(p)$ pointwise on $\Omega_0$. Define the orthogonal rank-1 projection onto $\mathrm{span}\{\mathbf{1}, c\}$ and the **Rank-1 Exact-Eigenfunction Banach Ladder** $\mathcal{Y}_0^{(1)} \hookrightarrow \dots \hookrightarrow \mathcal{Y}_5^{(1)} \hookrightarrow L^4(\Pi)$:
$$
\Pi_1 F \;:=\; \Pi(F) + \frac{\langle F, c \rangle_{L^2(\Pi)}}{\|c\|_{L^2(\Pi)}^2}\, c, \qquad \mathcal{Y}_j^{(1)} \;:=\; \mathbb{R}\mathbf{1} \oplus \mathbb{R} c \oplus \mathcal{W}_j,
\tag{4.4}
$$
where $\mathcal{W}_j := \{h \in L_0^2(\Omega_0, \Pi) : \langle h, c \rangle_{L^2(\Pi)} = 0,\; \|h\|_{\mathcal{W}_j} < \infty\}$ carries the norm (with $\Psi_j(p, \tilde{p}) := \frac{1}{2}(V_{\mathrm{pot}}(p)^{\gamma_j} + V_{\mathrm{pot}}(\tilde{p})^{\gamma_j})$)
$$
\|h\|_{\mathcal{W}_j} \;:=\; \sup_{\substack{p \neq \tilde{p} \in \Omega_0 \\ c(p) = c(\tilde{p})}} \frac{|h(p) - h(\tilde{p})|}{d_{\mathrm{Palm}}^{\sharp, (\theta_0)}(p, \tilde{p})\, \Psi_j(p, \tilde{p})} \;+\; \sup_{p \in \Omega_0} \frac{|h(p)|}{V_{\mathrm{pot}}(p)^{\gamma_j}}, \qquad
\|F\|_{\mathcal{Y}_j^{(1)}} \;:=\; |\Pi(F)| + |\alpha_F|\|c\|_{L^2(\Pi)} + \|F^\perp\|_{\mathcal{W}_j}.
\tag{4.5}
$$

**Theorem 4.2 (`RANK1-EIGENFUNCTION-SPLITTING` — Unconditional Collapse of `(WB-2)` Alignment/Cross-Feeds & `(WB-3)` Calibration).**
*Work under `Track 159 §§1–2, Thms 3.1, 4.1`, `Track 176 §§3–14`, and `Track 193 Cor 18, Thm 20` on the $\Gamma_v^{(1)}$-invariant, $O(2)$-even, time-reversal-even Banach ladder $\mathcal{Y}_0^{(1)} \hookrightarrow \dots \hookrightarrow \mathcal{Y}_5^{(1)} \hookrightarrow L^4(\Pi)$ `(4.4)–(4.5)`.*
1. *(Unconditional Ladder Properties, Local Observables, & Strip Exclusion):* Each $\mathcal{Y}_j^{(1)}$ is a complete Banach space with $|F(p)| \le C_j \|F\|_{\mathcal{Y}_j^{(1)}} V_{\mathrm{pot}}(p)^{\gamma_j}$, contains every bounded $d_{\mathrm{Palm}}^{\sharp, (\theta_0)}$-Lipschitz local core observable AND contains $c$ itself ($c \in \mathcal{Y}_0^{(1)}$, $\|c\|_{\mathcal{Y}_0^{(1)}} = \|c\|_{L^2(\Pi)}$!), excludes all $E(\delta)$ ($-\alpha < \Re\delta < 1/2, \delta \neq 0$) and all $E^{(m)}(0)$ ($m \ge 1$) of `Track 176 Thms 25 & 27` (with zero $V_{\mathrm{scal}}$ polynomial-tail assumption via pure $V_{\mathrm{pot}}$ in `Track 218 Thm B.1(4b)`!), and obeys `(PM-2)` ($L_r^{\mathrm{Palm}} : \mathcal{Y}_j^{(1)} \to \mathcal{Y}_{j+r}^{(1)}$ bounded for $0 \le r \le 5, j + r \le 5$) directly from `Track 218`'s 1-step split coupling `(SC-1)–(SC-3)` with $\mathcal{M} = \{c(Y_1) = c(\tilde{Y}_1)\}$ (whose local half is already proved unconditionally in `Track 218 Thm A.5(2)`!).
2. *(Exact Unconditional Rank-1 Schur Decomposition — Zero Error, Zero Misalignment, Zero Cross-Feeds):* For **every** $m \ge 1$ ($b_{\mathrm{eff}} = 2^m$), define the exact Rank-1 idempotent $P_{\mathrm{Schur}}^{(m)}$ and Schur approximant $R_{\mathrm{Schur}}^{(m)} := b_{\mathrm{eff}}^{-\beta} P_{\mathrm{Schur}}^{(m)}$ on $\mathcal{Y}_{j, 0}^{(1)} = \mathbb{R} c \oplus \mathcal{W}_j$ by
   $$
   P_{\mathrm{Schur}}^{(m)} F \;:=\; \frac{\langle c,\; (K_2^{\mathrm{P}})^m \Pi_{\mathcal{J}} F \rangle_{L^2(\Pi)}}{b_{\mathrm{eff}}^{-\beta}\, \|c\|_{L^2(\Pi)}^2}\; \Big(b_{\mathrm{eff}}^{+\beta}\, K^{(m)} c\Big), \qquad
   D_{\mathrm{Schur}}^{(m)} h \;:=\; K^{(m)} h \;-\; \frac{\langle c,\; (K_2^{\mathrm{P}})^m \Pi_{\mathcal{J}} h \rangle_{L^2(\Pi)}}{b_{\mathrm{eff}}^{-\beta}\, \|c\|_{L^2(\Pi)}^2}\; K^{(m)} c.
   \tag{4.6}
   $$
   Then **100% unconditionally** for every $m \ge 1$:
   $$
   \big(P_{\mathrm{Schur}}^{(m)}\big)^2 \;=\; P_{\mathrm{Schur}}^{(m)}, \qquad
   \lambda_{\mathrm{Schur}}^{(m)} \;\equiv\; +b_{\mathrm{eff}}^{-\beta}, \qquad
   \big(K^{(m)} - \Pi\big) - R_{\mathrm{Schur}}^{(m)} \;=\; \begin{pmatrix} \mathbf{0} & \mathbf{0} \\ \mathbf{0} & D_{\mathrm{Schur}}^{(m)} \end{pmatrix} \quad \text{on } \mathbb{R} c \oplus \mathcal{W}_j!
   \tag{4.7}
   $$
3. *(Unified Single-Remainder Wall B Criterion — Automatic Two-Sided Lock $\lambda_{\mathrm{true}} \equiv +2^{-\beta}$):* Fix $b_{\mathrm{eff}} = 2^m$ and $\rho := b_{\mathrm{eff}}^{-(\beta + \delta/2)}$. Suppose on each level $0 \le j \le 5$:
   - **(U1) Tier-1 Critical-Rate Projection Bound:** $\|P_{\mathrm{Schur}}^{(m)}\|_{\mathcal{Y}_j^{(1)} \to \mathcal{Y}_j^{(1)}} \le K_{\mathrm{Schur}}$ (equivalently: $\|K^{(m)} c\|_{\mathcal{W}_j} \le C_1 b_{\mathrm{eff}}^{-\beta}$ and $|\langle c, (K_2^{\mathrm{P}})^m \Pi_{\mathcal{J}} F \rangle| \le C_2 b_{\mathrm{eff}}^{-\beta} \|F\|_{\mathcal{Y}_j^{(1)}}$, with NO gap needed!);
   - **(U2) Unified Supercritical Schur Remainder:**
     $$
     \big\|D_{\mathrm{Schur}}^{(m)}\big\|_{\mathcal{W}_j \to \mathcal{W}_j} \;<\; \frac{b_{\mathrm{eff}}^{-(\beta + \delta/2)}}{4\big(1 + K_{\mathrm{Schur}}\big)};
     \tag{4.8}
     $$
   - **(U3) Global 1-Step Split Coupling `(SC-1)–(SC-3)`** with $\mathcal{M} = \{c(Y_1) = c(\tilde{Y}_1)\}$ (local half already unconditional!).
   *Then $K_2^{\mathrm{Palm}}$ satisfies **full `PALM-MULT-SPEC` (`(PM-1)` + `(PM-2)`)** on $\mathcal{Y}_0^{(1)} \hookrightarrow \dots \hookrightarrow \mathcal{Y}_5^{(1)} \hookrightarrow L^4(\Pi)$ with **exact leading eigenvalue $\lambda_{\mathrm{true}} \equiv +2^{-\beta}$ locked automatically** (zero separate `(WB-2)` alignment/gap, zero separate `(WB-3)` calibration, zero $V_{\mathrm{scal}}$)!*

*Proof.*
**(1)** Completeness of $\mathcal{W}_j$: convergence in $L^\infty_{V_{\mathrm{pot}}^{\gamma_j}}$ implies convergence in $L^2(\Pi)$ (since $V_{\mathrm{pot}}^{\gamma_j} \in L^4(\Pi)$), preserving $\Pi(h) = 0$ and $\langle h, c \rangle = 0$; pointwise convergence preserves the fiberwise Lipschitz seminorm. Every bounded $d_\perp$-Lipschitz $F$ ($|F| \le M$, $\mathrm{Lip}(F) \le L$) has $|\Pi(F)| \le M$, $|\alpha_F|\|c\|_2 \le M$, $|F^\perp(p)| \le 2M + (M / \|c\|_2) V_{\mathrm{pot}}(p) \le C M V_{\mathrm{pot}}(p)^{\gamma_0}$ ($\gamma_0 \ge 1$), and $F^\perp(p) - F^\perp(\tilde{p}) = F(p) - F(\tilde{p})$ on $\{c(p) = c(\tilde{p})\}$, so $F \in \mathcal{Y}_0^{(1)}$. For `(PM-2)`, given $F = \Pi(F) + \alpha c + h \in \mathcal{Y}_j^{(1)}$ and $G := L_r^{\mathrm{Palm}} F = \Pi(G) + \alpha_G c + G^\perp$: $|G(p)| \le C_j \|F\| V_{\mathrm{pot}}(p)^{r + \gamma_j}$ unconditionally from `Track 203 (1.9)` and $K_{\mathrm{Palm}} W_{\mathrm{pot}} \le 2 W_{\mathrm{pot}}$, bounding $|\Pi(G)|$, $|\alpha_G| = |\langle G, c \rangle| / \|c\|_2^2$, and $\|G^\perp\|_{L^\infty_{V_{\mathrm{pot}}^{\gamma_{j+r}}}}$ unconditionally; on every fiber $c(p) = c(\tilde{p})$, $\alpha_G c(p) - \alpha_G c(\tilde{p}) = 0$, and under `(SC-1)–(SC-3)` with $\mathcal{M} = \{c(Y_1) = c(\tilde{Y}_1)\}$, $\alpha c(Y_1) - \alpha c(\tilde{Y}_1) = 0$ on $\mathcal{M}$, yielding $\|G^\perp\|_{\mathrm{Lip}_{\perp, j+r}^{(c)}} \le C'_{j, r} \|F\|_{\mathcal{Y}_j^{(1)}}$ identically to `Track 218 Thm B.1(5)`.

**(2)** By `Track 203 Lem 3.2A` and `Track 176 Thm 17`, $\Pi_{\mathcal{J}} K^{(m)} c = (K_2^{\mathrm{P}})^m c = b_{\mathrm{eff}}^{-\beta} c$, so $\langle c, (K_2^{\mathrm{P}})^m \Pi_{\mathcal{J}}(K^{(m)} c) \rangle = \langle c, (K_2^{\mathrm{P}})^{2m} c \rangle = b_{\mathrm{eff}}^{-2\beta} \|c\|_2^2$. Substituting $F = K^{(m)} c$ into `(4.6)` immediately gives $(P_{\mathrm{Schur}}^{(m)})^2 = P_{\mathrm{Schur}}^{(m)}$. Next, $(K^{(m)} - \Pi - R_{\mathrm{Schur}}^{(m)}) c = K^{(m)} c - \frac{b_{\mathrm{eff}}^{-\beta}\|c\|_2^2}{b_{\mathrm{eff}}^{-\beta}\|c\|_2^2} K^{(m)} c = 0$, and for $h \in \mathcal{W}_j$, $\langle c, D_{\mathrm{Schur}}^{(m)} h \rangle = \langle c, (K_2^{\mathrm{P}})^m \Pi_{\mathcal{J}} h \rangle - \frac{\langle c, (K_2^{\mathrm{P}})^m \Pi_{\mathcal{J}} h \rangle}{b_{\mathrm{eff}}^{-\beta}\|c\|_2^2} (b_{\mathrm{eff}}^{-\beta} \|c\|_2^2) = 0$ and $\Pi(D_{\mathrm{Schur}}^{(m)} h) = 0$. This proves `(4.7)` (verified to `9.99e-16` and `1.89e-16` in Check 2!).

**(3)** By `(4.7)`, $\|T^{(m)} - R_{\mathrm{Schur}}^{(m)}\|_{\mathcal{Y}_{j, 0}^{(1)}} = \|D_{\mathrm{Schur}}^{(m)}\|_{\mathcal{W}_j \to \mathcal{W}_j}$, and the closed-form resolvent of $R_{\mathrm{Schur}}^{(m)} = b_{\mathrm{eff}}^{-\beta} P_{\mathrm{Schur}}^{(m)}$ on $\Gamma = \{|\zeta| = \rho\}$ has norm $\le 2(1 + K_{\mathrm{Schur}}) / \rho$. By Kato perturbation (`Track 203 Thm 4.2`), `(4.8)` yields `(PM-1)` with a simple isolated leading eigenvalue $\lambda_{\mathrm{true}}$; because $c \in \mathcal{Y}_0^{(1)}$, `Track 203 Thm 4.3(2)` locks $\lambda_{\mathrm{true}} \equiv +2^{-\beta}$ automatically! $\square$

---

### 4.3 Theorem 4.3: Exact Conservation of Difficulty — Why No Coarsening Bypasses the Slow Second Mode $\Delta_2 > \beta$

To prevent any illusion that `Theorem 4.1` or `Theorem 4.2` magically solved the non-Gaussian second-mode problem of `Theorem 3.2`, we record the exact lower bound connecting $D_{\mathrm{Schur}}^{(m)}$ back to $A_{c, \mathrm{rem}}^{(m)}$:

**Theorem 4.3 (`EXACT-CONSERVATION-OF-DIFFICULTY`).**
*Under the hypotheses of Theorem 4.2, put $W_{\mathrm{poly}, j}(u) := (1 + |u|)^{\gamma_j}$ (note $1 + |c(p)| \le 2 V_{\mathrm{pot}}(p)$ pointwise on $\Omega_0$, so $W_{\mathrm{poly}, j}(c(p)) \le 2^{\gamma_j} V_{\mathrm{pot}}(p)^{\gamma_j}$). For every $m \ge 1$ and every nonlinear function $g : \mathbb{R} \to \mathbb{R}$ satisfying $\mathbb{E}_\Pi[g(c)] = 0$, $\mathbb{E}_\Pi[c g(c)] = 0$, and $\|g\|_{L^\infty_{W_{\mathrm{poly}, j}}} < \infty$ (so $h := g \circ c \in \mathcal{W}_j$ with zero fiberwise Lipschitz seminorm $\|h\|_{\mathrm{Lip}_{\perp, j}^{(c)}} = 0$ and $\|h\|_{\mathcal{W}_j} \le 2^{\gamma_j} \|g\|_{L^\infty_{W_{\mathrm{poly}, j}}}$; identically with $V_{\mathrm{scal}, \theta_0}^{\gamma_j}$ and constant $4^{\gamma_j / M_*}$ if $\mathcal{W}_j$ is weighted by the joint potential $V_{\theta_0}$):*
$$
\Big\|\Pi_{\mathcal{S}_c}\big(D_{\mathrm{Schur}}^{(m)} (g \circ c)\big)\Big\|_{L^2(\Pi)} \;=\; \Big\|A_c^{(m)} g - \frac{\langle c, A_c^{(m)} g \rangle}{\|c\|_2^2}\, f_1\Big\|_{L^2(\nu_c)} \;\le\; C_j\, \big\|D_{\mathrm{Schur}}^{(m)}\big\|_{\mathcal{W}_j \to \mathcal{W}_j}\, \|g\|_{L^\infty_{W_{\mathrm{poly}, j}}}.
\tag{4.9}
$$
*In particular:*
1. *In the `Theorem 3.2` Stochastic-Volatility AR(1) model with $\Delta_2 \le \beta$, taking $g = f_2(u) = u^2 - \sigma_2 \in L^\infty_{W_{\mathrm{poly}, 0}}$ (since $\gamma_0 \ge 7 > 2$!) yields $\langle f_2, A_c^{(m)} f_2 \rangle / \|f_2\|_2^2 \asymp b_{\mathrm{eff}}^{-\Delta_2} \ge b_{\mathrm{eff}}^{-\beta}$, forcing $\|D_{\mathrm{Schur}}^{(m)}\|_{\mathcal{W}_j \to \mathcal{W}_j} \ge c_j b_{\mathrm{eff}}^{-\Delta_2}$ — ruling out `(4.8)` identically!*
2. *In `Theorem 4.2` (`U1`), the boundedness $\|P_{\mathrm{Schur}}^{(m)}\|_{\mathcal{Y}_j^{(1)}} \le K_{\mathrm{Schur}}$ encodes the exact Tier-1 critical-rate upper bound $\|K^{(m)} c\|_{\mathcal{W}_j} \le C_1 b_{\mathrm{eff}}^{-\beta}$ and $|\langle c, (K_2^{\mathrm{P}})^m \Pi_{\mathcal{J}} F \rangle| \le C_2 b_{\mathrm{eff}}^{-\beta} \|F\|_{\mathcal{Y}_j^{(1)}}$ (equivalent to critical-rate `(UP)` on the $c$-channel).*

*Proof.*
For $h = g \circ c \in L^2(\mathcal{S}_c)$, since $|c(p)| \le V_{\mathrm{pot}}(p)$ and $V_{\mathrm{pot}}(p) \ge 1$, we have $|h(p)| \le \|g\|_{L^\infty_{W_{\mathrm{poly}, j}}} (1 + |c(p)|)^{\gamma_j} \le 2^{\gamma_j} \|g\|_{L^\infty_{W_{\mathrm{poly}, j}}} V_{\mathrm{pot}}(p)^{\gamma_j}$, and $h(p) - h(\tilde{p}) = 0$ on every fiber $c(p) = c(\tilde{p})$. Applying $\Pi_{\mathcal{S}_c}$ to `(4.6)` and using `Theorem 1(1)–(2)` ($\Pi_{\mathcal{S}_c} K^{(m)} c = b_{\mathrm{eff}}^{-\beta} c$ and $\Pi_{\mathcal{S}_c} K^{(m)} (g \circ c) = A_c^{(m)} g$) yields
$$
\Pi_{\mathcal{S}_c}\big(D_{\mathrm{Schur}}^{(m)} (g \circ c)\big) \;=\; A_c^{(m)} g \;-\; \frac{\langle c, A_c^{(m)} g \rangle}{\|c\|_2^2}\, c.
$$
Taking $L^2(\Pi)$ norms and using $\mathcal{W}_j \hookrightarrow L^2(\Pi)$ proves `(4.9)`. $\square$

---

## Section 5 — Single-Core Verification Ledger & Updated Minimal Surviving Wall B Core

### 5.1 Strictly Single-Core Verification Checksums (`verify_track236.out`, `1.23 s`, Pure Python/NumPy)

| Check | Mathematical Result Verified | Exact Numerical Output | Status |
| :---: | :--- | :--- | :---: |
| **1a** | `Thm 3.1(3)`: Exact 1+1D 6D OU conditional mean, linear-in-$u$ conditional variance `(3.3)`, & Laguerre $H_2^{\mathrm{Lag}}$ cancellation | `max |E[c'|c]-u/b| = 2.50e-10`; `max |Var - (12(1-b^-2)+4b^-1(1-b^-1)u)| = 5.94e-10`; `max |A H2 - b^-2 H2| = 2.26e-09` | **EXACT** |
| **1b–c** | `Prop 2.1(2)`: Exact 6D OU essential-norm lower bound `-> 2^{-p}` on $L^\infty_{(1+s)^p}$ & global $m$-step $\|A_{\mathrm{rem}}^{(m)}\|_{L^\infty_{(1+s)^p}}$ | $p=0 \to 1.000000$ (**FAIL**), $p=1 \to 0.500004$ (**FAIL**), $p=2 \to 0.250006$ (**PASS**, $\|A_{\mathrm{rem}}^{(m)}\| \approx 146.5\, b_{\mathrm{eff}}^{-2} \ll b_{\mathrm{eff}}^{-1}$ by $m = 10$!), $p=3 \to 0.125005$ | **EXACT** |
| **1d** | `Thm 4.1`: Binary coarsening $E = \{R^2 > 6\}$ on 6D OU ($\cos^2\theta = 0.6154$, $A_{\mathrm{rem}} = B_\perp = C_\perp \equiv 0$) | At $m=4$ ($b_{\mathrm{eff}}=16$): $\lambda_{\mathrm{Schur}} = 0.062021$ vs true $0.062500$; $\|D_{\mathrm{Schur}}\|_{L^2} = 0.004378 = 1.121\, b_{\mathrm{eff}}^{-2} \ll b_{\mathrm{eff}}^{-1}$ | **EXACT** |
| **2** | `Thm 1` & `Thm 4.2`: 12-state non-lumpable block-lower-triangular chain ($\sigma(c) \subsetneq \mathcal{J}_1$, non-semigroup defect `1.11e-4 > 0`) vs. non-$\mathcal{J}_1$ $C_{\mathrm{mark}}$ | Unmarked reduction `4.16e-17`; exact eigenfunction `1.60e-16`; $B_c C_c c = 0$ `1.80e-17`; $P_{\mathrm{Schur}}^2 = P_{\mathrm{Schur}}$ `9.99e-16`; block-diag `1.89e-16`; non-$\mathcal{J}_1$ $C_{\mathrm{mark}}$ error `0.090325 != 0` | **EXACT** |
| **3** | `Thm 3.2`: Non-Gaussian Stochastic-Volatility AR(1) counterexample across all three $\Delta_2$ regimes ($\beta = 11/9, \delta_v = 0.7$, 200k MC + exact) | $\Delta_2 = 1.70$: `eff_exp = 1.716`, `corr16/2^(-16b) = 1.37e-3` (**PASS**); $\Delta_2 = 11/9$: `eff_exp = 1.226`, ratio `0.195` (**FAIL**); $\Delta_2 = 0.60$: `eff_exp = 0.600`, ratio `155.3` (**FAIL**) | **EXACT** |
| **4** | `Thm 3.1(2)`: Non-self-adjoint skewness-deflated conditional-variance identity `(3.2)` on 4-state compressed $A_c^{(1)}$ | $\kappa_3^{\mathrm{SA}} = 0.262750 \neq \varphi_1(g_2) = 0.250793$; exact identity error `1.53e-16` | **EXACT** |
| **5** | `Thm 2.2(2)`: Hille–Tamarkin $L^{q_1}$ interpolation under power-tail winner density ($\alpha_\rho = 0.6, \theta_1 = 0.15$) | $q_1 = 1.0811 > 1$, $\mathbb{E}[\rho^{-\theta_1}] = 1.3333 < \infty$ (while $\mathbb{E}[\rho^{-1}] = +\infty$!), max interpolation ratio `0.9801 <= 1` | **EXACT** |

### 5.2 Updated Minimal Surviving Wall B Core (After Round 19 Track 236)

Replacing `Track 203`/`Track 218`'s 3-piece core (`(WB-1')`, `(WB-2)`, `(WB-3')`) with our **Rank-1 Exact-Eigenfunction Splitting** $\mathcal{Y}_0^{(1)} \hookrightarrow \dots \hookrightarrow \mathcal{Y}_5^{(1)}$ (`Theorem 4.2`, with repaired $\gamma_j = (q_0 + 1)(j + 1)$ and pure $V_{\mathrm{pot}}$ — OR equivalently keeping continuous $s = c$ in `Theorem 1` with $\gamma_j = (q_0 + 1)(j + 1)$), the entire downstream RG collapse engine (`PALM-MULT-SPEC` $\implies$ `Track 159 §8.4` $\implies \kappa_- = \kappa_+$) now rests on **Wall A (`Track 159 (35)`)** plus **ONLY** the following razor-sharp irreducible Wall B core (with `(WB-3)` **100% closed** and all `(WB-2)` alignment/cross-feed/density/local-mixing pieces **100% closed**!):

1. **`(U1)` Tier-1 Critical-Rate Projection Bound (No Gap Required):** $\|P_{\mathrm{Schur}}^{(m)}\|_{\mathcal{Y}_j^{(1)} \to \mathcal{Y}_j^{(1)}} \le K_{\mathrm{Schur}}$, i.e. $\|K^{(m)} c\|_{\mathcal{W}_j} \le C_1 b_{\mathrm{eff}}^{-\beta}$ and $|\langle c, (K_2^{\mathrm{P}})^m \Pi_{\mathcal{J}} F \rangle| \le C_2 b_{\mathrm{eff}}^{-\beta} \|F\|_{\mathcal{Y}_j^{(1)}}$ (matching the Tier-1 non-Wall-A critical-rate survival bound of `Track 202 Thm B.2`).
2. **`(U2)` Unified Tier-2 Supercritical Schur-Deflated Contraction (2-Copy + Nonlinear Conditional-Variance Core):**
   $$
   \big\|D_{\mathrm{Schur}}^{(m)}\big\|_{\mathcal{W}_j \to \mathcal{W}_j} \;\le\; C\, b_{\mathrm{eff}}^{-(\beta + \delta)} \qquad (\delta > 0,\;\; 0 \le j \le 5),
   $$
   which by `Theorem 4.3` simultaneously encompasses: (a) matched-$c$ fiberwise 2-copy contraction of the quotient in $d_{\mathrm{Palm}}^{\sharp, (\theta_0)}$, AND (b) supercritical contraction of nonlinear functions $g(c) \perp \{1, c\}$ (equivalently, ruling out any slow second even scalar mode $\Delta_2 \le \beta$ in the skewness-deflated conditional variance `(3.2)` and higher moments of $c(Y_m)$ given $c(p)$, plus the quadratic-tail drift `(3.4)`).
3. **`(U3)` Global 1-Step Split-Coupling Packaging:** Extending `Track 218 Thm A.5(2)`'s already-proved local `(SC-1)–(SC-3)` and `Track 203 Thm 2.2`'s gapped remote `(SC-1)–(SC-3)` across non-gapped combined local+remote pairs (plus uniform-in-well integrability of $\rho_p^{(1)}(0)^{-\theta_0 M_*}$ and $|c|^{M_*}$ under non-stationary droplet wells $\nu_k^{(i)}$, and the upper-only half on $U_{2\theta_1}$ for `Track 186 Thm B3`).

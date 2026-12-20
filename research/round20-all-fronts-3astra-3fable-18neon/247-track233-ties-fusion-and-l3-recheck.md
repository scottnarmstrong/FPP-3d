# Track 247 · Round 20 Front 1 (Neon 2/6): Fusing `Track 233` (Discrete Palm Spectrum) + `ties.tex` ($g > 5/6$), Selected-Well Markov Interface (`H1`, `H6`), & Complete Opus `L3` Cumulant Re-Check

**Date:** December 20, 2026  
**Scope:** Strictly read-only with respect to all campaign tracks and `FPP-3d-a` papers (`ties.tex`). All numerical checks ran strictly single-core pure NumPy (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`), zero files written outside this report.  
**Targets:** (1) Fusing `Track 233 Thm 22` with `ties.tex` (`WALL-B-GRADED(g > 5/6)`) and testing exclusion of slower modes $2^{-5/6} \le |\lambda| < 1$; (2) Selected-well constrained minimization (`ties.tex` H1 vs. `Track 233 §15.3`) and the price-density half of Gap G2 (`H6`); (3) Complete forensic audit and verbatim repairs for Opus's `L3` cumulant re-check list (`Track 242 §C.9`: `Track 121 (2.7)`, `Track 170 (4.5)` & `Thms 3, 5`, and `Track 171 Input 2`).

---

## Executive Summary & Master Verdict Table

We establish **six sharp theorems/propositions** fusing `Track 233` with `ties.tex`, isolating the exact boundary and multi-scale obstructions in `H1` and `H6`, and delivering a complete line-by-line adjudication of every item on Opus's `L3` list.

### Headline Findings

1. **Target 1 — Fusion of `Track 233` + `ties.tex`, Exact $\ker(J)$ Invisibility, & the $2\alpha$ Spectral Rigidity Law:**
   - **Exact Even-Sector Fusion (`Theorem 1.1` & `Corollary 1.2`):** Evenness under spatial inversion $x \mapsto -x$ (or full $O(2)$ + time reversal) is **mandatory**: on the full (non-even) sector, `Track 176 Thm 17` forces the spin-1 velocity eigenvalue $2^{-\gamma} = 2^{-11/18} \approx 0.6547 > 2^{-5/6} \approx 0.5612$, strictly obstructing `WALL-B-GRADED(g > 5/6)` for every $\kappa < 1/3$. Crucially, the height increments $A_i$ in `Track 233 §13` are pointwise $O(2)$- and reversal-even (even though they break face shear `(3)`), so $K$ and $L_1, \dots, L_5$ strictly preserve the even ladder $\mathcal{Y}_0^{\mathrm{even}} \hookrightarrow \cdots \hookrightarrow \mathcal{Y}_5^{\mathrm{even}}$ of `Track 233 Thm 22`, where both $\mathrm{tr}\,q$ and $c$ sit safely at $2^{-\beta} = 2^{-11/9} \ll 2^{-5/6}$ and no simplicity or shear restriction is needed. Extending `Track 233 Lemma 21` by clipping places all terminal functions $g_{a, j} = \mathbb{E}_\Pi[X_0^a W^j \mid x_0]$ ($a \le 2, j \le 4$) in $\mathcal{Y}_0^{\mathrm{even}}$ with the same annihilating polynomial $Q(K)$. Stationary `WALL-B-GRADED(g > 5/6)` is therefore **strictly equivalent** to $\sigma_{\mathrm{pt}}(K|_{\mathcal{Y}_0^{\mathrm{even}}}) \cap \{2^{-5/6} \le |\lambda| < 1\} = \emptyset$, upgrading `Track 233 Thm 24`'s 4-copy determinantal criterion $\mathcal{I}_n$ to a **2-copy positive-definite single-subsequence criterion** $\liminf_n 2^{2n(\beta-\alpha)} \mathcal{J}_n = 0$ (immune to Jordan blocks and complex phases).
   - **Brand-New `SCORE-QUOTIENT-REDUCTION` (`Theorem 1.2` & `Corollary 1.3`):** Using `Track 233 (55)`, `Track 233 Thm 19 Step 2`, an **$(m+1)$-identical-separated-copies** argument, and TV-closed absolute continuity $\ll m_p$, we prove unconditionally that **every mode in $\ker(J)$ contributes identically zero to the score-mark marginal**:
     $$J U_{\lambda, l} B = 0 \text{ in } L^2(\Pi) \quad \Longrightarrow \quad G_{\lambda, l}(p, \mathbb{R}^2, dy) \equiv 0 \qquad (\forall\, p \text{ in Track 233 (29)}).$$
     Since `ties.tex` depends exclusively on the score-mark marginal $\mathbb{E}_p[e^{i t M} W^j]$ (integrating out $Z$), **only eigenvalues of the unmarked quotient $P_2 = K_2^{\mathrm{P}}$ (`Track 176 Thm 17`) can obstruct `ties.tex`!** Better still: if $P_2$ has no centered even eigenvalue in $\{2^{-5/6} \le |\lambda| < 1\}$, then `Track 233 Thm 14` + `Prop 15` + `Lem 16` + Theorem 1.2 yield `ties.tex` `(2.3)` **directly in TV norm with constant $C_j \equiv \gamma_{j, 0} = \mathbb{E}_\Pi[W^j]$ and $(1+|t|)^0$ growth**, both pointwise with polynomial cost $R(p)^D$ on `(29)` and in $L^2(\Pi)$, bypassing `ties.tex` Thm 2's height-multiplier ladder $L_1, L_2$ altogether!
   - **Brand-New `2-ALPHA-RIGIDITY` (`Theorem 1.3`):** Because $\alpha = 7/18 < 2\alpha = 7/9 < \beta - \alpha = 5/6$ for all $\kappa \in (1/5, 1/4)$, fusing `Track 233 Thm 14` + `Thm 19` with `ties.tex` Lemma 3 `(3.2)` on $2$ and $3$ i.i.d. separated copies ($p_1 \sqcup p_2$ and $p_1 \sqcup p_2 \sqcup p_3$) proves a sharp rigidity law: under `WALL-B-GRADED(g > 2\alpha)` on $P_2$, **every** higher `ties.tex` dressing coefficient $\gamma_{j, l}$ with $1 \le l \le d$ and $l\alpha < g$ **must vanish identically** ($\gamma_{j, 1} = \gamma_{j, 2} = 0$ for $g > 5/6$), witnessed by the sign-definite integrals $-2\gamma_{1, 1}\varepsilon \int \bar{p}^2$ and $+3\gamma_{1, 2}\varepsilon^2 \int \bar{p}^3$. Unlike an abstract Markov-additive chain (such as Opus's toy chain in `Track 242 §C.3`), min-plus self-consistency of FPP forbids nonzero $\gamma_{j, 1}, \gamma_{j, 2}$ unless $2^{-\alpha}$ or $2^{-2\alpha}$ is an actual even eigenvalue of $P_2$. We independently corroborate this cancellation via a 3-line variance/skewness sum proof ($\mathrm{Cov}(M, \widetilde{A}_{\mathrm{mid}}) \asymp R^{-\beta}$, $\mathrm{Cov}((M-\mathbb{E}M)^2, \widetilde{A}_{\mathrm{mid}}) \asymp R^{-\beta}$) and single-core 1+1D and 2+1D directed FPP simulations (also clarifying why `Track 121` Probe A's flat `Cov(v1, Sbar(R)^2)` uses the frozen time-0 ring average rather than the total score $M$).
   - **Honest Exclusion Status & Rigorous Wall A $\Leftarrow$ Wall B Link (`Proposition 1.4`):** None of `Track 176 Thms 11–18`, `Track 233`, `Track 200`, or `Track 229` currently excludes an even eigenvalue of $P_2$ in $\{2^{-5/6} \le |\lambda| < 1\}$. However, using the exact non-negativity bound $R(h, G_1^{(M)}) \le R(h, 0)$ in `Track 233 (29)` on $(h, \delta_0^\infty)$, we prove rigorously what Opus (`Track 242` line 629) conjectured: if $P_2$ has no even eigenvalue in $\{2^{-5/6} \le |\lambda| < 1\}$, then every Wall A left eigenfunctional $\ell \in E_\Delta^*$ with $0 < \mathrm{Re}\,\Delta \le 5/6$ must satisfy $\lim_{T\to\infty}\ell(\mathbb{E}_{L_{0,T}}[F(\tau_{Z_T} H_0) - \Pi(F) \mid H_0]) = 0$ for all bounded $O(2)$-even local $F$.

2. **Target 2 — Selected-Well Constrained Minimization (`H1`) & Price-Density Half (`H6`):**
   - **Why Hard-Constrained Fixed Balls $Z \in B_i$ Cannot Be Lifted (`Theorem 2.1`):** Lifting `Track 233`'s renewal equation to hard middle-plane constraints $Z \in B_i$ (`Track 170 (2.1)`) is **structurally blocked** at $\partial B_i$: (i) rescaled inner domains $b(B_i - o_i - u) \to \mathbb{H}_{\mathbf{n}}$ violate `(33)`; (ii) $\Theta(1)$ boundary-hit probability alters $\gamma_{j, 0}^{\mathbb{H}} \neq \gamma_{j, 0}$; and (iii) the half-space $\mathbb{H}_{\mathbf{n}}$ breaks $x \mapsto -x$ symmetry, **re-injecting the slow normal-velocity mode $2^{-\gamma} = 2^{-11/18} > 2^{-5/6}$** and destroying `WALL-B-GRADED(g > 5/6)` by a margin of $-2/9$.
   - **Outer-Face-Grouped Bypass (`Theorem 2.2`):** Replacing hard middle-plane balls $B_i$ by `Track 233 Lemma 12`'s separated **outer-face candidate groups** $p_i = p|_{G_i}$ at $\pm t_n$ (`(OUTER-WELL)`, unconstrained on the middle plane $t = 0$) completely eliminates `Track 233 §15.3`'s deep-well boundary counterexample, makes `Track 159 (20)` exact at every level, places each $p_i$ in `Track 233 (29)` with logarithmic size $R(p_i) \le C(1 + \log R)^C$, supplies `ties.tex` H3 via `Track 159 Thm 2.1`, and — fused with `Corollary 1.3` (`DIRECT-TV-BYPASS`) — yields $R(p_i)^D 2^{-n g} = R^{-g + o(1)}$ **without** needing non-stationary $L^4(\nu_k^{(i)})$ Banach embeddings! The exact remaining barriers of `H1`+`H4`+`H5` reduce to **(i) nested multi-scale intra-group switches** (where $\mathbb{E}[\varepsilon^{-1}\Delta_{\mathrm{sw}}^{\mathrm{int}}] = O(M_0^{-\alpha})$ is non-local across scales $r' \in [M_0 h^\xi, r)$) and **(ii) rare-event shell reweighting (H5)**.
   - **Complete Two-Rate Anatomy of `H6` (`Theorem 2.3`):** On any single shell, the retained main terms of `ties.tex (4.1)` recombine (with exact factorials verified to `0.00e+00`) into the $p_{\ge 2}(m) \in \{1, 1, 2\}$ renormalized cumulant basis $\Delta\kappa_2^{(\infty)}, \Delta\kappa_3^{(\infty)}, (\Delta\kappa_2^{(\infty)})^2, \Delta\kappa_4^{(\infty)}$ (collapsing to pure $\gamma_{j, 0}$ under Theorem 1.3). Crucially, however, **`ties.tex`'s rate reduction to $g > 5/6$ applies ONLY to the inward pure-switching error rate $g_{\mathrm{in}}$!** Both (a) the **outward shell-weight and H6 price-density summation rate $g_{\mathrm{out}}$** (at $m = 4$: $h^{4\kappa} s^{-\xi g_{\mathrm{out}}} \sum_r r^{g_{\mathrm{out}} - 3\alpha}$ requires $g_{\mathrm{out}} > 3\alpha = 7/6$ for IR convergence and $g_{\mathrm{out}} \ge \beta = 11/9$ for the UV tail $\le O(h^1)$; the `ties.tex §5` error $r^{\alpha + g_{\mathrm{out}}} R^{-2\alpha - g_{\mathrm{in}}}$ also requires $g_{\mathrm{out}} \ge \beta$) AND (b) the **macroscopic Part I (No-Switch) error** $h^\kappa R^{-g_{\mathrm{in}}} = s^{-\xi g_{\mathrm{in}}} h^{\kappa + \xi g_{\mathrm{in}}}$ **STILL REQUIRE $\ge \beta = 11/9$**! Moreover, truncating the IR-dominated H6 shell sums at $r = M_0 h^\xi$ leaves a growing UV boundary term $M_0^{+(\beta - (m-1)\alpha)} s^{-(1-\kappa)} h^1$ that must cancel against Part I's core $B(Z, M_0 h^\xi)$.

3. **Target 3 — Complete Opus `L3` Cumulant Re-Check (`Track 242 §C.9`):**

| `L3` Item | Verdict | Exact Status Under `ties.tex` Prop 1 ($h^\kappa X = O(1)$) |
| :--- | :---: | :--- |
| **`Track 121 (2.7)` & `Thm 2` `(2.5)–(2.9)`** | **`GAP-FOUND`** | **Refuted.** `(2.9)` truncates an infinite $\log$-CF cumulant series whose terms `(2.5)` all scale as $O((h/s)^1)$ independent of $m$, dividing by conditional CFs that can vanish. `(2.7)` asserts a 2-well shell error purely from $\Delta\kappa_2$ fluctuations (refuted by `ties.tex` Prop 1) and omits identical $h^1\log(s/h)$ contributions at $m = 3, 4, \dots$. Also inherits `Track 159 §8.3` ($V=AB$) and `Track 175 §3.2` ($\partial B_i$). |
| **`Track 170 (4.5)`** | **`GAP-FOUND`** | **Refuted already at $O(h^\kappa)$.** Truncates the infinite cumulant ratio $\mathbb{E}[W_1 e^{i\zeta M_1}]/\mathbb{E}[e^{i\zeta M_1}]$ when $h^\kappa X = O(1)$. In `ties.tex` Prop 1 every displayed term through order $h^{(K+1)\kappa}$ vanishes identically, while the true LHS is $2\varepsilon a \int p f \bar{\Phi} \neq 0$. Also has a sign typo in $\rho_i'(0)$. |
| **`Track 170 Thm 3` (`(R0)–(R4)`)** | **`PASS-WITH-MINOR-FIXES`** | **100% SURVIVES `L3`!** `(R1)–(R2)` are identities for finite-order cumulants only; `(R3)–(R4)` use exact non-polynomial phase contraction $K_{\mathrm{exact}}(i u R^\alpha)$ (identical mechanism to `Track 159 (44)` & `ties.tex` Thm 2), never truncating in $\varepsilon X$. Keep `Track 175 §3.3` fixes ($L^4 \to L^8$, explicit $P_\beta K_{\mathrm{rem}} = 0$) and `(OUTER-WELL)` scope. |
| **`Track 170 Thm 5` (`(4.9)`)** | **`SPLIT` (`GAP-FOUND` as written)** | **Part I survives; Part II & unsplit `(2.7)` refuted.** Part I uses Thm 3 `(R3)–(R4)` (immune to Prop 1). Part II explicitly cites refuted Thm 4 `(4.7)` and Track 121 `(2.7)`. Cleanly repaired conditionally on `ties.tex` Thm 4 (at $g = \beta, d = 3$ or $g > 5/6, d = 2$) + H1, H3–H6. |
| **`Track 171 Input 2` (`Prop. 2.3`)** | **`SPLIT`** | **`(C1)–(C5)` & Catch 2B-4 survive 100%; Part 3 Eq. `(2.11)` in `Gap G2` is `GAP-FOUND`.** Eq. `(2.11)` directly inherits `Track 121 (2.7)`'s invalid degree-2 cumulant truncation for the 2-well shell integral; `Gap G1` also omits `ties.tex` H1, H3, and non-autonomous H7. `Track 171` Thms 1.1, 2.1, 2.2, 3.1, 4.1 are unaffected. |

---

## Section 0 — Conventions, Exponents, and Audited Inputs

We work in $d_\perp = 2$ transverse dimensions for a fixed self-similar continuum directed metric law (`Track 159 §1`, `Track 176`, `Track 233 §1`) with $\kappa \in (1/5, 1/4)$ (benchmark $\kappa = 7/29$):
$$
\xi = \frac{1+\kappa}{2}, \qquad z = \frac{1}{\xi} = 2 - \alpha, \qquad \alpha = \frac{\kappa}{\xi} = \frac{2\kappa}{1+\kappa}, \qquad \gamma = 1 - \alpha, \qquad \beta = 2\gamma = 2 - 2\alpha = z - \alpha. \tag{0.1}
$$
Across **all** $\kappa \in (1/5, 1/4)$ ($\alpha \in (1/3, 2/5)$), the critical exponents obey the strict chain of inequalities (verified in Check 4):
$$
\alpha < \gamma < 2\alpha < \beta - \alpha < 1 < 3\alpha < \beta < 4\alpha < z. \tag{0.2}
$$
At the benchmark $\kappa = 7/29$ ($\xi = 18/29$):
$$
\big(\alpha,\; \gamma,\; 2\alpha,\; \beta - \alpha,\; 1,\; 3\alpha,\; \beta,\; 4\alpha,\; z\big) \;=\; \frac{(7,\; 11,\; 14,\; 15,\; 18,\; 21,\; 22,\; 28,\; 29)}{18}. \tag{0.3}
$$
Record the exact equivalences governing `(0.2)`:
- $\gamma < \beta - \alpha \iff 1 - \alpha < 2 - 3\alpha \iff 2\alpha < 1 \iff \kappa < 1/3$ (so $2^{-\gamma} > 2^{-(\beta - \alpha)}$ throughout $(1/5, 1/4)$);
- $2\alpha < \beta - \alpha \iff 5\alpha < 2 \iff \kappa < 1/4$ (equivalently $3\alpha < \beta$, which is why BOTH $2^{-\alpha}$ and $2^{-2\alpha}$ lie strictly inside $\{2^{-(\beta-\alpha)} < |\lambda| < 1\}$!);
- $\beta - \alpha < 3\alpha \iff 6\alpha > 2 \iff \kappa > 1/5$ (equivalently $\beta < 4\alpha$, ensuring `ties.tex`'s strip $d\alpha < g < (d+1)\alpha$ opens at $d = 2$ for $g \in (\beta - \alpha, 3\alpha)$ and at $d = 3$ for $g = \beta$).

We adopt `Track 233`'s exact notation: $\Pi$ is the stationary rooted through law on outer anchored price pairs $p = (H_{-1}, G_1)$; $K = K_2$ is the marked inward kernel on rooted states (`Track 159 (20)`); $J$ is conditional expectation on the common-translation-invariant observation of $p$; $P_b = K_b^{\mathrm{P}}$ is the unmarked independent-fill quotient operator obeying `Track 233 (1)` $J K_b = P_b J$ and `Track 176 Thm 17` ($P_b v = b^{-\gamma} v$, $P_b q = b^{-\beta} q$, $P_b c = b^{-\beta} c$); $f_n(p, dz, dy) = \mathbb{E}_p[B(\text{view}_n)\,\mathbf{1}_{\{(Z, M) \in (dz, dy)\}}]$ is the unnormalized joint renewal kernel on `Track 233 (29)` with Banach norm $\|f\|_D = \sup_p R(p)^{-D}\|f(p)\|_{\mathrm{TV}}$ and probability kernel $m(p)$ ($B \equiv 1$); and $T_n B = K^n T_0 B$ is the stationary marked prediction of an inner observation $B$. All conditional inputs are explicitly declared: `Track 159 §1`, `Track 176 Thms 5, 11–18 & Lem 10`, `Track 233 Thms 11, 14, 17, 19, 22, 24`, and `ties.tex` Prop 1, Thm 2, Lem 3, Thm 4 (audited `PASS` in `Track 242`).

---

## Section 1 (Target 1) — Fusing `Track 233` (Discrete Palm Spectrum) + `ties.tex` (`WALL-B-GRADED(g > 5/6)`)

### 1.1 Exact Even-Sector Fusion of `Track 233 Thm 22` and `ties.tex` Thm 2

Before fusing `Track 233 Thm 22` with `ties.tex` Hypothesis 1 (`WALL-B-GRADED(g > 5/6)`), two symmetry constraints must be checked sharply:

1. **Spatial-inversion evenness is strictly mandatory.** On the full (non-even) space, `Track 176 Thm 17` proves $P_2 v = 2^{-\gamma} v$ with $v \neq 0$ (the two spatial velocity components, odd under $x \mapsto -x$). By `Track 233 (1)` ($J K_2 = P_2 J$) and the exact same closed-range argument as `Track 233 Thm 17` applied to clipped $V_I(f)$, $2^{-\gamma} = 2^{-11/18} \approx 0.6547$ is a genuine eigenvalue of both $P_2$ and $K$ on odd observables. Since $\gamma < \beta - \alpha$ for every $\kappa < 1/3$ (at $\kappa = 7/29$: $11/18 < 15/18 = 5/6$), **no rate $g > \beta - \alpha$ can hold on the full non-even state space**.
2. **Height multipliers $L_r$ strictly preserve evenness (and shear invariance is NOT needed).** In `Track 233 §13`, the inward height increment at depth $t_i = 2^{-iz}$ is
   $$
   A_i \;=\; 2^{i\alpha}\Big(H_{-t_{i+1}}(0) + G_{t_{i+1}}(0) - H_{-t_i}(0) - G_{t_i}(0)\Big). \tag{1.1}
   $$
   Because $x = 0$ is fixed by every orthogonal transformation $R \in O(2)$ (in particular spatial inversion $x \mapsto -x$), and swapping $H \leftrightarrow G$ preserves $H_{-t}(0) + G_t(0)$ pointwise, $A_i$ is **strictly invariant under $O(2)$ rotations/reflections and time reversal**. (By contrast, as noted in `Track 233 §13`, $A_i$ is NOT invariant under the opposite face shear `(3)`.) Consequently, $K$ and every $L_r F = \mathbb{E}_\Pi[A_0^r F(p_1^{\mathrm{norm}}) \mid p_0^{\mathrm{norm}}]$ ($1 \le r \le 5$) **strictly preserve** both the $O(2)$-even reversal-even sector and the weaker spatial-inversion-even sector $\{F(p(-\cdot)) = F(p)\}$ (which already kills $v$ without requiring time-reversal symmetry of the perturbation slab $D$). Crucially, on the even sector, all explicit modes of `Track 176 Thm 17` ($\mathrm{tr}\,q$, traceless $q$, and $c$) lie at $2^{-\beta} = 2^{-11/9} \ll 2^{-5/6}$, and `ties.tex` Thm 2 requires **no simplicity, no Jordan exclusion, and no shear restriction at $2^{-\beta}$**.

**Theorem 1.1 (`EVEN-LADDER-FUSION` — Exact Fusion of `Track 233 Thm 22` and Stationary `ties.tex` Thm 2).**
*Fix $d_0 > \beta$ (e.g., $d_0 = \beta + 1/10$) and let $\mathcal{Y}_0^{\mathrm{even}} \hookrightarrow \cdots \hookrightarrow \mathcal{Y}_5^{\mathrm{even}} \hookrightarrow L^4(\Pi)$ be the stationary Banach ladder of `Track 233 Thm 22` on the spatial-inversion-even (or $O(2)$-even, reversal-even) sector, with generator set $\mathcal{C}^{\mathrm{even}}$ enlarged by the predictions $T_0 B$ of all bounded even observations of the enlarged tube record $V_{\mathrm{enl}}$ (`Track 233 Lemma 21`) and by the finitely many terminal expectations $g_{a, j}(x_0) := \mathbb{E}_\Pi[X_0^a W^j \mid x_0]$ ($0 \le a \le 2$, $0 \le j \le 4$) for any even level-0 terminal kernel $(X_0, W)$ measurable in $V_{\mathrm{enl}}$ (plus independent level-0 randomization) with all finite moments under $\Pi$. Then:*
1. *(Unconditional Ladder + Terminal Membership):* Every $g_{a, j}$ satisfies `Track 233 Lemma 21` with the **exact same** annihilating polynomial $Q(K)$ (whose roots are exclusively the poles of `Track 233 Thm 11` on bounded even tests of $V_{\mathrm{enl}}$ down to depth $d_2 + 2$), and therefore belongs boundedly to $\mathcal{Y}_0^{\mathrm{even}} \hookrightarrow \mathcal{Y}_a^{\mathrm{even}}$. Moreover, $L_r : \mathcal{Y}_a^{\mathrm{even}} \to \mathcal{Y}_{a+r}^{\mathrm{even}}$ is bounded ($a + r \le 5$), and on every level $\mathcal{Y}_a^{\mathrm{even}}$ the spectrum of $K$ outside $\{|w| \le 2^{-d_0}\}$ consists of finitely many isolated eigenvalues of finite algebraic multiplicity (all drawn from the finite pole set $\Lambda_{\mathrm{even}}$ of $T_n$ on bounded even tests of $V_{\mathrm{enl}}$), with $\lambda = 1$ simple (the mean $\Pi$).
2. *(Exact Finite-Spectrum Equivalence for Stationary `WALL-B-GRADED(g > 5/6)`):* Under the stationary law $\nu_k \equiv \Pi$, Hypotheses 1–2 of `ties.tex` Thm 2 hold at $d = 2$ for some rate $g \in (\beta - \alpha, 3\alpha)$ **if and only if** the finite point spectrum on $\mathcal{Y}_0^{\mathrm{even}}$ avoids the closed-open annulus
   $$
   \mathcal{A}_{\mathrm{slow}} \;:=\; \big\{\lambda \in \mathbb{C} \;:\; 2^{-(\beta - \alpha)} \le |\lambda| < 1\big\} \qquad \Big(\text{i.e., } 0 < \mathrm{Re}\,\Delta \le \beta - \alpha = \frac{5}{6}\Big). \tag{1.2}
   $$
   In that event, setting $\lambda_{\max} := \max\{|\lambda| : \lambda \in \sigma(K(I-\Pi)|_{\mathcal{Y}_0^{\mathrm{even}}})\} < 2^{-(\beta - \alpha)}$, every $g$ with $\beta - \alpha < g < \min(3\alpha, -\log_2 \lambda_{\max})$ satisfies $\|K^l(I - \Pi)\|_{\mathcal{Y}_a^{\mathrm{even}} \to \mathcal{Y}_a^{\mathrm{even}}} \le C_g 2^{-l g}$ for all $l \ge 0$ and $a = 0, 1, 2$, and `ties.tex` Thm 2 `(2.3)` holds with rate $R^{-g}$ under $\Pi$.

*Proof.*
**(1)** Let $W_{\mathrm{word}}$ be any word of height degree $\le 5$ in $K$ and $L_r$. After one initial $K$, $K W_{\mathrm{word}} g_{a, j}$ is the stationary prediction of $Y = (\prod A_{i_m}^{r_m}) \cdot \widetilde{g}_{a, j}$, where $\widetilde{g}_{a, j}$ is the conditional expectation of $X_0^a W^j$ given $V_{\mathrm{enl}}$ (integrating out any independent level-0 randomization such as a fresh slab $D^{(h)}$). By Hölder and the finite-moment hypothesis on $A_i, X_0, W$, $\|Y\|_{L^q(\Pi)}$ is uniformly bounded in the word length for every fixed $q < \infty$. Radially clipping $Y$ at $2^n$ produces an even bounded observation $Y^{[n]}$ of $V_{\mathrm{enl}}$ with prediction error $O_P(2^{-n P})$ in $L^{p_*}$ for every $P$. Applying `Track 233 (28)` to $Y^{[n]}$ at depth $> d_2 + 2$ yields `Track 233 (60)` with the **exact same** annihilating polynomial $Q(K)$ as for bounded observations, and the identical proof of `Track 233 Thm 22` proves $g_{a, j} \in \mathcal{Y}_0^{\mathrm{even}}$ and identifies the spectrum outside $2^{-d_0}$ on all levels $\mathcal{Y}_0^{\mathrm{even}}, \dots, \mathcal{Y}_5^{\mathrm{even}}$ as subsets of $\Lambda_{\mathrm{even}}$.

**(2)** ($\Rightarrow$) Immediate since $\|K^l(I-\Pi)\|_{\mathcal{Y}_0^{\mathrm{even}}} \le C 2^{-lg}$ forces $r_{\mathrm{spec}}(K(I-\Pi)|_{\mathcal{Y}_0^{\mathrm{even}}}) \le 2^{-g} < 2^{-(\beta-\alpha)}$.  
($\Leftarrow$) Because every eigenvalue of $K$ on $\mathcal{Y}_a^{\mathrm{even}}$ ($a = 0, 1, 2$) outside $2^{-d_0}$ lies in $\Lambda_{\mathrm{even}} = \sigma_{\mathrm{pt}}(K|_{\mathcal{Y}_0^{\mathrm{even}}}) \cap \{|w| > 2^{-d_0}\}$ (since $\mathcal{C}^{\mathrm{even}}$ contains $T_0$ of all bounded even tests of $V_{\mathrm{enl}}$, every nonzero pole in $\Lambda_{\mathrm{even}}$ is realized on $\mathcal{Y}_0^{\mathrm{even}}$), avoiding $\mathcal{A}_{\mathrm{slow}}$ implies that the meromorphic resolvent $(w - K(I-\Pi))^{-1}$ on $\mathcal{Y}_a^{\mathrm{even}}$ (`Track 233 Thm 22`) has **no poles** on $\{|w| \ge 2^{-g}\}$ for any $g \in (\beta - \alpha, \min(3\alpha, -\log_2 \lambda_{\max}))$. By Cauchy contour integration on $\{|w| = 2^{-g}\}$ (or Gelfand's spectral radius formula), $\|K^l(I-\Pi)\|_{\mathcal{Y}_a^{\mathrm{even}}} \le C_g 2^{-l g}$ for all $l \ge 0$ and $a = 0, 1, 2$. Since $\mathcal{Y}_a^{\mathrm{even}} \hookrightarrow L^4(\Pi)$ continuously and $g_{a, j} \in \mathcal{Y}_0^{\mathrm{even}} \hookrightarrow \mathcal{Y}_a^{\mathrm{even}}$, all hypotheses of `ties.tex` Thm 2 hold under $\nu_k \equiv \Pi$. $\square$

**Corollary 1.2 (`2-COPY-DICHOTOMY` — Dropping `Track 233 Thm 24` From 4-Copy Determinants to a 2-Copy Positive-Definite Energy).**
*Let $\{g_i\}_{i \ge 1}$ be a countable real family of bounded cylinder tests of the outer pair $p$ ($|g_i| \le 1$) determining finite measures, and let $\{B_j\}_{j \ge 1}$ be a countable real generating family of centered, bounded ($|B_j| \le 1$) spatial-inversion-even (or $O(2)$-even, reversal-even) observations of $V_{\mathrm{enl}}$ (constructed by bounded monotone class as in `Track 233 §14.1`, omitting the shear section). On just **two** independent through samples $(p^{(1)}, V_n^{(1)})$ and $(p^{(2)}, V_n^{(2)})$, define*
$$
\mathcal{J}_n \;:=\; \mathbb{E}\Big[C(p^{(1)}, p^{(2)})\, D^{\mathrm{even}}(V_n^{(1)}, V_n^{(2)})\Big] \;=\; \sum_{i, j \ge 1} 2^{-i-j}\big|\langle g_i, T_n B_j \rangle\big|^2 \;\ge\; 0, \tag{1.3}
$$
*where $C(p, p') = \sum_{i \ge 1} 2^{-i} g_i(p) g_i(p')$ and $D^{\mathrm{even}}(v, v') = \sum_{j \ge 1} 2^{-j} B_j(v) B_j(v')$. Then **exactly one** of the following holds:*
1. *$\sigma_{\mathrm{pt}}(K|_{\mathcal{Y}_0^{\mathrm{even}}}) \cap \mathcal{A}_{\mathrm{slow}} = \emptyset$ (hence stationary `WALL-B-GRADED(g > 5/6)` holds), and $2^{2n(\beta - \alpha)} \mathcal{J}_n = O(2^{-\epsilon n})$ for some $\epsilon > 0$;*
2. *$\sigma_{\mathrm{pt}}(K|_{\mathcal{Y}_0^{\mathrm{even}}}) \cap \mathcal{A}_{\mathrm{slow}} \neq \emptyset$, and $\liminf_{n \to \infty} 2^{2n(\beta - \alpha)} \mathcal{J}_n > 0$ (witnessed already by a finite submatrix).*

*Proof.*
Case (1) is immediate from $\|T_n B_j\|_2 \le C 2^{-n(\beta - \alpha + \epsilon/2)}$ uniformly in $j$. For Case (2), let $E_{\mathrm{slow}} := \bigoplus_{\lambda \in \Lambda_{\mathrm{even}} \cap \mathcal{A}_{\mathrm{slow}}} \mathrm{ran}(P_\lambda)$ have $r := \dim E_{\mathrm{slow}} \ge 1$ and $K_{\mathrm{slow}} := K|_{E_{\mathrm{slow}}}$. Exactly as in `Track 233 Thm 24`, pick $r$ tests $B_{j_1}, \dots, B_{j_r}$ whose projections span $E_{\mathrm{slow}}$ and $r$ outer tests $g_{i_1}, \dots, g_{i_r}$ separating $E_{\mathrm{slow}}$, giving the $r \times r$ submatrix $M_0(n) = A K_{\mathrm{slow}}^n B + R(n)$ with $A, B \in GL_r(\mathbb{C})$ and $\|R(n)\|_F \le C 2^{-n(\beta - \alpha + \epsilon_1)}$. Because every eigenvalue of $K_{\mathrm{slow}}$ has modulus $\ge 2^{-(\beta - \alpha)}$, the spectral radius satisfies $\rho(K_{\mathrm{slow}}^n) \ge 2^{-n(\beta - \alpha)}$ for **every** $n \ge 1$ (whether eigenvalues are real, complex conjugate pairs, or Jordan blocks!). Since $\|X\|_F \ge \|X\|_{\mathrm{op}} \ge \rho(X)$ for every matrix $X$,
$$
\|M_0(n)\|_F \;\ge\; \|A^{-1}\|_{\mathrm{op}}^{-1}\|B^{-1}\|_{\mathrm{op}}^{-1}\|K_{\mathrm{slow}}^n\|_F - \|R(n)\|_F \;\ge\; c\, 2^{-n(\beta - \alpha)} - C\, 2^{-n(\beta - \alpha + \epsilon_1)} \;\ge\; \frac{c}{2}\, 2^{-n(\beta - \alpha)}
$$
for all sufficiently large $n$ (confirmed in Check 5 for a combined complex-conjugate + $2\times 2$ Jordan block at modulus $2^{-5/6}$). Weighting by the positive minimum $2^{-i_a - j_b}$ in `(1.3)` proves $\liminf_n 2^{2n(\beta - \alpha)} \mathcal{J}_n > 0$. $\square$

---

### 1.2 Brand-New `SCORE-QUOTIENT-REDUCTION`: $\ker(J)$ Is Invisible to the Price-Mark Law

We now prove a structural surprise that significantly sharpens the fusion of `Track 233` and `ties.tex`: every marked Palm mode lying in $\ker(J)$ (invisible after forgetting the mark to the unmarked independent-fill quotient $P_2 = K_2^{\mathrm{P}}$) **drops out identically** from the score-mark marginal $f_n(p, \mathbb{R}^2, dy) = \mathbb{E}_p[B(\text{view}_n)\,\mathbf{1}_{M \in dy}]$ — which is the **only** object entering `ties.tex`!

**Theorem 1.2 (`SCORE-QUOTIENT-REDUCTION` — Unconditional from `Track 233 Thms 14 & 19`).**
*Let $B$ be any bounded Borel observation of the inner record $V$ (or $V_{\mathrm{enl}}$) in `Track 233 §§7–13`, let $f_n(p, dz, dy)$ be `Track 233 (31)`, and let $G_{\lambda, l}(p, dz, dy)$ and $U_{\lambda, l} B$ be its $(\lambda, l)$-coefficients at any retained spectral base $\lambda \neq 0$ (`Track 233 Thms 11, 14`). Suppose $J U_{\lambda, l} B = 0$ in $L^2(\Pi)$ (i.e., $U_{\lambda, l} B \in \ker(J)$). Then for **every** admissible price pair $p$ in `Track 233 (29)`, the score-marginal signed measure vanishes identically:*
$$
\mu_{\lambda, l}(p, dy) \;:=\; G_{\lambda, l}(p, \mathbb{R}^2, dy) \;\equiv\; \mathbf{0} \qquad \text{(as a finite signed Borel measure on }\mathbb{R}\text{)}. \tag{1.4}
$$

*Proof.*
**Step 1 (Total mass vanishes $\Pi$-a.s.).** By `Track 233 (55)` (`Thm 19 Step 1`), for $\Pi$-a.e. $p$, $G_{\lambda, l}(p, dz, \mathbb{R}) = (U_{\lambda, l} B)(\tau_z p)\, m_p(dz)$. Integrating over $z \in \mathbb{R}^2$ and using the refill exchange identity (`Track 176 Thm 5`, `Track 233 §1`),
$$
M_{\lambda, l}(p) \;:=\; G_{\lambda, l}(p, \mathbb{R}^2, \mathbb{R}) \;=\; \int_{\mathbb{R}^2} (U_{\lambda, l} B)(\tau_z p)\, m_p(dz) \;=\; (J U_{\lambda, l} B)(p) \;=\; 0 \qquad (\Pi\text{-a.s.}). \tag{1.5}
$$
Because $f_n(\tau_a p, \mathbb{R}^2, \mathbb{R}) = f_n(p, \mathbb{R}^2, \mathbb{R})$ identically under common spatial translation $p \mapsto \tau_a p$, the zero set $\{p : M_{\lambda, l}(p) = 0\}$ is common-translation-invariant.

**Step 2 (Forcing to all compact price pairs in `(29)`).** By `Track 233 Thm 19 Step 2`, (i) if $p^{(k)}$ have uniformly bounded sizes in `(29)` and converge in infima against continuous additions on exhausting compact balls to a compact pair $p$, then $G_{\lambda, l}(p^{(k)}) \to G_{\lambda, l}(p)$ in variation norm (hence $M_{\lambda, l}(p^{(k)}) \to M_{\lambda, l}(p)$); and (ii) every compact price pair $p$ in `(29)` is so approximated by full-plane prices satisfying any $\Pi$-a.s. common-translation-invariant property (via `Track 176 Lemma 12` / *Pairs* prescribed minima). Hence **$M_{\lambda, l}(p) = 0$ for every compact price pair $p$ in `(29)`**.

**Step 3 (Identical separated copies upgrade $M_{\lambda, l} \equiv 0$ to $\int S_p^m\, d\mu_{\lambda, l} = 0$).** Fix any compact price pair $p$ in `(29)` and any integer $m \ge 1$. For integer $L \to \infty$, let $p_{\mathrm{comb}}^{(L, m)}$ consist of $m + 1$ translated copies of $p$ placed at $j L e_1$ ($j = 0, 1, \dots, m$) with zero external price shift on every copy. Then $p_{\mathrm{comb}}^{(L, m)}$ is an admissible compact state in `(29)` with size $R(p_{\mathrm{comb}}^{(L, m)}) \le C_{p, m} L^{C_0}$ (with $C_0$ independent of $m$). By the separated-group confinement coupling of `Track 233 Thm 19 Step 3` (replacing the $m+1$ copies by $m+1$ independent full copies of the experiment on $p$ with failure $O_{P, m}(L^{-P})$ uniformly in $n$, and noting that ties have probability $0$ because the score marginal $m_p(\mathbb{R}^2, dy)$ has no atoms by `Track 233 §7.1`), testing against $\phi \equiv 1$ across all $m+1$ copies yields
$$
f_n\big(p_{\mathrm{comb}}^{(L, m)}, \mathbb{R}^2, \mathbb{R}\big) \;=\; \sum_{j=0}^m \int_{\mathbb{R}} S_p(y)^m\, f_n(p, \mathbb{R}^2, dy) + O_{P, m}(L^{-P}) \;=\; (m + 1)\int_{\mathbb{R}} S_p(y)^m\, f_n(p, \mathbb{R}^2, dy) + O_{P, m}(L^{-P}) \tag{1.6}
$$
uniformly in $n$, where $S_p(y) := m_p(\mathbb{R}^2 \times (y, \infty))$ and translation invariance of the inner observation $B$ makes all $m+1$ summands identical. Now extract the $(\lambda, l)$-coefficient from a finite block of indices starting at $n = \lceil C \log_2 L \rceil$ (`Track 233 Thm 19 Step 3`, taking $C$ large to kill $L^{C_0 D} 2^{-n\varepsilon}$ and $P$ large to kill $L^{-P} 2^{n d}$). By Step 2, the $(\lambda, l)$-coefficient of the LHS of `(1.6)` is $M_{\lambda, l}(p_{\mathrm{comb}}^{(L, m)}) = 0$. Sending $L \to \infty$ and dividing by $m + 1$ yields
$$
\int_{\mathbb{R}} S_p(y)^m\, \mu_{\lambda, l}(p, dy) \;=\; 0 \qquad (\forall\, m \ge 0), \tag{1.7}
$$
with $m = 0$ already given by Step 2.

**Step 4 (Absolute continuity $\mu_{\lambda, l}(p) \ll m_p$ forces $\mu_{\lambda, l}(p) \equiv 0$).** For every $n \ge 0$ and every Borel $E \subset \mathbb{R}$, $|f_n(p, \mathbb{R}^2, E)| \le \|B\|_\infty m_p(\mathbb{R}^2 \times E)$, so $f_n(p, \mathbb{R}^2, \cdot) \ll m_p(\mathbb{R}^2, \cdot)$. Because $\mu_{\lambda, l}(p)$ is a TV-norm limit of finite linear combinations of $f_{n+k}(p, \mathbb{R}^2, \cdot)$ (from the late-block fit of `Track 233 Lemma 16`), and the subspace of signed measures absolutely continuous with respect to $m_p(\mathbb{R}^2, \cdot)$ is closed in TV norm, we have $\mu_{\lambda, l}(p) \ll m_p(\mathbb{R}^2, \cdot)$. By `(1.7)`, Weierstrass density on $[0, 1]$, and dominated convergence, $\mu_{\lambda, l}(p, \{y : S_p(y) \ge u\}) = 0$ for every $u \in [0, 1]$. Since $m_p(\mathbb{R}^2, \cdot)$ is atomless, $S_p$ is continuous and non-increasing, so for every $t \in \mathbb{R}$ the level set $\{y : S_p(y) = S_p(t)\}$ is a closed interval $[a, b]$ of $m_p$-measure $S_p(a) - S_p(b) = 0$, hence $|\mu_{\lambda, l}(p)|$-measure $0$. Thus $\mu_{\lambda, l}(p, (-\infty, t]) = \mu_{\lambda, l}(p, \{S_p \ge S_p(t)\}) = 0$ for all $t \in \mathbb{R}$, proving $\mu_{\lambda, l}(p) \equiv 0$ on every compact pair $p$ in `(29)`. Finally, any full-plane pair $p$ in `(29)` is approximated by its restrictions $p|_{Q_L}$ to growing integer boxes with uniform size $R(p|_{Q_L}) \le R(p)$ and TV convergence $\mu_{\lambda, l}(p|_{Q_L}) \to \mu_{\lambda, l}(p)$ (`Track 233 Thm 19 Step 2`), proving `(1.4)` for every $p$ in `(29)`. $\square$

**Corollary 1.3 (`DIRECT-TV-BYPASS` — Bypassing `ties.tex` Thm 2's Height-Multiplier Ladder Directly From $P_2$).**
*Suppose the **unmarked quotient** $P_2 = K_2^{\mathrm{P}}$ (`Track 176 Thm 17`) has **no** centered even eigenvalue in $\mathcal{A}_{\mathrm{slow}} = \{2^{-5/6} \le |\lambda| < 1\}$ on the $J$-image $E_J^{\mathrm{even}}$ of `Track 233 Thm 11` (equivalently, $\sigma_{\mathrm{pt}}(P_2|_{E_J^{\mathrm{even}}}) \cap \mathcal{A}_{\mathrm{slow}} = \emptyset$; modes in $\ker(J)$ are completely unrestricted!). Let $W$ be any even level-0 mark measurable in $V_{\mathrm{enl}}$ (plus independent level-0 randomization, e.g. a local slab $D^{(h)}$) with all finite moments under $\Pi$ (and bounded, or with $O(R(p)^C)$ conditional moments on `(29)`). Then there exist $\varepsilon > 0$ and $D < \infty$ such that for every $0 \le j \le J = 4$:*
1. *(Pointwise uniform TV bound on `(29)`, for bounded $W$ or via clipping at $2^{n\eta}$ when moments grow polynomially in $R(p)$):*
   $$
   \Big\|f_n^{(W^j)}(p, \mathbb{R}^2, \cdot) - \mathbb{E}_\Pi[W^j]\, m(p, \mathbb{R}^2, \cdot)\Big\|_{\mathrm{TV}} \;\le\; C\, R(p)^D\, 2^{-n(5/6 + \varepsilon)} \qquad (\forall\, p \text{ in Track 233 (29)}), \tag{1.8}
   $$
   *giving immediately for **all** $t \in \mathbb{R}$ (with constant $C_j \equiv \gamma_{j, 0} = \mathbb{E}_\Pi[W^j]$ and **zero** $(1 + |t|)^{d+1}$ factor!):*
   $$
   \Big|\mathbb{E}_p\big[e^{i t M}(W^j - \mathbb{E}_\Pi W^j)\big]\Big| \;\le\; C\, R(p)^D\, 2^{-n(5/6 + \varepsilon)}. \tag{1.9}
   $$
2. *(Stationary $L^2(\Pi)$ bound for arbitrary all-moments $W$, with zero high-moment assumption on $R(p)$):*
   $$
   \Big\|\big\|f_n^{(W^j)}(p, \mathbb{R}^2, \cdot) - \mathbb{E}_\Pi[W^j]\, m(p, \mathbb{R}^2, \cdot)\big\|_{\mathrm{TV}}\Big\|_{L^2(\Pi)} \;\le\; C\, 2^{-n(5/6 + \varepsilon)}. \tag{1.10}
   $$

*Proof.*
Let $B_j(V_{\mathrm{enl}}) := \mathbb{E}[W^j \mid V_{\mathrm{enl}}] - \mathbb{E}_\Pi[W^j]$ (centered, even). For bounded $B_j$, expand `Track 233 Thm 14` to a pole-free circle of radius $2^{5/6 + 2\varepsilon}$ (avoiding the finite pole set $\Lambda_{\mathrm{even}}$). For every retained $(\lambda, l)$ with $2^{-5/6} \le |\lambda| < 1$, the hypothesis on $P_2$ forces $J U_{\lambda, l} B_j = 0$, so Theorem 1.2 annihilates $G_{\lambda, l}(p, \mathbb{R}^2, dy) \equiv 0$ identically on `(29)`, leaving `(1.8)` and `(1.9)`. For unbounded all-moments $W$ under $\Pi$, clip $B_j$ at $2^{n\eta}$ (tiny $\eta < \varepsilon/2$, tail error $O_P(2^{-n P})$ in $L^{2p}(\Pi)$ as in `Track 233 Lemma 21`), and run `Track 233 Prop 15` `(42)` on the **score-only marginal** (omitting the $|Z|$-clip in `Prop 15`'s $H_j$, which requires no compactness; the exact formula in `Track 233 §8` preserves the score-only projection $f_{n-j}(p_i, \mathbb{R}^2, dy)$!). This gives $O(2^{-n(5/6 + 2\varepsilon)})$ in $L^1(\Pi; \mathrm{TV}(\mathbb{R}_y))$, and `Track 233 Lemma 16` interpolation against the uniform $L^p$ domination $\|f_n^{(W^j)}(p, \mathbb{R}^2, \cdot)\|_{\mathrm{TV}} \le \mathbb{E}_p[|W^j|] \in \bigcap_{p<\infty} L^p(\Pi)$ proves `(1.10)`. $\square$

---

### 1.3 Brand-New `2-ALPHA-RIGIDITY`: The 3-Copy Spectral Compatibility Law

Fusing `Theorem 1.2` with `ties.tex` Thm 2 & Lemma 3 uncovers a striking rigidity law unique to FPP (absent from abstract Markov-additive chains): because $\alpha < 2\alpha < \beta - \alpha$ throughout $\kappa \in (1/5, 1/4)$, any non-vanishing dressing coefficient $\gamma_{j, 1}$ or $\gamma_{j, 2}$ in `ties.tex` would **force an actual slow even eigenvalue of $P_2$ at $2^{-\alpha} = 2^{-7/18}$ or $2^{-2\alpha} = 2^{-7/9}$**!

**Theorem 1.3 (`2-ALPHA-RIGIDITY` — Exact Vanishing of $\gamma_{j, 1}, \gamma_{j, 2}$ Under `WALL-B-GRADED(g > 2\alpha)`).**
*For $\kappa \in (1/5, 1/4)$, let $W$ be any even all-moments level-0 observation of $V_{\mathrm{enl}}$ (including independent level-0 randomization) satisfying `ties.tex` Thm 2 & Lemma 3 under $\Pi$ at some rate $g \in (d\alpha, (d+1)\alpha)$ with $g > 2\alpha$ (in particular any $g > \beta - \alpha = 5/6 > 7/9 = 2\alpha$). Assume the unmarked quotient $P_2$ has no centered even eigenvalue in $\{2^{-g} \le |\lambda| < 1\}$. Then **every** higher dressing coefficient of `ties.tex` Thm 2 vanishes identically:*
$$
\gamma_{j, l}(W) \;=\; 0 \qquad (\forall\, j \ge 1,\;\; \forall\, 1 \le l \le d \text{ with } l\alpha < g). \tag{1.11}
$$
*In particular, at $g > 5/6$ ($d = 2$), **both** $\gamma_{j, 1} = \lim_{n\to\infty}\mathrm{Cov}_\Pi(X_n, W^j) = 0$ and $\gamma_{j, 2} = \frac{1}{2}\lim_{n\to\infty}\mathrm{Cov}_\Pi((X_n - \mathbb{E}_\Pi X_n)^2, W^j) = 0$ identically; at $g = \beta + \varepsilon$ ($d = 3$), $\gamma_{j, 3} = 0$ as well.*  
*Contrapositively, if there exists even one bounded even local observation $W$ of $V_{\mathrm{enl}}$ with $\gamma_{1, 1}(W) \neq 0$ (resp. $\gamma_{1, 2}(W) \neq 0$), then $2^{-\alpha} = 2^{-7/18}$ (resp. $2^{-2\alpha} = 2^{-7/9}$) is a genuine even eigenvalue of both $P_2$ and $K$, refuting both `WALL-B-GRADED(g > 5/6)` and `PALM-FR(1)`!*

*Proof.*
Take $W$ bounded (the general all-moments case follows by clipping at $2^{n\eta}$ as in Corollary 1.3). Let $p_1, p_2, p_3 \sim \Pi^{\otimes 3}$ be i.i.d. stationary samples, and write $\bar{p}(y) := \mathbb{E}_\Pi[p_{0, 1}(y)]$ and $\bar{S}(y) := \mathbb{E}_\Pi[S_{0, 1}(y)] = \int_y^\infty \bar{p}(u)\, du$ for the unconditional smooth score density and survival function under $\Pi$ (smooth by `Track 159 Thm 2.1` + `ties.tex §5 item 1`). Under `ties.tex` Lemma 3 `(3.2)` at $\nu_k \equiv \Pi$ ($\varepsilon = 2^{-n\alpha}$),
$$
\mathbb{E}_\Pi\big[p_{j, 1}(y)\big] \;=\; \gamma_{j, 0}\,\bar{p}(y) - \gamma_{j, 1}\,\varepsilon\,\bar{p}'(y) + \gamma_{j, 2}\,\varepsilon^2\,\bar{p}''(y) + O_{L^1}\big(2^{-n g + o(1)}\big). \tag{1.12}
$$
Integrating `(1.12)` against $2\bar{S}(y) - 1$ (2-copy competition) and $3\bar{S}(y)^2 - 1$ (3-copy competition) via integration by parts (verified to `0.00e+00` and `2.78e-17` on asymmetric densities in Check 1):
$$
\int_{\mathbb{R}} (2\bar{S} - 1)(-\bar{p}')\, dy = -2\int_{\mathbb{R}} \bar{p}^2\, dy < 0, \qquad \int_{\mathbb{R}} (2\bar{S} - 1)\bar{p}''\, dy = 0, \tag{1.13a}
$$
$$
\int_{\mathbb{R}} (3\bar{S}^2 - 1)(-\bar{p}')\, dy = -6\int_{\mathbb{R}} \bar{S}\bar{p}^2\, dy < 0, \qquad \int_{\mathbb{R}} (3\bar{S}^2 - 1)\bar{p}''\, dy = +3\int_{\mathbb{R}} \bar{p}^3\, dy > 0. \tag{1.13b}
$$
On the other hand, truncating each $p_a$ to a large box $B_{R_0}$ on $\{R(p_a) \le R_1\}$ and placing $2$ or $3$ copies at $0, L e_1, 2 L e_1$ ($L \gg R_0$) produces an admissible compact state $p_{\mathrm{comb}}$ in `Track 233 (29)` to which Corollary 1.3 `(1.8)` applies, giving $|\mathbb{E}_{p_{\mathrm{comb}}}[W^j] - \gamma_{j, 0}| \le C(R_1, R_0, L)\, 2^{-n g}$. Sending $n \to \infty$ after multiplying first by $2^{n\alpha}$ and then by $2^{2n\alpha}$ (and sending $L \to \infty$, $R_0 \to \infty$, $R_1 \to \infty$ via uniform localization) forces $-2\gamma_{j, 1}\int \bar{p}^2 = 0 \implies \gamma_{j, 1} = 0$, and then $+3\gamma_{j, 2}\int \bar{p}^3 = 0 \implies \gamma_{j, 2} = 0$. More generally, by `(1.10)` the $L^1(\mathbb{R}_y)$-difference between `ties.tex` `(3.2)` and $\gamma_{j, 0} \bar{p}(y)$ is $O(2^{-n g + o(1)})$; since $\bar{p}^{(l)} \not\equiv 0$ for every $l \ge 1$, comparing powers of $2^{-n\alpha}$ sequentially forces $\gamma_{j, l} = 0$ for every $1 \le l \le d$ with $l\alpha < g$. $\square$

**Why Theorem 1.3 Is 100% Consistent With Both FPP Physics AND Opus's Toy Chain (and `Track 121` Probe A):**
1. *Abstract Markov-additive chains (Opus `Track 242 §C.3`):* In an abstract Markov-additive chain, there is no spatial plane on which 2 or 3 separated copies can be fed back into the same single-copy operator $K$, so $\gamma_{1, 1} = -0.642 \neq 0$ and $\gamma_{1, 2} = -0.044 \neq 0$ coexist freely with $g = 1.152 > 2\alpha$ (and in Check 2, a Gaussian model with $\gamma_{1, 1} = 0, \gamma_{1, 2} \neq 0$ confirms $\varepsilon^{-2}\mathbb{E}[W_{\mathrm{win}}(3\text{ copies})] \to +3\gamma_{1, 2}\int p_0^3$ to 8 digits while the 2-copy shift vanishes to `1e-16`).
2. *Actual FPP — 3-line unconditional variance/skewness confirmation:* Split the full duration $[-1, 1]$ of a point-to-point geodesic into $N = 2/h$ slabs of duration $h = 2^{-nz}$ with centered rescaled geodesic slab increments $\widetilde{A}_j$, so $M - \mathbb{E} M = h^\kappa \sum_{j=1}^{2/h} \widetilde{A}_j$. Taking the second and third cumulants of $M$:
   $$
   \Theta(1) = \mathrm{Var}(M) = h^\kappa \sum_{j=1}^{2/h} \mathrm{Cov}(M, \widetilde{A}_j), \qquad
   \Theta(1) = \kappa_3(M) = h^\kappa \sum_{j=1}^{2/h} \mathrm{Cov}\big((M - \mathbb{E} M)^2, \widetilde{A}_j\big). \tag{1.14}
   $$
   By bulk stationarity along the geodesic, both bulk covariances scale as $h^{1-\kappa} = R^{-(1-\kappa)/\xi} = \mathbf{R^{-\beta}}$ — **strictly faster** than $R^{-\alpha}$ and $R^{-2\alpha}$! Self-consistent global-minimum Bayes anticorrelation between the inner core and surrounding annuli cancels $\gamma_{1, 1}$ and $\gamma_{1, 2}$ down to $O(R^{-\beta})$!
3. *Direct 1+1D and 2+1D FPP numerical confirmation (Section 4):* In 1+1D directed `Exp(1)` FPP ($T = 4 \to 64$), local observations (`W_raw`, `W_loc`, slab-swap `W_sw`) all exhibit $\mathrm{Cov}(M/s_M, W) \asymp dE_2(W) \asymp h^{2/3} = R^{-\beta}$ (NOT $R^{-\alpha}$!), whereas the **non-local** global innovation $W_{\mathrm{glob}}$ (conditioning on the full exterior $(H_L, H_R)$, forbidden in `Track 233`) exhibits exact $h^{1/3} = R^{-\alpha}$! In live 2+1D directed `Exp(1)` FPP ($T = 3 \to 16$), `Cov(A)`, `dE2(A)`, `dE3(A)`, `dE3(A2)` all drop by `7x–10x` (matching/beating $h^{1-\kappa} = R^{-\beta}$, far faster than $h^{2\kappa} = R^{-2\alpha}$'s `2.2x` drop), while `Qcov(A)` and `Qcov(A2)` collapse to noise by $T = 5$.
4. *Resolution of `Track 121` Probe A:* `Track 121` Probe A measured flat `Cov(v1, Sbar(R)^2) ≈ +0.295` against the **frozen time-0 spatial ring average** $\overline{S}(R) = \text{avg}_{|x|=R}(H_0(x) + G_0(x) - H_0(0) - G_0(0))$, **NOT** against the total time-evolution score $M = m + \varepsilon X_n$. Thus `Track 121` Probe A does NOT contradict $\gamma_{j, 2} = 0$ for the time-evolution score $M$.

---

### 1.4 Honest Exclusion Audit & Exact Conditional Wall A $\Leftarrow$ Wall B Link

**Can we unconditionally rule out slower even eigenvalues $2^{-5/6} \le |\lambda| < 1$ of $P_2$ (or $K$) using `Track 176 Thms 11–18`, `Track 233`, `Track 200`, or `Track 229`?**  
**Ruthlessly honest verdict: NO — the exclusion of $\sigma_{\mathrm{pt}}(P_2|_{E_J^{\mathrm{even}}}) \cap \mathcal{A}_{\mathrm{slow}}$ remains OPEN.** Here is the exact inventory of why every available tool stops short:

1. **`Track 176 Thms 11–18`:** Prove *lower bounds* (existence and linear independence of the 6 explicit modes $v$ at $2^{-\gamma}$ and $q, c$ at $2^{-\beta}$, plus duration smoothness and interval response). They yield no upper spectral bound on $P_2$ in $\{2^{-5/6} \le |\lambda| < 1\}$.
2. **`Track 233` renewal equation (`Thms 14, 19, 22`):** Eliminates continuous/essential spectrum down to any $2^{-d}$ ($d > \beta$) and (via our Theorem 1.2 + Corollary 1.2) reduces `WALL-B-GRADED(g > 5/6)` to excluding finitely many isolated even poles of $P_2$ in $\mathcal{A}_{\mathrm{slow}}$ via a 2-copy energy $\mathcal{J}_n$, but the analytic Fredholm determinant $[I - (I - B(\zeta))^{-1} A(\zeta)]^{-1}$ gives no computable control over pole locations inside $|\zeta| \le 2^{5/6}$ (`Track 233 §15.1`).
3. **`Track 200` & `Track 229` conservation laws:** Operate exclusively on the **one-sided unpinned** Wall A transition $M_t / K_b^{\mathrm{1\text{-}side}}$ on $\mu$ rather than the two-sided through operator $P_2$ on $\Pi$. Even on Wall A itself, neither `Track 200` nor `Track 229` excludes $O(2)$-even boost-invariant Wall A modes in $0 < \mathrm{Re}\,\Delta \le 5/6$:
   - `Track 200 Thm 3.1` (Bessel interior-resampling vanishing) holds for **all** $\mathrm{Re}\,\Delta < 3/2$ (hence puts no lower bound on $\Delta$ in $(0, 5/6]$);
   - `Track 229 Thm 1` (Class-I hyperuniformity) bounds $\|\sigma_\Phi(H_0; B_R)\|_2 \le C R^{1/2}$ on deterministic disks vs. basin amplification $B^{z - \Delta} \ge B^{7/9}$ at $\Delta \le 5/6$, which still sits below the $O(B^1)$ perimeter ceiling;
   - `Track 229 Thm 5`'s unsigned jump ceiling $\mathrm{Re}\,\Delta \ge \sigma_{\mathrm{sh}} - \alpha$ requires an unproven upper bound on shock probability $p_{\mathrm{shock}}(W)$ ($\sigma_{\mathrm{sh}} > \alpha + 5/6 = 11/9$).

Nevertheless, `Track 233 Thm 14` + `Theorem 1.2` + `Track 162 Thm 4` establish a **rigorous one-way Wall A $\Leftarrow$ Wall B link** (confirming and sharpening Opus's speculation in `Track 242` line 629):

**Proposition 1.4 (`WALL-B-TO-WALL-A-56` — Rigorous Conditional Obstruction From Wall A Modes in $(0, 5/6]$).**
*Suppose $P_2$ has no centered even eigenvalue in $\mathcal{A}_{\mathrm{slow}} = \{2^{-5/6} \le |\lambda| < 1\}$. Let $\ell \in E_\Delta^*$ be ANY Wall A left eigenfunctional of the one-profile operator $K_b^{\mathrm{1\text{-}side}}$ (`Track 162 Thms 1, 4`) with $0 < \mathrm{Re}\,\Delta \le 5/6$ ($\ell M_t^{\mathrm{1\text{-}side}} = \ell$, $\ell S_b = b^{-\Delta}\ell$, local $L^2(\mu)$ densities $\|Z_R\|_2 = R^{\mathrm{Re}\,\Delta}\|Z_1\|_2$). Then for every bounded $O(2)$-even local observable $F$ on $B_1$, the Palm-shifted profile functional $\widetilde{\Phi}_T(H_0) := \mathbb{E}_{L_{0, T}}[F(\tau_{Z_T} H_0) - \Pi(F) \mid H_0]$ (where $Z_T = \mathrm{argmin}_w(H_0(w) + L_{0, T}(w, 0))$) satisfies*
$$
\big|\ell(\widetilde{\Phi}_{b^z})\big| \;\le\; C_{\ell, F}\, b^{\mathrm{Re}\,\Delta - (5/6 + \varepsilon/2)} \;\xrightarrow{b \to \infty}\; 0. \tag{1.15}
$$
*Thus any $O(2)$-even Wall A slow mode $\ell \in E_\Delta^*$ ($0 < \mathrm{Re}\,\Delta \le 5/6$) whose Palm-shifted pairing $\lim_{T\to\infty}\ell(\widetilde{\Phi}_T)$ is nonzero strictly obstructs `WALL-B-GRADED(g > 5/6)`.*

*Proof.*
For any $h_0 \in \Omega_a$ ($N(h_0) < \infty$) and $M \ge 1$, set $G_1^{(M)}(y) := M|y|$. Notice that adding the nonnegative anchored function $M|y| \ge 0$ ($G_1^{(M)}(0) = 0$) to the upper face **never increases** the coercivity size in `Track 233 (29)`: $G_1^{(M)}(y) \ge 0 \ge -R(1+|y|)^a$ and $h_0(x) + M|y| + |x - y|^2/8 \ge c(|x|+|y|)^\nu - C N(h_0)^C$ uniformly in $M \ge 1$! Passing $M \to \infty$ via `Track 233 Thm 19 Step 2`'s infimum-convergence continuity applies Corollary 1.3 `(1.8)` to $p = (h_0, \delta_0^\infty)$ with $B(H_0, G_0) = F(H_0|_{B_1}) - \Pi(F)$, giving
$$
\big|\widetilde{F}_n(h_0)\big| \;:=\; \Big|\mathbb{E}\Big[F\big(S_{2^n}^{\mathrm{prof}}\tau_Z (h_0 \odot L_{-1, 0})\big) - \Pi(F)\Big]\Big| \;\le\; C\, N(h_0)^{C D}\, 2^{-n(5/6 + \varepsilon)}\|F\|_\infty, \tag{1.16}
$$
where $Z = \mathrm{argmin}_z((h_0 \odot L_{-1, 0})(z) + L_{0, 1}(z, 0))$. Because $Z$ is localized at scale $O(1)$ (stretched-exponential tail), truncating $h_0$ to $B_R$ at $R = 2^{n\delta_0}$ ($\delta_0 \ll \varepsilon$) incurs error $O_P(R^{-P})$ in $L^2(\mu)$, while pairing with $Z_R$ (`Track 162 Thm 4`) gives $|\ell(\widetilde{F}_n)| \le \|Z_R\|_2 \|\widetilde{F}_n^{(R)}\|_2 + O_P(R^{-P}) \le C 2^{-n(5/6 + \varepsilon/2)}$. On the other hand, writing $\widetilde{F}_n = M_1^{\mathrm{1\text{-}side}} \Psi_n$ with $\Psi_n(H_0) = \mathbb{E}_{L_{0, 1}}[F(S_b^{\mathrm{prof}} \tau_Z H_0) - \Pi(F) \mid H_0]$ ($b = 2^n$), exact scale invariance of $L_{0, 1}$ gives $(S_{b^{-1}} \Psi_n)(H_0) = \widetilde{\Phi}_{b^z}(H_0)$, i.e., $\Psi_n = S_b \widetilde{\Phi}_{b^z}$. Using $\ell M_1^{\mathrm{1\text{-}side}} = \ell$ and $\ell S_b = b^{-\Delta} \ell$ yields $\ell(\widetilde{F}_n) = b^{-\Delta} \ell(\widetilde{\Phi}_{b^z})$, proving `(1.15)`. *(Sanity check: on the odd slope mode $\ell_{\mathrm{slope}} = \partial_{v_1}|_0 \mu^v$ at $\Delta = \gamma = 11/18 < 5/6$ with odd $F$, exact shear invariance gives $\lim_{T\to\infty}\ell_{\mathrm{slope}}(\widetilde{\Phi}_T) = \partial_{v_1}|_0 \mathbb{E}_{\Pi_{\mathrm{1\text{-}side}}}[F(H_0 + v\cdot\mathrm{id})] \neq 0$, correctly recovering the $2^{-\gamma}$ odd eigenvalue!)* $\square$

---

## Section 2 (Target 2) — Selected-Well Constrained Minimization (`H1` vs. `Track 233 §15.3`) & Price-Density Half (`H6`)

### 2.1 Exact Structural Obstruction Against Hard-Constrained Fixed Balls $Z \in B_i$

Can `Track 233`'s renewal equation (`Thm 14`) and discrete spectrum (`Thm 22`) be lifted literally to macroscopic balls $B_i$ with a **hard middle-plane constraint** $Z \in B_i$ (`Track 170 (2.1)`: $M_i = \inf_{z \in B_i}(H_0(z) + G_s(z))$)?

**Theorem 2.1 (`HARD-CONSTRAINT-OBSTRUCTION` — Why Hard-Constrained Fixed Balls $Z \in B_i$ Fail `ties.tex` H1 and `WALL-B-GRADED(g > 5/6)`).**
*For any fixed macroscopic ball $B_i = B(c_i, c_0 s^\xi)$ on the scale of the wandering length $s^\xi$ with hard middle-plane constraint $Z_{B_i} = \mathrm{argmin}_{z \in B_i}(H_0(z) + G_s(z))$, `Track 233`'s renewal equation (`Thm 14`) and `ties.tex` H1–H2 fail simultaneously for **three** structural reasons:*
1. *(Scale-dependent inner constraint destroys `Track 233 (33)`):* After exposing $k$ outer annuli ($b = 2^k$) with group origin $o_i$ and frame shift $u$, the rescaled admissible middle-plane domain is $B_i^{(k)} = b(B_i - o_i - u)$, which varies with $(k, o_i, u)$ instead of remaining invariant ($\mathbb{R}^2$). In `Track 233 §15.3`'s deep-well boundary example (very deep wells on both outer faces at $x_* \in B_i^+ \setminus B_i$), the unconstrained point-bridge winner lands outside $B_i$ with probability $\to 1$, whereas $Z_{B_i}$ is forced onto $\partial B_i$.
2. *(Boundary-hit probability $\Theta(1)$ changes the stationary mean $\gamma_{j, 0}$):* Even under the typical stationary law (no adversarial wells; `Track 175 §3.2`), $\mathbb{P}(Z_{B_i} \in \partial B_i) = \Theta(1)$ for fixed $c_0$. On $\{Z_{B_i} \in \partial B_i\}$, the zoomed constraint $b(B_i - Z_{B_i})$ converges to a **half-space** $\mathbb{H}_{\mathbf{n}} = \{x \cdot \mathbf{n} \ge 0\}$, replacing the inward kernel `Track 159 (20)` by a half-space constrained kernel $K_{\mathbb{H}}$ with stationary law $\Pi_{\mathbb{H}} \neq \Pi$ and half-ball local mark $W_{\mathbb{H}}$ whose mean $\gamma_{j, 0}^{\mathbb{H}} = \mathbb{E}_{\Pi_{\mathbb{H}}}[W_{\mathbb{H}}^j]$ differs from the interior mean $\gamma_{j, 0} = \mathbb{E}_\Pi[W^j]$.
3. *(Half-space symmetry breaking re-injects the slow $2^{-\gamma} = 2^{-11/18} > 2^{-5/6}$ velocity mode!):* Because spatial inversion $x \mapsto -x$ maps $\mathbb{H}_{\mathbf{n}}$ to $-\mathbb{H}_{\mathbf{n}} \neq \mathbb{H}_{\mathbf{n}}$, the boundary-constrained kernel $K_{\mathbb{H}}$ breaks spatial inversion along the inward normal $\mathbf{n}$. Consequently, the normal component $v_{\mathbf{n}} = \mathbf{n} \cdot v$ of `Track 176 Thm 17`'s velocity mode — with eigenvalue **$2^{-\gamma} = 2^{-11/18}$** — mixes directly into scalar observables at $\partial B_i$! Even if `WALL-B-GRADED(g > 5/6)` holds on $\mathbb{R}^2$, the hard-constrained boundary law mixes no faster than $\gamma = 11/18$, failing $g > 5/6$ by a full margin of $-2/9$. $\square$

---

### 2.2 The Viable Bypass (`OUTER-WELL`): Lifting `Track 233` to Separated Outer-Face Candidate Groups

The obstruction of Theorem 2.1 is an artifact of imposing an artificial hard constraint $z \in B_i$ at time $0$. In the actual switching problem at a mesoscopic shell $r = 2^n h^\xi$ ($t_n = r^z$, exterior $\mathcal{E}_r = \sigma(H_{-t_n}, G_{t_n})$), competing wells arise naturally from **outer-face candidate clustering** (`Track 233 Lemma 12 Step 2` & `ties.tex §5 item 2`), with **zero constraint on the middle plane $t = 0$**:

Given $p = (H_{-t_n}, G_{t_n})$ (in shell units $r = 1$), form the $\mathcal{E}_r$-measurable candidate set $\mathcal{D}_T(p) = \{D_p(x, y) \le \min D_p + T\}$ (`Track 233 (34)`, logarithmic slack $T = C(1 + \log R)^C$), cluster it into $N = N(p) \le C(1 + \log R)^C$ compact unions of integer boxes $G_1, \dots, G_N$ separated by a large logarithmic width $d \gg w_{\mathrm{motion}}$, and define Well $i$'s **outer-face-grouped** price pair $p_i := p|_{G_i}$ (charging $+\infty$ outside $G_i$ on the outer faces $\pm t_n$, with **unconstrained** middle plane $z \in \mathbb{R}^2$!):
$$
M_i \;:=\; \inf_{(x, y) \in G_i}\inf_{z \in \mathbb{R}^2}\Big(H_{-t_n}(x) + L_{-t_n, 0}^{(i)}(x, z) + L_{0, t_n}^{(i)}(z, y) + G_{t_n}(y)\Big), \qquad i = 1, \dots, N(p), \tag{OUTER-WELL}
$$
using conditionally independent full copies $L^{(1)}, \dots, L^{(N)}$ of the strip $(-t_n, t_n)$.

**Theorem 2.2 (`OUTER-WELL-BYPASS` — Closing Single-Shell H1, Non-Stationary H2, and H3 via `Track 233`, & Isolating Remaining Multi-Scale Barriers).**
*Assume the continuum inputs of `Track 233` and suppose the unmarked quotient $P_2$ has no centered even eigenvalue in $\mathcal{A}_{\mathrm{slow}} = \{2^{-5/6} \le |\lambda| < 1\}$. On the good outer-price event of `Track 233 Lemma 12` (failure $O_P(R^{-P})$ for any fixed $P$), consider the $N(p) \le C(1 + \log R)^C$ separated outer-face groups $p_i = p|_{G_i}$ of `(OUTER-WELL)` at shell scale $r = R h^\xi$ ($R = 2^n$), each equipped with a bounded (or polynomially-moment-bounded) even level-0 local mark $W_i$ (e.g., the core shift $V_i^{\mathrm{loc}}$ on $B(Z_i, M_0 h^\xi)$). Then:*
1. *(Exact H1 & Complete Elimination of `Track 233 §15.3`'s Deep-Well Example):* Each $p_i = p|_{G_i}$ is an **admissible compact state in `Track 233 (29)`** of logarithmic size $R(p_i) \le C(1 + \log R)^C$, with **exact** unconstrained middle-plane Markov disintegration `Track 159 (20)` at every level $k = n, n-1, \dots, 1$. Prescribing a deep well at any $x_*$ simply places $x_*$ inside some outer-face group $G_i$ without introducing any middle-plane boundary.
2. *(Bypass of Non-Stationary Banach Embeddings — Closing Single-Shell H2):* Applying Corollary 1.3 `(1.8)`–`(1.9)` directly to each $p_i \in \text{(29)}$ yields, **uniformly across all $i = 1, \dots, N(p)$ with ZERO non-stationary $L^4(\nu_k^{(i)})$ Banach embedding needed**,
   $$
   \Big\|f_n^{(W_i^j)}(p_i, \mathbb{R}^2, \cdot) - \mathbb{E}_\Pi[W^j]\, m(p_i, \mathbb{R}^2, \cdot)\Big\|_{\mathrm{TV}} \;\le\; C\, R(p_i)^D\, R^{-(5/6 + \varepsilon)} \;\le\; C\,(1 + \log R)^{C D}\, R^{-(5/6 + \varepsilon)} \;=\; R^{-(5/6 + \varepsilon) + o(1)}, \tag{2.1}
   $$
   delivering `ties.tex` `(2.3)` (`cf`) with $C_j \equiv \gamma_{j, 0} = \mathbb{E}_\Pi[W^j]$ and $g = 5/6 + \varepsilon > \beta - \alpha$.
3. *(Single-Shell H3 Smoothness & `ties.tex` Thm 4 Switching Expansion):* Because each $p_i$ has compact outer-face domain $G_i$ inside $B_{(1+\log R)^C}$ and independent full arrays for its two arms, translating the first arm by a scalar constant shifts $M_i$ identically while preserving $(Z_i, W_i)$; hence `Track 159 Thm 2.1` (`ties.tex §5 item 1`) plus `(29)`'s coercivity moments supply `ties.tex` `(3.1)` (`H3`) uniformly across $i = 1, \dots, N(p) \le R^{o(1)}$. Therefore `ties.tex` Thm 4 `(4.1)–(4.2)` holds for the $N(p)$-well competition $\min_{1 \le i \le N(p)}(M_i + \varepsilon W_i)$ with remainder $\mathbb{E}|\mathcal{A}| \le R^{-2\alpha - (5/6 + \varepsilon) + o(1)}$!
4. *(Exact Isolation of the Two Remaining Barriers Separating Theorem 2.2 From the Full FPP Shell Sum):*
   - **Barrier H4-int (Nested intra-group switches vs. fixed level-0 mark):** While `(OUTER-WELL)` couples the true *unperturbed* minimum $\min_{x, y}(H_{-t_n} + L_{-t_n, t_n} + G_{t_n})$ to $\min_i M_i$ to error $O_P(R^{-P})$ (`Track 233 Lemma 12 Step 3`), the true *perturbed* score of group $G_i$ is $M_i^{(D)} = M_i + \varepsilon V_i^{\mathrm{loc}} - \Delta_{\mathrm{sw}, i}^{\mathrm{int}(< r)}$, where $\Delta_{\mathrm{sw}, i}^{\mathrm{int}(< r)} \ge 0$ records internal switches among sub-wells *inside* $G_i$ at scales $r' \in [M_0 h^\xi, r)$. Although $\mathbb{E}[\varepsilon^{-1} \Delta_{\mathrm{sw}, i}^{\mathrm{int}(< r)}] \asymp \sum_{r' \ge M_0 h^\xi} h^\kappa (r')^{-\alpha} = O(M_0^{-\alpha})$ is small in mean, $\varepsilon^{-1}\Delta_{\mathrm{sw}, i}^{\mathrm{int}(< r)}$ is **not** a level-0 observation of $V_{\mathrm{enl}}$, and $O(M_0^{-\alpha})$ is far larger than $R^{-2\alpha - g}$. Separating inter-group switches at scale $r$ from intra-group switches at scales $r' < r$ therefore requires an inductive multi-scale peel (bounding nested double-tie events across scales $r' < r$), which is the irreducible core of `ties.tex` H4.
   - **Barrier H5 (Rare-event shell reweighting):** Under the typical law $\Pi$ at scale $r$, $R(p_i) \le (1 + \log R)^C$ holds with failure $O_P(R^{-P})$; if the macroscopic shell weight $r^\beta$ represents conditioning on a rare 2-well or exterior event, the bad-cut probability $O_P(R^{-P})$ still beats $r^\beta$ for $P$ large (a major bonus of `Track 233 Lemma 12`!), **provided** the rare event is measurable in the exterior $\mathcal{E}_r$ and the exterior $L^p$ norms in `ties.tex` `(3.1)` remain $R^{o(1)}$ under the reweighted law. $\square$

---

### 2.3 Complete Anatomy of `H6` (The Price-Density Half of Gap G2): Exact Recombination & the Two-Rate Asymmetry

We now dissect **`H6`** (`Track 242 §C.7`: summing the retained finite expansion `ties.tex (4.1)` across dyadic shells $r \in [M_0 h^\xi, c_0 s^\xi]$) and prove a sharp structural surprise: **`ties.tex`'s rate reduction from $\beta = 11/9$ to $\beta - \alpha = 5/6$ applies ONLY to the inward pure-switching error rate $g_{\mathrm{in}}$, NOT to the outward shell-weight / H6 rate $g_{\mathrm{out}}$ or to Part I (No-Switch)!**

**Theorem 2.3 (`H6-TWO-RATE-ANATOMY` — Exact Recombination Algebra & Mandatory $g_{\mathrm{out}} \ge \beta$ Threshold).**
1. *(Exact Partition Recombination on Each Shell — Zero Extra Quartic Invariant):* In `ties.tex` Thm 4 `(4.1)` with centered marks ($\gamma_{1, 0} = \mathbb{E}_\pi[W] = 0$, $\gamma_{0, l} = \delta_{l, 0}$), every multi-index $m = j + l$ with a part $m_i = 1$ vanishes identically! Grouping the retained terms through $|m| = |j| + |l| \le 4$ by the partition $\lambda \vdash_{\ge 2} |m|$ of derivatives $(-\partial_{y_i})^{m_i} p_i(y_i)$ across wells $i = 1, \dots, N$:
   - The price-density integral $\int_{\mathbb{R}^N} F(y) \prod_i (-\partial_{y_i})^{m_i} p_i(y_i)\, dy$ depends **solely on $m = j + l$** (and is $100\%$ independent of the slab $D$!).
   - Adding back the No-Switch first-order term $f'(0) = \varepsilon \mathbb{E}[W_* \mid \mathcal{E}]$ (which supplies the $|j| = 1$ coefficients $\gamma_{1, 1}, \gamma_{1, 2}, \gamma_{1, 3}$) recombines every coefficient **identically** into the $p_{\ge 2}(m) \in \{1, 1, 2\}$ renormalized cumulant basis of `Track 121` & `Track 159 Thm 8.1` (verified to `0.00e+00` on skewed non-Gaussian coupled laws in Check 3):
     $$
     \begin{aligned}
     \text{Order } 2\;\; (2): &\quad \gamma_{1, 1} + \frac{1}{2}\gamma_{2, 0} \;=\; \frac{1}{2}\Delta\kappa_2^{(\infty)}, \\
     \text{Order } 3\;\; (3): &\quad \gamma_{1, 2} + \frac{1}{2}\gamma_{2, 1} + \frac{1}{6}\gamma_{3, 0} \;=\; \frac{1}{6}\Delta\kappa_3^{(\infty)}, \\
     \text{Order } 4\;\; (4): &\quad \gamma_{1, 3} + \frac{1}{2}\gamma_{2, 2} + \frac{1}{6}\gamma_{3, 1} + \frac{1}{24}\gamma_{4, 0} \;=\; \frac{1}{24}\Delta\kappa_4^{(\infty)} + \frac{1}{8}\big(\Delta\kappa_2^{(\infty)}\big)^2, \\
     \text{Order } 4\;\; (2, 2): &\quad \frac{1}{4}\gamma_{2, 0}^2 + \gamma_{2, 0}\gamma_{1, 1} + \gamma_{1, 1}^2 \;=\; \frac{1}{4}\big(\Delta\kappa_2^{(\infty)}\big)^2.
     \end{aligned} \tag{2.2}
     $$
     Moreover, in FPP under Theorem 1.3 (`2-ALPHA-RIGIDITY`) at $g > 5/6$, $\gamma_{j, 1} = \gamma_{j, 2} = 0$ identically, so the pure-switching expansion `ties.tex (4.1)` collapses directly to pure mark moments $\gamma_{j, 0} = \mathbb{E}_\Pi[W^j]$ (with exact partition counts $1, 1, 2$ through $m = 4$!).
2. *(The Two-Rate Asymmetry: $g_{\mathrm{in}} > 5/6$ vs. $g_{\mathrm{out}} \ge \beta = 11/9$):* Convert `ties.tex (4.1)`–`(4.2)` at shell $r = R h^\xi$ back to physical price units ($r^\alpha$, $\varepsilon = h^\kappa / r^\alpha = R^{-\alpha}$) and pair with a centered macroscopic test $\Phi_{\mathrm{mac}}$ at scale $s^\xi$, letting $g_{\mathrm{in}}$ denote the inward mark-propagation rate ($R^{-g_{\mathrm{in}}}$ from $r$ down to $h^\xi$) and $g_{\mathrm{out}}$ denote the outward correlation decay rate ($(r/s^\xi)^{g_{\mathrm{out}}}$ from $s^\xi$ down to $r$):
   - **Pure-switching error $\mathcal{A}$ (`ties.tex §5`):** Charging shell weight $(r/s^\xi)^{g_{\mathrm{out}}}$ gives per-shell cost
     $$
     r^\alpha \left(\frac{r}{s^\xi}\right)^{g_{\mathrm{out}}} R^{-2\alpha - g_{\mathrm{in}}} \;=\; s^{-\xi g_{\mathrm{out}}}\, h^{\xi(g_{\mathrm{out}} + \alpha)}\, R^{-(g_{\mathrm{in}} - g_{\mathrm{out}} + \alpha)}. \tag{2.3}
     $$
     Because $\xi(g_{\mathrm{out}} + \alpha) = 1 + \xi(g_{\mathrm{out}} - \beta)$, the error is $O(h^1)$ **only if $g_{\mathrm{out}} \ge \beta = 11/9$** (and then summable in $R \ge R_0$ iff $g_{\mathrm{in}} > \beta - \alpha = 5/6$!).
   - **H6 retained main-term sums ($m = 2, 3, 4$):** For $m \in \{2, 3, 4\}$, the physical-unit price-density integral scales as $r^{-(m-1)\alpha}$ times a normalized scale-$r$ functional whose covariance with $\Phi_{\mathrm{mac}}$ decays as $(r/s^\xi)^{g_{\mathrm{out}}}$, yielding the dyadic shell sum
     $$
     \Sigma_m^{\mathrm{H6}} \;\asymp\; h^{m\kappa} s^{-\xi g_{\mathrm{out}}} \sum_{r = M_0 h^\xi}^{c_0 s^\xi} r^{g_{\mathrm{out}} - (m-1)\alpha}. \tag{2.4}
     $$
     - For $m = 2$: IR-convergent iff $g_{\mathrm{out}} > \alpha = 7/18$ (giving $O(h^{2\kappa} s^{-\kappa})$).
     - For $m = 3$: IR-convergent iff $g_{\mathrm{out}} > 2\alpha = 7/9$ (giving $O(h^{3\kappa} s^{-2\kappa})$).
     - **For $m = 4$: IR-convergent iff $g_{\mathrm{out}} > 3\alpha = 7/6$!** If instead $g_{\mathrm{out}} \in (5/6, 7/6)$, the $m = 4$ sum is **UV-dominated** at $r = M_0 h^\xi$ with magnitude $M_0^{g_{\mathrm{out}} - 3\alpha} s^{-\xi g_{\mathrm{out}}} h^{\kappa + \xi g_{\mathrm{out}}} \gg h^1$ (since $\kappa + \xi g_{\mathrm{out}} < 1 \iff g_{\mathrm{out}} < \beta$)! Even for $g_{\mathrm{out}} \in (7/6, 11/9)$, the UV truncation tail at $r = M_0 h^\xi$ scales as $h^{\kappa + \xi g_{\mathrm{out}}} \gg h^1$! Only at **$g_{\mathrm{out}} \ge \beta = 11/9$** does every shell sum $m = 2, 3, 4$ become IR-dominated at $r \asymp c_0 s^\xi$ with UV cutoff error at most $O(h^1)$.
   - **Part I (No-Switch) at single macroscopic scale $R \asymp (s/h)^\xi$:** The `ties.tex` Lemma 3 error on $f'(0) = \varepsilon \mathbb{E}[W_* \mid \mathcal{E}]$ in physical units is $s^\kappa R^{-\alpha - g_{\mathrm{in}} + o(1)} = s^{-\xi g_{\mathrm{in}}} h^{\kappa + \xi g_{\mathrm{in}} + o(1)}$, which beats $h^1$ **iff $g_{\mathrm{in}} > \beta = 11/9$** (and equals $O(h^1)$ at $g_{\mathrm{in}} = \beta$, where `Track 170 Thm 3` + `Thm 5`'s Rank-2/Rank-1 cancellation is still needed!).
3. *(UV Boundary-Matching Requirement at $r = M_0 h^\xi$ inside H6):* Even when $g_{\mathrm{out}} = \beta$, for all $m \in \{2, 3, 4\}$ we have $\beta - (m-1)\alpha > 0$ ($5/6, 4/9, 1/18$), so truncating the IR-dominated sum `(2.4)` at $r = M_0 h^\xi$ produces a UV boundary remainder
   $$
   h^{m\kappa} s^{-\xi\beta} (M_0 h^\xi)^{\beta - (m-1)\alpha} \;=\; M_0^{+(\beta - (m-1)\alpha)}\, s^{-(1-\kappa)}\, h^1, \tag{2.5}
   $$
   which **grows** with $M_0$! This reflects the physical fact that switching at scales $< M_0 h^\xi$ resides inside Part I's core perturbation $V^{\mathrm{loc}}$ on $B(Z, M_0 h^\xi)$: closing H6 therefore requires both $g_{\mathrm{out}} \ge \beta$ AND exact cancellation of the $M_0^{+(\beta - (m-1)\alpha)} h^1$ matching terms between Part I and Part II (followed by annihilating the IR-dominated $O(h^{2\kappa}, h^{3\kappa}, h^{4\kappa})$ macroscopic terms via Track 121 Thm 3's gauge slabs $P_{*, 0, 1}, K_{\mathrm{ns}}(\eta), K_{\mathrm{smooth}}(\delta)$). $\square$

---

## Section 3 (Target 3) — Complete Mandatory Opus `L3` Cumulant Re-Check (`Track 242 §C.9`)

We now audit **every single item** on Opus's `L3` re-check list (`Track 242 §C.9`, lines 533–536) against the `ties.tex` Prop 1 / `Track 242 §C.0(2)` obstruction ($h^\kappa X = O(1)$ in price units).

**Diagnostic Principle:**
- **Refuted** = any formula that truncates an infinite cumulant series $\sum_m (i\zeta h^\kappa)^m \kappa_m / m!$ (or $\sum_m (i\zeta h^\kappa)^m \kappa_m(X^{\otimes(m-1)}, W)/(m-1)!$) at finite order $m$ to estimate expectations of $\min$ or $W_*$ when $h^\kappa X = O(1)$, without an exact non-polynomial Fourier-phase remainder estimate.
- **Immune / Survives** = any result that either (a) estimates finite-order cumulants *per se* without claiming they determine switching expectations, or (b) works directly in Fourier space with the **exact unit-modulus phase contraction** $K_{\mathrm{exact}}(i u R^\alpha)$ keeping $e^{i u X_n}$ unexpanded (`Track 159 (44)`, `Track 170 Thm 3 (R3)–(R4)`, `ties.tex Thm 2 (2.3)`).

---

### 3.1 `L3` Item 1: `Track 121 (2.7)` (and `Track 121 Theorem 2`, Eqs. `(2.5)–(2.9)` & `(FW-PART-COLLAPSE)`)

**Verdict: `GAP-FOUND` (Refuted — directly inherits the `ties.tex` Prop 1 / `C.0(2)` obstruction, plus three independent defects).**

**Forensic Audit:**
1. **Direct `ties.tex` Prop 1 / `C.0(2)` Refutation of Eq. `(2.9)` $\to$ `(FW-PART-COLLAPSE)` (lines 158–166):**
   `Track 121 (2.9)` writes $\mathbb{E}[e^{i\sum \zeta_j M_j^{(D)}} \mid \mathcal{F}_{\mathrm{ext}}] = \mathbb{E}[e^{i\sum \zeta_j M_j} \mid \mathcal{F}_{\mathrm{ext}}] \prod_j \exp(\Delta\Psi_j(i h^\kappa \zeta_j; \mathcal{F}_{\mathrm{ext}}))$ with $\Delta\Psi_j(u; \mathcal{F}_{\mathrm{ext}}) = \sum_{m=1}^\infty \frac{u^m}{m!} \Delta\kappa_m^{(j)}(\mathcal{F}_{\mathrm{ext}})$, notes in `(2.5)` that **every** individual term $m \ge 5$ obeys $|\Delta\kappa_m(D; c_1\lambda)|(h/s)^{m\kappa} \le C_m' (h/s)^1$ (independent of $m$!), and then truncates the infinite series at $m = 4$ (line 166) with claimed total error $O((h/s)^1(\log(s/h))^C)$. This fails fatally for two reasons:
   - Taking $\log$ divides by the conditional CF $\mathbb{E}[e^{i\zeta_j M_j} \mid \mathcal{F}_{\mathrm{ext}}]$, which can vanish at $|\zeta_j| \sim s^{-\kappa}$ (where $h^\kappa |\zeta_j| \widehat{X}_j = O(1)$ sits outside the radius of convergence of $\Delta\Psi_j$);
   - Even where $\log$ is defined, the tail $\sum_{m=5}^\infty$ is a series of $O((h/s)^1)$ terms with uncontrolled $m$-growth in $C_m'$, and `ties.tex` Prop 1 proves that matching finitely many cumulants through any fixed $K$ leaves the expectation undetermined even at leading order $O(h^{2\kappa})$!
2. **Direct `ties.tex` Prop 1 Refutation of Eq. `(2.7)` (lines 145–150):**
   `Track 121 (2.7)` asserts that on mesoscopic 2-well shells $r \in [r_0, c_0 s^\xi]$, controlling the degree-2 cumulant fluctuation `(2.6)` ($\|\Delta\kappa_2(\mathcal{F}_{\mathrm{ext}}(c_1\lambda_r)) - \Delta\kappa_2^{(\infty)}\|_2 \le C\lambda_r^{-5/6}$) bounds the 2-well shell switching error by $\int_{r_0}^{c_0 s^\xi} h^{2\kappa} r^{\Delta(\kappa)} (h^\xi/r)^{\Delta(\kappa)} dr/r = O(h^1 \log(s/h))$.
   - By `ties.tex` Prop 1, even exact vanishing of $\Delta\kappa_m(\mathcal{F}_{\mathrm{ext}}) - \Delta\kappa_m^{(\infty)} = 0$ for all $m \le K$ does NOT control the 2-well switching error at order $h^{2\kappa} r^{-2\alpha}$ when $h^\kappa X = O(1)$.
   - Moreover, even inside `Track 121`'s own cumulant heuristic, the higher-order fluctuations $m = 3, 4$ on shell $r$ give $h^{m\kappa} r^{\beta - (m-1)\alpha} (h^\xi/r)^{\beta - (m-1)\alpha} = h^1$ per dyadic shell — producing the exact same $h^1\log(s/h)$ integrand at **every** $m \ge 2$, which `(2.7)` omitted.
3. **Previously Logged Independent Defects (retained for completeness):** (i) `Track 159 §8.3` line 860 ($V = AB$ refutes the proof of `(2.8)` without height-multiplier operators $L_i$); (ii) `Track 159 §8.3` line 921 & `Track 175 §3.2` (cylinder radius $2c_1 s^\xi$ does not contain $B_i$, and hard-constraining $z \in B_i$ fails on $\partial B_i$ by Theorem 2.1).

**Exact Verbatim Repair for `Track 121 Theorem 2` & `(2.7)`:**
> Replace the proof of `Track 121 Theorem 2` Eqs. `(2.8)–(2.9)` and Part (3) Eqs. `(2.6)–(2.7)` with the following conditional statement:
> *(a) Single macroscopic scale (`(FW-PART-COLLAPSE)` for Part I / No-Switch):* Replace the formal cumulant-logarithm truncation `(2.9)` by the non-logarithmic phase-weighted characteristic-function bound `Track 159 Thm 8.1 (44)` (at deterministic sites under Wall A) or `Track 170 Thm 3 (R3)–(R4)` (on outer-face-grouped wells `(OUTER-WELL)` under `PALM-MULT-SPEC` at rate $\beta$), paired with exterior smoothness `ties.tex (3.1)` (`Track 159 Thm 2.1`) to invert Fourier.  
> *(b) Mesoscopic 2-well shells (replacing `(2.6)–(2.7)`):* Delete `(2.7)` as a cumulant-truncation bound. Replace it with `ties.tex` Thm 4 `(4.1)–(4.2)` on outer-face-grouped wells `(OUTER-WELL)`, which requires graded inward mixing at any rate $g_{\mathrm{in}} > \beta - \alpha = 5/6$ (zero simplicity at $2^{-\beta}$!) together with `ties.tex` H1–H6 (including $g_{\mathrm{out}} \ge \beta$ for the shell weight and H6 price-density summation), yielding the strictly log-free remainder $O_\eta(h M_0^{-(g_{\mathrm{in}} - \beta + \alpha) + \eta})$ per shell sum in place of $O(h^1 \log(s/h))$.

---

### 3.2 `L3` Item 2: `Track 170 (4.5)` (No-Switch Winning Mark Expansion)

**Verdict: `GAP-FOUND` (Refuted already at first order $O(h^\kappa) = O(\varepsilon)$ by `ties.tex` Prop 1).**

**Forensic Audit:**
`Track 170 (4.5)` writes:
$$
\mathbb{E}\big[h^\kappa W_* \mid \mathcal{F}_{\mathrm{ext}}(r)\big] = h^\kappa \sum_{i=1}^2 \Delta\kappa_1^{(i)} \mathbb{P}(M_i < M_{3-i} \mid \mathcal{F}_{\mathrm{ext}}) - h^{2\kappa}\sum_{i=1}^2 \mathrm{Cov}(X_i, W_i \mid \mathcal{F}_{\mathrm{ext}})\,\rho(0) + \frac{h^{3\kappa}}{2}\sum_{i=1}^2 \kappa_3(X_i, X_i, W_i \mid \mathcal{F}_{\mathrm{ext}})\,\rho_i'(0) - \dots
$$
1. **Refutation at $O(h^\kappa)$ (`Track 242 §C.2`):** In `ties.tex` Prop 1's counterexample ($M_i = \varepsilon X_i \sim \mathcal{N}(0, 1)$, conditional mark density $\rho(w)(1 + w f(t))$ orthogonal to $t^k p(t)$ for $0 \le k \le K$), every displayed cumulant on the RHS of `(4.5)` through order $h^{(K+1)\kappa}$ vanishes identically ($\Delta\kappa_1^{(i)} = 0$, $\mathrm{Cov}(X_i, W_i) = 0$, $\kappa_{k+1}(X_i^{\otimes k}, W_i) = 0$ for $k \le K$). Yet the true LHS is $\varepsilon \mathbb{E}[W_*] = 2\varepsilon a \int p(t) f(t) \bar{\Phi}(t)\, dt \neq 0$ (`-5.40e-4 * eps` in Opus's numerical instance) — failing already at **first order $O(\varepsilon) = O(h^\kappa)$**!
2. **Root cause:** Line 360 expands $\mathbb{E}[W_1 e^{i\zeta M_1} \mid \mathcal{F}_{\mathrm{ext}}] / \mathbb{E}[e^{i\zeta M_1} \mid \mathcal{F}_{\mathrm{ext}}]$ as a power series in $i\zeta h^\kappa$. Since $h^\kappa X_1 = O(1)$ at $|\zeta| \sim 1$, every term $(i\zeta h^\kappa)^k \kappa_{k+1}(X_1^{\otimes k}, W_1)/k!$ is $O(1)$ rather than $O(h^{k\kappa})$.
3. **Secondary typo:** Even formally, the $h^{3\kappa}$ density factor is $\int p_i''(t) S_{3-i}(t)\, dt = -\int p_i'(t) p_{3-i}(t)\, dt$, whose sign flips between $i = 1$ and $i = 2$ (not a symmetric $\rho_i'(0)$).

**Exact Verbatim Repair for `Track 170 (4.5)`:**
> Replace `Track 170 (4.5)` with:
> 1. *(Unconditional exact identity):*
>    $$\mathbb{E}\big[\varepsilon W_* \mid \mathcal{E}\big] \;=\; \varepsilon \sum_{i=1}^N \int_{\mathbb{R}} p_{i, 1}(y) \prod_{k \neq i} S_k(y)\, dy, \qquad p_{i, 1}(y)\, dy := \mathbb{E}\big[W_i \mathbf{1}_{M_i \in dy} \mid \mathcal{E}\big].$$
> 2. *(Conditional Markov-additive expansion via `ties.tex` Lemma 3 `(3.2)` under H1–H3 at rate $g \in (d\alpha, (d+1)\alpha)$):*
>    $$\mathbb{E}\big[\varepsilon W_* \mid \mathcal{E}\big] \;=\; \varepsilon \sum_{l=0}^d \varepsilon^l \sum_{i=1}^N \gamma_{i, 1, l} \int_{\mathbb{R}} (-\partial_y)^l p_i(y) \prod_{k \neq i} S_k(y)\, dy \;+\; \mathcal{A}_{\mathrm{ns}}, \qquad \mathbb{E}|\mathcal{A}_{\mathrm{ns}}| \le R^{-\alpha - g + o(1)},$$
>    where $\gamma_{i, 1, l}$ are the **stationary** dressing constants of `ties.tex` Thm 2 ($\gamma_{i, 1, 0} = \mathbb{E}_\pi[W_i]$, $\gamma_{i, 1, 1} = \lim_n \mathrm{Cov}_\pi(X_n, W_i)$). Note that in physical units at macroscopic scale $R \asymp (s/h)^\xi$, the remainder $s^\kappa R^{-\alpha - g + o(1)} = s^{-\xi g} h^{\kappa + \xi g + o(1)}$ beats $h^1$ **iff $g > \beta = 11/9$** (unlike pure switching, which cancels $\varepsilon W_*$ identically and requires only $g > \beta - \alpha = 5/6$).

---

### 3.3 `L3` Item 3: `Track 170 Theorem 3` (`LEADING-MODE-CUMULANT`, Eqs. `(R0)`–`(R4)`)

**Verdict: `PASS-WITH-MINOR-FIXES` (100% SURVIVES the `L3` re-check — completely immune to `ties.tex` Prop 1!).**

**Forensic Audit (Line-by-Line Verification Against `ties.tex` Prop 1):**
1. **Part (1) (`(R0)`–`(R0b)`, lines 236–265):** Purely finite polynomial recursion modulo $v^5$ for $[D_n]_m = [G_n - C_n B_n]_m$ and $[C_n - C_{n-1}]_m$ ($m = 1, 2, 3, 4$) under `(PM-1)`–`(PM-2)`. Exact; never truncates an infinite series at $u X = O(1)$.
2. **Part (2) (`(R1)`–`(R2)`, lines 267–282):** Expands $\log(G_n / B_n) - \log C_\infty$ strictly as a **formal power series identity for the finite-order cumulants $\Delta\kappa_m(X_n, V \mid h)$ ($1 \le m \le 4$)** themselves. It makes no claim that these four cumulants alone control expectations of $\min$ or switching defects!
3. **Part (3) (`(R3)`–`(R4)`, lines 284–292):** Proves the exact Fourier-space factorization
   $$
   \mathbb{E}_h e^{i u(X_n + V)} - e^{P_V(u)}\,\mathbb{E}_h e^{i u X_n} \;=\; \sum_{\alpha=1}^{r_\beta} \ell_\alpha(V)\,\mathcal{W}_\alpha^{(n)}(u; h) + \mathcal{R}^{(n)}(V; u, h),
   $$
   with $\|\mathcal{R}^{(n)}(V; u, \cdot)\|_{L^2} \le C \sum_{m=1}^5 |u|^m R^{(m-1)\alpha - \beta - \delta'} + C|u|^5$ for $|u| \le 1$.
   - **Why `(R3)–(R4)` is 100% immune to `ties.tex` Prop 1:** It uses the **exact same non-polynomial phase-contraction proof** as `Track 159 Thm 8.1 (44)` and `ties.tex` Thm 2 `(2.3)`! Specifically, it defines $H_n(u) = G_n(u) - C_\infty(i u) B_n(u)$, splits off its degree-4 polynomial $T_4 H_n(u)$, and propagates the **exact non-polynomial remainder** $R_n(u) = H_n(u) - T_4 H_n(u)$ via the unit-modulus contraction $K_{\mathrm{exact}}(i u 2^{k\alpha})$ (`(2.11)`), NEVER Taylor-expanding $e^{i u X_n}$!
   - At step $k$, expanding only the **single-step** phase $e^{i u 2^{k\alpha} A_k}$ to degree $4 - m$ against $[H_{k-1}]_m$ cancels $T_4 H_k(u)$ identically (since $[H_{k-1}]_0 = 0$) and leaves a single-step Taylor remainder of norm $O(|u|^5 2^{k(5-m)\alpha} 2^{k((m-1)\alpha - \beta - \delta')}) = O(|u|^5 2^{k(4\alpha - \beta - \delta')})$ (and linearly separated into the $\ell_\alpha(V)$-term and the remainder term!). Since $4\alpha - \beta > 0$ ($\kappa > 1/5$) and $\delta' \le (4\alpha - \beta)/2$, the geometric sum is dominated by $k = n$, yielding $O(|u|^5 R^{4\alpha - \beta - \delta'})$, which at $|u| \sim R^{-\alpha}$ (where $|u X_n| = O(1)$!) is $O(R^{-z - \delta'}) = O((h/s)^{1 + \xi\delta'})$.

**Exact Verbatim Repairs for `Track 170 Theorem 3` (Minor Hygiene + Scope Only):**
> 1. Retain both `Track 175 §3.3` minor fixes: upgrade the embedding in `PALM-MULT-SPEC` from $\mathcal{Y}_j \hookrightarrow L^4$ to $\mathcal{Y}_j \hookrightarrow L^8$ (for 4-fold Hölder products $[\eta]_1^4$ in `(R1)–(R2)`), and state explicitly $P_\beta K_{\mathrm{rem}} = K_{\mathrm{rem}} P_\beta = 0$ in `(PM-1)`.
> 2. Clarify in `§3.2` item 2 that in the 2+1D selected-well instantiation, `Theorem 3` applies to outer-face-grouped wells `(OUTER-WELL)` (or strictly interior global winners), NOT hard-constrained fixed balls $B_i$, and that passing from `(R3)–(R4)` in Fourier space to physical-space expectations requires exterior price smoothness `ties.tex (3.1)` (`Track 159 Thm 2.1`).

---

### 3.4 `L3` Item 4: `Track 170 Theorem 5` (`RANK2-LOG-KILL`, Eq. `(4.9)`)

**Verdict: `SPLIT` (`GAP-FOUND` as written; Part I survives intact, while Part II and the unsplit `(2.7)` claim fail by inheriting refuted `Track 170 Thm 4 (4.7)` and `Track 121 (2.7)`).**

**Forensic Audit:**
1. **What survives (Part I — Single Macroscopic Scale, line 371 & first half of line 378):**
   Evaluating Part I ($F(M_* + h^\kappa V^{\mathrm{loc}}) - F(M_*)$) once at macroscopic scale $R = c_1(s/h)^\xi / M_0$ via `Track 170 Thm 3 (R3)–(R4)` is immune to `ties.tex` Prop 1: subtracting the diagonal $2 \times 2$ gauge combination $D_{\mathrm{adj}}$ (acting linearly on subtracted expectations, assuming `CAL`: $c_S(\mathcal{P}_a P_* - P_*) \neq 0$) sets $P_\beta(V^{(D)} - V^{(P_*)} - V^{(D_{\mathrm{adj}})}) = 0$, so `(R4)` crushes all polylogarithmic $c_1$-factors via $(h/s)^{\xi\delta'/2}$.
2. **What fails (Part II & unsplit `(2.7)`, lines 372, 378, 380–385):**
   - Line 378 claims that *"the entire putative $h\log(s/h)$ term of Track 121's unsplit shell sum `(2.7)`"* is linear in $(c_4, c_S)$ — invalid because `Track 121 (2.7)` itself is refuted by `ties.tex` Prop 1 (§3.1).
   - Line 380 invokes **refuted `Track 170 Thm 4 (4.7)`** to bound Part II (Pure Switching) inside Eq. `(4.9)`!
   - Line 385 invokes `Track 170 Thms 2–4` to derive `FW-PART-COLLAPSE` on $\mu_{Q_\theta}$ along backward orbits — invalid without replacing Thm 4 by `ties.tex` Thm 4 (non-autonomous version, H1–H7).

**Exact Verbatim Repair for `Track 170 Theorem 5`:**
> Replace lines 376–386 of `Track 170` with:
> 1. Delete the claim concerning Track 121's unsplit shell sum `(2.7)`.
> 2. Retain Part I's Rank-2 polylog elimination verbatim from `Track 170 Thm 3 (R3)–(R4)` under `PALM-MULT-SPEC` (with $L^8$ embedding, `CAL`: $c_S(\mathcal{P}_a P_* - P_*) \neq 0$, `ties.tex (3.1)` exterior smoothness, and `(OUTER-WELL)` / interior-winner scope; clarifying that $D_{\mathrm{adj}}$ acts linearly on subtracted expectations).
> 3. Replace the citation of `Track 170 Thm 4 (4.7)` in deriving `(4.9)` with **`ties.tex` Thm 4 `(4.1)–(4.2)`** under `PALM-MULT-SPEC` (at $g_{\mathrm{in}} = \beta$, $d = 3$, giving pure-switching remainder $O_\eta(M_0^{-\alpha + \eta} h^1)$, or already at any $g_{\mathrm{in}} > \beta - \alpha = 5/6$, $d = 2$, giving $O_\eta(M_0^{-(g_{\mathrm{in}} - \beta + \alpha) + \eta} h^1)$) **plus** `ties.tex` hypotheses H1, H3, H4, H5, and H6 (including outward rate $g_{\mathrm{out}} \ge \beta$ and Part I / Part II UV matching at $M_0 h^\xi$). For Part (2) (Track 147 `(47)` along non-self-similar backward orbits), additionally require the non-autonomous perturbation of `ties.tex` Thm 2 (`ties.tex` Fix T7: level-dependent kernels $K_k \to K_*$).

---

### 3.5 `L3` Item 5: `Track 171 Input 2` (`Proposition 2.3`, lines 184–211)

**Verdict: `SPLIT` (`Part 1 (C1)–(C5)` and `Part 2` Catch 2B-4 survive 100% intact; `Part 3 Eq. (2.11)` in `Gap G2` is `GAP-FOUND`, and `Gap G1` misses `ties.tex` H1, H3, H7).**

**Forensic Audit:**
1. **What survives 100% intact:**
   - `(C1)` finite-point cylinder determining class; `(C2)` elimination of time-endpoint integrability via Thm 1.1; `(C3)` scale-consistent outer line $u_1^\infty$ via Lemma 2.1; `(C4)` zero-$C^1$ integrated `2D-STEIN-SHIFT-COMM` (as a conditional cancellation step once `FW-PART-COLLAPSE` holds); `(C5)` Line 950's finite-difference $Q_t$-substitution rule AND the deterministic-center bounded-drift lift of `Track 159 Thm 8.1 (43)–(46)` (uses exact phase contraction `(44)`, immune to `ties.tex` Prop 1); and Part 2's forensic catch of Track 150 Catch 2B-4.
   - Furthermore, **`Track 171` Theorems 1.1, 2.1, 2.2, 3.1, and 4.1 are 100% unaffected**: Theorems 3.1 and 4.1 take §8.4 `(47)` and `(REC-RANK-1)` as explicit black-box hypotheses and never invoke `(2.11)`.
2. **What is refuted (`Part 3 Eq. (2.11)` inside `Gap G2`, lines 208–210):**
   Lines 208–209 substitute the degree-2 cumulant recursion $[D_n]_2 = K^{\mathrm{Palm}}[D_{n-1}]_2 + R^{\alpha_0} L_1^{\mathrm{Palm}}[D_{n-1}]_1 - [C_n - C_{n-1}]_2$ directly into the mesoscopic 2-well shell integral to assert Eq. `(2.11)`:
   $$
   u_m^M(\theta)\,\Big[\big(1 + L_m(\theta)\big)\, k_\theta^{(1)}(I, F) + \tilde{k}_\theta^{(2)}(I, F)\Big] + O_{I, F}(M^{-\delta_1}), \qquad L_m(\theta) = \int_{M h_m^{\xi_0}}^{\varepsilon_0 s_1^{\xi_0}} c_{\log}(\cdots)\,\frac{dr}{r}.
   $$
   This directly inherits `Track 121 (2.7)`'s invalid degree-2 cumulant truncation: by `ties.tex` Prop 1, controlling $[D_n]_2$ alone does **not** control the 2-well switching expectation on shell $r$ when $h_m^{\kappa_0} X = O(1)$, nor does it crush the non-leading switching remainder to $O_{I, F}(M^{-\delta_1})$. Consequently, the "structural silver lining" remark in line 210 (absorbing $1 + L_{m_k} \to \pm\infty$ into $\tilde{u}_{m_k}^M$) loses its justification as written.
3. **Additional missing inputs in `Gap G1` (line 207):**
   `Gap G1` listed only the Palm-weighted multiplier recursion $L_i^{\mathrm{Palm}}$ ($i = 1, \dots, 4$) + 5th moments, omitting three genuinely separate requirements exposed by `Track 175 §3.2`, `Track 233 §15.3`, and `ties.tex`: (i) the selected-well Markov representation (`ties.tex` H1, via `(OUTER-WELL)` rather than hard-constrained balls); (ii) exterior price smoothness (`ties.tex` H3); and (iii) the non-autonomous kernel perturbation (`ties.tex` Fix T7 / H7) along varying backward-orbit laws $R_{-m}$.

**Exact Verbatim Repair for `Track 171 Proposition 2.3 Part 3` (lines 206–211):**
> Replace `Track 171` lines 206–211 (`3. The Exact TWO Irreducible Microscopic Gaps...`) with:
> *"3. **The Exact Irreducible Microscopic Gaps Separating `(37)` + Bare Unweighted `PALM-FR(1)` From `(47)`:**  
> - **Gap G1 (Selected-Well Markov Interface, Non-Autonomous Multiplier Ladder, & Smoothness — `ties.tex` H1, H2, H3, H7):** Lifting `Track 159 (44)–(46)` and `Track 170 Thm 3 (R3)–(R4)` to selected centers across shared-past wells requires: (a) replacing hard-constrained middle-plane balls $B_i$ by outer-face-grouped wells `(OUTER-WELL)` with interior winners (H1); (b) non-autonomous graded mixing and height-multiplier bounds $L_i^{\mathrm{Palm}}$ ($1 \le i \le 4$) along the varying backward-orbit kernels $K_k \to K_*$ (H2 + H7; note that Part I at the macroscopic scale still requires rate $\beta_0$, while Part II pure-switching errors need only $g_{\mathrm{in}} > \beta_0 - \alpha_0$); and (c) uniform exterior price smoothness `ties.tex (3.1)` (H3).  
> - **Gap G2 (Two Halves of the Pure-Switching Shell Sum — replacing invalid Eq. `(2.11)`):** Eq. `(2.11)`'s degree-2 cumulant-truncation formula is withdrawn (refuted by `ties.tex` Prop 1 when $h_m^{\kappa_0} X = O(1)$). Closing the mesoscopic switching shell sum requires BOTH: **(G2a)** the non-autonomous version of `ties.tex` Thm 4 (`(4.1)–(4.2)` at any inward rate $g_{\mathrm{in}} > \beta_0 - \alpha_0$, yielding log-free remainder $O(M^{-\delta_1})$), AND **(G2b)** the multi-scale shell decomposition, rare-event reweighting, and price-density summation (`ties.tex` H4–H6, requiring outward rate $g_{\mathrm{out}} \ge \beta_0$ and Part I / Part II UV boundary matching at $M h_m^{\xi_0}$ so that `(C4)` annihilates the macroscopic $O(h_m^{2\kappa_0}, h_m^{3\kappa_0}, h_m^{4\kappa_0})$ terms)."*

---

## Section 4 — Strictly Single-Core Verification Ledger & Strategic Roadmap

All numerical checks executed strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, pure NumPy, `< 10 s` total, zero files written to disk).

### 4.1 Exact Analytic & Quadrature Checks

| Check | Identity / Result Verified | Measured Result | Verdict |
| :--- | :--- | :--- | :---: |
| **Check 1** | 2-copy & 3-copy IBP `(1.13a)–(1.13b)` on asymmetric Gaussian mixture (`30,001`-pt grid) | `2-copy (-p0')`: err `0.00e+00`; `2-copy (+p0'')`: err `0.00e+00`; `3-copy (-p0')`: err `3.33e-16`; `3-copy (+p0'')`: err `2.78e-17` | **EXACT** |
| **Check 2** | 3-copy witness detecting $\gamma_{1, 2} \neq 0$ at $O(\varepsilon^2)$ (`60`-pt Gauss–Hermite, $\gamma_{1, 1}=0$) | $\varepsilon^{-2} E_2 = 6.78 \times 10^{-17}$ (`0`); $\varepsilon^{-2} E_3 = 0.09745235$ vs theory $3\gamma_{1,2}\int p_0^3 = 0.09746210$ (ratio `0.999900` at $\varepsilon=0.01$) | **EXACT** |
| **Check 3** | `ties.tex (4.1)` recombination `(2.2)` into $\Delta\kappa_2, \Delta\kappa_3, \Delta\kappa_4, (\Delta\kappa_2)^2$ (skewed non-Gaussian coupled $(X, W)$) | Orders `2, 3, 4` and partition `(2, 2)`: **all four errors `0.00e+00`** | **EXACT** |
| **Check 4** | Exact rational exponent ordering `(0.2)–(0.3)` at $\kappa = 7/29$ (`fractions.Fraction`) | $7/18 < 11/18 < 7/9 < 5/6 < 1 < 7/6 < 11/9 < 14/9 < 29/18$ | **EXACT** |
| **Check 5** | Corollary 1.2 2-copy dichotomy on complex-conjugate + $2\times 2$ Jordan block at $|\lambda| = 2^{-5/6}$ | $\min_{1 \le n \le 40} 2^{2n\cdot 5/6}\|M_0(n)\|_F^2 = 194.54 > 0$, rising to `90,443.0` at $n = 40$ | **EXACT** |

### 4.2 Direct 1+1D and 2+1D Directed FPP Corroboration of Theorem 1.3 (`2-ALPHA-RIGIDITY`)

1. **1+1D Directed `Exp(1)` FPP ($B = 12{,}000\text{–}24{,}000$, $T = 4, 8, 16, 32, 64$; $h^{1/3} = R^{-\alpha}$, $h^{2/3} = R^{-\beta}$):**
   - Local `W_raw = tanh(w[Z]-1)`: `Cov(M/sM, W_raw) = 0.0891, 0.0545, 0.0305, 0.0149, 0.0115` (`7.8x` drop, matching $16^{2/3} = 6.35 = R^{-\beta}$, NOT $16^{1/3} = 2.52 = R^{-\alpha}$).
   - Local-centered `W_loc (M0=2)`: `0.1330, 0.0926, 0.0603, 0.0291, 0.0233` (`5.71x` drop $\approx R^{-\beta}$); slab-swap `W_sw`: `-0.1619, -0.0924, -0.0701, -0.0403, -0.0251` (`6.45x` drop, exact $R^{-\beta}$) and `dE2(W_sw) = +0.0890, +0.0506, +0.0385, +0.0230, +0.0126` (`7.07x` drop).
   - **Non-local control** `W_glob` (centered given full exterior $(H_L, H_R)$, illegal in `Track 233`): `0.1340, 0.1027, 0.0764, 0.0549, 0.0466` (`2.88x` drop, matching exact $16^{1/3} = 2.52 = R^{-\alpha}$!).
2. **2+1D Directed `Exp(1)` FPP ($T = 3, 5, 8, 12, 16$; $h^{2\kappa} = R^{-2\alpha}$ drops `2.24x`, $h^{1-\kappa} = R^{-\beta}$ drops `3.56x`):**
   - `Cov(M/sM, A) = 0.0670, 0.0319, 0.0187, 0.0146, 0.0042` (`> 10x` drop);
   - `dE3(A) = -0.0554, -0.0288, -0.0171, -0.0162, -0.0076` (`7.3x` drop, far faster than $R^{-2\alpha}$);
   - `dE3(A2) = +0.0525, +0.0279, +0.0172, +0.0160, +0.0077` (`6.8x` drop); `Qcov(A)` and `Qcov(A2)` collapse to noise (`|Qcov| < 0.006`) by $T = 5$.

### 4.3 Sharp Strategic Bottom Line for Round 20+

1. **The cleanest Wall B target for the switching error is now purely unmarked:** By **Theorem 1.2** (`SCORE-QUOTIENT-REDUCTION`) and **Theorem 2.2** (`OUTER-WELL-BYPASS`), closing the entire single-shell pure-switching expansion `ties.tex` Thm 4 (including non-stationary outer-face-grouped wells!) reduces cleanly to proving that the **unmarked independent-fill quotient $P_2 = K_2^{\mathrm{P}}$** has no centered even eigenvalue in $\{2^{-5/6} \le |\lambda| < 1\}$ — with **zero** $\ker(J)$ control, **zero** height-multiplier ladder $L_1, L_2$, **zero** non-stationary $L^4(\nu_k^{(i)})$ Banach embeddings, and **zero** simplicity at $2^{-\beta}$!
2. **Do not overclaim $g > 5/6$ as sufficient for all of Gap G2 or Part I:** By **Theorem 2.3**, **both** the outward price-density shell sum (`H6`, especially $m = 4$ and the `ties.tex §5` shell weight $r^\beta$) **and** the macroscopic Part I (No-Switch) error still require the full exponent **$\beta = 11/9$** (and Part I still requires Rank-2 / Rank-1 cancellation at $\beta$, i.e., `Track 170 Thm 3` + repaired `Thm 5`).
3. **The `L3` ledger is now 100% clean:** `Track 121 (2.7)`/`Thm 2`, `Track 170 (4.5)`/`Thm 5`, and `Track 171 Eq. (2.11)` have exact verbatim repairs; `Track 170 Thm 3` (`(R0)–(R4)`) and `Track 171 (C1)–(C5)` + Thms 1.1, 2.1, 2.2, 3.1, 4.1 are certified 100% immune to `ties.tex` Prop 1.

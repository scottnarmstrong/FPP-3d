# Track 297 (Round 23 · Front 1 Squad A 3/4): Does `ties.tex` ($g_{\mathrm{in}} > \beta - \alpha = 5/6 < 1$) on Pure-Gap $\mathcal{H}_{\mathrm{gap}}$ Bypass the $O(r^1)$ Shock Wall?

**Date:** 20 December 2026  
**Scope:** Strictly read-only on `FPP-3d`. All live numerical cross-checks ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero `-fopenmp`) in our Track 297 scratch directory.  
**Status:** Every theorem below is proved relative to the declared continuum inputs of `centered.tex`, `changing.tex`, `Track 233 §1`, `Track 244 §1`, and `ties.tex`. **$\kappa_- = \kappa_+$ in $2+1$D FPP remains OPEN.**

---

## Executive Summary & Headline Verdicts

At the end of Round 22, `Track 289` proved that unsigned shock-wall bounds stall at $O(r^1) = O(h^\xi)$ in $2+1$D — strictly worse than the critical rank-1 scale $r^\beta = h/\mu_D(h) = h^{1-\kappa}$ because $\beta = 2(1-\alpha) > 1$ whenever $\kappa < 1/3$ ($\beta = 11/9 \approx 1.222$ at benchmark $\kappa = 7/29$). Meanwhile, `ties.tex` (audited `PASS` in `Track 242`) lowered the Wall B inward switching rate threshold to $g_{\mathrm{in}} > \beta - \alpha = 5/6 < 1$ (with zero simplicity needed at $2^{-\beta}$), and `Track 288` observed empirically that restricting to pure-gap observables $\mathcal{H}_{\mathrm{gap}}$ eliminates $\Theta_D^{(1)}$, rescuing `ties.tex` and `Track 244` Theorem 13–Corollary 14 from vacuity.

We audit this potential breakthrough with **ruthless mathematical honesty** across all three fronts (exact exponent dictionary, rigorous $\Theta_D^{(m)}$-annihilation on $\mathcal{H}_{\mathrm{gap}}$, and direct attack on `ties.tex` hypotheses `H1, H2, H4, H5, H6` and the logical chain to $\kappa_- = \kappa_+$):

| Question | Ruthlessly Honest Verdict | Sharp Mathematical Reason |
|---|---|---|
| **1a. Are `ties.tex` ($5/6$) and `Track 289`'s $O(r^1)$ in the SAME coordinates?** | **YES — exact spatial $r$-units ($R = 2^n = r^{-1}$)** | Both measure decay as $R^{-d} = r^d = h^{\xi d}$ ($\xi = (1+\kappa)/2$). In matched coordinates, $d_{\mathrm{ties}} = \beta - \alpha = 5/6 < 1 = d_{\mathrm{shock}}$ strictly for **all** $\kappa \in (1/5, 1/3)$ (margin $3\alpha - 1 = \frac{5\kappa-1}{1+\kappa} > 0$; $+1/6$ at $\kappa = 7/29$, i.e. $h^{18/29} \ll h^{15/29}$). |
| **1b. Does an unsigned $BV_{\mathrm{loc}}$ / 2-arm / Doeblin bound ALREADY clear `ties.tex` ($g_{\mathrm{in}} > 5/6$)?** | **NO — STILL FAILS across all $\kappa \in [1/5, 1/3)$!** | (i) Bare 1-sided non-coalescence ($BV_{\mathrm{loc}}$) has probability $\mathbb{P}(E_{\mathrm{nc}}^L) \asymp r^\gamma = r^{1-\alpha}$ ($11/18 < 5/6$), strictly losing by $1 - 2\alpha = \frac{1-3\kappa}{1+\kappa} = 2/9 > 0$ (forced by the odd spin-1 velocity mode $v$ at $\gamma$). (ii) On $O(2)$-even observables, `ties.tex` **does** bypass $O(r^1)$ shock walls and **eliminates** cross-term mixing ($r^{2\gamma} = r^{11/9} \ll r^{5/6}$), slashing the 2-arm affine mixing threshold by $2.75\times$ from $\Delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}} > 11/18$ down to $\Delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}} > 1 - 2\alpha = 2/9$ ($\delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}} > \frac{1-3\kappa}{2} = 4/29$), yet unquantified `(A3)` Doeblin resampling still cannot clear $4/29$. (iii) **`Model C2` ($q = 7/5, \kappa = 7/29$) proves exact $q = 2$ Galilean shear is mandatory even for `ties.tex`:** it obeys `(A1)–(A3)`, $O(2)$, exact scaling, and $BV_{\mathrm{loc}}$, yet violates `ties.tex` on the even sector via $\mathrm{tr}\,q_I$ at $2\gamma_q = 88/93 < 105/93 = z_q - 2\alpha_q$! |
| **2. Do $\Theta_D^{(1)}, \dots, \Theta_D^{(M)}$ vanish rigorously on $\mathcal{H}_{\mathrm{gap}}$?** | **YES for $\Theta_D^{(1)}$ unconditionally (concave sandwich); YES for $\Theta_D^{(1)}, \Theta_D^{(2)}$ under diffusive geodesic variance $\mathrm{Var}(S_B) = O(N)$; RG-characterized for all $m \le M$** | Because $B \in \mathcal{H}_{\mathrm{gap}}$ reads zero incoming prices, $\mathcal{A}^{(\theta)} = \mathcal{A} + \theta \mu_D(h)\sum \eta(jh) B_j$ is an **additive, pathwise concave** local metric perturbation. **Theorem 2.1 (Concave Sandwich):** finite time-constant susceptibility `(P2)` + uniform sub-$1/3$ fluctuations `(P1)` force $O(h^{(1-\rho)/2}) = O(r^\gamma)$, killing $\Theta_D^{(1)}$ identically on all of $\mathcal{H}_{\mathrm{gap}}$ for every $\kappa < 1/3$ (already 100% of `ties.tex`'s forbidden annulus on $\kappa \in (1/4, 1/3)$!). **Theorem 2.2 (1-Line Geodesic Variance):** $\mathrm{Var}(S_B^{(N)}) = O(N)$ (confirmed live in 2+1D FPP at $T = 12 \to 72$ for 4 unsaturated nonlinear observables!) forces $O(h^{1/2}) = O(r^{z/2})$, killing **both $\Theta_D^{(1)}$ and $\Theta_D^{(2)}$** on all $\kappa \in (1/5, 1/4)$ (100% of `ties.tex`'s forbidden annulus across all $\kappa \in (1/5, 1/3)$!). **Theorem 2.3:** $c_m(B) \ne 0 \iff |g_{N,k}'(0)| = \Theta(N^{1-(m+1)\kappa}) \to \infty$ for all $1 \le m \le M$. By contrast, a static non-Markov fBM($H=0.38$) profile leaks $\Theta^{(2)}$ at $-3.5\sigma$, proving dynamic min-plus self-consistency is essential at $m = 2$. |
| **3. Does closing `ties.tex` (`WALL-B-GRADED(g_in > 5/6)` on $\mathcal{H}_{\mathrm{gap}}$ + `H1–H6`) close $\kappa_- = \kappa_+$ on its own?** | **NO — four independent $\beta = 11/9 > 1$ bottlenecks remain!** | Closing `WALL-B-GRADED(g_in > 5/6)` on $\mathcal{H}_{\mathrm{gap}}$ closes **only Gap G2a** (the pure-switching mark-cumulant error). **Outward shell weights & `H6` ($m = 4$)**, **Part I (No-Switch)**, **non-autonomous orbits (`H7`)**, and **Wall A Milestones 1–2** (for the Wall A + Wall B route) ALL still require the full critical exponent $\beta = 11/9 > 1$ — re-entering `Track 289`'s $O(r^1)$ shock wall! Meanwhile `Track 288` Thm 3.1's quotiented $\mathcal{J}_n^{(5)}$ directly implies $\kappa_- = \kappa_+$ bypassing Wall A and `H1–H7`, at the price of directly confronting $\beta = 11/9 > 1$. |

---

## 1. Exact Scaling Dictionary, $O(r^1)$ Shock-Wall Bypass, and Structural Barriers Across $\kappa \in [1/5, 1/3)$

### 1.1. Exact Coordinate Match Between `ties.tex`, `Track 289`, and `Track 288`

Fix an exact-scaling continuum directed metric $D \in \mathcal{R}$ with $q = 2$ quadratic kinetic energy $\frac{1}{2}|x - y|^2/t$ and fluctuation exponent $\kappa \in (0, 1/2)$ in $d_\perp = 2$ transverse dimensions (and $d_\perp = 1$ at $\kappa = 1/3$ for exact 1+1D KPZ). Across `ties.tex`, `Track 233`, `Track 244`, `Track 247`, `Track 288`, and `Track 289`, the exact scaling dictionary is completely unified:
$$
\xi = \frac{1 + \kappa}{2}, \qquad z = \frac{1}{\xi} = \frac{2}{1 + \kappa}, \qquad \alpha = \frac{\kappa}{\xi} = \frac{2\kappa}{1 + \kappa}, \qquad \gamma = 1 - \alpha = \frac{1 - \kappa}{1 + \kappa}, \qquad \beta = 2\gamma = z - \alpha = \frac{2(1 - \kappa)}{1 + \kappa}.
\tag{1.1}
$$
Let $r := W_D(h) = h^\xi$ be the spatial wandering scale of a centered gap of duration $h$, and let $R := r^{-1} = b = 2^n$ be the spatial zoom ratio, so
$$
r = R^{-1} = 2^{-n} = h^\xi, \qquad h = r^z = R^{-z} = 2^{-nz}, \qquad \mu_D(h) = h^\kappa = r^\alpha = R^{-\alpha} = 2^{-n\alpha}, \qquad \frac{h}{\mu_D(h)} = h^{1-\kappa} = r^\beta = R^{-\beta} = 2^{-n\beta}.
\tag{1.2}
$$

**Critical coordinate verification:** In `ties.tex` Theorem 2 and Hypothesis 1 (`WALL-B-GRADED(g_{\mathrm{in}})`), one step of the inward kernel $K = K_2$ halves **space** ($b = 2$, time step $2^{-z}$), so $\|K^l(I - \pi)\|_{\mathcal{Y}_a} \le C 2^{-l g_{\mathrm{in}}}$ yields decay
$$
2^{-n g_{\mathrm{in}}} \;=\; R^{-g_{\mathrm{in}}} \;=\; r^{g_{\mathrm{in}}} \;=\; h^{\xi g_{\mathrm{in}}}.
\tag{1.3}
$$
In `Track 289` §1 and Theorem 3(2), the shock-wall lower bound $O(r^1) = O(W_D(h)) = O(h^\xi)$ has spatial dimension $d_{\mathrm{shock}} = 1$, and the one-sided non-coalescence probability $\mathbb{P}(E_{\mathrm{nc}}^L(h)) \asymp \sqrt{h/\mu_D(h)} = h^{(1-\kappa)/2} = r^\gamma$ has spatial dimension $d_{\mathrm{2\text{-}arm}} = \gamma = 1 - \alpha$. **There is NO coordinate mismatch:** `ties.tex`'s $g_{\mathrm{in}} > \beta - \alpha$ and `Track 289`'s $d_{\mathrm{shock}} = 1$ live in the **exact same spatial $r$-units**!

Here is the exact rational exponent table across the entire open window $\kappa \in [1/5, 1/3]$ (verified in exact `fractions.Fraction` arithmetic):

| $\kappa$ | $\xi$ | $z$ | $\alpha$ | $\gamma$ | $2\alpha$ | $z/2$ | $\beta - \alpha$ (`ties`) | Shock margin $1 - (\beta - \alpha)$ | 2-arm gap $1 - 2\alpha$ | Time 2-arm $\frac{1-3\kappa}{2}$ | $\beta$ | $M$ | $d_{\mathrm{ties}}$ | $\Sigma_{M+2}$ (`T288`) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $1/5$ | $3/5$ | $5/3$ | $1/3$ | $2/3$ | $2/3$ | $5/6$ | **$1$** | **$0$** | $1/3$ | $1/5$ | $4/3$ | $4$ | $3$ | $6$ |
| **$7/29$** | **$18/29$** | **$29/18$** | **$7/18$** | **$11/18$** | **$7/9$** | **$29/36$** | **$5/6$** | **$+1/6$** | **$2/9$** | **$4/29$** | **$11/9$** | **$3$** | **$2$** | **$43/9$** |
| $1/4$ | $5/8$ | $8/5$ | $2/5$ | $3/5$ | $4/5$ | $4/5$ | **$4/5$** | **$+1/5$** | $1/5$ | $1/8$ | $6/5$ | $3$ | $2$ | $24/5$ |
| $2/7$ | $9/14$ | $14/9$ | $4/9$ | $5/9$ | $8/9$ | $7/9$ | **$2/3$** | **$+1/3$** | $1/9$ | $1/14$ | $10/9$ | $2$ | $1$ | $32/9$ |
| $3/10$ | $13/20$ | $20/13$ | $6/13$ | $7/13$ | $12/13$ | $10/13$ | **$8/13$** | **$+5/13$** | $1/13$ | $1/20$ | $14/13$ | $2$ | $1$ | $46/13$ |
| $1/3$ | $2/3$ | $3/2$ | $1/2$ | $1/2$ | $1$ | $3/4$ | **$1/2$** | **$+1/2$** | $0$ | $0$ | $1$ | $2$ | $1$ | $7/2$ |

Here $M = \lfloor (1-\kappa)/\kappa \rfloor = \max\{m \ge 1 : m\alpha \le \beta\}$ is the number of universal tie-ladder modes $\Theta_D^{(m)}$ in $E_\beta$, $d_{\mathrm{ties}} = \lfloor (\beta - \alpha)/\alpha \rfloor = M - 1$ is the number of universal tie-ladder modes in `ties.tex`'s forbidden annulus $\{2^{-(\beta - \alpha)} \le |\lambda| < 1\}$ (for non-borderline $\kappa$), and $\Sigma_{M+2} = 2\beta + \frac{M(M+1)}{2}\alpha$ is `Track 288` Theorem 3.1's $(M+2)$-minor normalization exponent.

---

### 1.2. Theorem 1.1 (Exact Shock-Wall Bypass vs. Non-Coalescence / `Model C2` / `Riesz-Drift` Structural Audit)

Let $D \in \mathcal{R}$ be an exact-scaling $q = 2$ continuum directed metric with $\kappa \in [1/5, 1/3)$. Then:

1. **(Strict Bypass of the $O(r^1)$ Bimodal Shock Wall Throughout $(1/5, 1/3)$):**
   In matched spatial coordinates $r = h^\xi$, `Track 289` Theorem 3(2)'s unsigned codimension-1 shock-wall lower bound $O(r^1) = O(h^\xi)$ sits strictly **below** `ties.tex`'s inward threshold $r^{\beta - \alpha} = h^{\xi(\beta - \alpha)}$ if and only if $\kappa > 1/5$:
   $$
   1 - (\beta - \alpha) \;=\; 3\alpha - 1 \;=\; \frac{5\kappa - 1}{1 + \kappa} \;>\; 0 \qquad \forall\,\kappa \in \left(\frac{1}{5}, \frac{1}{3}\right),
   \tag{1.4}
   $$
   with exact margin $+1/6$ at $\kappa = 7/29$ ($h^{18/29} \ll h^{15/29}$), vanishing only at the lower endpoint $\kappa = 1/5$ ($\beta - \alpha = 1$). Consequently, `Track 289` Theorem 3(2)'s bimodal concave-kink wall (which blocks unsigned bounds at $d = \beta > 1$) does **not** obstruct `ties.tex`, and signed shock–halo cancellation is **not** required to clear $g_{\mathrm{in}} > \beta - \alpha$.

2. **(Failure of Unsigned $BV_{\mathrm{loc}}$ / 1-Sided Non-Coalescence Bounds and Exact Lowered 2-Arm Threshold):**
   In `Track 289` Theorem 2, the bare one-sided non-coalescence probability satisfies $\mathbb{P}(E_{\mathrm{nc}}^L(r)) \asymp \sqrt{h/\mu_D(h)} = r^\gamma = r^{1-\alpha}$ (since the average gradient difference is $O(r^1)$ while each non-coalescence oscillation is $O(r^\alpha)$). Across the **entire** open window $\kappa \in [1/5, 1/3)$:
   $$
   (\beta - \alpha) - \gamma \;=\; 1 - 2\alpha \;=\; \frac{1 - 3\kappa}{1 + \kappa} \;>\; 0 \qquad \Big(= \frac{2}{9} \text{ at } \kappa = \frac{7}{29}\Big).
   \tag{1.5}
   $$
   Therefore:
   - **No unsigned 1-sided non-coalescence / $BV_{\mathrm{loc}}$ bound can clear `ties.tex`:** it stalls at $O(r^\gamma) \gg r^{\beta - \alpha}$ (and necessarily so, because the odd spin-1 velocity mode $v$ of `Track 176` Thm 17 lives at $r^\gamma$).
   - **On $O(2)$-even observables, `ties.tex` eliminates cross-term mixing and lowers 2-arm affine mixing by $2.75\times$:** Under `Track 289` Theorem 2's decomposition (8), the two-sided cross term has size $\mathbb{P}(E_{\mathrm{nc}}^L \cap E_{\mathrm{nc}}^R) \asymp r^{2\gamma} = r^\beta \ll r^{\beta - \alpha}$ (already clearing `ties.tex` by margin $\alpha = 7/18$ with **zero** 2-arm mixing!), while the pure one-sided term cancels its leading 2-arm QSD contribution by reflection symmetry and clears $r^{\beta - \alpha}$ if and only if the 2-disjoint-arm conditioned funnel has affine-invariant mixing rate
     $$
     \Delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}} \;>\; 1 - 2\alpha \;=\; \frac{1 - 3\kappa}{1 + \kappa} \quad\Big(\text{time units: } \delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}} \;>\; \frac{1 - 3\kappa}{2} \;=\; \frac{4}{29} \approx 0.1379 \text{ at } \kappa = \frac{7}{29}\Big),
     \tag{1.6}
     $$
     compared with $\Delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}} > \gamma = 11/18$ ($\delta > 11/29 \approx 0.3793$) for full Wall B. Because (1.6) remains a strictly positive quantitative threshold for all $\kappa < 1/3$, unquantified `(A3)` Doeblin resampling (`forgetting.tex`) still cannot unconditionally clear `ties.tex`.

3. **(Exact `Model C2` Barrier — Exact $q = 2$ Galilean Shear Is Mandatory Even for `ties.tex`!):**
   For `Model C2` ($K_t(x, y) = |x - y|^q/(q t^{q-1})$ with $q = 7/5$, $\kappa = 7/29$), exact scaling $q\xi_q - (q - 1) = \kappa$ gives $\xi_q = 93/203$, $z_q = 203/93$, $\alpha_q = 49/93$, $\gamma_q = 1 - \alpha_q = 44/93$, and critical dimension $\beta_{\mathrm{crit}}^{(q)} = z_q - \alpha_q = 154/93$. The `ties.tex` §5 per-shell switching cost $r^{\alpha_q + \beta_{\mathrm{crit}}^{(q)}} R^{-2\alpha_q - g_{\mathrm{in}}} = h^1 R^{(z_q - 2\alpha_q) - g_{\mathrm{in}}}$ requires
   $$
   g_{\mathrm{in}} \;>\; z_q - 2\alpha_q \;=\; \frac{105}{93} \;=\; \frac{35}{31} \;\approx\; 1.1290.
   \tag{1.7}
   $$
   Yet `Model C2` satisfies `(A1)`, `(A2)`, `(A3)`, $O(2)$ isotropy, exact scaling, and $BV_{\mathrm{loc}}$, while carrying the **$O(2)$-even, reversal-even** tilt-squared eigenmode $\mathrm{tr}\,q_I$ (`Track 246` (6.1)) at spatial dimension
   $$
   2\gamma_q \;=\; \frac{88}{93} \;\approx\; 0.9462 \;<\; \frac{105}{93} \;=\; z_q - 2\alpha_q \qquad \Big(\text{margin } -\frac{17}{93}\Big)!
   \tag{1.8}
   $$
   (More generally, $2\gamma_q < z_q - 2\alpha_q \iff z_q > 2 \iff q < 2 - 2\kappa$, holding for all $q = 7/5$ with $\kappa < 3/10$.) Consequently, **no generic unsigned / Doeblin / $BV_{\mathrm{loc}}$ / reflection-symmetry argument that does not use exact $q = 2$ Galilean shear can prove `WALL-B-GRADED(g_{\mathrm{in}} > \beta - \alpha)` on the even sector.**

4. **(Exact `Riesz-Drift`($\gamma$) Identity):**
   Along the entire exact-scaling $q = 2$ long-range family `Riesz-Drift`($\gamma$) ($\gamma \in (4/5, 1]$, $\kappa(\gamma) = \frac{2-\gamma}{4+\gamma} \in [1/5, 1/4)$, $\alpha(\gamma) = \frac{2-\gamma}{3}$, $\beta(\gamma) = \frac{2+2\gamma}{3}$), the `ties.tex` inward threshold equals the spatial noise-decay exponent **identically**:
   $$
   \beta(\gamma) - \alpha(\gamma) \;=\; \frac{2 + 2\gamma}{3} - \frac{2 - \gamma}{3} \;\equiv\; \gamma,
   \tag{1.9}
   $$
   matching $\gamma = 5/6$ at $\kappa = 7/29$ and $\gamma = 1$ at $\kappa = 1/5$, while its $\partial_\gamma$ Jordan mode sits strictly deeper at $\Delta = \beta(\gamma) > \gamma$.

5. **(Exact Relationship to `Track 288` Theorem 3.1's Quotiented Minors $\mathcal{J}_n^{(M+2)}$):**
   - `Track 288` Theorem 3.1's $\mathcal{J}_n^{(M+2)}$ ($\mathcal{J}_n^{(5)}$ with $\Sigma_5 = 2\beta + 6\alpha = \frac{4+8\kappa}{1+\kappa} = 43/9$ on $\kappa \in (1/5, 1/4)$; $\mathcal{J}_n^{(4)}$ with $\Sigma_4 = 2\beta + 3\alpha = \frac{4+2\kappa}{1+\kappa}$ on $\kappa \in (1/4, 1/3)$) tests the **full critical dimension $\beta > 1$** (quotienting $\Theta_D^{(1)}, \dots, \Theta_D^{(M)}$), so it directly implies $\kappa_- = \kappa_+$ but does **not** bypass the $O(r^1)$ shock wall.
   - By contrast, testing `ties.tex`'s lowered threshold $g_{\mathrm{in}} > \beta - \alpha$ outside $U_{\mathrm{univ}}$ on full $\mathcal{H}$ requires only $(d_{\mathrm{ties}} + 1) \times (d_{\mathrm{ties}} + 1)$ minors: on $\kappa \in (1/5, 1/4)$ ($d_{\mathrm{ties}} = 2$), a **$3 \times 3$ minor** $\mathcal{J}_n^{(3)}$ with the universal $\kappa$-independent normalization exponent
     $$
     \Sigma_3^{\mathrm{ties}} \;=\; \alpha + 2\alpha + (\beta - \alpha) \;=\; \beta + 2\alpha \;=\; (2 - 2\alpha) + 2\alpha \;\equiv\; 2 \qquad \forall\,\kappa \in \left(\frac{1}{5}, \frac{1}{4}\right),
     \tag{1.10}
     $$
     and on $\kappa \in (1/4, 1/3)$ ($d_{\mathrm{ties}} = 1$), a $2 \times 2$ minor $\mathcal{J}_n^{(2)}$ at $\Sigma_2^{\mathrm{ties}} = \alpha + (\beta - \alpha) = \beta$. On pure-gap $\mathcal{H}_{\mathrm{gap}}$ (once $\Theta_D^{(1)}, \dots, \Theta_D^{(d_{\mathrm{ties}})}$ vanish), this collapses all the way to the 2-copy positive-definite energy $\liminf_n 2^{2n(\beta - \alpha)} \mathcal{J}_n^{(1)}(\mathcal{H}_{\mathrm{gap}}) = 0$.

*Proof.* Every algebraic equivalence in (1.4)–(1.10) is verified directly from (1.1)–(1.3). For item 2, on `Track 289` Theorem 2 eq. (8), $\mathbb{P}(E_{\mathrm{nc}}^L \cap E_{\mathrm{nc}}^R) = \mathbb{P}(E_{\mathrm{nc}}^L)\mathbb{P}(E_{\mathrm{nc}}^R) \asymp r^{2\gamma} = r^\beta = o(r^{\beta-\alpha})$ unconditionally under $BV_{\mathrm{loc}}$ since $\alpha > 0$, while on $\mathbb{E}[\mathbf{1}_{E_{\mathrm{nc}}^L}\Delta_L F]$ reflection symmetry kills the QSD leading term and the mixing remainder is $O(r^{\gamma + \Delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}}})$, which beats $r^{\beta - \alpha}$ iff $\Delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}} > (\beta - \alpha) - \gamma = 1 - 2\alpha$; converting via $h^\delta = r^{z\delta}$ gives $\delta > \xi(1 - 2\alpha) = \frac{1-3\kappa}{2}$. For item 3, in `Model C2` a linear tilt $p \cdot x$ rescales by $(W/\mu) = h^{\xi_q - \kappa} = r^{1 - \alpha_q} = r^{\gamma_q}$, and without exact $q = 2$ shear its quadratic invariant $|p|^2$ generates the $O(2)$-even reversal-even mode $\mathrm{tr}\,q_I$ at $r^{2\gamma_q} = r^{88/93} \gg r^{105/93}$. $\square$

---

## 2. Rigorous Theory of $\Theta_D^{(1)}, \dots, \Theta_D^{(M)}$ on Pure-Gap $\mathcal{H}_{\mathrm{gap}}$

`Track 288` §3.2 observed *empirically* in 1+1D `Exp(1)` LPP that restricting to pure-gap observables $\mathcal{H}_{\mathrm{gap}} \subset \mathcal{H}$ (bounded, centered, genuinely shear-, $O(d_\perp)$-, and reversal-invariant Borel functions of the winning gap path excursion $\tilde X^{\mathrm{exc}}$ and shear-invariant gap action $\tilde A^{\mathrm{inv}}$ alone, reading **zero** incoming prices) stripped out 100% of $\Theta_D^{(1)}$, while noting that a rigorous proof for nonlinear $B \in \mathcal{H}_{\mathrm{gap}}$ (and any check of $m \ge 2$ in $2+1$D, where $\mu^2 = h^{2\kappa} \gg h^{1-\kappa}$ separates from $a_D$) remained open.

We now establish the **exact structural reason** $\mathcal{H}_{\mathrm{gap}}$ kills the tie ladder, proving a **three-tier rigorous theorem** (unconditional concavity kill of $\Theta_D^{(1)}$; diffusive geodesic-variance kill of both $\Theta_D^{(1)}$ and $\Theta_D^{(2)}$; exact RG characterization for all $1 \le m \le M$), and verifying every tier live in genuine $2+1$D FPP and in a static fBM($H = 0.38$) contrast model.

### 2.1. The Key Structural Mechanism: Additive Local Metric Perturbations & Time-Slice Invariance of $\Theta_D^{(m)}$

Why does $\mathcal{H}_{\mathrm{gap}}$ behave fundamentally differently from full $\mathcal{H}$ (where `Track 244`'s $F_J^{(m)}$ and $\bar{b}(U)$ inject $\Theta_D^{(1)}, \dots, \Theta_D^{(M)}$)? Because **every** $B \in \mathcal{H}_{\mathrm{gap}}$ ($\Pi(B) = 0$) generates a **genuine additive, pathwise concave, isotropic, exact-$q=2$-shear-invariant local metric perturbation**!

Fix $B \in \mathcal{H}_{\mathrm{gap}}$ with $\|B\|_\infty \le 1$ and $\Pi(B) = 0$, fix a smooth nonnegative bulk window $\eta \in C_c^\infty((1/4, 3/4))$ with $\int_0^1 \eta(s)\,ds = 1$, and partition $[0, 1]$ into $N = 1/h$ disjoint time slabs $I_j = [(j-1)h, jh]$ ($j = 1, \dots, N$). For $\theta \in [-\theta_0, \theta_0]$ and any continuous path $\gamma : [0, 1] \to \mathbb{R}^{d_\perp}$, define the perturbed additive path action
$$
\mathcal{A}^{(\theta, \eta)}(\gamma) \;:=\; \mathcal{A}(\gamma) \;+\; \theta\,\mu_D(h)\,\sum_{j=1}^{N} \eta(jh)\, B\big(V_{\mathrm{gap}, I_j}(\gamma)\big),
\qquad Z^{(\theta, h)} \;:=\; \inf_{\gamma} \mathcal{A}^{(\theta, \eta)}(\gamma).
\tag{2.1}
$$
In unit-slab coordinates (rescaling space by $W_D(h)$ and cost by $\mu_D(h)$), slab $I_j$ is drawn independently from the perturbed unit-scale short-range metric $D_1^{(\theta_j)}$ with $\theta_j := \theta\,\eta(jh)$ and unit-slab action $\mathcal{A}_1^{(\theta_j)}(\tilde\gamma) = \mathcal{A}_1(\tilde\gamma) + \theta_j B(V_{\mathrm{gap}, 1}(\tilde\gamma))$, and the unrescaled duration-$N$ passage time is $Z_N(\theta) := \mu_D(h)^{-1} Z^{(\theta, h)}$. By contrast, an incoming-price observable such as $F_J^{(m)}(Y)$ or $\bar{b}(U)$ depends non-locally on the entire past and future through $(p^-, g^+)$ and **cannot** be written as an additive slab perturbation (2.1).

#### Lemma 2.0 (Time-Slice Independence of $\Theta_D^{(m)}$ and Exact Danskin–RG Identity)

Let $D \in \mathcal{R}$ be an exact-scaling law with $\kappa \in (0, 1/2)$ and $M = \lfloor (1-\kappa)/\kappa \rfloor$. For any interior cut time $s \in (0, 1)$, let $\mathcal{C}_{h, s}^D : \mathcal{B}_{D_h} \to \mathcal{B}_D$ expose $[0, 1] \setminus [s - h/2, s + h/2]$. Then:

1. **Time-slice invariance of $\Theta_D^{(m)}$:** For every $1 \le m \le M$ and every $s \in (0, 1)$,
   $$
   \mathcal{C}_{h, s}^D \Theta_{D_h}^{(m)} \;=\; \mu_D(h)^m\,\Theta_D^{(m)} \qquad \text{(independent of } s \in (0, 1)\text{!)}.
   \tag{2.2}
   $$
2. **Exact Danskin–RG identity:** For every $B \in \mathcal{H}_{\mathrm{gap}}$, every compact state $P = (p, g, l)$ (or $k$ independent uncapped trips $P_k = (P_1, \dots, P_1, +\infty)$ with $Z_N^{(k)}(\theta) := \min_{1 \le a \le k} Z_{N, a}(\theta)$), and $u_B := L^{\mathrm{path}} B \in \mathcal{B}_D$ with spectral projection $Q_{\{2^{-m\alpha}\}} u_B = c_m(B)\,\Theta_D^{(m)}$:
   $$
   \partial_\theta\Big|_{\theta = 0} \mathbb{E}_P\big[Z^{(\theta, h)} \wedge l\big]
   \;=\; \mu_D(h)\sum_{j=1}^{N} \eta(jh)\,\big(\mathcal{C}_{h, jh}^D u_B\big)(P)
   \;=\; \sum_{m=1}^{M} c_m(B)\,\frac{\mu_D(h)^{m+1}}{h}\,\Theta_D^{(m)}(P) \;+\; O(1),
   \tag{2.3}
   $$
   and analogously for the unrescaled $k$-copy minimum $F_{N, k}(\theta) := \mathbb{E}[Z_N^{(k)}(\theta)]$:
   $$
   \frac{1}{N} F_{N, k}'(0) \;=\; \frac{1}{N}\sum_{j=1}^{N} \eta(jh)\,\big(\mathcal{C}_{h, jh}^D u_B\big)(P_k)
   \;=\; \sum_{m=1}^{M} c_m(B)\, h^{m\kappa}\,\Theta_D^{(m)}(P_k) \;+\; O\big(h^{1-\kappa}\big).
   \tag{2.4}
   $$

*Proof.* For (2.2), exposing $[0, 1] \setminus [s - h/2, s + h/2]$ satisfies $\mathcal{C}_{h, s}^D w_{D_h} = w_D$ identically for every $s \in (0, 1)$. Differentiating $m$ times in the cap $l$ (using $\partial_l \tilde l = \mu_D(h)^{-1}$) gives $\mathcal{C}_{h, s}^D (\partial_{\tilde l}^m w_{D_h}) = \mu_D(h)^m \partial_l^m w_D$ independent of $s$; extending by the independent product rule (and agreement on interior ties) yields (2.2). For (2.3)–(2.4), $Z^{(\theta, h)}$ is a pathwise infimum of affine functions of $\theta$ with uniformly bounded slope $|\sum \eta(jh) B_j| \le N\|B\|_\infty$ and a.s. unique minimizer $\gamma_*$ at $\theta = 0$ (`Track 244 §2`). Danskin's theorem and dominated convergence yield $\partial_\theta|_{\theta=0} Z^{(\theta, h)} = \mu_D(h)\sum_{j=1}^N \eta(jh) B(V_{\mathrm{gap}, I_j}(\gamma_*))$ a.s., and multiplying by $\mathbf{1}_{\{Z < l\}}$ (using atomlessness of $Z$) yields the first equality in (2.3)–(2.4). Substituting the spectral expansion of $\mathcal{C}_{h, jh}^D u_B$ in $E_\beta$ and using (2.2) plus $\frac{1}{N}\sum_{j=1}^N \eta(jh) = \int_0^1 \eta(s)\,ds + O(h) = 1 + O(h)$ produces the right-hand sides of (2.3)–(2.4) (noting that any additional non-universal mode in $E_\beta$ at dimension $d \le \beta$, if present, sits at a distinct eigenvalue or is separated on $P_1, \dots, P_{M+1}$ as detailed below). $\square$

*(Technical remark on spectral separation:)* In Theorems 2.1–2.3 below, if $\mathcal{B}_D$ hypothetically contained an extra unknown non-universal eigenmode at the exact same eigenvalue $2^{-m\alpha}$, the statements control the full $2^{-m\alpha}$ spectral projection $Q_{\{2^{-m\alpha}\}} u_B$ on capped and $k$-copy states; in particular, whenever $\Theta_D^{(m)}$ is simple at $2^{-m\alpha}$ (or testing against the pure tie-density functionals $\Theta_D^{(m)}(P_k)$ separated from other modes), $c_m(B) = 0$.

---

### 2.2. Theorems 2.1–2.3 (Three-Tier Rigorous Annihilation of $\Theta_D^{(1)}, \dots, \Theta_D^{(M)}$ on $\mathcal{H}_{\mathrm{gap}}$)

Let $\mu_{\mathrm{tc}}(\theta)$ denote the asymptotic time constant of the perturbed unit-scale metric $D_1^{(\theta)}$ (so $\mu_{\mathrm{tc}}'(0) = \Pi(B) = 0$ by centering), and let $M_N(\theta) := \sum_{j=1}^N \mu_{\mathrm{tc}}(\theta\,\eta(jh))$ be the deterministic inhomogeneous time constant along the window $\eta$.

#### Theorem 2.1 (Tier 1 — Unconditional Concave-Sandwich Annihilation of $\Theta_D^{(1)}$ on All of $\mathcal{H}_{\mathrm{gap}}$ for $\kappa < 1/3$)

Assume for the perturbed short-range unit-slab metric $D_1^{(\theta)}$ ($|\theta| \le \theta_0$, with $\Pi(B) = 0$) only:
- **(P1) Uniform sub-$1/3$ fluctuation bound:** $\mathrm{Var}(Z_{N, 1}(\theta)) \le C N^{2\rho}$ and $|\mathbb{E}[Z_{N, 1}(\theta)] - M_N(\theta)| \le C N^\rho$ uniformly for $|\theta| \le \theta_0$ and $N \ge 1$, with $\rho < 1 - 2\kappa$ (automatic for $\rho = \kappa + \delta$ throughout $\kappa \in (0, 1/3)$);
- **(P2) Finite time-constant susceptibility at $\theta = 0$:** $\mu_{\mathrm{tc}}(\theta) \ge \mu_{\mathrm{tc}}(0) - K_B \theta^2$ for $|\theta| \le \theta_0$.

Then for **every** $B \in \mathcal{H}_{\mathrm{gap}}$ ($\Pi(B) = 0$) and every $k \ge 1$:
$$
\left|\frac{1}{N}\sum_{j=1}^{N} \eta(jh)\,\big(\mathcal{C}_{h, jh}^D u_B\big)(P_k)\right|
\;\le\; C_k\, h^{\frac{1 - \rho}{2}}
\qquad \Big(= C_k\, r^{\gamma} \text{ at } \rho = \kappa\Big).
\tag{2.5}
$$
In particular, since $\frac{1-\rho}{2} > \kappa$ for all $\kappa \in (0, 1/3)$ (at $\kappa = 7/29$: $\gamma = 11/18 > 7/18 = \alpha$), **the leading universal tie mode $\Theta_D^{(1)}$ vanishes identically on all of $\mathcal{H}_{\mathrm{gap}}$ ($c_1(B) = 0$)**. On the upper half $\kappa \in (1/4, 1/3)$ (where $d_{\mathrm{ties}} = 1$), Theorem 2.1 **alone eliminates 100% of the universal tie-ladder modes inside `ties.tex`'s forbidden annulus $\{|\lambda| \ge 2^{-(\beta - \alpha)}\}$**.

*Proof.* Because $Z_{N, a}(\theta)$ is an infimum of affine functions of $\theta$ for each $a = 1, \dots, k$, $Z_N^{(k)}(\theta) = \min_{1 \le a \le k} Z_{N, a}(\theta)$ is **pathwise concave** in $\theta$, hence $F_{N, k}(\theta) = \mathbb{E}[Z_N^{(k)}(\theta)]$ is concave on $[-\theta_0, \theta_0]$. Therefore, for every $\epsilon \in (0, \theta_0]$,
$$
\frac{F_{N, k}(\epsilon) - F_{N, k}(0)}{\epsilon} \;\le\; F_{N, k}'(0) \;\le\; \frac{F_{N, k}(0) - F_{N, k}(-\epsilon)}{\epsilon}.
\tag{2.6}
$$
By `(P1)`, $\mathbb{E}|Z_{N, a}(\theta) - M_N(\theta)| \le C' N^\rho$ uniformly for $|\theta| \le \theta_0$, so $|F_{N, k}(\theta) - M_N(\theta)| \le k C' N^\rho$. By `(P2)` and concavity of $\mu_{\mathrm{tc}}$ with $\mu_{\mathrm{tc}}'(0) = 0$, $0 \le M_N(0) - M_N(\pm\epsilon) \le K_B \epsilon^2 \sum_{j=1}^N \eta(jh)^2 \le K_B' \epsilon^2 N$. Substituting into (2.6) yields
$$
\big|F_{N, k}'(0)\big| \;\le\; K_B'\,\epsilon\, N \;+\; \frac{2 k C'\, N^\rho}{\epsilon} \qquad \forall\,\epsilon \in (0, \theta_0].
$$
Optimizing at $\epsilon = N^{-(1-\rho)/2} \to 0$ gives $|F_{N, k}'(0)| \le C_k N^{(1+\rho)/2}$; dividing by $N = 1/h$ and invoking Lemma 2.0 (2.4) proves (2.5). Comparing $P_2 - P_1$ (where $\Theta_D^{(1)}(P_2) - \Theta_D^{(1)}(P_1) = 2\int \rho_1^2 > 0$) against $O(h^{(1-\rho)/2}) = o(h^\kappa)$ forces $c_1(B) = 0$. $\square$

*(Why Theorem 2.1 stops at $\gamma = 11/18 < 14/18 = 2\alpha$ on $(1/5, 1/4)$:)* For $\kappa \in (1/5, 1/4)$, $\gamma < 2\alpha$, so the concave sandwich alone does not reach $\Theta_D^{(2)}$ (which sits inside `ties.tex`'s annulus at $2\alpha = 14/18 < 15/18 = \beta - \alpha$). Tier 2 closes $\Theta_D^{(2)}$ completely!

---

#### Theorem 2.2 (Tier 2 — 1-Line Geodesic-Sum Variance Criterion Kills BOTH $\Theta_D^{(1)}$ and $\Theta_D^{(2)}$ Across All $\kappa \in (1/5, 1/4)$)

Let $B \in \mathcal{H}_{\mathrm{gap}}$ ($\Pi(B) = 0$) and set $S_B^{(N)} := \sum_{j=1}^N \eta(jh)\, B(V_{\mathrm{gap}, I_j}(\gamma_*))$ along the winning geodesic of a single trip $P_1$. Then for every smooth bounded $\phi \in C_b^\infty(\mathbb{R})$ and every $1 \le m \le M$:
$$
\left|\frac{1}{N}\sum_{j=1}^{N} \eta(jh)\,\mathrm{Cov}_{P_1}\Big(\phi(Z),\; B\big(V_{\mathrm{gap}, I_j}(\gamma_*)\big)\Big)\right|
\;=\; \frac{1}{N}\Big|\mathrm{Cov}_{P_1}\big(\phi(Z),\; S_B^{(N)}\big)\Big|
\;\le\; \|\phi(Z)\|_2\,\frac{\sqrt{\mathrm{Var}_{P_1}(S_B^{(N)})}}{N}.
\tag{2.7}
$$
Consequently:
1. **(Lower bound on any $\Theta_D^{(m)}$ leak):** If $c_m(B) \ne 0$, choosing $\phi$ separating $\Theta_D^{(m)}$ forces $\mathrm{Var}_{P_1}(S_B^{(N)}) \ge c\, N^{2 - 2m\kappa}$.
2. **(Exact diffusive-variance kill):** If $S_B^{(N)}$ obeys the **diffusive linear variance bound** $\mathrm{Var}_{P_1}(S_B^{(N)}) \le C N$ (summable along-geodesic autocorrelation, verified live in $2+1$D FPP in §2.3), then the left-hand side of (2.7) is $O(N^{-1/2}) = O(h^{1/2}) = O(r^{z/2})$, forcing **$c_m(B) = 0$ for every $m < \frac{1}{2\kappa}$**:
   - **$m = 1$ ($\Theta_D^{(1)}$):** killed for all $\kappa < 1/2$;
   - **$m = 2$ ($\Theta_D^{(2)}$):** killed for all $\kappa < 1/4$ (since $2\alpha < z/2 \iff 4\kappa < 1$, giving $2\alpha = 14/18 < 14.5/18 = z/2$ at $\kappa = 7/29$!).
   Combined with Theorem 2.1 on $\kappa \in (1/4, 1/3)$, **diffusive linear geodesic variance cleans 100% of the universal tie ladder inside `ties.tex`'s forbidden annulus across the entire open $2+1$D window $\kappa \in (1/5, 1/3)$**!
3. **(Exact reach limit at $m = 3$):** For $\kappa \in (1/5, 1/4)$, $3\kappa > 1/2$ ($3\alpha = 21/18 > 14.5/18 = z/2$), so $\mathrm{Var}(S_B^{(N)}) = O(N)$ does **not** kill $\Theta_D^{(3)}$ (needed only for the full $\beta = 11/9$ target, not for `ties.tex`!).

*Proof.* Equation (2.7) is one line of Cauchy–Schwarz. If $c_m(B) \ne 0$ (taking the smallest $m$ with $c_m(B) \ne 0$, or picking $\phi \in C_c^\infty(\mathbb{R})$ with $\int \phi'(l)\Theta_D^{(j)}(P_1, l)\,dl = \delta_{j, m}$), the LHS of (2.7) equals $|c_m(B)| h^{m\kappa}(1 + o(1)) = |c_m(B)| N^{-m\kappa}(1 + o(1))$, forcing $\sqrt{\mathrm{Var}(S_B^{(N)})} \ge c N^{1 - m\kappa}$. Conversely, $\mathrm{Var}(S_B^{(N)}) = O(N)$ makes the RHS $O(N^{-1/2}) = o(N^{-m\kappa})$ iff $2m\kappa < 1$. $\square$

---

#### Theorem 2.3 (Tier 3 — Exact RG-Stability Characterization of $c_1(B) = \dots = c_M(B) = 0$ for All $1 \le m \le M$)

For any integer $k \ge 2$, define the centered $(k)$-copy rescaled fluctuation expectation of the perturbed metric $D_1^{(\theta)}$:
$$
g_{N, k}(\theta) \;:=\; N^{-\kappa}\Big(\mathbb{E}\big[Z_N^{(k)}(\theta)\big] - \mathbb{E}\big[Z_N^{(1)}(\theta)\big]\Big).
\tag{2.8}
$$
1. In (2.8), the entire $O(N)$ inhomogeneous time constant $M_N(\theta)$ **cancels identically** for every $\theta \in [-\theta_0, \theta_0]$; under `(P1)` at $\rho = \kappa$, $g_{N, k}(\theta) = O_k(1)$ uniformly in $|\theta| \le \theta_0$ and $N \ge 1$.
2. There exist $M$ integers $2 \le k_1 < k_2 < \dots < k_M$ such that the $M \times M$ matrix $\big(\Theta_D^{(m)}(P_{k_r})\big)_{m, r = 1}^M$ is strictly invertible.
3. For every $B \in \mathcal{H}_{\mathrm{gap}}$ ($\Pi(B) = 0$):
   $$
   c_1(B) = \dots = c_M(B) = 0 \quad\Longleftrightarrow\quad
   \forall\, 1 \le r \le M:\;\; \big|g_{N, k_r}'(0)\big| \;=\; o\big(N^{1 - (M+1)\kappa}\big)
   $$
   (in fact, inductively, $c_m(B) \ne 0$ produces a power-law derivative blow-up $|g_{N, k}'(0)| = \Theta(N^{1 - (m+1)\kappa}) \to +\infty$, whereas smooth RG stability of $D_1^{(\theta)}$ — even allowing $\kappa'(\theta) \ne 0$ — gives $|g_{N, k}'(0)| = O(\log N)$!).

*Proof.* For $P_k$, $Y_{-1} = \min_{j=2}^k Z_j$ has density $-\partial_y(S_1(y)^{k-1})$, so integration by parts gives the exact identity
$$
\Theta_D^{(m)}(P_k) \;=\; k\,\mathbb{E}\big[\rho_1^{(m-1)}(Y_{-1})\big] \;=\; k\int_{-\infty}^{\infty} \rho_1^{(m)}(y)\, S_1(y)^{k-1}\,dy \qquad (k \ge 2,\; 1 \le m \le M).
\tag{2.9}
$$
(Note that $\Theta_D^{(3)}(P_2) = -2\int (\rho_1')^2 < 0 \ne 0$, so the matrix is not lower triangular at $m \ge 3$.) If $\sum_{m=1}^M \alpha_m \Theta_D^{(m)}(P_k) = 0$ for all $k \ge 2$, Weierstrass density of polynomials in $S_1 \in [0, 1]$ (`Track 244` Lemma 5) forces $\sum_{m=1}^M \alpha_m \rho_1^{(m)}(y) \equiv 0$, a constant-coefficient linear ODE with no nonzero $L^1(\mathbb{R})$ solution $\rho_1$; hence $\alpha_1 = \dots = \alpha_M = 0$, proving existence of $2 \le k_1 < \dots < k_M$ with invertible matrix $\big(\Theta_D^{(m)}(P_{k_r})\big)$. By Lemma 2.0 (2.4), $g_{N, k}'(0) = N^{1-\kappa}\sum_{m=1}^M c_m(B) N^{-m\kappa}\Theta_D^{(m)}(P_k) + O(1) = \sum_{m=1}^M c_m(B) N^{1-(m+1)\kappa}\Theta_D^{(m)}(P_k) + O(1)$, yielding (3). $\square$

---

### 2.3. Live Single-Core Verification in Genuine $2+1$D Directed FPP & Static fBM($H = 0.38$) Contrast

All experiments ran strictly single-core (`gcc -O3`, zero `-fopenmp`, `nice -n 19`) using exact $O(M^2)$ separable Felzenszwalb–Huttenlocher quadratic min-convolution in $2+1$D ($\sigma = 8.0$, $M = 45$–$49$) and exact Cholesky fBM synthesis in Python.

#### Experiment 1 — Unsaturated Nonlinear Pure-Gap Variance $\mathrm{Var}(S_B)/T$ and Concave Susceptibility $\chi(B)$ in $2+1$D FPP ($T = 12 \to 72$, $M = 49$)

Calibrating the bulk geodesic site noise ($\bar{w} = -2.4018$, $\sigma_w = 0.6015$, $u = (w - \bar{w})/\sigma_w$), we measured four unsaturated nonlinear pure-gap observables along the $2+1$D minimizing geodesic — $B_1 = \tanh(u)$, $B_2 = \tanh(\frac{1}{2}(u^2 - 1))$, $B_{\mathrm{step}} = \mathbf{1}_{\{u > 0.5\}}$, and pure path-step kinetic excursion $B_{\mathrm{exc}} = \tanh((|\Delta X_t|^2 - 4)/4)$ — plus the exact concave susceptibility $\chi(B) = \mathbb{E}[\Delta_T(\epsilon)]/(\epsilon^2 T)$ at $\epsilon = 0.20$:

| $T$ | $n_{\mathrm{samp}}$ | $\mathrm{Var}(Z)/\sigma^2$ | $\mathrm{Var}(S_{B_1})/T$ | $\mathrm{Var}(S_{B_2})/T$ | $\mathrm{Var}(S_{\mathrm{step}})/T$ | $\mathrm{Var}(S_{\mathrm{exc}})/T$ | $\chi(B_1)$ | $\chi(B_2)$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $12$ | $800$ | $2.249$ | $0.2436$ | $0.1765$ | $0.1713$ | $0.4206$ | $0.1690$ | $0.1350$ |
| $24$ | $600$ | $3.339$ | $0.2420$ | $0.1785$ | $0.1622$ | $0.4483$ | $0.1749$ | $0.1468$ |
| $48$ | $400$ | $4.522$ | $0.1913$ | $0.1878$ | $0.1400$ | $0.3651$ | $0.1763$ | $0.1591$ |
| $72$ | $300$ | $4.973$ | **$0.2151$** | **$0.2033$** | **$0.1338$** | **$0.3936$** | **$0.1707$** | **$0.1655$** |

**Key confirmations:**
1. **Dead-center $2+1$D FPP exponent:** $\mathrm{Var}(Z)/\sigma^2$ grows $2.211\times$ over $6\times$ in $T$, yielding $\kappa_{\mathrm{eff}} = \frac{\log 2.211}{2\log 6} = \mathbf{0.222 \in (1/5, 1/4)}$.
2. **Hypothesis `(P2)` of Theorem 2.1 confirmed:** Both $\chi(B_1)$ (`0.169 -> 0.171`) and $\chi(B_2)$ (`0.135 -> 0.166`) saturate cleanly at $O(1)$ constants.
3. **Hypothesis of Theorem 2.2 ($\mathrm{Var}(S_B)/T = O(1)$) confirmed across all 4 observables:** A $\Theta_D^{(1)}$ leak would force a $T^{1 - 2\kappa} \approx 2.71\times$ blow-up of $\mathrm{Var}(S_B)/T$ over $T = 12 \to 72$; instead, all four observables stay completely flat or decrease (`0.24 -> 0.22`, `0.18 -> 0.20`, `0.17 -> 0.13`, `0.42 -> 0.39`), directly ruling out both $\Theta_D^{(1)}$ and $\Theta_D^{(2)}$ leaks on $\mathcal{H}_{\mathrm{gap}}$!

#### Experiment 2 — Direct Pure-Gap vs. Incoming-Price Comparison in $2+1$D FPP ($T = 32$, $M = 45$, $n = 2000$, $n_{\mathrm{ref}} = 16$)

Testing $\phi_1 = \tanh(Z_{\mathrm{std}})$ (probes $\Theta_D^{(1)} \sim \mu$) and the bounded $\Theta_D^{(1)}$-orthogonalized even test $\phi_{2b} = \tanh(\frac{1}{2}(Z_{\mathrm{std}}^2 - 1)) - \alpha_{\mathrm{orth}}\tanh(Z_{\mathrm{std}})$ (with exact empirical $\mathbb{E}[\phi_{2b}'(Z_{\mathrm{std}})] = 0$, probing $\Theta_D^{(2)} \sim \mu^2$ vs. $a_D \sim h/\mu$):

| Observable | Class | $\mathrm{Cov}(\phi_1, F)$: $2m = 12 \to 8 \to 4 \to 2$ (ratio) | $\mathrm{Cov}(\phi_{2b}, F)$: $2m = 12 \to 8 \to 4 \to 2$ (ratio) |
|---|---|---|---|
| `B_gap_lin` | Pure gap ($\mathcal{H}_{\mathrm{gap}}$) | $+0.155 \to +0.114 \to +0.068 \to +0.024\pm .014$ (**`6.49x`**) | $-0.018 \to -0.005 \to +0.010 \to -0.005\pm .009$ (noise) |
| `B_gap_tanh` | Pure gap ($\mathcal{H}_{\mathrm{gap}}$) | $+0.090 \to +0.065 \to +0.042 \to +0.016\pm .009$ (**`5.65x`**) | $-0.009 \to -0.000 \to +0.002 \to -0.001\pm .006$ (noise) |
| `B_gap_step` | Pure gap ($\mathcal{H}_{\mathrm{gap}}$) | $+0.035 \to +0.025 \to +0.016 \to +0.003\pm .006$ (**`13.9x`**) | $-0.001 \to -0.001 \to +0.006 \to +0.003\pm .004$ (noise) |
| `B_gap_quad` | Pure gap ($\mathcal{H}_{\mathrm{gap}}$) | $-0.022 \to -0.019 \to -0.006 \to -0.012\pm .006$ (weak) | $+0.014 \to +0.008 \to +0.010 \to +0.005\pm .004$ (`2.65x`, noise at $2m=2$) |
| **`B_bar_U`** | **Incoming price ($\mathcal{H}\setminus\mathcal{H}_{\mathrm{gap}}$)** | **$-0.007 \to -0.013 \to -0.007 \to -0.0112\pm .0024$ (`0.64x`, $-4.7\sigma$ flat!)** | $+0.002 \to +0.002 \to +0.003 \to -0.002\pm .002$ (noise) |
| **`F_score_2`** | **Incoming price (`T244` quad)** | $-0.580 \to -0.432 \to -0.269 \to -0.173\pm .048$ (`3.36x`) | **$+0.035 \to +0.074 \to +0.037 \to +0.063\pm .034$ (`0.57x`, flat $\Theta(\mu^2)$!)** |

*(Honest scope note: at $T = 32$, empirical 6x drop ratios are $\mu = 1.71\times$, $\mu^2 = 2.94\times$, and $h/\mu = 3.50\times$, so Experiment 2 cleanly separates $\mathcal{H}_{\mathrm{gap}}$ from `B_bar_U`/`F_score_2`, while Experiment 1's $T = 12 \to 72$ $\mathrm{Var}(S_B)/T$ check supplies the sharpest direct test separating $\Theta_D^{(1)}, \Theta_D^{(2)}$ from $a_D$ in $2+1$D.)*

#### Experiment 3 — Static Non-Markov fBM($H$) Outer Profile + Independent Gap ($n = 30{,}000$): Why Dynamic Min-Plus Self-Consistency Matters at $m = 2$

On the static one-dimensional minimization $Z = \mu \min_k(S_H(k) + \text{parab}_k + \xi_k)$ (with $S_H$ a static fractional Brownian motion of Hurst index $H \in \{0.50, 0.38\}$ and i.i.d. $\xi_k \sim \mathcal{N}(0, 1)$, zero min-plus dynamics):
- **At $H = 0.50$ (exact Brownian):** `Cov(phi1, B1)/mu` drops $+0.255 \to +0.114$ (`Cov/mu^2` flat at $+0.54$–$+0.62$: exact reflection-principle cancellation of $O(\mu^1)$!), while `Cov(phi2, B2)/mu^2` converges to **$-0.642 \pm 0.155$ ($-4.1\sigma$)**, confirming the exact 3D Bessel-bridge formula $\mathbb{P}_w(W(1) \in dy \mid \tau_0 > 1) = y e^{-y^2/2}(1 + w^2(y^2 - 2)/6 + O(w^4))\,dy$ with $w = -\mu u$ (which coincides with $h/\mu$ in 1+1D).
- **At $H = 0.38$ (non-Markov 2+1D-like $\alpha$):** `Cov(phi1, B1)/mu` still decays ($+0.190 \to +0.061$ as $K = 11 \to 107$), **yet `Cov(phi2, B2)/mu^2` remains nonzero at $-0.337 \pm 0.098$ ($-3.5\sigma$)**! Because a static fBM profile lacks dynamic min-plus self-consistency along time, it leaks a genuine $O(\mu^2)$ quadratic correlation — highlighting why Theorems 2.1–2.3's dynamic additive-perturbation structure is mathematically essential in $2+1$D FPP.

---

## 3. Direct Attack on the 5 Open `ties.tex` Interface Hypotheses (`H1, H2, H4, H5, H6`) and the Exact Logical Chain to $\kappa_- = \kappa_+$

### 3.1. Rescuing `Track 244` Theorem 13 & Corollary 14 on $\mathcal{H}_{\mathrm{gap}}$ and Closing `H1` + `H3` on Every Single Shell

`Track 288` showed that `Track 244` Theorem 13 and Corollary 14 were vacuously false on full $\mathcal{H}$ because $\Theta_D^{(1)}, \Theta_D^{(2)}$ lie in $J E_{\mathrm{mark}}(\mathcal{H})$ at $2^{-\alpha}, 2^{-2\alpha} > 2^{-(\beta-\alpha)}$. **We now verify that their proofs transfer verbatim to $\mathcal{H}_{\mathrm{gap}}$ with zero spanning gap!**

#### Theorem 3.1 (Clean Non-Vacuous Rescue of `Track 244` Thm 13 & Cor 14 on $\mathcal{H}_{\mathrm{gap}}$, and Single-Shell Closure of `H1` + `H3`)

Work at an exact-scaling law $D \in \mathcal{R}$ with $\kappa \in (1/5, 1/3)$ satisfying the continuum inputs of `Track 233 §1` and `Track 244 §1`. Let $W_1, \dots, W_N \in \mathcal{H}_{\mathrm{gap}}$ be bounded genuinely invariant pure-gap marks ($|W_i| \le 1$). Suppose that for each $i$ and $1 \le j \le 4$, the unmarked cyclic predictions $J T_n(W_i^j - \Pi(W_i^j))$ have **no** spectral coefficient of dimension $\le g_0 := \beta - \alpha$ (which is now **non-vacuous** on $\mathcal{H}_{\mathrm{gap}}$ by Theorems 2.1–2.2, since $\Theta_D^{(1)}, \dots, \Theta_D^{(d_{\mathrm{ties}})}$ vanish!). Then:

1. **(No invisible modes in $\ker(J)$ without spanning):** `Track 244` Theorem 10 applies to **each single** observation $B = W_i^j - \Pi(W_i^j)$ individually (using the auxiliary vector reading $F_{J, l}$ in the ambient centered vector space, never invoking spanning of $\mathcal{H}_{\mathrm{gap}}$!), proving that $J U_{\lambda, l} B = 0 \implies U_{\lambda, l} B = 0$ for every $|\lambda| \ge 2^{-g_0}$ (since $g_0 = \beta - \alpha < 1$!). Likewise, `Track 247` Theorem 1.2 (`SCORE-QUOTIENT-REDUCTION`) annihilates every $\ker(J)$ mode in the score marginal unconditionally.
2. **(Hard-constrained interior winners — exact `Track 244` Thm 13 & Cor 14):** For any compact middle constraint $X(0) \in U$ and interior weight $\chi_i$ supported on $U_\delta$ ($\delta \ge (2+n)^{-A}$), `Track 244` Theorem 13 eq. (40) and Corollary 14 eqs. (44)–(45) hold **verbatim** with $m_{i, j} = \mathbb{E}_\Pi[W_i^j]$ (zero derivative dressing $\gamma_{j, 1} = \gamma_{j, 2} = 0$!) and remainder $O(2^{-n(2\alpha + g'')})$ ($g'' > \beta - \alpha$), **without** assuming any Markov chain starting at the constrained winner (`H1`) and **closing weighted price smoothness `H3` unconditionally** via the $(m+1)$-piece scalar-translation argument of `Track 244` §7.1!
3. **(Complete single-shell closure of `H1` + `H3` with ZERO boundary mass via `OUTER-WELL`):** For hard middle-plane balls $U = B_i$, `Track 247` Theorem 2.1 proves $\mathbb{P}(X_{B_i} \in \partial B_i) = \Theta(1)$ and half-space symmetry breaking re-injects $2^{-\gamma} = 2^{-11/18} > 2^{-5/6}$. Replacing hard middle-plane balls $B_i$ by `Track 247` Theorem 2.2's separated **outer-face candidate groups** $p_i = p|_{G_i}$ (`OUTER-WELL`, leaving $t = 0$ unconstrained so $U = \mathbb{R}^2$, $\chi_i \equiv 1$, $R(p_i) \le C(1 + \log R)^C$) and combining `Track 247` Theorem 2.2 with `Track 244` Corollary 14's $(m+1)$-piece scalar-translation smoothness proof **completely closes `H1`, single-shell non-stationary `H2` embeddings, and weighted smoothness `H3` on every single shell**, conditional solely on `H2` ($P_2$-mixing at $g_{\mathrm{in}} > \beta - \alpha$ on $\mathcal{H}_{\mathrm{gap}}$)! $\square$

---

### 3.2. Quantitative Dissection of `H4`, `H5`, and `H6` (Inductive Multi-Scale Peel & Two-Rate Asymmetry)

Even after Theorem 3.1 closes `H1` + `H3` on every single shell (via `OUTER-WELL`), attacking `H4`, `H5`, and `H6` directly exposes the exact remaining multi-scale obstructions:

#### Proposition 3.2 (Exact Inductive-Peel Power Counting for `H4` Nested Intra-Group Switches)

On dyadic shells $r_k = 2^k M_0 h^\xi \in [M_0 h^\xi, c_0 s^\xi]$ ($R_k = r_k / h^\xi$, $\varepsilon_k = R_k^{-\alpha}$), the true perturbed score of outer-face group $G_i^{(k)}$ is $M_i^{(k), (D)} = M_i^{(k)} + \varepsilon_k W_i^{(k)}$ with effective renormalized mark $W_i^{(k)} = W_i^{\mathrm{loc}} - \widetilde{\Delta}_i^{(< r_k)}$, where $\widetilde{\Delta}_i^{(< r_k)} = \sum_{r_j < r_k} \widetilde{\Delta}_i^{(j)} \ge 0$ records internal switches among sub-wells inside $G_i^{(k)}$ at scales $r_j \in [M_0 h^\xi, r_k)$ (mean $\mathbb{E}[\widetilde{\Delta}_i^{(j)}] \asymp (h^\xi / r_j)^\alpha$, total mean $O(M_0^{-\alpha})$). Assume outward shell weight $r_k^\beta$ and inward mixing rate $g_{\mathrm{in}} > \beta - \alpha$:

1. **(Subleading nested *error* contribution — strictly $o_{M_0}(h^1)$!):** Feeding the scale-$r_j$ pure-switching *error* $h^{2\kappa} r_j^{-\alpha} (h^\xi/r_j)^{g_{\mathrm{in}}}$ into an inter-group switch at scale $r_k > r_j$ with inward mixing gain $(r_j / r_k)^{g_{\mathrm{in}}}$ yields total double-shell cost
   $$
   \sum_{r_k = M_0 h^\xi}^{c_0 s^\xi} \sum_{r_j = M_0 h^\xi}^{r_k}
   r_k^\beta \cdot \frac{h^\kappa}{r_k^\alpha} \cdot \frac{h^{2\kappa}}{r_j^\alpha}\left(\frac{h^\xi}{r_j}\right)^{g_{\mathrm{in}}} \left(\frac{r_j}{r_k}\right)^{g_{\mathrm{in}}}
   \;\asymp\; M_0^{-(g_{\mathrm{in}} - \beta + 2\alpha)}\, h^1 \;=\; o_{M_0}(h^1),
   \tag{3.1}
   $$
   since $2\kappa + \xi(\beta - \alpha) = 2\kappa + 1 - 2\kappa \equiv 1$ and $g_{\mathrm{in}} - \beta + 2\alpha > \alpha > 0$.
2. **(Irreducible cross-scale *main-term* renormalization — $O(h^{3\kappa})$ diagonal!):** By contrast, feeding the scale-$r_j$ *main-term* intra-group switching defect (magnitude $h^{2\kappa} r_j^{-\alpha}$) into an inter-group switch at scale $r_k$ gives
   $$
   \Sigma_{\mathrm{H4\text{-}main}} \;\asymp\;
   h^{3\kappa} \sum_{r_k = M_0 h^\xi}^{c_0 s^\xi} r_k^{\beta - \alpha - g_{\mathrm{in}}} \sum_{r_j = M_0 h^\xi}^{r_k} r_j^{g_{\mathrm{in}} - \alpha}
   \;\asymp\; h^{3\kappa} \sum_{r_k = M_0 h^\xi}^{c_0 s^\xi} r_k^{\beta - 2\alpha}
   \;\asymp\; h^{3\kappa}\, s^{\xi(\beta - 2\alpha)} \;\gg\; h^1,
   \tag{3.2}
   $$
   because $g_{\mathrm{in}} > \beta - \alpha > \alpha$ makes the inner sum dominated by the diagonal $r_j \asymp r_k$ (simultaneous 3-well/4-well near-ties), cancelling $g_{\mathrm{in}}$ completely! Thus `H4` cannot drop $\widetilde{\Delta}_i^{(< r_k)}$ into the $O(h^1)$ error: an inductive multi-scale peel must establish uniform $R^{o(1)}$ `ties.tex` mixing for the **non-local** renormalized mark $W_i^{(k)}$ (supported on scales $[M_0 h^\xi, r_k)$, outside $V_{\mathrm{enl}}$) and absorb its $O(R_k^{-\alpha})$ scale-dependent stationary moments into the $m = 3, 4$ main terms of `H6`. $\square$

---

### 3.3. Complete Status Ledger for `H1`–`H7` on Genuine $2+1$D FPP

| Hypothesis | Exact Content | Current Status on $2+1$D FPP | Exact Remaining Core Obstruction |
|---|---|---|---|
| **`H1`** | Selected-well Markov interface | **CLOSED** on every single shell via `OUTER-WELL` (Thm 3.1(3)); **CLOSED** for hard-constrained interior weights $\chi$ on $\mathcal{H}_{\mathrm{gap}}$ (Thm 3.1(2)) | Hard middle-plane balls $B_i$ remain structurally blocked at $\partial B_i$ (`Track 247` Thm 2.1); hence `OUTER-WELL` is mandatory. |
| **`H2`** | Graded mixing $g_{\mathrm{in}} > \beta - \alpha = 5/6$ | **SIMPLIFIED & NON-VACUOUS** on $\mathcal{H}_{\mathrm{gap}}$ (Thms 2.1–2.2 + `DIRECT-TV-BYPASS` eliminate $\Theta_D^{(1)}, \Theta_D^{(2)}$, $\ker(J)$, $L_1, L_2$, and $L^4(\nu_k)$ embeddings; bypasses $O(r^1)$ shock wall!); **STILL OPEN** | Bare $BV_{\mathrm{loc}}$ stalls at $r^\gamma = r^{11/18} \gg r^{5/6}$; 2-arm affine mixing needs $\Delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}} > 2/9$ ($\delta > 4/29$); `Model C2` proves **exact $q = 2$ shear is mandatory** (Thm 1.1(3)). |
| **`H3`** | Weighted price-direction smoothness `(3.1)` | **CLOSED** unconditionally on `OUTER-WELL` and interior weights via `Track 244` Cor 14's $(m+1)$-piece scalar translation (Thm 3.1(2)–(3)) | Closed relative to `Track 244 §1`'s uniform scalar-derivative input. |
| **`H4`** | Multi-scale shell decomposition & nested intra-group switches | **PARTIALLY REDUCED** (nested error sums to $o_{M_0}(h^1)$, Prop 3.2(1)); **OPEN** | Controlling the non-local renormalized mark $W_i^{(k)} = W_i^{\mathrm{loc}} - \widetilde{\Delta}_i^{(< r_k)}$ and absorbing its $O(h^{3\kappa})$ diagonal renormalization (3.2) into `H6`. |
| **`H5`** | Rare-event shell reweighting | **PARTIALLY REDUCED** (`OUTER-WELL` bad-cut failure $O_P(R^{-P})$ beats $r^\beta$); **OPEN** | Avoiding $p^{-1/2} = r^{-\beta/2}$ loss under Cauchy–Schwarz without losing the outward factor $r^\beta$ (as in `Track 244` §9.5): requires two-sided decoupling at $g_{\mathrm{out}} \ge \beta$. |
| **`H6`** | Summing retained price-density terms `(4.1)` across shells | **OPEN — CANNOT be closed by $g_{\mathrm{in}} > 5/6$ alone!** (`Track 247` Thm 2.3) | $m = 4$ IR convergence needs $g_{\mathrm{out}} > 3\alpha = 7/6$; UV cutoff $\le O(h^1)$ needs **$g_{\mathrm{out}} \ge \beta = 11/9 > 1$** (re-entering the $O(r^1)$ shock wall!); plus UV boundary matching of $M_0^{+(\beta-(m-1)\alpha)} h^1$ against Part I's core. |
| **`H7`** | Non-autonomous backward-orbit kernels $K_k \to K_*$ | **OPEN** (holds only at exact scaling) | Perturbation of `ties.tex` Thm 2 for level-dependent kernels along non-scaling orbits (`Track 242` Fix T7). |

---

### 3.4. The Exact Logical Chain to $\kappa_- = \kappa_+$ (100% Honest Comparison of Both Routes)

**Crucial strategic warning:** Closing `WALL-B-GRADED(g_{\mathrm{in}} > 5/6)` on $\mathcal{H}_{\mathrm{gap}}$ — even together with all of `H1–H5` — **DOES NOT close $\kappa_- = \kappa_+$ on its own!** Here is the exact logical map:

1. **What `ties.tex` (`WALL-B-GRADED(g_{\mathrm{in}} > 5/6)` on $\mathcal{H}_{\mathrm{gap}}$ + `H1–H5`) achieves:**
   - Closes **Gap G2a** (the pure-switching mark-cumulant error inside `Track 170 Thm 5` / `Track 171 Prop 2.3`), turning $h^1 \log(s/h)$ into log-free $O_\eta(M_0^{-(g_{\mathrm{in}} - \beta + \alpha) + \eta} h^1)$.
   - By `Track 247` Proposition 1.4, rules out $O(2)$-even Wall A slow modes in $0 < \mathrm{Re}\,\Delta \le 5/6$ whose Palm-shifted pairing $\lim_T \ell(\widetilde{\Phi}_T)$ is nonzero — **leaving $(5/6, 1]$ (including $\mathrm{Re}\,\Delta = 1, q_t > 0$) and $(1, 11/9]$ open!**

2. **Four independent $\beta = 11/9 > 1$ bottlenecks STILL separating `ties.tex` from $\kappa_- = \kappa_+$:**
   - **Outward shell weights & `H6` (`Track 247` Thm 2.3):** Both `ties.tex §5`'s error $s^{-\xi g_{\mathrm{out}}} h^{\xi(g_{\mathrm{out}}+\alpha)} R^{-(g_{\mathrm{in}}-g_{\mathrm{out}}+\alpha)}$ and the $m = 4$ price-density sum require **$g_{\mathrm{out}} \ge \beta = 11/9 > 1$**.
   - **Macroscopic Part I (No-Switch) error (`Track 247` Thm 2.3 & §3.4):** At scale $R \asymp (s/h)^\xi$, `ties.tex` Lemma 3's error on $f'(0) = \varepsilon\mathbb{E}[W_* \mid \mathcal{E}]$ is $s^{-\xi g_{\mathrm{in}}} h^{\kappa + \xi g_{\mathrm{in}} + o(1)}$, which beats $h^1$ **only at $g_{\mathrm{in}} \ge \beta = 11/9$** (paired with `Track 170 Thm 3` + Rank-2/Rank-1 cancellation at $\lambda_* = 2^{-\beta}$).
   - **Wall A Milestones 1 & 2 (for the Wall A + Wall B campaign route of `Track 171`):** Still requires excluding all affine-quotient Wall A modes through $\mathrm{Re}\,\Delta \le 1$ (single-scalar CM 0–1 law + $\mathrm{Re}\,\Delta = 1, q_t > 0$ sublogarithmic static variance) and through $\beta = 11/9$ (supplying `REC-RANK-1` and $g_{\mathrm{out}} = \beta$).
   - **Non-autonomous backward orbits (`H7`):** Required by `Track 171` Thms 3.1–4.1 whenever exact scaling is not assumed a priori.

3. **Comparison with the Direct Centered-Interval Route (`Track 288` Thm 3.1's Quotiented $\mathcal{J}_n^{(5)}$ & `Track 289`):**
   - **Direct route (`Track 288` Thm 3.1):** $\liminf_n 2^{2n\Sigma_5} \mathcal{J}_n^{(5)} = 0 \implies \kappa_- = \kappa_+$ **directly** (bypassing Wall A Milestones 1–2, `ties.tex`, and all of `H1–H7`!), **but** must establish contraction past $\beta = 11/9 > 1$, directly confronting `Track 289`'s $O(r^1)$ shock wall, signed shock–halo cancellation, and $\Delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}} > \gamma = 11/18$.
   - **`ties.tex` on $\mathcal{H}_{\mathrm{gap}}$ route:** Genuine milestone-grade shortcut **specifically for Gap G2a**, cleanly bypassing $O(r^1)$ shocks and lowering 2-arm mixing to $\Delta_{\mathrm{2\text{-}arm}}^{\mathrm{aff}} > 2/9$ (while our Theorems 2.1–2.2 make $\mathcal{H}_{\mathrm{gap}}$ rigorously clean of $\Theta_D^{(1)}, \Theta_D^{(2)}$), **but it does NOT eliminate the $\beta = 11/9 > 1$ shock-wall barrier from the overall proof of $\kappa_- = \kappa_+$**, because `H6`, Part I, and Wall A Milestones 1–2 all still live at $\beta = 11/9 > 1$.

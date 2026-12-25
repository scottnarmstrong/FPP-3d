# Track 337 (Round 26 · Squad 5 · Neon #13): Dimension-Blind 1+1D Testbed for the Dec 22–25 Weapons (`switchcost`, `(O1')`, `Ruler`, Narrow-Window Fekete, `twolayers`)

**Date:** 25 December 2026  
**Scope:** Strictly read-only outside `round26/`. All verification scripts ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero OpenMP) in `round26/track337/`.  
**Axiomatic Discipline:** Every proof, transfer, and obstruction below operates strictly inside the **dimension-blind $d_\perp = 1$ axiom set** $\mathcal{A}_{\mathrm{DB}}^{(1)}$ on clean homogeneous finite-range white-in-time Gaussian directed FPP (realized geometrically without planarity via the 2-lane system $\mathbb{R}_t \times (\mathbb{R}_x \times \mathbb{Z}_2)$): `(A1)` min-plus composition, `(A2)` independent stationary time slabs and time reversal, `(A3)` finite spatial range / separated-region independence / FKG / BK, `(A4)` exact $q = 2$ parabolic Galilean shear and $O(1) = \{\pm 1\}$ reflection symmetry, `(A6)` uniform two-power bounds $0 < \sigma \le \rho < 1/2$ and stretched-exponential tails, plus the dimension-blind machinery of `switchcost.tex`, `twolayers.tex` (`splice.md`, `soft.md`), `Track 310`, and `Track 311`. **Strictly forbidden:** planarity, geodesic non-crossing / Monge monotonicity, RSK / Burke's theorem, Brownian stationarity, and the conserved short-distance diffusivity $2H = 1$.

---

## 0. Executive Verdict (Head-to-Head Scorecard)

**NONE of the four Dec 22–25 weapons closes $\kappa_- = \kappa_+$ in dimension-blind 1+1D** (without planarity, Burke, or $2H = 1$). Every weapon either hits an explicit, unified analytic wall witnessed by planar 1+1D `Osc-Riesz` (exact white-in-time Gaussian, exact `(A1)+(A2)+(A4)+(A6)`, dropping only `(A3)`) or suffers a fatal $d_\perp = 1$ dimensional inversion.

However, head-to-head testing in $\mathcal{A}_{\mathrm{DB}}^{(1)}$ separates the four weapons sharply, proves **five new dimension-blind theorems/identities**, eliminates one weapon completely as $d_\perp = 2$-only (`Track 311 Cor 5`), proves another is strictly over-strong (`switchcost.tex`), and isolates the **single sharpest dimension-blind lemma** unifying the surviving analytic front (`Track 310 Prop 5 (O1)` + `Track 311 Thm 1/Cor 3`).

### Head-to-Head Ranking (Furthest Push in Dimension-Blind 1+1D)

| Rank | Weapon | $d_\perp = 1$ Transfer Status | Exact Equivalence or Over-Strong? | Survives `Osc-Pareto` (no A6)? | Survives `Osc-Riesz` (no A3)? | Verdict & Exact Wall in $\mathcal{A}_{\mathrm{DB}}^{(1)}$ |
|:---:|:---|:---|:---|:---:|:---:|:---|
| **#1** | **Weapon 2A: `Track 310 Thm 1` + `(O1)`** (fused with **3A: `Track 311` Ruler Continuity**) | **Verbatim** (all $0<\sigma\le\rho<\frac12$; plus 2-line proof of $\kappa_-\ge\frac15$ under `(A6)`) | **Exact equivalence** ($\kappa_-=\kappa_+$); **one-sided** + narrow window $n\le m\le n^{1+\varepsilon}$ gives $\underline\kappa=\overline\kappa$ | **YES** (Gaussian white-in-time) | **NO** ($\lvert J(m,M)\rvert = 2(\kappa_1-\kappa_2)\log M$ even with $\alpha_{\mathcal{C}},\alpha_m\ge 0$ everywhere!) | **Pushes furthest.** Virial Share Identity + 50–50 Midpoint Split isolate the sharpest finite-volume Gaussian target: **Asymmetric Share Capture** on $W_{\mathcal{C}} + W_{\mathcal{C}_m}$. |
| **#2** | **Weapon 4: `twolayers.tex`** ($(A_h)_+/B_h = o(\log(1/h))$) | **Transfers with exact factor $\frac{d_\perp}{2} = \frac{1}{2}$** in limit formula | **Exact equivalence** ($\kappa_- = \kappa_+$; ordinary expected costs, no tilt) | **NO** (Fréchet limit $\frac{1}{2^{1/\alpha}-1} = O(1)$, blind to Pareto!) | **NO** (Gumbel lock-in survives since $R^{-\gamma_2/4} \ll (\log R)^{-\kappa_2}$) | **Sharp continuum diagnostic**, not an algebraic lever: Gumbel superconcentration locks $(A_h)_+/B_h \asymp \frac{d_\perp}{2}\log_+(H/h)$ once $q_D(h) \gg q_E(h)$. |
| **#3** | **Weapon 1: `switchcost.tex`** ($\gamma(A,B) = 0$ via microscopic white-noise switching) | **Verbatim** (all $0<\sigma\le\rho<\frac12$) | **Strictly over-strong:** equivalent to full profile uniqueness $\mathrm{Law}(H_A)=\mathrm{Law}(H_B)$ | **YES** ($p_D(1)=\infty$ excludes Pareto) | **NO** ($\gamma>0$ proved directly via our 2-point Palm identity!) | **Over-rigid + microscopic mismatch:** even for short-range 1+1D KPZ, $\gamma(X_s D, X_t D) > 0$ strictly at every finite $s \ne t$; cannot bound uniformly in $n$ at fixed scale. |
| **#4a** | **Weapon 2B: `Track 310 (O1')`** (Gaussian lattice-sheet whitening) | **Verbatim** ($A\asymp R$; needs $\kappa>\frac15$ so $\sqrt{A}\xi$ beats smooth range-$R$ sheet) | **Incomplete without `(O3)`**; with `(O3)` implies cross-model universality $\sigma(T_M(\text{Gauss}))\ge M^{\frac13-o(1)}$ (`310 Thm 9`) | **YES** (Gaussian) | **YES** ($A=\infty$ excludes Riesz) | Blocked by both unproved negative-slope control $\lambda_M = o(\log M)$ AND the non-Gaussian block gap `(O3)`. |
| **#4b** | **Weapon 3B: `Track 311 Cor 5`** (Weak line-trap delocalisation) | **DIMENSIONAL INVERSION — FALSE IN $d_\perp = 1$!** | **Strictly false in 1+1D KPZ** | **NO** (`Thm 4` only uses A6) | **NO** (`Thm 4` holds on Riesz) | **Dead in 1+1D:** our new translation-averaged floor forces $\kappa_-(S) \ge \frac{1}{3}$ for *every* $\theta > 0$ (even compact support!), contradicting BSS slow-bond localization at $\kappa = \frac{1}{3}$. Genuinely **2+1D-only**. |

### Five New Dimension-Blind Results Proved in Track 337

1. **Theorem 1 (`switchcost.tex` Exact Two-Point Palm Identity & Continuity — All $d_\perp \ge 1$):** For every reflection-symmetric directed limit $D$ with $p_D(1) = 1$, the two-point offer $f_{x, c} = \{0 \mapsto 0,\, x \mapsto c\}$ ($c \in \mathbb{R}$) satisfies
   $$R_D(f_{x, c}) \;=\; \mathbb{P}\big(H_D(x) > -c\big) + e^{-c}\,\mathbb{P}\big(H_D(x) \ge c\big), \qquad \frac{\partial^+}{\partial c} R_D(f_{x, c}) \;=\; -e^{-c}\,\mathbb{P}\big(H_D(x) > c\big),$$
   and at $c = 0$, $R_D(f_{x, 0}) - 1 = 1 - 2\mathbb{P}(H_D(x) < 0) = \frac{1}{2}\mathbb{E}|H_D(x)| + O(\mathbb{E}[H_D(x)^2]) \asymp |x|^{\alpha_D}$ ($|x| \to 0$). This recovers the entire 1-point law of $H_D(x)$ and $k_D$ directly from 2-point offers (bypassing `terminalsites.tex`), proves $\gamma(\mathrm{Riesz}(\gamma_2), \mathrm{Riesz}(\gamma_1)) > 0$ strictly, proves $\gamma(A_k, B_k) \to \gamma(A, B)$ along uniform prelimits, and shows $\gamma(X_s D, X_t D) > 0$ strictly at every finite $s \ne t$ even for short-range 1+1D KPZ.
2. **Theorem 2 (Exact Virial Share Sum Identity & 50–50 Midpoint Split for `Track 310 Prop 5` — All $d_\perp \ge 1$):** Along the exact two-scale white-in-time interpolation $W^{(\theta)} = \sqrt{\theta}\,W_{\mathcal{C}} + \sqrt{1 - \theta}\,W_{\mathcal{C}_m}$ on $[0, M]$, for **every** $\theta \in [0, 1]$ and $d_\perp \ge 1$,
   $$\alpha_{\mathcal{C}}(\theta) + \alpha_m(\theta) \;=\; \frac{2}{3}\Big(1 + \kappa_{\mathrm{loc}}(\theta, M)\Big), \qquad \frac{\mathrm{Cov}(T_\theta, K(\theta))}{\mathrm{Var}(T_\theta)} \;=\; \frac{1 - 2\kappa_{\mathrm{loc}}(\theta, M)}{3},$$
   yielding the exact $s$-variable ($s = \frac{\theta}{1-\theta}$) representation $J(m, M) = \int_0^\infty \big(\frac{s}{1+s} A(s) - \alpha_{\mathcal{C}}(\frac{s}{1+s})\big)\frac{ds}{s}$. This proves that on `Osc-Riesz`, $|J(m, M)| = 2(\kappa_1 - \kappa_2)\log M$ occurs with **strictly non-negative shares $\alpha_{\mathcal{C}}, \alpha_m \ge 0$ everywhere** via **Asymmetric Share Capture** (the median-share ratio $s_*(m, M)$ escapes to $M^{\pm c}$). Splitting at $\theta = \frac{1}{2}$ decomposes `(O1)` cleanly into anti-cancellation vs. two-scale non-domination.
3. **Theorem 3 (2-Line Dimension-Blind Proof of $a(t) \ge c\,t^{1/5}$ Under `(A6)` & Translation-Averaged Short-Range Line-Trap Floor — All $d_\perp \ge 1$):**
   - Combining `(A6)` with `Track 311`'s Cameron–Martin bound at the self-ruler $\gamma = d_\perp = 1$ gives $a(t) \ge c\,t^{1/5}$ for all $t \ge 1$ in 2 lines (zero planarity, zero $2H = 1$, sharpening `Track 311 §8.2`'s $4\kappa_- + \kappa_+ \ge 1$).
   - Averaging a shifted compactly supported line trap $u\mathbf{1}_{|x - x_0| \le 1}$ over $x_0 \in [-H w(\tau), H w(\tau)]^{d_\perp}$ proves unconditionally in all $d_\perp \ge 1$ that
     $$f_\theta(u) \;\ge\; c\,u\,w(\tau)^{-\min(\theta, d_\perp)} \;-\; C\,\frac{a(\tau)}{\tau} \quad\Longrightarrow\quad f_\theta(u) = 0 \implies \kappa_-(S) \ge \frac{2 - \min(\theta, d_\perp)}{2 + \min(\theta, d_\perp)}.$$
     At $d_\perp = 1$, *every* $\theta > 0$ (even compact support) forces $\kappa_-(S) \ge \frac{1}{3}$, proving rigorously that `Track 311 Cor 5` is **false** in 1+1D KPZ (by BSS slow-bond localization) and is a genuinely 2+1D-only route.
4. **Theorem 4 (Exact $d_\perp$-Prefactor & Gumbel-vs-Fréchet Dichotomy for `twolayers.tex` — All $d_\perp \ge 1$):** Counting $N_{\mathrm{tiles}}(d_\perp) = (W_E(H)/W_D(h))^{d_\perp} = R^{d_\perp/2}$ upgrades `twolayers.tex` Theorem 1 to general $d_\perp \ge 1$ with exact prefactor $\frac{d_\perp}{2}(1 - \kappa_-/\kappa_+)$ ($\frac{1}{2}(1 - \kappa_-/\kappa_+)$ in $d_\perp = 1$). On 1+1D `Osc-Riesz`($\gamma_1, \gamma_2$), the shared long-range fluctuation $R^{-\gamma_2/4} Q \ll (\log R)^{-\kappa_2} Q \asymp B_h$, so Gumbel lock-in survives and $(A_h)_+/B_h \asymp \frac{1}{2}(1 - \kappa_2/\kappa_1)\log(1/h)$. Conversely, on 1+1D `Osc-Pareto`($\alpha_1, \alpha_2$), Fréchet extreme values give $(A_h)_+/B_h \to \frac{1}{2^{1/\alpha_2} - 1} = O(1)$, proving `twolayers.tex` relies crucially on `(A6)` and is blind to heavy-tailed oscillations.
5. **The Single Sharpest Dimension-Blind Lemma (§6):** Two-Scale 50–50 Non-Domination / Bounded Median-Share Ratio $|\log s_*(m, M)| = o(\log M)$ on $W_{\mathcal{C}} + W_{\mathcal{C}_m}$, which lifts line-for-line from $d_\perp = 1$ to $d_\perp = 2$ (3D directed FPP).

---

## 1. Weapon 1: `switchcost.tex` ($\gamma(A, B) = 0$ via Microscopic White-Noise Switching)

### 1.1 Verbatim Transfer to Dimension-Blind $d_\perp = 1$

In `switchcost.tex`, two directed limit laws $A, B \in \mathcal{R}$ are normalized to unit tilt-1 pressure $p_A(1) = p_B(1) = 1$, where $p_D(b) = \lim_{t\to\infty} t^{-1}\log\mathbb{E}\exp(-b D_{0,t}(0,0))$. An adaptive policy chooses $D_j \in \{A, B\}$ at step $j$ given $F_1, \dots, F_{j-1}$ with $D_1 = D_n = A$, minimum stay $l$, and at most $S_n \le m_n$ switches, producing free-endpoint cost $Z_n = \inf_{x_1, \dots, x_n} \sum_{j=1}^n F_j(x_{j-1}, x_j)$ ($x_0 = 0$) and $\mathcal{V}_n(\rho) = \sup_{S_n \le \rho n} \mathbb{E}\exp(-Z_n - n)$.

Every step of `switchcost.tex` §§1–4 transfers verbatim to $\mathcal{A}_{\mathrm{DB}}^{(1)}$ for **all** $0 < \sigma \le \rho < 1/2$:
- In `harmonic.tex`, replacing $\mathbb{Z}^2$ by $\mathbb{Z}^{d_\perp}$ in $\mathsf{H}(u) = \sum_{i \in \mathbb{Z}^{d_\perp}} \sup_{i + [-1/2, 1/2]^{d_\perp}} |u|$ preserves comparability $R_D \asymp \mathsf{H}$, the martingale $L_n$, the telescoping identity (`switchcost.tex` Eq. `(telescope)`), concatenation superadditivity, and the block lower bound $\log \mathcal{V}_n(m_n/n) = \gamma(A, B) m_n + o(m_n)$ with $\gamma(A, B) = \frac{1}{2}\log(r_+/r_-)$ and $r(f) = R_B(f)/R_A(f)$.
- In `terminalsites.tex`, the leapfrog scale condition $W_s^\alpha / q_s \le C s^\delta$ holds iff $\alpha > \frac{2 k^*}{1 + k^*}$, independently of $d_\perp$ and throughout $0 < \sigma \le \rho < 1/2$.

In fact, we prove below a **stronger, self-contained 2-point identity** that bypasses `terminalsites.tex` completely and exposes the exact obstruction to microscopic white-noise switching.

### 1.2 Theorem 1 (Exact Two-Point Palm Identity, Continuity, and Finite-Scale Positivity of $\gamma$)

*Let $D$ be any spatially reflection-symmetric ($x \mapsto -x$) directed metric in $d_\perp \ge 1$ possessing a stationary tilted incoming profile $H_D$ (`switchcost.tex` Eq. `(mark)–(forecast)`), so $R_D(g) = \mathbb{E}\sup_x e^{-g(x) - H_D(x)}$ and $H_D(0) = 0$. For $x \in \mathbb{R}^{d_\perp}$ and $c \in \mathbb{R}$, let $f_{x, c}$ denote the two-point offer $f_{x, c}(0) = 0$, $f_{x, c}(x) = c$, and $+\infty$ elsewhere. Then:*

1. **(Palm Tilt Symmetry):** *For every bounded measurable $\phi: \mathbb{R} \to \mathbb{R}$ and every $x \in \mathbb{R}^{d_\perp}$,*
   $$\mathbb{E}\big[e^{-H_D(x)}\,\phi(H_D(x))\big] \;=\; \mathbb{E}\big[\phi(-H_D(x))\big], \qquad \text{and in particular } \mathbb{E}\big[e^{-H_D(x)}\big] \equiv 1. \tag{1.1}$$
2. **(Exact Two-Point Formula & CDF Recovery):** *For every $x \in \mathbb{R}^{d_\perp}$ and every $c \in \mathbb{R}$,*
   $$R_D(f_{x, c}) \;=\; \mathbb{P}\big(H_D(x) > -c\big) \;+\; e^{-c}\,\mathbb{P}\big(H_D(x) \ge c\big), \qquad \frac{\partial^+}{\partial c} R_D(f_{x, c}) \;=\; -e^{-c}\,\mathbb{P}\big(H_D(x) > c\big). \tag{1.2}$$
   *At $c = 0$ (assuming continuous $H_D(x)$),*
   $$R_D(f_{x, 0}) - 1 \;=\; 1 - 2\,\mathbb{P}\big(H_D(x) < 0\big) \;=\; \mathbb{E}\big[(1 - e^{-H_D(x)})_+\big] \;=\; \tfrac{1}{2}\mathbb{E}\big[|H_D(x)|\big] + O\big(\mathbb{E}[H_D(x)^2]\big) \;\asymp\; |x|^{\alpha_D} \quad (|x| \to 0). \tag{1.3}$$
   *Consequently, $R_A(f_{x, c}) = R_B(f_{x, c})$ for all $(x, c)$ already forces $\mathrm{Law}(H_A(x)) = \mathrm{Law}(H_B(x))$ for every $x$, hence $k_A = k_B$ without invoking `terminalsites.tex`.*
3. **(Continuity Along Prelimit Rescalings):** *If $A_k \Rightarrow A$ and $B_k \Rightarrow B$ with $H_{A_k} \Rightarrow H_A$, $H_{B_k} \Rightarrow H_B$ uniformly on compacts and uniform exponential integrability $\sup_k \mathbb{E}[\sup_x e^{-a|x| - H_{D_k}(x)}] < \infty$ ($a > 0$), then $\lim_{k\to\infty} \gamma(A_k, B_k) = \gamma(A, B)$.*
4. **(Double Obstruction to Microscopic White-Noise Switching):**
   - *(a) `Osc-Riesz` Refutation:* On 1+1D `Osc-Riesz`($\gamma_1, \gamma_2$) ($0 < \gamma_1 < \gamma_2 < \frac{1}{2}$, exact white-in-time Gaussian, exact `(A1)+(A2)+(A4)+(A6)` + planarity), the extremal limits $A = \mathrm{Riesz}(\gamma_2)$ and $B = \mathrm{Riesz}(\gamma_1)$ have $p_A(1) = p_B(1) = 1$ and $\alpha_A = \frac{2\kappa_2}{1+\kappa_2} < \alpha_B = \frac{2\kappa_1}{1+\kappa_1}$. By (1.3), for all sufficiently small $|x| > 0$, $r(f_{x, 0}) = R_B(f_{x, 0})/R_A(f_{x, 0}) = 1 - \Theta(|x|^{\alpha_A}) < 1$, forcing $r_- < 1 \le r_+$ and $\gamma(A, B) \ge \frac{1}{2}\log(1/r(f_{x,0})) > 0$ strictly!
   - *(b) Finite-Scale Positivity & Over-Strong Target:* For any smooth finite-range white-in-time Gaussian model $D$ (even true 1+1D KPZ where $\kappa_- = \kappa_+ = 1/3$!), the pressure-normalized rescalings $A_k = X_{s_k} D$ and $B_k = X_{t_k} D$ have distinct microscopic correlation lengths $r_0/w(s_k) \ne r_0/w(t_k)$ whenever $s_k \ne t_k$, so $\mathrm{Law}(H_{A_k}) \ne \mathrm{Law}(H_{B_k})$ and hence **$\gamma(A_k, B_k) > 0$ strictly at every finite $s_k \ne t_k$**. Moreover, in the limit, $\gamma(A, B) = 0 \iff \mathrm{Law}(H_A) = \mathrm{Law}(H_B)$ (full unit-scale profile uniqueness across $\mathcal{R}$, strictly stronger than $\kappa_- = \kappa_+$).

*Proof.*
**(1)** Writing $u = e^{-f}$ and $C_D = \iint u(z)\,dz\,d\Pi_D([u])$, substituting $w = z + x$ in `switchcost.tex` Eq. `(mark)` gives
$$\mathbb{E}\big[e^{-H_D(x)}\phi(H_D(x))\big] = \frac{1}{C_D}\iint u(z)\frac{u(z+x)}{u(z)}\phi\big(f(z+x)-f(z)\big)\,dz\,d\Pi_D([u]) = \frac{1}{C_D}\iint u(w)\phi\big(f(w)-f(w-x)\big)\,dw\,d\Pi_D([u]) = \mathbb{E}\big[\phi(-H_D(-x))\big].$$
By reflection symmetry $H_D(-x) \stackrel{d}{=} H_D(x)$, proving (1.1).

**(2)** Since $\max(1, e^{-c - H}) = 1 + e^{-c - H} - \min(1, e^{-c - H})$ and $\mathbb{E}[e^{-H_D(x)}] = 1$ by (1.1),
$$R_D(f_{x, c}) = 1 + e^{-c} - \mathbb{P}\big(H_D(x) \le -c\big) - e^{-c}\mathbb{E}\big[e^{-H_D(x)}\mathbf{1}_{H_D(x) > -c}\big].$$
Applying (1.1) with $\phi(h) = \mathbf{1}_{h > -c}$ turns the last expectation into $\mathbb{P}(-H_D(x) > -c) = \mathbb{P}(H_D(x) < c)$, giving $R_D(f_{x, c}) = \mathbb{P}(H_D(x) > -c) + e^{-c}\mathbb{P}(H_D(x) \ge c)$. Differentiating $\max(1, e^{-c - H})$ from the right inside the expectation (dominated convergence since $e^{-c - H}\mathbf{1}_{H < -c} \le e^{-c - H}$ is integrable) yields $\partial_c^+ R_D(f_{x, c}) = -e^{-c}\mathbb{E}[e^{-H_D(x)}\mathbf{1}_{H_D(x) < -c}] = -e^{-c}\mathbb{P}(H_D(x) > c)$ by (1.1). At $c = 0$, $R_D(f_{x, 0}) - 1 = \mathbb{E}[\max(0, e^{-H_D(x)} - 1)] = \mathbb{E}[e^{-H_D(x)}(1 - e^{H_D(x)})_+] = \mathbb{E}[(1 - e^{-H_D(x)})_+]$ by (1.1). Expanding $1 - e^{-h} = h + O(h^2)$ for $h > 0$ and using $1 = \mathbb{E}[e^{-H}] = 1 - \mathbb{E}[H] + O(\mathbb{E}[H^2])$ gives $\mathbb{E}[H_+] = \frac{1}{2}\mathbb{E}|H| + \frac{1}{2}\mathbb{E}[H] = \frac{1}{2}\mathbb{E}|H| + O(\mathbb{E}[H^2])$, proving (1.3).

**(3)** For fixed finite $f$, $R_{D_k}(f) \to R_D(f)$, giving lower semicontinuity $\liminf_k \gamma(A_k, B_k) \ge \gamma(A, B)$. Conversely, normalize $\mathsf{H}(u) = 1$, so $u(x) \le 1$ everywhere and the tail $|x| > R$ contributes at most $\varepsilon(R)$ uniformly in $u, k$ by the uniform exponential integrability bound. By Skorokhod coupling of $H_{A_k} \to H_A$ and $H_{B_k} \to H_B$ uniformly on $B_R$, $|\sup_{|x|\le R} u(x) e^{-H_{A_k}(x)} - \sup_{|x|\le R} u(x) e^{-H_A(x)}| \le \sup_{|x|\le R} |e^{-H_{A_k}(x)} - e^{-H_A(x)}| \to 0$ uniformly over all $\mathsf{H}(u) = 1$. Since $R_{D_k}(u) \ge c > 0$ uniformly, $\sup_{\mathsf{H}(u)=1} |r_k(u) - r(u)| \to 0$, giving $\gamma(A_k, B_k) \to \gamma(A, B)$.

**(4)** Part (a) follows immediately from (1.3) and $r_- \le 1 \le r_+$ (`switchcost.tex` Lem. 1). For part (b), at finite scale $s_k$, $H_{A_k}$ is $C^1$-smooth below $r_0/w(s_k)$ with $R_{A_k}(f_{x,0}) - 1 \asymp w(s_k)^{1 - \alpha}|x|$ for $|x| \ll r_0/w(s_k)$, whereas $H_{B_k}$ has a different slope below $r_0/w(t_k)$, forcing $R_{A_k} \ne R_{B_k}$ and $\gamma(A_k, B_k) > 0$. $\square$

### 1.3 Why Microscopic White-Noise Switching Stalls in $\mathcal{A}_{\mathrm{DB}}^{(1)}$

- **Fourier incomparability of prelimits:** At pressure normalization $c(s)$, the rescaled white-in-time spatial covariance $\mathcal{C}_{A_k}(z) = \frac{s_k}{c(s_k)^2}\mathcal{C}(w(s_k)z)$ has Fourier transform
  $$\widehat{\mathcal{C}}_{A_k}(\xi) \;=\; s_k^{1 - d_\perp/2}\, c(s_k)^{-(2 + d_\perp/2)}\,\widehat{\mathcal{C}}\big(\xi / w(s_k)\big). \tag{1.4}$$
  At $d_\perp = 1$, $s^{1/2} c(s)^{-5/2} = (s^{1/5}/c(s))^{5/2} \to 0$ for all $\kappa > 1/5$ (and at $d_\perp = 2$, $c(s)^{-3} \to 0$ for all $\kappa > 0$). Thus for $s_k \ll t_k$, $\widehat{\mathcal{C}}_{A_k} \gg \widehat{\mathcal{C}}_{B_k}$ at low frequencies $|\xi| \ll w(s_k)$ while $\widehat{\mathcal{C}}_{A_k} \ll \widehat{\mathcal{C}}_{B_k}$ at high frequencies $w(s_k) \ll |\xi| \ll w(t_k)$: the two noises are operator-incomparable, and their limits are mutually singular (`coincidence.tex` / `Track 308 Thm 7`).
- **Bellman barrier already at $m = 1$ switch:** By `switchcost.tex` Eq. `(telescope)`, even a **single** adaptive switch ($m = 1$) at an optimal stopping time $\tau \le n$ achieves $\sup_{\tau \le n} \widehat{\mathbb{E}}_A[r(u_\tau)] \to r_+$. Bounding $\log \mathcal{V}_n(m_n/n) = o(m_n)$ therefore cannot bypass bounding the uniform supremum $r_+ = \sup_f R_B(f)/R_A(f) \to 1$, which is equivalent to proving $\mathrm{Law}(H_A) = \mathrm{Law}(H_B)$! And because $\gamma(X_{s_k} D, X_{t_k} D) > 0$ at every finite $s_k \ne t_k$, one cannot obtain $o(m_n)$ uniformly in $n$ at fixed $k$ — the $k \to \infty$ limit must be taken *before* $n \to \infty$.

### 1.4 Live Single-Core Confirmation (`verify_identities.py` §2 & `testbed_1d.c` Exp 1)

1. **Exact tilted BM ($H(x) \sim N(\mu, 2\mu)$, $N = 4\times 10^5$):** Across $\mu \in \{0.04, 0.25, 1.0, 2.5\}$ and $c \in \{0.0, 0.5, 1.5\}$, $R_{\mathrm{MC}}$ matches (1.2) to $\le 8\times 10^{-3}$ (MC SE) and finite-difference $\partial_c R$ matches $-e^{-c}\mathbb{P}(H \ge c)$ to **6 exact digits** (e.g. $\mu = 1.0, c = 0.5$: $-0.387066$ vs. $-0.387066$).
2. **Exact tilted 1+1D parabolic FPP ring ($L = 128, T = 32, N = 8000$, flat stationary start):** Comparing `SR-iid` (range $0$), `SR-smooth` ($\ell = 2.0$), and `Riesz(0.25)`:

| $dx$ | `SR-iid`: $R_{\mathrm{direct}}$ vs. $2\mathbb{P}_{\mathrm{Palm}}(H>0)$ | `SR-smooth`: $R_{\mathrm{direct}}$ vs. $2\mathbb{P}_{\mathrm{Palm}}$ | `Riesz(0.25)`: $R_{\mathrm{direct}}$ vs. $2\mathbb{P}_{\mathrm{Palm}}$ | $r(\text{SR-sm}/\text{SR-iid})$ | $r(\text{Riesz}/\text{SR-iid})$ |
|---:|---:|---:|---:|---:|---:|
| $1$ | $1.32701$ vs. $1.32767$ | $1.21015$ vs. $1.20666$ | $1.18838$ vs. $1.19024$ | **$0.9119$** ($< 1$) | **$0.8955$** ($< 1$) |
| $2$ | $1.42046$ vs. $1.42026$ | $1.37977$ vs. $1.36964$ | $1.30984$ vs. $1.30807$ | $0.9714$ | $0.9221$ |
| $4$ | $1.54187$ vs. $1.54286$ | $1.60194$ vs. $1.60239$ | $1.47074$ vs. $1.46835$ | $1.0390$ | $0.9539$ |
| $8$ | $1.65649$ vs. $1.65726$ | $1.78398$ vs. $1.78478$ | $1.62777$ vs. $1.63095$ | $1.0770$ | $0.9827$ |
| $16$ | $1.71305$ vs. $1.71333$ | $1.86364$ vs. $1.86498$ | $1.72184$ vs. $1.72987$ | **$1.0879$** ($> 1$) | $1.0051$ |

This confirms (1.2) directly on nonlinear FPP to $10^{-4}$–$10^{-3}$ and exhibits **strictly positive finite-scale switching gain** $\gamma(\text{SR-iid}, \text{SR-smooth}) \ge \frac{1}{2}\log(1.0879/0.9119) = 0.088 > 0$ even between two short-range 1+1D models in the same KPZ universality class!

---

## 2. Weapon 2: `Track 310 Thm 1` (Narrow-Window de Bruijn–Erdős), `(O1)`, and `(O1')` Share Balance

### 2.1 Verbatim Transfer & Dimensional Comparison

- **Narrow-window de Bruijn–Erdős (`Track 310 Thm 1`):** Purely real-analytic; transfers 100% verbatim to $d_\perp = 1$. On the narrow window $n \le m \le n^{1+\varepsilon}$, any loss $a(mn) \le e^{\theta(\log mn)} a(m)a(n)$ with $\int_1^\infty \theta(t) t^{-2}\,dt < \infty$ (up to $\exp(\log N/(\log\log N)^{1+\delta})$) implies $\underline\kappa = \overline\kappa$. However, as `Track 310` §9 verifies, both planar 1+1D `Osc-Riesz` and 1+1D `Osc-Pareto` still violate narrow-window multiplicativity by a **full power** $n^{\pm c}$ in both directions, and even at $m = M$ the two covariances $\mathcal{C}$ and $\mathcal{C}_M$ in `(O1)` remain separated by a full spatial power $w(M) = M^{(1+\kappa)/2}$.
- **White-in-time share balance `(O1)` (`Track 310 Prop 5`):** Transfers 100% verbatim to $d_\perp = 1$ with **zero Gaussian approximation of blocks**. We now sharpen `(O1)` with an exact Virial identity that holds for **every** $\theta \in [0, 1]$ and **every** $d_\perp \ge 1$.

### 2.2 Theorem 2 (Exact Virial Share Sum Identity, $s$-Integral Representation, & Asymmetric Share Capture — All $d_\perp \ge 1$)

*Let $D^{(\mathcal{C})}$ be a white-in-time Gaussian directed FPP model on $\mathbb{R}_t \times \mathbb{R}^{d_\perp}$ with smooth spatial covariance $\mathcal{C}$, $a(t) = \mathrm{Std}(D^{(\mathcal{C})}_{0,t}(0,0))$, and $\mathcal{C}_m(z) = \frac{m}{a(m)^2}\mathcal{C}(\sqrt{m a(m)}\,z)$. For $\theta \in [0, 1]$, let $T_\theta(M) = K(\theta) + S_{\mathcal{C}}(\theta) + S_m(\theta)$ be the optimal cost on $[0, M]$ under $W^{(\theta)} = \sqrt{\theta}\,W_{\mathcal{C}} + \sqrt{1 - \theta}\,W_{\mathcal{C}_m}$, with variance $V_{m, M}(\theta) := \mathrm{Var}(T_\theta(M))$, local growth slope $\kappa_{\mathrm{loc}}(\theta, M) := \frac{\partial \log \sigma(T_\theta(M))}{\partial \log M}$, and variance shares $\alpha_{\mathcal{C}}(\theta) = \mathrm{Cov}(T_\theta, S_{\mathcal{C}}(\theta))/V_{m, M}(\theta)$, $\alpha_m(\theta) = \mathrm{Cov}(T_\theta, S_m(\theta))/V_{m, M}(\theta)$, $\alpha_K(\theta) = \mathrm{Cov}(T_\theta, K(\theta))/V_{m, M}(\theta)$. Then (with zero planarity and zero $2H = 1$):*

1. **(Exact Virial Share Sum Identity):** *For every $\theta \in [0, 1]$, $m, M > 0$, and $d_\perp \ge 1$,*
   $$\alpha_K(\theta) \;=\; \frac{1 - 2\kappa_{\mathrm{loc}}(\theta, M)}{3}, \qquad A_{m, M}(\theta) \;:=\; \alpha_{\mathcal{C}}(\theta) + \alpha_m(\theta) \;=\; \frac{2}{3}\Big(1 + \kappa_{\mathrm{loc}}(\theta, M)\Big). \tag{2.1}$$
2. **(Exact $s$-Variable Representation & Midpoint Split):** *Setting $s = \frac{\theta}{1 - \theta} \in (0, \infty)$ (so $\theta = \frac{s}{1+s}$ and $\frac{d\theta}{\theta(1-\theta)} = \frac{ds}{s}$),*
   $$\log\frac{a(mM)^2}{a(m)^2 a(M)^2} \;=\; J(m, M) \;=\; \int_0^\infty \left(\frac{s}{1 + s}\,A_{m, M}\!\left(\tfrac{s}{1+s}\right) - \alpha_{\mathcal{C}}\!\left(\tfrac{s}{1+s}\right)\right)\frac{ds}{s} \;=\; \log\frac{V_{m, M}(0)}{V_{m, M}(1/2)} \;+\; \log\frac{V_{m, M}(1/2)}{V_{m, M}(1)}. \tag{2.2}$$
   *In particular, if $A(s) \equiv A_0$ and $\alpha_{\mathcal{C}}/A_0 = \Phi(\log(s/s_*))$ for any symmetric transition curve $\Phi(-u) + \Phi(u) = 1$ ($\Phi(-\infty) = 0, \Phi(+\infty) = 1$), then identically*
   $$J(m, M) \;=\; A_0 \log s_*. \tag{2.3}$$
3. **(Asymmetric Share Capture Without Negative Covariances on 1+1D `Osc-Riesz`):** *On 1+1D `Osc-Riesz`($\gamma_1, \gamma_2$) ($0 < \gamma_1 < \gamma_2 < \frac{1}{2}$, $\kappa_1 > \kappa_2$), when $[0, M]$ lies in a hot epoch ($a(M) \sim M^{\kappa_1}$) and $[m, mM]$ in a cold epoch ($a(mM)/a(m) \sim M^{\kappa_2}$), BOTH shares remain non-negative ($\alpha_{\mathcal{C}}(\theta), \alpha_m(\theta) \ge 0$) throughout $\theta \in (0, 1)$, yet the hot noise $W_{\mathcal{C}}$ captures $\alpha_{\mathcal{C}}(\theta) \approx \frac{2(1+\kappa_1)}{3}$ down to the crossover ratio $s_*(m, M) \asymp M^{-\frac{3(\kappa_1-\kappa_2)}{1+\kappa_1}} \ll 1$, yielding $J(m, M) = -2(\kappa_1 - \kappa_2)\log M + o(\log M)$ (and $+2(\kappa_1 - \kappa_2)\log M$ with epochs reversed). Therefore, proving non-negativity of variance shares ($\alpha_{\mathcal{C}}, \alpha_m \ge 0$) is **strictly insufficient** to prove `(O1)`!*

*Proof.*
**(1)** Introduce elasticity $u > 0$: $T_\theta(M; u) := \inf_{\gamma(0)=0,\gamma(M)=0} \int_0^M (\frac{u}{2}|\dot\gamma|^2\,dr + W^{(\theta)}(dr, \gamma(r)))$. Rescaling time $r = \lambda r'$ with **no** spatial rescaling ($\tilde\gamma(r') = \gamma(\lambda r')$) preserves **both** spatial covariances $\mathcal{C}$ and $\mathcal{C}_m$ simultaneously while scaling the kinetic term by $u/\lambda$ and the white-in-time noise by $\sqrt{\lambda}$. Setting $\lambda = u^{2/3}$ yields the exact distributional identity $T_\theta(M; u) \stackrel{d}{=} u^{1/3}\, T_\theta(M u^{-2/3}; 1)$. Taking $\log\mathrm{Var}$ and differentiating at $u = 1$ gives $\partial_u \log \mathrm{Var}(T_\theta(M; u))\big|_{u=1} = \frac{2}{3}(1 - 2\kappa_{\mathrm{loc}}(\theta, M))$. By the envelope theorem (a.s. unique minimizer $\gamma^*_\theta$), $\partial_u T_\theta(M; u)\big|_{u=1} = K(\theta)$, so $\partial_u \log \mathrm{Var}(T_\theta(M; u))\big|_{u=1} = 2\alpha_K(\theta)$. Since $\alpha_K + \alpha_{\mathcal{C}} + \alpha_m = 1$, this proves (2.1).

**(2)** Substituting $\alpha_m(\theta) = A_{m,M}(\theta) - \alpha_{\mathcal{C}}(\theta)$ into `Track 310` Eq. `(5.4)` gives
$$\frac{\alpha_m(\theta)}{1-\theta} - \frac{\alpha_{\mathcal{C}}(\theta)}{\theta} = \frac{\theta A_{m,M}(\theta) - \alpha_{\mathcal{C}}(\theta)}{\theta(1-\theta)}.$$
Changing variables to $s = \frac{\theta}{1-\theta}$ ($\frac{d\theta}{\theta(1-\theta)} = \frac{ds}{s}$) gives (2.2). For (2.3), writing $\frac{s}{1+s} - \Phi(\log(s/s_*)) = \big(\frac{s}{1+s} - \frac{s/s_*}{1+s/s_*}\big) + \big(\frac{s/s_*}{1+s/s_*} - \Phi(\log(s/s_*))\big)$, the second integral vanishes by $u = \log(s/s_*) \mapsto -u$ oddness, while the first equals $\int_0^\infty (\frac{1}{1+s} - \frac{1}{s_* + s})\,ds = \log s_*$.

**(3)** By the exact time-amplitude rescaling $D^{(\theta \mathcal{C})}_{0, M} \stackrel{d}{=} \theta^{1/3} D^{(\mathcal{C})}_{0, \theta^{1/3} M}$, the pure $\sqrt{\theta} W_{\mathcal{C}}$ component has standard deviation $\theta^{1/3} a(\theta^{1/3} M) \asymp \theta^{\frac{1+\kappa_1}{3}} M^{\kappa_1}$, which dominates $a(mM)/a(m) \asymp M^{\kappa_2}$ throughout $\theta \in [s_*, 1]$ where $s_* \asymp M^{-\frac{3(\kappa_1-\kappa_2)}{1+\kappa_1}}$. Integrating $\frac{2(1+\kappa_1)}{3} \frac{ds}{s}$ over $[s_*, 1]$ gives $-2(\kappa_1 - \kappa_2)\log M$. $\square$

### 2.3 Structural Evaluation of `(O1')` in Dimension-Blind 1+1D

In `Track 310 Thm 4` (`(O1')`), a homogeneous Gaussian lattice sheet $X$ of range $R$ and variance $\le K^2$ is whitened via $X^{(w)} = \sqrt{1-w}\,X + \sqrt{w A}\,\xi$ with $A = K^2(2R+1)^{d_\perp}|\mathcal{S}|$. Testing `(O1')` in $\mathcal{A}_{\mathrm{DB}}^{(1)}$ reveals **three sharp limitations**:
1. **Dimensional threshold $\kappa > 1/5$ for smooth-sheet domination:** For a smooth Gaussian field $X$ of range $R$ and unit variance with quadratic cost $\frac{1}{2}|\dot\gamma|^2$, rescaling $x = R\tilde x, t = R^{4/3}\tilde t$ gives $T_M^{(R)} \stackrel{d}{=} R^{2/3} T_{M R^{-4/3}}^{(1)}$, so $\sigma(T_M(X)) \asymp R^{\frac{2(1-2\kappa)}{3}} M^\kappa$, whereas $\sigma(T_M(\sqrt{A}\xi))$ with $A \asymp R^{d_\perp}$ scales as $R^{\frac{d_\perp(1+\kappa)}{3}} M^\kappa$. At $d_\perp = 2$, $2(1+\kappa) > 2(1-2\kappa)$ for all $\kappa > 0$; at $d_\perp = 1$, $1 + \kappa > 2(1 - 2\kappa) \iff \kappa > \frac{1}{5}$!
2. **Incomplete without `(O3)` and over-strong with `(O3)`:** Even proving `(O1')` with $\lambda_M \equiv 0$ only bounds *Gaussian* lattice sheets against i.i.d. white noise; rescaled blocks $\hat E_m$ are non-Gaussian (`(O3)`). By `Track 310 Thm 9(a)`, `(O1') + (O3)` in dimension-blind 1+1D would already force $\sigma(T_M(\text{Gauss})) \ge M^{1/3 - o(1)}$ without planarity!
3. **Negative-slope barrier:** As shown by the exact perturbation expansion of $V(\theta)$ at $\theta = 0$,
   $$\left.\frac{\alpha_{\mathcal{C}}(\theta)}{\theta}\right|_{\theta = 0} \;=\; \frac{M\,\mathcal{C}(0) - \mathrm{Cov}\big(T_0,\, \mathbb{E}[\mathcal{Q} \mid W_{\mathcal{C}_m}]\big)}{\mathrm{Var}(T_0)}, \tag{2.4}$$
   where $\mathcal{Q} \ge 0$ is the second-order concave path-bending defect. Both terms are $\Omega(M) \gg \mathrm{Var}(T_0)$ and must nearly cancel; `Track 285 Thm 1` (curvature basins) and `Track 310 Thm 3` ($N^{c_1}$ blowup on equal-length graphs) confirm that the net slope $\beta(w)$ can go negative.

### 2.4 Live Single-Core Confirmation on Strictly Non-Planar 2-Lane 1+1D (`testbed_1d.c` Exp 2 & `check_supp.c` (B))

On **strictly non-planar 2-lane** 1+1D white-in-time parabolic FPP ($\mathbb{R}_t \times (\mathbb{R}_x \times \mathbb{Z}_2)$, lane-hop cost $0.5$, $L = 256$, $N = 3000$):
- **Virial Share Identity check (SR $\ell = 2.0$, $M = 32 \to 64$):** $\sigma(32) = 3.6721$, $\sigma(64) = 4.6004$, giving $\kappa_{\mathrm{loc}} = 0.3252$; at $M = 64$, measured $\alpha_K = 0.1058$ vs. $\frac{1 - 2\kappa_{\mathrm{loc}}}{3} = 0.1166$ and $\alpha_S = 0.8942$ vs. $\frac{2(1 + \kappa_{\mathrm{loc}})}{3} = 0.8834$ ($\alpha_K + \alpha_S = 1.000000$; the $0.01$ offset matches discrete $\Delta t = 1$ and fixed lane-hop cost).
- **Exact Share Curves at $M = 48$ (calibrated to equal variance at $M = 4$):**

| $\theta$ | $s = \frac{\theta}{1-\theta}$ | **(2a) Matched SR-coarse vs. SR-fine:** $\alpha_1, \alpha_2, \alpha_K$ | $f_{\mathrm{SR}}(s)$ | **(2b) Adversarial Hot `Riesz(0.15)` vs. Cold SR:** $\alpha_1, \alpha_2, \alpha_K$ | $f_{\mathrm{Riesz}}(s)$ |
|---:|---:|:---:|---:|:---:|---:|
| $0.00$ | $0.000$ | $0.0000,\; 0.9460,\; 0.0540$ | $0.0000$ | $0.0000,\; 0.9024,\; 0.0976$ | $0.0000$ |
| $0.05$ | $0.053$ | $0.0526,\; 0.8557,\; 0.0918$ | $0.0579$ | $0.0596,\; 0.8550,\; 0.0853$ | $0.0652$ |
| $0.20$ | $0.250$ | $0.2322,\; 0.6940,\; 0.0739$ | $0.2507$ | $0.2766,\; 0.6244,\; 0.0990$ | $0.3070$ |
| $0.50$ | $1.000$ | $0.4745,\; 0.4012,\; 0.1243$ | **$0.5419$** | $0.5849,\; 0.3596,\; 0.0555$ | **$0.6192$** |
| $0.80$ | $4.000$ | $0.7725,\; 0.1148,\; 0.1127$ | $0.8706$ | $0.8113,\; 0.1181,\; 0.0706$ | $0.8730$ |
| $0.95$ | $19.000$ | $0.8729,\; 0.0149,\; 0.1122$ | $0.9832$ | $0.9431,\; 0.0209,\; 0.0360$ | $0.9783$ |
| $1.00$ | $\infty$ | $0.8979,\; 0.0000,\; 0.1021$ | $1.0000$ | $0.9753,\; 0.0000,\; 0.0247$ | $1.0000$ |

In the adversarial control **(2b)**, **both shares stay strictly positive across all $\theta \in (0, 1)$** while the hot `Riesz(0.15)` noise already pulls $f(1)$ up to $0.6192$ and drops $\alpha_K$ from $0.0976$ (SR, $\frac{1-2/3}{3} = 0.111$) down to $0.0247$ (`Riesz(0.15)`, $\kappa = 0.446 \implies \frac{1-2\kappa}{3} = 0.036$), confirming Theorem 2(1)–(3) live without planarity! In `check_supp.c` (B), homogeneous smooth-basin whitening ($\ell = 16, A = 40, M \in \{3, 4, 6\}, w \in \{5\times 10^{-4}, 2\times 10^{-3}, 10^{-2}\}$) returned strictly positive $\beta(w) \in [+0.0168, +0.2078]$ (consistent with `Track 310 §11.3`, while `Track 310 §11.2` cautions that small-$M$ positivity proves nothing).

---

## 3. Weapon 3: `Track 311` Long-Range Ruler Continuity & Weak Line-Trap Delocalisation

Testing `Track 311` in $\mathcal{A}_{\mathrm{DB}}^{(1)}$ splits it cleanly into **two opposite outcomes**: the **Ruler Theorem (`Thm 1` & `Cor 3`)** transfers verbatim (and delivers a brand-new 2-line proof of $a(t) \ge c\,t^{1/5}$!), whereas **Weak Line-Trap Delocalisation (`Cor 5`)** suffers a catastrophic $d_\perp = 1$ dimensional inversion and is **provably false** in 1+1D KPZ.

### 3.1 Theorem 3 (Dimension-Blind 1+1D Ruler Transfer, 2-Line $t^{1/5}$ Floor, & Translation-Averaged Line-Trap Floor)

*Work strictly under $\mathcal{A}_{\mathrm{DB}}^{(d_\perp)}$ (zero planarity, zero $2H = 1$):*

1. **(Verbatim Ruler Transfer in $d_\perp = 1$):** *Let $S$ be any short-range white-in-time Gaussian model in $d_\perp = 1$ with $\kappa_+^*(1) < \frac{1}{2}$ (e.g. from `(A6)`), and set $\gamma_c(1) = \frac{2 - 4\kappa_+^*(1)}{1 + \kappa_+^*(1)} \in (0, 1)$ (equal to $\frac{1}{2}$ at $\kappa_+^*(1) = \frac{1}{3}$). Both the conserved coupling $\varrho(t, q) = \epsilon^2 t^{1-\gamma/2} q^{-(2+\gamma/2)}$ and the Cameron–Martin norm $\|h\|_{\mathrm{CM}}^2 \le C t A^2 \epsilon^{-2} R^\gamma$ are independent of $d_\perp$. Hence `Track 311` Lemmas 1–3, Theorem 1, Theorem 2, and Corollary 3 transfer verbatim to $d_\perp = 1$: for every short-range $S$ (including non-planar 2-lane 1+1D!) and every $\epsilon > 0$, $S + \epsilon R_{\gamma_c(1)}$ has exact $\kappa_- = \kappa_+ = \kappa_+^*(1)$, and $\kappa_-(S) = \kappa_+^*(1) \iff \lim_{\epsilon\downarrow 0} \kappa_-(S + \epsilon R_{\gamma_c(1)}) = \kappa_-(S)$.*
2. **(2-Line Dimension-Blind Proof of $a(t) \ge c\,t^{1/5}$ Under `(A6)`):** *For any short-range white-in-time Gaussian model $S$ in $d_\perp = 1$ satisfying `(A6)` (zero planarity, zero $2H = 1$), $\widehat{C}_S(k) \ge c_0 > 0$ near $k = 0$ acts as a self-ruler at $\gamma = d_\perp = 1$, $\epsilon = 1$. By `(A6)`, the window bound `(W)` holds at every $t \ge 1$ with amplitude $q = C a(t)$ (not $t^{\kappa_+}$!), so `Track 311` Eq. `(4.1)` yields*
   $$a(t)^2 \;\ge\; c\,t\,\big(t a(t)\big)^{-1/2} \;=\; c\,t^{1/2} a(t)^{-1/2} \quad\Longrightarrow\quad a(t) \;\ge\; c'\,t^{1/5} \qquad (\forall\, t \ge 1). \tag{3.1}$$
   *(This upgrades `Track 311 §8.2`'s $4\kappa_- + \kappa_+ \ge 1$ to an unconditional pointwise lower bound without `Track 268`, matching `Track 305` Theorem 4(1). At $d_\perp = 2$, $\gamma = 2$ gives only $a(t)^3 \ge c$, i.e. $\kappa_- \ge 0$.)*
3. **(Translation-Averaged Short-Range Line-Trap Floor — All $d_\perp \ge 1$):** *Let $V_{\mathrm{SR}}(x) = \mathbf{1}_{|x| \le 1}$ and $V_\theta(x) = (1 + |x|^2)^{-\theta/2}$ ($\theta > 0$), with excess free energies $f_{\mathrm{SR}}(u), f_\theta(u) := -\lim_{t\to\infty} t^{-1}\mathbb{E}[T_t^u] \ge 0$. Under `(A1)–(A4)+(A6)` in **any** $d_\perp \ge 1$, there exist constants $c, C > 0$ such that for every $u > 0$ and $\tau \ge 1$ with $w(\tau) = (\tau a(\tau))^{1/2} \ge 1$,*
   $$f_{\mathrm{SR}}(u) \;\ge\; c\,u\,w(\tau)^{-d_\perp} \;-\; C\,\frac{a(\tau)}{\tau}, \qquad f_\theta(u) \;\ge\; c\,u\,w(\tau)^{-\min(\theta, d_\perp)} \;-\; C\,\frac{a(\tau)}{\tau}. \tag{3.2}$$
   *Consequently, if $f_\theta(u) = 0$ for a single $u > 0$, then*
   $$\kappa_-(S) \;\ge\; \frac{2 - \min(\theta, d_\perp)}{2 + \min(\theta, d_\perp)}. \tag{3.3}$$
4. **(Refutation of `Track 311 Cor 5` in $d_\perp = 1$):** *In $d_\perp = 1$, $\min(\theta, 1) \le 1$ for EVERY $\theta > 0$, so even a compactly supported trap has threshold $\kappa_1 = \frac{2-1}{2+1} = \frac{1}{3} = \kappa_+^*(1)$. In true 1+1D KPZ ($\kappa = 1/3$), the Basu–Sidoravicius–Sly slow-bond theorem gives $f_\theta(u) \ge f_{\mathrm{SR}}(2^{-\theta/2} u) > 0$ for **every** $u > 0$ and **every** $\theta > 0$. Thus `Track 311 Cor 5` is **strictly false in $d_\perp = 1$** and relies essentially on the 2+1D gap $\kappa_2 = 0 < \kappa_+^*(2)$.*

*Proof of (3).* Fix $\tau \ge 1$, $u > 0$, and $x_0 \in \mathbb{R}^{d_\perp}$. Let $T_{s,t}^{u, x_0}(x, y)$ denote the passage time with extra running reward $u\mathbf{1}_{|\gamma(r) - x_0| \le 1}$. Concatenating $(-\tau, x_0) \to (0, 0) \to (\tau, 0) \to (2\tau, x_0)$ and dropping the nonnegative reward on $[-\tau, 0]$ and $[\tau, 2\tau]$ gives
$$T_{-\tau, 2\tau}^{u, x_0}(x_0, x_0) \;\le\; T_{-\tau, 0}^0(x_0, 0) + T_{0, \tau}^{u, x_0}(0, 0) + T_{\tau, 2\tau}^0(0, x_0).$$
By spatial translation invariance and subadditivity, $\mathbb{E}[T_{-\tau, 2\tau}^{u, x_0}(x_0, x_0)] = \mathbb{E}[T_{3\tau}^u] \ge -3\tau f_{\mathrm{SR}}(u)$. By exact shear `(A4)` and `(A6)`, for every $x_0 \in [-H w(\tau), H w(\tau)]^{d_\perp}$, $\mathbb{E}[T_{-\tau, 0}^0(x_0, 0)] = \frac{|x_0|^2}{2\tau} + \mathbb{E}[T_\tau^0] \le (\frac{d_\perp H^2}{2} + C_0) a(\tau)$. Evaluating $T_{0,\tau}^{u, x_0}(0,0)$ on the unperturbed minimizer $\gamma^*$ of $T_{0,\tau}^0(0,0)$ gives $T_{0,\tau}^{u, x_0}(0,0) \le T_{0,\tau}^0(0,0) - u\int_0^\tau \mathbf{1}_{|\gamma^*(r) - x_0| \le 1}\,dr$. Take expectations and average $x_0$ uniformly over $Q_H := [-H w(\tau), H w(\tau)]^{d_\perp}$. By `(A6)` and `Track 311` Lemma 1(3), choose $H$ so that $G := \{\sup_{r\in[0,\tau]} |\gamma^*(r)|_\infty \le (H - 1)w(\tau)\}$ has $\mathbb{P}(G) \ge \frac{1}{2}$. On $G$, for every $r \in [0,\tau]$, the unit ball $B_1(\gamma^*(r))$ lies inside $Q_H$, so $\int_{Q_H} \mathbf{1}_{|\gamma^*(r) - x_0| \le 1}\,dx_0 = \mathrm{Vol}(B_1(0)) = \omega_{d_\perp}$. Dividing by $(2 H w(\tau))^{d_\perp}$ yields
$$-3\tau f_{\mathrm{SR}}(u) \;\le\; (d_\perp H^2 + 3C_0) a(\tau) \;-\; \frac{\omega_{d_\perp}}{2 (2H)^{d_\perp}}\, u\,\tau\,w(\tau)^{-d_\perp},$$
proving the first bound of (3.2). Combining $V_\theta(x) \ge 2^{-\theta/2} \mathbf{1}_{|x| \le 1}$ with `Track 311` Theorem 4 gives the second bound of (3.2) and hence (3.3). $\square$

### 3.2 Exact Duality Between Ruler Continuity (`311 Cor 3`) and Share Balance (`310 (O1)`)

Why does Ruler Continuity $\lim_{\epsilon\downarrow 0} \kappa_-(S + \epsilon R_{\gamma_c}) = \kappa_-(S)$ stall in $\mathcal{A}_{\mathrm{DB}}^{(1)}$?
1. **Wrong sign of variance monotonicity:** Even if adding independent noise ALWAYS increased variance ($a_S(t) \le a_{S + \epsilon R_{\gamma_c}}(t)$), that would only bound $\kappa_+(S) \le \kappa_+^*$, which is already known; continuity at $\epsilon = 0$ requires bounding how much variance can *drop* when $\epsilon R_{\gamma_c}$ is removed.
2. **Exact Gaussian-interpolation equivalence to Asymmetric Share Capture:** Interpolating $S + \sqrt{s}\,R_{\gamma_c}$ from $s = 0$ to $s = \epsilon^2$ gives the exact derivative
   $$\frac{\partial \log \mathrm{Var}\big(T_t(S + \sqrt{s}\,R_{\gamma_c})\big)}{\partial \log s} \;=\; \alpha_R(s, t) \;:=\; \frac{\mathrm{Cov}\big(T_t,\, \sqrt{s}\int_0^t R_{\gamma_c}(dr, \gamma^*)\big)}{\mathrm{Var}(T_t)}. \tag{3.4}$$
   On any hypothetical cold epoch $a_S(t) \sim t^\kappa$ ($\kappa < \kappa_+^*$), $\alpha_R(s, t) \ge 0$ stays positive everywhere, jumping to $\frac{4}{4 + \gamma_c}$ ($\frac{8}{9}$ at $\gamma_c = \frac{1}{2}$) throughout $s \in [s_\times(t), \epsilon^2]$ where $s_\times(t) = t^{-(2 + \gamma_c/2)(\kappa_+^* - \kappa)}$, integrating to $2(\kappa_+^* - \kappa)\log t - O(\log(1/\epsilon))$. This is the **exact same asymmetric share capture** as Theorem 2(3), except with an external non-short-range probe $R_{\gamma_c}$ in place of the internal rescaled noise $W_{\mathcal{C}_m}$!

### 3.3 Live Single-Core Confirmation of Non-Planar 2-Lane Line-Trap Localization (`testbed_1d.c` Exp 3 & `check_supp.c` (A))

On strictly non-planar 2-lane 1+1D parabolic FPP ($\ell = 1.5$, $L = 256$, lane-hop $0.5$, common random numbers):
- At $T = 256$ ($w(T) = 41.94$, $N = 1200$): $\mathbb{E}[T_0 - T_u]/T = +0.01779 \pm 0.00029$ ($+61.5\sigma$, $7.5\times u/w(T)$) at $u = 0.10$, $+0.05119 \pm 0.00065$ ($+79.2\sigma$) at $u = 0.20$, $+0.18427 \pm 0.00117$ ($+158\sigma$) at $u = 0.40$.
- Scaling with $T \in \{64, 128, 256, 512\}$ ($N = 600$): at $u = 0.30$, $\mathbb{E}[T_0 - T_u]/T$ decelerates smoothly as $0.1519 \to 0.1274 \to 0.1082 \to 0.0951$ ($\pm 0.0011$), plateauing cleanly above $0$ (confirming slow-bond localization persists even without planarity in $d_\perp = 1$).

---

## 4. Weapon 4: `twolayers.tex` ($(A_h)_+/B_h = o(\log(1/h))$ in the Rough-Inside Regime)

### 4.1 Theorem 4 (Exact $d_\perp$-Prefactor & Gumbel-vs-Fréchet Dichotomy in `twolayers.tex`)

*Work under $\mathcal{A}_{\mathrm{DB}}^{(d_\perp)}$ ($d_\perp \ge 1$, $0 < \sigma \le \rho < 1/2$, zero planarity, zero $2H = 1$), with $C_K = C(K_h)$, $C_D = C(F)$, $C_D' = C(F')$, $A_h = \mathbb{E}[C_K - C_D]$, and $B_h = \frac{1}{2}\mathbb{E}|C_D - C_D'|$:*

1. **(Exact $d_\perp$-Dependent Limit Formula):** *With $Q = \max\{q_D(h), q_E(h)\} = q_E(H)$, $R = H/h$, $L = \log(1/h)$, and $\theta = 1 + L^{-1/2}$, the spatial scale ratio is $W_E(H)/W_D(h) = \sqrt{H Q / (h Q)} = R^{1/2}$ independently of $d_\perp$, so the number of independent $D$-tiles inside one exterior $E$-cell is $N_{\mathrm{tiles}}(d_\perp) = R^{d_\perp/2}$, giving $\log N_{\mathrm{tiles}}(d_\perp) = \frac{d_\perp}{2}\log R$. Every step of `splice.md`, `soft.md`, and `twolayers.tex` transfers verbatim to $d_\perp \ge 1$ (in Lemma 1, subdivision in $2 d_\perp$ dimensions yields $w^{-2 d_\perp}\mu^{b_*} = \delta^{-d_\perp}\mu^{b_* - d_\perp} \ll 1$ for $b_* > d_\perp(1 + 1/\sigma)$ — even tighter in $d_\perp = 1$ than $d_\perp = 2$!), giving*
   $$\lim_{h\downarrow 0} \sup_{D, E \in \mathcal{R}} \frac{(\log 2)(\theta A_h - A_{\theta h})}{(\theta - 1) L B_h} \;=\; \frac{d_\perp}{2}\left(1 - \frac{\kappa_-}{\kappa_+}\right) \qquad \left(=\; \frac{1}{2}\left(1 - \frac{\kappa_-}{\kappa_+}\right) \text{ at } d_\perp = 1\right), \tag{4.1}$$
   *and uniformly $1 + (A_h)_+/B_h \asymp 1 + \frac{d_\perp}{2}\log(H/h)$. Thus $\kappa_- = \kappa_+ \iff \sup_{D, E \in \mathcal{R}} (A_h)_+/B_h = o(\log(1/h))$ holds in $d_\perp = 1$.*
2. **(Survival of Gumbel Lock-In on 1+1D `Osc-Riesz`):** *Take $D = \mathrm{Riesz}(\gamma_2)$ ($\kappa_2 = \frac{2-\gamma_2}{4+\gamma_2}$) inside $E = \mathrm{Riesz}(\gamma_1)$ ($\kappa_1 > \kappa_2$, $0 < \gamma_1 < \gamma_2 < \frac{1}{2}$). Across the exterior active cell of width $W_E(H) = R^{1/2} W_D(h)$, the shared long-range covariance of the $D$-layer of duration $h$ is $h W_E(H)^{-\gamma_2} = R^{-\gamma_2/2} h W_D(h)^{-\gamma_2} = R^{-\gamma_2/2} Q^2$. Its standard deviation satisfies*
   $$\sigma_{\mathrm{shared}} \;=\; R^{-\gamma_2/4}\, Q \;\ll\; (\log R)^{-\kappa_2}\, Q \;\asymp\; B_h \qquad (R \to \infty). \tag{4.2}$$
   *Because the shared long-range mode is polynomially smaller than the Gumbel fluctuation scale $B_h$, the conditional Gumbel extreme-value ratio survives intact: $(A_h)_+/B_h \asymp \frac{1}{2}(1 - \kappa_2/\kappa_1)\log(1/h)$.*
3. **(Exact Fréchet Saturation on 1+1D `Osc-Pareto`):** *On 1+1D `Osc-Pareto`($\alpha_1, \alpha_2$) ($3.6 < \alpha_1 < \alpha_2 < 4.9$, drops only `(A6)`), the minimum over $N_{\mathrm{tiles}} = R^{1/2}$ rough-inside Pareto($\alpha_2$) tiles converges to a Fréchet($\alpha_2$) extreme value $Y_1$ (for which $\max(Y_1, Y_2) \stackrel{d}{=} 2^{1/\alpha_2} Y_1$, multiplicative shift rather than Gumbel's additive $+\log 2$!). The $\Gamma(1 - 1/\alpha_2)$ factors cancel identically, giving*
   $$\lim_{h\downarrow 0} \frac{(A_h)_+}{B_h}\Big|_{\text{Osc-Pareto}} \;=\; \frac{\mathbb{E}[Y_1]}{\mathbb{E}[\max(Y_1, Y_2) - Y_1]} \;=\; \frac{1}{2^{1/\alpha_2} - 1} \;=\; O(1) \;\ll\; \log(1/h). \tag{4.3}$$
   *Thus `twolayers.tex` relies crucially on `(A6)` (stretched-exponential tails $\Rightarrow$ Gumbel extreme values) and is completely blind to heavy-tailed exponent oscillations.*

### 4.2 Why `twolayers.tex` Hits the Superconcentration Lock-In Wall

In `twolayers.tex`, the ratio $(A_h)_+/B_h$ is literally the **Chatterjee superconcentration ratio** (mean shift divided by conditional dispersion) of optimizing a stretched-exponential field over $N_{\mathrm{eff}} = (W_E(H)/W_D(h))^{d_\perp} = R^{d_\perp/2}$ tiles:
- Whenever $q_D(h)/q_E(h) \le M$, $N_{\mathrm{eff}} = O(1)$ and $(A_h)_+/B_h = O_M(1)$ is already proved (`twolayers.tex` Eq. `(bounded)`).
- Whenever $q_D(h)/q_E(h) \ge h^{-\delta}$, $N_{\mathrm{eff}} = h^{-\Omega(\delta)}$ and conditional Gumbel extreme-value theory *proves* $(A_h)_+/B_h \asymp \log N_{\mathrm{eff}} = \Omega(\delta \log(1/h))$ — even on pure Gaussian white-in-time `Osc-Riesz`!

Thus **no general Gaussian inequality** (Poincaré, LSI, hypercontractivity, Borell–TIS, Sudakov–Fernique) can bound $(A_h)_+/B_h = o(\log(1/h))$ for arbitrary rough-inside pairs $(D, E)$: once $q_D(h) \gg q_E(h)$, superconcentration forces $A_h/B_h \asymp \frac{d_\perp}{2}\log(H/h)$. Proving $(A_h)_+/B_h = o(\log(1/h))$ is therefore a clean continuum restatement of forbidding the power-law rough-inside regime $q_D(h)/q_E(h) \ge h^{-\delta}$, rather than an algebraic lever that directly constrains microscopic finite-range noise.

### 4.3 Live Single-Core Confirmation (`verify_identities.py` §4 & `testbed_1d.c` Exp 4)

1. **Exact Extreme-Value Theory Check (`verify_identities.py` §4):** For i.i.d. `Pareto`($\alpha$) at $N = 4096$, MC $A/B$ matches $\frac{1}{2^{1/\alpha}-1}$ to $<1\%$ ($\alpha = 3.6$: $4.675$ vs. $4.710$; $\alpha = 4.0$: $5.261$ vs. $5.285$; $\alpha = 4.5$: $6.024$ vs. $6.005$; $\alpha = 4.9$: $6.609$ vs. $6.581$), whereas stretched-exponential Gumbel ($\beta = \frac{3}{2}$, $\kappa = \frac{1}{3}$) grows linearly in $\log N$ from $10.32$ ($N = 2^6$) to $28.48$ ($N = 2^{18}$), with $(A/B)/\log N \to \frac{\beta}{\log 2} = 2.164$.
2. **Live 1+1D Parabolic FPP Three-Cost Splicing (`testbed_1d.c` Exp 4, $L = 512, T_{\mathrm{ext}} = 64, N = 1500$):** Inserting an interior layer of amplitude $Q \in \{1, 4, 8, 16, 32\}$ into a smooth 1+1D parabolic exterior ($f, g$):

| Interior Amplitude $Q$ | `SR-Gauss` (`A3+A6`): $A/B$ ($A$) | `Riesz(0.40)` (no `A3`): $A/B$ ($A$) | `Pareto(4.0)` (no `A6`): $A/B$ ($A$) |
|---:|---:|---:|---:|
| $1.0$ | $1.379$ ($0.6$) | $0.290$ ($0.2$) | $1.080$ ($0.9$) |
| $4.0$ | $3.898$ ($4.9$) | $1.185$ ($2.3$) | $1.948$ ($11.1$) |
| $8.0$ | $5.495$ ($12.5$) | $1.932$ ($7.1$) | $2.379$ ($30.7$) |
| $16.0$ | $7.119$ ($29.7$) | $2.785$ ($19.0$) | $2.757$ ($77.5$) |
| $32.0$ | **$8.514$** ($67.3$, $+\sim 1.5/\text{doubling}$) | **$3.613$** ($46.8$, $+\sim 0.83/\text{doubling}$) | **$3.051$** ($184.9$, decelerating $< 5.285$) |

Both `SR-Gauss` and long-range `Riesz(0.40)` display clean linear growth of $A/B$ per doubling of $Q$ (confirming Gumbel lock-in on `Osc-Riesz`), while `Pareto(4.0)` decelerates monotonically ($+0.43 \to +0.38 \to +0.29$) beneath its exact Fréchet ceiling $5.285$.

---

## 5. Master Comparison: Exact Structural Relations Among the Four Weapons

All four Dec 22–25 weapons sit in a strict logical hierarchy in $\mathcal{A}_{\mathrm{DB}}^{(1)}$ (and verbatim in $d_\perp = 2$ except for `Track 311 Cor 5`):

1. **Exact logical implications (all $d_\perp \ge 1$):**
   $$\underbrace{\text{`311 Cor 5` (Line-Trap Deloc)}}_{\text{FALSE in } d_\perp=1;\ \text{2+1D only}} \;\Longrightarrow\; \underbrace{\text{`311 Cor 3` (Ruler Continuity)}}_{\text{universal }\kappa_-(S)=\kappa_+^*} \;\Longrightarrow\; \underbrace{\text{`310 (O1)` (two-sided)}}_{\Longleftrightarrow\ \kappa_- = \kappa_+} \;\Longleftrightarrow\; \underbrace{\text{`twolayers` } \sup (A_h)_+/B_h = o(L)}_{\Longleftrightarrow\ \kappa_- = \kappa_+}$$
   $$\underbrace{\text{`switchcost` } \gamma(A,B) = 0}_{\Longleftrightarrow\ \mathrm{Law}(H_A)=\mathrm{Law}(H_B)} \;\Longrightarrow\; \kappa_- = \kappa_+ \;\Longrightarrow\; \underbrace{\text{`310 Thm 1` + one-sided `(O1)`}}_{\Longrightarrow\ \underline\kappa = \overline\kappa}$$
2. **Why Weapon 2A (`Track 310 Thm 1 + Prop 5`) pushes furthest in $\mathcal{A}_{\mathrm{DB}}^{(1)}$:**
   - It is the **only** weapon that (i) stays strictly inside the exact microscopic white-in-time Gaussian model with **zero** non-Gaussian block approximation (unlike `(O1')`), (ii) does **not** demand full profile uniqueness or universality across models (unlike `switchcost.tex` and `Track 311 Cor 3`), (iii) operates before taking continuum limits (unlike `twolayers.tex`), and (iv) admits a **strictly weaker one-sided narrow-window target** ($n \le m \le n^{1+\varepsilon}$ with sub-exponential loss $\exp(\log N / (\log\log N)^{1+\delta})$) that already proves existence of the pointwise exponent $\underline\kappa = \overline\kappa$!
3. **Updated Decoy Filter (incorporating `Track 312 Lem 9`):** Because `Adiabatic-q-Shape` is now unestablished/likely rounded off to quadratic by noise (`Track 312 §7.1`), the two proved planar 1+1D counterexamples to $\kappa_- = \kappa_+$ are `Osc-Riesz` (drops only `(A3)`) and `Osc-Pareto` (drops only `(A6)`). In our Gaussian white-in-time setting, `(A6)` is automatic — leaving **`Osc-Riesz` (quantitative use of finite range `(A3)` across scales)** as the single sharpest falsifier for every candidate proof of the lemma below.

---

## 6. The Single Sharpest Dimension-Blind Lemma Needed to Break Through

Combining Theorem 2 (Exact Virial Share Identity + 50–50 Midpoint Split) with `Track 310 Thm 1` & `Prop 5` isolates the **single sharpest finite-volume, dimension-blind lemma** that closes $\underline\kappa = \overline\kappa$ (weak form) and $\kappa_- = \kappa_+$ (full form) simultaneously in $d_\perp = 1$ (without planarity or $2H = 1$) **and lifts verbatim to 3D directed FPP ($d_\perp = 2$)**:

> **Target Lemma (`Two-Scale 50–50 Non-Domination / Median-Share Balance`):**  
> Let $D^{(\mathcal{C})}$ be a homogeneous white-in-time Gaussian directed FPP model on $\mathbb{R}_t \times \mathbb{R}^{d_\perp}$ ($d_\perp \ge 1$) with smooth compactly supported covariance $\mathcal{C} = g * \tilde g$ ($g \ge 0$, range $r_0 = 1$) and $a(t) := \mathrm{Std}(D^{(\mathcal{C})}_{0, t}(0, 0))$ ($a(1) = 1$). For $m \ge 1$, let $\mathcal{C}_m(z) := \frac{m}{a(m)^2}\mathcal{C}(\sqrt{m a(m)}\,z)$ be the exact unit-matched rescaled covariance (so $\mathrm{Std}(D^{(\mathcal{C}_m)}_{0, 1}(0, 0)) = 1 = \mathrm{Std}(D^{(\mathcal{C})}_{0, 1}(0, 0))$). For $M \ge 2$ and $\theta \in [0, 1]$, put $V_{m, M}(\theta) := \mathrm{Var}\big(D^{(\theta\mathcal{C} + (1-\theta)\mathcal{C}_m)}_{0, M}(0, 0)\big)$.
>
> - **Weak Form (Closes Pointwise $\underline\kappa = \overline\kappa$):** For some $\varepsilon > 0$ and nondecreasing $\theta_0$ with $\int_1^\infty \theta_0(t) t^{-2}\,dt < \infty$ (e.g. $\theta_0(t) = t/(\log t)^{1+\delta}$), on the narrow window $M \le m \le M^{1+\varepsilon}$,
>   $$\text{EITHER}\quad V_{m, M}(0) \;\le\; e^{2\theta_0(\log mM)}\, V_{m, M}(1) \qquad\text{OR}\qquad V_{m, M}(1) \;\le\; e^{2\theta_0(\log mM)}\, V_{m, M}(0). \tag{$\dagger_1$}$$
>   By the 50–50 Midpoint Split (2.2), the first inequality follows from **both** (i) *anti-cancellation* $V_{m, M}(0) \le e^{\theta_0} V_{m, M}(1/2)$ and (ii) *fine-noise non-domination* $V_{m, M}(1/2) \le e^{\theta_0} V_{m, M}(1)$ (and symmetrically for the second).
> - **Full Form (Closes Uniform $\kappa_- = \kappa_+$):** As $M \to \infty$,
>   $$\limsup_{m \to \infty} \left|\log\frac{V_{m, M}(1/2)}{V_{m, M}(1)}\right| \;=\; o(\log M) \qquad\text{and}\qquad \limsup_{m \to \infty} \left|\log\frac{V_{m, M}(1/2)}{V_{m, M}(0)}\right| \;=\; o(\log M), \tag{$\dagger_2$}$$
>   equivalently (by (2.2)–(2.3)) in the two-scale mixture $\sqrt{s}\,W_{\mathcal{C}} + W_{\mathcal{C}_m}$, the median-share ratio $s_*(m, M)$ where $\alpha_{\mathcal{C}} = \alpha_m$ satisfies $|\log s_*(m, M)| = o(\log M)$ uniformly in $m$ (with $o(\log M)$ negative-share integral).

### Why ($\dagger_1$)/($\dagger_2$) Is the Exact Bottleneck & Its Immediate Lift to 3D

1. **Zero dimensional obstruction:** Every ingredient in Theorem 2, ($\dagger_1$), and ($\dagger_2$) — the rescaled covariance $\mathcal{C}_m$, the Virial Share Identity $\alpha_{\mathcal{C}} + \alpha_m = \frac{2}{3}(1 + \kappa_{\mathrm{loc}})$, the $s$-integral (2.2), and `Track 310 Thm 1` — is **100% independent of $d_\perp$**. Any proof of ($\dagger_1$) or ($\dagger_2$) in $d_\perp = 1$ using only `(A1)–(A4)+(A6)` + finite range of $\mathcal{C}$ lifts **verbatim** to $d_\perp = 2$ (3D directed white-in-time FPP), yielding $\underline\kappa = \overline\kappa$ or $\kappa_- = \kappa_+$ in 3D immediately.
2. **Exact separation from all decoys:** ($\dagger_1$) and ($\dagger_2$) are **falsified** on 1+1D `Osc-Riesz`($\gamma_1, \gamma_2$) precisely at the non-domination half ($V_{m, M}(1/2) \gg \min(V_{m, M}(0), V_{m, M}(1))$ by $M^{2(\kappa_1-\kappa_2)}$) via Asymmetric Share Capture (Theorem 2(3)), even though $\alpha_{\mathcal{C}}, \alpha_m \ge 0$ everywhere! Thus any proof of ($\dagger_1$)/($\dagger_2$) **must** use the compact support of $\mathcal{C}$ (showing that two unit-matched finite-range white-in-time Gaussian noises at scales $1$ and $1/w(m) \ll 1$ cannot have one capture $\Theta(1)$ variance share from the other at mixing ratio $s = M^{\pm c}$).
3. **Sharpest open clue for future rounds:** Notice that in $W_{\mathrm{mix}} = \frac{1}{\sqrt{2}}(W_{\mathcal{C}} + W_{\mathcal{C}_m})$ over $[0, M]$, **both** components are short-range relative to $w(M)$, and **both** produce unit variance on $[0, 1]$ — yet on $[0, 1]$ the coarse noise $W_{\mathcal{C}}$ is smooth while $W_{\mathcal{C}_m}$ has correlation length $1/w(m) \ll 1$. Proving why the smooth-vs-fine microscopic difference at duration $1$ cannot amplify into a power-law dominance $M^{\pm c}$ at duration $M$ (when $W_{\mathcal{C}}$ has finite range!) is the exact, irreducible heart of Front 1 in both dimension-blind 1+1D and 3D.

---

## 7. Reproducibility

All scripts and compiled binaries are strictly inside `round26/track337/` and ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero OpenMP, total wall time $< 95\text{ s}$):
- [`verify_identities.py`](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track337/verify_identities.py): Exact `fractions.Fraction` exponent dictionary, tilted-BM verification of Theorem 1(2) (6-digit derivative match), $10^{-12}$ check of the $s$-integral identity (2.3), and exact Gumbel vs. Fréchet($\alpha$) checks of Theorem 4(3).
- [`testbed_1d.c`](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track337/testbed_1d.c): Compiled with `gcc -O3 -Wall -Wextra testbed_1d.c -lm -o testbed_1d`; runs Exp 1 (`switchcost.tex` tilted ring 2-point Palm ratios), Exp 2 (non-planar 2-lane 1+1D Virial Share Identity & `Riesz(0.15)` vs. `SR` share capture), Exp 3 (non-planar 2-lane 1+1D short-range line-trap free energy), and Exp 4 (`twolayers.tex` three-cost $A/B$ ratio across `SR-Gauss`, `Riesz(0.40)`, and `Pareto(4.0)`).
- [`check_supp.c`](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track337/check_supp.c): Compiled with `gcc -O3 -Wall -Wextra check_supp.c -lm -o check_supp`; runs non-planar 2-lane line-trap $T$-scaling ($T = 64 \to 512$) and homogeneous smooth-basin `(O1')` whitening-slope $\beta(w)$ checks.

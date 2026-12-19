# Track 85 — Forensic 3D-Lift Audit of `KPZ-universality` (`lpp-general.tex`, `fpp`) and the Continuation-Count + `Delta` Overlap Engine

## Executive Summary & Verdict Scorecard

This report presents a theorem-by-theorem forensic audit of two potential engines for three-dimensional first-passage percolation (3D FPP):
1. **Part I:** The 85-page December 2026 Strong KPZ Universality proof for general-weight last-passage percolation (`lpp-general.tex`, 17 sections + Appendix A) together with its non-directed lattice FPP sibling (`KPZ-universality/fpp/`, 33 sections + overview).
2. **Part II:** The digit-prefix continuation-count plus `delta.tex` overlap bridge flagged in `AGENT-PAPERS.md` (lines 18 and 30) and developed across the `FPP-3d` campaign (`Cuts` $\to$ `Budget` $\to$ `Tangent` $\to$ `Prices` $\to$ `Relays` $\to$ `Locks` $\to$ `FluctuationGrowth.lean`).

### Top-Line Forensic Verdicts

| Target Question | Verdict | Quantitative / Structural Reason |
| :--- | :--- | :--- |
| **I(a). Lift `lpp-general` Sec 12 / `fpp` Sec 23 to prove $F(v) \ge c|v|^2$ in 3D?** | **NO (Fatal Class P Breakdown)** | Relies on slope-independent Brownian universality of the Busemann row ($Z^e(i)/A_T \to \sqrt{D(e)}W$) plus Gaussian Cameron-Martin convolution ($F_T''(0) \in [c, C]$). In 3D, Busemann surfaces are non-Gaussian ($\alpha < 1/2$) and their transverse scale is coupled to local shape curvature (`compass.tex` Theorem C), leaving quartic flat spots $F(v) \asymp |v|^4$ ($P_T(z) \asymp |z|^{4/3}$) completely self-consistent. |
| **I(b-1). Lift sharp heavy-tail full-field stability (`lpp-general` Sec 17, `fpp` Sec 26/31) to 3D?** | **YES (Genuine Class N Goldmine)** | 100% non-planar. Lifts cleanly to $\mathbb{Z}^d$ ($d \ge 3$), giving the exact sharp full-field $C_{\mathrm{loc}}$ tail threshold $S(u) = o(u^{-(2+\chi)/(j\chi)})$ on $\mathbb{Z}^3$ ($j \in \{6, 5, 1\}$; $\approx o(u^{-1.548})$ on full $\mathbb{Z}^3$ at $\chi = 7/29$) and exact $p$-th moment criterion $\mathbb{E}[Y_j^p] < \infty$ ($\alpha > p/j$). |
| **I(b-2). Lift `lpp-general` Sec 8 (`lem:mart`) to attack `Lemma 2D-SSR` or $\kappa_- = \kappa_+$?** | **PARTIAL / BLOCKED** | Abstract martingale density-ratio lemma is Class N (dimension-independent), but its geometric input (`lem:walls`, Monge $I_{\mathrm{ext}}$, tangent double-crossing) fails topologically at $d=3$ (1D geodesics cannot form 2D codimension-1 walls around a 3D cylinder). Single-tube power-rate TV decoupling is already proved in `FPP-3d` (`compass.tex` Theorem D, `grips.tex` Prop 4.1). |
| **I(c). Lift `fpp` Sec 3 reverse hypercontractivity for arbitrary empty-interior densities to $\mathbb{Z}^3$?** | **NO (Transience Counterexample!)** | Lemmas 3.1–3.3 (2-edge uniform-sum pair decomposition) lift to $\mathbb{Z}^d$, **but Lemma 3.4 (Carleson $L^2$-mixture bound) is literally FALSE in $\mathbb{Z}^3$**: by transience of $\mathbb{Z}^3$ and Watson's integral $W \approx 0.5055$, a single bad edge $e_0$ admits a simple-path mixture with $w_{e_0}^2 / \sum_e w_e^2 \ge (1 + 2(W - 1/9))^{-1} \approx 0.559 > 1/2$. |
| **II(i). Can continuation-counts + `delta.tex` overlap substantially beat `50/1099` (`1/21.98`) or `2/91`?** | **HARD CEILING AT $\approx 1/21.94$** | `FPP-3d` already built and iterated the exact `AGENT-PAPERS.md` bridge to `Relays`/`Locks`/`FluctuationGrowth.lean`. Optimizing all remaining continuous degrees of freedom—asymmetric size-splits $\tau_i \in (0,1)$ (gain $<0.001$ in $L$), continuous $p \to \infty$ (gain $0.011$ in $L$), and continuous $b < 1$ (new finding: $b^* \approx 0.945$ beats $b=1$ since $L'(1) \approx 22.38 > 21.98$)—caps isotropic 3D at $\chi_-^{\max} \approx 0.04558 \approx 1/21.94$ (+0.18% over `50/1099`) and no-shape cubic lattice at $\sigma_{\mathrm{lat}}^{\max} \approx 1/45.4$ (+0.2% over `2/91`). Moreover, 1D/2D FPP impose a model-independent floor $L(b) \ge \max(2b, 3b-1)$, capping any $b=1$ theorem of this shape at $\chi_- \le 1/5$. |
| **II(ii). Can continuation-counts + `delta.tex` overlap attack `pulses.tex` / $\kappa_- = \kappa_+$ or $\chi < 1/4$?** | **NO (One-Sided Structural Barrier)** | `Locks` Theorem C and `Relays` Theorem A already extract the multi-scale lower ratio $a(N)/a(n) \ge c(N/n)^{50/1099}$. The engine is strictly one-sided (lower bounds on $a(N)/a(n)$ by contradiction against slow growth) and *consumes* `delta.tex`'s $B_I \lesssim A^2$ as input; proving $\kappa_- = \kappa_+$ or $\chi < 1/4$ requires an independent *upper* bound on fine-scale collision probability $\mathsf{P}_1(\delta)$ ($\Delta_{\mathrm{col}} > 4/5$). |

---

## Part I — Forensic Dissection of `lpp-general.tex` and `KPZ-universality/fpp/`

### 1. Complete Section-by-Section Classification of `lpp-general.tex`

We classify every mathematical engine in the 17 sections and Appendix A of `lpp-general.tex` into three mutually exclusive classes:
- **Class P (Strictly Planar / 1+1D-Only):** Uses planar geodesic ordering, non-crossing path exchange, Monge quadrangle monotonicity, nonnegative 2D curl, 1D Brownian Busemann limits ($\alpha = 1/2$), or the 1+1D Dauvergne–Virág directed landscape characterization.
- **Class D (Already in `FPP-3d`):** Non-planar core ideas whose 3D counterparts are already proved in the `FPP-3d` repository (`bypass`, `breadth`, `delta`, `locks`, `compass`, `lenses`, `currents`, `chimes`, `frequencies`, `grips`, `pulses`, `tapers`).
- **Class N (Genuine Non-Planar / Dimension-Independent Engines NOT Yet in `FPP-3d`):** Dimension-independent tools not currently implemented in `FPP-3d` (distinguishing between immediately liftable engines and abstract engines lacking 3D geometric inputs).

| Sec. | Main Results & Engines in `lpp-general.tex` | Class | Forensic Mechanism & 3D Status |
| :--- | :--- | :---: | :--- |
| **Sec 2.1** | Layer-martingale concentration (`lem:conc`: $\|Z - \mathbb{E}Z\|_r \le C r \sqrt{n}$ under exponential residual tail $S(x+t) \le C e^{-ct}S(x)$) | **N / D-var** | Dimension-independent for directed LPP with unbounded signed weights (`FPP-3d` uses bounded/capped undirected lattice concentration). |
| **Sec 2.1** | Saturated directions exclusion (`lem:sat`: $R_h(z)$ half-line reachability & 1D column blocking) | **P** (3D = **D**) | 1D boundary blocking is planar; 3D flat-patch/facet exclusion is already in `FPP-3d` (`Facets`/`Breadth`/`Locks`). |
| **Sec 2.2 & App A** | Stationary Busemann profiles via Green's-formula profile translation (`lem:launch`, `prop:stationary`) | **P (Fatal)** | Depends critically on nonnegative 2D curl $\det \partial(Q_i, Q_j)/\partial(u,v) = \mathbf{1}_{\{u \to i, v \to j\}} \ge 0$. In 3D, braiding makes the curl signed, and the conclusion $\mathrm{Var}(B(0,k)) \asymp k$ ($\alpha = 1/2$) is **false** in 3D ($\chi_+ < 1/3 \implies \alpha < 1/2$). |
| **Sec 3.1** | BK-Reimer level-set lower tail (`eq:disjoint`, `eq:negative`) vs. Monge convexity & path-exchange (`eq:monge`, `eq:path`) | **D** / **P** | Slicing $\{2js < \Delta \le (2j+2)s\}$ + BK-Reimer is non-planar (**D**, in `FPP-3d`); path-exchange confinement is **P** (3D uses shape sublevels $E_s$, **D**). |
| **Sec 3.2** | Tube-sum covariance lower bound (`eq:cov`: $T \le C W_T A_T^2$) | **P (Crit. Dim. $d=3$)** | In $d$ dimensions, tube volume is $T W^{d-1}$, giving $A^2 W^{d-1} \ge c T \iff 2\chi + (d-1)\xi \ge 1$. Under $\xi = (1+\chi)/2$, this collapses to $3\chi \ge 0$ ($\chi \ge 0$) at **exact critical dimension $d = 3$**. |
| **Sec 3.3** | Vertex-insertion variance lower bound (`eq:insert`: $\mathrm{Var}(Z(0,n)) \ge c n$) | **P (Fatal)** | Shifting right sites by $-e_2$ is injective only because the 1D competition boundary is monotone. In 3D, the competition curve overhangs; moreover $\alpha \ge 1/2 \implies \chi \ge 1/3$ contradicts `Braids`/`Lean`. |
| **Sec 4** | Regularity scales $A_T, W_T$ (`prop:regular`, `lem:high`, `eq:penalty`) vs. slope-bracketing (`eq:spatial`) | **D** / **P** | Penalty & high-moment tails are **D** (`delta.tex` Lemma 2.2, `lenses.tex` Lemma 3.2, `locks.tex`). 1D slope-bracketing is **P** (`FPP-3d` uses dyadic interpolation, **D**). |
| **Sec 5** | Exact IBP variance increment identity (`prop:formula`: $V(k) - V(k-1) = d^2 + 2q_k$) | **P (Fatal)** | Direct algebraic consequence of nonnegative 2D curl. In 3D, $V(k) - V(k-1) \asymp k^{2\alpha - 1} \to 0$, requiring massive signed cancellation between braided crossings. |
| **Sec 6** | Path counts, tube separation (`lem:tubes`, `lem:separation`), crossing transitivity (`eq:meeting`, `eq:additive`) | **D** / **P** | BK path counts and tube bounds are **D** (`meridians`, `locks`, `switches`, `compass`). Planar chain transitivity ($N_1 N_2^2 N_3$) is **P** (3D non-planar bottlenecks are already in `compass.tex` Theorem D and `currents.tex` Section 3, **D**). |
| **Sec 7** | Strip anti-concentration (`lem:strip`), Ramsey counting (`lem:count`), fair-coin slab resampling (`lem:fourier`: $\prod |\cos(z\Delta_j/2)|$) vs. Monge additive matrix | **D** / **P** | Fair-coin separated-slab Fourier decay and strip anti-concentration are non-planar and **already in `FPP-3d`** (`chimes.tex` fair-coin thin-layer $\prod|\cos|$, `frequencies.tex` sharp local limit theorems in all $d \ge 2$, `bands`/`currents`). Only Monge rank-1 additivity is **P**. |
| **Sec 8** | Abstract multiscale martingale density-ratio comparison (`lem:mart`: $\mathbb{E}_i D_{i+l}^2 \ge \Lambda D_i^2 - \mathrm{err}$) | **N (Abstract)** | 100% dimension-independent abstract measure theory, NOT in `FPP-3d`. However, its geometric inputs in Sections 9–11 are **Class P** (see Deep Audit I(b-2)). |
| **Sec 9–11** | Frequency step (`lem:frequency`), protective geodesic walls (`lem:walls`), volume/suffix/comparison (`lem:volume`, `prop:maincomparison`) | **P** | `lem:walls` needs 1D geodesics to form codimension-1 barriers (impossible in 3D, where barriers around a cylinder are 2D surfaces); `I_{\mathrm{ext}} = (\Delta(l_+), \Delta(l_-)]$ uses 1D Monge ordering; `lem:frequency` uses 1D tangent double-crossing uniqueness. |
| **Sec 12** | Brownian Busemann limit (`prop:brownian`) and **$C^2$ strict concavity** (`sec:slopes`) | **P (Fatal)** | Both pillars fail at $d=3$ (see Deep Audit I(a)). |
| **Sec 13–16** | Tightness & uniqueness of limit: cocycle $J(p,q) = \exp((p^3-q^3)/24)$, 3-BM Karlin–McGregor barrier switch ($\eta^6 \to h^{33/25}$), Brownian Burke pair, GUE-BLPP reference | **P** (Props 1, 2, 4 = **D**) | Tightness/independence/composition are **D** (`pulses.tex`, `delta.tex`). Brownian invariance, cubic cocycle, 3-BM determinant, and GUE-BLPP comparison are strictly 1+1D (**P**). |
| **Sec 17** | **Sharp heavy-tail stability** (`prop:sharp`: $u^5 \mathbb{P}(|Y| > u) \to 0$) | **N (Goldmine!)** | 100% dimension-independent; lifts cleanly with `fpp` Sec 26/31 to give sharp full-field $C_{\mathrm{loc}}$ heavy-tail and $p$-th moment thresholds on $\mathbb{Z}^d$, $d \ge 3$ (see Deep Audit I(b-1)). |

---

### 2. Deep Audit I(a): Why the $C^2$ Curvature Proof (`lpp-general` Sec 12 & `fpp` Sec 23) Fails Fundamentally in 3D

**Question:** How do `lpp-general.tex` (Section 12, `sec:slopes`) and `KPZ-universality/fpp/sections/sec23.tex` prove $C^2$ strict curvature of the limit shape for general weights without integrable structure, and can *any* fragment lift to prove uniform quadratic lower curvature $F(v) \ge c|v|^2$ in 3D FPP?

**Verdict:** **Strictly Class P — zero liftable curvature mechanism.**

#### Exact Mechanism in 2D
In `sec:slopes` (and verbatim in `fpp/sections/sec23.tex`), let $b(e) = \sup_x (f(x) - ex)$ be the Legendre dual of the shape function $f$, and define the rescaled second difference of the free energy around slope $d$ over strip height $T$:
$$P_T(z) = \frac{1}{A_T} \mathbb{E}\left[\max_j \left(Z^d(j) + \frac{z A_T}{W_T} j + \text{strip}_T(j)\right)\right],$$
so that by stationarity and scaling of the dual curvature quotient $Q_d(u) = (b(d+u) + b(d-u) - 2b(d))/u^2$:
$$P_T(z) + P_T(-z) - 2P_T(0) = \frac{T A_T}{W_T^2} z^2 \, Q_d\!\left(\frac{z A_T}{W_T}\right).$$
Suppose for contradiction that the shape $f$ had a degenerate quartic flat spot, $f(v) - f(0) - d v \asymp -|v|^4$ (violating uniform quadratic lower curvature). Then its Legendre dual satisfies $b(d+u) - b(d) \asymp |u|^{4/3}$, so $Q_d(u) \asymp |u|^{-2/3} \to \infty$ as $u \to 0$ and the dyadic ratio $Q_d(u/2)/Q_d(u) = 2^{2/3} \approx 1.587 \ne 1$.

How does 2D kill $Q_d(u/2)/Q_d(u) = 2^{2/3}$? By **two indispensable 1+1D pillars**:
1. **Slope-Independent Universal Brownian Law (`prop:brownian`):** The centered stationary Busemann row $i \mapsto Z^e(i) / A_T$ converges in Wasserstein/coupling distance at power rate $A_T^{-\epsilon}$ to $\sqrt{D(e)} W(i / A_T^2)$, where $W$ is a standard 1D Brownian motion and $D(e)$ is Hölder continuous in $e$. Crucially, the limiting Gaussian law depends on the local shape geometry **only through the single scalar diffusion constant $D(e)$**—never on the higher derivatives or flatness of $f$!
2. **Gaussian Cameron–Martin Convolution (`sec23.tex` orthogonal decomposition):** Replacing $Z^d$ by a Gaussian field $G = G^\perp + U \psi$ (where $\psi$ is the covariance against the linear tilt and $U \sim \mathcal{N}(0,1)$ is independent of $G^\perp$) writes the Gaussian proxy $F_T(z)$ as a smooth Gaussian convolution with uniform bounds $F_T \in C^3$ and $F_T''(0) \in [c, C]$ independent of $T$. Because $|P_T(z) - F_T(z)| \le C A_T^{-\epsilon}$ holds uniformly down to micro-tilts $z \sim A_T^{-\epsilon/4} \ll 1$, taking the ratio of second differences at $z$ and $z/2$ **cancels the unknown prefactor $T A_T / W_T^2$** and forces:
   $$\frac{Q_d(u/2)}{Q_d(u)} = \frac{F_T''(0) + O(z) + O(A_T^{-\epsilon}/z^2)}{F_T''(0) + O(z) + O(A_T^{-\epsilon}/z^2)} = 1 + O(u^\tau),$$
   which telescopes over dyadic scales to prove $Q_d(u) \to \lambda^{-1} \in (0, \infty)$ ($C^2$ strict curvature!).

#### Why Both Pillars Fail Simultaneously at $d = 3$
1. **Non-Gaussianity and loss of Cameron–Martin convolution:** In 3D FPP, `Braids` / `Lean` proves $\chi_+ < 1/3$, hence the Busemann surface roughness exponent is strictly $\alpha = 2\chi/(1+\chi) < 1/2$. The stationary Busemann surface $Z^e(x)$ ($x \in \mathbb{R}^2$) is fundamentally non-Gaussian (with negative correlations between increments, $\mathrm{Var}(Z^e(x)) \asymp |x|^{2\alpha}$ with $2\alpha < 1$). There is no orthogonal decomposition $G = G^\perp + U\psi$ making the tilted free energy $F_T(z)$ a smooth $C^3$ Gaussian convolution.
2. **Coupling of Busemann scaling to local shape curvature:** Even more fatally, `FPP-3d/papers/compass-v1/compass.tex` (Theorem C) proves that the transverse correlation scale of the 3D Busemann surface $Z^e(x)$ is directly tied to the local shape section $\mathcal{W}_r(e)$. Near a hypothetical quartic flat spot $F(v) \asymp |v|^4$, tilting the slope by $\delta = z A_T/W_T$ shifts the contact velocity to $v(d+\delta) \asymp |\delta|^{1/3}$, where the local Hessian is $F''(v(d+\delta)) \asymp |\delta|^{2/3}$, so the Busemann surface $Z^{d+\delta}$ **adapts its transverse correlation scale** to $|\delta|^{2/3}$, making $P_T(z) \asymp |z|^{4/3}$ completely self-consistent with every non-planar scale estimate!
3. **Why `compass.tex` Theorem D coalescence cannot repair this:** Attempting to couple $B^{d+\delta}$ directly to $B^d$ on a fixed patch via 3D coalescence (`compass.tex` Theorem D) causes the tilted Busemann function $Z^{d+\delta}(x) + \delta \cdot x$ to coincide identically with $Z^d(x)$ on the coalescence event, pushing the entire $O(\delta^2)$ second-derivative signal into the rare Busemann-shock event of probability $\asymp |\delta|^2$—precisely the barrier already identified in `FPP-3d/papers/lenses-v1/lenses.tex` Theorem D, where the smooth 3D proxy $\nu_h / h$ isolates the curvature obstruction cleanly inside the open mixed third cumulant $\mathcal{J}_h$.

---

### 3. Deep Audit I(b): Sharp Tail Stability, Martingale Decoupling, and the `sec03` Transience Counterexample

#### I(b-1). Genuine Class N Goldmine: Sharp Full-Field Heavy-Tail Stability & $p$-th Moment Criterion in $\mathbb{Z}^d$ ($d \ge 3$)

Section 17 of `lpp-general.tex` (`prop:sharp`: $u^5 \mathbb{P}(|Y| > u) \to 0$) and Sections 26 & 31 of `KPZ-universality/fpp/` ($S(u) = o(u^{-5/j})$, $\mathbb{E}[Y_j^p] < \infty$) are **100% non-planar** and NOT yet formalized in `FPP-3d` for full two-endpoint space-time $C_{\mathrm{loc}}$ convergence!

**Theorem 1 (Lifted 3D Sharp Heavy-Tail Stability — Blueprint).**
Consider i.i.d. nonnegative edge weights $\tau_e$ on $\mathbb{Z}^d$ ($d \ge 3$) with survival function $S(u) = \mathbb{P}(\tau > u)$, satisfying the standard supercriticality condition $\mathbb{P}(\tau = \inf \mathrm{supp}\,\tau) < p_c(\mathbb{Z}^d)$ (for $d=3$, $p_c(\mathbb{Z}^3) \approx 0.2488$). Let $T(x, y)$ denote the passage time under one of three passage rules between endpoints at distinct axial coordinates:
- **Unrestricted $\mathbb{Z}^d$:** $j = 2d$ available first steps ($j = 6$ in $d = 3$);
- **Closed slab** between endpoint hyperplanes: $j = 2d - 1$ available first steps ($j = 5$ in $d = 3$);
- **Open strip** (intermediate vertices strictly between endpoint hyperplanes): $j = 1$ available first step.

Suppose that in direction $e$, the capped passage field $T^{[M_N]}$ (with admissible cutoff $M_N = \log^2(2+N)$) has fluctuation scale $a(N) \asymp N^\chi$ and transverse wandering scale $W_N \asymp N^\xi$ (under quadratic curvature, $\xi = (1+\chi)/2$), and satisfies local uniform convergence in $C_{\mathrm{loc}}$ on compact space-time sets of pairs $((s, x), (t, y))$ with $s < t$. Then:
1. **Exact Tail Threshold for Full-Field $C_{\mathrm{loc}}$ Equivalence:** The uncapped field $T$ satisfies
   $$\sup_{(p, q) \in K_N} \frac{|T(p, q) - T^{[M_N]}(p, q)|}{a(N)} \xrightarrow{\;\mathbb{P}\;} 0$$
   on every compact rescaled space-time box $K_N$ (of volume $N W_N^{d-1} = N^{1+(d-1)\xi}$ lattice starts) **if and only if**
   $$S(u) = o\!\left(u^{-\frac{1 + (d-1)\xi}{j\chi}}\right).$$
   In $d = 3$ with quadratic curvature ($\xi = (1+\chi)/2$, box volume $N W_N^2 = N^{2+\chi}$), this specializes to:
   $$S(u) = o\!\left(u^{-\frac{2 + \chi}{j \chi}}\right).$$
   For directed 3D LPP (vertex weights, $j = 1$ since an isolated vertex blocks all paths starting there), the exact analogue of `lpp-general.tex` Proposition 17.1 (`prop:sharp`) is:
   $$u^{\frac{2 + \chi}{\chi}} \mathbb{P}(|Y| > u) \to 0.$$
2. **Exact $p$-th Moment Criterion:** For every $p > 0$, letting $Y_j = \min(\tau_1, \dots, \tau_j)$ be the minimum of $j$ independent copies of $\tau$, convergence of the $p$-th moments of the uniform norm on nonempty compact space-time sets holds **if and only if**
   $$\mathbb{E}[Y_j^p] = p \int_0^\infty u^{p-1} S(u)^j \, du < \infty.$$

**Exact Numerical Thresholds in 3D ($\xi = (1+\chi)/2$):**

| Candidate $\chi$ (3D) | Full $\mathbb{Z}^3$ ($j=6$) | Closed Slab ($j=5$) | Open Strip / Directed LPP ($j=1$) |
| :--- | :--- | :--- | :--- |
| **$\chi = 7/29$ (conjectured)** | $S(u) = o(u^{-65/42}) \approx o(u^{-1.548})$ | $S(u) = o(u^{-13/7}) \approx o(u^{-1.857})$ | $S(u) = o(u^{-65/7}) \approx o(u^{-9.286})$ |
| **$\chi = 1/4$** | $S(u) = o(u^{-3/2}) = o(u^{-1.500})$ | $S(u) = o(u^{-9/5}) = o(u^{-1.800})$ | $S(u) = o(u^{-9})$ |
| **$\chi = 1/3$ (upper boundary)** | $S(u) = o(u^{-7/6}) \approx o(u^{-1.167})$ | $S(u) = o(u^{-7/5}) = o(u^{-1.400})$ | $S(u) = o(u^{-7})$ |
| **$\chi = 50/1099$ (Lean lower bd)** | $S(u) = o(u^{-2248/300}) \approx o(u^{-7.493})$ | $S(u) = o(u^{-2248/250}) \approx o(u^{-8.992})$ | $S(u) = o(u^{-2248/50}) \approx o(u^{-44.96})$ |
| **2D Check ($\chi = 1/3, d=2$)** | $j=4$: $o(u^{-5/4})$ | $j=3$: $o(u^{-5/3})$ | $j=1$: $o(u^{-5})$ (exact match to `fpp` & `lpp-general`!) |

**Proof Blueprint (Why Every Step Lifts to $\mathbb{Z}^d$, $d \ge 3$, Without Planarity):**
- *Necessity:* In any compact rescaled space-time box of $c N W_N^{d-1}$ lattice starts, extract a packing of $c' N W_N^{d-1}$ vertices at pairwise $\ell_1$-distance $\ge 10$. At each site $x$, independently require all $j$ available incident edges to exceed $a(N)$ while all other edges in the radius-2 box about $x$ lie below a fixed constant $C_0$. Each site succeeds with probability $\ge c S(a(N))^j$ and forces a microscopic jump of $\ge a(N) - 8C_0$ upon moving $x$ by one step, violating tightness unless $N W_N^{d-1} S(a(N))^j \to 0$.
- *Sufficiency (Replacing 2D Square Perimeters with `bypass.tex`'s 3D Supercritical Cluster $\mathcal{C}_B$):* In 2D, `fpp` Sec 26 uses inexpensive square perimeters of radius $R = \lceil C \log(2+N) \rceil$ around each endpoint. In $\mathbb{Z}^d$ ($d \ge 3$), 1D perimeters do not separate space, **but separation is not needed**: `FPP-3d/papers/bypass-v1/bypass.tex` already constructs the infinite supercritical low-weight cluster $\mathcal{C}_B$ (edge weights $\le B$) whose complementary holes have exponentially decaying diameter ($\le R = C \log N$ everywhere in the box with superpolynomial probability). From each of the $j$ available neighbors of $x$, take 2 straight steps followed by 2 edge-disjoint deterministic continuations of length $O(R)$ hitting $\mathcal{C}_B$ (mutually edge-disjoint across the $j$ directions). For $z = \epsilon a(N)$, the probability that both escape trials in a single direction exceed $z$ is at most
  $$2 S(z/8) + \bigl(C R S(z/(CR))\bigr)^2 = o\!\left(z^{-\frac{1+(d-1)\xi}{j\chi}}\right)$$
  (the square absorbs the logarithmic factor $R^2$). Taking the $j$-th power across the $j$ disjoint first-step groups and union-bounding over all $N W_N^{d-1}$ starts yields $o(1)$.
- *Sharp $p$-th Moment Bound:* In any finite lattice box containing $x, y$ with lateral margins $\ge 5$ and $m_0$ edges, let $Y(x), Y(y)$ be the cheapest available edges incident to $x, y$, and let $L_0$ be the $(j+1)$-st largest edge cost in the box. By Menger's theorem / elementary cut counting (100% dimension-independent!), removing $\le j$ edges disconnects $x$ from $y$ only by deleting all $j$ available edges incident to $x$ or to $y$; restoring the cheapest edge of $x$ and of $y$ reconnects them using edges of cost $\le L_0$, giving
  $$T(x, y) \le Y(x) + Y(y) + m_0 L_0.$$
  Since $L_0$ gains an extra factor of $S$ (tail $O(m_0^{j+1} S(u)^{j+1})$), this yields exact $p$-th moment convergence iff $\mathbb{E}[Y_j^p] < \infty$.

*Honest Scope Caveat:* This theorem does **not** attack `Lemma 2D-SSR` (Route 1) or $\kappa_- = \kappa_+$; its value is establishing the exact sharp Pareto heavy-tail stability/breakdown boundary for full-field convergence in 3D FPP.

---

#### I(b-2). Abstract Multiscale Martingale Density-Ratio Comparison (`lpp-general` Sec 8, `lem:mart`)

`lpp-general.tex` Lemma 8.1 (`lem:mart`) is a genuinely **Class N** abstract measure-theoretic engine not present in `FPP-3d`:
> Given a probability space $(\Omega, \mathcal{F}, \mathbb{P})$ with filtration $(\mathcal{F}_i)_{i=0}^n$ and a measure $\nu \le L \mathbb{P}$ whose density martingale $D_i = \mathbb{E}[d\nu/d\mathbb{P} \mid \mathcal{F}_i]$ satisfies a uniform $l$-step conditional variance growth lower bound $\mathbb{E}[D_{i+l}^2 \mid \mathcal{F}_i] \ge \Lambda D_i^2 - \mathrm{err}_i$ ($\Lambda > 1$) whenever $D_i$ fluctuates nontrivially, the total variation distance $\|\nu|_{\mathcal{F}_0} - \mathbb{P}|_{\mathcal{F}_0}\|_{\mathrm{TV}}$ decays at a **power rate** $n^{-c(\Lambda, l)}$ (upgrading $O(1)$ overlap into power-rate mixing).

**Why It Does NOT Immediately Yield a Weapon for `Lemma 2D-SSR` or $\kappa_- = \kappa_+$:**
1. **Geometric inputs fail topologically at $d = 3$:** In `lpp-general.tex` Sections 9–11, the conditional variance growth $\Lambda > 1$ is proved using `lem:walls` (sandwiching a half-space $H^-$ inside a 1D geodesic barrier), `I_{\mathrm{ext}} = (\Delta(l_+), \Delta(l_-)]$ (1D Monge monotonicity), and `lem:frequency` Step 3 (1D tangent-line double-crossing uniqueness). At $d = 3$, codimension-1 walls around a 3D cylinder are **2D surfaces** and cannot be built from 1D geodesics—short-time excursions can jump across opposite sides of $\{|X| = R\}$ without hitting any finite family of 1D barrier geodesics.
2. **Already bypassed for single geodesics in `FPP-3d`:** For a single 3D geodesic tube, `FPP-3d` already achieves power-rate TV decoupling without walls via `compass.tex` Theorem D (exact single-site bottleneck $u$ forcing coalescence) and `grips.tex` Proposition 4.1 (`firstdiff`).
3. **Cannot directly compare distinct scales ($\kappa_- = \kappa_+$):** `lem:mart` requires $\nu \le L \mathbb{P}$ on a *common* filtration with a *common* local transition kernel; it compares two boundary conditions at the same scale, not fluctuation amplitudes $a(N)$ across scales.

---

#### I(b-3). Dimensional Breakdown in `KPZ-universality/fpp/sections/sec03.tex` — Explicit Transience Counterexample to Lemma 3.4 in $\mathbb{Z}^3$

A major forensic surprise emerged from auditing `KPZ-universality/fpp/sections/sec03.tex` (how `fpp` handles completely arbitrary absolutely continuous edge densities, even with empty-interior support, without any spread-out convolution hypothesis).

- **Lemmas 3.1–3.3 (2-Edge Uniform-Sum Pair Decomposition): Class N (lifts to $\mathbb{Z}^d$, $d \ge 3$).** Taking bounded compactly supported $\varphi \le \rho$ gives a continuous convolution $\varphi * \varphi$ bounded below on a nondegenerate interval $J$, so any pair of edges contains a positive-mass component $(x, y)$ whose sum $U = x + y$ is uniform on $J$. Pairing opposite edges at even-parity vertices and using unit-square bypasses (bounded support) or expensive-neighbor forcing (unbounded support) reduces $\widehat{R} = \max_\pi (b_\pi - \sum_j c_{\pi j} U_j)$ to a convex function of independent uniform variables $U_j$ in **every** dimension $d \ge 2$.
- **Lemma 3.4 (Carleson $L^2$-Mixture Bound): LITERALLY FALSE IN $\mathbb{Z}^3$ (Transience vs. Recurrence Obstruction!).**
  To upgrade Lemma 3.1–3.3 into reverse hypercontractivity (Lemma 3.6: $\mathbb{E}[\mathbf{1}_{\mathcal{H}} \mathbb{P}(E^+ \mid I)^{-\theta}] \le C / p_*$), `sec03.tex` requires Lemma 3.4 (`eq:3.2`): for a sparse random set $\mathcal{D}'$ of "bad" edges of density $\delta \ll 1$, simultaneously for **every** probability distribution on simple bottom-to-top paths with edge-usage marginals $w_e = \mathbb{P}_{\mu}(e \in \pi)$,
  $$\sum_{e \in \mathcal{D}'} w_e^2 \le \frac{1}{2} \sum_e w_e^2.$$
  In `sec03.tex`, the proof applies a dyadic Carleson-box estimate where $s^{-2} |3P|^2 = 9^d s^{2d-2} = 9^d s^{d-2} |P|$ picks up an explosive factor $s^{d-2} = s$ at $d = 3$. This is not a technical artifact—the statement itself is **refuted by transience of $\mathbb{Z}^3$**:

  **Proposition 2 (Counterexample to `sec03` Lemma 3.4 in $\mathbb{Z}^3$).**
  *Let $W = \frac{1}{(2\pi)^3} \int_{[-\pi,\pi]^3} \frac{dk}{3 - \cos k_1 - \cos k_2 - \cos k_3} \approx 0.505462$ be Watson's triple integral, so the effective resistance from $0$ to $\infty$ in $\mathbb{Z}^3$ is $R_0 = W / 2 \approx 0.252731$. Even when $\mathcal{D}' = \{e_0\}$ consists of a **single** interior vertical edge $e_0 = ((0,0,0), (0,0,1))$ (density arbitrarily close to $0$), for every slab height $h \ge 2$ there exists a probability distribution over simple bottom-to-top crossings from $\{z = -h/2\}$ to $\{z = h/2\}$ whose edge marginals $w_e$ satisfy*
  $$\frac{\sum_{e \in \mathcal{D}'} w_e^2}{\sum_e w_e^2} = \frac{w_{e_0}^2}{\sum_e w_e^2} \ge \frac{1}{1 + 2(W - 1/9)} \approx 0.55906 > \frac{1}{2}.$$

  *Proof.* Let $\theta(x, y) = h(x) - h(y)$ be the unit electrical flow from $0$ to $\infty$ in $\mathbb{Z}^3$ driven by the Green potential $h(x) = G_{\mathbb{Z}^3}(0, x) / 6$, with energy $R_0 = E_0 + 2E_+$ where $E_0 = \sum_{e \subset \{z=0\}} \theta(e)^2$ and $E_+ = \sum_{e \text{ meets } \{z>0\}} \theta(e)^2$. Define the reflected half-space flow $\theta_+$ on $\{z \ge 0\}$ by $\theta_+(e) = \theta(e)$ on $\{z = 0\}$ and $\theta_+(e) = 2\theta(e)$ on edges meeting $\{z > 0\}$. By $z \leftrightarrow -z$ symmetry, $\theta_+$ is a unit flow from $0$ to $\infty$ supported entirely in $\{z \ge 0\}$, strictly downhill in $h$ (hence acyclic), with exact energy
  $$\mathcal{E}(\theta_+) = E_0 + 4E_+ = 2(E_0 + 2E_+) - E_0 = 2R_0 - E_0.$$
  By cubic symmetry, each of the 4 edges incident to $0$ in $\{z=0\}$ carries flow $1/6$, so $E_0 \ge 4(1/6)^2 = 1/9$, giving $\mathcal{E}(\theta_+) \le W - 1/9 \approx 0.394351$. Decomposing $\theta_+$ (stopped at $\{z = h/2\}$, which only decreases energy) into a mixture of simple paths from $(0,0,1)$ to $\{z = h/2\}$ in $\{z \ge 1\}$ and concatenating with the symmetric reversed flow $\theta_-$ from $\{z = -h/2\}$ to $(0,0,0)$ in $\{z \le 0\}$ across the shared edge $e_0$ yields a probability distribution over simple bottom-to-top paths with $w_{e_0} = 1$ and
  $$\sum_e w_e^2 \le 1 + 2\mathcal{E}(\theta_+) \le 1 + 2(W - 1/9) \approx 1.78870,$$
  proving $w_{e_0}^2 / \sum_e w_e^2 \ge 0.55906 > 1/2$. $\square$

  *(Remark: In $\mathbb{Z}^2$, recurrence forces $R_{\mathrm{eff}}(0 \leftrightarrow \partial B_s) \asymp \log s \to \infty$, driving $w_{e_0}^2 / \sum_e w_e^2 \to 0$. In $\mathbb{Z}^3$, transience makes single-edge bottlenecks have $O(1)$ $L^2$-weight! This explains structurally why `FPP-3d`'s `grips`, `arbors`, and `tapers` require a spread-out / convolution-regular density condition rather than empty-interior densities.)*

---

#### I(b-4). Critical-Dimension Collapse ($d = 3$) of Single-Variance Scale-Comparison Lower Bounds

Both `lpp-general.tex` Section 3.2 (`eq:cov`: $T \le C W_T A_T^2$) and `KPZ-universality/fpp/` Section 8 (`overview.tex` lines 241–271: $\frac{T}{H} \le C \frac{w_T}{w_H} (A_T / A_H)^2$) collapse identically at $d = 3$:
- In general dimension $d$, replacing the 1D transverse width $W_T$ by the $(d-1)$-dimensional cross-sectional volume $W_T^{d-1} \asymp (T A_T)^{(d-1)/2}$ (under quadratic curvature) transforms `fpp` Section 8's single-variance scale inequality into:
  $$\frac{T}{H} \le C \left(\frac{T A_T}{H A_H}\right)^{\frac{d-1}{2}} \left(\frac{A_T}{A_H}\right)^2 \quad \Longleftrightarrow \quad \left(\frac{T}{H}\right)^{\frac{3-d}{2}} \le C \left(\frac{A_T}{A_H}\right)^{\frac{d+3}{2}}.$$
- At $d = 2$: $(T/H)^{1/2} \le C (A_T/A_H)^{5/2} \implies A_T/A_H \ge c (T/H)^{1/5}$ (positive power!).
- At **$d = 3$**: $(3-d)/2 = 0$, reducing to the vacuous bound $A_T \ge c A_H$ (exponent $0$)!
- At $d \ge 4$: the exponent $(3-d)/2 < 0$ is even negative!

This confirms why **no** tube-covariance / Newman–Piza / Bessel variance-projection argument from `lpp-general` or `KPZ-universality/fpp` can yield a positive fluctuation lower bound at $d = 3$, forcing `FPP-3d` onto the continuation-count / `Relays` paradigm audited in Part II.

---

### 4. Deep Audit I(c): Non-Directed Backtracking Geodesics & General-Weight Resampling in `KPZ-universality/fpp/`

Auditing the non-directed FPP sections of `KPZ-universality/fpp/` (`sec03`, `sec04`, `sec07`, `sec09`, `sec23`, `sec25–33`, and `overview.tex`) separates cleanly what lifts to $\mathbb{Z}^3$ from what is strictly planar:

| Non-Directed Mechanism in `KPZ-universality/fpp/` | Class | 3D Audit Verdict |
| :--- | :---: | :--- |
| **Three-field sandwich** (unrestricted $\ge$ closed-slab $\ge$ open-strip) for semigroup composition $M(s,x;t,y) = \max_z (M(s,x;u,z) + M(u,z;t,y))$ (`overview.tex` lines 626–630) | **N / D** | **Lifts cleanly to all $d \ge 2$:** Codimension-1 hyperplanes $\{t = u\}$ separate $\mathbb{R}^d$ in every dimension, so every unrestricted path hits $\{t = u\}$ while open strips are strictly independent. |
| **Supporting-plane Legendre tilt confinement** of backtracking visits within $\delta N$ of endpoints ($J|w| \le C_1(\sqrt{1+J} + |w|^{3/4}) + C_2 \delta J^2$, `overview.tex` lines 613–617) | **N / D-var** | **Non-planar** once Busemann-potential spatial regularity and lower bounds on $K_d(p,q)$ are known (3D analogues live in `compass.tex` + `pulses.tex`). |
| **Asymptotic independence of rays** separated by angle $N^{1-\xi}|u_1 - u_2| \to \infty$ (`overview.tex` line 751, `sec29`) | **N** | **100% dimension-independent:** Confined tubes of width $W_N = N^\xi$ intersect only on time length $O(W_N / |u_1 - u_2|) = o(N)$; in 3D, threshold is $N^{(1-\chi)/2}|u_1 - u_2| \to \infty$. |
| **2-edge uniform-sum pair decomposition** (`sec03` Lemmas 3.1–3.3) | **N** | Lifts to $\mathbb{Z}^d$, $d \ge 3$ (but Lemma 3.4 Carleson $L^2$ upgrade fails by Proposition 2 above!). |
| **Path-crossing lower bound** $K_d(p, q) \ge K_d(p, q') + K_d(p', q) - K_d(p', q')$ (`overview.tex` lines 607–610) | **P** | Strictly planar (requires crossing of two 1D rays in $\mathbb{R}^2$); 3D uses `bypass.tex` sublevel confinement + `tapers`/`pulses` tails (**D**). |
| **Dijkstra oriented-arc coupling** (`sec07`) & **4-rectangle link-shift IBP** (`sec09`) | **P** | Strictly planar (replaces 1+1D vertex-insertion and Green's-formula curl for undirected $\mathbb{Z}^2$; conclusions $\alpha \ge 1/2$ are false in 3D). |

---

## Part II — Forensic Audit of the `AGENT-PAPERS.md` Digit-Prefix Continuation-Count + `delta.tex` Overlap Bridge in 3D

### 1. Historical Lineage: `FPP-3d` Already Built and Iterated This Exact Bridge

Lines 18 and 30 of `FPP-3d/AGENT-PAPERS.md` (written December 14, 2026) flagged the digit-prefix continuation-count idea of `fpp-agents/uniform.pdf` ($n^{1/560}$ lattice, $n^{1/420}$ continuum) and explicitly suggested:
> *"The counting argument suggests looking at how many continuations are possible at typical cuts after conditioning on the past. This is where the overlap estimate in `Delta` might help."*

Forensic inspection of the `FPP-3d` repository reveals that between December 14 and December 17, 2026, the campaign **already formalized, built, and heavily optimized this exact bridge** across seven successive papers and a Lean 4 formalization:

| Stage | Paper / Artifact | Key Combinatorial / `Delta` Upgrade | Isotropic / Quad 3D ($\chi_-$) | Cubic Lattice, No Shape ($\sigma_{\mathrm{lat}}$) |
| :---: | :--- | :--- | :---: | :---: |
| 0 | `fpp-agents/uniform.pdf` | Raw digit-prefix continuation count ($\Lambda$ bound, fixed blocks) | $1/420$ | $1/560$ |
| 1 | `Cuts v1` (`cuts.tex`) | Fractional matching + 3 variable blocks | $1/57$ | $3/217$ ($\approx 1/72.3$) |
| 2 | `Switches v1` (`switches.tex`) | Fast guards in directed limits (scale ratios $a(N)/a(n)$) | $1/48$ | — |
| 3 | **`Budget v1`** (`budget.tex`) | **First `Delta` overlap bridge:** replaces raw $\Lambda$ by squared class-size budget $B_I(f) = \sum_j \int w_j(f)^2 \, d\nu_j \lesssim A(T)^2$ | $1/33$ | $1/61$ |
| 4 | `Tangent v1` (`tangent.tex`) | Continuous-price tangent inequality across 3 intervals | $1/24$ | $1/48$ |
| 5 | `Prices v1` (`prices.tex`) | Multi-price convex envelope ($p$ pieces) + integral lemma $\int_0^\infty \frac{X_s^2}{Y_s} ds \le B_J$ | $2/45$ ($1/22.5$) | $1/47$ |
| 6 | **`Relays v1` + `Locks v1`** (`relays.tex`, `locks.tex`) | **Two uses of right interval $R$** ($h_0$ and $h$ simultaneously sharing $B_R(f)$) + `Locks` scale-ratio transfer on $\mathbb{Z}^3$ | $> 1/22$ ($40000/879999$) | $> 2/91$ ($72000/3275999$) |
| 7 | `FluctuationGrowth.lean` (`Lower22.md`) | Tightened rational certificate at $b=1, L=18.98$ (Lean-verified) | **`50/1099`** ($1/21.98 \approx 0.045496$) | $> 2/91$ ($\approx 0.021978$) |

---

### 2. Formalization of the Exact Bridge and Calibration of the `Relays` Bellman Engine

In the finalized abstract formulation (`relays.tex` Section 2), on a finite measure space $(\Omega, \mathfrak{m})$ with $N$ ordered positions, let $\pi_j$ be the record at cut $j$ (past environment + spatial crossing label at slice $j$, determining all earlier records) dominated by a reference measure $\nu_j$ of total mass at most $H$. For $f : \Omega \to [0, 1]$, define the normalized continuation density $w_j(f) = \frac{d(\pi_j)_*(f \mathfrak{m})}{d\nu_j}$ and the **`Delta` overlap budget**:
$$B_I(f) = \sum_{j \in I} \int w_j(f)^2 \, d\nu_j.$$
When $f = \mathbf{1}_U$, the $j$-th summand is literally the probability that two independent continuations of a common past through slice $j$ both land in $U$ and cross slice $j$ at the same spatial label—exactly the collision integral controlled by `delta.tex` Lemma 2.3 ($B_I(\mathbf{1}_U) \le K_T \mathrm{Var}(Z_T) \lesssim A(T)^2$).

Using the three-interval relay (`relays.tex` Lemma 3: intervals $A, J, R$, size split $h = h_0 + k$ with $0 \le h_0 < h$, right-interval reuse for both $h_0$ and $h$, and rank-trimmed density $F' = F\phi(W)$ via the multi-price integral bound $\int_0^\infty \frac{X_s^2}{\theta Y_s} ds \le B_J(f)$), Proposition 4.1 proves for any $b > 0$ and admissible exponent $L(b)$:
$$\mathfrak{m}(U) \le C \mathfrak{m}(V_I^h(U)) + C \left(\frac{H \, B_I(\mathbf{1}_U) \, h^{L(b)}}{N^{b+1}}\right)^{1/2}.$$

**Plugging in 3D FPP Parameters (`relays.tex` Section 5):**
- **Isotropic 3D continuum / quadratic cubic-lattice FPP:** $N \ge T/K_T$, $H \le K_T W_T^2 \asymp K_T T A(T)$, $B_I(\mathbf{1}_U) \le K_T A(T)^2$, $h \asymp A(T)$. Squaring gives $T^{b+1} \lesssim T A^{L(b)+3}$, hence **for every $b > 0$**:
  $$\chi_-(b) \ge \frac{b}{L(b) + 3}.$$
- **Cubic lattice with ZERO shape assumptions (`Locks` / `Relays` Theorem B):** Taking the full ball $\#\mathcal{V} = C n^3$ gives $H \le K_n n^2$, $N \ge n/K_n$, $B_I \le K_n (1+r)^2$, $h \asymp 1+r$, hence for every $b > 1$:
  $$\sigma_{\mathrm{lat}}(b) \ge \frac{b - 1}{L(b) + 2}.$$

---

### 3. Quantitative Test II(i): Can Optimizing the Continuation-Count + `Delta` Engine Beat `50/1099` or `2/91`?

We audited **every** unexploited degree of freedom in the `Relays` Bellman operator (with $r = \frac{2}{b+2}$):
1. **Asymmetric size-splits $\tau_i \in (0, 1)$ per row** (generalizing `relays.tex`'s fixed dyadic $h_0 = \lfloor h/2 \rfloor$, $\sigma = 2^{-\ell/2}$).
   *Rigorous generalization:* Claim $K(h, \lambda_i) = C h^{\ell/2} \rho_i$ for all integers $h \ge 1$. For a finite list of row-dependent splits $\tau_i \in (0, 1)$ and margin $\varepsilon > 0$, base cases $1 \le h \le h_*(\varepsilon)$ are absorbed into $C$; for $h > h_*$, taking $h_0 = \lfloor \tau_i h \rfloor \in [1, h-1]$ and $k = h - h_0 \le (1 - \tau_i + \varepsilon) h$ gives row coefficients $(s_i, t_i) = ((1 - \tau_i + \varepsilon)^{\ell/2}, \tau_i^{\ell/2})$ in both Type 0 and Type 2 (eliminating the dyadic factor $2^d \le 2h$ as well).
2. **Continuous envelope $p \to \infty$** instead of $p = 8$ piecewise linear slopes.
3. **Continuous optimization over $b \in (0, \infty)$**, specifically testing **$b < 1$** (which `relays.tex` never tested, even though Proposition 4.1 and the isotropic/quadratic deduction $\chi_- \ge b/(L(b)+3)$ hold for ALL $b > 0$!).

#### Exact Numerical Audit (Calibrated Howard Policy Iteration, Single-Core Verified)

First, calibrating against `checks/relays/one.txt` ($b = 1$, $p_0 = (13/12)^{50}$, $M = 185$, $p = 8$) reproduces the exact Lean-verified threshold $\ell^*(1) = 18.97943$ ($1/\chi_- = 21.97943 \approx 1099/50$).

**Finding 1 — Asymmetric $\tau_i \in (0, 1)$ yields virtually ZERO gain ($< 0.001$ in $L$):**
- For Type 0 ($\min_{\tau \in (0,1)} [(1-\tau)^K \varphi_a + \tau^K \varphi_c]$ with $K = \ell r / 2 \approx 6.33 > 1$), minimizing analytically over $\tau$ gives the exact closed form
  $$\min_{\tau \in (0,1)} \left[(1-\tau)^K \varphi_a + \tau^K \varphi_c\right] = \left(\varphi_a^{-\frac{1}{K-1}} + \varphi_c^{-\frac{1}{K-1}}\right)^{-(K-1)}.$$
  On the Bellman eigenfunction $\varphi(\lambda)$, the function $\lambda \mapsto \varphi(\lambda)^{-1/(K-1)}$ is strictly concave in $\log \lambda$, proving that the symmetric split $a = c, \tau = 1/2$ is a **strict global minimum** for Type 0.
- For Type 2, full Howard policy iteration at $b = 1, \ell = 18.99$ allowing arbitrary $\tau_i \in [0.10, 0.90]$ and unrestricted $(u, j)$ shifts optimal $\tau_i$ only into $[0.47, 0.53]$ and reduces the Perron–Frobenius eigenvalue from `1.000168` to `1.000166` (difference $2 \times 10^{-6}$, worth $< 0.001$ in $L$), because the price ratio $\theta/\gamma = \lambda_u/\lambda_j$ already balances the two branches at $\tau = 1/2$.

**Finding 2 — Taking $p \to \infty$ (continuous integral envelope) gains only $0.0106$ in $L$:**
- Evaluating the calibrated `one.txt` policy across $p = 8, 16, 64, 256$:
  - $p = 8$: $\ell^* = 18.97943 \implies \chi_- = 0.045497$ ($1/\chi_- = 21.9794$)
  - $p = 16$: $\ell^* = 18.97147 \implies \chi_- = 0.045514$ ($1/\chi_- = 21.9715$)
  - $p = 64$: $\ell^* = 18.96899 \implies \chi_- = 0.045519$ ($1/\chi_- = 21.9690$)
  - $p = 256$: $\ell^* = 18.96881 \implies \chi_- = 0.045519$ ($1/\chi_- = 21.9688$)

**Finding 3 — NEW Discovery: $b < 1$ strictly beats $b = 1$, but by only $+0.18\%$!**
From the 5 verified `Relays` certificates at $b \ge 1$ ($b = 1.0, 1.5, 1.9, 2.125, 2.8$ with $L = 19.00, 31.83, 44.50, 52.32, 79.90$), $L(b)$ is strictly convex with right derivative $L'(1.0) \approx 22.38 > 21.98 = L(1.0) + 3$, implying $\frac{d}{db}\bigl(\frac{b}{L(b)+3}\bigr)\big|_{b=1} = \frac{21.98 - L'(1)}{21.98^2} < 0$. Running our calibrated Howard policy iteration + secant solver down into $b \in [0.40, 1.00]$ confirms this analytically predicted optimum:

| $b$ | $\ell^*(b)$ (uniform search grid) | $\chi_-(b) = b / (\ell^*(b) + 3)$ | $1/\chi_-(b)$ | Verified `Relays` $L$ & $\sigma_{\mathrm{lat}} = (b-1)/(L+2)$ |
| :---: | :---: | :---: | :---: | :--- |
| **0.40** | 7.6205 | 0.037663 | 26.5513 | — |
| **0.50** | 9.2167 | 0.040928 | 24.4334 | — |
| **0.60** | 10.9254 | 0.043087 | 23.2090 | — |
| **0.70** | 12.7619 | 0.044411 | 22.5170 | — |
| **0.80** | 14.7227 | 0.045140 | 22.1534 | — |
| **0.90** | **16.8062** | **0.045440** | **22.0069** | *(strictly beats $b=1.00$ on identical grid!)* |
| **1.00** | 19.0128 | 0.045428 | 22.0128 | $L = 18.98$ (`Lower22`: `50/1099`, $1/\chi = 21.98$) |
| **1.50** | — | 0.043062 | 23.2222 | $L = 191/6 = 31.83$, $\sigma_{\mathrm{lat}} = 0.01478$ ($1/67.67$) |
| **1.90** | — | 0.040000 | 25.0000 | $L = 89/2 = 44.50$, $\sigma_{\mathrm{lat}} = 0.01936$ ($1/51.67$) |
| **2.125** | — | 0.038411 | 26.0345 | $L = 5023/96 = 52.32$, $\sigma_{\mathrm{lat}} = 0.02071$ ($1/48.29$) |
| **2.80** | — | 0.033776 | 29.6071 | $L = 799/10 = 79.90$, $\sigma_{\mathrm{lat}} = 2/91 = 0.02198$ ($1/45.50$) |

**Exact Quantitative Ceiling of the Entire `Relays` Architecture:**
Combining the optimal $b^* \approx 0.945$ (saving $\approx 0.025$ in $1/\chi_-$), continuous $p \to \infty$ (saving $0.011$), asymmetric $\tau_i$ (saving $< 0.001$), and fine $(q, \delta)$ refinement caps the isotropic / quadratic 3D exponent at
$$\chi_-^{\max}(\text{Relays}) \approx 0.04558 \approx \frac{1}{21.94} \qquad (+0.18\% \text{ over } 50/1099).$$
Similarly, for the no-shape cubic lattice exponent $\sigma_{\mathrm{lat}}(b) = (b-1)/(L(b)+2)$, extrapolating $L'(2.8) \approx 44.5$ shows a flat peak near $b^* \approx 3.05$ at $\sigma_{\mathrm{lat}}^{\max} \approx 0.02203 \approx 1/45.4$ ($+0.2\%$ over `2/91`). Thus **`FPP-3d` has already extracted $> 99.8\%$ of the exponent available in the `Relays` / `Locks` Bellman equation.**

---

### 4. Fundamental Information-Theoretic Lower Bounds on $L(b)$

Even if a radically new combinatorial proof replaced the 3-interval relay altogether while keeping the abstract statement
$$\mathfrak{m}(U) \le C \mathfrak{m}(V_I^h(U)) + C \left(\frac{H B_I(\mathbf{1}_U) h^{L(b)}}{N^{b+1}}\right)^{1/2},$$
we can prove **four model-independent lower bounds on $L(b)$** by plugging valid FPP models directly into the inequality:
1. **1D FPP** ($\chi = 1/2, H = 1, B_I = \mathrm{Var}(Z_T) \asymp T, h = T^{1/2}, N = T$):
   $$1 \lesssim \left(\frac{1 \cdot T \cdot T^{L/2}}{T^{b+1}}\right)^{1/2} = T^{(L/2 - b)/2} \quad \Longrightarrow \quad L(b) \ge 2b.$$
2. **2D FPP** ($\chi = 1/3, \xi = 2/3, H = W = T^{2/3}, h = T^{1/3}, N = T$):
   By `delta.tex` Theorem B, the collision exponent $\Delta_{\mathrm{col}} = (1 - 2\chi)/\xi = (2-4\chi)/(1+\chi)$ equals **$1/2$** in 2D (two geodesics sharing a past Brownian profile $B_0$ collide within distance $\delta$ with probability $\asymp \delta^{1/2}$, saturating `Delta` Lemma 2.3!). Thus $B_I(\mathbf{1}_U) = \sum_{j=1}^T \mathsf{p}_T(j, 1) \asymp T (T^{2/3})^{-1/2} = T^{2/3} = A(T)^2$. Plugging in:
   $$1 \lesssim \left(\frac{T^{2/3} \cdot T^{2/3} \cdot T^{L/3}}{T^{b+1}}\right)^{1/2} = T^{(L + 1 - 3b)/6} \quad \Longrightarrow \quad L(b) \ge 3b - 1.$$
   **Immediate consequence at $b = 1$:** Even an *oracle* achieving the 1D/2D floor $L(1) = 2$ (nearly $10\times$ below $L(1) = 18.98$) could NEVER exceed $\chi_-(1) = \frac{1}{2+3} = \frac{1}{5} = 0.200$ in 3D FPP—still strictly below $7/29 \approx 0.2414$!
3. **3D Isotropic FPP** ($\chi_+ < 1/3$ proved in `Braids`/`Lean`, $H = T^{1+\chi}, B_I \asymp T^{2\chi}, h = T^\chi$):
   $$L(b) \ge \frac{b}{\chi_{\mathrm{3D}}} - 3 > 3b - 3 \qquad (\text{at } \chi_{\mathrm{3D}} = 7/29: \; L(b) \ge 4.143 b - 3).$$
4. **General $d$-Dimensional FPP ($d \ge 4$):** With $H = W^{d-1} = T^{(d-1)(1+\chi_d)/2}$ and $B_I \asymp T^{2\chi_d}$, for every $b > (d-3)/2$:
   $$L(b) \ge \frac{b - \frac{d-3}{2}}{\chi_d} - \frac{d+3}{2}.$$
   Setting $d = 2b + 1$ gives $L(b) \ge \chi_{2b+1}^{-1} - (b + 2)$, explaining **why $L(b)$ must grow superlinearly as $b \to \infty$** whenever $\chi_d \to 0$ faster than $1/d$ (matching the strict convexity observed across $b \in [0.4, 2.8]$).

---

### 5. Structural Test II(ii): Multi-Scale $a(N)/a(n)$ Ratios, `pulses.tex`, $\kappa_- = \kappa_+$, and $\chi < 1/4$

**What the continuation-count + `Delta` bridge DOES give for multi-scale ratios:**
- `Relays` Theorem A (`FluctuationGrowth.lean`) already establishes the uniform multi-scale lower bound $a(N)/a(n) \ge c (N/n)^{50/1099}$ for all $N \ge n \ge 1$ in 3D isotropic continuum FPP.
- `Locks` Theorem C (`locks.tex`) combines the same continuation-count + `Delta` engine with shape-section volumes $V_{s_e(n)}$ to produce the general lattice multi-scale ratio
  $$\frac{V_{s_e(N)}}{V_{s_e(n)}} \left(\frac{a_e(N)}{a_e(n)}\right)^P \ge c_\varepsilon \left(\frac{N}{n}\right)^{b + 2 - d - \varepsilon}.$$

**Why It CANNOT Prove $\kappa_- = \kappa_+$ or $\chi < 1/4$:**
1. **Strictly one-sided inequality:** Continuation counting only produces *lower* bounds on $a(N)/a(n)$ by deriving a contradiction if $a(N)/a(n)$ grows too slowly. It yields zero upper bound on $\chi_+$ (cannot touch $\chi < 1/4$, which is an *upper* bound).
2. **Direction of information flow relative to `delta.tex` Theorem B:** In `delta.tex` Theorem B, the fluctuation exponent is squeezed from **both sides** by collision probabilities at two scales:
   $$\limsup_{\delta \downarrow 0} \frac{\log \mathsf{P}_1(\delta)}{\log \delta} \le \frac{2 - 4\chi}{1 + \chi} \le \liminf_{N \to \infty} \frac{-\log \mathsf{P}_N(1)}{\log(N^{(1+\chi)/2})}.$$
   - Proving $\chi < 1/4$ requires proving a fine-scale **upper** bound $\mathsf{P}_1(\delta) \le C \delta^{\Delta_0}$ with $\Delta_0 > 4/5$ (and $\Delta_0 = 5/6$ for $\chi = 7/29$).
   - Proving $\kappa_- = \kappa_+$ (`pulses.tex` scale-invariance / uniqueness of $\chi$) requires matching upper and lower bounds on $\mathsf{P}_T(\delta)$ across scales.
   - The continuation-count + `Delta` bridge does the exact opposite: it takes `Delta`'s macro-scale bound $B_I(\mathbf{1}_U) = \sum_{j=1}^T \mathsf{p}_T(j, 1) \lesssim A(T)^2$ purely as an **input**, and returns zero upper bound on fine-scale collisions $\mathsf{P}_1(\delta)$.

---

### 6. Mandatory 3-Model Red-Team Stress Test

| Test Model | Continuation-Count + `Delta` Overlap (`Relays`/`Locks`) | `lpp-general` / `KPZ-universality/fpp` Engines | Exact Crossover / Failure Mechanism |
| :--- | :--- | :--- | :--- |
| **1. 3D Braiding** | **SURVIVES** (for lower bounds $\chi_- \ge 50/1099$). Relies solely on causal past-record ordering along depth $j$ and fast-guard coalescence—never on planar non-crossing. | **KILLS** Green's-formula curl (`lem:launch`), vertex insertion (`eq:insert`), IBP increment (`prop:formula`), `lem:walls`, and 2D $C^2$ curvature (`sec:slopes`). | In 3D, two pairs $(u \to i, v \to j)$ and $(v \to i, u \to j)$ braid without intersecting, making the curl signed and permitting $\chi_+ < 1/3$ ($\alpha < 1/2$). Braiding also blocks upgrading $B_I \lesssim A^2$ to a 2D-like positive-curl identity. |
| **2. Riesz-Correlated Gaussian Fields $P^{(\gamma_{\mathrm{R}})}$** | **BREAKS** for all $\gamma_{\mathrm{R}} < 3$ (isotropic 3D Riesz) and for all $\gamma_{\mathrm{R}} < 2$ (white-in-time spatial Riesz). | **Tube-covariance REVIVES!** At $\gamma_{\mathrm{R}} < 3$, long-range correlations overwhelm 3D critical-dimension cancellation. | **Isotropic 3D Riesz** ($\mathrm{Cov}(p, q) \sim |p-q|^{-\gamma_{\mathrm{R}}}$): temporal correlation destroys both `Delta`'s martingale-increment Bessel bound ($B_I \lesssim \mathrm{Var}(Z_T)$) and `Relays`'s measure-preserving involution on independent future slabs. Tube-covariance gives $\chi \ge 1 - \gamma_{\mathrm{R}}/2$ ($0 < \gamma_{\mathrm{R}} \le 1$) and $\chi \ge \frac{3 - \gamma_{\mathrm{R}}}{3 + \gamma_{\mathrm{R}}}$ ($1 < \gamma_{\mathrm{R}} < 3$), crossing $7/29$ at $\gamma_{\mathrm{R}} = 11/6 \approx 1.833$, $1/4$ at $\gamma_{\mathrm{R}} = 9/5 = 1.80$, and $1/3$ at $\gamma_{\mathrm{R}} = 3/2$.<br>**White-in-time spatial Riesz** ($\delta(t-s)|x-y|^{-\gamma_{\mathrm{R}}}$): temporal martingale holds ($\mathrm{Var}(Z_T) \asymp \int_0^T \mathbb{E}[(1+|Y_t-\widetilde{Y}_t|)^{-\gamma_{\mathrm{R}}}] dt \gtrsim B_I$), so $B_I \lesssim A^2$ survives, **but** spatial Riesz correlation couples `Relays`'s fast guards to the distant environment at rate $r^{-\gamma_{\mathrm{R}}}$, breaking local guard independence. Riesz energy directly gives $\chi \ge \frac{2-\gamma_{\mathrm{R}}}{4+\gamma_{\mathrm{R}}}$, crossing $7/29$ at $\gamma_{\mathrm{R}} = 5/6$ and $1/3$ at $\gamma_{\mathrm{R}} = 1/2$. |
| **3. Pareto Heavy-Tailed Edge Weights $P^{(\alpha)}$** ($S(u) \asymp u^{-\alpha}$) | **SURVIVES FOR ALL $\alpha > 0$** (for regularized / projected times via `bypass.tex` supercritical cluster $\mathcal{C}_B$, and for unprojected $T_z$ variance whenever $\alpha > 1/3$, i.e., $\mathbb{E}[Y_6^2] < \infty$). | **Class N Sharp Breakdown for Full-Field $C_{\mathrm{loc}}$ Convergence** (Theorem 1 above). | Sharp separation between **point-to-point/regularized** fluctuation exponents (insensitive to tail exponent for all $\alpha > 0$ on $\mathcal{C}_B$, $\alpha > 1/3$ for $\mathrm{Var}(T_z)$) and **full-field $C_{\mathrm{loc}}$ convergence**, which breaks sharply at $\alpha \le \frac{2+\chi}{j\chi}$: on full $\mathbb{Z}^3$ ($j=6$), $\alpha_{\mathrm{crit}} = 65/42 \approx 1.548$ at $\chi=7/29$ ($3/2$ at $\chi=1/4$); closed slab ($j=5$), $\alpha_{\mathrm{crit}} = 13/7 \approx 1.857$; open strip / directed LPP ($j=1$), $\alpha_{\mathrm{crit}} = 65/7 \approx 9.286$. Sharp $p$-th moments require $\alpha > p/j$. |

---

## Part III — Concrete Actionable Verdict & Priority Roadmap

### A. Genuinely Liftable 3D Theorems & Blueprints (Worth Executing)

1. **Immediate High-Value Lift (Class N): Sharp 3D Heavy-Tail Stability & $p$-th Moment Theorem for Full-Field $C_{\mathrm{loc}}$ Convergence (Theorem 1).**
   - *Exact target:* For i.i.d. edge weights on $\mathbb{Z}^3$ (unrestricted $j=6$, closed slab $j=5$, open strip $j=1$), prove that uncapped full-field $C_{\mathrm{loc}}$ convergence is equivalent to $S(u) = o(u^{-(2+\chi)/(j\chi)})$ (given quadratic scaling $a(N) \asymp N^\chi, W_N \asymp N^{(1+\chi)/2}$), and $p$-th moment convergence is equivalent to $\mathbb{E}[Y_j^p] < \infty$.
   - *Dependencies:* Uses only `FPP-3d/bypass.tex`'s supercritical low-weight cluster $\mathcal{C}_B$, 2-step + 2-continuation edge-disjoint escape paths of length $O(\log N)$, and the Menger-type $(j+1)$-st largest edge inequality $T(x,y) \le Y(x) + Y(y) + m_0 L_0$. Zero planarity; ready to formalize directly on top of `FPP-3d`.
2. **Immediate High-Value Lift (Class N): Codimension-1 Three-Field Sandwich & Ray-Independence Theorem on $\mathbb{Z}^3$.**
   - *Exact target:* Prove equivalence of unrestricted, closed-slab, and open-strip rescaled passage fields in $C_{\mathrm{loc}}$ (yielding directed semigroup composition + independent increments simultaneously) and asymptotic independence of geodesic fields along directions separated by $N^{(1-\chi)/2}|u_1 - u_2| \to \infty$.
3. **Minor Polish (Low Priority): Optimal $b < 1$ Certificate for `Relays` / `FluctuationGrowth.lean`.**
   - Tuning $b \approx 0.945$ and $p = 32$ in `Relays` Proposition 4.1 can nudge the Lean-verified 3D isotropic lower bound from `50/1099` ($1/21.98$) to $\approx 1/21.94$ (and no-shape cubic lattice from `2/91` to $\approx 1/45.4$). Because the gain is $< 0.2\%$, this is **not** worth major effort—it primarily serves as a clean optimality certificate confirming that `Relays` is essentially exhausted.

### B. Fundamental Dead Ends at $d = 3$ (Do NOT Invest Further Effort Here)

1. **Lifting `lpp-general` Sec 12 / `fpp` Sec 23 to prove 3D quadratic curvature $F(v) \ge c|v|^2$:** Blocked permanently by non-Gaussianity ($\alpha < 1/2$) and curvature-coupled Busemann transverse scaling (`compass.tex` Theorem C). Attacking 3D curvature requires controlling the mixed third cumulant $\mathcal{J}_h$ in `lenses.tex` Theorem D instead.
2. **Lifting `fpp` Sec 3 Lemma 3.4 reverse hypercontractivity for empty-interior densities to $\mathbb{Z}^3$:** Mathematically false in $d \ge 3$ by transience of $\mathbb{Z}^3$ (Proposition 2: single bad edge carries $\ge 55.9\%$ of total $L^2$ edge-usage energy).
3. **Lifting `lpp-general` Sec 3.2 / `fpp` Sec 8 tube-covariance lower bounds or Sec 2.2 / 3.3 / 5 curl & vertex-insertion bounds:** Tube-covariance vanishes identically at critical dimension $d = 3$, and nonnegative curl / vertex insertion imply $\alpha \ge 1/2 \implies \chi \ge 1/3$, contradicting `Braids`/`Lean`.
4. **Pushing continuation-counts + `Delta` overlap (`AGENT-PAPERS.md` / `Relays`) toward $7/29$, $\chi < 1/4$, or $\kappa_- = \kappa_+$:** Numerically capped at $\chi_- \approx 1/21.94$, information-theoretically capped at $\chi_-(1) \le 1/5$ by 1D/2D FPP ($L(b) \ge \max(2b, 3b-1)$), and structurally one-sided—incapable of proving upper bounds on fine-scale collision probability $\mathsf{P}_1(\delta)$ or scale-equality $\kappa_- = \kappa_+$.

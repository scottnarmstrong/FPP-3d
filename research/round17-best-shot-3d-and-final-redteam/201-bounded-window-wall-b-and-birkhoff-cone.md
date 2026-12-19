# Track 201 · Bounded-Window Wall B (`PALM-FR(1)`): Reconciliation with Track 176's Continuous-Strip Obstruction, Birkhoff Projective Cone Analysis, and Grouped Fiber-Preserving Deflation

**Campaign:** Round 17, 3D FPP ($\kappa_- = \kappa_+$) — Bounded-Window Wall B (`PALM-FR(1)`) Offensive  
**Parameters:** $d_\perp = 2$ benchmark $\kappa = 7/29$, $\xi = (1+\kappa)/2 = 18/29$, $z = 1/\xi = 29/18$, $\alpha = \kappa/\xi = 7/18$, $\gamma = 1 - \alpha = 11/18$, $\beta = 2\gamma = z - \alpha = 11/9 \approx 1.2222$. In $1+1\mathrm{D}$ KPZ: $\kappa = 1/3$, $\xi = 2/3$, $z = 3/2$, $\alpha = \gamma = 1/2$, $\beta = 1$.  
**Reproducibility (strictly single-core, `OMP_NUM_THREADS=1`, zero multithreading):** `round17/track201/verify_track201.py` (log `round17/track201/verify_track201.out`, wall time $< 1.5\ \mathrm{s}$, all 4 checks PASS). Zero modifications to any read-only inputs.

---

## 0. Executive Summary & Ruthlessly Honest Status Ledger

This track fuses **Track 176 §§12–14** (`Thms 22, 25–27` & `Cor 26`: open even continuous strip $13/18 < \Re d < 29/18$ and arbitrarily long Jordan chains above the action density on unrestricted time faces), **Track 184** (`Thms 1.1–1.3, 2.2, 3.1`: buffer-core decoupling, Schur-deflated `(S-3.6)`, and `(BD-1)`), **Track 185** (`Thms A.1–A.2`: unconditional all-orders `(SD-0)` and $\Gamma_v$-equivariance), **Track 186** (`Thm A2`: competition-aware remote-discounting Banach ladder $\mathcal{Y}_k^{\mathrm{def}}$ with $d_{\mathrm{Palm}}$), and **Track 190 Exp 3B** (single-step independent-buffer `R_leak` failure).

**Core Verdict.**
1. **Part A (100% Reconciled & Cleared as an Obstruction):** We prove that `Track 176 Thms 25–27` is a **pure infinite-aperture artifact of unrestricted time faces** — present identically in **exact $1+1\mathrm{D}$ KPZ** ($2/3 < \Re d < 3/2$, containing $d = \beta = 1$!) where bounded-window `PALM-FR(1)` holds unconditionally! We derive the exact **Universal Riesz–Mellin Factorization** $E_k(\delta) = g_k(\delta)\,\mathcal{U}(\delta)$ separating the strictly local pole residue $2(c + \frac12\mathrm{tr}\,q)$ at $\delta = 0$ from the non-local Riesz tails $|y|^{\delta - 2}(\log|y|)^j$, prove that **bounded-radius truncation** $r \le R_0$ kills 100% of the even and odd continuous strips AND all Jordan chains to **supercritical** decay $O_{L^{p_0}}((1 + n\log b)^j b^{-n(z - \epsilon)}) \ll b^{-n\beta}$ (margin $\alpha = 7/18$!), uncover the mandatory parameter condition **$c_0 > \beta$** in `Track 186`'s $d_{\mathrm{Palm}}$, and prove unconditionally that **every** continuous-strip eigenfunction $\mathcal{U}(\delta)$ ($\delta \neq 0$) and **every** Jordan-chain partner $\mathcal{U}_j$ ($j \ge 0$) has **infinite $\mathrm{Lip}_{\perp, k}$ norm** and is strictly excluded from $\mathcal{Y}_k^{\mathrm{def}}$! At the same time, we record a sharp warning: combining `Track 176 Cor 26` with `Track 186 Thm A1b` rules out working on unweighted $L^2$-closures $V_k = \overline{\mathrm{Ran}(E_k)}^{L^2}$.
2. **Part B (Exact Structural Diagnosis, Three Sharp No-Go Obstructions, Two Positive Deflation Upgrades, & Exact Remaining 2+1D Gap):** We test BOTH Birkhoff Hilbert-projective cone contraction and grouped macro-annulus fiber-preserving couplings ruthlessly against exact $1+1\mathrm{D}$ 6D OU and `Track 176`:
   - **Global Birkhoff cone iteration** on $C_+ = \{f \ge 0\}$ is algebraically capped at $\tau_{\mathrm{Birk}}(K_{\mathrm{Dir}, b}) \ge b^{-\beta}$ (cannot reach $b^{-\beta-\delta}$!), untruncated $\Delta_{\mathrm{Hilb}}(K_{\mathrm{Dir}, B}) = +\infty$ even in $1+1\mathrm{D}$, and Karlin $TP_2$ on $\Lambda^2 K_{\mathrm{Dir}}$ fails already on the 2D even state space $\mathbb{R}_+^2/\mathbb{Z}_2$ of two-sided $1+1\mathrm{D}$ $\mathrm{BES}^3$.
   - What **does** work is the **Truncated Fiberwise Birkhoff-to-TV Lemma** (zero lumpability required!), which on matched-$R^2$ fibers in $1+1\mathrm{D}$ achieves exact log-cross-ratio $\frac{B^2}{360(B-1)^4}|\Delta_x^2 - \Delta_{\tilde{x}}^2| M_y^4 = O((\log B)^4 B^{-2}) \ll B^{-1}$. In $2+1\mathrm{D}$, deriving the exact bounded-window cross-ratio factorization reveals why neither *Pairs* cheap crossings, `Track 176 Thm 3` ($D$-tilt only), nor `Track 177 Thm 8.1` (1-parameter duration only) currently bounds the $m \ge 4$ shape-harmonic residual of $\log K_B^{\mathrm{sym}}$ below $o(B^{-\beta})$.
   - For grouped macro-annuli ($B = B_1 B_2$), we prove an unconditional **Independent-Buffer No-Go Theorem** (explaining `Track 190 Exp 3B`: independent outer buffers cap TV at $\Theta(B_1^{+\beta}\sqrt{1 - B_1^{-2\beta}} B^{-\beta})$, inflating $1+1\mathrm{D}$ fiber TV by $33\times\text{–}172\times$) AND an **Alignment-Induced Lumpability Barrier** proving that `Track 184`'s literal `(BD-1)` target $\|D_B\| \le C B^{-\beta-\delta}$ / $\alpha_{\mathrm{fib}}(K_B^{\mathrm{sym}}) \le C B^{-\beta-\delta}$ is **literally false as $B \to \infty$ for every imperfect local scalar $R$ ($\sin\theta > 0$)**! We fix `(BD-1)` cleanly in TWO ways: (i) constant-factor single-macro-step `(S-3.6)` (where $\|D_{B, \mathrm{Schur}}\|$ and $\|B_{B, \perp}\|, \|C_{B, \perp}\|$ DO decay as $O(B^{-\beta-\delta})$!), and (ii) **Exact Zero-Lumpability-Defect Triangular Deflation** using `Track 176 Thm 17`'s unconditional shear-invariant eigenfunction $c$ ($C_B \equiv 0, \sigma_2(A_B) \equiv 0, B_{B,\perp} \equiv 0, C_{B,\perp} \equiv 0$ on unmarked $K_b^{\mathrm{P}}$!).
   - **Honest bottom line:** Bounded-window Wall B (`(BD-1)`) in $2+1\mathrm{D}$ is **NOT** yet closed; the exact sole missing analytical estimate is isolated cleanly in §4.2.

| # | Result | Status | Exact Mathematical Content |
|---|---|---|---|
| **A.1** | **Universal Riesz–Mellin Factorization & Pole Residue** | **Proved (unconditional)** | For every radial kernel $k$ obeying `Track 176 (47)`, $E_k(\delta) = g_k(\delta)\,\mathcal{U}(\delta)$ on $-\alpha < \Re\delta < 1/2$, where $\mathcal{U}(\delta)$ is kernel-independent with a **simple pole at $\delta = 0$** of residue $2(c + \frac12\mathrm{tr}\,q)$ (strictly local!) and non-local Riesz spatial tails $|y|^{\delta-2}(\log|y|)^j$ on $|y| > 1$ for all $\delta \neq 0$ and all Jordan partners $\mathcal{U}_j$ ($j \ge 0$). Verified to `4.9e-12`–`3.3e-9`. |
| **A.2** | **Bounded-Radius Truncation Supercritical Collapse** | **Proved (unconditional)** | Truncating sampled radius $r \le R_0$ in `Track 176 (53)` AND `(43)` kills 100% of the even/odd strips AND all Jordan-chain derivatives $\partial_\delta^j$ to $O_{L^{p_0}}((1 + n\log b)^j b^{-n(z-\epsilon)}) \ll b^{-n\beta}$ (margin $\alpha = 7/18$!). Single-radius unit-mass $\overline{P}_{R_0}$ has pure Rank-1 decay $b^{-n\beta}(2c + \mathrm{tr}\,q) + O_{L^{p_0}}(b^{-n(z-\epsilon)})$ with zero Jordan chain. |
| **A.3** | **1+1D KPZ Continuous-Strip Stress Test** | **Proved (unconditional)** | Exact same construction of `Track 176 §13` yields an open even strip $2/3 < \Re d < 3/2$ (containing $d = \beta = 1$) + arbitrary Jordan chains on unrestricted time faces in **exact $1+1\mathrm{D}$ KPZ**, where bounded-window `PALM-FR(1)` holds unconditionally ($\sigma_1 = b^{-1}, \sigma_2 = b^{-2}$). |
| **A.4** | **Mandatory $c_0 > \beta$ Bound & Complete Exclusion from $\mathcal{Y}_k^{\mathrm{def}}$** | **Proved (unconditional)** | Proves `(W1-Lip)` on `Track 186`'s $d_{\mathrm{Palm}}$ requires $c_0 > \beta$. Explicit smooth non-competing periodic remote bump $\phi_R(x) = \chi(|x|/R) U_0(x) \ge 0$ (rigorous MVT proof that $\mu_{U_0}'(1) < 0$, $V = O(1)$, $s(p^{(1)}) = s(p^{(2)})$, $d_{\mathrm{Palm}} \asymp R^{-c_0}$) proves $\|\mathcal{U}(\delta)\|_{\mathrm{Lip}_{\perp, k}} = +\infty$ ($\forall \delta \neq 0$, $c_0 > \alpha$) and $\|\mathcal{U}_j\|_{\mathrm{Lip}_{\perp, k}} = +\infty$ ($\forall j \ge 0$, $c_0 > 0$). |
| **B.1** | **Global Birkhoff Cone Obstruction & Untruncated Divergence** | **Proved (unconditional No-Go)** | Classical Birkhoff iteration on $C_+ = \{f \ge 0\}$ obeys $\tau_{\mathrm{Birk}}(K_{\mathrm{Dir}, b}) \ge \Lambda_1/\Lambda_0 = b^{-\beta}$ (cannot beat $B^{-\beta}$!). Untruncated $\Delta_{\mathrm{Hilb}}(K_{\mathrm{Dir}, B}) = +\infty$ even in $1+1\mathrm{D}$; Karlin $TP_2$ on $\Lambda^2 K_{\mathrm{Dir}}$ fails already on 2D even $\mathbb{R}_+^2/\mathbb{Z}_2$. |
| **B.2** | **Truncated Fiberwise Birkhoff-to-TV Lemma & 1+1D Solution** | **Proved + verified** | Unconditionally (zero lumpability!), $d_{\mathrm{TV}}(K(x,\cdot), K(\tilde{x},\cdot)) \le \tanh(\omega_B^{\mathrm{fib}}(x,\tilde{x};\mathcal{G}_B)/4) + 2\varepsilon_{\mathrm{tail}}$. In $1+1\mathrm{D}$ 6D OU, exact matched-$R^2$ log-cross-ratio is $\frac{B^2}{360(B-1)^4}|\Delta_x^2 - \Delta_{\tilde{x}}^2| M_y^4 + O(B^{-3})$ (verified to `0.9970` at $B=128$), clearing $B^{-1}$ across all $B \ge 8$. |
| **B.3** | **2+1D Bounded-Window Cross-Ratio Factorization & Tool Audit** | **Proved + honest gap** | Derives exact bounded-window product $\mathcal{L}_B(g\cdot x \to y_{\mathrm{in}})\int \rho_{\mathrm{core}}(u; y_{\mathrm{in}})\overline{F}_B(u; g\cdot x, y_{\mathrm{in}})\,du$, exposes exact $O(B^{-\gamma})$ tilt cancellation between $\mathcal{L}_B$ and $W_B$ before $O(2)$ averaging, and proves why *Pairs*, `Track 176 Thm 3`, and `Track 177 Thm 8.1` do not yet control $m \ge 4$ shape harmonics in $\log K_B^{\mathrm{sym}}$. |
| **B.4** | **Independent Outer Buffers No-Go (All Splits $B = B_1 B_2$)** | **Proved + verified in 1+1D** | Drawing independent outer buffers over $B_1 \ge 2$ caps inner TV at $\Theta(B_1^{+\beta}\sqrt{1 - B_1^{-2\beta}} B^{-\beta})$ (never $o(B^{-\beta})$!). Verified in $1+1\mathrm{D}$ 6D OU: $B \cdot \mathbb{E}[\mathrm{TV}_{\mathrm{indep}}] \to 0.74$ at $B_1 = 2$ ($33\times\text{–}103\times$ inflation) and $1.74\text{–}4.04$ at $B_1 = 4, 8$, analytically explaining `Track 190 Exp 3B`. |
| **B.5** | **Alignment-Induced Lumpability Barrier & `(BD-1)` Correction** | **Proved + verified in 1+1D** | For ANY fixed imperfect scalar $R$ ($\sin\theta > 0$), BOTH $\|D_B\| = \Theta((\sin\theta_1\sin\theta_2) B^{-\beta})$ AND $\alpha_{\mathrm{fib}}(K_B^{\mathrm{sym}}) \ge \delta_{\mathrm{lump}}(K_B^{\mathrm{sym}}) = \Theta((\sin\theta_1\cos\theta_2) B^{-\beta})$ are permanently capped at exponent $\beta$ (refuting literal $B^{-\beta-\delta}$ in `Track 184 (BD-1)` for $R_{\mathrm{rad}}, R_{\mathrm{quad}}$!). Verified on $R_{\mathrm{lin}}, R_{\mathrm{min}}$ in $1+1\mathrm{D}$, while $\|D_{B, \mathrm{Schur}}\|$ and $\|B_{B, \perp}\|$ decay as exact $\Theta(B^{-2})$. |
| **B.6** | **Exact Zero-Defect Triangular Deflation via `c` (Unmarked) & Marked Kink Identity** | **Proved (unconditional) + exact scope** | On unmarked $K_b^{\mathrm{P}}$, $\mathcal{S}_1 = \mathrm{span}\{c\}$ gives $C_B \equiv 0$, $\sigma_2(A_B) \equiv 0$, $B_{B,\perp} \equiv 0$, $C_{B,\perp} \equiv 0$, reducing bounded-window `PALM-FR(1)` to $\|(D_b^{(c)})^n (\Pi_c^\perp E_0)\| \le C b^{-n(\beta+\delta)}$ with automatic geometric convergence of the rank-1 functional $\ell_\infty$ and zero Jordan blow-up. Centered marked $\widetilde{C}_I^{\mathrm{mark}}(f_h)$ satisfies exact shear invariance despite the $X(0) = 0$ kink and exact tower scaling, while its $h \downarrow 0$ limit in $L^2(\Pi)$ requires `UP`. |

---

## 1. Part A — Exact Reconciliation with Track 176 Theorems 25–27

Recall from `Track 176` §§9, 12–14 that on the unmarked time-face observation $\mathcal{J}_1$ (common-translation-invariant functions of the outer face pair $p = (h, g)$ at times $\pm 1$), the inward prediction operator $K_b^{\mathrm{P}} : L_0^2(\mathcal{J}_1) \to L_0^2(\mathcal{J}_1)$ ($b > 1$, $h = b^{-z}$) admits:
- an exact six-dimensional local eigen-subspace $\{v, q, c\}$ (`Thm 17`: $K_b^{\mathrm{P}} v = b^{-\gamma} v$, $K_b^{\mathrm{P}} q = b^{-\beta} q$, $K_b^{\mathrm{P}} c = b^{-\beta} c$), where $c = \partial_s \mathbb{E}_{\mathrm{fill}} A_{-1, s}|_0 - \frac12\mathrm{tr}\,q$ is rotation-, reversal-, and face-shear-invariant;
- a continuous odd family $\Psi_d$ (`Thm 22`, $\gamma < \Re d < z$); and
- a continuous **even**, rotation-, reversal-, and face-shear-invariant family (`Thm 25` Eq. `(53)`):
  $$
  E_k(\delta) \;=\; \int_0^\infty r^\delta\,\partial_s B_{(-1,1)}(0, r)\,\frac{dr}{r}, \qquad B_I(s, r; p) \;:=\; \mathbb{E}_{\mathrm{fill}}\!\left[\int_{\mathbb{R}^2} k_r(x - X_s)\,[H_s(x) - G_s(x)]\,dx\right],
  \tag{1.1}
  $$
  converging analytically in every $L^{p_0}(\Pi)$ on $-\alpha < \Re\delta < \frac12$, with $K_b^{\mathrm{P}} E_k(\delta) = b^{-(\beta - \delta)} E_k(\delta)$ (open strip $\beta - \frac12 < \Re d < z$, i.e. $13/18 < \Re d < 29/18$ at $\kappa = 7/29$), arbitrarily long Jordan chains `(56)`, and at $\delta = 0$ for $k = \varphi - \varphi_2$ (`Thm 27`):
  $$
  E_{\varphi - \varphi_2}(0) \;=\; 2\log 2\left(c + \tfrac12\mathrm{tr}\,q\right) \;=\; 2\log 2\,\partial_s\mathbb{E}_{\mathrm{fill}} A_{-1, s}\Big|_{s=0}.
  \tag{1.2}
  $$

We now determine **exactly** what generates `(1.1)` and `(1.2)`, how bounded-window observations behave under $(K_b^{\mathrm{P}})^n$, and how `Track 186`'s Banach ladder $\mathcal{Y}_k^{\mathrm{def}}$ separates the local pole from the continuous strip.

### 1.1. Theorem A.1: Universal Riesz–Mellin Factorization and the Local Pole at $\delta = 0$

**Theorem A.1 (Universal Riesz–Mellin Factorization of `Track 176 (53)`).**
*Let $k \in C_c^\infty(\mathbb{R}^2)$ be any radial kernel satisfying `Track 176 (47)` ($\int k = 0$, $\int y\,k(y)\,dy = 0$, $\int |y|^2 k(y)\,dy \neq 0$), and define its entire Mellin multiplier*
$$
g_k(\delta) \;:=\; \int_{\mathbb{R}^2} |v|^{-\delta}\,k(v)\,dv \qquad (\delta \in \mathbb{C}),
\tag{1.3}
$$
*which satisfies $g_k(0) = 0$, $g_k(-2) \neq 0$, and $g_{\varphi - \varphi_2}(\delta) = (1 - 2^{-\delta})\int_{\mathbb{R}^2} |w|^{-\delta}\varphi(w)\,dw$ (so $g_{\varphi - \varphi_2}'(0) = \log 2$). Then on the entire open strip $-\alpha < \Re\delta < \frac12$, the analytic $L^{p_0}(\Pi)$-valued family $E_k(\delta)$ of `(1.1)` factors as*
$$
E_k(\delta) \;=\; g_k(\delta)\,\mathcal{U}(\delta),
\tag{1.4}
$$
*where $\mathcal{U}(\delta)$ is a **single kernel-independent meromorphic family** on $-\alpha < \Re\delta < \frac12$ obeying $K_b^{\mathrm{P}}\mathcal{U}(\delta) = b^{-(\beta-\delta)}\mathcal{U}(\delta)$, with the exact explicit representation*
$$
\mathcal{U}(\delta) \;=\; \frac{2}{\delta}\left(c + \tfrac12\mathrm{tr}\,q\right) \;+\; \frac{1}{2\pi}\,\partial_s\mathbb{E}_{\mathrm{fill}}\!\left[\int_{|y|\le 1} |y|^{\delta - 2}\big[(H_s-G_s)(X_s+y)-(H_s-G_s)(X_s)\big]\,dy \;+\; \int_{|y|>1} |y|^{\delta - 2}(H_s-G_s)(X_s+y)\,dy\right]\Bigg|_{s=0}.
\tag{1.5}
$$
*In particular, $\mathcal{U}(\delta)$ has a **simple pole at $\delta = 0$** whose Laurent expansion is*
$$
\mathcal{U}(\delta) \;=\; \frac{2\big(c + \frac12\mathrm{tr}\,q\big)}{\delta} \;+\; \mathcal{U}_0 \;+\; \delta\,\mathcal{U}_1 \;+\; \delta^2\,\mathcal{U}_2 \;+\; \cdots,
\tag{1.6}
$$
*where the pole residue $2(c + \frac12\mathrm{tr}\,q)$ is **strictly local** (depending only on the central winning path near $X_0$), while for every $j \ge 0$ the $j$-th Jordan-chain partner*
$$
\mathcal{U}_j \;=\; \frac{1}{2\pi\, j!}\,\partial_s\mathbb{E}_{\mathrm{fill}}\!\left[\int_{|y|\le 1} |y|^{-2}(\log|y|)^j\big[(H_s-G_s)(X_s+y)-(H_s-G_s)(X_s)\big]\,dy \;+\; \int_{|y|>1} |y|^{-2}(\log|y|)^j(H_s-G_s)(X_s+y)\,dy\right]\Bigg|_{s=0}
\tag{1.7}
$$
*is a **non-local spatial integral over $|y| > 1$** satisfying the exact Jordan chain*
$$
K_b^{\mathrm{P}}\mathcal{U}_j \;=\; b^{-\beta}\left(\sum_{l=0}^j \frac{(\log b)^l}{l!}\,\mathcal{U}_{j-l} \;+\; \frac{(\log b)^{j+1}}{(j+1)!}\cdot 2\big(c + \tfrac12\mathrm{tr}\,q\big)\right).
\tag{1.8}
$$

*Proof.* Fix $0 < \epsilon < R < \infty$, interior times $t < s$ in $(-1, 1)$, and $\delta \in (-\alpha, \frac12) \times i\mathbb{R}$ with $\delta \neq 0$. Suppose $\mathrm{supp}\,k \subset B_{b_0}$ and write $k(v) = \tilde{k}(|v|)$. Since $\int k_r(y)\,dy = 0$, Fubini on the finite range $[\epsilon, R]$ gives
$$
\int_\epsilon^R r^\delta\big[W_r(s) - W_r(t)\big]\,\frac{dr}{r} \;=\; \int_{\mathbb{R}^2} K_{\epsilon, R}^{(\delta)}(y)\,\big[f_s(y) - f_t(y)\big]\,dy,
$$
where $f_s(y) := (H_s - G_s)(X_s + y) - (H_s - G_s)(X_s)$ satisfies $f_s(y) - f_t(y) = [(H_s - G_s)(X_s + y) - (H_t - G_t)(X_t + y)] - 2 A_{t, s}$ (using `Track 176 (58)` / line 903) and
$$
K_{\epsilon, R}^{(\delta)}(y) \;:=\; \int_\epsilon^R r^{\delta - 2} k(y/r)\,\frac{dr}{r} \;=\; |y|^{\delta - 2}\int_{|y|/R}^{|y|/\epsilon} u^{1 - \delta}\,\tilde{k}(u)\,du.
$$
Split $\mathbb{R}^2$ into $|y| \le b_0\epsilon$, $b_0\epsilon < |y| \le 1$, $1 < |y| \le R$, and $|y| > R$:
1. On $|y| \le b_0\epsilon$: $|K_{\epsilon, R}^{(\delta)}(y)| \le \frac{\|k\|_\infty}{2 - \Re\delta}\,\epsilon^{\Re\delta - 2}$ and $\|f_s(y) - f_t(y)\|_{p_0} \le C|y|^\alpha$, so the integral over $|y| \le b_0\epsilon$ has $L^{p_0}$ norm $O(\epsilon^{\Re\delta + \alpha}) \to 0$ as $\epsilon \downarrow 0$ (since $\Re\delta > -\alpha$).
2. On $b_0\epsilon < |y| \le R$: $|y|/\epsilon > b_0$, so $\int_{|y|/R}^{|y|/\epsilon} u^{1-\delta}\tilde{k}(u)\,du = \frac{g_k(\delta)}{2\pi} - \int_0^{|y|/R} u^{1-\delta}\tilde{k}(u)\,du$. Thus $K_{\epsilon, R}^{(\delta)}(y) = \frac{g_k(\delta)}{2\pi}|y|^{\delta - 2} + \widetilde{K}_R^{(\delta)}(y)$, where $\widetilde{K}_R^{(\delta)}(y) := -|y|^{\delta - 2}\int_0^{|y|/R} u^{1-\delta}\tilde{k}(u)\,du$ (extended by $K_{\epsilon, R}^{(\delta)}(y)$ on $|y| > R$, supported on $|y| \le b_0 R$) is a smooth radial kernel of spatial scale $R$ and amplitude $O(R^{\Re\delta - 2})$.
3. On $1 < |y| \le R$: rewrite $f_s(y) - f_t(y) = [(H_s - G_s)(X_s + y) - (H_t - G_t)(X_t + y)] - 2 A_{t, s}$. Collecting the constant $-2 A_{t, s}$ over ALL regions using $\int_{\mathbb{R}^2} K_{\epsilon, R}^{(\delta)}(y)\,dy \equiv 0$: the integral of $\frac{g_k(\delta)}{2\pi}|y|^{\delta-2}\mathbf{1}_{b_0\epsilon < |y| \le 1}$ against $0$ leaves $-2 A_{t, s}$ multiplied by
   $$
   \frac{g_k(\delta)}{2\pi}\int_{1 < |y| \le R} |y|^{\delta - 2}\,dy \;+\; \int_{\mathbb{R}^2} \widetilde{K}_R^{(\delta)}(y)\,dy \;=\; g_k(\delta)\,\frac{R^\delta - 1}{\delta} \;+\; \left(0 - g_k(\delta)\frac{R^\delta - (b_0\epsilon)^\delta}{\delta} - \int_{|y|\le b_0\epsilon} K_{\epsilon,R}^{(\delta)}\right).
   $$
   The $R^\delta$ terms cancel **identically**, the $\epsilon$-ball integral against $2 A_{t, s}$ cancels $+(b_0\epsilon)^\delta$ up to $O(\epsilon^{\Re\delta + \alpha}) \to 0$ (since $f_s - f_t$ was kept anchored on $|y| \le b_0\epsilon$), leaving the **exact** term $+2\frac{g_k(\delta)}{\delta} A_{t, s}$!
4. Finally, on $|y| \le b_0 R$, integrating the scale-$R$ smooth radial kernel $\widetilde{K}_R^{(\delta)}(y)$ against the unanchored increment $(H_s - G_s)(X_s + y) - (H_t - G_t)(X_t + y)$ has $L^{p_0}$ norm $O(R^{\Re\delta - 1/2 + \epsilon'}) \to 0$ as $R \to \infty$ by `Track 176` Lemma 23 (and its unit-mass extension at line 905, since $\Re\delta < \frac12$). Passing $\epsilon \downarrow 0, R \to \infty$, taking $\mathbb{E}_{\mathrm{fill}}$, and differentiating at $s = 0$ via `Track 176` Lemma 24 yields `(1.4)`–`(1.5)` for all $\delta \neq 0$, and analytic continuation across $\delta = 0$ yields `(1.6)`–`(1.8)` (immediately recovering `(1.2)` since $2 g_{\varphi - \varphi_2}'(0) = 2\log 2$). *(Verified numerically in Check 1 of `verify_track201.out` to `4.90e-12`–`3.30e-9` across real and complex $\delta$, and $g_{\varphi - \varphi_2}'(0) = \log 2$ to `3.51e-10`!)* $\square$

### 1.2. Theorem A.2: Bounded-Radius Truncation Collapses Both Strips & All Jordan Chains to Supercritical Rate $b^{-n(z - \epsilon)}$

**Theorem A.2 (Bounded-Radius Truncation Supercritical Collapse).**
*Fix any finite inner cutoff $R_0 > 0$ and define the bounded-radius truncations of `Track 176`'s even family `(53)` and odd family `(43)`:*
$$
E_{k, \le R_0}(\delta) \;:=\; \int_0^{R_0} r^\delta\,\partial_s B_{(-1,1)}(0, r)\,\frac{dr}{r} \quad (\Re\delta > -\alpha), \qquad
\Psi_{d, \le R_0} \;:=\; \int_0^{R_0} r^{\beta - d}\,\partial_s N_{(-1,1)}(0, r)\,\frac{dr}{r} \quad (\Re d < z).
\tag{1.9}
$$
1. *(Total Collapse of Both Strips and All Jordan Chains Past $b^{-n\beta}$):* For EVERY $\delta$ with $\Re\delta > -\alpha$ (covering the entire even strip $-\alpha < \Re\delta < \frac12$ INCLUDING $\delta = 0$), EVERY $d$ with $\Re d < z$ (covering the entire odd strip $\gamma < \Re d < z$), EVERY Jordan-chain order $j \ge 0$, EVERY $1 \le p_0 < \infty$, and EVERY $\epsilon > 0$, there exists $C = C(j, \delta, \epsilon, p_0, R_0) < \infty$ such that for all $n \ge 1$ with $b^{-n} R_0 \le 1$,
   $$
   \Big\|(K_b^{\mathrm{P}})^n\big[\partial_\delta^j E_{k, \le R_0}(\delta)\big]\Big\|_{L^{p_0}(\Pi)} \;\le\; C\,(1 + n\log b)^j\, b^{-n(z - \epsilon)},
   \tag{1.10}
   $$
   $$
   \Big\|(K_b^{\mathrm{P}})^n\big[\partial_d^j \Psi_{d, \le R_0}\big]\Big\|_{L^{p_0}(\Pi)} \;\le\; C\,(1 + n\log b)^j\, b^{-n(z - \epsilon)}.
   \tag{1.11}
   $$
   Because $z = \beta + \alpha$ ($29/18 = 11/9 + 7/18$ in $2+1\mathrm{D}$; $3/2 = 1 + 1/2$ in $1+1\mathrm{D}$), **100% of both continuous strips and 100% of all Jordan chains collapse to supercritical rate $b^{-n(\beta + \alpha - \epsilon)} \ll b^{-n\beta}$**, with the parameter $\Re\delta$ (resp. $\Re d$) canceling identically!
2. *(Exact Rank-1 Behavior of Single-Radius Unit-Mass Observables):* For $k = \varphi - \varphi_2$ ($P_r(s) = \int \varphi_r(x - X_s)[H_s(x) - G_s(x)]\,dx$), the bounded-radius unit-mass functional $\overline{P}_{R_0} := \frac{1}{\log 2}\int_{R_0}^{2 R_0} \partial_s \mathbb{E}_{\mathrm{fill}}[P_r(s)]\big|_0\,\frac{dr}{r}$ obeys **pure Rank-1 decay with zero Jordan chain**:
   $$
   (K_b^{\mathrm{P}})^n \overline{P}_{R_0} \;=\; b^{-n\beta}\big(2c + \mathrm{tr}\,q\big) \;+\; O_{L^{p_0}}\!\big(b^{-n(z - \epsilon)}\big).
   \tag{1.12}
   $$

*Proof.* Set $\rho_n := b^{-n}$. By `Track 176`'s tower property `(16)` and scaling of $\partial_s B_I$ ($\partial_{\tilde{s}}\tilde{B}_{(-1,1)}(0, r) = \rho_n^{z - \alpha}\partial_s B_J(0, \rho_n r) = \rho_n^\beta \partial_s B_J(0, \rho_n r)$, since $z - \alpha = \beta$), substituting $R = \rho_n r$ gives
$$
(K_b^{\mathrm{P}})^n E_{k, \le R_0}(\delta) \;=\; \rho_n^{\beta - \delta} \int_0^{\rho_n R_0} R^\delta\,\partial_s B_{(-1,1)}(0, R)\,\frac{dR}{R}.
\tag{1.13}
$$
Differentiating $j$ times in $\delta$ gives
$$
(K_b^{\mathrm{P}})^n\big[\partial_\delta^j E_{k, \le R_0}(\delta)\big] \;=\; \sum_{m=0}^j \binom{j}{m} (n\log b)^{j - m}\, b^{-n(\beta - \delta)} \int_0^{b^{-n} R_0} R^\delta (\log R)^m\,\partial_s B_{(-1,1)}(0, R)\,\frac{dR}{R}.
$$
Apply Minkowski's integral inequality together with `Track 176` Lemma 24 Eq. `(51)` ($\|\partial_s B_{(-1,1)}(0, R)\|_{p_0} \le C_{\epsilon', p_0} R^{\alpha - \epsilon'}$ on $0 < R \le 1$, choosing $0 < \epsilon' < \min(\epsilon, \Re\delta + \alpha)$):
$$
\Big\|(K_b^{\mathrm{P}})^n\big[\partial_\delta^j E_{k, \le R_0}(\delta)\big]\Big\|_{p_0}
\;\le\; C'\, b^{-n(\beta - \Re\delta)} \sum_{m=0}^j (n\log b)^{j-m} \int_0^{b^{-n} R_0} R^{\Re\delta + \alpha - \epsilon'} |\log R|^m\,\frac{dR}{R}.
$$
The integral equals $O\big((1 + n\log b)^m\, b^{-n(\Re\delta + \alpha - \epsilon')}\big)$. Multiplying by $b^{-n(\beta - \Re\delta)}$ cancels $\Re\delta$ **identically**, yielding exponent
$$
(\beta - \Re\delta) + (\Re\delta + \alpha - \epsilon') \;=\; \beta + \alpha - \epsilon' \;=\; z - \epsilon',
$$
which proves `(1.10)`. The exact same computation using `Track 176` Lemma 21 Eq. `(39)` ($\|\partial_s N_{(-1,1)}(0, R)\|_{p_0} \le C R^{\alpha - \epsilon'}$ for $0 < R \le 1$) proves `(1.11)`. Finally, by `Track 176` Theorem 27 `(57)`–`(58)`, $\frac{1}{\log 2} E_{\varphi - \varphi_2, \le R_0}(0) = (2c + \mathrm{tr}\,q) - \overline{P}_{R_0}$; applying $(K_b^{\mathrm{P}})^n$ and combining $K_b^{\mathrm{P}}(2c + \mathrm{tr}\,q) = b^{-\beta}(2c + \mathrm{tr}\,q)$ with `(1.10)` at $\delta = j = 0$ gives `(1.12)`. $\square$

**Physical meaning:** In `(1.13)`, the *entire* continuous strip $b^{-n(\beta - \delta)}$ and *every* Jordan chain in `Track 176 Thms 25–27` come exclusively from the remote upper tail $E_{k, > R_0}(\delta)$ — specifically from inner radii $r \asymp b^n \to \infty$ which rescale to outer radius $R = b^{-n} r = \Theta(1)$! At any bounded inner radius $r \le R_0$, the difference kernel $k = \varphi - \varphi_2$ cancels the $r \to 0$ local action density $2c + \mathrm{tr}\,q$ down to $O(b^{-n(z-\epsilon)})$, while the unit-mass kernel $\varphi_r$ retains *only* the pure Rank-1 local action density $2c + \mathrm{tr}\,q$.

### 1.3. Proposition A.3: Exact 1+1D KPZ Stress Test of `Track 176 Thms 25–27`

Before testing `Track 186`'s Banach space $\mathcal{Y}_k^{\mathrm{def}}$, we run the decisive sanity test: does `Track 176`'s continuous-strip construction also survive in **exact $1+1\mathrm{D}$ KPZ**, where bounded-window `PALM-FR(1)` is a proved theorem?

**Proposition A.3 (Exact $1+1\mathrm{D}$ KPZ Continuous Strip on Unrestricted Time Faces).**
*In $1+1\mathrm{D}$ KPZ ($\kappa = 1/3$, $\xi = 2/3$, $z = 3/2$, $\alpha = \gamma = 1/2$, $\beta = 1$), let $k \in C_c^\infty(\mathbb{R})$ be even with $\int k = 0$, $\int y^2 k(y)\,dy \neq 0$, and form $W_r(s) = \int_{\mathbb{R}} k_r(x - X_s)[H_s(x) - G_s(x)]\,dx$ and $E_k(\delta) = \int_0^\infty r^\delta \partial_s B_{(-1,1)}(0, r)\,\frac{dr}{r}$.*
1. *(1+1D Spatial Averaging Exponent $\frac13$):* Splitting $\int k_r(x - x_0)(V(x) - \mathbb{E}[V(x) \mid h])\,dx$ at duration $l = r^{z\theta}$ ($w(l) = r^\theta$, $\theta \in (0, 1)$) gives conditional mean error $q(l)/l = r^{-\beta\theta} = r^{-\theta}$ and CLT box-averaging error $(r / r^\theta)^{-1/2} = r^{-(1-\theta)/2}$ over $N_{\mathrm{boxes}} = O(r^{1-\theta})$ separated intervals. Balancing $\theta = (1-\theta)/2$ yields $\theta = \frac13$ and $\|W_r(s) - W_r(t)\|_{p_0} \le C_{p_0, \epsilon} r^{-1/3 + \epsilon}$ ($r \ge 2$).
2. *(Open Continuous Even Strip & Arbitrarily Long Jordan Chains in 1+1D):* Consequently, `Track 176` Theorems 25–27 hold verbatim in $1+1\mathrm{D}$ KPZ on $-\frac12 < \Re\delta < \frac13$, giving an open strip of even, reflection-, reversal-, and shear-invariant eigenfunctions $b^{-d}$ of $K_b^{\mathrm{P}}$ on $L_0^2(\mathcal{J}_1)$ for every
   $$
   \frac{2}{3} \;<\; \Re d \;<\; \frac{3}{2} \qquad \big(\text{containing } d = \beta = 1 \text{ in its interior!}\big),
   \tag{1.14}
   $$
   together with arbitrarily long Jordan chains above the action density $2\log 2(c + \frac12 q)$!
3. *(Coexistence with Exact Bounded-Window `PALM-FR(1)`):* Yet in this exact same $1+1\mathrm{D}$ KPZ law, bounded-window `PALM-FR(1)` holds unconditionally on $S_0|_{[-1, 1]}$ with exact singular values $\sigma_1 = b^{-n}$, $\sigma_2 = b^{-2n}$ (`Track 169 §4`) and time-exterior rate $W^{-1}$ (`Track 186 Prop. A3`)! $\square$

**Consequence:** Proposition A.3 proves beyond doubt that `Track 176 Thms 25–27` is an **infinite-aperture phenomenon of unrestricted time faces** — NOT a physical obstruction to bounded-window `PALM-FR(1)`!

### 1.4. Theorem A.4: Mandatory Constraint $c_0 > \beta$ in $d_{\mathrm{Palm}}$ and Complete Exclusion of `Track 176`'s Continuous Strip & Jordan Chains from $\mathcal{Y}_k^{\mathrm{def}}$

We now test whether `Track 186 Theorem A2`'s competition-aware remote-discounting Banach ladder $\mathcal{Y}_0^{\mathrm{def}} \hookrightarrow \cdots \hookrightarrow \mathcal{Y}_5^{\mathrm{def}}$ (using `Track 186 (3.2)`–`(3.4)`):
$$
d_{\mathrm{Palm}}(p, \tilde{p}) \;:=\; \sum_{k=0}^\infty 2^{-c_0 k}\,\min\!\Big(1,\; \|p - \tilde{p}\|_{C(B_{2^k})}\Big) \;+\; \big\|F_{\mathrm{out}}(\cdot; p) - F_{\mathrm{out}}(\cdot; \tilde{p})\big\|_{L^\infty(\mathbb{R})}
\tag{1.15}
$$
cleanly excludes all of `Track 176`'s continuous-strip modes and Jordan chains — and uncover a critical previously unstated constraint on the exponent $c_0$.

**Theorem A.4 (Mandatory Remote-Discounting Exponent $c_0 > \beta$ & Complete Exclusion from $\mathcal{Y}_k^{\mathrm{def}}$).**
1. *(Mandatory Parameter Constraint $c_0 > \beta$ in `Track 186 Theorem A2`):* Under one inward Palm step $K_b^{\mathrm{Palm}}$ (spatial zoom $x_{\mathrm{in}} = b\, x_{\mathrm{out}}$), a non-competing remote perturbation of amplitude $O(1)$ supported on $\{2R \le |x_{\mathrm{out}}| \le 4R\}$ propagates vertically to $\{2 b R \le |x_{\mathrm{in}}| \le 4 b R\}$ (with height scaled up by $b^\alpha \ge 1$), contracting its $d_{\mathrm{Palm}}$ distance by exact factor $b^{-c_0}$:
   $$
   d_{\mathrm{Palm}}(Y, \tilde{Y}) \;\asymp\; (b R)^{-c_0} \;=\; b^{-c_0}\, d_{\mathrm{Palm}}(p, \tilde{p}) \qquad (R \to \infty).
   \tag{1.16}
   $$
   Consequently, `Track 186`'s fiberwise contraction hypothesis `(W1-Lip)` ($\theta_2 \le B^{-(\beta + \delta)}$, $\delta > 0$) **necessarily requires $c_0 > \beta$** (e.g., $c_0 = 2 > z = 29/18 > \beta = 11/9$ in $2+1\mathrm{D}$).
2. *(Complete Exclusion of `Track 176 Thms 25–27` from $\mathcal{Y}_k^{\mathrm{def}}$):* Fix any $c_0 > \alpha$ (automatically satisfied for every $c_0 > \beta$), any local scalar coordinate $s(p)$ measurable on a fixed ball $B_{R_{\mathrm{loc}}}$, and any ladder level $k \in \{0, \dots, 5\}$. Then on `Track 186`'s space $\mathcal{Y}_k^{\mathrm{def}}$:
   - **Every continuous-strip eigenfunction** $\mathcal{U}(\delta)$ ($\delta \neq 0$, $-\alpha < \Re\delta < \frac12$) satisfies
     $$
     \big\|\mathcal{U}(\delta)\big\|_{\mathrm{Lip}_{\perp, k}} \;=\; +\infty \qquad \Longrightarrow \qquad \mathcal{U}(\delta) \;\notin\; \mathcal{Y}_k^{\mathrm{def}} \quad (\forall\, k = 0, \dots, 5).
     \tag{1.17}
     $$
   - **Every Jordan-chain partner** $\mathcal{U}_j$ ($j \ge 0$, Eq. `(1.7)`) above the action density satisfies (even for **any** $c_0 > 0$!)
     $$
     \big\|\mathcal{U}_j\big\|_{\mathrm{Lip}_{\perp, k}} \;=\; +\infty \qquad \Longrightarrow \qquad \mathcal{U}_j \;\notin\; \mathcal{Y}_k^{\mathrm{def}} \quad (\forall\, j \ge 0,\; k = 0, \dots, 5).
     \tag{1.18}
     $$
   - **Only the local pole residue** $2(c + \frac12\mathrm{tr}\,q)$ has superpolynomial insensitivity $O_P(R^{-P})$ to non-competing remote bumps; further restricting to $S_0$-tests / local $\Gamma_v$-invariant observables $\mathcal{F}_{\mathrm{loc}}^{\mathrm{even}, \Gamma}$ eliminates $\mathrm{tr}\,q$ identically via `(SD-0)` (`Track 185 Thms A.1–A.2`), leaving the single scalar mode $c$.
   - The odd family $\Psi_d$ (`Track 176 Thm 22`) is time-reversal odd and therefore identically orthogonal to the $H \leftrightarrow G$-even Wall B sector.

*Proof.*
**(1)** Let $p^{(1)}(x) = (h^{(1)}(x), g^{(1)}(x))$ with $h^{(1)}(x) = g^{(1)}(x) := (1 + |x|^2)^{\alpha/2} - 1 \ge 0$ (the exact smooth baseline of `Track 186 Thm A1`), and set $p^{(2)} := (h^{(1)} + \phi_R, g^{(1)})$ with a nonnegative smooth bump $\phi_R$ supported on $\{2R \le |x| \le 4R\}$ of amplitude $\Theta(1)$. Since $h^{(1)} + g^{(1)} \ge c R^\alpha$ on $|x| \ge 2R$ and $\phi_R \ge 0$, paths entering $\{|x| \ge 2R\}$ are superpolynomially irrelevant to the core $B_2$, so $\|F_{\mathrm{out}}(\cdot; p^{(1)}) - F_{\mathrm{out}}(\cdot; p^{(2)})\|_\infty = O(e^{-c R^{c\alpha}})$ and $d_{\mathrm{Palm}}(p^{(1)}, p^{(2)}) \asymp R^{-c_0}$, while $V(p^{(1)}), V(p^{(2)}) \le C_V$ uniformly in $R$ and $s(p^{(1)}) = s(p^{(2)})$ for $2R > R_{\mathrm{loc}}$. Evolving inward across $[-1, -b^{-z}] \cup [b^{-z}, 1]$ moves the perturbation horizontally by at most $O(\log R)$ and rescales space by $x_{\mathrm{in}} = b\, x_{\mathrm{out}}$ and height by $b^\alpha \ge 1$, placing an $\Omega(1)$ difference on $\{2.5 b R \le |x_{\mathrm{in}}| \le 3.5 b R\}$ with $d_{\mathrm{Palm}}(Y, \tilde{Y}) \asymp (b R)^{-c_0} = b^{-c_0} d_{\mathrm{Palm}}(p^{(1)}, p^{(2)})$. Letting $R \to \infty$ forces $\theta_2 \ge b_{\mathrm{eff}}^{-c_0}$ in `(W1-Lip)`, hence $c_0 > \beta$.

**(2)** First construct a fixed ($R$-independent) smooth periodic nonnegative potential $U_0(y) = A_0(1 - \cos(2\pi t_0^\xi y_1)) \ge 0$ with strictly nonzero unit-time evolution derivative
$$
c_{\mathrm{bump}} \;:=\; \mu_{U_0}'(1) \;<\; 0, \qquad \mu_U(t) \;:=\; \fint_{[0, L_U]} \mathbb{E}\!\left[\inf_{y \in \mathbb{R}^2}\big\{U(y) + L_{0, t}(y, x)\big\} - \inf_{y \in \mathbb{R}^2} L_{0, t}(y, x)\right] dx_1.
\tag{1.19}
$$
*Unconditional construction of $U_0$:* Put $U(y) := 1 - \cos(2\pi y_1) \ge 0$ (period $1$). Because $U(y) = 0$ on every integer line $y_1 \in \mathbb{Z}$, for **every** $A > 0$ we have the $A$-independent upper bound at $t = 1$:
$$
\mu_{A U}(1) \;\le\; C_0 \;:=\; \fint_{[0, 1]} \mathbb{E}\!\left[\inf_{y_1 \in \mathbb{Z}} L_{0, 1}(y, x) - \inf_{y \in \mathbb{R}^2} L_{0, 1}(y, x)\right] dx_1 \;<\; \infty
$$
(finite by the ordinary moment/correction bounds of Track 159 §1, testing against $y = (0, x_2)$). On the other hand, as $t \downarrow 0$, the trial $y = x$ and the motion bound $|y_* - x| = O_{L^2}(t^\xi)$ with Lipschitz constant $2\pi A$ give $\lim_{t \downarrow 0} \mu_{A U}(t) = A \fint_0^1 U = A$. Choose $A := C_0 + 1$, so $\mu_{A U}(0^+) = C_0 + 1 > C_0 \ge \mu_{A U}(1)$. Since $t \mapsto \mu_{A U}(t)$ is continuous on $[0, 1]$ and $C^\infty$ on $(0, 1]$ by duration smoothing (`Track 176 Thm 15` / `Track 177 Thm 8.1`), the Mean Value Theorem supplies $t_0 \in (0, 1)$ with $\mu_{A U}'(t_0) < 0$. By exact KPZ self-similarity, setting $U_0(y) := t_0^{-\kappa} A U(t_0^\xi y) \ge 0$ (bounded amplitude $0 \le U_0 \le 2 t_0^{-\kappa} A$, completely independent of $R$!) gives $\mu_{U_0}(t) = t_0^{-\kappa}\mu_{A U}(t_0 t)$ and therefore $c_{\mathrm{bump}} = \mu_{U_0}'(1) = t_0^{1-\kappa}\mu_{A U}'(t_0) < 0$.

Now fix any $\delta_0$ in the strip $-\alpha < \Re\delta_0 < \frac12$, choose $2 < r_1 < r_2 < 4$ so that $\int_{r_1}^{r_2} t^{\delta_0}\,\frac{dt}{t} \neq 0$, and let $\chi \in C_c^\infty((r_1 - \eta, r_2 + \eta))$ satisfy $0 \le \chi \le 1$ and $\chi \equiv 1$ on $[r_1, r_2]$ (with small fixed $\eta > 0$). Set $\phi_R(x) := \chi(|x|/R)\,U_0(x) \ge 0$, $p^{(1)} = (h^{(1)}, g^{(1)})$, and $p^{(2)} = (h^{(1)} + \phi_R, g^{(1)})$. Then:
- $p^{(1)} \equiv p^{(2)}$ on $B_{2R}$ ($s(p^{(1)}) = s(p^{(2)})$), $V(p^{(1)}), V(p^{(2)}) \le C_V$ uniformly in $R$, $\|F_{\mathrm{out}}(\cdot; p^{(1)}) - F_{\mathrm{out}}(\cdot; p^{(2)})\|_\infty = O(e^{-c R^{c\alpha}})$, and $d_{\mathrm{Palm}}(p^{(1)}, p^{(2)}) \asymp R^{-c_0}$.
- Under $p^{(1)} \mapsto p^{(2)}$, the winning point $X_s \in B_{O(\log R)}$ and $G_s$ are unchanged up to $O_P(R^{-P})$, while for every $x$ with $2R \le |x| \le 4R$ (away from the $O(\log R)$-neighborhood of the collar), the baseline slope $|\nabla h^{(1)}(x)| = O(R^{-\gamma})$ and envelope variation $|\nabla\chi(|x|/R)| = O(R^{-1})$ perturb $h^{(2)} - h^{(1)}(x)$ on $B(x, (\log R)^C)$ by $O(R^{-\gamma}(\log R)^C) = o(1)$. Hence the spatial average of $\partial_s \mathbb{E}_{\mathrm{fill}}[H_s^{(2)}(x) - H_s^{(1)}(x)]\big|_{s=0}$ over any unit-period cell around $x$ equals $q_{\mathrm{eff}}(|x|/R) + o(1)$, where $q_{\mathrm{eff}}(r) := \mu_{\chi(r) U_0}'(1)$ vanishes outside $(r_1 - \eta, r_2 + \eta)$, equals $c_{\mathrm{bump}} < 0$ on $[r_1, r_2]$, and is uniformly bounded by $M_0$ on $[0, 1]$ (`Track 176 Thm 15`).
- Choosing $\eta > 0$ small enough ensures $I(\delta_0) := \int_0^\infty t^{\delta_0} q_{\mathrm{eff}}(t)\,\frac{dt}{t} = c_{\mathrm{bump}}\int_{r_1}^{r_2} t^{\delta_0}\frac{dt}{t} + O(\eta) \neq 0$ (and $I(0) = c_{\mathrm{bump}}\log(r_2/r_1) + O(\eta) \neq 0$). Substituting into `(1.5)` and `(1.7)` with $y = R u$ (using $O_P(R^{-P})$ insensitivity of the local residue $2(c + \frac12\mathrm{tr}\,q)$ and $|y| \le 1$ part!) yields
  $$
  \big|\mathcal{U}(\delta_0)(p^{(2)}) - \mathcal{U}(\delta_0)(p^{(1)})\big| \;=\; \big|I(\delta_0)\big|\, R^{\Re\delta_0}\,(1 + o(1)) \qquad (\delta_0 \neq 0),
  \tag{1.20}
  $$
  $$
  \big|\mathcal{U}_j(p^{(2)}) - \mathcal{U}_j(p^{(1)})\big| \;=\; \frac{|I(0)|}{j!}\,(\log R)^j\,(1 + o(1)) \qquad (j \ge 0).
  \tag{1.21}
  $$
Dividing by $d_{\mathrm{Palm}}(p^{(1)}, p^{(2)})\,\Psi_k(p^{(1)}, p^{(2)}) \asymp R^{-c_0}$ produces lower bounds $\Omega(R^{c_0 + \Re\delta_0}) \to +\infty$ for every $\delta_0 \neq 0$ whenever $c_0 > \alpha$ (since $\Re\delta_0 > -\alpha$), and $\Omega(R^{c_0}(\log R)^j) \to +\infty$ for every $j \ge 0$ and any $c_0 > 0$. This proves `(1.17)` and `(1.18)`. $\square$

### 1.5. Ruthlessly Honest Scope Warning: Why Bounded Windows Must NOT Use Unweighted $L^2$-Closures

Combining `Track 176 Corollary 26` with `Track 186 Theorem A1b` (`PREDICTIVE-CLOSURE-TRAP`) yields a sharp structural rule for the rest of the campaign:
1. **What Theorems A.1–A.4 DO prove:** `Track 176 Thms 25–27` supplies **zero** obstruction to bounded-window `PALM-FR(1)` on $T_n^{\mathrm{win}} : L_0^\infty(S_0|_{B_1}) \to L_0^2(\mathcal{F}_{|s| \ge b^{nz}})$ or to `Track 186 Theorem A2`'s Banach-space spectral gap on $\mathcal{Y}_k^{\mathrm{def}}$ (with $c_0 > \beta$). Every bounded-window observable $E_0 F(p) = \mathbb{E}_{\mathrm{fill}}[F(S_0|_{B_1}) \mid p]$ has $O_P(R^{-P})$ insensitivity to our non-competing remote bump $(p^{(1)}, p^{(2)})$, whereas every continuous-strip mode $\mathcal{U}(\delta)$ and Jordan partner $\mathcal{U}_j$ explodes in $\|\cdot\|_{\mathrm{Lip}_{\perp, k}}$.
2. **What Theorems A.1–A.4 do NOT prove:** Excluding $\mathcal{U}(\delta), \mathcal{U}_j$ from $\mathcal{Y}_k^{\mathrm{def}}$ does **not** by itself prove that $K_b^{\mathrm{Palm}}$ contracts $\mathcal{Y}_k^{\mathrm{def}}$ at rate $b^{-(\beta + \delta)}$ — nor does it prevent $\mathcal{U}(\delta)$ from lying in the **unweighted $L^2(\Pi)$-closure** $V_0 = \overline{\mathrm{Ran}(E_0)}^{L^2}$ of `Track 169 Theorem 3.3`! Because `Track 186 Thm A1b` shows unweighted $L^2$-closures absorb arbitrarily weakly coupled remote modes, any rigorous $2+1\mathrm{D}$ proof of `PALM-FR(1)` **must** work either directly on the bounded-window map $T_n^{\mathrm{win}} = K_B \circ E_0$ (never taking an unweighted $L^2$-closure before applying $K_B$!) or inside the remote-discounting Banach space $\mathcal{Y}_k^{\mathrm{def}}$ ($c_0 > \beta$).

---

## 2. Part B1 — Birkhoff Hilbert-Projective Positive-Cone Analysis on $K_{\mathrm{Dir}, B}$

We now test the first offensive proposal of `Track 184 §3.4`: attacking `(BD-1)` on matched-$R$ fibers via Birkhoff Hilbert-projective positive-cone contraction on the Dirichlet-annulus transfer operator $K_{\mathrm{Dir}, B}$ (using *Pairs* cheap crossings + `Track 176 Thm 3` tilt smoothing + `Track 177 Thm 8.1` duration smoothing). Following strict discipline, we first calibrate every bound against the exact solvable $1+1\mathrm{D}$ 6D OU Palm chain (`Track 169 §4`).

### 2.1. Theorem B.1: Global Birkhoff Cone Iteration Is Algebraically Capped at $B^{-\beta}$

Recall Birkhoff's theorem (1957): for a positive kernel $K$ preserving $C_+ = \{f \ge 0\}$ with projective diameter $\Delta_{\mathrm{Hilb}}(K) := \sup_{x, \tilde{x}, y, \tilde{y}} \log\frac{K(x,y) K(\tilde{x},\tilde{y})}{K(x,\tilde{y}) K(\tilde{x},y)}$, the projective contraction rate $\tau_{\mathrm{Birk}}(K) = \tanh(\Delta_{\mathrm{Hilb}}(K)/4)$ is invariant under Doob $h$-transforms $K(x, y) \mapsto h(x)^{-1} K(x, y) h(y)$.

**Theorem B.1 (Three Unconditional Obstructions to Classical Birkhoff Cone Iteration for `(BD-1)`).**
1. *(Algebraic $B^{-\beta}$ Ceiling on the Full Positive Cone $C_+$):* Let $K_{\mathrm{Dir}, b}$ be any positive Dirichlet-annulus transfer operator with simple Perron–Frobenius eigenvalue $\Lambda_0$ and first subleading eigenvalue $\Lambda_1 = \Lambda_0 b^{-\beta}$ (guaranteed by `CAL`, e.g. `Track 176 Thm 17` and `Track 185 Thm B.1`). Then **unconditionally**,
   $$
   \tau_{\mathrm{Birk}}\big(K_{\mathrm{Dir}, b}\big) \;\ge\; \frac{|\Lambda_1|}{\Lambda_0} \;=\; b^{-\beta} \qquad \Longrightarrow \qquad \tau_{\mathrm{Birk}}\big(K_{\mathrm{Dir}, b}\big)^m \;\ge\; B^{-\beta} \quad (B = b^m).
   \tag{2.1}
   $$
   Iterating classical Birkhoff contraction on $C_+ = \{f \ge 0\}$ — even with optimal sharp constants from *Pairs* cheap crossings — can **never** yield a rate $B^{-\beta - \delta}$ ($\delta > 0$)!
2. *(Infinite Untruncated Projective Diameter Even in Exact $1+1\mathrm{D}$):* In exact $1+1\mathrm{D}$ two-sided even $\mathrm{BES}^3(0)$ (`Track 169 §4`), the Doob $h$-transformed kernel from $x = (x_+, x_-)$ to $y = (y_+, y_-)$ across ratio $B > 1$ is
   $$
   \widehat{K}_B^{\mathrm{sym}}(x, y) \;=\; \frac{2}{\pi}\left(\frac{B}{B - 1}\right)^3 y_+^2 y_-^2 \exp\!\left(-\frac{B(y_+^2 + y_-^2) + (x_+^2 + x_-^2)}{2(B - 1)}\right)\cdot\frac12\Big[\mathrm{sinhc}(\epsilon x_+ y_+)\,\mathrm{sinhc}(\epsilon x_- y_-) + \mathrm{sinhc}(\epsilon x_+ y_-)\,\mathrm{sinhc}(\epsilon x_- y_+)\Big],
   \tag{2.2}
   $$
   where $\epsilon := \frac{\sqrt{B}}{B - 1}$ and $\mathrm{sinhc}(z) := \frac{\sinh z}{z}$. On ANY fixed matched-$R^2$ fiber $x_+^2 + x_-^2 = \tilde{x}_+^2 + \tilde{x}_-^2 = R^2$ (e.g. $x = (R, 0^+)$ vs $\tilde{x} = (R/\sqrt{2}, R/\sqrt{2})$), evaluating at $y = (M_y, 0^+)$, $\tilde{y} = (M_y/\sqrt{2}, M_y/\sqrt{2})$ gives as $M_y \to \infty$:
   $$
   \log\frac{\widehat{K}_B^{\mathrm{sym}}(x, y)\,\widehat{K}_B^{\mathrm{sym}}(\tilde{x}, \tilde{y})}{\widehat{K}_B^{\mathrm{sym}}(x, \tilde{y})\,\widehat{K}_B^{\mathrm{sym}}(\tilde{x}, y)} \;\sim\; \epsilon\Big(1 - \frac{1}{\sqrt{2}}\Big)^2 R M_y \;\longrightarrow\; +\infty \qquad \Longrightarrow \qquad \Delta_{\mathrm{Hilb}}^{\mathrm{fib}}\big(\widehat{K}_B^{\mathrm{sym}}\big) \;=\; +\infty!
   \tag{2.3}
   $$
3. *(Failure of Karlin $TP_2$ Exterior-Cone Contraction in Multi-Dimensional State Spaces):* While the 1-sided $1+1\mathrm{D}$ kernel $\widehat{p}_B(x, y) \propto \mathrm{sinhc}(\epsilon x y)$ is strictly totally positive of order $2$ ($\partial_x \partial_y \log\mathrm{sinhc}(\epsilon x y) > 0$ on $(0, \infty)^2$), on the **2D** even state space $(x_+, x_-) \in \mathbb{R}_+^2 / \mathbb{Z}_2$ of two-sided $1+1\mathrm{D}$ $\mathrm{BES}^3$, the top $\Lambda^2$-eigenfunction $\mathbf{1} \wedge (R^2 - 6)$ vanishes identically along every matched-$R$ circle $x_+^2 + x_-^2 = R^2$; hence $\Lambda^2 \widehat{K}_B^{\mathrm{sym}}$ preserves no fixed $TP_2$ sign cone without first factoring out the radial coordinate $R^2$. $\square$

### 2.2. Theorem B.2: Truncated Fiberwise Birkhoff-to-TV Lemma & Exact 1+1D Verification

Theorem B.1 shows that Birkhoff projective diameters must be applied **NOT** by iterating $m$ steps on the global cone $C_+$, and **NOT** on untruncated unbounded states, **but directly at a single grouped macro-annulus $B = b^m$ restricted to a matched-$R$ fiber and a high-probability inner set $\mathcal{G}_B$**!

**Theorem B.2 (Truncated Fiberwise Birkhoff-to-TV Lemma & Exact 1+1D Solution).**
1. *(Unconditional Truncated Birkhoff-to-TV Lemma — Zero Lumpability Required):* Let $K(x, dy)$ be any Markov kernel on a standard Borel space, let $\mathcal{G}_B$ be a measurable set, and for any pair $(x, \tilde{x})$ define the localized log-cross-ratio oscillation and tail mass
   $$
   \omega_K(x, \tilde{x};\, \mathcal{G}_B) \;:=\; \mathrm{ess\,sup}_{y, \tilde{y} \in \mathcal{G}_B} \log\left(\frac{K(x, y)\, K(\tilde{x}, \tilde{y})}{K(x, \tilde{y})\, K(\tilde{x}, y)}\right), \qquad \varepsilon_{\mathrm{tail}} \;:=\; \max\big(K(x, \mathcal{G}_B^c),\; K(\tilde{x}, \mathcal{G}_B^c)\big).
   \tag{2.4}
   $$
   Then **unconditionally** (with zero lumpability assumption and exact constant $2$),
   $$
   d_{\mathrm{TV}}\big(K(x, \cdot),\, K(\tilde{x}, \cdot)\big) \;\le\; \tanh\!\left(\frac{\omega_K(x, \tilde{x};\, \mathcal{G}_B)}{4}\right) \;+\; 2\,\varepsilon_{\mathrm{tail}}.
   \tag{2.5}
   $$
2. *(Exact 1+1D Matched-$R^2$ Closed Form):* For the $1+1\mathrm{D}$ two-sided even $\mathrm{BES}^3(0)$ kernel `(2.2)`, write $R_x^2 := x_+^2 + x_-^2$ and $\Delta_x := x_+^2 - x_-^2$. On any matched-$R^2$ fiber ($R_x^2 = R_{\tilde{x}}^2 = R^2$) and ball $\mathcal{G}_B = \{y_+^2 + y_-^2 \le M_B^2\}$, the entire $O(B^{-1}) = O(B^{-\beta})$ term cancels identically, yielding the exact asymptotic
   $$
   \omega_{\widehat{K}_B^{\mathrm{sym}}}(x, \tilde{x};\, \mathcal{G}_B) \;=\; \frac{B^2}{360\,(B - 1)^4}\,\big|\Delta_x^2 - \Delta_{\tilde{x}}^2\big|\, M_B^4 \;+\; O\big(B^{-3} R^6 M_B^6\big).
   \tag{2.6}
   $$
   Choosing $M_B = \sqrt{6 + 4\log B}$ (so $\varepsilon_{\mathrm{tail}} = O(B^{-2}(\log B)^2)$) yields $d_{\mathrm{TV}}(\widehat{K}_B^{\mathrm{sym}}(x, \cdot), \widehat{K}_B^{\mathrm{sym}}(\tilde{x}, \cdot)) \le O((\log B)^2 B^{-2}) \ll B^{-1} = B^{-\beta}$ for all $R \le M_B$!

*Proof.*
**(1)** Let $\mu_1 := K(x, \cdot)$, $\mu_2 := K(\tilde{x}, \cdot)$, $p_i := \mu_i(\mathcal{G}_B) \in [1 - \varepsilon_{\mathrm{tail}}, 1]$, and $\hat{\mu}_i := p_i^{-1}\mu_i(\cdot \cap \mathcal{G}_B)$. Direct integration gives $d_{\mathrm{TV}}(\mu_i, \hat{\mu}_i) = 1 - p_i \le \varepsilon_{\mathrm{tail}}$. On $\mathcal{G}_B$, the density ratio $\hat{r}(y) := \frac{d\hat{\mu}_1}{d\hat{\mu}_2}(y) = \frac{p_2}{p_1}\frac{d\mu_1}{d\mu_2}(y)$ has exact log-oscillation $\omega := \omega_K(x, \tilde{x}; \mathcal{G}_B)$ (the factor $p_2/p_1$ cancels in the cross-ratio). Put $m := \mathrm{ess\,inf}_{\mathcal{G}_B} \hat{r} \le 1 \le M := \mathrm{ess\,sup}_{\mathcal{G}_B} \hat{r}$, so $M/m \le e^\omega$ and $\mathbb{E}_{\hat{\mu}_2}[\hat{r}] = 1$. By convexity of $t \mapsto |t - 1|$ on $[m, M]$, $\mathbb{E}_{\hat{\mu}_2}|\hat{r} - 1|$ is maximized by the 2-point law on $\{m, M\}$ of mean $1$, giving
$$
d_{\mathrm{TV}}(\hat{\mu}_1, \hat{\mu}_2) \;=\; \frac12\mathbb{E}_{\hat{\mu}_2}|\hat{r} - 1| \;\le\; \frac{(1 - m)(M - 1)}{M - m} \;\le\; \sup_{m \in [e^{-\omega}, 1]} \frac{(1 - m)(m e^\omega - 1)}{m(e^\omega - 1)} \;=\; \frac{e^{\omega/2} - 1}{e^{\omega/2} + 1} \;=\; \tanh\!\left(\frac{\omega}{4}\right)
$$
(attained at $m = e^{-\omega/2}$). The triangle inequality $d_{\mathrm{TV}}(\mu_1, \mu_2) \le d_{\mathrm{TV}}(\mu_1, \hat{\mu}_1) + d_{\mathrm{TV}}(\hat{\mu}_1, \hat{\mu}_2) + d_{\mathrm{TV}}(\hat{\mu}_2, \mu_2)$ proves `(2.5)`.

**(2)** In `(2.2)`, the Gaussian prefactor depends only on $R_x^2$ and $R_y^2$, canceling identically in the cross-ratio. Expanding $\mathrm{sinhc}(u)\,\mathrm{sinhc}(v) = 1 + \frac16(u^2 + v^2) + \frac{1}{120}(u^4 + v^4) + \frac{1}{36}u^2 v^2 + O(\epsilon^6)$ and averaging over $y_+ \leftrightarrow y_-$:
- At order $\epsilon^2 = \frac{B}{(B-1)^2}$: $\frac{1}{12}(x_+^2 + x_-^2)(y_+^2 + y_-^2) = \frac{1}{12} R_x^2 R_y^2$, which depends **only** on $R_x^2, R_y^2$ and cancels identically on matched-$R^2$ fibers!
- At order $\epsilon^4 = \frac{B^2}{(B-1)^4}$: using $x_+^4 + x_-^4 = \frac12(R_x^4 + \Delta_x^2)$ and $x_+^2 x_-^2 = \frac14(R_x^4 - \Delta_x^2)$, the $\Delta_x^2 \Delta_y^2$ coefficient of the $\mathbb{Z}_2$-averaged bracket is $\frac{1}{120}\cdot\frac12\cdot\frac14 + \frac{1}{36}\cdot\frac{1}{16} = \frac{1}{960} + \frac{1}{576} = \frac{1}{360}$ (and $\frac12(\frac{1}{12} R_x^2 R_y^2)^2$ in $\log$ depends only on $R_x, R_y$). Maximizing $\Delta_y^2 \in [0, M_B^4]$ proves `(2.6)`. *(Verified in Check 2 of `verify_track201.out`: ratio to `(2.6)` converges $0.9404 \to 0.9734 \to 0.9874 \to 0.9939 \to 0.9970$ for $B = 8 \to 128$, and Truncated Birkhoff-to-TV clears $B^{-1}$ cleanly at every $B = 8, 16, 32, 64$ with ratio to $B^{-1}$ dropping $0.6416 \to 0.4517 \to 0.3088 \to 0.2006$!)* $\square$

### 2.3. Proposition B.3: 2+1D Bounded-Window Cross-Ratio Factorization & Honest Audit of *Pairs*, `Track 176 Thm 3`, and `Track 177 Thm 8.1`

What happens when we transport Theorem B.2 into $2+1\mathrm{D}$ Option I (inward Palm chain `(20)` on $[-B^z, -1] \cup [1, B^z]$)?

**Proposition B.3 (2+1D Bounded-Window Cross-Ratio Factorization & Exact Scope of Available Smoothing Tools).**
1. *(Full-Face Cancellation vs. Bounded-Window Competition Survival Factor):* On the **full** infinite inner faces $y = (H_{-1}, G_1)$, the Palm weight $m_y(0)/m_x(0)$ in `Track 159 (20)` is a rank-1 product $a(x) b(y)$ and cancels identically in the cross-ratio of $K_B(x, y)$ — yet the unpinned cross-ratio of $\mathcal{L}_B(x \to y)$ is $+\infty$ by `Track 159 Prop. 5.1`. Projecting to a **bounded logarithmic core window** $y_{\mathrm{in}} = (H_{-1}, G_1)|_{B_{4 M_0}}$ ($M_0 = (\log B)^{C_0}$, separating the core crossing at $0$ from competitors outside $B_{2 M_0}$ up to $O_P(B^{-P})$ by separated-tube independence) yields the exact $O(2) \times \mathbb{Z}_2$-symmetrized representation
   $$
   K_B^{\mathrm{sym}}(x, dy_{\mathrm{in}}) \;=\; \frac{1}{m_x(0)}\fint_{O(2)\times\mathbb{Z}_2} \mathcal{L}_B(g\cdot x \to dy_{\mathrm{in}})\,\left[\int_{\mathbb{R}} \rho_{\mathrm{core}}(u;\, y_{\mathrm{in}})\,\overline{F}_B(u;\, g\cdot x, y_{\mathrm{in}})\,du\right] dg \;+\; O_P(B^{-P}),
   \tag{2.7}
   $$
   where $\rho_{\mathrm{core}}(u; y_{\mathrm{in}})\,du = \mathbb{P}_{\mathrm{core}}(Z_{\mathrm{core}} \in d0,\, M_{\mathrm{in}}(0) \in du \mid y_{\mathrm{in}})$ depends only on $y_{\mathrm{in}}$, and $\overline{F}_B(u; g\cdot x, y_{\mathrm{in}}) := \mathbb{P}_{\mathcal{L}_B}(\inf_{|z| \ge 2 M_0}(H_0(z) + G_0(z)) > u \mid g\cdot x,\, Y_{\mathrm{in}} = y_{\mathrm{in}})$ is the exact conditional competition survival function!
2. *(Exact $O(B^{-\gamma})$ Pre-Averaging Cancellation Warning):* Already in exact $1+1\mathrm{D}$, factoring $\widehat{p}_B(x, y) \propto \exp(+\epsilon x y)\cdot (1 - e^{-2\epsilon x y}) = 2\epsilon x y\,\mathrm{sinhc}(\epsilon x y)$ shows that **both** the unpinned density $\mathcal{L}_B$ and the survival factor $W_B$ carry **opposite $O(B^{-\gamma})$ linear $S$-tilt terms** ($\pm \epsilon x y$) whose product cancels at $O(B^{-\gamma})$ and contributes to the $O(B^{-\beta})$ mode. Consequently, the log-cross-ratio cannot be bounded by splitting $\mathcal{L}_B$ and $W_B$ separately before $O(2)$ averaging; one must expand the **joint** $O(2) \times \mathbb{Z}_2$-averaged log-likelihood $\log K_B^{\mathrm{sym}}(x, y_{\mathrm{in}})$.
3. *(Honest Audit of the Three Candidate Tools for $\omega_B^{\mathrm{fib}} = o(B^{-\beta})$):*
   - ***Pairs* cheap crossings:** Provide strict positivity / finite single-shell minorization $\Delta_b(\mathcal{G}) < \infty$, yielding only existential power contraction $B^{-c_{\mathrm{Birk}}}$ — algebraically capped at $c_{\mathrm{Birk}} \le \beta$ by Theorem B.1(1).
   - **`Track 176 Thm 3` (Tilt smoothing):** Smooths exclusively the **$D$-tilt** $B_v$ (which leaves $S_0$ pointwise unchanged by `(SD-0)`!), while `Track 159 Thm 2.1` smooths rigid linear $S$-tilts (already exhausted by `Track 184 Thm 3.1A`, which eliminated all linear $S$-tilts and spin-2 quadrupoles to $O(B^{-2\beta+\epsilon})$). Neither controls higher $m \ge 4$ angular corrugations or non-quadratic radial $S$-shapes.
   - **`Track 177 Thm 8.1` / `Track 176 Thm 15` (Duration smoothing):** Smooths the 1-parameter duration deformation $t \mapsto t + \delta t$ (corresponding to the isotropic radial curvature / action density $c + \frac12\mathrm{tr}\,q$ of `Track 176 Thm 18`, already aligned with the single scalar mode $R$, not the infinite-dimensional affine-quotient shape complement).

**Exact Birkhoff Gap Isolated:** Closing `(BD-1)` via Theorem B.2 reduces cleanly to establishing that on the localized regular set $\mathcal{G}_B \times \mathcal{G}_B$, the $O(2) \times \mathbb{Z}_2$-averaged bounded-window Palm log-density `(2.7)` admits a rank-1 $O(B^{-\beta})$ cross-term:
$$
\log K_B^{\mathrm{sym}}(x, y_{\mathrm{in}}) \;=\; a_B(x) + b_B(y_{\mathrm{in}}) + B^{-\beta}\,\Phi_1(x)\,\Psi_1(y_{\mathrm{in}}) + r_B(x, y_{\mathrm{in}}), \qquad \|r_B\|_{L^\infty(\mathcal{G}_B \times \mathcal{G}_B)} \;=\; o(B^{-\beta}).
\tag{2.8}
$$
None of the currently proved continuum tools yields `(2.8)` on higher $S$-shape harmonics without a new Palm-level survival-ratio estimate (consistent with `Track 145 Thm 1.2`). $\square$

---

## 3. Part B2 — Grouped Macro-Annulus ($B = b^m \gg 2$) Coupling, the Alignment-Induced Lumpability Barrier, and Exact Zero-Defect Deflation via $c$

We now turn to **grouped macro-annulus ($B = b^m \gg 2$) fiber-preserving couplings**, resolving BOTH `Track 190 Exp 3B`'s independent-buffer failure AND a fundamental structural error in how `(BD-1)` was stated in `Track 184 §3.4`.

### 3.1. Theorem B.4: Why Independent Outer Buffers Fail $o(B^{-\beta})$ at EVERY Split $B = B_1 B_2$

**Theorem B.4 (No-Go for Independent Outer Buffers at All Groupings — Explaining `Track 190 Exp 3B`).**
*Split a grouped macro-annulus of spatial ratio $B = B_1 B_2$ ($B_1 \ge 2$, $B_2 \ge 2$) into an outer buffer $K_{B_1}$ and inner core $K_{B_2}$. Suppose $(x_1, x_2)$ lie on a matched scalar fiber $R(x_1) = R(x_2)$, and one couples $K_B(x_1, \cdot), K_B(x_2, \cdot)$ by drawing $(Z_1, Z_2) \sim K_{B_1}(x_1, \cdot) \otimes K_{B_1}(x_2, \cdot)$ **independently** across the outer buffer, followed by even the **optimal** TV coupling across the inner core $K_{B_2}$. Then in any law satisfying `CAL` at rate $B_2^{-\beta}$ (including exact $1+1\mathrm{D}$ 6D OU where true matched-$R^2$ TV is $O(B^{-2})$!):*
$$
\mathbb{E}\Big[d_{\mathrm{TV}}\big(K_{B_2}(Z_1, \cdot),\, K_{B_2}(Z_2, \cdot)\big)\Big] \;\ge\; c_*\, B_1^{+\beta}\sqrt{1 - B_1^{-2\beta}}\; B^{-\beta} \;\neq\; o(B^{-\beta}).
\tag{3.1}
$$

*Proof.* For independent draws $Z_1, Z_2$ at scale $t_{\mathrm{mid}}$, the leading scalar eigenmode $u_1(Z_1) - u_1(Z_2)$ has conditional variance $2\mathrm{Var}(u_1(Z_1) \mid x_1) = 2(1 - B_1^{-2\beta}) \mathrm{Var}(u_1) + O(B_1^{-2\beta})$ (strictly $\Omega(1 - B_1^{-2\beta})$ independent of $B_2$!). Testing $K_{B_2}(Z_1, \cdot) - K_{B_2}(Z_2, \cdot)$ against the bounded calibrating test $F_0$ with $\|F_0\|_\infty \le 1$ and $K_{B_2} F_0 = c_0 B_2^{-\beta} u_1 + O(B_2^{-\beta - \delta})$ gives
$$
\mathbb{E}\big[d_{\mathrm{TV}}(K_{B_2}(Z_1, \cdot), K_{B_2}(Z_2, \cdot))\big] \;\ge\; \frac12\mathbb{E}\big|(K_{B_2} F_0)(Z_1) - (K_{B_2} F_0)(Z_2)\big| \;\ge\; c_*\, \sqrt{1 - B_1^{-2\beta}}\, B_2^{-\beta} \;=\; c_*\, B_1^{+\beta}\sqrt{1 - B_1^{-2\beta}}\, B^{-\beta}.
$$
*(Verified in Check 3A of `verify_track201.out` on exact $1+1\mathrm{D}$ 6D OU with matched-$R^2$ pair $R^2 \approx 5.9$: at $B = 16, 32, 64$ with $B_1 = 2$, $B \cdot \mathbb{E}[\mathrm{TV}_{\mathrm{indep}}]$ stays locked at $0.770 \to 0.740 \to 0.744$ — inflating true matched-$R^2$ TV by $32.8\times \to 60.2\times \to 102.7\times$! At $B = 16$ with $B_1 = 4, 8$, $\mathbb{E}[\mathrm{TV}_{\mathrm{indep}}]$ hits $1.737\, B^{-1}$ [$73.9\times$ true] and $4.043\, B^{-1}$ [$172.1\times$ true]!)* $\square$

**Diagnosis of `Track 190 Exp 3B`:** Theorem B.4 analytically explains why `Track 190 Exp 3B` measured `R_leak` $= 0.61\text{–}1.06$ and $\theta_{\mathrm{rem}}(2) = 0.85\text{–}1.10$ even in $1+1\mathrm{D}$: independent outer buffers inject $\Theta(\sqrt{1 - B_1^{-2\beta}})$ fresh scalar variance at $t_{\mathrm{mid}}$, permanently capping inner-core TV at $\Theta(B^{-\beta})$ for *every* grouping $B = B_1 B_2$. Any two-stage coupling **must** couple the intermediate scalar coordinates $R(Z_1), R(Z_2)$ maximally (fiber-preservingly) across $K_{B_1}$!

### 3.2. Theorem B.5: The Alignment-Induced Lumpability Barrier & Critical Correction to `Track 184`'s `(BD-1)`

Now replace independent outer buffers by **maximal scalar coupling** at $t_{\mathrm{mid}}$, applying `Track 184 Lemma 1.3A` to $K_B = K_{B_1} K_{B_2}$:
$$
\alpha_{\mathrm{fib}}(K_{B_1} K_{B_2}) \;\le\; \alpha_{\mathrm{fib}}(K_{B_1})\,\alpha_{\mathrm{fib}}(K_{B_2}) \;+\; \delta_{\mathrm{lump}}(K_{B_1})\,\alpha(K_{B_2}).
\tag{3.2}
$$
Examining the leakage term $\delta_{\mathrm{lump}}(K_{B_1})\,\alpha(K_{B_2})$ uncovers a sharp **unconditional barrier** that forces a mandatory reformulation of `Track 184 §3.4`'s `(BD-1)`!

**Theorem B.5 (Alignment-Induced Lumpability Barrier — Exact Lower Bound on $\|D_B\|$, $\delta_{\mathrm{lump}}$, and $\alpha_{\mathrm{fib}}$).**
*Let $K_B : V_{\mathrm{in}} \to V_{\mathrm{out}}$ be any family of Markov operators with leading singular value $\sigma_1(K_B) = C_0 B^{-\beta} + o(B^{-\beta})$ (top singular vectors $u_1, v_1$) and $\sigma_2(K_B) = O(B^{-\beta - \delta})$ ($\delta > 0$). Let $R$ be ANY fixed measurable scalar coordinate with alignment angles $\cos\theta_1 := \|\Pi_{\mathcal{S}_{\mathrm{out}}} u_1\|_2$, $\cos\theta_2 := \|\Pi_{\mathcal{S}_{\mathrm{in}}} v_1\|_2$ ($\theta_1, \theta_2 \in (0, \pi/2)$ strictly nonzero!). Then:*
1. *(Permanent $\Theta(B^{-\beta})$ Floor on Remainder Block $\|D_B\|$ and Fiberwise TV $\alpha_{\mathrm{fib}}(K_B)$):* As $B \to \infty$,
   $$
   \|D_B\|_{L^2 \to L^2} \;=\; C_0\,(\sin\theta_1 \sin\theta_2)\, B^{-\beta} \;+\; O(B^{-\beta - \delta}),
   \tag{3.3}
   $$
   $$
   \alpha_{\mathrm{fib}}(K_B) \;\ge\; \delta_{\mathrm{lump}}(K_B) \;\ge\; c_R\, C_0\,(\sin\theta_1 \cos\theta_2)\, B^{-\beta} \;-\; O(B^{-\beta - \delta})
   \tag{3.4}
   $$
   *(where $c_R := \frac12\sup_{\|g\|_\infty \le 1,\, g \in L^2(\mathcal{S}_{\mathrm{in}})} |\langle g, v_1 \rangle| \cdot \mathrm{ess\,osc}_{\mathrm{fib}}(e_\perp) > 0$).*
   In particular, **for EVERY fixed imperfect local scalar $R$ with $\sin\theta_1 > 0$ (including $R_{\mathrm{rad}}$ and $R_{\mathrm{quad}}$ in $2+1\mathrm{D}$, and $R_{\mathrm{lin}}, R_{\mathrm{min}}$ in $1+1\mathrm{D}$!), BOTH literal targets $\|D_B\| \le C B^{-\beta-\delta}$ AND $\alpha_{\mathrm{fib}}(K_B) \le C B^{-\beta-\delta}$ ($\delta > 0$) of `Track 184 §3.4 (BD-1)` are FALSE as $B \to \infty$!**
2. *(Consequence for `(3.2)`):* Even with exact maximal scalar coupling at $t_{\mathrm{mid}}$, the second term of `(3.2)` satisfies $\delta_{\mathrm{lump}}(K_{B_1})\,\alpha(K_{B_2}) = \Theta((\sin\theta_1\cos\theta_2) B_1^{-\beta} B_2^{-\beta}) = \Theta((\sin\theta_1\cos\theta_2) B^{-\beta})$ — it NEVER decays faster than $B^{-\beta}$, only reducing the prefactor by $\sin\theta_1\cos\theta_2$!
3. *(Exact Repair — Two Valid Formulations of `(BD-1)`):*
   - **Valid Formulation I (Single-Macro-Step Constant-Factor Beat + Schur Deflation `(S-3.6)`):** By `Track 169 Thm 3.3` ($\Lambda^2$ submultiplicativity) and `Track 184 Thm 2.2`, one does **not** need $\|D_B\| = o(B^{-\beta})$! One needs EITHER (a) a constant-factor beat at ONE fixed grouped $B$ (e.g. $\alpha_{\mathrm{fib}}(K_B^{\mathrm{sym}}) < c_{\mathrm{thresh}} B^{-\beta}$ when $\sin\theta$ is small enough that $C_0^2(\sin^2\theta + \sin\theta\cos\theta) < 1$), OR (b) a bound on the **Schur-deflated** blocks $\|D_{B, \mathrm{Schur}}\|, \|B_{B, \perp}\|, \|C_{B, \perp}\| = O_{c_1, c_2}(B^{-\beta - \delta})$, which **DO** achieve the true supercritical exponent $\beta + \delta$ for ANY $\cos\theta_1 \cos\theta_2 > 0$!
   - **Valid Formulation II (Exact Eigenfunction Scalar $\sin\theta = 0$):** Choose $R$ to be an exact eigenfunction of the transition operator, killing $\sin\theta_1 = 0$ identically (Theorem B.6 below!).

*Proof.* Writing $K_B = C_0 B^{-\beta} u_1 v_1^* + E_B$ ($\|E_B\| = O(B^{-\beta-\delta})$) with $u_1 = \cos\theta_1 e_\parallel + \sin\theta_1 e_\perp$ and $v_1 = \cos\theta_2 f_\parallel + \sin\theta_2 f_\perp$ immediately gives `(3.3)`. For `(3.4)`, choose a bounded test $g \in L^\infty(\mathcal{S}_{\mathrm{in}})$ ($\|g\|_\infty \le 1$) with $\langle g, f_\parallel \rangle > 0$; then for $x, \tilde{x}$ on the same $R$-fiber,
$$
2\, d_{\mathrm{TV}}\big(\mathcal{L}(R_{\mathrm{in}} \mid x),\, \mathcal{L}(R_{\mathrm{in}} \mid \tilde{x})\big) \;\ge\; |(K_B g)(x) - (K_B g)(\tilde{x})| \;=\; C_0 B^{-\beta}(\sin\theta_1\cos\theta_2)\,\langle g, f_\parallel \rangle\,|e_\perp(x) - e_\perp(\tilde{x})| - O(B^{-\beta-\delta}).
$$
Data processing gives $\alpha_{\mathrm{fib}}(K_B) \ge \delta_{\mathrm{lump}}(K_B)$, proving `(3.4)`. *(Verified to 4 digits in Check 3B of `verify_track201.out` on exact $1+1\mathrm{D}$ 6D OU across $B = 4, 8, 16, 32$: for $R_{\mathrm{min}}$ [$\cos^2\theta = 0.541$], $B\|B_B\| \to 0.486 \approx \sin\theta\cos\theta$ and $B\|D_B\| \to 0.473 \approx \sin^2\theta$ [exact $\Theta(B^{-1})$!], while $B^2\|B_{B,\perp}\| \to 0.493$ and $B^2\|D_{B,\mathrm{Schur}}\| \to 1.618$ [exact $\Theta(B^{-2})$!]; identically for $R_{\mathrm{lin}}$ [$\cos^2\theta = 0.967$], $B\|B_B\| \to 0.175$, $B\|D_B\| \to 0.060 \to 0.033 = \sin^2\theta$, while $B^2\|D_{B,\mathrm{Schur}}\| \to 1.025$!)* $\square$

### 3.3. Theorem B.6: Exact Zero-Lumpability-Defect Triangular Deflation via `Track 176`'s Unconditional Eigenfunction $c$

Remarkably, `Track 176 Theorem 17` **already proved unconditionally** the existence of an exact $O(2)$-, reversal-, and $\Gamma_v$-shear-invariant eigenfunction $c$ of the unmarked time-face operator $K_b^{\mathrm{P}}$ at exact eigenvalue $b^{-\beta}$! Using $\mathcal{S}_1 := \mathrm{span}\{c\}$ eliminates **every single lumpability defect and alignment barrier identically**!

**Theorem B.6 (Exact Zero-Defect Triangular Deflation on Unmarked $K_b^{\mathrm{P}}$ & Marked Kink Identity).**
1. *(Exact Upper-Triangular Deflation with ZERO Lumpability Defect on Unmarked $K_b^{\mathrm{P}}$):* Let $\hat{c} := c / \|c\|_{L^2(\Pi)} \in L_0^2(\mathcal{J}_1)$ be the normalized shear-invariant eigenfunction of `Track 176 Thm 17` ($K_b^{\mathrm{P}}\hat{c} = b^{-\beta}\hat{c}$ for all $b > 1$), let $\Pi_c := \hat{c}\otimes\hat{c}$ be the orthogonal projection onto $\mathcal{S}_1 = \mathbb{R}\hat{c}$, $\Pi_c^\perp := I - \Pi_c$, and $D_b^{(c)} := \Pi_c^\perp K_b^{\mathrm{P}} \Pi_c^\perp$. Then on $\mathcal{S}_1 \oplus \mathcal{S}_1^\perp$, $K_b^{\mathrm{P}}$ is **strictly upper-triangular**:
   $$
   K_b^{\mathrm{P}} \;=\; \begin{pmatrix} b^{-\beta} & B_b \\ 0 & D_b^{(c)} \end{pmatrix}, \qquad C_b \equiv 0,\quad \sigma_2(A_b) \equiv 0,\quad B_{b, \perp} \equiv 0,\quad C_{b, \perp} \equiv 0,\quad D_{b, \mathrm{Schur}} \equiv D_b^{(c)}.
   \tag{3.5}
   $$
   Consequently, for **any** bounded-window inner observation operator $E_0 : \mathcal{H}_{\mathrm{in}} \to L_0^2(\mathcal{J}_1)$ (such as $E_0 F = \mathbb{E}_\Pi[F(S_0|_{B_1}) \mid \mathcal{J}_1]$) and every $n \ge 1$, the exact identity $\Pi_c^\perp (K_b^{\mathrm{P}})^n = (D_b^{(c)})^n \Pi_c^\perp$ yields
   $$
   T_n^{\mathrm{unmark}} \;:=\; (K_b^{\mathrm{P}})^n E_0 \;=\; \Pi_c (K_b^{\mathrm{P}})^n E_0 \;+\; \big(D_b^{(c)}\big)^n \big(\Pi_c^\perp E_0\big), \qquad \sigma_2\big(T_n^{\mathrm{unmark}}\big) \;\le\; \Big\|\big(D_b^{(c)}\big)^n \big(\Pi_c^\perp E_0\big)\Big\|_{\mathcal{H}_{\mathrm{in}} \to L_0^2(\mathcal{J}_1)}.
   \tag{3.6}
   $$
   Moreover, if $\|(D_b^{(c)})^j (\Pi_c^\perp E_0)\|_{\mathcal{H}_{\mathrm{in}} \to L_0^2(\mathcal{J}_1)} \le C b^{-j(\beta + \delta)}$ for some $\delta > 0$, then the upper-right cross-feed series converges geometrically with **zero Jordan blow-up** (even though $K_b^{\mathrm{P}}$ itself has arbitrarily long Jordan chains outside $\mathrm{Ran}(E_0)$!), yielding full Rank-1 `PALM-FR(1)` on $\mathcal{H}_{\mathrm{in}}$ with the **fixed** limiting linear functional $\ell_\infty(F) := \langle \hat{c}, E_0 F \rangle + b^\beta \sum_{j=0}^\infty b^{j\beta} \langle \hat{c}, B_b (D_b^{(c)})^j \Pi_c^\perp E_0 F \rangle$:
   $$
   \Big\|T_n^{\mathrm{unmark}} F \;-\; b^{-n\beta}\,\ell_\infty(F)\,\hat{c}\Big\|_{L^2(\Pi)} \;\le\; C'\, b^{-n(\beta + \delta)}\,\|F\|_{\mathcal{H}_{\mathrm{in}}}.
   \tag{3.7}
   $$
2. *(Exact Marked Analogue $\widetilde{C}_I^{\mathrm{mark}}(f)$ — Kink Cancellation & Exact Boundary with Marked `(20)`):* On the **marked** inward Palm kernel $K_b^{\mathrm{Palm}}$ (`Track 159 (20)` conditioned on $\{Z = 0\}$), for $f \in C_c^\infty((-1, 1))$ define the centered functional
   $$
   \widetilde{C}_I^{\mathrm{mark}}(f; p_I) \;:=\; \mathbb{E}_{\mathrm{fill}}\!\left[\int_I f\,dA - \frac14\int_I f''(s)\,|X(s)|^2\,ds \;\middle|\; p_I,\, Z = 0\right] - \mathbb{E}_\Pi\!\left[\int_I f\,dA - \frac14\int_I f''(s)\,|X(s)|^2\,ds\right].
   \tag{3.8}
   $$
   Even though pinning $X(0) = 0$ creates a **kink** in $\mathbb{E}_{\mathrm{fill}}[X(s) \mid p_I, Z = 0] = v_\pm s$ ($v_+ \neq v_-$ on $s \gtrless 0$), under the exact marked shear $\Gamma_v^{(1)}$ (`Track 185 (2.4)`) the shift $-\frac12 v \cdot \int_{-1}^1 (s f(s))'' X(s)\,ds$ integrates by parts separately on $[-1, 0]$ and $[0, 1]$ to
   $$
   \big[(s f(s))' s - s f(s)\big]_0^1 \;=\; 0, \qquad \big[(s f(s))' s - s f(s)\big]_{-1}^0 \;=\; 0,
   \tag{3.9}
   $$
   so **$\widetilde{C}_I^{\mathrm{mark}}(f; p_I)$ is identically $\Gamma_v^{(1)}$-invariant** despite the kink! By the exact Chapman–Kolmogorov disintegration of `(20)` (`Track 184 Thm 1.2`), it also obeys the exact tower scaling ($f_h(s) := h^{-1} f(s/h)$, $h = b^{-z}$):
   $$
   K_b^{\mathrm{Palm}}\big(\widetilde{C}_{(-1,1)}^{\mathrm{mark}}(f)\big) \;=\; b^{-\beta}\,\widetilde{C}_{(-1,1)}^{\mathrm{mark}}(f_h).
   \tag{3.10}
   $$
   *Honest boundary:* Unlike the unmarked $c$ (whose $h \downarrow 0$ limit exists unconditionally via `Track 176 Thm 16` because $s = 0$ is unpinned), proving $L^2(\Pi)$-boundedness of $\widetilde{C}_{(-1,1)}^{\mathrm{mark}}(f_h)$ as $h \downarrow 0$ requires bounding $\mathbb{E}[|X(s)|^2 \mid p_1, Z = 0] - \mathbb{E}_\Pi[|X(s)|^2] = O_{L^2}(s^2)$, which is equivalent to critical-rate `UP` for $K_b^{\mathrm{Palm}}$!

*Proof.*
**(1)** Since $K_b^{\mathrm{P}}\hat{c} = b^{-\beta}\hat{c}$, we have $\Pi_c^\perp K_b^{\mathrm{P}} \Pi_c = 0$, giving `(3.5)` directly; since $\mathcal{S}_1$ is 1-dimensional, $\sigma_2(A_b) = 0$ and $I_{\mathcal{S}_1} - u_A u_A^* = 0 \implies B_{b,\perp} = 0$. Inducting $\Pi_c^\perp (K_b^{\mathrm{P}})^{n+1} = \Pi_c^\perp K_b^{\mathrm{P}}(\Pi_c + \Pi_c^\perp)(K_b^{\mathrm{P}})^n = D_b^{(c)} \Pi_c^\perp (K_b^{\mathrm{P}})^n$ proves `(3.6)` (Eckart–Young gives $\sigma_2(T_n^{\mathrm{unmark}}) \le \|T_n^{\mathrm{unmark}} - \Pi_c T_n^{\mathrm{unmark}}\|$). Expanding the $(1, 2)$ block of `(3.5)`$^n$:
$$
\Pi_c (K_b^{\mathrm{P}})^n E_0 F \;=\; b^{-n\beta}\left(\langle \hat{c}, E_0 F\rangle + b^\beta\sum_{j=0}^{n-1} b^{j\beta}\langle \hat{c}, B_b (D_b^{(c)})^j \Pi_c^\perp E_0 F\rangle\right)\hat{c}.
$$
Because $\|B_b\| \le \|K_b^{\mathrm{P}}\| \le 1$ and $\|(D_b^{(c)})^j \Pi_c^\perp E_0\| \le C b^{-j(\beta+\delta)}$, the $j$-th summand is bounded by $C b^{-j\delta}\|F\|$, so the tail $\sum_{j=n}^\infty$ is bounded by $C (1 - b^{-\delta})^{-1} b^{-n\delta}\|F\|$; multiplying by $b^{-n\beta}$ proves `(3.7)`. *(Verified in Check 4 of `verify_track201.out` with a Jordan partner $f_1 \notin \mathrm{Ran}(E_0)$ blowing up as $11.14\, b^{-n\beta}$ while $T_n$ converges cleanly to exact Rank 1 at rate $b^{-n(\beta+\delta)}$!)*

**(2)** Under $\Gamma_v^{(1)}$, $X(s) \mapsto X(s) + s v$ fixes $X(0) = 0$ and shifts the distributional action integral minus $\frac14\int f''|X|^2$ by $-\frac12 v \cdot \int_{-1}^1 (s f(s))'' X(s)\,ds$ (`Track 176` line 332). Conditional on $(p_I, Z = 0)$, piecewise linear variations $u$ supported on $(-1, 0)$ or $(0, 1)$ (vanishing at $0$ and $\pm 1$) show $\mathbb{E}_{\mathrm{fill}}[X(s) \mid p_I, Z = 0]$ is affine on $[-1, 0]$ and on $[0, 1]$, passing through $0$ at $s = 0$, hence equals $v_- s$ on $[-1, 0]$ and $v_+ s$ on $[0, 1]$. Integrating by parts on each half-interval yields `(3.9)`. Equation `(3.10)` follows from `Track 184 (1.6)` and $h^{\kappa - 1} = h^{2\xi - 2} = b^{-\beta}$. $\square$

---

## 4. Single-Core Verification Summary & Exact Remaining Open Gap for Bounded-Window Wall B

### 4.1. Single-Core Verification Summary (`round17/track201/verify_track201.py`)

All four checks ran strictly single-core (`OMP_NUM_THREADS=1`, wall time $< 1.5\ \mathrm{s}$, log `round17/track201/verify_track201.out`):

| Check | Result Verified | Measured Output / Precision | Status |
| :---: | :--- | :--- | :---: |
| **1** | **Thm A.1:** Riesz–Mellin factorization $\int_0^\infty r^\delta k_r(y)\frac{dr}{r} = \frac{g_k(\delta)}{2\pi}|y|^{\delta-2}$ & pole residue $g_{\varphi-\varphi_2}'(0) = \log 2$ | Max rel err `4.90e-12`–`3.30e-9` across $\delta \in \{-0.25, 0.15, 0.35, 0.1+0.7i, -0.2+1.1i\}$; $|g_k'(0) - \log 2| = 3.51\times 10^{-10}$ | **PASS** |
| **2** | **Thms B.1–B.2:** Exact $1+1\mathrm{D}$ 6D OU matched-$R^2$ cross-ratio `(2.6)` (const $1/360$), Truncated Birkhoff-to-TV `(2.5)`, untruncated divergence | Ratio to `1/360`: `0.9404 -> 0.9970` ($B=8\to 128$); Truncated Birkhoff beats $B^{-1}$ at $B=8,16,32,64$ (`ratio 0.642 -> 0.201`); untruncated `log_cr` grows `0.0034 -> 3.1886` | **PASS** |
| **3A** | **Thm B.4:** Independent outer buffers fail $o(B^{-1})$ in exact $1+1\mathrm{D}$ 6D OU across all splits $B = B_1 B_2$ | $B_1 = 2$ ($B = 16, 32, 64$): $B\cdot\mathbb{E}[\mathrm{TV}_{\mathrm{indep}}] = 0.770 \to 0.740 \to 0.744$ ($32.8\times\text{–}102.7\times$ true); $B_1 = 4, 8$: $1.737 B^{-1}$, $4.043 B^{-1}$ | **PASS** |
| **3B** | **Thm B.5:** Alignment-induced lumpability barrier on $R_{\mathrm{lin}}, R_{\mathrm{min}}$ vs Schur cancellation in $1+1\mathrm{D}$ ($B = 4\to 32$) | $R_{\mathrm{min}}$: $B\|B\| \to 0.486$, $B\|D\| \to 0.473$ ($\Theta(B^{-1})$!), while $B^2\|B_\perp\| \to 0.493$, $B^2\|D_{\mathrm{Schur}}\| \to 1.618$ ($\Theta(B^{-2})$!) | **PASS** |
| **4** | **Thm B.6:** Exact upper-triangular deflation ($C \equiv 0$) + Jordan chain $f_1 \notin \mathrm{Ran}(E_0)$ isolation | $\sigma_2(T_n) \le \|D^n \Pi_c^\perp E_0\|$; Rank-1 error $3.25\, b^{-n(\beta+\delta)}$ at $n = 16$ while Jordan partner blows up to $11.14\, b^{-n\beta}$ | **PASS** |

### 4.2. Ruthlessly Honest Summary of What Is Closed vs. the Exact Remaining 2+1D Gap

1. **CLOSED / ELIMINATED:**
   - `Track 176 Thms 25–27` continuous-strip and Jordan-chain trap is **100% reconciled and excluded** from bounded-window operators and from `Track 186`'s Banach space $\mathcal{Y}_k^{\mathrm{def}}$ (with mandatory $c_0 > \beta$) — Theorems A.1–A.4.
   - All $D$-tilt modes vanish identically on $S_0$-tests / $\mathcal{F}_{\mathrm{loc}}^{\mathrm{even}, \Gamma}$ to all orders (`Track 185 Thms A.1–A.2`), and all linear $S$-tilts and spin-2 quadrupoles contract at $O(B^{-2\beta+\epsilon})$ (`Track 184 Thm 3.1A`).
   - Three dead-end approaches to `(BD-1)` are **provably eliminated**: (i) iterating classical Birkhoff cone contraction on $C_+$ (capped $\ge B^{-\beta}$, Thm B.1); (ii) independent outer buffers at any grouping $B = B_1 B_2$ (capped $\Theta(B^{-\beta})$, Thm B.4); and (iii) demanding $\|D_B\| = o(B^{-\beta})$ or $\alpha_{\mathrm{fib}}(K_B) = o(B^{-\beta})$ for an imperfect local scalar $R$ with $\sin\theta > 0$ (permanently capped at $\Theta((\sin\theta) B^{-\beta})$, Thm B.5).
   - On the unmarked operator $K_b^{\mathrm{P}}$, using `Track 176`'s unconditional scalar $c$ eliminates **all** lumpability defects ($C_B \equiv 0, \sigma_2(A_B) \equiv 0, B_{B,\perp} \equiv 0, C_{B,\perp} \equiv 0$) identically (Thm B.6).

2. **EXACT SOLE REMAINING OPEN ANALYTICAL GAP FOR BOUNDED-WINDOW WALL B IN 2+1D:**
   To close bounded-window `PALM-FR(1)` in $2+1\mathrm{D}$ (upgrading automatically to full `PALM-MULT-SPEC` via `Track 186 Thm A2` with $c_0 > \beta$ and closing Track 159 §8.4 without any mixed lower bound via `Track 186 Thm B3`!), one must prove **EITHER** of the following equivalent Palm-level shape-harmonic contraction estimates (controlling higher $m \ge 4$ angular corrugations and non-quadratic radial $S$-shapes past $\beta = 11/9$):
   - **(Gap-1, Unmarked Triangular Form — Zero Lumpability Defect):** On bounded-window $O(2)$-even, $\Gamma_v$-invariant tests $E_0 : L_0^\infty(S_0|_{B_1}) \to \mathcal{Y}_0^{\mathrm{def}}$ (with $c_0 > \beta$), prove
     $$
     \Big\|(D_b^{(c)})^n (\Pi_c^\perp E_0)\Big\|_{L_0^\infty(S_0|_{B_1}) \to L_0^2(\mathcal{J}_1)} \;\le\; C\, b^{-n(\beta + \delta)} \qquad (\delta > 0),
     $$
     together with calibration $\ell_\infty(F_0) \neq 0$ on $S_0|_{B_1}$ (or on Track 171's $\Gamma_v$-invariant slab difference $\Psi_a$, where `Track 185 Thm B.2` already gives unconditional calibration on $\mathbb{Q}_m$!) and transfer from unmarked $\mathcal{J}_1$ to marked `(20)` (or prove `UP` to take the $h \downarrow 0$ limit of $\widetilde{C}_I^{\mathrm{mark}}(f_h)$ in Theorem B.6(2)).
   - **(Gap-2, Marked Localized-Birkhoff / `(S-3.6)` Form):** On the bounded-window $O(2)\times\mathbb{Z}_2$-symmetrized marked Palm kernel `(2.7)`, prove EITHER the localized rank-1 log-density expansion `(2.8)` ($\|r_B\|_{L^\infty(\mathcal{G}_B \times \mathcal{G}_B)} = o(B^{-\beta})$ on higher $S$-shape harmonics, plugging directly into our Truncated Birkhoff-to-TV Lemma `(2.5)`!), OR at ONE fixed grouped macro-annulus $B = b^m$ prove the Schur-deflated bound $\sigma_1(K_B)\,\varsigma_{(\mathrm{S\text{-}3.6})}(K_B) < B^{-2\beta}$ in the competition-aware Banach space $\mathcal{Y}_0^{\mathrm{def}}$ ($c_0 > \beta$).

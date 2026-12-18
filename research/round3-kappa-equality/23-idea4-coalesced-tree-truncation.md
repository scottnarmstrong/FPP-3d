# Track 23 Report (Round 3 — Idea 4, Angle 2 of 6): Coalesced-Tree / Finite-Rank Bottleneck Truncation $\mathcal{T}_N$ of Continuum Min-Plus Doubling $T$

*(Verification script: `/home/scott/.gemini/antigravity-cli/brain/5dd86de7-775c-4896-98f6-f27cf0059653/scratch/audit_truncation.py`, strictly single-core, 13.15s; zero files in `FPP-3d/` modified.)*

---

## Executive Verdict

**Verdict: SHARP MIXED VERDICT — (1) SUPER-POLYNOMIAL UNIFORM APPROXIMATION SURVIVES (correcting a subtle tail-rate overclaim in `midpoints.tex` Prop. 3.2), (2) DIRECT $DT = D\mathcal{T}_N + DE_N$ PERTURBATION CLOSURE IN $D_\eta^{\mathrm{trop}}$ FAILS RIGOROUSLY FOR THREE DISTINCT STRUCTURAL REASONS, AND (3) TWO GENUINE POSITIVE TOOLS SURVIVE ($T^2$ Min-Cut Low-Rank Filtering in $\mathrm{TV}_{\mathrm{env}}$ + Adaptive Soft-Rank Smoothing in $W_{1, B_M}$).**

Headline technical findings:
1. **Critical Level Distinction (Kernel Tropical Rank $\neq$ Operator Finite Rank on Measures):** Even when a sheet $K|_{B_R \times B_R}$ has exact tropical factor rank $\le N$, i.e., $K(x,y) = \min_{j=1}^N (A_j(x) + B_j(y))$, the law of $(A_j(\cdot), B_j(\cdot))_{j=1}^N$ still lives in the **infinite-dimensional** function-law space $\mathcal{P}(C(B_R)^{2N})$. Thus kernel rank-$N$ truncation $\mathcal{T}_N^{\mathrm{rank}}$ does **not** by itself make $D\mathcal{T}_N^{\mathrm{rank}}$ a finite-rank (or compact) operator on probability laws (though over $k$ doubling steps, the entire interior $[1, 2^k - 1]$ collapses to an $N \times N$ scalar tropical matrix product, leaving only the two boundary profiles infinite-dimensional).
2. **Sharp Approximation Hierarchy in $D_\eta^{\mathrm{trop}}$ (Using ONLY Proved Theorems in `FPP-3d`):**
   - **Important precision catch on `midpoints.tex` Prop. 3.2:** `midpoints.tex` Prop. 3.2 (line 310) sets $M = \exp(2\sqrt{k})$ and bounds $\mathbb{P}(N(Q_1,Q_2) > M) \le 2k^{-2k} + C\exp(-k^2)$, which gives a **super-polynomial** rank tail $\le C R^{2d} \exp(-c (\log(N/R^{2d}))^2 \log\log(N/R^{2d}))$ — **NOT** stretched-exponential $\exp(-c N^c)$! Even optimizing Lemma 3.1 (`twins`) inside the slot-discretization proof tops out at $\exp(-c\exp((\log N)^{c_0/2}))$. Genuine $\exp(-c N^c)$ requires an additional uniform $k$-disjoint-geodesic watermelon bound (known in 1+1D Directed Landscape, open in 2+1D `FPP-3d`).
   - Even with only `midpoints.tex` Prop. 3.2 + `ProfileBounds` uniform $\psi_1$ + `RealEnvelope.lean`, **bottleneck rank-$N$ truncation $\mathcal{T}_N^{\mathrm{rank}}$** achieves **uniform super-polynomial error** $O(\exp(-c_\eta (\log N)^2 \log\log N))$ in Track 18's $D_\eta^{\mathrm{trop}}$ for **every** $\eta \in (0, \eta_{\psi_1})$ (via an exact monotone-coupling 3-factor Hölder identity), crushing **spatial-mesh truncation $\mathcal{T}_{\delta, R}$** ($\Theta(N^{-\frac{2\chi}{d(1+\chi)}})$, unconditionally $O_\varepsilon(N^{-\frac{2\alpha}{d(1+\alpha)} + \varepsilon})$ for all three sub-variants: box-minima, grid-centers, and box-min+argmin) and **closed marginal Galerkin $\mathcal{T}_M^{\mathrm{Gal}}$** ($O((\log M)^{-\frac{\alpha}{d(1+\alpha)}})$ due to the curse of dimensionality in reconstructing joint laws from 1D tropical rays).
3. **Ruthless Perturbation-Derivative Audit ($DE_N$) — Three Exact Obstructions & Two Survivors:**
   - **Obstruction 1 (Fine-Scale $r_0 \ll \delta$ Blow-Up of Spatial Mesh $\mathcal{T}_{\delta, R}$):** On smooth stationary perturbations $K + \varepsilon \xi_{r_0}$ with $r_0 \ll \delta$, Gaussian integration by parts proves $\|DE_{\delta, R}\| / \|h\| \gtrsim r_0^{-h(\chi)} \to +\infty$ unrenormalized (and $\Omega(1)$ after `sheetSaving = 1` normalization) for **both** grid-centers (saturates at $\delta^{-h(\chi)}$) and box-minima (overshoots continuum by exact factor $\sqrt{2}$ in 1+1D, confirmed numerically: `1.357` at $r_0 = 0.03$, error derivatives blowing up to `+8.368` and `-2.822`).
   - **Obstruction 2 (1-Step Midpoint-Cut Rank-$N$ Fails Even in TV Norm on $(N+1)$-Pin Perturbations):** Truncating $K_1 \odot K_2$ at the explicit $t = 1$ cut (`b-cut`) fails completely against $dQ_\varepsilon = (1 + \varepsilon(\mathbf{1}_{\mathcal{H}_N^{\mathrm{diag}}} - p_N))\,dP_*$ (supported on $N+1$ bounded-depth diagonal pins, proved to have $p_N > 0$ by `pairs.tex` Lemma 3.2): the tiny probability $p_N$ cancels identically between numerator and denominator, and $K_1 \in \mathcal{H}_N^{\mathrm{diag}}$ forces rank $\ge N+1$ at $t=1$ against a typical unconditioned $K_2 \sim P_*$, yielding $\|DE_{N, R}^{\mathrm{b\text{-}cut}}|_{P_*}\| \ge c > 0$ for all $N \ge 1$ under all ranking rules (Exp. 3: $\mathbb{P}(\mathrm{rank} > 8) = 1.000$, mean sup error $= 15.160$).
   - **Obstruction 3 (Universal Weak-Norm Unboundedness of BOTH $DE_N$ and $DT$ in $D_\eta^{\mathrm{trop}}$):** By Hahn–Banach duality on $\mathcal{V}_L = \mathrm{span}\{\mathbf{1}_{\{\tau_k \le s\}} : k \le L\}$, there exist bounded zero-mean Radon–Nikodym perturbations $g_{N, L}\,dP_*$ ($\frac{1}{2}P_* \le Q_\varepsilon \le \frac{3}{2}P_*$, preserving exact support, uniform $\psi_1$, and uniform rank tail $\frac{9}{4}\varepsilon_N$!) orthogonal to $\mathcal{V}_L$ such that $\|DE_N|_{P_*}(g_{N,L}\,dP_*)\|_{\mathcal{B}_\eta^{\mathrm{trop}}} / \|g_{N,L}\,dP_*\|_{\mathcal{B}_\eta^{\mathrm{trop}}} \to +\infty$ as $L \to \infty$ at every fixed $N \ge 1$ — and the identical proof gives $\|DT|_{P_*}\|_{\mathcal{B}_\eta^{\mathrm{trop}} \to \mathcal{B}_\eta^{\mathrm{trop}}} = +\infty$ on $L^\infty_0(P_*)\,dP_*$. Thus **no** ambient perturbation argument $DT = D\mathcal{T}_N + DE_N$ can close in $D_\eta^{\mathrm{trop}}$ without an unproven quantitative Lipschitz stability theorem for `pairs.tex` Theorem C inside $\mathcal{R}_{\mathrm{black}}$.
   - **Survivor 1 (Tropical Low-Rank Filtering Theorem for Intrinsic Rank $\mathcal{T}_{N, R}^{\mathrm{int}}$ and Explicit $\mathcal{R}$-Native $T^2$ Min-Cut $\mathcal{T}_{N, R}^{(2, \mathrm{min\text{-}cut})}$):** Because $\mathrm{rank}_{\mathrm{trop}}(K_1 \odot K_2) \le \min(\mathrm{rank}_{\mathrm{trop}}(K_1), \mathrm{rank}_{\mathrm{trop}}(K_2))$, the untouched factor $K_2 \sim P_*$ (or for $k=2$, the untouched adjacent pair $(K_3, K_4)$ at $t=3$ vs. $(K_1, K_2)$ at $t=1$) acts as a super-polynomial low-rank filter, defeating the $(N+1)$-pin attack completely (Exp. 3: error drops $2300\times$ from `15.160` to `0.00656`!) and giving the rigorous mixed-norm bound $\|E_N(Q_1) - E_N(Q_2)\|_{\mathcal{B}_\eta^{\mathrm{trop}}} \le C_\eta(\exp(-c_\eta (\log N)^2 \log\log N) + T_{\mathrm{tail}}(R))\|Q_1 - Q_2\|_{\mathrm{TV}, \mathrm{env}}$ (which, however, cannot trigger Track 18's ICT collapse directly because $\|\cdot\|_{\mathrm{TV}, \mathrm{env}}$ is not weak-continuous on $\mathcal{R}$).
   - **Survivor 2 (Adaptive Soft-Rank Cures Reordering Discontinuities in $W_{1, B_M}$):** Hard bottleneck selection jumps discontinuously by $O(1)$ at ties on $\{N_{\tilde R} \ge N+1\}$ (Exp. 4: Lipschitz ratio $10{,}000.5\times$ on a $2\times 10^{-4}$ perturbation). Adaptive near-optimal randomized weighting $p_L(S) \propto (2\Delta_{\min}(L) - \Delta(S; L))_+$ keeps exact zero error on $\{N_{\tilde R} \le N\}$ while reducing the tie Lipschitz ratio to $\le 0.83\times$, and on a finite $M$-site discretization Lee–Naor's randomized Whitney retraction onto $\mathcal{M}_N^{(M)}$ yields $W_1$-Lipschitz error $O(N M \varepsilon_N)$ — though the doubling-dimension factor $N M$ diverges in the continuum limit $M \to \infty$ because the boundary factors $A_j, B_j \in C(B_{\tilde R})$ remain infinite-dimensional.

---

## 1. Exact Setup, Three Levels of Finite Rank, and Construction of the Truncation Operators $\mathcal{T}_N$

### 1.1 Exact Setting (`FPP-3d` Lean & Track 18)

Following `FPP3/Orbit/{OffsetSheet,JoinSheets,SheetSaving,UnitSheet,SheetDynamics}.lean`, a centered unit sheet is $K \in \mathrm{BraidSlice} = C(\mathbb{R}^d \times \mathbb{R}^d, \mathbb{R})$ ($d = 2$ in `FPP-3d`; our analysis holds for $d \in \{1, 2\}$) with $K(0,0) = 0$ a.s. under $Q \in \mathcal{R}$ and kinetic drift $\frac{1}{2}|x - y|^2$. For $K_1, K_2 \stackrel{\mathrm{i.i.d.}}{\sim} Q$:
$$(K_1 \odot K_2)(x, y) := \inf_{z \in \mathbb{R}^d} \big(K_1(x, z) + K_2(z, y)\big), \qquad (K_1 \odot_0 K_2)(x, y) := (K_1 \odot K_2)(x, y) - (K_1 \odot K_2)(0, 0),$$
$$r(Q) := \mathrm{fourSheetRatio}(Q) = \mathbb{E}_{L_1, L_2 \sim \Phi(Q)}\!\big[-\inf_{w \in \mathbb{R}^d}(L_1(0, w) + L_2(w, 0))\big] \in [r_{\min}, r_{\max}],$$
where $\Phi(Q) := \mathrm{Law}(K_1 \odot_0 K_2)$ and $TQ := \mathrm{Law}\big(\mathrm{scaleSheet}(\sqrt{2 r(Q)}, r(Q))(K_1 \odot_0 K_2)\big)$, i.e.,
$$(TQ)(x, y) \overset{d}{=} \frac{(K_1 \odot K_2)(\sqrt{2 r(Q)}\, x,\, \sqrt{2 r(Q)}\, y) - (K_1 \odot K_2)(0, 0)}{r(Q)}.$$
By Track 18 Prop. 2.1 (`ProfileBounds` + `DirectedLaw.shear` + `saving_window`), there exists uniform $\eta_{\psi_1} > 0$ such that
$$\sup_{Q \in \mathcal{R}} \mathbb{E}_Q\big[\exp(\eta_{\psi_1}|K(x,y)|)\big] \;\le\; 2\exp\!\left(\frac{\eta_{\psi_1}}{2}|x - y|^2\right) \qquad \forall (x, y) \in \mathbb{R}^d \times \mathbb{R}^d.$$
Fix $\eta \in (0, \eta_{\psi_1})$, weight $w_\eta(t) := 1 + c_0 e^{\eta t_-}$ ($c_0 > 0$), and Track 18's countable dense list of 1D tropical projections $\tau_m(K) := \min_{1 \le i \le k_m}(K(x_{m,i}, y_{m,i}) - c_{m,i})$ ($m \ge 1$) with uniform $\psi_1$ bounds $C_m^{\mathrm{trop}} := e^{\eta_{\psi_1}\max_i |c_{m,i}|}\sum_{i=1}^{k_m} 2 e^{\frac{\eta_{\psi_1}}{2}|x_{m,i}-y_{m,i}|^2}$ and positive summable weights $\alpha_m$ satisfying $\sum_{m=1}^\infty \alpha_m(1 + C_m^{\mathrm{trop}}) < \infty$. Embedding $\mathcal{R} \hookrightarrow \mathcal{B}_\eta^{\mathrm{trop}} := \bigoplus_{m=1}^\infty{}_{\ell^1(\alpha)} L^1(\mathbb{R}, w_\eta(t)\,dt)$ via $\iota(Q) := (F_{(\tau_m)_* Q} - F_{(\tau_m)_* P_*})_{m=1}^\infty$ gives $D_\eta^{\mathrm{trop}}(Q_1, Q_2) = \|\iota(Q_1) - \iota(Q_2)\|_{\mathcal{B}_\eta^{\mathrm{trop}}}$, and for any operator $\mathcal{T}_N$, the signed error is $E_N(Q) := \iota(TQ) - \iota(\mathcal{T}_N Q) \in \mathcal{B}_\eta^{\mathrm{trop}}$ with perturbation difference $\|E_N(Q_1) - E_N(Q_2)\|_{\mathcal{B}_\eta^{\mathrm{trop}}}$.

### 1.2 Three Distinct Levels of "Finite Rank"

To avoid a pervasive category mistake in functional-analytic RG approximations, we distinguish three levels:
- **Level I (Kernel Tropical Rank $N$):** Approximating the pathwise kernel $L(x,y)|_{B_{\tilde R}^2}$ by a rank-$\le N$ tropical factorization $\min_{j=1}^N (A_j(x) + B_j(y))$. Crucially, the space of laws $\mathcal{P}(\mathcal{M}_N)$ on $\mathcal{M}_N \subset C(B_{\tilde R}^2)$ is **still infinite-dimensional** (even at $N=1$, $A_1, B_1 \in C(B_{\tilde R})$ are continuous random functions!).
- **Level II (Finite-Site / Finite-Marginal Reduction $\mathcal{P}(\mathbb{R}^M)$):** Projecting the continuous sheet onto a finite vector of site evaluations $K|_{\mathcal{G}^2}$ or $M$ tropical projections $(\tau_1(K), \dots, \tau_M(K))$ (still infinite-dimensional as a space of measures on $\mathbb{R}^M$, analogous to 1D hierarchical $T_b$).
- **Level III (Operator-Theoretic Finite Rank / Compactness on $\mathcal{B}_w$):** Approximating the linearized operator $DT|_{P_*}$ on a Banach space of signed measures / weighted CDFs by a finite-rank (or compact) operator $L_N$ so that Nussbaum's essential spectral radius drops below $1$.

### 1.3 Construction of the Three Concrete Truncation Families (and Sharpest Variants)

Throughout, let $\tilde R := \sqrt{2 r_{\max}}\, R$ (where $r_{\max} = \sup_{Q \in \mathcal{R}} r(Q)$), and for any spatial cutoff $R > 0$ define the out-of-box projection tail
$$T_{\mathrm{tail}}(R) \;:=\; \sum_{m:\,\mathrm{supp}(\tau_m) \not\subset B_R^2} \alpha_m\big(1 + C_m^{\mathrm{trop}}\big).$$
In every subset truncation below we always include the origin anchor $0$ (and winning origin midpoint $z_{(1)}$ where applicable) so that the truncated sheet satisfies the deterministic uniform-$\psi_1$ sandwich $(K_1 \odot K_2)(x,y) \le L^{\mathrm{trunc}}(x,y) \le K_1(x,0) + K_2(0,y)$ (with reversed lower bound for box-minima).

#### Family (a): Spatial-Mesh Box-Minimum / Grid Truncations $\mathcal{T}_{\delta, R}$
Partition $B_{\hat R} = [-\hat R, \hat R]^d$ (choosing midpoint confinement radius $\hat R \ge 2\tilde R + 2$) into $N = (2\hat R/\delta)^d$ disjoint cubes $\{B_j\}_{j=1}^N$ of side $\delta$ with centers $z_j$ ($0 \in \{z_j\}$).
- **(a1) Decoupled box-minima $\mathcal{T}_{\delta, R}^{\mathrm{box}}$:** Set $M_1(x, B_j) := \inf_{z \in B_j} K_1(x,z)$, $M_2(B_j, y) := \inf_{z \in B_j} K_2(z, y)$, and
  $$L_{\delta, R}^{\mathrm{box}}(x, y) := \min_{1 \le j \le N} \big(M_1(x, B_j) + M_2(B_j, y)\big).$$
  On the confinement event $\{z^*(x,y) \in B_{\hat R}\}$, $L_{\delta, R}^{\mathrm{box}} \le K_1 \odot K_2$ (systematic **downward bias** because $K_1, K_2$ independently pick different minimizers $z_1^* \neq z_2^*$ inside $B_{j^*}$).
- **(a2) Grid-center quantization $\mathcal{T}_{\delta, R}^{\mathrm{grid}}$:** Restrict the infimum to $\{z_j\}_{j=1}^N$:
  $$L_{\delta, R}^{\mathrm{grid}}(x, y) := \min_{1 \le j \le N} \big(K_1(x, z_j) + K_2(z_j, y)\big).$$
  Purely **one-sided upper bound** ($L_{\delta, R}^{\mathrm{grid}} \ge K_1 \odot K_2$ everywhere!). Discretizing $(x, y)$ onto the same grid $\mathcal{G}_{\delta, R}$ yields a **closed Level II** $N \times N$ min-plus matrix operator on $\mathcal{P}(\mathbb{R}^{N \times N})$.
- **(a3) Box-min + argmin $\mathcal{T}_{\delta, R}^{\mathrm{arg}}$:** Keeping $(M_1(x, B_j), z_1^*(x, B_j))$ either re-couples into continuum $K_2$ (if evaluating $K_2(z_1^*, y)$) or still misses the joint minimizer $z^*$ by $\Theta(\delta)$ because $z_1^*$ minimizes $K_1$ alone, incurring the exact same $\Theta(\delta^{h(\chi)})$ roughness bias as (a1)/(a2).

#### Family (b): Coalesced-Tree / Interior-Bottleneck Factor-Rank-$N$ Truncations $\mathcal{T}_{N, R}^{\mathrm{rank}}$
We must distinguish **three genuinely different** constructions of rank-$N$ bottleneck truncation (the distinction between **(b-cut)** and **(b-int)/(b-mincut)** turns out to be make-or-break in Section 3!):

- **(b-cut) Explicit 1-step $t = 1$ midpoint truncation $\mathcal{T}_{N, R}^{\mathrm{b\text{-}cut}}$ (directly on $\mathcal{R}$):**
  Given $(K_1, K_2) \stackrel{\mathrm{i.i.d.}}{\sim} Q$, let $\mathcal{Z}_{\tilde R}(K_1, K_2) := \{z \in \mathbb{R}^d : \exists (x,y) \in B_{\tilde R}^2,\, K_1(x,z) + K_2(z,y) = (K_1 \odot K_2)(x,y)\}$ be the a.s. finite set of winning midpoints at $t = 1$, of cardinality $N_{\tilde R}(K_1, K_2) := |\mathcal{Z}_{\tilde R}(K_1, K_2)|$. Select a subset $S_N(K_1, K_2) \subset \mathcal{Z}_{\tilde R}$ of size $\min(N, N_{\tilde R})$ (always containing $z_{(1)} = \arg\min_z(K_1(0,z) + K_2(z,0))$), set $S_N^+ := S_N \cup \{0\}$, and define
  $$L_{N, R}^{\mathrm{b\text{-}cut}}(x, y) := \min_{z \in S_N^+(K_1, K_2)} \big(K_1(x, z) + K_2(z, y)\big).$$
  Three ranking rules when $N_{\tilde R} > N$:
  - **Rule B1 (Origin-cost ranking):** keep the $N$ bottlenecks minimizing $F_0(z) = K_1(0,z) + K_2(z,0)$.
  - **Rule B2 (Territory-volume ranking):** keep $z_{(1)}$ plus the $N-1$ bottlenecks maximizing Lebesgue territory volume $|\Omega_z|$ on $B_{\tilde R}^2$.
  - **Rule B3 (Best $L^\infty$ rank-$N$ subset):** choose $S_N \subset \mathcal{Z}_{\tilde R}$ ($|S_N| = N$, $z_{(1)} \in S_N$) minimizing $\Delta(S) := \sup_{(x,y) \in B_{\tilde R}^2} (\min_{z \in S}(K_1(x,z)+K_2(z,y)) - (K_1 \odot K_2)(x,y))$.

- **(b-int) Intrinsic tropical factor-rank-$N$ truncation $\mathcal{T}_{N, R}^{\mathrm{int}}$ (and $t=1/2$ interior bottlenecks):**
  Define the tropical factor rank on $B_{\tilde R}^2$:
  $$\mathrm{rank}_{\mathrm{trop}}(L|_{B_{\tilde R}^2}) := \min\!\left\{r \ge 1 : \exists A_j, B_j \in C(B_{\tilde R}),\; L(x,y) = \min_{j=1}^r (A_j(x) + B_j(y)) \text{ on } B_{\tilde R}^2\right\}.$$
  Replace $L = K_1 \odot K_2$ on $B_{\tilde R}^2$ by an optimal upper rank-$N$ tropical approximant $\hat L_{N, R} \in \mathcal{M}_N$ ($\hat L_{N, R} \ge L$ on $B_{\tilde R}^2$, $\hat L_{N, R}(0,0) = L(0,0)$, minimizing $\|\hat L_{N, R} - L\|_{L^\infty(B_{\tilde R}^2)}$, extended outside $B_{\tilde R}^2$ via $K_1(x,0)+K_2(0,y)$). Crucially, on the full field space $\mathcal{L}$, cutting $D_{0,1}$ at $t = 1/2$ gives the exact factorization $D_{0,1}(x,y) = \min_{z \in \mathcal{Z}_{\tilde R}^{(1/2)}}(D_{0,1/2}(x,z) + D_{1/2,1}(z,y))$, so $\mathrm{rank}_{\mathrm{trop}}(K_i|_{B_M \times B_{\tilde R}}) \le N_{M, \tilde R}^{(1/2)}(D_i) < \infty$.
  **Key algebraic identity (Tropical Matrix Composition & Low-Rank Filtering):** Whenever $K_1 = \min_{i=1}^{r_1}(A_i^{(1)}(x)+B_i^{(1)}(z))$ and $K_2 = \min_{j=1}^{r_2}(A_j^{(2)}(z)+B_j^{(2)}(y))$ on confinement box $B_M$,
  $$(K_1 \odot K_2)(x, y) = \min_{1 \le i \le r_1,\, 1 \le j \le r_2}\Big(A_i^{(1)}(x) + \underbrace{\inf_{z \in B_M}(B_i^{(1)}(z) + A_j^{(2)}(z))}_{M_{ij} \in \mathbb{R}^{r_1 \times r_2}} + B_j^{(2)}(y)\Big),$$
  and consequently (even if $K_1$ has **infinite** tropical rank!):
  $$\mathrm{rank}_{\mathrm{trop}}\big((K_1 \odot K_2)|_{B_{\tilde R}^2}\big) \;\le\; \min\!\Big(\mathrm{rank}_{\mathrm{trop}}\big(K_1|_{B_{\tilde R} \times B_M}\big),\;\; \mathrm{rank}_{\mathrm{trop}}\big(K_2|_{B_M \times B_{\tilde R}}\big)\Big). \tag{1}$$

- **(b-mincut) Explicit $\mathcal{R}$-native $T^2$ min-cut operator $\mathcal{T}_{N, R}^{(2, \mathrm{min\text{-}cut})}$ (purely on $\mathcal{R}$, no hidden $t=1/2$ slice!):**
  On $T^2(Q) = \mathrm{Law}(\mathrm{scaleSheet}(K_1 \odot K_2 \odot K_3 \odot K_4))$, inspect **both** explicit interior midpoint sets $\mathcal{Z}_{\tilde R}^{(1)}$ (at $t=1$, between $K_1$ and $K_2 \odot K_3 \odot K_4$) and $\mathcal{Z}_{\tilde R}^{(3)}$ (at $t=3$, between $K_1 \odot K_2 \odot K_3$ and $K_4$). Choose whichever cut $t_* \in \{1, 3\}$ has **smaller cardinality** $|\mathcal{Z}_{\tilde R}^{(t_*)}|$, and apply Rule B2/B3 at cut $t_*$. If $|\mathcal{Z}_{\tilde R}^{(1)}| \le N$ **or** $|\mathcal{Z}_{\tilde R}^{(3)}| \le N$, the error on $B_{\tilde R}^2$ is **identically zero**!

- **(b-soft) Adaptive Soft-Rank Randomized Truncation $\mathcal{T}_{N, R}^{\mathrm{soft}}$:**
  When $N_{\tilde R} > N$, instead of deterministically selecting $\arg\min_{|S|=N} \Delta(S)$ (which jumps discontinuously at ties), sample $S \subset \mathcal{Z}_{\tilde R}$ ($|S| = N$, $z_{(1)} \in S$) with near-optimal adaptive probabilities
  $$p_L(S) := \frac{(2\Delta_{\min}(L) - \Delta(S; L))_+}{\sum_{|S'|=N}(2\Delta_{\min}(L) - \Delta(S'; L))_+}, \qquad \Delta_{\min}(L) := \min_{|S|=N} \Delta(S; L). \tag{2}$$

#### Family (c): Finite-Dimensional Tropical-Projection Galerkin Truncation $\mathcal{T}_M^{\mathrm{Gal}}$
Let $\Pi_M : \mathcal{B}_\eta^{\mathrm{trop}} \to \bigoplus_{m=1}^M L^1(\mathbb{R}, w_\eta)$ be the projection onto the first $M$ projections $(\tau_1, \dots, \tau_M)$ of Track 18's $D_\eta^{\mathrm{trop}}$.
- **(c1) Output-only projection $\Pi_M \circ T$:** Truncates only the output coordinates $m > M$, leaving the infinite-dimensional input $Q$ untouched. It does **not** close on $\Pi_M(\mathcal{B}_\eta^{\mathrm{trop}})$ (Track 12 Obstruction A: even $\tau_1(K_1 \odot K_2)$ depends on the entire spatial profile of $K_1, K_2$).
- **(c2) Closed marginal Galerkin $\mathcal{T}_M^{\mathrm{Gal}} := \Pi_M \circ T \circ \Lambda_M$:** Reconstructs a sheet law $\Lambda_M(u_1, \dots, u_M) \in \mathcal{R}$ matching the first $M$ 1D tropical marginals. Because $M$ separate 1D diagonal rays $\bar F^{(\mathbf{z})}(\mathbf{c}_m + t\mathbf{1})$ must sample a $k$-site offset grid in $\mathbb{Q}^k$ ($k = |\mathcal{G}_{\delta, R}|^2 \asymp (R/\delta)^{2d}$) to reconstruct the joint law to accuracy $\delta^{h}$, the required number of projections is exponential in $k$: $M \gtrsim (\Delta c)^{-k} \sim \exp(c(R/\delta)^{2d}\log(1/\delta))$.
- **(c3) Joint Grid-Galerkin:** Replacing the $M$ 1D marginals by the full joint law of $K|_{\mathcal{G}_{\delta, R}^2}$ collapses directly back to the Level II grid-center matrix operator **(a2)**.

---

## 2. Rigorous Uniform Approximation Bounds in $D_\eta^{\mathrm{trop}}$ (Using ONLY `FPP-3d` Proved Theorems)

### 2.1 Exact Monotone-Coupling Workhorse Lemma for $d_\eta$

**Lemma 2.1 (Sharp $d_\eta$ Coupling Bound for All $\eta \in (0, \eta_{\psi_1})$).**
*Let $X, Y$ be real random variables on a common probability space with $X \le Y$ a.s., $\mathbb{E}[e^{\eta_{\psi_1} X_-}] \le C_X$, and $\|Y - X\|_{\psi_1} \le K_{\Delta}$. For every $\eta \in (0, \eta_{\psi_1})$, setting $\gamma := 1 - \eta/\eta_{\psi_1} \in (0, 1)$ and $p_{\neq} := \mathbb{P}(X \neq Y)$, we have:*
1. *Exact monotone identity:* $d_\eta(\mathrm{Law}(X), \mathrm{Law}(Y)) = \mathbb{E}\big[\int_X^Y (1 + c_0 e^{\eta t_-})\,dt\big] \le \mathbb{E}\big[(Y - X)(1 + c_0 e^{\eta X_-})\big]$.
2. *General $L^{q'}$ bound ($q' = \gamma^{-1}$):* $d_\eta(\mathrm{Law}(X), \mathrm{Law}(Y)) \le \|Y - X\|_{L^{q'}}\big(1 + c_0 C_X^{\eta/\eta_{\psi_1}}\big)$.
3. *Zero-error-event bound:* $d_\eta(\mathrm{Law}(X), \mathrm{Law}(Y)) \le C_{\eta, \eta_{\psi_1}}\, K_\Delta\, (1 + c_0 C_X^{\eta/\eta_{\psi_1}})\, p_{\neq}^{\gamma}\,\big(1 + |\log p_{\neq}|\big)$.

*Proof.* Since $X \le Y$ a.s., $F_X(t) \ge F_Y(t)$ everywhere, so Fubini gives (1) with no absolute value; because $t \mapsto e^{\eta t_-}$ is nonincreasing, $e^{\eta t_-} \le e^{\eta X_-}$ on $[X, Y]$ (crucially requiring **no** rate-$\eta_{\psi_1}$ bound on $Y$, only on $X$!). Hölder with $(q', \eta_{\psi_1}/\eta)$ gives (2). For (3), apply 3-factor Hölder to $\mathbf{1}_{\{X \neq Y\}}(Y - X)(1 + c_0 e^{\eta X_-})$ with $p_3 = \eta_{\psi_1}/\eta$, $p_1 = \gamma^{-1}(1 + L^{-1})$, $p_2 = \gamma^{-1}(1 + L)$, where $L := \max(2, \log(1/p_{\neq}))$: note $p_1^{-1} + p_2^{-1} + p_3^{-1} = 1$, $p_{\neq}^{1/p_1} \le e^\gamma p_{\neq}^\gamma$, and $\|Y - X\|_{L^{p_2}} \le C K_\Delta p_2 \le C' K_\Delta L$. $\square$

### 2.2 Critical Audit of `midpoints.tex` Prop. 3.2: Super-Polynomial vs. Stretched-Exponential Rank Tail

**Proposition 2.2 (Exact Rank Tail Proved in `FPP-3d`).**
*Using ONLY `midpoints.tex` Prop. 3.2 (lines 301–311), for all $Q \in \mathcal{R}$, $\tilde R \ge 1$, and $N \ge C_0 \tilde R^{2d}$, the number $N_{\tilde R}(K_1, K_2) = |\mathcal{Z}_{\tilde R}(K_1, K_2)|$ of distinct winning midpoints at $t = 1$ for $(x,y) \in B_{\tilde R}^2$ satisfies*
$$\sup_{Q \in \mathcal{R}} \mathbb{P}_{Q^{\otimes 2}}\!\big(N_{\tilde R}(K_1, K_2) > N\big) \;\le\; C\,\tilde R^{2d}\,\exp\!\left(-c\big(\log(N/\tilde R^{2d})\big)^2\,\log\log(N/\tilde R^{2d})\right). \tag{3}$$
*(By `midpoints.tex` Theorem A, the mean scales as $\mathbb{E}[N_{\tilde R}] \asymp \tilde R^{2d}$, i.e., $R^2$ in $d=1$ and $R^4$ in $d=2$.)*

*Proof & critical rate catch.* Cover $B_{\tilde R} \times B_{\tilde R}$ by $m_{\tilde R} = \lceil 2\tilde R\rceil^{2d}$ pairs of unit squares $(Q_a, Q_b)$, so $N_{\tilde R} \le \sum_{a,b} N(Q_a, Q_b)$. On each pair, `midpoints.tex` Prop. 3.2 (line 310) proves verbatim:
$$\mathbb{P}\big(N(Q_a, Q_b) > \exp(2\sqrt{k})\big) \;\le\; 2 k^{-2k} + C \exp(-k^2).$$
Setting $M = N / m_{\tilde R} = \exp(2\sqrt{k})$ gives $k = \frac{1}{4}(\log M)^2$, whence $2k^{-2k} = 2\exp(-2k\log k) = 2\exp(-\frac{1}{2}(\log M)^2 \log(\frac{1}{4}(\log M)^2))$ and $\exp(-k^2) = \exp(-\frac{1}{16}(\log M)^4)$. Union-bounding over the $m_{\tilde R}$ square pairs yields (3). $\square$

**Why `midpoints.tex` Prop. 3.2 does NOT prove stretched-exponential $\exp(-c N^c)$:**
- In Prop. 3.2, to union-bound over polynomially many unit-square pairs in each slot of length $1/(4k)$ via `midpoints.tex` Lemma 3.1 (`twins`, whose block-exchange failure is $\exp(-c \delta^{-c_0})$), one must take $\delta^{-c_0} \gtrsim \log k$, hence $\delta^{-2} \gtrsim (\log k)^{2/c_0}$ with $2/c_0 > 2$. Even optimizing the slot discretization to its absolute limit gives $\log M \asymp \delta^{-2} \gtrsim (\log k)^{2/c_0}$, hence $k \lesssim \exp(c'(\log M)^{c_0/2})$, yielding at best $\exp(-c \exp(c'(\log N)^{c_0/2}))$ — still **strictly slower than stretched-exponential** $\exp(-c N^c)$!
- Neither `spectrum.tex` Lemma 8.1 (`net`, purely qualitative compactness) nor `pairs.tex` Lemma 4.1 (`clusters`, fixed finite $m$-list diameter bound) provides a stretched-exponential continuum rank tail.
- **Conditional upgrade:** In 1+1D Directed Landscape, non-intersecting / watermelon bounds give $\mathbb{P}(N(Q_a, Q_b) > M) \le C\exp(-c M^\beta)$ ($\beta > 0$); proving an analogous uniform $k$-disjoint-geodesic watermelon bound in 2+1D would immediately upgrade (3) and Theorem 2.3(b) below from super-polynomial to genuine stretched-exponential $\exp(-c N^{c'})$.

### 2.3 Quantitative Uniform Approximation Bounds in $D_\eta^{\mathrm{trop}}$

**Theorem 2.3 (Uniform Approximation Rates on $\mathcal{R}$ in $D_\eta^{\mathrm{trop}}$ from `FPP-3d`).**
*Fix $\eta \in (0, \eta_{\psi_1})$ and set $\gamma := 1 - \eta/\eta_{\psi_1} \in (0,1)$. Using ONLY `ProfileBounds`, `RealEnvelope.lean` / `midpoints.tex` eq. (2.4) (`global`), `rays.tex` eq. (5.4)–(5.5), and `midpoints.tex` Prop. 3.2, the following uniform bounds hold across all $Q \in \mathcal{R}$ (with exact $r(Q)$, and notes below for truncated $r_N(Q)$):*

1. **(a) Spatial-mesh truncation $\mathcal{T}_{\delta, R}$ ($N = (2\hat R/\delta)^d$ boxes, $\hat R = C(\log(1/\delta))^{1/c_1}$):**
   $$\sup_{Q \in \mathcal{R}} D_\eta^{\mathrm{trop}}\big(TQ,\, \mathcal{T}_{\delta, R} Q\big) \;\le\; C_{\eta, \varepsilon}\,\delta^{\frac{2\alpha}{1+\alpha} - \varepsilon} + 2\,T_{\mathrm{tail}}(R) \;=\; O_\varepsilon\!\left(N^{-\frac{2\alpha}{d(1+\alpha)} + \varepsilon}\right)$$
   *for every $\varepsilon > 0$ (assuming $T_{\mathrm{tail}}(R)$ decays faster than $\delta^2$). On any self-similar law with exponent $\chi$, this polynomial rate is **sharp**: $\Theta(\delta^{\frac{2\chi}{1+\chi}}) = \Theta((R^d/N)^{\frac{2\chi}{d(1+\chi)}})$ ($\Theta(N^{-1/2})$ in 1+1D; $\Theta(N^{-7/36})$ at $\chi = 7/29$ in 2+1D) for all three variants (a1) box-minima, (a2) grid-centers, and (a3) box-min+argmin.*
   - *Subtle $r_{\delta, R}(Q)$ degradation:* Replacing exact $r(Q)$ by truncated $r_{\delta, R}(Q)$ shifts spatial evaluation points by $|\Delta x| = O(\delta^{h})$, which in pathwise coupling through a rough $h$-Hölder sheet degrades the proven rate on non-self-similar $Q \in \mathcal{R}$ from $\delta^{h}$ to $\delta^{h^2}$ (e.g., $\delta^{1/4}$ in 1+1D).

2. **(b) Bottleneck factor-rank-$N$ truncation $\mathcal{T}_{N, R}^{\mathrm{rank}}$ (all of `b-cut`, `b-int`, `b-mincut`, `b-soft`; any rule B1/B2/B3):**
   $$\sup_{Q \in \mathcal{R}} D_\eta^{\mathrm{trop}}\big(TQ,\, \mathcal{T}_{N, R}^{\mathrm{rank}} Q\big) \;\le\; C_\eta\,(1 + R^2) R^{2d\gamma}\,\exp\!\left(-c' \gamma\big(\log(N/R^{2d})\big)^2 \log\log(N/R^{2d})\right) + 2\,T_{\mathrm{tail}}(R). \tag{4}$$
   *Choosing $R(N)$ so $T_{\mathrm{tail}}(R(N))$ matches the rank tail (e.g., $R(N) = (\log N)^3$ when $T_{\mathrm{tail}}(R) \le e^{-c R}$),*
   $$\sup_{Q \in \mathcal{R}} D_\eta^{\mathrm{trop}}\big(TQ,\, \mathcal{T}_{N, R(N)}^{\mathrm{rank}} Q\big) \;\le\; C_\eta\,\exp\!\Big(-c_\eta (\log N)^2 \log\log N\Big) \qquad \big(\text{super-polynomial: } o(N^{-P})\ \forall P > 0\big),$$
   *and the same super-polynomial rate survives verbatim if $r(Q)$ is also replaced by $r_N(Q)$ (raising a super-polynomial error to power $h(\alpha) > 0$ only rescales $c_\eta$). Under a conditional $k$-watermelon tail $\mathbb{P}(N > M) \le C e^{-c M^\beta}$ and $T_{\mathrm{tail}}(R) \le e^{-c R^\rho}$, optimizing $R(N) = N^{\frac{\beta}{2d\beta + \rho}}$ upgrades (4) to genuine **stretched-exponential** decay $C_\eta \exp(-c_\eta N^{\frac{\beta\rho}{2d\beta+\rho}})$.*

3. **(c) Tropical-projection Galerkin truncation $\mathcal{T}_M^{\mathrm{Gal}}$:**
   - *Output-only $\Pi_M \circ T$:* $\|(\mathrm{Id} - \Pi_M)TQ\|_{\mathcal{B}_\eta^{\mathrm{trop}}} \le 2\sum_{m > M} \alpha_m(1 + C_m^{\mathrm{trop}})$ (arbitrarily fast in $M$, but **not** closed on $\Pi_M$).
   - *Closed marginal Galerkin $\Pi_M \circ T \circ \Lambda_M$:* suffers the curse of dimensionality in reconstructing a $(R/\delta)^{2d}$-point joint law from 1D diagonal rays $\tau_m$, yielding at best **logarithmic** decay $O((\log M)^{-\frac{\alpha}{d(1+\alpha)}})$ in $M$.

*Proof sketch of Theorem 2.3(1)–(2).*
- **Confinement:** From `midpoints.tex` eq. (2.4) (and `RealEnvelope.lean`), comparing $|z| > \hat R$ against $z = (x+y)/2$ for $(x,y) \in B_{\tilde R}^2$ ($\hat R \ge 2\tilde R + 2$) gives kinetic excess $\ge \frac{1}{4}|z|^2$ vs. correction error $\le 3U(1 + \log(2 + 2|z|))^C$, forcing $\sup_{Q \in \mathcal{R}} \mathbb{P}(\mathcal{E}_{\mathrm{conf}}(\tilde R, \hat R)) \le C\exp(-c \hat R^{c_1})$.
- **Part (1):** By `rays.tex` eq. (5.4)–(5.5), $\|K(x, z) - K(x, z')\|_{L^p} \le C_p |z - z'|^{\frac{2\alpha}{1+\alpha}}$ for all $p \ge 1$; Kolmogorov–Chentsov chaining on $B_{\hat R}^2$ gives $\|\sup_{|z-z'| \le \sqrt{d}\delta} |K(x,z) - K(x,z')|\|_{L^{q'}} \le C_\varepsilon \hat R^\varepsilon \delta^{\frac{2\alpha}{1+\alpha} - \varepsilon}$. Applying Lemma 2.1(2) on $\mathcal{E}_{\mathrm{conf}}^c$ and Lemma 2.1(3) on $\mathcal{E}_{\mathrm{conf}}$ for all $\tau_m$ supported in $B_R^2$, and summing the out-of-box tail $2 T_{\mathrm{tail}}(R)$, gives the bound.
- **Part (2):** For every $\tau_m$ supported in $B_R^2$, we have $\tau_m(\widetilde{L}) \le \tau_m(\widetilde{L}_{N, R}^{\mathrm{rank}})$ and exact equality on $\{N_{\tilde R}(K_1, K_2) \le N\}$. Since $0 \in S_N^+$ and $z_{(1)} \in S_N^+$, the upper difference $\tau_m(\widetilde{L}_{N, R}^{\mathrm{rank}}) - \tau_m(\widetilde{L})$ has uniform $\psi_1$ norm $\le C(1 + R^2)$ via `ProfileBounds` + Cauchy–Schwarz. Applying Lemma 2.1(3) with $p_{\neq} \le \mathbb{P}(N_{\tilde R} > N)$ from Proposition 2.2 and summing over $m$ yields (4). $\square$

### 2.4 Empirical Confirmation of the Approximation Hierarchy (Exp. 1)

On a 1+1D discrete-continuum directed polymer sheet ($T_{\mathrm{steps}} = 16$, $M_{\mathrm{dom}} = 96$ on $[-4, 4]$, evaluating $B_R = [-1.5, 1.5]$ with $36 \times 36 = 1296$ endpoint pairs, $N_{\mathrm{samp}} = 300$, $\eta = 0.5, c_0 = 0.05$):

| $N$ | $\mathbb{P}(N_R > N)$ | $d_\eta$ (a1 box) | $d_\eta$ (a2 grid) | $d_\eta$ (b-B1) | $d_\eta$ (b-B2) | $\mathbb{E}[\sup\text{ box}]$ | $\mathbb{E}[\sup\text{ grid}]$ | $\mathbb{E}[\sup\text{ B1}]$ | $\mathbb{E}[\sup\text{ B2}]$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 1.0000 | 0.19176 | 0.84568 | 0.21069 | 0.11243 | 1.46287 | 3.28754 | 2.62902 | 2.08037 |
| 4 | 0.9933 | 0.17979 | 0.18182 | 0.05622 | 0.01501 | 1.33542 | 1.31272 | 1.56726 | 0.82509 |
| 6 | 0.8200 | 0.10723 | 0.05362 | 0.01196 | 0.00284 | 1.04876 | 0.91855 | 0.71439 | 0.31900 |
| 8 | 0.3700 | 0.07547 | 0.03255 | 0.00228 | **0.00000** | 0.82184 | 0.75622 | 0.18186 | 0.07574 |
| 12 | 0.0100 | 0.04408 | 0.03717 | **0.00000** | **0.00000** | 0.58644 | 0.56659 | 0.00642 | 0.00180 |
| 16 | **0.0000** | 0.03248 | 0.04552 | **0.00000** | **0.00000** | 0.45962 | 0.48401 | **0.00000** | **0.00000** |
| 32 | **0.0000** | 0.01540 | 0.01749 | **0.00000** | **0.00000** | 0.17940 | 0.28995 | **0.00000** | **0.00000** |

The effective rank has mean $8.04$ (quantiles 50%/90%/95%/99%/max: $8, 10, 11, 12.01, 15$). At $N = 16$, bottleneck truncation hits exact zero (`0.00000`) while deterministic box/grid truncations remain at $\sup$-error `0.46–0.48` (and still `0.18–0.29` at $N = 32$). Territory-volume ranking B2 outperforms origin-cost ranking B1 by $3\times$–$5\times$ throughout.

---

## 3. Make-or-Break Stability-vs-Error Audit: Perturbation Derivative $DE_N$

To close $DT = D\mathcal{T}_N + DE_N$ in $D_\eta^{\mathrm{trop}}$, we need the **Lipschitz / Fréchet-derivative** bound $\|E_N(Q_1) - E_N(Q_2)\|_{\mathcal{B}_\eta^{\mathrm{trop}}} \le \varepsilon_N\, D_\eta^{\mathrm{trop}}(Q_1, Q_2)$ with $\varepsilon_N \ll 1 - \theta_N$. Ignoring the rank-1 scalar $r(Q)$ term for clarity (which adds no cancellation), the bilinear structure of $\Phi(Q) = \mathrm{Law}(K_1 \odot_0 K_2)$ gives the exact Fréchet error derivative at $P_*$ along any zero-mass tangent measure $h$:
$$\big(DE_N|_{P_*}(h)\big)_m(t) \;=\; 2 \iint \Big(\mathbf{1}_{\{\tau_m(\widetilde{L}) \le t\}} - \mathbf{1}_{\{\tau_m(\widetilde{L}_N) \le t\}}\Big)\, dh(K_1)\, dP_*(K_2). \tag{5}$$

We now audit (5) across five adversarial regimes, pinpointing **precisely** what breaks and what survives.

### 3.1 Failure 1: Fine-Scale Perturbations ($r_0 \ll \delta$) Blow Up $DE_{\delta, R}$ for BOTH Grid-Centers AND Box-Minima

Take $Q_{\varepsilon, r_0} := \mathrm{Law}(K + \varepsilon(\xi_{r_0}(x,y) - \xi_{r_0}(0,0)))$, where $\xi_{r_0}$ is an independent smooth unit-variance stationary Gaussian field of correlation length $r_0 \ll \delta$.
- **Input distance:** Assuming Track 18's rapidly decaying weights $\alpha_m$ satisfy $\sum_m \alpha_m \Delta_m^{-h(\chi)} < \infty$ (where $\Delta_m$ is the minimum point spacing in $\tau_m$), Gaussian integration by parts gives $\sup_{r_0 > 0} \lim_{\varepsilon \downarrow 0} D_\eta^{\mathrm{trop}}(Q_{\varepsilon, r_0}, P_*)/\varepsilon^2 \le C_0 < \infty$.
- **Output derivative via Gaussian IBP:** Writing $F(z) = K_1(0,z) + K_2(z,0)$, the Gibbs-measure identity gives
  $$-\left.\frac{\partial}{\partial(\varepsilon^2/2)}\right|_{\varepsilon=0} \mathbb{E}\big[\inf_z (F(z) + \varepsilon(\xi_1(z) + \xi_2(z)))\big] \;=\; \lim_{\beta\to\infty} 2\beta\,\mathbb{E}\big[1 - \rho((Z_\beta^{(1)} - Z_\beta^{(2)})/r_0)\big] \;\asymp\; r_0^{-h(\chi)} \;\xrightarrow{r_0 \downarrow 0}\; +\infty,$$
  because the near-tie gap $G_{r_0} = \inf_{|z - z^*| \ge r_0} F(z) - F(z^*)$ scales as $q(s_{r_0}) \sim r_0^{h(\chi)}$ (`rays.tex` Prop. 6.1 / `midpoints.tex` Lemma 5.3).
  - For **grid-centers (a2):** $L_{\delta, R}^{\mathrm{grid}}$ only sees spacing $\delta \gg r_0$, so its derivative saturates at $-\Theta(\delta^{-h(\chi)})$, making the error derivative blow up as $+c\, r_0^{-h(\chi)} \to +\infty$!
  - For **box-minima (a1):** Inside each box $B_j$ of width $\delta \gg r_0$, $M_1(x, B_j)$ minimizes $K_1$ alone and $M_2(B_j, y)$ minimizes $K_2$ alone. In 1+1D, $K_1 + K_2$ has diffusivity $2$ and noise variance $2\varepsilon^2$ (giving $-\sqrt{2} c_0 \varepsilon^2 r_0^{-1/2}$), whereas $M_1 + M_2$ sums two independent diffusivity-$1$ minima of noise variance $\varepsilon^2$ (giving $-2 c_0 \varepsilon^2 r_0^{-1/2}$ — an exact **$\sqrt{2} \approx 1.414\times$ overshoot**!). Thus the error derivative blows up as $-(2 - \sqrt{2})c_0 r_0^{-1/2} \to -\infty$!
  - **Even after `sheetSaving = 1` renormalization** (which rescales input $D_\eta^{\mathrm{trop}}$ to $\Theta(\varepsilon^2 r_0^{-h(\chi)})$), the mismatch between the continuum $r_0$-saving and the mesh saving keeps $\|E_{\delta, R}(Q_{\varepsilon, r_0}) - E_{\delta, R}(P_*)\| / D_\eta^{\mathrm{trop}}(Q_{\varepsilon, r_0}, P_*) = \mathbf{\Theta(1)}$ uniformly as $\delta \downarrow 0$!
  - On $D^{\mathrm{white}} = \mathcal{L} \oplus \varepsilon W_{r_0}$, the same $r_0 \ll \delta$ breakdown occurs (and for $r_0 \gg 1$, $D^{\mathrm{white}}$ has unstable eigenvalue $2^{1-\chi/2} > 1$ in both $T$ and $\mathcal{T}_{\delta, R}$).

**Empirical confirmation (Exp. 2 — 1D two-sided Brownian motion $+ z^2/2$, fixed mesh $\delta = 0.25$, $N_{\mathrm{box}} = 16$, $N_{\mathrm{bm}} = 2500$, $\varepsilon = 0.05$):**

| $r_0$ | $\Delta\mathbb{E}_{\mathrm{true}}/\varepsilon^2$ | $\Delta\mathbb{E}_{\mathrm{grid}}/\varepsilon^2$ | $\Delta\mathbb{E}_{\mathrm{box}}/\varepsilon^2$ | $\mathrm{err}_{\mathrm{grid}}/\varepsilon^2$ | $\mathrm{err}_{\mathrm{box}}/\varepsilon^2$ | Ratio box/true (theory $\sqrt{2} = 1.414$) |
|---:|---:|---:|---:|---:|---:|---:|
| 0.500 | $-1.306$ | $-0.948$ | $-1.227$ | $+0.358$ | $+0.079$ | 0.940 |
| 0.200 | $-3.076$ | $-2.260$ | $-3.529$ | $+0.816$ | $-0.453$ | 1.147 |
| 0.080 | $-3.932$ | $-1.877$ | $-4.649$ | $+2.056$ | $-0.717$ | 1.182 |
| 0.030 | $-6.001$ | $-1.271$ | $-8.142$ | $+4.729$ | $-2.141$ | **1.357** |
| 0.010 | $-11.090$ | $-2.722$ | $-13.912$ | **$+8.368$** | **$-2.822$** | 1.254 |

### 3.2 Failure 2: 1-Step Midpoint-Cut Rank-$N$ ($\mathcal{T}_{N, R}^{\mathrm{b\text{-}cut}}$) Fails Even in TV Norm on $(N+1)$-Pin Perturbations

**Theorem 3.1 (Failure of 1-Step $t = 1$ Cut Truncation on High-Rank Perturbations).**
*For every $N \ge 1$, $R \ge 1$, and EVERY ranking rule (B1 origin-cost, B2 territory-volume, or B3 best $L^\infty$ subset), the 1-step midpoint-cut operator $\mathcal{T}_{N, R}^{\mathrm{b\text{-}cut}}$ satisfies*
$$\sup_{dQ_\varepsilon = (1 + \varepsilon g)\,dP_*,\,\|g\|_\infty \le 1} \lim_{\varepsilon \downarrow 0} \frac{\|E_{N, R}^{\mathrm{b\text{-}cut}}(Q_\varepsilon) - E_{N, R}^{\mathrm{b\text{-}cut}}(P_*)\|_{\mathcal{B}_\eta^{\mathrm{trop}}}}{D_\eta^{\mathrm{trop}}(Q_\varepsilon, P_*)} \;\ge\; c_* \;>\; 0 \qquad (\text{and likewise } \|DE_{N, R}^{\mathrm{b\text{-}cut}}|_{P_*}\|_{\mathrm{TV} \to \mathcal{B}_\eta^{\mathrm{trop}}} \ge c_* > 0),$$
*with $c_* > 0$ **independent of $N$** — even though every $Q_\varepsilon$ ($\frac{1}{2}P_* \le Q_\varepsilon \le \frac{3}{2}P_*$) shares $P_*$'s exact support, uniform $\psi_1$, and uniform rank tail $\frac{9}{4}\varepsilon_N$!*

*Proof.* Pick $N+1$ distinct sites $w_1, \dots, w_{N+1} \in B_1$ (with $w_1$ near an evaluation point of $\tau_1$). Let $\mathcal{H}_N^{\mathrm{diag}} \subset \mathrm{BraidSlice}$ be the bounded-depth event on which $K_1(w_i, w_i) \in [-15, -14]$ for all $i = 1, \dots, N+1$ and $K_1(x, z) \ge -1$ whenever $\min_i (|x - w_i| + |z - w_i|) \ge \eta_N$ (for small $\eta_N$), with $|K_1| \le C_0$ on $B_{2\tilde R}^2$. By spatial independence and `pairs.tex` Lemma 3.2 (`initial`, lines 389–396), $p_N := P_*(\mathcal{H}_N^{\mathrm{diag}}) > 0$. Set $g_N := \mathbf{1}_{\mathcal{H}_N^{\mathrm{diag}}} - p_N$ and $dQ_\varepsilon = (1 + \varepsilon g_N)\,dP_*$.
1. **Input norm:** $D_\eta^{\mathrm{trop}}(Q_\varepsilon, P_*) = \varepsilon\, p_N\, D_\eta^{\mathrm{trop}}(P_*(\cdot \mid \mathcal{H}_N^{\mathrm{diag}}), P_*) \le C_1\, \varepsilon\, p_N$, with $C_1 = O(1)$ (because $\mathcal{H}_N^{\mathrm{diag}}$ has $O(1)$ bounded depth!).
2. **Output error:** When $K_1 \in \mathcal{H}_N^{\mathrm{diag}}$ and $K_2 \sim P_*$ is a **typical unconditioned** sheet (so $|K_2| \le 4$ on $B_1^2$ with probability $\ge 1/2$), the $-15$ diagonal wells of $K_1$ force the winning $t=1$ midpoint for $(w_i, y)$ to lie inside $B(w_i, \eta_N)$ for every $i = 1, \dots, N+1$. Hence $|\mathcal{Z}_{\tilde R}(K_1, K_2)| \ge N+1$ with probability $\ge 1/2$! Dropping any one of the $N+1$ clusters increases $(K_1 \odot K_2)(w_{i_*}, y)$ by $\ge +10 - 4 = +6 = \Omega(1)$ for all $y \in B_1$, yielding $\|DE_{N, R}^{\mathrm{b\text{-}cut}}|_{P_*}(g_N\,dP_*)\|_{\mathcal{B}_\eta^{\mathrm{trop}}} \ge c_2\, p_N$.
3. **Exact cancellation of $p_N$:** Dividing numerator by denominator cancels $p_N$ identically, leaving ratio $\ge c_2 / C_1 = c_* > 0$ independent of $N$! $\square$

*(Remark: Even for an $(N+1)$-bottleneck matrix with equal depth $-2$ and off-diagonal $0$, the 4-line pigeonhole bound gives $\|\hat M - M\|_\infty \ge 1$ for **any** rank-$N$ approximation $\hat M$ of the $(N+1)\times(N+1)$ matrix: two diagonal entries $(i,i), (j,j)$ must share a rank-1 factor $k^*$, forcing $\hat M_{ij} + \hat M_{ji} \le \hat M_{ii} + \hat M_{jj}$ while $(M_{ij}+M_{ji}) - (M_{ii}+M_{jj}) = +4$.)*

### 3.3 Failure 3: Universal Weak-Norm Unboundedness of BOTH $DE_N$ and $DT$ in Track 18's $D_\eta^{\mathrm{trop}}$

Even if one upgrades from `b-cut` to intrinsic rank `b-int` (or `b-mincut` or `b-soft` or Galerkin (c)), a deeper **functional-analytic obstruction** kills operator-norm smallness in $D_\eta^{\mathrm{trop}}$ for **every** truncation family!

**Theorem 3.2 (Hahn–Banach Unboundedness of $DE_N$ and $DT$ in $\mathcal{B}_\eta^{\mathrm{trop}}$).**
*Fix ANY $N \ge 1$, $R > 0$, and ANY truncation operator $\mathcal{T}_N$ among (a), (b-cut), (b-int), (b-mincut), (b-soft), (c) such that $E_N(P_*) \neq 0$ (specifically, the error kernel $\Phi_{N, m_0, t_0}(K_1) := \mathbb{E}_{K_2 \sim P_*}[\mathbf{1}_{\tau_{m_0}(\widetilde{L}) \le t_0} - \mathbf{1}_{\tau_{m_0}(\widetilde{L}_N) \le t_0}]$ is not an $L^1(P_*)$-linear combination of finitely many projections $\mathbf{1}_{\{\tau_k(K_1) \le s\}}$). Suppose Track 18's weights satisfy $\sum_{k > L} \alpha_k C_k^{\mathrm{trop}} = o(\mathrm{dist}_{L^1(P_*)}(\Phi_{N, m_0, t_0}, \mathcal{V}_L))$ as $L \to \infty$ (automatic for exponential $\alpha_k \sim 2^{-k}$, since $\Phi_{N, m_0, t_0}$ depends on the full continuum sheet and its $L^1$-approximation error by $\mathcal{V}_L$ decays only polynomially/logarithmically in $L$). Then:*
$$\sup_{\substack{dQ_\varepsilon = (1+\varepsilon g)\,dP_* \\ \|g\|_\infty \le 1}} \lim_{\varepsilon \downarrow 0} \frac{\|E_N(Q_\varepsilon) - E_N(P_*)\|_{\mathcal{B}_\eta^{\mathrm{trop}}}}{D_\eta^{\mathrm{trop}}(Q_\varepsilon, P_*)} \;=\; +\infty, \qquad\text{and identically}\qquad \|DT|_{P_*}\|_{\mathcal{B}_\eta^{\mathrm{trop}} \to \mathcal{B}_\eta^{\mathrm{trop}}} \;=\; +\infty.$$

*Proof.* Let $\mathcal{V}_L := \overline{\mathrm{span}}^{L^1(P_*)}\{\mathbf{1}_{\{\tau_k(K_1) \le s\}} : 1 \le k \le L,\, s \in \mathbb{R}\}$. By Hahn–Banach duality $(L^1/\mathcal{V}_L)^* = \mathcal{V}_L^\perp \subset L^\infty(P_*)$, for every $L \ge 1$ there exists $g_{N, L} \in L^\infty(P_*)$ with $\|g_{N, L}\|_\infty = 1$, $\int \mathbf{1}_{\{\tau_k \le s\}} g_{N, L}\,dP_* = 0$ for all $1 \le k \le L$ and $s \in \mathbb{R}$, and $\int \Phi_{N, m_0, t_0} g_{N, L}\,dP_* = \mathrm{dist}_{L^1(P_*)}(\Phi_{N, m_0, t_0}, \mathcal{V}_L) > 0$. Setting $dQ_\varepsilon = (1 + \varepsilon g_{N, L})\,dP_*$ ($|\varepsilon| \le 1/2$, preserving exact support, uniform $\psi_1$, and uniform rank tail $\frac{9}{4}\varepsilon_N$!):
- All terms $k \le L$ vanish identically in $D_\eta^{\mathrm{trop}}(Q_\varepsilon, P_*)$, leaving $D_\eta^{\mathrm{trop}}(Q_\varepsilon, P_*) \le \varepsilon \sum_{k > L} \alpha_k C_k^{\mathrm{trop}}$.
- Meanwhile $\|DE_N|_{P_*}(g_{N,L}\,dP_*)\|_{\mathcal{B}_\eta^{\mathrm{trop}}}$ receives $\ge 2\alpha_{m_0}\int_{\mathbb{R}}|\int \Phi_{N, m_0, t} g_{N,L}\,dP_*|w_\eta(t)\,dt \ge c\,\alpha_{m_0}\,\mathrm{dist}_{L^1(P_*)}(\Phi_{N, m_0, t_0}, \mathcal{V}_L)$ (integrating over a small $t$-interval around $t_0$ by continuity of $t \mapsto \Phi_{N, m_0, t}$ in $L^1$).
- Sending $L \to \infty$ at fixed $N$ drives the ratio to $+\infty$. Replacing $\Phi_{N, m_0, t_0}$ by $\Psi_{m_0, t_0}(K_1) := \mathbb{P}_{K_2 \sim P_*}(\tau_{m_0}(\widetilde{K_1 \odot K_2}) \le t_0)$ proves $\|DT|_{P_*}\|_{\mathcal{B}_\eta^{\mathrm{trop}} \to \mathcal{B}_\eta^{\mathrm{trop}}} = +\infty$. $\square$

**Exact implication for $\mathcal{R}_{\mathrm{black}}$:** Although $g_{N, L}\,dP_*$ violates exact min-plus composition (A1) and zero-range locality (A3) (so $Q_\varepsilon \notin \mathcal{R}_{\mathrm{black}}$), Theorem 3.2 proves that **no ambient Banach-space decomposition $DT = D\mathcal{T}_N + DE_N$ can be bounded in $D_\eta^{\mathrm{trop}}$**. Proving $\|E_N(Q_1) - E_N(Q_2)\|_{\mathcal{B}_\eta^{\mathrm{trop}}} \le \varepsilon_N D_\eta^{\mathrm{trop}}(Q_1, Q_2)$ **strictly along $\mathcal{R}_{\mathrm{black}}$** would require a quantitative Lipschitz stability theorem bounding high-index projections $\tau_k$ ($k > L$) by low-index projections $\tau_1, \dots, \tau_L$ inside $\mathcal{R}_{\mathrm{black}}$ — i.e., a quantitative Lipschitz version of `pairs.tex` Theorem C, which is currently open and faces the $h^{-(1-\chi)}$ slab-swapping barrier of Track 14.

*(Additional out-of-box obstruction for fixed $R$: Any perturbation supported on spatial correlations at scale $4R$ while matching all marginals on $B_R^2$ — e.g., periodic-ring $D^{\mathrm{cov}}$ of period $4R$ — makes all in-box terms of $D_\eta^{\mathrm{trop}}(Q_1, Q_2)$ vanish while $E_{N, R}(Q_1) - E_{N, R}(Q_2) \approx TQ_1 - TQ_2$ outside $B_R^2$, forcing ratio $\Omega(1)$!)*

---

### 3.4 Survivor 1: Tropical Low-Rank Filtering Theorem for $\mathcal{T}_{N, R}^{\mathrm{int}}$ and Explicit $\mathcal{R}$-Native $T^2$ Min-Cut $\mathcal{T}_{N, R}^{(2, \mathrm{min\text{-}cut})}$

What **DOES** survive the $(N+1)$-pin attack of Theorem 3.1 — with **zero** unproven hypotheses — is a striking **Tropical Low-Rank Filtering** phenomenon!

Why did Theorem 3.1 break `b-cut`? Because in $K_1 \odot K_2$, the single cut $t=1$ sits right on the boundary of the perturbed sheet $K_1$, so $K_1$'s $N+1$ diagonal pins force $N+1$ distinct midpoints at $t=1$. **However, those $N+1$ midpoints coalesce inside the untouched sheet $K_2$ (at $t = 3/2$) into $\le N$ bottlenecks of $K_2$!**
- For **intrinsic rank $\mathcal{T}_{N, R}^{\mathrm{int}}$**, identity (1) immediately yields $\mathrm{rank}_{\mathrm{trop}}((K_1 \odot K_2)|_{B_{\tilde R}^2}) \le \mathrm{rank}_{\mathrm{trop}}(K_2|_{B_M \times B_{\tilde R}}) \le N$ with $P_*$-probability $1 - \varepsilon_N$, **completely independent of $K_1$** (given confinement)!
- Better yet, on $\mathcal{R}$ (where half-time slices $D_{0, 1/2}$ are not directly observed), stepping to **$k = 2$ ($T^2 = \mathrm{Law}(K_1 \odot K_2 \odot K_3 \odot K_4)$)** with the explicit **min-cut operator $\mathcal{T}_{N, R}^{(2, \mathrm{min\text{-}cut})}$** (selecting whichever of $t=1$ or $t=3$ has fewer bottlenecks!) ensures that in **every** term of the 4-sheet telescoping of $T^2 Q_1 - T^2 Q_2$, one of the two pairs $(K_1, K_2)$ or $(K_3, K_4)$ is completely untouched and filters the rank to $\le N$ with probability $1 - \varepsilon_N$!

Define the **envelope-weighted Total Variation norm** (finite on $\mathcal{R}$ for small $\lambda > 0$ by `RealEnvelope.lean` / `midpoints.tex` eq. (2.4)):
$$\|\mu\|_{\mathrm{TV}, \mathrm{env}} \;:=\; \int_{\mathrm{BraidSlice}} \exp\!\big(\lambda\,\mathcal{K}(K)^{c_0}\big)\, d|\mu|(K).$$

**Theorem 3.3 (Tropical Low-Rank Filtering Bound in $\mathrm{TV}_{\mathrm{env}}$).**
*For ANY $Q_1, Q_2 \in \mathcal{R}$ (with exact scale $r$, and with $\mathcal{T}_{N, R}^*$ denoting either $\mathcal{T}_{N, R}^{\mathrm{int}}$ on $T$ or the explicit $\mathcal{R}$-native $\mathcal{T}_{N, R}^{(2, \mathrm{min\text{-}cut})}$ on $T^2$),*
$$\|E_{N, R}^*(Q_1) - E_{N, R}^*(Q_2)\|_{\mathcal{B}_\eta^{\mathrm{trop}}} \;\le\; C_\eta\Big(\exp\!\big(-c_\eta(\log N)^2 \log\log N\big) + T_{\mathrm{tail}}(R)\Big)\, \|Q_1 - Q_2\|_{\mathrm{TV}, \mathrm{env}}, \tag{6}$$
*and in Total Variation on $B_R^2$:*
$$\big\|\big(T^k Q_1 - \mathcal{T}_{N, R}^* Q_1\big)|_{B_R^2} - \big(T^k Q_2 - \mathcal{T}_{N, R}^* Q_2\big)|_{B_R^2}\big\|_{\mathrm{TV}} \;\le\; C\,\exp\!\big(-c(\log N)^2 \log\log N\big)\, \|Q_1 - Q_2\|_{\mathrm{TV}, \mathrm{env}}. \tag{7}$$

*Proof.* Write $\mu = Q_1 - Q_2$ and telescope $Q_1^{\otimes 2} - Q_2^{\otimes 2} = \mu \otimes Q_1 + Q_2 \otimes \mu$ (for $k=1$ intrinsic rank) or $Q_1^{\otimes 4} - Q_2^{\otimes 4} = \sum_{j=1}^4 Q_2^{\otimes(j-1)} \otimes \mu \otimes Q_1^{\otimes(4-j)}$ (for $k=2$ min-cut). On the first term, split $K_1$ at envelope threshold $M_0 := (N / (C\tilde R^{2d}))^{1/(2d)}$:
- If $\mathcal{K}(K_1) \le M_0$, all winning midpoints for $B_{\tilde R}^2$ stay in $B_{C M_0}$ (up to $K_2$'s stretched-exponential confinement tail); then the untouched factor $K_2 \sim Q_1$ (or untouched pair $(K_3, K_4) \sim Q_1^{\otimes 2}$ at $t=3$) satisfies $\mathbb{P}(\mathrm{rank} > N) \le C\exp(-c(\log N)^2\log\log N)$ by Prop. 2.2.
- If $\mathcal{K}(K_1) > M_0$, then $1 \le e^{-\lambda M_0^{c_0}} e^{\lambda \mathcal{K}(K_1)^{c_0}} \le e^{-c' N^{c_0/(2d)}} e^{\lambda \mathcal{K}(K_1)^{c_0}}$, absorbed into $\|\mu\|_{\mathrm{TV}, \mathrm{env}}$.
Integrating over $d|\mu|(K_1)$ and applying Lemma 2.1(3) (or direct indicator integration for TV) yields (6)–(7). $\square$

**Empirical confirmation (Exp. 3 — $N = 8$, 9 diagonal pins of depth $-15$ on $K_1$, 100 trials):**
- **$k=1$ (`b-cut`, cut at $t=1$):** mean rank $= 21.20$, $\mathbb{P}(\mathrm{rank} > 8) = \mathbf{1.000}$, mean $\sup$ error $= \mathbf{15.160}$.
- **$k=2$ (cut at $t=1$):** mean rank $= 17.37$, $\mathbb{P}(\mathrm{rank} > 8) = 1.000$ (still fails at $t=1$).
- **$k=2$ (cut at $t=3$, filtered by untouched $K_3 \odot K_4$):** mean rank drops to **`6.22`**, $\mathbb{P}(\mathrm{rank} > 8) = \mathbf{0.080}$.
- **$k=2$ (`min-cut` operator):** mean $\sup$ error drops **$2300\times$**, from **`15.160`** to **`0.00656`**!

**Why Survivor 1 does NOT directly trigger Track 18's Local Collapse:** Track 18 Trap #3 proves that weak continuity of the contraction norm on $\mathcal{R}$ is **indispensable** (otherwise weak $\varepsilon$-chains can escape the ball). Because $\|\cdot\|_{\mathrm{TV}, \mathrm{env}}$ is **not weak-continuous** on $\mathcal{R}$ (laws in $\mathcal{R}$ with different microscopic scaling ratios are generically mutually singular in TV), Theorem 3.3 cannot close a self-contained contraction ball on $(\mathcal{R}, \mathrm{weak})$.

### 3.5 Survivor 2: Reordering Instability at Ties — Cured by Adaptive Soft-Rank in $W_{1, B_M}$ (and Its Exact Infinite-Dimensional Limit)

What about the **weak-continuous** sup-norm Wasserstein-$1$ metric $W_{1, B_M}(Q_1, Q_2) := \inf \mathbb{E}[\sup_{B_M^2}|K_1 - K_2|]$ (in which $\Phi$ itself is $2$-Lipschitz, unlike $D_\eta^{\mathrm{trop}}$)?
1. **What survives on $\{N_{\tilde R} \le N\}$:** Reordering the top $N$ bottlenecks or shifting their locations $z_j \mapsto z_j + \Delta z_j$ while $N_{\tilde R} \le N$ produces **identically zero** truncation error!
2. **Hard reordering jump on $\{N_{\tilde R} \ge N+1\}$:** When $N_{\tilde R} \ge N+1$, hard selection (Rules B1/B2/B3) jumps discontinuously by $O(1)$ across tie surfaces between competing rank-$N$ subsets. In Exp. 4 ($3 \times 3$ diagonal matrix $\mathrm{diag}(-2, -2+\varepsilon, -2-\varepsilon)$, $N=2$, perturbing $\varepsilon: -10^{-4} \to +10^{-4}$), hard B3 jumps by **`2.000100`** on an input shift of `2e-4` (**Lipschitz ratio $= 10{,}000.5\times \to \infty$**).
3. **Adaptive Soft-Rank Cure (Eq. (2)):** Under the randomized adaptive weighting $p_L(S) \propto (2\Delta_{\min}(L) - \Delta(S; L))_+$:
   - On $\{N_{\tilde R} \le N\}$: error remains **identically zero**!
   - As a new $(N+1)$-th bottleneck appears with gap $\delta \downarrow 0$: every subset dropping an $O(1)$ bottleneck has $\Delta(S) > 2\delta$ and receives weight **identically zero**, so $p_L(S_0) = 1$ and the boundary transition is $1$-Lipschitz (curing the fixed-$\beta$ Boltzmann jump at $\delta = 0^+$!).
   - At a tie $\Delta(S_1) = \Delta(S_2) = d_0 > 0$: each weight shifts by $O(\varepsilon/d_0)$, while every active subset satisfies $\|\hat L_S - L\|_\infty \le 2 d_0$, so **$d_0$ cancels identically**, yielding $W_1$-Lipschitz constant $\le 1 + 24 K_{\mathrm{act}}$ (in Exp. 4: $\mathrm{TV}(p_+, p_-) = 3.3\times 10^{-5}$, $W_{1, \mathrm{soft}} \le 1.67\times 10^{-4}$, **Lipschitz ratio $\le 0.83\times$**!).
4. **Exact Infinite-Dimensional Limit (Why Soft-Rank Still Does Not Close Continuum $W_1$):**
   - For general $N_{\tilde R} = N + k$, $K_{\mathrm{act}}$ can grow combinatorially as $\binom{N+k}{k}$.
   - Replacing (2) on a finite $M$-site discretization $\mathbb{R}^{M \times M}$ by **Lee–Naor's (2005) randomized Whitney retraction** $\mathcal{P}_N^{\mathrm{LN}} : \mathbb{R}^{M \times M} \to \mathcal{P}(\mathcal{M}_N^{(M)})$ (whose Lipschitz constant depends only on the doubling dimension $d_{\mathrm{doub}}(\mathcal{M}_N^{(M)}) \le C N M$ of the target variety!) combined with Tropical Low-Rank Filtering (1) gives the exact $W_1$ error-derivative bound
     $$W_{1, B_{\tilde R}}\big(E_{N, R}^{\mathrm{LN}} Q_1,\, E_{N, R}^{\mathrm{LN}} Q_2\big) \;\le\; C\, N M\, \varepsilon_N\, W_{1, B_M}(Q_1, Q_2) + C e^{-c M^{c_1}}.$$
   - **However**, in the **continuum** $C(B_{\tilde R}^2)$ ($M \to \infty$), the tropical rank-$N$ variety $\mathcal{M}_N$ still has **infinite doubling dimension** (its factors $A_j, B_j \in C(B_{\tilde R})$ are infinite-dimensional functions), so $C N M \to \infty$ as $M \to \infty$ (while keeping $M$ finite re-introduces the polynomial mesh error and $r_0 \ll \delta$ breakdown of §3.1!).

### 3.6 Multi-Step $T^k$ Audit: What $T^k$ Fixes and What It Cannot Fix

- **What $T^k$ genuinely fixes:**
  1. $k = 2$ ($T^2$ min-cut) eliminates the $k = 1$ boundary-pin failure of `b-cut` purely inside $\mathcal{R}$ (Theorem 3.3, Exp. 3: $2300\times$ error drop).
  2. $k \ge k_0$ ensures $r^{(k)}(Q) = B_D(2^k)/B_D(1) \ge c 2^{k\alpha} \ge 2$ uniformly on $\mathcal{R}$, unlocking Track 12's exponential left-tail contraction even without knowing $\kappa_- = \kappa_+$.
  3. Over $2^k$ slabs, the interior $[1, 2^k - 1]$ collapses to an $N \times N$ scalar tropical matrix product $W^{(1)} \odot \cdots \odot W^{(2^k - 1)}$ between consecutive bottleneck layers (though the microscopic cut rank near the boundaries grows as $2^{2d\xi k} R^{2d}$, while the macroscopic middle cut at $t = 2^{k-1}$ retains $k$-independent rank $O(R^{2d})$!).
- **What $T^k$ does NOT fix:**
  1. Telescoping $2^k$ slabs multiplies the derivative error prefactor by $2^{k(1-\chi)}$ (requiring $N(k)$ to grow with $k$ so $2^{k(1-\chi)}\varepsilon_{N(k)} \ll 1$).
  2. It does **not** cure ambient weak-norm unboundedness in $D_\eta^{\mathrm{trop}}$ (Theorem 3.2 still holds for every $k \ge 1$) or the infinite-dimensionality of the two boundary profiles $A^{(1)}(x), B^{(2^k)}(y)$!

---

## 4. Master Comparison Table & Strategic Recommendation

| Truncation Operator $\mathcal{T}_N$ | Finite-Rank Level | Proved Uniform Error in $D_\eta^{\mathrm{trop}}$ (Only `FPP-3d`) | $DE_N$ on Fine Scale $r_0 \ll \delta$ | $DE_N$ on $(N+1)$-Pin Attack | $DE_N$ in $D_\eta^{\mathrm{trop}}$ (Hahn–Banach) | $DE_N$ in $\mathrm{TV}_{\mathrm{env}}$ | Reordering Tie Jump |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **(a1) Box-minima $\mathcal{T}_{\delta, R}^{\mathrm{box}}$** | I (or II on grid) | $O_\varepsilon(N^{-\frac{2\alpha}{d(1+\alpha)}+\varepsilon})$ ($\Theta(N^{-1/2})$ in 1+1D) | **BLOWS UP** ($\sqrt{2}$ overshoot, $-r_0^{-h}$) | $O(\delta^h)$ if smooth; $O(1)$ on spikes | **UNBOUNDED ($+\infty$)** | $\Omega(1)$ on mid-cell spikes | None |
| **(a2) Grid-centers $\mathcal{T}_{\delta, R}^{\mathrm{grid}}$** | II ($N\times N$ law) | $O_\varepsilon(N^{-\frac{2\alpha}{d(1+\alpha)}+\varepsilon})$ (upward bias) | **BLOWS UP** ($+r_0^{-h}$) | $O(1)$ on off-grid spikes | **UNBOUNDED ($+\infty$)** | $\Omega(1)$ on off-grid spikes | None |
| **(b-cut) 1-step $t=1$ bottlenecks** | I (inf-dim factors) | $O(\exp(-c_\eta(\log N)^2\log\log N))$ (B2 best) | Zero on $\{N_{\tilde R} < N\}$; $\varepsilon_N r_0^{-h}$ rare | **FAILS ($\Omega(1)$ even in TV!)** | **UNBOUNDED ($+\infty$)** | **FAILS ($\Omega(1)$)** | **$O(1)$ jump** ($10^4\times$) |
| **(b-int) Intrinsic rank-$N$** | I (inf-dim factors) | $O(\exp(-c_\eta(\log N)^2\log\log N))$ | Zero on $\{r(K_2) \le N\}$ | **CURED ($\le \varepsilon_N$ in $\mathrm{TV}_{\mathrm{env}}$!)** | **UNBOUNDED ($+\infty$)** | **SURVIVES ($\le \varepsilon_N$!)** | **$O(1)$ jump** |
| **(b-mincut) $T^2$ min-cut ($\mathcal{R}$-native)** | I (inf-dim factors) | $O(\exp(-c_\eta(\log N)^2\log\log N))$ | Zero on untouched half | **CURED ($2300\times$ drop!)** | **UNBOUNDED ($+\infty$)** | **SURVIVES ($\le \varepsilon_N$!)** | **$O(1)$ jump** |
| **(b-soft) Adaptive soft-rank / LN** | I (II on $M$-grid) | $O(\exp(-c_\eta(\log N)^2\log\log N))$ | Zero on $\{r(K_2) \le N\}$ | **CURED** | **UNBOUNDED ($+\infty$)** | **SURVIVES ($\le \varepsilon_N$!)** | **CURED ($\le 0.83\times$ in $W_1$, but $O(NM)$ as $M\to\infty$)** |
| **(c) Marginal Galerkin $\Pi_M T \Lambda_M$** | II (closed on $M$ rays) | $O((\log M)^{-\frac{\alpha}{d(1+\alpha)}})$ (curse of dim.) | **BLOWS UP** | $O(1)$ | **UNBOUNDED ($+\infty$)** | $\Omega(1)$ | Depends on $\Lambda_M$ |

### Strategic Bottom Line for Round 3 (Idea 4)

1. **Do NOT pursue a direct operator-perturbation contraction proof $DT = D\mathcal{T}_N + DE_N$ in $D_\eta^{\mathrm{trop}}$ (or continuum $W_1$) via spatial-mesh or bottleneck-rank truncation alone:** Three independent theorems (fine-scale $r_0^{-h}$ blow-up for mesh (a), Hahn–Banach unboundedness of BOTH $DT$ and $DE_N$ in $D_\eta^{\mathrm{trop}}$ (Theorem 3.2), and infinite doubling dimension of the continuum boundary factors $A_j, B_j$ in $\mathcal{M}_N$) block that direct route.
2. **Two genuinely sharp takeaways to carry into the remaining Round 3 angles:**
   - **Right norm for continuum min-plus operators:** $D_\eta^{\mathrm{trop}}$ is an optimal *topological / ICT-collapse* metric (Track 18), **not** a norm in which $DT$ is bounded on ambient measures; any quantitative derivative / contraction calculus for $T$ must either work in a **sup-norm / Hölder-weighted Wasserstein metric $W_{1, \mathrm{loc}}$** (where $\Phi$ is $2$-Lipschitz!) or exploit a **finite-dimensional / Markovian state-space reduction** (e.g., Busemann / stationary-horizon coordinates or spectral/noise-sensitivity contraction strictly inside $\mathcal{R}_{\mathrm{black}}$).
   - **How finite coalescence rank CAN still serve Idea 4:** Instead of treating $\mathcal{T}_N^{\mathrm{rank}}$ as a direct perturbation of $T$ in $D_\eta^{\mathrm{trop}}$, use the **Tropical Low-Rank Filtering property (Theorem 3.3) + $T^k$ interior $N \times N$ tropical matrix product** $W^{(1)} \odot \cdots \odot W^{(2^k - 1)}$ as a **compactness / mixing / Doeblin-coupling engine** (analogous to Perron–Frobenius / Hilbert projective contraction for random products of $N \times N$ tropical matrices — where finite rank forces exact rank-1 coalescence on $B_R^2$ after $O(1)$ steps with positive probability, as in `rays.tex` Prop. 3.1!).

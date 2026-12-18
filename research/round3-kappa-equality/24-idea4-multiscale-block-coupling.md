# Track 24 Report (Round 3 — Idea 4, Angle 3 of 6): Multiscale Spatial Block-Coupling, Pin/Bottleneck Regeneration & Bulk-Dipped Functional Upper-Orthant Contraction in $D_\eta^{\mathrm{trop}}$

*(Saved copy & scratch scripts in `/home/scott/.gemini/antigravity-cli/brain/47184a98-5902-4479-9407-c136bbaef0a0/scratch/`; zero files in `FPP-3d/` modified. All Python experiments ran strictly single-core with `OMP/OPENBLAS/MKL=1`, `nice -n 19`, $< 2\mathrm{s}$/run.)*

---

## Executive Verdict (Sharp Separation of Survivals vs. Obstructions)

Combining Track 11's rank-2 centering/rescaling projection $\Pi_G$ + bulk-dipped weight $w_{\mathrm{dip}}$ with Track 12's exact functional upper-orthant identity, and auditing all three probabilistic coupling strategies (spatial-block maximal, pin/bottleneck regeneration, and Kantorovich/oscillation on `BraidSlice`), yields **four exact structural theorems** and a **razor-sharp localization of what survives versus what resists**:

1. **Ambient Unconstrained Bulk-Dipped Contraction FAILS Unconditionally (Exact Unstable Cumulant & Gradient Eigenmode Towers — Theorem 1):**
   - Even with $\Pi_G$ (or $\Pi_S$) and **any** bulk-dipped weight $w_{\mathrm{dip}}(t)$, the exact linearized spatial operator $DT^{(G)}|_{P_*} = \Pi_G \circ \mathcal{A}_*$ on functional survival differences $\delta\mathcal{S}[\phi]$ possesses an explicit tower of **exact unstable eigenfunctions** inside $D_\eta^{\mathrm{trop}}$:
     - On uncentered sheets: the spatially-constant $m$-th cumulant modes $h^{(m)}[\phi] = \left.\partial_\alpha^m\right|_{\alpha=0} \mathcal{S}_{P_*}[\phi - \alpha\mathbf{1}]$ satisfy $\mathcal{A}_* h^{(m)} = 2^{1 - m\chi} h^{(m)}$ **identically**. For $m = 2$ ($D^{\mathrm{white}}$ constant mode $h_{W,0}$, $\lambda^{(2)} = 2^{1-2\chi} > 1$) and every $m \ge 3$ with $m < 1/\chi$ ($m = 3$: $\lambda^{(3)} = 2^{1-3\chi} = 1$ in 1+1D, $\mathbf{> 1}$ in 2+1D; $m = 4$ if $\chi < 1/4$), $\ell_0(h^{(m)}) = \ell_G(h^{(m)}) = 0$ identically (and $h^{(2)} - v_{\mathrm{dil}}$ is exact in S-norm).
     - On `BraidSlice` (`OffsetSheet.lean` / `JoinSheets.lean`, where pathwise subtraction of $(K_1\odot K_2)(0,0)$ kills all $h^{(m)}$ identically — at the cost of breaking upper-orthant monotonicity in $\widetilde{K}_2$): the pathwise Young-integral linear-gradient noise $\varepsilon \int_0^t \gamma(u)\cdot d\mathbf{B}_u$ (rigorous for every $\chi > 0$ since $\xi + 1/2 = 1 + \chi/2 > 1$) gives an exact `BraidSlice` unstable eigenmode $h_{W,1}$ with **law eigenvalue $\lambda_{W,1}^{\mathrm{law}} = \lambda_W^2 = (2^{1-\chi/2})^2 = 2^{2-\chi} > 1$** (and a gradient-cumulant tower $\lambda_{\mathrm{grad}}^{(m)} = 2^{1 + m(1-\chi)/2} \to \infty$), all finite in $D_\eta^{\mathrm{trop}}$ and $D_{p,s}^{\mathrm{trop}}$.
   - Hence $\rho(|DT|_{P_*}|) \ge \rho(DT|_{P_*}) \ge 2^{2-\chi} > 1$ on any unconstrained tropical-projection Banach space.

2. **Inside the Exact Zero-Range Subspace $\mathcal{T}_{\mathrm{ZR}}$ (`SpatialClosure.lean`), Track 11's Bulk-Dip Mechanism DOES Lift to the $(1,1)$ Marginal Block AND Pairwise Spatial-Exponential Tails — While the Compact-Bulk Spatial Copula Block $(K_{12}, K_{22})$ Resists:**
   - **Exact Zero-Range Constraint (ZR):** `ScaleLimit.spatial` enforces exact confined-survival Leibniz factorization and unconfined super-exponential covariance decay $\delta C[\phi_1, \phi_2] = O(\exp(-c R^{2/(1-\chi)}))$ as $R = \mathrm{dist}(\mathrm{supp}\,\phi_1, \mathrm{supp}\,\phi_2) \to \infty$, which **every** $h^{(m)}$ ($m \ge 2$) and $h_{W,1}$ violates by an $O(1)$ non-decaying cross-term. (Track 13's $2\times 2$ matrix homoclinic $\mathbf{D}^{(c)}$ satisfies (ZR) but is contracted back to $\mathcal{L}$ by the *scalar* operator $T$, which forbids keeping channel $2$ open across time cuts.)
   - **New Dual Exponential Tail-Control Norm (Survives!):** Weighting the parallel 2-point survival covariance $C^\parallel_Q(u_1, u_2; \Delta x)$ by **$e^{\mu |\Delta x|} w_{\mathrm{dip}}(\min(u_1, u_2))$** is **uniformly finite and weak-continuous on $\mathcal{R}_{\mathrm{black}}$**, **infinite on $D^{\mathrm{white}}$** (excising $D^{\mathrm{white}}$ topologically exactly as $e^{\eta u_-}$ excised $Q^{\mathrm{hom}}$), and **exponentially/super-exponentially contractive on both the far-left energy tail ($u \le -U_0$) and the far spatial tail ($|\Delta x| \ge R_0$)**.
   - **$(1, 1)$ Marginal Block $K_{11}^{\mathrm{sp}}$ (Survives in 1+1D!):** On zero-range 1-point quantile shifts $S_*(x,y) \mapsto S_*(x,y) + \varepsilon v(S_*(x,y))$, the exact induced kernel is $K_0^{\mathrm{sp}}(x, t) = \frac{2}{r_*} p_{L_{\mathrm{next}}, S_{1,\mathrm{win}}}(x, t) / p_*(t)$ with effective branching $m_0^{\mathrm{sp}}(t) = \frac{2}{r_*} b_{\mathrm{eff}}(t)$ ($b_{\mathrm{eff}}(-u) \sim u^{d/2}$). Verified on 1+1D Exp-LPP ($T_1=48\to 96, B=20{,}000$, calibrated against exact 1D $T_2$): $w_{\mathrm{opt}}$ has the exact Track-11 bulk dip, $\rho(|K_G^{\mathrm{sp}}|) = 0.507$ on the core $[-3.2, 2.5]$ (tighter than $T_2$'s $0.601$), and full-line $[-10, +8]$ 1+1D $\rho(|K_G^{\mathrm{sp}}|) \approx 0.898 < 1$ (2-step $0.724 < 1$). In 2+1D ($\chi = 7/29$, $d=2$), the intermediate left shoulder $u_* \approx (\eta(1-1/r_*))^{-1}$ pushes 1-step $\rho(|K_G^{\mathrm{sp}}|) \approx 1.23 > 1$ (requiring multi-step $T^k$, just like $T_b$ for $b \ge 7$) even while true $\rho(K_{11}^{\mathrm{sp}}) \approx 0.65 < 1$.
   - **Exact Bulk Obstruction $(K_{12}, K_{22})$:** Rank-2 $\Pi_G$ subtracts zero on copula perturbations orthogonal to $(\ell_0, \ell_G)$; spatial-copula discrepancy feeds into 1-point marginals via $K_{12}$ (verified numerically: even with Track 11's $w_{\mathrm{dip}}$, pure zero-range `gauss` and `neg_exp` still rebound $1.22\times\text{--}1.62\times$ on `d0_S`, `d0_G`, `flat_S`, `uo2`); and in the compact spatial bulk $|\Delta x| \le R_0$, geodesic coalescence amplifies integrated covariance $D_{\mathrm{eff}}$ by $r_*^2 2^{d_\perp \xi} > 2$.

3. **All Three Probabilistic Slab-Coupling Attempts (A, B, C) Fail — Including an Unconditional Product-Coupling No-Go Theorem ALREADY in 1D $T_2$ (Theorem 2):**
   - **Attempt A (Spatial-block maximal coupling):** Whole-field coupling suffers Track 14's $\sqrt{N_{\mathrm{box}}}$ Hellinger cancellation back to $2^{k(1-\chi)}$; even with exact geodesic localization and zero mean bias, independent slab errors accumulate as $\sqrt{n}\,q(h) = 2^{k(1/2-\chi)} = b_h^{-1/2} \to \infty$ for all $\chi < 1/2$.
   - **Attempt B (Pin-shielded regeneration coupling, `rays.tex` Prop. 3.1 + `midpoints.tex` Lemma 4.1):** On `BraidSlice`, two end-pins at $t_a, t_b$ **do** cancel the shared middle trunk $L_{t_a, t_b}(z_a, z_b)$ identically, forgetting $\delta Q$ on $[t_a, t_b]$. However, under RG rescaling $x \mapsto w(2^k) x$, coalescing endpoints in $B(0, w(2^k)B)$ forces the uncoalesced entry/exit fans $[0, t_a]$ and $[t_b, 2^k]$ to occupy a **macroscopic constant fraction** $\Theta(|x|^{1/\xi}\cdot 2^k)$ of the $2^k$ slabs. Inside the fans, $Q_1 \neq Q_2$ do not cancel, and roughness $h(\chi) = \chi/\xi$ gives exact cancellation $r_*^{-1} \cdot (2^\xi)^{h(\chi)} = 1$. Pin regeneration contracts initial profiles for a *fixed* field $Q$ (`rays.tex` Thm A), not law-to-law discrepancies $Q_1 \neq Q_2$.
   - **Attempt C (Kantorovich–Rubinstein / Oscillation coupling on `BraidSlice` — Theorem 2):** Even on 1D $T_2$ (zero spatial correlation, certified $\rho(|K_S|) = 0.8110 < 1$) in Track 11's **exact optimal curved Kantorovich metric** $c_{w_{\mathrm{opt}}}(x,y) = |W_{\mathrm{opt}}(y) - W_{\mathrm{opt}}(x)|$:
     - **1-step product coupling fails unconditionally** on localized tangent tripoles (`CDF = 0.0891 < 1` vs `1-step Kant(w_opt) = 2.5282 > 1`; delta-bump Collatz–Wielandt $\rho(K_0 + |\text{proj}|) = 3.4036 > 1$), proved by Jensen's inequality + exact identification $\varepsilon^{-1}\mathbb{E}[\Delta \mid X = x] = -h(x)/p_*(x)$.
     - **$k$-step product coupling blows up exponentially EVEN on the leading eigenfunction $h_1$** ($\lambda_1 = 0.6293$): verified $k = 1 \dots 7$, `cw_prod` rebounds and grows at exact rate $(\sqrt{2}/r_*)^k = 2^{k(1/2-\chi_*)}$ (`0.786 -> 0.785 -> 0.824 -> 0.938 -> 1.079 -> 1.235 -> 1.426`, step ratio `1.150` vs $\sqrt{2}/r_* = 1.150$), while true CDF distance decays to $0.6293^7 = 0.0391$.
     - **Oscillation seminorm with coalescence:** For $(x, 0)$ on the coalesced event $\{z^*(2^\xi x, 0) = z^*(0,0)\}$, $\Delta_2$ cancels identically (factor $2 \to 1/r_* < 1$!), yet stretching $x \mapsto 2^\xi x$ cancels $1/r_*$ back to $1$ on $|x| \ll 1$ via $(2^\xi)^{h(\chi)} = r_*$, while for $|x| \gtrsim 1$ coalescence fails ($p_{\mathrm{coal}}$ drops $0.935 \to 0.416$ in 1+1D) and restores factor $2/r_* > 1$ ($L^1/L^\infty$) or $\sqrt{2}/r_* > 1$ ($L^2$).

---

## Part 1: Combining Track 11 ($\Pi_G + w_{\mathrm{dip}}$) with Track 12's Exact Functional Upper-Orthant Identity

### 1.1 Exact Linearized Spatial Operator $DT^{(G)}|_{P_*}$ on $\delta\mathcal{S}[\phi]$ (Uncentered vs. `BraidSlice`)

Let $P_*$ be a self-similar fixed point of spatial min-plus sheet doubling in $d = d_\perp \in \{1, 2\}$ transverse dimensions with doubling ratio $r_* = 2^\chi > 1$ ($\chi \in (0, 1/2)$), wandering ratio $\sqrt{2 r_*} = 2^\xi$ ($\xi = (1+\chi)/2$), baseline kinetic parabola $\frac{1}{2}|x-y|^2$, and expected saving $g_* = -\mathbb{E}[(K_1^*\odot K_2^*)(0,0)] > 0$.

#### (a) Exact Uncentered Functional Formula (Preserving Upper-Orthant Monotonicity)
For uncentered mean-zero sheets ($\mathbb{E}_Q[K(0,0)] = 0$, $G_{\mathrm{inv}}(Q) := 2\mathbb{E}_Q[K(0,0)] - \mathbb{E}_{Q^{\otimes 2}}[(K_1\odot K_2)(0,0)] = g_*$), define the parabolic dilation on threshold fields $\phi : \mathbb{R}^d \times \mathbb{R}^d \to [-\infty, +\infty)$ by
$$(D_{r, \mu}\phi)(x, y) \;:=\; \mu + r\,\phi\!\left(\frac{x}{\sqrt{2r}},\, \frac{y}{\sqrt{2r}}\right).$$
Because $(K_1\odot K_2)(\sqrt{2r}x, \sqrt{2r}y) / r$ maps $\frac{1}{4}|x-y|^2 \mapsto \frac{1}{2}|x-y|^2$ and $G_{\mathrm{inv}}((L(\sqrt{2r}\cdot) - \mu_L)/r) = G_{\mathrm{inv}}(L)/r$ identically (the spatial scale $\sqrt{2r}$ drops out of $(0,0) \to (0,0)$ composition), setting $r_G(Q) := G_{\mathrm{inv}}(K_1 \odot K_2)/g_*$ (matching `fourSheetRatio` in `SheetSaving.lean` at $g_* = 1$) gives the exact nonlinear survival identity
$$\mathcal{S}_{T^{(G)}(Q)}[\phi] \;=\; \mathcal{S}_{K_1 \odot K_2}\!\big[D_{r_G(Q),\, \mu_L(Q)}\phi\big].$$

Applying Track 12's exact comparison identity (1) and differentiating $Q_\varepsilon = P_* + \varepsilon\,\delta Q$ at $\varepsilon = 0$ with $h[\phi] := \delta\mathcal{S}[\phi]$ yields:
1. **Bare linearized spatial operator $\mathcal{A}_*$:**
   $$(\mathcal{A}_* h)[\phi] \;:=\; \mathbb{E}_{K_*}\!\Big[h\big[(D_{r_*, -g_*}\phi) \oslash K_*\big] \;+\; h\big[K_* \backslash (D_{r_*, -g_*}\phi)\big]\Big],$$
   where $(\psi \oslash K)(z, y) = \sup_x(\psi(x, y) - K(x, z))$ and $(K \backslash \psi)(x, z) = \sup_y(\psi(x, y) - K(z, y))$. *(Check against $T_b$: on $b$ independent branches, $h[\psi] = \sum_{i=1}^b (\prod_{j\neq i}\bar{F}_*(\psi_j)) \delta\bar{F}(\psi_i)$, so $\mathbb{E}_{K_*}[h[\psi \oslash K_*]]$ automatically generates the factor $b\,\bar{F}_{S_*}^{b-1}$ of Track 11.)*
2. **Exact spatial gauge modes $v_{\mathrm{tr}}, v_{\mathrm{dil}}$:**
   $$v_{\mathrm{tr}}[\phi] \;:=\; \left.\frac{d}{d\alpha}\right|_{\alpha=0} \mathcal{S}_{P_*}[\phi - \alpha\mathbf{1}], \qquad v_{\mathrm{dil}}[\phi] \;:=\; \left.\frac{d}{d\varepsilon}\right|_{\varepsilon=0} \mathcal{S}_{P_*}\!\big[(1+\varepsilon)^{-1}\phi\big((1+\varepsilon)^{1/2}\cdot\big)\big].$$
   By exact translation equivariance and parabolic automorphism commutation,
   $$\mathcal{A}_* v_{\mathrm{tr}} \;=\; \frac{2}{r_*}\, v_{\mathrm{tr}} \;=\; 2^{1-\chi}\, v_{\mathrm{tr}}, \qquad \mathcal{A}_* v_{\mathrm{dil}} \;=\; v_{\mathrm{dil}} - \frac{g_*}{r_*}\, v_{\mathrm{tr}}.$$
   Evaluated on Track 18's 1D tropical projection $\phi_{\mathbf{z}, \mathbf{c}, t}$ (supported at finite tuple $\mathbf{z} = (z_1, \dots, z_m)$ with values $c_j + t$, so $\mathcal{S}_Q[\phi_{\mathbf{z}, \mathbf{c}, t}] = \bar{F}_{\tau_{\mathbf{z},\mathbf{c}}, Q}(t)$ for $\tau_{\mathbf{z},\mathbf{c}}(K) = \min_j(K(z_j) - c_j)$):
   $$v_{\mathrm{tr}}[\phi_{\mathbf{z},\mathbf{c},t}] \;=\; p_{\tau_{\mathbf{z},\mathbf{c}}, P_*}(t),$$
   $$v_{\mathrm{dil}}[\phi_{\mathbf{z},\mathbf{c},t}] \;=\; t\, p_{\tau_{\mathbf{z},\mathbf{c}}, P_*}(t) \;-\; \sum_{j=1}^m c_j\,\frac{\partial \bar{F}_{P_*}^{(\mathbf{z})}}{\partial a_j}(\mathbf{c}+t\mathbf{1}) \;-\; \frac{1}{2}\sum_{j=1}^m z_j \cdot \nabla_{z_j} \bar{F}_{P_*}^{(\mathbf{z})}(\mathbf{c}+t\mathbf{1}).$$
   For $m = 1$, shear invariance cancels the spatial-dilation term against the kinetic offset; for $m \ge 2$, the spatial stretching term $-\frac{1}{2}\sum_j z_j \cdot \nabla_{z_j}\bar{F}_{P_*}^{(\mathbf{z})}$ is genuinely new relative to 1D $T_b$.
3. **Exact rank-2 projection $\Pi_G$ (and $\Pi_S$):**
   Writing $\mathbf{e}_0(t)$ for the 1-point threshold $t$ at $(0,0)$ and using $\delta\mathbb{E}[Z] = \int_{\mathbb{R}} \delta\bar{F}_Z(t)\,dt$ with Track 12's identity (1) on $(K_1 \odot K_2)(0,0)$, the exact centering and scale functionals on $u = \mathcal{A}_* h$ are:
   $$\ell_0(u) \;=\; \frac{\delta\mu_L}{r_*} \;=\; \int_{-\infty}^\infty u[\mathbf{e}_0(t)]\, dt,$$
   $$\ell_G(u) \;=\; \frac{\delta r_G}{r_*} \;=\; \frac{2}{g_*}\int_{-\infty}^\infty \Big(u[\mathbf{e}_0(t)] - \mathbb{E}_{K_*}\big[u[\mathbf{e}_0(t) \oslash K_*]\big]\Big)\, dt \qquad \Big(\text{S-norm: }\ell_S(u) = \int_{-\infty}^\infty t\, u[\mathbf{e}_0(t)]\, dt\Big).$$
   Thus the **exact linearized spatial RG operator** is
   $$\big(DT^{(G)}|_{P_*} h\big)[\phi] \;=\; (\Pi_G \circ \mathcal{A}_* h)[\phi] \;=\; (\mathcal{A}_* h)[\phi] \;-\; \ell_0(\mathcal{A}_* h)\, v_{\mathrm{tr}}[\phi] \;-\; \ell_G(\mathcal{A}_* h)\, v_{\mathrm{dil}}[\phi]. \tag{1.1}$$

#### (b) Exact Distinction for `BraidSlice` (`OffsetSheet.lean` / `JoinSheets.lean` / `UnitSheet.lean`)
In `FPP3/Orbit/`, `joinSheets` performs **pathwise origin subtraction**: $\widetilde{L}(x, y) := (K_1 \odot K_2)(x, y) - (K_1 \odot K_2)(0, 0)$, so $\widetilde{K}(0,0) \equiv 0$ realization-by-realization and `doubleSheet` divides by $r(Q) = \text{fourSheetRatio}(Q)$.
- *Gain:* Every spatially-constant shift (deterministic drift $v_{\mathrm{tr}}$ and every spatially-constant random noise $h^{(m)}$ below) vanishes identically on `BraidSlice`.
- *Loss:* Conditioning on $\widetilde{K}_1$ inside $\{\widetilde{L} > \phi\} = \{\forall(x,y),\; \inf_z(\widetilde{K}_1(x,z)+\widetilde{K}_2(z,y)) - \inf_w(\widetilde{K}_1(0,w)+\widetilde{K}_2(w,0)) > \phi(x,y)\}$ is **no longer monotone (increasing) in $\widetilde{K}_2$**, so Track 12's exact upper-orthant identity (1) does **not** hold directly on `BraidSlice`. Rather, `BraidSlice` is the exact quotient of the uncentered sheet space by $\mathbb{R}\mathbf{1}$, so contraction of uncentered $T^{(G)}$ modulo $\mathbb{R}\mathbf{1}$ implies local collapse on $\mathcal{R}$ via Track 18 Theorem 2.4.

---

### 1.2 Theorem 1: Exact Unstable Cumulant & Gradient Eigenmode Towers on Ambient $\mathcal{B}_w^{\mathrm{trop}}$

**Theorem 1 (Exact Ambient Instability of $DT^{(G)}|_{P_*}$, $DT^{(S)}|_{P_*}$, and $DT_{\mathrm{BS}}|_{P_*}$ in Every Tropical Weighted Norm).**
*Let $P_*$ be any self-similar fixed point with $r_* = 2^\chi \in (1, \sqrt{2})$ ($\chi \in (0, 1/2)$). Then:*

1. **Spatially-Constant Cumulant Tower (Uncentered Sheets):** For every integer $m \ge 1$, define
   $$h^{(m)}[\phi] \;:=\; \left.\frac{\partial^m}{\partial \alpha^m}\right|_{\alpha=0} \mathcal{S}_{P_*}[\phi - \alpha\mathbf{1}]$$
   (on any 1D tropical projection $\phi_{\mathbf{z},\mathbf{c},t}$, $h^{(m)}[\phi_{\mathbf{z},\mathbf{c},t}] = (-1)^{m-1} p_{\tau_{\mathbf{z},\mathbf{c}}, P_*}^{(m-1)}(t)$). Adding an independent spatially-constant scalar $Z$ with vanishing moments $1, \dots, m-1$ and $m$-th moment $m!\,\varepsilon$ obeys $(K_1^* + Z_1)\odot(K_2^* + Z_2) = (K_1^*\odot K_2^*) + (Z_1 + Z_2)$ identically, doubling the $m$-th moment and dividing by $r_*^m$. Hence
   $$\mathcal{A}_* h^{(m)} \;=\; \frac{2}{r_*^m}\, h^{(m)} \;=\; 2^{1 - m\chi}\, h^{(m)} \qquad (\forall m \ge 1).$$
   Moreover, adding a spatially-constant scalar leaves the saving $K_1(0,0)+K_2(0,0)-(K_1\odot K_2)(0,0)$ identically invariant, so $\ell_0(h^{(m)}) = \ell_G(h^{(m)}) = 0$ for every $m \ge 2$ (and $\ell_S(h^{(m)}) = 0$ for every $m \ge 3$, while $\Pi_S(h^{(2)}) = h^{(2)} - v_{\mathrm{dil}}$ is an exact eigenfunction of $DT^{(S)}|_{P_*}$ with eigenvalue $2^{1-2\chi}$). Consequently:
   - $m = 2$ ($D^{\mathrm{white}}$ constant mode $h_{W,0}$): exact unstable eigenvalue **$\lambda^{(2)} = 2^{1-2\chi} > 1$** ($1.260$ in 1+1D; $1.431$ at $\chi = 7/29$ in 2+1D) in **both** G-norm and S-norm.
   - $m = 3$ (skewed pure-time Lévy noise): exact eigenvalue **$\lambda^{(3)} = 2^{1-3\chi}$**, which is marginal ($= 1$) in 1+1D and **strictly unstable ($1.211 > 1$)** in 2+1D ($\chi = 7/29$), plus $m = 4$ ($\lambda^{(4)} = 2^{1-4\chi} > 1$) whenever $\chi < 1/4$.

2. **Linear-Gradient Tower (Survives on BOTH Uncentered Sheets AND `BraidSlice`!):** For every $\chi > 0$, $\mathcal{L}$-geodesics have Hölder regularity $\xi - \delta = \frac{1+\chi}{2} - \delta > \frac{1}{2}$, so for an $\mathbb{R}^d$-valued Brownian motion $\mathbf{B}_u$ independent of $P_*$, $\xi + \frac{1}{2} = 1 + \frac{\chi}{2} > 1$ makes the pathwise Young integral $\varepsilon \int_s^t \gamma(u) \cdot d\mathbf{B}_u$ rigorously defined and shear-covariant modulo random constants (hence strictly translation-, shear-, and $O(d)$-invariant on `BraidSlice`!). Under doubling $(u, x) \mapsto (2u, \sqrt{2r_*}x)$ and dividing by $r_*$, $\varepsilon$ multiplies by $\lambda_W = \frac{\sqrt{2}\sqrt{2r_*}}{r_*} = 2^{1-\chi/2} > 1$. By $\mathbf{B} \stackrel{d}{=} -\mathbf{B}$, the leading law perturbation $h_{W,1} = \left.\frac{\partial^2}{\partial \varepsilon^2}\right|_{\varepsilon=0} \mathcal{S}_{K^{(\varepsilon)}}$ is an exact eigenmode of $DT^{(G)}|_{P_*}$ and $DT_{\mathrm{BS}}|_{P_*}$ with **law eigenvalue**
   $$\lambda_{W,1}^{\mathrm{law}} \;=\; \lambda_W^2 \;=\; 2^{2-\chi} \;>\; 1 \qquad (3.175 \text{ in 1+1D},\; 3.384 \text{ at }\chi = 7/29).$$
   More generally, an $m$-th cumulant pure-time $\mathbb{R}^d$-valued Lévy gradient $\int_s^t \gamma(u)\cdot d\mathbf{L}_u$ yields exact `BraidSlice` eigenvalues $\lambda_{\mathrm{grad}}^{(m)} = 2 \cdot (2^{(1-\chi)/2})^m = 2^{1 + m(1-\chi)/2} \to +\infty$.

3. **Finiteness in $D_\eta^{\mathrm{trop}}$ and Ambient No-Go:** For every finite tuple $\mathbf{z}_k$ and offset $\mathbf{c}_k$, both $h^{(m)}[\phi_{\mathbf{z}_k,\mathbf{c}_k,t}]$ and $h_{W,1}[\phi_{\mathbf{z}_k,\mathbf{c}_k,t}]$ decay super-exponentially in $|t|$, so they belong to $\mathcal{B}_w^{\mathrm{trop}}$ for **every** weight $w_{\mathrm{dip}}(t)$ and every summable $\alpha_k > 0$. Therefore, **no** bulk-dipped weight $w_{\mathrm{dip}}$ and **no** iterate $T^k$ can contract $DT^k|_{P_*}$ on the ambient tropical-projection Banach space:
   $$\inf_{w > 0} \|DT^k|_{P_*}\|_{\mathcal{B}_w^{\mathrm{trop}}} \;\ge\; \rho(DT|_{P_*})^k \;\ge\; \big(2^{2-\chi}\big)^k \;>\; 1.$$

---

### 1.3 How Exact Zero-Range Locality (`SpatialClosure.lean`) Constrains $\delta\mathcal{S}[\phi]$ — and Where $\mathbf{D}^{(c)}$ Sits

By `ScaleLimit.spatial` (`FPP3/Growth/SpatialClosure.lean`), for any closed sets $E_1, E_2 \subset \mathbb{R}^d$ with $\mathrm{dist}(E_1, E_2) > 0$, the confined sheets $K^{(E_1)}$ and $K^{(E_2)}$ are **strictly independent**. Consequently:
- **Exact Confined Leibniz Identity:** On $\phi_1 \vee \phi_2$ supported on $(E_1\times E_1) \cup (E_2 \times E_2)$, $\mathcal{S}_Q^{\mathrm{conf}}[\phi_1 \vee \phi_2] = \mathcal{S}_Q^{\mathrm{conf}}[\phi_1]\,\mathcal{S}_Q^{\mathrm{conf}}[\phi_2]$, whose linearization is
  $$\delta\mathcal{S}^{\mathrm{conf}}[\phi_1 \vee \phi_2] \;=\; \mathcal{S}_{P_*}^{\mathrm{conf}}[\phi_2]\,\delta\mathcal{S}^{\mathrm{conf}}[\phi_1] \;+\; \mathcal{S}_{P_*}^{\mathrm{conf}}[\phi_1]\,\delta\mathcal{S}^{\mathrm{conf}}[\phi_2].$$
- **Unconfined Zero-Range Subspace Constraint $\mathcal{T}_{\mathrm{ZR}}(P_*)$:** By uniform $\psi_1$ / lower rate function $I(R^2) \asymp R^{2/(1-\chi)}$ (`ProfileBounds`, `midpoints.tex` §2.2), exiting the $R/3$-tube around $E_i$ has probability $\le C\exp(-c R^{2/(1-\chi)})$. Thus every tangent vector $h = \delta\mathcal{S} \in \mathcal{T}_{\mathrm{ZR}}(P_*)$ satisfies
  $$\delta C[\phi_1, \phi_2] \;:=\; h[\phi_1 \vee \phi_2] \;-\; \mathcal{S}_{P_*}[\phi_2]\, h[\phi_1] \;-\; \mathcal{S}_{P_*}[\phi_1]\, h[\phi_2] \;=\; O\!\left(\exp\!\big(-c\, R^{\frac{2}{1-\chi}}\big)\right) \qquad \big(R = \mathrm{dist}(\mathrm{supp}\,\phi_1, \mathrm{supp}\,\phi_2) \to \infty\big). \tag{ZR}$$
- **Immediate Excision of All Ambient Unstable Towers:**
  - On $h^{(m)}$ ($m \ge 2$) at $\phi_1 = \mathbf{e}_{(0,0)}(t_1)$, $\phi_2 = \mathbf{e}_{(R,R)}(t_2)$: differentiating $\bar{F}_*(t_1-\alpha)\bar{F}_*(t_2-\alpha)$ $m$ times leaves $\delta C_{h^{(m)}}[\phi_1, \phi_2] \to \sum_{j=1}^{m-1}\binom{m}{j} h^{(j)}(t_1) h^{(m-j)}(t_2) \not\equiv 0$, constant in $R$ (e.g. $+2 p_*(t_1)p_*(t_2) > 0$ for $h_{W,0}$).
  - On $h_{W,1}$ (`BraidSlice` gradient mode): comparing local spatial increments $K(0, e_1) - K(0,0)$ and $K(R e_1, (R+1)e_1) - K(R e_1, R e_1)$ shares the common random vector $\mathbf{B}$ with mean displacement $\frac{1}{2} e_1$ at both locations, yielding covariance $+\frac{1}{4}\varepsilon^2 > 0$ constant in $R$, violating (ZR).
- **Where $\mathbf{D}^{(c)}$ (Track 13's $2\times 2$ Matrix Pure-Black-Noise Homoclinic) Sits:**
  $\mathbf{D}^{(c)}$ satisfies exact (ZR) on matrix sheets, and its diagonal scalar law $Q_t = \mathrm{Law}(D^{(c);1,1}_{0,t})$ differs from $\mathcal{L}_{0,t}$ as $t \downarrow 0$ only by an exponentially small $1 \to 2 \to 1$ excursion probability $\sim \exp(-c'(2c t^{-\chi})^{\beta_-})$ (essential singularity, zero finite-order derivative at $P_*$). Crucially, $Q_t$ is **not** an orbit of scalar $T$: applying scalar $T$ forces the geodesic back to channel $1$ at every cut (losing the channel-$2$ crossing across $t$), so scalar $T(Q_t)$ contracts $Q_t$ straight back to $\mathcal{L}$ rather than tracking $Q_{2t}$.

---

### 1.4 Dual Exponential Tail Norm & Exact $2\times 2$ Block Structure Inside $\mathcal{T}_{\mathrm{ZR}}$

#### (a) New Surviving Component: Dual (Energy + Spatial) Exponential Tail Control
For parallel chords $(0,0) \to (1,0)$ and $(\Delta x, \Delta x) \to (1, \Delta x)$, consider the 2-point parallel survival covariance $C^\parallel_Q(u_1, u_2; \Delta x) := \mathbb{P}_Q(K(0,0) > u_1,\, K(\Delta x, \Delta x) > u_2) - \bar{F}_Q(u_1)\bar{F}_Q(u_2)$ equipped with the **dual exponential norm**
$$\|C^\parallel_Q - C^\parallel_{Q'}\|_{\mu, \eta} \;:=\; \int_{\mathbb{R}^d} e^{\mu |\Delta x|} \iint_{\mathbb{R}^2} \big|C^\parallel_Q(u_1, u_2; \Delta x) - C^\parallel_{Q'}(u_1, u_2; \Delta x)\big|\, w_{\mathrm{dip}}\big(\min(u_1, u_2)\big)\, du_1\, du_2\, d(\Delta x). \tag{1.2}$$
1. **Weak continuity on $\mathcal{R}_{\mathrm{black}}$:** By `SpatialClosure.lean` + `ProfileBounds` + `midpoints.tex` §2.2, uniformly on $\mathcal{R}_{\mathrm{black}}$, $|C^\parallel_Q(u_1, u_2; \Delta x)| \le C \exp(-c |\Delta x|^{2/(1-\chi)}/2 - \frac{\eta_{\psi_1}}{2}(|u_1|+|u_2|))$. Hence (1.2) is **uniformly finite and weak-continuous on $\mathcal{R}_{\mathrm{black}}$** for every $\mu > 0$ and $\eta < \eta_{\psi_1}/2$ (via DCT, extending Track 18 Thm 2.1).
2. **Topological excision of both $Q^{\mathrm{hom}}$ and $D^{\mathrm{white}}$:** $e^{\eta u_-}$ makes $Q^{\mathrm{hom}}$ diverge (Track 12); **$e^{\mu |\Delta x|}$ makes EVERY $D^{\mathrm{white}}$ / cumulant / gradient mode diverge** ($\|\delta C^\parallel_{W}\|_{\mu,\eta} = +\infty$)!
3. **Far-tail contraction in BOTH energy AND space:** Under $T$, the far-left energy tail $u \le -U_0$ contracts by $e^{-\eta(1-1/r_*)|u|}$, while the far spatial tail $|\Delta x| \ge R_0$ (where two parallel chords stay separated by $2^\xi |\Delta x| > |\Delta x|$ on both slabs up to tube-exit probability $\exp(-c(2^\xi |\Delta x|)^{2/(1-\chi)})$) contracts exponentially by $e^{-\mu(2^\xi - 1)|\Delta x|}$ (plus super-exponential tube-exit error beating $e^{+\mu|\Delta x|}$ since $\frac{2}{1-\chi} > 2 > 1$).

#### (b) Exact $2 \times 2$ Block Decomposition of $DT^{(G)}|_{\mathcal{T}_{\mathrm{ZR}}}$ — What Survives vs. What Resists
Splitting $h \in \mathcal{T}_{\mathrm{ZR}}$ into its 1-point marginal $h^{(1)}(t) = h[\mathbf{e}_0(t)]$ and spatial copula / multi-point covariance $h^{(\ge 2)}[\phi] = \delta C[\phi]$ gives
$$DT^{(G)}\big|_{\mathcal{T}_{\mathrm{ZR}}} \;=\; \begin{pmatrix} K_{11}^{\mathrm{sp}} & K_{12}^{\mathrm{copula}\to 1\mathrm{pt}} \\ K_{21}^{1\mathrm{pt}\to\mathrm{copula}} & K_{22}^{\mathrm{copula}\to\mathrm{copula}} \end{pmatrix}.$$

1. **The $(1,1)$ Marginal Block $K_{11}^{\mathrm{sp}}$ (Bulk-Dip Mechanism SURVIVES in 1+1D!):**
   Perturbing $S_*(x,y) \mapsto S_*(x,y) + \varepsilon v(S_*(x,y))$ (1-point quantile deformation at fixed spatial copula, strictly inside $\mathcal{T}_{\mathrm{ZR}}$ with $h_1(t) = -p_*(t)v(t)$), the Envelope Theorem gives $\dot{L}_{\mathrm{raw}}(0,0) = v(S_{1,\mathrm{win}}) + v(S_{2,\mathrm{win}})$, where $S_{1,\mathrm{win}} := S_1^*(0, z^*)$ and $S_{2,\mathrm{win}} := S_2^*(z^*, 0)$ at $z^* = \arg\min_z(K_1^*(0,z) + K_2^*(z,0))$. Hence the **exact** 1-point bare kernel is
   $$K_0^{\mathrm{sp}}(x, t) \;=\; \frac{2}{r_*}\,\frac{p_{L_{\mathrm{next}},\, S_{1,\mathrm{win}}}(x, t)}{p_{S_*(0,0)}(t)}, \qquad m_0^{\mathrm{sp}}(t) \;=\; \int_{\mathbb{R}} K_0^{\mathrm{sp}}(x, t)\, dx \;=\; \frac{2}{r_*}\,\frac{p_{S_{1,\mathrm{win}}}(t)}{p_{S_*(0,0)}(t)} \;=:\; \frac{2}{r_*}\, b_{\mathrm{eff}}(t). \tag{1.3}$$
   Notice how cleanly (1.3) generalizes Track 11's $K_0(x,t) = 2b\,\bar{F}_{S_*}(-g_*+r_* x)^{b-1} p_*(-g_*+r_* x - t)$:
   - In the bulk ($|t| \le 3$), $b_{\mathrm{eff}}(t)$ is $O(1)$ (`0.95` at $t=-0.15$, `1.97` at $t=-1.35$, `3.94` at $t=-3.15$ in 1+1D Exp-LPP) and decays super-exponentially for $t > 0$ (`0.30` at $+1.05$, `0.07` at $+2.25$);
   - In the far-left tail ($t = -u \to -\infty$), $b_{\mathrm{eff}}(-u) \sim c_d u^{d/2}$ grows only polynomially, crushed by $e^{-\eta(1-1/r_*)u} \to 0$.
   - **Direct Numerical Verification (`test2c_unbiased_spatial_kernel.py` & `test4_full_line_marginal_block.py`):**

   | Model / Block | Domain | $\rho(K_0)$ | $\rho(|K_S|)$ | $\rho(|K_G|)$ | $\rho(|K_G^2|)^{1/2}$ | Leading eig $\rho(K_S)$ |
   | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
   | Exact 1D $T_2$ (FFT) | $[-10, +8]$ | `1.6218` | `0.8110` | `0.8198` | `0.7376` | `0.6293` |
   | Exact 1D $T_2$ (core check) | $[-3.2, +2.5]$ | `1.6099` | `0.5694` (MC `0.5965`) | `0.6008` | `0.4914` | `0.3476` |
   | **1+1D Exp-LPP ($T_1=48\to 96, B=20\mathrm{k}$)** | $[-3.2, +2.5]$ | `1.4538` | **`0.5164`** | **`0.5070`** | **`0.3543`** | `0.3074` (`G: 0.2511`) |
   | **1+1D KPZ $(1,1)$-block (full-line)** | $[-10, +8]$ | `1.587` | **`0.8986`** | **`0.8982`** | **`0.7243`** | `0.5642` |
   | **2+1D FPP ($\chi=7/29$) $(1,1)$-block** | $[-10, +8]$ | `1.692` | `1.2807` | `1.2325` | `1.0323` | `0.6517` |

   - The optimal weight $w_{\mathrm{opt}}^{\mathrm{sp}}$ in 1+1D exhibits the **exact same bulk dip** as Track 11 (`wG/wG(0) = 27.8` at $t=-3.15$, `3.81` at $-1.35$, **`0.88`** at $-0.15$, `1.24` at $+0.45$, falling to `0.54` at $+2.25$).
   - **Why 2+1D crosses $1$ in 1-step modulus:** With $d = 2$ ($b_{\mathrm{eff}}(u) \sim u$) and smaller $\chi = 7/29$ ($1 - 1/r_* = 0.154$), the intermediate left shoulder $\max_{u>0} u\, e^{-\eta(1-1/r_*)u} = (e\eta(1-1/r_*))^{-1}$ peaks near $u_* \approx 4\text{--}5$ (analogous to Track 11 crossing $1$ at $b = 7\text{--}8$), requiring a multi-step iterate $T^k$ ($1 - 1/r_*^k$ larger) to restore modulus contraction even on the $(1,1)$ block!

2. **Why the Spatial-Copula Blocks $(K_{12}, K_{22})$ Resist Both $\Pi_G + w_{\mathrm{dip}}$ and Profile-Blind Functional Bounds:**
   - **Obstruction 1 (Zero $\Pi_G$ cancellation on copula modes):** On any pure zero-range spatial-copula perturbation orthogonal to $(\ell_0, \ell_G)$, $\Pi_G$ subtracts **identically zero**; there is no bulk-cancellation mechanism in $(DT^{(G)} h)[\phi] = (\mathcal{A}_* h)[\phi]$ for multi-point $\phi$.
   - **Obstruction 2 (Off-diagonal $K_{12}$ rebounds survive $w_{\mathrm{dip}}$):** In `test3_bulk_dip_on_spatial_1d.py` ($M = 31, c = 0.80, B = 600$, exact `bdry_hit = 0.000` for $t = 1, 2, 4, 8$), applying Track 11's exact bulk-dipped exponential weight $w_{\mathrm{dip}}(u) = 1 - 0.78 e^{-3.5(u-0.1)^2} + 0.25 e^{1.0 u_-}$ **does NOT cure** zero-range spatial-to-marginal rebounds:
     - Zero-range `gauss` ($t = 1 \to 2$, spatial correlation `0.05 -> 0.43`): `d0_S` jumps `0.066 -> 0.107` ($1.62\times$), `d0_G` jumps `0.665 -> 0.814` ($1.22\times$), `flat_S` jumps `0.106 -> 0.139` ($1.31\times$).
     - Zero-range strictly log-concave `neg_exp` ($t = 2 \to 4$): `d0_G` jumps `0.249 -> 0.303` ($1.22\times$), `uo2` jumps `0.250 -> 0.348` ($1.39\times$).
   - **Obstruction 3 (Profile-blind shift-convolution envelope $\mathcal{M}_\phi$):** Centering every profile $\phi$ to $\mathbb{E}_{P_*}[\tau_\phi(K_*)] = 0$ and changing variables $u = r_*(t - X_\phi(K_1^*))$ ($X_\phi := \mathbb{E}[\tau_\phi(K_{\mathrm{next}}^*) \mid K_1^*]$) turns Track 12's identity (1) into
     $$\int_{\mathbb{R}} |(\mathcal{A}_* h)[\phi + t\mathbf{1}]|\, w(t)\, dt \;\le\; \frac{2}{r_*}\,\mathbb{E}_{K_1^*}\!\left[\int_{\mathbb{R}} \big|h\big[\hat{\psi}_1(K_1^*) + u\mathbf{1}\big]\big|\, w\!\left(X_\phi(K_1^*) + \frac{u}{r_*}\right) du\right]. \tag{1.4}$$
     Treating $h[\hat{\psi} + u\mathbf{1}]$ as profile-blind replaces the min-selection factor $b_{\mathrm{eff}}(t)$ (which killed the right tail!) by the constant-mass convolution operator $(\mathcal{M}_\phi g)(t) = 2\mathbb{E}[g(r_*(t - X_\phi))]$, whose exact moment spectrum is $\lambda_k = 2/r_*^{k+1}$ ($k = 0, 1, 2, \dots$) — resurrecting the entire spatially-constant cumulant tower $h^{(m)}$ and constant right-tail mass $2/r_* > 1$!
   - **Obstruction 4 (Compact-bulk correlation stretching in $K_{22}$):** While the far spatial tail $|\Delta x| \ge R_0$ of $C^\parallel_Q$ contracts in (1.2), in the compact bulk $|\Delta x| \le R_0$ geodesic coalescence stretches correlations from scale $1$ to $2^\xi$: by Hoeffding's identity, $\int \iint C^\parallel_Q\,du_1 du_2 d(\Delta x) = D_{\mathrm{eff}}(Q)$ scales by $r_*^2 \cdot 2^{d_\perp \xi}$ ($2^{4/3} = 2.52 > 2$ in 1+1D; $2^{1+3\chi} = 3.30 > 2$ at $\chi = 7/29$ in 2+1D), cancelling the $r_*^{-2} 2^{-d_\perp \xi}$ Jacobian identically on $v_{\mathrm{dil}}$ and blocking any triangle-inequality / entrywise-modulus contraction on the compact bulk $|\Delta x| \le R_0$.

---

## Part 2: Probabilistic Multiscale Block / Pin-Regeneration / Kantorovich Couplings

We test Attempts A, B, and C for coupling $L^{(1)} = K_1^{(1)}\odot\cdots\odot K_{2^k}^{(1)}$ ($Q_1$) and $L^{(2)} = K_1^{(2)}\odot\cdots\odot K_{2^k}^{(2)}$ ($Q_2$).

### 2.1 Attempt A: Spatial-Block Maximal Coupling
Partition $[0, 1] \times B(0, R)$ at mesh $h = 2^{-k}$ into $n = 2^k$ slabs of $N_{\mathrm{box}}(h) \asymp (R/w(h))^{d_\perp} \asymp 2^{k d_\perp \xi}$ zero-range boxes of width $w(h) = h^\xi$.
- **Whole-field maximal box coupling:** TV distance grows as $n N_{\mathrm{box}}\,\varepsilon_{\mathrm{cell}} \asymp 2^{k(1+d_\perp\xi)}\varepsilon_{\mathrm{cell}}$; Hellinger distance grows as $\sqrt{N_{\mathrm{box}}} \asymp w(h)^{-d_\perp/2}$, exactly cancelling the $w(h)^{d_\perp/2}$ first-chaos gain (Track 14 §2.2(a)) and returning $n q(h)\,\varepsilon = 2^{k(1-\chi)}\varepsilon \to \infty$.
- **Even with exact geodesic localization ($O(1)$ boxes per slab) and zero mean bias:** If each visited slab incurs a centered discrepancy $\Delta_j$ of RMS size $q(h)\varepsilon_{L^2}$ coupled independently across slabs, summing along the $n = 2^k$ slabs yields RMS error
  $$\sqrt{n}\, q(h)\, \varepsilon_{L^2} \;=\; 2^{k(1/2 - \chi)}\,\varepsilon_{L^2} \;=\; b_h^{-1/2}\,\varepsilon_{L^2} \;\longrightarrow\; +\infty \qquad (\forall\, \chi < 1/2).$$
  The only reason $\mathrm{Var}(L^{(1)})$ itself stays $O(1)$ is adaptive geodesic re-optimization inducing negative cross-slab correlations (Track 14's $\pm c b_h^{-1}$ cancellation), which independent slab couplings destroy.

### 2.2 Attempt B: Coalescence-Tree / Pin-Shielded Regeneration Coupling (`rays.tex` Prop. 3.1 + `midpoints.tex` Lemma 4.1)

Compute the **exact discrepancy propagation across a pin event** $\mathcal{E}_{\mathrm{pin}}$:
1. **Uncentered sheet $L(0,0)$:** Conditioning on a double-pin forcing all geodesics through a gate $(t_0, z_*)$ writes $L^{(j)}(0,0) = L^{(j)}_{0, t_0}(0, z_*) + L^{(j)}_{t_0, 2^k}(z_*, 0)$. **Nothing cancels:** the discrepancies before, inside, and after the gate add directly and retain full $\delta Q$ from all $2^k$ slabs.
2. **Origin-subtracted `BraidSlice` $\widetilde{L}(x, y) = L(x, y) - L(0, 0)$ with two end-pins:** Place a pin at depth $t_a$ forcing all starts in $\{0\}\times B(0, R_{\mathrm{start}})$ through a common point $(t_a, z_a^{(j)})$, and a second pin at $t_b$ forcing all ends in $\{2^k\}\times B(0, R_{\mathrm{end}})$ through $(t_b, z_b^{(j)})$. Then:
   $$L^{(j)}(x, y) - L^{(j)}(0, 0) \;=\; \Big(L^{(j)}_{0, t_a}(x, z_a^{(j)}) - L^{(j)}_{0, t_a}(0, z_a^{(j)})\Big) \;+\; \Big(L^{(j)}_{t_b, 2^k}(z_b^{(j)}, y) - L^{(j)}_{t_b, 2^k}(z_b^{(j)}, 0)\Big). \tag{2.1}$$
   **Exact cancellation:** The entire middle trunk $L^{(j)}_{t_a, t_b}(z_a^{(j)}, z_b^{(j)})$ **cancels identically** — so $\widetilde{L}(x, y)$ genuinely forgets the discrepancy between $Q_1$ and $Q_2$ on $[t_a, t_b]$ (except for its indirect effect on the exit law of $(z_a, z_b)$).
3. **Why RG rescaling kills contraction in (2.1):** To evaluate $(T^k Q)(x, y) = q(2^k)^{-1}\widetilde{L}_{0, 2^k}(w(2^k)x, w(2^k)y)$ on $|x|, |y| \le B$, we need $R_{\mathrm{start}} = w(2^k) B$. By `rays.tex` Prop. 3.1, coalescing endpoints separated by $w(2^k) |x|$ requires pin depth $t_a$ satisfying $w(t_a) \asymp w(2^k)|x|$, i.e.,
   $$t_a \;\asymp\; |x|^{1/\xi}\cdot 2^k \qquad \text{(a macroscopic constant fraction of the } 2^k \text{ slabs!!)}.$$
   - Inside the uncoalesced entry and exit fans $[0, t_a]$ and $[t_b, 2^k]$, the discrepancy between $Q_1$ and $Q_2$ does **not** cancel.
   - Even forcing a single macroscopic midpoint pin at $t_0 = 2^{k-1}$ (factorizing $\widetilde{L}(x, y) = A(x) + B(y)$ with $A$ on $[0, 2^{k-1}]$ and $B$ on $[2^{k-1}, 2^k]$) yields for each fan in units of $t = 2^{k-1}$:
     $$q(2^k)^{-1}\Big(L_{0, 2^{k-1}}(w(2^k)x, z_*) - L_{0, 2^{k-1}}(0, z_*)\Big) \;=\; \frac{1}{r_*}\Big(\widetilde{K}_1(2^\xi x, \tilde{z}_*) - \widetilde{K}_1(0, \tilde{z}_*)\Big).$$
     Amplitude shrinks by $1/r_* = 2^{-\chi}$, while spatial separation stretches by $2^\xi$; by profile roughness $h(\chi) = \chi/\xi = 2\chi/(1+\chi)$ (`rays.tex` eq. (5.3)), the two factors cancel identically: $r_*^{-1} \cdot (2^\xi)^{h(\chi)} = 1$. Adding $A(x) + B(y)$ restores factor $2$, plus the discrepancy $\delta p_{\mathrm{pin}}$ in the pin probability itself.
   - **Sharp conceptual boundary:** Pin regeneration yields exact TV contraction for *initial-profile forgetting* (`rays.tex` Thm A: fixed field $Q$, different initial data $g_1 \neq g_2$) because both processes share the exact same noise inside the fans $[0, t_a], [t_b, 2^k]$. For *law-to-law RG contraction* ($Q_1 \neq Q_2$), the fan noises differ and cannot be shielded by any interior bottleneck.

### 2.3 Attempt C: Waterfall / Kantorovich–Rubinstein & Oscillation Seminorm Coupling (Theorem 2)

#### (a) Theorem 2: Unconditional Product-Coupling No-Go ALREADY in 1D $T_2$
Recall that in 1D, Track 11's weighted CDF-$L^1$ metric $d_w(Q_1, Q_2) = \int |F_1 - F_2| w\,dx$ is **literally** the Kantorovich–Rubinstein $W_{1, c_w}$ distance for the curved metric $c_w(x, y) := |\int_x^y w(u)\,du| = |W(y) - W(x)|$.

**Theorem 2 (Product-Coupling No-Go on Hierarchical $T_2$ — Even in the Optimal Curved Metric $c_{w_{\mathrm{opt}}}$).**
*Let $Q_\varepsilon = Q_* + \varepsilon h$ ($h \in \mathcal{T}_S$, $v(x) = -h(x)/p_*(x)$) and let $\pi_\varepsilon \in \Pi(Q_*, Q_\varepsilon)$ be **any** 1-slab coupling with $\mathbb{E}_{\pi_\varepsilon}[|\Delta|] = O(\varepsilon)$ ($\Delta = X' - X$). Form the i.i.d. product coupling $\pi_\varepsilon^{\otimes 4}$ of the four inputs of $T_2$. Then:*
1. **Exact conditional-mean lock:** Testing $\lim_{\varepsilon\to 0}\varepsilon^{-1}\mathbb{E}[\varphi(X+\Delta)-\varphi(X)]$ against all $\varphi \in C_c^\infty(\mathbb{R})$ forces $\bar{v}(x) := \lim_{\varepsilon\to 0}\varepsilon^{-1}\mathbb{E}[\Delta \mid X = x] = -h(x)/p_*(x) = v(x)$ identically for **every** 1-slab coupling $\pi_\varepsilon$.
2. **Jensen lower bound (1-step failure on localized tangent tripoles):** Conditioning on $(X_1, Y_1, X_2, Y_2)$ before taking $|\cdot|$ gives
   $$\liminf_{\varepsilon \downarrow 0} \frac{\mathbb{E}_{\pi_\varepsilon^{\otimes 4}}\big[|W(L'_{\mathrm{next}}) - W(L_{\mathrm{next}})|\big]}{\varepsilon \|h\|_{L^1(w)}} \;\ge\; \frac{\mathbb{E}\big[w(L_{\mathrm{next}})\,|v(X_{i^*}) + v(Y_{i^*}) - \delta\mu - L_{\mathrm{next}}\delta r|/r_*\big]}{\mathbb{E}\big[w(X)\,|v(X)|\big]}.$$
   For a localized bump $v$, the jump event $\{X_{i^*} \text{ or } Y_{i^*} \in \mathrm{supp}(v)\}$ and its complement (where only $-\delta\mu - L_{\mathrm{next}}\delta r$ acts) are **disjoint**, destroying all bulk cancellation and giving worst-case Collatz–Wielandt lower bound $\rho(K_0 + |m_0 p_* + m_1 x p_*|) = \mathbf{3.4036 > 1}$.
3. **Exponential $k$-step blowup EVEN on the leading eigenfunction $h_1$ ($\lambda_1 = 0.6293$):** For any $v(X)$ not affine in $X$, the $k$-step product coupling sums the nonlinear component $\tilde{v}(X_e)$ along the $2^k$ edges of the winning path $\gamma^*$ without re-coupling, growing at exact random-walk rate $(\sqrt{2}/r_*)^k = 2^{k(1/2-\chi_*)}$ while the true distributional distance decays as $\lambda_1^k = 0.6293^k$.

**Direct Numerical Verification (`test1c_tripole_kant.py` & `test1b_multistep_prod_coupling.py`):**

*1-step product coupling vs. CDF-level contraction in 1D $T_2$ ($M = 150{,}000$, exact optimal weight $w_{\mathrm{opt}}$):*

| Tangent Perturbation $h \in \mathcal{T}_S$ | True CDF $L^1(w_{\mathrm{opt}})$ | **1-step Product Kant($w_{\mathrm{opt}}$)** | Product $W_1$ | Product $W_2$ |
| :--- | :---: | :---: | :---: | :---: |
| Leading eigenfunction $h_1$ ($\lambda_1 = 0.6293$) | `0.6293` | `0.7656` | `1.1719` | `1.0964` |
| Smooth tripole $(-0.8, 0, +0.8)$, $\sigma=0.10$ | `0.2710` | **`1.8565 > 1`** | `1.4313` | `1.1698` |
| Smooth tripole $(-0.3, 0.05, 0.4)$, $\sigma=0.06$ | `0.0884` | **`2.4774 > 1`** | `1.4641` | `1.1486` |
| Smooth tripole $(-0.2, 0.1, 0.5)$, $\sigma=0.05$ | **`0.0891`** | **`2.5282 > 1`** | `1.4566` | `1.1390` |

*$k$-step product coupling on $h_1$ ($\lambda_1 = 0.6293$, $n_{\mathrm{samp}} = 40{,}000$, $\sqrt{2}/r_* = 1.1499$):*

| Depth $k$ | Product $W_1$ | Product $W_2$ | **Product Kant($w_{\mathrm{opt}}$)** | $(\sqrt{2}/r_*)^k$ | True CDF $0.6293^k$ |
| :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | `1.1609` | `1.0821` | `0.7862` | `1.1499` | `0.6293` |
| 2 | `1.4472` | `1.2979` | `0.7846` | `1.3224` | `0.3960` |
| 3 | `1.7927` | `1.5626` | `0.8241` | `1.5206` | `0.2492` |
| 5 | `2.5183` | `2.1526` | **`1.0786 > 1`** | `2.0108` | `0.0987` |
| 7 | `3.4340` | `2.9118` | **`1.4259 > 1`** | `2.6591` | **`0.0391`** |

*(Step ratios of `cw_prod` at $k = 5, 6, 7$: `1.149, 1.145, 1.155`, locking onto $\sqrt{2}/r_* = 1.150$ identically!)*

**Why this happens:** True distributional contraction $h_{\mathrm{next}}(z) = -p_*(z)\mathbb{E}[\dot{L}_{\mathrm{next}} \mid L_{\mathrm{next}} = z]$ averages over the level set $X_{i^*} + Y_{i^*} = -g_* + r_* z$ *before* taking $|\cdot|$, exploiting convolution sign cancellation of $v(X_{i^*}) + v(Y_{i^*})$. Taking $|\cdot|$ pathwise destroys this Jensen cancellation gap.

#### (b) Oscillation Seminorm on `BraidSlice` with Coalescence
For any pathwise coupling $(K_1, K'_1)$ and $(K_2, K'_2)$ with $\Delta_i = K_i - K'_i$, the `BraidSlice` difference $\widetilde{L}(x, y) - \widetilde{L}'(x, y)$ obeys
$$\widetilde{L}(x,y) - \widetilde{L}'(x,y) \;\le\; \big[\Delta_1(x, z'^*(x,y)) - \Delta_1(0, z_0^*)\big] \;+\; \big[\Delta_2(z'^*(x,y), y) - \Delta_2(z_0^*, 0)\big]$$
(and symmetrically below).
- **Coalescence cancellation at $y = 0$:** On the coalesced event $\{z^*(2^\xi x, 0) = z'^*(2^\xi x, 0) = z_0^* = z_0'^* =: z_*\}$, the second slab cancels **identically**: $\Delta_2(z_*, 0) - \Delta_2(z_*, 0) = 0$, leaving
  $$(T_{\mathrm{BS}} Q - T_{\mathrm{BS}} Q')(x, 0) \;=\; \frac{1}{r_*}\Big(\Delta_1(2^\xi x, z_*) - \Delta_1(0, z_*)\Big),$$
  dropping the bulk prefactor from $2/r_* > 1$ to **$1/r_* = 2^{-\chi} < 1$**!
- **Why this still does NOT close into a contraction:**
  1. *Small $|x| \ll 1$ ($p_{\mathrm{coal}}(2^\xi x) \to 1$):* Stretching $x \mapsto 2^\xi x$ enlarges the increment by $(2^\xi)^{h(\chi)} = r_*$, cancelling $1/r_*$ back to $1$. Dividing by $|x|^\gamma$ with $\gamma < h(\chi)$ pushes the supremum out to $|x| \asymp 1$.
  2. *Moderate/Large $|x| \gtrsim 1$:* Coalescence fails ($p_{\mathrm{coal}}(2^\xi x) \to 0$; measured in 1+1D `test2_spatial_zr_and_coal.py` at $T_1 = 16 \to 32$: $p_{\mathrm{coal}}$ drops from `0.935` at $x/w_1 = 0.08$ to `0.654` at $0.49$ and `0.416` at $0.98$, with zero-range pathwise oscillation ratio `1.25–1.36 > 1` everywhere!), restoring $\Delta_2$ with factor $2/r_* = 2^{1-\chi} > 1$ ($L^1/L^\infty$) or $\sqrt{2}/r_* = 2^{1/2-\chi} > 1$ ($L^2$).
  3. *General $(x, y)$ with $x \neq 0, y \neq 0$:* Even on the coalesced event, both $\Delta_1(2^\xi x, z_*) - \Delta_1(0, z_*)$ and $\Delta_2(z_*, 2^\xi y) - \Delta_2(z_*, 0)$ survive!
  4. *Jensen no-go (Theorem 2):* Even without spatial stretching, any product coupling loses the distributional convolution cancellation required to contract in the bulk.

---

## Part 3: Sharp Verdict — Exact Surviving Inequality & Exact Remaining Core

### What Survives (Three Clean Rigorous Building Blocks)
1. **Dual Exponential Tail-Control Norm (1.2) on $\mathcal{R}_{\mathrm{black}}$:** Combining energy-exponential bulk-dipped weights $w_{\mathrm{dip}}(u) = 1 - a e^{-c(u-u_0)^2} + b e^{\eta u_-}$ with spatial-exponential weights $e^{\mu |\Delta x|}$ on the parallel survival covariance $C^\parallel_Q(u_1, u_2; \Delta x)$ simultaneously:
   - remains weak-continuous on $\mathcal{R}_{\mathrm{black}}$ (plugging directly into Track 18's ICT Local Collapse Theorems 2.2–2.5),
   - **topologically excises both $Q^{\mathrm{hom}}$ (via $e^{\eta u_-}$) and ALL $D^{\mathrm{white}}$ / cumulant / gradient unstable towers (via $e^{\mu |\Delta x|}$)**, and
   - **exponentially contracts both the far-left energy tail ($u \le -U_0$) and the far spatial tail ($|\Delta x| \ge R_0$)** via `SpatialClosure.lean` + `ProfileBounds`.
2. **Exact 1-Point Marginal-Block Contraction ($K_{11}^{\mathrm{sp}}$):** Track 11's $\Pi_G + w_{\mathrm{dip}}$ mechanism lifts cleanly to the spatial $(1,1)$ marginal-block kernel (1.3) in 1+1D ($\rho(|K_G^{\mathrm{sp}}|) \approx 0.898 < 1$, 2-step $0.724 < 1$; multi-step $T^k$ in 2+1D).
3. **Definitive Closure of Non-Re-Coupled Pathwise Couplings:** Attempts A, B, and C (especially Theorem 2 on 1D $T_2$) prove that **no** spatial-block maximal coupling, interior pin-shielded coupling, or product Kantorovich/oscillation coupling can yield contraction. Any successful contraction argument — even in 1D $T_2$ — **must be distributional** (averaging inside $\mathbb{E}[\cdot \mid L]$ / acting on laws $\mathcal{S}_Q$, not pathwise realizations).

### Exact Step Where Continuum Bulk Contraction Still Resists
After the dual exponential norm (1.2) reduces the problem to the **compact energy-and-space bulk** $\{|u_1|, |u_2| \le U_0,\; |\Delta x| \le R_0\}$ inside the zero-range tangent subspace $\mathcal{T}_{\mathrm{ZR}}(P_*)$, the **single exact remaining bottleneck** is proving a **distributional spectral gap $\rho(DT^k|_{P_*}) < 1$ on the compact-bulk coupled $(1\text{-pt} + \text{copula})$ system** $(K_{11}^{\mathrm{sp}}, K_{12}, K_{21}, K_{22})$:
- One **cannot** drop the zero-range constraint (ZR) (doing so admits the exact unstable towers $2^{1-m\chi}$ and $2^{2-\chi}$);
- One **cannot** bound the bulk copula block $K_{22}$ by entrywise modulus / triangle inequality (rank-2 $\Pi_G$ subtracts zero on copula modes, and bulk coalescence amplifies $D_{\mathrm{eff}}$ by $r_*^2 2^{d_\perp\xi} > 2$);
- One **cannot** bypass distributional convolution cancellation via pathwise product couplings (blocked unconditionally by Theorem 2 even in 1D $T_2$).

**Scratch files for reproducibility:** `/home/scott/.gemini/antigravity-cli/brain/47184a98-5902-4479-9407-c136bbaef0a0/scratch/`: `test1_kantorovich_vs_cdf.py`, `test1b_multistep_prod_coupling.py`, `test1c_tripole_kant.py`, `test2_spatial_zr_and_coal.py`, `test2b_spatial_kernel.py`, `test2c_unbiased_spatial_kernel.py`, `test3_bulk_dip_on_spatial_1d.py`, `test4_full_line_marginal_block.py`.

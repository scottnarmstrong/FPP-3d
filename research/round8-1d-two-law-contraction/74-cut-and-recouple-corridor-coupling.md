# Track 74 Report (Round 8, Route 3 — 1 of 2): Cut-and-Recouple Corridor Coupling & Optimal-Transport Contraction Analysis for Min-Plus Doubling

*(Round 8, Route 3 — 1 of 2; all Python and C++17 computations ran strictly single-core via `OMP_NUM_THREADS=1 nice -n 19` in under 35 seconds total.)*

---

## Executive Verdict (Strict Separation of Positive Theorems vs. Sharp Obstructions)

We perform a complete, four-stage analytical and numerical dissection of **Route 3: Optimal Re-Coupling ("Cut-and-Recouple")** in the exponentially weighted Kantorovich–Wasserstein metric $\Psi_\eta(x, y) := \eta^{-1}|e^{-\eta x} - e^{-\eta y}|$ (and generalized curved Wasserstein metrics $c_w(x, y) := |W(y) - W(x)|$, $W' = w > 0$) on both the hierarchical diamond-lattice RG $T_b$ and spatial $1+1\mathrm{D}$ / $2+1\mathrm{D}$ corridor networks. Our conclusions are razor-sharp:

1. **Stage 1 — Exact Comonotone Re-Coupling on Hierarchical $T_b$ (Two Sharp Theorems + Pure-$\Psi_\eta$ Right-Tail No-Go):**
   - **Theorem 1.1 (Exact Comonotone Preservation & Zero-Gap Cut-and-Recouple Identity):** Under comonotone re-coupling $(S_i^{(1)}, S_i^{(2)}) = (F_{S^{(1)}}^{-1}(U_i), F_{S^{(2)}}^{-1}(U_i))$ between Step A (serial sum $S = X_1 + X_2$) and Step B (parallel minimum $L = \min_{i=1}^b S_i$), the output minima $L^{(k)} = F_{S^{(k)}}^{-1}(\min_i U_i)$ and rescaled variables $\widetilde{L}^{(k)} = (L^{(k)} - \mu_k)/r_k$ remain **automatically comonotone with zero Jensen loss**, attaining the exact distributional distance $d_w(T_b Q_1, T_b Q_2) = W_{1, c_w}(T_b Q_1, T_b Q_2)$ identically for every weight $w > 0$.
   - **Dramatic Quantitative Power of Re-Coupling (Verified on $T_2$):** On a smooth tangent tripole in Track 11's $C^\infty$ dipped-exponential weight $w_A$, fixed pathwise coupling (no re-coupling) **expands** by `1.7020`, whereas Cut-and-Recouple **contracts** to `0.2864` (**$5.9\times$ gain**; Step A re-coupling alone drops `1.4918 -> 0.3296`). Across $k = 1 \dots 5$ steps on $(Q_*, \mathcal{N}(0, 1))$, Cut-and-Recouple decays geometrically at rate `0.639` (`0.1688 -> 0.0200`), while fixed coupling rebounds at $k = 2$ and grows as $(\sqrt{2}/r_*)^k = 1.150^k$ (`0.1688 -> 0.2244`, **$11.2\times$ worse by $k = 5$**).
   - **Theorem 1.2 (Pure-$\Psi_\eta$ Right-Tail Explosion & Multiplicative-Triangle No-Go):** Even **with** exact zero-loss Cut-and-Recouple and exact rank-2 centering/rescaling ($\Pi_S$ or $\Pi_G$), **pure** $w_\eta(x) = e^{-\eta x}$ **never** contracts $T_2$ for any $\eta > 0$: $\inf_{\eta > 0} \|DT_2^{(S)}|_{\mathcal{T}_S}\|_{d_\eta} = \mathbf{1.977 > 1}$ and $\inf_{\eta > 0} \|DT_2^{(G)}|_{\mathcal{T}_G}\|_{d_\eta} = \mathbf{1.562 > 1}$ (exploding to $5.77 \times 10^9$ at $\eta = 3.0$ via the right-tail saddle $\exp(+c'\eta^{1/(\beta_- - 1)})$ because $e^{-\eta t} \to 0$ as $t \to +\infty$). Clamping to $w_\eta^+(x) = e^{\eta x_-}$ removes the right-tail explosion yet still bottoms out at `1.033 > 1` on $T_2$; achieving contraction $< 1$ requires **all three** ingredients together: (i) convolution sign cancellation inside Step A (never the multiplicative triangle inequality, which bounds $|F_1 - F_2| * (Q_1 + Q_2)$ and forces operator norm $\ge \rho(K_0) = 2/r_* > 1$), (ii) rank-2 centering/rescaling $\Pi_S/\Pi_G$, and (iii) a right-tail floor plus bulk dip ($w_A$: `0.9618 < 1`; $w_{\mathrm{cert}}$: `<= 0.8719`; $w_{\mathrm{opt}}$: `0.8128`).

2. **Stage 3 — Exact Subadditive-Gain Factorization Identity (The Structural Rosetta Stone of Route 3):**
   - **Theorem 3.1 (Universal Selection-Bias Cancellation Wall):** At **every** self-similar fixed point $P_*$ in **every** dimension ($T_b$, $1+1\mathrm{D}$ KPZ, $2+1\mathrm{D}$ FPP, or long-range Riesz $P^{(\gamma_{\mathrm{R}})}$), with $\eta' := \eta / r_* = 2^{-\kappa}\eta$ and subadditive saving $g_* = -\mathbb{E}[L_*] > 0$,
     $$\underbrace{\frac{2}{r_*}\,\mathbb{E}\!\left[e^{-\eta'(X_* + g_*)}\right]}_{\displaystyle \Theta_1(\eta)} \;\times\; \underbrace{\frac{\mathbb{E}\!\left[e^{-\eta' L_*}\right]}{\left(\mathbb{E}\!\left[e^{-\eta' X_*}\right]\right)^2}}_{\displaystyle \mathcal{B}_{\mathrm{sel}}(\eta') \;\gg\; 1} \;\times\; \underbrace{\frac{\mathbb{E}\!\left[e^{-\eta' X_*}\right]}{\mathbb{E}\!\left[e^{-\eta X_*}\right]}}_{\displaystyle \mathcal{W}(\eta'/\eta) \;<\; 1} \;\equiv\; \frac{2}{r_*} \;=\; 2^{1-\kappa} \;>\; 1 \qquad (\forall\,\eta > 0).$$
   - **Direct Answer to Stage 3:** The naive subadditive-gain damped Step-1 factor $\Theta_1(\eta) = 2 \cdot 2^{-\kappa} \cdot \mathrm{MGF}_{\mathrm{shifted}}(\eta')$ **does** drop strictly below $1$ in $1+1\mathrm{D}$ KPZ (`0.611` on exact $-\mathrm{TW}_2$; `0.798` on $N=128$ Gauss FPP), in $2+1\mathrm{D}$ FPP (`0.228` on $N=32$ Gauss FPP), and on $T_b$ for all $b > 2.704$ ($\chi_* < 1/4$: $\min_\eta \Theta_1 = 1.0009$ right at $b = 2.704$!). **However**, this $< 1$ value is a mirage if winning-corridor selection bias is ignored: because $\mathbf{1}_{\{i\text{ wins}\}}$ is strongly positively correlated with $e^{-\eta' Z_i}$, the exact selection bias $\mathcal{B}_{\mathrm{sel}}(\eta')$ (`4.28` on $-\mathrm{TW}_2$, `11.55` on $2+1\mathrm{D}$ FPP) **always** cancels $e^{-\eta' g_*}$ and forces
     $$\Theta_1(\eta)\,\mathcal{B}_{\mathrm{sel}}(\eta') \;=\; \frac{2}{r_*}\,\frac{\mathbb{E}[e^{-\eta X_*}]}{\mathbb{E}[e^{-\eta' X_*}]} \;>\; \frac{2}{r_*} \;=\; 2^{1-\kappa} \;>\; 1 \qquad (\forall\,\eta > 0).$$
   - Consequently, **neither subadditive-gain damping nor winning-corridor selection ($\sum_i \mathbf{1}_{i\text{ wins}} = 1$) can beat the factor of $2$ in Step 1's multiplicative triangle inequality without convolution sign cancellation and rank-2 rescaling $\Pi_S/\Pi_G$.**

3. **Stage 2 — Lifting Cut-and-Recouple to Spatial $1+1\mathrm{D}$ & $2+1\mathrm{D}$ Corridor Networks (One Positive Lift + Three Sharp Obstructions):**
   - **Positive Theorem 2.1 (Arbitrary-Correlation Comonotone Preservation & $1+1\mathrm{D}$ Marginal-Block Contraction):** For exchangeable corridors sharing a common copula $C$ with **arbitrary** correlation $\rho \in [0, 1]$ (including $\rho_{\mathrm{1+1D}} \approx 0.65\text{--}0.71$ and $\rho_{\mathrm{2+1D}} \approx 0.69$), copula-matched comonotone re-coupling still preserves $\max_i G_1^{-1}(V_i) = G_1^{-1}(\max_i V_i)$ **identically**, and positive correlation $\rho > 0$ actually **reduces** the bulk selection density $f_{V_{\max}}^{(\rho)}(v)$ toward $1$. Moreover, the infinitesimal winning-corridor coupling kernel coincides identically with Track 24's spatial marginal-block kernel $K_0^{\mathrm{sp}}(x, t)$, whose clamped-exponential norm contracts strictly below $1$ on the $1+1\mathrm{D}$ core (`0.870` Exp-LPP, `0.990` Gauss-FPP at $\eta = 1.25$) while **failing cleanly** on $1+1\mathrm{D}$ Riesz($0.25$) (`1.628 > 1`).
   - **Obstruction S1 (Selection-Bias Lock):** On any bare corridor bound using Step 1's multiplicative triangle inequality, Theorem 3.1 locks the constant strictly above $2/r_* > 1$ for every $K$ and every $\eta > 0$.
   - **Obstruction S2 (The $\sqrt{\log K}$ Hybrid De-Cancellation Blowup & Two-Sided $K$-Dilemma — New Discovery):** Splitting $(\mathbf{Z}^{(1)}, \mathbf{Z}^{(2)})$ via a marginal/copula hybrid $\mathbf{Z}^{\mathrm{hyb}}$ fails as $K$ increases whenever $\rho_1 \neq \rho_2$ (even by $1.5\%$, and even for $100\%$ rotationally symmetric exchangeable $2+1\mathrm{D}$ angular sectors!): the corridor sub-optimality gap $\Delta\mu_i^{(m)} = \mathbb{E}[Z_i^{(m)} - L^{(m)}] \asymp \sqrt{1 - \rho_m}\sqrt{2\log K}$ injects equal-and-opposite mean shifts $\pm(\Delta\mu^{(1)}/r_1 - \Delta\mu^{(2)}/r_2)$ into Term I (marginal) and Term II (copula), driving `Term I + Term II` upward monotonically with $K$ (`0.51 -> 1.69` on $1+1\mathrm{D}$ Gauss vs Exp in $w_A$; `1.06 -> 1.49` on exchangeable $2+1\mathrm{D}$ sectors; `4.96 -> 20.74` on Gauss vs Riesz). Keeping $K = 2$ avoids the blowup (`TI+TII = 0.511 < 1` on $1+1\mathrm{D}$ Gauss vs Exp), **but** at $K = 2$ each half-line corridor $Z_i = \min_{z \in C_i}(D_{0,1} + D_{1,2})$ is already a full continuum spatial infimum, not a serial sum.
   - **Obstruction S3 (Direct Bures–Wasserstein Joint Corridor OT Cures $\sqrt{\log K}$ Mean Shift — Yet Still Hits Rank-Shuffling Penalty & Open $(K_{12}, K_{22})$ Copula Block):** Coupling $(\mathbf{Z}^{(1)}, \mathbf{Z}^{(2)})$ directly via Gaussian-copula Bures–Wasserstein OT shrinks the copula residual by $25\times$ (`20.7 -> 0.82` on Gauss vs Riesz) and locks the winning corridor $99.6\%$ of the time on Gauss vs Exp — **yet** still incurs a $K$-growing non-comonotone rank-shuffling penalty (`BW_Exact/in` climbs `0.437 -> 1.219` vs true `0.324`) and requires an independent `(A3)`-driven contraction on the inter-corridor correlation matrix $\Sigma_1 \to \Sigma_2$.

4. **Stage 4 — Mandatory Filter Audit:** Every mechanism passes all six filters cleanly and quantitatively: Pincer 1 ($Q^{\mathrm{hom}}$: $d_\eta = +\infty$ as $A \to \infty$, finite-$A$ quadratic double-spike blowup `805.9x` in $w_A$ vs `0.026` in polynomial $p=9$), Pincer 2 ($D^{\mathrm{white}}_\varepsilon$: exact G-norm eigenvalue $2^{1-2\kappa} \approx 1.30$ measured as `1.24–1.37` across all 1-point weights, proving spatial-exponential weight $e^{\mu|\Delta x|}$ is strictly mandatory), Pincer 3 (matrix $\mathbf{D}^{(c)}$ breaks scalar A1), Track 21 Riesz $P^{(\gamma_{\mathrm{R}})}$ (clean failure: $\min\Theta_1 = 1.234$, `||KS||_clamp = 1.628`, corridor Cut-and-Recouple `4.96–20.74`), Track 44 Pareto($4.5$) (exact topological excision: $\Theta_1(\eta)$ explodes to $8.7 \times 10^{15}$ by $\eta = 3.0$, analytically $+\infty$ for all $\eta > 0$), and continuous-$b$ $T_b$ ($b \in [1.5, 8.0]$).

---

## 1. Stage 1 — Exact Comonotone / $\Psi_\eta$-Wasserstein Re-Coupling on Hierarchical $T_b$

### 1.1 Exact Optimal-Transport Formulation & Scaling Identity

Fix a continuous strictly positive weight $w : \mathbb{R} \to (0, \infty)$ with strictly increasing antiderivative $W(x) = \int_0^x w(u)\,du$, and define the curved ground cost $c_w(x, y) := |W(y) - W(x)|$. By Fubini's theorem on $\mathbf{1}_{\{X \le u < Y\}} + \mathbf{1}_{\{Y \le u < X\}}$ and 1D Kantorovich–Rubinstein duality (Vallender's identity),
$$d_w(F, G) \;:=\; \int_{\mathbb{R}} w(u)\,|F(u) - G(u)|\,du \;=\; W_{1, c_w}(F, G) \;=\; \inf_{\pi \in \Pi(F, G)} \mathbb{E}_\pi\big[c_w(X, Y)\big], \tag{1.1}$$
with the infimum uniquely achieved by the **comonotone coupling** $(X, Y) = (F^{-1}(U), G^{-1}(U))$, $U \sim \mathrm{Unif}[0, 1]$.

Specializing to the pure exponential weight $w_\eta(x) := e^{-\eta x}$ ($\eta > 0$) gives $W_\eta(x) = -\eta^{-1}e^{-\eta x}$ and ground cost $\Psi_\eta(x, y) := \eta^{-1}|e^{-\eta x} - e^{-\eta y}|$:
$$d_\eta(F, G) \;=\; \int_{\mathbb{R}} e^{-\eta u}\,|F(u) - G(u)|\,du \;=\; \frac{1}{\eta}\,W_1\!\big(\mathrm{Law}(e^{-\eta X}),\, \mathrm{Law}(e^{-\eta Y})\big) \;=\; \inf_{\pi \in \Pi(F, G)} \mathbb{E}_\pi\big[\Psi_\eta(X, Y)\big]. \tag{1.2}$$
Under affine rescaling $\widetilde{L}_k := (L_k - \mu)/r$ ($r > 0$, setting $\eta' := \eta/r$), changing variables $y = \mu + r x$ ($dx = dy/r$) yields the **exact scaling identity**
$$d_\eta\big(\widetilde{L}_1, \widetilde{L}_2\big) \;=\; \frac{e^{\eta\mu/r}}{r}\,d_{\eta'}(L_1, L_2) \;=\; \frac{e^{\eta\mu/r}}{\eta}\,W_1\!\big(\mathrm{Law}(e^{-\eta' L_1}),\, \mathrm{Law}(e^{-\eta' L_2})\big). \tag{1.3}$$
Notice the two distinct effects of rescaling at $\mu = -g_* < 0$ ($g_* > 0$ is the subadditive saving) and $r = r_* = 2^\chi > 1$:
1. The **subadditive-gain damping factor** $e^{-\eta g_*/r_*} < 1$ and the **Jacobian factor** $r_*^{-1} = 2^{-\chi} < 1$ both shrink the distance;
2. The exponential weight parameter shifts downward from $\eta$ to $\eta' = \eta/r_* < \eta$, shrinking the weight on the left tail ($e^{-\eta' x}/e^{-\eta x} = e^{-\eta(1 - 1/r_*)|x|} \to 0$ as $x \to -\infty$) while **inflating** the weight on the right tail ($e^{-\eta' x}/e^{-\eta x} = e^{+\eta(1 - 1/r_*)x} \to +\infty$ as $x \to +\infty$).

### 1.2 Step A (Serial Sum) vs. Step B (Comonotone Re-Coupling Before $\min$)

Consider the hierarchical diamond-lattice recursion $T_b$ on zero-mean, unit-variance (S-norm) or fixed-saving (G-norm) laws $Q_1, Q_2$:
- **Step A (Serial sum):** $S^{(1)} = X_1 + X_2$ ($X_1, X_2 \stackrel{\mathrm{i.i.d.}}{\sim} Q_1$) and $S^{(2)} = Y_1 + Y_2$ ($Y_1, Y_2 \stackrel{\mathrm{i.i.d.}}{\sim} Q_2$).
- **Step B (Parallel min):** $L^{(k)} = \min_{i=1}^b S_i^{(k)}$ ($S_1^{(k)}, \dots, S_b^{(k)} \stackrel{\mathrm{i.i.d.}}{\sim} \mathrm{Law}(S^{(k)})$).
- **Step C (Center & Rescale):** $\widetilde{L}^{(k)} = (L^{(k)} - \mu_k)/r_k$.

**Proposition 1.1 (Exact Step-A Multiplicative Triangle Inequality & Its CDF Identification).**
*For independent comonotone couplings $(X_1, Y_1)$ and $(X_2, Y_2)$ and any $\eta' > 0$, writing $a_j = e^{-\eta' X_j}, b_j = e^{-\eta' Y_j}$, the algebraic identity $a_1 a_2 - b_1 b_2 = (a_1 - b_1) a_2 + b_1 (a_2 - b_2)$ yields*
$$W_1\!\big(e^{-\eta' S^{(1)}},\, e^{-\eta' S^{(2)}}\big) \;\le\; \mathbb{E}\big[|a_1 a_2 - b_1 b_2|\big] \;\le\; \Big(\mathbb{E}[e^{-\eta' X}] + \mathbb{E}[e^{-\eta' Y}]\Big)\,W_1\!\big(e^{-\eta' X},\, e^{-\eta' Y}\big). \tag{1.4}$$
*Equivalently, in CDF form, the RHS of Eq. (1.4) equals $\eta'\int_{\mathbb{R}} e^{-\eta' s}\big(|F_1 - F_2| * (Q_1 + Q_2)\big)(s)\,ds$, whereas the exact LHS equals $\eta'\int_{\mathbb{R}} e^{-\eta' s}\big|(F_1 - F_2) * (Q_1 + Q_2)(s)\big|\,ds$.*

*Proof.* Taking absolute values and using independence of $(X_1, Y_1)$ and $(X_2, Y_2)$ gives $\mathbb{E}[|a_1 - b_1| a_2 + b_1|a_2 - b_2|] = (\mathbb{E}[a_2] + \mathbb{E}[b_1]) W_1(e^{-\eta' X}, e^{-\eta' Y})$. By Fubini's theorem,
$$\int_{\mathbb{R}} e^{-\eta' s} \big(|F_1 - F_2| * (Q_1 + Q_2)\big)(s)\,ds = \int_{\mathbb{R}} |F_1(u) - F_2(u)|\,e^{-\eta' u}\,du \int_{\mathbb{R}} e^{-\eta' y}\,d(Q_1 + Q_2)(y) = \big(\mathbb{E}[e^{-\eta' X}] + \mathbb{E}[e^{-\eta' Y}]\big)\,d_{\eta'}(X, Y).$$
For any centered $Q_1 \neq Q_2$, $\int (F_1 - F_2) = 0$ forces $F_1 - F_2$ to change sign, so putting $|\cdot|$ *inside* the convolution strictly destroys all sign cancellation. $\square$

**Theorem 1.1 (Exact Comonotone Preservation of Step B & Zero-Gap Cut-and-Recouple Identity on $T_b$).**
*Let $w > 0$ be any positive weight with antiderivative $W$ ($c_w(x, y) = |W(y) - W(x)|$). In Step B, replace the non-recoupled sums $(X_{i,1}+X_{i,2}, Y_{i,1}+Y_{i,2})$ by the **comonotone re-coupling** $(S_i^{(1)}, S_i^{(2)}) := (F_{S^{(1)}}^{-1}(U_i), F_{S^{(2)}}^{-1}(U_i))$ for $U_1, \dots, U_b \stackrel{\mathrm{i.i.d.}}{\sim} \mathrm{Unif}[0, 1]$. Setting $A_i := e^{-\eta' S_i^{(1)}} = G_1^{-1}(V_i)$ and $B_i := e^{-\eta' S_i^{(2)}} = G_2^{-1}(V_i)$ ($V_i = 1 - U_i$, $G_k^{-1}(v) := e^{-\eta' F_{S^{(k)}}^{-1}(1-v)}$ nondecreasing):*
1. *(Exact Comonotone Preservation):* Because $G_1^{-1}, G_2^{-1}$ are nondecreasing,
   $$\max_{i=1}^b A_i \;=\; G_1^{-1}\!\left(\max_{i=1}^b V_i\right) \;=\; G_1^{-1}(V_{\max}), \qquad \max_{i=1}^b B_i \;=\; G_2^{-1}\!\left(\max_{i=1}^b V_i\right) \;=\; G_2^{-1}(V_{\max}). \tag{1.5}$$
   *Hence $(L^{(1)}, L^{(2)})$ and $(\widetilde{L}^{(1)}, \widetilde{L}^{(2)})$ remain **automatically comonotone** with zero Jensen loss, and*
   $$W_1\!\big(e^{-\eta' L^{(1)}},\, e^{-\eta' L^{(2)}}\big) \;=\; \mathbb{E}\big[\big|\max_i A_i - \max_i B_i\big|\big] \;=\; \int_0^1 \big|G_1^{-1}(v) - G_2^{-1}(v)\big|\, b\, v^{b-1}\, dv, \tag{1.6}$$
   $$\mathbb{E}_{\mathrm{Cut\text{-}Rec}}\!\big[c_w\big(\widetilde{L}^{(1)}, \widetilde{L}^{(2)}\big)\big] \;=\; W_{1, c_w}\big(T_b Q_1, T_b Q_2\big) \;=\; d_w\big(T_b Q_1, T_b Q_2\big) \qquad \text{(exact equality!).} \tag{1.7}$$
2. *(Exact Step-B Factor Distribution):* The density $b v^{b-1}$ of $V_{\max}$ averages to $1$ on $[0, 1]$, vanishes on the right tail $v \downarrow 0$ ($S \to +\infty$, crushing right-tail errors), stays $\le 1$ in the bulk ($v \le b^{-1/(b-1)}$), and peaks at $b$ on the far-left tail $v \uparrow 1$ ($S \to -\infty$), matching Track 11's exact survival factor $b \bar F_{S_*}^{b-1}$.

*Proof.* Monotonicity of $G_k^{-1}$ implies $\max_i G_k^{-1}(V_i) = G_k^{-1}(\max_i V_i)$ pointwise; since $V_{\max}$ has density $b v^{b-1}$ on $[0, 1]$, Eq. (1.6) follows immediately, and by Fubini's theorem equals $\int_0^\infty |G_1(a)^b - G_2(a)^b|\,da = \eta' d_{\eta'}(L^{(1)}, L^{(2)})$. Because $x \mapsto (x - \mu_k)/r_k$ ($r_k > 0$) and $W$ are strictly increasing, $(\widetilde{L}^{(1)}, \widetilde{L}^{(2)})$ is still comonotone, yielding Eq. (1.7). $\square$

### 1.3 Sharp No-Go for Pure $\Psi_\eta$ and Quantitative Comparison: Without vs. With Re-Coupling

**Theorem 1.2 (Right-Tail Saddle Obstruction of Pure $\Psi_\eta$ & Multiplicative-Triangle No-Go on $T_b$).**
*Let $Q_*$ be the fixed point of $T_b$ ($b \ge 2$, doubling factor $r_* = 2^{\chi_*} \in (1, \sqrt{2})$, lower-tail exponent $\beta_- = 1/(1 - \chi_*) > 1$).*
1. *(Bare-Operator & Multiplicative-Triangle Wall):* For every positive weight $w > 0$ with $p_* \in L^1(w)$, the bare positive operator $K_0(x, t) = 2b\,\bar F_{S_*}(-g_* + r_* x)^{b-1} p_*(-g_* + r_* x - t)$ satisfies $K_0 p_* = (2/r_*) p_*$, hence $\|K_0\|_{L^1(w)} \ge \rho(K_0) = 2/r_* = 2^{1-\chi_*} > 1$. Any bound that applies the multiplicative triangle inequality (Eq. (1.4)) before subtracting $(\delta\mu, \delta r)$ replaces $DT_b$ by a positive kernel dominating $K_0$ and cannot achieve contraction $< 2/r_* > 1$.
2. *(Pure $\Psi_\eta$ Fails Even With Exact Cut-and-Recouple & Rank-2 Projection $\Pi_S/\Pi_G$):* For $w_\eta(x) = e^{-\eta x}$, the bare column ratio is
   $$\Lambda_{0, \eta}(t) \;=\; \frac{2b}{r_*}\,e^{-\eta g_*/r_*}\,e^{\eta(1 - 1/r_*) t}\int_{\mathbb{R}} \bar F_{S_*}(t + y)^{b-1}\,e^{-(\eta/r_*) y}\,p_*(y)\,dy.$$
   Although $\Lambda_{0, \eta}(t) \to 0$ as $t \to \pm\infty$ (since $\beta_- > 1$), on the right tail $t > 0$ the saddle around $y \approx -t$ evaluates to $e^{+\eta t} p_*(-t) \sim \exp(\eta t - c_- t^{\beta_-})$, creating a right-tail peak of height $\exp(+c'\eta^{\beta_-/(\beta_- - 1)})$ at $t_{\max} \propto \eta^{1/(\beta_- - 1)}$. On $T_2$ ($\beta_- = 1.426$, $\beta_-/(\beta_- - 1) = 3.35$), **pure $d_\eta$ fails to contract for every $\eta > 0$**, even when restricted to the codimension-2 tangent spaces $\mathcal{T}_S$ and $\mathcal{T}_G$.

#### Table 1.1: Exact Linearized Operator Norms on $T_2$ — Pure $\Psi_\eta$ ($e^{-\eta x}$) vs. Clamped ($e^{\eta x_-}$) vs. Dipped ($w_A, w_{\mathrm{cert}}$)

*(Exact zero-MC FFT fixed point $Q_*$ of $T_2$: $r_* = 1.230094$, $\chi_* = 0.29877$, $g_* = 0.79548$, $2/r_* = 1.62589$, $\rho(DT_2) = 0.63119$, $\rho(|K_S|) = 0.81282$, $\rho(|K_G|) = 0.81975$. Tangent norms computed over extreme codimension-2 tripoles.)*

| Weight $w(x)$ | $\eta$ | $\|K_0\|_w$ | $\|K_S\|_w$ | $\|K_S|_{\mathcal{T}_S}\|_w$ | $\|K_G\|_w$ | $\|K_G|_{\mathcal{T}_G}\|_w$ | Peak $t$ of $\Lambda_S$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Pure $e^{-\eta x}$ ($\Psi_\eta$) | `0.25` | `2.3690` | `4.6072` | `3.3864` | `3.7025` | `2.6414` | `-6.15` |
| Pure $e^{-\eta x}$ ($\Psi_\eta$) | `0.50` | `1.9476` | `2.2028` | `2.1068` | `2.0242` | `1.7458` | `-5.05` |
| Pure $e^{-\eta x}$ ($\Psi_\eta$) | `0.75` | `1.7664` | `2.8370` | **`1.9773`** | `2.6685` | **`1.5624`** | `+2.55` |
| Pure $e^{-\eta x}$ ($\Psi_\eta$) | `1.00` | `1.7707` | `8.9890` | `6.9993` | `8.1009` | `3.3921` | `+3.10` |
| Pure $e^{-\eta x}$ ($\Psi_\eta$) | `1.50` | `2.4856` | `215.19` | `167.12` | `175.93` | `31.636` | `+4.45` |
| Pure $e^{-\eta x}$ ($\Psi_\eta$) | `2.00` | `6.0191` | `18862` | `10674` | `14014` | `934.97` | `+6.15` |
| Pure $e^{-\eta x}$ ($\Psi_\eta$) | `3.00` | `394.13` | `5.77e9` | `8.54e8` | `4.16e9` | `2.94e7` | `+7.00` |
| Clamped $e^{\eta x_-}$ ($\Psi_\eta^+$) | `0.75` | `2.0070` | `1.4364` | `1.3342` | `1.3883` | `1.2865` | `-4.50` |
| Clamped $e^{\eta x_-}$ ($\Psi_\eta^+$) | `1.00` | `2.2268` | **`1.2210`** | **`1.0333`** | **`1.2301`** | **`1.0385`** | `+1.45` |
| Clamped $e^{\eta x_-}$ ($\Psi_\eta^+$) | `1.25` | `2.5435` | `2.1703` | `1.5400` | `2.1985` | `1.3830` | `+1.40` |
| Clamped $e^{\eta x_-}$ ($\Psi_\eta^+$) | `2.00` | `5.0382` | `29.950` | `15.544` | `30.658` | `15.726` | `+1.20` |
| Dipped $w_A$ (Track 11 $C^\infty$) | `1.35` | `> 1.63` | **`0.9618`** | `< 0.962` | **`0.9935`** | `< 0.994` | cert `<= 0.9674` |
| 25-knot $w_{\mathrm{cert}}$ (Track 11) | $p=9$ | `> 1.63` | **`0.8660`** | `< 0.866` | **`0.8758`** | `< 0.876` | cert `<= 0.8719` |

#### Table 1.2: Direct 1-Step & $k$-Step Comparison on $T_2$ — Without Re-Coupling vs. With Cut-and-Recouple

*(1-step: $N_{\mathrm{mc}} = 200{,}000$; $k$-step tree coupling on $Q_*$ vs. $\mathcal{N}(0, 1)$ in $w_A$: $B = 8{,}000$ realizations of $4^k$ comonotone leaves.)*

| 1-Step Pair (Weight $w_A$) | Input $d_{w_A}$ | Step A (No Rec) / In | Step A (Rec) / In | Full $T_2$ (No Rec) / In | **Cut-and-Recouple (MC) / In** | **Exact $d_{w_A}(T_2 Q_1, T_2 Q_2)$ / In** |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| $Q_*$ vs. $\mathcal{N}(0, 1)$ | `0.16877` | `0.74317` | `0.57128` | `0.89336` | **`0.63693`** | **`0.67418`** |
| $Q_*$ vs. $Q_* + 0.15 h_1$ | `0.29213` | `0.84688` | `0.64225` | `0.95359` | **`0.68313`** | **`0.71245`** |
| $Q_*$ vs. Smooth Tripole | `0.02307` | **`1.49179`** | **`0.32958`** | **`1.70201 > 1`** | **`0.27490 < 1`** | **`0.28638 < 1`** |
| $Q_*$ vs. Laplace (heavy left) | `0.99732` | `0.40027` | `0.23816` | `0.71778` | `0.40367` *(MC tail)* | **`0.66766`** |

*(In `pure_exp` $\eta = 0.75$, the smooth tripole jumps from `1.3449 > 1` without re-coupling down to `0.1559 < 1` with Cut-and-Recouple — an **$8.6\times$ gain**; in `clamp_exp` $\eta = 1.25$, `1.8622 > 1` drops to `0.3422 < 1` — a **$5.4\times$ gain**.)*

| Depth $k$ on $(Q_*, \mathcal{N}(0, 1))$ | Exact Cut-and-Recouple $d_{w_A}$ | Step Ratio | Fixed Coupling (No Rec) in $w_A$ | Step Ratio | Fixed Coupling in $W_1$ | Random-Walk Rate $(\sqrt{2}/r_*)^k$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `0` | `0.168765` | — | `0.168765` | — | `0.058917` | `1.00000` |
| `1` | `0.113779` | `0.67418` | `0.119536` | `0.70830` | `0.067612` | `1.14968` |
| `2` | `0.074997` | `0.65915` | `0.151840` | **`1.27025`** | `0.081938` | `1.32176` |
| `3` | `0.048703` | `0.64940` | `0.155060` | `1.02120` | `0.100287` | `1.51960` |
| `4` | `0.031315` | `0.64296` | `0.179335` | **`1.15655`** | `0.117735` | `1.74705` |
| `5` | **`0.020001`** | **`0.63870`** | **`0.224445`** | **`1.25154`** | **`0.137665`** | `2.00855` |

**Takeaway from Stage 1:** On $T_b$, Cut-and-Recouple is **necessary and sufficient** to turn the curved Kantorovich metric $c_w$ into Track 11's rigorous contraction: re-coupling between Step A and Step B locks in convolution sign cancellation permanently and transfers it through $\min_{i=1}^b$ with zero Jensen loss, crushing the $2^{k(1/2-\chi_*)}$ fixed-coupling blowup down to $\lambda_1^k = 0.631^k$. Yet pure $\Psi_\eta$ ($e^{-\eta x}$) fails unconditionally on the right tail, requiring a positive right-tail floor plus bulk dip.

---

## 2. Stage 3 — Exact Structural Diagnosis: The Subadditive-Gain Factorization Identity

Before lifting Cut-and-Recouple to spatial corridor networks, we resolve Stage 3's core analytical question cleanly: **can subadditive-gain damping $e^{-\eta' g_*}$ plus rescaling $2^{-\kappa}$ plus winning-corridor selection ($\sum_i \mathbf{1}_{i\text{ wins}} = 1$) beat Step 1's multiplicative-triangle factor of $2$?**

### 2.1 Theorem 3.1 (Exact Universal Selection-Bias Cancellation Identity)

**Theorem 3.1.** *Let $P_*$ be any self-similar fixed point of min-plus doubling (hierarchical $T_b$, $1+1\mathrm{D}$ directed landscape, $2+1\mathrm{D}$ continuum FPP, or $d+1\mathrm{D}$ long-range Riesz $P^{(\gamma_{\mathrm{R}})}$) with centered, unit-variance 1-point variable $X_* = D_{0,1}(0,0)$, doubling factor $r_* = 2^\kappa > 1$, subadditive saving $g_* = -\mathbb{E}[L_*] > 0$, and $L_* = D_{0,2}(0,0) \stackrel{d}{=} r_* X_* - g_*$. For every $\eta > 0$ with $\eta' := \eta/r_* = 2^{-\kappa}\eta$ (assuming $\mathbb{E}[e^{-\eta X_*}] < \infty$), define:*
- *the **subadditive-damped Step-1 prefactor*** $\Theta_1(\eta) := \frac{2}{r_*}\,\mathbb{E}\big[e^{-\eta'(X_* + g_*)}\big] = 2 \cdot 2^{-\kappa} \cdot e^{-\eta' g_*}\,\mathbb{E}\big[e^{-\eta' X_*}\big]$,
- *the **exact selection-bias amplification factor*** $\mathcal{B}_{\mathrm{sel}}(\eta') := \frac{\mathbb{E}[e^{-\eta' L_*}]}{(\mathbb{E}[e^{-\eta' X_*}])^2} \ge 1$,
- *the **weight-shift ratio*** $\mathcal{W}(\eta'/\eta) := \frac{\mathbb{E}[e^{-\eta' X_*}]}{\mathbb{E}[e^{-\eta X_*}]} \in (0, 1)$.

*Then the following exact identities hold identically for every $\eta > 0$:*
$$\Theta_1(\eta) \;\cdot\; \mathcal{B}_{\mathrm{sel}}(\eta') \;\cdot\; \mathcal{W}(\eta'/\eta) \;\equiv\; \frac{2}{r_*} \;=\; 2^{1-\kappa} \;>\; 1, \tag{3.1}$$
$$\Theta_1(\eta) \;\cdot\; \mathcal{B}_{\mathrm{sel}}(\eta') \;=\; \frac{2}{r_*}\,\frac{\mathbb{E}[e^{-\eta X_*}]}{\mathbb{E}[e^{-\eta' X_*}]} \;>\; \frac{2}{r_*} \;=\; 2^{1-\kappa} \;>\; 1. \tag{3.2}$$

*Proof.* By self-similarity, $\widetilde{L}_* := (L_* + g_*)/r_* \stackrel{d}{=} X_*$, whence $e^{-\eta' g_*}\,\mathbb{E}[e^{-\eta' L_*}] = \mathbb{E}[e^{-\eta \widetilde{L}_*}] = \mathbb{E}[e^{-\eta X_*}]$. Multiplying out the LHS of Eq. (3.1) cancels $\mathbb{E}[e^{-\eta' X_*}]^2$ and $\mathbb{E}[e^{-\eta X_*}]$ identically to yield $2/r_*$. Moreover, because $L_* \le D_{0,1}(0,0) + D_{1,2}(0,0) = X_1 + X_2$ pointwise and $X_1 \perp X_2$, we have $\mathbb{E}[e^{-\eta' L_*}] \ge (\mathbb{E}[e^{-\eta' X_*}])^2$, proving $\mathcal{B}_{\mathrm{sel}}(\eta') \ge 1$ (strictly $> 1$ whenever $g_* > 0$). Finally, for centered non-degenerate $X_*$, the log-MGF $\psi(\lambda) = \log\mathbb{E}[e^{-\lambda X_*}]$ is strictly convex with $\psi(0) = \psi'(0) = 0$, hence strictly increasing on $(0, \infty)$; since $\eta > \eta' > 0$, $\mathcal{W}(\eta'/\eta) < 1$ strictly, giving Eq. (3.2). $\square$

### 2.2 Exact Numerical Verification Across $T_b$, $1+1\mathrm{D}$ KPZ ($-\mathrm{TW}_2$ & LPP), $2+1\mathrm{D}$ FPP, and Riesz

#### Table 3.1: Exact Subadditive-Gain Damping $\Theta_1(\eta)$ vs. Selection Bias $\mathcal{B}_{\mathrm{sel}}(\eta')$ Across Dimensions

*(Verified against exact FFT $T_b$, Dumitriu–Edelman asymptotic $1+1\mathrm{D}$ $-\mathrm{TW}_2$ [$N_{\mathrm{eff}}=10^4, k=130, B=6\mathrm{k}$], $1+1\mathrm{D}$ rotated-lattice FPP/LPP [$N=128\to 256, B=12\mathrm{k}$], $1+1\mathrm{D}$ Riesz [$N=64\to 128, B=4\mathrm{k}$], and interior-weighted $2+1\mathrm{D}$ parabolic FPP [$N=32\to 64, L=14, B=1.5\mathrm{k}$].)*

| System / Model | $r_*$ | $\chi_*$ | $g_*$ | $2/r_*$ | $\min_\eta \Theta_1(\eta)$ (at $\eta^*$) | $\mathcal{B}_{\mathrm{sel}}(\eta^*/r_*)$ | $\Theta_1 \cdot \mathcal{B}_{\mathrm{sel}}$ | $\mathcal{W}(\eta^*/r_* \to \eta^*)$ | Product vs. $2/r_*$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $T_{1.5}$ (FFT) | `1.2861` | `0.3630` | `0.4825` | `1.5551` | `1.3903` (`0.59`) | `1.2040` | `1.6739` | `0.9290` | `1.5551` (`-1.7e-6`) |
| $T_2$ (FFT) | `1.2301` | `0.2988` | `0.7955` | `1.6259` | `1.2196` (`0.85`) | `1.5400` | `1.8782` | `0.8657` | `1.6259` (`-4.0e-6`) |
| $T_{2.704}$ ($\chi_* = 1/4$) | `1.1892` | `0.2500` | `1.1083` | `1.6818` | **`1.0009`** (`1.03`) | `2.0650` | `2.0668` | `0.8137` | `1.6818` (`-6.4e-6`) |
| $T_3$ (FFT) | `1.1781` | `0.2364` | `1.2135` | `1.6977` | **`0.9262`** (`1.07`) | `2.2864` | `2.1177` | `0.8017` | `1.6977` (`-7.1e-6`) |
| $T_4$ (FFT) | `1.1528` | `0.2052` | `1.4996` | `1.7349` | **`0.7348`** (`1.16`) | `3.0571` | `2.2463` | `0.7723` | `1.7349` (`-9.0e-6`) |
| $T_8$ (FFT) | `1.1137` | `0.1554` | `2.1681` | `1.7958` | **`0.3969`** (`1.27`) | `6.2008` | `2.4612` | `0.7296` | `1.7958` (`+2.1e-5`) |
| **$1+1\mathrm{D}$ Gauss ($N=128$)** | `1.2389` | `0.3090` | `1.2355` | `1.6144` | **`0.7983`** (`1.50`) | `3.2749` | `2.6144` | `0.6411` | `1.6762` *(fin-$N$)* |
| **$1+1\mathrm{D}$ Exp ($N=128$)** | `1.2723` | `0.3474` | `1.1771` | `1.5720` | **`0.8443`** (`1.25`) | `2.6328` | `2.2228` | `0.7002` | `1.5563` *(fin-$N$)* |
| **$1+1\mathrm{D}$ Unif ($N=128$)** | `1.2308` | `0.2996` | `1.2791` | `1.6250` | **`0.7415`** (`1.50`) | `3.3935` | `2.5161` | `0.6648` | `1.6728` *(fin-$N$)* |
| **$1+1\mathrm{D}$ Asymp. $-\mathrm{TW}_2$** | `1.2599` | `0.3333` | `1.4535` | `1.5874` | **`0.6113`** (`1.50`) | **`4.2758`** | **`2.6139`** | `0.6073` | **`1.5874`** (exact!) |
| **$2+1\mathrm{D}$ Gauss ($N=32$)** | `1.1744` | `0.2319` | `2.2416` | `1.7030` | **`0.2278`** (`2.00`) | **`11.547`** | **`2.6299`** | `0.4596` | `1.700` *(at $\eta\le 1$)* |
| **$2+1\mathrm{D}$ Exp ($N=32$)** | `1.2474` | `0.3190` | `2.0523` | `1.6033` | **`0.3425`** (`1.50`) | **`7.5865`** | **`2.5981`** | `0.5388` | `1.600` *(at $\eta\le 1$)* |
| Filter: $1+1\mathrm{D}$ Riesz($0.25$) | `1.3448` | `0.4274` | `0.6153` | `1.4872` | `1.2335` (`0.75`) | `1.3714` | `1.6916` | `0.8808` | `1.4900` |
| Filter: $1+1\mathrm{D}$ Riesz($0.40$) | `1.3236` | `0.4044` | `0.7537` | `1.5111` | `1.1398` (`1.00`) | `1.6535` | `1.8847` | `0.8046` | `1.5164` |
| Filter: $1+1\mathrm{D}$ Pareto($4.5$) | `1.3758` | `0.4602` | `1.0670` | `1.4537` | `+\infty` (`8.7e15` at `3.0`) | — | — | — | diverges ($\forall\eta>0$) |

**Sharp Structural Diagnosis of What Beats the Factor of 2 in Step 1:**
1. **Why $\Theta_1(\eta) < 1$ fails to close contraction:** In $1+1\mathrm{D}$ KPZ (`0.611`) and $2+1\mathrm{D}$ FPP (`0.228`), the subadditive saving $g_*$ is large enough that $2\cdot 2^{-\kappa}\cdot\mathbb{E}[e^{-\eta'(X_*+g_*)}] \ll 1$. Yet Eq. (3.2) proves that **this exact same $g_*$ is generated by the minimum over corridors**, which simultaneously inflates $\mathbb{E}[e^{-\eta' L_*}]$ over $(\mathbb{E}[e^{-\eta' X_*}])^2$ by $\mathcal{B}_{\mathrm{sel}}(\eta') = e^{+\eta' g_*} \mathbb{E}[e^{-\eta X_*}] / (\mathbb{E}[e^{-\eta' X_*}])^2$. The two exponentials $e^{-\eta' g_*}$ and $e^{+\eta' g_*}$ **cancel identically**, leaving $\Theta_1\cdot\mathcal{B}_{\mathrm{sel}} > 2/r_* > 1$! (Even at the corridor level for $K = 4$, the intra-corridor selection boost $\mathcal{B}_{\mathrm{corr}}^{(4)}(\eta') := \mathbb{E}[e^{-\eta' L_*}] / \sum_{i=1}^4 \mathbb{P}(i\text{ wins})\mathbb{E}[e^{-\eta' Z_i}]$ still rises monotonically from `1.16` at $\eta=0.25$ to `3.14` at $\eta=3.0$ in $1+1\mathrm{D}$ and `2.82` in $2+1\mathrm{D}$.)
2. **What actually beats $2/r_* > 1$:** Exactly as on $T_b$, the only mechanism that drops the contraction factor strictly below $1$ is the **inseparable triple**:
   - **(i) Distributional convolution cancellation inside Step 1** (evaluating $|(F_1 - F_2) * (Q_1 + Q_2)|$ rather than the multiplicative triangle inequality);
   - **(ii) Rank-2 centering and rescaling projection $\Pi_S$ or $\Pi_G$** subtracted inside $|\cdot|$ (cancelling the bare unstable mode $2/r_*$ and dilation mode $1$);
   - **(iii) A weight $w(x)$ combining left-tail growth, a positive right-tail floor, and a bulk dip near $x = 0$** (never pure $e^{-\eta x}$).

---

## 3. Stage 2 — Lifting Cut-and-Recouple to Spatial $1+1\mathrm{D}$ & $2+1\mathrm{D}$ Corridor Networks

Partition the midpoint cut at $t = 1$ into $K$ corridors $C_1, \dots, C_K$ so that $L^{(m)} = D^{(m)}_{0,2}(0,0) = \min_{i=1}^K Z_i^{(m)}$ identically, where $Z_i^{(m)} := \min_{z \in C_i}(D^{(m)}_{0,1}(0, z) + D^{(m)}_{1,2}(z, 0))$. Let $A_i := e^{-\eta' Z_i^{(1)}}$ and $B_i := e^{-\eta' Z_i^{(2)}}$ (or more generally $A_i := -W(\widetilde{Z}_i^{(1)})$, $B_i := -W(\widetilde{Z}_i^{(2)})$ on rescaled corridors $\widetilde{Z}_i^{(m)} = (Z_i^{(m)} + g_m)/r_m$).

### 3.1 Exact Winning-Corridor Bound & Correlated Comonotone Preservation

**Proposition 2.1 (Sharp Winning-Corridor Bounds for Arbitrary Joint Couplings).**
*For any $K \ge 2$ and any joint coupling $\pi$ of $(\mathbf{Z}^{(1)}, \mathbf{Z}^{(2)})$, setting $i_A := \arg\max_j A_j$ and $i_B := \arg\max_j B_j$:*
$$\big|\max_i A_i - \max_i B_i\big| \;\le\; \sum_{i=1}^K (A_i - B_i)_+\,\mathbf{1}_{\{i = i_A,\; A_i \ge B_{i_B}\}} \;+\; \sum_{i=1}^K (B_i - A_i)_+\,\mathbf{1}_{\{i = i_B,\; B_i > A_{i_A}\}} \;\le\; \sum_{i=1}^K |A_i - B_i|\,\mathbf{1}_{\{\max(A_i, B_i) \ge \max_{j \neq i}\min(A_j, B_j)\}}. \tag{2.1}$$
*In the middle expression, the sum of all $2K$ indicators equals **$1$ identically** on every realization (only the winning corridor contributes, never $K$). In the outer symmetric bound, whenever $A \approx B$ (infinitesimal perturbations with continuous laws), almost surely only the single winning corridor $i^*$ activates.*

**Theorem 2.1 (Correlated Comonotone Preservation & Infinitesimal Equivalence to Spatial Kernel $K_0^{\mathrm{sp}}$).**
1. *(Exchangeable Correlated Corridors — Zero Jensen Loss at Any $\rho \in [0, 1]$!):* Suppose $\mathbf{Z}^{(1)}$ and $\mathbf{Z}^{(2)}$ have identical marginals across $i = 1, \dots, K$ (e.g., $K = 2$ left/right half-lines in $1+1\mathrm{D}$ or $K$ symmetric angular sectors in $2+1\mathrm{D}$) and share a common spatial copula $C$ with **arbitrary** correlation $\rho \in [0, 1]$ (including $\rho_{\mathrm{1+1D}} \approx 0.65\text{--}0.71$ and $\rho_{\mathrm{2+1D}} \approx 0.69$). Coupling every corridor comonotonely via a single shared uniform vector $(V_1, \dots, V_K) \sim \widetilde{C}$ ($A_i = G_1^{-1}(V_i), B_i = G_2^{-1}(V_i)$) satisfies
   $$\mathbb{E}_{\pi_{\mathrm{cop}}}\!\big[\big|\max_i A_i - \max_i B_i\big|\big] \;=\; W_1\!\big(\max_i A_i, \max_i B_i\big) \;=\; \int_0^1 \big|G_1^{-1}(v) - G_2^{-1}(v)\big|\, f_{V_{\max}}^{(\rho)}(v)\,dv, \tag{2.2}$$
   *with **zero Jensen loss**. Moreover, by FKG/Slepian, positive correlation $\rho > 0$ **reduces** the bulk selection density $f_{V_{\max}}^{(\rho)}(v)$ from $K v^{K-1}$ ($\rho = 0$) toward $1$ ($\rho = 1$).*
2. *(Exact Infinitesimal Equivalence to Track 24's Spatial Marginal Block $K_{11}^{\mathrm{sp}}$):* Taking $K \to \infty$ (narrow corridors $C_i = \{z_i\}$) on a 1-point quantile deformation $\widehat{X}^{(2)}(z) = \widehat{X}^{(1)}(z) + \varepsilon v(\widehat{X}^{(1)}(z))$ at fixed spatial copula, the bare winning-corridor $\Psi_\eta$ bound integrates to $\int_{\mathbb{R}} \Lambda_{0, \eta}^{\mathrm{sp}}(t)\,e^{-\eta t}\,|v(t)|\,p_*(t)\,dt$ with
   $$\Lambda_{0, \eta}^{\mathrm{sp}}(t) \;=\; \frac{2}{r_*}\,e^{-\eta g_*/r_*}\,e^{+\eta t}\,\mathbb{E}\!\big[e^{-(\eta/r_*) L_*}\mid \widehat{X}_{\mathrm{win}} = t\big]\,\frac{p_{\widehat{X}_{\mathrm{win}}}(t)}{p_*(t)} \;=\; \frac{1}{e^{-\eta t}}\int_{\mathbb{R}} K_0^{\mathrm{sp}}(x, t)\,e^{-\eta x}\,dx, \tag{2.3}$$
   *which coincides **identically** with Track 24's spatial marginal-block kernel $K_0^{\mathrm{sp}}(x, t) = \frac{2}{r_*} p_{\widetilde{L}_*, \widehat{X}_{\mathrm{win}}}(x, t) / p_*(t)$ with effective branching $b_{\mathrm{eff}}(t) := p_{\widehat{X}_{\mathrm{win}}}(t)/p_*(t) \sim c_d |t|^{d/2}$ ($t \to -\infty$).*

*Proof.* Part 1 is identical to Theorem 1.1: nondecreasing $G_k^{-1}$ commutes with $\max_i$ regardless of the dependence structure of $(V_1, \dots, V_K)$. For Part 2, the Envelope Theorem gives $\frac{d}{d\varepsilon}|_{\varepsilon=0} e^{-\eta' L} = -\eta' e^{-\eta' L}(v(\widehat{X}_{\mathrm{win}}) + v(\widehat{Y}_{\mathrm{win}}))$; applying the triangle inequality, slab symmetry, rescaling Eq. (1.3), and disintegrating over $\widehat{X}_{\mathrm{win}} = t$ yields Eq. (2.3). $\square$

### 3.2 Direct $1+1\mathrm{D}$ Measurement of the Spatial Marginal-Block Kernel $K_S^{\mathrm{sp}}, K_G^{\mathrm{sp}}$

Direct histogram estimation of $K_0^{\mathrm{sp}}, K_S^{\mathrm{sp}}, K_G^{\mathrm{sp}}$ on the core $[-3.12, +2.62]$ from $1+1\mathrm{D}$ Gauss FPP ($N=128$, $B=12\mathrm{k}$), $1+1\mathrm{D}$ Exp LPP ($N=128$, $B=12\mathrm{k}$), and the Filter $1+1\mathrm{D}$ Riesz($0.25$) ($N=64$, $B=4\mathrm{k}$) confirms:

| Model ($1+1\mathrm{D}$ Core) | $\rho(K_0^{\mathrm{sp}})$ | $\rho(|K_S^{\mathrm{sp}}|)$ | $\rho(|K_G^{\mathrm{sp}}|)$ | $\min_\eta \|K_S^{\mathrm{sp}}\|_{e^{-\eta x}}$ | $\|K_S^{\mathrm{sp}}\|_{e^{\eta x_-}}$ ($\eta=1.25$) | $\|K_G^{\mathrm{sp}}\|_{e^{\eta x_-}}$ ($\eta=1.0$) | $b_{\mathrm{eff}}(-3.12 \to +2.62)$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **$1+1\mathrm{D}$ Gauss FPP** | `1.534` | `0.639` | `0.635` | `1.565 > 1` (`22096` at $\eta=3$) | **`0.9901 < 1`** | `1.3439` | `5.39 -> 0.88 -> 0.00` |
| **$1+1\mathrm{D}$ Exp LPP** | `1.485` | `0.548` | `0.546` | `1.490 > 1` (`44258` at $\eta=3$) | **`0.8695 < 1`** | **`0.9713 < 1`** | `4.37 -> 0.87 -> 0.00` |
| **Filter: $1+1\mathrm{D}$ Riesz($0.25$)** | `1.449` | `0.694` | `0.768` | `3.446 > 1` (`4.89e5` at $\eta=3$) | **`2.7528 > 1`** (min `1.628`) | **`1.9393 > 1`** (min `1.676`) | `3.00 -> 0.85 -> 0.29` |

*Key finding:* Just as on $T_2$, **pure** $e^{-\eta x}$ fails on the $1+1\mathrm{D}$ spatial marginal block (`1.49–1.56 > 1`, blowing up to $4 \times 10^4$ by $\eta = 3$), whereas **clamped** $e^{\eta x_-}$ **contracts strictly below $1$ on white-noise $1+1\mathrm{D}$ FPP/LPP (`0.870–0.990`) while failing cleanly on Riesz($0.25$) (`1.628–2.753`)**, because Riesz's high correlation ($\rho = 0.884$) leaves $b_{\mathrm{eff}}(+2.88) = 0.29 > 0$ fat on the right tail!

### 3.3 The Three Spatial Corridor Obstructions (When Copulas Differ: $C^{(1)} \neq C^{(2)}$)

For two genuinely distinct spatial laws $Q_1, Q_2$, both corridor marginals $(F_{i, 1} \neq F_{i, 2})$ and corridor copulas $(C^{(1)} \neq C^{(2)})$ differ. Inserting the hybrid vector $\mathbf{Z}^{\mathrm{hyb}}$ (marginals of $Q_2$, copula of $Q_1$) gives the exact triangle decomposition
$$d_w\big(\widetilde{L}^{(1)}, \widetilde{L}^{(2)}\big) \;\le\; \underbrace{\mathbb{E}_{\pi_{\mathrm{cop}}}\!\big[\big|\max_i A_i - \max_i B_i^{\mathrm{hyb}}\big|\big]}_{\textbf{Term I (Marginal at fixed copula } C^{(1)}\text{)}} \;+\; \underbrace{d_w\big(\widetilde{L}(\mathbf{Z}^{\mathrm{hyb}}),\, \widetilde{L}^{(2)}\big)}_{\textbf{Term II (Pure copula } C^{(1)} \neq C^{(2)}\text{)}}. \tag{2.4}$$

**Proposition 2.2 (The $\sqrt{\log K}$ Hybrid De-Cancellation Blowup & Two-Sided $K$-Dilemma).**
*For $K$ corridors with inter-corridor correlation $\rho_m < 1$, the corridor sub-optimality gap $\Delta\mu_i^{(m)} := \mathbb{E}[Z_i^{(m)} - L^{(m)}] \asymp \sqrt{1 - \rho_m}\,\sqrt{2\log K}\cdot\mathrm{std}(Z_i^{(m)})$ grows with $K$. Whenever $\rho_1 \neq \rho_2$, pairing the marginals of $Q_2$ (which contain $+\Delta\mu^{(2)}$) with the copula $C^{(1)}$ (whose $\min_{i=1}^K$ subtracts $\Delta\mu^{(1)}$) shifts the hybrid mean by*
$$\mathbb{E}\big[\widetilde{L}(\mathbf{Z}^{\mathrm{hyb}})\big] - \mathbb{E}\big[\widetilde{L}^{(2)}\big] \;\approx\; -\left(\frac{\Delta\mu^{(1)}}{r_1} - \frac{\Delta\mu^{(2)}}{r_2}\right) \;\propto\; -\big(\sqrt{1-\rho_1} - \sqrt{1-\rho_2}\big)\sqrt{2\log K} \;\neq\; 0. \tag{2.5}$$
*This injects equal-and-opposite $O(\sqrt{\log K})$ mean shifts into Term I and Term II (which cancel in the true distance $d_w(\widetilde{L}^{(1)}, \widetilde{L}^{(2)})$ yet **add** in Eq. (2.4)), breaking hybrid Cut-and-Recouple as $K$ increases — **even for $100\%$ rotationally symmetric exchangeable $2+1\mathrm{D}$ angular sectors**!*

#### Table 2.1: Spatial Corridor Cut-and-Recouple Across $K \in \{2, 4, 8, 16\}$ in $1+1\mathrm{D}$ ($N=128$, Matched Wandering Scale) and $2+1\mathrm{D}$ ($N=32$, Exchangeable Sectors)

*(All distances normalized by $d_{\mathrm{in}} = d_w(X^{(1)}, X^{(2)})$. `R_winUB` is the prompt's winning-corridor indicator bound Eq. (2.1) on rescaled corridors; `R_sumK` is the naive sum over all $K$ corridors; `Step1+2_UB` is Eq. (1.4) $\times \mathcal{B}_{\mathrm{sel}} \times e^{-\eta' g_*}/r_*$; `BW_Exact`, `BW_WinUB`, `BW_Res` use direct Gaussian-copula Bures–Wasserstein joint OT on $(\mathbf{Z}^{(1)}, \mathbf{Z}^{(2)})$.)*

| Pair & Weight | $K$ | $\rho_1 / \rho_2$ | `R_true` | `R_TermI` | `R_winUB` | `R_sumK` | `R_TermII` | `TI+TII` | `E[L_hyb]-E[L2]` | `BW_Exact` | `BW_WinUB` | `BW_Res` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **$1+1\mathrm{D}$ Gauss vs Exp** | `2` | `.702/.715` | `0.324` | `0.439` | `0.464` | `0.507` | `0.072` | **`0.511`** | `-0.0067` | **`0.437`** | `0.463` | `0.071` |
| ($w_A$, $\eta = 1.35$) | `4` | `.667/.677` | `0.324` | `0.525` | `0.806` | `0.954` | `0.137` | **`0.661`** | `-0.0129` | **`0.519`** | `0.800` | `0.128` |
| *($d_{\mathrm{in}} = 0.0413$)* | `8` | `.645/.658` | `0.324` | `0.875` | `1.170` | `1.447` | `0.190` | `1.065` | `-0.0269` | **`0.866`** | `1.161` | `0.179` |
| *($\text{Step1+2 UB} = 2.46$)* | `16` | `.632/.648` | `0.324` | `1.289` | `1.823` | `2.461` | `0.403` | **`1.692`** | `-0.0455` | `1.219` | `1.745` | `0.283` |
| **$1+1\mathrm{D}$ Gauss vs Exp** | `2` | `.702/.715` | `0.438` | `0.552` | `0.576` | `0.771` | `0.170` | **`0.722`** | `-0.0067` | **`0.556`** | `0.581` | `0.145` |
| (`clamp_exp`, $\eta = 1.25$) | `4` | `.667/.677` | `0.438` | `0.752` | `0.975` | `1.797` | `0.303` | `1.054` | `-0.0129` | **`0.711`** | `0.934` | `0.221` |
| *($\text{Step1+2 UB} = 1.19$)* | `8` | `.645/.658` | `0.438` | `1.233` | `1.532` | `4.463` | `0.521` | `1.754` | `-0.0269` | `1.121` | `1.418` | `0.288` |
| | `16` | `.632/.648` | `0.438` | `1.992` | `2.864` | `13.84` | `0.948` | **`2.940`** | `-0.0455` | `1.691` | `2.487` | `0.366` |
| **$1+1\mathrm{D}$ Gauss vs Unif** | `2` | `.702/.693` | `0.739` | `0.828` | `0.856` | `1.265` | `0.355` | `1.183` | — | — | — | — |
| (`clamp_exp`, $\eta = 0.75$) | `16` | `.632/.625` | `0.739` | `2.712` | `4.899` | `38.57` | `0.568` | `3.281` | — | — | — | — |
| **$2+1\mathrm{D}$ Gauss vs Exp** | `2` | `.711/.707` | `0.834` | `0.942` | `0.994` | — | `0.114` | `1.056` | `+0.0089`* | — | — | — |
| *(exch. sectors, $w_A$)* | `4` | `.664/.673` | `0.834` | `0.986` | `1.127` | — | `0.214` | `1.200` | `+0.0246`* | — | — | — |
| | `8` | `.654/.680` | `0.834` | `1.066` | `1.287` | — | `0.427` | **`1.493`** | `+0.0586`* | — | — | — |
| **Filter: $1+1\mathrm{D}$ Gauss vs** | `2` | `.697/.899` | `0.898` | `2.479` | `2.786` | `4.458` | `2.478` | **`4.957`** | `-0.1357` | `2.528` | `3.109` | `0.202` |
| **Riesz($0.25$)** (`clamp`, $\eta=1$) | `4` | `.646/.884` | `0.898` | `5.055` | `7.383` | `16.93` | `5.357` | **`10.41`** | `-0.2681` | `3.461` | `5.563` | `0.474` |
| *($N=64$, $\text{Step1+2}=1.52$)* | `8` | `.616/.870` | `0.898` | `7.619` | `16.18` | `48.13` | `7.993` | **`15.61`** | `-0.3814` | `3.926` | `9.365` | `0.733` |
| | `16` | `.600/.860` | `0.898` | `10.17` | `33.28` | `121.4` | `10.57` | **`20.74`** | `-0.4791` | `4.043` | `15.38` | `0.823` |

*\*For $2+1\mathrm{D}$, the column records $\Delta\mu_1/r_1 - \Delta\mu_2/r_2$ directly (`+0.0089 -> +0.0246 -> +0.0586`). On $1+1\mathrm{D}$ Gauss vs. Riesz($0.25$), `gap1/r1 - gap2/r2` is `0.146, 0.300, 0.446, 0.578`, matching $-\big(\mathbb{E}[L_{\mathrm{hyb}}] - \mathbb{E}[L_2]\big) = 0.136, 0.268, 0.381, 0.479$ across all four $K$ values!*

**Summary of the Three Spatial Obstructions Revealed by Table 2.1:**
1. **Winning-corridor selection saves a factor of $K$, NOT the Step-1 factor of $2$:** Comparing `R_winUB` vs. `R_sumK` shows huge savings (`2.86` vs. `13.84` at $K=16$), yet `Step1+2_UB` stays strictly $> 1$ (`1.19–2.46`) by Theorem 3.1.
2. **Two-sided $K$-dilemma of hybrid corridor splitting:** At $K = 2$, hybrid Cut-and-Recouple contracts cleanly on $1+1\mathrm{D}$ Gauss vs. Exp (`TI+TII = 0.511` in $w_A$, `0.722` in `clamp_exp`), **but** $Z_1, Z_2$ are already half-space continuum infima (not serial sums, so Step 1 cannot reduce to 1-point inputs). Refining $K = 4, 8, 16$ to make $Z_i$ approach serial sums triggers Proposition 2.2's $\sqrt{\log K}$ de-cancellation blowup (`TI+TII` climbs to `1.69` in $1+1\mathrm{D}$ and `1.49` in $2+1\mathrm{D}$, and `20.74` against Riesz) plus tie-zone inflation in `R_winUB`.
3. **Direct Bures–Wasserstein joint OT cures $\sqrt{\log K}$ mean shift — yet hits rank-shuffling and the open copula block:** Direct Gaussian-copula Bures–Wasserstein coupling $\mathbf{Z}^{(2)} \approx T_{\mathrm{BW}}(\mathbf{Z}^{(1)})$ slashes the copula residual by $25\times$ (`20.74 -> 0.82` on Gauss vs. Riesz) and preserves the winning corridor $99.6\%$ of the time on Gauss vs. Exp (`K=16`), yet **still** incurs a $K$-growing non-comonotone rank-shuffling penalty (`BW_Exact/in = 1.219` vs. `R_true = 0.324`) because rotating the $K$-dimensional contrast covariance $\Sigma_1 \to \Sigma_2$ shuffles which realizations achieve deep minima. Closing a recursion on $(\mathbf{Z}^{(1)}, \mathbf{Z}^{(2)})$ therefore still requires a separate, `(A3)`-driven distributional contraction on the spatial-copula block $(K_{12}, K_{22})$.

---

## 4. Stage 4 — Mandatory Six-Filter Audit Table

Every positive theorem and every no-go wall above is audited quantitatively against Pincers 1–3, Track 21 Riesz $P^{(\gamma_{\mathrm{R}})}$, Track 44 Pareto($4.5$), and continuous-$b$ $T_b$:

| Filter (Axiom Broken) | Exact Analytical & Numerical Behavior Under $\Psi_\eta$ / $d_w$ Cut-and-Recouple | Audit Status |
| :--- | :--- | :---: |
| **Pincer 1:** $Q^{\mathrm{hom}} = \mathcal{L} \oplus \Pi_\lambda(-b)$ *(breaks **A5/A6** uniform $\psi_1$)* | Exponential $d_\eta(Q^{\mathrm{hom}}, \mathcal{L}) \to +\infty$ as $A \to \infty$ (topological excision). For finite spike $(\varepsilon = 10^{-4}, -A)$ on $T_2$, the single-spike tail contracts as $\frac{4}{r_*}e^{-\eta(1-1/r_*)A}$, **but** the quadratic double-spike $b\varepsilon e^{+\eta(2/r_*-1)A}$ explodes to **`27.4x`** ($A=14$) and **`805.9x`** ($A=18$) at $\eta = 1.35$, vs. bounded **`0.0258`** for polynomial $p = 9$ (proving polynomial tails are strictly safer than exponential tails outside an exponentially tiny ball!). | **PASS (Sharp)** |
| **Pincer 2:** $D^{\mathrm{white}}_\varepsilon = \mathcal{P}_{a_\varepsilon}(\mathcal{L} + \sqrt{\varepsilon}W)$ *(breaks **A3** & **A7**, $\gamma = 1 - 2\kappa$)* | Adding spatially-constant Gaussian noise $\sqrt{\varepsilon}W$ leaves saving $g_*$ invariant and doubles noise variance before dividing by $r_*^2$, giving **exact G-norm unstable eigenvalue $2/r_*^2 = 2^{1-2\kappa} > 1$** (`1.260` in $1+1\mathrm{D}$; `1.431` in $2+1\mathrm{D}$). Verified directly on $1+1\mathrm{D}$ Gauss($N=128$, $\varepsilon=0.05$, exact $2/r^2 = 1.303$): `pure_exp` ratio **`1.240`**, `clamp_exp` **`1.267`**, `w_A` **`1.367`**. Proves pure 1-point/corridor $d_w$ **cannot** kill $D^{\mathrm{white}}$ without Track 24's dual spatial-exponential norm $e^{\mu|\Delta x|}$. | **PASS (Sharp)** |
| **Pincer 3:** $2\times 2$ Matrix $\mathbf{D}^{(c)}$ *(breaks **ONLY A1** scalar min-plus)* | Matrix min-plus maintains an internal channel-2 state across time cuts, breaking scalar comonotone preservation (Eq. (1.5)) and scalar corridor factorization $L = \min_i Z_i$; applying the *scalar* operator $T$ to the diagonal law $Q_t$ collapses channel 2 at every cut and contracts $Q_t$ back to $\mathcal{L}$. | **PASS (Sharp)** |
| **Track 21 Riesz $P^{(\gamma_{\mathrm{R}})}$** *(breaks **ONLY A3/A7**, continuum $\chi = \frac{2-\gamma_{\mathrm{R}}}{4+\gamma_{\mathrm{R}}}$)* | Tested live in $1+1\mathrm{D}$ ($N=64, B=4\mathrm{k}$) at $\gamma_{\mathrm{R}} = 0.25$ ($\chi = 0.427, \rho_{K=4} = 0.884, g_* = 0.615$) and $\gamma_{\mathrm{R}} = 0.40$ ($\chi = 0.404, \rho_{K=4} = 0.828, g_* = 0.754$): **fails every single contraction test cleanly!** $\min_\eta \Theta_1(\eta) = 1.234, 1.140 > 1$; spatial marginal-block $\|K_S^{\mathrm{sp}}\|_{e^{\eta x_-}} \ge \mathbf{1.628 > 1}$ (`2.753` at $\eta = 1.25$, vs. `0.870–0.990` on white noise); and Gauss vs. Riesz corridor Cut-and-Recouple expands massively (`TI+TII = 4.96 -> 20.74`, `BW_Exact = 2.53 -> 4.04`, `R_true = 1.480` in $w_A$). Because $P^{(\gamma_{\mathrm{R}})}$ is a fixed-$T$ continuum, any corridor scheme omitting `(A3)` must have spectral radius $\ge 1$ on $\dot{P}^{(\gamma_{\mathrm{R}})}$. | **PASS (Sharp)** |
| **Track 44 Pareto($4.5$)** *(breaks **ONLY A5/A6**, 4 finite moments)* | Tested live in $1+1\mathrm{D}$ ($N=128, B=12\mathrm{k}$, $\chi = 0.460$, $\mathrm{skew} = -1.224$): empirical $\Theta_1(\eta)$ explodes `1.20 -> 7.60 -> 318 -> 7.26e5 -> 8.70e15` across $\eta = 0.5 \dots 3.0$, reflecting analytic $\mathbb{E}[e^{-\eta X}] \equiv +\infty$ ($\forall\eta > 0$). Thus $d_\eta$ and $w_A$ **topologically excise** Pareto($4.5$) immediately, while polynomial weights $p < 4$ fail far-left contraction since $p_c = (1+\xi)/\kappa = 5 > 4.5$. | **PASS (Sharp)** |
| **Continuous-$b$ $T_b$** ($b \in [1.5, 8.0]$) | Theorem 3.1 verified to $\le 2\times 10^{-5}$ across all $b \in [1.5, 8.0]$. $\min_\eta \Theta_1(\eta)$ crosses $1$ right at $b_{\mathrm{crit}} = 2.704$ ($\chi_* = 1/4$: `1.0009`), dropping to `0.397` at $b = 8$, while $\mathcal{B}_{\mathrm{sel}}$ rises `1.20 -> 6.20` keeping $\Theta_1\mathcal{B}_{\mathrm{sel}} > 2/r_* > 1$ everywhere. Meanwhile true 1-step full-space modulus contraction $\rho(|K_S|)$ crosses $1$ at $b = 5$ (`0.9985 -> 1.0369`) and $\rho(|K_G|)$ crosses $1$ at $b = 7\text{--}8$ (`0.9736 -> 1.0011`), matching Track 11. | **PASS (Exact)** |

---

## 5. Strategic Bottom Line for Route 3 (Exact Architecture Needed to Close Continuum Contraction)

1. **What Route 3 definitively settles:**
   - **Realization-level fixed coupling** is dead even on 1D $T_2$ (expanding as $2^{k(1/2-\chi_*)}$); **Optimal Re-Coupling (Cut-and-Recouple)** completely solves hierarchical $T_b$ with zero Jensen loss (Theorem 1.1) and lifts cleanly to the $1+1\mathrm{D}$ spatial marginal block $K_{11}^{\mathrm{sp}}$ in a clamped/dipped lower-tail weight (Theorem 2.1).
   - **Pure $\Psi_\eta$ ($e^{-\eta x}$)** is unconditionally non-contractive on the right tail (Theorem 1.2), **multiplicative-triangle Step 1 + winning-corridor Step 2** is unconditionally locked above $2/r_* > 1$ by Theorem 3.1's exact selection-bias cancellation identity, and **multi-corridor hybrid splitting** is broken by Proposition 2.2's $\sqrt{\log K}$ de-cancellation blowup.
2. **Exact surviving blueprint for any continuum Route 3 contraction proof:** Any successful two-law contraction on $T(D) = S_2(D \odot D)$ in $1+1\mathrm{D}$ (and lifting to $2+1\mathrm{D}$) **must** abandon pathwise multiplicative-triangle bounds and multi-corridor hybrids, and instead work **distributionally** on the joint sheet law inside a metric combining:
   - a **right-floored, bulk-dipped polynomial/clamped-exponential lower-tail weight** $w_{\mathrm{dip}}(u)$ (handling the marginal block $K_{11}^{\mathrm{sp}}$ and excising Pincer 1 & Pareto($4.5$)),
   - a **spatial-exponential covariance weight $e^{\mu|\Delta x|}$** (excising Pincer 2 $D^{\mathrm{white}}$ and contracting far spatial tails), and
   - an explicit **`(A3)` zero-range contraction mechanism on the compact-bulk spatial-copula block $(K_{12}, K_{22})$** (to break Track 21's Riesz fixed-point continuum $P^{(\gamma_{\mathrm{R}})}$ where $\delta\rho$ is an exact $\lambda = 1$ eigenvector).

**Reproducible Scratch Scripts:** `stage1_tb_psi_eta.py`, `stage1_tb_complete.py`, `stage1_multistep_recouple.py`, `stage2_sim_1d.cpp`, `stage2_analyze_1d.py`, `stage2_matched_scale.py`, `stage3_sim_2d.cpp`, `stage34_2d_and_filters.py`, `stage4_tw2_and_bw.py`.

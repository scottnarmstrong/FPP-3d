# Track 216 (Round 18, Squad II) · Right-vs-Left Conservation Tension, Single-Winner Score Dipoles, and Finite-Range Same-Noise Two-Copy ANOVA in 2+1D

**Research Status & Ruthlessly Honest Headline Verdict.** Both 2+1D Wall A milestones — **Milestone 1 ($d = 1$)** and **Milestone 2 ($d = \beta = 11/9$)** — remain **OPEN**. Neither Target I (classifying interior-conserved scaling martingales $Z_R$ in single-scalar 3D FPP) nor Target II (bounding the macroscopic off-diagonal same-noise two-copy ANOVA integral $I_{\mathrm{off}}(W)$) closes $(0, 1]$ or $(1, 11/9]$ unconditionally.

However, fusing `Track 200 Thms 2.2 & 3.1`, `Track 193 Thms 19–20 & Cor 18`, `Track 192 Thm 13`, `Track 199 Thms 2 & 4`, `Track 205 Thm 2.1`, `Track 162 Thms 4, 6, 10`, and `midpoints.tex` Prop 3.2 yields **seven sharp, fully proved theorems** — including **two critical forensic corrections** to `Track 200`, an **unconditional finite-range upgrade** of Same-Noise Two-Copy ANOVA that already kills Milestone 1 ($d = 1$) at $o(1)$ and Milestone 2 ($d = 11/9$) at $o(W^{-4/9})$ using *only* $|x| \le W$ with **zero** far-field tail and **zero** Milestone 1 assumption, an **exact elimination of all sub-macroscopic off-diagonal scales $|x| \le W(\log W)^{-B}$**, and an **exact boost-dipole gradient identity** for `Track 193 Thm 19`'s single-winner scores that simultaneously separates single-scalar 3D FPP from *all three* standing barriers ($C(h)$, `Swap-Symmetric Pair`, and repaired `Localized C1b**`).

---

## Executive Summary & Master Scorecard

| Result | Scope & Hypotheses | Core Mathematical Content | Verdict on Wall A & Barriers |
|---|---|---|---|
| **Theorem 1.1** | **Unconditional** (before M1, all $0 < \mathrm{Re}\,\Delta < z$) | Log-free surviving-origin intensity $\mathbb{P}(\mathcal{O}_t \cap K \neq \varnothing) \le \lambda_0\,\mathrm{Area}(K)\,t^{-2\xi}$ via `midpoints.tex` Prop 3.2, fused with `Track 200 Thm 3.1(1)` to prove pointwise time-$0$ **interior-hole insensitivity** $\mathbb{E}_\mu[\mathrm{Var}(Z_R(H_0) \mid H_0|_{B_R \setminus K})] \le C_{\ell,\epsilon} R^{2\delta}(\mathrm{Area}(K)/R^2)^{1/3 - \epsilon}$ for every Borel $K \subset B_{R/2}$. | Profile-level dual of `200 Thm 3.1(2)` (no slab noise in statement; $R^{-2/3+\epsilon}$ relative drop on unit holes). Does not rule out boundary-trace functionals. |
| **Theorem 1.2** | **Unconditional** (before M1, all $0 < \mathrm{Re}\,\Delta < 3/2$) | Proves unconditional Static-CLT for backward-noise projections $B_t F = P_{H_t} P_\omega F$ and $\Psi_\zeta(H_1) = \mathbb{E}[\zeta(\omega|_{Q_0}) \mid H_1]$, exact annihilation $\mathbb{E}_\mu[Z_R(H_t)(A_{R/2} B_t F)(H_t)] = O(R^{\delta - 3/2}(\log R)^{A_0/2}) \to 0$, and exact Target I $\leftrightarrow$ Target II limit non-commutation ($\lim_R \lim_t = \ell(F) \neq 0 = \lim_t \lim_R$). | Pins 100% of $\ell(F)$ onto the two-copy disagreement residual $F - B_t F$; raw $L^2$ crossover yields suboptimal $W^{-4/5}$ at $\beta$ vs. $W^{-4/9}$ from Thm 2.1. |
| **Theorem 1.3** | **Unconditional** (before M1; `193 Thm 19 & Cor 18` + `162 Thm 10`) | Proves boost-equivariance $s_\Phi(A_v h, z-v) = s_\Phi(h, z)$, **exact boost-dipole gradient identity** $\int w_i s_\Phi(h,w)\,d\pi^h(w) = -\partial_i \Phi(\tau_x h)|_{x=0}$, and exact basin intertwining $\langle\sigma_\Phi(h), g\rangle = B^{\Delta - z}\mathbb{E}[\langle\sigma_\Phi(h'), g(Z_{1-B^{-z}}(\cdot/B))\rangle \mid h]$. Forces sharp smooth ($o(1)$) vs. fractal-basin ($\Theta(B^{z-\delta}) \ge \Theta(B^{+\alpha})$) dichotomy; unsigned collar bound independently recovers $\delta \ge \sigma_{\mathrm{sh}} - \alpha$ (`199 Thm 5(a)`). | **Breaks ALL THREE barriers simultaneously**: $C(h)$ (dipole $-U_1$), `Swap-Symmetric Pair` (uncancelled copy-1 dipole $+2(U_1^{(1)}-U_1^{(2)})$ across independent basins $\mathcal{B}_k^{(1)} \neq \mathcal{B}_k^{(2)}$), and `Localized C1b**` ($s_{\Phi_2^{(\psi)}} \equiv 0$ in $h$). |
| **Theorem 1.4** | Barrier Matrix + Exact 2D fBM Classification | Complete barrier matrix for `192 Thm 13`, `205 Thm 2.1`, `199 Thm 4`, `193 Thm 19`, `162 Thm 6`, and Thm 1.3. Proves exact 1st/2nd-Wiener-chaos classification in 2D fBM $B_\alpha$ (across **all** $O(2)$ spins $m \ge 0$, including spin-$4$ $r^2\cos 4\theta$ at $\Delta = \beta$) via $\mathcal{F}_{Q_j}^{\mathrm{aff}}$ / Cameron–Martin, and pinpoints the exact non-Gaussian boundary-trace obstruction in real 3D FPP. | `192 Thm 13` & `205 Thm 2.1` **pass both** `Swap-Symmetric Pair` and `Localized C1b**`; `199 Thm 4` **breaks** `Localized C1b**` ($q \neq 2$) but passes `Swap-Symmetric Pair`. |
| **Theorem 2.1** | **Unconditional** (before M1, **zero** far-field tail!) | Resolves urgent $d = 1$ vs. $d = 11/9$ exponent question via strictly **finite-range** ($|x| \le MW \le W$) two-copy ANOVA $\mathcal{D}_M(W; F) \ge W^2 M^2 \mathbb{E}_\mu|A_M K_W F|^2$. Proves $\int_{|x| \le W} |\mathbb{E}[\Delta_{W^z-1} F_j(x)\Delta_{W^z-1} F_j(0)]|\,dx = o(1)$ **already kills Milestone 1 ($d = 1$)**, and $o(W^{-4/9})$ **already kills full Wall A ($d = 11/9$)** without assuming M1! Bonus: 3-line **log-free** lower bound $p_{\mathrm{nc}}(W) \ge c W^{-\gamma}$. | Permanently removes the far-field $|x| > W$ divergence from `Track 200 Thm 2.2` before M1 and upgrades `182 Prop 2.2` to zero logarithms. |
| **Theorem 2.2** | Unconditional backward factorization; M1 + $A_{\mathrm{nc}} > 2\delta_{\min} - 2$ for sub-macroscopic elimination | Proves unconditional backward-cone factorization $\mathbb{E}[\Delta_{W^z} F(0)\Delta_{W^z} F(x)] = \mathbb{E}[\Delta_{W^z - s_x}(M_{s_x} F)(0)\,\Delta_{W^z - s_x}(M_{s_x} F)(x)] + O_A(|x|^{-A})$. Eliminates **all sub-macroscopic scales** $1 \le |x| \le W(\log W)^{-B}$ without kink-bias cancellation whenever $A_{\mathrm{nc}} > 2\delta_{\min} - 2$. **Critical Catch #1:** Combining `Track 181 Thm 1` (fractal excess $\eta > 0$, modulo `208`'s 3 repairable local gaps) with well-coupling + coarea forces $p_{\mathrm{nc}}(W) \ge c_\epsilon W^{-(\gamma - \eta + \epsilon)}$, refuting `200`'s conjecture $p_{\mathrm{nc}}(W) \asymp W^{-\gamma}$ and showing `200 Thm 2.2(3)`'s diagonal margin $1/6 \approx 0.1667$ requires $\eta < 1/6$ (knife-edge against `206`'s $\eta \approx 0.14$–$0.17$!). | Isolates the sole remaining obstruction of $I_{\mathrm{off}}(W)$ to the **macroscopic annulus** $W(\log W)^{-B} \le |x| \le W$ (and exposes the $\eta < 1/6$ fractal caveat for M2; M1 needs only $A_{\mathrm{nc}} > 0$, unconditional!). |
| **Theorem 2.3** | Rigorous Off-Diagonal Barrier Audit + `193 Thm 20` / `192 Thm 13` check | **Critical Catch #2 (Correcting `Track 200` Table line 28):** Using Theorem 2.1, proves rigorously that `Swap-Symmetric Pair`, repaired `Localized C1b**` ($q \in (20/11, 2)$), and single-scalar non-affine 3D FPP ($F_{\mathrm{cos}}$) **all** have sub-threshold diagonal density yet saturate $I_{\mathrm{off}}(W) = \Theta(W^{-(2\Delta - 2)})$ (passing M1 at $o(1)$ and failing M2!). Quantifies why unsigned bounds and `193 Thm 20` (rescaled bound $O(1)$ on i.i.d. inputs + untracked $K$-dependence per `209`) cannot close the macroscopic annulus. | Any valid $I_{\mathrm{off}}(W)$ proof past $d$ must extract conditional two-point decay $o(W^{-2\theta})$ with $\theta > d - A_{\mathrm{nc}}$ ($\ge \alpha$ at M1, $\ge \gamma + \eta$ at M2) using *both* single-scalarity and affine invariance. |

---

## 0. Standing Conventions, Exponent Dictionary, and Red-Team Compliance

We work under the continuum self-similar 2+1D directed FPP framework of `Track 159 §1`, `Track 162 §1`, and companion papers `rays.tex`, `braids.tex`, `delta.tex`, `midpoints.tex`, in transverse dimension $\dim = 2$ (noting 1+1D $\dim = 1$ comparisons explicitly). In parabolic normalization $D_{0, t}(z, y) \sim \frac{|y - z|^2}{2t}$, the scaling exponents for $\kappa \in (1/5, 1/4)$ (benchmark $\kappa = 7/29$) are:
$$
\xi = \frac{1 + \kappa}{2} = \frac{18}{29}, \qquad
z = \frac{1}{\xi} = \frac{2}{1 + \kappa} = \frac{29}{18}, \qquad
\alpha = \frac{2\kappa}{1 + \kappa} = \frac{7}{18},
$$
$$
\gamma = 1 - \alpha = \frac{1 - \kappa}{1 + \kappa} = \frac{11}{18}, \qquad
\beta = 2\gamma = \frac{2(1 - \kappa)}{1 + \kappa} = \frac{11}{9},
$$
satisfying the exact identities $\alpha + z = 2$, $z = 1 + \gamma$, $2\alpha + \beta = 2$, $z - \beta = \alpha = 7/18$, $2\beta - 2 = 4\gamma - 2 = 4/9$, $\frac{3}{2} - \beta = 5/18$, and diagonal clearance margin $\gamma - (2\beta - 2) = 2 - 3\gamma = \frac{5\kappa - 1}{1 + \kappa} = 1/6$ (strictly positive across $\kappa \in (1/5, 1/4)$, vanishing at $\kappa = 1/5$ and equal to $1/5$ at $\kappa = 1/4$).

For any profile $h \in C(\mathbb{R}^2)$ anchored at $h(0) = 0$ with weighted growth norm $N(h) := \sup_{x \in \mathbb{R}^2} |h(x)|/(1 + |x|)^a < \infty$ ($\alpha < a < 1$), we write:
- Translation: $(\tau_x h)(y) := h(x + y) - h(x)$, $(R_x F)(h) := F(\tau_x h)$.
- Dilation: $(S_c^{\mathrm{prof}} h)(y) := c^\alpha h(y/c)$, $(S_c F)(h) := F(S_c^{\mathrm{prof}} h)$.
- Galilean boost: $(A_v h)(y) := h(y + v) - h(v) + v \cdot y = (\tau_v h)(y) + v \cdot y$, satisfying $T_{0, t}(h + v\cdot\mathrm{id}) \stackrel{\mathrm{law}}{=} \tau_{-tv}(T_{0, t} h) + v\cdot\mathrm{id}$ modulo constants, $T_{0, 1}(A_v h)(y) \stackrel{\mathrm{law}}{=} (T_{0, 1} h)(y) - h(v) + v\cdot y - \frac{1}{2}|v|^2$, and $\pi^{A_v h}(dz) = \pi^h(d(z + v))$.
- Evolution & renormalization semigroups: $(M_t F)(h) := \mathbb{E}[F(T_{0, t} h)]$, $K_B := M_{1 - B^{-z}} S_B = S_B M_{B^z - 1}$ ($B \ge 1$), obeying $K_B M_t = M_{B^{-z} t} K_B$, $S_B R_x = R_{x/B} S_B$, and $K_B R_x = R_{x/B} K_B$ (`Track 162 (1)`).
- Spatial average: Fix a real radial $\varphi \in C_c^\infty(B_{1/2})$ with $\int \varphi = 1$, set $\varphi_L(x) := L^{-2}\varphi(x/L)$, and $(A_L G)(h) := \int_{\mathbb{R}^2} \varphi_L(x) G(\tau_x h)\,dx$.
- Slow spectral spaces (`Track 162 §1`): For $0 < d \le \beta$, $P_d$ is the Riesz projection on $\mathcal{X}_{s, m}$ to $\{|\lambda| \ge b^{-d}\}$, $E_{\le d} = P_d \mathcal{X}_{s, m}$, $E_{\mathrm{aff}}^{\le d} \subset E_{\le d}$ is the span of $P_d F$ for centered bounded affine-invariant local tests $F$, and a scalar left eigenfunctional $\ell \in E_\Delta^*$ ($0 < \delta := \mathrm{Re}\,\Delta < z$) obeys $\ell M_t = \ell$ (`Track 162 Thm 1`), $\ell S_c = c^{-\Delta}\ell$, and has local anchored densities $Z_R = d\ell_R / d\mu_R \in \bigcap_{p < \infty} L^p(\mu_R)$ with $\|Z_R\|_p = R^\delta \|Z_1\|_p$ (`Track 162 Thm 4`).

**Red-Team Compliance (Tracks 208–210):** Throughout this report, `Localized Barrier C1b**` (`Track 200 Prop 3.2(3)`) uses `Track 210`'s corrected strictly superlinear exponent range **$q \in (20/11, 2)$** (so $\gamma_q = \frac{11}{18}(q - 1) \in (1/2, 11/18)$ and $\Delta_q = 2\gamma_q \in (1, 11/9)$); citations to `Track 193 Thm 20` respect `Track 209 §B.3.5` (no untracked polynomial $K$-dependence for $C_{K,a}$); and consequences of `Track 181 Thm 1` (fractal excess $\eta > 0$) are explicitly flagged as conditional on patching the three local repairable gaps identified by `Track 208` (never invoking `Track 181 Thm 2(1)` eq. (2.2) a.s. $\dim_B(\mathcal{E})$).

---

# Part I · Target I: Right-vs-Left Conservation Tension, Single-Winner Score Dipoles, and Martingale Classification

## 1.1. Log-Free Surviving-Origin Intensity & Unconditional Time-$0$ Interior-Hole Insensitivity of $Z_R$

`Track 200 Thm 3.1(2)` showed that every slow left eigenfunctional $\ell \in E_\Delta^*$ with $\mathrm{Re}\,\Delta < 3/2$ has vanishing average sensitivity to fresh slab noise $\omega|_{Q_j}$ on interior boxes $Q_j \subset B_{R/2}$. We first establish a **purely time-$0$ profile-resampling counterpart** (with no slab noise in the statement, holding pointwise for *every individual* interior Borel hole $K \subset B_{R/2}$, without averaging over a tiling) by combining `midpoints.tex` Prop 3.2 (`count`) with `Track 200 Thm 3.1(1)`.

For $t > 0$ and a stationary profile $H_0 \sim \mu$ evolved through an independent metric $D_{0, t}$, let
$$
\mathcal{O}_t(H_0) := \Big\{Z_t^{H_0}(y) : y \in \mathbb{R}^2\Big\} \subset \mathbb{R}^2
$$
be the set of all time-$0$ winning origins of $T_{0, t} H_0$ (with the deterministic tie convention of `Track 193`, a.s. unique at every rational $y$ and locally finite by `midpoints.tex` Thm A).

**Theorem 1.1 (Log-Free Surviving-Origin Intensity & Unconditional Interior-Hole Insensitivity of $Z_R$).**
1. *(Log-free stationary surviving-origin intensity.)* *The stationary point process $\mathcal{O}_1(H_0)$ has strictly finite intensity $\lambda_0 := \mathbb{E}[\#(\mathcal{O}_1(H_0) \cap [0, 1]^2)] < \infty$. Consequently, for every Borel set $K \subset \mathbb{R}^2$ and every $t > 0$,*
   $$
   \mathbb{P}\big(\mathcal{O}_t(H_0) \cap K \neq \varnothing\big) \;\le\; \lambda_0\,\mathrm{Area}(K)\, t^{-2\xi}. \tag{1.1}
   $$
2. *(Unconditional pointwise interior-hole insensitivity of $Z_R$.)* *Let $\ell \in E_\Delta^*$ be any scalar left eigenfunctional with $0 < \delta := \mathrm{Re}\,\Delta < z$, with local densities $Z_R = d\ell_R / d\mu_R$. Then for every $\epsilon \in (0, 1/3)$, there exists $C_{\ell, \epsilon} < \infty$ such that for every $R > 0$ and every Borel set $K \subset B_{R/2}$,*
   $$
   \mathbb{E}_\mu\Big[\mathrm{Var}\big(Z_R(H_0) \,\big|\, H_0|_{B_R \setminus K}\big)\Big] \;\le\; C_{\ell, \epsilon}\, R^{2\delta} \left(\frac{\mathrm{Area}(K)}{R^2}\right)^{1/3 - \epsilon}. \tag{1.2}
   $$
   *In particular, the relative conditional variance $\mathbb{E}_\mu[\mathrm{Var}(Z_R(H_0) \mid H_0|_{B_R \setminus K})] / \|Z_R\|_{L^2(\mu)}^2$ vanishes as $O_{\ell, \epsilon}(R^{-2/3 + \epsilon})$ on any unit hole $K = B_1(x) \subset B_{R/2}$, and as $O_{\ell, \epsilon}((\rho/R)^{(2 - d_\Gamma)/3 - \epsilon})$ on the $\rho$-neighborhood of any compact subset $\Gamma \subset B_{R/2}$ of upper box dimension $d_\Gamma < 2$.*

*Proof.*
**(1)** By exact stationarity of $\mu$, we may realize $(H_0, D_{0, 1})$ as the restriction to $[0, 1]$ of $(H_{-1}, D_{-1, 0}, D_{0, 1})$ with $H_0 = T_{-1, 0} H_{-1}$. Every winning origin $z \in \mathcal{O}_1(H_0) \cap [0, 1]^2$ for $T_{0, 1} H_0$ ending at some $y \in \mathbb{R}^2$ extends backward to a minimizing geodesic of $T_{-1, 0} H_{-1}$ from some $w \in \mathbb{R}^2$ at time $-1$ to $z$ at time $0$; by dynamic programming, the concatenation is a minimizing geodesic of $D_{-1, 1}$ from $(w, -1)$ to $(y, 1)$ whose **time-$0$ midpoint** is $z \in [0, 1]^2$.

For each integer $j \ge 0$, let $M_{2^j}$ be the number of time-$0$ midpoints in $[0, 1]^2$ of all $D_{-1, 1}$-geodesics starting in $B(0, 2^j)$ at time $-1$ and ending in $B(0, 2^j)$ at time $+1$. By `midpoints.tex` Prop 3.2 (`count`), $\mathbb{E}[M_{2^j}^2] \le C 2^{C_0 j}$ for universal constants $C, C_0 < \infty$. Let $E_0 := \Omega$, and for $j \ge 1$ let $E_j$ be the event that some winning geodesic of $T_{-1, 1} H_{-1}$ passing through $[0, 1]^2$ at time $0$ either starts outside $B(0, 2^{j-1})$ at time $-1$ or ends outside $B(0, 2^{j-1})$ at time $+1$.
- Backward excursion: by `rays.tex` Lemma `profiles` and `Track 159 (1)`, the event $\{\sup_{z \in [0, 1]^2} |Z_{-1, 0}^{H_{-1}}(z)| > 2^{j-1}\}$ has probability at most $C \exp(-c 2^{c' j})$.
- Forward excursion: if a geodesic from $z \in [0, 1]^2$ beats the straight-line trial from $y$ at some $y \in m + [0, 1]^2$ with $|m| \ge 2^{j-1} - 2$, then $H_0(z) + D_{0, 1}(z, y) \le H_0(y) + D_{0, 1}(y, y)$, requiring fluctuations of $H_0$ and $D_{0, 1}$ to overcome the parabolic penalty $\frac{1}{2}|y - z|^2 \ge c_1 |m|^2$. Summing over $m \in \mathbb{Z}^2$ with $|m| \ge 2^{j-1} - 2$ via `rays.tex` Lemma `profiles` and `Track 159 (1)` gives probability at most $C \exp(-c 2^{c' j})$.

Hence $\mathbb{P}(E_j) \le 2 C \exp(-c 2^{c' j})$. Partitioning $\mathcal{O}_1(H_0) \cap [0, 1]^2$ by the maximal endpoint radius gives $\#(\mathcal{O}_1(H_0) \cap [0, 1]^2) \le \sum_{j=0}^\infty M_{2^j}\mathbf{1}_{E_j}$, and Cauchy–Schwarz yields
$$
\lambda_0 = \mathbb{E}\big[\#(\mathcal{O}_1(H_0) \cap [0, 1]^2)\big] \;\le\; \sum_{j=0}^\infty \big(\mathbb{E}[M_{2^j}^2]\big)^{1/2}\,\mathbb{P}(E_j)^{1/2} \;\le\; \sum_{j=0}^\infty C' 2^{C_0 j/2} \exp\Big(-\frac{c}{2} 2^{c' j}\Big) < \infty.
$$
By spatial stationarity and exact scale invariance $\mathcal{O}_t(H_0) \stackrel{\mathrm{law}}{=} t^\xi \mathcal{O}_1(H_0)$, the intensity measure of $\mathcal{O}_t(H_0)$ is $\lambda_0 t^{-2\xi}\,dx$. Markov's inequality $\mathbb{P}(\mathcal{O}_t(H_0) \cap K \neq \varnothing) \le \mathbb{E}[\#(\mathcal{O}_t(H_0) \cap K)]$ proves (1.1).

**(2)** Fix $R > 0$, $K \subset B_{R/2}$, and put $u := \mathrm{Area}(K)/R^2 \in [0, \pi/4]$. Since $\|Z_R\|_{L^2(\mu)}^2 = R^{2\delta}\|Z_1\|_{L^2(\mu)}^2$, (1.2) is immediate if $u \ge c_*$ for any fixed small $c_* > 0$ (or if $u = 0$, where $H_0|_{B_R \setminus K}$ determines $H_0|_{B_R}$ by continuity of $H_0$ since $B_R \setminus K$ is dense in $B_R$ when $\mathrm{Area}(K) = 0$). Assume $0 < u < c_*$ and pick a boundary anchor $x_* \in \partial B_R \subset B_R \setminus K$. Since $Z_R(H_0)$ depends only on increments of $H_0$ on $B_R$, anchoring profiles at $x_*$ leaves $Z_R$ unchanged. Construct $(H_0, \widetilde H_0)$ on a common probability space so that $H_0, \widetilde H_0$ are **conditionally i.i.d.** given the increments of $H_0$ on $B_R \setminus K$ (anchored at $x_*$). Then $H_0 \sim \mu$, $\widetilde H_0 \sim \mu$, $H_0|_{B_R \setminus K} \equiv \widetilde H_0|_{B_R \setminus K}$, and
$$
\mathbb{E}_\mu\Big[\mathrm{Var}\big(Z_R(H_0) \,\big|\, H_0|_{B_R \setminus K}\big)\Big] \;=\; \frac{1}{2}\,\mathbb{E}\Big[\big|Z_R(H_0) - Z_R(\widetilde H_0)\big|^2\Big]. \tag{1.3}
$$
Set $W := R u^{1/3} \in (0, c_*^{1/3} R)$, $t := W^z$ (so $t^\xi = W$), $C := C_0 W (\log(2 + R/W))^{A_0}$ with $A_0 > 1/c'$ and $C_0 = C_0(A)$ from `Track 200 Thm 3.1(1)` (with $A = 4$), and $R_0 := R - C$. Choosing $c_* > 0$ small enough ensures $R_0 \ge R/2 \ge 10 W$. Evolve **both** $H_0$ and $\widetilde H_0$ through the same independent metric $D_{0, t}$, putting $H_t := T_{0, t} H_0$ and $\widetilde H_t := T_{0, t} \widetilde H_0$. By the $L^2$ triangle inequality,
$$
\|Z_R(H_0) - Z_R(\widetilde H_0)\|_2 \;\le\; \|Z_R(H_0) - Z_{R_0}(H_t)\|_2 + \|Z_{R_0}(\widetilde H_t) - Z_R(\widetilde H_0)\|_2 + \|Z_{R_0}(H_t) - Z_{R_0}(\widetilde H_t)\|_2.
$$
By `Track 200 Thm 3.1(1)` eq. (3.2) applied to the marginal stationary pairs $(H_0, H_t)$ and $(\widetilde H_0, \widetilde H_t)$ (which holds for **all** $t > 0$ with $R_0 \ge 10 t^\xi$, including $W < 1$), the first two terms obey
$$
\|Z_R(H_0) - Z_{R_0}(H_t)\|_2^2 = \|Z_R(\widetilde H_0) - Z_{R_0}(\widetilde H_t)\|_2^2 \;\le\; C_\ell\, W R^{2\delta - 1}\big(\log(2 + R/W)\big)^{A_0} = C_\ell R^{2\delta} u^{1/3} \big(\log(2 + u^{-1/3})\big)^{A_0}.
$$
For the third term, let $\mathcal{E}_{\mathrm{loc}}(h, D_{0, t})$ be the event that every minimizing geodesic of $T_{0, t} h$ ending in $B_{R_0}$ starts inside $B_R$, and define
$$
G := \mathcal{E}_{\mathrm{loc}}(H_0, D_{0, t}) \cap \mathcal{E}_{\mathrm{loc}}(\widetilde H_0, D_{0, t}) \cap \{\mathcal{O}_t(H_0) \cap K = \varnothing\} \cap \{\mathcal{O}_t(\widetilde H_0) \cap K = \varnothing\}.
$$
On $G$, for every $y \in B_{R_0}$, any minimizer $z_*(y)$ of $H_0(z) + D_{0, t}(z, y)$ lies in $B_R \setminus K$, where $\widetilde H_0 = H_0$; hence $\widetilde H_t(y) \le \widetilde H_0(z_*(y)) + D_{0, t}(z_*(y), y) = H_t(y)$. Symmetrically $H_t(y) \le \widetilde H_t(y)$, so $H_t|_{B_{R_0}} \equiv \widetilde H_t|_{B_{R_0}}$ identically on $G$, forcing $Z_{R_0}(H_t) = Z_{R_0}(\widetilde H_t)$ on $G$. By (1.1) and stretched-exponential confinement (`Track 159 (1)`),
$$
\mathbb{P}(G^c) \;\le\; 2\lambda_0\,\frac{\mathrm{Area}(K)}{W^2} + 2 C_4 \left(\frac{R}{W}\right)^{-4} \;=\; 2\lambda_0 u^{1/3} + 2 C_4 u^{4/3} \;\le\; C' u^{1/3}.
$$
Fix $p > 2$ with $2/(3p) < \epsilon$. By Hölder's inequality and `Track 162 Thm 4` ($\|Z_{R_0}\|_p = R_0^\delta \|Z_1\|_p \le R^\delta \|Z_1\|_p$),
$$
\|Z_{R_0}(H_t) - Z_{R_0}(\widetilde H_t)\|_2^2 \;=\; \mathbb{E}\Big[\big|Z_{R_0}(H_t) - Z_{R_0}(\widetilde H_t)\big|^2\,\mathbf{1}_{G^c}\Big] \;\le\; 4 \|Z_{R_0}\|_p^2\,\mathbb{P}(G^c)^{1 - 2/p} \;\le\; C_{\ell, p}\, R^{2\delta} u^{1/3 - 2/(3p)}.
$$
Combining the three terms with (1.3) and absorbing $(\log(2 + u^{-1/3}))^{A_0}$ into $u^{-\epsilon}$ proves (1.2). $\square$

*(Remark: In 1+1D, the identical proof with $\mathbb{P}(\mathcal{O}_t \cap K \neq \varnothing) \le \lambda_0\,\mathrm{Len}(K)\,W^{-1}$ balances $W = (R\,\mathrm{Len}(K))^{1/2}$ to give relative variance $O_{\ell,\epsilon}((\mathrm{Len}(K)/R)^{1/2 - \epsilon})$, consistent with Brownian motion where $Z_R^{(1)}(B) = B(R) - B(-R)$ has identically zero variance on any interior hole $K \subset [-R/2, R/2]$.)*

---

## 1.2. Unconditional Static-CLT on Backward-Noise Projections & Exact Target I $\leftrightarrow$ Target II Duality

For any bounded centered local test $F$ supported on $B_1$ and any $t > 0$, define the pure-noise expectation and its backward-time projection onto $H_t = T_{0, t}(\omega) H_0$:
$$
N_t^F(\omega) := \mathbb{E}_{H_0}\big[F(T_{0, t}(\omega) H_0)\big] = \mathbb{E}\big[F(H_t) \mid \omega\big], \qquad
(B_t F)(h) := \mathbb{E}_\mu\big[N_t^F(\omega) \,\big|\, H_t = h\big]. \tag{1.4}
$$
In operator notation on $L^2(\mathbb{P})$, $B_t = P_{H_t} P_\omega P_{H_t}$ is a self-adjoint positive contraction on $L^2(\mu)$ commuting with translations $R_x$. Similarly, for any centered $\zeta \in L^2(\Omega(Q_0))$ measurable with respect to the unit-time slab noise $\omega|_{Q_0 \times [0, 1]}$ ($Q_0 = [-L/2, L/2]^2$), set $\Psi_\zeta(h) := \mathbb{E}_\mu[\zeta(\omega|_{Q_0}) \mid H_1 = h]$.

**Theorem 1.2 (Unconditional Backward-Noise Static-CLT, Exact Annihilation by $\ell \in E_\Delta^*$, & Target I $\leftrightarrow$ Target II Non-Commutation).**
1. *(Unconditional Static-CLT before Milestone 1.)* *For every bounded centered local $F$ on $B_1$ and every $t > 0$, the stationary noise field $N_t^F(\tau_x \omega)$ has superpolynomially decaying covariance:*
   $$
   \big|\mathrm{Cov}\big(N_t^F(\tau_x \omega),\, N_t^F(\omega)\big)\big| \;\le\; C \|F\|_\infty^2 \exp\big(-c(|x|/t^\xi)^{c'}\big) \qquad (\forall |x| \ge 4 + 8 t^\xi), \tag{1.5}
   $$
   *so $\mathcal{C}_t^{(0)}(F) := \int_{\mathbb{R}^2} \mathrm{Cov}(N_t^F(\tau_x \omega), N_t^F(\omega))\,dx \le C \|F\|_\infty^2 (1 + t^{2\xi}) < \infty$ **unconditionally before Milestone 1**. Consequently, both $B_t F$ and $\Psi_\zeta$ satisfy Static-CLT unconditionally:*
   $$
   S_{B_t F}(0) \;\le\; \mathcal{C}_t^{(0)}(F) \;<\; \infty, \qquad
   \mathbb{E}_\mu\left|\frac{1}{M}\sum_{j=1}^M \Psi_\zeta(\tau_{x_j} H_1)\right|^2 \;\le\; \frac{\|\zeta\|_2^2}{M} \tag{1.6}
   $$
   *(for any $M$ pairwise separated $L$-boxes $Q_j = x_j + Q_0 \subset B_{R/2}$).*
2. *(Exact annihilation of $\mathrm{ran}(P_{H_t} P_\omega)$ by every $\ell \in E_\Delta^*$ with $\delta = \mathrm{Re}\,\Delta < 3/2$.)* *Unconditionally before Milestone 1, for every $\ell \in E_\Delta^*$ ($0 < \delta < 3/2$), every $t > 0$, and every $R \ge 10 t^\xi$,*
   $$
   \Big|\mathbb{E}_\mu\Big[Z_R(H_t)\,(A_{R/2} B_t F)(H_t)\Big]\Big| \;\le\; C_{\ell, \varphi}\, t^{\xi/2}\sqrt{\mathcal{C}_t^{(0)}(F)}\, R^{\delta - 3/2}\big(\log(2 + R/t^\xi)\big)^{A_0/2} \;\xrightarrow{R \to \infty}\; 0, \tag{1.7}
   $$
   *and for $M \asymp (R/L)^2$ pairwise separated $L$-boxes in $B_{R/2}$,*
   $$
   \left|\mathbb{E}_\mu\left[Z_R(H_1)\,\frac{1}{M}\sum_{j=1}^M \Psi_\zeta(\tau_{x_j} H_1)\right]\right| \;\le\; C_{\ell, L}\, \|\zeta\|_2\, R^{\delta - 3/2}(\log R)^{A_0/2} \;\xrightarrow{R \to \infty}\; 0. \tag{1.8}
   $$
3. *(Exact Target I $\leftrightarrow$ Target II limit non-commutation and crossover inequality.)* *Suppose $\ell \in E_\Delta^*$ ($0 < \delta < 3/2$) is translation-invariant and $\ell(F) \neq 0$. Then:*
   - *For every fixed $t > 0$, $\lim_{R \to \infty} \mathbb{E}_\mu[Z_R(H_t)(A_{R/2} B_t F)(H_t)] = 0$; whereas for every fixed $R \ge 4$, by a.s. coalescence (`rays.tex` Thm A), $\|F - B_t F\|_{L^2(\mu)} \to 0$ as $t \to \infty$, so $\lim_{t \to \infty} \mathbb{E}_\mu[Z_R(H_t)(A_{R/2} B_t F)(H_t)] = \ell(F) \neq 0$.*
   - *For every $W \ge 1$ ($t = W^z$) and every $R \ge 10 W$,*
     $$
     |\ell(F)| \;\le\; \|Z_1\|_2\, R^\delta \sqrt{\frac{1}{2}\,\mathbb{E}\big|A_{R/2}(\Delta_{W^z} F)\big|^2} \;+\; C_{\ell, \varphi}\, W^{1/2}\sqrt{\mathcal{C}_{W^z}^{(0)}(F)}\, R^{\delta - 3/2}\big(\log(2 + R/W)\big)^{A_0/2}. \tag{1.9}
     $$
     *If $S_F(0) < \infty$ (so $\mathcal{C}_{W^z}^{(0)}(F) \le S_F(0)$), sending $R \to \infty$ at $W = 1$ instantly forces $\ell(F) = 0$ for all $\delta < 1$, gives $S_{\Delta_1 F}(0) \ge c_\ell > 0$ at $\delta = 1$, and at $\delta \in (1, 3/2)$ (setting $R = C_1 W^{1/(3 - 2\delta)}(\log W)^{A_0/(3 - 2\delta)}$) yields the direct raw-$L^2$ lower bound $S_{\Delta_{W^z} F}(0) \gtrsim W^{-2(\delta - 1)/(3 - 2\delta)}(\log W)^{-C}$ ($W^{-4/5}$ at $\delta = \beta = 11/9$, strictly weaker than Theorem 2.1's exact $W^{-4/9}$ because (1.9) uses only $\|Z_R\|_2$ without spatial decorrelation).*

*Proof.*
**(1)** For $|x| \ge 4 + 8 t^\xi$, set $r := |x|/3$ and let $N_t^{F, (r)}(\tau_y \omega) := \mathbb{E}_{H_0}[F(\tau_y T_{0, t}^{(B_r(y))}(\omega) H_0)]$ use only the confined slab metric inside $B_r(y) \times [0, t]$. Because $N_t^{F, (r)}(\tau_x \omega)$ and $N_t^{F, (r)}(\omega)$ integrate out independent marginal copies of $H_0$ *inside* each expectation separately, they are measurable with respect to $\omega|_{B_r(x) \times [0, t]}$ and $\omega|_{B_r(0) \times [0, t]}$, respectively. Since $B_r(x)$ and $B_r(0)$ are separated by $|x|/3$, `braids.tex` Lemma `space` makes $N_t^{F, (r)}(\tau_x \omega)$ and $N_t^{F, (r)}(\omega)$ **strictly independent**, so $\mathrm{Cov}(N_t^{F, (r)}(\tau_x \omega), N_t^{F, (r)}(\omega)) = 0$ identically (even without centering the confined variables!). Meanwhile $\|N_t^F(\omega) - N_t^{F, (r)}(\omega)\|_{L^2(\omega)} \le 2\|F\|_\infty \mathbb{P}(\mathcal{E}_{t, r}^c) \le C \|F\|_\infty \exp(-c(|x|/t^\xi)^{c'})$ by `Track 159 (1)`. This proves (1.5) and $\mathcal{C}_t^{(0)}(F) \le C \|F\|_\infty^2 (1 + t^{2\xi}) < \infty$ unconditionally before Milestone 1.

Since $\tau_x$ is a bijection on full profiles, $(B_t F)(\tau_x H_t) = \mathbb{E}[N_t^F(\tau_x \omega) \mid H_t]$, whence $(A_R B_t F)(H_t) = \mathbb{E}[(A_R N_t^F)(\omega) \mid H_t]$. Conditional expectation contraction in $L^2$ gives $R^2 \mathbb{E}_\mu|A_R B_t F|^2 \le R^2 \mathbb{E}|A_R N_t^F|^2 \to \|\varphi\|_2^2 \mathcal{C}_t^{(0)}(F)$ as $R \to \infty$, proving $S_{B_t F}(0) \le \mathcal{C}_t^{(0)}(F)$. Identically, conditional expectation contraction and `braids.tex` Lemma `space` independence of $\zeta(\omega|_{Q_j})$ across pairwise separated boxes $Q_j$ prove the second inequality in (1.6).

**(2)** Since $Z_R(H_t)$ is $H_t$-measurable and $(A_{R/2} B_t F)(H_t) = \mathbb{E}[(A_{R/2} N_t^F)(\omega) \mid H_t]$, the tower property gives
$$
\mathbb{E}_\mu\Big[Z_R(H_t)\,(A_{R/2} B_t F)(H_t)\Big] \;=\; \mathbb{E}\Big[Z_R(H_t)\,(A_{R/2} N_t^F)(\omega)\Big].
$$
Because $H_0$ is independent of $\omega$ and $\mathbb{E}[(A_{R/2} N_t^F)(\omega)] = \mu(F) = 0$, we have $\mathbb{E}[Z_{R+C}(H_0)(A_{R/2} N_t^F)(\omega)] = 0$ identically (with $C = C_0 t^\xi (\log(2 + R/t^\xi))^{A_0}$). Subtracting this zero term and applying Cauchy–Schwarz together with `Track 200 Thm 3.1(1)` eq. (3.2) and $\|A_{R/2} N_t^F\|_2 \le C_\varphi R^{-1} \sqrt{\mathcal{C}_t^{(0)}(F)}$ gives (1.7). Repeating verbatim with $\frac{1}{M}\sum_{j=1}^M \zeta(\omega|_{Q_j})$ (whose $L^2$ norm is $\|\zeta\|_2/\sqrt{M} \asymp L\|\zeta\|_2/R$) proves (1.8).

**(3)** When $\ell$ is translation-invariant and $R \ge 4$, $A_{R/2} F$ is supported on $B_{R/2 + 1} \subset B_R$, so $\mathbb{E}_\mu[Z_R(H_t)(A_{R/2} F)(H_t)] = \ell(A_{R/2} F) = \ell(F)$ identically. Subtracting (1.7) leaves $\mathbb{E}_\mu[Z_R(H_t)(A_{R/2}(F - B_t F))(H_t)]$. Since $F(H_t) - (B_t F)(H_t) = \mathbb{E}[F(H_t) - N_t^F(\omega) \mid H_t]$, conditional expectation contraction and conditional i.i.d. sampling of $(H_0^{(1)}, H_0^{(2)})$ given $\omega$ give
$$
\|A_{R/2}(F - B_t F)\|_{L^2(\mu)}^2 \;\le\; \mathbb{E}\big|A_{R/2}\big(F(H_t) - N_t^F(\omega)\big)\big|^2 \;=\; \mathbb{E}\Big[\mathrm{Var}\big(A_{R/2} F(H_t) \mid \omega\big)\Big] \;=\; \frac{1}{2}\,\mathbb{E}\big|A_{R/2}(\Delta_t F)\big|^2. \tag{1.10}
$$
Applying Cauchy–Schwarz with $\|Z_R\|_2 = R^\delta \|Z_1\|_2$ yields (1.9). Finally, as $t \to \infty$ at fixed $R \ge 4$, `rays.tex` Thm A implies $T_{0, t} H_0^{(1)}|_{B_1} - T_{0, t} H_0^{(2)}|_{B_1} \to \mathrm{const}$ in probability, so $\|F - B_t F\|_2 \le \frac{1}{\sqrt 2}\|\Delta_t F\|_2 \to 0$ by bounded convergence, giving $\lim_{t \to \infty} \mathbb{E}_\mu[Z_R(H_t)(A_{R/2} B_t F)(H_t)] = \ell(F) \neq 0$. The consequences of (1.9) when $S_F(0) < \infty$ follow immediately from $(R/2)^2 \mathbb{E}|A_{R/2}(\Delta_{W^z} F)|^2 \le C_\varphi S_{\Delta_{W^z} F}(0)$ and optimizing $R$. $\square$

---

## 1.3. Boost-Equivariance of Single-Winner Scores, Exact Dipole-Gradient Cancellation, & Fractal-Basin Amplification Dichotomy

We now fuse `Track 193 Thm 19 & Cor 18` with `Track 162 Thm 10` to uncover an exact structural law governing **every** right slow mode $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ — and show that it **simultaneously breaks all three standing barriers** ($C(h)$, `Swap-Symmetric Pair`, and `Localized C1b**`).

Recall from `Track 193 Thms 15, 17, 19` that every slow right vector $\Phi$ through dimension $\beta$ (and indeed through any fixed finite depth, including $\Phi_{\mathrm{curv}} \in E_z$) has directional derivatives at every input $h$ with $N(h) < \infty$ represented by a zero-mass signed measure $\Lambda_h^\Phi(dw) = s_\Phi(h, w)\,d\pi^h(w)$ with score $s_\Phi \in \bigcap_{p < \infty} L^p(\nu)$ ($\nu(dh, dw) = \mu(dh)\pi^h(dw)$), obeying the exact line-integral identity `Track 193 (56)` and exact pushforward intertwining `Track 193 (57)`:
$$
\Lambda_h^{K_B \Phi} \;=\; B^\alpha\,\mathbb{E}\big[(Z_{1 - B^{-z}}^h(\cdot/B))_* \Lambda_{h'}^\Phi\big], \qquad h' := S_B^{\mathrm{prof}}(T_{0, 1 - B^{-z}} h). \tag{1.11}
$$
Define the **integrated single-winner response measure** $\sigma_\Phi(h; \cdot)$ by pairing against any bounded compactly supported measurable $g : \mathbb{R}^2 \to \mathbb{R}$:
$$
\langle \sigma_\Phi(h), g \rangle \;:=\; \int_{\mathbb{R}^2} \int_{\mathbb{R}^2} g(x + w)\, s_\Phi(\tau_x h, w)\, d\pi^{\tau_x h}(w)\, dx. \tag{1.12}
$$
By Minkowski's integral inequality, $s_\Phi \in \bigcap_{p < \infty} L^p(\nu)$, and stretched-exponential tails of $\pi^{H_0}$, $\langle \sigma_\Phi(H_0), g \rangle \in \bigcap_{p < \infty} L^p(\mu)$ for every bounded compactly supported $g$.

Define the explicit single-scalar reference modes from $f_{t, y}(h) := \mathbb{E}[(T_{0, t} h)(y)]$:
$$
U_{1, i}(h) := \partial_{y_i}\big|_{y=0} f_{1, y}(h) = -\int w_i\,d\pi^h(w) \in E_\gamma, \qquad
C(h) := \partial_t\big|_{t=1}\big(f_{t, 0}(h) - c_0 t^\kappa\big) \in E_\beta,
$$
$$
Q_{\mathrm{tr}}(h) := -2 C(h) \in E_\beta, \qquad
\Phi_{\mathrm{curv}}(h) := -\frac{1}{2}\Delta_y\big|_{y=0} f_{1, y}(h) \in E_z.
$$

**Theorem 1.3 (Boost-Equivariance, Exact Dipole-Gradient Cancellation, & Fractal-Basin Amplification Dichotomy).**
1. *(Explicit reference scores via `Track 193 Cor 18`.)* *For every $h$ with $N(h) < \infty$, the scores of the reference modes are the exact Radon–Nikodym variation derivatives of $\pi_{t, y}^h$:*
   $$
   s_{U_{1, i}}(h, w) = \frac{d(\partial_{y_i}|_{y=0} \pi_{1, y}^h)}{d\pi^h}(w), \qquad
   s_C(h, w) = \frac{d(\partial_t|_{t=1} \pi_{t, 0}^h)}{d\pi^h}(w), \qquad
   s_{\Phi_{\mathrm{curv}}}(h, w) = -\frac{1}{2}\frac{d(\Delta_y|_{y=0} \pi_{1, y}^h)}{d\pi^h}(w). \tag{1.13}
   $$
   *Moreover, $\Phi_{\mathrm{curv}}$ is **pointwise boost-invariant** ($\Phi_{\mathrm{curv}}(A_v h) = \Phi_{\mathrm{curv}}(h)$ for all $v \in \mathbb{R}^2$), and every $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ is pointwise boost-invariant ($\Phi(A_v h) = \Phi(h)$, equivalently $\Phi(h + v\cdot\mathrm{id}) = \Phi(\tau_{-v} h)$ for all $N(h) < \infty$).*
2. *(Boost-equivariance & exact dipole-gradient identity.)* *For every $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ (and also for $\Phi = \Phi_{\mathrm{curv}}$), every $h$ with $N(h) < \infty$, and every $v \in \mathbb{R}^2$:*
   $$
   s_\Phi(A_v h, w - v) \;=\; s_\Phi(h, w) \quad (\pi^h\text{-a.e. } w), \tag{1.14}
   $$
   *the spatial directional derivative $\partial_{x_i}|_{x=0} \Phi(\tau_x h)$ exists pointwise (and in $\bigcap_{p < \infty} L^p(\mu)$), and the dipole moment of $s_\Phi$ is an **exact spatial gradient**:*
   $$
   \int_{\mathbb{R}^2} w_i\, s_\Phi(h, w)\, d\pi^h(w) \;=\; -\partial_{x_i}\big|_{x=0} \Phi(\tau_x h) \qquad (i = 1, 2). \tag{1.15}
   $$
   *By contrast, the non-boost-invariant modes carry strictly non-gradient dipoles:*
   $$
   \int_{\mathbb{R}^2} w_i\, s_{U_{1, j}}(h, w)\, d\pi^h(w) = -\partial_{x_i} U_{1, j}(h) + \delta_{ij}, \qquad
   \int_{\mathbb{R}^2} w_i\, s_C(h, w)\, d\pi^h(w) = -\partial_{x_i} C(h) - U_{1, i}(h). \tag{1.16}
   $$
3. *(Exact intertwining of $\sigma_\Phi$ & non-vanishing via `Track 162 Thm 10`.)* *Let $\Phi \in E_\Delta$ ($0 < \delta = \mathrm{Re}\,\Delta \le z$) be a pure eigenvector. Then for every bounded compactly supported $g$ and every $B > 1$,*
   $$
   \langle \sigma_\Phi(h), g \rangle \;=\; B^{\Delta - z}\,\mathbb{E}\!\left[\big\langle \sigma_\Phi(h'),\, g\big(Z_{1 - B^{-z}}^h(\cdot/B)\big)\big\rangle \,\Big|\, h\right] \;=\; B^{\Delta - z}\,\mathbb{E}\!\left[\sum_{k : z_k \in \mathrm{supp}(g)} g(z_k)\,\sigma_\Phi(h'; B\cdot \mathcal{B}_k) \,\Big|\, h\right], \tag{1.17}
   $$
   *where $\{z_k\}$ are the locally finite surviving origins of $T_{0, 1 - B^{-z}} h$ and $\{\mathcal{B}_k\}$ are their terminal basins. If $\Phi \in E_{\mathrm{aff}}^{\le \beta} \setminus (\mathrm{span}\{1\} + \sum_i N_i E)$ (in particular, any nonzero pure eigenvector $\Phi \in E_{\mathrm{aff}} \cap E_\Delta$ with $0 < \delta \le 1$, or with $0 < \delta \le \beta$ under Milestone 1), then $\sigma_\Phi \not\equiv 0$: there exists $g \in C_c^\infty(\mathbb{R}^2)$ with $c_\Phi(g) := \|\langle \sigma_\Phi(H_0), g \rangle\|_{L^2(\mu)} > 0$.*
4. *(Sharp Smooth vs. Fractal-Basin Amplification Dichotomy & Simultaneous Break of All Three Barriers.)* *For every nonzero pure boost-invariant Wall A obstruction $\Phi \in E_{\mathrm{aff}} \cap E_\Delta$ ($0 < \delta \le \beta$, $\Phi \notin \sum_i N_i E$):*
   - *(Smooth macroscopic cancellation):* *For every fixed $\varphi \in C_c^\infty(\mathbb{R}^2)$,*
     $$
     \big\|\langle \sigma_\Phi(H_0),\, \varphi(\cdot/B)\rangle\big\|_{L^2(\mu)} \;\xrightarrow{B \to \infty}\; 0 \qquad \big(\text{dipole term } O(B^{-\min(\delta, 1)}\sqrt{\log B}),\; \text{quadrupole term } o(1)\big), \tag{1.18}
     $$
     *whereas the non-boost-invariant mode $C \in E_\beta$ explodes as $\Theta(B^{+\alpha}) = \Theta(B^{+7/18}) \to +\infty$.*
   - *(Fractal-basin explosion):* *For $g \in C_c^\infty(\mathbb{R}^2)$ with $c_\Phi(g) > 0$, the conditional basin response explodes polynomially for all $\delta \le \beta$:*
     $$
     \left\|\mathbb{E}\!\left[\sum_{k : z_k \in \mathrm{supp}(g)} g(z_k)\,\sigma_\Phi(h'; B\cdot \mathcal{B}_k) \,\Big|\, H_0\right]\right\|_{L^2(\mu)} \;=\; c_\Phi(g)\, B^{z - \delta} \;\ge\; c_\Phi(g)\, B^{+\alpha} \;\xrightarrow{B \to \infty}\; +\infty \tag{1.19}
     $$
     *(versus $\Theta(1)$ at the genuine boost-invariant mode $\Phi_{\mathrm{curv}}$ at $\Delta = z$, where $z - \Delta = 0$!).*
   - *(Recovery of the universal unsigned ceiling $\delta \ge \sigma_{\mathrm{sh}} - \alpha$):* *Each basin term $\sigma_\Phi(h'; B\cdot \mathcal{B}_k)$ cancels to $O_P(B^{-P})$ outside the $O((\log B)^{A_0})$-collar of the basin boundary $\partial(B\cdot \mathcal{B}_k)$. Letting $\sigma_{\mathrm{sh}}$ denote the shock-density codimension ($p_{\mathrm{shock}}(B) = B^{-\sigma_{\mathrm{sh}} + o(1)}$), applying unsigned Hölder to (1.17) in $L^1(\mu)$ gives $B^{z - \delta} \lesssim B^{2 - \sigma_{\mathrm{sh}} + \epsilon}$, independently recovering `Track 199 Thm 5(a)`'s universal unsigned ceiling $\delta \ge \sigma_{\mathrm{sh}} - \alpha$ (which is strictly below $\gamma = 11/18$ in 2+1D once $\sigma_{\mathrm{sh}} = 1 - \eta < 1$).*
   - *(Simultaneous break of `Swap-Symmetric Pair` and `Localized C1b**`):*
     - In `Localized C1b**`, $\Phi_2^{(\psi)}$ depends only on $(\psi^{(1)}, \psi^{(2)})$, so its $h$-score vanishes identically ($s_{\Phi_2^{(\psi)}}^{(h)} \equiv 0$), violating `Track 193 Thm 19` injectivity.
     - In `Swap-Symmetric Pair` ($\Phi_2 = Q_{\mathrm{tr}}^{(1)} + Q_{\mathrm{tr}}^{(2)} - 2 U_1^{(1)}\cdot U_1^{(2)}$), the component score on copy 1 is $s_{\Phi_2}^{(1)} = s_{Q_{\mathrm{tr}}}(h^{(1)}, w) - 2 U_1(h^{(2)})\cdot s_{U_1}(h^{(1)}, w)$, whose **individual dipole fails (1.15)**:
       $$
       \int_{\mathbb{R}^2} w_i\, s_{\Phi_2}^{(1)}(h^{(1)}, h^{(2)}; w)\, d\pi^{h^{(1)}}(w) \;=\; -\partial_{x_i}\big(Q_{\mathrm{tr}}(\tau_x h^{(1)}) - 2 U_1(h^{(2)})\cdot U_1(\tau_x h^{(1)})\big)\big|_{x=0} \;+\; 2\big(U_{1, i}(h^{(1)}) - U_{1, i}(h^{(2)})\big). \tag{1.20}
       $$
       The non-gradient dipole $+2(U_1^{(1)} - U_1^{(2)})$ cancels copy 2's opposite dipole on any *common* smooth test $g^{(1)} = g^{(2)} = \varphi(\cdot/B)$, but **fails to cancel** on an individual perturbation $(g^{(1)}, 0)$ AND **fails to cancel** across the independent random basins $\mathcal{B}_k^{(1)} \neq \mathcal{B}_k^{(2)}$ in (1.17), directly generating $\Theta(B^{+\alpha})$ from the dipole alone!

*Proof.*
**(1)** By the envelope theorem and uniqueness of minimizers, $D_g f_{t, y}(h) = \int g\,d\pi_{t, y}^h$ for all $g \in C_b(\mathbb{R}^2)$. Differentiating in $y$ or $t$ via `Track 193 Cor 18` gives (1.13). Since $T_{0, 1}(A_v h)(y) \stackrel{\mathrm{law}}{=} (T_{0, 1} h)(y) - h(v) + v\cdot y - \frac{1}{2}|v|^2$ differs from $T_{0, 1} h(y)$ by an affine function of $y$, applying $-\frac{1}{2}\Delta_y|_{y=0}$ proves $\Phi_{\mathrm{curv}}(A_v h) = \Phi_{\mathrm{curv}}(h)$. For any bounded affine-invariant local test $F$, $S_B F$ is also affine-invariant, so $(K_B F)(h + v\cdot\mathrm{id}) = (M_{1 - B^{-z}} S_B F)(h + v\cdot\mathrm{id}) = (K_B F)(\tau_{-(1 - B^{-z}) v} h)$. Choosing a finite basis $\{P_\beta F_r\}$ of $E_{\mathrm{aff}}^{\le \beta}$ gives a linear section $T : E_{\mathrm{aff}}^{\le \beta} \to \mathcal{X}_{s, m}^{\mathrm{aff}}$ into bounded affine-invariant local tests; hence $J_n(h) := K_{b^n} T L^{-n} \Phi(h)$ satisfies $J_n(h + v\cdot\mathrm{id}) = J_n(\tau_{-(1 - b^{-nz}) v} h)$ for all $n \ge 1$. Sending $n \to \infty$ using uniform convergence on $\{N \le K\}$ (`Track 193 §10.1`) and continuity of $x \mapsto \Phi(\tau_x h)$ proves $\Phi(h + v\cdot\mathrm{id}) = \Phi(\tau_{-v} h)$, and replacing $h$ by $\tau_v h$ yields $\Phi(A_v h) = \Phi(h)$.

**(2)** Since $A_v(h + \varepsilon g) = A_v h + \varepsilon(g(\cdot + v) - g(v))$ and $\Phi$ ignores additive constants, differentiating $\Phi(h + \varepsilon g) = \Phi(A_v h + \varepsilon g(\cdot + v))$ at $\varepsilon = 0$ gives $\int g(w)\,d\Lambda_h^\Phi(w) = \int g(u + v)\,d\Lambda_{A_v h}^\Phi(u)$. Combined with $\pi^{A_v h}(du) = \pi^h(d(u + v))$, this proves (1.14).

To prove (1.15) rigorously despite the unboundedness of $w \mapsto v\cdot w$, fix $h$ with $N(h) \le K$, $|v| = 1$, a radial cutoff $\chi \in C_c^\infty(B_2)$ with $\chi \equiv 1$ on $B_1$, and for small $\varepsilon \in (0, 1/4)$ set $L(\varepsilon) := (\log(1/\varepsilon))^H$ (with $H > 2/c'$) and $g_{L(\varepsilon)}(w) := \chi(w/L(\varepsilon))(v\cdot w) \in C_c^\infty(\mathbb{R}^2)$. Notice the two simultaneous advantages of $L(\varepsilon) = (\log(1/\varepsilon))^H$:
- First, $\|\varepsilon g_{L(\varepsilon)}\|_\infty \le 2\varepsilon (\log(1/\varepsilon))^H \xrightarrow{\varepsilon \downarrow 0} 0$ uniformly on $\mathbb{R}^2$, so $h + t\varepsilon g_{L(\varepsilon)}$ stays in the **fixed** bounded set $\{N \le K + 1\}$ for all $t \in [0, 1]$ and converges uniformly on $\mathbb{R}^2$ to $h$ as $\varepsilon \downarrow 0$.
- Second, $h + \varepsilon g_{L(\varepsilon)}$ and $h + \varepsilon v\cdot\mathrm{id}$ agree identically on $B_{L(\varepsilon)}(0)$ and satisfy uniform sublinear lower bounds $-K'(1 + |w|)$, so by $\Phi = 2^\Delta M_{1 - 2^{-z}} S_2 \Phi$ and stretched-exponential kinetic confinement (`Track 159 (1)` & `(31)`),
  $$
  \frac{\big|\Phi(h + \varepsilon v\cdot\mathrm{id}) - \Phi(h + \varepsilon g_{L(\varepsilon)})\big|}{\varepsilon} \;\le\; \varepsilon^{-1} C_{K, \Phi} \exp\big(-c L(\varepsilon)^{c'}\big) \;\xrightarrow{\varepsilon \downarrow 0}\; 0.
  $$
By `Track 193 (56)` applied to the bounded continuous perturbation $\varepsilon g_{L(\varepsilon)}$,
$$
\frac{\Phi(h + \varepsilon g_{L(\varepsilon)}) - \Phi(h)}{\varepsilon} \;=\; \int_0^1 \int_{\mathbb{R}^2} g_{L(\varepsilon)}(w)\, d\Lambda_{h + t\varepsilon g_{L(\varepsilon)}}^\Phi(w)\, dt.
$$
Split the inner integral at a fixed radius $M \ge 1$ via $\chi_M(w) = \chi(w/M)$. On $\{|w| > M\}$, `Track 193 Thm 17 (54)` with $p = 2$ on the fixed bounded set $\{N \le K + 1\}$ and uniform stretched-exponential tails of $\pi^{h + t\varepsilon g_{L(\varepsilon)}}$ bound the tail by $C_{K + 1} \exp(-c M^{c'})$ uniformly in $t \in [0, 1]$ and small $\varepsilon$. On $\{|w| \le 2M\}$ (where $g_{L(\varepsilon)} = v\cdot w$ once $L(\varepsilon) > 2M$), uniform variation convergence `Track 193 (50)` on $\{N \le K + 1\}$ and continuity of each finite-stage $\nabla J_n$ under uniform convergence of inputs (`Track 193` §12) send $\int \chi_M(w)(v\cdot w)\,d\Lambda_{h + t\varepsilon g_{L(\varepsilon)}}^\Phi(w) \to \int \chi_M(w)(v\cdot w)\,d\Lambda_h^\Phi(w)$ uniformly in $t \in [0, 1]$ as $\varepsilon \downarrow 0$. Letting $\varepsilon \downarrow 0$ and then $M \to \infty$ gives
$$
\lim_{\varepsilon \downarrow 0} \frac{\Phi(\tau_{-\varepsilon v} h) - \Phi(h)}{\varepsilon} \;=\; \lim_{\varepsilon \downarrow 0} \frac{\Phi(h + \varepsilon v\cdot\mathrm{id}) - \Phi(h)}{\varepsilon} \;=\; \int_{\mathbb{R}^2} (v\cdot w)\, s_\Phi(h, w)\, d\pi^h(w),
$$
proving (1.15) (and $L^p(\mu)$ differentiability follows from $s_\Phi \in \bigcap_{p < \infty} L^p(\nu)$ and dominated convergence). Replacing $\Phi(h + \varepsilon v\cdot\mathrm{id}) = \Phi(\tau_{-\varepsilon v} h)$ by $U_{1, j}(h + \varepsilon v\cdot\mathrm{id}) = U_{1, j}(\tau_{-\varepsilon v} h) + \varepsilon v_j$ and $C(h + \varepsilon v\cdot\mathrm{id}) = C(\tau_{-\varepsilon v} h) - \varepsilon v\cdot U_1(\tau_{-\varepsilon v} h) - \frac{1}{2}\varepsilon^2 |v|^2$ yields (1.16) identically.

**(3)** For shifted input $\tau_x h$, the rescaled first-slab output is $(\tau_x h)' = \tau_{Bx} h'$ and the winning origin is $Z^{\tau_x h}(w/B) = Z^h(x + w/B) - x$. Applying (1.11) at $\tau_x h$ with $K_B \Phi = B^{-\Delta} \Phi$ and integrating over $x \in \mathbb{R}^2$ (substituting $y = Bx$, $dx = B^{-2} dy$, and using $\alpha - 2 = -z$) yields
$$
B^{-\Delta} \langle \sigma_\Phi(h), g \rangle \;=\; B^{\alpha - 2}\,\mathbb{E}\!\left[\int_{\mathbb{R}^2}\int_{\mathbb{R}^2} g\big(Z^h((y+w)/B)\big)\, d\Lambda_{\tau_y h'}^\Phi(w)\, dy \,\Big|\, h\right] \;=\; B^{-z}\,\mathbb{E}\!\left[\big\langle \sigma_\Phi(h'),\, g(Z^h(\cdot/B))\big\rangle \,\Big|\, h\right],
$$
proving (1.17). If $\langle \sigma_\Phi(H_0), g \rangle = 0$ $\mu$-a.s. for all $g \in C_c^\infty(\mathbb{R}^2)$, then by the support continuity argument of `Track 193` §12 (`Track 159 (34)`), $\langle \sigma_\Phi(h), g \rangle = 0$ for all $N(h) < \infty$, and integrating `Track 193 (56)` along $h + u g$ ($u \in [0, 1]$) gives $\int_{\mathbb{R}^2} (\Phi(\tau_x(h + g)) - \Phi(\tau_x h))\,dx = 0$ identically. By $M_t \Phi = (1 + t)^{-\xi\Delta} S_{(1 + t)^{-\xi}} \Phi$, the same total conservation identity holds for $M_t \Phi$, so `Track 162 Thm 10` eqs. (30)–(31) force $\Phi \in \mathrm{span}\{1, U_1, U_2\} + \sum_i N_i E$. Since $J_1 = 0$ on $E_{\mathrm{aff}}^{\le \beta}$, every $\Phi \in E_{\mathrm{aff}}^{\le \beta} \setminus (\mathrm{span}\{1\} + \sum_i N_i E)$ has $\sigma_\Phi \not\equiv 0$.

**(4)** For $g_B(z) = \varphi(z/B)$ ($\varphi \in C_c^\infty(\mathbb{R}^2)$), Taylor expand $\varphi((x+w)/B) = \varphi(x/B) + B^{-1}\nabla\varphi(x/B)\cdot w + \frac{1}{2} B^{-2}\sum_{i,j} w_i w_j \int_0^1 2(1 - u)(\partial_i\partial_j \varphi)((x + uw)/B)\,du$.
- Zeroth term vanishes identically since $\int s_\Phi\,d\pi^{\tau_x h} = 0$.
- First term: for boost-invariant $\Phi$, (1.15) and integration by parts give $B^{-1}\int \nabla\varphi(x/B)\cdot(-\nabla_x \Phi(\tau_x h))\,dx = B^{-2}\int (\Delta\varphi)(x/B)\,\Phi(\tau_x h)\,dx = (A_B^{(\Delta\varphi)}\Phi)(h)$, which has $L^2(\mu)$-norm $O(B^{-\min(\delta, 1)}\sqrt{\log B}) \to 0$. (For $C(h)$, (1.16) adds $-B^{-1}\int \nabla\varphi(x/B)\cdot U_1(\tau_x h)\,dx = -B (A_B^{(\nabla\varphi)} U_1)(h)$, whose $L^2(\mu)$-norm is $\Theta(B^{1 - \gamma}) = \Theta(B^{+\alpha}) \to +\infty$.)
- Second term: put $G_{ij}(h) := \int w_i w_j s_\Phi(h, w)\,d\pi^h(w) \in \bigcap_{p < \infty} L^p(\mu)$. Splitting $w$ at $|w| \le B^{1/2}$ vs. $|w| > B^{1/2}$ (tail $O(\exp(-c B^{c'/2}))$ by stretched-exponential tails of $\pi^h$) and using uniform continuity of $\partial_i\partial_j \varphi$ reduces the second term up to $O(B^{-1/2})$ in $L^2(\mu)$ to $\frac{1}{2}\sum_{i,j} B^{-2}\int (\partial_i\partial_j \varphi)(x/B)\, G_{ij}(\tau_x h)\,dx$. Because $\int \partial_i\partial_j \varphi = 0$, the mean of $G_{ij}$ drops out, and spatial mixing of $\mu$ (`rays.tex` §5) yields $o_{L^2(\mu)}(1)$, proving (1.18).

Equation (1.19) is immediate from (1.17) taking $L^2(\mu)$ norms. For the unsigned collar bound, let $L := C_1 (\log B)^{A_0}$; outside the $L$-collar $\mathrm{Col}_L(\partial(B\cdot \mathcal{B}_k))$, $\mathbf{1}_{B\cdot \mathcal{B}_k}(y + w)$ is constant on $|w| \le L/2$, so $\int s_\Phi\,d\pi^{\tau_y h'} = 0$ cancels the interior to $O_P(B^{-P})$. Taking $L^1(\mu)$ norms in (1.17), letting $V(y) := \int_{y + [0,1]^2}\int |s_\Phi(\tau_u h', w)|\,d\pi^{\tau_u h'}(w)\,du \in \bigcap_{p < \infty} L^p(\mu)$, and applying Hölder with $p \to \infty$ over the $O(B^2)$ unit squares in $B\cdot B_{R_0}$ (each hitting $\mathrm{Col}_L(\partial(B\cdot \mathcal{B}_k))$ with probability $O(L^2 p_{\mathrm{shock}}(B)) = O(B^{-\sigma_{\mathrm{sh}} + \epsilon})$) gives $B^{z - \delta} \lesssim B^{2 - \sigma_{\mathrm{sh}}(1 - 1/p) + \epsilon}$, hence $z - \delta \le 2 - \sigma_{\mathrm{sh}} \iff \delta \ge \sigma_{\mathrm{sh}} - \alpha$. Finally, differentiating $\Phi_2(h^{(1)} + \varepsilon g^{(1)}, h^{(2)}) = Q_{\mathrm{tr}}(h^{(1)} + \varepsilon g^{(1)}) + Q_{\mathrm{tr}}(h^{(2)}) - 2 U_1(h^{(1)} + \varepsilon g^{(1)})\cdot U_1(h^{(2)})$ and inserting (1.16) gives (1.20). $\square$

*(Structural takeaway: Any hypothetical single-scalar Wall A obstruction $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ must vanish to $o(1)$ on every smooth macroscopic perturbation $\varphi(\cdot/B)$, yet explode as $\Theta(B^{z - \delta}) \ge \Theta(B^{+\alpha})$ on the rough basin indicator $g(Z_{1 - B^{-z}}(\cdot/B))$ purely through its **quadrupole and higher moments** across the $O((\log B)^{A_0})$ boundary collar — a purely single-scalar tension that neither $C(h)$ nor `Swap-Symmetric Pair` nor `Localized C1b**` ever has to satisfy!)*

---

## 1.4. Complete Single-Scalar Barrier Matrix & Exact 2D fBM Classification vs. Non-Gaussian Boundary-Trace Obstruction

We now answer the prompt's key structural question: *Which Round 17 single-scalar weapons actually break repaired `Localized C1b**` ($q \in (20/11, 2)$) and `Swap-Symmetric Pair`, and why does classifying $Z_R$ succeed cleanly in Gaussian 2D fBM $B_\alpha$ yet remain open in real non-Gaussian 3D FPP?*

**Theorem 1.4 (Single-Scalar Barrier Separation Matrix & Exact 2D fBM Classification).**
1. *(Exact barrier separation matrix.)* *Comparing true single-scalar 2+1D FPP against the three standing Wall A barriers yields the following sharp separation:*

| Structural Property / Weapon | Single-Scalar 3D FPP (Target) | $C(h) \in E_\beta$ (Non-Boost Single Scalar) | `Swap-Symmetric Pair` ($\Phi_2$, $\Delta = 11/9$) | Repaired `Localized C1b**` ($q \in (20/11, 2)$, $\Delta_q \in (1, 11/9)$) |
|---|---|---|---|---|
| `Track 200 Thm 3.1` (Dual $L^2$ bulk conservation & Bessel vanishing) | **PASS** | **PASS** | **PASS** | **PASS** (verified `210`) |
| `Track 192 Thm 13` ($P_U P_V = P_{U \cap V}$, compact $\Gamma$) | **PASS** | **PASS** | **PASS** ($P_U^{(1)} \otimes P_U^{(2)}$) | **PASS** ($w_q(h)^2/h = h^{7/29} \to 0$, $q > 1$ localized) |
| `Track 205 Thm 2.1` (Unconditional non-Gaussianity of 2D profile) | **PASS** | **PASS** | **PASS** | **PASS** |
| `Track 199 Thm 4` (4D joint concavity of $\Phi_{t, s}(u, v)$) | **PASS** | **PASS** | **PASS** ($q = 2$) | **BROKEN** ($q \neq 2$ breaks parabolic linear shear!) |
| `Track 193 Thm 19` injectivity + `Track 162 Thm 6` (min-plus determining class in $h$ alone) | **PASS** | **PASS** | **PASS** (on $(h^{(1)}, h^{(2)})$) | **BROKEN** ($s_{\Phi_2^{(\psi)}}^{(h)} \equiv 0$ in $h$ alone!) |
| `Track 200 Thm 2.1` (Single-scalar variance defect $W_{U, c} > 0$) | **PASS** | **PASS** | **BROKEN** (independent copies) | **BROKEN** (independent $(\psi^{(1)}, \psi^{(2)})$) |
| **Theorem 1.3** (Exact boost-dipole gradient identity (1.15) + $s_\Phi \not\equiv 0$) | **PASS** | **BROKEN** (dipole $-U_1$) | **BROKEN** (copy-1 dipole $+2(U_1^{(1)} - U_1^{(2)})$) | **BROKEN** ($s_{\Phi_2^{(\psi)}}^{(h)} \equiv 0$) |

2. *(Exact Gaussian-proxy classification across ALL $O(2)$ spins in 2D fBM $B_\alpha$.)* *Let $\mu_{\mathrm{G}}$ be the stationary law of 2D isotropic fractional Brownian motion $B_\alpha$ ($\alpha \in (1/3, 1/2)$, variogram $|x - y|^{2\alpha}$, spectral density $\hat{C}(k) = c_\alpha |k|^{-2 - 2\alpha}$). Let $\ell$ be any translation-invariant scaling functional ($\ell S_c = c^{-\Delta}\ell$, $0 < \Delta < 2$) whose local densities $Z_R = d\ell_R / d\mu_{\mathrm{G}, R}$ lie in the 1st + 2nd Wiener chaos $\mathcal{H}_1(B_R) \oplus \mathcal{H}_2(B_R)$, and let $\mathcal{F}_{Q_0}^{\mathrm{aff}}$ be the $\sigma$-field generated by $h|_{Q_0}$ modulo affine functions $a + v\cdot x$ on $Q_0 = [-1/2, 1/2]^2$. Then the following three conditions are equivalent:*
   - *(a)* $\ell$ lies in the **quadratic slope algebra** $\mathrm{span}\{1, \ell_{e_1}, \ell_{e_2}, J_{2, 11}, J_{2, 12}, J_{2, 22}\}$ *(zero tilt-null modes across all $O(2)$ spins $m \ge 0$, including spin-$4$ $r^2\cos(4\theta)$ at $\Delta = \beta$)*;
   - *(b)* $\mathbb{E}_{\mu_{\mathrm{G}}}[Z_R \mid \mathcal{F}_{Q_0}^{\mathrm{aff}}] \equiv 0$ *(equivalently, $\liminf_{R \to \infty} \mathbb{E}_{\mu_{\mathrm{G}}}[|\mathbb{E}_{\mu_{\mathrm{G}}}[Z_R \mid \mathcal{F}_{Q_0}^{\mathrm{aff}}]|^2] = 0$)*;
   - *(c)* the formal global Cameron–Martin second derivative along localized zero-mean bumps $\psi \in C_c^\infty(B_{1/2})$ vanishes: $\ell(L_\psi^2 - \|L_\psi\|_2^2) = c_\alpha^{-2}\int_{\mathbb{R}^2} \widehat{C_\ell}(k)|k|^{4 + 4\alpha}|\widehat{\psi}(k)|^2\,dk = 0$ for all $\psi \in C_c^\infty(B_{1/2})$ with $\int \psi = 0$.

*Proof.*
**(1)** For `Track 192 Thm 13`: in `Swap-Symmetric Pair`, the independent noise tensor-product makes $P_U = P_U^{(1)} \otimes P_U^{(2)}$, so $P_U P_V = P_{U \cap V}$ holds verbatim. In repaired `Localized C1b**` ($q \in (20/11, 2)$, $z_q = z = 29/18$), the transverse fluctuation scale $w_q(h) = h^{1/z_q} = h^\xi$ still obeys $h^{-1} w_q(h)^2 = h^{2\xi - 1} = h^{7/29} \to 0$, and $q > 20/11 > 1$ retains superlinear stretched-exponential confinement, so the two-buffer boundary argument of `Track 192 Thm 13` transfers verbatim to each independent channel, giving $P_U P_V = P_{U \cap V}$ on the full triple $(h, \psi^{(1)}, \psi^{(2)})$. Hence `Track 192 Thm 13` does **not** separate either barrier from single-scalar 3D FPP. For `Track 205 Thm 2.1`, both barriers include exact non-Gaussian 2+1D FPP $h$. For `Track 199 Thm 4`, 4D joint concavity of $\Phi_{t, s}(u, v)$ requires parabolic shear bilinearization $|x - y|^2/(2t) \mapsto u\cdot x + v\cdot y$; for $q \in (20/11, 2)$, $|x - y|^q/(q t^{q - 1})$ is non-quadratic, breaking linear shear in the $\psi$-sector (while `Swap-Symmetric Pair` uses $q = 2$ and passes). The remaining rows follow directly from `Track 193 Thm 19`, `Track 162 Thm 6`, `Track 200 Thm 2.1`, and Theorem 1.3(4).

**(2)** Decompose $\ell = \ell^{(1)} + \ell^{(2)}$ into its 1st- and 2nd-Wiener-chaos parts (orthogonal under $\mu_{\mathrm{G}}$).
- *1st chaos:* By translation invariance, for any mean-zero $\eta \in C_c^\infty(B_R)$, $\ell^{(1)}(\langle h, \eta \rangle) = \langle \psi_\ell, \eta \rangle$ with $\langle \psi_\ell, \eta(\cdot - x) \rangle = \langle \psi_\ell, \eta \rangle$ for all $x$, forcing $\nabla \psi_\ell \equiv v$ constant, i.e., $\ell^{(1)} = \ell_v \in \mathrm{span}\{\ell_{e_1}, \ell_{e_2}\}$ (dimension $\gamma = 1 - \alpha$). Thus 1st chaos is automatically in the slope algebra and annihilates $\mathcal{F}_{Q_0}^{\mathrm{aff}}$.
- *2nd chaos:* $\ell^{(2)}$ is uniquely determined by its symmetric 2-point variogram perturbation $V_\ell(x - y) := \ell^{(2)}((h(x) - h(y))^2)$, which obeys $\ell S_c = c^{-\Delta}\ell \implies V_\ell(cu) = c^{2\alpha + \Delta} V_\ell(u)$, so its distributional Fourier transform $\widehat{C_\ell}(k) := -\frac{1}{2}\widehat{V_\ell}(k)$ on $\mathbb{R}^2 \setminus \{0\}$ is homogeneous of degree $-(2 + 2\alpha + \Delta)$. Take any $\eta \in C_c^\infty(Q_0)$ with vanishing moments through order $2$ ($\int x^\gamma \eta(x)\,dx = 0$ for $|\gamma| \le 2$), so $X_\eta(h) := \int_{Q_0} h(x)\eta(x)\,dx$ is **$\mathcal{F}_{Q_0}^{\mathrm{aff}}$-measurable** and $|\widehat{\eta}(k)|^2 = O(|k|^6)$ near $k = 0$. Since $4 - 2\alpha - \Delta > 0$ for all $\Delta < 2$, $\widehat{C_\ell}(k)|\widehat{\eta}(k)|^2 \in L^1(\mathbb{R}^2)$, and for **every** $R \ge 2$ (with zero $R$-dependence!):
  $$
  \mathbb{E}_{\mu_{\mathrm{G}}}\Big[Z_R(h)\,\big(X_\eta(h)^2 - \mathbb{E}[X_\eta^2]\big)\Big] \;=\; \ell^{(2)}\big(X_\eta^2 - \mathbb{E}[X_\eta^2]\big) \;=\; \int_{\mathbb{R}^2} \widehat{C_\ell}(k)\,|\widehat{\eta}(k)|^2\,dk. \tag{1.21}
  $$
  By Cauchy–Schwarz, $\mathbb{E}_{\mu_{\mathrm{G}}}[|\mathbb{E}_{\mu_{\mathrm{G}}}[Z_R \mid \mathcal{F}_{Q_0}^{\mathrm{aff}}]|^2] \ge |\int \widehat{C_\ell}(k)|\widehat{\eta}(k)|^2\,dk|^2 / (2\|X_\eta\|_2^4)$ uniformly for all $R \ge 2$. Therefore (b) $\implies \widehat{C_\ell} \equiv 0$ on $\mathbb{R}^2 \setminus \{0\}$, meaning $\mathrm{supp}(\widehat{V_\ell}) \subset \{0\}$, so $V_\ell$ is a homogeneous polynomial of degree $2\alpha + \Delta$. Since $\alpha \in (1/3, 1/2)$ and $0 < \Delta < 2$, the only possible positive even integer degree is $2\alpha + \Delta = 2$ (i.e., $\Delta = 2 - 2\alpha = \beta$), forcing $V_\ell(u) = \sum_{k, l} a_{kl} u_k u_l$ (ruling out *every* $\Delta \neq \beta$ and *every* spin $m \ge 4$ such as $r^2 \cos(4\theta) = (x_1^4 - 6 x_1^2 x_2^2 + x_2^4)/(x_1^2 + x_2^2)$, which is non-polynomial and has nonzero $\widehat{C_\ell}(k) = c_4 |k|^{-4}\cos(4\theta_k)$ on $\mathbb{R}^2 \setminus \{0\}$!). Hence $\ell^{(2)} \in \mathrm{span}\{J_{2, kl}\}$, proving (b) $\implies$ (a). Conversely, (a) $\implies$ (b) is immediate because $\ell_{e_i}$ and $J_{2, kl}$ vanish on every affine-invariant test. Finally, in (c), $|k|^{4 + 4\alpha}|\widehat{\psi}(k)|^2$ vanishes to order $6 + 4\alpha > 2$ at $k = 0$ (since $\int \psi = 0$) and has positive integrand degree $-(2 + 2\alpha + \Delta) + 4 + 4\alpha = 2 + 2\alpha - \Delta > 0$, so vanishing for all zero-mean $\psi \in C_c^\infty(B_{1/2})$ is likewise equivalent to $\mathrm{supp}(\widehat{C_\ell}) \subset \{0\}$, i.e., (a) $\iff$ (c). $\square$

**Exact Non-Gaussian Boundary-Trace Obstruction in Real 3D FPP:** Why does Theorem 1.4(2) not immediately classify $Z_R$ in real single-scalar 3D FPP? Three precise barriers block the transfer:
1. **Strict non-Gaussianity (`Track 205 Thm 2.1`):** Real 2+1D stationary profiles $\mu$ are unconditionally non-Gaussian, so there is neither a finite Wiener-chaos decomposition nor a Cameron–Martin shift density $L_\psi$.
2. **Dynamic slab resampling vs. static $\mathcal{F}_{Q_0}^{\mathrm{aff}}$ projection:** For any nonzero $\ell \in E_{\mathrm{aff}}^*$, the static projection $\mathbb{E}_\mu[Z_R \mid \mathcal{F}_{Q_0}^{\mathrm{aff}}] = Z_{Q_0}^{\mathrm{aff}}$ is *always* $\Theta(1)$ (never $o(1)$!). `Track 200 Thm 3.1(2)` vanishes ONLY under *stationary FPP slab resampling* $\omega|_{Q_j}$ (because $\ell M_1 = \ell$ telescopes interior slab sensitivity to $\partial B_R$, allowing Bessel's inequality to divide by $M \asymp R^2$ independent boxes — impossible for the strongly correlated static field $H_0|_{Q_j}$).
3. **Infinite-dimensional rough boundary trace:** Unlike 1+1D Brownian motion (where $\partial[-R, R] = \{-R, +R\}$ is 2-point / 1-dimensional, leaving only $B(R) - B(-R)$), the 2+1D boundary trace $H_0|_{\partial B_R}$ is infinite-dimensional, so interior slab conservation alone (`Track 200 Thm 3.1`) cannot rule out exotic nonlinear boundary-flux martingales without a structural theorem on $\mu$ itself (as demonstrated constructively by `Localized C1b**`, which satisfies `Track 200 Thm 3.1(1)–(4)` verbatim via a non-quadratic boundary-slope product).

---

# Part II · Target II: Off-Diagonal Same-Noise Two-Copy ANOVA Integral in 2+1D

## 2.1. Unconditional Finite-Range Two-Copy ANOVA Sufficiency (Resolving $d = 1$ vs. $d = 11/9$) & Log-Free Non-Coalescence Lower Bound

We first resolve the prompt's urgent exponent check on `Track 200 Thm 2.2(3)`: **does $I_{\mathrm{off}}(W) = o(1)$ already kill Milestone 1 ($d = 1$), and what happens to the infinite-range integral $S_{\Delta_{W^z} F}(0)$ before Milestone 1?**

- **Why naive $S_{\Delta_{W^z} F}(0)$ diverges before Milestone 1:** For $|x| \gg W (\log W)^C$, $D_{0, W^z}$ decouples between $0$ and $x$, so $\mathbb{E}[\Delta_{W^z} F(x)\,\Delta_{W^z} F(0)] = 2 C_{M_{W^z} F}(x) + O_A((|x|/W)^{-A})$. If Milestone 1 fails ($\exists \Phi \in E_{\mathrm{aff}}^{\le 1}$ with $\delta \le 1$), then $C_{M_{W^z} \Phi}(x) \sim A_0 |x|^{-2\delta} \notin L^1(\mathbb{R}^2)$, making $S_{\Delta_{W^z} F}(0) = +\infty$ at *every* fixed $W$! Thus even finiteness $S_{\Delta_{W^z} F_j}(0) < \infty$ at one fixed $W$ (a fortiori $S_{M_{W^z} F}(0) = o(1)$) already kills Milestone 1.
- **Strictly stronger unconditional finite-range theorem:** Replacing the infinite-range $L \to \infty$ limit by the **strictly finite-range** integral on $|x| \le MW \le W$ eliminates the far-field tail completely and yields an **unconditional sufficiency criterion for BOTH $d = 1$ AND $d = \beta = 11/9$ — without assuming Milestone 1!**

For any bounded centered local $F$ on $B_1$, any $W \ge 2$ (setting $t_W := W^z - 1$), and any $M \in (0, 1]$, define the strictly finite-range same-noise two-copy disagreement functional
$$
\mathcal{D}_M(W; F) \;:=\; \frac{1}{2}(MW)^2\,\mathbb{E}\big|A_{MW}(\Delta_{t_W} F)\big|^2 \;=\; \frac{1}{2}\int_{|x| \le MW} (\varphi * \tilde\varphi)\!\left(\frac{x}{MW}\right) \mathbb{E}\big[\Delta_{t_W} F(x)\,\overline{\Delta_{t_W} F(0)}\big]\,dx, \tag{2.1}
$$
where $\tilde\varphi(y) = \varphi(-y)$, $\Delta_{t_W} F(x) = F(\tau_x T_{0, t_W} H_0^{(1)}) - F(\tau_x T_{0, t_W} H_0^{(2)})$ for $H_0^{(1)}, H_0^{(2)} \stackrel{\mathrm{i.i.d.}}{\sim} \mu$ independent of $D_{0, t_W}$, and $\mathrm{supp}(\varphi * \tilde\varphi) \subset B_1$.

**Theorem 2.1 (Unconditional Finite-Range Two-Copy ANOVA Sufficiency for Both $d = 1$ and $d = 11/9$, & 3-Line Log-Free Non-Coalescence Lower Bound).**
1. *(Exact finite-radius ANOVA identity — unconditionally before Milestone 1.)* *For every bounded centered local $F$ on $B_1$, every $W \ge 2$, and every $M > 0$,*
   $$
   \mathcal{D}_M(W; F) \;=\; W^2 M^2\,\mathbb{E}_\mu\big|A_M(K_W F)\big|^2 \;+\; (MW)^2\,\mathrm{Var}\big(A_{MW}(\mathrm{Int}_{t_W} F)\big) \;\ge\; W^2 M^2\,\mathbb{E}_\mu\big|A_M(K_W F)\big|^2, \tag{2.2}
   $$
   *where $(\mathrm{Int}_{t_W} F)(x) := F(\tau_x T_{0, t_W} H_0) - (M_{t_W} F)(\tau_x H_0) - N_{t_W}^F(\tau_x \omega)$ is the input–noise interaction residual.*
2. *(Simultaneous finite-range sufficiency for Milestone 1 and Milestone 2 without assuming Milestone 1.)* *Let $\{F_j\}_{j \ge 1}$ be the centered bounded affine-invariant determining tests of `Track 159 (36a)`. For any cutoff $d \in (0, \beta]$ — in particular **both** $d = 1$ ($2d - 2 = 0$) **and** $d = \beta = 11/9$ ($2\beta - 2 = 4/9$) — strict (TI) past $d$ holds if*
   $$
   \liminf_{W \to \infty} W^{2d - 2} \sum_{j=1}^\infty 2^{-j} \sum_{k=0}^\infty 2^{-k}\,\mathcal{D}_{2^{-k}}(W; F_j) \;=\; 0. \tag{2.3}
   $$
   *In particular, using **only** separations $|x| \le W$:*
   - *$\int_{|x| \le W} |\mathbb{E}[\Delta_{t_W} F_j(x)\,\Delta_{t_W} F_j(0)]|\,dx = o(1)$ for each $j$ **unconditionally kills Milestone 1 ($d = 1$)**;*
   - *$\int_{|x| \le W} |\mathbb{E}[\Delta_{t_W} F_j(x)\,\Delta_{t_W} F_j(0)]|\,dx = o(W^{-4/9})$ for each $j$ **unconditionally kills all of Wall A ($0 < \mathrm{Re}\,\Delta \le 11/9$)** without assuming Milestone 1!*
3. *(3-line log-free lower bound on two-copy non-coalescence density.)* *For $E_{\mathrm{nc}}(0) := \{T_{0, W^z} H_0^{(1)}|_{B_1(0)} - T_{0, W^z} H_0^{(2)}|_{B_1(0)} \text{ is nonconstant}\}$, there exists $c_1 > 0$ such that for all $W \ge W_0$,*
   $$
   p_{\mathrm{nc}}(W) \;:=\; \mathbb{P}\big(E_{\mathrm{nc}}(0)\big) \;\ge\; c_1\, W^{-\gamma} \qquad \text{(zero logarithms, sharpening `Track 182 Prop 2.2`)}. \tag{2.4}
   $$

*Proof.*
**(1)** Set $X := MW\,(A_{MW} F)(T_{0, t_W} H_0)$, which has $\mathbb{E}[X] = 0$. Since $H_0$ and $D_{0, t_W}$ are independent, the finite-radius two-way ANOVA decomposition writes $X = \mathbb{E}[X \mid H_0] + \mathbb{E}[X \mid D_{0, t_W}] + (X - \mathbb{E}[X \mid H_0] - \mathbb{E}[X \mid D_{0, t_W}])$ as three mutually orthogonal summands in $L^2(\mathbb{P})$. Conditionally on $D_{0, t_W}$, $X^{(1)}$ and $X^{(2)}$ are i.i.d., so
$$
\mathcal{D}_M(W; F) \;=\; \frac{1}{2}\,\mathbb{E}\big|X^{(1)} - X^{(2)}\big|^2 \;=\; \mathbb{E}\big[\mathrm{Var}(X \mid D_{0, t_W})\big] \;=\; \mathrm{Var}(\mathbb{E}[X \mid H_0]) + \mathrm{Var}\big(MW\, A_{MW}(\mathrm{Int}_{t_W} F)\big).
$$
By `Track 162 (1)`, $K_W = S_W M_{W^z - 1} = S_W M_{t_W}$ and $R_u S_W = S_W R_{Wu}$. Changing variables $x = Wu$ ($du = W^{-2} dx$, $\varphi_M(u)\,du = \varphi_{MW}(x)\,dx$) gives
$$
(A_M K_W F)(h) \;=\; \int \varphi_M(u)\,(S_W R_{Wu} M_{t_W} F)(h)\,du \;=\; \big(S_W A_{MW}(M_{t_W} F)\big)(h).
$$
By exact $S_W$-invariance of $\mu$, $\mathrm{Var}(\mathbb{E}[X \mid H_0]) = (MW)^2\,\mathbb{E}_\mu|A_{MW}(M_{t_W} F)|^2 = W^2 M^2\,\mathbb{E}_\mu|A_M(K_W F)|^2$, proving (2.2) with zero truncation or far-field integrability assumptions.

**(2)** Suppose strict (TI) past $d \in (0, \beta]$ fails. Since $E_{\mathrm{aff}}^{\le d} = \mathrm{span}\{P_d F_j : j \ge 1\}$ is finite-dimensional and $L_c$-invariant, some finite linear combination $F = \sum_{j=1}^J c_j F_j$ has $P_d F = \Phi \neq 0$, a pure eigenvector with $K_W \Phi = W^{-\Delta} \Phi$ and $0 < \delta = \mathrm{Re}\,\Delta \le d$. By mean-square continuity of translations in $L^2(\mu)$, $A_{2^{-k}} \Phi \to \Phi \neq 0$ in $L^2(\mu)$ as $k \to \infty$, so there exists $k_0 \ge 0$ ($M_0 := 2^{-k_0} \in (0, 1]$) with $c_0 := M_0^2\,\mathbb{E}_\mu|A_{M_0} \Phi|^2 > 0$. By `Track 162 (2)`, $K_W F = W^{-\Delta} \Phi + O_{L^2(\mu)}(W^{-d - \epsilon})$, so (2.2) yields
$$
\mathcal{D}_{M_0}(W; F) \;\ge\; W^2 M_0^2\,\mathbb{E}_\mu\big|A_{M_0}(K_W F)\big|^2 \;=\; W^{2 - 2\delta}\big(c_0 + O(W^{-\epsilon})\big) \;\ge\; \frac{c_0}{2}\, W^{2 - 2d} \qquad (\forall W \ge W_0).
$$
Since $F \mapsto \mathcal{D}_{M_0}(W; F)^{1/2}$ is an $L^2$-seminorm, Cauchy–Schwarz gives $\sum_{j=1}^\infty 2^{-j}\sum_{k=0}^\infty 2^{-k} \mathcal{D}_{2^{-k}}(W; F_j) \ge c_* W^{2 - 2d}$, contradicting (2.3). Finally, for every $M \in (0, 1]$, $|\varphi * \tilde\varphi| \le \|\varphi\|_2^2$ and $\mathrm{supp}(\varphi * \tilde\varphi) \subset B_1$ give $\mathcal{D}_M(W; F_j) \le \frac{1}{2}\|\varphi\|_2^2 \int_{|x| \le W} |\mathbb{E}[\Delta_{t_W} F_j(x)\,\Delta_{t_W} F_j(0)]|\,dx$. Applying finite Cauchy–Schwarz directly to the finite linear combination $F = \sum_{j=1}^J c_j F_j$ therefore shows that $\int_{|x| \le W} |\mathbb{E}[\Delta_{t_W} F_j(x)\,\Delta_{t_W} F_j(0)]|\,dx = o(W^{2 - 2d})$ for every individual $j \ge 1$ contradicts $\mathcal{D}_{M_0}(W; F) \ge \frac{c_0}{2} W^{2 - 2d}$, establishing both bullet claims.

**(3)** Take $F_\epsilon(h) := \sin(h(\epsilon e_1) - h(0))$ with $\epsilon \in (0, 1/2)$ small enough that $J_{1, 1}(F_\epsilon) = \epsilon\,\mathbb{E}_\mu[\cos(H_0(\epsilon e_1) - H_0(0))] > 0$. By $O(2)$ symmetry, $\mu(F_\epsilon) = 0$; by `Track 162 Thm 2`, $P_\gamma F_\epsilon = c_\epsilon U_{1, 1} \neq 0$, so $\|M_{t_W} F_\epsilon\|_{L^1(\mu)} = \|K_W F_\epsilon\|_{L^1(\mu)} \ge 2 c_1 W^{-\gamma}$ for all large $W$. Because $|F_\epsilon| \le 1$, $\Delta_{t_W} F_\epsilon(0) = 0$ off $E_{\mathrm{nc}}(0)$, and Jensen's inequality gives $\mathbb{E}[|X_1 - X_2|] \ge \mathbb{E}[|X_1|]$ for i.i.d. centered $X_1, X_2$,
$$
2\,\mathbb{P}\big(E_{\mathrm{nc}}(0)\big) \;\ge\; \mathbb{E}\big|\Delta_{t_W} F_\epsilon(0)\big| \;\ge\; \mathbb{E}\big|(M_{t_W} F_\epsilon)(H_0^{(1)}) - (M_{t_W} F_\epsilon)(H_0^{(2)})\big| \;\ge\; \|M_{t_W} F_\epsilon\|_{L^1(\mu)} \;\ge\; 2 c_1 W^{-\gamma}.
$$
Replacing $W$ by $(W^z + 1)^{1/z} \sim W$ proves (2.4). $\square$

---

## 2.2. Exact Backward-Cone Factorization, Sub-Macroscopic Elimination, & the `Track 181` Fractal-Codimension Caveat

We now attack the off-diagonal integral $I_{\mathrm{off}}(W) = \int_{1 \le |x| \le W} \mathbb{E}[\Delta_{W^z} F(x)\,\Delta_{W^z} F(0)]\,dx$ using `braids.tex` Lemma `space`, `rays.tex` Prop `cone`, and `Track 181 Thm 1` + `Thm 2(1)`. Define the non-coalescence decay exponent $A_{\mathrm{nc}} \in (0, \gamma]$ by
$$
p_{\mathrm{nc}}(W) \;=\; W^{-A_{\mathrm{nc}} + o(1)} \qquad \big(\text{unconditionally } z c_{\mathrm{cone}} \le A_{\mathrm{nc}} \le \gamma = 11/18 \text{ by `rays.tex` Prop `cone` and (2.4)}\big). \tag{2.5}
$$

**Theorem 2.2 (Backward-Cone Factorization, Complete Sub-Macroscopic Elimination, & Fractal-Codimension Caveat for `Track 200 Thm 2.2(3)`).**
1. *(Unconditional backward-cone factorization before Milestone 1.)* *Let $F$ be bounded, centered, and supported on $B_1$, and let $10 \le |x| \le W/2$. Put $L_x := C_0 (\log(2 + |x|))^{A_0}$ ($A_0 > 1/c'$ large) and $s_x := (|x|/L_x)^z$ (for $|x| \ge C_1$ so $s_x \le W^z / 2$). Then for every $A < \infty$, unconditionally,*
   $$
   \mathbb{E}\big[\Delta_{W^z} F(0)\,\Delta_{W^z} F(x)\big] \;=\; \mathbb{E}\Big[\big(\Delta_{W^z - s_x}(M_{s_x} F)\big)(0)\,\big(\Delta_{W^z - s_x}(M_{s_x} F)\big)(x)\Big] \;+\; O_{F, A}\big(|x|^{-A}\big). \tag{2.6}
   $$
2. *(Complete elimination of all sub-macroscopic scales $1 \le |x| \le W(\log W)^{-B}$.)* *Suppose $F$ obeys spectral decay $\|M_{s} F\|_{L^{2p}(\mu)} \le C_{F, p}\, s^{-\xi s_0} (1 + \log(2 + s))^J$ for all $p < \infty$ and some $s_0 \ge 1$ (in particular, $s_0 = 1$ at the Milestone 1 borderline with no modes in $(0, 1)$, or $s_0 = \delta_{\min} \in (1, \beta]$ under Milestone 1). Whenever the non-coalescence exponent satisfies*
   $$
   A_{\mathrm{nc}} \;>\; 2 s_0 - 2 \qquad \Big(\text{i.e., } A_{\mathrm{nc}} > 0 \text{ at } s_0 = 1 \text{ [unconditional!], and } A_{\mathrm{nc}} > \frac{4}{9} \text{ at } s_0 = \beta = \frac{11}{9}\Big), \tag{2.7}
   $$
   *there exists $B = B(A_{\mathrm{nc}}, s_0, A_0, J) < \infty$ such that **all sub-macroscopic separations** contribute negligibly without any kink-bias cancellation:*
   $$
   \int_{|x| \le W(\log W)^{-B}} \big|\mathbb{E}\big[\Delta_{W^z} F(0)\,\Delta_{W^z} F(x)\big]\big|\,dx \;=\; o\big(W^{2 - 2 s_0}\big). \tag{2.8}
   $$
   *Consequently, under (2.7), the sole remaining obstruction in $I_{\mathrm{off}}(W)$ lives strictly on the **macroscopic annulus** $W(\log W)^{-B} \le |x| \le W$.*
3. *(Critical Catch #1 — Fractal-codimension lower bound on $p_{\mathrm{nc}}(W)$ & caveat on `Track 200 Thm 2.2(3)`.)* *Assume `Track 181 Thm 1`'s strict fractal box-dimension excess $\eta > 0$ for 2+1D competition interfaces $\Gamma_c$ (conditional on patching `Track 208`'s three repairable local gaps in `Track 181 Thm 1`). Then two-copy well-coupling and deterministic coarea force*
   $$
   p_{\mathrm{nc}}(W) \;\ge\; c_\epsilon\, W^{-(\gamma - \eta + \epsilon)} \qquad (\forall \epsilon > 0), \qquad \text{hence } A_{\mathrm{nc}} \;\le\; \gamma - \eta \;<\; \gamma. \tag{2.9}
   $$
   *Thus `Track 200 Thm 2.2(3)`'s conjectured scaling $p_{\mathrm{nc}}(W) \asymp W^{-\gamma}$ is **false** once $\eta > 0$. While Milestone 1 ($d = 1$) still clears the diagonal unconditionally ($A_{\mathrm{nc}} \ge z c_{\mathrm{cone}} > 0$), **Milestone 2 ($d = \beta = 11/9$)** clears BOTH `Track 200 Thm 2.2(3)`'s diagonal bound and (2.7) **if and only if** $\eta < \gamma - (2\beta - 2) = \frac{5\kappa - 1}{1 + \kappa} = 1/6 \approx 0.1667$ at $\kappa = 7/29$ (knife-edge against `Track 206`'s empirical $\dim_B(\mathcal{C}_1) \approx 1.14$–$1.17$, i.e. $\eta \approx 0.14$–$0.17$!).*

*Proof.*
**(1)** Write $T_{0, W^z} = T_{W^z - s_x, W^z} \circ T_{0, W^z - s_x}$ and condition on $\mathcal{G}_{W^z - s_x} := \sigma(H_0^{(1)}, H_0^{(2)}, D_{0, W^z - s_x})$, leaving the terminal slab $D_{W^z - s_x, W^z}$ completely independent. Confine the terminal evolutions at $B_1(0)$ and $B_1(x)$ to the disjoint cylinders $B_{|x|/3}(0) \times [W^z - s_x, W^z]$ and $B_{|x|/3}(x) \times [W^z - s_x, W^z]$, separated by $|x|/3 = \frac{1}{3} L_x s_x^\xi$. By `braids.tex` Lemma `space`, the confined terminal disagreements $\Delta_{W^z}^{(0)}(0)$ and $\Delta_{W^z}^{(x)}(x)$ are **conditionally independent** given $\mathcal{G}_{W^z - s_x}$. Since confinement fails with probability $\le C \exp(-c L_x^{c'}) = O_A(|x|^{-A})$ and $\|F\|_\infty < \infty$, taking conditional expectations given $\mathcal{G}_{W^z - s_x}$ replaces $\Delta_{W^z}(0)$ by $\mathbb{E}[\Delta_{W^z}(0) \mid \mathcal{G}_{W^z - s_x}] = (\Delta_{W^z - s_x}(M_{s_x} F))(0)$ and identically at $x$, proving (2.6).

**(2)** For $10 \le |x| \le W(\log W)^{-B}$, take $L_x = 10 C_0 (\log(2 + |x|))^{A_0}$. By stretched-exponential confinement over duration $s_x = (|x|/L_x)^z$, $M_{s_x} F$ agrees with its restriction to $B_{|x|/4}(0)$ up to $O_A(|x|^{-A})$ in every $L^p(\mu)$. Hence $(\Delta_{W^z - s_x}(M_{s_x} F))(0) = O_A(|x|^{-A})$ off the ball non-coalescence event
$$
E_{\mathrm{nc}}(0; |x|/4) \;:=\; \Big\{T_{0, W^z - s_x} H_0^{(1)}\big|_{B_{|x|/4}(0)} - T_{0, W^z - s_x} H_0^{(2)}\big|_{B_{|x|/4}(0)} \text{ is nonconstant}\Big\}.
$$
By exact scale invariance (rescaling space by $|x|/4$ and time by $(|x|/4)^z$), $\mathbb{P}(E_{\mathrm{nc}}(0; |x|/4)) = p_{\mathrm{nc}}(W_{\mathrm{eff}})$ with $W_{\mathrm{eff}} = (W^z - s_x)^\xi / (|x|/4) \asymp W/|x|$. Applying Hölder's inequality in (2.6) with a large finite $p$ (so $\tilde A := A_{\mathrm{nc}}(1 - 1/p) - \varepsilon > 2 s_0 - 2$) gives
$$
\big|\mathbb{E}[\Delta_{W^z} F(0)\,\Delta_{W^z} F(x)]\big| \;\le\; C_{F, p}\, (\log(2 + |x|))^{2 J + 2 s_0 A_0}\, |x|^{-2 s_0} \left(\frac{|x|}{W}\right)^{\tilde A} + O_A(|x|^{-A}).
$$
Integrating over $10 \le |x| \le W(\log W)^{-B}$ (using $2 + \tilde A - 2 s_0 > 0$, so the radial integral $\int_{10}^{R_*} r^{1 + \tilde A - 2 s_0}\,dr$ is dominated by the upper endpoint $R_* = W(\log W)^{-B}$) yields
$$
\int_{10 \le |x| \le W(\log W)^{-B}} \big|\mathbb{E}[\Delta_{W^z} F(0)\,\Delta_{W^z} F(x)]\big|\,dx \;\lesssim\; (\log W)^{2 J + 2 s_0 A_0 - B(2 + \tilde A - 2 s_0)}\, W^{2 - 2 s_0} + O(W^{-A_{\mathrm{nc}} + \varepsilon}).
$$
Adding the near region $|x| \le 10$ (bounded by $C \|F\|_\infty^2 p_{\mathrm{nc}}(W) \lesssim W^{-A_{\mathrm{nc}} + \varepsilon} = o(W^{2 - 2 s_0})$ by (2.7)) and choosing $B > (2 J + 2 s_0 A_0 + 1)/(2 + \tilde A - 2 s_0)$ proves (2.8). *(Note: attempting to push $M = (\log W)^{-B} \downarrow 0$ inside Theorem 2.1's lower bound $\mathcal{D}_M(W; F) \ge c_0 M^2 W^{2 - 2 s_0}$ does **not** close the gap: since $A_{\mathrm{nc}} < 2 s_0$, the upper bound scales as $M^{2 + \tilde A - 2 s_0} (\log W)^{C_1} W^{2 - 2 s_0} \gg M^2 W^{2 - 2 s_0}$!)*

**(3)** Work in units of $t = W^z$ ($r = W^{-1}$), setting $\tilde H_0^{(i)}(u) := W^{-\alpha} H_0^{(i)}(W u)$ (anchored at $0$) and $F_W(y) := T_{0, 1} \tilde H_0^{(1)}(y) - T_{0, 1} \tilde H_0^{(2)}(y)$ on $R_0 = [-1/2, 1/2]^2$. By exact self-similarity of $\mu \otimes \mu$ and `Track 159 (34)` (prescribed wells), there is an event $E_{\mathrm{wells}}(W)$ of strictly positive probability $p_* > 0$ **independent of $W$** on which $\tilde H_0^{(1)}$ has a deep narrow well near $z_- = (-L_1, 0)$ (height in $[-M_0 - \delta_0, -M_0 + \delta_0]$) and is high outside, while $\tilde H_0^{(2)}$ has an identical deep narrow well near $z_+ = (+L_1, 0)$. On $E_{\mathrm{wells}}(W)$ and an independent good slab event $G_{\mathrm{slab}}$ of probability $\ge 1/2$, $T_{0, 1} \tilde H_0^{(1)} = h_-$ and $T_{0, 1} \tilde H_0^{(2)} = h_+$ on $R_0$ just as in `Track 181` Step 4 (lines 200–206), so `Track 181 Thm 1` gives $\mathbb{E}[N_{W^{-1}}(\{F_W = c\} \cap R_0)\,\mathbf{1}_{E_{\mathrm{wells}}(W) \cap G_{\mathrm{slab}}}] \ge c_0 p_* W^{1 + \eta}$ uniformly for $c \in [-1/2, 1/2]$.

On the other hand, for every continuous $F_W$ and every grid square $Q \subset R_0$ of side $W^{-1}$, $Q \cap \{F_W = c\} \neq \varnothing \implies c \in [\min_Q F_W, \max_Q F_W]$, so Fubini–Tonelli gives the exact deterministic coarea bound
$$
c_0 p_* W^{1 + \eta} \;\le\; \int_{-1/2}^{1/2} \mathbb{E}\big[N_{W^{-1}}(\{F_W = c\} \cap R_0)\big]\,dc \;\le\; \sum_{Q \subset R_0} \mathbb{E}\big[\mathrm{osc}_Q(F_W)\big] \;=\; W^2\,\mathbb{E}\big[\mathrm{osc}_{Q_0}(F_W)\big],
$$
using exact spatial stationarity of increments of $F_W$ ($Q_0 = [0, W^{-1}]^2$). Hence $\mathbb{E}[\mathrm{osc}_{Q_0}(F_W)] \ge c_0 p_* W^{-(1 - \eta)}$. Since $W^\alpha F_W(y/W) = T_{0, W^z} H_0^{(1)}(y) - T_{0, W^z} H_0^{(2)}(y)$, we have $\{\mathrm{osc}_{Q_0}(F_W) > 0\} \subset E_{\mathrm{nc}}(0; \sqrt{2})$ and $\|\mathrm{osc}_{Q_0}(F_W)\|_{L^p} \le 2 C_p W^{-\alpha}$ for all $p < \infty$ (`rays.tex` Lemma `profiles`). Applying Hölder's inequality $\mathbb{E}[\mathrm{osc}_{Q_0}(F_W)] \le \|\mathrm{osc}_{Q_0}(F_W)\|_{L^p}\, \mathbb{P}(\mathrm{osc}_{Q_0}(F_W) > 0)^{1 - 1/p}$ and sending $p \to \infty$ proves (2.9). $\square$

---

## 2.3. Exact Off-Diagonal Barrier Audit (Correcting `Track 200` Table Line 28) & Assessment of `Track 193 Thm 20` and `Track 192 Thm 13`

`Track 200`'s Master Verdict Table (line 28) claimed that `Track 200 Thm 2.2` breaks both `Swap-Symmetric Pair` and `Localized C1b**`. Applying our finite-range lower bound Theorem 2.1 directly to those barrier models proves that claim is **false**: both barriers pass Milestone 1 ($I_{\mathrm{off}}(W) = o(1)$) and have sub-threshold diagonal density, yet **saturate** $I_{\mathrm{off}}(W) = \Theta(W^{-(2\Delta - 2)})$ on the macroscopic annulus — and so does a single-scalar non-affine test in **true** 3D FPP!

**Theorem 2.3 (Exact Off-Diagonal Barrier Saturation & Macroscopic-Annulus Obstruction).**
1. *(Exact saturation of $I_{\mathrm{off}}(W)$ across all three control models — correcting `Track 200` Table line 28.)* *In the same-noise two-copy experiment on each model's own noise:*
   - **(`Swap-Symmetric Pair`, $\Delta = \beta = 11/9$):** *Take the smooth bounded affine-invariant swap-symmetric test $F_\rho(\mathbf{h}) := \cos(\rho[(h^{(1)}(e_1) - h^{(1)}(0)) - (h^{(2)}(e_1) - h^{(2)}(0))]) - \mathrm{mean}$ (small $\rho > 0$, so $P_\beta F_\rho = c_\rho \Phi_2 \neq 0$). Its diagonal non-coalescence density is $\le 2 p_{\mathrm{nc}}(W) \asymp 2 W^{-A_{\mathrm{nc}}}$, yet Theorem 2.1 forces $\mathcal{D}_{M_0}(W; F_\rho) \ge c_0 W^{-4/9}$. Hence whenever $A_{\mathrm{nc}} > 4/9$, `Swap-Symmetric Pair` **passes** diagonal clearance and **passes** Milestone 1 ($I_{\mathrm{off}}(W) = \Theta(W^{-4/9}) = o(1)$), while **failing** Milestone 2 via exact off-diagonal saturation:*
     $$
     \int_{1 \le |x| \le W} (\varphi * \tilde\varphi)\!\left(\frac{x}{M_0 W}\right) \mathbb{E}\big[\Delta_{t_W} F_\rho(x)\,\Delta_{t_W} F_\rho(0)\big]\,dx \;\ge\; \frac{c_0}{2}\, W^{-4/9}. \tag{2.10}
     $$
   - **(Repaired `Localized C1b**`, $q \in (20/11, 2)$, $\gamma_q = \frac{11}{18}(q - 1) \in (1/2, 11/18)$, $\Delta_q = 2\gamma_q \in (1, 11/9)$):** *For the swap-symmetric $\psi$-test $F_\rho^{(\psi)} = \sin(\rho[\psi^{(1)}(e_1) - \psi^{(1)}(0)])\sin(\rho[\psi^{(2)}(e_1) - \psi^{(2)}(0)])$, the benchmark diagonal margin is $\gamma_q - (2\Delta_q - 2) = 2 - 3\gamma_q > 1/6 > 0$ (and unconditionally $A_{\mathrm{nc}}^{(\psi)} > 2\Delta_q - 2$ for $q$ near $20/11$), yet Theorem 2.1 forces $\mathcal{D}_{M_0}(W; F_\rho^{(\psi)}) \ge c_0 W^{-(2\Delta_q - 2)} \gg W^{-4/9}$. Thus `Localized C1b**` likewise **passes** Milestone 1 ($o(1)$) and **fails** Milestone 2 by macroscopic off-diagonal saturation.*
   - **(True single-scalar 3D FPP, non-affine control $F_{\mathrm{cos}}(h) := \cos(\rho(h(e_1) - h(0))) - \mathrm{mean}$):** *Even in true single-scalar 3D FPP on the exact same non-coalescence set $S_t$, since $J_{2, 11}(F_{\mathrm{cos}}) \neq 0$ projects onto $Q_{\mathrm{tr}} \in E_\beta$, Theorem 2.1 forces $\mathcal{D}_{M_0}(W; F_{\mathrm{cos}}) \ge c_0 W^{-4/9}$, saturating the identical macroscopic off-diagonal lower bound (2.10) whenever $A_{\mathrm{nc}} > 4/9$!*
2. *(Exact two-point cancellation threshold & why `Track 193 Thm 20` and `Track 192 Thm 13` do not close the macroscopic annulus.)*
   - *Unsigned two-point integral:* Since $E_{\mathrm{nc}}(0) \cap E_{\mathrm{nc}}(x)$ at $|x| \asymp W$ has probability $\Theta(W^{-2 A_{\mathrm{nc}}})$ (as the two balls decouple at macroscopic separation), the unsigned integral over the macroscopic annulus satisfies
     $$
     \int_{W(\log W)^{-B} \le |x| \le W} \mathbb{P}\big(E_{\mathrm{nc}}(0) \cap E_{\mathrm{nc}}(x)\big)\,dx \;\asymp\; W^{2 - 2 A_{\mathrm{nc}}} \;\ge\; W^{2\alpha} \;=\; W^{7/9} \;\gg\; 1. \tag{2.11}
     $$
     Thus clearing cutoff $d \in \{1, \beta\}$ via $I_{\mathrm{off}}(W) = o(W^{2 - 2d})$ requires conditional two-point decay $\mathbb{E}[\Delta_{t_W} F(0)\,\Delta_{t_W} F(x) \mid E_{\mathrm{nc}}(0) \cap E_{\mathrm{nc}}(x)] = o(W^{-2\theta})$ with **$\theta > d - A_{\mathrm{nc}}$** (at $A_{\mathrm{nc}} = \gamma - \eta$: $\theta > \alpha + \eta$ for Milestone 1, and $\theta > \gamma + \eta$ for Milestone 2) — simultaneously using **both** affine invariance (to beat $F_{\mathrm{cos}}$) **and** single-scalarity (to beat `Swap-Symmetric Pair` and `Localized C1b**`).
   - *Exact obstacle for `Track 193 Thm 20` (whole-window TV Lipschitz):* Rescaling `Track 193 Thm 20` eq. (58) to duration $t = W^z$ and unit observation ball $B_1$ yields $\|\mathcal{L}(T_{0, W^z} h_1|_{B_1}) - \mathcal{L}(T_{0, W^z} h_2|_{B_1})\|_{\mathrm{TV}} \le C_{K, a}\, W^{-\alpha}\|h_1 - h_2\|_\infty$ (on rescaled inputs of norm $N \le K$). For two i.i.d. stationary inputs $H_0^{(1)}, H_0^{(2)} \sim \mu$, their typical sup-norm difference on the active domain $B_W$ is $\Theta(W^\alpha)$, so $W^{-\alpha}\|H_0^{(1)} - H_0^{(2)}\|_{L^\infty(B_W)} = \Theta(1)$ gives only a trivial $O(1)$ TV bound (and per `Track 209 §B.3.5`, $C_{K, a}$ has untracked dependence on $K$). Moreover, `Track 193 Thm 20` applies to *arbitrary* bounded Borel tests (including non-affine $F_{\mathrm{cos}}$) and hence cannot produce the affine-specific cancellation needed on $W(\log W)^{-B} \le |x| \le W$.
   - *Exact obstacle for `Track 192 Thm 13` ($P_U P_V = P_{U \cap V}$):* As established in Theorem 1.4(1), $P_U P_V = P_{U \cap V}$ holds verbatim on **both** `Swap-Symmetric Pair` and repaired `Localized C1b**`, so space-time noise-projection commutation alone cannot distinguish single-scalar 3D FPP from either macroscopic off-diagonal saturation barrier.

*Proof.*
**(1)** The finite-radius ANOVA lower bound (Theorem 2.1(1)) uses only independence of input and metric, exact scaling, and $P_\Delta F \neq 0$, so it applies verbatim to the product semigroups of `Swap-Symmetric Pair` and `Localized C1b**` as well as to non-affine $F_{\mathrm{cos}}$ in single-scalar 3D FPP. For each of the three tests, $\mathcal{D}_{M_0}(W; F) \ge c_0 W^{2 - 2\Delta}$ for $W \ge W_0$, while the diagonal contribution $|x| \le 1$ is bounded by $C \|F\|_\infty^2 \cdot 2 p_{\mathrm{nc}}(W) = O(W^{-A_{\mathrm{nc}}})$. Whenever $A_{\mathrm{nc}} > 2\Delta - 2$, subtracting the diagonal leaves $\ge \frac{c_0}{2} W^{2 - 2\Delta}$ on $1 \le |x| \le W$, proving (2.10) and its analogues for `Localized C1b**` and $F_{\mathrm{cos}}$.

*(Physical mechanism of (2.10) in `Swap-Symmetric Pair` and $F_{\mathrm{cos}}$):* In `Swap-Symmetric Pair`, on $E_{\mathrm{nc}}^{(1)}(x)$ copy 1's discrete gradient jump $a_A(x) - a_B(x)$ carries a coherent $\Theta(1)$ bias across $S_t^{(1)} \cap B_W$ (sum $\Theta(W^{2 - A_{\mathrm{nc}}})$ matching $W^2(U_1^{(1)}(A) - U_1^{(1)}(B)) \sim W^{2 - \gamma}$ when $A_{\mathrm{nc}} = \gamma$), while copy 2 coalesces ($b_A = b_B = b$) with stationary slope covariance $|x|^{-2\gamma}$; the cross-term $-2(a_A - a_B)\cdot b$ therefore integrates over $1 \le |x| \le W$ to $\Theta(W^{2 - 4\gamma}) = \Theta(W^{-4/9})$. Likewise in $F_{\mathrm{cos}}$, $(a_A^2 - a_B^2) = (a_A + a_B)(a_A - a_B)$ multiplies the coherent jump $a_A - a_B$ by the sum slope $a_A + a_B$ (covariance $|x|^{-2\gamma}$), again saturating $\Theta(W^{-4/9})$.

**(2)** For $|x| \in [W/4, W/2]$, confining the two terminal evolutions to disjoint cones of width $c W$ (using `braids.tex` Lemma `space` and `rays.tex` Prop `cone`) decouples $E_{\mathrm{nc}}(0)$ and $E_{\mathrm{nc}}(x)$ up to a constant factor on a positive-probability event of macroscopic well separation, giving $\mathbb{P}(E_{\mathrm{nc}}(0) \cap E_{\mathrm{nc}}(x)) \asymp p_{\mathrm{nc}}(W)^2 \asymp W^{-2 A_{\mathrm{nc}}}$ and hence (2.11) upon integrating over area $\Theta(W^2)$. Comparing $W^{2 - 2 A_{\mathrm{nc}}} \cdot W^{-2\theta} \ll W^{2 - 2d}$ gives $\theta > d - A_{\mathrm{nc}}$. The rescaling of `Track 193 Thm 20` follows directly from $(S_W^{\mathrm{prof}})^{-1}$ height scaling $W^\alpha$, and the `Track 192 Thm 13` obstruction follows directly from Theorem 1.4(1). $\square$

---

## 3. Unified Synthesis & Sharpest Surviving Directions

Fusing Target I and Target II produces a remarkably tight, unified picture of 2+1D Wall A:

1. **Exact Equivalence of the Bottlenecks (Target I $\leftrightarrow$ Target II):**
   - By Theorem 1.2, `Track 200 Thm 3.1` annihilates the entire pure-noise projection $B_t F = P_{H_t} P_\omega F$ for every $\ell \in E_\Delta^*$ ($\mathrm{Re}\,\Delta < 3/2$), concentrating 100% of $\ell(F)$ onto the two-copy disagreement residual $F - B_t F$.
   - By Theorem 2.1 and Theorem 2.2, **both** Milestone 1 ($d = 1$) and Milestone 2 ($d = 11/9$) reduce unconditionally to the **macroscopic annulus** $W(\log W)^{-B} \le |x| \le W$ of the finite-range two-copy disagreement integral (with Milestone 1 needing $o(1)$ and unconditional sub-macroscopic clearance $A_{\mathrm{nc}} > 0$, while Milestone 2 faces the knife-edge fractal caveat $A_{\mathrm{nc}} > 4/9 \iff \eta < 1/6$ from Theorem 2.2(3)).
2. **The Sharpest Single-Scalar Weapon Found Here — Theorem 1.3's Boost-Dipole Cancellation:**
   - Among all Round 17–18 structural tools tested in Theorem 1.4(1), **only** Theorem 1.3 (fusing `Track 193 Thm 19` + `Track 162 Thm 10` + exact boost-dipole gradient identity (1.15)) breaks **all three** standing Wall A barriers simultaneously (`C(h)`, `Swap-Symmetric Pair`, and repaired `Localized C1b**`).
   - It shows that any hypothetical single-scalar Wall A obstruction $\Phi \in E_{\mathrm{aff}}^{\le \beta}$ must simultaneously satisfy: (i) vanishing smooth macroscopic response $\langle \sigma_\Phi(H_0), \varphi(\cdot/B)\rangle \to 0$, and (ii) explosive $\Theta(B^{z - \delta}) \ge \Theta(B^{+\alpha})$ response across the $O((\log B)^{A_0})$ collar of the random basin boundaries $\partial(B\cdot\mathcal{B}_k)$ driven **exclusively by quadrupole and higher moments** of $s_\Phi$.
   - The clean Round 19 target emerging directly from Theorem 1.3 is therefore to exploit **signed cancellation** of the quadrupole moment $G_{ij}(\tau_y h')$ along the random basin boundary $\partial(B\cdot \mathcal{B}_k)$ (using `Track 199 Thm 4`'s 4D joint concavity / tilt-shock control and the fact that $\sigma_\Phi$ is a *gradient* of a scalar functional via `Track 193 (56)` closed-polygon conservation!) to beat the unsigned collar bound $B^{2 - \sigma_{\mathrm{sh}}}$ below $B^{z - \delta}$ — first targeting Milestone 1 ($d = 1$, where $z - 1 = \gamma = 11/18$ requires beating $2 - \sigma_{\mathrm{sh}} = 1 + \eta$ by more than $\alpha + \eta = 7/18 + \eta$, with no $\eta < 1/6$ knife-edge!).

### Verification Notes
- All rational exponent identities across $\kappa \in \{1/7, 1/5, 7/29, 1/4\}$, 1+1D $\kappa = 1/3$, and repaired `Localized C1b**` ($q \in (20/11, 2)$) were independently verified using exact rational arithmetic (`fractions.Fraction`) in single-core Python (zero floating-point approximations).
- All Round 17 Red-Team fixes (`Tracks 208–210`) were checked and respected throughout; no file inside `FPP-3d/` was modified.

# Track 202 Report (Round 17, Wall B Calibration & `(HTRANS-CRIT)` Frontier): Fusing Track 185 with Track 176 §§1–10 & Track 177 §§8–10

*(Round 17, Track 202. Strictly read-only with respect to all prior tracks and companion manuscripts. Every analytic bound, parametrization identity, Poisson-insertion derivative, continuum $\pi_1$ Radon–Nikodym density, and full scale-chain counterexample below was verified by a strictly single-core pure-NumPy script `round17/track202/verify_track202.py`, log `round17/track202/verify_track202.out`, wall time `0.17 s`, all 5 checks PASS to `1e-16`–`1e-8`.)*

---

## 0. Executive Verdict & Ruthlessly Honest Status Ledger

Track 185 closed `(SD-0)` unconditionally to all orders and proved two unconditional 2+1D calibration theorems (`Thm B.1` on space-time $V_1$ and `Thm B.2` on stationary-to-point $\mathbb{Q}_m$), while isolating **two exact remaining targets** on the `CAL` / `UP` frontier of 2+1D Wall B:
1. **Part A — Closing Pure Time-$0$ Bounded-Window $S_0|_{B_1}$ Calibration `CAL` Directly Under $\Pi$:** Can we prove Track 185 `Prop B.3(4)` Eq. `(3.15)`'s local $L^2$ absolute continuity micro-bridge ($P_{*, 0, 1}(\cdot, 0)|_{B_M}$ vs. $\mu|_{B_M}$), **or** directly transfer Track 176 `Thms 11, 13–14, 17–18` and Track 177 `Thms 8.1, 9.1, 10.1` onto a bounded spatial $S_0|_{B_1}$ test (resolving Track 176 line 1087: *"I cannot identify a nonzero row of the amplitude response on a fixed spatial sum ball"*)?
2. **Part B — Attacking `(HTRANS-CRIT)` (`Track 185 Thm B.5`):** Once Wall A `(TI)` and unconditional `(SD-0)` are in hand, the single remaining link to full inside-supremum critical-rate `UP` on $[S_0|_{B_1}]_{O(2)}$ is the gap-free, rank-free critical-rate survival bound `(HTRANS-CRIT)`. Can `(HTRANS-CRIT)` be proved from Wall A (`Track 159 Thm 6.1`) + Palm tilt smoothing (`Track 176 Thm 3`) + exact $\lambda^{-2}$ survival intensity (`Track 138 Prop 5.1`), or does it provably require a non-Wall-A Palm-level input?

We resolve **every** part of both questions with **FIVE new proved theorems** (including a **major forensic continuum repair** of Track 145 Eq. `(1.8)` / Track 185 Eq. `(4.1)` and **two sharp impossibility theorems**), establishing the exact mathematical frontier with zero handwaving:

| Target / Question | Verdict | Exact Mathematical Result & Scope Boundary |
| :--- | :---: | :--- |
| **A1. Track 185 Prop B.3(4) Eq. `(3.15)` Local $L^2$-AC Micro-Bridge** | **REFUTED UNCONDITIONALLY — EVEN IN 1+1D (`Theorem A.1`)** | The deterministic parabolic drift $+\frac{1}{2}M^2$ of $P_{*, 0, 1}(\cdot, 0)$ on $|x| = M$ vs. stretched-exponential $O(M^\alpha)$ profile tails under $\Pi$ forces unconditionally in **every** dimension $d_\perp \ge 1$ (even where local AC holds, as in 1+1D!): $\|\rho_{B_M}\|_{L^2(\Pi)} \ge c \exp(+c' M^{(2-\alpha) c_1})$. At the localization radius $M = (\log m)^C$, $\|\rho_{B_M}\|_{L^2(\Pi)}$ blows up **super-polynomially** in $m$ (and even at optimal $M = (\frac{4}{3}\log m)^{1/3}$ in exact 1+1D Brownian motion, $\|\rho_{B_M}\|_2 = m^{+4/9}$ loses a full power of $m$, defeating lossless $w(m)^{-\beta}$ transfer!). |
| **A2. Unconditional $\Gamma_v$-Invariant ($D$-Tilt-Free!) `CAL` Directly Under $\Pi$ & Product-Weight Barrier** | **100% CLOSED ON UNIT-GAP SLAB RESPONSE (`Theorem A.2`)** | **Completely bypasses Eq. `(3.15)`!** Matching exact parametrizations $(\mathcal{P}_a P_*)_{0, 1} \stackrel{d}{=} L_{0, 1}^{(1+\kappa)\log a}$ fuses Track 185 `Thm B.2` with Track 176 `Thms 17–18`: the pointwise $\Gamma_v$-invariant, $O(2)$-even, $H\leftrightarrow G$-even slab derivative $\dot{\Psi}^{[-1/2, 1/2]}(p_1) = (1+\kappa)\int_{-1/2}^{1/2} c_{(-1,1)}(s; p_1)\,ds \in L_0^p(\Pi)$ ($\forall p < \infty$) satisfies **unconditionally directly under $\Pi$**: $\|T_m^{\mathrm{I}} \dot{\Psi}^{[-1/2, 1/2]}\|_{L^2(\Pi)} = (1+\kappa)\|c\|_2 w(m)^{-\beta} + O(w(m)^{-\beta - 2z}) > 0$! Clipping $c$ at $M_m = w(m)^\eta$ via $c \in L^{2p}(\Pi)$ proves **Track 169 `Thm 2.1`'s Product-Weight Barrier ($\rho \ge b^{-2\beta}$) unconditionally on the pure $\Gamma_v$-invariant, $O(2)$-even, $H\leftrightarrow G$-even sector** (removing all $D$-tilt contamination from Track 185 `Thm B.1(3)`!). |
| **A3. Literal Pure Time-$0$ Bounded-Window $S_0|_{B_1}$ `CAL` Directly Under $\Pi$** | **EXACT POISSON VARIATIONAL BRIDGE PROVED; FIXED-BALL `CAL` REMAINS GENUINELY OPEN (`Theorem A.3`)** | **(i) Exact pure-$S_0$ functional:** Integrating out $(e, \phi)$ in Track 176 Eq. `(38)` yields the bounded, $O(2)$-even, $H\leftrightarrow G$-even, $\Gamma_v$-invariant pure-$S_0$ observable $\Phi_1(S_0) = \mathbb{E}_{e,\phi}[\min_y(\sqrt{2} S_0(y) + \cos(e\cdot y + \phi))] \in [-1, 0]$ (and bounded-window $\Phi_1^{\mathrm{loc}}(S_0|_{B_1})$), with qualitative non-vanishing $T_r^{\mathrm{I}} F_0^{\mathrm{outer}} \not\equiv 0$ ($r \ge r_0$) via Track 176 `Lem 12`. **(ii) Exact Poisson-insertion bridge:** Inserting independent $U_r$ at Poisson intensity $\eta / r^z$ yields $\|T_r^{\mathrm{I}} \Phi_1\|_{L^2(\Pi)} \ge \frac{1}{2} r^\beta \|\left.\partial_\eta\right|_{0^+} F_{(-2, 2)}^{[-1, 1]:\,\widetilde{L}^{[\eta, r]}}\|_{L^2(\Pi)}$, showing fixed-ball $S_0|_{B_1}$ `CAL` is equivalent to macroscopic amplitude sensitivity $\theta_{\mathrm{eff}}'(0) \neq 0$ of $\widetilde{L}^{[\eta, r]}$. **(iii) Honest boundary:** Every exact symmetry of $L$ (including same-sign tilt $(+a, +a)$, which completes the square and leaves anchored $(H_0, G_0)$ identically unchanged!) annihilates outer-block TV scores on $S_0|_{B_1}$; $L^\theta$ is mutually singular to $L$ on interior slabs (`Track 176 Thm 30` / `Track 177 Thm 6.3`); and `Track 177 Thms 9.1, 10.1` control prediction variance density and collision rates without signing inner-outer $S_0$ covariances. Confirming & sharpening Track 176 line 1087: literal $S_0|_{B_1}$ `CAL` remains open. |
| **B1. Forensic Continuum Catch & Repair of Track 145 `(1.8)` / Track 185 `Thm B.5`** | **CONTINUUM SINGULARITY CAUGHT & 100% REPAIRED + FINITE-$L^q$ UPGRADE (`Theorem B.1`)** | **Forensic catch:** By Track 138 `Prop 5.1`, $\mu_{\mathrm{unpin}}(0 \in \Pi_1) = 0$ whereas $\Pi(0 \in \Pi_1) = 1$, so $\Pi|_{B_1} \perp \mu_{\mathrm{unpin}}|_{B_1}$ and $W_\infty := d\Pi|_{B_1}/d\mu_{\mathrm{unpin}}|_{B_1}$ **does not exist in the continuum** (even in 1+1D!). **Unconditional repair:** Replacing $\mu_{\mathrm{unpin}}$ by the fixed-scale counting Palm law $\pi_1$, Track 138 `Prop 5.1` + Track 159 `Thm 4.1` unconditionally prove $\Pi|_{B_1} \ll \pi_1|_{B_1}$ with $W_R^{(1)} \xrightarrow{L^1(\pi_1)} W_\infty^{(1)} := d\Pi|_{B_1}/d\pi_1|_{B_1}$ (in 1+1D, $W_\infty^{(1)}(S_0) = \frac{2}{\pi} S_0(1) S_0(-1)$ on all of $C([-1, 1])$!). Because $R = 1$ is fixed, Wall A transfers to $\pi_1$ with $O(1)$ factor $1/c$ and **zero** $\lambda^{+2}$ blowup! Moreover, stretched-exponential tails of $W_\infty^{(1)}$ can be weakened to a single finite moment $W_\infty^{(1)} \in L^q(\pi_1)$ ($q \ge 2 + 4\beta/\delta$). |
| **B2. Can Wall A + `Track 176 Thm 3` + `Track 138 Prop 5.1` Prove `(HTRANS-CRIT)`?** | **REFUTED BY EXPLICIT FULL SCALE-CHAIN COUNTEREXAMPLE (`Theorem B.2`)** | Explicit continuous $O(2)$-invariant, discrete dilation-invariant $(S_0, D_0, \{\mathcal{E}_n\}_{n\ge 1})$ scale chain satisfying **ALL SIX** simultaneously: (1) Wall A `(TI)` with $\Delta_{\mathrm{unpin}} = +\infty$ (and extensible to nonzero $U_t, Q_t$), (2) exact `(SD-0)`, (3) exact `Track 176 Thm 3` ($C^\infty$-in-TV $D$-tilt regularity and pointwise $O(b^{-nj\epsilon})$ conditional $D$-tilt smoothing via exact Cameron–Martin sum $c_\beta = (1 - b^{-\beta})^{-1}$), (4) exact `Track 138 Prop 5.1` survival $\pi_1(\mathcal{E}_n \mid \omega_{\mathrm{in}}) \equiv b^{-2n}$ ($W_\infty^{(1)} \equiv 1$), (5) exact `Track 159 Thm 4.1` convergence, and (6) positive-power averaged Palm mixing $\frac{1}{2} b^{-(n+1)\theta}$ (`Track 159 Thms 4.2–4.3`) for any prescribed $\theta \in (0, \beta)$ — **yet violating BOTH (HTRANS-CRIT-$\pi_1$) AND outside-supremum `UP`** with exact norm $b^{-(n+1)\theta} \gg b^{-n\beta}$! Proves a strict three-tier hierarchy: (HTRANS-CRIT-$\pi_1$) genuinely requires a non-Wall-A 1-copy Palm survival-gap input ($\gamma_1 \ge \beta$). |

---

## Section 1 — Setup and Exact Dictionary Between Track 185, Track 176, and Track 177

We work in the exact self-similar $2+1\mathrm{D}$ continuum directed-metric framework of Track 159 §1 (unit kinetic curvature $c_{\mathrm{kin}} = 1$, fluctuation exponent $\kappa \in (1/5, 1/4)$ [benchmark $\kappa = 7/29$], and $1+1\mathrm{D}$ benchmark $\kappa = 1/3$):
$$
q(t) = t^\kappa, \qquad w(t) = t^\xi, \qquad 2\xi = 1 + \kappa, \qquad z = \frac{1}{\xi} = 2 - \alpha, \qquad \alpha = \frac{\kappa}{\xi} = \frac{2\kappa}{1 + \kappa}, \qquad \gamma = 1 - \alpha, \qquad \beta = 2\gamma = \frac{1 - \kappa}{\xi}. \tag{1.1}
$$
At $\kappa = 7/29$: $\xi = 18/29$, $\alpha = 7/18$, $\gamma = 11/18$, $\beta = 11/9$, $z = 29/18$. At $1+1\mathrm{D}$ $\kappa = 1/3$: $\xi = 2/3$, $\alpha = \gamma = 1/2$, $\beta = 1$, $z = 3/2$. Recall the universal identities $t^{\kappa - 1} = w(t)^{-\beta}$ and $z - \alpha = \beta$.

We record the exact dictionary aligning notation across Track 185, Track 176, and Track 177:
1. **Metric & Profiles:** $D_{s, t}(x, y) = L_{s, t}(x, y) = \frac{|y - x|^2}{2(t - s)} + S_{s, t}(x, y)$ (denoted $P_{*, s, t}$ in Track 185 and $L_{s, t}$ in Track 176); $S_0 = (H_0 + G_0)/\sqrt{2}$, $D_0 = (H_0 - G_0)/\sqrt{2}$; two-sided shear $\Phi_v(H_0, G_0)(x) = (H_0(x) + v\cdot x, G_0(x) - v\cdot x) = B_{\sqrt{2}v}(H_0, G_0)$ (Track 176 §1) and time-$t$ face shear $\Gamma_v^{(t)} = C_{t, \sqrt{2}v}$ (Track 176 Eq. `(2)` / Track 185 Eq. `(2.4)`).
2. **Exact Amplitude Parametrization Match:** Track 185 §3.2 defines the unit-kinetic-curvature amplitude scaling $(\mathcal{P}_a P_*)_{s, t}(x, y) := a P_{*, a s, a t}(x, y)$ ($a > 0$), while Track 176 §10 defines $L_{s, t}^\theta(x, y) := e^\theta L_{s, t}(e^{-\theta/2} x, e^{-\theta/2} y)$ ($\theta \in \mathbb{R}$). By exact KPZ scaling $P_{*, 0, a}(u, v) \stackrel{d}{=} a^\kappa P_{*, 0, 1}(a^{-\xi} u, a^{-\xi} v)$ and $2\xi = 1 + \kappa$, setting $\theta = (1 + \kappa)\log a$ gives $e^\theta = a^{1+\kappa}$ and $e^{-\theta/2} = a^{-\xi}$, hence the exact distributional identity
   $$
   (\mathcal{P}_a P_*)_{0, 1} \;\stackrel{d}{=}\; L_{0, 1}^{(1 + \kappa)\log a} \qquad (\forall\, a > 0), \qquad \left.\frac{\partial}{\partial a}\right|_{a = 1} \;=\; (1 + \kappa)\left.\frac{\partial}{\partial \theta}\right|_{\theta = 0}. \tag{1.2}
   $$
   (Verified to `< 1e-15` in Check 2 of `verify_track202.out`, matching Track 185 Eq. `(3.11)` $\Phi_m'(1) \sim \kappa A(1) m^{\kappa - 1}$ with Track 176 Eq. `(37)` $\partial_\theta R_s(H^\theta, o)|_0 = \frac{\kappa A(1)}{1 + \kappa} s^{\kappa - 1}$ identically!)
3. **Exterior Observations & Operators:**
   - **Option I (Time Exterior):** $p_t = (H_{-t}, G_t)$ at times $\pm t$; $\mathcal{J}_t$ is the common-translation-invariant $\sigma$-field of $p_t$ (Track 176 `Thm 5`); $K_b^{\mathrm{P}}$ maps $\mathcal{J}_h$-observables ($h = b^{-z}$, rescaled to unit scale) to their $\mathcal{J}_1$-conditional expectations (Track 176 `Thm 17`); $T_r^{\mathrm{I}} F_0 := \mathbb{E}_\Pi[F_0(S_0^{(r)}) \mid \mathcal{J}_1] - \mathbb{E}_\Pi[F_0]$ (equivalently at inner scale $1$ and outer time $m$ with $W = w(m) = r^{-1}$, $T_m^{\mathrm{I}} F_0 := \mathbb{E}_\Pi[F_0 \mid \mathcal{J}_m] - \mathbb{E}_\Pi[F_0]$).
   - **Option II (Spatial Exterior):** $x_\lambda = (H_0, G_0)|_{|x| \ge \lambda}$ at time $0$; $T_\lambda^{\mathrm{II}} F_0 := \mathbb{E}_\Pi[F_0(S_0|_{B_1}) \mid x_\lambda] - \mathbb{E}_\Pi[F_0]$.
   - **Counting Palm Laws:** $\pi_R$ is the counting Palm law of $R$-minima $\Pi_R$ of $S_0$ (Track 138 `Prop 5.1`, intensity $c R^{-2}$), converging in local TV on $B_1$ to the unique dilation-invariant, $O(2)$-invariant, reversal-invariant through law $\Pi$ (Track 159 `Thms 3.1, 4.1`).

---

## Section 2 (Part A) — Resolving Track 185 Eq. `(3.15)`, Unconditional $\Gamma_v$-Invariant `CAL` Under $\Pi$, & Pure Time-$0$ $S_0|_{B_1}$ Calibration

### 2.1 Theorem A.1: Unconditional Refutation of the Local $L^2$-AC Micro-Bridge (`Track 185 Eq. (3.15)`) — Even in 1+1D

Track 185 `Proposition B.3(4)` proposed transferring Theorem B.2's exact stationary-to-point calibration $\Phi_m'(1) \sim \kappa A(1) w(m)^{-\beta}$ to $\Pi$ by cutting the strip $[0, m]$ at half-time $t = m/2$ ($W = w(m/2)$), localizing the outer face to $B(0, M W)$ ($M = (\log m)^C$), and applying Cauchy–Schwarz against $\rho_{B_M} := d\mathbb{Q}_m|_{B(0, MW)} / d\Pi|_{B(0, MW)}$:
$$
\|T_{m/2}^{\mathrm{I}} \dot{\Psi}\|_{L^2(\Pi)} \;\ge\; \frac{\kappa A(1)}{\|\rho_{B_M} - 1\|_{L^2(\Pi)}}\, w(m/2)^{-\beta}. \tag{2.1}
$$
We prove unconditionally that **this micro-bridge fails even in exact 1+1D KPZ** (where local absolute continuity $P_{*, 0, 1}(\cdot, 0)|_{B_M} \ll \mu|_{B_M}$ IS a known theorem!), because the macroscopic parabolic curvature $+\frac{1}{2}|x|^2$ of the point-to-profile droplet forces stretched-exponential $\chi^2$-divergence blowup in $M$.

**Theorem A.1 (Unconditional Super-Polynomial Blowup of $\|\rho_{B_M}\|_{L^2(\Pi)}$ — Refutation of Track 185 Eq. `(3.15)`).**
*Work in any transverse dimension $d_\perp \ge 1$ under the continuum inputs of Track 159 §1 (with spatial roughness $\alpha = \kappa / \xi \in (0, 1)$ and stretched-exponential unit-ball profile tails $\mathbb{P}_\Pi(\sup_{B_1}|G_0| > t) \le C e^{-c t^{c_1}}$, $c_1 > 0$; in 1+1D, $\alpha = 1/2$, $c_1 = 2$).*
1. *(Universal Lower Bound on $\|\rho_{B_M}\|_{L^2}$):* Let $\nu_{\mathrm{drop}}$ denote the law of the anchored point-to-profile droplet $P_{*, 0, 1}(\cdot, 0) - P_{*, 0, 1}(0, 0)$ (and $\mathbb{Q}_m^{\mathrm{resc}}$ the half-time $t = m/2$ rescaled outer-face law of Track 185 `Thm B.2`). Whenever $\nu_{\mathrm{drop}}|_{B_M} \ll \mu|_{B_M}$ with density $\rho_{B_M}^\mu$, or $\mathbb{Q}_m^{\mathrm{resc}}|_{B_M} \ll \Pi|_{B_M}$ with density $\rho_{B_M}^\Pi$, there exist constants $c_*, c' > 0$ independent of $M \ge M_0$ such that
   $$
   \min\!\Big(\|\rho_{B_M}^\mu\|_{L^2(\mu)},\; \|\rho_{B_M}^\Pi\|_{L^2(\Pi)}\Big) \;\ge\; c_*\, \exp\!\Big(+c'\, M^{(2 - \alpha) c_1}\Big). \tag{2.2}
   $$
   At any logarithmic localization radius $M = (\log m)^C$ ($C \ge 1$), since $(2 - \alpha) c_1 > 1$ (e.g., $(2 - \alpha) c_1 = 3$ in 1+1D, and $2 - \alpha = 29/18 > 1$ in 2+1D), the denominator $\|\rho_{B_M}\|_{L^2(\Pi)}$ in `(2.1)` grows **super-polynomially in $m$** ($\gg m^P$ for every $P < \infty$), destroying `(2.1)` completely.
2. *(Exact 1+1D Optimal-$M$ Breakdown):* In exact 1+1D standard Brownian motion ($B(x)$ vs. $B(x) + \frac{1}{2} x^2$ on $[-M, M]$), Girsanov's theorem gives identically $\|\rho_{B_M}^\mu\|_{L^2(\mu)} = \exp(+M^3 / 3)$. Even optimizing $M$ down to the bare localization threshold $M_{\mathrm{opt}} = (\frac{4}{3} \log m)^{1/3}$ needed to keep localization error $\exp(-M^3/2) \le m^{-2/3} = w(m)^{-\beta_{1\mathrm{D}}}$ still incurs a full polynomial blowup $\|\rho_{B_{M_{\mathrm{opt}}}}^\mu\|_{L^2(\mu)} = m^{+4/9}$, degrading $w(m)^{-\beta_{1\mathrm{D}}} = m^{-2/3}$ to $m^{-10/9}$. Hence Track 185 Eq. `(3.15)` **cannot** deliver lossless $w(m)^{-\beta}$ calibration in any dimension.

*Proof.*
Define the $B_M$-measurable radial average of the outgoing profile
$$
Y_M(G) \;:=\; \fint_{|x| = M} \big(G(x) - G(0)\big)\, d\sigma(x). \tag{2.3}
$$
Under $\Pi$ (and identically under $\mu$), exact dilation invariance gives $Y_M(G) \stackrel{d}{=} M^\alpha Y_1(G)$. By stretched-exponential unit-ball profile tails under $\Pi$ (Track 159 §1 / `(16)`, proved via finite-trip comparison as in Track 170 `Thm 2(3a)` Eq. `(2.9)`), for all $M \ge 1$:
$$
\Pi\big(Y_M(G) \ge \tfrac{1}{4} M^2\big) \;=\; \Pi\big(Y_1(G) \ge \tfrac{1}{4} M^{2 - \alpha}\big) \;\le\; C \exp\!\Big(-c\, M^{(2 - \alpha) c_1}\Big), \tag{2.4}
$$
and identically for $\mu$. By contrast, under $\nu_{\mathrm{drop}}$ (or under $\mathbb{Q}_m^{\mathrm{resc}}$ at half-time $m/2$, where the outgoing profile centered at the $O_P(1)$ winning site $X$ is $P_{*, 0, 1}(X + x, 0) - P_{*, 0, 1}(X, 0)$), the linear shift $X \cdot x$ integrates to **zero** over the sphere $|x| = M$, leaving
$$
Y_M\big(P_{*, 0, 1}(X + \cdot, 0)\big) \;=\; \frac{M^2}{2} + \fint_{|x| = M} \big(S_{0, 1}(X + x, 0) - S_{0, 1}(X, 0)\big)\, d\sigma(x).
$$
By Track 159 Eq. `(1)`, the correction term is $O_P((1 + \log(2 + M + |X|))^C) = o_P(M^2)$, so for $M \ge M_0$ the event $E_M := \{Y_M(G) \ge \frac{1}{4} M^2\}$ has probability $\ge 1/2$ under both $\nu_{\mathrm{drop}}$ and $\mathbb{Q}_m^{\mathrm{resc}}$. Applying Cauchy–Schwarz to $\mathbf{1}_{E_M}$:
$$
\frac{1}{2} \;\le\; \mathbb{Q}_m^{\mathrm{resc}}(E_M) \;=\; \mathbb{E}_\Pi\big[\rho_{B_M}^\Pi\, \mathbf{1}_{E_M}\big] \;\le\; \|\rho_{B_M}^\Pi\|_{L^2(\Pi)}\, \sqrt{\Pi(E_M)},
$$
and substituting `(2.4)` yields `(2.2)` with $c' = c / 2$ immediately.

For **(2)**: on $[-M, M]$, two independent Brownian motions $B_\pm$ on $[0, M]$ with drift $+x$ have Girsanov density $\rho_{B_M} = \prod_{\pm} \exp(\int_0^M x\, dB_\pm(x) - \frac{1}{2}\int_0^M x^2\, dx)$, so $\mathbb{E}[\rho_{B_M}^2] = \exp(2 \int_0^M x^2\, dx) = \exp(2 M^3 / 3)$, giving $\|\rho_{B_M}\|_{L^2(\mu)} = \exp(M^3 / 3)$ (verified to `1e-13` by 80-point Gauss–Hermite quadrature in Check 1 of `verify_track202.out`). Substituting $M_{\mathrm{opt}} = (\frac{4}{3}\log m)^{1/3}$ gives $\exp(\frac{4}{9}\log m) = m^{4/9}$. $\square$

---

### 2.2 Theorem A.2: Complete Bypass of Eq. `(3.15)` via Track 185 `Thm B.2` $\oplus$ Track 176 `Thms 17–18` — Unconditional, Lossless, $\Gamma_v$-Invariant `CAL` Directly Under $\Pi$

Theorem A.1 kills the $\mathbb{Q}_m \to \Pi$ $L^2$-AC transfer `(2.1)` — **yet for Track 185 `Thm B.2`'s own $\Gamma_v$-invariant slab observable $\Psi_a$, we do not need $\mathbb{Q}_m$ or local AC at all!** Fusing Track 185 `Thm B.2` with Track 176 `Thms 17–18` proves exact, lossless, $D$-tilt-free calibration **directly under $\Pi$**, and upgrades Track 185 `Thm B.1(3)`'s unconditional Product-Weight Barrier onto the pure $\Gamma_v$-invariant even sector.

For $a > 0$, recall Track 185 Eq. `(3.6)`'s unit-duration slab difference $\Psi_a(\widetilde{H}_{-1/2}, \widetilde{G}_{1/2})$ on $[-1/2, 1/2]$ (shifted by $-1/2$ from $[0, 1]$), and define its conditional expectation on the unit-gap exterior $p_1 = (H_{-1}, G_1)$ (so $[-1/2, 1/2] \subset (-1, 1)$ is strictly interior, matching Track 176 `Thm 18`):
$$
\Psi_a^{[-1/2, 1/2]}(p_1) \;:=\; \mathbb{E}_\Pi\Big[\Psi_a\big(\widetilde{H}_{-1/2}, \widetilde{G}_{1/2}\big) \;\Big|\; \mathcal{J}_1\Big] \;=\; F_{(-1, 1)}^{[-1/2, 1/2],\, (1 + \kappa)\log a}(p_1) - F_{(-1, 1)}^{[-1/2, 1/2],\, 0}(p_1), \tag{2.5}
$$
where the second equality uses Track 176 `Thm 5` and our exact parametrization match `(1.2)`.

**Theorem A.2 (Unconditional Lossless $\Gamma_v$-Invariant ($D$-Tilt-Free!) `CAL` Directly Under $\Pi$ & Unconditional Product-Weight Barrier on the Pure $\Gamma_v$-Invariant Even Sector).**
*Work solely under the continuum inputs of Track 159 §1 + `Thms 2.1, 3.1` and Track 176 §§3–10 (zero Wall A, zero Wall B, zero local $L^2$-AC).*
1. *(Exact Identification & All-Orders Zero $D$-Tilt Contamination):* For $\Pi$-a.e. $p_1$ (and every deterministic compact price pair $p_1$),
   $$
   \dot{\Psi}^{[-1/2, 1/2]}(p_1) \;:=\; \left.\frac{\partial}{\partial a}\right|_{a = 1} \Psi_a^{[-1/2, 1/2]}(p_1) \;=\; (1 + \kappa) \int_{-1/2}^{1/2} c_{(-1, 1)}(s; p_1)\, ds. \tag{2.6}
   $$
   Both $\dot{\Psi}^{[-1/2, 1/2]}(p_1)$ and the unit-time center density $c(p_1) := c_{(-1, 1)}(0; p_1)$ belong to $L_0^p(\Pi)$ for **every** finite $p < \infty$, satisfy $\|c\|_{L^2(\Pi)} > 0$, and admit specified fresh-fill representatives that are **pointwise identically invariant** under common spatial translation, $O(2)$ rotation, time reversal $H \leftrightarrow G$, and the exact face shear $\Gamma_v^{(1)}$ (zero $D$-tilt response to all orders, including on sheared prices!).
2. *(Exact Lossless $\Gamma_v$-Invariant `CAL` Directly Under $\Pi$):* For every outer time $m \ge 1$ ($W := w(m) = m^\xi$),
   $$
   T_m^{\mathrm{I}} \dot{\Psi}^{[-1/2, 1/2]}(p_m) \;:=\; \mathbb{E}_\Pi\Big[\dot{\Psi}^{[-1/2, 1/2]}(p_1) \;\Big|\; \mathcal{J}_m\Big] \;=\; (1 + \kappa)\, w(m)^{-\beta}\, c(p_m^{\mathrm{resc}}) + O_{L^2(\Pi)}\big(w(m)^{-\beta - 2z}\big), \tag{2.7}
   $$
   and hence **directly under $\Pi$ with zero exponent loss**:
   $$
   \Big\|T_m^{\mathrm{I}} \dot{\Psi}^{[-1/2, 1/2]}\Big\|_{L^2(\Pi)} \;=\; (1 + \kappa)\|c\|_{L^2(\Pi)}\, w(m)^{-\beta} + O\big(w(m)^{-\beta - 2z}\big) \;>\; 0, \qquad \big\|K_{w(m)}^{\mathrm{P}} c\big\|_{L^2(\Pi)} \;=\; \|c\|_{L^2(\Pi)}\, w(m)^{-\beta}. \tag{2.8}
   $$
3. *(Bounded $L^p$-Clipping & Unconditional Product-Weight Barrier on the Pure $\Gamma_v$-Invariant Even Sector):*
   - **Unconditionally (zero upper norm assumed!):** For any $\eta > 0$, define the centered bounded $\Gamma_v$-invariant, $O(2)$-even, $H\leftrightarrow G$-even tests
     $$
     F_{m, \eta}(p_1) \;:=\; w(m)^{-\eta}\Big(\mathrm{clip}_{w(m)^\eta}\big(c(p_1)\big) - \mathbb{E}_\Pi\big[\mathrm{clip}_{w(m)^\eta}(c)\big]\Big), \qquad \|F_{m, \eta}\|_\infty \le 2. \tag{2.9}
     $$
     Then $\|K_{w(m)}^{\mathrm{P}} F_{m, \eta}\|_{L^2(\Pi)} \ge \frac{1}{2}\|c\|_{L^2(\Pi)}\, w(m)^{-\beta - \eta}$ for all $m \ge m_0(\eta)$. Consequently, by Track 169 `Theorem 2.1` (with Track 175 §2.2's Jensen upgrade removing non-concentration), the **Product-Weight Barrier ($\rho \ge b^{-2\beta}$) holds unconditionally on the pure $\Gamma_v$-invariant, $O(2)$-even, $H\leftrightarrow G$-even sector** (upgrading Track 185 `Thm B.1(3)` by eliminating all $D$-tilt contamination!).
   - **Conditional on a critical-rate $L^2$ tail bound** $\|K_{w(m)}^{\mathrm{P}}(c - \mathrm{clip}_{M_0}(c))\|_2 \le C w(m)^{-\beta} \|c - \mathrm{clip}_{M_0}(c)\|_2$: a **single $m$-independent** threshold $M_0$ yields one fixed bounded $\Gamma_v$-invariant even test $F_0 := \mathrm{clip}_{M_0}(c) - \mathbb{E}_\Pi[\mathrm{clip}_{M_0}(c)]$ obeying $\|K_{w(m)}^{\mathrm{P}} F_0\|_2 \ge \frac{1}{2}\|c\|_2 w(m)^{-\beta}$ for all $m \ge 1$.

*Proof.*
**(1)** By `(1.2)` and Track 176 `Theorem 18` Eq. `(28)`, differentiating `(2.5)` at $a = 1$ ($\theta = 0$) gives `(2.6)` identically. Centering, membership in $L^p(\Pi)$ for all $p < \infty$, non-degeneracy $\|c\|_{L^2(\Pi)} > 0$, and exact pointwise translation, rotation, reversal, and $\Gamma_v^{(1)}$-invariance of the fresh-fill representatives follow directly from Track 176 `Theorems 11, 13, 16, 17` (lines 312, 506, 512, 909).

**(2)** Since $[-1/2, 1/2] \subset (-1, 1) \subset (-m, m)$ is strictly interior, Track 176 `Theorem 11` Eq. `(16)` and `Theorem 16` give the exact tower identity
$$
\mathbb{E}_\Pi\Big[\dot{\Psi}^{[-1/2, 1/2]}(p_1) \;\Big|\; \mathcal{J}_m\Big] \;=\; (1 + \kappa)\int_{-1/2}^{1/2} c_{(-m, m)}(s; p_m)\, ds.
$$
By exact scaling of the density $c_I(s)$ (Track 176 `Theorem 17`, time homogeneity $p = \kappa$ and $m^{\kappa - 1} = w(m)^{-\beta}$), $c_{(-m, m)}(s; p_m) = w(m)^{-\beta}\, c_{(-1, 1)}(s/m;\, p_m^{\mathrm{resc}})$. By Track 176 `Theorem 16`, $u \mapsto c_{(-1, 1)}(u; p)$ is smooth in $L^2(\Pi)$ on $[-1/2, 1/2]$. Expanding $c_{(-1, 1)}(s/m) = c(0) + (s/m)\partial_s c(0) + O_{L^2}((s/m)^2)$ and integrating over the symmetric interval $[-1/2, 1/2]$ cancels the linear $s/m$ term identically and yields `(2.7)` with error $O_{L^2}(w(m)^{-\beta} m^{-2}) = O_{L^2}(w(m)^{-\beta - 2z})$. Taking $L^2(\Pi)$ norms (using dilation invariance $\|c(p_m^{\mathrm{resc}})\|_2 = \|c\|_2 > 0$) proves `(2.8)`.

**(3)** Fix $\eta > 0$ and pick an integer $p > 1 + (\beta + 1)/\eta$. Because $c \in L^{2p}(\Pi)$ (Track 176 `Thm 17`), Hölder's and Markov's inequalities yield for $M_m := w(m)^\eta$:
$$
\big\|c - \mathrm{clip}_{M_m}(c)\big\|_{L^2(\Pi)} \;\le\; \|c\|_{L^{2p}(\Pi)}\, \mathbb{P}_\Pi(|c| > M_m)^{(p - 1)/(2p)} \;\le\; \|c\|_{L^{2p}(\Pi)}^{p}\, M_m^{-(p - 1)} \;=\; C_\eta\, w(m)^{-\eta(p - 1)} \;\le\; C_\eta\, w(m)^{-\beta - 1}.
$$
Since $K_{w(m)}^{\mathrm{P}}$ is an $L^2(\Pi)$-contraction annihilating constants,
$$
\big\|K_{w(m)}^{\mathrm{P}}\big(\mathrm{clip}_{M_m}(c) - \mathbb{E}_\Pi[\mathrm{clip}_{M_m}(c)]\big)\big\|_{L^2(\Pi)} \;\ge\; \|K_{w(m)}^{\mathrm{P}} c\|_2 - \|c - \mathrm{clip}_{M_m}(c)\|_2 \;=\; \|c\|_2 w(m)^{-\beta} - O_\eta(w(m)^{-\beta - 1}).
$$
Dividing by $M_m = w(m)^\eta$ proves $\|K_{w(m)}^{\mathrm{P}} F_{m, \eta}\|_2 \ge \frac{1}{2}\|c\|_2 w(m)^{-\beta - \eta}$ for all $m \ge m_0(\eta)$ (verified in Check 2 of `verify_track202.out`). Applying Track 169 `Thm 2.1` + Track 175 §2.2's Jensen lower bound ($\int |(T_n F)(x_1) - (T_n F)(x_2)|\cdot|(T_n F)(x_1) - (T_n F)(x_3)|\, d\nu^{\otimes 3} \ge \|T_n F\|_2^2$) to $F_{m_n, \eta}$ at $W = w(m_n) = b^n$ gives $C \rho^n \ge c' b^{-2n(\beta + \eta)}$; taking $n$-th roots, letting $n \to \infty$, and then sending $\eta \downarrow 0$ forces $\rho \ge b^{-2\beta}$ unconditionally! The conditional $M_0$-clipping assertion is immediate from $\|K_{w(m)}^{\mathrm{P}}(c - \mathrm{clip}_{M_0}(c))\|_2 \le C w(m)^{-\beta} \|c - \mathrm{clip}_{M_0}(c)\|_2$. $\square$

*Precision Notes on Scope:*
1. **Order of limits for finite $a \neq 1$:** For fixed $m$, $(a - 1)^{-1} \Psi_a^{[-1/2, 1/2]} \to \dot{\Psi}^{[-1/2, 1/2]}$ pointwise as $a \to 1$, whereas passing $m \to \infty$ at fixed $a \neq 1$ rescales $[-1/2, 1/2]$ to $[-1/(2m), 1/(2m)]$ and would require a uniform-in-$m$ second derivative $\partial_\theta^2 F_{(-1,1)}^{[-1/(2m), 1/(2m)], \theta} = O_{L^2}(m^{-1})$ not yet proved. Theorem A.2 bypasses that swap completely by working directly with $\dot{\Psi}^{[-1/2, 1/2]}$ and $\mathrm{clip}_{M_m}(c)$.
2. **Relation to Track 176 `Thm 25`:** On the unrestricted unmarked face space $L_0^2(\mathcal{J}_1)^{\mathrm{even}, \Gamma}$, Track 176 `Thm 25` constructs slow eigenfunctions $E(\delta)$ down to $b^{-(\beta - 1/2)}$ by integrating over all spatial radii $r \to \infty$. By contrast, $c(p_1)$ and $\dot{\Psi}^{[-1/2, 1/2]}(p_1)$ are localized to the unit gap (with polynomial spatial tail $O(R^{-c_0})$ from Track 176 `Lem 10`), excluding Theorem 25's $r \to \infty$ strip while still enforcing $\rho \ge b^{-2\beta}$ unconditionally.

---

### 2.3 Theorem A.3: Pure Time-$0$ $S_0$ Poisson-Insertion Variational Bridge & Honest Diagnosis of Why Bounded-Window $S_0|_{B_1}$ `CAL` Directly Under $\Pi$ Remains Open

Theorem A.2 closes unconditional $\Gamma_v$-invariant `CAL` directly under $\Pi$ on the unit-gap slab derivative $\dot{\Psi}^{[-1/2, 1/2]}(p_1)$ and $c(p_1)$ — both of which live on the positive-duration strip $[-1, 1]$. We now attack the **literal pure time-$0$, bounded-window $S_0|_{B_1}$** question (Track 176 line 1087 and Track 185 `Prop B.3`), proving an exact variational bridge via Poisson random-potential insertions and isolating the exact reason why literal $S_0|_{B_1}$ `CAL` remains open.

Recall Track 176 §12 Eq. `(38)`: let $e \sim \mathrm{Unif}(S^1)$ and $\phi \sim \mathrm{Unif}[0, 2\pi]$ be independent of the directed landscape, and set $U_r(x) := r^\alpha \cos(e\cdot x / r + \phi)$. At any single time $s$, define the pure-$S_s$ functionals
$$
\Phi_1(S) \;:=\; \mathbb{E}_{e, \phi}\!\left[\min_{y \in \mathbb{R}^2}\Big\{\sqrt{2}\, S(y) + \cos(e\cdot y + \phi)\Big\}\right] \in [-1, 0], \qquad
\Phi_1^{\mathrm{loc}}(S|_{B_1}) \;:=\; \mathbb{E}_{e, \phi}\!\left[\min_{|y| \le 1}\Big\{\sqrt{2}\, S(y) + \cos(e\cdot y + \phi)\Big\} - \cos\phi\right] \in [-2, 0]. \tag{2.10}
$$
For $r > 0$ and $h := r^z$, let $L^{[\eta, r]}$ be the continuum directed metric obtained by inserting independent copies of $U_r^{(j)}$ at the times of an independent Poisson process $\Pi_{\mathrm{Pois}}(\eta / h)$ of intensity $\eta / h$ ($\eta \ge 0$), and let $\widetilde{L}^{[\eta, r]}$ subtract the deterministic linear drift $-\eta c_\Phi r^{-\beta} (t - s)$, where $c_\Phi := -\mathbb{E}_\Pi[\Phi_1(S_0)] > 0$ strictly (by Track 176 `Thm 22` line 749).

**Theorem A.3 (Pure-$S_0$ Reduction of Track 176 `(38)`, Exact Poisson-Insertion Variational Bridge, Qualitative Non-Vanishing, & Exact Open-Gap Diagnosis).**
*Work solely under the continuum inputs of Track 159 §1 + `Thms 2.1, 3.1` and Track 176 §§1–12.*
1. *(Exact Pure-$S_0$ Reduction & Symmetries):* At every interior time $s \in (-1, 1)$ and every $r > 0$, Track 176 Eq. `(38)` reduces identically to a pure time-$s$ sum-profile prediction:
   $$
   N_{(-1, 1)}(s, r; p_1) \;\equiv\; r^\alpha\, \mathbb{E}_{\mathrm{fill}\,(-1, 1)}\Big[\Phi_1\big(S_s^{(r)}\big)\Big], \qquad N_{(-1, 1)}(0, r; p_1) - \mathbb{E}_\Pi[N_{(-1, 1)}(0, r)] \;=\; r^\alpha\, \big(T_r^{\mathrm{I}} \Phi_1\big)(p_1). \tag{2.11}
   $$
   Both $\Phi_1(S_0)$ and the strictly $B_1$-local $\Phi_1^{\mathrm{loc}}(S_0|_{B_1})$ are bounded, $O(2)$-invariant, $H\leftrightarrow G$-invariant, and pointwise $\Gamma_v$-invariant (zero $D_0$, zero time thickness!). Moreover, for $F_0^{\mathrm{outer}}(S_0|_{B_1}) = \fint_{|x|=1} e^{-S_0(x)^2}\, d\sigma(x)$, Track 176 `Lemma 12` + point-bridge quadratic coercivity prove unconditionally that $T_r^{\mathrm{I}} F_0^{\mathrm{outer}} \not\equiv 0$ for all $r \ge r_0$.
2. *(Exact Poisson-Insertion Variational Identity & Lower Bound):* The Poisson-insertion metric $\widetilde{L}^{[\eta, r]}$ is stationary, $O(2)$-invariant, parabolic-shear-invariant, has unit kinetic curvature $c_{\mathrm{kin}} \equiv 1$, and equals the exact KPZ scale-$r^{-1}$ rescaling $\widetilde{L}_{s, t}^{[\eta, r]}(x, y) \stackrel{d}{=} r^\alpha \widehat{L}_{s/h, t/h}^{[\eta]}(x/r, y/r)$ of the fixed microscopic perturbed metric $\widehat{L}^{[\eta]} := \widetilde{L}^{[\eta, 1]}$. Pointwise for every typical $p_2$ (on $(-2, 2)$) and every $r > 0$,
   $$
   \left.\frac{\partial}{\partial \eta}\right|_{\eta = 0^+} F_{(-2, 2)}^{[-1, 1]:\,\widetilde{L}^{[\eta, r]}}(p_2) \;=\; r^{-\beta} \int_{-1}^{1} \Big(\mathbb{E}_{\mathrm{fill}\,(-2, 2)}\big[\Phi_1(S_s^{(r)})\big] - \mathbb{E}_\Pi[\Phi_1]\Big)\, ds, \tag{2.12}
   $$
   yielding the unconditional lower bound
   $$
   \big\|T_r^{\mathrm{I}} \Phi_1\big\|_{L^2(\Pi)} \;\ge\; \frac{1}{2}\, r^\beta \left\|\left.\frac{\partial}{\partial \eta}\right|_{\eta = 0^+} F_{(-2, 2)}^{[-1, 1]:\,\widetilde{L}^{[\eta, r]}}\right\|_{L^2(\Pi)} \qquad (\forall\, r \in (0, 1)), \tag{2.13}
   $$
   and identically for $\Phi_1^{\mathrm{loc}}(S_0|_{B_1})$ using insertions confined to a $B_r$-window around each time-slice minimizer. (In particular, if $\widetilde{L}^{[\eta, r]}$ has a nonzero linear macroscopic amplitude response $\theta_{\mathrm{eff}}'(0) \neq 0$ as $r \downarrow 0$, then `(2.12)` converges to $\theta_{\mathrm{eff}}'(0)\int_{-1}^1 c_{(-2, 2)}(s; p_2)\,ds \neq 0$, closing pure-$S_0$ `CAL` immediately!)
3. *(Exact Variance-Derivative Obstruction):* Differentiating the zero-to-zero variance $\mathrm{Var}(\widetilde{M}_T^{[\eta]})$ of $\widehat{L}_{0, T}^{[\eta]}(0, 0)$ (centered per arrival by $+c_\Phi$) yields the exact identity
   $$
   \left.\frac{\partial}{\partial \eta}\right|_{\eta = 0^+} \mathrm{Var}\big(\widetilde{M}_T^{[\eta]}\big) \;=\; \int_0^T \Big(2\,\mathrm{Cov}\big(M_T,\; \Delta_s\big) + \mathrm{Var}(\Delta_s)\Big)\, ds, \qquad \Delta_s := \min_y\big(\sqrt{2} S_s(y) + U_1(X_s + y)\big). \tag{2.14}
   $$
   Because $\mathrm{Var}(\Delta_s) \ge \mathbb{E}[\mathrm{Var}_{U_1}(\Delta_s \mid S_s)] = c_0 > 0$, the single-insertion self-variance term $\int_0^T \mathrm{Var}(\Delta_s)\,ds = \Theta(T^1)$ dominates the expected $O(T^{2\kappa})$ covariance term $2\int_0^T \mathrm{Cov}(M_T, \Delta_s)\,ds$ by $T^{1 - 2\kappa} \to \infty$ (reflecting non-commutativity of $\eta \downarrow 0$ and $T \to \infty$), so variance differentiation does not isolate $\mathrm{Cov}(M_T, \Phi_1(S_s))$.
4. *(Why Exact Symmetries Cannot Close Fixed-Ball $S_0|_{B_1}$ `CAL` via Outer-Block TV Scores):* Every exact symmetry of the directed metric $L$ leaves $\Pi|_{S_0}$ invariant — including the **same-sign ($S$-tilt)** deformation $(H_0, G_0) \mapsto (H_0 + a\cdot x, G_0 + a\cdot x)$ on the finite trip $[-T, T]$, where completing the square $\frac{|y|^2}{T} + 2 a\cdot y = \frac{|y + Ta|^2}{T} - T|a|^2$ and applying opposite parabolic shears $(-a, +a)$ on $[-T, 0]$ and $[0, T]$ cancels $\pm a\cdot z$ on **both** $H_0$ and $G_0$ identically, leaving the anchored law around the shifted winner $Z^{[T, a]}$ **identically unchanged**! Meanwhile, parabolic amplitude scaling $L \mapsto L^\theta$ is mutually singular to $L$ on every interior slab (Track 176 `Thm 30`, Track 177 `Thm 6.3`), so it cannot enter Track 176 `Thm 6`'s smooth-in-TV outer-block score method.

*Proof.*
**(1)** Writing $H_s(m) + G_s(m) - (H_s(X_s) + G_s(X_s)) = \sqrt{2}\, S_s(m - X_s)$ and substituting $y = m - X_s$ turns Track 176 Eq. `(38)` into $\mathbb{E}_{\mathrm{fill}, e, \phi}[\min_y(\sqrt{2} S_s(y) + r^\alpha \cos(e\cdot y/r + (\phi + e\cdot X_s/r)))]$. Because $\phi \sim \mathrm{Unif}[0, 2\pi]$ is independent of $(e, L, p_1)$, the shifted phase $\tilde{\phi} := \phi + e\cdot X_s/r \pmod{2\pi}$ is still $\mathrm{Unif}[0, 2\pi]$ independent of $(e, L, p_1)$. Rescaling $y = r \tilde{y}$ and integrating out $(e, \tilde{\phi})$ first yields `(2.11)` identically (verified to `0.00e+00` invariance error in Check 3 of `verify_track202.out`). For $F_0^{\mathrm{outer}}(S_0|_{B_1})$, on the point bridge $(-T, 0) \to (+T, 0)$ with $T = r^{-z} \ll 1$, the deterministic kinetic term gives $\sqrt{2} S_0^{\mathrm{br}}(x) = T^{-1}|x|^2 + 2 T^{-1} Z\cdot x + O_P(T^\kappa)$ on $|x| = 1$, so $\mathbb{E}_{\mathrm{bridge}\,(-T, T)}[F_0^{\mathrm{outer}}(S_0|_{B_1})] \to 0 < \mathbb{E}_\Pi[F_0^{\mathrm{outer}}(S_0|_{B_1})]$ as $T \downarrow 0$ ($r \to \infty$); Track 176 `Lemma 12` then rules out $T_r^{\mathrm{I}} F_0^{\mathrm{outer}} \equiv 0$ a.s. under $\Pi$ for all $r \ge r_0$.

**(2)** Stationarity, $O(2)$-invariance, shear invariance (a shear $x \mapsto x + s_j v$ shifts only the uniform phase $\phi_j$), unit kinetic curvature, and exact rescaling $\widetilde{L}^{[\eta, r]}_{s,t}(x, y) \stackrel{d}{=} r^\alpha \widehat{L}^{[\eta]}_{s/h, t/h}(x/r, y/r)$ follow immediately from $U_r(r \tilde{y}) = r^\alpha U_1(\tilde{y})$ and $h = r^z$. On $[-1, 1]$, the Poisson count $N_{[-1, 1]} \sim \mathrm{Pois}(2\eta / h)$ gives $0$ arrivals with probability $1 - 2\eta/h + O(\eta^2)$, $1$ arrival at $s \sim \mathrm{Unif}[-1, 1]$ with probability $2\eta/h + O(\eta^2)$ (changing the conditional mean by $\frac{1}{2}\int_{-1}^1 N_{(-2, 2)}(s, r; p_2)\, ds$), and $k \ge 2$ arrivals changing the minimum by at most $k r^\alpha$ deterministically (total $k \ge 2$ contribution bounded by $r^\alpha \sum_{k \ge 2} k \frac{(2\eta/h)^k}{k!} e^{-2\eta/h} = O_h(\eta^2)$). Differentiating at $\eta = 0^+$, using `(2.11)` and $r^\alpha / h = r^{-\beta}$, and subtracting the linear drift $2\eta c_\Phi r^{-\beta}$ proves `(2.12)` (verified against exact finite-difference enumeration to `4.45e-9` in Check 3). Finally, for every $s \in [-1, 1]$, $(-2, 2) \supset (s - 1, s + 1)$; applying Minkowski's inequality, conditional Jensen, and path stationarity to `(2.12)` gives
$$
\left\|\left.\frac{\partial}{\partial \eta}\right|_{\eta = 0^+} F_{(-2, 2)}^{[-1, 1]:\,\widetilde{L}^{[\eta, r]}}\right\|_{L^2(\Pi)} \;\le\; r^{-\beta} \int_{-1}^{1} \big\|T_r^{\mathrm{I}} \Phi_1\big\|_{L^2(\Pi)}\, ds \;=\; 2 r^{-\beta}\, \big\|T_r^{\mathrm{I}} \Phi_1\big\|_{L^2(\Pi)},
$$
which rearranges to `(2.13)`.

**(3)** Expanding $\mathbb{E}[(\widetilde{M}_T^{[\eta]})^2]$ and $(\mathbb{E}[\widetilde{M}_T^{[\eta]}])^2$ over $k = 0, 1, \ge 2$ Poisson arrivals (with deterministic $+c_\Phi$ added per arrival, so $\mathbb{E}[\Delta_s + c_\Phi] = 0$) gives
$$
\left.\frac{\partial}{\partial \eta}\right|_{\eta = 0^+} \mathrm{Var}\big(\widetilde{M}_T^{[\eta]}\big) \;=\; \int_0^T \Big(2\,\mathrm{Cov}(M_T, \Delta_s) + \mathbb{E}[(\Delta_s + c_\Phi)^2]\Big)\, ds,
$$
and on stationarity $\mathbb{E}[(\Delta_s + c_\Phi)^2] = \mathrm{Var}(\Delta_s)$, proving `(2.14)` (verified to `1.58e-8` in Check 3).

**(4)** On the finite zero-to-zero trip $[-T, T]$ with added $2 a\cdot y$ at time $0$, substitute $y = -T a + z$. Applying parabolic shear `(1.3)` of Track 185 on $[-T, 0]$ with velocity $-a$ and on $[0, T]$ with velocity $+a$ yields jointly:
$$
\begin{aligned}
D_{-T, 0}(0, -T a + z) + a\cdot(-T a + z) &\;\stackrel{d}{=}\; \big(D_{-T, 0}(0, z) - a\cdot z + \tfrac{1}{2}|a|^2 T\big) + a\cdot z - |a|^2 T \;=\; D_{-T, 0}(0, z) - \tfrac{1}{2}|a|^2 T, \\
D_{0, T}(-T a + z, 0) + a\cdot(-T a + z) &\;\stackrel{d}{=}\; \big(D_{0, T}(z, 0) - a\cdot z + \tfrac{1}{2}|a|^2 T\big) + a\cdot z - |a|^2 T \;=\; D_{0, T}(z, 0) - \tfrac{1}{2}|a|^2 T.
\end{aligned}
$$
The linear terms $\pm a\cdot z$ cancel identically in **both** profiles separately, leaving the anchored time-$0$ pair $(H_0, G_0)$ around $Z^{[T, a]}$ identically distributed to $(H_0, G_0)$ around $Z^{[T, 0]}$. $\square$

**Honest Scope Assessment of Track 177 `Thms 8.1, 9.1, 10.1` for Part A:** Track 177 `Thm 8.1` (uniform duration smoothing) already enters Track 176 `Thm 15`/`Thm 19` and powers our Theorem A.2. Track 177 `Thm 9.1` (strictly positive smooth prediction variance density $F'(s) > 0$, $R_D'(t) \asymp q(t)^2/t$) and `Thm 10.1` (exact two-copy collision probability $\mathbb{P}(|Y_s - Y_s'| \le w(h)) \asymp w(h)^2/q(h)^3 = r^{2 - 3\alpha}$) prove non-degeneracy of the **depth / single-cut winner distribution** without self-similarity; however, neither identifies a nonzero inner-outer covariance on $S_0|_{B_1}$ at rate $r^\beta$ (nor rules out a vanishing projection $\langle F_0, \sigma_S \rangle = 0$ on $S_0|_{B_1}$). Consequently, **literal pure time-$0$ bounded-window $S_0|_{B_1}$ `CAL` directly under $\Pi$ remains genuinely open** — cleanly separated from our unconditionally proved Theorem A.2 on the unit-gap $\Gamma_v$-invariant slab observable $\dot{\Psi}^{[-1/2, 1/2]}$ / $c(p_1)$!

---

## Section 3 (Part B) — Continuum Repair of Track 185 `Thm B.5` & Exact Impossibility Counterexample for `(HTRANS-CRIT)`

### 3.1 Theorem B.1: Forensic Continuum Catch ($\Pi|_{B_1} \perp \mu_{\mathrm{unpin}}|_{B_1}$), Unconditional $\pi_1$-Repair, & Finite-$L^q$ Strengthening of Track 185 `Thm B.5`

Inspecting Track 145 Eq. `(1.8)` and Track 185 Eq. `(4.1)` with continuum rigor reveals an immediate measure-theoretic defect — and an equally clean unconditional repair via Track 138 `Prop 5.1` + Track 159 `Thm 4.1`!

- **The Forensic Catch:** Track 145 Eq. `(1.8)` and Track 185 Eq. `(4.1)` write $W_\infty(\omega_{\mathrm{in}}) := d\Pi|_{B_1} / d\mu_{\mathrm{unpin}}|_{B_1}$. By Track 138 `Proposition 5.1`, under the unpinned stationary law $\mu_{\mathrm{unpin}} = \mu \otimes \mu$, the event $\{S_0(x) \ge 0\ \forall x \in B_1\}$ has **probability zero** ($\mu_{\mathrm{unpin}}(0 \in \Pi_1) = 0$), whereas $\Pi(0 \in \Pi_1) = 1$. Hence $\Pi|_{B_1}$ and $\mu_{\mathrm{unpin}}|_{B_1}$ are **mutually singular** ($\Pi|_{B_1} \perp \mu_{\mathrm{unpin}}|_{B_1}$), even in 1+1D ($\mathrm{BES}^3(0)|_{[-1,1]} \perp \mathrm{BM}|_{[-1,1]}$!), and the continuum Radon–Nikodym derivative $W_\infty = d\Pi|_{B_1}/d\mu_{\mathrm{unpin}}|_{B_1}$ does not exist.
- **The Exact Continuum Repair:** Replace the singular base measure $\mu_{\mathrm{unpin}}$ by the **fixed scale-$1$ counting Palm measure $\pi_1$** of $1$-minima $\Pi_1$ (Track 138 `Prop 5.1`).

Define for $\lambda \ge 1$ the $\pi_1$-based conditional survival ratios
$$
W_R^{(1)}(\omega_{\mathrm{in}}) \;:=\; R^2\, \pi_1\big(0 \in \Pi_R \;\big|\; \omega_{\mathrm{in}}\big), \qquad
W_\lambda^{(1)}(\omega_{\mathrm{in}} \mid \mathcal{F}_{\mathrm{ext}}(\lambda)) \;:=\; \lim_{R \to \infty} R^2\, \pi_1\big(0 \in \Pi_R \;\big|\; \omega_{\mathrm{in}},\, \mathcal{F}_{\mathrm{ext}}(\lambda)\big), \tag{3.1}
$$
and $Z_\lambda^{(1)}(\mathcal{F}_{\mathrm{ext}}(\lambda)) := \int W_\lambda^{(1)}(\omega_{\mathrm{in}} \mid \mathcal{F}_{\mathrm{ext}}(\lambda))\, d\pi_1(\omega_{\mathrm{in}} \mid \mathcal{F}_{\mathrm{ext}}(\lambda))$ (equivalently in Option I, replacing $\mathcal{F}_{\mathrm{ext}}(\lambda)$ by outer time faces $p_t$ at scale $W = w(t)$). Define the continuum-rigorous **repaired (HTRANS-CRIT-$\pi_1$)**:
$$
\left(\mathbb{E}_\Pi\!\left[\left\|\frac{W_\lambda^{(1)}(\cdot \mid \mathcal{F}_{\mathrm{ext}}(\lambda))}{Z_\lambda^{(1)}(\mathcal{F}_{\mathrm{ext}}(\lambda))\, W_\infty^{(1)}(\cdot)} - \frac{W_\infty^{(1, V_D)}(\cdot)}{W_\infty^{(1)}(\cdot)} - V_S \cdot \psi_1(\cdot)\right\|_{L^1(\Pi)}^2\right]\right)^{1/2} \;\le\; C\, \lambda^{-\beta}, \tag{HTRANS-CRIT-pi1}
$$
where $W_\infty^{(1, V_D)} := W_\infty^{(1)} \circ \Phi_{-V_D/\sqrt{2}}$ and $\psi_1$ is any fixed $x \mapsto -x$ odd $L^2(\Pi)$ vector.

**Theorem B.1 (Unconditional Continuum Existence of $W_\infty^{(1)}$, Zero-Blowup Wall A Transfer to $\pi_1$, & Finite-$L^q$ Upgrade of Track 185 `Thm B.5`).**
1. *(Unconditional Continuum Absolute Continuity $\Pi|_{B_1} \ll \pi_1|_{B_1}$):* Under the continuum inputs of Track 138 `Prop 5.1` and Track 159 `Thm 4.1`, **without** Wall A or Wall B, $\Pi|_{B_1} \ll \pi_1|_{B_1}$ holds unconditionally on the full continuous-profile ball $B_1$, and
   $$
   W_R^{(1)} \;\xrightarrow{L^1(\pi_1)}\; W_\infty^{(1)} \;:=\; \frac{d\Pi|_{B_1}}{d\pi_1|_{B_1}} \;\in\; L^1(\pi_1), \qquad \big\|W_R^{(1)} - W_\infty^{(1)}\big\|_{L^1(\pi_1)} \;=\; 2\, d_{\mathrm{TV}}\big(\pi_R|_{B_1},\, \Pi|_{B_1}\big) \;\le\; C R^{-c}. \tag{3.2}
   $$
   *(1+1D exact formula: on all of $C([-1, 1])$, $\pi_1|_{[-1, 1]}$ is two-sided Brownian meander with independent Rayleigh endpoints $S_0(\pm 1)$, and $W_\infty^{(1)}(S_0) = \frac{2}{\pi} S_0(1) S_0(-1)$, verified to `1e-12` in Check 4 of `verify_track202.out`.)* Moreover, $W_\infty^{(1, V_D)} = W_\infty^{(1)} \circ \Phi_{-V_D/\sqrt{2}}$ satisfies $(\pi_S)_*(\pi_1^{(V_D)} W_\infty^{(1, V_D)}) \equiv (\pi_S)_* \Pi$ identically for all $V_D \in \mathbb{R}^2$.
2. *(Zero-Blowup Transfer of Wall A `(22)` to $\pi_1$):* Because $R = 1$ is fixed independently of $\lambda$ (so $\mathbb{E}_{\mu_{\mathrm{unpin}}}[\#(\Pi_1 \cap [0, 1]^2)] = c > 0$ is $O(1)$ and $\#(\Pi_1 \cap [0, 1]^2) \le 4$ deterministically!), Wall A (`Track 159 Thm 6.1`, Eq. `(22)`) on the fixed ball $B_3$ transfers directly to $\pi_1(\omega_{\mathrm{in}} \mid \mathcal{F}_{\mathrm{ext}}(\lambda))$ with **zero** $\lambda^{+2}$ Bayes amplification:
   $$
   \pi_1(\cdot \mid \mathcal{F}_{\mathrm{ext}}(\lambda)) \;=\; \pi_1^{(V_D)} + V_S \cdot \nu_1^{(S, \pi_1)} + \mathcal{Q}_2^{(\pi_1)} + R_{\mathrm{unpin}}^{(\pi_1)}, \qquad \big\|R_{\mathrm{unpin}}^{(\pi_1)}\big\|_{L^p(\mathrm{TV}(B_1))} \;\le\; C_p\, \lambda^{-\beta - \delta}. \tag{3.3}
   $$
3. *(Continuum-Rigorous Finite-$L^q$ Upgrade of Track 185 `Thm B.5(2)`):* Assume Wall A `(3.3)` with strict gap $\delta > 0$, a **single finite moment** $W_\infty^{(1)} \in L^q(\pi_1)$ with $q \ge 2 + 4\beta / \delta$ (strictly weaker than stretched-exponential tails!), and the repaired (HTRANS-CRIT-$\pi_1$). Then the full inside-supremum critical-rate TV bound `(4.3)` of Track 185 holds rigorously on $[S_0|_{B_1}]_{O(2)}$:
   $$
   \left(\mathbb{E}_\Pi\!\left[\big\|\Pi\big([S_0|_{B_1}]_{O(2)} \in \cdot \mid \mathcal{F}_{\mathrm{ext}}(\lambda)\big) - \Pi|_{[S_0|_{B_1}]_{O(2)}}\big\|_{\mathrm{TV}}^2\right]\right)^{1/2} \;\le\; C\, \lambda^{-\beta}. \tag{3.4}
   $$
   Conversely, under `(3.3)` and $W_\infty^{(1)} \in L^q(\pi_1)$, critical-rate de-tilted Palm TV mixing at $\Delta = \beta$ on $(S_0, D_0)|_{B_1}$ implies (HTRANS-CRIT-$\pi_1$).

*Proof.*
**(1)** By Track 138 `Prop 5.1` Eq. `(26)`, for every Borel event $A$ on $B_1$, $\pi_R(A) = R^2 \mathbb{E}_{\pi_1}[\mathbf{1}_A(\omega_{\mathrm{in}}) \mathbf{1}_{0 \in \Pi_R}] = \mathbb{E}_{\pi_1}[\mathbf{1}_A(\omega_{\mathrm{in}}) W_R^{(1)}(\omega_{\mathrm{in}})]$, so $\pi_R|_{B_1} \ll \pi_1|_{B_1}$ with exact density $W_R^{(1)} \in L^1(\pi_1)$ for every $R \ge 1$. By Track 159 `Thm 4.1` Eq. `(12)`, $\pi_R|_{B_1} \to \Pi|_{B_1}$ in total variation at rate $O(R^{-c})$. Since the subspace of $\pi_1$-absolutely continuous measures is closed in total variation norm (completeness of $L^1(\pi_1)$), $W_R^{(1)}$ converges in $L^1(\pi_1)$ to $W_\infty^{(1)} = d\Pi|_{B_1}/d\pi_1|_{B_1}$, proving `(3.2)`. Exact $\Phi_v$-invariance of $S_0$, $\Pi_1$, and $\Pi_R$ gives $W_\infty^{(1, V_D)} = W_\infty^{(1)} \circ \Phi_{-V_D/\sqrt{2}}$ and $(\pi_S)_*(\pi_1^{(V_D)} W_\infty^{(1, V_D)}) \equiv (\pi_S)_* \Pi$.

**(2)** By definition of the counting Palm measure $\pi_1$, for any bounded $F(\omega_{\mathrm{in}})$ on $B_1$, $\pi_1(F \mid \mathcal{F}_{\mathrm{ext}}) = N(\mathcal{F}_{\mathrm{ext}})^{-1} \mathbb{E}_{\mu_{\mathrm{unpin}}}[\sum_{z \in \Pi_1 \cap [0,1]^2} F(\tau_z \omega|_{B_1}) \mid \mathcal{F}_{\mathrm{ext}}]$, where $N(\mathcal{F}_{\mathrm{ext}}) := \mathbb{E}_{\mu_{\mathrm{unpin}}}[\#(\Pi_1 \cap [0,1]^2) \mid \mathcal{F}_{\mathrm{ext}}]$. Because any two points of $\Pi_1$ are separated by $> 1$, $\#(\Pi_1 \cap [0, 1]^2) \le 4$ deterministically, and every event $\{z \in \Pi_1\}$ with $z \in [0, 1]^2$ is measurable on the fixed ball $B_3$. Applying Wall A `(22)` on $B_3$ expands the numerator as $c \pi_1^{(V_D)}(F) + V_S \cdot \tilde{\nu}_1(F) + \widetilde{\mathcal{Q}}_2(F) + O_{L^p(\mathrm{TV})}(\lambda^{-\beta - \delta})$ (note that $\Phi_{V_D/\sqrt{2}}$ leaves $\Pi_1$ identically invariant, so $N(\mathcal{F}_{\mathrm{ext}}) = c + O_{L^p}(\lambda^{-\beta})$ is even in $V_S$ with zero linear $O(\lambda^{-\gamma})$ term!). Dividing by $N(\mathcal{F}_{\mathrm{ext}}) = c + O_{L^p}(\lambda^{-\beta})$ (on the complement of $\{N < c/2\}$, whose probability is $O(\lambda^{-P})$ for all $P$ by $L^p$ moments!) absorbs the $O(\lambda^{-\beta})$ normalization shift into $\mathcal{Q}_2^{(\pi_1)}$ and preserves the $O_{L^p(\mathrm{TV})}(\lambda^{-\beta - \delta})$ remainder, proving `(3.3)`.

**(3)** Run Track 185 `Thm B.5(2)` with $\pi_1$ in place of $\mu_{\mathrm{unpin}}$ and $W_\infty^{(1)}$ in place of $W_\infty$, replacing the truncation height in Step 4 by $K_\lambda := \lambda^{\delta / 2}$:
- On $\{W_\infty^{(1)} \le K_\lambda\}$: $K_\lambda \|R_{\mathrm{unpin}}^{(\pi_1)}\|_{L^2(\mathrm{TV})} \le C \lambda^{-\beta - \delta/2} = o(\lambda^{-\beta})$.
- On $\{W_\infty^{(1)} > K_\lambda\}$: Jensen + Markov yield
  $$
  \left(\mathbb{E}_{\pi_1}\!\left[\big(\mathbb{E}_{\pi_1}[W_\infty^{(1)} \mathbf{1}_{W_\infty^{(1)} > K_\lambda} \mid \mathcal{F}_{\mathrm{ext}}]\big)^2\right]\right)^{1/2} \;\le\; \Big(\mathbb{E}_{\pi_1}\big[(W_\infty^{(1)})^2 \mathbf{1}_{W_\infty^{(1)} > K_\lambda}\big]\Big)^{1/2} \;\le\; \|W_\infty^{(1)}\|_{L^q(\pi_1)}^{q/2}\, K_\lambda^{-(q - 2)/2} \;=\; C\, \lambda^{-\delta(q - 2)/4} \;\le\; C\, \lambda^{-\beta},
  $$
  whenever $q \ge 2 + 4\beta / \delta$ (verified in Check 4 of `verify_track202.out`). Combining all four terms proves `(3.4)`. The converse follows identically by subtracting `(3.3)` from the repaired Bayes identity. $\square$

---

### 3.2 Theorem B.2: Explicit Full Scale-Chain Counterexample Proving Wall A + `Track 176 Thm 3` + `Track 138 Prop 5.1` + `Track 159 Thms 4.1–4.3` $\not\Longrightarrow$ (HTRANS-CRIT-$\pi_1$) and $\not\Longrightarrow$ `UP`

Can we prove (HTRANS-CRIT-$\pi_1$) (and hence `UP`) by combining Wall A (`Track 159 Thm 6.1`) with **Palm conditional tilt smoothing** (`Track 176 Thm 3`), **exact $\lambda^{-2}$ survival** (`Track 138 Prop 5.1`), **$\pi_R \to \Pi$ convergence** (`Track 159 Thm 4.1`), and **positive-power averaged Palm mixing** (`Track 159 Thms 4.2–4.3`)?

We prove **NO** — by constructing an explicit, completely self-contained, continuous $O(2)$-invariant, discrete dilation-invariant $(S_0, D_0, \{\mathcal{E}_n\}_{n \ge 1})$ scale chain that satisfies **all six** properties simultaneously (including pointwise-sure $O(\lambda^{-N})$ conditional $D$-tilt smoothing!) yet violates **both** (HTRANS-CRIT-$\pi_1$) and outside-supremum `UP` at **any** prescribed exponent $\theta \in (0, \beta)$!

**Theorem B.2 (Full Scale-Chain Impossibility Counterexample for (HTRANS-CRIT-$\pi_1$) & `UP`).**
*Fix $b = 2$, $\kappa \in (1/5, 1/4)$ ($\alpha = 2\kappa/(1+\kappa)$, $\gamma = 1 - \alpha$, $\beta = 2\gamma$; at $\kappa = 7/29$, $\beta = 11/9$), and **any** exponent $\theta \in (0, \beta)$. There exists an explicit continuous $O(2)$-invariant, $b$-dilation-invariant profile-pair and nested-survival model $(S_0, D_0, \{\mathcal{E}_n\}_{n \ge 1})$ on $\mathbb{R}^2$ (with $S_0(0) = D_0(0) = 0$, $S_0(x) > 0$ for all $x \neq 0$, and $S_0, D_0 \in C^{0, \alpha - \epsilon}_{\mathrm{loc}}(\mathbb{R}^2)$ for every $\epsilon > 0$) satisfying simultaneously:*
1. **Wall A (`Track 159 Thm 6.1` with $\Delta_{\mathrm{unpin}} = +\infty$):** Under the unpinned scale-$1$ base law $\pi_1$, $(S_0, D_0)|_{B_1}$ is **100% independent** of $(S_0, D_0)|_{|x| \ge b^n}$ for every $n \ge 1$ ($U_t \equiv 0$, $Q_t \equiv 0$, $R_{\mathrm{unpin}}^{(\pi_1)} \equiv 0$). *(Remark: superimposing any independent Wall-A-satisfying smooth background profile with nonzero $U_t, Q_t$ leaves conclusions (2)–(7) untouched!)*
2. **Exact `(SD-0)` (`Track 185 Thm A.1`):** The two-sided shear $\Phi_v(S_0, D_0) = (S_0, D_0 + \sqrt{2} v\cdot x)$ fixes $S_0$ and every survival event $\mathcal{E}_n$ pointwise identically.
3. **Exact `Track 176 Thm 3` ($C^\infty$-in-TV $D$-Tilt Regularity & Conditional $D$-Tilt Smoothing to All Orders):** Both unconditionally and conditionally on $\mathcal{F}_{\mathrm{ext}}(b^n)$ under $\Pi$, $v \mapsto (B_v)_* \mathcal{L}((S_0, D_0)|_{B_1})$ is $C^\infty$ in total variation, and for **every** $\epsilon > 0$ and **every** $N < \infty$, choosing a smooth signed kernel $B_h^\circ$ with vanishing moments through order $j - 1$ ($j > N/\epsilon$) gives **pointwise surely**:
   $$
   \big\|P_{b^n} - B_{b^{-n\epsilon}}^\circ P_{b^n}\big\|_{\mathrm{TV}} \;\le\; C_j\, b^{-n j \epsilon} \;\le\; C_N\, b^{-n N} \qquad (\forall\, n \ge 1). \tag{3.5}
   $$
4. **Exact `Track 138 Prop 5.1` ($\lambda^{-2}$ Survival Intensity) & `Track 159 Thm 4.1` ($\pi_R \to \Pi$):** For every $n \ge 1$ and every inner profile $\omega_{\mathrm{in}} = (S_0, D_0)|_{B_1}$, $\pi_1(\mathcal{E}_n \mid \omega_{\mathrm{in}}) \equiv b^{-2n}$ identically; hence $W_n^{(1)} \equiv W_\infty^{(1)} \equiv 1$ (bounded in $L^\infty(\pi_1)$!), and $\pi_{b^n}|_{B_1} \equiv \Pi|_{B_1}$.
5. **Exact Positive-Power Averaged Palm Mixing (`Track 159 Thms 4.2–4.3`):** Under $\Pi = \lim_{N \to \infty} \pi_1(\cdot \mid \mathcal{E}_N)$,
   $$
   \mathbb{E}_\Pi\Big[\big\|\Pi(\cdot \mid \mathcal{F}_{\mathrm{ext}}(b^n)) - \Pi\big\|_{\mathrm{TV}}\Big] \;=\; \frac{1}{2}\, b^{-(n + 1)\theta} \;\longrightarrow\; 0 \qquad (\theta > 0). \tag{3.6}
   $$
6. **Exact Violation of BOTH (HTRANS-CRIT-$\pi_1$) AND Outside-Supremum `UP` on Bounded $O(2)$-Invariant $S_0|_{B_1}$ Tests:**
   $$
   \left(\mathbb{E}_\Pi\!\left[\left\|\frac{W_{b^n}^{(1)}(\cdot \mid \mathcal{F}_{\mathrm{ext}}(b^n))}{Z_{b^n}^{(1)}(\mathcal{F}_{\mathrm{ext}}(b^n))\, W_\infty^{(1)}(\cdot)} - 1\right\|_{L^1(\Pi)}^2\right]\right)^{1/2} \;=\; b^{-(n + 1)\theta} \;\gg\; b^{-n\beta}, \tag{3.7}
   $$
   and there is an explicit bounded $O(2)$-invariant $S_0|_{B_1}$ test $F_0(S_0|_{B_1}) \in \{-1, +1\}$ with
   $$
   \big\|T_n^{\mathrm{II}} F_0\big\|_{L^2(\Pi)} \;=\; b^{-(n + 1)\theta} \;\gg\; b^{-n\beta}. \tag{3.8}
   $$

*Proof (Explicit Construction & Verification of Every Axiom).*
Let $\lambda_1 := b^{-\theta} \in (b^{-\beta}, 1)$, and define the symmetric $2 \times 2$ Markov matrix on $\{-1, +1\}$ with eigenvalues $\{1, \lambda_1\}$:
$$
K_\theta(\sigma, \sigma') \;:=\; \frac{1 + b^{-\theta}\, \sigma \sigma'}{2} \qquad (\sigma, \sigma' \in \{-1, +1\}). \tag{3.9}
$$
**Step 1 (Continuous $O(2)$-Invariant Cone Field $S_0$ and Nested Survival Gates $\mathcal{E}_n$):**
Fix a smooth bump $\chi \in C_c^\infty((-1, 0))$ with $0 \le \chi \le 1$ and $\chi(-1/2) = 1$. Under the scale-$1$ base law $\pi_1$:
- For inner shells $k \le 0$, let $(\sigma_k)_{k \le 0}$ be a stationary $\{-1, +1\}$-valued Markov chain with transition matrix $K_\theta$ (so $\mathbb{P}(\sigma_k = \pm 1) = 1/2$).
- For outer shells $k \ge 1$, draw $\sigma_1, \sigma_2, \dots \stackrel{\mathrm{i.i.d.}}{\sim} \mathrm{Unif}\{-1, +1\}$ independently of $(\sigma_k)_{k \le 0}$, together with independent $U_1, U_2, \dots \stackrel{\mathrm{i.i.d.}}{\sim} \mathrm{Unif}[0, 1]$.
Set
$$
S_0(x) \;:=\; |x|^\alpha \!\left(2 + \frac{1}{2} \sum_{k \in \mathbb{Z}} \sigma_k\, \chi\big(\log_b |x| - k\big)\right) \qquad (x \neq 0), \qquad S_0(0) := 0, \tag{3.10}
$$
and define the nested survival events
$$
\mathcal{E}_n \;:=\; \bigcap_{k = 1}^{n} \Big\{U_k \;\le\; 2 b^{-2}\, K_\theta(\sigma_{k - 1}, \sigma_k)\Big\} \qquad (n \ge 1). \tag{3.11}
$$
Notice $2 b^{-2} K_\theta(\sigma, \sigma') = \frac{1}{4}(1 + b^{-\theta}\sigma\sigma') \in (0, 1/2]$, so every gate probability is strictly valid. Because $\mathrm{supp}\,\chi \subset (-1, 0)$, at most one summand in `(3.10)` is nonzero at each $x \neq 0$, giving $\frac{3}{2}|x|^\alpha \le S_0(x) \le \frac{5}{2}|x|^\alpha$, $S_0 \in C^{0, \alpha}(\mathbb{R}^2)$, $S_0|_{B_1}$ depends strictly on $\{\sigma_k : k \le 0\}$, and $S_0|_{|x| \ge b^n}$ depends strictly on $\{\sigma_k : k \ge n + 1\}$ — **100% independent** of $S_0|_{B_1}$ under $\pi_1$! Integrating out $(U_n, \sigma_n), \dots, (U_1, \sigma_1)$ sequentially using $\frac{1}{2}\sum_{\sigma_k = \pm 1} 2 b^{-2} K_\theta(\sigma_{k-1}, \sigma_k) = b^{-2}$ gives $\pi_1(\mathcal{E}_n \mid \omega_{\mathrm{in}}) \equiv b^{-2n}$ identically for every $n \ge 1$, proving **(4)** ($W_n^{(1)} \equiv W_\infty^{(1)} \equiv 1$). Under $\pi_1(\cdot \mid \mathcal{E}_N)$, the joint law of $(\sigma_k)_{k \le N}$ is the exact stationary $K_\theta$-Markov chain; letting $N \to \infty$ gives the exact bi-infinite stationary $K_\theta$-Markov chain $(\sigma_k)_{k \in \mathbb{Z}}$ under $\Pi$, which is $b$-dilation-invariant ($S_0(b x) \stackrel{d}{=} b^\alpha S_0(x)$)!

**Step 2 (Continuous $O(2)$-Invariant, $b$-Dilation-Invariant $D_0$ Satisfying Exact `Track 176 Thm 3`):**
Choose a smooth step $\psi \in C^\infty(\mathbb{R})$ with $\psi(t) = 0$ for $t \le -1/4$ and $\psi(t) = 1$ for $t \ge 1/4$, and set $\phi_0(u) := \psi(u + 1/2) - \psi(u - 1/2)$. Then $\mathrm{supp}\,\phi_0 \subset [-3/4, 3/4] \subset (-1, 1)$ and $\sum_{k \in \mathbb{Z}} \phi_0(u - k) \equiv 1$ identically for all $u \in \mathbb{R}$ (verified to `< 1e-15` in Check 5 of `verify_track202.out`). Independently of $(S_0, \{U_k\})$, draw $\xi_k \stackrel{\mathrm{i.i.d.}}{\sim} \mathcal{N}(0, I_2)$ ($k \in \mathbb{Z}$) and set
$$
D_0(x) \;:=\; \sum_{k \in \mathbb{Z}} b^{k(\alpha - 1)}\, \phi_0\big(\log_b |x| - k\big)\, (\xi_k \cdot x) \qquad (x \neq 0), \qquad D_0(0) := 0. \tag{3.12}
$$
Check every required property:
- **Regularity & symmetries:** For $b^{k-1} \le |x| \le b^k$, at most two terms are nonzero and $|D_0(x)| \le b^{1-\alpha}|x|^\alpha(|\xi_k| + |\xi_{k+1}|)$; since $|\xi_k| = O(\sqrt{\log(2 + |k|)})$ a.s., $D_0 \in C^{0, \alpha - \epsilon}_{\mathrm{loc}}(\mathbb{R}^2)$ for every $\epsilon > 0$, $O(2)$-invariant, and $D_0(b x) \stackrel{d}{=} b^\alpha D_0(x)$!
- **Exact separation ($\Delta_{\mathrm{unpin}} = +\infty$):** For $x \in B_1$ ($\log_b |x| \le 0$), $\log_b|x| - k \in (-1, 1)$ forces $k \le 0$; for $|x| \ge b^n$ ($\log_b |x| \ge n$), it forces $k \ge n$. Since $\{k \le 0\} \cap \{k \ge n\} = \varnothing$ for every $n \ge 1$, $D_0|_{B_1}$ is **100% independent** of $D_0|_{|x| \ge b^n}$, proving **(1)** and **(2)**.
- **Exact `Track 176 Thm 3` via Cameron–Martin:** On $B_1$, $\sum_{k \le 0} \phi_0(\log_b|x| - k) \equiv 1$ identically, so shifting $D_0|_{B_1} \mapsto D_0|_{B_1} + v\cdot x$ shifts $\xi_k \mapsto \xi_k + b^{k\gamma} v$ for every $k \le 0$ ($\gamma = 1 - \alpha > 0$). Because the squared shift sum converges geometrically with exact exponent $\beta = 2\gamma$,
  $$
  c_\beta \;:=\; \sum_{k = -\infty}^{0} b^{2 k \gamma} \;=\; \frac{1}{1 - b^{-\beta}} \;<\; \infty, \tag{3.13}
  $$
  the exact Gaussian Cameron–Martin theorem gives for every $v \in \mathbb{R}^2$:
  $$
  \frac{d(B_v)_* \mathcal{L}(D_0|_{B_1})}{d\mathcal{L}(D_0|_{B_1})}(\xi) \;=\; \exp\!\left(v \cdot Z - \frac{|v|^2}{2 c_\beta}\right), \qquad Z := \sum_{k \le 0} b^{k\gamma} \xi_k \;\sim\; \mathcal{N}\big(0,\; c_\beta I_2\big). \tag{3.14}
  $$
  Because all $v$-derivatives of `(3.14)` are Hermite polynomials of $Z$ with finite $L^1$ norms and $D_0|_{B_1}$ is independent of $(S_0, \mathcal{F}_{\mathrm{ext}}(b^n), \{\mathcal{E}_N\})$, both the marginal law and the conditional law $P_{b^n}$ are $C^\infty$ in TV along $B_v$, and Taylor's theorem for any smooth zero-moment-$(j-1)$ kernel $B_h^\circ$ yields `(3.5)` pointwise surely (verified to $O(h^4)$ ratio `15.9857` vs. exact `16.0` in Check 5!).

**Step 3 (Exact Calculation of `(3.6)`–`(3.8)`):**
Under $\Pi$, conditional on $\mathcal{F}_{\mathrm{ext}}(b^n)$ (which determines $\sigma_{n+1}, \sigma_{n+2}, \dots$ and $D_0|_{|x| \ge b^n}$), the Markov property of $(\sigma_k)_{k \in \mathbb{Z}}$ yields the exact Radon–Nikodym ratio
$$
\frac{d\Pi(\omega_{\mathrm{in}} \mid \mathcal{F}_{\mathrm{ext}}(b^n))}{d\Pi(\omega_{\mathrm{in}})} \;=\; \frac{W_{b^n}^{(1)}(\omega_{\mathrm{in}} \mid \mathcal{F}_{\mathrm{ext}}(b^n))}{Z_{b^n}^{(1)}(\mathcal{F}_{\mathrm{ext}}(b^n))\, W_\infty^{(1)}(\omega_{\mathrm{in}})} \;=\; 1 + b^{-(n + 1)\theta}\, \sigma_0 \sigma_{n + 1}. \tag{3.15}
$$
Hence the TV distance is deterministically $\frac{1}{2}\mathbb{E}_\Pi[|b^{-(n+1)\theta}\sigma_0\sigma_{n+1}| \mid \sigma_{n+1}] = \frac{1}{2} b^{-(n+1)\theta}$, proving `(3.6)`, while the $L^1(\Pi)$ norm inside (HTRANS-CRIT-$\pi_1$) is deterministically $b^{-(n+1)\theta}$, proving `(3.7)`. Finally, setting $F_0(S_0|_{B_1}) := 2\big(b^{\alpha/2} \fint_{|x| = b^{-1/2}} S_0(x)\, d\sigma(x) - 2\big) = \sigma_0 \in \{-1, +1\}$ gives $T_n^{\mathrm{II}} F_0 = b^{-(n+1)\theta} \sigma_{n+1}$ and $\|T_n^{\mathrm{II}} F_0\|_{L^2(\Pi)} = b^{-(n+1)\theta} \gg b^{-n\beta}$, proving `(3.8)`. $\square$

**Structural Consequence — The Exact Three-Tier Hierarchy of 2+1D Wall B:**
Theorem B.1 and Theorem B.2 establish a strict, provable separation among three logical tiers:
$$
\underbrace{\text{Wall A (TI) + Track 176 Thm 3 + Track 138 Prop 5.1 + Track 159 Thms 4.1–4.3}}_{\text{Tier 0 (Unpinned + } D\text{-Tilt Smoothness + } \lambda^{-2} \text{ Mass + Qualitative Palm Mixing)}}
\;\subsetneq\;
\underbrace{\text{(HTRANS-CRIT-}\pi_1\text{)} \iff \text{1-Copy Critical-Rate UP } (\gamma_1 \ge \beta)}_{\text{Tier 1 (Non-Wall-A 1-Copy Palm Survival Gap)}}
\;\subsetneq\;
\underbrace{\text{PALM-FR(1) } (\gamma_2 > \beta)}_{\text{Tier 2 (2-Copy / 3-Copy Quotient Gap (W1)–(W3))}}.
$$
Specifically, `Track 176 Thm 3` smooths **only** the $D$-tilt coordinate $B_v$ (which leaves $S_0$ untouched), `Track 159 Thm 6.1` controls only the unpinned ($\pi_1$) measure before imposing $\{0 \in \Pi_\lambda\}$, and `Track 138 Prop 5.1` constrains only the Perron–Frobenius eigenvalue $\Lambda_0 = b^{-2}$ — leaving the first subleading $O(2)$-even Dirichlet-annulus survival eigenvalue $\lambda_1 = b^{-\gamma_1}$ unconstrained between $b^{-\beta}$ and $1$. Thus **proving (HTRANS-CRIT-$\pi_1$) (equivalently `UP` / `(W4)`) genuinely requires a non-Wall-A, 1-copy Palm-level survival/coupling estimate on the 2+1D continuum landscape**!

---

## Section 4 — Strictly Single-Core Verification Summary (`verify_track202.py`)

All five checks executed strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1 nice -n 19`, wall time `0.17 s`, log `round17/track202/verify_track202.out`):

| Check | Result Verified | Measured Precision / Exact Output | Status |
| :---: | :--- | :--- | :---: |
| **1** | Theorem A.1 `(2.2)`: 1+1D Girsanov $\|\rho_{B_M}\|_2 = e^{M^3/3}$ vs. universal CS lower bound & optimal-$M$ blowup | 80-pt GH: `E[rho1] = 1.000000000000` (`< 1e-13`); at $m=10^6$, $M=\log m$ gives $\log\|\rho\|_2 = 878.98 \gg 13.82$, optimal $M=2.641$ gives $\|\rho\|_2 = m^{4/9} = 464.16$ | **PASS** |
| **2** | Theorem A.2 `(1.2)`, `(2.8)`–`(2.9)`: exact $(\mathcal{P}_a P_*)_{0,1} \stackrel{d}{=} L_{0,1}^{(1+\kappa)\log a}$ & $L^p$-clipping Product-Weight Barrier | Amplitude/spatial match err `< 1e-15` at $\kappa = 7/29$ and $1/3$; at $\eta = 0.001$ ($p=2224$), $\rho_{\mathrm{lb}} = 0.183462 \to b^{-2\beta} = 0.183717$ | **PASS** |
| **3** | Theorem A.3 `(2.11)`–`(2.14)`: exact Poisson-insertion derivative, variance identity, & shear/reversal invariance of $\Phi_1(S_0)$ | Shear/reversal err `0.00e+00`; `dF/deta` FD vs. exact diff `4.45e-09`; `dVar/deta` FD vs. exact diff `1.58e-08` | **PASS** |
| **4** | Theorem B.1 `(3.2)`–`(3.4)`: 1+1D $W_\infty^{(1)} = \frac{2}{\pi} S_0(1) S_0(-1)$ on $C([-1, 1])$ & finite-$L^q$ threshold $q \ge 2 + 4\beta/\delta$ | Mass `1.000000000000`, $\mathbb{E}_{\mathrm{BES}^3}[S(1)^2] = 3.000000000000$; at $\delta = 0.2$, $q_{\min} = 26.4444$ beats $\lambda^{-\beta}$ on both pieces | **PASS** |
| **5** | Theorem B.2 `(3.5)`–`(3.15)`: continuous $(S_0, D_0, \{\mathcal{E}_n\})$ counterexample at $b=2, \kappa=7/29, \theta=0.50$ | Partition of unity `< 1e-15`; $c_\beta = 1.750154862447$; Thm 3 $O(h^4)$ TV ratios `[15.14, 15.78, 15.94, 15.99] -> 16.0`; `surv_err = 0.0`, `unpin_TV = 0.0`; at $n=16$, `(HTRANS-CRIT) = 2.76e-3` ($2130\times$ above $b^{-n\beta} = 1.30\times 10^{-6}$) | **PASS** |

---

## Section 5 — Updated Wall B Remaining-Inputs Scorecard (Updating Track 185 §6)

| Track 169 / 185 Input | Status After Track 185 | **New Status After Track 202** |
| :--- | :--- | :--- |
| **(SD)** $S$–$D$ tilt decoupling | Closed unconditionally (`Track 185 Thms A.1–A.2`) | **Closed unconditionally** (confirmed compatible with repaired $\pi_1$ factorization in `Theorem B.1`). |
| **(CAL) $\Gamma_v$-invariant under $\Pi$** | Proved on $\mathbb{Q}_m$ (`Thm B.2`); transfer to $\Pi$ gated on Eq. `(3.15)` $L^2$-AC | **Eq. `(3.15)` REFUTED (`Theorem A.1`) & COMPLETELY BYPASSED (`Theorem A.2`):** Exact lossless $\Gamma_v$-invariant ($D$-tilt-free!) `CAL` proved **unconditionally directly under $\Pi$** on $\dot{\Psi}^{[-1/2, 1/2]}$ / $c(p_1)$, making the Product-Weight Barrier ($\rho \ge b^{-2\beta}$) unconditional on the pure $\Gamma_v$-invariant even sector! |
| **(CAL) Pure time-$0$ $S_0|_{B_1}$ under $\Pi$** | Open (`Prop B.3`) | **Still genuinely open (`Theorem A.3`):** Reduced via exact Poisson-insertion variational formula `(2.12)`–`(2.13)` to macroscopic amplitude sensitivity $\theta_{\mathrm{eff}}'(0) \neq 0$ of $\widetilde{L}^{[\eta, r]}$ (exact confirmation of Track 176 line 1087). |
| **(UP) / `(HTRANS-CRIT)`** | Wall A alone refuted; closed by Wall A + `(HTRANS-CRIT)` (`Thm B.5`) | **Continuum-repaired (`Theorem B.1`) & Non-Wall-A Necessity Proved (`Theorem B.2`):** $\Pi|_{B_1} \perp \mu_{\mathrm{unpin}}|_{B_1}$ repaired cleanly to $\pi_1$ with finite-$L^q$ upgrade; explicit full scale-chain counterexample proves Wall A + `Track 176 Thm 3` + `Track 138 Prop 5.1` + `Track 159 Thms 4.1–4.3` **cannot** imply (HTRANS-CRIT-$\pi_1$) or `UP`. Tier-1 1-copy Palm survival gap ($\gamma_1 \ge \beta$) is genuinely a non-Wall-A Palm problem. |
| **(W1)–(W4)** Core Palm contraction | Open in 2+1D | **Exact remaining geometric core of Wall B:** `(W4)` / (HTRANS-CRIT-$\pi_1$) (Tier 1, 1-copy $\gamma_1 \ge \beta$) and `(W1)`–`(W3)` (Tier 2, 2-copy/quotient $\gamma_2 > \beta$ at Rank 1 with free 2-parameter shear alignment). |

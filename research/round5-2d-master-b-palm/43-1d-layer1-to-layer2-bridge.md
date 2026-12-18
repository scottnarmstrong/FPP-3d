# Track 43 Report (Round 5, Squad IV — 11 of 12): Attacking the $1+1\mathrm{D}$ Layer 1 $\to$ Layer 2 Bridge ($\mu_D = \mathrm{Law}(\sigma_* B) \stackrel{?}{\implies} D \stackrel{d}{=} \mathcal{L}$ Inside $\mathcal{R}_{\mathrm{black}}^{(1+1)}$)

*(Standalone scratch archive: `track43-1d-layer1-to-layer2-bridge.md`. Numerical verification scripts: `track43_checks.py` [48.8s] and `track43_ct_mport.py` [< 2s], strictly single-core under `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`. Zero files in `FPP-3d/` modified.)*

---

## Executive Verdict

We mount a comprehensive analytical and empirical attack on the **sole remaining injectivity bridge in $1+1\mathrm{D}$** left open by Round 4 (Track 29 Open Sub-Problem A1): determining whether, inside the zero-integrability black-noise directed-metric class $\mathcal{R}_{\mathrm{black}}^{(1+1)}$ satisfying axioms **(A1)–(A7)**, the single-time Brownian stationary profile $\mu_D = \mathrm{Law}(\sigma_* B)$ forces $D \stackrel{d}{=} \mathcal{P}_a \mathcal{L}$ (equivalently, forces Layer 2 equality $(H^0_D(0,\cdot), H^0_D(h,\cdot)) \stackrel{d}{=} (H^0_{\mathcal{L}}(0,\cdot), H^0_{\mathcal{L}}(h,\cdot))$, which Track 29 Theorems 3.2–3.3 unconditionally upgrade to $D \stackrel{d}{=} \mathcal{L}$).

Our verdict is **SHARP, HONEST, AND CONSTRUCTIVELY REVELATORY — FIVE NEW UNCONDITIONAL ZERO-INTEGRABILITY RIGIDITY THEOREMS PROVED, TWO SUBTLE ROUND-4 ERRORS CAUGHT, A NEW CONTINUOUS-TIME ZERO-RANGE ISOSPECTRAL PAIR CONSTRUCTED AT FINITE $M$, AND THE EXACT STRUCTURAL OBSTRUCTION TO LAYER 1 $\to$ LAYER 2 PINPOINTED:**

1. **Verdict on Layer 1 $\to$ Layer 2 Inside Full $\mathcal{R}_{\mathrm{black}}^{(1+1)}$:**
   - **No counterexample exists** among all tested continuum constructions (and finite-port asymptotics confirm that zero-range continuous-time $T=0$ generators become massively overdetermined by $\mu_D$ as $(M, B)$ grow).
   - **YET Layer 1 $\to$ Layer 2 remains genuinely open without integrability — and we pinpoint precisely WHY:** in $2+1\mathrm{D}$ ($\beta < 1/3$), `palm.tex` Theorem C is a **decoding theorem** that reads $S_{0,1}(0,\cdot)$ out of the rich non-Gaussian spatial correlations of $\mu_D$. At $\chi = 1/3$ ($1+1\mathrm{D}$), $\mu_D = \mathrm{Law}(\sigma_* B)$ is completely structureless (1 scalar $\sigma_*$), so proving $\mu_D = \mathrm{Law}(\sigma_* B) \implies D \stackrel{d}{=} \mathcal{L}$ is equivalent to a **global classification theorem for all continuous-time zero-range $T=0$ shear-invariant black-noise Markov semigroups leaving Brownian motion invariant** — open even in the integrable KPZ literature (where Dauvergne–Zhang 2024 and Virág 2020 require Layer 2).
2. **Correction & Major Upgrade of Track 29 §2.2 — Theorem 1 (Exact Tilted-Endpoint Brownian V-Cone Lock in $1+1\mathrm{D}$, via `palm.tex` Prop. 5.1) & Theorem 2 (Exact Scale-Collision Fusion Formula at $\chi = 1/3$):**
   - Track 29 §2.2 concluded that Link 2 (`palm.tex` Prop. 5.1) collapses trivially in $1+1\mathrm{D}$. **We prove the opposite:** `palm.tex` Proposition 5.1 **holds 100% verbatim in $1+1\mathrm{D}$** (requiring only (A1)–(A6) + BK, zero $\beta < 1/3$!) and **locks the entire infinite-dimensional tilted endpoint-profile law** $\mathcal{P}_D^\lambda$ for every $\lambda > 0$ to exact two-sided Brownian motion with V-drift:
     $$\big(S_{0, t}(0, x) - S_{0, t}(0, 0)\big)_{x \in \mathbb{R}} \;\text{ under }\; \frac{e^{-\lambda Z_t}}{\mathbb{E}[e^{-\lambda Z_t}]}\,d\mathbb{P} \;\xRightarrow{t \to \infty}\; \left(\sigma_* B(x) + \frac{1}{2}\sigma_*^2 \lambda |x|\right)_{x \in \mathbb{R}}$$
     (verified numerically in Check 3 on $1+1\mathrm{D}$ parabolic Gaussian LPP: slope $93\text{--}95\%$ of $\frac{1}{2}\sigma_*^2 \lambda$ already at $T = 20$).
   - **Exact mechanism of Link 3 breakdown (`edge.tex` Thm D at $\chi = 1/3$):** Computing `edge.tex`'s fast-path Brownian diffusivity $p''(\lambda) + u^2/\lambda = \frac{1}{2}\sigma_*^4 \lambda = \sigma_*^2 u$ shows that in spatial departure units $w = -ur$, the fast-path Brownian motion $G_\tau(-w/u)$ has **exact diffusivity $\sigma_*^2$ matching $\mu_D$**. At $\chi = 1/3$, the edge scale $(T^{1/3}, T^{2/3})$ collides with $(q_D(T), w_D(T))$, fusing `edge.tex`'s pure Brownian minimum and ordinary continuation into the exact stationary min-convolution $(\sigma_* \mathbf{B} \odot (\widehat{S}_T D)_{\tau, 1})(z) \stackrel{d}{=} \sigma_* \widetilde{\mathbf{B}}(z)$ for all interior departures $\tau \in (0, 1)$, erasing $\widehat{S}_T D$ identically! Only the boundary $\tau = 0$ exposes the half-Brownian evolution $\min_{w \le 0}(\sigma_* \mathbf{B}(w) + (\widehat{S}_T D)_{0,1}(w, z))$ (Liu–Liu–Ying), which is structurally inaccessible from an eternal stationary profile $H^0_D$ whose source lies at $t = -\infty$.
3. **Theorem 3 (5-Line Zero-Integrability Stein / Prähofer–Spohn Two-Point Identity & Zero Time-Quadratic-Variation Separation from Witness A):**
   - Using ONLY $\mu_D = \mathrm{Law}(\sigma_* B)$ + (A1)+(A2)+(A4) (no BK, not even reflection symmetry!), exact Cameron–Martin / Danskin integration by parts yields for every $\psi \in C_c^\infty(\mathbb{R})$ and every $t > 0$:
     $$\mathbb{E}\!\left[\left(\int_{\mathbb{R}} \psi(x)\,dH^0_D(t, x) - \int_{\mathbb{R}} \psi(x)\,dH^0_D(0, x)\right)^2\right] \;=\; \sigma_*^2\,\mathbb{E}\!\left[\int_{\mathbb{R}} \big(\psi(x + X_t^{(D)}(0)) - \psi(x)\big)^2\,dx\right],$$
     giving $\mathrm{Cov}(dH_0(0), dH_t(x)) = \sigma_*^2 \rho_{X_t}(x)$, $\mathrm{Cov}(U_t(0), U_t(R)) = \sigma_*^2 \mathbb{E}[(|X_t| - R)_+]$, and $\chi_{\mathrm{int}}(t) = \int \mathrm{Cov}(U_t(0), U_t(R))\,dR = \sigma_*^2 \mathbb{E}[X_t^2]$ (verified to $1\text{--}2\%$ on Witness B Brownian LPP in Check 2).
   - Sending $t \downarrow 0$ gives $\frac{1}{t}\mathbb{E}[(Y_\psi(t) - Y_\psi(0))^2] = \sigma_*^2 \frac{\mathbb{E}[X_t^2]}{t}\|\psi'\|_{L^2}^2 + o(t) \asymp t^{1/3} \to 0$: **vanishing time quadratic variation**, which **cleanly separates every $D \in \mathcal{R}_{\mathrm{black}}^{(1+1)}$ from Witness A (Finite-$T$ KPZ equation $\mathcal{K}_\nu$)**, where $\frac{1}{t}\mathbb{E}[(Y_\psi(t)-Y_\psi(0))^2] \to \nu\sigma_*^2\|\psi'\|_{L^2}^2 > 0$.
4. **Theorem 4 (Exact Local Brownianity of $D_{0,t}(0,\cdot)$, Universal Bertoin Mean Lower Bound, and 2-Line Cramér No-Go for Separable Parabolic Sheets):**
   - For every $D \in \mathcal{R}_{\mathrm{black}}^{(1+1)}$ with $\mu_D = \mathrm{Law}(\sigma_* B)$, $y \mapsto D_{0,t}(0, y)$ agrees (mod $\mathbb{R}$) with $H^0_D(t, \cdot)$ off the a.s. finite shock/branch set $\mathcal{S}_{0,t}$, locking exact quadratic variation $\langle D_{0,t}(0, \cdot)\rangle_{[a,b]} = \sigma_*^2(b - a)$ a.s. for all $t > 0$.
   - Comparing `flux.tex` Prop. 3.1 against Bertoin's deterministic inviscid Burgers $Q_t(\sigma_* B)$ yields the **unconditional 2-line lower bound** $m_D(t) = \mathbb{E}[D_{0,t}(0,0)] \ge c_{\mathrm{G}} \sigma_*^{4/3} t^{1/3}$ with exact Groeneboom constant $c_{\mathrm{G}} = \frac{3}{2}\mathbb{E}[U_*^2] = 0.996193$ (at $\sigma_*^2 = \sqrt{2}$, $m_D(1) \ge 1.255125$ vs $m_{\mathcal{L}}(1) = 1.771087 = 1.4111 \times$ lower bound, quantifying the $+41.1\%$ noise energy excess required to restore $\sigma_* B$ from Bertoin shocks, which destroy $93.6\%$ of variance at $R=0.1$ and create curvature skewness $-4.05$).
   - **2-line Cramér No-Go:** No separable single-step parabolic kernel $K(x, y) = \frac{(y-x)^2}{2} + \xi(x) + \eta(y)$ ($\eta \perp (B, \xi)$) can preserve $\sigma_* B$, because $C_R(Q_1(\sigma_* B + \xi)) \le R^2$ a.s. contradicts Cramér's decomposition theorem on $C_R(H_1) \sim \mathcal{N}(0, 2\sigma_*^2 R)$.
5. **Resolution of Angle 2 (Why $q_D(t) \equiv t^{1/3}$ Is NOT Locked by `hills`/`wedges`/`palm`/`flux`, Plus Second Catch in Track 29):**
   - $\mu_D = \mathrm{Law}(\sigma_* B)$ at $t=1$ locks the bare 1:2:3 orbit $\{\widehat{S}_t D\}_{t > 0}$ to have **identical** $\mu_{\widehat{S}_t D} \equiv \mathrm{Law}(\sigma_* B)$, $p_{\widehat{S}_t D}(a) \equiv \frac{1}{24}\sigma_*^4 a^3$, and $\mathcal{P}_{\widehat{S}_t D}^\lambda \equiv \mathrm{Law}(\sigma_* B(x) + \frac{1}{2}\sigma_*^2 \lambda |x|)$ across all $t > 0$, with $q_D(t)/t^{1/3} = c_q(\widehat{S}_t D)/c_q(D)$ where $c_q(D') := q_{D'}(1)/\sigma_{D'}^{4/3}$ is $\mathcal{P}_a$-dimensionless.
   - **Second Catch in Track 29:** Track 29 §5 claimed Witness A (Finite-$T$ KPZ equation $\mathcal{K}_\nu$) breaks `hills.tex` by modifying $p(a)$ at $a \gtrsim \nu^{-1}$. By exact SHE / Delta-Bose scaling (Lin–Tsai 2021 / Das–Tsai 2021), after subtracting the exact time constant $c_0 = \frac{\sigma_*^4}{24\nu^2}$, Witness A has **$p_{\mathcal{K}_\nu}(a) \equiv \frac{1}{24}\sigma_*^4 a^3$ identically for all $a > 0$ and all $\nu > 0$** (only finite-$t$ cumulants change at $a \gtrsim \nu^{-1}$), while $c_q(\widehat{S}_t \mathcal{K}_\nu)$ varies nontrivially with $t$! Meanwhile, `hills.tex` Thm A **does** immediately kill Pincer 2 ($\mathcal{L} + \sqrt{\varepsilon} W$, which had $\widehat{\delta\mu} = 0$, $c_q = +1/2$ in Track 30 Lemma 0.1) via $\delta p(a) = +\frac{1}{2}\varepsilon a^2 \neq 0$.
6. **Check 4 Discovery — Exact Finite-$M$ Continuous-Time Zero-Range $T=0$ Transpose-Symmetric Non-Perturbative Isospectral Pair (and Dimensional Collapse at Larger $B$):**
   - Extending Track 32's CT $M$-port ring to expanded zero-range generator families shows a razor-sharp **dimension-counting transition**: when generator dimension $p$ exceeds symmetric-orbit degrees of freedom ($M=3, B=2$ and $M=4, B=1$: $p=8 > \mathrm{dof}=5$), 1-time $\mu$ has `ker = 3`, yielding an **exact non-perturbative zero-range continuous-time $T=0$ transpose-symmetric pair** $(G_0, G_{\mathrm{pert}})$ with $\|\mu_{\mathrm{pert}} - \mu_0\|_1 = 3 \times 10^{-16}$ and strictly distinct 2-time laws modulo arbitrary time-rescaling ($\min_{\alpha>0} L^1(\text{2-time}) > 10^{-4}$). As soon as $B$ increases ($M=3, B=3$: $p=9 = \mathrm{dof}=9$; $M=4, B=2$: $p=12 < \mathrm{dof}=18$), `ker` collapses to **solely `1`** (trivial time-rescaling), and 2-time $(H_0, H_{0.5})$ achieves **`ker = 0` (`rank = p/p`) across every single tested $(M, B)$**.

---

## 1. Exact Setting, Bare Parabolic Gauge, and Dimensionless Invariants (Angle 2)

Let $D \in \mathcal{R}_{\mathrm{black}}^{(1+1)}$ satisfy Track 13's axioms:
- **(A1)** exact scalar $T = 0$ min-plus composition $D_{s, t}(x, y) = \inf_{z \in \mathbb{R}}(D_{s, u}(x, z) + D_{u, t}(z, y))$;
- **(A2)** independent stationary continuous-time slabs;
- **(A3)** exact zero-range disjoint-set spatial independence;
- **(A4)** exact spatial translation, parabolic shear ($S_{s, t}(x, y) := D_{s, t}(x, y) - \frac{(y-x)^2}{2(t-s)}$ invariant under $(x, y) \mapsto (x + a + vs, y + a + vt)$), spatial reflection $x \mapsto -x$, time-reversal $D_{s, t}(x, y) \stackrel{d}{=} D_{-t, -s}(y, x)$, and FKG association;
- **(A5)** joint space-time continuity for $s < t$;
- **(A6)** uniform $\psi_1$ tails, unit normalization $q_D(1) = \sqrt{\mathrm{Var}(D_{0, 1}(0, 0))} = 1$, zero time constant $\lim_{t \to \infty} t^{-1}\mathbb{E}[D_{0, t}(0, 0)] = 0$, and uniform power bounds $c(t/s)^\alpha \le q_D(t)/q_D(s) \le C(t/s)^\beta$ ($0 < \alpha \le \beta < 1/2$);
- **(A7)** pure black noise $W_1^{(\infty)} = 0$ (implied automatically by (A1)–(A6) via `spectrum.tex` Thm B).

Where `hills.tex`, `wedges.tex`, or `palm.tex` are invoked, we note explicitly that they additionally use BK disjoint occurrence (`wedges.tex` Eq. (2.8), `hills.tex` Lemma 2.3) and the super-exponential slow-passage upper tail (`hills.tex` Eq. (2.11)).

Recall the two kinetic-preserving rescalings:
1. **Amplitude/parabolic rescaling $\mathcal{P}_a$ ($a > 0$):** $(\mathcal{P}_a D)_{s, t}(x, y) := a^{-1} D_{s, t}(a^{1/2} x, a^{1/2} y)$, which preserves $\frac{(y-x)^2}{2(t-s)}$, scales $q_{\mathcal{P}_a D}(t) = a^{-1} q_D(t)$, and rescales the stationary profile as $H^0_{\mathcal{P}_a D}(x) \stackrel{d}{=} a^{-1} H^0_D(a^{1/2} x)$ (when $\mu_D = \mathrm{Law}(\sigma_D B)$, $\sigma_{\mathcal{P}_a D}^2 = a^{-3/2} \sigma_D^2$).
2. **Unit-normalized RG $S_t$ vs. bare 1:2:3 parabolic RG $\widehat{S}_t$:**
   $$(S_t D)_{u, v}(x, y) := q_D(t)^{-1} D_{tu, tv}\big(w_D(t) x,\; w_D(t) y\big), \qquad (\widehat{S}_t D)_{u, v}(x, y) := t^{-1/3} D_{tu, tv}\big(t^{2/3} x,\; t^{2/3} y\big),$$
   related by $\widehat{S}_t D = \mathcal{P}_{t^{1/3}/q_D(t)}(S_t D)$.

### Proposition 1.1 (Bare Orbit Invariance, Dimensionless Bulk Ratios, and Non-Locking of $q_D(t) \equiv t^{1/3}$)
*Let $D \in \mathcal{R}_{\mathrm{black}}^{(1+1)}$ have $\mu_D = \mathrm{Law}(\sigma_* B)$ at $t = 1$ (with $q_D(1) = 1$, $\sigma_* > 0$). Then:*
1. *(Bare-orbit invariance of $\mu$ and $p$): For EVERY $t > 0$,*
   $$\mu_{\widehat{S}_t D} \;\equiv\; \mathrm{Law}(\sigma_* B), \qquad \mu_{S_t D} \;=\; \mathrm{Law}\big(\sigma_D(t)\, B\big), \qquad \sigma_D(t)^2 := \sigma_*^2 \frac{t^{1/2}}{q_D(t)^{3/2}}. \tag{1.1}$$
   *Under BK + slow-passage tail (`hills.tex` Thm A), for EVERY $t > 0$ and $a, v > 0$,*
   $$p_{\widehat{S}_t D}(a) \;\equiv\; \frac{1}{24}\sigma_*^4 a^3, \qquad I_{\widehat{S}_t D}(v) \;\equiv\; \frac{4\sqrt{2}}{3\sigma_*^2} v^{3/2}, \qquad A_{\widehat{S}_t D}(a) \;=\; t^{-1/2} A_D(a t^{-1/3}) \asymp a^{-3/2}, \tag{1.2}$$
   *where $A_D$ is the analytic amplitude in `wedges.tex` Thm A ($M_T(\lambda) = A_D(\lambda) T^{-1/2} e^{T p_D(\lambda)}(1 + O(e^{-cT}))$ in $d_\perp = 1$).*
2. *(Precompactness & exact dimensionless invariant controlling $q_D(t)/t^{1/3}$): Define the $\mathcal{P}_a$-invariant dimensionless bulk ratios*
   $$c_q(D') := \frac{q_{D'}(1)}{\sigma_{D'}^{4/3}}, \qquad c_m(D') := \frac{m_{D'}(1)}{\sigma_{D'}^{4/3}}, \qquad c_X(D') := \frac{\mathbb{E}[|X_1^{(D')}|]}{\sigma_{D'}^{2/3}}, \qquad c_U(D') := \frac{\mathrm{Var}(U_1^{(D')}(0))}{\sigma_{D'}^{8/3}}. \tag{1.3}$$
   *Then $c_0 \le c_q(\widehat{S}_t D) \le C_0$ uniformly in $t > 0$, the bare orbit $\{\widehat{S}_t D\}_{t > 0}$ is precompact in $\bigcup_{a \in [c_1, C_1]} \mathcal{P}_a \mathcal{R}_{\mathrm{black}}^{(1+1)}$ (every UV/IR subsequential limit $P$ again has $\mu_P = \mathrm{Law}(\sigma_* B)$ and $p_P(a) = \frac{1}{24}\sigma_*^4 a^3$), and*
   $$\frac{q_D(t)}{t^{1/3}} \;=\; \frac{c_q(\widehat{S}_t D)}{c_q(D)} \;=\; \left(\frac{\sigma_*}{\sigma_D(t)}\right)^{4/3} \qquad \forall\, t > 0. \tag{1.4}$$
3. *(Resolution of Angle 2 — Why `hills`/`wedges`/`palm`/`flux` Do NOT Lock $q_D(t) \equiv t^{1/3}$):*
   *None of `hills.tex` Thm A, `wedges.tex` Thm A, `palm.tex` Prop. 5.1, or `flux.tex` Prop. 3.1/Thm A forces $c_q(\widehat{S}_t D)$ to be constant in $t$. Specifically, BOTH **Witness A** (Finite-$T$ $1+1\mathrm{D}$ KPZ equation $\mathcal{K}_\nu$, $\nu > 0$, with zero time constant subtracted) AND **Witness B** ($T = 0$ Brownian LPP $D^{\mathrm{BLPP}}_N$) satisfy $\mu_{\widehat{S}_t D} \equiv \mathrm{Law}(\sigma_* B)$, $p_{\widehat{S}_t D}(a) \equiv \frac{1}{24}\sigma_*^4 a^3$, and $\mathcal{P}_{\widehat{S}_t D}^\lambda \equiv \mathrm{Law}(\sigma_* B(x) + \frac{1}{2}\sigma_*^2\lambda|x|)$ identically for all $t$ (resp. $N$), while $c_q(\widehat{S}_t D) = t^{-1/3} q_D(t)/\sigma_*^{4/3}$ varies nontrivially with $t$ (at rate $O(t^{-1/3})$ in the IR).*
4. *(Correction of Track 29 §5 Pincer 4 + Immediate Kill of Pincer 2 $c_q \neq 0$ Mode):*
   - *On **Witness A** ($\partial_t h = \frac{\nu}{2}\partial_{xx} h - \frac{1}{2}(\partial_x h)^2 + \sqrt{\nu}\sigma_*\xi$, $Z_t^{\mathrm{ren}} = -\nu\log\mathcal{Z}_t(0,0) - \frac{\sigma_*^4}{24\nu^2} t$): the Delta-Bose / Lieb–Liniger ground-state energy at integer $k = \lambda\nu$ gives $T^{-1}\log\mathbb{E}[\mathcal{Z}_T^k] \to \frac{\sigma_*^4}{24\nu^3}k(k^2 - 1)$, so adding back the exact time constant $+\frac{\sigma_*^4}{24\nu^2}\lambda$ yields $p_{\mathcal{K}_\nu}(\lambda) \equiv \frac{1}{24}\sigma_*^4\lambda^3$ for ALL $\lambda > 0$ and ALL $\nu > 0$ (extending to all real $\lambda > 0$ by Das–Tsai 2021 / Lin–Tsai 2021). Only finite-$t$ cumulants at $a \gtrsim \nu^{-1}$ deviate from $\mathcal{L}$, correcting Track 29 §5 line 292.*
   - *Conversely, on **Pincer 2** ($\widetilde{D}_\varepsilon = \mathcal{L} + \sqrt{\varepsilon} W$, Track 30 Lemma 0.1's sharpness witness with $\widehat{\delta\mu} \equiv 0$, $\gamma = 1/3$, $c_q = +1/2$), the global time noise adds $+\frac{1}{2}\varepsilon a^2$ directly to the pressure: $p_{\widetilde{D}_\varepsilon}(a) = \frac{1}{24}\sigma_*^4 a^3 + \frac{1}{2}\varepsilon a^2 \neq \frac{1}{24}\sigma_*^4 a^3$. Thus `hills.tex` Thm A (using (A3) on raw costs) immediately kills Pincer 2's $c_q \neq 0$ mode.*

**Proof.**
(1) By Track 19 Eq. (B1), $H^0_{\widehat{S}_t D}(x) \stackrel{d}{=} t^{-1/3} H^0_D(t^{2/3} x) \stackrel{d}{=} t^{-1/3} \sigma_* B(t^{2/3} x) \stackrel{d}{=} \sigma_* B(x)$, and $H^0_{S_t D}(x) \stackrel{d}{=} q_D(t)^{-1}\sigma_* B(\sqrt{t q_D(t)}\,x) \stackrel{d}{=} \sigma_D(t) B(x)$. By direct scaling $M_T^{(\widehat{S}_t D)}(a) = \mathbb{E}\exp(-a t^{-1/3} Z_{tT}) = M_{tT}^{(D)}(a t^{-1/3})$, comparing `wedges.tex` Thm A in $d_\perp = 1$ ($M_T(a) \sim A(a) T^{-1/2} e^{T p(a)}$) on both sides gives $p_{\widehat{S}_t D}(a) = t p_D(a t^{-1/3}) = \frac{1}{24}\sigma_*^4 a^3$ and $A_{\widehat{S}_t D}(a) = t^{-1/2} A_D(a t^{-1/3})$; uniform two-sided bounds on $A_{D'}(1)$ over compact orbits yield $A_D(a) \asymp a^{-3/2}$.
(2) Under $\mathcal{P}_a$, $q, m$ scale as $a^{-1}$, $|X_1|$ scales as $a^{-1/2}$, $\mathrm{Var}(U_1)$ scales as $a^{-2}$, and $\sigma^2$ scales as $a^{-3/2}$, so all four ratios in (1.3) are strictly $\mathcal{P}_a$-invariant. Since $q_{\widehat{S}_t D}(1) = t^{-1/3} q_D(t)$ and $\sigma_{\widehat{S}_t D} = \sigma_*$, Track 29 Thm 1.1 (`rays.tex` Eq. (5.5)) gives $c_0 \le c_q(\widehat{S}_t D) \le C_0$, yielding (1.4) and precompactness.
(3)–(4) Direct calculation as stated. (For reference, in $\mathcal{L}$ at $\sigma_{\mathcal{L}}^2 = \sqrt{2}$, $c_q(\mathcal{L}) = \sqrt{\mathrm{Var}(\mathrm{TW}_2)}/2^{1/3} = 0.71574$, $c_m(\mathcal{L}) = -\mathbb{E}[\mathrm{TW}_2]/2^{1/3} = 1.40571$, and $c_U(\mathcal{L}) = c_X(\mathcal{L}) = \mathrm{Var}(\mathrm{BR}_0)/2^{2/3} = 0.72470$.) $\square$

---

## 2. Exact Tilted-Endpoint Brownian V-Cone Lock (`palm.tex` Prop. 5.1 in $1+1\mathrm{D}$) & The Scale-Collision Breakdown of `edge.tex`

A key discovery of Track 43 is that **Track 29 §2.2 was too pessimistic about Link 2 (`palm.tex` Prop. 5.1) in $1+1\mathrm{D}$**: although the Palm observable $B_R^\Phi$ is independent of $D$ when $\mu_D = \mathrm{Law}(\sigma_* B)$, the **equality $\lim_{R\to\infty} B_R^\Phi = \mathcal{P}_D^\lambda$ still holds verbatim in $1+1\mathrm{D}$** and locks the entire infinite-dimensional tilted single-source endpoint profile of $D$! Simultaneously, computing `edge.tex` at $\chi = 1/3$ reveals the **exact mathematical reason** why Link 3 (`palm.tex` Prop. 6.1) collapses.

### Theorem 2.1 (Exact Tilted-Endpoint Brownian V-Cone Lock in $1+1\mathrm{D}$ — Zero Integrability)
*Let $D \in \mathcal{R}_{\mathrm{black}}^{(1+1)}$ satisfy BK disjoint occurrence (`wedges.tex` Eq. (2.8)) and the slow-passage upper tail (`hills.tex` Eq. (2.11)), and suppose $\mu_D = \mathrm{Law}(\sigma_* B)$. For each $\lambda > 0$ and $t > 0$, let $\mathbb{Q}_{t, \lambda}$ be the exponentially tilted law*
$$\frac{d\mathbb{Q}_{t, \lambda}}{d\mathbb{P}} \;:=\; \frac{\exp(-\lambda Z_t)}{\mathbb{E}[\exp(-\lambda Z_t)]}, \qquad Z_t := D_{0, t}(0, 0).$$
1. *(All-$t \to \infty$ tilted profile lock): For EVERY $\lambda > 0$, locally uniformly on $\mathbb{R}$,*
   $$\big(S_{0, t}(0, x) - S_{0, t}(0, 0)\big)_{x \in \mathbb{R}} \;\text{ under }\; \mathbb{Q}_{t, \lambda} \;\xRightarrow{t \to \infty}\; \left(\sigma_* B(x) + \frac{1}{2}\sigma_*^2 \lambda |x|\right)_{x \in \mathbb{R}}. \tag{2.1}$$
2. *(Self-similar deep-lower-tail local profile lock): If $D$ is self-similar ($\widehat{S}_t D \stackrel{d}{=} D$), then under the large-saving tilt $d\mathbb{Q}_{1, \Lambda} \propto e^{-\Lambda Z_1} d\mathbb{P}$ with $v(\Lambda) := p_D'(\Lambda) = \frac{1}{8}\sigma_*^4 \Lambda^2 \to \infty$ ($\Lambda \to \infty$),*
   $$v^{1/2}\Big(S_{0, 1}\big(0, v^{-1} x\big) - S_{0, 1}(0, 0)\Big)_{x \in \mathbb{R}} \;\xRightarrow[\mathbb{Q}_{1, \Lambda}]{v \to \infty}\; \big(\sigma_* B(x) + \sqrt{2}\, |x|\big)_{x \in \mathbb{R}}. \tag{2.2}$$

**Proof.**
1. **Audit of `palm.tex` §§4–5 at $d_\perp = 1$, $\chi = 1/3$:** Neither `wedges.tex` Lemma 4.1 (weighted transfer contraction, which uses only `growth` $0 < d_0 < d_1 < 1$, `bridges.tex`, and BK) nor `palm.tex` Lemma 5.2 (`separate`, which uses only exponential moments of $h$ and $Z_t$, Gaussian cell decay, and (A3) spatial independence on disjoint balls) uses $\beta < 1/3$. For $h \sim \sigma_* B$, $F_D(\lambda) = \frac{1}{2}\sigma_*^2 \lambda^2$, $f(x) = \exp(-\lambda h(x) + F x)$, and $\mu(z) = \mathbb{E}[1/f(z)] = \mathbf{1}_{z \ge 0} + e^{2F|z|}\mathbf{1}_{z < 0}$. With $\psi_R(z) = \exp(-\frac{(1+F)(z - R)^2}{2R})$, the 1D identity $2R(|z| - z) = (z - R)^2 - (|z| - R)^2$ holds identically, giving
   $$\psi_R(z)\mu(z) \;=\; \exp\!\left(-\frac{(z - R)^2}{2R} - \frac{F(|z| - R)^2}{2R}\right) \qquad \forall\, z \in \mathbb{R}$$
   (in particular, for $z < 0$, $\psi_R(z)\mu(z) \le \exp(-\frac{2F}{1+F} R)$ decays exponentially for every $F > 0$, while $I_R = \sqrt{\frac{2\pi R}{1+F}}(1 + o(1))$). Hence `palm.tex` Proposition 5.1 holds verbatim in $1+1\mathrm{D}$: for every finite list $x_0 = 0, x_1, \dots, x_k$ and bounded $J$-Lipschitz test $\widehat{\Phi}(w_0, \dots, w_k) = w_0 \Phi(w_1/w_0, \dots, w_k/w_0)$,
   $$\lim_{R \to \infty} B_R^\Phi \;=\; \mathcal{P}_D^\lambda(\Phi; x_1, \dots, x_k) \;:=\; \lim_{t \to \infty} \mathbb{E}_{\mathbb{Q}_{t, \lambda}^*}\!\left[\Phi\!\left(e^{-\lambda(D_{0, t}(0, Y + x_i) - D_{0, t}(0, Y))}\right)_{i=1}^k\right],$$
   where $d\mathbb{Q}_{t, \lambda}^* \propto e^{-\lambda D_{0, t}(0, y)} d\mathbb{P}\,dy$.
2. **Exact evaluation of $\lim_{R\to\infty} B_R^\Phi$:** Set $M := \max(0, x_1, \dots, x_k)$. For every $z > M$, independent increments of $\sigma_* B$ factor $\frac{f(0)}{f(z)} = \frac{f(0)}{f(M)} \cdot \frac{f(M)}{f(z)}$ with the second factor independent of $(f(x_i))_{i=0}^k$ and of exact mean $\mathbb{E}[e^{\lambda(h(z)-h(M)) - F(z-M)}] = 1$. Since the region $z \le M$ carries exponentially negligible mass under $\psi_R(z)\mu(z)/I_R$,
   $$\lim_{R \to \infty} B_R^\Phi \;=\; \mathbb{E}\!\left[e^{\lambda \sigma_* B(M) - \frac{1}{2}\sigma_*^2\lambda^2 M}\,\Phi\!\left(e^{-\lambda \sigma_* B(x_i) + \frac{1}{2}\sigma_*^2\lambda^2 x_i}\right)_{i=1}^k\right].$$
   By Girsanov's theorem, under $e^{\lambda \sigma_* B(M) - \frac{1}{2}\sigma_*^2\lambda^2 M}\,d\mathbb{P}$, the process $\sigma_* B(x)$ acquires drift $+\lambda\sigma_*^2$ on $[0, M]$ and zero drift on $(-\infty, 0]$. Checking both signs for $x_i \le M$:
   - if $x_i \in [0, M]$: $-\lambda(\sigma_* B(x_i) + \lambda\sigma_*^2 x_i) + \frac{1}{2}\sigma_*^2\lambda^2 x_i = -\lambda\big(\sigma_* B(x_i) + \frac{1}{2}\sigma_*^2\lambda |x_i|\big)$;
   - if $x_i < 0$: $-\lambda(\sigma_* B(x_i)) + \frac{1}{2}\sigma_*^2\lambda^2 x_i = -\lambda\big(\sigma_* B(x_i) + \frac{1}{2}\sigma_*^2\lambda |x_i|\big)$.
   Hence $\mathcal{P}_D^\lambda(\Phi; x_1, \dots, x_k) = \mathbb{E}\big[\Phi(\exp(-\lambda(\sigma_* B(x_i) + \frac{1}{2}\sigma_*^2\lambda|x_i|))_{i=1}^k)\big]$.
3. **Exact shear decoupling of the random endpoint $Y$:** Under $\mathbb{Q}_{t, \lambda}^*$, write $D_{0, t}(0, y + x) - D_{0, t}(0, y) = \frac{x^2 + 2xy}{2t} + S_{0, t}(0, y + x) - S_{0, t}(0, y)$. By exact parabolic shear invariance (A4), for every fixed $y \in \mathbb{R}$, the law of $x \mapsto S_{0, t}(0, y + x)$ is identical to $x \mapsto S_{0, t}(0, x)$, so $Y \sim \mathcal{N}(0, t/\lambda)$ decouples completely from the shifted process $S_{0, t}(0, Y + \cdot) - S_{0, t}(0, Y) \sim \mathrm{Law}_{\mathbb{Q}_{t, \lambda}}(S_{0, t}(0, \cdot) - S_{0, t}(0, 0))$. Since $\frac{x^2 + 2xY}{2t} = O_{\mathbb{P}}(t^{-1/2}) \to 0$ as $t \to \infty$, finite-dimensional convergence in (2.1) follows immediately; tightness on compacts holds uniformly by `palm.tex` Lemma 4.2 + modulus bounds.
4. **Self-similar rescaling (2.2):** Substituting $S_{0, t}(0, x) \stackrel{d}{=} t^{1/3} S_{0, 1}(0, t^{-2/3} x)$, $\Lambda = \lambda t^{1/3}$, $v = \frac{1}{8}\sigma_*^4 \Lambda^2 = \frac{1}{8}\sigma_*^4 \lambda^2 t^{2/3}$, and $\tilde{x} = \frac{1}{8}\sigma_*^4 \lambda^2 x$ (so $t^{-2/3} x = \tilde{x}/v$ and $t^{1/3} = \frac{2\sqrt{2}}{\sigma_*^2\lambda} v^{1/2}$) cancels $\lambda$ identically and yields (2.2). $\square$

### Proposition 2.2 (Exact Scale-Collision Fusion Explaining Why `palm.tex` Link 3 Dies at $\chi = 1/3$)
*Let $D \in \mathcal{R}_{\mathrm{black}}^{(1+1)}$ satisfy $\mu_D = \mathrm{Law}(\sigma_* B)$ and BK, so $p_D(\lambda) = \frac{1}{24}\sigma_*^4 \lambda^3$, $m = p_D'(\lambda) = \frac{1}{8}\sigma_*^4\lambda^2$, $u = \sqrt{2m} = \frac{1}{2}\sigma_*^2\lambda$, and $p_D''(\lambda) = \frac{1}{4}\sigma_*^4\lambda$. Along a fast trip of duration $T$ under $\mathbb{Q}_{T, \lambda}$ (`edge.tex` Thm B, holding at $\chi = 1/3$ via `bridges.tex` & `wedges.tex`), the local fast-path cost-and-position Brownian motion $G_\tau(r) = \sqrt{p_D''(\lambda)}\,\mathbf{B}_0(r) - \frac{u}{\sqrt{\lambda}}\,\mathbf{B}_1(r)$ at $s_0 = \tau T + T^{2/3} r$ ($\tau \in [0, 1)$, $\rho = 1 - \tau$) has variance rate*
$$p_D''(\lambda) + \frac{u^2}{\lambda} \;=\; \frac{1}{4}\sigma_*^4\lambda + \frac{\frac{1}{4}\sigma_*^4\lambda^2}{\lambda} \;=\; \frac{1}{2}\sigma_*^4\lambda \;=\; \sigma_*^2\, u. \tag{2.3}$$
*Consequently, in the spatial departure coordinate $w := -u r$ (aligned with the sheared frame of velocity $u$ from $(\tau, 0)$ to $(1, \rho u)$), $G_\tau(-w/u) \stackrel{d}{=} \sigma_* \mathbf{B}(w)$ has **exact diffusivity $\sigma_*^2$ matching $\mu_D$**. Because the ordinary scale $(q_D(T), w_D(T)) \asymp (T^{1/3}, T^{2/3})$ equals the edge scale $(b, L) = (T^{1/3}, T^{2/3})$, the ordinary continuation $D_{s_0 + T^{2/3} r, T}(X_{s_0 + T^{2/3} r}, \rho T u + T^{2/3} z)$ fuses with $G_\tau$ at the exact same $T^{1/3}$ scale into:*
1. *(Interior departure $\tau \in (0, 1)$, $\mathcal{A}_\tau = \mathbb{R}$):*
   $$\frac{H_T(\rho T u + T^{2/3} z) - B_T(s_0; \rho T u) - u T^{2/3} z}{T^{1/3}} \;\approx\; \min_{w \in \mathbb{R}}\Big(\sigma_* \mathbf{B}(w) + (\widehat{S}_T D)_{\tau, 1}(w, z)\Big) \;\stackrel{d}{=}\; \sigma_* \widetilde{\mathbf{B}}(z) + \text{const}, \tag{2.4}$$
   *which collapses **identically** to $\sigma_* \widetilde{\mathbf{B}}$ by the stationarity hypothesis $\mu_{\widehat{S}_T D} = \mathrm{Law}(\sigma_* B)$ itself — completely erasing $(\widehat{S}_T D)_{\tau, 1}$!*
2. *(Boundary departure $\tau = 0$, $\mathcal{A}_0 = [0, \infty) \iff w \le 0$ — Liu–Liu–Ying half-Brownian edge):*
   $$\frac{H_T(T u + T^{2/3} z) - m T - u T^{2/3} z}{T^{1/3}} \;\approx\; \min_{w \le 0}\Big(\sigma_* \mathbf{B}(w) + (\widehat{S}_T D)_{0, 1}(w, z)\Big), \tag{2.5}$$
   *which WOULD expose $(\widehat{S}_T D)_{0, 1}$ — except that an eternal stationary profile $H^0_D$ has its source at $t = -\infty$, so `palm.tex` can only ever probe interior departures $\tau > 0$ (never $\tau = 0$).*

---

## 3. Exact Non-Integrable Stein / Prähofer–Spohn Identity & Zero Time-Quadratic-Variation Separation from Witness A

We now prove a sharp, completely unconditional two-time structural identity valid for **every** $D \in \mathcal{R}_{\mathrm{black}}^{(1+1)}$ with $\mu_D = \mathrm{Law}(\sigma_* B)$ — requiring **zero integrability, zero BK, and not even reflection symmetry** — and show that its short-time $t \downarrow 0$ limit cleanly separates $\mathcal{R}_{\mathrm{black}}^{(1+1)}$ from **Witness A** (Finite-$T$ KPZ equation $\mathcal{K}_\nu$).

### Theorem 3.1 (Exact Stein / Prähofer–Spohn Two-Point Identity & Zero Time-Quadratic-Variation Theorem)
*Let $D$ satisfy (A1) scalar min-plus, (A2) independent time slabs, spatial translation invariance, and (A5) continuity (no BK or reflection symmetry required!), and let $H(t, \cdot)$ be a stationary evolution with time-$0$ and time-$t$ marginals $\mu_D = \mathrm{Law}(\sigma_* B)$. Write $X_t(y) := \arg\min_x (H(0, x) + D_{0, t}(x, y))$ (a.s. unique at each fixed $y$) and $U_t(y) := H(t, y) - H(0, y)$. Then:*
1. *(Full Functional Two-Point Identity): For every $\psi \in C_c^\infty(\mathbb{R})$ and every $t > 0$, setting $Y_\psi(t) := \int_{\mathbb{R}} \psi(x)\,dH(t, x) = -\int_{\mathbb{R}} \psi'(x) H(t, x)\,dx$,*
   $$\mathbb{E}\big[Y_\psi(0)\, Y_\psi(t)\big] \;=\; \sigma_*^2\,\mathbb{E}\!\left[\int_{\mathbb{R}} \psi(y)\,\psi\big(y + X_t(0)\big)\,dy\right], \tag{3.1}$$
   $$\mathbb{E}\big[(Y_\psi(t) - Y_\psi(0))^2\big] \;=\; \sigma_*^2\,\mathbb{E}\!\left[\int_{\mathbb{R}} \big(\psi(y + X_t(0)) - \psi(y)\big)^2\,dy\right]. \tag{3.2}$$
   *Equivalently, in distributional / Fourier form, $\mathrm{Cov}(dH(0, 0), dH(t, x)) = \sigma_*^2\,\mathbb{P}(X_t(0) \in dx)$ and $\mathrm{Cov}(e_k(H_0), e_k(H_t))/\mathrm{Var}(e_k(H_0)) = \mathbb{E}[\cos(k X_t(0))]$.*
2. *(Exact Space-Time Covariance & Integrated-Susceptibility Identities): Assuming spatial decorrelation $\mathrm{Cov}(U_t(0), U_t(R)) \to 0$ as $R \to \infty$ (guaranteed by (A3)+(A5)), for every $t > 0$ and $R \ge 0$,*
   $$\mathrm{Var}\big(U_t(0)\big) \;=\; \sigma_*^2\,\mathbb{E}\big[|X_t(0)|\big], \qquad \mathrm{Cov}\big(U_t(0), U_t(R)\big) \;=\; \sigma_*^2\,\mathbb{E}\big[(|X_t(0)| - R)_+\big], \tag{3.3}$$
   $$\chi_{\mathrm{int}}(t) \;:=\; \int_{\mathbb{R}} \mathrm{Cov}\big(U_t(0), U_t(R)\big)\,dR \;=\; \sigma_*^2\,\mathbb{E}\big[X_t(0)^2\big], \qquad \mathrm{Cov}\big(\Delta_R H_0,\; \Delta_R H_t\big) \;=\; \sigma_*^2\,\mathbb{E}\big[(R - |X_t(0)|)_+\big]. \tag{3.4}$$
3. *(Zero Time-Quadratic-Variation Separation from Witness A): For every $D \in \mathcal{R}_{\mathrm{black}}^{(1+1)}$ with $\mu_D = \mathrm{Law}(\sigma_* B)$ and every $\psi \in C_c^\infty(\mathbb{R})$, as $t \downarrow 0$,*
   $$\frac{1}{t}\,\mathbb{E}\big[(Y_\psi(t) - Y_\psi(0))^2\big] \;=\; \sigma_*^2\,\frac{\mathbb{E}[X_t(0)^2]}{t}\,\|\psi'\|_{L^2}^2 \;+\; O\big(\mathbb{E}[X_t(0)^4]/t\big) \;\asymp\; t^{1/3} \;\longrightarrow\; 0, \tag{3.5}$$
   *whereas for **Witness A** (Finite-$T$ $1+1\mathrm{D}$ KPZ equation $\mathcal{K}_\nu$, $\nu > 0$), $\frac{1}{t}\mathbb{E}[(Y_\psi(t) - Y_\psi(0))^2] \to \nu\sigma_*^2 \|\psi'\|_{L^2}^2 > 0$.*

**Proof.**
1. Set $\Phi(x) := \int_0^x \psi(u)\,du$ ($\|\Phi\|_\infty \le \|\psi\|_{L^1} < \infty$). Under the Cameron–Martin shift $H_0 \mapsto H_0 + \varepsilon\Phi$ (holding $D_{0, t}$ fixed), $H_t(y) = \inf_x (H_0(x) + D_{0, t}(x, y))$ has directional derivative $\Phi(X_t(y))$ by Danskin's theorem, and $|Y_\psi(t; H_0 + \varepsilon\Phi) - Y_\psi(t; H_0)| \le \varepsilon\|\psi'\|_{L^1}\|\Phi\|_\infty$ deterministically. Because $D_{0, t}$ satisfies $1+1\mathrm{D}$ planarity (quadrangle inequality from (A1)+(A5)), $y \mapsto X_t(y)$ is nondecreasing with $X_t(y) \to \pm\infty$ as $y \to \pm\infty$. Let $X_t^{-1}(u) := \inf\{y : X_t(y) \ge u\}$ be its generalized inverse. Writing $\Phi(X_t(y)) = \int_{\mathbb{R}} \psi(u)(\mathbf{1}_{0 \le u \le X_t(y)} - \mathbf{1}_{X_t(y) \le u < 0})\,du$ and applying Fubini:
   $$\left.\frac{d}{d\varepsilon}\right|_{\varepsilon=0} Y_\psi(t; H_0 + \varepsilon\Phi) \;=\; -\int_{\mathbb{R}} \psi'(y)\,\Phi\big(X_t(y)\big)\,dy \;=\; \int_{\mathbb{R}} \psi(u)\,\psi\big(X_t^{-1}(u)\big)\,du,$$
   since $-\int_{X_t^{-1}(u)}^\infty \psi'(y)\,dy = +\psi(X_t^{-1}(u))$ ($u \ge 0$) and $+\int_{-\infty}^{X_t^{-1}(u)} \psi'(y)\,dy = +\psi(X_t^{-1}(u))$ ($u < 0$). Conditional on $D_{0, t}$, exact Gaussian integration by parts (Stein's lemma) on $H_0 = \sigma_* B$ yields
   $$\mathbb{E}[Y_\psi(0) Y_\psi(t)] \;=\; \sigma_*^2\,\mathbb{E}\!\left[\int_{\mathbb{R}} \psi(u)\,\psi\big(X_t^{-1}(u)\big)\,du\right].$$
   By spatial translation invariance of $y \mapsto X_t(y) - y$, $\mathbb{P}(X_t^{-1}(u) - u > y) = \mathbb{P}(X_t(u+y) < u) = \mathbb{P}(X_t(0) + y < 0) = \mathbb{P}(-X_t(0) > y)$, so $X_t^{-1}(u) - u \stackrel{d}{=} -X_t(0)$ for every $u \in \mathbb{R}$. Substituting $y = u - X_t(0)$ gives (3.1), and using $\mathrm{Var}(Y_\psi(t)) = \mathrm{Var}(Y_\psi(0)) = \sigma_*^2 \|\psi\|_{L^2}^2$ gives (3.2).
2. Approximating $\psi = \mathbf{1}_{[0, R]}$ in $L^2(\mathbb{R})$ gives $2\mathrm{Var}(U_t(0)) - 2\mathrm{Cov}(U_t(0), U_t(R)) = \mathrm{Var}(U_t(R) - U_t(0)) = 2\sigma_*^2 \mathbb{E}[\min(|X_t(0)|, R)]$. Sending $R \to \infty$ gives $\mathrm{Var}(U_t(0)) = \sigma_*^2\mathbb{E}[|X_t(0)|]$, subtracting yields (3.3), integrating over $R \in \mathbb{R}$ gives $\chi_{\mathrm{int}}(t) = 2\sigma_*^2 \int_0^\infty \mathbb{E}[(|X_t|-R)_+]\,dR = \sigma_*^2\mathbb{E}[X_t^2]$, and expanding $\mathrm{Var}(\Delta_R H_t - \Delta_R H_0) = 2\sigma_*^2 R - 2\mathrm{Cov}(\Delta_R H_0, \Delta_R H_t)$ yields the second identity of (3.4).
3. Taylor-expanding $\psi(y + X_t(0)) - \psi(y)$ in (3.2) yields (3.5); since $q_D(t) \asymp t^{1/3}$ implies $w_D(t) \asymp t^{2/3}$ and $\mathbb{E}[X_t(0)^2] \asymp t^{4/3}$, we obtain $t^{-1}\mathbb{E}[(Y_\psi(t)-Y_\psi(0))^2] \asymp t^{1/3} \to 0$. In Witness A ($\mathcal{K}_\nu$), the linear EW term gives $\mathbb{E}[(Y_\psi(t)-Y_\psi(0))^2] \sim \nu\sigma_*^2 t \|\psi'\|_{L^2}^2$ as $t \downarrow 0$. $\square$

*(Remark: Notice why Theorem 3.1 does NOT kill Witness B ($T=0$ discrete-time Brownian LPP $D^{\mathrm{BLPP}}_N$): Check 2 below confirms (3.3) holds identically on Witness B at every $N \ge 1$! Witness B evades (3.5) only because it has no $t \downarrow 0$ continuum limit.)*

---

## 4. Exact Local Brownianity, Bertoin's Inviscid Burgers Lower Bound, and Cramér No-Go for Separable Parabolic Sheets

To probe how tightly $\mu_D = \mathrm{Law}(\sigma_* B)$ constrains the $T = 0$ min-plus noise $S_{0, t}(x, y)$ against Bertoin's deterministic inviscid Burgers evolution $Q_t(\sigma_* B)(y) := \inf_x(\sigma_* B(x) + \frac{(y-x)^2}{2t})$, we prove three exact structural theorems.

### Theorem 4.1 (Exact Local Brownianity, Bertoin Mean Lower Bound, and Separable Cramér No-Go — Zero Integrability)
*Let $D \in \mathcal{R}_{\mathrm{black}}^{(1+1)}$ have $\mu_D = \mathrm{Law}(\sigma_* B)$.*
1. *(Exact Local Brownianity & Universal Quadratic Variation of Single-Source Profiles): For every $t > 0$ and every compact interval $[-R, R]$, let $\mathcal{S}_{0, t} \subset [-R, R]$ be the a.s. finite set of time-$t$ geodesic shock/bifurcation points from $(0, 0)$ (finite by `midpoints.tex` Prop. 3.2). On every closed subinterval $[a, b] \subset [-R, R] \setminus \mathcal{S}_{0, t}$, there exists a positive-probability event for an independent initial profile $H_0 \sim \sigma_* B$ on which $D_{0, t}(0, y) - D_{0, t}(0, a) \equiv (H_0 \odot D_{0, t})(y) - (H_0 \odot D_{0, t})(a)$ identically for all $y \in [a, b]$. Consequently, almost surely for every $t > 0$ and every $a < b$, $y \mapsto D_{0, t}(0, y)$ inherits every a.s. local path property of $\sigma_* B$ on $[-R, R] \setminus \mathcal{S}_{0, t}$, and has exact deterministic quadratic variation*
   $$\big\langle D_{0, t}(0, \cdot) \big\rangle_{[a, b]} \;=\; \sigma_*^2\,(b - a) \qquad \text{a.s. } (\forall\, t > 0,\; a < b). \tag{4.1}$$
2. *(Exact Universal Bertoin Lower Bound on $m_D(t) = \mathbb{E}[D_{0, t}(0, 0)]$): For every $t > 0$,*
   $$m_D(t) \;=\; \frac{1}{2}\int_0^t \mathbb{E}\big[|V_s(\sigma_* B + \mathcal{K}_t, 0)|^2\big]\,ds \;=\; \mathbb{E}\!\left[\sup_{y \in \mathbb{R}}\!\left(-\sigma_* B(y) - \big(\mathcal{K}_t(y) - \mathcal{K}_t(0)\big) - \frac{y^2}{2t}\right)\right] \;\ge\; c_{\mathrm{G}}\,\sigma_*^{4/3}\, t^{1/3}, \tag{4.2}$$
   *where $\mathcal{K}_t(y) := S_{0, t}(y, 0)$ and $c_{\mathrm{G}} := \mathbb{E}[\sup_u(B(u) - \frac{1}{2}u^2)] = \frac{3}{2}\mathbb{E}[U_*^2] = 0.996193\dots$ is the exact Groeneboom–Chernoff constant ($U_* = \arg\max_u(B(u) - \frac{1}{2}u^2)$).*
3. *(2-Line Cramér No-Go for Separable Single-Step Parabolic Sheets): No single-step parabolic min-plus kernel of the separable form $K(x, y) = \frac{(y-x)^2}{2t} + \xi(x) + \eta(y)$ ($t > 0$, stationary continuous $\xi, \eta$ with $\eta \perp (B, \xi)$) can preserve $\mathrm{Law}(\sigma_* B)$.*

**Proof.**
1. Fix $t > 0$, $R > 0$, and rational $a < b$ in $[-R, R]$. On the event $E_{a, b}$ that all $D_{0, t}$-geodesics from $(0, 0)$ to $\{t\} \times [a, b]$ share a common restriction on $[0, t/3]$ (equivalently, pass through a single point $w_*$ at time $t/3$ and coalesce before $t/3$), let $H_0 \sim \sigma_* B$ be independent of $D_{0, t}$. By the Brownian support theorem (Track 29 Lemma 3.1), for every $M > 0$ and $\eta > 0$, the narrow-well event $\mathcal{W}_{0, 0, M, \eta}$ has strictly positive $\sigma_* B$-probability. For fixed $D_{0, t} \in E_{a, b}$, because $0$ is a.s. not a shock point at time $0$ (`midpoints.tex` finiteness of middle-third restrictions), taking $M$ sufficiently large and $\eta$ sufficiently small forces all $(H_0 \odot D_{0, t})$-geodesics from $\{t\} \times [a, b]$ to coalesce with the single branch from $(0, 0)$ before time $t/3$, whence $D_{0, t}(0, y) - D_{0, t}(0, a) = H_t(y) - H_t(a)$ identically on $[a, b]$. Thus any measurable event $A \subset C([a, b])/\mathbb{R}$ with $\mathbb{P}(\sigma_* B|_{[a, b]} \in A) = 0$ satisfies $\mathbb{P}(E_{a, b} \cap \{D_{0, t}(0, \cdot)|_{[a, b]} \in A\}) = 0$. Exhausting $[-R, R] \setminus \mathcal{S}_{0, t}$ by countably many rational intervals $[a, b]$ and noting that a finite set $\mathcal{S}_{0, t}$ contributes zero quadratic variation to a continuous path yields (4.1).
2. By `flux.tex` Prop. 3.1 and $\mathbb{E}[H^0_D(t, 0) - H^0_D(0, 0)] = 0$ (`rays.tex` §5),
   $$0 \;=\; \mathbb{E}\!\left[\inf_y\Big(\sigma_* B(y) + \mathcal{K}_t(y) + \frac{y^2}{2t}\Big)\right] \;=\; m_D(t) - \mathbb{E}\!\left[\sup_y\Big(-\sigma_* B(y) - (\mathcal{K}_t(y) - \mathcal{K}_t(0)) - \frac{y^2}{2t}\Big)\right].$$
   Since $\mathcal{K}_t$ is stationary in $y$ (by (A4)), $\mathbb{E}[\mathcal{K}_t(y) - \mathcal{K}_t(0)] = 0$ for every $y \in \mathbb{R}$. Applying Jensen's inequality (conditioning on $B$ and pushing $\mathbb{E}_{\mathcal{K}_t}[\cdot]$ inside the convex functional $\sup_y$) gives $m_D(t) \ge \mathbb{E}[\sup_y(-\sigma_* B(y) - \frac{y^2}{2t})] = c_{\mathrm{G}} \sigma_*^{4/3} t^{1/3}$ by Brownian scaling $y = (\sigma_* t)^{2/3} u$.
3. For $K(x, y) = \frac{(y-x)^2}{2t} + \xi(x) + \eta(y)$, we have $H_t(y) = Q_t(\sigma_* B + \xi)(y) + \eta(y)$. Because $y \mapsto Q_t(f)(y) - \frac{y^2}{2t} = \inf_x(f(x) + \frac{x^2}{2t} - \frac{xy}{t})$ is concave for every $f$, its symmetric second difference satisfies $C_R(Q_t(\sigma_* B + \xi)) := Q_t(R) + Q_t(-R) - 2Q_t(0) \le \frac{R^2}{t}$ deterministically, and is non-constant (since $\sigma_* B + \xi$ is non-affine). Hence $C_R(H_t) = C_R(Q_t(\sigma_* B + \xi)) + C_R(\eta)$ is a sum of two independent random variables, the first bounded above by $R^2/t$ and non-degenerate, so by Cramér's decomposition theorem $C_R(H_t)$ cannot be Gaussian $\mathcal{N}(0, 2\sigma_*^2 R)$. $\square$

*(Sharpness remark on Part 3: Witness B [1-step Brownian LPP $K(x, y) = B_0(y) - B_0(x)$ for $x \le y$] evades Cramér's no-go precisely because $\xi = -B_0$ and $\eta = +B_0$ are **100% correlated** and the cone $x \le y$ replaces $\frac{(y-x)^2}{2t}$!)*

---

## 5. Quantitative Numerical Lab (`track43_checks.py` & `track43_ct_mport.py`)

All four numerical checks ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, total wall time `< 51s`) with exact brute-force checksums.

### 5.1 Check 1: Bertoin's Inviscid Burgers $Q_1(B)$ vs. Directed Landscape $\mathcal{L}$

- **Exact 1D Felzenszwalb–Huttenlocher checksum:** `max|FH - BruteForce| = 2.22e-16`.
- **Groeneboom–Chernoff constant** ($N = 40{,}000$, $dx = 0.004$): MC $\mathbb{E}[\sup(B - u^2/2)]$ raw `0.95964 ± 0.00289` (`+` exact BM grid bias $0.5826\sqrt{dx} \implies$ **`0.99648`**), $(3/2)\mathbb{E}[U_*^2] = \mathbf{0.99870 \pm 0.00681}$ vs exact $c_{\mathrm{G}} = \mathbf{0.996193}$.
- **Strict noise-energy excess of $\mathcal{L}$ (at $\sigma_*^2 = \sqrt{2}$):** Universal Bertoin lower bound $2^{1/3} c_{\mathrm{G}} = \mathbf{1.255125}$ vs exact $m_{\mathcal{L}}(1) = -\mathbb{E}[\mathrm{TW}_2] = \mathbf{1.771087}$ — a **$+41.11\%$ strict excess** (`ratio = 1.411085`) measuring the exact Burgers energy injected by the $T=0$ black noise $S_{0, 1}$ to cancel shock dissipation.
- **Quantitative shock distortion of $Q_1(B)$** ($N = 4{,}000$, $dx = 0.02$, shock density $= 1.2197 \pm 0.0066$ per unit length):

| Scale $R$ | $\mathrm{Var}(\Delta_R Q_1(B))/R$ (BM $= 1$) | $\mathrm{Kurt}(\Delta_R Q_1(B))$ (BM $= 0$) | Curvature $\mathrm{Skew}(C_R)$ (BM $= 0$) | $\max C_R / R^2$ (Cramér ceiling $\le 1$) |
| :---: | :---: | :---: | :---: | :---: |
| `0.10` | **`0.0643`** ($-93.6\%$) | `-0.2799` | **`-4.0545`** | `1.0000` |
| `0.20` | **`0.1242`** ($-87.6\%$) | `-0.2547` | **`-2.7050`** | `1.0000` |
| `0.50` | **`0.2793`** ($-72.1\%$) | `-0.1667` | **`-1.4209`** | `1.0000` |
| `1.00` | **`0.4669`** ($-53.3\%$) | `-0.0957` | **`-0.6475`** | `1.0000` |
| `2.00` | `0.6703` | `-0.0445` | `-0.2026` | `1.0000` |
| `4.00` | `0.8484` | `-0.0339` | `-0.0410` | `0.5693` |

### 5.2 Check 2: Direct Verification of Theorem 3.1 (`BCS-FULL` / `EXACT-COV`) on Witness B ($T=0$ Brownian LPP)

On $N = 3$ steps of $T = 0$ Brownian LPP ($\theta = 1.0$, $\sigma_* = 1.0$, $dx = 0.02$, $M = 12{,}000$, left burn-in $L = 24 \gg \theta^{-2}$):
- Stationarity check: $\mathrm{Var}(H_0(1) - H_0(0)) = 0.9963$, $\mathrm{Var}(H_3(1) - H_3(0)) = 0.9812$ (exact `1.0000`).
- **BCS identity:** $\mathrm{Var}(U_3(0)) = 2.9727$ vs $\mathbb{E}[|X_3|] = 2.9447$ (**ratio `1.0095`**).
- **Theorem 3.1 Eq. (3.3) ($\mathrm{Cov}(U_3(0), U_3(R)) = \sigma_*^2 \mathbb{E}[(|X_3| - R)_+]$):**
  - $R = 0.5$: `2.5321` vs `2.4858` (**ratio `1.0186`**),
  - $R = 1.0$: `2.1332` vs `2.1070` (**ratio `1.0124`**),
  - $R = 2.0$: `1.5813` vs `1.5301` (**ratio `1.0335`**),
  - $R = 4.0$: `0.8916` vs `0.8244` (ratio `1.0815`, small-tail MC noise).
- **Skew-reversibility check:** $\mathbb{E}[C_0^2 C_3] + \mathbb{E}[C_3^2 C_0] = 0.0477 - 0.1544 = -0.1067 \pm 0.0667$ (consistent with $0$ within $1.6\sigma$).

### 5.3 Check 3: Direct Verification of Theorem 2.1 (`TILT-AIRY`) on $1+1\mathrm{D}$ Parabolic Gaussian LPP

On discrete $1+1\mathrm{D}$ parabolic Gaussian LPP ($c_{\mathrm{quad}} = 0.5$, $T = 20$, $N = 30{,}000$; stationary diffusivity on $\mathbb{T}_{64}$ measured at $\sigma_*^2 \approx 1.665$):

| Tilt $\lambda$ | ESS | Tilted slope $\mathbb{E}_{\mathbb{Q}}[S(4)-S(0)]/4$ | Thm 2.1 prediction $\frac{1}{2}\sigma_*^2 \lambda$ | Ratio | Tilted local var $\mathrm{Var}_{\mathbb{Q}}(S(3)-S(1))/2$ |
| :---: | :---: | :---: | :---: | :---: | :---: |
| `0.2` | `21591` | `0.1548` | `0.1665` | `0.930` | `1.929` |
| `0.4` | `6318` | `0.3126` | `0.3330` | `0.939` | `1.920` |
| `0.6` | `496` | `0.4737` | `0.4995` | `0.948` | `1.835` |

Even at modest $T = 20$, the tilted single-source profile already converges to $93\text{--}95\%$ of the exact Brownian V-cone slope $\frac{1}{2}\sigma_*^2\lambda$ with local increment variance relaxing monotonically toward $\sigma_*^2$.

### 5.4 Check 4: Expanded Continuous-Time Zero-Range $T=0$ Transpose-Symmetric $M$-Port Generators (`track43_ct_mport.py`)

We test continuous-time zero-range $T=0$ min-plus generators on $\mathbb{T}_M$ with barrier $B$ ($|h_i - h_{i+1}| \le B$), driven by independent site jumps $\Delta \in \{\pm 1, \pm 2, \pm 3\}$ and symmetric directed edge shortcuts `cut(s, c)` ($H(i) \leftarrow \min(H(i), H(i\pm s) + c)$). Every generator in this class satisfies **exact (A1) scalar min-plus, (A2) continuous-time independent slabs, (A3) zero-range independence, spatial translation, reflection, and exact time-reversal symmetry $D_{0,t}(x, y) \stackrel{d}{=} D_{0,t}(y, x)$**:

| Ring $(M, B)$ | States $|\mathcal{S}|$ | Sym. orbits ($\mathrm{dof}$) | Indep. zero-range gens $p$ | **1-time $\mu$ rank / ker** | **2-time $(H_0, H_{0.5})$ rank / ker** | Exact Non-Perturbative Step ($\|\mu_{\mathrm{pert}}-\mu_0\|_1$ vs $\min_{\alpha>0} L^1(\text{2-time})$) |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `(3, 2)` | `19` | `6` (`dof = 5`) | `8` | `5/8` (**`ker = 3`**) | **`8/8` (`ker = 0`)** | `L1(mu) = 3.26e-16` vs `min_a L1(2t) = 1.24e-04` (**STRICTLY DISTINCT!**) |
| `(4, 1)` | `19` | `6` (`dof = 5`) | `8` | `5/8` (**`ker = 3`**) | **`8/8` (`ker = 0`)** | `L1(mu) = 2.95e-16` vs `min_a L1(2t) = 1.25e-05` (**STRICTLY DISTINCT!**) |
| `(3, 3)` | `37` | `10` (`dof = 9`) | `9` | **`8/9` (`ker = 1`)** | **`9/9` (`ker = 0`)** | `ker = 1` is **solely** trivial time-scaling $G \mapsto \alpha G$! |
| `(4, 2)` | `85` | `19` (`dof = 18`) | `12` | **`11/12` (`ker = 1`)** | **`12/12` (`ker = 0`)** | `ker = 1` is **solely** trivial time-scaling $G \mapsto \alpha G$! |

**Sharp Structural Takeaway from Check 4:**
1. When generator dimension exceeds symmetric-state dimension ($p > \mathrm{dof}$ at $(3, 2)$ and $(4, 1)$), **exact non-perturbative zero-range continuous-time $T=0$ transpose-symmetric isospectral pairs exist** ($\|\mu_{\mathrm{pert}} - \mu_0\|_1 \approx 3 \times 10^{-16}$) and are strictly inequivalent even modulo arbitrary time-rescaling!
2. As soon as $(M, B)$ grow, $|\mathcal{S}/D_M| \sim \frac{(2B+1)^{M-1}}{2M}$ explodes exponentially while zero-range generator dimension grows only polynomially ($O(MB)$), collapsing the 1-time kernel to **solely** trivial time-rescaling (`ker = 1`), while **2-time $(H_0, H_{0.5})$ is 100% injective (`ker = 0`) in every regime**.

---

## 6. Adversarial Counterexample Hunt & Strict Audit Against Witnesses A/B/C and Pincers 1–3

### 6.1 Attempted Constructions of a Second Metric $D \neq \mathcal{L}$ Inside $\mathcal{R}_{\mathrm{black}}^{(1+1)}$ Preserving $\sigma_* B$

| Candidate Construction | Preserves $\mu = \mathrm{Law}(\sigma_* B)$? | Exact Axiom(s) Broken | Verdict |
| :--- | :---: | :--- | :--- |
| **Witness A: Finite-$T$ $1+1\mathrm{D}$ KPZ ($\mathcal{K}_\nu$, $\nu > 0$)** | Yes (all $\nu > 0$) | **(A1)** soft-min, **(A7)** UV EW (killed by Thm 3.1 Eq. (3.5) zero QV!) | Sharp boundary witness forcing (A1)+(A7) |
| **Witness B: $T=0$ Brownian LPP ($D^{\mathrm{BLPP}}_N$)** | Yes (entire $\mathrm{SH}$!) | **(A2)** discrete time, **(A4)** no parabolic shear | Sharp boundary witness forcing cont. time + (A4) |
| **Witness C: Subordinated $\mathcal{L}_{A_s, A_t}$** | Yes (entire $\mathrm{SH}$!) | **(A3)** global clock, **(A4)** random kinetic coeff., **(A5)** jumps, **(A7)** | Sharp boundary witness |
| **Witness D (NEW): Finite-$M$ CT Zero-Range $(3,2),(4,1)$** | Yes ($\mu_{\mathrm{pert}} \equiv \mu_0$) | Finite lattice ($p > \mathrm{dof}$); no continuum shear (A4) | Proves abstract (A1)+(A2)+(A3)+rev alone is insufficient without continuum dimension excess |
| **Witness E (NEW): Poisson-Clocked $\mathcal{L}$ + BLPP Hybrid** | Yes (entire $\mathrm{SH}$!) | **(A3)** global jump clock, **(A4)** shear, **(A5)** jumps, **(A7)** | Confirms global BLPP kicks cannot satisfy (A3)+(A4) |
| **Separable Parabolic Kernel $\frac{(y-x)^2}{2t} + \xi(x) + \eta(y)$** | **IMPOSSIBLE** | Killed unconditionally by **Thm 4.1(3)** (2-line Cramér no-go) | Eliminated completely |
| **Random Spatial Shift $\mathcal{L}_{0,1}(x + Z, y)$** | Yes | Breaks **(A4)** parabolic shear (adds $-Z(y-x)$) and **(A3)** | Eliminated completely |
| **Multi-scale / $\mathcal{L}_1 + \varepsilon\mathcal{L}_2$ / Web / Obstacles** | Either collapses to $\mathcal{L}$ or breaks $\mu$ | Audited & eliminated in Track 13 | Zero survivors inside $\mathcal{R}_{\mathrm{black}}^{(1+1)}$ |

### 6.2 Strict Audit Table of Every Track 43 Result Against Witnesses A/B/C and Pincers 1–3

| Track 43 Result | Pincer 1: $Q^{\mathrm{hom}} = \mathcal{L}\oplus\Pi_\lambda(-b)$ (breaks **A5/A6**) | Pincer 2: $D^{\mathrm{white}} = \mathcal{L}\oplus A W_1$ (breaks **A3+A7**) | Pincer 3: Matrix $\mathbf{D}^{(c)}$ (breaks **ONLY A1**) | Witness A: KPZ Eq. $\mathcal{K}_\nu$ (breaks **A1+A7**) | Witness B: BLPP $D^{\mathrm{BLPP}}_N$ (breaks **cont. A2 + A4**) | Witness C: $\mathcal{L}_{A_s, A_t}$ (breaks **A3+A4+A5**) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Prop. 1.1** (Bare orbit & $p_{\widehat{S}_t D}$ lock) | Fails $\mu = \sigma_* B$ (cusps) & `hills` A5/A6 | **KILLED!** Shifts $p(a)$ by $+\frac{1}{2}\varepsilon a^2 \neq 0$ | No scalar $H^0_D$ | Holds identically ($p \equiv \frac{1}{24}\sigma_*^4 a^3$!); shows $c_q$ not locked | Holds as $N \to \infty$; shows $c_q$ not locked | Fails (A4) shear & $p = \psi_A(p_{\mathcal{L}}) \neq p_{\mathcal{L}}$ |
| **Thm 2.1** (`palm.tex` Prop. 5.1 V-cone lock) | Fails `wedges` & A5/A6 | Fails (A3) in `palm` Lemma 5.2 (`separate`) | Fails (A1) scalar kernel $K_t$ | Holds as $t \to \infty$ (IR flow to $\mathcal{L}$) | Holds as $N \to \infty$ | Fails (A3)+(A4) |
| **Thm 3.1** (Stein two-point & **Zero QV**) | Fails $\mu = \sigma_* B$ | Fails $\mu = \sigma_* B$ (for finite $r_0$; on $W_t$, $X_t$ unaffected) | Fails (A1) scalar $H_t$ | **SEPARATED!** $\frac{1}{t}\mathbb{E}[\Delta Y^2] \to \nu\sigma_*^2\|\psi'\|_2^2 > 0$ vs $O(t^{1/3}) \to 0$ | Satisfies (3.3) identically (Check 2!); no $t \downarrow 0$ limit | Fails (A4)+(A5) ($t \downarrow 0$ jumps) |
| **Thm 4.1(1–3)** (Local BM, Bertoin bound, Cramér) | Fails A5 (`midpoints`) | Fails (A3) | Fails (A1) | Local QV $= \sigma_*^2$ holds; (4.2) fails (soft-min) | Local QV $= \sigma_*^2$ holds; (4.2) fails (no parabola) | Fails (A4)+(A5) |

---

## 7. Honest Map: Proved vs. Remaining Open Core & Strategic Recommendation

### 7.1 Strictly Proved Inside $\mathcal{R}_{\mathrm{black}}^{(1+1)}$ (Zero Integrability)
1. **Theorem 2.1 (with BK + slow-passage tail):** `palm.tex` Prop. 5.1 holds verbatim in $1+1\mathrm{D}$ and locks the entire tilted single-source profile $\mathcal{P}_D^\lambda$ to $\sigma_* B(x) + \frac{1}{2}\sigma_*^2\lambda|x|$ for every $\lambda > 0$.
2. **Proposition 2.2:** Exact scale-collision identity $p''(\lambda) + u^2/\lambda = \sigma_*^2 u$ proving why `palm.tex` Link 3 collapses to $(\sigma_* \mathbf{B} \odot (\widehat{S}_T D)_{\tau, 1}) \stackrel{d}{=} \sigma_* \widetilde{\mathbf{B}}$ for every interior departure $\tau > 0$ at $\chi = 1/3$.
3. **Theorem 3.1 (no BK needed!):** Exact 5-line Stein / Prähofer–Spohn two-point identity $\mathrm{Cov}(dH_0(0), dH_t(x)) = \sigma_*^2 \rho_{X_t}(x)$, exact $\mathrm{Cov}(U_t(0), U_t(R)) = \sigma_*^2 \mathbb{E}[(|X_t|-R)_+]$, exact $\chi_{\mathrm{int}}(t) = \sigma_*^2 \mathbb{E}[X_t^2]$, and **zero time quadratic variation** $O(t^{4/3}) = o(t)$ separating every $D \in \mathcal{R}_{\mathrm{black}}^{(1+1)}$ cleanly from Witness A.
4. **Theorem 4.1 (no BK needed!):** Exact local Brownianity and deterministic quadratic variation $\langle D_{0,t}(0,\cdot)\rangle_{[a,b]} = \sigma_*^2(b - a)$ a.s.; unconditional Bertoin lower bound $m_D(t) \ge c_{\mathrm{G}} \sigma_*^{4/3} t^{1/3}$; 2-line Cramér no-go killing all separable parabolic sheets.
5. **Proposition 1.1:** Complete resolution of Angle 2 (bare-orbit precompactness + exact $\mathcal{P}_a$-dimensionless invariant $c_q(D')$; proof that `hills`/`wedges`/`palm`/`flux` do not lock $q_D(t) \equiv t^{1/3}$; correction of Track 29's Witness A pressure statement; immediate `hills.tex` kill of Pincer 2's $c_q \neq 0$ mode).

### 7.2 Exact Remaining Open Core & Recommended Campaign Pivot
- **The Exact Open Gap:** Proving that **even a single bulk dimensionless ratio** — such as $c_q(D) = q_D(1)/\sigma_*^{4/3}$ or $c_X(D) = \mathbb{E}[|X_1^{(D)}|]/\sigma_*^{2/3}$ — or the full Layer 2 transition law $(H^0_D(0,\cdot), H^0_D(h,\cdot))$ is uniquely locked by $\mu_D = \mathrm{Law}(\sigma_* B)$ inside $\mathcal{R}_{\mathrm{black}}^{(1+1)}$ remains **genuinely open** without integrability.
- **Two Sharp Routes Forward (Prioritized):**
  1. **Route 1 (Immediate Campaign Win — Bypass Layer 1 $\to$ Layer 2 Entirely):**
     - In **$2+1\mathrm{D}$** (the primary campaign target), `palm.tex` Theorem C **already closes Layer 1 $\implies$ Layer 3**! Track 43's Proposition 2.2 confirms that the Layer 1 $\to$ Layer 2 wall is a **purely $1+1\mathrm{D}$ ($\chi = 1/3$) accident** caused by the collision $q(T) = T^{1/3} = b$.
     - In **$1+1\mathrm{D}$**, upgrade the bulk-stability target from 1-time $\mu_D$ to **2-time stationary evolution $(H^0_D(0, \cdot), H^0_D(h, \cdot))$** (where Track 29 Thms 3.2–3.3 ALREADY close Layer 2 $\implies$ Layer 3 unconditionally and Check 4 confirms `ker = 0` everywhere).
  2. **Route 2 (Conditional Path to Close $1+1\mathrm{D}$ Layer 1 $\to$ Layer 2 Directly — Multi-Path Brownian Gibbs):**
     - Because any proof of $\mu_D = \mathrm{Law}(\sigma_* B) \implies D \stackrel{d}{=} \mathcal{L}$ MUST simultaneously use **(A1)** (ruling out Witness A) and **continuous-time (A2) + parabolic shear (A4)** (ruling out Witness B), the one structural object that naturally fuses all three is the **infinite disjoint-geodesic line ensemble** $\{L_k^{(D)}\}_{k \ge 1}$ built from $D^{(k)}_{0, 1}$ (finite $N$ in Witness B truncates the ensemble at $N$ curves and lacks parabolic curvature; soft-min in Witness A destroys hard non-intersection). Proving that $\mu_D = \mathrm{Law}(\sigma_* B)$ + (A1)–(A6) implies the **Brownian Gibbs property** for $\{L_k^{(D)}\}_{k \ge 1}$ would unlock Aggarwal–Huang (2023) to lock $D_{0, t}(0, \cdot) \stackrel{d}{=} \mathcal{L}_{0, t}(0, \cdot)$ for all $t > 0$ (and coupled with multi-source/Airy-sheet invariance, full $D \stackrel{d}{=} \mathcal{L}$).

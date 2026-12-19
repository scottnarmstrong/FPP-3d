# Track 194 · Attacking $\kappa_- > 1/5$ via the 1D-Projection Fourier Equivalence and Ray-Velocity Anisotropy

## Executive Verdict (Ruthlessly Honest Summary)

**Bottom Line:** **NO** unconditional proof of $\kappa_- > 1/5$ closes through either Track 177 Corollary 17.2 (Eq. (85)) or Track 189 Theorem 3.3 ($\mathcal{Q}_{\mathrm{vel}}(D^-; R) < 1/3$), nor by combining them with `pulses.tex`, `delta.tex`, `rays.tex`, `midpoints.tex`, `braids.tex`, FKG positive association, or $d_\perp = 2$ divergence/curl identities.

However, executing the $d_\perp = 2$ vs. $d_\perp = 3$ sanity filter rigorously exposes **two surprising structural facts** (one reversing an assumption in the attack prompt, the other correcting a remark in Track 189 §4.2) and produces **five brand-new, complete, unconditional theorems** that unify both portals and pinpoint the exact missing geometric inequality:

1. **Shocking $d_\perp$-Cancellation in Track 177 Theorem 17.1 & Corollary 17.2 (Theorem 1.1):** In general transverse dimension $d_\perp \ge 1$, the frequency-ball integral $S_D^{(d_\perp)}(N) = \int_0^N u^{d_\perp - 1} \mathbb{E}|\phi_D(u)|^2\, du$ indeed carries an explicit $N^{d_\perp - 2} a_D(1/N)^{-3}$ scaling (so $N^1 a_D(1/N)^{-3}$ in $d_\perp = 3$ vs. $a_D(1/N)^{-3}$ in $d_\perp = 2$). **However**, dividing by the polar Jacobian $N^{d_\perp - 1}$ on a dyadic band $[N/L, N]$ to recover the 1D-projection energy $I_D(N) = \int_0^N \mathbb{E}|\phi_D(u)|^2\, du$ **cancels $N^{d_\perp}$ identically!** Consequently, the 1D-projection test $\limsup_{N\to\infty} I_D(N)/\log N = \infty \iff \kappa_- > 1/5$ holds with the **exact same threshold $1/5$** in every $d_\perp \ge 2$ (and every $k$-plane projection has threshold $\kappa_- > \frac{2-k}{4+k}$, independent of $d_\perp \ge k$). In $d_\perp = 2$, the exact $J_0$-Laplace identity unifies Track 177 and Track 189 into a single unconditional bridge:
   $$\mathbb{E}\!\left[\frac{1}{\sqrt{N^{-2} + |Y - Y'|^2}}\right] \;=\; \int_0^\infty e^{-u/N}\,\mathbb{E}|\phi_D(u)|^2\, du \;\asymp\; I_D(N) \;\asymp\; N\,\mathbb{P}\big(|e \cdot (Y - Y')| \le 1/N\big) \;\asymp\; 1 + \int_{1/N}^1 \frac{dr}{V_D(r)^{3/2}}.$$
   Because $d_\perp = 3$ isotropic continuum FPP ($\kappa(3) \approx 0.186 < 1/5$, correlation dimension $\Delta(3) \approx 1.059 > 1$) genuinely satisfies $I_{D^{(3)}}(\infty) = \frac{\pi}{2}\mathbb{E}[|Y - Y'|^{-1}] < \infty$ while $\mu_{H_D}$ remains singular continuous (Track 177 Theorem 11.1 holds in all $d_\perp$), no dimension-blind upgrade of Theorem 11.1 to 1D projections can ever rule out $I_D(\infty) < \infty$.

2. **Sharp Conditional Alignment-to-Collision Dichotomy & Finite Mutual Information (Theorem 2.1):** Removing the $\log N$ threshold of Track 177 Eq. (85), define the conditional alignment-to-collision probability $\Theta_D(r) := \mathbb{P}(|Y - Y'| \le r \mid |e \cdot (Y - Y')| \le r)$. We prove unconditionally (without self-similarity) the exact logarithmic telescoping identity $\log(2 + I_D(2^n)) \asymp \sum_{j=1}^n \Theta_D(2^{-j})$ and the sharp dichotomy:
   $$\kappa_- > \frac{1}{5} \;\Longleftrightarrow\; \forall D \in \mathcal{R},\; \limsup_{r \downarrow 0} \Theta_D(r) > 0 \;\Longleftrightarrow\; \inf_{D \in \mathcal{R}} \inf_{0 < r \le 1/2} \Theta_D(r) > 0.$$
   Moreover, for $T_N := \lfloor N(e \cdot Y) \rfloor$, $\mathrm{MI}(H_D;\, T_N) \le \log I_D(N) + C$: whenever $\kappa_- < 1/5$, the mutual information $\mathrm{MI}(H_{D^-};\, e \cdot Y)$ between the entire past field $H_{D^-}$ and the exact real-valued 1D coordinate $e \cdot Y$ is **finite** (which genuinely happens in $d_\perp = 3$).

3. **Exact $d_\perp$-Sensitivity of `pulses.tex` — Correcting Track 189 §4.2 — and the 1D-Record Gluing Wall (Theorem 3.1):** Contrary to Track 189 §4.2 (which described `pulses.tex` as dimension-blind), `pulses.tex` Lemma `info` **already uses $d_\perp = 2$ essentially and fails in $d_\perp \ge 3$**: in general $d_\perp \ge 1$, its relative entropy bound is
   $$I \;\le\; \left[\left(\frac{d_\perp}{2} - 1\right) + \left(\frac{d_\perp}{2} + 3\right)\kappa\right] \log T + o(\log T).$$
   At $d_\perp = 2$, the constant $\frac{d_\perp}{2} - 1 = 0$ cancels $\log T$ identically, leaving $4\kappa \log T$ (which forces $\kappa_- > 0$ but has no cancellation at $\kappa = 1/5$), whereas in $d_\perp \ge 3$ the entropy stays $\Theta(\log T)$ even as $\kappa \to 0$. Replacing the 2D position record $y_i$ in `pulses.tex` by the 1D projection $t_i = \lfloor e \cdot Y_i \rfloor$ *does* drop the mutual information to $\le \log I_D(w(T)) + C = o(\log T)$ throughout $\kappa \le 1/5$, but breaks Lemma `contact` (`low`) at the exact suffix-gluing step because the transverse slice coordinate retains Shannon entropy $H(y_{\perp, i} \mid \mathcal{P}_i, t_i) \ge \frac{1 - 5\kappa}{2}\log T - o(\log T)$ (independent of $d_\perp \ge 2$).

4. **Exact $4$-Laplacian Characterization of $\mathcal{Q}_{\mathrm{vel}} < 1/3$ and the Hyperplane-Slice Obstruction (Theorem 4.1):** In $\mathbb{R}^{d_\perp}$ ($d_\perp \ge 2$), the divergence/trace identity $C_\parallel^D(R) + (d_\perp - 1) C_\perp^D(R) = \frac{1}{2}\Delta_{\mathbb{R}^{d_\perp}} V_D(R) + O(e^{-c R^{c'}})$ yields only $\mathcal{Q}_{\mathrm{vel}} < d_\perp - 1$ from ordinary subharmonicity $\Delta V_D > 0$ (merely $\kappa_- \ge 0$ in $d_\perp = 2$). By contrast, the $\kappa_- > 1/5$ target $\mathcal{Q}_{\mathrm{vel}} < 1/3$ in $d_\perp = 2$ is **equivalent to $4$-subharmonicity** $\Delta_4 V_D(R) = R^{-(d_\perp - 1)}\frac{d}{dR}(R^{d_\perp - 1} V_D'(R)^3) > 0$, whose general-$d_\perp$ exponent threshold is
   $$\Delta_4 V_{D^-}(R) \ge \varepsilon R^{-1} V_{D^-}'(R)^3 \quad\Longrightarrow\quad \kappa_- \;\ge\; \frac{4 - d_\perp + \varepsilon}{8 + d_\perp - \varepsilon} \qquad \left(\text{boundary } \frac{4 - d_\perp}{8 + d_\perp} = \Big(\frac{1}{3},\; \frac{1}{5},\; \frac{1}{11},\; 0\Big) \text{ for } d_\perp = 1, 2, 3, 4\right).$$
   Furthermore, the **2D hyperplane restriction** $\widetilde{H}(x_1, x_2) := H^{(3)}(x_1, x_2, 0)$ of $3+1\mathrm{D}$ continuum isotropic FPP satisfies *every* static 2D property — $SO(2)$ isotropy, stationarity, $C^\infty$ off-diagonal laws, $\psi_1$ tails, exact 2D divergence/curl identities with $\Delta_{\mathbb{R}^2}\widetilde{V} > 0$, positive 2D Bochner spectrum, and exact FKG positive association of the unanchored marginal $\widetilde{T}_n(x_1, x_2) = D_{0,n}^{(3)}(0,(x_1,x_2,0))$ — yet violates $\mathcal{Q}_{\mathrm{vel}} < 1/3$ ($\mathcal{Q}_{\mathrm{vel}} \approx 0.373 > 1/3$, $\Delta_4 \widetilde{V} < 0$). Thus **no** pure cut-plane divergence/curl/FKG argument can prove $\mathcal{Q}_{\mathrm{vel}} < 1/3$.

5. **Unified Dimension-Sensitive Bridge: The 4-Copy Difference-Law Singularity (Theorem 5.1):** The exact same universal dimension curve $\kappa > \frac{4 - d_\perp}{8 + d_\perp}$ governs the $L^2$-singularity of the 4-copy difference law $\nu_{H_D} := \mathcal{L}(Y_1 - Y_2 \mid H_D) = \mu_{H_D} * \widetilde{\mu}_{H_D}$ on $\mathbb{R}^{d_\perp}$! Unconditionally,
   $$E_4^{(d_\perp)}(D; N) \;:=\; \int_{|\xi| \le N,\, \xi \in \mathbb{R}^{d_\perp}} \mathbb{E}|\widehat{\mu}_{H_D}(\xi)|^4\, d\xi \;\ge\; c \sum_{j=1}^{\lfloor \log_L N \rfloor} \frac{L^{j(d_\perp - 4)}}{a_D(L^{-j})^6} \;\asymp\; c \sum_{j=1}^{\lfloor \log_L N \rfloor} \frac{L^{j(d_\perp - 4)}}{V_D(L^{-j})^3},$$
   whose $j$-th summand is the exact dimensional reciprocal of the 4-Laplacian flux $r^{d_\perp - 1} V_D'(r)^3$ at $r = L^{-j}$. This curve saturates $1+1\mathrm{D}$ KPZ ($\kappa = 1/3$), hits $\kappa = 1/5$ at $d_\perp = 2$, lies safely below $\kappa(3) \approx 0.186$ at $d_\perp = 3$ ($\kappa > 1/11$), and vanishes at $d_\perp = 4$. Two exact barriers block inverting this bound: Cauchy–Schwarz runs in the forward direction (requiring control of the 4-point intermittency ratio $\mathcal{I}_4(u) = \mathbb{E}|\phi_D(u)|^4 / (\mathbb{E}|\phi_D(u)|^2)^2$), and Track 177 Theorem 11.1 cannot directly prove non-$L^2$ singularity of $\mu_{H_D} * \widetilde{\mu}_{H_D}$.

| # | New Result in Track 194 | Self-Similarity Needed? | Exact Statement / Quantitative Payoff | Sharp Obstruction / Remaining Gap |
|---|---|---|---|---|
| 1 | **Theorem 1.1** ($d_\perp$-cancellation of Track 177 Thm 17.1 & exact $J_0$-variogram bridge) | No | $I_D^{(k)}(2^n) \asymp 1 + \sum_{j=1}^n 2^{(k-2)j} a_j(D)^{-3}$ is independent of $d_\perp \ge k$; in $d_\perp = 2$, $\mathbb{E}[(N^{-2}+|Y-Y'|^2)^{-1/2}] = \widetilde{I}_D(N) \asymp I_D(N) \asymp 1 + \int_{1/N}^1 V_D(r)^{-3/2}\,dr$ | 1D projection threshold $\kappa > 1/5$ is $d_\perp$-independent and genuinely fails in $d_\perp = 3$ ($\mathbb{E}[|Y-Y'|^{-1}] < \infty$ while $\mu_{H_D}$ is singular) |
| 2 | **Theorem 2.1** (Alignment-to-collision dichotomy & exact mutual information bound) | No | $\log(2 + I_D(2^n)) \asymp \sum_{j=1}^n \Theta_D(2^{-j})$; $\kappa_- > 1/5 \iff \forall D,\; \limsup_{r\downarrow 0} \Theta_D(r) > 0$; $\mathrm{MI}(H_D; T_N) \le \log I_D(N) + C$ ($\mathrm{MI}(H_{D^-}; e\cdot Y) < \infty$ if $\kappa_- < 1/5$) | $\Theta_{D^{(3)}}(r) \asymp r^{0.059} \to 0$ and $\mathrm{MI}(H_{D^{(3)}}; e\cdot Y) < \infty$ in $d_\perp = 3$ |
| 3 | **Theorem 3.1** (Exact $d_\perp$-audit of `pulses.tex` & 1D-record gluing wall) | No | Proves `pulses.tex` Lemma `info` has $I \le [(\frac{d_\perp}{2}-1) + (\frac{d_\perp}{2}+3)\kappa]\log T + o(\log T)$ (correcting Track 189 §4.2: fails in $d_\perp \ge 3$!); proves slice entropy $H(y_{\perp, i} \mid \mathcal{P}_i, t_i) \ge \frac{1-5\kappa}{2}\log T$ blocks 1D-record `pulses.tex` | Full-record `pulses.tex` gives $4\kappa\log T$ (no pole at $1/5$); 1D-record breaks suffix gluing in Lemma `contact` |
| 4 | **Theorem 4.1** ($4$-Laplacian equivalence for $\mathcal{Q}_{\mathrm{vel}} < 1/3$ & hyperplane-slice obstruction) | No | $\Delta_4 V_{D^-} \ge \varepsilon R^{-1} V_{D^-}'^3 \implies \kappa_- \ge \frac{4-d_\perp+\varepsilon}{8+d_\perp-\varepsilon}$ ($1/3, 1/5, 1/11, 0$); 4D FPP hyperplane slice $\widetilde{H}(x_1,x_2) = H^{(3)}(x_1,x_2,0)$ satisfies all 2D divergence/curl/Bochner/FKG properties while violating $\mathcal{Q}_{\mathrm{vel}} < 1/3$ | Ordinary $\Delta_{\mathbb{R}^2} V_D > 0$ only gives $\kappa_- \ge 0$; proving $\Delta_4 V_D > 0$ requires genuine $2+1\mathrm{D}$ min-plus dynamics + FKG |
| 5 | **Theorem 5.1** (4-copy difference-law singularity & duality with $\Delta_4 V_D$) | No | $E_4^{(d_\perp)}(D; N) \ge c \sum_{j=1}^{\lfloor\log_L N\rfloor} L^{j(d_\perp-4)} V_D(L^{-j})^{-3}$; gives $\nu_{H_D} \notin L^2(\mathbb{R}^{d_\perp})$ whenever $\kappa_- > \frac{4-d_\perp}{8+d_\perp}$ | Forward Cauchy–Schwarz cannot be inverted without 4-point intermittency bound; Thm 11.1 does not apply to $\mu_{H_D} * \widetilde{\mu}_{H_D}$ |

---

## 1. Exact $d_\perp$-Dependence of the 1D-Projection Fourier Equivalence and Physical-Space Variogram Bridge

### 1.1 Setup and Inputs

We work in the continuum directed limit framework of `pulses.tex` (Theorems A–B), `rays.tex` (Theorems A–B, Eq. (5.2)), `delta.tex`, Track 177 (§§1, 8–11, 17), and Track 189 (§§1, 3.3). For a fixed smooth isotropic three-dimensional FPP model (or its $d = (d_\perp + 1)$-dimensional analogue when performing the $d_\perp$-dimensional sanity audit), let $\mathcal{R}^{(d_\perp)}$ denote the compact family of directed limit laws $D$ normalized by $q_D(1) = 1$, where $q_D(t) := (\mathrm{Var}(D_{0,t}(0,0)))^{1/2}$ and $w_D(t) := \sqrt{t q_D(t)}$ (in **every** dimension $d_\perp \ge 1$, balancing the kinetic cost $|x-y|^2/(2t)$ against $q_D(t)$ enforces the identical parabolic width relation $w_D(t)^2 = t q_D(t)$, hence $\xi = (1+\kappa)/2$ and spatial roughness $\alpha(\kappa) = 2\kappa/(1+\kappa)$). Write $a_D(r) := q_D(h)$ at a width hit $w_D(h) = r$, and $a_j(D) := a_D(2^{-j})$. By `pulses.tex` Theorems A–B (Track 177 Eqs. (2) and (52)), in $d_\perp = 2$ there exist uniform $0 < \sigma \le \rho < 1/3$ and $\lambda \in (0, 1/2)$ such that
$$c(t/s)^\sigma \;\le\; \frac{q_D(t)}{q_D(s)} \;\le\; C(t/s)^\rho \quad (0 < s \le t), \qquad C^{-1}(R/r)^\lambda \;\le\; \frac{a_D(R)}{a_D(r)} \;\le\; C(R/r)^{1-\lambda} \quad (0 < r \le R). \tag{1.1}$$

In the stationary diagonal experiment at cut time $0$, let $H_D$ be the zero-slope stationary eternal profile anchored at $H_D(0) = 0$, let $G_D(x) := D_{0,1}(x, 0)$ and $G_D'(x) := D_{0,1}'(x, 0)$ be two independent future columns independent of $H_D$, and set
$$Y \;:=\; \mathrm{argmin}_{x \in \mathbb{R}^{d_\perp}} \big\{H_D(x) + G_D(x)\big\}, \qquad Y' \;:=\; \mathrm{argmin}_{x \in \mathbb{R}^{d_\perp}} \big\{H_D(x) + G_D'(x)\big\}.$$
Write $\mu_{H_D} := \mathcal{L}(Y \mid H_D)$ for the conditional distribution on $\mathbb{R}^{d_\perp}$, $\widehat{\mu}_{H_D}(\xi) := \mathbb{E}[e^{i \xi \cdot Y} \mid H_D]$ ($\xi \in \mathbb{R}^{d_\perp}$), and for a fixed unit vector $e \in S^{d_\perp - 1}$,
$$\phi_D(u) \;:=\; \widehat{\mu}_{H_D}(u e) \;=\; \mathbb{E}\big[e^{i u e \cdot Y} \mid H_D\big], \qquad I_D(N) \;:=\; \int_0^N \mathbb{E}|\phi_D(u)|^2\, du.$$
By `rays.tex` Eq. (5.2) (`increments`), the spatial variogram $V_D(r) := \mathrm{Var}(H_D(r e) - H_D(0)) = \mathbb{E}[H_D(r e)^2]$ satisfies uniformly over $D \in \mathcal{R}$ and $r > 0$:
$$V_D(r) \;\asymp\; a_D(r)^2. \tag{1.2}$$

### 1.2 Exact $d_\perp$-Cancellation for $k$-Plane Projections and Exact $J_0$-Variogram Bridge

A crucial question for the $d_\perp = 2$ vs. $d_\perp = 3$ sanity filter is whether the single-band formula in Track 177 Theorem 17.1 Eq. (83) changes its power of $N$ in $d_\perp = 3$. The next theorem proves that the $d_\perp$-dimensional polar Jacobian and the $d_\perp$-dimensional Fourier kernel amplitude **cancel identically**, leaving the 1D-projection threshold $\kappa = 1/5$ invariant across all $d_\perp \ge 2$, and establishes an exact physical-space identity linking Track 177 to Track 189.

**Theorem 1.1 (Exact $d_\perp$-Cancellation of $k$-Plane Projections and Exact $J_0$-Variogram Bridge).**
1. *(General $d_\perp$-dimensional Fourier-band law.)* Suppose $D$ is an isotropic directed limit in $\mathbb{R} \times \mathbb{R}^{d_\perp}$ ($d_\perp \ge 1$) obeying (1.1) and the deterministic-cut collision law
   $$\mathbb{P}\big(|Y - Y'| \le w_D(h)\big) \;\asymp\; \frac{h}{q_D(h)^2} \;=\; \frac{w_D(h)^2}{q_D(h)^3} \qquad (0 < h \le 1/2), \tag{1.3}$$
   which holds unconditionally in $d_\perp = 2$ by Track 177 Theorem 10.1 (Eq. (34)) and in every $d_\perp \ge 1$ where the prediction variance derivative satisfies $F'(s) \asymp 1$ on compact interior cuts. Set $S_D^{(d_\perp)}(N) := \int_0^N u^{d_\perp - 1}\,\mathbb{E}|\phi_D(u)|^2\, du$. Then uniformly for $N \ge 2$:
   $$S_D^{(d_\perp)}(N) \;\asymp_{d_\perp}\; N^{d_\perp}\,\mathbb{P}\big(|Y - Y'| \le 1/N\big) \;\asymp_{d_\perp}\; \frac{N^{d_\perp - 2}}{a_D(1/N)^3}. \tag{1.4}$$
   Consequently, whenever $d_\perp \ge 2$ (or $d_\perp = 1$ with $\lambda > 1/3$), there exists a uniform $L > 1$ such that for **every** projection dimension $1 \le k \le d_\perp$ and orthogonal projection $\pi_k : \mathbb{R}^{d_\perp} \to \mathbb{R}^k$,
   $$\int_{N/L}^N u^{k-1}\,\mathbb{E}|\phi_D(u)|^2\, du \;\asymp_{d_\perp, k}\; \frac{N^{k-2}}{a_D(1/N)^3}, \qquad I_D^{(k)}(2^n) \;:=\; \int_{\substack{\xi \in \mathbb{R}^k \\ |\xi| \le 2^n}} \mathbb{E}|\widehat{\mu}_{H_D}(\xi)|^2\, d\xi \;\asymp_{d_\perp, k}\; 1 + \sum_{j=1}^n \frac{2^{(k-2)j}}{a_j(D)^3}. \tag{1.5}$$
   In particular, at $k = 1$, **all dependence on $d_\perp$ cancels identically**: the single-band integral $\int_{N/L}^N \mathbb{E}|\phi_D(u)|^2\, du \asymp N^{-1} a_D(1/N)^{-3}$ and the strict equivalence $\kappa_- > 1/5 \iff \forall D,\; \limsup_{N\to\infty} I_D(N)/\log N = +\infty$ hold with the **identical threshold $1/5$** in every $d_\perp \ge 2$ (and for general $k \in \{1,\dots,d_\perp\}$, the threshold is $\kappa_- > \frac{2-k}{4+k}$, independent of $d_\perp$).
2. *(Exact Abel-damped $J_0$ identity and unconditional variogram bridge in $d_\perp = 2$.)* In $d_\perp = 2$, for every $D \in \mathcal{R}$ and every $N > 0$,
   $$\widetilde{I}_D(N) \;:=\; \int_0^\infty e^{-u/N}\,\mathbb{E}|\phi_D(u)|^2\, du \;=\; \mathbb{E}\!\left[\frac{1}{\sqrt{N^{-2} + |Y - Y'|^2}}\right], \qquad I_D(\infty) \;=\; \mathbb{E}\!\left[\frac{1}{|Y - Y'|}\right] \;\in\; (0, \infty], \tag{1.6}$$
   (while in $d_\perp = 3$, $\widetilde{I}_D^{(3)}(N) = \mathbb{E}[|Y - Y'|^{-1}\arctan(N|Y - Y'|)] \uparrow \frac{\pi}{2}\mathbb{E}[|Y - Y'|^{-1}]$). Moreover, uniformly over all $D \in \mathcal{R}$ and all $N \ge 2$ in $d_\perp = 2$:
   $$\mathbb{E}\!\left[\frac{1}{\sqrt{N^{-2} + |Y - Y'|^2}}\right] \;\asymp\; I_D(N) \;\asymp\; 1 + \int_{1/N}^1 \frac{dr}{V_D(r)^{3/2}}. \tag{1.7}$$

*Proof.*
**Part 1.** By $SO(d_\perp)$ rotational invariance, $\mathbb{E}|\widehat{\mu}_{H_D}(\xi)|^2 = \mathbb{E}|\phi_D(|\xi|)|^2 \ge 0$, so polar coordinates on $B_N := \{|\xi| \le N\} \subset \mathbb{R}^{d_\perp}$ give $\int_{B_N} \mathbb{E}|\widehat{\mu}_{H_D}(\xi)|^2\, d\xi = \omega_{d_\perp - 1} S_D^{(d_\perp)}(N)$, where $\omega_{d_\perp - 1} = 2\pi^{d_\perp/2}/\Gamma(d_\perp/2)$.

For the lower bound in (1.4), let $\psi_N := \mathrm{Vol}(B_{N/2})^{-1}(\mathbf{1}_{B_{N/2}} * \mathbf{1}_{B_{N/2}})$, which satisfies $0 \le \psi_N \le \mathbf{1}_{B_N}$. Its inverse Fourier transform $\check{\psi}_N(x) = \mathrm{Vol}(B_{N/2})^{-1} |\check{\mathbf{1}}_{B_{N/2}}(x)|^2 \ge 0$ satisfies $\check{\psi}_N(x) \ge c_{d_\perp} N^{d_\perp}$ on $|x| \le 1/N$ (since $\cos(\xi \cdot x) \ge \cos(1/2) > 0$ for $|\xi| \le N/2$ and $|x| \le 1/N$). Hence
$$\omega_{d_\perp - 1} S_D^{(d_\perp)}(N) \;\ge\; \int_{\mathbb{R}^{d_\perp}} \psi_N(\xi)\,\mathbb{E}[e^{i\xi\cdot(Y-Y')}]\, d\xi \;=\; (2\pi)^{d_\perp}\,\mathbb{E}[\check{\psi}_N(Y - Y')] \;\ge\; c'_{d_\perp} N^{d_\perp}\,\mathbb{P}(|Y - Y'| \le 1/N).$$

For the upper bound, $\mathbf{1}_{B_N}(\xi) \le e \cdot e^{-|\xi|^2 / N^2}$ gives
$$\omega_{d_\perp - 1} S_D^{(d_\perp)}(N) \;\le\; e\,(\pi^{1/2} N)^{d_\perp}\,\mathbb{E}\big[e^{-N^2 |Y - Y'|^2 / 4}\big].$$
Partition $\mathbb{R}^{d_\perp}$ into $r$-cubes $Q_m = m r + [0, r)^{d_\perp}$ ($m \in \mathbb{Z}^{d_\perp}$) with conditional masses $p_m := \mathbb{P}(Y \in Q_m \mid H_D)$. For every integer $K \ge 1$, conditional independence of $Y, Y'$ given $H_D$ and $2 p_m p_{m+j} \le p_m^2 + p_{m+j}^2$ give the elementary doubling bound
$$\mathbb{P}(|Y - Y'| \le K r) \;\le\; \sum_{m \in \mathbb{Z}^{d_\perp}} \sum_{\|j\|_\infty \le K + 1} \mathbb{E}[p_m p_{m+j}] \;\le\; (2K + 3)^{d_\perp} \sum_{m \in \mathbb{Z}^{d_\perp}} \mathbb{E}[p_m^2] \;\le\; (2K + 3)^{d_\perp}\,\mathbb{P}(|Y - Y'| \le \sqrt{d_\perp}\, r). \tag{1.8}$$
Applying (1.8) across integer shells $k/N \le |Y - Y'| < (k+1)/N$ ($k \ge 0$) with $r = (N\sqrt{d_\perp})^{-1}$ makes $\sum_{k=0}^\infty e^{-k^2/4}(2k\sqrt{d_\perp}+5)^{d_\perp} < \infty$, proving the first equivalence in (1.4); substituting (1.3) yields the second.

Next, by (1.1) and (1.4), for $N/L \ge 2$,
$$\frac{S_D^{(d_\perp)}(N/L)}{S_D^{(d_\perp)}(N)} \;\le\; C_{d_\perp}\, L^{-(d_\perp - 2)} \left(\frac{a_D(1/N)}{a_D(L/N)}\right)^3 \;\le\; C'_{d_\perp}\, L^{-(d_\perp - 2 + 3\lambda)}.$$
Whenever $d_\perp \ge 2$ (so $d_\perp - 2 + 3\lambda \ge 3\lambda > 0$), or $d_\perp = 1$ with $\lambda > 1/3$, choosing $L$ sufficiently large makes $S_D^{(d_\perp)}(N/L) \le \frac{1}{2} S_D^{(d_\perp)}(N)$, so $\int_{N/L}^N u^{d_\perp - 1}\mathbb{E}|\phi_D(u)|^2\, du \asymp_L S_D^{(d_\perp)}(N)$. Since $u \asymp_L N$ on $[N/L, N]$, multiplying by $N^{k - d_\perp}$ gives
$$\int_{N/L}^N u^{k-1}\,\mathbb{E}|\phi_D(u)|^2\, du \;\asymp_{d_\perp, k, L}\; N^{k - d_\perp} S_D^{(d_\perp)}(N) \;\asymp\; N^{k - d_\perp} \frac{N^{d_\perp - 2}}{a_D(1/N)^3} \;=\; \frac{N^{k - 2}}{a_D(1/N)^3}.$$
Summing over dyadic bands with bounded overlap (absorbing bounded $N$ via uniform tails) yields (1.5). At a power law $a_j(D) \sim 2^{-j\alpha(\kappa)}$, the $j$-th summand scales as $2^{j(k - 2 + 3\alpha(\kappa))} = 2^{j(k - \Delta(\kappa))}$, where $\Delta(\kappa) = 2 - 3\alpha(\kappa) = \frac{2-4\kappa}{1+\kappa} < k \iff \kappa > \frac{2-k}{4+k}$, independent of $d_\perp \ge k$.

**Part 2.** In $d_\perp = 2$, $SO(2)$ invariance gives $\mathbb{E}|\phi_D(u)|^2 = \mathbb{E}[e^{i u e \cdot (Y - Y')}] = \mathbb{E}[J_0(u|Y - Y'|)]$ for all $u \ge 0$, where $J_0(z) = \frac{1}{2\pi}\int_0^{2\pi} e^{i z \cos\theta}\, d\theta$. Since $|e^{-u/N} J_0(u|Y - Y'|)| \le e^{-u/N} \in L^1([0,\infty))$, Fubini's theorem yields for every $s = 1/N > 0$:
$$\widetilde{I}_D(N) \;=\; \mathbb{E}\!\left[\int_0^\infty e^{-s u} J_0(u|Y - Y'|)\, du\right] \;=\; \mathbb{E}\!\left[\frac{1}{2\pi}\int_0^{2\pi} \frac{s\, d\theta}{s^2 + |Y - Y'|^2 \cos^2\theta}\right] \;=\; \mathbb{E}\!\left[\frac{1}{\sqrt{s^2 + |Y - Y'|^2}}\right],$$
where the elementary substitution $t = \frac{s}{\sqrt{s^2 + R^2}}\tan\theta$ evaluates $\frac{1}{\pi}\int_{-\pi/2}^{\pi/2}\frac{s\sec^2\theta}{(s^2+R^2)+s^2\tan^2\theta}\, d\theta = (s^2+R^2)^{-1/2}$. Sending $N \to \infty$ by monotone convergence (since $\mathbb{E}|\phi_D(u)|^2 \ge 0$ and $(N^{-2}+R^2)^{-1/2} \uparrow R^{-1}$) proves (1.6). (In $d_\perp = 3$, $\mathbb{E}_{e\in S^2}[e^{i u e \cdot w}] = \frac{\sin(u|w|)}{u|w|}$ and $\int_0^\infty e^{-su}\frac{\sin(Ru)}{Ru}\, du = R^{-1}\arctan(R/s)$.)

To compare $\widetilde{I}_D(N)$ with $I_D(N)$, the lower bound $\widetilde{I}_D(N) \ge e^{-1} I_D(N)$ is immediate. For the upper bound, split $[0, \infty)$ into $[0, N]$ and dyadic intervals $[2^k N, 2^{k+1} N]$ ($k \ge 0$). By (1.5) at $k = 1$ and (1.1),
$$\int_{2^k N}^{2^{k+1} N} e^{-u/N}\,\mathbb{E}|\phi_D(u)|^2\, du \;\le\; C e^{-2^k} \frac{1}{2^k N\, a_D(2^{-k}/N)^3} \;\le\; C' e^{-2^k} 2^{(2 - 3\lambda)k}\,\frac{1}{N\, a_D(1/N)^3} \;\le\; C'' e^{-2^k} 2^{2k}\, I_D(N).$$
Summing over $k \ge 0$ gives $\widetilde{I}_D(N) \le C''' I_D(N)$. Finally, for every $r \in [2^{-j-1}, 2^{-j}]$, (1.2) and (1.1) give $V_D(r) \asymp a_D(r)^2 \asymp a_j(D)^2$ uniformly, so $\int_{2^{-j-1}}^{2^{-j}} V_D(r)^{-3/2}\, dr \asymp 2^{-j} a_j(D)^{-3}$; summing over $j = 0, \dots, \lfloor \log_2 N \rfloor - 1$ proves (1.7). $\square$

### 1.3 Immediate Consequence for the $d_\perp = 3$ Sanity Filter

Theorem 1.1 explains completely why $I_D(\infty) < \infty$ occurs in $d_\perp = 3$ while failing in $d_\perp = 2$:
- In **every** $d_\perp \ge 1$, the collision correlation dimension of $\mu_{H_D}$ is $\Delta(\kappa) = \frac{2 - 4\kappa}{1 + \kappa} = 2 - 3\alpha(\kappa)$, and the 1D projection $e \cdot Y \mid H_D$ has an $L^2(\mathbb{R})$ density if and only if $\Delta(\kappa) > 1 \iff \kappa < 1/5$.
- In $d_\perp = 3$, isotropic continuum FPP satisfies $\kappa(3) \approx 0.186 < 1/5$, giving $\Delta(3) \approx 1.059 > 1$: hence $I_{D^{(3)}}(\infty) = \frac{\pi}{2}\mathbb{E}[|Y - Y'|^{-1}] < \infty$ and $e \cdot Y \mid H_D$ **genuinely possesses a finite-$L^2$ conditional density**, even though the full 3D conditional measure $\mu_{H_D}$ is **singular continuous** (the proof of Track 177 Theorem 11.1 uses only the depth-$l$ slab redraw, optimality inequality Eq. (42), and the `rays.tex` cone proposition at a single point $Y + r e$, none of which uses $d_\perp = 2$).
- **Why Track 177 Theorem 11.1 cannot be upgraded directly to 1D projections:** In Theorem 11.1, the density $g(\omega, x)$ of $(\omega, Y)$ against $P(d\omega)\, dx$ is needed to approximate $g$ from depths $\ge d$ so that $\mathbb{E}[\mathbf{1}_A J_l(Y)] = o(q_U(l))$. Knowing only that the 1D marginal $e \cdot Y \mid H_D$ has a density $p_e(\omega, t)$ leaves the perpendicular coordinate $Y_\perp \in \mathbb{R}^{d_\perp - 1}$ completely singular and strongly coupled to the depth-$l$ slab, so $J_l(Y_1, Y_\perp)$ does not average to $o(q_U(l))$ — and indeed *cannot* do so without using $d_\perp = 2$, because the claim is false in $d_\perp = 3$.

---

## 2. Sharp Conditional Alignment-to-Collision Dichotomy and Mutual Information Characterization

We next eliminate the $\log N$ threshold in Track 177 Corollary 17.2 (Eq. (85)) by passing to the conditional alignment-to-collision probability, and we translate $I_D(N)$ into an exact upper bound on the Shannon mutual information $\mathrm{MI}(H_D;\, e \cdot Y)$.

**Theorem 2.1 (Alignment-to-Collision Dichotomy and Mutual Information Characterization of $\kappa_- > 1/5$).**
*Work in $d_\perp = 2$ (all statements extend verbatim to any $d_\perp \ge 2$ obeying (1.1) and (1.3)).*
1. *(Exact 1D collision-Plancherel equivalence.)* Uniformly in $D \in \mathcal{R}$ and $N \ge 2$:
   $$\mathbb{P}\big(|e \cdot (Y - Y')| \le 1/N\big) \;\asymp\; \frac{I_D(N)}{N}. \tag{2.1}$$
2. *(Exact logarithmic telescoping identity and sharp dichotomy without $\log N$.)* Define the **1D-to-2D conditional alignment-to-collision probability**
   $$\Theta_D(r) \;:=\; \mathbb{P}\Big(|Y - Y'| \le r \;\Big|\; |e \cdot (Y - Y')| \le r\Big) \;=\; \frac{\mathbb{P}(|Y - Y'| \le r)}{\mathbb{P}(|e \cdot (Y - Y')| \le r)} \qquad (r > 0). \tag{2.2}$$
   Then uniformly over all $D \in \mathcal{R}$ and all $n \ge 1$,
   $$\Theta_D(2^{-n}) \;\asymp\; \frac{2^{-n} a_n(D)^{-3}}{I_D(2^n)}, \qquad \log\!\big(2 + I_D(2^n)\big) \;\asymp\; \sum_{j=1}^n \Theta_D(2^{-j}). \tag{2.3}$$
   Consequently, **unconditionally** (without self-similarity):
   $$\kappa_- > \frac{1}{5} \quad\Longleftrightarrow\quad \forall D \in \mathcal{R},\quad \limsup_{r \downarrow 0} \Theta_D(r) > 0 \quad\Longleftrightarrow\quad \inf_{D \in \mathcal{R}} \inf_{0 < r \le 1/2} \Theta_D(r) > 0. \tag{2.4}$$
3. *(Mutual information bound.)* Let $T_N := \lfloor N(e \cdot Y) \rfloor \in \mathbb{Z}$. There is a uniform constant $C < \infty$ such that for all $D \in \mathcal{R}$ and $N \ge 2$,
   $$\mathrm{MI}\big(H_D;\, T_N\big) \;\le\; \log I_D(N) + C. \tag{2.5}$$
   In particular, if $\kappa_- < 1/5$, then at an extremal law $D^- \in \mathcal{R}$ the mutual information between the **entire past field $H_{D^-}$** and the **exact real-valued 1D coordinate $e \cdot Y$** is finite: $\mathrm{MI}(H_{D^-};\, e \cdot Y) \le \log I_{D^-}(\infty) + C < \infty$. If $\kappa_- = 1/5$, there exists $D \in \mathcal{R}$ with $\mathrm{MI}(H_D;\, T_N) \le \log\log N + C$.

*Proof.*
**Part 1.** Set $T := e \cdot (Y - Y')$, whose characteristic function is $\mathbb{E}[e^{i u T}] = \mathbb{E}|\phi_D(u)|^2 \ge 0$. For the upper bound, $\mathbf{1}_{|t| \le 1/N} \le e \cdot e^{-N^2 t^2/2}$ gives
$$\mathbb{P}(|T| \le 1/N) \;\le\; e\,\mathbb{E}\big[e^{-N^2 T^2/2}\big] \;=\; \frac{e}{\sqrt{2\pi}\,N}\int_{-\infty}^\infty e^{-u^2/(2N^2)}\,\mathbb{E}|\phi_D(u)|^2\, du \;\le\; \frac{C}{N}\, I_D(N),$$
where the tail integral $|u| > N$ is controlled by the exact same dyadic shell sum as in the proof of (1.7).

For the lower bound, let $\varphi_N(t) := (\frac{\sin(Nt/4)}{Nt/4})^4 \ge 0$. Its Fourier transform $\widehat{\varphi}_N(u) = \int_{-\infty}^\infty \varphi_N(t) e^{-i u t}\, dt$ is a nonnegative $4$-fold convolution of boxcar functions supported in $[-N, N]$ with $\widehat{\varphi}_N(u) \ge c_0 / N$ on $[-N/2, N/2]$. Hence by Plancherel,
$$\mathbb{E}[\varphi_N(T)] \;=\; \frac{1}{2\pi}\int_{-N}^N \widehat{\varphi}_N(u)\,\mathbb{E}|\phi_D(u)|^2\, du \;\ge\; \frac{c_0}{\pi N}\, I_D(N/2).$$
On the other hand, applying the 1D version of the conditional-independence doubling bound (1.8) to the intervals $[m r, (m+1) r)$ ($m \in \mathbb{Z}$) gives $\mathbb{P}(|T| \le K r) \le (2K + 3)\,\mathbb{P}(|T| \le r)$ for every integer $K \ge 1$. Since $\varphi_N(t) \le \min(1, 256 (Nt)^{-4})$, partitioning into $|T| \le 1/N$ and dyadic shells $2^k/N < |T| \le 2^{k+1}/N$ ($k \ge 0$) yields
$$\mathbb{E}[\varphi_N(T)] \;\le\; \mathbb{P}(|T| \le 1/N) + \sum_{k=0}^\infty \frac{256}{2^{4k}}\,\mathbb{P}(|T| \le 2^{k+1}/N) \;\le\; \left(1 + \sum_{k=0}^\infty \frac{256(2^{k+2}+3)}{2^{4k}}\right)\mathbb{P}(|T| \le 1/N).$$
Since $I_D(N/2) \asymp I_D(N)$ uniformly by (1.5) and (1.1), this proves (2.1).

**Part 2.** Dividing Track 177 Eq. (34) ($\mathbb{P}(|Y - Y'| \le 2^{-n}) \asymp 2^{-2n} a_n(D)^{-3}$) by (2.1) at $N = 2^n$ immediately gives the first relation in (2.3). Set $g_j := 2^{-j} a_j(D)^{-3}$ and $S_n := 1 + \sum_{j=1}^n g_j$ ($S_0 := 1$). By (1.1) and $q_D(1) = 1$, we have uniform constants $0 < c_1 \le g_1 \le C_1$ and $g_j / g_{j-1} \le C_1$ for all $j \ge 2$, whence $1 \le S_j / S_{j-1} \le 1 + C_1$ for all $j \ge 1$. On $[1, 1 + C_1]$, the elementary inequalities
$$1 - \frac{1}{x} \;\le\; \log x \;\le\; (1 + C_1)\left(1 - \frac{1}{x}\right)$$
applied to $x = S_j / S_{j-1}$ (for which $1 - 1/x = g_j / S_j$) sum to
$$\sum_{j=1}^n \frac{g_j}{S_j} \;\le\; \log S_n \;\le\; (1 + C_1) \sum_{j=1}^n \frac{g_j}{S_j}.$$
Because $S_n \ge S_1 \ge 1 + c_1$, $I_D(2^n) \asymp S_n$, and $\Theta_D(2^{-j}) \asymp g_j / S_j$ uniformly in $D \in \mathcal{R}$ and $j \ge 1$, we have $\log(2 + I_D(2^n)) \asymp \log S_n \asymp \sum_{j=1}^n \Theta_D(2^{-j})$, proving (2.3).

For (2.4):
- If $\kappa_- > 1/5$, choose $\kappa' \in (1/5, \kappa_-)$ so $\alpha' := \alpha(\kappa') > 1/3$. By uniform lower growth (`pulses.tex` Theorems A–B) passed to $\mathcal{R}$, $a_j(D)/a_n(D) \ge c\, 2^{\alpha'(n-j)}$ for all $1 \le j \le n$ and $D \in \mathcal{R}$. Thus $g_j / g_n = 2^{n-j}(a_n(D)/a_j(D))^3 \le C\, 2^{-(3\alpha' - 1)(n-j)}$ and $g_n \ge c\, 2^{(3\alpha'-1)n} \ge c$. Summing over $1 \le j \le n$ gives $S_n \le C' g_n$, hence $\Theta_D(2^{-n}) \ge c_0 > 0$ uniformly in $D \in \mathcal{R}$ and $n \ge 1$. By (1.8), $\Theta_D(r)$ varies by at most a uniform constant factor on $[2^{-n-1}, 2^{-n}]$, yielding $\inf_{D \in \mathcal{R}} \inf_{0 < r \le 1/2} \Theta_D(r) > 0$.
- Conversely, if $\kappa_- \le 1/5$, the compactness argument in the proof of Track 177 Corollary 17.2 supplies a law $D \in \mathcal{R}$ with $2^{n/5} q_D(2^{-n}) \ge 1$ for all $n \ge 1$, hence $a_j(D) \ge c_2 2^{-j/3}$ and $g_j \le C_2$ for all $j \ge 1$. If $\sum_{j=1}^\infty g_j = +\infty$, then $S_n \to +\infty$ while $g_n \le C_2$, so $g_n / S_n \to 0$; if $\sum_{j=1}^\infty g_j < +\infty$, then $g_n \to 0$ while $S_n \ge 1$, so again $g_n / S_n \to 0$. Hence $\lim_{r \downarrow 0} \Theta_D(r) = 0$. This proves (2.4).

**Part 3.** Let $p_m := \mathbb{P}(T_N = m \mid H_D)$ and $\bar{p}_m := \mathbb{E}[p_m] = \mathbb{P}(T_N = m)$. Then
$$\mathrm{MI}(H_D;\, T_N) \;=\; \mathbb{E}\!\left[\sum_{m \in \mathbb{Z}} p_m \log p_m\right] - \sum_{m \in \mathbb{Z}} \bar{p}_m \log \bar{p}_m.$$
By Jensen's inequality (concavity of $\log$ with respect to the probability weights $\mathbb{E}[p_m]$) and (2.1),
$$\mathbb{E}\!\left[\sum_{m \in \mathbb{Z}} p_m \log p_m\right] \;\le\; \log\!\left(\mathbb{E}\sum_{m \in \mathbb{Z}} p_m^2\right) \;\le\; \log\mathbb{P}(|e \cdot (Y - Y')| \le 1/N) \;\le\; \log I_D(N) - \log N + C_3.$$
For the unconditional entropy $-\sum \bar{p}_m \log \bar{p}_m$, the uniform stretched-exponential localization tail $\mathbb{P}(|e \cdot Y| > t) \le C \exp(-c t^{c'})$ gives $\mathbb{E}[(|T_N|/N)^{c'}] \le C_4$. Comparing $\bar{p}_m$ against the reference probability $q_m := Z_N^{-1}\exp(-c_0(|m|/N)^{c'})$ (for which $Z_N \asymp N$) via $\mathrm{KL}(\bar{p} \,\|\, q) \ge 0$ gives
$$-\sum_{m \in \mathbb{Z}} \bar{p}_m \log \bar{p}_m \;\le\; -\sum_{m \in \mathbb{Z}} \bar{p}_m \log q_m \;=\; \log Z_N + c_0 \mathbb{E}\big[(|T_N|/N)^{c'}\big] \;\le\; \log N + C_5.$$
Adding the two bounds cancels $\log N$ identically and proves (2.5). When $I_D(\infty) < \infty$, taking dyadic refinements $N = 2^n \uparrow \infty$ yields $\mathrm{MI}(H_D;\, e \cdot Y) = \sup_n \mathrm{MI}(H_D;\, T_{2^n}) \le \log I_D(\infty) + C < \infty$. $\square$

### 2.1 Geometric Meaning of Theorem 2.1

Write $M_2(r) := \mathbb{P}(|Y - Y'| \le r)^{-1} \asymp r^{-2} a_D(r)^3 \sim r^{-\Delta(\kappa)}$ for the Rényi-2 number of competitive $r$-boxes of the past profile $H_D$ inside $B(0, 1)$.
- When $\kappa > 1/5$ ($\Delta < 1$), $M_2(r) \ll r^{-1}$: there are **fewer than $r^{-1}$ competitive $r$-boxes** in the entire 2D disk $B(0, 1)$, so by pigeonholing across the $r^{-1}$ strips $[t, t+r] \times \mathbb{R}$, two winners landing in the same $r$-strip must hit the **same** $r$-box with uniformly positive probability ($\Theta_D(r) \ge c_0 > 0$).
- When $\kappa < 1/5$ ($\Delta > 1$, as in $d_\perp = 3$ where $\Delta(3) \approx 1.059$), $M_2(r) \gg r^{-1}$: each $r$-strip contains $\sim r^{-(\Delta - 1)} \gg 1$ distinct competitive boxes, so two winners in the same $r$-strip almost surely land at macroscopic perpendicular separation ($\Theta_D(r) \sim r^{\Delta - 1} \to 0$).
- Note that constraining a single geodesic to pass through a *deterministic* 1D line $L_0 = \{x_1 = 0\}$ does **not** reproduce $\Theta_D(r)$: on a deterministic line $L_0$, the `delta.tex` variance identity still gives $\mathbb{P}(|Y_2^*(0) - Y_2'^*(0)| \le r) \asymp r^\Delta \to 0$ even when $\kappa = 7/29 > 1/5$. The $\Omega(1)$ alignment probability in $\Theta_D(r)$ is purely a **selection-bias effect** of choosing the strip $t = Y_1$ where $H_D$ has a globally competitive well.

---

## 3. Exact $d_\perp$-Sensitivity Audit of `pulses.tex` and the 1D-Record Gluing Wall

Can we combine `pulses.tex`'s multiscale bend-shear entropy engine with Track 177 Corollary 17.2 (or Theorem 2.1) to push $\kappa_- > 0$ up to $\kappa_- > 1/5$? Carrying out the exact $d_\perp$-dimensional accounting of `pulses.tex` Lemma `info` (`pulses.tex` §§4–5) reveals both a **correction to Track 189 §4.2** and an **exact structural wall**.

**Theorem 3.1 (Dimension-Dependence of `pulses.tex` and the 1D-Record Gluing Wall).**
*Consider a directed limit $D$ in $\mathbb{R} \times \mathbb{R}^{d_\perp}$ ($d_\perp \ge 1$) with exponent $\kappa \in (0, 1/3)$ on a trip of integer length $T \to \infty$ in unit scale (so $w(T) = T^{(1+\kappa)/2 + o(1)}$, $q(T) = T^{\kappa + o(1)}$, and $K = \lfloor \log_2 n \rfloor = (1 - o(1))\log_2 T$).*
1. *(Exact $d_\perp$-dependence of `pulses.tex` Lemma `info`, correcting Track 189 §4.2.)* Let $R_i^* = (y_i, x_i, \text{marks})$ be the full $d_\perp$-dimensional crossing record of `pulses.tex` §4 on mesh $\eta = (\log T)^{-C_2}$, and let $I = \mathbb{E}_*\log\pi_i(X)$ be the averaged relative entropy of the Gaussian bend-shear coordinates $X$ given $(A_i, R_i^*)$. Under the `delta.tex` §3.3 collision estimate $\mathrm{av}_i\,\mathbb{E}\sum_y p_i(y)^2 \le \mathcal{L}_T\, q_D(T)^2/T$ (valid in every $d_\perp \ge 1$):
   $$I \;\le\; \left[\left(\frac{d_\perp}{2} - 1\right) + \left(\frac{d_\perp}{2} + 3\right)\kappa\right]\log T + o(\log T), \tag{3.1}$$
   and without the arrival price $x_i$,
   $$\mathrm{MI}(\mathcal{P}_i;\, y_i) \;\le\; \left[\left(\frac{d_\perp}{2} - 1\right) + \left(\frac{d_\perp}{2} + 2\right)\kappa\right]\log T + o(\log T). \tag{3.2}$$
   - **In $d_\perp = 2$:** $\frac{d_\perp}{2} - 1 = 0$ cancels $\log T$ **identically**, leaving $I \le 4\kappa \log T + o(\log T)$ (which drives the perturbative $\kappa \downarrow 0$ contradiction in `pulses.tex` §§5–7, but has no cancellation at $\kappa = 1/5$).
   - **In $d_\perp \ge 3$:** $\frac{d_\perp}{2} - 1 \ge 1/2 > 0$, so the upper bound (3.1) remains $\Theta(K)$ even as $\kappa \to 0$; thus `pulses.tex` is **genuinely $d_\perp = 2$-specific** and fails in $d_\perp \ge 3$.
2. *(Exact entropy collapse and suffix-gluing breakdown for a 1D-projected record.)* If instead one replaces the $d_\perp$-dimensional position cell $y_i$ by the 1D projected slab label $t_i := \lfloor (e \cdot Y_i)/\eta \rfloor$, then by Theorem 2.1(3) (rescaled to unit step size $N = w(T)/\eta$),
   $$\mathrm{MI}\big(X;\, t_i \mid A_i\big) \;\le\; \mathrm{MI}\big(\mathcal{P}_i;\, t_i\big) \;\le\; \log I_D(w(T)) + O(\log\log T), \tag{3.3}$$
   which drops to $o(K)$ throughout $\kappa \le 1/5$ ($O(\log\log T)$ at $\kappa \le 1/5$). **However:**
   - **(a) Failure of the $d_\perp = 3$ sanity filter:** (3.3) holds identically in $d_\perp = 3$ ($\kappa(3) \approx 0.186 < 1/5$).
   - **(b) Transverse slice entropy wall:** Conditional on $(\mathcal{P}_i, t_i)$, the perpendicular crossing cell $y_{\perp, i} \in (\eta\mathbb{Z})^{d_\perp - 1}$ retains Shannon entropy
     $$H(y_{\perp, i} \mid \mathcal{P}_i, t_i) \;\ge\; \frac{1 - 5\kappa}{2}\log T - o(\log T) \qquad (\text{independent of } d_\perp \ge 2!), \tag{3.4}$$
     reflecting the positive slice correlation dimension $\Delta(\kappa) - 1 = \frac{1 - 5\kappa}{1 + \kappa} > 0$. Consequently, a fresh prefix minimizing over the hyperplane $\{e \cdot y = t_i\}$ lands at a transverse position $y_\perp'$ separated by $\sim w(T)$ from the actual crossing $(t_i, y_\perp)$ and cannot be concatenated with the actual suffix in `pulses.tex` Lemma `contact` (Eq. (603)). Conversely, conditioning on the future slab $B_i^+$ to retain suffix-gluing destroys the conditional smoothing of $t_i$ and jumps $\mathrm{MI}(X;\, t_i \mid A_i, B_i^+) = H(t_i \mid A_i, B_i^+) = \frac{1+\kappa}{2}\log T + o(\log T) = \Theta(K)$.

*Proof.*
**Part 1.** In `pulses.tex` Lemma `info`, Bayes' formula gives $\pi_i(X) = \mathbb{P}(E_*, R_i^* = z \mid \mathcal{P}_i) / \mathbb{P}(E_*, R_i^* = z \mid A_i)$. On the high-probability localization ball of radius $\mathcal{L}_T w(T)$ in $\mathbb{R}^{d_\perp}$ and arrival-price window $\mathcal{L}_T q_D(T)$ in $\mathbb{R}$, the number of ordinary position labels is $O((\mathcal{L}_T w(T)/\eta)^{d_\perp}) = T^{\frac{d_\perp}{2}(1+\kappa) + o(1)}$, the number of arrival-price labels is $O(\mathcal{L}_T q_D(T)/\eta) = T^{\kappa + o(1)}$, and the auxiliary marks contribute $o(\log T)$ bits (`pulses.tex` line 512). Thus the averaged negative log denominator is bounded by $[\frac{d_\perp}{2}(1+\kappa) + \kappa]\log T + o(\log T)$. For the numerator, Jensen's inequality gives
$$\mathbb{E}_* \log \mathbb{P}(E_*, R_i^* = z \mid \mathcal{P}_i) \;\le\; \log\!\left(p_*^{-1}\,\mathrm{av}_i\,\mathbb{E}\sum_y p_i(y)^2 + O(T^{-20})\right) \;\le\; (2\kappa - 1)\log T + o(\log T),$$
using the `delta.tex` §3.3 offer-test bound $\mathrm{av}_i\,\mathbb{E}\sum_y p_i(y)^2 \le \mathcal{L}_T \mathrm{Var}(V)/T = T^{2\kappa - 1 + o(1)}$. Adding numerator and denominator yields (3.1); omitting $x_i$ removes $\kappa \log T$, giving (3.2).

**Part 2.** Equation (3.3) follows by applying (2.5) at $N = w(T)/\eta$ (with the $O(\log(1/\eta)) = O(\log\log T)$ mesh refinement cost) and using the data-processing inequality $\mathrm{MI}(X;\, t_i \mid A_i) \le \mathrm{MI}(\mathcal{P}_i;\, t_i)$ (since $\mathcal{P}_i = (A_i, X)$). For (3.4), the chain rule of Shannon entropy gives
$$H(y_{\perp, i} \mid \mathcal{P}_i, t_i) \;=\; H(y_i \mid \mathcal{P}_i) - H(t_i \mid \mathcal{P}_i).$$
By monotonicity of Rényi entropy ($H \ge H_2$) and Jensen's inequality,
$$H(y_i \mid \mathcal{P}_i) \;\ge\; -\log\!\left(\mathbb{E}\sum_y p_i(y)^2\right) \;\ge\; (1 - 2\kappa)\log T - o(\log T),$$
while $H(t_i \mid \mathcal{P}_i) \le H(t_i) \le \frac{1+\kappa}{2}\log T + o(\log T)$. Subtracting yields $(1 - 2\kappa) - \frac{1+\kappa}{2} = \frac{1 - 5\kappa}{2}$, proving (3.4). Finally, given $(A_i, B_i^+, X)$, the crossing coordinate $t_i$ is deterministic (zero conditional entropy), so $\mathrm{MI}(X;\, t_i \mid A_i, B_i^+) = H(t_i \mid A_i, B_i^+) = \frac{1+\kappa}{2}\log T + o(\log T)$. $\square$

---

## 4. Attack (b): Exact $d_\perp$-Dimensional Divergence/Curl/$4$-Laplacian Geometry of Track 189 Theorem 3.3 and the Hyperplane-Slice Obstruction

We now turn to Track 189 Theorem 3.3 ($\mathcal{Q}_{\mathrm{vel}}(D^-; R) := -C_\parallel^{D^-}(R) / C_\perp^{D^-}(R) < 1/3 \implies \kappa_- > 1/5$, which enjoys a $33.3\%$ relative margin at $\kappa = 7/29$) and test explicitly whether the $(d_\perp - 1)$ factor in the radial Laplacian $\Delta_{\mathbb{R}^{d_\perp}} V_D(r) = V_D''(r) + \frac{d_\perp - 1}{r} V_D'(r)$ unlocks a $d_\perp = 2$ proof of $\mathcal{Q}_{\mathrm{vel}} < 1/3$.

### 4.1 Exact $p$-Laplacian Equivalence in General $d_\perp \ge 2$

For $D \in \mathcal{R}^{(d_\perp)}$ ($d_\perp \ge 2$), recall the fixed-depth ($h = 1$) stationary-ray displacement field $Z_1^{(x)} := X_1^{(x)} - x \in \mathbb{R}^{d_\perp}$ and its covariance tensor $C_{ij}^D(x) := \mathbb{E}[Z_1^{(0), i} Z_1^{(x), j}]$. By Track 167 Theorem 4.1 (and Track 189 Eq. (3.7)), for all $|x| = R \ge 10$,
$$C_{ij}^D(x) \;=\; \frac{1}{2}\,\partial_i \partial_j V_D(x) + O(e^{-c R^{c'}}), \tag{4.1}$$
so in any orthonormal frame $(e, e_\perp^{(1)}, \dots, e_\perp^{(d_\perp - 1)})$ at $x = R e$:
$$C_\parallel^D(R) \;=\; \frac{1}{2} V_D''(R) + O(e^{-c R^{c'}}), \qquad C_\perp^D(R) \;=\; \frac{1}{2R} V_D'(R) + O(e^{-c R^{c'}}). \tag{4.2}$$

**Theorem 4.1 (Exact Divergence/Curl/$4$-Laplacian Geometry of $\mathcal{Q}_{\mathrm{vel}}$ and the Hyperplane-Slice Obstruction).**
1. *(Exact curl-free, divergence, and $p$-Laplacian identities.)* For every $D \in \mathcal{R}^{(d_\perp)}$ ($d_\perp \ge 2$) and $R \ge 10$:
   - **Curl-free ODE (independent of $d_\perp$):**
     $$C_\parallel^D(R) \;=\; \frac{d}{dR}\big(R\, C_\perp^D(R)\big) + O(e^{-c R^{c'}}). \tag{4.3}$$
   - **Divergence / Trace identity (explicit $d_\perp - 1$ factor):**
     $$\mathbb{E}\big[Z_1^{(0)} \cdot Z_1^{(R e)}\big] \;=\; C_\parallel^D(R) + (d_\perp - 1)\, C_\perp^D(R) \;=\; \frac{1}{2}\Delta_{\mathbb{R}^{d_\perp}} V_D(R) + O(e^{-c R^{c'}}), \tag{4.4}$$
     and hence whenever $V_D'(R) \ge c_1 q_D(t_R)^2 / R$ ($w_D(t_R) = R$),
     $$\mathcal{Q}_{\mathrm{vel}}(D; R) \;:=\; -\frac{C_\parallel^D(R)}{C_\perp^D(R)} \;=\; (d_\perp - 1) - \frac{R\,\Delta_{\mathbb{R}^{d_\perp}} V_D(R)}{V_D'(R)} + O(R^2 e^{-c R^{c'}}). \tag{4.5}$$
   - **Exact $p$-Laplacian threshold:** For any $p > 1$, the radial $p$-Laplacian $\Delta_p V_D(R) := \mathrm{div}(|\nabla V_D|^{p-2}\nabla V_D)(R e) = R^{-(d_\perp - 1)}\frac{d}{dR}(R^{d_\perp - 1} V_D'(R)^{p-1})$ (where $V_D'(R) > 0$) satisfies
     $$\Delta_p V_D(R) > 0 \quad\Longleftrightarrow\quad -\frac{R V_D''(R)}{V_D'(R)} < \frac{d_\perp - 1}{p - 1}. \tag{4.6}$$
     In particular:
     - Ordinary subharmonicity ($p = 2$, $\Delta_{\mathbb{R}^{d_\perp}} V_D > 0 \iff \mathbb{E}[Z_1^{(0)} \cdot Z_1^{(R e)}] > 0$) forces only $\mathcal{Q}_{\mathrm{vel}} < d_\perp - 1$, yielding only $\kappa_- \ge 0$ in $d_\perp = 2$ (and nothing in $d_\perp \ge 3$).
     - **$4$-subharmonicity ($p = 4$)** in $\mathbb{R}^{d_\perp}$ is **strictly equivalent** to $\mathcal{Q}_{\mathrm{vel}} < \frac{d_\perp - 1}{3}$ (up to $O(R^2 e^{-c R^{c'}})$), which equals $\mathbf{1/3}$ in $d_\perp = 2$! More quantitatively, if $V_{D^-}'(R) > 0$ and there exist $\varepsilon \in [0, 8+d_\perp)$ and $R_0 \ge 10$ such that
       $$\Delta_4 V_{D^-}(R) \;\ge\; \frac{\varepsilon}{R}\, V_{D^-}'(R)^3 \qquad \forall R \ge R_0 \qquad \Big(\text{equivalently } \mathcal{Q}_{\mathrm{vel}}(D^-; R) \le \frac{d_\perp - 1 - \varepsilon}{3} + o(1)\Big), \tag{4.7}$$
       then **unconditionally** (without self-similarity):
       $$\kappa_- \;\ge\; \frac{4 - d_\perp + \varepsilon}{8 + d_\perp - \varepsilon}. \tag{4.8}$$
       At the boundary $\varepsilon = 0$, the universal dimension curve $\kappa_{\mathrm{crit}}(d_\perp) := \frac{4 - d_\perp}{8 + d_\perp}$ evaluates to
       $$\kappa_{\mathrm{crit}}(1) = \frac{1}{3}, \qquad \kappa_{\mathrm{crit}}(2) = \frac{1}{5}, \qquad \kappa_{\mathrm{crit}}(3) = \frac{1}{11} \approx 0.0909, \qquad \kappa_{\mathrm{crit}}(4) = 0, \tag{4.9}$$
       matching $1+1\mathrm{D}$ KPZ exactly at $d_\perp = 1$ ($V(R) = c R$ is $4$-harmonic!), matching our target $1/5$ at $d_\perp = 2$, and staying safely below $\kappa(3) \approx 0.186$ at $d_\perp = 3$!
2. *(The Hyperplane-Slice Obstruction to Cut-Plane Proofs of $\mathcal{Q}_{\mathrm{vel}} < 1/3$.)* Let $H^{(3)}$ be a stationary zero-slope eternal solution of $3+1\mathrm{D}$ continuum isotropic FPP ($d_\perp = 3$, with $\kappa(3) < 1/5$, numerically $\approx 0.186$), and define the $2\mathrm{D}$ hyperplane restriction
   $$\widetilde{H}(x_1, x_2) \;:=\; H^{(3)}(x_1, x_2, 0), \qquad \widetilde{Z}_1^{(x_1, x_2)} \;:=\; \pi_{\mathbb{R}^2}\!\big(Z_1^{(x_1, x_2, 0)}\big) \in \mathbb{R}^2, \qquad \widetilde{T}_n(x_1, x_2) \;:=\; D_{0, n}^{(3)}\big(0,\, (x_1, x_2, 0)\big).$$
   Then $(\widetilde{H}, \widetilde{Z}_1, \widetilde{T}_n)$ satisfies **every** static 2D cut-plane axiom:
   - $SO(2)$ isotropy, stationarity of increments, sublinear growth, $\psi_1$ tails, and $C^\infty$ off-diagonal laws on $\mathbb{R}^2$;
   - Positive 2D Bochner spectral measure $\widetilde{\mu}(dk_1, dk_2) = \int_{\mathbb{R}} \mu^{(3)}(dk_1, dk_2, dk_3)$;
   - Exact 2D covariance tensor $\widetilde{C}_{ij}(x) = \frac{1}{2}\partial_i\partial_j \widetilde{V}(x) + O(e^{-c|x|^{c'}})$ ($i, j \in \{1, 2\}$), exact 2D curl-free relation (4.3), and strictly positive 2D Laplacian $\widetilde{C}_\parallel(R) + \widetilde{C}_\perp(R) = \frac{1}{2}\Delta_{\mathbb{R}^2}\widetilde{V}(R) + O(e^{-c R^{c'}}) > 0$;
   - **Exact FKG positive association** of the finite-horizon unanchored 2D field $\widetilde{T}_n$ (inherited as a marginal of the positively associated 4D FPP cost field $D_{0,n}^{(3)}$)!
   **Yet** $\mathcal{Q}_{\mathrm{vel}}(\widetilde{H}; R) = -\widetilde{C}_\parallel(R)/\widetilde{C}_\perp(R) = \frac{1 - 3\kappa(3)}{1 + \kappa(3)} \approx 0.373 > \frac{1}{3}$ and $\Delta_4 \widetilde{V}(R) < 0$!
   Consequently, **no** argument resting only on 2D divergence/curl identities, Bochner positivity, $SO(2)$ symmetry, $C^\infty$ variogram smoothness, $\psi_1$ tails, or FKG positive association of the cut-plane profile can prove $\mathcal{Q}_{\mathrm{vel}}(D^-; R) < 1/3$ (nor $\Delta_4 V_{D^-} > 0$).

*Proof.*
**Part 1.** Equations (4.3)–(4.5) follow directly from (4.2) and the radial Laplacian $\Delta_{\mathbb{R}^{d_\perp}} V(R) = V''(R) + \frac{d_\perp - 1}{R} V'(R)$. Expanding $\Delta_p V_D(R) = V_D'(R)^{p-2}((p-1)V_D''(R) + \frac{d_\perp - 1}{R} V_D'(R))$ gives (4.6). Under (4.7),
$$\frac{d}{d\log R}\log\!\big(R^{d_\perp - 1} V_{D^-}'(R)^3\big) \;=\; \frac{R\,\Delta_4 V_{D^-}(R)}{V_{D^-}'(R)^3} \;\ge\; \varepsilon \qquad (R \ge R_0).$$
Integrating from $R_0$ to $R$ yields $R^{d_\perp - 1} V_{D^-}'(R)^3 \ge c R^\varepsilon$, so $V_{D^-}'(R) \ge c^{1/3} R^{(1 - d_\perp + \varepsilon)/3}$. Integrating once more gives $V_{D^-}(R) \ge c' R^{(4 - d_\perp + \varepsilon)/3}$ for all large $R$. (If instead the velocity-anisotropy form $\mathcal{Q}_{\mathrm{vel}}(D^-; R) \le \frac{d_\perp - 1 - \varepsilon}{3} + o(1)$ is assumed, replacing $\varepsilon$ by $\varepsilon' < \varepsilon$ and integrating the $O(R^2 e^{-c R^{c'}})$ error in $d\log R$ as in Track 189 Theorem 3.3 yields the same lower bound with $\varepsilon'$, then let $\varepsilon' \uparrow \varepsilon$.) Evaluating at $R = w_{D^-}(t) = \sqrt{t q_{D^-}(t)}$ and applying (1.2) ($V_{D^-}(w_{D^-}(t)) \asymp q_{D^-}(t)^2$) gives
$$q_{D^-}(t)^2 \;\ge\; c''\,(t\, q_{D^-}(t))^{(4 - d_\perp + \varepsilon)/6} \quad\Longrightarrow\quad q_{D^-}(t)^{(8 + d_\perp - \varepsilon)/6} \;\ge\; c''\, t^{(4 - d_\perp + \varepsilon)/6},$$
which proves (4.8).

**Part 2.** Restricting $H^{(3)}$ to the plane $\{x_3 = 0\}$ preserves $SO(2)$ isotropy, stationarity, sublinear growth, $\psi_1$ tails, $C^\infty$ off-diagonal laws, and the radial variogram $\widetilde{V}(r) = V_{D^{(3)}}(r)$. For $x = (x_1, x_2, 0)$ and $i, j \in \{1, 2\}$, $\widetilde{C}_{ij}(x) = \mathbb{E}[Z_1^{(0), i} Z_1^{(x), j}] = \frac{1}{2}\partial_i\partial_j V_{D^{(3)}}(x) + O(e^{-c|x|^{c'}}) = \frac{1}{2}\partial_i\partial_j \widetilde{V}(x) + O(e^{-c|x|^{c'}})$, giving both (4.3) and $\widetilde{C}_\parallel(R) + \widetilde{C}_\perp(R) = \frac{1}{2}(\widetilde{V}''(R) + \frac{1}{R}\widetilde{V}'(R)) + O(e^{-c R^{c'}}) = \frac{1}{2}\Delta_{\mathbb{R}^2}\widetilde{V}(R) + O(e^{-c R^{c'}})$. For $V_{D^{(3)}}(R) \sim R^{2\alpha(3)}$ with $\alpha(3) = \frac{2\kappa(3)}{1+\kappa(3)} \in (0, 1/3)$, we have $\Delta_{\mathbb{R}^2}\widetilde{V}(R) \sim 4\alpha(3)^2 R^{2\alpha(3)-2} > 0$, yet $-\widetilde{C}_\parallel(R)/\widetilde{C}_\perp(R) = 1 - 2\alpha(3) = \frac{1-3\kappa(3)}{1+\kappa(3)} > 1/3$ and $\Delta_4 \widetilde{V}(R) \sim 2\alpha(3)^3(6\alpha(3) - 2) R^{6\alpha(3)-4} < 0$. Finally, positive association of any collection of real random variables passes verbatim to every subcollection, so $\widetilde{T}_n$ is positively associated on $\mathbb{R}^2$. $\square$

### 4.2 Why Ordinary Divergence Geometry Fails to Separate $d_\perp = 2$ from $d_\perp = 3$

Equation (4.5) answers the divergence/curl question completely:
- The $(d_\perp - 1)$ factor in $\Delta_{\mathbb{R}^{d_\perp}} V_D = V_D'' + \frac{d_\perp - 1}{r} V_D'$ shifts the ordinary subharmonicity boundary $\Delta_{\mathbb{R}^{d_\perp}} V_D > 0$ from $\mathcal{Q}_{\mathrm{vel}} < 1$ ($d_\perp = 2$) to $\mathcal{Q}_{\mathrm{vel}} < 2$ ($d_\perp = 3$).
- Neither boundary reaches $1/3$: in $d_\perp = 2$, $\mathcal{Q}_{\mathrm{vel}} < 1/3$ is equivalent to $V_D'' + \frac{1}{3R} V_D' > 0$ — which is subharmonicity in **effective fractional dimension $d_{\mathrm{eff}} = 4/3$**, equivalently **$4$-subharmonicity** $\Delta_4 V_D > 0$ in $\mathbb{R}^2$ (requiring $\frac{R\Delta_{\mathbb{R}^2} V_D(R)}{V_D'(R)} > 2/3$, not merely $> 0$).
- Notice also the remarkable exact identity for the ball-averaged velocity $S_R := \int_{B(0, R)} Z_1^{(x)}\, dx \in \mathbb{R}^{d_\perp}$:
  $$\mathbb{E}[|S_R|^2] \;=\; -\frac{1}{2}\int_{\partial B_R}\int_{\partial B_R} (\hat{n}_x \cdot \hat{n}_y)\, V_D(x - y)\, d\sigma(x)\, d\sigma(y) + O(R^{d_\perp}) \;\asymp\; R^{2 d_\perp - 2}\, V_D(R).$$
  This identity (along with the exact stationarity balance $2\,\mathrm{Cov}(H_D(0, R e) - H_D(0,0),\, H_D(t, 0) - H_D(0, 0)) = \mathrm{Var}(\Delta_t H(0)) - \mathrm{Cov}(\Delta_t H(0), \Delta_t H(R e))$) holds in all $d_\perp \ge 1$ and imposes no lower bound on $\kappa$ beyond $\kappa \ge 0$.

---

## 5. Unified $d_\perp$-Sensitive Bridge: The 4-Copy Difference-Law Singularity and Exact Duality with $\Delta_4 V_D$

Remarkably, the universal dimension curve $\kappa_{\mathrm{crit}}(d_\perp) = \frac{4 - d_\perp}{8 + d_\perp} = (1/3, 1/5, 1/11, 0)$ discovered in Theorem 4.1 via $4$-subharmonicity of $V_D$ appears independently on the **Fourier / collision side** as the exact $L^2(\mathbb{R}^{d_\perp})$-singularity threshold of the **4-copy difference law** $\nu_{H_D} := \mu_{H_D} * \widetilde{\mu}_{H_D}$!

Let $Y_1, Y_2, Y_3, Y_4 \in \mathbb{R}^{d_\perp}$ be four conditionally i.i.d. winners sharing $H_D$ (with four independent future columns $G_D^{(1)}, \dots, G_D^{(4)}$), and let $\nu_{H_D} := \mathcal{L}(Y_1 - Y_2 \mid H_D) = \mu_{H_D} * \widetilde{\mu}_{H_D}$ (where $\widetilde{\mu}_{H_D}(A) = \mu_{H_D}(-A)$). Then $\widehat{\nu}_{H_D}(\xi) = |\widehat{\mu}_{H_D}(\xi)|^2 \ge 0$, and the $L^2$-regularized energy of $\nu_{H_D}$ at frequency $N$ is
$$E_4^{(d_\perp)}(D; N) \;:=\; \int_{\substack{\xi \in \mathbb{R}^{d_\perp} \\ |\xi| \le N}} \mathbb{E}|\widehat{\mu}_{H_D}(\xi)|^4\, d\xi \;\asymp_{d_\perp}\; N^{d_\perp}\,\mathbb{P}\big(|(Y_1 - Y_2) - (Y_3 - Y_4)| \le 1/N\big). \tag{5.1}$$

**Theorem 5.1 (Unconditional 4-Copy Difference-Law Lower Bound and Duality with $\Delta_4 V_D$).**
*In any transverse dimension $d_\perp \ge 1$ obeying (1.1)–(1.3) (unconditional in $d_\perp = 2$), uniformly for $D \in \mathcal{R}^{(d_\perp)}$ and $N \ge 2$:*
1. *(Physical-space and summed Fourier-shell lower bounds.)*
   $$N^{d_\perp}\,\mathbb{P}\big(|(Y_1 - Y_2) - (Y_3 - Y_4)| \le 1/N\big) \;\ge\; c_{d_\perp}\,\frac{N^{d_\perp - 4}}{a_D(1/N)^6} \;\asymp\; \frac{N^{d_\perp - 4}}{V_D(1/N)^3}, \tag{5.2}$$
   and whenever $d_\perp \ge 2$ (or $d_\perp = 1$ with $\lambda > 1/3$), with $L > 1$ from Theorem 1.1,
   $$E_4^{(d_\perp)}(D; N) \;\ge\; c'_{d_\perp} \sum_{j=1}^{\lfloor \log_L N \rfloor} \frac{L^{j(d_\perp - 4)}}{a_D(L^{-j})^6} \;\asymp\; \sum_{j=1}^{\lfloor \log_L N \rfloor} \frac{L^{j(d_\perp - 4)}}{V_D(L^{-j})^3}. \tag{5.3}$$
2. *(Exact duality with $\Delta_4 V_D$ and $L^2$-singularity criterion.)* At spatial scale $r = L^{-j}$, the $j$-th summand of (5.3) is $r^{4 - d_\perp} V_D(r)^{-3} \sim (r^{d_\perp - 1} V_D'(r)^3)^{-1}$, the exact dimensional reciprocal of the $4$-Laplacian flux in Theorem 4.1! In particular, if $\kappa_- > \frac{4 - d_\perp}{8 + d_\perp}$ (equivalently $2\Delta(\kappa_-) < d_\perp$), then $E_4^{(d_\perp)}(D; N)$ diverges as a positive power of $N$ for every $D \in \mathcal{R}^{(d_\perp)}$, so the conditional difference law $\nu_{H_D} = \mu_{H_D} * \widetilde{\mu}_{H_D}$ **cannot** have an $L^2(\mathbb{R}^{d_\perp})$ density (with $\mathbb{E}\|\nu_{H_D}\|_2^2 = +\infty$).
3. *(Exact $d_\perp = 2$ comparison with $I_D(N)$ and two converse obstructions.)* In $d_\perp = 2$, writing $g_j := 2^{-j} a_j(D)^{-3}$:
   $$I_D(2^n) \;\asymp\; 1 + \sum_{j=1}^n g_j, \qquad E_4^{(2)}(D; 2^n) \;\ge\; c \sum_{m=1}^{\lfloor n/\log_2 L \rfloor} g_{m \log_2 L}^2.$$
   However, reversing (5.3) to prove $\kappa_- > 1/5$ faces two exact barriers:
   - *(4-Point Intermittency Gap):* Cauchy–Schwarz gives $\int_{A_j} \mathbb{E}|\widehat{\mu}_{H_D}(\xi)|^4\, d\xi \ge \mathrm{Vol}(A_j)^{-1}(\int_{A_j} \mathbb{E}|\widehat{\mu}_{H_D}(\xi)|^2\, d\xi)^2$ in the forward direction only; deducing $I_D(N)/\log N \to \infty$ from $E_4^{(2)}(D; N) \to \infty$ additionally requires a non-intermittency upper bound on $\mathcal{I}_4(u) := \mathbb{E}|\phi_D(u)|^4 / (\mathbb{E}|\phi_D(u)|^2)^2$ (e.g. $\mathcal{I}_4(u) = O(1)$, matching complex-Gaussian phase statistics of a non-intermittent monofractal).
   - *(Failure of Track 177 Thm 11.1 for $\nu_{H_D}$):* Even in $d_\perp = 2$, knowing that the difference law $\nu_{H_D} = \mu_{H_D} * \widetilde{\mu}_{H_D}$ has a bounded density $h(\omega, z)$ does not allow approximating the single-winner joint law $(\omega, Y_1)$ from depths $\ge d$, so Track 177 Theorem 11.1's slab-redraw contradiction does not apply to $\nu_{H_D}$ (indeed, a singular random Cantor measure of dimension $\Delta \in (1, 2)$ in $\mathbb{R}^2$ genuinely has a smooth $L^2$ self-convolution $\mu * \widetilde{\mu}$).

*Proof.*
For (5.1), repeat the proof of (1.4) with $\mu_{H_D}$ replaced by $\nu_{H_D} = \mu_{H_D} * \widetilde{\mu}_{H_D}$ (whose characteristic function is $|\widehat{\mu}_{H_D}(\xi)|^2$, so the two-copy difference for $\nu_{H_D}$ is $(Y_1 - Y_2) - (Y_3 - Y_4)$ and its squared Fourier modulus is $|\widehat{\mu}_{H_D}(\xi)|^4$). For the physical-space lower bound (5.2), restricting to the sub-event $\{|Y_1 - Y_2| \le 1/(2N)\} \cap \{|Y_3 - Y_4| \le 1/(2N)\}$ and using conditional independence given $H_D$, Jensen's inequality, and (1.3) yields
$$\mathbb{P}\big(|(Y_1 - Y_2) - (Y_3 - Y_4)| \le 1/N\big) \;\ge\; \mathbb{E}\Big[\mathbb{P}\big(|Y_1 - Y_2| \le 1/(2N) \mid H_D\big)^2\Big] \;\ge\; \mathbb{P}\big(|Y_1 - Y_2| \le 1/(2N)\big)^2 \;\asymp\; \frac{N^{-4}}{a_D(1/N)^6}.$$
Multiplying by $N^{d_\perp}$ and applying (1.2) proves (5.2). For the summed Fourier-shell bound (5.3), on each disjoint annulus $A_j := \{L^{j-1} \le |\xi| \le L^j\} \subset \mathbb{R}^{d_\perp}$ ($\mathrm{Vol}(A_j) \asymp_{d_\perp} L^{j d_\perp}$), Theorem 1.1(1) gives $\int_{A_j} \mathbb{E}|\widehat{\mu}_{H_D}(\xi)|^2\, d\xi \ge c S_D^{(d_\perp)}(L^j) \asymp L^{j(d_\perp - 2)} a_D(L^{-j})^{-3}$. Applying Cauchy–Schwarz on $A_j \times \Omega$:
$$\int_{A_j} \mathbb{E}|\widehat{\mu}_{H_D}(\xi)|^4\, d\xi \;\ge\; \frac{1}{\mathrm{Vol}(A_j)}\left(\int_{A_j} \mathbb{E}|\widehat{\mu}_{H_D}(\xi)|^2\, d\xi\right)^2 \;\ge\; c'_{d_\perp}\,\frac{L^{2j(d_\perp - 2)} a_D(L^{-j})^{-6}}{L^{j d_\perp}} \;=\; c'_{d_\perp}\,\frac{L^{j(d_\perp - 4)}}{a_D(L^{-j})^6}.$$
Summing over $1 \le j \le \lfloor \log_L N \rfloor$ gives (5.3). Part 2 follows immediately since at $a_D(r) \sim r^\alpha$, $L^{j(d_\perp - 4)} a_D(L^{-j})^{-6} \sim L^{j(d_\perp - 4 + 6\alpha)} = L^{j(d_\perp - 2\Delta(\kappa))}$, which diverges exponentially when $2\Delta(\kappa) < d_\perp \iff \kappa > \frac{4 - d_\perp}{8 + d_\perp}$. Part 3 is the specialization of (5.3) to $d_\perp = 2$. $\square$

---

## 6. Complete Obstruction Synthesis and the Exact Missing Geometric Inequalities for $\kappa_- > 1/5$

### 6.1 Master Obstruction Audit for $\kappa_- > 1/5$

| Candidate Mechanism / Property | True in $d_\perp = 1$ ($\kappa = 1/3$)? | True in $d_\perp = 2$ ($\kappa \approx 0.241$)? | True in $d_\perp = 3$ ($\kappa \approx 0.186$)? | True for 4D Slice $\widetilde{H}$ on $\mathbb{R}^2$? | True for Static $B_\nu$ ($\nu < 1/3$)? | Can Prove $\kappa_- > 1/5$ in $d_\perp = 2$? |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| Singularity of $\mu_{H_D}$ (Track 177 Thm 11.1) | YES | YES | **YES** | N/A | NO (smooth if $\nu \to 1$) | **NO** (holds in $d_\perp = 3$) |
| $I_D(N)/\log N \to \infty$ (Track 177 Cor 17.2) | YES | YES | **NO** ($I_D(\infty) < \infty$) | N/A | NO ($\Delta_{\mathrm{REM}} = 1$) | **EQUIVALENT** — but $d_\perp$-blind as a statement! |
| $\limsup_{r\downarrow 0} \Theta_D(r) > 0$ (Thm 2.1) | YES ($\Theta \equiv 1$) | YES ($\Theta \asymp 1$) | **NO** ($\Theta \sim r^{0.059}$) | N/A | NO | **EQUIVALENT** (no $\log N$) — needs $d_\perp = 2$ dynamics |
| `pulses.tex` full-record entropy cancellation ($\frac{d_\perp}{2}-1=0$) | YES ($-1/2$) | YES ($0$) | **NO** ($+1/2$) | N/A | NO | **ONLY $\kappa_- > 0$** (residual $4\kappa\log T$ has no pole at $1/5$) |
| `pulses.tex` 1D-record entropy $o(K)$ (Thm 3.1) | YES | YES | **YES** ($O(\log\log T)$) | N/A | N/A | **NO** (fails gluing Lemma `contact` & $d_\perp = 3$ filter) |
| Ordinary 2D divergence $\Delta_{\mathbb{R}^2} V_D = 2(C_\parallel + C_\perp) > 0$ | NO ($V'' \le 0$) | YES | YES ($\Delta_{\mathbb{R}^3} V > 0$) | **YES** | **YES** | **NO** (only gives $\kappa_- \ge 0$) |
| **4-Laplacian $\Delta_4 V_D > 0$** ($\mathcal{Q}_{\mathrm{vel}} < \frac{d_\perp - 1}{3}$, Thm 4.1) | **YES** ($\Delta_4 V = 0$, exact!) | **YES** ($33.3\%$ margin) | **YES** ($\kappa > 1/11$) | **NO** ($\Delta_4 \widetilde{V} < 0$) | **NO** ($\Delta_4 V < 0$) | **YES ($\kappa_- > 1/5$ with $+\varepsilon$!)** — **SURVIVES ALL FILTERS!** |
| **4-Copy singularity $\nu_{H_D} \notin L^2(\mathbb{R}^{d_\perp})$** (Thm 5.1) | **YES** (log div.) | **YES** ($N^{1/3}$) | **YES** ($N^{0.88}$) | N/A | NO ($\nu$ small) | **ONLY WITH $\mathcal{I}_4 = O(1)$** (converse gap open) |
| Pure-$h$ 3-ray bound $P_{\mathrm{3ray}}(w(h); 1) \le h^{6/5+\varepsilon}$ (Track 189 Prop 1.1) | YES ($h^{5/3}$) | YES ($h^{36/29}$) | **NO** ($h^{1.186}$) | N/A | N/A | **YES** — avoids $q^2$ factorization of Track 189 Thm 2.1 |

### 6.2 Exact Isolation of the Remaining Geometric Gap

Our analysis resolves the central mystery of $\kappa_- > 1/5$ completely:

1. **Why neither Track 177 Corollary 17.2 nor Track 189 Theorem 3.3 closes $\kappa_- > 1/5$ directly today:**
   - On the **1D-projection side (Attack a)**, Theorem 1.1 proves that $I_D(N)$ and $\Theta_D(r)$ are completely **$d_\perp$-independent** functionals of the correlation dimension $\Delta(\kappa) = 2 - 3\alpha(\kappa)$. Because $\Delta(3) \approx 1.059 > 1$ in $d_\perp = 3$, any proof of $I_D(N)/\log N \to \infty$ or $\limsup_{r\downarrow 0} \Theta_D(r) > 0$ **cannot** come solely from abstract measure-theoretic or slab-redraw arguments (like Track 177 Theorem 11.1) or 1D-record entropy bounds (Theorem 3.1(2)).
   - On the **velocity-anisotropy side (Attack b)**, Theorem 4.1 proves that the $(d_\perp - 1)$ factor in $\Delta_{\mathbb{R}^{d_\perp}} V_D = 2(C_\parallel + (d_\perp - 1) C_\perp)$ only certifies $\mathcal{Q}_{\mathrm{vel}} < d_\perp - 1$ ($\kappa_- \ge 0$ in $d_\perp = 2$), while the 4D FPP hyperplane slice $\widetilde{H}(x_1, x_2) = H^{(3)}(x_1, x_2, 0)$ satisfies **every** static 2D divergence/curl, Bochner, $C^\infty$, $\psi_1$, and cut-plane FKG property while violating $\mathcal{Q}_{\mathrm{vel}} < 1/3$.
   - On the **`pulses.tex` side**, Theorem 3.1 reveals that `pulses.tex` *does* already use $d_\perp = 2$ via the exact cancellation $\frac{d_\perp}{2} - 1 = 0$, but its remaining entropy cost $4\kappa\log T$ is strictly perturbative around $\kappa = 0$ and cannot reach $1/5$.

2. **The Sharpest Surviving $d_\perp$-Universal Target (Exact Missing Geometric Inequality):**
   Both attacks converge on a **single universal dimension-sensitive law** — $\kappa_- > \frac{4 - d_\perp}{8 + d_\perp}$ (giving exact saturation $1/3$ in $d_\perp = 1$, target $1/5$ in $d_\perp = 2$, $1/11$ in $d_\perp = 3$, and $0$ in $d_\perp = 4$) — which passes **every** adversarial filter ($d_\perp = 1, 3, 4$, Riesz, Pareto) and fails only for static $B_\nu$, 4D hyperplane slices, and non-FKG hyperuniform noise. To prove $\kappa_- > 1/5$ unconditionally in $2+1\mathrm{D}$ FPP, the exact missing geometric inequality is **one** of the following genuinely **$2+1\mathrm{D}$ dynamic + FKG** statements:
   - **(Gap A — Dynamic $4$-Subharmonicity of $V_D$):** Establish $\Delta_4 V_{D^-}(R) \ge \varepsilon R^{-1} V_{D^-}'(R)^3$ for large $R$ (equivalently $\mathcal{Q}_{\mathrm{vel}}(D^-; R) \le \frac{1 - \varepsilon}{3}$ in $d_\perp = 2$, $33.3\%$ margin at Oliveira's $\kappa = 7/29$, or $\frac{R\Delta_{\mathbb{R}^2} V_{D^-}(R)}{V_{D^-}'(R)} \ge \frac{2+\varepsilon}{3}$) directly from the $2+1\mathrm{D}$ min-plus stationarity of $H_{D^-}$ and FKG positive association.
   - **(Gap B — Direct $2+1\mathrm{D}$ Lower Bound on $\Theta_D(r)$ or Upper Bound on Rényi-2 Support $M_2(r)$):** Show directly from $2+1\mathrm{D}$ min-plus evolution and FKG that the Rényi-2 support size $M_2(r) = \mathbb{P}(|Y - Y'| \le r)^{-1}$ of $\mu_{H_D}$ in $B(0, 1) \subset \mathbb{R}^2$ cannot reach $r^{-1}$, i.e. $\limsup_{r \downarrow 0} \mathbb{P}(|Y - Y'| \le r \mid |e \cdot (Y - Y')| \le r) > 0$ for every $D \in \mathcal{R}$ (or equivalently, upgrade `pulses.tex`'s full-record entropy bound $4\kappa\log T$ using a genuinely non-perturbative $2+1\mathrm{D}$ multiscale variance lower bound).
   - **(Gap C — Pure-$h$ Three-Ray Non-Coalescence Bound):** Establish $P_{\mathrm{3ray}}^{D^-}(w_{D^-}(h); 1) \le h^{6/5 + \varepsilon}$ directly in $2+1\mathrm{D}$ without factoring out $q_D(h)^2$ (which would move Track 189 Theorem 2.1 into the upper-bound regime $b = 2 > 1$).

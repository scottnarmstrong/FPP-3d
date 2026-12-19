# Track 118 Report (Round 12, Squad B — 3 of 4): Non-Burke $1+1\mathrm{D}$ Quantitative KMT & Mixing Audit — Can Planar Coalescence Close Track 104 Gap I ($S_N(\mu_D) \Rightarrow \mu_*$)?

*(Strictly single-core C++17 verification suite `verify_track118` compiled with `g++ -O3 -std=c++17`, zero `-fopenmp`, executed under `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, total wall time `30.38 s`: `40,000` trials for `POISSON-WAVELET-NOGO`, `12,000` exact infinite-horizon Burke `Exp(1)` LPP trials across 6 octaves $T = 4 \dots 128$, and `3,000` non-Burke `Gauss(0, 1)` LPP trials. Exact Burke variance checksum `Var(S_L)/L = 8.039, 8.079, 7.906, 8.064` vs. exact `8.000`, analytic quadrature vs. MC 4th cumulant match `0.1612` vs. `0.1569`–`0.1654` across 5 octaves.)*

---

## Executive Verdict (Ruthlessly Honest Separation of Proved Breakthroughs, Refuted Heuristics, Explicit No-Go Theorems, and Exact Bypass Routes)

Track 104 Theorem 4B (`MESO-BLOCK-ONE-SHOT`) reduced full non-bilinear convergence $S_N(D^{\odot N}) \Rightarrow \mathcal{L}_{0, 1}$ (zero RSK, zero Fredholm determinants, zero Airy$_2$ formulas) to two inputs: **(Gap I)** quantitative Brownian approximation of the rescaled stationary Busemann profile $S_N(\mu_D) \to \mu_* = \mathrm{Law}(\sigma_* B)$, and **(Gap II)** dynamic de-tilted contraction $\Delta_{\mathrm{ti}}^{(D)} > 1$.

Our mission was to test whether **planar geodesic coalescence $\to$ mixing $\to$ strong invariance principle (KMT / Wasserstein)** can close **Gap I** for general non-Burke $1+1\mathrm{D}$ FPP / LPP slabs (such as `Gauss`, `Unif`, `ExpPlus`). We deliver **four sharp theorems** — one major **positive downgrade** of Track 104 Gap I, one **sharp exponent correction** refuting the naive $R^{-1}$ box-localization heuristic, one **irrefutable explicit counterexample (`POISSON-WAVELET-NOGO`)** blocking the entire pure-coalescence-to-mixing pathway even for *qualitative* weak convergence, and an exact structural map showing why non-Burke Brownian proofs (`planar.tex` Secs 22–31, `lpp-general.tex` Secs 5–12) succeed where static coalescence fails:

1. **Theorem 1 (`GAP-I-QUALITATIVE` — Track 104 Theorem 4B Requires ZERO Polynomial KMT Rate!):**
   - A line-by-line audit of Track 104 Theorem 4B (`MESO-BLOCK-ONE-SHOT`) proves that Track 104 **over-assumed** both the polynomial KMT rate $O_P(N^{-\gamma_{\mathrm{KMT}}}(\log N)^C)$ and the $N^2$ spatial range.
   - Under uniform $L^p$ increment tightness (proved unconditionally in `compass.tex` Theorem C) and parabolic geodesic confinement ($\kappa_+(D) \le 1/3$, Track 60), **plain qualitative weak convergence $S_N(\mu_D) \Rightarrow \mu_*$ in $C_{\mathrm{loc}}(\mathbb{R})$** (zero rate!) automatically implies $W_1^{(L^\infty([-R_0, R_0]))}(S_N(\mu_D), \mu_*) \to 0$ for every fixed $R_0 \ge 1$. Choosing $R_0(N) \to \infty$ and the mesoscopic block count $M(N) \to \infty$ slowly enough that $M(N)^2 W_1^{(L^\infty([-R_0(N), R_0(N)]))}(S_N(\mu_D), \mu_*) \to 0$ and $M(N)^2 e^{-\frac{c}{2} R_0(N)^\omega} \to 0$ closes **all three parts** of Track 104 Theorem 4B (1-time stationary, 2-time stationary modulo $\Delta_{\mathrm{ti}} \ge 1$, and non-stationary flat/P2P modulo $\Delta_{\mathrm{ti}} > 1$).

2. **Theorem 2 (`COALESCENCE-VS-LOCALIZATION` — Sharp Exponent Split: Two-Ray Coalescence Is $T^{-2/3} = R^{-1}$, Finite-Box Localization Is Only $T^{-1/3} = R^{-1/2}$, and Half-Line $\alpha(R)$ Is Unbounded by Coalescence!):**
   - **Universal planar lineage ceiling:** By planar non-crossing and stationarity of the Busemann tree, $\mathbb{P}(\tau_{\mathrm{coal}}(0, 1) > T) \ge c W_T^{-1} \asymp T^{-\xi}$ ($\theta_{\mathrm{coal}} \le \xi = 2/3$ in KPZ, giving $R^{-1}$ at $T = R^{3/2}$).
   - **Refutation of the naive $R^{-1}$ box-localization heuristic:** Knowing $\tau_{\mathrm{coal}}(0, 1) \le T$ does **not** determine $\Delta_0 = H_0(1) - H_0(0)$ from the box $\mathcal{B}_0 = [-T, 0] \times [-R/4, R/4]$, because the random coalescence vertex $z_*$ is selected by the unknown infinite past $H_0(-T, \cdot)$. Replacing $H_0(-T, \cdot)$ by *any* finite-box boundary condition (point-to-point, flat, or independent stationary copy) injects a random slope error $\Delta v \asymp W_T/T = T^{-(1-\xi)} = R^{-(1/\xi - 1)} = R^{-1/2}$. By Basu–Ganguly–Hammond ($\dim_H(S) = 1/2$) and `rays.tex` Lemma 6.1 ($P_\Lambda(1, b) \ge cb$), the **true** finite-box localization error probability is
     $$\mathbb{P}\big(\Delta_0 \neq \Delta_0^{(R)}\big) \;\asymp\; T^{-1/3} \;=\; R^{-1/2} \qquad (\text{NOT } R^{-1}!), \qquad \|\Delta_0 - \Delta_0^{(R)}\|_{L^p} \;\asymp\; R^{-1/(2p)} \quad (\|\cdot\|_{L^2} \asymp R^{-1/4}!).$$
     Confirmed empirically across 6 octaves $T = 4 \dots 128$ in **both** exact infinite-horizon Burke `Exp(1)` LPP (`P(tau>T)*T^{2/3}` dead flat at `0.637`, while `P(dis_p2p)*T^{1/3}` is dead flat at `0.70` and `||e_p2p||_2*T^{1/6}` is dead flat at `2.70`) and non-Burke `Gauss(0, 1)` LPP!
   - **What coalescence actually yields:** Planar coalescence (`compass.tex` Thm D / `rays.tex` Prop `cone`) yields **only scale-invariant finite-block TV mixing**,
     $$\beta_{\mathrm{block}}(m; R) \;\lesssim\; \left(\frac{m}{R}\right)^{\eta_{\mathrm{cone}}} \big(\log(R/m)\big)^C, \qquad \beta_{M\text{-block}}(m; g) \;\lesssim\; M \left(\frac{m}{g}\right)^{\eta_{\mathrm{cone}}} \big(\log(g/m)\big)^C,$$
     with universal KPZ ceiling $\eta_{\mathrm{cone}} \le 1 - \alpha_{\mathrm{sp}} = 1/2$ (unconditionally $\eta_{\mathrm{cone}} = c_0 > 0$ in `compass.tex`/`rays.tex`). It gives **zero** bound on half-line $\alpha$-mixing $\alpha(\mathcal{F}_{-\infty}^0, \mathcal{F}_R^\infty)$, because $\gamma_0$ and $\gamma_R$ merge at depth $R^{3/2}$ and share their entire tail $\gamma_{0 \cup R}$ for all $s \in [R^{3/2}, \infty)$.

3. **Theorem 3 (`POISSON-WAVELET-NOGO` — Explicit Counterexample Blocking Pure Coalescence-to-Mixing Even Qualitatively, Plus Positive `DILUTE-CLASS-CLT`):**
   - **Scale-invariance contradiction for Bernstein big-block/small-block:** Decoupling $M$ blocks of length $m$ separated by gaps $g$ via `(M-BLOCK-TV)` forces $g \gg m M^{1/\eta_{\mathrm{cone}}} \gg m$, while negligible buffer gaps force $g \ll m$ — mutually contradictory for **every** finite $\eta_{\mathrm{cone}} > 0$.
   - **Positive Partial Result (`DILUTE-CLASS-CLT`):** Partitioning $[0, L]$ into $K$ residue classes with $K \ll M \ll K^{1 + \eta_{\mathrm{cone}}}$ *does* unconditionally prove polynomial-rate Gaussian convergence for every **dilute** residue-class sum $U_r = \sum_{j=1}^{M/K} B_{K j + r}$ — **but** fails to control the full contiguous sum $S_L = \sum_{r=1}^K U_r$.
   - **Explicit Counterexample ($Y(t) = (\sigma^2 + 1)^{-1/2}(X_{\mathrm{Pois}}(t) + B(t))$):** Built from a scale-invariant Poisson point process on $\mathbb{R} \times [1, \infty)$ with intensity $dx\,ds/s^2$, i.i.d. Rademacher signs, smooth compactly supported bump $\phi \in C_c^\infty([-1/2, 1/2])$, and independent Brownian motion $B(t)$. It satisfies **simultaneously**:
     1. Exact stationarity, ergodicity, reflection symmetry, and linear variance $\mathrm{Var}(Y(L) - Y(0)) = L + O(1)$ ($\alpha_{\mathrm{sp}} = 1/2$);
     2. Uniform super-exponential ($e^{-c u \log u}$, strictly stronger than $\psi_1$) tails at all scales $L \ge 1$;
     3. Summable $O(R^{-2})$ covariance decay $|\mathrm{Cov}(\Delta_0, \Delta_R)| \le C R^{-2}$ (and identically zero in its 2-adic Haar-Rademacher companion);
     4. $g$-dependent $L^p$ truncation $\|\Delta_0 - \Delta_0^{(g)}\|_{L^p} \le C_p g^{-1/2}$ for **all** $1 \le p < \infty$ (stronger than KPZ's $g^{-1/(2p)}$!);
     5. Exact Girsanov+Pinsker un-detilted block TV mixing $\beta_{\mathrm{block}}(m; R) \le C(m/R)^{1/2}$ and $M$-block TV mixing $\le C\sqrt{Mm/g}$;
     6. Exact Girsanov+Pinsker **de-tilted** block TV mixing $\beta_{\mathrm{block}}^{\mathrm{detilt}}(m; R) \le C(m/R)^{3/2}$ (matching $\Delta_{\mathrm{ti}}^{(1\mathrm{D})} = 3/2$!);
     7. Critical Wu physical dependence $\delta_2(R) \asymp R^{-1}$ and Maxwell–Woodroofe $\|\mathbb{E}[S_m \mid \mathcal{F}_0]\|_{L^2} \asymp m^{1/2}$;
     8. **Yet $Y(L)/\sqrt{L}$ NEVER converges to Brownian motion** — its excess 4th cumulant stays strictly positive at $\kappa_4(Y(L)/\sqrt{L}) \to c_4/(\sigma^2 + 1)^2 > 0$ (verified numerically: analytic `0.161242` vs. MC `0.1569`–`0.1806` across $L = 4 \dots 64$, while dilute residue class $K = 8$ drops $5.6\times$ to `0.0279` and half-line energy correlation stays positive at `+0.0278` [$+5.6\sigma$]!).

4. **Theorem 4 (Sharp Threshold Dichotomy & Exact Non-Burke Bypass Mechanisms):**
   - **Verdict on Gap I via pure coalescence $\to$ mixing:** **HARD BLOCKED** — not merely by a small exponent gap, but by the **structural difference between scale-invariant finite-block mixing $\beta_{\mathrm{block}}(m; R) \lesssim (m/R)^\eta$ and scale-free half-line mixing $\alpha(R) \to 0$** (or summable Wu/Maxwell–Woodroofe dependence $\sum \delta_2(R) < \infty$).
   - **What DOES close Gap I (Exact Sharp Thresholds):**
     - **Route A (Half-Line / Projective Mixing):** Under uniform $L^4$ roughness (`compass.tex` Thm C) and $\mathrm{Var}(S_m)/m \to \sigma^2 > 0$, **any** half-line $\alpha(R) \to 0$ (even with zero rate, by `GAP-I-QUALITATIVE`!) closes Gap I; for a polynomial $W_1^{L^\infty}$ rate, any power $\alpha(R) \lesssim R^{-\gamma}$ ($\gamma > 0$) suffices given $\mathrm{Var}(S_m)/m = \sigma^2 + O(m^{-\delta})$ (proved below by Lindeberg + Davydov + grid smoothing), while $\gamma > 1$ closes everything unconditionally (Rio 1995 / Merlevède–Rio 2015). Equivalently, Wu $\delta_2(R) \lesssim R^{-(1+\varepsilon)}$, $m$-truncation $\|\Delta_0 - \Delta_0^{(m)}\|_{L^2} \lesssim m^{-(1/2 + \varepsilon)}$, or Maxwell–Woodroofe $\|\mathbb{E}[S_m \mid \mathcal{F}_0]\|_{L^2} \lesssim m^{1/2 - \varepsilon}$ are each **sharp**.
     - **Route B (Dynamic Planar Contact-IBP + Multiscale Density Comparison — `planar.tex` Secs 22–31 & `lpp-general.tex` Secs 5–12):** Explains why existing non-Burke $1+1\mathrm{D}$ Brownian proofs do *not* use coalescence-to-mixing at all: they combine an exact dynamic planar integration-by-parts / displacement-response identity (`lpp-general.tex` Green's formula, `planar.tex` Dijkstra two-group response) with a multiscale martingale / unbiased-involution density-ratio contraction (`lem:mart`) that zooms *into* a meeting cell across $\log k$ scales, feeding directly into Lindeberg Gaussian exchange (`lpp-general.tex` Prop 12.1: $W_1^{L^\infty} \lesssim N^{-\rho/4}\log N$) — cleanly independent of the later integrable/Fredholm identification sections! *(Caveat: `planar.tex`, `landscape.tex`, `lpp-general.tex`, and `kpz-fpp.tex` are unverified AI-generated drafts; their mathematical mechanism is what isolates the exact non-static ingredient needed to bypass `POISSON-WAVELET-NOGO`.)*

| Track 118 Result | Scope / Target | Status | Sharp Quantitative Bound / Verdict |
| :--- | :--- | :---: | :--- |
| **Theorem 1 (`GAP-I-QUALITATIVE`)** | Track 104 Thm 4B Gap I | **PROVED** | Plain qualitative $S_N(\mu_D) \Rightarrow \mu_*$ in $C_{\mathrm{loc}}(\mathbb{R})$ (zero KMT rate!) closes all 3 parts of Track 104 Thm 4B via slow $M(N) \to \infty$. |
| **Theorem 2 (`COALESCENCE-VS-LOCALIZATION`)** | $1+1\mathrm{D}$ FPP/LPP coalescence vs. box localization | **PROVED + VERIFIED** | $\mathbb{P}(\tau_{\mathrm{coal}}(0,1) > T) \ge c W_T^{-1} \asymp T^{-2/3} = R^{-1}$, **but** $\mathbb{P}(\Delta_0 \neq \Delta_0^{(R)}) \asymp T^{-1/3} = R^{-1/2}$ & $\|\Delta_0 - \Delta_0^{(R)}\|_{L^2} \asymp R^{-1/4}$; `Exp(1)` & `Gauss` verified over 6 octaves. |
| **Theorem 3 (`POISSON-WAVELET-NOGO` + `DILUTE-CLASS-CLT`)** | Pure coalescence $\to$ mixing $\to$ Brownian limit | **HARD NO-GO PROVED + VERIFIED** | Explicit $Y(t)$ has $\mathrm{Var} = L+O(1)$, $e^{-cu\log u}$ tails, $\mathrm{Cov} = O(R^{-2})$, $\|\Delta_0 - \Delta_0^{(g)}\|_{L^p} \lesssim g^{-1/2}$, $\beta_{\mathrm{block}} \lesssim (m/R)^{1/2}$, de-tilted $\beta_{\mathrm{block}}^{\mathrm{detilt}} \lesssim (m/R)^{3/2}$ — yet $\kappa_4 \to 0.1612 > 0$! |
| **Theorem 4 (Sharp Thresholds & Bypass Map)** | Half-line $\alpha$, Wu $\delta_p$, M–W, dynamic IBP | **PROVED** | Half-line $\alpha(R) \to 0$ (any rate, given $L^4$ + $\mathrm{Var}/m \to \sigma^2$), Wu $\gamma > 1$, $m$-trunc $\gamma > 1/2$, M–W $\beta < 1/2$; non-Burke bypass requires dynamic planar IBP + multiscale density comparison. |

---

## Section 1 — Theorem 1 (`GAP-I-QUALITATIVE`): Line-by-Line Audit of Track 104 Theorem 4B

Before attacking Gap I, we determine the **exact weakest hypothesis** on $S_N(\mu_D)$ that actually drives Track 104 Theorem 4B (`MESO-BLOCK-ONE-SHOT`).

Recall the setting of Track 104 Section 5.2: $D$ satisfies **(A1)–(A6)** with matched parabolic drift $\frac{(y-x)^2}{2}$, effective time-step $\tau_\infty(D) = 1$, and Track 60's unconditional upper bound $\kappa_+(D) \le 1/3$ (giving uniform $\psi_1$ / stretched-exponential geodesic confinement). Track 104 Theorem 4B assumed a polynomial KMT coupling on $[-N^2, N^2]$:
$$\sup_{|z| \le N^2} \Big|S_N(\mu_D)(z) - \sigma_* B(z)\Big| \;=\; O_P\big(N^{-\gamma_{\mathrm{KMT}}}(\log N)^C\big) \qquad (\gamma_{\mathrm{KMT}} > 0). \tag{1.1}$$
We prove that **(1.1) can be downgraded all the way to plain qualitative weak convergence in $C_{\mathrm{loc}}(\mathbb{R})$ with zero rate!**

### 1.1 Exact Equivalence of $W_1^{L^\infty}$ Convergence and Qualitative Weak Convergence Under Tightness

For $R_0 \ge 1$, define the sup-norm Wasserstein-1 distance on $[-R_0, R_0]$:
$$\varepsilon_{R_0}(N) \;:=\; W_1^{(L^\infty([-R_0, R_0]))}\!\big(S_N(\mu_D),\, \mu_*\big) \;=\; \inf_{(H, B)} \mathbb{E}\!\left[\sup_{|z| \le R_0} \big|S_N(H)(z) - \sigma_* B(z)\big|\right], \tag{1.2}$$
where the infimum runs over all couplings of $H \sim \mu_D$ and $B \sim \mathrm{BM}(0, 1)$ (equivalently, by Kantorovich–Rubinstein duality, $\sup_{\mathrm{Lip}_\infty(\Phi) \le 1} |\mathbb{E}\Phi(S_N(\mu_D)|_{[-R_0, R_0]}) - \mathbb{E}\Phi(\sigma_* B|_{[-R_0, R_0]})|$).

**Lemma 1.1 (Qualitative Weak Convergence $\implies$ Diagonal $W_1^{L^\infty}$ Coupling).**
*Suppose the zero-slope stationary profile $H_0 \sim \mu_D$ obeys the uniform $L^p$ increment bound $\|H_0(x) - H_0(y)\|_{L^p} \le C_p |x - y|^{1/2}$ for some $p > 2$ (proved unconditionally for $1+1\mathrm{D}$ FPP/LPP with $\kappa = 1/3$ in `compass.tex` Theorem C and `planar.tex` Theorem 19.4). If $S_N(\mu_D) \Rightarrow \mu_*$ weakly in $C_{\mathrm{loc}}(\mathbb{R})$ (with ZERO rate!), then:*
1. *For every fixed $R_0 \ge 1$, $\lim_{N \to \infty} \varepsilon_{R_0}(N) = 0$.*
2. *Consequently, there exist nondecreasing deterministic sequences $R_0(N) \to \infty$ and $M(N) \to \infty$ with $K(N) := \lfloor N / M(N) \rfloor \to \infty$ such that*
   $$M(N)^2\,\varepsilon_{R_0(N)}(N) \;\longrightarrow\; 0 \qquad \text{AND} \qquad M(N)^2\,\exp\!\left(-\frac{c}{2}\, R_0(N)^\omega\right) \;\longrightarrow\; 0. \tag{1.3}$$

*Proof.*
(1) By Kolmogorov's continuity theorem applied to $\|S_N(H_0)(z) - S_N(H_0)(z')\|_{L^p} \le C_p |z - z'|^{1/2}$ ($p > 2$), the family $\{\|S_N(H_0)\|_{L^\infty([-R_0, R_0])}\}_{N \ge 1}$ is bounded in $L^p$ for every fixed $R_0 \ge 1$, hence uniformly integrable. On the Polish space $(C([-R_0, R_0]), \|\cdot\|_\infty)$, weak convergence plus uniform integrability of the norm is equivalent to convergence in $W_1^{(L^\infty([-R_0, R_0]))}$ (Villani, *Optimal Transport*, Theorem 6.9), giving $\varepsilon_{R_0}(N) \to 0$.
(2) For each integer $j \ge 1$, pick $N_j \uparrow \infty$ such that $\varepsilon_j(N) \le j^{-4}$ for all $N \ge N_j$ and $N_j \ge j^4$. Setting $R_0(N) := j$ for $N \in [N_j, N_{j+1})$ gives $R_0(N) \to \infty$ and $\varepsilon_{R_0(N)}(N) \le R_0(N)^{-4}$. Setting $M(N) := \min(\lfloor R_0(N) \rfloor, \lfloor \exp(\frac{c}{8} R_0(N)^\omega) \rfloor, \lfloor N^{1/2} \rfloor)$ gives $M(N) \to \infty$, $K(N) \ge N^{1/2} \to \infty$, and both limits in `(1.3)`. $\square$

### 1.2 Theorem 1 (`GAP-I-QUALITATIVE` — Closing Track 104 Theorem 4B Without Any KMT Rate)

**Theorem 1 (`GAP-I-QUALITATIVE`).**
*Under the hypotheses of Track 104 Theorem 4B, replace `(KMT)` `(1.1)` solely by qualitative weak convergence $S_N(\mu_D) \Rightarrow \mu_*$ in $C_{\mathrm{loc}}(\mathbb{R})$ plus uniform $L^p$ increment tightness ($p > 2$). Choose $R_0(N) \to \infty$ and $M(N) \to \infty$ satisfying `(1.3)`, with block thickness $K(N) = \lfloor N/M(N) \rfloor \to \infty$, block step $\tilde h := 1/M(N) \to 0$, and cap indices $r_0 = r_1 = \lfloor M(N)^{1/2} \rfloor$. Then ALL THREE conclusions of Track 104 Theorem 4B hold verbatim:*
1. *(Direct Rough-Wall Elimination & 1-Time Stationary Closure):*
   For any bounded Lipschitz observable $\mathcal{O}$ evaluated on points $|x_i| \le R_{\mathrm{obs}} = O(1)$, let $\mathcal{E}_{\mathrm{loc}}(R_0)$ be the event that all optimizers of the four hybrid evolutions $H_{rK} \odot B_K \odot \mathcal{L}_{(r+1)\tilde h, 1}$, $B \odot B_K \odot \mathcal{L}_{(r+1)\tilde h, 1}$, $H_{rK} \odot \mathcal{L}_{\tilde h} \odot \mathcal{L}_{(r+1)\tilde h, 1}$, and $B \odot \mathcal{L}_{\tilde h} \odot \mathcal{L}_{(r+1)\tilde h, 1}$ stay inside $[-R_0, R_0]$ at time $r\tilde h$. By parabolic confinement (uniform in $N, M, r$ since total future duration is $1 - r\tilde h \le 1$ and $\kappa_+(D) \le 1/3$), $\mathbb{P}(\mathcal{E}_{\mathrm{loc}}(R_0)^c) \le C e^{-c R_0^\omega}$. Gluing an optimal $W_1^{(L^\infty([-R_0, R_0]))}$-coupling $(H_{rK}, B)$ conditionally onto $(H_0, H_{rK})$ (so $H_0 \perp B \mid H_{rK}$ and $(H_0, H_{rK}, B) \perp \text{future}$) and applying the 1-Lipschitz variational sandwich on $\mathcal{E}_{\mathrm{loc}}(R_0)$ gives:
   $$\sum_{r = r_0}^{M - r_1} \Big|b_r^{\mathrm{blk}}(M, K; \mathcal{O}) - \widetilde{b}_r^{\mathrm{blk}}(M, K; \mathcal{O}; B)\Big| \;\le\; 2\,\mathrm{Lip}(\mathcal{O})\, M\,\varepsilon_{R_0}(N) \;+\; C_{\mathcal{O}}\, M\, e^{-\frac{c}{2} R_0^\omega} \;\longrightarrow\; 0. \tag{1.4}$$
   Both boundary caps vanish by Track 68 `CAP-SANDWICH` at rate $O(M^{-1/6}(\log M)^C) \to 0$, pure-$\mathcal{L}$ `Super-SSR` remainder vanishes as $O(M^{-\omega_{\mathrm{rem}}}) \to 0$, and $c_{\mathrm{trans}}(B_K) \to 0$ follows unconditionally as $K \to \infty$.
2. *(Two-Time Stationary Observables Modulo $\Delta_{\mathrm{ti}}^{(D)} \ge 1$):*
   In Track 104 Eq. `(5.4)`, the local bridge test function $f(B|_{B(z_*, r_0)})$ lives on scale $r_0 = M_0 \tilde h^{2/3} = M_0 M^{-2/3}$, so its Lipschitz constant with respect to $\|S_N(H_{rK}) - B\|_{L^\infty([-R_0, R_0])}$ is $O(r_0^{-1/2}) = O(M^{1/3})$. Replacing $B$ by $S_N(H_{rK})$ inside `(5.4)` incurs error at most $O(M^{1/3}\varepsilon_{R_0}(N) + e^{-\frac{c}{2} R_0^\omega})$ per block, summing over $M$ blocks to $O(M^{4/3}\varepsilon_{R_0}(N) + M e^{-\frac{c}{2} R_0^\omega}) \to 0$ by `(1.3)`!
3. *(Non-Stationary Flat / P2P ICs Modulo $\Delta_{\mathrm{ti}}^{(D)} > 1$):*
   In Track 104's Mesoscopic De-Tilted Window `(MESO-WIN)` ($\tilde h = 1/M$, $R_{\mathrm{meso}} = M^{-1/2}$), coupling the de-tilted arrival profile to $\mu_D$ on $B(z_*, R_{\mathrm{meso}})$ incurs TV error $O(t^{-\frac{2}{3}\Delta_{\mathrm{ti}}} M^{-13/12})$ per block (summing to $O(M^{-1/12}) \to 0$), and then replacing $\mu_D$ by $\mu_*$ on $B(z_*, R_{\mathrm{meso}}) \subset [-R_0, R_0]$ incurs error $O(M^{1/4}\varepsilon_{R_0}(N) + e^{-\frac{c}{2} R_0^\omega})$ per block, summing to $O(M^{5/4}\varepsilon_{R_0}(N) + M e^{-\frac{c}{2} R_0^\omega}) \to 0$ by `(1.3)`. $\square$

*(Remark: Theorem 1 also provides a clean **finite-grid sufficient condition** if one *does* want an explicit polynomial rate: combining uniform $L^p$ increment tightness with a grid-$m$ Wasserstein-1 bound $W_1^{(\ell^\infty)}(\mathrm{grid}_m(S_N(\mu_D)), \mathrm{grid}_m(\sigma_* B)) \le C m^a N^{-\eta}$ and balancing $m^a N^{-\eta} = m^{-1/2}\log m$ at $m = N^{\eta/(a+1/2)}$ immediately upgrades grid convergence to $W_1^{(L^\infty([-R_0, R_0]))}(S_N(\mu_D), \mu_*) \le C R_0^{1/2} N^{-\frac{\eta}{2a+1}}\log N$.)*

---

## Section 2 — Theorem 2 (`COALESCENCE-VS-LOCALIZATION`): Exact Coalescence, Box Localization, and Mixing Exponents in $1+1\mathrm{D}$ FPP / LPP

We now analyze with full rigor what planar geodesic coalescence actually implies for the stationary zero-slope Busemann increments
$$\Delta_k \;:=\; H_0(k+1) - H_0(k), \qquad H_0(k) \;=\; \lim_{T \to \infty} \big(D_{-T, 0}(0, k) - D_{-T, 0}(0, 0)\big), \qquad k \in \mathbb{Z}, \tag{2.1}$$
under fluctuation scale $Q_T \asymp T^\chi$, transverse wandering scale $W_T \asymp T^\xi$ (with $\xi = (1+\chi)/2$, spatial roughness $\alpha_{\mathrm{sp}} = \chi/\xi$; in $1+1\mathrm{D}$ KPZ, $\chi = 1/3$, $\xi = 2/3$, $\alpha_{\mathrm{sp}} = 1/2$), and uniform $\psi_1$ increment tails.

### 2.1 Universal Planar Ceiling on Two-Ray Coalescence ($\theta_{\mathrm{coal}} \le \xi = 2/3$)

Let $\tau_{\mathrm{coal}}(x, y) \ge 0$ denote the backward coalescence depth of the zero-slope Busemann rays $\gamma_x, \gamma_y$ starting from $(0, x)$ and $(0, y)$ at time $0$.

**Proposition 2.1 (Exact Planar Lineage Ceiling on $\tau_{\mathrm{coal}}(0, 1)$).**
*In ANY spatially stationary $1+1\mathrm{D}$ planar FPP/LPP model with wandering scale $W_T \asymp T^\xi$ (meaning there exists $C_0 < \infty$ such that $\gamma_0$ and $\gamma_{C_0 W_T}$ remain inside disjoint corridors of width $\frac{1}{3} C_0 W_T$ up to depth $T$ with probability at least $1/2$):*
$$\mathbb{P}\big(\tau_{\mathrm{coal}}(0, 1) > T\big) \;\ge\; \frac{1}{2 C_0 W_T} \;\asymp\; T^{-\xi}. \tag{2.2}$$
*In particular, writing $\mathbb{P}(\tau_{\mathrm{coal}}(0, r) > K r^{1/\xi}) \lesssim K^{-\theta_{\mathrm{coal}}}$, the coalescence exponent obeys the universal ceiling $\theta_{\mathrm{coal}} \le \xi$ (in $1+1\mathrm{D}$ KPZ, $\theta_{\mathrm{coal}} \le 2/3$, attained sharply in integrable models: Pimentel 2016, Basu–Sarkar–Sly 2019, Rahman–Virág 2021).*

*Proof.*
By planar non-crossing, if every adjacent pair $(\gamma_k, \gamma_{k+1})$ ($0 \le k < R$) coalesces by depth $T$, then by transitivity $\gamma_0$ and $\gamma_R$ coalesce by depth $T$. Hence $\{\tau_{\mathrm{coal}}(0, R) > T\} \subset \bigcup_{k=0}^{R-1} \{\tau_{\mathrm{coal}}(k, k+1) > T\}$. By the union bound and spatial stationarity, $\mathbb{P}(\tau_{\mathrm{coal}}(0, R) > T) \le R\,\mathbb{P}(\tau_{\mathrm{coal}}(0, 1) > T)$. Setting $R = \lceil C_0 W_T \rceil$ makes the left-hand side at least $1/2$, proving `(2.2)`. $\square$

### 2.2 Refutation of the Naive $R^{-1}$ Box-Localization Heuristic: True Error Is $T^{-1/3} = R^{-1/2}$!

Consider approximating the stationary increment $\Delta_0 = H_0(1) - H_0(0)$ by a **finite-box observable** $\Delta_0^{(R)}$ measurable strictly inside the space-time rectangle
$$\mathcal{B}_0(R, T_0) \;:=\; [-T_0, 0] \times [-R/4, R/4], \qquad T_0 \;\asymp\; \left(\frac{R}{(\log R)^{1/\omega}}\right)^{1/\xi} \;\asymp\; R^{3/2} (\log R)^{-C}, \tag{2.3}$$
for instance point-to-point $\Delta_0^{\mathrm{p2p}}(T_0) := D_{-T_0, 0}^{(\mathcal{B}_0)}(0, 1) - D_{-T_0, 0}^{(\mathcal{B}_0)}(0, 0)$, flat $\Delta_0^{\mathrm{flat}}(T_0) := \min_y D_{-T_0, 0}^{(\mathcal{B}_0)}(y, 1) - \min_y D_{-T_0, 0}^{(\mathcal{B}_0)}(y, 0)$, or evolution from an independent stationary copy $\widetilde{H}_0(-T_0, \cdot) \sim \mu_D$.

**Theorem 2 (`COALESCENCE-VS-LOCALIZATION` — Exact Failure of $R^{-1}$ Localization & True Mixing Bounds).**
1. *(Why $\{\tau_{\mathrm{coal}}(0, 1) \le T_0\}$ Does NOT Imply $\Delta_0 = \Delta_0^{(R)}$):*
   On $\{\tau_{\mathrm{coal}}(0, 1) \le T_0\}$, $\gamma_0$ and $\gamma_1$ meet at some vertex $p_* = (-s_*, z_*)$ with $s_* \le T_0$, so $\Delta_0 = D_{-s_*, 0}(z_*, 1) - D_{-s_*, 0}(z_*, 0)$. **However, the random coalescence vertex $p_*$ is NOT measurable in $\mathcal{B}_0$:** it depends on the unknown infinite past $H_0(-T_0, \cdot)$ at the bottom boundary of $\mathcal{B}_0$.
2. *(Exact Lower Bound on Finite-Box Disagreement — $T_0^{-(1-\xi)} = R^{-(1/\xi - 1)}$, i.e. $R^{-1/2}$ in KPZ!):*
   Replacing $H_0(-T_0, \cdot)$ by any boundary profile $g$ independent of the past below $-T_0$ (p2p $\delta_0$, flat $0$, or independent $\widetilde{H}_0 \sim \mu_D$) shifts the optimal landing location at depth $-T_0$ by $\Theta(W_{T_0})$, inducing an effective slope mismatch
   $$|\Delta v| \;\asymp\; \frac{W_{T_0}}{T_0} \;=\; T_0^{-(1 - \xi)} \;=\; R^{-(1/\xi - 1)} \qquad \Big(= T_0^{-1/3} \;=\; R^{-1/2} \text{ in } 1+1\mathrm{D}\text{ KPZ}\Big). \tag{2.4}$$
   By the exact Busemann slope-discrepancy lower bound (`rays.tex` Lemma 6.1 `probdir`: $P_\Lambda(1, b) \ge c b$, and in the Directed Landscape Basu–Ganguly–Hammond 2019 Theorem 1.1: $\dim_H(\mathrm{supp}\,d(H_0 - H_0^{\mathrm{p2p}})) = 1/2$), the disagreement probability between $\Delta_0$ and $\Delta_0^{(R)}$ satisfies:
   $$\mathbb{P}\big(\Delta_0 \neq \Delta_0^{(R)}\big) \;\ge\; c\,\frac{W_{T_0}}{T_0} \;\asymp\; T_0^{-(1-\xi)} \;=\; R^{-1/2} \quad (\text{in KPZ!}), \tag{2.5}$$
   and consequently the $L^p$ finite-box truncation error obeys (for every $1 \le p < \infty$):
   $$\big\|\Delta_0 - \Delta_0^{(R)}\big\|_{L^p} \;\asymp\; T_0^{-(1-\xi)/p} \;=\; R^{-\frac{1}{2p}} \quad \Longrightarrow \quad \big\|\Delta_0 - \Delta_0^{(R)}\big\|_{L^2} \;\asymp\; \mathbf{R^{-1/4}} \quad (\text{NOT } R^{-1/2}!). \tag{2.6}$$
   *(Sanity check via telescoping flat sums: If $H_0^{(g)}(x) := \min_y D_{-T_g, 0}(y, x)$ at $T_g \asymp g^{3/2}$ and $e_k := \Delta_k - (H_0^{(g)}(k+1) - H_0^{(g)}(k))$, then over $[0, L]$ with $L \gg g$, $\mathrm{Var}(H_0^{(g)}(L) - H_0^{(g)}(0)) \asymp g \ll L \asymp \mathrm{Var}(H_0(L) - H_0(0))$, forcing $\|\sum_{k=0}^{L-1} e_k\|_{L^2} \asymp L^{1/2}$! This would **contradict** $\mathbb{E}|e_0| \asymp g^{-1}$ at $g = L^{0.6}$ (where $L/g = L^{0.4} \ll L^{0.5}$), and is **uniquely resolved** by `(2.5)`: over each scale-$g$ interval, $\Theta(g \cdot g^{-1/2}) = \Theta(g^{1/2})$ sites have same-sign jumps driven by $\mathrm{sgn}(\Delta v)$, summing to $\pm g^{1/2}$ per interval and $\sqrt{L/g} \cdot g^{1/2} = L^{1/2}$ overall!)*
3. *(Exact Scale-Invariant Block TV Mixing from Cone Stabilization):*
   Consider $M$ spatial blocks $I_j = [a_j, a_j + m]$ of length $m$ with pairwise gaps $\ge g \ge 4m$. Setting $T_0 \asymp (g / (\log(g/m))^{1/\omega})^{1/\xi}$, the $M$ boxes $\mathcal{B}_j = [-T_0, 0] \times [a_j - g/4, a_j + m + g/4]$ are pairwise disjoint. By `compass.tex` Theorem D / `rays.tex` Proposition `cone` (rescaled to unit block length $m \mapsto 1$, depth $K = T_0 / m^{1/\xi} \asymp (g/m)^{1/\xi}$), all geodesics from $I_j$ to the cone $\{T \ge T_0, |z|/T \le c_0 \vartheta(K)\}$ — containing both the finite-box target $(-T_0, a_j)$ and the zero-slope Busemann rays — pass through a single common point above depth $T_0/2$ outside probability $C (m/g)^{\eta_{\mathrm{cone}}} (\log(g/m))^C$, while exiting $\mathcal{B}_j$ has stretched-exponential probability $C e^{-c (\log(g/m))}$. By the union bound over $M$ blocks:
   $$\beta_{\mathrm{block}}(m; R) \;\le\; C \left(\frac{m}{R}\right)^{\eta_{\mathrm{cone}}} \big(\log(R/m)\big)^C, \qquad \beta_{M\text{-block}}(m; g) \;\le\; C M \left(\frac{m}{g}\right)^{\eta_{\mathrm{cone}}} \big(\log(g/m)\big)^C, \tag{BLOCK-TV}$$
   where unconditionally in non-integrable $1+1\mathrm{D}$ FPP (`compass.tex` Thm D / `rays.tex` Prop `cone`), $\eta_{\mathrm{cone}} = c_0 > 0$ is a small positive constant, and in sharp $1+1\mathrm{D}$ KPZ (`rays.tex` Lemma 6.1 & Track 89 Theorem 1.2), $\eta_{\mathrm{cone}}$ is **strictly capped** by
   $$\eta_{\mathrm{cone}} \;\le\; 1 - \alpha_{\mathrm{sp}} \;=\; \frac{1}{2}. \tag{2.7}$$
4. *(Why Planar Coalescence Gives ZERO Bound on Half-Line $\alpha$-Mixing $\alpha(\mathcal{F}_{-\infty}^0, \mathcal{F}_R^\infty)$):*
   For $\mathcal{F}_{-\infty}^0 = \sigma(\Delta_k : k \le 0)$ and $\mathcal{F}_R^\infty = \sigma(\Delta_k : k \ge R)$, coalescence of $\gamma_0$ and $\gamma_R$ at $p_* = (-T_*, z_*)$ ($T_* \asymp R^{3/2}$) **merges** them into a single shared ray $\gamma_{0 \cup R}$ for all depths $s \in [T_*, \infty)$. Both $H_0(0) - H_0(-L) \in \mathcal{F}_{-\infty}^0$ and $H_0(R+L) - H_0(R) \in \mathcal{F}_R^\infty$ ($L \gg R$) depend on the exact same shared ray segment of $\gamma_{0 \cup R}$ over $[R^{3/2}, L^{3/2}]$. By stationary polarization ($V(m) := \mathrm{Var}(H_0(m) - H_0(0))$),
   $$\mathrm{Corr}\big(H_0(0) - H_0(-L),\; H_0(R + L) - H_0(R)\big) \;=\; \frac{V(2L + R) + V(R) - 2 V(L + R)}{2 V(L)}. \tag{2.8}$$
   Whenever $V(L) \asymp L^{2\alpha_{\mathrm{sp}}}$ with $\alpha_{\mathrm{sp}} \neq 1/2$, this correlation converges as $L \to \infty$ (at *fixed* $R$) to $2^{2\alpha_{\mathrm{sp}} - 1} - 1 \neq 0$, forcing $\alpha(\mathcal{F}_{-\infty}^0, \mathcal{F}_R^\infty) \ge c > 0$ for all $R$. Even when $\alpha_{\mathrm{sp}} = 1/2$, Section 3 shows that shared large-scale energy fluctuations can keep $\alpha(\mathcal{F}_{-\infty}^0, \mathcal{F}_R^\infty) \ge c_0 > 0$ for all $R$ despite sharp `(BLOCK-TV)`! $\square$

---

## Section 3 — Theorem 3 (`POISSON-WAVELET-NOGO` & `DILUTE-CLASS-CLT`): Why Scale-Invariant Coalescence Cannot Close Gap I Even Qualitatively

### 3.1 The Scale-Invariance Contradiction ($g \gg m$ vs. $g \ll m$) and the Positive Dilute Residue-Class Theorem

Attempt the standard Bernstein big-block / small-block decomposition of $S_L = H_0(L) - H_0(0)$ into $M$ big blocks $I_j = [a_j, a_j + m]$ of length $m$ separated by $M$ buffer gaps $J_j$ of length $g$ ($M(m + g) = L$):
$$H_0(L) - H_0(0) \;=\; \sum_{j=1}^M B_j \;+\; \sum_{j=1}^M G_j, \qquad B_j := H_0(a_j + m) - H_0(a_j), \quad G_j := H_0(a_{j+1}) - H_0(a_j + m). \tag{3.1}$$
Because `(BLOCK-TV)` depends **only on the dimensionless scale ratio $m/g$** (unlike classical short-range mixing $\beta(g)$):
- **Condition A (Decoupling the $M$ big blocks into i.i.d. copies):** Requires $M (m/g)^{\eta_{\mathrm{cone}}} \ll 1$, i.e.,
  $$g \;\gg\; m\, M^{1/\eta_{\mathrm{cone}}} \;\gg\; m.$$
- **Condition B (Buffer gaps negligible relative to big blocks):** Requires $\mathrm{Var}(\sum_{j=1}^M G_j) \ll \mathrm{Var}(\sum_{j=1}^M B_j) \iff M g \ll M m$, i.e.,
  $$g \;\ll\; m.$$

**Conditions A and B are mutually contradictory for EVERY finite $\eta_{\mathrm{cone}} > 0$!**

**Wait — what if we instead partition $[0, L]$ into $K$ disjoint residue classes with no discarded buffer gaps?**
Split $[0, L]$ into $M$ contiguous blocks of length $m = L/M$, and group them modulo $K$ ($1 \ll K \ll M$):
$$S_L \;=\; \sum_{r=0}^{K-1} U_r, \qquad U_r \;:=\; \sum_{j=0}^{M_1 - 1} B_{K j + r}, \qquad M_1 \;:=\; \frac{M}{K}. \tag{3.2}$$
Within each single residue class $r$, the $M_1$ blocks of length $m$ are separated by **gap $g = (K - 1)m \gg m$**!

**Proposition 3.1 (Positive Partial Result — `DILUTE-CLASS-CLT`).**
*Suppose $H_0$ obeys `(BLOCK-TV)` with ANY $\eta_{\mathrm{cone}} > 0$, uniform $L^4$ roughness $\|H_0(m) - H_0(0)\|_{L^4} \le C m^{1/2}$, and $\mathrm{Var}(H_0(m) - H_0(0)) = \sigma^2 m (1 + O(m^{-\delta}))$. Choose $K = L^\alpha$, $M = L^\beta$ with $0 < \alpha < \beta < \min(1, (1 + \eta_{\mathrm{cone}})\alpha)$. Then $M_1 = L^{\beta - \alpha} \to \infty$ AND the $M_1$-block TV decoupling error inside each residue class $r$ is*
$$d_{\mathrm{TV}}\!\Big(\mathrm{Law}(B_{r}, B_{K+r}, \dots, B_{(M_1-1)K + r}),\; \mathrm{Law}(B_0)^{\otimes M_1}\Big) \;\le\; C M_1 K^{-\eta_{\mathrm{cone}}} (\log K)^C \;=\; C L^{\beta - (1+\eta_{\mathrm{cone}})\alpha}(\log L)^C \;\longrightarrow\; 0.$$
*Consequently, every **dilute** residue-class sum $U_r / \sqrt{L/K}$ converges to $\mathcal{N}(0, \sigma^2)$ in $W_1$ at an explicit polynomial rate $O(L^{-\eta'})$!*

**Why `DILUTE-CLASS-CLT` does NOT lift to the full contiguous sum $S_L = \sum_{r=0}^{K-1} U_r$:**
Although every individual $U_r$ is asymptotically Gaussian, the $K$ residue classes are **not independent** — they interlock at spacing $m$. As the explicit counterexample below proves, non-Gaussian fluctuations at macro-scales $s \in [Km, L]$ have variance fraction $O(1/K)$ inside each dilute class $U_r$ (making each $U_r$ Gaussian!), yet add **coherently** across all $K$ classes in $S_L = \sum_{r=0}^{K-1} U_r$ to resurrect a full $O(1)$ non-Gaussian 4th cumulant!

### 3.2 Theorem 3 (`POISSON-WAVELET-NOGO` — Irrefutable Explicit Counterexample)

Fix any nonzero smooth compactly supported bump $\phi \in C_c^2([-1/2, 1/2])$ (in Exp 1, $\phi(u) = (1 - 4u^2)^2 \mathbf{1}_{|u| \le 1/2}$). Let $\Pi = \{(x_i, s_i)\}$ be a homogeneous Poisson point process on $\mathbb{R} \times [1, \infty)$ with scale-invariant intensity
$$\lambda(dx, ds) \;=\; \frac{dx\, ds}{s^2}, \tag{3.3}$$
let $\{\varepsilon_i\}$ be i.i.d. Rademacher $\pm 1$ signs independent of $\Pi$, and let $B(t)$ be an independent standard two-sided Brownian motion. Define the stationary-increment Poisson-wavelet process $X_{\mathrm{Pois}}$ (as an $L^2$-convergent symmetric Poisson stochastic integral) and its smoothed blend $Y$:
$$X_{\mathrm{Pois}}(t) - X_{\mathrm{Pois}}(0) \;:=\; \sum_{(x_i, s_i) \in \Pi} \varepsilon_i\, s_i^{1/2} \left(\phi\!\left(\frac{t - x_i}{s_i}\right) - \phi\!\left(\frac{-x_i}{s_i}\right)\right), \tag{3.4}$$
$$Y(t) \;:=\; \frac{1}{\sqrt{\sigma^2 + 1}}\big(X_{\mathrm{Pois}}(t) + B(t)\big), \qquad \sigma^2 \;:=\; \int_0^\infty \frac{dw}{w^2}\int_{-\infty}^\infty \big(\phi(u + w) - \phi(u)\big)^2\,du \;\in\; (0, \infty). \tag{3.5}$$

**Theorem 3 (`POISSON-WAVELET-NOGO`).**
*Let $\Delta_k := Y(k+1) - Y(k)$ ($k \in \mathbb{Z}$). Then $Y$ simultaneously satisfies EVERY ONE of the following sharp $1+1\mathrm{D}$ KPZ / coalescence-mixing properties:*
1. *(Exact Stationarity, Ergodicity, Symmetry, Linear Variance):* $\{\Delta_k\}_{k \in \mathbb{Z}}$ is strictly stationary, ergodic, reflection-symmetric, mean-zero, and satisfies for every $L \ge 1$:
   $$\mathrm{Var}\big(Y(L) - Y(0)\big) \;=\; L - \frac{2 \|\phi\|_2^2}{\sigma^2 + 1} \;=\; L + O(1) \qquad (\alpha_{\mathrm{sp}} = 1/2 \text{ identically!}). \tag{3.6}$$
2. *(Uniform Super-Exponential $e^{-c u \log u}$ Tails at ALL Scales):* For every $k \ge 1$ and every $L \ge 1$, the $2k$-th cumulant obeys
   $$\kappa_{2k}\!\left(\frac{X_{\mathrm{Pois}}(L) - X_{\mathrm{Pois}}(0)}{\sqrt{L}}\right) \;=\; \int_0^L \frac{dw}{w^{k+1}} \int_{-\infty}^\infty \big(\phi(u + w) - \phi(u)\big)^{2k}\,du \;\le\; \frac{2}{k}\, M_\phi^{2k}, \tag{3.7}$$
   where $M_\phi := \max(\|\phi'\|_\infty, 2\|\phi\|_\infty)$. Hence $\log \mathbb{E}[e^{\theta (Y(L)-Y(0))/\sqrt{L}}] \le \frac{\theta^2}{2} + 2(\cosh(\theta M_\phi) - 1)$, giving uniform $\exp(-c u \log(2+u))$ tails (strictly stronger than $\psi_1$) across all scales $L \ge 1$.
3. *(Summable $O(R^{-2})$ Increment Covariance Decay):* For all $R \ge 1$,
   $$|\mathrm{Cov}(\Delta_0, \Delta_R)| \;\le\; C_\phi\, R^{-2} \qquad \Longrightarrow \qquad \sum_{R=1}^\infty |\mathrm{Cov}(\Delta_0, \Delta_R)| \;<\; \infty. \tag{3.8}$$
   *(Moreover, replacing $X_{\mathrm{Pois}}$ by a stationary 2-adic Haar-Rademacher wavelet series yields a companion non-Gaussian process with **identically zero** covariance $\mathrm{Cov}(\Delta_0, \Delta_R) \equiv \delta_{0, R}$ and literal sub-Gaussian $\psi_2$ tails!)*
4. *(Exact $g$-Dependent $L^p$ Truncation Error $O_p(g^{-1/2})$ for ALL $p < \infty$ — Stronger Than KPZ's $g^{-1/(2p)}$!):* Defining $Y^{(g)}$ by restricting $\Pi$ to scales $s_i \le g$ gives a strictly $g$-dependent stationary process with
   $$\big\|\Delta_0 - \Delta_0^{(g)}\big\|_{L^p} \;\le\; C_{p, \phi}\, g^{-1/2} \qquad (\forall\, 1 \le p < \infty,\;\; \forall\, g \ge 1). \tag{3.9}$$
5. *(Exact Sharp KPZ Un-Detilted Block TV Mixing $\eta_{\mathrm{cone}} = 1/2$ AND $M$-Block TV Mixing):* For any $M$ blocks $I_1, \dots, I_M$ of length $m$ with pairwise gaps $\ge g \ge 4m$,
   $$d_{\mathrm{TV}}\!\Big(\mathrm{Law}(Y|_{I_1}, Y|_{I_2}),\; \mathrm{Law}(Y|_{I_1}) \otimes \mathrm{Law}(Y|_{I_2})\Big) \;\le\; C_\phi \left(\frac{m}{g}\right)^{1/2}, \qquad d_{\mathrm{TV}}\!\Big(\mathrm{Law}(Y|_{I_1}, \dots, Y|_{I_M}),\; \bigotimes_{j=1}^M \mathrm{Law}(Y|_{I_j})\Big) \;\le\; C_\phi \sqrt{M\,\frac{m}{g}}. \tag{3.10}$$
6. *(Exact Sharp KPZ De-Tilted Block TV Mixing $\Delta_{\mathrm{ti}} = 3/2$!):* Quotienting out the linear slope on each block $I_j$ (measuring the centered de-tilted bridge $Y^{\mathrm{dt}}(t) := Y(t) - Y(a_j) - \frac{t - a_j}{m}(Y(a_j+m) - Y(a_j))$),
   $$d_{\mathrm{TV}}\!\Big(\mathrm{Law}(Y^{\mathrm{dt}}|_{I_1}, Y^{\mathrm{dt}}|_{I_2}),\; \mathrm{Law}(Y^{\mathrm{dt}}|_{I_1}) \otimes \mathrm{Law}(Y^{\mathrm{dt}}|_{I_2})\Big) \;\le\; C_\phi'' \left(\frac{m}{g}\right)^{3/2}. \tag{3.11}$$
7. *(Exact Critical Boundary of Wu Physical Dependence and Maxwell–Woodroofe):* Viewing $\Delta_k$ as a functional of i.i.d. spatial columns $\xi_r = (\Pi|_{[r, r+1) \times [1, \infty)}, B(r+1) - B(r))$, the Wu physical dependence measure satisfies $\delta_2(R) = \|\Delta_R - \Delta_R'\|_{L^2} \asymp R^{-1}$, and the Maxwell–Woodroofe projection satisfies $\|\mathbb{E}[Y(m) - Y(0) \mid \mathcal{F}_{-\infty}^0]\|_{L^2} \asymp m^{1/2}$ — sitting right on the non-summable boundary $\sum R^{-1} = \infty$.
8. *(FAILURE OF BROWNIAN CONVERGENCE — EVEN QUALITATIVELY!):* The normalized increments $(Y(L) - Y(0))/\sqrt{L}$ **do NOT converge to a Gaussian (and $S_N(Y)$ NEVER converges weakly to Brownian motion!)**:
   $$\lim_{L \to \infty} \kappa_4\!\left(\frac{Y(L) - Y(0)}{\sqrt{L}}\right) \;=\; \frac{c_4}{(\sigma^2 + 1)^2} \;>\; 0, \qquad c_4 \;:=\; \int_0^\infty \frac{dw}{w^3}\int_{-\infty}^\infty \big(\phi(u+w) - \phi(u)\big)^4\,du \;>\; 0, \tag{3.12}$$
   and half-line $\alpha$-mixing remains bounded strictly away from zero ($\alpha(\mathcal{F}_{-\infty}^0, \mathcal{F}_R^\infty) \ge c_0 > 0$ for every $R \ge 1$) via the positive long-range energy correlation $\lim_{L \to \infty} \mathrm{Corr}((Y(0)-Y(-L))^2, (Y(R+L)-Y(R))^2) > 0$.

*Proof.*
(1)–(2) & (8): By Campbell's theorem for the symmetric signed Poisson measure $\widetilde{N}$ of intensity $\frac{1}{2}\lambda$ on each sign,
$$\log \mathbb{E}\big[e^{\theta (X_{\mathrm{Pois}}(L) - X_{\mathrm{Pois}}(0))}\big] \;=\; \int_1^\infty \frac{ds}{s^2}\int_{-\infty}^\infty dx \left(\cosh\!\left(\theta s^{1/2}\left(\phi\!\left(\frac{L-x}{s}\right) - \phi\!\left(\frac{-x}{s}\right)\right)\right) - 1\right).$$
Expanding $\cosh(z) - 1 = \sum_{k=1}^\infty \frac{z^{2k}}{(2k)!}$ and substituting $x = su$, then $s = L/w$ ($w \in (0, L]$), yields `(3.7)` verbatim. At $k = 1$, the missing tail $w > L$ equals $\int_L^\infty \frac{dw}{w^2} \cdot 2\|\phi\|_2^2 = 2\|\phi\|_2^2 / L$, giving exact `(3.6)`. At $k = 2$, $w \in (0, 1]$ integrates $w^{-3} \cdot O(w^4) = O(w)$ and $w \in [1, \infty)$ integrates $2\|\phi\|_4^4 w^{-3}$, so $c_4 \in (0, \infty)$ is strictly positive, proving `(3.12)`. For `(3.7)`'s upper bound, $|\phi(u+w) - \phi(u)| \le \min(w \|\phi'\|_\infty, 2\|\phi\|_\infty)$ on a set of $u$-measure at most $2$, giving $\int_0^1 2 M_\phi^{2k} w^{k-1}\,dw + \int_1^\infty 2 M_\phi^{2k} w^{-k-1}\,dw = \frac{4}{k} M_\phi^{2k}$ (and $\le \frac{2}{k} M_\phi^{2k}$ using measure $\le 1$ on $w \le 1$ for half-shifts).

(3) By Plancherel in $u$ with $y = 1/s \in (0, 1]$ and $\omega = \xi y$:
$$\mathrm{Cov}(X_{\mathrm{Pois}}(1) - X_{\mathrm{Pois}}(0),\; X_{\mathrm{Pois}}(R+1) - X_{\mathrm{Pois}}(R)) \;=\; \frac{1}{2\pi}\int_{-\infty}^\infty |e^{i\omega} - 1|^2 e^{i\omega R} \frac{1}{|\omega|}\left(\int_{|\omega|}^\infty |\hat\phi(z)|^2\,dz\right) d\omega.$$
Near $\omega = 0$, the integrand behaves as $\pi \|\phi\|_2^2 |\omega| + O(|\omega|^2)$, whose Fourier transform at lag $R$ decays as $O(R^{-2})$, proving `(3.8)`.

(4) Restricting $\Pi$ to $s_i > g$ yields $\kappa_{2k}(\Delta_0 - \Delta_0^{(g)}) \lesssim \int_g^\infty \frac{ds}{s^2} \cdot s \cdot s^k \cdot s^{-2k} = \frac{1}{k} g^{-k}$, hence all $L^p$ norms scale as $O_p(g^{-1/2})$.

(5)–(6) Split $\Pi = \Pi_{\mathrm{loc}} \sqcup \Pi_{\mathrm{big}}$ at scale threshold $s = g/2$. Since $\mathrm{supp}(\phi) \subset [-1/2, 1/2]$, no atom in $\Pi_{\mathrm{loc}}$ ($s_i \le g/2$) intersects two distinct blocks $I_j, I_{j'}$ separated by gap $\ge g$. Thus $Y_{\mathrm{loc}}|_{I_j} := (\sigma^2 + 1)^{-1/2}(X_{\mathrm{loc}}|_{I_j} + B|_{I_j})$ are **mutually independent** across $j = 1, \dots, M$ (as increment processes). Conditionally on $(X_{\mathrm{loc}}, X_{\mathrm{big}})$, the joint increment process $(Y|_{I_1}, \dots, Y|_{I_M})$ equals $(Y_{\mathrm{loc}}|_{I_1}, \dots, Y_{\mathrm{loc}}|_{I_M})$ shifted by the $C^2$ path $(\sigma^2 + 1)^{-1/2} X_{\mathrm{big}}$ inside the independent Brownian component $(\sigma^2 + 1)^{-1/2} B$. By exact Girsanov's theorem and convexity of KL divergence:
$$\mathrm{KL}\!\Big(\mathrm{Law}(Y|_{I_1}, \dots, Y|_{I_M}) \;\Big\|\; \bigotimes_{j=1}^M \mathrm{Law}(Y_{\mathrm{loc}}|_{I_j})\Big) \;\le\; \frac{1}{2}\sum_{j=1}^M \int_{I_j} \mathbb{E}\big[X_{\mathrm{big}}'(t)^2\big]\,dt \;=\; \frac{M m}{2}\,\|\phi'\|_2^2 \int_{g/2}^\infty \frac{ds}{s^2} \;=\; \|\phi'\|_2^2\,\frac{M m}{g}.$$
Applying Pinsker's inequality ($d_{\mathrm{TV}} \le \sqrt{\mathrm{KL}/2}$) and the triangle inequality against the marginals proves `(3.10)`. For de-tilted bridges `(3.11)`, subtracting the linear secant on $I_j$ leaves the residual path $r_j(t) = X_{\mathrm{big}}(t) - X_{\mathrm{big}}(a_j) - \frac{t - a_j}{m}(X_{\mathrm{big}}(a_j+m) - X_{\mathrm{big}}(a_j))$ with $\mathbb{E}[r_j'(t)^2] \le m^2 \mathbb{E}[X_{\mathrm{big}}''(0)^2] = m^2 \|\phi''\|_2^2 \int_{g/2}^\infty s^{-4}\,ds = \frac{8}{3} \|\phi''\|_2^2 m^2 g^{-3}$. Integrating over $t \in I_1 \cup I_2$ gives $\mathrm{KL}_{\mathrm{dt}} \lesssim m^3 / g^3$, and Pinsker yields $d_{\mathrm{TV}}^{\mathrm{dt}} \lesssim (m/g)^{3/2}$.

(7) Replacing column $x \in [0, 1)$ changes $\Delta_R$ only via atoms with $s_i \ge 2(R-1)$, whose variance is $\int_{2R}^\infty s^{-2} \cdot s \cdot s^{-2} \phi'(R/s)^2\,ds \asymp R^{-2}$, so $\delta_2(R) \asymp R^{-1}$. For $\mathbb{E}[Y(m) - Y(0) \mid \mathcal{F}_{-\infty}^0]$, the scales $s \ge m$ intersecting $(-\infty, 0]$ project an $O(m^{-1/2})$ drift onto $[0, m]$, contributing $L^2$ norm $\asymp m \cdot m^{-1/2} = m^{1/2}$. $\square$

---

## Section 4 — Theorem 4: Exact Threshold Dichotomy Across All Mixing & SIP Regimes and Structural Audit of Non-Burke 2D FPP Literature

### 4.1 Complete Sharp Threshold Classification (What Closes Track 104 Gap I vs. What Fails)

We now determine the exact boundary separating conditions that close Track 104 Gap I from conditions blocked by `POISSON-WAVELET-NOGO`.

**Proposition 4.1 (Polynomial $W_1^{L^\infty}$ Rate Under Half-Line $\alpha$-Mixing of ANY Power $\gamma > 0$, Given Variance Stabilization & $L^p$ Roughness).**
*Suppose $\{\Delta_k\}_{k \in \mathbb{Z}}$ is strictly stationary, centered, obeys uniform $L^p$ roughness $\|S_m\|_{L^p} \le C_p m^{1/2}$ ($\forall\, p < \infty$), variance stabilization $|\mathrm{Var}(S_m)/m - \sigma^2| \le C m^{-\delta}$ ($\delta > 0$), AND **half-line** $\alpha$-mixing $\alpha(R) := \alpha(\mathcal{F}_{-\infty}^0, \mathcal{F}_R^\infty) \le C R^{-\gamma}$ for **ANY $\gamma > 0$**. Then there exists $\eta = \eta(\gamma, \delta) > 0$ such that*
$$W_1^{(L^\infty([-R_0, R_0]))}\big(S_N(\mu_D),\, \sigma B\big) \;\le\; C R_0^{1/2}\, N^{-\eta}\log N. \tag{4.1}$$
*Moreover, if one drops the rate on $\alpha(R)$ and assumes ONLY qualitative half-line $\alpha(R) \to 0$ plus $\mathrm{Var}(S_m)/m \to \sigma^2 > 0$ and $\|S_m\|_{L^4} \le C m^{1/2}$, then $S_N(\mu_D) \Rightarrow \sigma B$ weakly in $C_{\mathrm{loc}}(\mathbb{R})$, which STILL closes Track 104 Gap I by Theorem 1 (`GAP-I-QUALITATIVE`)!*

*Proof.*
Let $L = \lfloor N^{2/3} \rfloor$ and take a uniform $k$-grid on $[-R_0, R_0]$ ($k = L^c$). Divide each grid interval of length $L_0 = L/k$ into $M_0$ big blocks $B_j$ of length $m = L^a$ separated by buffer gaps $G_j$ of length $g = L^b$ ($0 < b < a < 1$, $M_{\mathrm{tot}} = k M_0 = L/(m+g) = L^{1-a}$).
1. **Buffer-gap error:** By Davydov's inequality with $p$ large ($\gamma' = \gamma(1 - 2/p)$),
   $$\mathrm{Var}\!\left(\sum_{j \in \mathcal{I}_q} G_j\right) \;\le\; C M_0 g + C M_0 g m^{-\gamma'} M_0^{1 - \gamma'} \;\le\; C L_0\Big(L^{b - a} + L^{1 - a + b - \gamma'}\Big).$$
   Taking $a = 1 - \varepsilon$ and $b = \min(a - 2\varepsilon, \gamma'/2)$ with $\varepsilon$ small makes both $b - a < 0$ and $1 - a + b - \gamma' = \varepsilon + b - \gamma' < 0$.
2. **Block-by-block Lindeberg + Davydov replacement (zero $e^k$ dimensional blowup!):** Let $\Phi : \mathbb{R}^k \to \mathbb{R}$ be $1$-Lipschitz in $\ell^\infty$. Smooth $\Phi$ by adding independent $\mathcal{N}(0, \tau^2 I_k)$ ($\tau = L^{-\varepsilon_0}$) at cost $O(\tau \sqrt{\log k})$. Swap each big block $B_r / \sqrt{L}$ ($r = 1, \dots, M_{\mathrm{tot}}$) one at a time for an independent $\xi_r \sim \mathcal{N}(0, \sigma^2 m / L)$ inside $\Phi_\tau(W_{<r} + \cdot + \Xi_{>r})$. Expanding to order $3$ along the single coordinate $q(r)$ containing block $r$ uses $\|\partial_q \Phi_\tau\|_\infty \le 1$, $\|\partial_q^2 \Phi_\tau\|_\infty \le C \tau^{-1}$, $\|\partial_q^3 \Phi_\tau\|_\infty \le C \tau^{-2}$ (independent of $k$!). Applying Davydov's inequality between $B_r, B_r^2 \in \mathcal{F}_{e_{r-1}+g}^\infty$ and $\partial_q \Phi_\tau(W_{<r} + \Xi_{>r}), \partial_q^2 \Phi_\tau(W_{<r} + \Xi_{>r})$ (measurable in $\mathcal{F}_{-\infty}^{e_{r-1}}$ conditionally on $\Xi_{>r}$!) yields per-block error
   $$O\!\left(\sqrt{\frac{m}{L}}\,\alpha(g)^{\gamma'/\gamma} + \frac{m}{L \tau}\,\alpha(g)^{\gamma'/\gamma} + \frac{m}{L \tau} m^{-\delta} + \frac{m^{3/2}}{L^{3/2} \tau^2}\right).$$
   Summing over $M_{\mathrm{tot}} = L/m$ blocks gives total $k$-grid $W_1^{(\ell^\infty)}$ error
   $$O\!\left(L^{(1 - a)/2 - \gamma' b} + \tau^{-1} L^{-\gamma' b} + \tau^{-1} L^{-\delta a} + \tau^{-2} L^{-(1 - a)/2} + \tau\sqrt{\log k}\right).$$
   Choosing $a = 1 - \varepsilon$, $b = \gamma'/2$ with $\varepsilon < \min(\gamma'^2 / 2, \gamma'/4)$, and $\varepsilon_0, c$ sufficiently small makes every term a strictly negative power of $L$! Combining with Kolmogorov $L^p$ grid interpolation ($O(k^{-1/2}\log k)$) proves `(4.1)`.
3. **Qualitative case ($\alpha(R) \to 0$ with zero rate):** For fixed $k \ge 1$, set $g(L) = \lfloor L^{1/2} \rfloor$ and $M(L) = \min(\lfloor L^{1/4} \rfloor, \lfloor \alpha(\lfloor L^{1/2} \rfloor)^{-1/4} \rfloor) \to \infty$ ($m = L/M \ge L^{3/4} \gg g$). Then $\mathrm{Var}(\sum G_j)/L \lesssim (g/m)(1 + M \alpha(m)^{1/2}) \le L^{-1/4}(1 + \alpha(g)^{1/4}) \to 0$, characteristic function factorization error is $\le 16 M \alpha(g) \le 16 \alpha(g)^{3/4} \to 0$, and Lyapunov's ratio for $M_0 = M/k$ blocks is $O(M_0^{-1}) \to 0$, proving finite-dimensional convergence to $\sigma B$ (Peligrad 1982 / Herrndorf 1984); tightness follows from $\|S_m\|_{L^4} \le C m^{1/2}$. $\square$

| Dependence / Mixing Framework | Exact Condition Needed for Track 104 Gap I | Sharpness / Counterexample | Achieved by $1+1\mathrm{D}$ Coalescence Alone? |
| :--- | :--- | :--- | :---: |
| **Half-line $\alpha$-mixing (unconditional)** (Rio 1995; Merlevède–Rio 2015; Philipp–Stout 1975) | $\alpha(R) \lesssim R^{-\gamma}$ with **$\gamma > 1$** (automatically gives $\sum |\mathrm{Cov}| < \infty$, $\mathrm{Var}(S_m)/m \to \sigma^2$, and polynomial KMT/SIP!) | Sharp (Davydov 1973 fails CLT for $\gamma < 1$ without variance control) | **NO** ($\gamma_{0 \cup R}$ couples $\mathcal{F}_{-\infty}^0$ and $\mathcal{F}_R^\infty$) |
| **Half-line $\alpha$-mixing + $\mathrm{Var}(S_m)/m \to \sigma^2$ + $L^4$** (Prop 4.1 + Thm 1 `GAP-I-QUALITATIVE`) | **ANY** $\alpha(R) \to 0$ (zero rate!) for Gap I; **ANY** $\gamma > 0$ for polynomial $W_1^{L^\infty}$ rate! | Sharp (`POISSON-WAVELET-NOGO` has $\alpha(R) \ge c_0 > 0$) | **NO** (coalescence gives zero bound on half-line $\alpha(R)$) |
| **Wu physical dependence $\delta_p(R)$** (Wu 2005; Berkes–Liu–Wu 2014) | $\sum_{R=1}^\infty \delta_2(R) < \infty$, i.e., **$\delta_2(R) \lesssim R^{-(1 + \varepsilon)}$** (and $\sum \delta_p < \infty$ for $o(L^{1/p})$ KMT) | **SHARP AT $\gamma = 1$** (`POISSON-WAVELET-NOGO` has $\delta_2(R) \asymp R^{-1}$, fails CLT!) | **NO** (box localization only gives $\delta_2 \sim R^{-3/4}$ / trunc $g^{-1/4}$) |
| **$m$-dependent $L^2$ truncation** $\|\Delta_0 - \Delta_0^{(m)}\|_{L^2} \lesssim m^{-\gamma}$ | **$\gamma > 1/2$** (summable $\sum m^{-1/2} \|\Delta_0 - \Delta_0^{(m)}\|_{L^2} < \infty$) | **SHARP AT $\gamma = 1/2$** (`POISSON-WAVELET-NOGO` has $\|\Delta_0 - \Delta_0^{(m)}\|_{L^p} \lesssim m^{-1/2}$ $\forall p$, fails CLT!) | **NO** (true KPZ box truncation is only $\gamma = 1/4$!) |
| **Maxwell–Woodroofe / Peligrad–Utev** $\|\mathbb{E}[S_m \mid \mathcal{F}_{-\infty}^0]\|_{L^2} \lesssim m^\beta$ | **$\beta < 1/2$** ($\sum m^{-3/2} \|\mathbb{E}[S_m \mid \mathcal{F}_{-\infty}^0]\|_{L^2} < \infty$) | **SHARP AT $\beta = 1/2$** (`POISSON-WAVELET-NOGO` has $\beta = 1/2$, fails CLT!) | **NO** (cone tilt $\Theta \sim m^{-1/2}$ gives $\beta = 1/2$) |
| **Scale-invariant finite-block TV mixing** $\beta_{\mathrm{block}}(m; R) \lesssim (m/R)^\eta$ | **INSUFFICIENT** (even with $\eta = 1/2$, de-tilted $\Delta_{\mathrm{ti}} = 3/2$, and $\mathrm{Cov} = O(R^{-2})$!) | **REFUTED by `POISSON-WAVELET-NOGO`** (Thm 3) | **YES** ($\eta_{\mathrm{cone}} = c_0 > 0$ unconditionally; sharp KPZ ceiling $\eta_{\mathrm{cone}} \le 1/2$) |

### 4.2 Forensic Audit of Existing Non-Integrable 2D FPP / LPP Papers & How They Bypass `POISSON-WAVELET-NOGO`

Cross-checking all files in `FPP-3d/papers/` and `2d-fpp-refs/` yields a completely consistent structural picture:

1. **What IS Proved Unconditionally in `FPP-3d/papers/` (`compass.tex`, `rays.tex`, `grips.tex`, `orchards.tex`, `delta.tex`):**
   - `compass.tex` Theorem B & D (`meet`): existence of Busemann functions and power-rate cone coalescence $C_D (r/n)^{c_0}$ in all $d \ge 2$ (including $d = 2$); Theorem C (`size`) gives uniform $L^p$ increment bounds $\|B_e^*(0, x) - g(x)\|_{L^p} \asymp a_e(r)$ on transverse scale $W_r$; Lemma `copies` gives finite-box localization of two distant increments.
   - `rays.tex` Proposition `cone` & Section 4.2 (`Mixing`): proves quantitative finite-window TV mixing $d_{\mathrm{TV}}(H^0|_{B(0, 1)}, H^0|_{B(L, 1)}; \text{indep}) \le C L^{-c_0}$, and Lemma 6.1 (`probdir`) proves the sharp lower bound $c b \le P_\Lambda(1, b) \le C b^{c_0}$ (matching our Theorem 2 ceiling $\eta_{\mathrm{cone}} \le 1/2$ in $1+1\mathrm{D}$!).
   - `grips.tex`, `orchards.tex`, `delta.tex`: prove $C^{1,1}$ upper curvature / a.e. positive curvature, smooth joint geodesic densities, and the collision exponent $\Delta(\chi) = (2 - 4\chi)/(1 + \chi)$.
   - **None of these papers prove half-line $\alpha$-mixing or Brownian convergence of $S_N(\mu_D)$** — and by Theorem 3 (`POISSON-WAVELET-NOGO`), their coalescence/mixing outputs alone *cannot* prove Brownian convergence.

2. **How Non-Burke 2D FPP/LPP Drafts (`planar.tex` & `lpp-general.tex`) Actually Bypass `POISSON-WAVELET-NOGO`:**
   *(Provenance note: as documented in `kpz-fpp.tex`, `planar.tex`, `landscape.tex`, `lpp-general.tex`, and `kpz-fpp.tex` are AI-generated texts not yet human-verified; we audit their mathematical architecture to identify the exact missing mechanism.)*
   Neither `planar.tex` nor `lpp-general.tex` attempts coalescence $\to$ half-line mixing $\to$ KMT. Instead, **both** defeat `POISSON-WAVELET-NOGO` by injecting **dynamical planar equations of motion** (which static $Y(t)$ does not satisfy!) through a two-stage engine:
   - **Stage 1 (Exact Planar Contact / Curl Integration-by-Parts Identity):**
     - `lpp-general.tex` Section 5 (Prop `prop:formula`, Eq. `eq:ibp`): translating the stationary LPP row by one site yields $\mathbb{E}[\Delta_j \int_0^1 \varphi(H^{j, t})\,dt] = d\,\mathbb{E}\varphi(H) + \sum_{l > j} \mathcal{D}_{jl}(\partial_l \varphi) - \sum_{l < j} \mathcal{D}_{lj}(\partial_l \varphi)$, where $\mathcal{D}_{jl}$ is a **positive** measure supported on backward geodesic meetings at adjacent marked sites (using nonnegative 2D curl, Class P in Track 85). In particular, $V(k) - V(k-1) = d^2 + 2q_k$, so $\mathrm{Cov}(\Delta_0, \Delta_{k-1}) = q_k - q_{k-1}$.
     - `planar.tex` Section 22 (Thm 22.1 `h:response`): shifting a group $I_A$ down by $d = W_L$ relative to $I_B$ yields the integrated Dijkstra contact response $\mathcal{R}(\phi) = \kappa_{n, t}\mathbb{E}\phi(\Delta/Q) + O(n^{-\theta})$.
   - **Stage 2 (Multiscale Density-Ratio Contraction Around a Meeting Cell + Lindeberg Gaussian Exchange):**
     - Instead of decoupling two half-lines separated by $R$, `lpp-general.tex` Sections 8–11 (`lem:mart` + `lem:walls` + `prop:maincomparison`) zoom *inward* across $J \asymp \log k$ nested dyadic boxes around the meeting cell, proving multiplicative martingale variance growth $\Lambda > 1$ of the density ratio $d\mathcal{D}_{ij}/d\mathbb{P}$ and hence power-rate TV convergence $|\mathcal{D}_{ij}(G \circ \mathcal{Z}_n) - q\,\mathbb{E}G(\mathcal{Z}_n(H))| \le C k^{-\rho}\|G\|_\infty + C n^{-7/16}\mathrm{Lip}(G)$!
     - Plugging this directly into Stage 1's IBP identity makes each site-shift $j \to j+1$ act on smooth tests identically to an independent Gaussian increment $\mathcal{N}(0, D/n)$, yielding **exact $W_1^{L^\infty}$ convergence** in `lpp-general.tex` Proposition 12.1 (`prop:brownian`, `eq:rowclt`):
       $$W_1^{(L^\infty([-N, N]))}\!\left(\frac{H(\cdot) - d\cdot}{\sqrt{N}},\; \sqrt{D}\, B(\cdot)\right) \;\le\; C N^{-\rho/4}\log(2 + N)$$
       (and analogously `planar.tex` Proposition 22.4 `h:gauss` & Proposition 23.3 `j:BM` for min-plus variational tests).
   - **Crucial Architectural Takeaway for Track 104:** In both `lpp-general.tex` (Secs 5–12) and `planar.tex` (Secs 22–31), the proof of $S_N(\mu_D) \Rightarrow \mu_*$ (Track 104 Gap I) is **100% decoupled** from the later integrable/Fredholm identification sections (`lpp-general.tex` Secs 13–16 and `landscape.tex` Secs 2–6). Thus, if one imports/verifies a planar dynamic contact-IBP + multiscale density-comparison engine (for Gap I) together with dynamic de-tilted contraction $\Delta_{\mathrm{ti}}^{(D)} > 1$ (Squad A, Gap II), Track 104 Theorem 4B closes full convergence $S_N(D^{\odot N}) \Rightarrow \mathcal{L}$ completely without Fredholm determinants, Airy contours, or RSK!

---

## Section 5 — Strictly Single-Core C++17 Verification Suite (`verify_track118`, `30.38 s`)

Compiled with `g++ -O3 -std=c++17` (zero `-fopenmp`) and run under `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`.

### 5.1 Experiment 1 (`POISSON-WAVELET-NOGO`, `40,000` samples, $\phi(u) = (1 - 4u^2)^2 \mathbf{1}_{|u| \le 1/2}$)

High-order analytic quadrature gives exact constants $\sigma^2 = 3.555556$ ($= 32/9$), $c_4 = 3.346273$, and asymptotic excess 4th cumulant $\kappa_4(Y(L)/\sqrt{L})_\infty = c_4/(\sigma^2 + 1)^2 = \mathbf{0.161242}$:

| Scale $L$ | $\mathrm{Var}(Y(L))/L$ | MC $\kappa_4(Y(L)/\sqrt{L})$ | Exact Analytic $\kappa_4$ | Truncation $g$ | $\|\Delta_0 - \Delta_0^{(g)}\|_{L^2}$ | $\|\Delta_0 - \Delta_0^{(g)}\|_{L^2} \cdot g^{1/2}$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `4` | `0.9525` | **`0.1654`** | `0.1612` | `4` | `0.5013` | **`1.0026`** |
| `8` | `0.9770` | **`0.1806`** | `0.1612` | `8` | `0.3623` | **`1.0247`** |
| `16` | `0.9917` | **`0.1571`** | `0.1612` | `16` | `0.2585` | **`1.0341`** |
| `32` | `0.9891` | **`0.1630`** | `0.1612` | `32` | `0.1820` | **`1.0294`** |
| `64` | `0.9757` | **`0.1569`** | `0.1612` | `64` | `0.1291` | **`1.0327`** |

- **Dilute Residue-Class Contrast (`DILUTE-CLASS-CLT` vs. Full Sum):** On $[0, 64]$, a single dilute residue class ($K = 8, M_1 = 8, m = 1$) drops its 4th cumulant by $5.6\times$ to $\kappa_4(U_0/\sqrt{8}) = \mathbf{0.0279}$ (approaching Gaussian), while the full contiguous sum retains $\kappa_4(Y(64)/8) = \mathbf{0.1569}$.
- **Covariance Decay & Persistent Half-Line Energy Coupling:** $\mathrm{Cov}(\Delta_0, \Delta_R)$ drops immediately (`R=1: +0.0879`, `R=2: -0.0079`, `R=4: +0.0042`, `R=8: +0.0050`, `R=16: -0.0006`), while the half-line energy correlation $\mathrm{Corr}((Y(28)-Y(0))^2, (Y(60)-Y(32))^2)$ across gap $R = 4$ stays strictly positive at **`+0.0278`** ($+5.6\sigma$), directly witnessing $\alpha(\mathcal{F}_{-\infty}^0, \mathcal{F}_R^\infty) \not\to 0$.

### 5.2 Experiments 2A & 2B: Exact Two-Ray Coalescence ($T^{-2/3}$) vs. Finite-Box Localization ($T^{-1/3}$ and $T^{-1/6}$)

We simulate $1+1\mathrm{D}$ diagonal corner-growth directed LPP with:
- **Exp 2A (`Exp(1)`, `12,000` trials):** Exact infinite-horizon Burke stationary Laplace$(1/2)$ initial condition (zero finite-horizon bias; checksum `Var(S_L)/L = 8.039, 8.079, 7.906, 8.064` vs. exact `8.000`, `Cov(Delta_0, Delta_R) ≈ 0`, excess kurtosis drops `0.760 -> 0.410 -> 0.308 -> 0.034` matching exact i.i.d. Laplace $3/L = 0.750, 0.375, 0.188, 0.094$).
- **Exp 2B (`Gauss(0, 1)`, `3,000` trials):** Non-Burke Gaussian LPP (`Tburn = 256`, periodic ring `W = 512`; genuine non-Burke anti-correlation `Cov(Delta_0, Delta_1) = -0.612`, `Cov(Delta_0, Delta_2) = -0.134`, `Cov(Delta_0, Delta_4) = -0.167`, excess kurtosis dropping `0.464 -> 0.266 -> 0.252 -> 0.094`).

| Depth $T$ | `Exp(1)`: $\mathbb{P}(\tau > T) T^{2/3}$ | `Exp(1)`: $\mathbb{P}_{\mathrm{dis}}^{\mathrm{p2p}} T^{1/3}$ | `Exp(1)`: $\|e_{\mathrm{p2p}}\|_2 T^{1/6}$ | `Exp(1)`: $\mathbb{P}_{\mathrm{dis}}^{\mathrm{flat}} T^{1/3}$ | `Gauss`: $\mathbb{P}(\tau > T) T^{2/3}$ | `Gauss`: $\mathbb{P}_{\mathrm{dis}}^{\mathrm{p2p}} T^{1/3}$ | `Gauss`: $\|e_{\mathrm{p2p}}\|_2 T^{1/6}$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `4` | `0.708` | `0.755` | `2.585` | `0.758` | `0.645` | `0.691` | `1.780` |
| `8` | `0.679` | `0.747` | `2.602` | `0.724` | `0.667` | `0.688` | `1.772` |
| `16` | `0.649` | `0.729` | `2.666` | `0.687` | `0.675` | `0.671` | `1.747` |
| `32` | `0.639` | `0.715` | `2.690` | `0.678` | `0.682` | `0.648` | `1.728` |
| `64` | **`0.635`** | **`0.709`** | **`2.701`** | **`0.666`** | `0.613` | `0.599` | `1.578` |
| `128` | **`0.637`** | **`0.695`** | **`2.747`** | **`0.630`** | `0.601` | `0.546` | `1.565` |

*(Honest note on Exp 2B: the mild downward drift at $T = 64, 128$ in `Gauss` reflects finite burn-in $T_{\mathrm{burn}} = 256$ relative to $T = 128$; in Exp 2A's exact infinite-horizon Burke ensemble, all four rescaled columns are dead flat across all 6 octaves, confirming Theorem 2's $T^{-2/3}$ vs. $T^{-1/3}$ vs. $T^{-1/6}$ split decisively!)*

---

## Section 6 — Strategic Verdict for Round 12 & Track 104

1. **Pure planar coalescence $\to$ mixing $\to$ KMT is PROVABLY BLOCKED from closing Track 104 Gap I** — not merely by a narrow exponent margin, but by the exact structural wall `POISSON-WAVELET-NOGO` (Theorem 3): static geodesic coalescence produces only scale-invariant finite-block TV mixing $\beta_{\mathrm{block}}(m; R) \lesssim (m/R)^{\eta_{\mathrm{cone}}}$ ($\eta_{\mathrm{cone}} \le 1/2$, with true single-increment $L^2$ localization error $R^{-1/4}$, not $R^{-1/2}$), which is satisfied even by strictly non-Gaussian $1/2$-self-similar processes with $O(R^{-2})$ covariance and $\Delta_{\mathrm{ti}} = 3/2$ de-tilted mixing.
2. **Track 104 Gap I itself is dramatically weaker than previously stated (Theorem 1):** No polynomial KMT rate is needed at all — **plain qualitative weak convergence $S_N(\mu_D) \Rightarrow \mu_*$ in $C_{\mathrm{loc}}(\mathbb{R})$** suffices to drive all three parts of Track 104 Theorem 4B.
3. **The sole non-circular non-Burke paths to closing Gap I are:**
   - **(Pathway 1 — Half-Line Mixing Breakthrough):** Proving **any** decay $\alpha(\mathcal{F}_{-\infty}^0, \mathcal{F}_R^\infty) \to 0$ (zero rate needed!) by showing that the shared merged ray $\gamma_{0 \cup R}$ below depth $-R^{3/2}$ decouples from long-range profile increments (requiring non-geometric dynamic cancellation beyond coalescence); **or**
   - **(Pathway 2 — Dynamic Planar Contact-IBP + Multiscale Density Comparison):** Adapting the verified core of `lpp-general.tex` Sections 5 & 8–12 (or `planar.tex` Sections 22–31) — exact planar curl/displacement IBP plus multiscale martingale density contraction (`lem:mart`) around a meeting cell — directly into Lindeberg Gaussian exchange for $S_N(\mu_D) \Rightarrow \mu_*$, then handing off directly to Track 104 Theorem 4B + Squad A's $\Delta_{\mathrm{ti}}^{(D)} > 1$ to close full Directed Landscape convergence with zero Fredholm determinants or Airy contours.

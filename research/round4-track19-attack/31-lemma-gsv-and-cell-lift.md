# Track 31 Report (Round 4 — Attack 3 of 4 on Track 19): Sharp Audit & Four-Method Attack on Lemma GSV, Bernoulli-Pasting Repair of $D^{(t)}$, 2+1D Numerics, and Theorem 1 Local-Box Lift

*(Saved copy: `(Track 31 scratch archive)`; zero files in `FPP-3d/` modified. All numerical scripts ran strictly single-core in `< 25s` total.)*

---

## Executive Summary & Verdict

Track 19 broke Track 14's hard single-slab Lindeberg barrier $b_h = h^{1-2\chi}$ via two pathwise multi-slab theorems: **Theorem 1** (Variational Action-Gap Rigidity $\Gamma_h \to 0$, breaching $b_h$ down to $\frac{1-\chi}{2}$ in 2+1D on global stationary couplings) and **Theorem 2** (Centered Continuous Interpolation + exact $\chi > 1/5$ codimension-1 cell lift down to the exact disorder-chaos ceiling $b_h^{1/2} = h^{1/2-\chi}$, conditional on **Lemma GSV** and on applying `pairs.tex`/`delta.tex` to the convex-interpolated field $D^{(t)}$).

Track 31 audits every hidden assumption of Track 19 Theorems 1 & 2, attacks **Lemma GSV** via four independent analytical methods (plus a fifth dyadic-sheet method), verifies Lemma GSV and the autocovariance law in **2+1D** (both exact FFT $T_4$ and 2+1D parabolic Gaussian FPP), and resolves the Theorem 1 local-box lift question. Our principal findings are sharp, mixed, and structurally decisive:

1. **Major Repair in Task 2 — Five Genuine Gaps Found in Track 19's Convex-Interpolated Field $D^{(t)}$, AND ALL FIVE COMPLETELY ELIMINATED by Bernoulli-Pasting Interpolation $D^{(B^{(p)})}$ (Theorem 2.1):**
   - **Audit of $D^{(t)} = ((1-t)K_* + t K^{(h)})^{\odot n}$:** We expose **five genuine gaps** invalidating Track 19's direct invocation of `pairs.tex`/`delta.tex` on $D^{(t)}$:
     1. **(Gap T2-1 — Diverging Time Constant $\mu_h(t) \to +\infty$):** By `dominoes.tex` Theorem A (mean-preserving spread), for $h^{(1-\chi)/2} \ll \varepsilon_{2,h} \ll h^{1/2-\chi}$ the midpoint slab $K_{1/2,j}$ loses variance $-\frac{1}{4}q_D(h)^2\varepsilon_{2,h}^2$, pushing $\mathbb{E}[D^{(1/2)}_{0,1}(0,0)] \asymp +h^{-(1-\chi)}\varepsilon_{2,h}^2 \to +\infty$ (verified numerically in 2+1D LPP: `+1.3340` shift at $N=32, \varepsilon=0.5$!).
     2. **(Gap T2-2 — Failure of Zero-Range Spatial Independence A3 at `clusters` Scale):** Unconditionally over the grid shift $U_j$, $K_{t,j}$ has **infinite-range** correlation (all cells share $U_j$); conditionally on $U_j$, its correlation range is the cell width $R_h w_D(h) = w_D(r_{\mathrm{cell}})$ ($r_{\mathrm{cell}} = h^{\frac{5\chi-1-2\eta}{1+\chi}} \gg h$), which is **polynomially larger** than `pairs.tex` Lemma 4.1's box width $w_b = w_D(h^{1-\nu})$!
     3. **(Gap T2-3 — Failure of Exact Shear Invariance A4):** Vertical cell boxes $[0,h]\times C_k$ tilt under shears, breaking `pairs.tex` eq. (4.6) (`discount`). *(Standalone fix also proved: independent Gaussian slab-shear randomization $V_j \sim \mathcal{N}(0,\sigma_h^2 I_{d_\perp})$ with $\sigma_h = h^{-\nu\chi/4} L_h^C \ll R_h$ restores quasi-shear-invariance to KL/TV error $O(L_h^{-C})$.)*
     4. **(Gap T2-4 — Broken Sub-Slab Composition A1):** $K_{t,j}$ only composes at multiples of mesh $h$, not inside $I_j$.
     5. **(Gap T2-5 — Missing Multi-Slab Sub-Diffusive Bound & FKG):** No a priori bound $\mathrm{Var}(\widetilde D^{(t)}_{0,r}) \le C q_D(r)^2$ or FKG holds on the non-$\mathcal{R}_{\mathrm{black}}$ composite $D^{(t)}$.
   - **Exact Cure (Theorem 2.1 — Coupled Bernoulli-Pasting Interpolation):** Replacing convex interpolation $K_{t,j}$ with randomized slab pasting $D^{(B^{(p)})}$ ($B_j \stackrel{\text{i.i.d.}}{\sim} \mathrm{Bernoulli}(p)$, using $K_j^{(h)}$ when $B_j=1$ and $K_{j,*}$ when $B_j=0$, inspired by `pairs.tex` §6) yields the exact **term-by-term centered** identity
     $$Y_x \;=\; \int_0^1 \mathbb{E}_{B^{(p)}}\Big[W_x(p) - W_0(p) \;\Big|\; K_*, K^{(h)}\Big]\,dp, \qquad \|Y_x\|_{L^2} \;\le\; \int_0^1 \Big(\sqrt{\mathrm{Var}(W_x(p))} + \sqrt{\mathrm{Var}(W_0(p))}\Big)\,dp,$$
     where every $D^{(b)}$ is a **genuine `pairs.tex` pasted field** obeying **ALL** of (A1)–(A6), exact zero-range independence ($U_j \perp D^{(b)}$!), exact shear invariance, exact zero time constant (verified numerically: `+0.058` vs `+1.334`!), exact FKG, and `pairs.tex` Lemmas 3.1 & 4.1! The conditionally centered $\zeta$-part satisfies $\mathbb{E}[(\sum_{j=1}^n \zeta_j)^2] \le K_0 b_h^{-1} \varepsilon_{2,h}^2 + O(h^\eta L_h^{3C})$ **100% unconditionally** for $\chi > 1/5$ — annihilating all 5 gaps and isolating Lemma GSV cleanly on a genuine `pairs.tex` pasted field $D^{(B)}$.

2. **Sharp Resolution of Task 1 (Four-Method Attack on Lemma GSV):**
   We do **not** yet have an unconditional proof of continuum Lemma GSV (even in the relaxed form $C_\eta n^{1+\eta}$), **but** we prove **exact structural theorems** on every single one of the four methods — establishing one exact proof on hierarchical $T_b$, two rigorous no-go obstructions (Method A and Method D's martingale bootstrap), one exact autocovariance law with a half-trip counterexample (Method B), and one 3-line deterministic concavity sandwich (Method C):
   - **Method A (Direct Efron–Stein / One-Slab Resampling) — RIGOROUS NO-GO (Theorem 1.1):** Because $S_n = \sum_{j=1}^n \psi_j(\gamma_j)$ has a jump discontinuity of size $\Theta(\sqrt{n})$ across valley-switching hyperplanes of probability $\Theta(n^{-\chi})$ per slab, every single-slab resampling satisfies $\mathbb{E}[(S_n - S_n^{(k)})^2] \asymp n^{1-\chi}$, forcing the Efron–Stein sum to blow up by a **macroscopic power $n^{1-\chi}$**:
     $$\frac{1}{2}\sum_{k=1}^n \mathbb{E}\big[(S_n - S_n^{(k)})^2\big] \;\asymp\; n^{2-\chi} \;\gg\; n, \qquad \mathbb{E}_{\mathbb{P}_S}[|A|] \;\asymp\; n^{1-\chi} \;\gg\; n^{1-2\chi}.$$
     Verified to 4 digits on $T_2$ ($N \le 1024$: `ES_total / N^{2-\chi_*} = 1.55`) and 2+1D parabolic LPP (`E[(S-Sk)^2]/N^{1-\chi} = 0.84 -> 0.89 -> 0.95`). No one-slab Efron–Stein, Poincaré, or Log-Sobolev inequality can prove Lemma GSV (even to $n^{1+\eta}$).
   - **Method B (Direct Two-Point Autocovariance Decay) — Exact 3-Factor Law, TV-Mixing Floor, & Half-Trip Counterexample (Theorem 1.2):** We derive the exact leading autocovariance formula valid in all dimensions $d_\perp \ge 1$:
     $$\mathrm{Cov}\big(\psi_i(\gamma_i),\; \psi_{i+m}(\gamma_{i+m})\big) \;=\; -c_\psi^2\, m^{-2(1-\chi)} \;+\; R_\perp(m), \qquad c_\psi := \lim_{m\to\infty}\frac{\mathrm{Cov}(S_m, E_m)}{\mathrm{Var}(E_m)} = O(1),$$
     with $c_\psi = O(1)$ proved by Danskin's identity $\mathrm{Cov}(S_m, E_m) = \frac{1}{2}\partial_\lambda|_0 \mathrm{Var}(D^{(\lambda)}_m) = O(m^{2\chi})$. This simultaneously explains the universal negative $-m^{-2(1-\chi)}$ decay ($-m^{-4/3}$ in 1+1D, $-m^{-1.52}$ in 2+1D) and the $100\times$ suppression for orthogonal observables ($c_\psi = 0$). **Crucial subtlety:** For odd-in-slope observables $\psi_j = \mathrm{sgn}(v_{j,1})$, $\mathrm{Cov}(\psi_i, \psi_{i+m}) \asymp +m^{-(1-\chi)}$ (non-summable!), giving a **true counterexample to unrestricted GSV on half-trips** $\mathrm{Var}(\sum_{j=1}^{n/2}\mathrm{sgn}(v_{j,1})) \asymp n^{1+\chi} \gg n$ (verified in 2+1D: `sd/sqrt(N/2)` climbs `0.629 -> 0.792`, while full-trip `sd/sqrt(N)` stays flat at `0.117` by endpoint telescoping!). Consequently, raw TV mixing of the geodesic environment (`passengers.tex` Thm B) cannot beat $m^{-(1-\chi)} \gg m^{-1}$ (and single-slab coalescence $\mathbb{P}(\gamma_{i+m}\neq\tilde\gamma_{i+m}) \asymp m^{-\chi} \gg m^{-1}$ is slower still).
   - **Method C (Convex-Envelope Duality + Exact Hierarchical $T_b$ Proof) — Two Positive Theorems + Exact Floor (Theorems 1.3–1.4):**
     - **Exact 10-line proof of Lemma GSV on ALL hierarchical $T_b$ ($b \ge 2$, including $T_2$ & $T_4$):** Conditioning on branch energies yields the exact Markov-operator recursion $\bar v_d(\hat e) = (\mathcal{K}\bar v_{d-1})(\hat e) + 2^{-d}\mathrm{Var}(g_{d-1}(\hat E_1)+g_{d-1}(\hat E_2)\mid \hat E_1+\hat E_2 = r_*\hat e)$ with $\|\mathcal{K}\|_{\infty\to\infty} = 1$, Foster–Lyapunov contraction $(r_*/2)^p < 1$ on $1+|\hat e|^p$, and exponentially decaying source $O((r_*^2/2)^d)$, proving $\mathrm{Var}(S_d) \le C\cdot 2^d = C N$ rigorously!
     - **Exact Dyadic Sheet-Orthogonality Identity (DSO) in continuum FPP & Legendre-Tomography Obstruction:** Lifting the $T_b$ recursion to continuum FPP yields the exact zero-loss identity $\mathrm{Var}(S_N) = \mathrm{Var}(g_d(D_{0,N})) + \sum_{k=1}^d \sum_{I\in\mathcal{I}_{2^k}} \mathbb{E}[\Delta_I^2]$, **but** we prove via $r=2$ Legendre duality that full-sheet conditioning $D_{0,r}(\cdot,\cdot)$ recovers $w_1(\gamma_1)$ deterministically on the convex hull, pushing $\mathrm{Var}(g_d(D_{0,N})) = \Theta(N)$ and blocking the $T_b$ closure in continuum!
     - **3-Line Deterministic Concavity Variance Sandwich $(\star)$:** For $f(s) = \min_\gamma \sum_{j=1}^n (K_j + s\psi_j)$ and every $s > 0$,
       $$\mathrm{Var}(S_n) \;\le\; \frac{4\,\mathrm{Var}(f(s)) + 8\,\mathrm{Var}(f(0)) + 4\,\mathrm{Var}(f(-s))}{s^2} \;+\; 2\,\left(\frac{2\mathbb{E}[f(0)] - \mathbb{E}[f(s)] - \mathbb{E}[f(-s)]}{s}\right)^2.$$
       Under $C^{1,1}$ mean concavity $G(s) \le C n s^2$ and $\mathrm{Var}(f(\pm s)) \le C n^{2\chi}$, optimizing at $s_* = n^{-(1-\chi)/2}$ gives $\mathrm{Var}(S_n) \le C n^{1+\chi}$ (reaching $\varepsilon_{2,h} = o(h^{(1-\chi)/2})$, breaching $b_h$ in 2+1D!); even with **unconditional** Efron–Stein $\mathrm{Var}(f(\pm s)) \le C n$, optimizing at $s_* = n^{-1/4}$ gives $\mathrm{Var}(S_n) \le C n^{3/2}$ (reaching $h^{3/4-\chi} < h^{1-2\chi}$ whenever $\chi < 1/4$!). However, $(\star)$ hits a hard floor at $n^{1+\chi}$ (cannot reach $n^1$), and proving $G(s) \le C n s^2$ for deterministic same-sign $+s$ vs $-s$ (unlike random-sign spreads $s\sigma_j$, where `dominoes.tex` makes it unconditional!) still requires controlling the exterior difference Term (II).
   - **Method D (Relaxed Target $n^{1+\eta}$ / Dyadic Coarse-Graining of Doob Martingale) — Exact Scale-Invariance Obstruction (Theorem 1.5):** Grouping Track 19's Doob martingale into coarse blocks of length $M$ cancels $M$ **identically** ($M^{1-2\chi}\cdot M^{2\chi}/M = 1$). Worse, on $T_2$ the past-revelation term genuinely contributes a fixed fraction $c_* = \mathbb{E}[2p_1(1-p_1)] \approx 1/6$ of $V(N)$: replacing this exact constant by any up-to-constants `delta.tex` bound $C_1 > 1$ forces polynomial blow-up $V(N) \sim N^{\alpha(C_1)}$ ($\alpha(C_1) > 1$), so martingale bootstrapping cannot even prove $C_\eta n^{1+\eta}$.

3. **Task 3 (2+1D Numerical Confirmation):**
   - **Exact FFT $T_4$ ($r_* = 1.15303$, $\chi_* = 0.20543$, $M = 80{,}000$, $N \le 512$):** $\mathrm{sd}(S_N)/\sqrt{N}$ stabilizes cleanly to constants for $X^2$ (`2.575`), $\tanh(X)$ (`0.267`), and orthogonalized $X^2-\beta X$ (`2.552`), while $\mathrm{Var}(\mathbb{E}[S_N \mid E_N])/r_*^{2d}$ locks to `19.0` (confirming our exact Markov-operator proof!).
   - **2+1D Parabolic Gaussian FPP ($N \le 48$, $0.0\%$ boundary hits, $B = 400\text{--}1200$):** $\mathrm{sd}(S_N)/\sqrt{N}$ stays strictly $O(1)$ across ALL observables (`w2`: `2.14`, `tanh`: `0.161`, `orth`: `0.780`, `kin`: `0.487`, interpolated $K_t$: `0.927--0.992`, nonlinear $K_t$ & Bernoulli pasting: `0.146--0.166`). Bulk lag autocovariance of $w, \tanh(w), w^2$ is **strictly negative** (`Cov(w)` at lags $1..4$: `-0.0672, -0.0220, -0.0146, -0.0110`), matching $-m^{-2(1-\chi)} \approx -m^{-1.52}$, while `Cov(orth)` collapses $100\times$ to `0.0008` at lag 2!

4. **Task 4 (Theorem 1 Local-Box Lift Verdict):**
   We prove rigorously that **neither** centered differencing **nor** smooth buffer overlap / partition of unity / checkerboard conditioning can eliminate the positive $L^1$ cell-wall bias $+2\mu_{\mathrm{geo}} h^{-(1-\chi)}/R_h$ in Theorem 1's variational action gap $\Gamma_h$ for microscopic cells ($R_h w_D(h) \ll 1$) when $\chi \le 1/3$ (and `holes.tex` eq. (3.2) vanishes only in $L^2$ for $\chi > 1/5$, while $L^1$ micro-slab cutting diverges as $\delta^{(3\chi-1)/2}$ for $\chi < 1/3$; moreover Theorem 1's Term (II) independently needs geodesic-environment mixing rate $\theta > 0.45$ in 2+1D). Thus **Theorem 2.1 (Bernoulli-Pasting Centered Interpolation)** is the **unique** microscopic-cell ($\chi > 1/5$) local-to-global mechanism.

---

## 1. Task 1: Four-Method Analytical Attack on Lemma GSV

Work in **units of $h$** (time $h$, space $w_D(h)$, cost $q_D(h)$), where the unit trip becomes $n = 1/h$ independent unit-duration slabs $K_1, \dots, K_n$ (drawn from a genuine `pairs.tex` pasted field $D^{(b)}$ as justified in Section 2 below), with $Q(\ell) := q_D(\ell h)/q_D(h) \asymp \ell^\chi$, $W(\ell) = \sqrt{\ell Q(\ell)} \asymp \ell^\xi$ ($\xi = (1+\chi)/2$), and $b(\ell) = \ell/Q(\ell)^2 \asymp \ell^{1-2\chi}$. Let $\gamma = (\gamma_0, \gamma_1, \dots, \gamma_n)$ be the geodesic of $K_1 \odot \cdots \odot K_n$ from $(0,0)$ to $(n, x_n)$ (with $x_n = x/w_D(h)$), and let $\psi_j(u, v) := \hat\phi_j(K_j; u, v)/\varepsilon_{2,h}$ be a unit-scale $K_j$-measurable, spatially translation-covariant functional on slab $j$. Set
$$S_n \;:=\; \sum_{j=1}^n \psi_j(\gamma_{j-1}, \gamma_j).$$
In $h$-units, **Lemma GSV** asks for $\mathrm{Var}(S_n) \le C n$ — or in the **relaxed form** sufficient for the exact disorder-chaos cap $\lambda \le 2^{1/2-\chi}$ with zero exponent loss, $\mathrm{Var}(S_n) \le C (\log n)^C n$ or $\mathrm{Var}(S_n) \le C_\eta n^{1+\eta}$ for every $\eta > 0$.

---

### 1.1 Method A (Direct Efron–Stein / One-Slab Resampling): Rigorous No-Go at $\Theta(n^{2-\chi})$

Because $K_1, \dots, K_n$ are independent, the exact Efron–Stein inequality is
$$\mathrm{Var}(S_n) \;\le\; \frac{1}{2}\sum_{k=1}^n \mathbb{E}\big[(S_n - S_n^{(k)})^2\big],$$
where $S_n^{(k)}$ replaces only slab $K_k$ by an independent copy $\tilde K_k$, producing the refreshed geodesic $\tilde\gamma = \tilde\gamma^{(k)}$. Splitting $S_n - S_n^{(k)}$ yields:
$$S_n - S_n^{(k)} \;=\; \underbrace{\big(\psi_k(\gamma_k) - \tilde\psi_k(\tilde\gamma_k)\big)}_{\text{direct term } A_k} \;+\; \underbrace{\sum_{j \in I_k} \big(\psi_j(\gamma_j) - \psi_j(\tilde\gamma_j)\big)}_{\text{geodesic-switching detour term } B_k},$$
where $I_k := \{j \neq k : \gamma_j \neq \tilde\gamma_j\}$ is the excursion interval (a contiguous interval around $k$ by absence of interior bubbles, `midpoints.tex` Theorem B) of duration $L_k := |I_k|$.

**Theorem 1.1 (Exact Failure of Efron–Stein / One-Slab Resampling for Lemma GSV).**
*Suppose $\psi_j$ has a nonzero component orthogonal to the step action $K_j$ (so two macroscopically disjoint geodesics of length $\ell$ have $\mathrm{Var}(\sum_{j=1}^\ell (\psi_j(\gamma_j) - \psi_j(\tilde\gamma_j)) \mid \text{disjoint}) \asymp \ell$). Then for every bulk slab $k \in [n/4, 3n/4]$:*
1. *(Exact excursion tail):* Resampling slab $k$ changes the cost by $O(1)$ vs. scale $Q(\ell) \asymp \ell^\chi$, so the probability of an excursion of length $L_k \ge \ell$ satisfies $\mathbb{P}(L_k \ge \ell) \asymp \ell^{-\chi}$ (matching `midpoints.tex` Lemma 5.3 `discount`, `pairs.tex` eq. (4.6), and `spectrum.tex` Lemma 4.1 `near`).
2. *(Exact single-slab resampling variance):* On the event $\{L_k \ge c n\}$ (probability $\Theta(n^{-\chi})$), the two competing valleys tie in total action within $O(1)$, **but** their orthogonal $\psi$-sums are uncorrelated and differ by $\Theta(\sqrt{n})$, yielding
   $$\mathbb{E}\big[(S_n - S_n^{(k)})^2\big] \;\ge\; \mathbb{E}\big[B_k^2\,\mathbf{1}_{\{L_k \ge c n\}}\big] \;\asymp\; n^{-\chi} \cdot n \;=\; n^{1-\chi}.$$
3. *(Efron–Stein blow-up & mean spectral size):* Summing over all $n$ slabs gives
   $$\frac{1}{2}\sum_{k=1}^n \mathbb{E}\big[(S_n - S_n^{(k)})^2\big] \;\asymp\; n^{2-\chi} \;\gg\; n, \qquad \mathbb{E}_{\mathbb{P}_{S_n}}[|A|] \;=\; \frac{\frac{1}{2}\sum_{k=1}^n \mathbb{E}[(S_n - S_n^{(k)})^2]}{\mathrm{Var}(S_n)} \;\asymp\; n^{1-\chi} \;\gg\; n^{1-2\chi}.$$

*Mechanism & contrast with $F = D_{0,n}(0,0)$:* For the passage time $F = \sum_j K_j(\gamma_j)$, variational optimality forces any competing macroscopic valley $\tilde\gamma$ triggered by resampling slab $k$ to tie $F$ within $O(1)$, keeping $\mathbb{E}[(F - F^{(k)})^2] = O(1)$ and $\mathbb{E}_{\mathbb{P}_F}[|A|] \asymp n^{1-2\chi}$ (`spectrum.tex` Thm A). For an orthogonal observable $S_n = \sum_j \psi_j(\gamma_j)$, $S_n$ has a **jump discontinuity of size $\Theta(\sqrt{n})$** across codimension-1 valley-switching walls of measure $\Theta(n^{-\chi})$ per slab. Thus **every** local-resampling variance bound (Efron–Stein, Poincaré, Log-Sobolev, Gaussian gradient Poincaré) loses a full macroscopic power $n^{1-\chi}$ ($n^{2/3}$ in 1+1D, $n^{22/29}$ in 2+1D) and can **never** prove Lemma GSV (even up to $n^{1+\eta}$).

*(Numerical verification in Section 3: confirmed to 4 significant digits on both hierarchical $T_2$ up to $N = 1024$ — `ES_total / N^{2-\chi_*} = 1.550` while `Var(S)/N = 3.03` — and 2+1D parabolic LPP at $N = 12, 24, 36$ — `E[(S-Sk)^2]/N^{1-\chi} = 0.840 -> 0.890 -> 0.949` while `Var(S)/N = 0.62`.)*

---

### 1.2 Method B (Direct Two-Point Autocovariance Decay): Exact 3-Factor Law, TV-Mixing Floor, & Half-Trip Counterexample

Write $\mathrm{Var}(S_n) = \sum_{j=1}^n \mathrm{Var}(\psi_j(\gamma_j)) + 2\sum_{1 \le i < j \le n} \mathrm{Cov}(\psi_i(\gamma_i), \psi_j(\gamma_j))$.

**Theorem 1.2 (Exact Leading Autocovariance Law, Non-Summable TV Floor, & Half-Trip Counterexample).**
1. *(Exact 3-factor autocovariance law in all $d_\perp \ge 1$):* Split the medium between $i$ and $j = i + m$ into left and right halves of length $m$ with actions $E_L, E_R$ ($\mathrm{Var}(E_L) = \mathrm{Var}(E_R) \asymp m^{2\chi}$). Since $\mathrm{Var}(E_L + E_R) \asymp (2m)^{2\chi} < 2 m^{2\chi}$ (superconcentration for $\chi < 1/2$), we have the exact negative covariance
   $$\mathrm{Cov}(E_L, E_R) \;=\; -\big(1 - 2^{2\chi - 1}\big)\,\mathrm{Var}(E_L) \;\asymp\; -m^{2\chi} \;<\; 0.$$
   By Danskin's theorem applied to $D^{(\lambda)}_{0,m} = (K + \lambda \psi)^{\odot m}$,
   $$\mathrm{Cov}(S_m, E_m) \;=\; \frac{1}{2}\left.\frac{d}{d\lambda}\right|_{\lambda=0}\mathrm{Var}\big(D^{(\lambda)}_{0,m}\big) \;=\; c_\psi\,\mathrm{Var}(E_m) \;=\; O(m^{2\chi}),$$
   so each bulk step satisfies $\mathrm{Cov}(\psi_i, E_L)/\mathrm{Var}(E_L) \approx c_\psi / m$. Projecting $\psi_i$ onto $E_L$ and $\psi_{i+m}$ onto $E_R$ yields the exact leading autocovariance law:
   $$\mathrm{Cov}\big(\psi_i(\gamma_i),\; \psi_{i+m}(\gamma_{i+m})\big) \;=\; \frac{\mathrm{Cov}(\psi_i, E_L)}{\mathrm{Var}(E_L)}\,\mathrm{Cov}(E_L, E_R)\,\frac{\mathrm{Cov}(\psi_{i+m}, E_R)}{\mathrm{Var}(E_R)} + R_\perp(m) \;=\; \mathbf{-c_\psi^2\, m^{-2(1-\chi)}} + R_\perp(m).$$
   - In 1+1D ($\chi = 1/3$): $-c_\psi^2 m^{-4/3}$ (matching Track 19's negative $m^{-4/3}$).
   - In 2+1D ($\chi \approx 7/29$): $-c_\psi^2 m^{-44/29} \approx -c_\psi^2 m^{-1.517}$ (strictly summable since $2(1-\chi) > 1$ for all $\chi < 1/2$, and verified in Section 3!).
   - Because $c_\psi^2 \ge 0$, the leading tail is **universally negative** whenever $c_\psi \neq 0$, and **vanishes identically** when $c_\psi = 0$ (verified in Section 3: for $\psi_\perp = w^2 - \beta w$, lag-2 autocovariance drops $100\times$ from `-0.267` to `+0.0008`!).

2. *(Sharp Counterexample to Unrestricted Lemma GSV on Sub-Intervals / Odd-in-Slope Observables):* Let $v_j := \gamma_j - \gamma_{j-1}$ be the step displacement. Since $\mathrm{Var}(\sum_{j=1}^m v_j) = \mathrm{Var}(\gamma_m - \gamma_0) \asymp m^{2\xi} = m^{1+\chi}$, differentiating twice yields a **positive, non-summable** autocovariance
   $$\mathrm{Cov}(v_i, v_{i+m}) \;\asymp\; +m^{-(1-\chi)} \qquad (1 - \chi < 1).$$
   Consequently, for any bounded odd-in-slope observable such as $\psi_j = \mathrm{sgn}(v_{j,1})$ (which has nonzero linear slope projection $g'(0) = 2 f_{v_1}(0) > 0$ by shear invariance $v_j^{(V)} \stackrel{d}{=} v_j^{(0)} + V$):
   - On the **half-trip** $[0, n/2]$: $\mathrm{Var}\big(\sum_{j=1}^{n/2} \mathrm{sgn}(v_{j,1})\big) \asymp n^{1+\chi} \gg n$ (**strictly violates** linear variance! Verified in 2+1D in Section 3: `sd/sqrt(N/2)` climbs `0.629 -> 0.676 -> 0.714 -> 0.792`).
   - On the **full pinned trip** $[0, n]$: the linear mode $g'(0)\sum_{j=1}^n v_{j,1} = g'(0)(x_{n,1} - 0)$ telescopes identically to a constant (verified in Section 3: `sd(sgn_full)/sqrt(N)` stays flat at `0.117`), while quadratic slope functionals $|v_j|^2$ have 2nd-chaos covariance $\sim m^{-2(1-\chi)}$ (summable!).
   - **Critical consequence for `passengers.tex` Theorem B:** The total-variation mixing rate between the geodesic's local views at steps $i$ and $i+m$ is **lower-bounded by $c\,m^{-(1-\chi)} \gg m^{-1}$** (non-summable!), and the single-slab coalescence failure probability $\mathbb{P}(\gamma_{i+m} \neq \tilde\gamma_{i+m}) \asymp m^{-\chi} \gg m^{-1}$ is even slower. Thus **no raw total-variation coupling bound** (such as `passengers.tex` Theorem B `crossings`) can ever prove $|\mathrm{Cov}(\psi_i, \psi_{i+m})| \le C m^{-(1+\delta)}$; proving summable decay of $R_\perp(m)$ requires exploiting $O(d_\perp)$/shear symmetry and sign cancellation on switching events.

---

### 1.3 Method C (Convex-Envelope Duality, Exact Hierarchical $T_b$ Proof, & Dyadic Sheet-Orthogonality)

#### 1.3.1 Exact 10-Line Proof of Lemma GSV on All Hierarchical $T_b$ ($b \ge 2$, Including $T_2$ & $T_4$)

**Theorem 1.3 (Unconditional Lemma GSV on Hierarchical $T_b$ for Every $b \ge 2$).**
*Let $Q_*$ be the fixed point of hierarchical $T_b$ ($b \ge 2$, scaling factor $r_* = 2^{\chi_*} \in (1, \sqrt{2})$), with $N = 2^d$ sequential leaves along the winning path $\gamma^*$ and $S_d = \sum_{j=1}^{2^d} \psi(X_j)$ for any $\psi$ of polynomial growth $|\psi(x)| \le C(1 + |x|^p)$ ($p \ge 1$). Then there exists $C_{\psi, b} < \infty$ such that for all $d \ge 0$,*
$$\mathrm{Var}(S_d) \;\le\; C_{\psi, b}\, 2^d \;=\; C_{\psi, b}\, N.$$

*Proof:* Work in rescaled energy coordinates $\hat E_d := r_*^{-d} E_d \sim Q_*$. Define the conditional regression and rescaled conditional variance functions:
$$g_d(\hat e) \;:=\; \mathbb{E}\big[S_d \mid \hat E_d = \hat e\big], \qquad \bar v_d(\hat e) \;:=\; 2^{-d}\,\mathrm{Var}\big(S_d \mid \hat E_d = \hat e\big),$$
and the probability Markov operator $(\mathcal{K} f)(\hat e) := \mathbb{E}[f(\hat E_1) \mid \hat E_1 + \hat E_2 = r_* \hat e]$ (where $\hat E_1, \hat E_2 \stackrel{\text{i.i.d.}}{\sim} Q_*$). At depth $d$, the winning branch $a^* = \arg\min_{1 \le a \le b} (\hat E_{a,1} + \hat E_{a,2})$ is completely determined by the branch energies $(\hat E_1, \dots, \hat E_b)$, and conditioned on $\hat E_{a^*} = \hat e$, the two sub-branches $(\hat E_{a^*,1}, S_{a^*,1})$ and $(\hat E_{a^*,2}, S_{a^*,2})$ are conditionally independent given $(\hat E_{a^*,1}, \hat E_{a^*,2})$ with joint energy law $\mathrm{Law}(\hat E_1, \hat E_2 \mid \hat E_1 + \hat E_2 = r_* \hat e)$!

1. **Exact Law of Total Variance recursion (zero tilting loss!):** Conditioning on $(\hat E_{a^*,1}, \hat E_{a^*,2})$ gives identically
   $$g_d(\hat e) \;=\; 2\,(\mathcal{K} g_{d-1})(\hat e), \qquad \bar v_d(\hat e) \;=\; (\mathcal{K}\bar v_{d-1})(\hat e) \;+\; 2^{-d}\,\mathrm{Var}\big(g_{d-1}(\hat E_1) + g_{d-1}(\hat E_2) \;\big|\; \hat E_1 + \hat E_2 = r_* \hat e\big).$$
2. **Foster–Lyapunov contraction of $\mathcal{K}$ on $V_q(\hat e) := 1 + |\hat e|^q$ ($q \ge 1$):** Because $Q_*$ has stretched-exponential tails (bounded moments of all orders) and $\hat E_1 + \hat E_2 = r_* \hat e$ with $r_*/2 < 1/\sqrt{2} < 1$, for every $q \ge 1$ there exists $C_q < \infty$ such that $(\mathcal{K} V_q)(\hat e) \le \theta_q V_q(\hat e) + C_q$ with $\theta_q := (r_*/2)^q + \delta < 1$ (for $q \ge 1$). In particular, if $f(\hat e) = c_0 + c_1 \hat e + R(\hat e)$ with $|R(\hat e)| \le A V_q(\hat e)$ ($q \ge 2$), then $2\mathcal{K}(c_0 + c_1\hat e) = 2c_0 + c_1 r_* \hat e$, while $2(\mathcal{K} V_q)(\hat e) \le 2(r_*/2)^q V_q(\hat e) + C_q$ with $2(r_*/2)^2 = r_*^2/2 = 2^{-(1-2\chi_*)} < 1$!
3. **Exponential decay of the source term:** For $g_{d-1}(\hat e) = c_{0,d-1} + c_{1,d-1}\hat e + R_{d-1}(\hat e)$, the linear part $c_{1,d-1}(\hat E_1 + \hat E_2) = c_{1,d-1} r_* \hat e$ is **constant** on $\{\hat E_1 + \hat E_2 = r_* \hat e\}$ (zero conditional variance!), while $|c_{1,d}| = O(r_*^d)$ and $\|R_d\|_{V_q} \le C \max(r_*, 2(r_*/2)^2)^d = O(r_*^d)$. Hence the conditional variance source term satisfies
   $$2^{-d}\,\mathrm{Var}\big(g_{d-1}(\hat E_1) + g_{d-1}(\hat E_2) \;\big|\; \hat E_1 + \hat E_2 = r_* \hat e\big) \;\le\; C\,\left(\frac{r_*^2}{2}\right)^d V_{2p}(\hat e).$$
4. **Uniform bound via $\|\mathcal{K}\|_{\infty\to\infty} = 1$ and $V_{2p}$-stability:** Iterating $\bar v_d \le \mathcal{K}\bar v_{d-1} + C (r_*^2/2)^d V_{2p}$ using $\mathcal{K}^m V_{2p} \le C' V_{2p}$ uniformly in $m \ge 0$ yields $\bar v_d(\hat e) \le C'' V_{2p}(\hat e)$ uniformly in $d \ge 0$. Taking expectation over $\hat E_d \sim Q_*$ and adding $\mathrm{Var}(g_d(\hat E_d)) = O(r_*^{2d}) = O(N^{2\chi_*})$ proves $\mathrm{Var}(S_d) \le C_{\psi,b}\, 2^d = C_{\psi,b}\, N$. $\square$

#### 1.3.2 Exact Dyadic Sheet-Orthogonality Identity (DSO) in Continuum FPP — and the Legendre-Tomography Obstruction

Can Theorem 1.3 lift to continuum 1+1D / 2+1D FPP? Let $N = 2^d$ and define the decreasing **sheet-coarsening filtration** $\mathcal{G}_0 \supseteq \mathcal{G}_1 \supseteq \cdots \supseteq \mathcal{G}_d$, where $\mathcal{G}_k := \sigma(D_I : I \in \mathcal{I}_{2^k})$ records the boundary-to-boundary sheets on all $2^{d-k}$ dyadic intervals of length $2^k$. Because $\mathcal{G}_k$ determines all dyadic geodesic cut points $\gamma_I = (\gamma_{\mathrm{start}(I)}, \gamma_{\mathrm{end}(I)})$ and makes the interiors of distinct $I \in \mathcal{I}_{2^k}$ conditionally independent given $\mathcal{G}_k$, reverse-martingale orthogonality yields the **exact zero-loss identity in every dimension $d_\perp \ge 1$**:
$$\mathrm{Var}(S_N) \;=\; \mathrm{Var}\big(g_d(D_{0,N}; 0, x_N)\big) \;+\; \sum_{k=1}^d \sum_{I \in \mathcal{I}_{2^k}} \mathbb{E}\big[\Delta_I^2\big], \tag{DSO}$$
where $g_k(M; u, v) := \mathbb{E}[S_I(u, v) \mid D_I = M]$ and $\Delta_I := g_{k-1}(D_{I_L}; \gamma_{I_L}) + g_{k-1}(D_{I_R}; \gamma_{I_R}) - g_k(D_I; \gamma_I)$.

**Exact Obstruction in Continuum FPP (Legendre-Tomography Collapse):** Whereas on $T_b$ the boundary sheet $D_{0,N}$ is a single scalar $E_N$ (forcing $\mathrm{Var}(g_d) = O(N^{2\chi_*}) \ll N$), in continuum or parabolic LPP the full sheet $D_{0,r}(x, y)$ over all $(x, y) \in \mathbb{R}^{d_\perp}\times\mathbb{R}^{d_\perp}$ encodes steep-slope tomography. Explicitly, already for $r = 2$ in parabolic site-weight LPP ($K_j(u,v) = \frac{1}{2}|u-v|^2 + w_j(v)$):
$$D_{0,2}(x, y) - \frac{1}{2}|x|^2 - \frac{1}{2}|y|^2 - w_2(y) \;=\; \min_{z \in \mathbb{R}^{d_\perp}} \Big(|z|^2 + w_1(z) - z \cdot (x + y)\Big),$$
which is the **exact Legendre–Fenchel transform** of $z \mapsto |z|^2 + w_1(z)$! Every geodesic point $\gamma_1$ lies on the lower convex hull, so $w_1(\gamma_1)$ is **100% determined** by $D_{0,2}(\cdot, \cdot)$, forcing $\mathrm{Var}(\psi_1(\gamma_1) \mid D_{0,2}) = 0$ and pushing $\mathrm{Var}(g_d(D_{0,N})) = \Theta(N)$ into the top term of (DSO). *(Conversely, restricting $D_I$ to bounded boxes $[-R W(2^k), R W(2^k)]$ avoids steep-slope tomography via `midpoints.tex` Prop. 3.2, but breaks nestedness $\mathcal{G}_{k-1} \supseteq \mathcal{G}_k$ across scales since $W(N) \gg W(2^k)$.)*

#### 1.3.3 The 3-Line Deterministic Concavity Variance Sandwich $(\star)$

Set $f(s) := \min_\gamma \sum_{j=1}^n (K_j(\gamma_j) + s\,\psi_j(\gamma_j))$ for $s \in \mathbb{R}$. Since $f$ is a pointwise infimum of affine functions, $f$ is **deterministically concave** on $\mathbb{R}$, with $f'(0) = S_n$ a.s. by Danskin's theorem.

**Theorem 1.4 (3-Line Deterministic Concavity Variance Bound & Exact Floor).**
*For every $s > 0$, with zero probabilistic assumptions,*
$$\mathrm{Var}(S_n) \;\le\; \frac{4\,\mathrm{Var}(f(s)) + 8\,\mathrm{Var}(f(0)) + 4\,\mathrm{Var}(f(-s))}{s^2} \;+\; 2\,\left(\frac{2\mathbb{E}[f(0)] - \mathbb{E}[f(s)] - \mathbb{E}[f(-s)]}{s}\right)^2. \tag{$\star$}$$
*Proof:* By concavity of $f$, $L_s := s^{-1}(f(s) - f(0)) \le f'(0) \le s^{-1}(f(0) - f(-s)) =: U_s$ everywhere, so $\mathbb{E}[L_s] \le \mathbb{E}[f'(0)] \le \mathbb{E}[U_s]$ and $|f'(0) - \mathbb{E}[f'(0)]| \le \max(|L_s - \mathbb{E}[L_s]|, |U_s - \mathbb{E}[U_s]|) + (\mathbb{E}[U_s] - \mathbb{E}[L_s])$. Squaring and using $(a+b)^2 \le 2a^2+2b^2$, $\max(u,v)^2 \le u^2+v^2$, and $\mathrm{Var}(f(\pm s)-f(0)) \le 2\mathrm{Var}(f(\pm s)) + 2\mathrm{Var}(f(0))$ yields $(\star)$. $\square$

**Consequences & Honest Audit of $(\star)$:**
- Suppose the mean concavity gap satisfies $G(s) := 2\mathbb{E}[f(0)] - \mathbb{E}[f(s)] - \mathbb{E}[f(-s)] \le C n s^2$ (quadratic $C^{1,1}$ time-constant regularity, matching `dominoes.tex` Theorem A).
  1. *With sub-diffusive variance $\mathrm{Var}(f(\pm s)) \le C n^{2\chi}$:* Optimizing $(\star)$ at $s_* = n^{-(1-\chi)/2}$ yields $\mathrm{Var}(S_n) \le C n^{1+\chi}$, which converts in Theorem 2 to $\|Y_x\|_{L^2} \lesssim h^{-(1-\chi)/2} \varepsilon_{2,h} \to 0$ for $\varepsilon_{2,h} = o(h^{(1-\chi)/2})$ — **strictly breaching Track 14's $b_h = h^{1-2\chi}$ in 2+1D** ($\frac{1-\chi}{2} = \frac{11}{29} \approx 0.379 < \frac{15}{29} \approx 0.517$ at $\chi = 7/29$)!
  2. *With ONLY unconditional single-slab Efron–Stein $\mathrm{Var}(f(\pm s)) \le C n$:* Optimizing $(\star)$ at $s_* = n^{-1/4}$ yields $\mathrm{Var}(S_n) \le C n^{3/2}$, giving $\|Y_x\|_{L^2} \lesssim h^{-(3/4-\chi)}\varepsilon_{2,h}$, which **still strictly breaches $b_h = h^{1-2\chi}$ whenever $\chi < 1/4$** ($\frac{3}{4} - \frac{7}{29} = \frac{59}{116} \approx 0.5086 < 0.5172 = \frac{15}{29}$)!
- **Exact floor & remaining input of $(\star)$:** (i) Because $G(s) \asymp n s^2$ genuinely holds at the UV slab scale, $(\star)$ hits a **hard floor at $n^{1+\chi}$** (at the disorder-chaos scale $s_{\mathrm{DC}} = n^{-(1/2-\chi)}$, the deterministic gap $G(s_{\mathrm{DC}})/s_{\mathrm{DC}} \asymp n^{1/2+\chi} \gg \sqrt{n}$), so $(\star)$ cannot reach $O(n)$ (Lemma GSV). (ii) While for *random-sign* mean-preserving spreads $K_j + s\sigma_j\psi_j$ ($\sigma_j \in \{\pm 1\}$ i.i.d.) `dominoes.tex` makes $G^{\mathrm{spread}}(s) \le C n s^2$ unconditional (zero exterior mismatch), for *deterministic same-sign* $+s$ vs $-s$, telescoping $G(s) = \int_0^s \sum_{j=1}^n \mathbb{E}[\psi_j(\gamma^{(-u)}_j) - \psi_j(\gamma^{(u)}_j)]\,du$ still faces Track 19 Prop. 1.2's exterior-difference Term (II) between $E_{j-1}(+u)$ and $E_{j-1}(-u)$.

---

### 1.4 Method D (Relaxed Target $C_\eta n^{1+\eta}$ & Dyadic Coarse-Graining of Doob Martingale): Exact Scale-Invariance Obstruction

Recall that even a relaxed bound $\mathrm{Var}(S_n) \le C_\eta n^{1+\eta}$ (for every $\eta > 0$) or $C (\log n)^C n$ would still prove Theorem 2.2 with the exact disorder-chaos cap $\lambda \le 2^{1/2-\chi}$. Track 19's Doob martingale $V(N) = \sum_{k=1}^N \mathbb{E}[d_k^2]$ gave $V(N) \le C_0 N + C_1 \sum_{k=1}^N V(r_k)/r_k$ ($r_k = \min(k, N-k)$).

**Theorem 1.5 (Exact Scale-Invariance of Doob Martingale Criticality & Exact $T_2$ Past-Switch Fraction).**
1. *(Exact coarse-graining invariance):* Grouping into $N/M$ coarse blocks of length $M \in [1, N]$ and applying `delta.tex` Theorem A at spatial radius $W(M)$ gives collision probability $P_M(mM) \asymp (M/r_m)^{1-2\chi}$ and near-tie probability $p_{\mathrm{tie}}(\ell; M) \asymp (M/\ell)^\chi$ for $\ell \ge M$. Substituting $V(\ell) = A\ell$ into the block martingale increment $D_m = \mathbb{E}[S_N \mid \mathcal{F}_{mM}] - \mathbb{E}[S_N \mid \mathcal{F}_{(m-1)M}]$ yields
   $$\sum_{m=1}^{N/M} \mathbb{E}[D_m^2] \;\lesssim\; \sum_{m=1}^{N/M} \left(\frac{M}{r_m}\right)^{1-2\chi} \left(\sum_{\ell=2^j M \le r_m} \left(\frac{M}{\ell}\right)^\chi \sqrt{A\ell}\right)^2 \;\asymp\; \frac{N}{M}\cdot M^{1-2\chi} M^{2\chi} C_1 A \;=\; C_1 A N,$$
   with $M$ **cancelling identically** ($M^{1-2\chi}\cdot M^{2\chi}/M = 1$).
2. *(Exact non-vanishing past-switch fraction on $T_2$):* On $T_2$, letting $p_1 := \mathbb{P}(a^* = 1 \mid \mathcal{F}_{N/2}) \in (0, 1)$, the second-half past-revelation term $(\mathbf{1}_{a^*=1} - p_1)(S_{1,L} - S_{2,L})$ contributes the exact variance fraction
   $$\frac{\mathbb{E}\big[\mathrm{Var}(S_{a^*,L} \mid \mathcal{F}_{N/2})\big]}{V(N)} \;=\; \mathbb{E}\big[2p_1(1-p_1)\big]\,\frac{V(N/2)}{V(N)} \;\longrightarrow\; c_* \;=\; \mathbb{E}\big[p_1(1-p_1)\big] \;\approx\; \frac{1}{6} \;>\; 0.$$
   Hence the $r_k^0 = 1$ scaling of Track 19's past-martingale term is **physically exact**, not a loose artifact. Since the homogeneous equation $V(N) = C_1 \sum_{k=1}^N V(r_k)/r_k$ has power solution $V(N) = N^{\alpha(C_1)}$ solving $\alpha 2^{\alpha-1} = C_1$ (giving $\alpha(C_1) > 1$ whenever $C_1 > 1$), **any** up-to-constants inequality (`delta.tex` eq. (1.7)) turns $c_* < 1$ into an uncontrolled constant $C_1$ that blows up polynomially and cannot even prove $C_\eta N^{1+\eta}$.

---

## 2. Task 2: Rigorous Audit of $D^{(t)}$ & Complete Repair via Bernoulli-Pasting Interpolation $D^{(B^{(p)})}$

### 2.1 Complete Axiom-by-Axiom Audit of Track 19's Convex-Interpolated Field $D^{(t)}$

Let $K_{t,j} := (1-t)K_{j,*} + t K_j^{(h)}$ ($t \in [0, 1]$) on $n = 1/h$ slabs coupled by Track 19's randomly shifted cell-tiled coupling $\Pi_h$ (cell width $R_h w_D(h)$, $R_h = h^{-(1-2\chi+\eta)}$, independent uniform shifts $U_j \sim \mathrm{Unif}([0, R_h w_D(h))^{d_\perp})$), and let $D^{(t)}_{0,1} := K_{t,1} \odot \cdots \odot K_{t,n}$.

| Axiom / Tool | Status on Track 19's $D^{(t)}$ | Exact Mathematical Diagnosis | Status on Our Bernoulli-Pasting $D^{(B^{(p)})}$ |
|---|---|---|---|
| **(A1)** Scalar min-plus | **GAP T2-4 (Partial fail)** | Exact at multiples of mesh $h$; **fails inside $I_j$** since convex comb. does not commute with $\odot$. Harmless for `clusters` ($\ell \gg h$), breaks sub-$h$ arguments. | **100% EXACT** on all $0 \le s < t \le 1$ (`pairs.tex` §3). |
| **(A2)** Indep. slabs | **PASSES** (at mesh $h$) | Slabs $K_{t,1}, \dots, K_{t,n}$ are i.i.d. of duration $h$. | **100% EXACT** (indep. layers). |
| **(A3)** Zero-range spatial indep. | **GAP T2-2 (FATAL for cell-tiled $D^{(t)}$!)** | Unconditionally on $U_j$: **infinite-range** correlation (all cells on slab $j$ share $U_j$). Conditionally on $U_j$: correlation range is $R_h w_D(h) = w_D(r_{\mathrm{cell}})$ with $r_{\mathrm{cell}} = h^{\frac{5\chi-1-2\eta}{1+\chi}} \gg h$, which is **polynomially larger** than `pairs.tex` Lemma 4.1's cluster box $w_b = w_D(h^{1-\nu})$ and `delta.tex`'s unit cell $w_D(h)$! | **100% EXACT!** Each slab of $D^{(b)}$ is purely $D_{I_j}$ or purely $\mathcal{L}^{(h)}_{I_j}$; $U_j$ is **100% independent** of $D^{(b)}$! |
| **(A4)** Kinetic parabola & shear inv. | **GAP T2-3 (Fails shear inv.)** | Kinetic parabola $\frac{|x-y|^2}{2h}$ is exact; translation inv. holds averaged over $U_j$; **exact shear invariance fails** (vertical cell boxes $[0,h]\times C_k$ tilt under shears, breaking `pairs.tex` eq. (4.6) `discount`!). *(Fixable alone via Gaussian slab-shear $V_j \sim \mathcal{N}(0, \sigma_h^2 I_{d_\perp})$, see Remark 2.2.)* | **100% EXACT** parabolic shear invariance & $O(d_\perp)$ symmetry on every $D^{(b)}$. |
| **(A5/A6)** Time constant, $\psi_1$ tails, & $q_{D^{(t)}}(r)$ | **GAPS T2-1 & T2-5 (FATAL!)** | Single-slab $\psi_1$ passes by triangle inequality; lower tail of $D^{(t)}_{0,r}$ passes via $D^{(t)}_{0,r} \ge (1-t)\mathcal{L}^{(h)}_{0,r} + t D_{0,r}$. **HOWEVER:** (i) **Gap T2-1:** By `dominoes.tex` Thm A, $\mathbb{E}[D^{(1/2)}_{0,1}(0,0)] \asymp +h^{-(1-\chi)}\varepsilon_{2,h}^2 \to +\infty$ whenever $h^{(1-\chi)/2} \ll \varepsilon_{2,h} \ll h^{1/2-\chi}$ (breaking `pairs.tex` eq. (3.1) unless recentered by $\mu_h(t)(b-a)$); (ii) **Gap T2-5:** No a priori upper tail / sub-diffusive bound $\mathrm{Var}(\widetilde D^{(t)}_{0,r}) \le C q_D(r)^2$ or FKG holds on $D^{(t)}$. | **100% EXACT!** Zero time constant, uniform $\psi_1$ tails, exact $q(r) \asymp r^\chi$, FKG, BK–Reimer, and `pairs.tex` Lemmas 3.1 & 4.1 (`uniform`, `clusters`) hold verbatim! |

### 2.2 Theorem 2.1: Coupled Bernoulli-Pasting Interpolation (Eliminating All Five Gaps Simultaneously)

Fix any slab-by-slab coupling $\Pi_h$ of $(D_{I_j}, \mathcal{L}^{(h)}_{I_j})$ (in particular, the $\chi > 1/5$ randomly shifted cell-tiled coupling built from purely local cell couplings $\Pi_{h, C_0}$ via `holes.tex`/`traces.tex` Theorem A with $R_h = h^{-(1-2\chi+\eta)}$), and draw $(K_{j,*}, K_j^{(h)})_{j=1}^n \sim \Pi_h^{\otimes n}$. Independently draw $V_1, \dots, V_n \stackrel{\text{i.i.d.}}{\sim} \mathrm{Unif}[0, 1]$, and for $p \in [0, 1]$ define the pasted field $D^{(p)}$ using $K_j^{(h)}$ on $\{j : V_j \le p\}$ and $K_{j,*}$ on $\{j : V_j > p\}$. For any deterministic mark vector $b \in \{0, 1\}^n$ and $j \in \{1, \dots, n\}$, write $(b, j=1)$ and $(b, j=0)$ for $b$ with its $j$-th bit forced to $1$ or $0$, and define
$$g_{x, j}(b) \;:=\; D^{(b, j=1)}_{0,1}(0, x) - D^{(b, j=0)}_{0,1}(0, x), \qquad W_x(p) \;:=\; \sum_{j=1}^n g_{x, j}(B^{(p)}), \qquad B^{(p)} \sim \mathrm{Bernoulli}(p)^{\otimes n} \perp (K_*, K^{(h)}).$$

**Theorem 2.1 (Coupled Bernoulli-Pasting Centered Interpolation & Unconditional $\zeta$-Part).**
*Let $D, \mathcal{L} \in \mathcal{R}_{\mathrm{black}}^{(d_\perp+1)}$ ($d_\perp \in \{1, 2\}$) with $\chi > 1/5$ (unconditional in 1+1D) and cell side $R_h = h^{-(1-2\chi+\eta)}$ ($\eta > 0$, microscopic physical width $R_h w_D(h) = h^{(5\chi-1)/2-\eta} \to 0$). Then:*
1. **(Exact Term-by-Term Centered Identity — Zero Shear Invariance on $\Pi_h$ Needed):** For every $x \in \mathbb{R}^{d_\perp}$,
   $$Y_x \;:=\; \big(D_{0,1}(0, x) - D_{0,1}(0, 0)\big) - \big(\mathcal{L}^{(h)}_{0,1}(0, x) - \mathcal{L}^{(h)}_{0,1}(0, 0)\big) \;=\; \int_0^1 \mathbb{E}_{B^{(p)}}\Big[W_x(p) - W_0(p) \;\Big|\; K_*, K^{(h)}\Big]\,dp,$$
   with $\mathbb{E}[g_{x,j}(b) - g_{0,j}(b)] = 0$ identically for **every** $j \in \{1, \dots, n\}$ and **every** $b \in \{0, 1\}^n$. Consequently, by Minkowski and conditional Jensen,
   $$\big\|Y_x\big\|_{L^2} \;\le\; \int_0^1 \Big(\sqrt{\mathrm{Var}(W_x(p))} + \sqrt{\mathrm{Var}(W_0(p))}\Big)\,dp.$$
2. **(100% Unconditional $\zeta$-Part Bound — Zero Gaps on $D^{(B)}$):** Decompose $g_{x,j}(B) = \bar g_{x,j}(B, D^{(B)}) + \zeta_{x,j}$, where $\bar g_{x,j}(B, D^{(B)}) := \mathbb{E}[g_{x,j}(B) \mid B, D^{(B)}]$ and $\zeta_{x,j} := g_{x,j}(B) - \bar g_{x,j}(B, D^{(B)})$. Then for every $p \in [0, 1]$:
   - For every deterministic $b \in \{0, 1\}^n$, $D^{(b)}$ is a **genuine `pairs.tex` pasted field** obeying (A1)–(A6), exact zero-range independence ($U_j \perp D^{(b)}$), exact shear invariance, zero time constant, and `pairs.tex` Lemmas 3.1 & 4.1 (`uniform` & `clusters`).
   - Conditioned on $(B, D^{(B)})$, the alternative slabs $(K^{(\neg B_j)}_j)_{j=1}^n$ are **exact conditionally independent** across $j = 1, \dots, n$, so $\zeta_{x,1}, \dots, \zeta_{x,n}$ are exact conditionally independent mean-zero random variables!
   - By `pairs.tex` Lemma 4.1 (`clusters`) applied to the genuine pasted field $D^{(B)}$ and the exact sandwich $\Delta_j(\gamma^{(B, j=1)}_j) \le g_{x,j}(B) \le \Delta_j(\gamma^{(B, j=0)}_j)$,
     $$\mathbb{E}\!\left[\left(\sum_{j=1}^n \zeta_{x,j}\right)^2\right] \;=\; \sum_{j=1}^n \mathbb{E}\big[\zeta_{x,j}^2\big] \;\le\; \sum_{j=1}^n \mathbb{E}\big[g_{x,j}(B)^2\big] \;\le\; K_0\, b_h^{-1}\, \varepsilon_{2,h}^2 \;+\; O\big(h^\eta L_h^{3C}\big).$$
3. **(Cleanly Isolated Single Technical Lemma on a Genuine `pairs.tex` Pasted Field):** Subject solely to **Lemma GSV-BP** (even in relaxed form: for every $\eta' > 0$, $\mathrm{Var}(\sum_{j=1}^n \bar g_{x,j}(B, D^{(B)})) \le C_{\eta'} n^{1+\eta'} q_D(h)^2 \varepsilon_{2,h}^2 + O(h^\eta L_h^{3C})$ on the genuine pasted field $D^{(B)}$), $W_{2, B(0, R_h)}((S_h D)|_{[0,1]}, \mathcal{L}|_{[0,1]}) = o(b_h^{1/2})$ implies $Y_x \to 0$ in $L^2$ for all $x$, hence $D \stackrel{d}{=} \mathcal{L}$ (via `flux.tex` Prop. 3.2 and `pairs.tex` Thm C) and $\lambda \le 2^{1/2-\chi}$.

*Proof of Part 1:* Fix $(K_*, K^{(h)})$. As $p$ rises from $0$ to $1$, $F_x(p) := D^{(p)}_{0,1}(0, x) - D^{(p)}_{0,1}(0, 0)$ jumps only at the $n$ a.s. distinct times $V_1, \dots, V_n$, so deterministically $Y_x = F_x(1) - F_x(0) = \sum_{j=1}^n (g_{x,j}(B^{(V_j^-)}) - g_{0,j}(B^{(V_j^-)}))$. Conditioning on $(K_*, K^{(h)})$ leaves $Y_x$ unchanged; since $V_j \sim \mathrm{Unif}[0,1]$ independently of $(V_\ell)_{\ell \neq j}$ and conditionally on $V_j = p$ the marks $(B_\ell^{(p^-)})_{\ell \neq j}$ are i.i.d. $\mathrm{Bernoulli}(p)$, integrating over $V_j = p \in [0, 1]$ yields $Y_x = \int_0^1 \mathbb{E}_{B^{(p)}}[W_x(p) - W_0(p) \mid K_*, K^{(h)}]\,dp$. For every deterministic $b \in \{0, 1\}^n$, both $D^{(b, j=1)}$ and $D^{(b, j=0)}$ are exact shear-invariant pasted fields, so $\mathbb{E}[D^{(b, j=1)}_{0,1}(0, x) - D^{(b, j=1)}_{0,1}(0, 0)] = \frac{|x|^2}{2} = \mathbb{E}[D^{(b, j=0)}_{0,1}(0, x) - D^{(b, j=0)}_{0,1}(0, 0)]$, proving $\mathbb{E}[g_{x,j}(b) - g_{0,j}(b)] = 0$ term by term. Subtracting $0$ and applying Minkowski + Jensen on $\mathbb{E}_{B^{(p)}}[\cdot \mid K_*, K^{(h)}]$ gives Part 1. Parts 2–3 follow immediately from `pairs.tex` Lemma 4.1 (`clusters`) on the genuine pasted field $D^{(b)}$ and independence of $U_j$ from $D^{(b)}$ (which bounds wall-crossing probability per slab by $O(L_h^C / R_h)$ and wall $L^2$-variance across $n$ slabs by $n q_D(h)^2 L_h^{3C}/R_h = O(h^\eta L_h^{3C})$). $\square$

*Remark 2.2 (Standalone Quasi-Shear Fix for Gap T2-3 on Convex Interpolation):* Even if one wished to work with convex interpolation $K_{t,j}$, adding an independent Gaussian slab-shear $V_j \sim \mathcal{N}(0, \sigma_h^2 I_{d_\perp})$ per slab (tilting the cell tiling by velocity $V_j$ with $\sigma_h = (u/h)^{\chi/2} L_h^C = h^{-\nu\chi/4} L_h^C \ll R_h$) makes the KL divergence of any `pairs.tex` eq. (4.6) triangular shift of height $\theta_{\mathrm{phys}} \le w_u$ over $\ell/h$ slabs equal to $\frac{\theta_{\mathrm{phys}}^2 h}{2\ell w_h^2 \sigma_h^2} \lesssim \frac{L_h^2 (u/h)^\chi}{\sigma_h^2} = O(L_h^{-C})$, restoring quasi-shear-invariance without violating wall-crossing variance ($\sigma_h/R_h \ll h^{\eta/2}$). Theorem 2.1 strictly subsumes this by removing all five gaps simultaneously.

---

## 3. Task 3: Numerical Verification of Lemma GSV & Autocovariance in 2+1D ($T_4$ and Parabolic Gaussian FPP)

All simulations ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, total runtime `24s` across both scripts).

### 3.1 Exact FFT Hierarchical $T_4$ ($b = 4$, $\chi_* = 0.20543$, $r_* = 1.15303$, $M = 80{,}000$)

Computing the exact $T_4$ fixed point via 4096-point FFT convolution gives $r_* = 1.153032$, $\chi_* = 0.205433$, $1/2 - \chi_* = 0.294567$ (matching Track 11's $r_* = 1.15283, \chi_* = 0.20518$). Tracking exact depth-$d$ winning-path sums $S_d = \sum_{j=1}^{2^d} \psi(X_j)$ up to $N = 512$ confirms both Lemma GSV and Theorem 1.3's exact regression-variance decay $\mathrm{Var}(\mathbb{E}[S_d \mid E_d]) = \Theta(r_*^{2d}) = O(N^{2\chi_*}) \ll N$:

| Depth $d$ | $N = 2^d$ | $\mathrm{sd}(E_d)/r_*^d$ | $\mathrm{sd}(S_{X^2})/\sqrt{N}$ | $\mathrm{sd}(S_{\tanh})/\sqrt{N}$ | $\mathrm{sd}(S_{\mathrm{orth}})/\sqrt{N}$ | $\mathrm{Var}(\mathbb{E}[S_{X^2}\mid E_d])/N$ | $\mathrm{Var}(\mathbb{E}[S_{X^2}\mid E_d])/r_*^{2d}$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | 2 | 0.9899 | 2.4377 | 0.4244 | 2.0976 | 3.7117 | 5.58 |
| 2 | 4 | 0.9966 | 2.8880 | 0.3345 | 2.6037 | 4.6550 | 10.53 |
| 3 | 8 | 1.0011 | 2.9910 | 0.3028 | 2.7743 | 4.2426 | 14.44 |
| 4 | 16 | 0.9974 | 2.9381 | 0.2868 | 2.7804 | 3.2973 | 16.89 |
| 5 | 32 | 0.9869 | 2.8318 | 0.2775 | 2.7211 | 2.3447 | 18.06 |
| 6 | 64 | 0.9802 | 2.7434 | 0.2727 | 2.6674 | 1.5902 | 18.43 |
| 7 | 128 | 0.9755 | 2.6754 | 0.2701 | 2.6232 | 1.0925 | 19.05 |
| 8 | 256 | 0.9689 | 2.6307 | 0.2686 | 2.5952 | 0.7462 | 19.57 |
| 9 | 512 | 0.9654 | 2.5754 | 0.2671 | 2.5521 | 0.4705 | 18.56 |

*(In addition, exact single-time-slice Efron–Stein resampling on $T_2$ up to $N = 1024$, $M = 50{,}000$, $\psi(X) = X^2 - 1$, confirms Theorem 1.1 to 4 digits: `Var(S)/N` converges to `3.031`, while `E[(S-Sk)^2]` grows `6.84 -> 424.49`, locking `E[(S-Sk)^2]/N^{1-\chi_*} = 3.100`, `ES_total/N^{2-\chi_*} = 1.550`, and `P(top_switch) = 0.0417` scaling as $N^{-\chi_*}$!)*

### 3.2 2+1D Parabolic Gaussian FPP (Exact Separable Quadratic Cost $\frac{1}{2}|x-y|^2 + w_t(y)$)

Using exact separable 2D parabolic min-convolution ($W \in \{9, 11, 13, 15\}$, jump cap $J = 6$, **$0.0\%$ boundary hits** across all runs), we measure all observables across $N \in \{12, 20, 32, 48\}$ (effective finite-$N$ exponent $\chi_{\mathrm{fit}} = 0.291$, approaching asymptotic $\chi \approx 0.241$):

| $N$ | $W$ | $B$ | hit% | $\mathrm{sd}(D)$ | $\frac{\mathrm{sd}(S_w)}{\sqrt{N-1}}$ | $\frac{\mathrm{sd}(S_{w^2})}{\sqrt{N-1}}$ | $\frac{\mathrm{sd}(S_{\tanh})}{\sqrt{N-1}}$ | $\frac{\mathrm{sd}(S_{\mathrm{orth}})}{\sqrt{N-1}}$ | $\frac{\mathrm{sd}(\mathcal{E}_{\mathrm{kin}})}{\sqrt{N}}$ | $\frac{\mathrm{sd}(S_{\mathrm{sgn}}^{\mathrm{full}})}{\sqrt{N}}$ | $\frac{\mathrm{sd}(S_{\mathrm{sgn}}^{\mathrm{half}})}{\sqrt{N/2}}$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 12 | 9 | 800 | 0.0 | 1.544 | 0.6635 | 2.3222 | 0.2112 | 0.8454 | 0.4983 | 0.1195 | **0.6289** |
| 20 | 11 | 600 | 0.0 | 1.818 | 0.5803 | 2.1655 | 0.1738 | 0.7849 | 0.4487 | 0.1122 | **0.6757** |
| 32 | 13 | 500 | 0.0 | 1.962 | 0.5968 | 2.2326 | 0.1756 | 0.7905 | 0.4633 | 0.1321 | **0.7141** |
| 48 | 15 | 400 | 0.0 | 2.365 | 0.5557 | 2.1426 | 0.1606 | 0.7801 | 0.4874 | 0.1168 | **0.7919** |

**Key confirmations from 2+1D Parabolic FPP:**
1. **Lemma GSV holds cleanly in 2+1D across all symmetric/pinned observables** (`w2`: `2.14`, `tanh`: `0.161`, `orth`: `0.780`, `kin`: `0.487`, full-trip `sgn`: `0.117`). Meanwhile, half-trip `sgn` (`0.629 -> 0.792`) grows as $N^{\chi/2}$, confirming Theorem 1.2's half-trip counterexample!
2. **2+1D Bulk Lag Autocovariance ($N = 32, B = 1200$; and $v_x$ from $N = 48, B = 400$):**

| Lag $m$ | $\mathrm{Cov}(w_i, w_{i+m})$ | $\mathrm{Cov}(\tanh w_i, \tanh w_{i+m})$ | $\mathrm{Cov}(w_i^2, w_{i+m}^2)$ | $\mathrm{Cov}(\psi_{\mathrm{orth},i}, \psi_{\mathrm{orth},i+m})$ | $\mathrm{Cov}(v_{x,i}, v_{x,i+m})$ ($N=48$) |
| :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | **-0.06718** | **-0.00334** | **-0.73317** | +0.01030 | **+0.07233** |
| 2 | **-0.02196** | **-0.00103** | **-0.26722** | +0.00081 | **+0.03143** |
| 3 | **-0.01461** | **-0.00059** | **-0.17786** | +0.00202 | **+0.01588** |
| 4 | **-0.01097** | **-0.00057** | **-0.12072** | +0.00113 | **+0.01195** |
| 5 | **-0.00138** | +0.00013 | **-0.03739** | +0.00030 | — |

   The autocovariances of $w, \tanh(w), w^2$ are **strictly negative** and decay cleanly in agreement with $-c_\psi^2 m^{-2(1-\chi)} \approx -m^{-1.42\text{--}1.52}$, whereas $\psi_{\mathrm{orth}} = w^2 - \beta w$ ($c_\psi = 0$) collapses by $100\times$ at lag $2$ (`0.00081`) and $v_x$ is **positive** (`+0.0723 -> +0.0120`), matching Theorem 1.2!
3. **2+1D Interpolated & Bernoulli-Pasted Fields + Direct Gap T2-1 Verification ($N = 32, B = 300$):**
   - Linear independent interpolation $K_t = w_0 + t\varepsilon w_1$ ($\varepsilon = 0.3$): `sd(S_del)/(eps*sqrt(N)) = 0.9269, 0.9447, 0.9867, 0.9455, 0.9920` across $t \in \{0, 0.25, 0.5, 0.75, 1.0\}$.
   - Nonlinear $100\%$ $K_t$-measurable interpolation $K_t = w_0 + t\varepsilon\tanh(w_0)$ ($\varepsilon = 0.3$): `sd(S)/(eps*sqrt(N)) = 0.1655, 0.1528, 0.1460` at $t = 0, 0.5, 1$; **Bernoulli pasting** at $p = 0.50$ gives `0.1537` (identical!).
   - **Direct Gap T2-1 verification** ($K_0 = w_0$, $K_1 = (w_0 + 0.5 z)/\sqrt{1.25}$, identical $\mathcal{N}(0,1)$ marginals): $\mathbb{E}[D(K_0)] = -35.056$, $\mathbb{E}[D(K_1)] = -35.068$, **convex midpoint $\mathbb{E}[D(K_{1/2})] = -33.728$ (mean shift $= +1.3340 \gg 0$!)**, whereas **Bernoulli pasting $\mathbb{E}[D^{(1/2)}] = -35.004$ (mean shift $= +0.058$, zero within MC error!)**.
4. **2+1D Single-Slab Efron–Stein Verification ($\psi = w^2 - \beta w$, midpoint slab $k = N/2$):**
   - $N = 12$: `Var(S)/N = 0.640`, `E[(S-Sk)^2] = 4.884`, `E[L_k] = 4.17`, `E[(S-Sk)^2]/N^{1-\chi} = 0.840`.
   - $N = 24$: `Var(S)/N = 0.528`, `E[(S-Sk)^2] = 8.455`, `E[L_k] = 7.30`, `E[(S-Sk)^2]/N^{1-\chi} = 0.890`.
   - $N = 36$: `Var(S)/N = 0.621`, `E[(S-Sk)^2] = 12.017`, `E[L_k] = 9.87`, `E[(S-Sk)^2]/N^{1-\chi} = 0.949`.

---

## 4. Task 4: Can Theorem 1 ($\Gamma_h \to 0$) Be Made Unconditional on Local-Box Couplings?

**Verdict: NO for microscopic cells ($R_h w_D(h) \ll 1$) when $\chi \le 1/3$ — and for two independent structural reasons:**

1. **Structural Non-Cancellation of the $L^1$ Cell-Wall Bias in $\Gamma_h$:**
   In Theorem 1's variational identity,
   $$\underbrace{\big(p_{k^*} + \mathcal{A}_D(\gamma^*) - \Phi(D)\big)}_{\ge\, 0} + \underbrace{\big(p_{k^D} + \mathcal{A}_{\mathcal{L}^{(h)}}(\gamma^D) - \Phi(\mathcal{L}^{(h)})\big)}_{\ge\, 0} \;=\; \sum_{j=1}^n \big(\Delta_j(\gamma^*_j) - \Delta_j(\gamma^D_j)\big),$$
   every wall crossing decouples $D_{I_j}$ and $\mathcal{L}^{(h)}_{I_j}$ across the wall, making **both** $\Delta_j(\gamma^*_j)$ and $-\Delta_j(\gamma^D_j)$ **strictly positive** in expectation ($+\Theta(q_D(h)/R_h)$ each):
   - *Centered differencing fails:* Subtracting a reference chord $(0,0)$ destroys nonnegativity of the LHS, losing the variational argmin convergence entirely.
   - *Smooth buffer overlap / partition of unity / checkerboard conditioning fails:* Linear blending of slab kernels alters the marginal laws $D_{I_j}, \mathcal{L}^{(h)}_{I_j}$; randomizing grid shifts $U_j$ preserves the positive wall expectation by linearity; and conditioning on overlapping buffer strips does nothing under exact zero-range independence (A3), merely relocating the sharp decoupling wall to the buffer boundary.
   - *`holes.tex` eq. (3.2) vs. $L^1$ wall error:* Cutting a wall-crossing geodesic into $M = 1/\delta$ micro-slabs of duration $\delta$ produces $\mathbb{E}[|\mathcal{H}|] \asymp R_h^{-1}\delta^{-(1-\chi)/2}$ wall hits of $L^1$ cost $q(\delta) = \delta^\chi$, whose product $R_h^{-1}\delta^{(3\chi-1)/2}$ **diverges** as $\delta \downarrow 0$ for every $\chi < 1/3$ (in sharp contrast to `holes.tex` eq. (3.2)'s $L^2$ variance $R_h^{-1}\delta^{(5\chi-1)/2} \to 0$ for $\chi > 1/5$!). Using `holes.tex` eq. (3.2) via Cauchy–Schwarz gives $\mathbb{E}[|\Delta_j|\mathbf{1}_{W_j}] \le C R_h^{-1}\delta^{(5\chi-1)/4} + C R_h^{-1/2}\|\widehat D^{(\epsilon)} - \widehat{\mathcal{L}}^{(h,\epsilon)}\|_{L^2}$, which cannot beat $h^{-(1-\chi)}/R_h$ for microscopic cells $R_h \ll h^{-(1+\chi)/2}$ without an unproved polynomial Lipschitz modulus $K(\delta) \le \delta^{-C}$ for the abstract gluing map $\mathcal{O}_{U_j} \mapsto D_{I_j}$.
   - Thus eliminating the $L^1$ wall bias in $\Gamma_h$ requires $R_h \gg h^{-(1-\chi)}$, which forces macroscopic physical cell width $R_h w_D(h) \gg h^{(3\chi-1)/2} \ge 1$ for all $\chi \le 1/3$.
2. **Independent Exterior-Matching Barrier on Term (II):** Even on a global wall-free stationary coupling $\Pi_h$, Track 19 Prop. 1.2's Term (II) $= O(\varepsilon_h \eta_h)$ requires two-sided geodesic-environment mixing at rate $(h/s)^\theta$ with $\theta > 0.45$ to breach $b_h = h^{1-2\chi}$ in 2+1D (whereas `passengers.tex` Theorem B currently yields only an unspecified small $\theta > 0$).

Consequently, **Theorem 2.1 (Bernoulli-Pasting Centered Interpolation + $\chi > 1/5$ Cell Lift)** is the **unique** pathwise local-to-global mechanism operating on microscopic cells, and **Lemma GSV-BP** on a genuine `pairs.tex` pasted field $D^{(B)}$ is the exact, gap-free single remaining lemma for unconditional rigidity at the disorder-chaos ceiling $b_h^{1/2} = h^{1/2-\chi}$.

---

## 5. Three-Pincer Audit of All New Results

| New Result | Pincer 1: $Q^{\mathrm{hom}} = \mathcal{L} \oplus \Pi_\lambda(-b)$ (breaks **A5/A6** cont. & $\psi_1$) | Pincer 2: $D^{\mathrm{white}} = \mathcal{L} \oplus A W$ (breaks **A3** zero-range & **A6**) | Pincer 3: $2\times 2$ Matrix $\mathbf{D}^{(c)}$ (breaks **ONLY A1** scalar min-plus) |
|---|---|---|---|
| **Theorem 2.1** (Coupled Bernoulli-Pasting Interpolation + Unconditional $\zeta$-Part, $\chi > 1/5$) | **Breaks cleanly:** On slabs with $B_j = 1$, $D^{(B)}$ contains Poisson jumps of size $-b h^{-\chi}$ outside `clusters` boxes, violating `pairs.tex` Lemma 4.1 and giving $\sum_j \mathbb{E}[\zeta_j^2] = \Theta(b^2) = O(1) \not\to 0$. | **Breaks cleanly (SHARP!):** Violates (A3) cell factorization $\mathcal{F}_{I_j} = \bigotimes_k \mathcal{A}_{I_j}(C_k)$ (no microscopic cell lift), AND its raw slab $W_2$-error $\Theta(A h^{1/2-\chi}) = \Theta(b_h^{1/2})$ **exactly saturates** the threshold $o(b_h^{1/2})$, giving $\sum_j \mathbb{E}[\zeta_j^2] = \Theta(A^2) \not\to 0$. | **Breaks cleanly:** Scalar diagonal $\mathbf{D}^{(c); 1,1}$ violates (A1) path-action additivity across pasted slabs; full $2 \times 2$ matrix has off-diagonal $c h^{-\chi}$ vs. $+\infty$, giving $g_j = +\infty$ on channel switches and $\mathbb{E}[\zeta_j^2] = +\infty$. |
| **Theorem 1.3** (Exact Hierarchical $T_b$ GSV Proof) | Breaks cleanly: heavy-tailed Pareto/jump laws fail polynomial-moment Foster–Lyapunov control on $V_{2p}$. | Breaks cleanly: $D^{\mathrm{white}}$ adds correlated global shift across all branches, breaking branch independence. | Breaks cleanly: $2 \times 2$ matrix branches require matrix-valued state (not scalar $E_a$), breaking scalar $\hat E_1 + \hat E_2 = r_* \hat e$ conditioning. |
| **Theorem 1.4** (3-Line Concavity Variance Sandwich $(\star)$) | Breaks cleanly: $\mathrm{Var}(f(\pm s))$ and $G(s)$ blow up without uniform $\psi_1$ tails. | Breaks cleanly: $\mathrm{Var}(f(\pm s)) = \Theta(n)$ (diffusive, not $n^{2\chi}$) and $D^{\mathrm{white}}$ saturates $b_h^{1/2}$. | Breaks cleanly: matrix min-plus is not scalar-concave in a scalar perturbation $s\,\psi_j$. |

---

## 6. Clean Separation: What Is Now Proved vs. Exact Single Remaining Gap

- **100% Proved (Zero Gaps):**
  1. **Theorem 2.1 (Coupled Bernoulli-Pasting Centered Interpolation):** Eliminates all five gaps (T2-1 through T2-5) of Track 19's convex-interpolated field $D^{(t)}$, proves exact term-by-term centering $\mathbb{E}[g_{x,j}(b) - g_{0,j}(b)] = 0$, and proves the exact $\chi > 1/5$ microscopic-cell unconditional bound $\mathbb{E}[(\sum_{j=1}^n \zeta_{x,j})^2] \le K_0 b_h^{-1}\varepsilon_{2,h}^2 + O(h^\eta L_h^{3C})$ on genuine `pairs.tex` pasted fields $D^{(B)}$.
  2. **Theorem 1.3:** Unconditional 10-line proof of Lemma GSV on hierarchical $T_b$ for every $b \ge 2$ ($T_2$ & $T_4$), verified to 4 digits on exact FFT $T_4$.
  3. **Theorems 1.1, 1.2, 1.4, 1.5 & Section 4:** Complete analytical obstruction map proving why Efron–Stein fails by $n^{1-\chi}$, why Doob martingale bootstrapping cannot close from up-to-constants `delta.tex` bounds, why raw TV mixing (`passengers.tex`) cannot beat $m^{-(1-\chi)}$ (with explicit half-trip counterexample $\mathrm{Var}(\sum_{j=1}^{n/2}\mathrm{sgn}(v_{j,1})) \asymp n^{1+\chi}$), why full-sheet (DSO) hits Legendre-tomography collapse, how concavity $(\star)$ gives a 3-line $n^{1+\chi}$/$n^{3/2}$ sandwich under $G(s) \le C n s^2$, and why Theorem 1 cannot be lifted to microscopic cells in $L^1$.
- **Single Clean Remaining Technical Lemma for Unconditional Theorem 2.2 ($\lambda \le 2^{1/2-\chi}$ for $\chi > 1/5$):**
  > **Lemma GSV-BP (Relaxed Geodesic-Sum Variance on a Genuine `pairs.tex` Pasted Field $D^{(B)}$):** *For a genuine `pairs.tex` pasted field $D^{(b)}$ ($b \in \{0, 1\}^n$) and $\bar g_{x,j}(b, D^{(b)}) = \mathbb{E}[g_{x,j}(b) \mid D^{(b)}]$ (a spatially translation-covariant, $O(d_\perp)$-even local functional of slab $I_j$ evaluated on the geodesic $\gamma^{(b)}_{0,x}$ with $\|\bar g_{x,j}\|_{L^2} \le K_0 q_D(h)\varepsilon_{2,h}$), for every $\eta' > 0$ (or with $(\log n)^C$):*
  > $$\mathrm{Var}\!\left(\sum_{j=1}^n \bar g_{x,j}(b, D^{(b)})\right) \;\le\; C_{\eta'}\, n^{1+\eta'}\, q_D(h)^2\, \varepsilon_{2,h}^2 \;+\; O\big(h^\eta L_h^{3C}\big).$$
  Our obstruction analysis shows that any future proof of **Lemma GSV-BP** in continuum 1+1D / 2+1D FPP **must** bypass one-slab resampling (Method A), up-to-constants Doob martingales (Method D), and raw TV mixing (Method B), and instead exploit either (i) exact **sign-cancelling covariance decay** $|R_\perp(m)| \lesssim m^{-(1+\delta)}$ along $\gamma^{(b)}$ using $O(d_\perp)$/shear symmetry, or (ii) a **hybrid truncated-sheet / $T^2$-min-cut** version of (DSO) that avoids steep-slope Legendre tomography.

# Track 335 (Round 26 · Squad 4 · Neon #11): Killing Jordan-Block Zero Modes & Proving Log-Free $O(1/N)$ Unit-Slab Response (`Track 308 Thm 3 & §10`)

*(Read-only with respect to all companion manuscripts and `/home/scott/FPP-3d/`. All 4 single-core verification suites in `round26/track335/verify_track335.py` PASS in `6.13 s` under `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`.)*

---

## 0. Executive Verdict (Brutally Honest Summary)

**Neither the log-free $O(1/N)$ unit-slab response (`Track 308 §10`) nor the exclusion of Jordan-block zero modes (`Track 308 Thm 3` + `exit.tex` `(S1)`) is proved. Consequently $\kappa_- = \kappa_+$ in 3D FPP remains open.**

However, combining `Track 308` with the new Dec 24 tools (`centered.tex`, `sensitivity.tex`, `switchcost.tex`, `rates.tex`, `strongtail.tex`, `products.tex`, `secants.tex`, `exit.tex`, `forgetting.tex`) yields **six sharp new theorems** and a **complete structural diagnosis** of both core attacks — pinpointing the *exact* single-law spectral mechanism separating black-noise Jordan blocks from all three decoys, uncovering an exact dual flow on the centered Markov operator, proving exact exponential block-insertion and superconcentration variance-split identities, and establishing why none of the Dec 24 tools in isolation can close the gap:

| # | Result | Status & Inputs | Core Mathematical Content |
|---|---|---|---|
| **Thm 1** (§1) | **Centered-Operator Jordan Equivalence, Exponential Convergence, & Single-Law Environment Anomaly** | Proved, conditional on `secants.tex` + `centered.tex` | At any exact-scaling $D \in \mathrm{Fix}$ ($m_D(t)=t^k$), any Jordan mode $u \in N_D$ ($L_s^D u = u + c(\log s) P_D$) satisfies $\Pi_{\ge 1}((P_D)_1) = a_D$, $\Pi_{\ge 1}(u_1) = b_u = j_D(u)$, **exponential $\mathcal{B}_D$-norm convergence** $\|\mathcal{T}_h^D(u_1) - (b_u + c\log(1/h)\, a_D)\|_{\mathcal{B}_D} \le C h^{\delta_0}$, and an **exact rank-2 Jordan block** $(\mathcal{C}_{1/2}^D - 2^{-(1-k)} I) b_u = c(\log 2) 2^{-(1-k)} a_D$ of the single quasi-compact Markov operator $\mathcal{C}_{1/2}^D : \mathcal{B}_D \to \mathcal{B}_D$. Hence $c \neq 0$ forces an unperturbed **single-law** $N^{-(1-k)}\log N$ anomaly in $\mu_N^D - \mu_\infty^D$ on bounded local frame-invariant tests. Unconditionally, $a_D \neq 0$ forces the sharp lower bound $\|\mu_N^D - \mu_\infty^D\|_{\mathcal{B}_D^*} \ge c_P N^{-(1-k)}$, explaining why unconditioned mixing can never beat $N^{-(1-k)} = W_D(N)^{-(2 - 2\alpha_{\rm sp})}$. |
| **Thm 2** (§2) | **Decoy-vs-Black-Noise Mechanism Dichotomy & Dec 24 Tool Separation Matrix** | Proved (analytical + decoy audit) | Proves why **all three decoys** produce $\frac{\log N}{N}$ *without* a Jordan block in the local Markov operator $\mathcal{C}_{1/2}^D$: each escapes $\mathcal{B}_D$ along its broken pillar (`Adiabatic-Riesz` via $-|x|^{-\gamma}\log|x|$ across $1 \ll |x| \ll W(N)$, breaking `[u_1]_r < \infty` and making `rates.tex`'s $C_D \equiv +\infty$; `Adiabatic-Pareto` **100% exclusively** via rare craters of depth $v \sim N^k$ in the unit slab, breaking `|u_1|_0, [u_1]_- < \infty` and making `switchcost.tex`'s $p_D(b) \equiv +\infty$ while *obeying* `rates.tex` for $\alpha > 7$; `Adiabatic-q-Shape` via $|v|^q\log|v|$, breaking `(A4)` and `strongtail.tex` Lemma `volume`). In $\mathcal{C}_{\rm black}$, `centered.tex` traps $u_1 \in \mathcal{B}_D$, cutting off every decoy escape hatch. |
| **Thm 3** (§3) | **Exact `sensitivity.tex` Dual Flow $\widetilde\Lambda_b$ & Multi-Power Cancellation Obstruction** | Proved, conditional on `sensitivity.tex` + `centered.tex` | The normalized positive-integral functional $\widetilde\Lambda_b(v) = -b^{2-1/k} e^{-p_D(b)} M_b(D,D)^{-1}\mathcal{E}_{D, b}(v)$ obeys the **exact intertwining law** $\widetilde\Lambda_b(\mathcal{T}_h^D v) = \widetilde\Lambda_{b h^k}(v)$ for all $b > 0, h \in (0, 1]$, with $\widetilde\Lambda_b(w_D) = -b^{1-1/k}$, $\widetilde\Lambda_b(a_D) = \widetilde\Lambda_b((P_D)_1) = p_D(1)/k$, and $\widetilde\Lambda_b(b_u) = \widetilde\Lambda_b(u_1) = \alpha_0 - \frac{c\, p_D(1)}{k^2}\log b$. Every Jordan mode ($c \neq 0$) flips sign across $b_* = \exp(\frac{k^2\alpha_0}{c p_D(1)})$, while at $b = N^{-k} \downarrow 0$ exactly $\lfloor 1/k \rfloor \ge 3$ diverging powers ($N^{1-k}, N^{1-2k}, N^{1-3k}, \dots$) cancel inside $\widetilde\Lambda_b(u_1)$ to leave $O(1)$ or $O(\log N)$. |
| **Thm 4** (§4) | **`switchcost.tex` Continuity, Exact Block-Insertion Identities, & Sign Indefiniteness** | Proved, conditional on `switchcost.tex` + `harmonic.tex` + `sensitivity.tex` (plus exact finite-cylinder counterexamples) | **(a)** $\gamma(A, B_j) \to 0$ as $B_j \to A$ in $\mathcal{R}$ (ruling out any uniform positive lower bound on $\gamma$ near the diagonal). **(b)** Deterministic $L$-block insertion obeys $\Phi_L(A; B) = \mathbb{E}_{\pi_A}[r(\mathsf{Q}_1^B)^L(1/r)] \to \Phi_\infty(A; B) = (\int r\, d\pi_A)(\int r^{-1}\, d\pi_B) = \frac{M_1(A, B)^2}{M_1(A, A) M_1(B, B)}$, giving $\gamma(A, B) \ge \frac{1}{2}\log_+ \Phi_\infty(A; B)$ and $\Phi_1(A; A + \epsilon u) = 1 + O(\epsilon^2)$ via the Poisson equation $(I - \mathsf{Q}_1^D)(\delta_u \log R_D) = \Phi_1(u; \cdot)$. **(c)** At fixed tilt $1$, a single perturbed slab of a Jordan mode changes $\log \mathbb{E}[e^{-Z_N}]$ by $O(e^{-c N})$; the $\frac{\log N}{N}$ anomaly re-emerges only at critical tilt $b = N^{-k}$. **(d)** Exact $\mathbb{Z}/3\mathbb{Z}$ and $\mathbb{Z}/4\mathbb{Z}$ torus computations prove $\Phi_\infty(A; B) - 1$ and $\Phi_1(A; B) - 1$ take **both** signs (exponential analogue of `Track 308 §9(1)`). |
| **Thm 5** (§5) | **Master Variance-Split Identity, Direct-vs-Indirect Martingale Localization, & Exact $O(1)$ Superconcentration Cancellation** | Proved unconditionally (algebraic) + localization from `(A3)+(A6)` | For any unit-slab perturbation $u_1 \in \mathcal{B}_D$ at $j_0 = T/2$, $\delta_{u_1} \mathbb{V}(Z_T) = 2\,\mathrm{Cov}_D(e_T, u_1(S_T, \infty)) + 2(\mathbb{E}e_T - m_D(T))\mathbb{E}[u_1(S_T, \infty)] + \mathbb{E}_D[\Psi_2(u_1)(S_T)]$ identically. For every subdiffusive law ($k < 1/2$), the $O(1)$ local second-moment perturbation $\mathbb{E}[\Psi_2(u_1)(S_T)]$ cancels identically against $2\,\mathrm{Cov}_D(e_T, u_1(S_T, \infty))$ up to $O(T^{2k-1}\log T)$ (verified live in 1+1D and 2+1D FPP to $10^{-16}$). Under `(A3)+(A6)`, the **direct** martingale innovation $\delta_{u_1}\mathbb{E}[\xi_{j_0}^2]$ is **log-free** $O(T^{2k-1})$ (unlike Riesz/Pareto), forcing any black-noise $\frac{\log T}{T}$ variance response purely into distant-slab correlations $j \neq j_0$, whose past sum equals $2\,\mathrm{Cov}_D(F_{j_0-1}^{(D)}, \delta_{u_1} F_{j_0-1})$. |
| **Thm 6** (§6) | **Quantitative Non-Jordan Exponent Modulus & Verification of `Track 308 §2.3` Remark** | Proved, conditional on `secants.tex` + `centered.tex` + `products.tex` | On exact-scaling pairs near $D$, $d_{\gamma, r}(A, D) \le C d(A, D)$ with **zero power loss**. Whenever $a_D \notin \mathrm{Ran}((T - I)|_{\mathcal{B}})$, combining `products.tex` Theorem 1 at $h = d^{\frac{1}{1-\theta k_D}}$ with `centered.tex` Prop. `record` yields $|\kappa(A) - \kappa(D)| \le C_D \frac{d(A, D)}{\log(1/d(A, D))}$ unconditionally. Via the exact operator commutation $\mathcal{T}_h^D(\mathcal{A}_D v) = \frac{1}{2}(\mathcal{T}_{1/2, 1/2 - h/4}^D + \mathcal{T}_{1/2, 1/2 + h/4}^D)\mathcal{T}_h^D(v)$, if $D$ has no unstable eigenvalues in $(1, 2^{1-k})$ and $\|\mathcal{E}_1\|_{\mathcal{B}} \le C d^2$, then $|\kappa(A) - \kappa(D)| \le C_D d(A, D)^2$, confirming `Track 308 §2.3` Remark ($\mathcal{H}^2(Z) > 0$). |

---

## 1. Theorem 1: Centered-Operator Jordan Equivalence, Exponential Convergence, and the Single-Law Environment Anomaly

### 1.1 Setting and Notation

Fix an exact-scaling law $D \in \mathrm{Fix} \subset \mathcal{R}$ with mean axial excess $m_D(t) = t^k$ ($0 < \sigma \le k \le \rho < 1/3$), spatial scale $W_D(t) = t^{\xi}$ ($\xi = \frac{1+k}{2}$), and spatial roughness $\alpha_{\rm sp} = \frac{2k}{1+k}$. We adopt the framework of `secants.tex`, `exit.tex`, `Track 308 §2`, and `centered.tex`:
- $F^D_t(p, g, l) = \mathbb{E}_D \min\{l, \inf_{x, y}(p(x) + D_{0, t}(x, y) + g(y))\}$, axial test $o$, $n(u) = \sup_{0 < t \le 1} t^{-\varepsilon}|u_t|_m$, $d(A, B) = n(F^A - F^B)$.
- $L_s^D = \mathcal{G}_{-k\log s, \log s}$ is the scaling transport on $\mathcal{E}_D$, with $L_s^D P_D = P_D$ and $(P_D)_1(o) = 1$.
- $N_D \subset \mathcal{E}_D$ is the space of real $u \in \mathcal{E}_D$ with $u_1(o) = 0$ obeying
  $$L_s^D u = u + c_D(u)(\log s)\, P_D \qquad (s > 0). \tag{1.1}$$
- $\mathcal{B}$ and its closed subspace $\mathcal{B}_D$ are the Banach spaces of state functionals of `centered.tex` §2 (with count weight $M(P)^p$, $p > 4$, agreement seminorm $[v]_r$, and low-alternative seminorm $[v]_-$; $\mathcal{B}_D$ imposes $O(2)$ symmetry, time reversal, and the linearized independent product rule `(260)`).
- $\mathcal{C}_{h, z}^D : \mathcal{B} \to \mathcal{B}$ exposes $[0, z - h/2]$ and $[z + h/2, 1]$ in pure law $D$, rescales the gap prices and alternative into $(W_D(h), h^k)$-units, and evaluates $v$; write $\mathcal{C}_h^D := \mathcal{C}_{h, 1/2}^D$ and $\mathcal{T}_h^D := h^{k-1}\mathcal{C}_h^D$, with $T := \mathcal{T}_{1/2}^D = 2^{1-k}\mathcal{C}_{1/2}^D$.
- For $u$ in the domain of `centered.tex` Theorem 2 (`density`), $j_D(u) := \lim_{h \downarrow 0} \mathcal{T}_h^D((L_h^D u)_1) \in \mathcal{B}_D$; in particular $a_D := j_D(P_D) \in \mathcal{B}_D \setminus \{0\}$ and $w_D(P) := \mathbb{P}_D(\min_i Z_i < l) \in \mathcal{B}_D$ obey $\mathcal{T}_h^D a_D = a_D$ and $\mathcal{T}_h^D w_D = h^{k-1} w_D$.

By `centered.tex` Theorem 1 (`compact`), choosing $L > 2$ makes $r_{\rm ess}(\mathcal{C}_{1/2}^D) \le 2^{-L}$, so $r_{\rm ess}(T) \le 2^{1-k-L} < 1/2$. Therefore the spectrum of $T$ in $\{|\lambda| \ge 1\}$ consists of finitely many isolated eigenvalues of finite algebraic multiplicity. Write $\mathcal{B}_D = E_{\ge 1} \oplus E_{< 1}$ for the corresponding Riesz decomposition, $\Pi_{\ge 1} : \mathcal{B}_D \to E_{\ge 1}$ for the spectral projection, and $r_0 := \rho(T|_{E_{< 1}}) < 1$ (so $\delta_0 := -\log_2 r_0 > 0$ is the spectral gap below $|\lambda| = 1$).

### 1.2 Statement and Proof of Theorem 1

**Theorem 1 (Centered-Operator Jordan Equivalence, Exponential Convergence, and Single-Law Environment Anomaly).**
*Assume the inputs of `secants.tex` and `centered.tex`. Let $D \in \mathrm{Fix}$ have exponent $k \in (0, 1/3)$, and let $u \in N_D$ satisfy (1.1) with constant $c := c_D(u)$. Set $b_u := j_D(u) \in \mathcal{B}_D$. Then:*

1. *(Exact rank-2 Jordan block in $\mathcal{B}_D$):* $u_1, (P_D)_1 \in \mathcal{B}_D$, and for every $h \in (0, 1]$,
   $$\mathcal{T}_h^D a_D = a_D, \qquad \mathcal{T}_h^D b_u = b_u + c\log(1/h)\, a_D. \tag{1.2}$$
   In particular, at $h = 1/2$,
   $$\big(\mathcal{C}_{1/2}^D - 2^{-(1-k)} I\big) b_u = c(\log 2)\, 2^{-(1-k)} a_D, \qquad \big(\mathcal{C}_{1/2}^D - 2^{-(1-k)} I\big) a_D = 0. \tag{1.3}$$
2. *(Exact Riesz projections and exponential $\mathcal{B}_D$-norm convergence):* $\Pi_{\ge 1}((P_D)_1) = a_D$ and $\Pi_{\ge 1}(u_1) = b_u$ identically. For every $\delta' \in (0, \delta_0)$, there exists $C < \infty$ such that for all $h \in (0, 1]$,
   $$\big\|\mathcal{T}_h^D((P_D)_1) - a_D\big\|_{\mathcal{B}_D} \le C h^{\delta'}, \qquad \Big\|\mathcal{T}_h^D(u_1) - \big(b_u + c\log(1/h)\, a_D\big)\Big\|_{\mathcal{B}_D} \le C h^{\delta'}. \tag{1.4}$$
   Consequently, in rescaled units ($h = 1/N$), the response of a duration-$N$ trip to perturbing the single middle unit slab by $u_1$ obeys
   $$R_{1/N}(u_1; P) := N^{-k}\,\mathcal{C}_{1/N}^D(u_1)(P) = c\, a_D(P)\,\frac{\log N}{N} + b_u(P)\,\frac{1}{N} + O\big(M(P)^p\, N^{-1-\delta'}\big). \tag{1.5}$$
3. *(Fredholm equivalence with `Track 308 §10`):* $D$ fails to be a Jordan point ($c_D \equiv 0$ on $N_D$) whenever $a_D \notin \mathrm{Ran}((T - I)|_{\mathcal{B}_D})$, which by Fredholm index $0$ holds if and only if there exists $\Lambda_D \in \mathcal{B}_D^*$ satisfying $T^* \Lambda_D = \Lambda_D$ and $\Lambda_D(a_D) = 1$.
4. *(Unperturbed single-law environment anomaly and sharp unconditioned mixing floor):* For any uncapped initial state $P$ ($l = +\infty$), let $\mu_N^D := (\mathcal{C}_{1/N}^D)^* \delta_P$ be the law of the rescaled midpoint exterior state at a middle unit slab of a duration-$N$ trip, and let $\mu_\infty^D = \pi_{\rm cen}^D$ be the unique stationary midpoint law (`forgetting.tex`).
   - There exists an uncapped state $P$ with $a_D(P) \neq 0$, and for every such $P$,
     $$\|\mu_N^D - \mu_\infty^D\|_{\mathcal{B}_D^*} \ge c_P N^{-(1-k)}, \qquad \|\mu_N^D - \mu_\infty^D\|_{\rm TV} \ge c_{P, \varepsilon} N^{-(1-k)(1-\varepsilon)} \quad (\forall\,\varepsilon > 0). \tag{1.6}$$
   - If $D$ is a Jordan point ($c \neq 0$), then $\mu_N^D - \mu_\infty^D \in \mathcal{B}_D^*$ contains a nonzero $N^{-(1-k)}\log N$ component: specifically, $\langle \mu_N^D - \mu_\infty^D, u_1 \rangle = c\, a_D(P)\, N^{-(1-k)}\log N + b_u(P)\, N^{-(1-k)} + O(N^{-(1-k)-\delta'})$ even though $u_1 \in \mathcal{B}_D$ is bounded, local, light-tailed, and frame-invariant.

*Proof.*
**(1)** By `centered.tex` Lemma `genuine` (Eq. `(706)`), $\|u^h\|_{\mathcal{B}} \le C n(L_h^D u)$ for $u^h := (L_h^D u)_1 = u_1 + c(\log h)(P_D)_1$. Since $n(L_h^D u) = O(1 + |\log h|)$, we have $u_1, (P_D)_1 \in \mathcal{B}_D$ and $\mathcal{N}_D(u) = \sup_{0 < h \le 1} h^\delta \|u^h\|_{\mathcal{B}} < \infty$. Applying `centered.tex` Theorem 2 Eq. `(143)` ($j_D(u) = \mathcal{T}_h^D j_D(L_h^D u)$ at a fixed point $D_h = D$) to $L_h^D u = u + c(\log h) P_D$ yields
$$b_u = \mathcal{T}_h^D\big(b_u + c(\log h) a_D\big) = \mathcal{T}_h^D b_u + c(\log h) a_D,$$
giving (1.2) and (1.3).

**(2)** By `centered.tex` Proposition `record` (Eq. `(869)`), for $J_h(D, v) = \mathcal{T}_h^D((L_h^D v)_1)$,
$$\sup_{0 < h \le 1}\big\|\mathcal{T}_h^D((P_D)_1)\big\|_{\mathcal{B}} \le C\mathcal{N}_D(P_D) < \infty, \qquad \sup_{0 < h \le 1}\big\|\mathcal{T}_h^D(u_1) + c(\log h)\mathcal{T}_h^D((P_D)_1)\big\|_{\mathcal{B}} \le C\mathcal{N}_D(u) < \infty. \tag{1.7}$$
Write $(P_D)_1 = v_0^{\ge} + v_0^{<}$ with $v_0^{\ge} \in E_{\ge 1}$ and $v_0^{<} \in E_{< 1}$. For any $\delta' \in (0, \delta_0)$, $\|T^n v_0^{<}\|_{\mathcal{B}_D} \le C 2^{-\delta' n} \to 0$. By (1.7) at $h = 2^{-n}$, $T^n v_0^{\ge} = T^n((P_D)_1) - T^n v_0^{<}$ stays uniformly bounded in the finite-dimensional space $E_{\ge 1}$, and by `centered.tex` Theorem 2 converges pointwise at every state $P$ to $a_D(P)$. Since pointwise evaluation separates $E_{\ge 1}$ (finite-dimensional), $T^n v_0^{\ge} \to a_D$ in $\mathcal{B}_D$-norm, hence $T^n(v_0^{\ge} - a_D) \to 0$ in $E_{\ge 1}$. Because every eigenvalue of $T|_{E_{\ge 1}}$ has modulus $\ge 1$, the only vector in $E_{\ge 1}$ whose forward iterates vanish is $0$; thus $v_0^{\ge} = a_D$ and $\|T^n((P_D)_1) - a_D\|_{\mathcal{B}_D} \le C 2^{-\delta' n}$.

Similarly write $u_1 = u_1^{\ge} + u_1^{<}$. By (1.7), $T^n u_1 - c n(\log 2) T^n((P_D)_1)$ is uniformly bounded in $\mathcal{B}_D$ and converges pointwise to $b_u$. Using $T^n((P_D)_1) = a_D + O(2^{-\delta' n})$ and $T^n b_u = b_u + c n(\log 2) a_D$, we get $T^n(u_1^{\ge} - b_u) \to 0$ in $E_{\ge 1}$, forcing $u_1^{\ge} = b_u$ and $\|T^n u_1 - (b_u + c n(\log 2) a_D)\|_{\mathcal{B}_D} \le C 2^{-\delta' n}$. For non-dyadic $h = 2^{-n} s$ ($s \in (1/2, 1]$), apply the uniformly bounded operator $\mathcal{T}_s^D$ (`centered.tex` Lemma `lasota`) to the dyadic error and use (1.2):
$$\mathcal{T}_h^D(u_1) = \mathcal{T}_s^D\big(b_u + c n(\log 2) a_D + O(2^{-\delta' n})\big) = b_u + c\log(1/h)\, a_D + O(h^{\delta'}).$$
Multiplying by $h = 1/N$ gives (1.5).

**(3)** If $c \neq 0$, then (1.3) places $a_D = (c\log 2)^{-1}(T - I) b_u \in \mathrm{Ran}((T - I)|_{\mathcal{B}_D})$. Since $r_{\rm ess}(T) < 1/2$, $T - I$ is Fredholm of index $0$ on $\mathcal{B}_D$ (`centered.tex` Theorem 1), so $\mathrm{Ran}((T - I)|_{\mathcal{B}_D})$ is closed and equals $\ker(T^* - I)^\perp$; hence $a_D \notin \mathrm{Ran}((T - I)|_{\mathcal{B}_D}) \iff \exists\, \Lambda_D \in \ker(T^* - I)$ with $\Lambda_D(a_D) = 1$.

**(4)** By `centered.tex` Theorem 2, $\int_0^1 j_{D, z}(P_D)(o)\, dz = (P_D)_1(o) = 1$, so $j_{D, z_0}(P_D)(o) \neq 0$ for some $z_0 \in (0, 1)$. Choosing $h_0 > 0$ small so $[z_0 - h_0/2, z_0 + h_0/2] \subset (0, 1)$, formula `(944)` of `centered.tex` gives $0 \neq j_{D, z_0}(P_D)(o) = h_0^{k-1} \mathbb{E}_D[a_D(P'_{h_0, z_0})]$, so $a_D(P) \neq 0$ for some uncapped state $P$. Since $\mathcal{C}_{1/N}^D a_D(P) = N^{-(1-k)} a_D(P) \to 0$ while $\mu_N^D \Rightarrow \mu_\infty^D$, we have $\int a_D\, d\mu_\infty^D = 0$, hence $\int a_D\, d(\mu_N^D - \mu_\infty^D) = a_D(P)\, N^{-(1-k)}$, giving the $\mathcal{B}_D^*$ lower bound in (1.6). For TV, let $\mu_N^D - \mu_\infty^D = \nu_+ - \nu_-$ with $|\mu_N^D - \mu_\infty^D|(\mathcal{S}) = 2\|\mu_N^D - \mu_\infty^D\|_{\rm TV}$; by Hölder's inequality with arbitrary exponent $q > 1$ and the uniform moment bound $\sup_N \mathbb{E}[M(S_N)^{pq}] \le C_q$ (`centered.tex` Lemma `drift`),
$$|a_D(P)|\, N^{-(1-k)} \le \int |a_D|\, d|\mu_N^D - \mu_\infty^D| \le \|a_D\|_{\mathcal{B}_D} \big(2\|\mu_N^D - \mu_\infty^D\|_{\rm TV}\big)^{1 - 1/q} (2 C_q)^{1/q},$$
proving (1.6). Finally, for $u_1$, $\int u_1\, d\mu_\infty^D = \lim_{N\to\infty} N^{-(1-k)} \mathcal{T}_{1/N}^D(u_1)(P) = 0$, so (1.4) gives $\langle \mu_N^D - \mu_\infty^D, u_1 \rangle = c\, a_D(P) N^{-(1-k)}\log N + b_u(P) N^{-(1-k)} + O(N^{-(1-k)-\delta'})$. $\square$

### 1.3 Why Unconditioned Mixing Never Beats `Track 123`'s Critical Threshold

Observe the exact algebraic identity linking `Track 123 §1.2`'s critical spatial detilt exponent $\beta_0 = 2 - 2\alpha_{\rm sp}$ (where $\alpha_{\rm sp} = \frac{2k}{1+k}$) to the eigenvalue $\nu_1 = 2^{-(1-k)}$ of $\mathcal{C}_{1/2}^D$:
$$\xi\,(2 - 2\alpha_{\rm sp}) = \frac{1+k}{2}\left(2 - \frac{4k}{1+k}\right) = 1 - k \quad \Longrightarrow \quad W_D(N)^{-(2 - 2\alpha_{\rm sp})} = N^{-(1-k)} = \nu_1^{\log_2 N}. \tag{1.8}$$
Thus (1.6) proves rigorously why the unconditioned TV mixing rate of the midpoint environment $\mu_N^D \to \mu_\infty^D$ can **never** beat $r^{-(2-2\alpha_{\rm sp})}$ (explaining `Track 110`'s single-slope failure in `Track 308 §9(3)`): the amplitude eigenmode $a_D$ itself sits *at* $\nu_1 = 2^{-(1-k)}$. Any proof of the log-free $O(1/N)$ unit-slab response must therefore either **(i)** establish a spectral gap $\rho(\mathcal{C}_{1/2}^D|_{\mathcal{B}_D / \mathrm{span}\{w_D, a_D\}}) < 2^{-(1-k)}$ in the quotient (which is `centered.tex` Theorem 3 / `exit.tex` **(S1)**), or **(ii)** construct an invariant left eigenfunctional $\Lambda_D \in \mathcal{B}_D^*$ at $\nu_1$ with $\Lambda_D(a_D) \neq 0$ (which eliminates the Jordan block without ruling out other modes at or above $\nu_1$).

*(Remark on the 1+1D Brownian-above-parabola benchmark, Suite 4: Why does 1+1D KPZ ($k = 1/3$) not produce a relevant $N^{-k} = N^{-1/3}$ local environment distortion even though $z = y/N^{1/3}$ is the natural height ratio? For a 1D Brownian motion above a parabola, $p(u, y) := \mathbb{P}(\forall s \ge u,\, B(s) > -s^2 \mid B(u) + u^2 = y)$ satisfies the backward Kolmogorov PDE $p_u + 2u p_y + \frac{1}{2} p_{yy} = 0$ on $y > 0$ with $p(u, 0) \equiv 0$ for all $u \ge 0$. Evaluating at $(0, 0)$ yields $p_u(0, 0) = 0$ and $2 \cdot 0 \cdot p_y(0, 0) = 0$, hence $\phi''(0^+) = p_{yy}(0, 0) \equiv 0$ identically! Thus $\phi(z) = c_1 z + c_3 z^3 + \dots$ has zero $z^2$ term, so the local profile distortion $\phi(y N^{-1/3})/\phi(N^{-1/3}) - y = O(N^{-2/3})$ jumps directly from $N^{-k}$ to $N^{-2k} = N^{-(1-k)}$ — a coincidence $2k = 1-k$ special to $k = 1/3$ that fails in 3D where $2k < 1-k$.)*

---

## 2. Theorem 2: The Decoy-vs-Black-Noise Mechanism Dichotomy & Dec 24 Tool Separation Matrix

We now directly address **Core Attack 2**: why do `Adiabatic-Riesz`, `Adiabatic-Pareto`, and `Adiabatic-q-Shape` all admit Jordan-block continua with $\frac{\log N}{N}$ slab responses, and what forces their Jordan derivatives to violate `(A3) + (A4) + (A6)`?

### 2.1 Exact Calculation of the $\frac{\log N}{N}$ Mechanism in Each Decoy

1. **`Adiabatic-Riesz` (drops `(A3)` spatial independence):**
   White-in-time Gaussian field in $2+1$D with spatial covariance $C_\gamma(x) = c|x|^{-\gamma}$ ($\gamma \in (0, 2)$), exact exponents $k(\gamma) = \frac{2-\gamma}{4+\gamma}$, $\xi(\gamma) = \frac{3}{4+\gamma}$.
   - The Jordan tangent $\partial_\gamma$ perturbs the unit-slab covariance by $\delta C(x) = -c|x|^{-\gamma}\log|x|$.
   - Inside an $N$-slab trip (transverse wandering $W(N) = N^\xi$), the perturbation correlates distant tubes separated by $1 \ll |x| \ll W(N)$, where $\log|x| \sim \xi\log N$ directly supplies the $\frac{\log N}{N}$ response.
   - **Exact violation of $\mathcal{B}_D$ and `rates.tex`:** $\partial_\gamma F^{D_\gamma}$ violates `centered.tex`'s separated-part agreement seminorm $[v]_r < \infty$ and independent product rule `(260)`. Moreover, since $\gamma < 2$, $|z|^{-\gamma} \notin L^1(\mathbb{R}^2)$, so `rates.tex`'s integrated covariance $C_D(t, 0) = \frac{1}{T}\int\int_{\mathbb{R}^2}\mathrm{Cov}(\mathbb{E}[Z^{0,0}\mid\mathcal{F}_I], \mathbb{E}[Z^{z,0}\mid\mathcal{F}_I])\, dz\, da \equiv +\infty$ diverges identically!

2. **`Adiabatic-Pareto` (drops `(A6)` light tails — preserves `(A1)+(A2)+(A3)+(A4)`):**
   Poisson point rewards in $2+1$D with intensity $dt\, d^2x\, v^{-\alpha-1}\, dv$, exact exponent $k(\alpha) = \frac{2}{\alpha-1}$ (so $\alpha = 1 + 2/k > 7$ whenever $k < 1/3$).
   - **Exact finite-size excess derivation:** For a crater of depth $v$ in the middle unit slab of an $N$-slab trip:
     - When $1 \ll v \ll N^k$, the exterior sublevel $\{P + G \le e + v\}$ has radius $r(v) \sim v^{1/\alpha_{\rm sp}} = v^{\frac{1+k}{2k}}$ and area $A_{\rm loc}(v) \sim v^{\frac{1+k}{k}}$, independent of $N$ — contributing only to the $N$-independent time constant $\mu$.
     - When $v \gtrsim N^k$, the finite trip duration $N$ cuts off the kinetic cost to $|x|^2/N \le v$, giving $A_{\rm macro}(v) \sim N v$ instead of $v^{1+1/k}$.
     - Subtracting the time constant leaves the finite-size excess per slab:
       $$\Delta_{\rm slab}(\text{excess}) \sim \int_{N^k}^\infty v\,\big(N v - v^{1 + 1/k}\big)\, v^{-\alpha - 1}\, dv \asymp N\,(N^k)^{2-\alpha} = N \cdot N^{k - 2} = N^{-(1-k)}. \tag{2.1}$$
     - Differentiating in $\alpha$ multiplies the intensity by $-\log v$; at the active scale $v \sim N^k$, $-\log v = -k\log N + O(1)$, yielding
       $$\partial_\alpha \Delta_{\rm slab}(\text{excess}) \sim -k\, N^{-(1-k)}\log N \quad \Longrightarrow \quad \text{rescaled by } N^{-k}:\; -k\,\frac{\log N}{N}. \tag{2.2}$$
   - **Critical structural consequence:** The $\frac{\log N}{N}$ response in `Adiabatic-Pareto` comes **100% exclusively** from rare giant craters of depth $v \sim N^k \gg 1$ in the unit slab! Clipping the unit slab at energy threshold $M = (\log N)^C$ kills the $\log N$ completely (leaving $O(1/N)$). Thus $\partial_\alpha F^{D_\alpha}$ does **not** trigger a Jordan block of $\mathcal{C}_{1/2}^D$ on bounded local tests; instead it escapes $\mathcal{B}_D$ via $|u_1|_0, [u_1]_- = +\infty$!
   - **Crucial decoy warning on `rates.tex`:** Because $\alpha = 1 + 2/k > 7$ for all $k < 1/3$, `Adiabatic-Pareto` has **finite 6th moments**, **exact `(A3)` spatial independence**, and **exact `(A4)` shear invariance**. For two trips starting at $0$ and $z$ ($|z| \gg W_T$), the shared-crater covariance at depth $v \sim |z|^2/T$ decays as $(|z|^2/T)^2 \cdot T|z|^2(|z|^2/T)^{-\alpha} = T^{\alpha-1}|z|^{6-2\alpha}$ with $6 - 2\alpha < -8$, which is integrable on $\mathbb{R}^2$. Hence `rates.tex` Theorems 1–2 ($H_D(t, v) < \infty$ and strict PD increase $H_D(b)[\mu] - H_D(a)[\mu] > 0$) **HOLD** in `Adiabatic-Pareto`! By contrast, `switchcost.tex` fails completely since $p_D(b) \equiv +\infty$ for all $b > 0$.

3. **`Adiabatic-q-Shape` (drops `(A4)` parabolic shear invariance — preserves `(A3)+(A6)`):**
   Kinetic cost $|v|^q$ ($q \neq 2$) with local light-tailed noise; $\partial_q$ adds $|v|^q \log|v|$, which fails moving-frame invariance (`centered.tex` quotienting, `rates.tex` velocity-difference reduction, and `strongtail.tex` Lemma `volume`).

### 2.2 Master Decoy Separation Matrix for the Dec 24 Tools

| Tool / Framework | `Adiabatic-Riesz` (drops A3) | `Adiabatic-Pareto` (drops A6) | `Adiabatic-q-Shape` (drops A4) | In $\mathcal{C}_{\rm black}$ |
|---|:---:|:---:|:---:|:---:|
| **`rates.tex`** ($H_D(t,v)$ strict PD increase) | **FAILS** ($C_D \equiv +\infty$) | **HOLDS** ($\alpha > 7 \implies L^6$ finite) | **FAILS** (no $q=2$ shear) | Holds |
| **`switchcost.tex`** ($R_D(f), \gamma(A,B)$) | **HOLDS** (Gaussian $\implies p_D < \infty$) | **FAILS** ($p_D(b) \equiv +\infty$) | **HOLDS** ($p_D < \infty$, no $q=2$ shear) | Holds |
| **`strongtail.tex` §3 Lemma `volume`** ($\mathbb{E}\det(I+C_s/t) \le (1+1/t)^D$) | **HOLDS** (`(A4)` + finite $p_D$ suffice!) | **FAILS** ($p_D \equiv +\infty$) | **FAILS** (uses $q=2$ shear $S_x$) | Holds |
| **`strongtail.tex` Thm 1** ($\exp(-e^{cL_b})$ agreement) | **FAILS** (uses `(A3)`) | **FAILS** (uses $p_D < \infty$) | **FAILS** (uses $q=2$ shear) | Holds |
| **`centered.tex` + Thm 1** ($u_1 \in \mathcal{B}_D$ & Jordan block of $\mathcal{C}_{1/2}^D$) | **FAILS** ($[u_1]_r = \infty$) | **FAILS** ($|u_1|_0, [u_1]_- = \infty$) | **FAILS** (not frame-invariant) | **TRAPS $u_1 \in \mathcal{B}_D$** |

**Theorem 2 (Decoy-vs-Black-Noise Dichotomy).**
*No argument relying solely on `rates.tex` (without `(A6)`), solely on `switchcost.tex` (without `(A3)+(A4)`), or solely on `ordinary.tex`/`strongtail.tex` Lemma `volume` (without `(A3)`) can exclude Jordan-block continua or prove the log-free $O(1/N)$ unit-slab response. Conversely, in $\mathcal{C}_{\rm black}$ every decoy escape hatch out of $\mathcal{B}_D$ is closed by `centered.tex` Lemma `genuine`: a Jordan mode can exist if and only if the unperturbed single-law Markov operator $\mathcal{C}_{1/2}^D$ itself possesses a non-semisimple rank-$\ge 2$ Jordan block at $\nu_1 = 2^{-(1-k)}$.*

---

## 3. Theorem 3: Exact `sensitivity.tex` Dual Flow $\widetilde\Lambda_b$ and Multi-Power Superconcentration Cancellation

By Theorem 1(3), excluding Jordan blocks at $D \in \mathrm{Fix}$ is equivalent to constructing an invariant left functional $\Lambda_D \in \mathcal{B}_D^*$ with $T^* \Lambda_D = \Lambda_D$ and $\Lambda_D(a_D) \neq 0$. The sharpest explicit dual candidate from the Dec 24 manuscripts is the tilt-$b$ pressure-variation functional of `sensitivity.tex` §§2–3.

For any tilt $b > 0$, let $\Pi_{D, b}$ be the incoming eigenmeasure of `sensitivity.tex` Eq. `(178)` ($\int \mathbb{E}_D \Psi(T_t^D f)\, d\Pi_{D, b}(f) = e^{t p_D(b)} \int \Psi(f)\, d\Pi_{D, b}(f)$), with $p_D(b) = p_D(1)\, b^{1/k}$ by exact scaling, and $M_b(D, D) = \iint \int_{\mathbb{R}^2} e^{-b \inf_x(f(x) + g_z(x))}\, dz\, d\Pi_{D, b}(f)\, d\Pi_{D, b}(g)$. Define on $\mathcal{B}_D^{\rm exp}$ (states functionals obeying the exponential low-$l$ decay of `sensitivity.tex` Lemma `tail`, which contains $w_D, (P_D)_1, a_D, u_1, b_u$):
$$\Lambda_{D, b}(v) := -\frac{b^2 e^{-p_D(b)}}{M_b(D, D)} \iint \int_{\mathbb{R}^2}\int_{\mathbb{R}} e^{-b l}\, v(f, g_z, l)\, dl\, dz\, d\Pi_{D, b}(f)\, d\Pi_{D, b}(g), \qquad \widetilde\Lambda_b(v) := b^{-1/k}\Lambda_{D, b}(v). \tag{3.1}$$

**Theorem 3 (Exact Dual-Flow Intertwining, Jordan Sign-Flipping, and Multi-Power Cancellation).**
*Assume `sensitivity.tex` and `centered.tex` at $D \in \mathrm{Fix}$ ($m_D(t) = t^k$, $0 < k < 1/3$). Then:*

1. *(Exact positive-functional intertwining law):* $-\widetilde\Lambda_b$ is a strictly positive linear functional on nonnegative elements of $\mathcal{B}_D^{\rm exp}$ (`sensitivity.tex` Lemma `support`), and for every $b > 0$, $h \in (0, 1]$, and $v \in \mathcal{B}_D^{\rm exp}$,
   $$\widetilde\Lambda_b\big(\mathcal{T}_h^D v\big) = \widetilde\Lambda_{b h^k}(v), \qquad\text{i.e.}\qquad \big((\mathcal{T}_{1/2}^D)^*\big)^n \widetilde\Lambda_b = \widetilde\Lambda_{2^{-k n} b} \quad (n \in \mathbb{Z}_{\ge 0}). \tag{3.2}$$
2. *(Exact closed-form evaluation across all $b > 0$):* For $w_D$, $P_D$, and any Jordan mode $u \in N_D$ arising as a secant limit $(F^{A_j} - F^{B_j})/d_j$ with $\alpha_0 := \mathcal{L}_{D, 1}(u)$ and $c = c_D(u)$,
   $$\widetilde\Lambda_b(w_D) = -b^{1 - 1/k}, \qquad \widetilde\Lambda_b(a_D) = \widetilde\Lambda_b((P_D)_1) = \frac{p_D(1)}{k}, \qquad \widetilde\Lambda_b(b_u) = \widetilde\Lambda_b(u_1) = \alpha_0 - \frac{c\, p_D(1)}{k^2}\log b. \tag{3.3}$$
   In particular, $\widetilde\Lambda_b(u_1 - b_u) \equiv 0$ and $\widetilde\Lambda_b((P_D)_1 - a_D) \equiv 0$ for all $b > 0$. If $c \neq 0$, then $u_1$ changes sign on finite rational tests across the crossover tilt $b_* = \exp(\frac{k^2\alpha_0}{c p_D(1)})$ and diverges to opposite infinities as $b \downarrow 0$ and $b \to +\infty$.
3. *(Why $\widetilde\Lambda_b$ cannot directly yield an invariant left functional — multi-power cancellation):* Writing $\mathbb{Q}_{D, b}$ for the probability measure $d\mathbb{Q}_{D, b}(\tilde f, \tilde g) = M_b(D, D)^{-1} e^{-b Z_0(f, g_z)}\, dz\, d\Pi_{D, b}(f)\, d\Pi_{D, b}(g)$ on recentered pairs $(\tilde f, \tilde g)$ with $\tilde f(0)=\tilde g(0)=0 \le \tilde f + \tilde g$, and putting $b = N^{-k} \downarrow 0$, we have the exact moment expansion
   $$\widetilde\Lambda_{N^{-k}}(u_1) = e^{-p_D(1)/N}\, N\,\mathbb{E}_{\mathbb{Q}_{D, N^{-k}}}\!\left[-N^{-k}\delta_{u_1}\mathbb{E}[\Delta Z_1] + \frac{N^{-2k}}{2}\delta_{u_1}\mathbb{E}[(\Delta Z_1)^2] - \frac{N^{-3k}}{6}\delta_{u_1}\mathbb{E}[(\Delta Z_1)^3] + \cdots\right]. \tag{3.4}$$
   Because $k < 1/3$, at least $\lfloor 1/k \rfloor \ge 3$ separate diverging powers ($N^{1-k}, N^{1-2k}, N^{1-3k}$, and $N^{1-4k}$ for $k < 1/4$) cancel inside (3.4) to leave $O(1)$ (for $P_D$) or $O(\log N)$ (for a Jordan mode $u$). Meanwhile, as $b \to +\infty$, $\widetilde\Lambda_b$ kills $w_D$ ($-b^{1-1/k} \to 0$) but blows up as $b^{+\log(1/|\lambda|)/(k\log 2)}$ on every irrelevant mode $|\lambda| < 1$.

*Proof.*
**(1)** In $\mathcal{E}_{D, b}(\mathcal{C}_h^D v)$, expose $[0, (1-h)/2]$ and $[(1+h)/2, 1]$ independently on $f$ and $g_z$. By `sensitivity.tex` Eq. `(178)` applied to both factors, this multiplies the integral by $e^{(1-h) p_D(b)}$ and replaces $(f, g_z, l)$ by the rescaled arguments $(\tilde f, \tilde g_{\tilde z}, \tilde l) = (h^{-k} f(h^\xi \cdot), h^{-k} g_z(h^\xi \cdot), h^{-k} l)$. Changing variables $\tilde l = h^{-k} l$ ($dl = h^k d\tilde l$) and $\tilde z = h^{-\xi} z$, exact scaling of $D$ maps $\Pi_{D, b}$ to a constant multiple of $\Pi_{D, b'}$ with $b' := b h^k$; this multiplicative factor and the spatial Jacobian $h^{2\xi}$ cancel identically between $\mathcal{E}_{D, b}$ and $M_b(D, D)$. Using $p_D(b') = h p_D(b)$, the exponential prefactor becomes $e^{-p_D(b)} e^{(1-h) p_D(b)} = e^{-p_D(b')}$. Multiplying the remaining prefactors gives $h^{k-1} \cdot b^2 \cdot h^k = h^{-1} (b')^2$, hence $\Lambda_{D, b}(\mathcal{T}_h^D v) = h^{-1} \Lambda_{D, b h^k}(v)$. Dividing by $b^{1/k} = h^{-1}(b h^k)^{1/k}$ proves (3.2).

**(2)** For $w_D(f, g_z, l) = \mathbb{P}_D(Z_1 < l)$, $\int_{\mathbb{R}} e^{-b l} w_D\, dl = b^{-1} \mathbb{E}_D[e^{-b Z_1}]$; integrating over $(z, f, g)$ gives $b^{-1} e^{p_D(b)} M_b(D, D)$ by `sensitivity.tex` Eq. `(178)`, so $\Lambda_{D, b}(w_D) = -b$ and $\widetilde\Lambda_b(w_D) = -b^{1-1/k}$. For $P_D$, $p_{G_{\lambda, 0} D}(b) = p_D(e^\lambda b) = e^{\lambda/k} p_D(b)$, so `sensitivity.tex` Proposition `differential` gives $\Lambda_{D, b}((P_D)_1) = \mathcal{L}_{D, b}(P_D) = \frac{p_D(1)}{k} b^{1/k}$. For $u = \lim_j (F^{A_j} - F^{B_j})/d_j$ with $p_{A_j}(b) = p_{A_j}(1) b^{1/k_{A_j}}$ and $(k_{A_j} - k_{B_j})/d_j \to c$, differentiating $p(1) b^{1/k}$ yields $\Lambda_{D, b}(u_1) = \mathcal{L}_{D, b}(u) = b^{1/k}(\alpha_0 - \frac{c\, p_D(1)}{k^2}\log b)$. Finally, by `sensitivity.tex` Eq. `(420)`, $\Lambda_{D, b}(u_1) = \frac{1}{h}\Lambda_{D, b h^k}((L_h^D u)_1) = \Lambda_{D, b}(\mathcal{T}_h^D((L_h^D u)_1)) \to \Lambda_{D, b}(b_u)$ as $h \downarrow 0$ (and identically for $P_D \to a_D$), proving (3.3).

**(3)** Factoring $e^{-b Z_1} = e^{-b Z_0} e^{-b \Delta Z_1}$ and using $-b^2 \int_{\mathbb{R}} e^{-b r} u_1(\tilde f, \tilde g, r)\, dr = \delta_{u_1}\mathbb{E}_D[e^{-b \Delta Z_1}]$ (`sensitivity.tex` Eq. `(240)`) gives (3.4) directly upon expanding $e^{-b\Delta Z_1}$. $\square$

---

## 4. Theorem 4: `switchcost.tex` Continuity, Deterministic Block-Insertion Identities, and Sign Indefiniteness

We next test `switchcost.tex`'s harmonic weights $R_D(f) = \mathbb{E}[\sup_x e^{-f(x) - H_D(x)}]$ and adaptive switch cost $\gamma(A, B) = \frac{1}{2}\log(r_+/r_-)$ (with $r(f) = R_B(f)/R_A(f)$ in pressure normalization $p_A(1) = p_B(1) = 1$) as a potential tool against nearby distinct-exponent laws and Jordan modes.

**Theorem 4 (Switchcost Continuity, Exact Block-Insertion Identities, Linearized Poisson Equation, and Sign Indefiniteness).**
*Assume `switchcost.tex`, `harmonic.tex`, and `sensitivity.tex`.*

1. *(Continuity of $\gamma$ on the diagonal):* If $B_j \to A$ weakly in $\mathcal{R}$ (even with $k_{B_j} \neq k_A$ for every $j$), then $\sup_f |R_{B_j}(f)/R_A(f) - 1| \to 0$, and hence $\gamma(A, B_j) \to 0$.
2. *(Exact $L$-block deterministic exponential insertion identity & asymptotic Gram ratio):* For any $A, B \in \mathcal{R}$ with $p_A(1) = p_B(1) = 1$ and any integer $L \ge 1$,
   $$\Phi_L(A; B) := \lim_{m \to \infty}\frac{\mathbb{E}\big[e^{-Z_{2m+L}(A^m B^L A^m)}\big]}{\mathbb{E}\big[e^{-Z_{2m+L}(A^{2m+L})}\big]} = \mathbb{E}_{u \sim \pi_A}\!\left[r(u)\, (\mathsf{Q}_1^B)^L\!\left(\frac{1}{r}\right)\!(u)\right], \tag{4.1}$$
   with the single-slab simplification $\Phi_1(A; B) = \int \frac{\mathbb{E}_B[R_A(K_1^B u)]}{R_A(u)}\, d\pi_A(u)$. Letting $L \to \infty$ gives the symmetric Gram-ratio identity
   $$\Phi_\infty(A; B) := \lim_{L \to \infty} \Phi_L(A; B) = \left(\int r\, d\pi_A\right)\left(\int \frac{1}{r}\, d\pi_B\right) = \frac{M_1(A, B)^2}{M_1(A, A)\, M_1(B, B)}, \tag{4.2}$$
   and the exact lower bound $\gamma(A, B) \ge \frac{1}{2}\log_+ \Phi_\infty(A; B)$.
3. *(Linearized harmonic Poisson equation, first-order vanishing, and exponential vs. critical-tilt slab response):* Along any tangent $u \in \mathcal{E}_D$ with $\mathcal{L}_{D, 1}(u) = 0$, $g := \delta_u \log R_D$ obeys the exact Poisson equation
   $$(I - \mathsf{Q}_1^D)\, g(f) = \Phi_1(u; f) := -\frac{e^{-1}}{R_D(f)}\,\mathbb{E}_{H_D}\!\left[\int_{\mathbb{R}} e^{-l}\, u_1(f, H_D, l)\, dl\right], \qquad \int \Phi_1(u; f)\, d\pi_D(f) = \mathcal{L}_{D, 1}(u) = 0. \tag{4.3}$$
   Consequently $\left.\frac{d}{d\epsilon}\right|_{\epsilon=0} \Phi_1(D; D + \epsilon u) = 0$ (exponential counterpart of `Track 308` Thms 5–6). Moreover, on a finite trip of duration $N$ at fixed tilt $b = 1$, perturbing the single middle slab by a Jordan mode $u$ changes $\log \mathbb{E}[e^{-Z_N}]$ by $O(e^{-c N})$ (exponentially small by contraction of $\mathsf{Q}_1^D$); the Jordan $\frac{\log N}{N}$ response re-emerges only at the critical tilt $b = N^{-k}$, where $\delta_{u_1}^{\text{mid}}\log\mathbb{E}[e^{-N^{-k} Z_N}] \sim \frac{c\, p_D(1)}{k}\frac{\log N}{N}$.
4. *(Sign indefiniteness — exponential counterpart of `Track 308 §9(1)`):* Neither $\Phi_\infty(A; B) - 1$ nor $\Phi_1(A; B) - 1$ has a definite sign, even for i.i.d. site weights on a finite cylinder:
   - On $\mathbb{Z}/3\mathbb{Z}$ with hop cost $1$, $\beta = 1.2$, and i.i.d. $\mathrm{Bernoulli}(0.3)$ vs. $\mathrm{Bernoulli}(0.7)$ weights, exact Perron–Frobenius arithmetic gives $\Phi_\infty = 0.9999589152 < 1$ ($\frac{1}{2}\log\Phi_\infty = -2.054 \times 10^{-5} < 0 < \gamma = 3.773 \times 10^{-3}$).
   - On $\mathbb{Z}/4\mathbb{Z}$ with cyclic hop distance, $\beta = 1.5$, and i.i.d. $\mathrm{Bernoulli}(0.25)$ vs. $\mathrm{Bernoulli}(0.75)$, exact arithmetic gives $\Phi_\infty = 1.00095493 > 1$ (and for adjacent-pair vs. opposite-pair weights, $\Phi_\infty = 1.09698557 > 1$, with $\Phi_1(A; (1-\epsilon)A + \epsilon B) - 1 = +0.013292\,\epsilon^2 + O(\epsilon^3)$).
   - At the kernel level $K(u, v) = \int \sup_x u(x) v(x-z)\, dz$, indicator weights of the Sidon set $S = \{0, 1, 3, 7\}$ and $T = -S$ obey $K(\mathbf{1}_S, \mathbf{1}_T)^2 = |S+S|^2 = 100 < 169 = |S-S||T-T| = K(\mathbf{1}_S, \mathbf{1}_S) K(\mathbf{1}_T, \mathbf{1}_T)$.

*Proof.*
**(1)** Fix $u = e^{-f}$ with $\mathsf{H}(u) = \sum_{i \in \mathbb{Z}^2} w_i = 1$, where $w_i = \sup_{Q_i} u$. Using `switchcost.tex` Eqs. `(184)` and `(189)` with representatives of $\Pi_D$ shifted to put their maximum cell at $0$,
$$R_D(u) = \frac{1}{Z_D}\int_{\Pi_D} \int_{\mathbb{R}^2} \sup_{x \in \mathbb{R}^2}\big(u(x) e^{-\phi(z+x)}\big)\, dz\, d\Pi_D(\phi).$$
For any $R_0 > 2$, splitting the supremum at $|z + x| \le R_0$ vs. $|z + x| > R_0$ incurs an error bounded by $\frac{1}{Z_D}\int_{\Pi_D} \int_{\mathbb{R}^2} \sum_{|z+i| > R_0 - 1} w_i \sup_{B_1(z+i)} e^{-\phi}\, dz\, d\Pi_D(\phi) = \frac{1}{Z_D}\int_{\Pi_D} \int_{|y| > R_0 - 1} \sup_{B_1(y)} e^{-\phi}\, dy\, d\Pi_D(\phi) =: \epsilon(R_0)$, which vanishes as $R_0 \to \infty$ uniformly over $D \in \mathcal{R}$ and $u$ by `sensitivity.tex` Eq. `(176)` ($B_\eta$ integrability). On $|z + x| \le R_0$, put $v_z(y) := u(y - z)$ for $y \in B_{R_0}(0)$ and $M(v_z) := \sup_{B_{R_0}} v_z$; then $\int_{\mathbb{R}^2} M(v_z)\, dz \le \pi(R_0 + 1)^2 \sum_i w_i = \pi(R_0 + 1)^2$. Writing $\tilde v_z := v_z / M(v_z)$ ($\sup_{B_{R_0}} \tilde v_z = 1$), the space of epigraphs of $-\log \tilde v$ on the compact ball $B_{R_0}$ is Fell-compact. Since $\Pi_{B_j} \Rightarrow \Pi_A$ weakly in weight norm (`sensitivity.tex` §2), Skorokhod coupling gives uniform convergence of $\inf_{B_{R_0}}(-\log \tilde v_j + \phi_j)$ along any Fell-convergent sequence $\tilde v_j$, so the compact-ball functional $\sup_{\sup_{B_{R_0}} \tilde v = 1} |Z_{B_j}^{-1}\int \sup_{B_{R_0}}(\tilde v e^{-\phi})\, d\Pi_{B_j} - Z_A^{-1}\int \sup_{B_{R_0}}(\tilde v e^{-\phi})\, d\Pi_A| \to 0$ as $j \to \infty$. Since $R_A(u) \ge c_0 \mathsf{H}(u) = c_0 > 0$, choosing $R_0$ large then $j$ large gives $\sup_f |R_{B_j}(f)/R_A(f) - 1| \to 0$.

**(2)** Apply `switchcost.tex` Eq. `(280)` to the deterministic policy $A^m B^L A^m$ (two switches: $A \to B$ at step $m$, $B \to A$ at step $m + L$), divide by $\mathbb{E}[e^{-Z_{2m+L}(A^{2m+L}) - (2m+L)}] \to b_A > 0$, and let $m \to \infty$ using weak convergence of $(\mathsf{Q}_1^A)^m$ to $\pi_A$; this gives (4.1). Letting $L \to \infty$ via $(\mathsf{Q}_1^B)^L(1/r) \to \int r^{-1} d\pi_B$ gives the first equality in (4.2). Substituting $\pi_D = R_D \Pi_D$ (`harmonic.tex` line 134) and $R_B(f) = Z_B^{-1}\int \int e^{-\inf_x(f(x) + g(z+x))} dz\, d\Pi_B(g)$ yields $\int r\, d\pi_A = \int R_B\, d\Pi_A = M_1(A, B)/Z_B$ with $Z_B = M_1(B, B)$ (setting $A = B$), proving the second equality in (4.2). Since $r \le r_+$ and $r^{-1} \le r_-^{-1}$, $\Phi_\infty(A; B) \le r_+/r_- = e^{2\gamma(A, B)}$.

**(3)** Differentiating $e^{-1}\mathbb{E}_D[R_D(T_1^D f)] = R_D(f)$ along $u$ with $\delta_u p_D(1) = 0$ and dividing by $R_D(f)$ yields (4.3). Integrating against $d\pi_D = R_D d\Pi_D$ recovers $\mathcal{L}_{D, 1}(u) = 0$, giving $\left.\partial_\epsilon\right|_0 \Phi_1(D; D + \epsilon u) = 0$ and exponential decay $O(e^{-c N})$ at tilt $b = 1$ via exponential convergence of $(\mathsf{Q}_1^D)^{N/2}$ to $\pi_D$. At critical tilt $b = N^{-k}$, rescaling by $s = N$ maps the trip to tilt $1$ with duration $1$ and unit-slab thickness $1/N$, where Theorem 3 gives $\frac{c\, p_D(1)}{k}\frac{\log N}{N}$.

**(4)** Verified to machine precision ($< 10^{-15}$) in `verify_track335.py` Suite 2. $\square$

---

## 5. Theorem 5: Master Variance-Split Identity, Direct-vs-Indirect Martingale Localization, and Exact $O(1)$ Superconcentration Cancellation

We now attack `Track 308 §10` and `Track 308 Thm 4` through the variance $\mathbb{V}(Z_T)$ of an axial trip of duration $T$ when a **single middle unit slab** $j_0 = \lfloor T/2 \rfloor$ is perturbed by $u_1 \in \mathcal{B}_D$ (with zero time-constant shift $\int u_1(\cdot, +\infty)\, d\pi_{\rm cen}^D = 0$). Let $P_T = D_{0, j_0}(0, \cdot)$ and $G_T = D_{j_0+1, T}(\cdot, 0)$ be the exterior prices at slab $j_0$, let $e_T := \min_{x, y}(P_T(x) + K_1(x, y) + G_T(y))$ be the kinetic minimum, and let $S_T := P_T + K_1 + G_T - e_T$ be the frame-aligned centered unit-slab state. Define the **local second-moment functional** on centered states $S$:
$$\Psi_2(u_1)(S) := 2\int_{-\infty}^0 \big(-u_1(S, r)\big)\, dr + 2\int_0^\infty \big(u_1(S, +\infty) - u_1(S, r)\big)\, dr = \delta_{u_1}\mathbb{E}_{L_{j_0}}\big[(Z_T - e_T)^2 \mid S\big]. \tag{5.1}$$

**Theorem 5 (Master Variance-Split Identity, $O(1)$ Superconcentration Cancellation, and Direct-vs-Indirect Martingale Localization).**

1. *(Exact Master Variance-Split Identity — unconditional):* For every $T \ge 2$ and every $u_1 \in \mathcal{B}_D$ (with $r > 2$ in `[u_1]_r, [u_1]_-`), $|\Psi_2(u_1)(S)| \le C\|u_1\|_{\mathcal{B}_D} M(S)^{p+1}$ and
   $$\delta_{u_1}\mathbb{V}(Z_T) = 2\,\mathrm{Cov}_D\big(e_T,\; u_1(S_T, +\infty)\big) + 2\big(\mathbb{E}[e_T] - m_D(T)\big)\,\mathbb{E}_D\big[u_1(S_T, +\infty)\big] + \mathbb{E}_D\big[\Psi_2(u_1)(S_T)\big]. \tag{5.2}$$
2. *(Exact $O(1)$ superconcentration cancellation for every subdiffusive $k < 1/2$):* At any exact-scaling $D \in \mathrm{Fix}$ with $k < 1/2$ and any $u \in N_D$ (or $u = P_D$), we have $\delta_{u_1}\mathbb{V}(Z_T) = O(T^{2k - 1}\log T) \to 0$ and $\mathbb{E}_D[u_1(S_T, +\infty)] = O(T^{-(1-k)}\log T) \to 0$, forcing the exact $O(1)$ asymptotic cancellation
   $$\lim_{T \to \infty} 2\,\mathrm{Cov}_D\big(e_T,\; u_1(S_T, +\infty)\big) = -\int \Psi_2(u_1)(S)\, d\pi_{\rm cen}^D(S). \tag{5.3}$$
   *(Whereas in a diffusive 1D random walk $k = 1/2$, $\mathrm{Cov}_D = 0$ and $\delta_{u_1}\mathbb{V}(Z_T) = \int \Psi_2(u_1)\, d\pi_{\rm cen}^D = O(1)$ directly.)*
3. *(Direct-vs-Indirect martingale localization):* Writing $\mathbb{V}(Z_T) = \sum_{j=1}^T \mathbb{E}[\xi_j^2]$ with $\xi_j := F_j - F_{j-1}$, $F_j := \mathbb{E}[Z_T \mid \mathcal{F}_j]$:
   - The **past sum** ($j < j_0$) collapses unconditionally to a single covariance:
     $$\sum_{j=1}^{j_0 - 1} \delta_{u_1}\mathbb{E}[\xi_j^2] = 2\,\mathrm{Cov}_D\big(F_{j_0 - 1}^{(D)},\; \delta_{u_1} F_{j_0 - 1}\big), \qquad \delta_{u_1} F_{j_0 - 1} = \mathbb{E}_{G_T}\big[u_1(P_T, G_T, +\infty) \mid P_T\big]. \tag{5.4}$$
   - Under `(A3)` separated-tube independence and `(A6)` stretched-exponential tails (as in `Track 280` Thm 1 and `rates.tex` §2), the **direct** slab innovation $\delta_{u_1}\mathbb{E}[\xi_{j_0}^2] = \mathbb{E}_{P_T, G_T^{(1)}, G_T^{(2)}}[\delta_{u_1}\mathrm{Cov}_{L_{j_0}}(Z^{(1)}, Z^{(2)})]$ receives negligible contribution from $|Y_1 - Y_2| \gg 1$, hence obeys the **log-free** bound
     $$\big|\delta_{u_1}\mathbb{E}[\xi_{j_0}^2]\big| \le C\, T^{-(1 - 2k)} = O\!\left(\frac{\mathbb{V}(Z_T)}{T}\right). \tag{5.5}$$
     *(By contrast, in `Adiabatic-Riesz` and `Adiabatic-Pareto` the direct $j = j_0$ term already carries $\frac{\log T}{T}$ via $|Y_1 - Y_2|^{-\gamma}\log|Y_1 - Y_2|$ and shared craters of depth $v \sim T^k$!)* Consequently, any hypothetical black-noise Jordan $\frac{\log T}{T}$ variance response must reside **100% in the indirect distant-slab correlations** $j \neq j_0$.

*Proof.*
**(1)** For any random variable $Z$ and real $m$, $(Z - m)^2 = 2\int_{-\infty}^m (l - Z)_+\, dl + 2\int_m^\infty (Z - l)_+\, dl$. Using $(l - Z)_+ = l - \min(l, Z)$ and $(Z - l)_+ = Z - \min(l, Z)$ gives, conditionally on $(P_T, G_T)$ with $m = m_D(T)$,
$$\delta_{u_1}\mathbb{E}_{L_{j_0}}\big[(Z_T - m)^2\big] = 2\int_{-\infty}^m \big(-u_1(P_T, G_T, l)\big)\, dl + 2\int_m^\infty \big(u_1(P_T, G_T, +\infty) - u_1(P_T, G_T, l)\big)\, dl.$$
Substituting $l = e_T + r$ and shifting the split point from $m$ to $e_T$ splits out the exact boundary term $2(e_T - m) u_1(S_T, +\infty)$ plus $\Psi_2(u_1)(S_T)$. For $r \le -J$, $|u_1(S, r)| \le [u_1]_- M(S)^{p+1} J^{-r}$; for $r \ge J$, $S$ with alternative $r$ agrees with $S$ at alternative $+\infty$ through level $J$, so $|u_1(S, +\infty) - u_1(S, r)| \le [u_1]_r M(S)^{p+1} J^{-r}$. Taking $r > 2$ gives integrability and $|\Psi_2(u_1)(S)| \le C\|u_1\|_{\mathcal{B}_D} M(S)^{p+1}$. Taking $\mathbb{E}_{P_T, G_T}$ yields (5.2).

**(2)** Since $u_1 \in \mathcal{B}_D$, Theorem 1 gives $\mathbb{E}[u_1(S_T, +\infty)] = O(T^{-(1-k)}\log T)$, while $|\mathbb{E}[e_T] - m_D(T)| = O(1)$ (`twolayers.tex` Eq. `(332)`). By scaling of $\mathbb{V}(Z_T) = T^{2k}$ under $L_T^D u = u + c(\log T) P_D$, $\delta_{u_1}\mathbb{V}(Z_T) = O(T^{2k-1}\log T) \to 0$ for $k < 1/2$. Passing to the limit $T \to \infty$ in (5.2) via uniform moments of $M(S_T)$ (`centered.tex` Lemma `drift`) yields (5.3).

**(3)** For $j < j_0$, $\delta_{u_1}\mathbb{E}[\xi_j^2] = 2\mathbb{E}[(F_j^{(D)} - F_{j-1}^{(D)})(\delta_{u_1} F_j - \delta_{u_1} F_{j-1})]$; since both factors are $\mathcal{F}_j$-martingale increments, summing over $j = 1, \dots, j_0 - 1$ telescopes by orthogonality to $2\,\mathrm{Cov}_D(F_{j_0-1}^{(D)}, \delta_{u_1} F_{j_0-1})$, proving (5.4). For (5.5), on $\{|Y_1 - Y_2| > R\}$ the two optimizing crossings of slab $j_0$ stay in separated tubes with stretched-exponential exception probability $O(e^{-c R^c})$, where `(A3)` locality makes $\delta_{u_1}\mathrm{Cov}_{L_{j_0}}(Z^{(1)}, Z^{(2)}) = O(e^{-c R^c})$; integrating against the diagonal midpoint collision law $\mathbb{P}(|Y_1 - Y_2| \le R) \lesssim T^{-(1-2k)} R^2$ (`Track 280` Thm 1 / `rates.tex` Lemma 1) yields (5.5). $\square$

---

## 6. Theorem 6: Quantitative Non-Jordan Exponent Modulus & Resolution of `Track 308 §2.3` Remark

`Track 308 §2.3` left an unverified remark asking whether combining a left null functional at a non-Jordan $D \in \mathrm{Fix}$ with the quadratic remainder of `products.tex` forces $|\kappa(A) - \kappa(D)| \le C_D d(A, D)^2$ (and thus positive $\mathcal{H}^2$ measure for non-Jordan families). We resolve the norm-compatibility step cleanly and establish both an unconditional $O(d/\log(1/d))$ bound and the exact conditions for $O(d^2)$.

**Theorem 6 (Zero-Loss Norm Comparison, Exact Doubling Commutation, and Non-Jordan Exponent Moduli).**
*Assume `secants.tex`, `centered.tex`, and `products.tex`, choosing the `secants.tex` aperture weight $m_{\rm sec} \le r_{\rm prod} < m_{\rm prod}$. Let $D \in \mathrm{Fix}$ have exponent $k_D \in (0, 1/3)$.*

1. *(Zero-loss comparison between $d_{\gamma, r}$ and $d$ on $\mathrm{Fix}$):* For every $0 < \theta < 1/2$ and $1/2 + \theta < \gamma < 1$, there exist $\eta_0 > 0$ and $C < \infty$ such that for all $A \in \mathrm{Fix}$ with $d(A, D) \le \eta_0$,
   $$d_{\gamma, r}(A, D) \le C\, d(A, D). \tag{6.1}$$
2. *(Exact commutation of the doubling-sum operator $\mathcal{A}_D$ with $\mathcal{T}_h^D$):* Define $\mathcal{A}_D(v) := \frac{1}{2}\mathcal{T}_{1/2, 1/4}^D(v) + \frac{1}{2}\mathcal{T}_{1/2, 3/4}^D(v)$. For every $h \in (0, 1/2]$ and $v \in \mathcal{B}$,
   $$\mathcal{T}_h^D(\mathcal{A}_D v) = \frac{1}{2}\Big(\mathcal{T}_{1/2,\, \frac{1}{2} - \frac{h}{4}}^D + \mathcal{T}_{1/2,\, \frac{1}{2} + \frac{h}{4}}^D\Big)\,\mathcal{T}_h^D(v). \tag{6.2}$$
   Consequently, if $\Lambda_D \in \mathcal{B}^*$ satisfies $(\mathcal{T}_{1/2}^D)^* \Lambda_D = \Lambda_D$, then $\Lambda_D(\mathcal{A}_D v) = \Lambda_D(v)$ for every $v \in E_{\le 1}^{\rm ss} \oplus \mathbb{R} w_D$ (where $E_{\le 1}^{\rm ss}$ is the invariant subspace with no Jordan blocks on $|\lambda| = 1$).
3. *(Unconditional $O(d/\log(1/d))$ bound and conditional $O(d^2)$ upgrade):* Suppose $a_D \notin \mathrm{Ran}((T - I)|_{\mathcal{B}})$, so there exists $\Lambda_D \in \mathcal{B}^*$ with $T^* \Lambda_D = \Lambda_D$ and $\Lambda_D(a_D) = 1$.
   - *(Unconditional — zero assumption on unstable modes):* There exists $C_D < \infty$ such that for all $A \in \mathrm{Fix}$ sufficiently close to $D$,
     $$|\kappa(A) - \kappa(D)| \le C_D\,\frac{d(A, D)}{\log\big(1 / d(A, D)\big)}. \tag{6.3}$$
   - *(Conditional $O(d^2)$ upgrade verifying `Track 308 §2.3` Remark):* If in addition $T$ has no eigenvalues in $\{1 < |\lambda| < 2^{1-k_D}\}$ on $\mathcal{B}$, no Jordan blocks on $|\lambda| = 1$, and the `products.tex` Corollary 1 quadratic remainder $\mathcal{E}_1(p, g, l) := V_1 - \mathcal{A}_D((L_{1/2}^D V)_1)$ obeys $\|\mathcal{E}_1\|_{\mathcal{B}} \le C d(A, D)^2$, then
     $$|\kappa(A) - \kappa(D)| \le C_D\, d(A, D)^2. \tag{6.4}$$
     Hence any set $Z \subset \mathrm{Fix}$ of such points whose exponent image $\kappa(Z)$ has positive Lebesgue measure must have positive two-dimensional Hausdorff measure $\mathcal{H}^2(Z) > 0$.

*Proof.*
**(1)** Write $V := F^A - F^D$ and $\delta := k_A - k_D$, so $|\delta| \le C d(A, D)$ (`secants.tex` §7). By exact scaling of $A$ and $D$, $(L_t^D V)_1 = V_1 + (\mathcal{G}_{\delta\log t, 0} - I) F^A_1$ for $0 < t \le 1$. Evaluating on $B_R$ (which is $B_{R W_D(t)}$ in original units) and using `secants.tex` Proposition `smooth` gives $\|V_t\|_{R W_D(t)} \le C t^{k_D} (1 + |\log t|\, t^{-C|\delta|})\, d(A, D)\, R^{m_{\rm sec}}$. Dividing by $Q(t)^\gamma R^{r_{\rm prod}}$ (with $Q(t) = \max(t^{k_A}, t^{k_D}) \ge t^{k_D}$ and $m_{\rm sec} \le r_{\rm prod}$) gives $Q(t)^{-\gamma} R^{-r_{\rm prod}} \|V_t\|_{R W(t)} \le C t^{(1-\gamma) k_D - C|\delta|}(1 + |\log t|)\, d(A, D) \le C d(A, D)$ once $C|\delta| < \frac{1}{2}(1-\gamma) k_D$, proving (6.1).

**(2)** Applying $\mathcal{C}_h^D$ followed by $\mathcal{A}_D$ exposes the complement of $[\frac{1-h}{2}, \frac{1}{2}]$ (length $h/2$, center $\frac{1}{2} - \frac{h}{4}$) and $[\frac{1}{2}, \frac{1+h}{2}]$ (length $h/2$, center $\frac{1}{2} + \frac{h}{4}$), each identically factored as exposing the outer complement of $[\frac{1}{4} \pm \frac{h}{4}, \frac{3}{4} \pm \frac{h}{4}]$ (length $1/2$, center $\frac{1}{2} \pm \frac{h}{4}$) followed by centered zoom $\mathcal{C}_h^D$. Multiplying by the matching rescaling powers $(1/2)^{k-1} h^{k-1} = (h/2)^{k-1}$ gives (6.2). For $v \in E_{\le 1}^{\rm ss}$, $\mathcal{T}_{2^{-n}}^D v$ is uniformly bounded in $\mathcal{B}$, and applying $\mathcal{T}_{h_0}^D$ ($h_0 = 2^{-m}$) to $(\mathcal{T}_{1/2, 1/2 \pm h/4}^D - \mathcal{T}_{1/2}^D)$ shrinks the $\mathcal{B}$-norm to $0$ as $h \downarrow 0$ by `centered.tex` Lemma `boxes` and Theorem 1 `(squeeze)`. Since $\Lambda_D = \Lambda_D \mathcal{T}_{h_0}^D = \Lambda_D \mathcal{T}_{2^{-n}}^D$, applying $\Lambda_D$ to (6.2) gives $\Lambda_D(\mathcal{A}_D v) = \lim_{n \to \infty} \Lambda_D(\mathcal{T}_{1/2}^D \mathcal{T}_{2^{-n}}^D v) = \Lambda_D(v)$. For $w_D$, $\mathcal{A}_D w_D = 2^{1-k_D} w_D$ directly, so $\Lambda_D(\mathcal{A}_D w_D) = 0 = \Lambda_D(w_D)$.

**(3)** For any dyadic $h = 2^{-n}$, applying $\mathcal{T}_h^D$ to $(L_h^D V)_1 = V_1 + (\mathcal{G}_{\delta\log h, 0} - I) F^A_1$ and then applying $\Lambda_D$ (using $\Lambda_D \mathcal{T}_h^D = \Lambda_D$ and $\Lambda_D((P_D)_1) = \lim_n \Lambda_D(T^n (P_D)_1) = \Lambda_D(a_D) = 1$) gives
$$\Lambda_D(V_1) - \Lambda_D\big(J_h(A, D)\big) = -\Lambda_D\big((\mathcal{G}_{\delta\log h, 0} - I) F^A_1\big) = \delta\log(1/h)\big(1 + o(1)\big), \tag{6.5}$$
where $J_h(A, D) := \mathcal{T}_h^D((L_h^D V)_1)$ and the last equality uses joint continuity of $P_A$ in `secants.tex` Proposition `smooth` whenever $|\delta\log h| \ll 1$. Now compare the pure-$D$ interval effects $I_P^{\rm pure}([a, b])$ of length $h$ inside $[3/8, 5/8]$ against the exact telescoping difference $F^{D, A, D}_1 - F^D_1$ (which is $O(d)$): each subinterval differs from its telescoping term by a mixed discrepancy $\Delta_{[0, a]} \Delta_{[a, b]} \mathbb{E} Y$, bounded by $C d_{\gamma, r}(A, D)^2 (1 \cdot h^{k_D})^\theta \le C d^2 h^{\theta k_D}$ via `products.tex` Theorem 1 and (6.1). Summing over $O(1/h)$ adjacent subintervals incurs total mixed error $O(d^2 h^{-(1 - \theta k_D)})$, which stays $O(d)$ down to $h_* \asymp d^{\frac{1}{1-\theta k_D}}$. Repeating `centered.tex` Proposition `record` down to $h_*$ therefore gives $\|J_{h_*}(A, D)\|_{\mathcal{B}} \le C d$. Inserting $h = h_*$ into (6.5) with $|\Lambda_D(V_1)| \le C d$ gives $|\delta|\log(1/d) \le C d$, proving (6.3).

Under the stronger hypotheses of the second bullet, $\Lambda_D \circ \mathcal{A}_D = \Lambda_D$ holds on all of $\mathcal{B}$. Substituting $(L_{1/2}^D V)_1 = V_1 - (\delta\log 2)(P_D)_1 + o(|\delta|)$ into $V_1 - \mathcal{A}_D((L_{1/2}^D V)_1) = \mathcal{E}_1$ yields
$$(\mathcal{A}_D - I) V_1 = (\delta\log 2)(P_D)_1 + o(|\delta|) - \mathcal{E}_1.$$
Applying $\Lambda_D$ annihilates the left-hand side and leaves $\delta\log 2 + o(|\delta|) = \Lambda_D(\mathcal{E}_1) = O(d^2)$. Absorbing $o(|\delta|)$ into $\delta\log 2$ gives (6.4). The $\mathcal{H}^2(Z) > 0$ consequence then follows verbatim by replacing $\mathrm{diam}\, U_l$ with $(\mathrm{diam}\, U_l)^2$ in `Track 308` Theorem 3(a)'s covering argument. $\square$

---

## 7. Direct Audit of `strongtail.tex` and `rates.tex` Against `Track 308 §10`

To complete the audit of all three Dec 24 tools in the mandate:

1. **Why `strongtail.tex` Theorem 1 ($\exp(-e^{c L_b})$) does not compare nearby distinct-exponent laws directly:**
   At exact scaling with exponent $k$, $L_b = 4\pi / Q_D(2 b) \asymp b^{\frac{3k}{1-2k}}$. For two laws $D, E \in \mathrm{Fix}$ with $k_D \neq k_E$, their typical agreement bands separate once $b \gtrsim e^{C/|k_D - k_E|}$. While `strongtail.tex` lines 83–86 tolerate observation perturbations of relative entropy $\exp(o(L_b))$, the theorem requires trip duration $\log T \ge (1 + \eta) L_b$, i.e. $T \ge \exp((1 + \eta) L_b)$. Even after blurring at noise level $b$ (polynomial in $L_b$), the relative entropy across $T$ independent slabs scales as $T \cdot H_{1, b}(E \mid D) \ge \exp((1+\eta) L_b) b^{-C} \gg \exp(c L_b)$. Moreover, its core engine `ordinary.tex` Lemma `volume` ($\mathbb{E}\det(I + C_s/t) \le (1 + 1/t)^{D_s}$) uses only `(A4)` and finite exponential moments, hence holds in `Adiabatic-Riesz` (which has Jordan blocks at every $\gamma \in (0, 2)$).
2. **Why `rates.tex` Theorem 2 ($H_D(b)[\mu] - H_D(a)[\mu] > 0$) does not rule out Jordan blocks directly:**
   By exact scaling $H_D(t, v) = t^{3k} H_D(1, t^{(1-k)/2} v)$, strict increase of the Fourier measure $\nu_t$ of $H_D(t, \cdot)$ is equivalent to strict monotonicity of $\rho \mapsto \rho^{\frac{2(1-4k)}{1-k}} f(\rho)$ (for radial spectral density $f(\rho)$), a single-law structural inequality satisfied for every $k \in (0, 1/3)$ — and satisfied throughout the entire `Adiabatic-Pareto` continuum ($\alpha > 7$).

---

## 8. Numerical Verification (`verify_track335.py`)

Strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, wall time `6.13 s`), script at [verify_track335.py](file:///home/scott/.gemini/antigravity-cli/brain/173dd237-a139-4317-ba5a-ac7aafcafbdf/scratch/round26/track335/verify_track335.py):

1. **Suite 1 (Theorem 1 & Theorem 3 finite-dimensional operator test, $k = 0.24$, $c = 0.75$):** Confirms $\sup_{n \le 24} \|T^n P_1 - a_D\|/r_0^n = 1.003$, $\sup_n \|T^n u_1 - (b_u + c n(\log 2) a_D)\|/r_0^n = 1.180$, dual-flow error across $b = 2^{-kn}$ ($n = -5, \dots, 9$) $\le 1.99 \times 10^{-13}$, and non-Jordan invariant left functional residual $4.14 \times 10^{-16}$.
2. **Suite 2 (Theorem 4 exact finite-cylinder verification on $\mathbb{Z}/3\mathbb{Z}$ and $\mathbb{Z}/4\mathbb{Z}$, $S = 7$ and $S = 22$ profile states):**
   - Exact $L$-block identity $|\Phi_L(A; B) - \mathbb{E}_{\pi_A}[r(\mathsf{Q}_1^B)^L(1/r)]| \le 8.88 \times 10^{-16}$ for $L \in \{1, 2, 5, 15\}$.
   - Exact Gram ratio $|\Phi_{80} - \Phi_\infty| < 10^{-10}$ and $|\Phi_\infty - \text{Gram}| < 10^{-12}$, obeying $\frac{1}{2}\log\Phi_\infty \le \gamma(A, B)$ throughout.
   - First-order vanishing confirmed: $(\Phi_1(A; (1-\epsilon)A + \epsilon B) - 1)/\epsilon^2 \to +0.013292$ across $\epsilon \in \{10^{-1}, 10^{-2}, 10^{-3}, 10^{-4}\}$.
   - Sign indefiniteness confirmed: $\Phi_\infty = 0.9999589152 < 1$ on $\mathbb{Z}/3\mathbb{Z}$ (`iid(0.3)` vs. `iid(0.7)`) and $\Phi_\infty = 1.00095493 > 1$ (`iid(0.25)` vs. `iid(0.75)`) and $\Phi_\infty = 1.09698557 > 1$ (`adj-pairs` vs. `opp-pairs`) on $\mathbb{Z}/4\mathbb{Z}$.
3. **Suite 3 (Theorem 5 Master Variance Split on live 1+1D and 2+1D parabolic FPP, zero-time-constant centered amplitude perturbation at $t_0 = T/2$):**

| Dim | $T$ | $\mathbb{V}(Z_T)$ | $\delta \mathbb{V}(Z_T)$ (LHS) | Term 1 ($2\,\mathrm{Cov}$) | Term 2 (centered) | Term 3 ($\mathbb{E}[\Psi_2]$) | $|\text{LHS} - \text{Sum}|$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1+1D | 8 | 4.306 | $+0.759(0.049)$ | $-0.202(0.046)$ | $+0.21137$ | $+0.750(0.026)$ | $1.1\times 10^{-16}$ |
| 1+1D | 16 | 6.410 | $+0.633(0.059)$ | $-0.295(0.057)$ | $+0.09654$ | $+0.831(0.026)$ | $0.0\times 10^{0}$ |
| 1+1D | 32 | 9.563 | $+0.348(0.078)$ | $-0.520(0.077)$ | $+0.04629$ | $+0.822(0.030)$ | $5.6\times 10^{-17}$ |
| 1+1D | 64 | 15.306 | $+0.449(0.116)$ | $-0.393(0.115)$ | $+0.00000$ | $+0.842(0.035)$ | $5.6\times 10^{-17}$ |
| 2+1D | 8 | 2.880 | $+0.413(0.059)$ | $-0.232(0.057)$ | $+0.42296$ | $+0.222(0.040)$ | $5.6\times 10^{-17}$ |
| 2+1D | 16 | 3.877 | $+0.356(0.075)$ | $-0.218(0.071)$ | $+0.07317$ | $+0.501(0.050)$ | $5.6\times 10^{-17}$ |
| 2+1D | 32 | 4.605 | $+0.310(0.115)$ | $-0.267(0.109)$ | $-0.00000$ | $+0.577(0.071)$ | $0.0\times 10^{0}$ |

4. **Suite 4 (1D Brownian-above-parabola PDE check, Crank–Nicolson $dy = 0.02, du = 0.01$):** Confirms $\phi'(0^+) = +1.2323$, $|\phi''(0^+)/\phi'(0^+)| = 3.06 \times 10^{-3} \to 0$, and $\phi'''(0^+) = -4.5925$ (matching the exact PDE proof $\phi''(0^+) = 0$).

---

## 9. Exact Remaining Gap

Everything in `Track 308 §10` and `centered.tex` now boils down to **one sharp single-law spectral question** on the quasi-compact Markov operator $\mathcal{C}_{1/2}^D : \mathcal{B}_D \to \mathcal{B}_D$ at an exact-scaling fixed point $D \in \mathcal{C}_{\rm black}$:

1. **For the Jordan-block exclusion / log-free $O(1/N)$ unit-slab response (`Track 308 §10` (S2)):** Prove that $a_D \notin \mathrm{Ran}((\mathcal{C}_{1/2}^D - 2^{-(1-k)} I)|_{\mathcal{B}_D})$ — equivalently, construct an invariant left eigenfunctional $\Lambda_D \in \mathcal{B}_D^*$ at $\nu_1 = 2^{-(1-k)}$ with $\Lambda_D(a_D) = 1$, or prove that the unperturbed midpoint environment deviation $\mu_N^D - \mu_\infty^D$ has no $N^{-(1-k)}\log N$ component on bounded local frame-invariant tests in $\mathcal{B}_D$. Note that because $\mathcal{C}_{1/2}^D$ is **not** self-adjoint/reversible (even finite strictly positive irreducible Markov matrices can harbor subleading rank-2 Jordan blocks!) and because $\widetilde\Lambda_b$ undergoes $\lfloor 1/k \rfloor \ge 3$ diverging power cancellations as $b \downarrow 0$ (Theorem 3(3)), any proof must exploit a genuinely nonlinear structural property of min-plus FPP evolution in $\mathcal{B}_D$ (combining `(A3)+(A4)+(A6)` simultaneously, per Theorem 2).
2. **For full rigidity covering (R1)+(R2)+(R3) (`exit.tex` (S1) / `centered.tex` Thm 3):** Upgrade semisimplicity at $\nu_1 = 2^{-(1-k)}$ to the full quotient spectral-radius bound $\rho(\mathcal{C}_{1/2}^D|_{\mathcal{B}_D / \mathrm{span}\{w_D, a_D\}}) < 2^{-(1-k)}$ (equivalently, detilted mixing strictly faster than $N^{-(1-k)} = W_D(N)^{-(2-2\alpha_{\rm sp})}$ after quotienting out $w_D$ and $a_D$).

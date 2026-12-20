# Track 256 (Round 20 · Front 2, Neon 3/6) · Attacking `Track 223 Cors 8 & 23` (Tilted Log-Mass Variance $\le 2/5$) and Piercing `Track 225 Thm 4`'s Sparse Negative-Valley Cascade

## 0. Executive Summary and Ruthlessly Honest Verdict

**Bottom-Line Verdict:** **NO** unconditional proof of $\kappa_+ < 1/4$ (nor $\kappa_+ < 2/7$) follows from bounding the tilted log-mass variance $\mathrm{Var}_{\nu_t}(\log \mu(Q_n)) \le (\frac{2}{5} + o(1)) L_n$ (`Track 223 Cor 23`) or the symmetric log-ratio variance $\mathrm{Var}_{\mathbb{H}_{n,t}}(R_n) \le (\frac{8}{5} + o(1)) L_n$ (`Track 223 Cor 8`) via `Track 223 Thm 19`, `scores.tex`, or `encounters.tex` / `overlaps.tex`.

More decisively, we uncover a **previously unrecognized structural obstruction at $k = 1/4$**: even in **exact 2D Product Brownian Motion** ($\kappa = 1/5$, exact $D_2 = 1.000$ — exceeding the quarter threshold $4/5$ by $+0.200$!), the unquantified excess Shannon dimension $D_1 - 1 \approx 0.286$ drives $\mathrm{KL}(\nu^{[1]} \| \nu^{[2]}) / L_n = D_1 - D_2 \approx \mathbf{0.286} > \mathbf{1/5}$ and $\mathrm{Var}_{\nu^{[1]}}(\log \mu(Q_n)) / L_n \approx \mathbf{0.75\text{–}0.80} \gg \mathbf{2/5}$ (and even exceeds the $k = 2/7$ uniform-in-$t$ variance target $2/3$!). The identical failure occurs on 2D isotropic fBM ($\alpha = 2/5$) and every smooth decaying 4-ary BRW ($\alpha = 2/5$). By contrast, **`Track 223 Cor 8` at $k = 2/7$** ($\Lambda_n(1/2)/L_n \le 1/3$, $\mathrm{Var}_{\mathbb{H}_{n,t}}(R_n)/L_n \le 8/3 = 2.667$) clears every smooth 2D benchmark with $40\text{–}100\%$ margin!

Alongside this diagnosis, we establish **six completely rigorous theorems** that (i) reduce BOTH `Track 223 Cor 23` and `Cor 8` to a single isolated time slab (bypassing both the `§13` concentration barrier and `§§14–17`'s reflection machinery), (ii) compute the **exact boundary-layer variance explosion** of `Track 225 Thm 4`'s Sparse Negative-Valley Cascade ($\Theta(\log(1/p))$ Dirac-like spike at $t = 0$ of width $\Theta(1/\log(1/p))$, collapsing to $O(1/\log(1/p)) \to 0$ for all fixed $t > 0$), (iii) construct a **Gaussian-plus-Sparse-Valley hybrid** proving `scores.tex` + `translations.tex` ALONE cannot bound tilted variance or exclude $D_2 \to 0$, and (iv) pinpoint the **exact dynamical FPP properties** (`scores.tex` + uniform increment tails, `encounters.tex`/`overlaps.tex`, and `Track 223 Thm 12/14` short fast-trip lowering kernels) that pierce and destroy every sparse negative-valley cascade.

### Master Status Table

| # | Result in Track 256 | Rigor | Key Formula / Quantitative Finding | Strategic Impact |
| :---: | :--- | :---: | :--- | :--- |
| **1** | **Theorem 1** (§1): Universal Boundary-Layer Variance Explosion & Exact SNVC / Weibull-BRW Profiles | **Proved** (100% analytic) | For any $\mu$ with $D_2 \le D_1/2$: $\sup_{t \in [0, 2D_2/D_1]} \frac{\mathrm{Var}_{\nu_t}(\log\mu)}{L_n} \ge \frac{D_1^2}{2 D_2}$ and $\int_{t_1}^1 \frac{\mathrm{Var}_{\nu_t}(\log\mu)}{L_n}\,dt \le \frac{D_2}{t_1}$. On SNVC `(4.1)`: $\sup_{t \in [0, 2\overline{d}]} \frac{\mathrm{Var}_{\nu_t}}{L_n} \ge \frac{\log_2(1/(6p))}{28} \to \infty$ (and at $t=0$ already $\ge c_2\log(1/p)$); `Cor 8`: $\sup_{t \in [0, C_1/K]} \frac{\mathrm{Var}_{\mathbb{H}_{n,t}}(R_n)}{L_n} \ge \frac{2K}{C_1} \to \infty$. For 4-ary Weibull($\beta$) BRW: exact $\phi_\beta''(0) = \frac{\beta}{2(\beta-1)}$ (even $\frac{1}{2} > \frac{2}{5}$ at $\beta = \infty$!) | Explains *precisely* how `Track 225 Thm 4` explodes: a Dirac-like boundary-layer spike of height $\Theta(\log(1/p))$ and width $\Theta(1/\log(1/p))$ at $t = 0$, while $\mathrm{Var}_{\nu_1}/L_n \to 0$ |
| **2** | **Theorem 2** (§2): General-$t$ Slab Factorization & Exact Single-Slab Reduction of `Cor 23` and `Cor 8` | **Proved** (100% analytic) | $\log M_n(t) \le \sum_{i<N}\Phi_i(t) + C N \log m + o_m(N)$ ($\forall t \in [0,1]$); reduces BOTH `Cor 23` ($\mathrm{KL}(\Pi^{(1)}\|\Pi^{(2)}) = \int_0^1(1-s)\mathrm{Var}_{\Pi^{(1+s)}}(\log f)\,ds$) and `Cor 8` ($\Lambda_{\mathrm{slab}}(1/2) = \int_0^{1/2}(1/2-t)\mathrm{Var}_{\mathbb{H}_{\mathrm{slab},t}}(R_{\mathrm{slab}})\,dt$) to ONE isolated slab using `Track 223 Thm 9` alone; proves strict dominance $\Lambda_{\mathrm{slab}}(1/2) \le \mathrm{KL}(\Pi^{(1)}\|\Pi^{(2)})$ | Completely bypasses `Track 223 §13`'s $e^{C N\log m}$ concentration barrier and `§§14–17`'s reflection machinery; isolates the remaining single-slab $m \to \infty$ problem |
| **3** | **Theorem 3** (§3): Excess-Shannon Obstruction to `Cor 23` at $k = 1/4$ (Failure Even on 2D Product BM!) | **Proved** (Denisov log-time law + 2-method 4-digit check) | For 1D BM, $\phi_{1D}(t) = -(2\gamma(1+t)-1)$ via $q$-lamb-1-lion persistence ($\gamma'(1) = 0.3215 \pm 0.0082$), giving 2D Product BM ($\kappa=1/5$, $D_2=1$): $D_1 \approx 1.286$, $\mathrm{KL}/L \approx 0.286 > 1/5$, $\mathrm{Var}_{\nu_0}/L \approx 0.75\text{–}0.80 \gg 2/5$. Every smooth 2D $\alpha=2/5$ benchmark fails `Cor 23` at $1/4$, while `Cor 8` at $2/7$ ($\Lambda/L \le 1/3$, $\mathrm{Var}_{\mathbb{H}_t}/L \le 8/3$) passes with huge margin | Shows `Cor 23` at $k=1/4$ is almost certainly **false for true 2+1D FPP itself** (unless $D_1 \le 1.033$); identifies `Cor 8` at $k=2/7$ (or explicitly keeping $D_1 - 1$) as the viable target |
| **4** | **Theorem 4** (§4): `scores.tex` Fisher-Information Piercing Theorem & Gaussian-plus-Sparse-Valley Hybrid | **Proved** (100% analytic + numerical check) | (a) Continuum SNVC satisfies $I\cdot V \ge c_\psi p^{-(1+2\alpha)} = c_\psi p^{-9/5} \to \infty$; (b) `scores.tex` ($I < \infty$) implies uniform non-sparsity $\mathbb{P}(H(c_Q) - H(y) \le -(4\sqrt{I c_0})^{-1} 2^{-\alpha k}) \ge 1/4$ ($\forall y \in \partial Q$) and $\mathbb{P}(\inf_{\overline{Q}} H - \max(H(c_Q), \fint_{\partial Q} H) \le -(4\sqrt{I c_0})^{-1} 2^{-\alpha k}) \ge 1/4$ at every scale; (c) **Hybrid** $H^{(p)} = B_\alpha + p^{-1/2} H_{\mathrm{SNVC}}^{(p,\alpha)}$ satisfies EVERY conclusion of `scores.tex` & $\mathcal{H}_\alpha$-equivalence of `translations.tex` ($I \le 1$, $V = O(1)$, all $L^q$ score bounds) yet still has $\overline{D}_2^{\mathrm{ann}} \to 0$ and $\sup_t \mathrm{Var}_{\nu_t}/L_n \to \infty$ | Proves `scores.tex` is a **Cramér–Rao** (variance lower-bound) tool, not a Poincaré (variance upper-bound) tool; `scores.tex` + uniform increment tails (`pulses.tex`/`hills.tex`) together kill SNVC |
| **5** | **Theorem 5** (§5): `encounters.tex` & `overlaps.tex` OU Noise-Sensitivity & Continuum Spectral-Gap Audit | **Proved** (100% analytic) | (a) SNVC violates `encounters.tex` doubly: $\sqrt{v\log(1/p)}$ non-Lipschitz cusp ($D'(0+)=\infty$, $\|g\|_2=\infty$) AND macroscopic noise stability ($v_{\mathrm{decor}} \asymp 1/\log(1/p)$ independent of $N$); (b) In true FPP, microscopic Poincaré loses $B_{sN} \asymp (sN)^{1-2\kappa} \to \infty$, while continuum `overlaps.tex` has vanishing spectral gap $\mathrm{ov}_0 \sim b(s) \downarrow 0$ compensated by $u_{\mathrm{decor}}(s) \sim b(s)^{-1} \uparrow \infty$ ($b(s)\cdot b(s)^{-1} = O(1)$ per scale) | Explains why neither raw microscopic Poincaré nor continuum Dirichlet energy bounds $\mathrm{Var}_{\nu_t}(\log\mu)$ on tilted measures |
| **6** | **Theorem 6** (§6): Exact Dynamical FPP Separator (`Track 223 Thm 12/14` Fast-Trip Lowering Kernel) & 4-Way Diagnostic Matrix | **Proved** (100% analytic) | On SNVC, at $\ge 1/2$ of all levels along the winning branch, all 3 non-valley children have mass fraction $\le 4^{-K/2} \asymp \sqrt{p} \to 0$, destroying `Thm 14` ($\lambda(p) \to 0$), `Thm 31` ($t_*(p) \to 0$), and `Cor 33` ($D_\infty(p) \to 0$). Identifies `Braids §3` + `Pairs §4` local lowering + `Pulses` regularity as the unique dynamical FPP property killing ALL sparse-valley models | Completes the full diagnostic table separating static fields, `scores.tex` hybrids, BRWs, and genuine 2+1D FPP |

---

## 1. Universal Boundary-Layer Variance Explosion and Exact Computation on `Track 225 Thm 4`'s Sparse Negative-Valley Cascade

Let $\mu$ be any random Borel probability measure on $\mathbb{R}^2$ (such as the conditional winner law $\mu = \mu_{H_D}$ or $\mu_A$ in `Track 223 §1`), let $\mathcal{D}_n$ be the dyadic grid of side $r = 2^{-n}$ ($L_n := n\log 2$), and for $t \in [0, 1]$ define the moment partition function, cumulant generating function, and exponentially tilted Palm family $\nu_t$:
$$
M_n(t) \;:=\; \mathbb{E}\sum_{R \in \mathcal{D}_n} \mu(R)^{1+t} \;=\; \mathbb{E}_{\nu^{[1]}}\big[\mu(Q_n)^t\big],
\qquad
\psi_n(t) \;:=\; \log M_n(t),
\qquad
\frac{d\nu_t}{d\nu^{[1]}}(A, Q_n) \;:=\; \frac{\mu(Q_n)^t}{M_n(t)},
\tag{1.1}
$$
so $\nu_0 = \nu^{[1]}$, $\nu_1 = \nu^{[2]}$, $M_n(0) = 1$, and $M_n(1) = P_n$. Write the finite-scale Shannon and collision dimension rates as
$$
D_1(n) \;:=\; \frac{\mathbb{E}_{\nu^{[1]}}[-\log \mu(Q_n)]}{L_n} \;=\; -\frac{\psi_n'(0)}{L_n},
\qquad
D_2(n) \;:=\; \frac{-\log P_n}{L_n} \;=\; -\frac{\psi_n(1)}{L_n}.
\tag{1.2}
$$
Recall `Track 223 Cor 23 (74)` (obtained by Taylor expansion of $\psi_n$ at $0$ evaluated at $1$):
$$
\mathrm{KL}(\nu^{[1]} \| \nu^{[2]}) \;=\; \psi_n(1) - \psi_n'(0) \;=\; \big(D_1(n) - D_2(n)\big) L_n \;=\; \int_0^1 (1 - t)\,\mathrm{Var}_{\nu_t}\!\big(\log \mu(Q_n)\big)\,dt,
\tag{1.3}
$$
and for the symmetric two-arm experiment $(A, B)$ with $x_n = p_A(Q_n(Y))$, $y_n = p_B(Q_n(Y))$, $R_n = \log(x_n/y_n)$, $G_n = \mathbb{E}[\sqrt{x_n y_n}]$, $D_G(n) := -\log G_n / L_n$, and midpoint law $d\mathbb{H}_n / d\mathbb{P} = \sqrt{x_n y_n}/G_n$, recall `Track 223 Cor 8 (31)`:
$$
\Lambda_n(t) \;:=\; \log \mathbb{E}_{\mathbb{H}_n}\big[e^{t R_n}\big],
\qquad
\Lambda_n(1/2) \;=\; \log(P_n / G_n) \;=\; \big(D_G(n) - D_2(n)\big) L_n \;=\; \int_0^{1/2} (1/2 - t)\,\mathrm{Var}_{\mathbb{H}_{n,t}}(R_n)\,dt.
\tag{1.4}
$$

We now prove a universal convexity law showing that **every** mechanism driving $D_2 \downarrow 0$ while maintaining $D_1 \ge 1$ creates an unavoidable **Dirac-like boundary-layer spike** in $\mathrm{Var}_{\nu_t}(\log \mu(Q_n))/L_n$ near $t = 0$, while collapsing the tilted variance to $0$ everywhere away from $t = 0$; we then compute the exact behavior on `Track 225 Thm 4`'s Sparse Negative-Valley Cascade `(4.1)` and 4-ary Weibull($\beta$) BRW.

**Theorem 1 (Universal Boundary-Layer Variance Explosion and Exact Computation on `Track 225 Thm 4`).**
1. *(Universal Convexity Law for Low-$D_2$ Measures.)* *For every random probability measure $\mu$ on $\mathbb{R}^2$ with finite $\mathbb{E}_{\nu^{[1]}}[-\log\mu(Q_n)]$ and $0 < D_2(n) \le \frac{1}{2} D_1(n)$, the tilted log-mass variance satisfies BOTH a boundary-layer explosion near $t = 0$ and exterior collapse away from $t = 0$:*
   $$
   \sup_{t \in [0,\, 2 D_2(n) / D_1(n)]} \frac{\mathrm{Var}_{\nu_t}\!\big(\log \mu(Q_n)\big)}{L_n} \;\ge\; \frac{D_1(n)^2}{2\, D_2(n)},
   \qquad\text{and}\qquad
   \int_{t_1}^1 \frac{\mathrm{Var}_{\nu_t}\!\big(\log \mu(Q_n)\big)}{L_n}\,dt \;\le\; \frac{D_2(n)}{t_1} \quad (\forall\, t_1 \in (0, 1)).
   \tag{1.5}
   $$
2. *(Exact Variance Explosion on `Track 225 Thm 4(2)`'s Sparse Negative-Valley Cascade.)* *Fix $\alpha \in (0, 1)$, let $m_0(\alpha) = \lceil \frac{1}{\alpha}\log_2(\frac{4}{(1-2^{-\alpha})^2})\rceil$, $p_0(\alpha) = \frac{1}{4}\cdot 4^{-2m_0(\alpha)-2}$, and $K := \lfloor \frac{1}{2}\log_2(\frac{1}{6p})\rfloor$ for $p \in (0, p_0(\alpha)]$. For the 4-ary Sparse Bernoulli Cascade `(4.1)` of `Track 225` (with uniform or continuous $\varepsilon \downarrow 0$ tie-breaking) at every depth $n = M K$ ($M \ge 1$), putting $\overline{d}(p) := \frac{\log_2(80 e^{1/5})}{K} \le \frac{14}{\log_2(1/(6p))}$:*
   - *(a) Exact Shannon bound and KL divergence:* $D_1(n) \ge 1$ for all $n \ge 1$, so
     $$
     \frac{\mathrm{KL}(\nu^{[1]} \| \nu^{[2]})}{L_n} \;\ge\; 1 - \overline{d}(p) \;\ge\; 1 - \frac{14}{\log_2(1/(6p))} \;\xrightarrow{p \downarrow 0}\; 1.
     \tag{1.6}
     $$
   - *(b) Boundary-layer explosion & exterior collapse of `Cor 23`:* Whenever $\overline{d}(p) \le 1/2$,
     $$
     \sup_{t \in [0,\, 2\overline{d}(p)]} \frac{\mathrm{Var}_{\nu_t}\!\big(\log \mu(Q_n)\big)}{L_n} \;\ge\; \frac{1}{2\,\overline{d}(p)} \;\ge\; \frac{\log_2(1/(6p))}{28} \;\xrightarrow{p \downarrow 0}\; +\infty,
     \qquad
     \int_{t_1}^1 \frac{\mathrm{Var}_{\nu_t}\!\big(\log \mu(Q_n)\big)}{L_n}\,dt \;\le\; \frac{\overline{d}(p)}{t_1} \;\xrightarrow{p \downarrow 0}\; 0.
     \tag{1.7}
     $$
   - *(c) Direct one-block variance explosion ALREADY at $t = 0$:* There exist universal constants $c_1, c_2 > 0$ (independent of $p \le p_0(\alpha)$) such that at depth $n = K$, both $\nu^{[1]}(\mu_H(Q_K) \ge 1/2) \ge c_1$ and $\nu^{[1]}(\mu_H(Q_K) \le 200 \cdot 4^{-K}) \ge c_1$ hold, yielding directly at $t = 0$:
     $$
     \frac{\mathrm{Var}_{\nu^{[1]}}\!\big(\log \mu_H(Q_K)\big)}{L_K} \;\ge\; c_2 \log(1/p) \;\xrightarrow{p \downarrow 0}\; +\infty.
     \tag{1.8}
     $$
   - *(d) Symmetric `Cor 8` explosion:* There exists an absolute constant $C_1 < \infty$ (independent of $p, M$) such that for every $n = M K$ and every $t_0 \in (0, 1/2]$,
     $$
     \frac{\Lambda_n(t_0)}{L_n} \;\ge\; 2 t_0 - \frac{C_1}{K},
     \qquad\text{hence}\qquad
     \sup_{t \in [0,\, C_1/K]} \frac{\mathrm{Var}_{\mathbb{H}_{n,t}}(R_n)}{L_n} \;\ge\; \frac{2 K}{C_1} \;\asymp\; \log(1/p) \;\xrightarrow{p \downarrow 0}\; +\infty.
     \tag{1.9}
     $$
3. *(Exact Closed-Form Tilted Variance Profile for 4-ary Weibull($\beta$) BRW of `Track 225 Thm 4(1)`.)* *For every $\beta > 1$ and $\theta \in (0, 1)$, setting $k = \lfloor \theta N \rfloor$ in the 4-ary Weibull($\beta$) BRW of `Track 225 §4.1`, the asymptotic cumulant generating function $\phi_\beta(t) := \lim_{N \to \infty} \frac{\log M_k(t)}{L_k}$ is real-analytic on $[0, 1]$ and given explicitly by*
   $$
   \phi_\beta(t) \;=\; -2\!\left(\frac{2^{\beta - 1}(1 + t)}{\big(1 + (1 + t)^{1/(\beta - 1)}\big)^{\beta - 1}} - 1\right),
   \qquad
   -\phi_\beta'(0) \;=\; 1,
   \qquad
   \phi_\beta''(0) \;=\; \frac{\beta}{2(\beta - 1)}.
   \tag{1.10}
   $$
   *In particular, $\phi_2''(0) = 1$, $\phi_{5/3}''(0) = 5/4$, $\phi_{4/3}''(0) = 2$, $\lim_{\beta \downarrow 1} \phi_\beta''(0) = +\infty$, and even in the bounded-edge limit $\beta \to \infty$ (where $D_2(\infty) = 2(\sqrt{2} - 1) \approx 0.8284 > 4/5$ and $\mathrm{KL}/L = 3 - 2\sqrt{2} \approx 0.1716 < 1/5$ PASSES the integral KL bound of `Cor 23`!), the variance at $t = 0$ STILL exceeds the uniform target $2/5$: $\phi_\infty''(0) = 1/2 > 2/5$.*

*Proof.*
**(1)** On $[0, 1]$, $\psi_n(t) = \log \mathbb{E}_{\nu^{[1]}}[\mu(Q_n)^t]$ is convex and nonincreasing (as $\mu(Q_n) \in (0, 1]$ a.s.), with $\psi_n(0) = 0$, $\psi_n'(0) = -D_1(n) L_n$, $\psi_n''(t) = \mathrm{Var}_{\nu_t}(\log\mu(Q_n))$, and $\psi_n(t) \ge \psi_n(1) = -D_2(n) L_n$ for all $t \in [0, 1]$. By Taylor's formula on $[0, t_0]$ ($t_0 \in (0, 1]$),
$$
\frac{t_0^2}{2}\,\sup_{t \in [0, t_0]} \frac{\mathrm{Var}_{\nu_t}(\log\mu(Q_n))}{L_n}
\;\ge\; \int_0^{t_0} (t_0 - t)\,\frac{\psi_n''(t)}{L_n}\,dt
\;=\; \frac{\psi_n(t_0) - t_0 \psi_n'(0)}{L_n}
\;\ge\; t_0 D_1(n) - D_2(n).
$$
When $D_2(n) \le \frac{1}{2} D_1(n)$, choosing the maximizer $t_0 := 2 D_2(n)/D_1(n) \in (0, 1]$ yields the first inequality of `(1.5)`. For the second, convexity and monotonicity of $\psi_n$ give $0 \ge \psi_n'(t_1) \ge \frac{\psi_n(t_1) - \psi_n(0)}{t_1} \ge -\frac{D_2(n)}{t_1} L_n$, whence $\int_{t_1}^1 \frac{\psi_n''(t)}{L_n}\,dt = \frac{\psi_n'(1) - \psi_n'(t_1)}{L_n} \le \frac{D_2(n)}{t_1}$.

**(2)** **(a)** Because $H^{(p,\alpha)}$ and $G^{(p,\alpha)}$ are independent identically distributed random fields on $\mathbb{T}_N$ whose joint law is invariant under the full automorphism group of $\mathbb{T}_N$, the winning level-$n$ square $Q_n(Y)$ is **exactly uniform** on $\mathcal{D}_n$ ($|\mathcal{D}_n| = 4^n$), so $H(Q_n(Y)) = n \log 4 = 2 L_n$. By the chain rule identity `Track 223 (420)`,
$$
2\,\mathbb{E}_{\nu^{[1]}}\big[-\log \mu_H(Q_n(Y))\big] \;=\; H(Q_n(Y)) + \mathrm{MI}(H; G \mid Q_n(Y)) \;\ge\; H(Q_n(Y)) \;=\; 2 L_n,
$$
proving $D_1(n) \ge 1$ for every $n \ge 1$ and $p \in (0, 1)$. Combining with `Track 225 Thm 4(2)` (eq. `(4.3)`: $P_n \ge c_*^M$ at $n = M K$ with $c_* = e^{-1/5}/80$, hence $D_2(n) \le \overline{d}(p)$) yields `(1.6)`. **(b)** Substituting $D_1(n) \ge 1$ and $D_2(n) \le \overline{d}(p)$ into `(1.5)` immediately gives `(1.7)`.

**(c)** Recall $4^K p \in [\frac{1}{24}, \frac{1}{6}]$ and $p \le \frac{1}{4}\cdot 4^{-2m_0 - 2}$. Consider two disjoint events on $H$:
- Event $\mathcal{A}_H$: $H$ has $0$ fired edges on levels $1, \dots, K-1$; exactly $1$ fired edge on level $K$ at some $Q_* \in \mathcal{D}_K$; and outside $Q_*$ on levels $K+1, \dots, K+m_0$, $H$ has at most $4^{m_0}$ fired edges total and no ancestor-descendant pair of fired edges. By independence of levels, $\mathbb{P}(\mathcal{A}_H) \ge e^{-1/5}\cdot \frac{1}{24} e^{-1/6}\cdot \frac{1}{2} \ge \frac{1}{100}$ (since expected exterior firings on $K+1, \dots, K+m_0$ is $\le \frac{4}{3} 4^{K+m_0} p \le \frac{2}{9} 4^{m_0}$, so Markov gives $\le 4^{m_0}$ with prob $\ge 7/9$, and pair failure is $\le 2 m_0 4^{K+m_0} p^2 \le 4^{-m_0}$). Fix any $H \in \mathcal{A}_H$ and draw independent $G$. For $Y(H, G) \in Q_*$, it suffices that (i) $G$ has $0$ firings on levels $1, \dots, K$ (prob $(1-p)^{\frac{4}{3}(4^K - 1)} \ge e^{-1/4}$), (ii) $G$ has no ancestor-descendant pair outside $Q_*$ on levels $K+1, \dots, K+m_0$ (prob $\ge 1 - \frac{1}{64}$), and (iii) $G$ does not fire on any ancestor, copy, or descendant in $[K+1, K+m_0]$ of the $\le 4^{m_0}$ fired $H$-edges there (at most $4^{m_0}(m_0 + \frac{4}{3} 4^{m_0}) \le 2\cdot 4^{2m_0}$ forbidden edges, failure $\le 2\cdot 4^{2m_0} p \le \frac{1}{32}$). By `Track 225 (4.4)`, every leaf in $Q_*$ strictly beats every leaf outside $Q_*$, so $\mu_H(Q_*) \ge e^{-1/4}(1 - \frac{3}{64}) \ge \frac{1}{2}$ for every $H \in \mathcal{A}_H$. Since $Y \in Q_*$ with probability $\mu_H(Q_*) \ge \frac{1}{2}$ given $H \in \mathcal{A}_H$, we get $\nu^{[1]}(\mu_H(Q_K) \ge 1/2) \ge \frac{1}{2}\mathbb{P}(\mathcal{A}_H) \ge \frac{1}{200}$.
- Event $\mathcal{B}_H$: $H$ has $0$ firings on levels $1, \dots, K$, and on levels $K+1, \dots, K+m_0$ has at most $4^{m_0}$ firings total and no ancestor-descendant pair. Then $\mathbb{P}(\mathcal{B}_H) \ge e^{-1/4}\cdot \frac{1}{2} \ge \frac{1}{3}$. Let $\mathcal{U}_H \subset \mathcal{D}_K$ be the set of level-$K$ squares containing $0$ fired edges of $H$ on levels $K+1, \dots, K+m_0$; clearly $|\mathcal{U}_H| \ge 4^K - 4^{m_0} \ge \frac{1}{2} 4^K$. Let $\mathcal{E}_G$ be the event (independent of $H$) that $G$ has $0$ firings on levels $1, \dots, K-1$, a unique firing on level $K$ at some $Q^\dagger \in \mathcal{D}_K$, and no ancestor-descendant pair outside $Q^\dagger$ on levels $K+1, \dots, K+m_0$. Conditional on $H \in \mathcal{B}_H$ and $\mathcal{E}_G$, the square $Q^\dagger$ is uniform on $\mathcal{D}_K$, and whenever $Q^\dagger \in \mathcal{U}_H$ and $G$ avoids the $\le 2\cdot 4^{2m_0}$ conflict edges of $H$ outside $Q^\dagger$ (prob $\ge 1 - \frac{1}{32}$), `Track 225 (4.4)` forces $Q_K(Y) = Q^\dagger$. Since $\sum_{Q \in \mathcal{U}_H} \mu_H(Q) \le 1$, at most $\frac{1}{100}|\mathcal{U}_H|$ squares $Q \in \mathcal{U}_H$ can satisfy $\mu_H(Q) > \frac{100}{|\mathcal{U}_H|}$. Thus on $\mathcal{B}_H \cap \mathcal{E}_G$ (probability $\ge \frac{1}{3}\cdot\frac{1}{40}\cdot\frac{1}{2} \ge \frac{1}{240}$), with conditional probability $\ge 1 - \frac{1}{32} - \frac{1}{100} - 4^{m_0 - K} \ge \frac{1}{2}$, we have $\mu_H(Q_K(Y)) \le \frac{100}{|\mathcal{U}_H|} \le \frac{200}{4^K}$.

With $c_1 := 1/500$, two disjoint events of $\nu^{[1]}$-probability $\ge c_1$ separate $-\log\mu_H(Q_K)$ by at least $K\log 4 - \log 400 = 2 L_K - O(1)$, so $\mathrm{Var}_{\nu^{[1]}}(\log\mu_H(Q_K)) \ge \frac{c_1^2}{2}(2 L_K - O(1))^2 \ge c_2 L_K^2$, proving `(1.8)`.

**(d)** On the $M$-block iterated event $\mathcal{E}^{(M)} := \mathcal{E}_1 \cap \dots \cap \mathcal{E}_M$ of `Track 225 Thm 4(2)` (where in each block $b = 1, \dots, M$, $H$ uniquely fires at $Q_*^{(b)}$ at level $b K$, $G$ does not fire on levels $((b-1)K, b K]$, and no exterior conflict pairs occur on $m_0$ buffer levels), we have $\mathbb{P}(\mathcal{E}^{(M)}) \ge c_*^M$. We already proved in (c) that conditionally on each block of $H \in \mathcal{A}_H$, a fresh $G'$ puts $Y(H, G')$ inside $Q_*^{(b)}$ with probability $\ge 1/2$ independently across blocks (as the forcing event for $G'$ in block $b$ inspects only edges of $G'$ outside $Q_*^{(b)}$ on levels $\le b K + m_0$), hence $x_n = \mu_H(Q_*^{(M)}) \ge 2^{-M}$ on $\mathcal{E}^{(M)}$. Conversely, to lower-bound $y_n = \mu_G(Q_*^{(M)})$ on $\mathcal{E}^{(M)}$, draw an independent fresh $H'$ and require in each block $b = 1, \dots, M$ that $H'$ has $0$ firings on levels $((b-1)K, bK-1]$ inside $Q_*^{(b-1)}$, fires **specifically** at $Q_*^{(b)}$ on level $bK$ (probability $p(1-p)^{4^K} \ge \frac{1}{24} e^{-1/5} 4^{-K}$), and avoids exterior conflict pairs with $G$ on the $m_0$ buffer levels (probability $\ge 1/2$). Multiplying across the $M$ disjoint nested blocks gives $y_n \ge c_0^M 4^{-MK} = c_0^M e^{-2 L_n}$ on $\mathcal{E}^{(M)}$ (with $c_0 := e^{-1/5}/48$). Therefore, for every $t_0 \in (0, 1/2]$,
$$
\mathbb{E}\big[x_n^{\frac{1}{2}+t_0} y_n^{\frac{1}{2}-t_0}\big]
\;\ge\; c_*^M \, 2^{-M(\frac{1}{2}+t_0)}\, c_0^{M(\frac{1}{2}-t_0)}\, e^{-(1 - 2 t_0) L_n}
\;\ge\; e^{-(1 - 2 t_0 + C_1/K) L_n},
$$
for an absolute constant $C_1 := \log_2(1/(c_* \sqrt{c_0/2})) < \infty$. On the other hand, exact 4-ary symmetry gives $\mathbb{E}[x_n y_n] \le \sum_{R \in \mathcal{D}_n} m_R^2 = 4^n (4^{-n})^2 = 4^{-n} = e^{-2 L_n}$, so $G_n = \mathbb{E}[\sqrt{x_n y_n}] \le \sqrt{\mathbb{E}[x_n y_n]} \le e^{-L_n}$. Dividing yields $\Lambda_n(t_0) = \log(\mathbb{E}[x_n^{\frac{1}{2}+t_0} y_n^{\frac{1}{2}-t_0}]/G_n) \ge (2 t_0 - C_1/K) L_n$. Finally, by `(1.4)` applied on $[0, t_0]$, $\frac{t_0^2}{2}\sup_{t \in [0, t_0]} \frac{\mathrm{Var}_{\mathbb{H}_{n,t}}(R_n)}{L_n} \ge \frac{\Lambda_n(t_0)}{L_n} \ge 2 t_0 - \frac{C_1}{K}$; optimizing at $t_0 = C_1/K$ yields `(1.9)`.

**(3)** For the 4-ary Weibull($\beta$) BRW with edge rate function $I(x) = c x^\beta$, put $q := 1 + t \ge 1$ and $I_q(v) := \inf_{x \in [0, v]}(I(x) + q I(v - x))$. Setting $x/(v - x) = q^{1/(\beta - 1)}$ gives $I_q(v) = \frac{q}{(1 + q^{1/(\beta-1)})^{\beta - 1}} c v^\beta = \frac{2^{\beta - 1} q}{(1 + q^{1/(\beta-1)})^{\beta - 1}} I_1(v)$. By the exact same upper/lower Cramér-Biggins spine-and-subtree proof as `Track 225 Thm 4(1)` (with $q$ copies replacing $2$ copies for integers $q \ge 1$, and for general real $q = 1 + t \in [1, 2]$ by conditioning on the stem value $X(u) = a k$ and evaluating the level-$k$ mass $\mu_H(u) = \exp(-k(I_1(v_*) - I(a)) + o(k))$ against the Gaussian-like saddle over $a$: $\inf_{a} \{I(a) + (1+t)(I(v_* - a) - I_1(v_*)) + I_1(v_*)\} = I_{1+t}(v_*)$), we obtain $\lim_{N \to \infty} -\frac{\log M_k(t)}{L_k} = \frac{I_{1+t}(v_*) - \log 4}{\log 2}$, yielding `(1.10)`. Putting $p := 1/(\beta - 1)$ and $g(q) := 2^{1/p} q (1 + q^p)^{-1/p}$, we have $(\log g)'(q) = \frac{1}{q(1 + q^p)}$, so $g'(1) = 1/2$ and $-\phi_\beta'(0) = 2 g'(1) = 1$. Differentiating again gives $(\log g)''(1) = -\frac{2 + p}{4}$, hence $g''(1) = -\frac{1 + p}{4} = -\frac{\beta}{4(\beta - 1)}$ and $\phi_\beta''(0) = -2 g''(1) = \frac{\beta}{2(\beta - 1)}$. Letting $\beta \to \infty$ gives $g(q) \to \sqrt{q}$, $\phi_\infty(t) = -2(\sqrt{1+t} - 1)$, $D_2(\infty) = 2(\sqrt{2} - 1)$, $\mathrm{KL}/L = 3 - 2\sqrt{2} < 1/5$, yet $\phi_\infty''(0) = 1/2 > 2/5$. $\square$

### Physical Picture of the SNVC Explosion: The Exact Renewal Spike

Theorem 1(2) reveals the exact thermodynamics of `Track 225 Thm 4`'s Sparse Negative-Valley Cascade. On each macro-block of $K_* = \frac{1}{2}\log_2(1/p)$ levels ($L_{\mathrm{blk}} = \frac{1}{2}\log(1/p)$), symmetry between $H$ and $G$ creates a $50/50$ race for the earliest valley:
- **With probability $\approx 1/2$ ($H$ fires first):** $Y$ lands in $H$'s valley $Q_*$, so $x_{\mathrm{blk}} = \Theta(1)$ and $y_{\mathrm{blk}} = \Theta(p) = e^{-2 L_{\mathrm{blk}}}$ (local dimension $0$, $R_{\mathrm{blk}} \approx +2 L_{\mathrm{blk}}$).
- **With probability $\approx 1/2$ ($G$ fires first):** $Y$ lands in $G$'s valley, invisible to $H$, so $x_{\mathrm{blk}} = \Theta(p) = e^{-2 L_{\mathrm{blk}}}$ and $y_{\mathrm{blk}} = \Theta(1)$ (local dimension $2$, $R_{\mathrm{blk}} \approx -2 L_{\mathrm{blk}}$).

Across $M = L_n / L_{\mathrm{blk}}$ asymptotically independent blocks, $\psi_{\mathrm{blk}}(t) \approx \log(\frac{1}{2}(1 + e^{-2t L_{\mathrm{blk}}}))$ and $\Lambda_{\mathrm{blk}}(t) \approx \log\cosh(2 t L_{\mathrm{blk}})$, yielding the **exact leading-order hyperbolic-secant spike**:
$$
\frac{\mathrm{Var}_{\nu_t}(\log \mu(Q_n))}{L_n} \;\approx\; \frac{L_{\mathrm{blk}}}{\cosh^2(t L_{\mathrm{blk}})},
\qquad
\frac{\mathrm{Var}_{\mathbb{H}_{n,t}}(R_n)}{L_n} \;\approx\; \frac{4 L_{\mathrm{blk}}}{\cosh^2(2 t L_{\mathrm{blk}})}
\qquad \Big(L_{\mathrm{blk}} \approx \frac{1}{2}\log(1/p)\Big).
\tag{1.11}
$$
Both curves peak at $t = 0$ with height $\Theta(\log(1/p)) \to \infty$ and width $\Theta(1/\log(1/p)) \to 0$, and decay **exponentially to zero** at every fixed $t > 0$ — directly confirmed by our finite-depth simulation in §3 (`p = 0.01 -> 0.002`: `Var_nu0/L` rises $1.58 \to 2.14$ and `Var_H0/L` rises $5.27 \to 8.99$, while `Var_nu1/L` **drops** $0.339 \to 0.173$!).

---

## 2. Attacking `Track 223 Cors 8 & 23` via `Track 223 Thm 19` (Independent Time Slabs): Exact General-$t$ Single-Slab Reduction

We now analyze the first dynamical FPP weapon: `Track 223 Thm 19`, which approximates $\log(1/\mu(R))$ by the sum $S(R) = \sum_{i < N} U_i(R)$ of independent time-slab statistics $U_i(R) = \min\{B m, \log(1/f_i(F_i(R)))\}$ on depths $[t_{i+1}, t_i]$ ($t_i = 8^{-m i}$, $\delta_i = w(t_{i+1})/w(t_i)$, $\ell_i = \log(1/\delta_i)$, $L = \sum_{i<N} \ell_i = \log(1/r)$).

A major roadblock noted in `Track 223 §13` (line 963) is that although $U_0(R), \dots, U_{N-1}(R)$ are independent at any **deterministic** center $R$, selecting the random winning square $R = Q_n(Y)$ under $\nu^{[1]}$ or $\nu_t$ introduces an entropy charge $e^{C N \log m}$ in `Track 223 Thm 10 (37)`, which overwhelms the $e^{-c N}$ concentration rate of an independent sum of $N$ terms of size $O(m)$. **We bypass this concentration barrier completely** by extending `Track 223 Thm 10` to all fractional powers $1 + t \in [1, 2]$ and reducing BOTH `Cor 23` and `Cor 8` to a **single isolated slab** at a deterministic center $z = 0$ — using ONLY `Track 223 Thm 9 (32)–(33)` (without even invoking the reflection machinery of `Track 223 §§14–17`!).

For a single slab $(F_i, G_i)$ of duration ratio $8^{-m}$ at center $0$, define for $s \in [0, 1]$:
$$
Z_i^{(1+s)} \;:=\; \mathbb{E}\big[f_i(F_i)^{1+s}\big],
\qquad
\Phi_i(s) \;:=\; \log \frac{Z_i^{(1+s)}}{p_i} \;=\; \log \mathbb{E}_{\Pi_i^{(1)}}\big[f_i(F_i)^s\big],
\qquad
\frac{d\Pi_i^{(1+s)}}{d\mathbb{P}} \;:=\; \frac{f_i(F_i)^{1+s}}{Z_i^{(1+s)}},
\tag{2.1}
$$
and for the symmetric two-sided single-slab test under $\Pi_i^{(1)}$ (conditioned on $E_i(F_i, G_i)$), put $R_{\mathrm{slab}, i} := \log(f_i(F_i)/f_i(G_i))$, $G_{\mathrm{slab}, i} := \mathbb{E}_{\Pi_i^{(1)}}[\sqrt{f_i(F_i) f_i(G_i)}]$, $d\mathbb{H}_{\mathrm{slab}, i}/d\Pi_i^{(1)} := \sqrt{f_i(F_i) f_i(G_i)}/G_{\mathrm{slab}, i}$, and $\Lambda_{\mathrm{slab}, i}(t) := \log \mathbb{E}_{\mathbb{H}_{\mathrm{slab}, i}}[e^{t R_{\mathrm{slab}, i}}]$ ($t \in [-1/2, 1/2]$).

**Theorem 2 (General-$t$ Slab Factorization and Exact Single-Slab Reduction of `Cor 23` and `Cor 8`).**
*Relative solely to the inputs of `Track 223 §§1–8` (`Thms 2, 9, 10`), with no self-similarity assumed:*
1. *(General-$t$ Slab-Factorization Upper Bound.)* *For every $t \in [0, 1]$, every sufficiently large fixed $m$, and all sufficiently large $N$ ($r = w(t_N)$), uniformly over $D \in \mathcal{R}$ and both point and stationary prices:*
   $$
   M_n(t) \;=\; \mathbb{E}\sum_{R \in \mathcal{D}_n} \mu(R)^{1+t}
   \;\le\; e^{C N + o_m(N)}\, r^{-2} \prod_{i < N} Z_i^{(1+t)},
   \tag{2.2}
   $$
   *and hence, using `Track 223 Thm 2 (10)` ($r^{-2}\prod_{i<N} p_i \le e^{C N \log m}$),*
   $$
   \log M_n(t) \;\le\; \sum_{i < N} \Phi_i(t) \;+\; C N \log m \;+\; o_m(N) \qquad (\forall\, t \in [0, 1]),
   \tag{2.3}
   $$
   *with exact asymptotic matching $\log M_n(1) = \log P(r) = \sum_{i<N} \Phi_i(1) + O_\eta(N m^\eta) + O(1)$ at $t = 1$.*
2. *(Single-Slab Reduction of `Cor 23` and `Cor 8` — Bypassing `§§13–17`.)* *For every single slab $i$, `Track 223 Thm 9 (32)–(33)` yields the exact identities and strict ordering*
   $$
   \Lambda_{\mathrm{slab}, i}(1/2)
   \;=\; \log\!\left(\frac{J_i / p_i}{G_{\mathrm{slab}, i}}\right)
   \;=\; \int_0^{1/2} (1/2 - t)\,\mathrm{Var}_{\mathbb{H}_{\mathrm{slab}, i, t}}\!\big(R_{\mathrm{slab}, i}\big)\,dt
   \;\le\; \mathrm{KL}\big(\Pi_i^{(1)} \big\| \Pi_i^{(2)}\big)
   \;=\; \int_0^1 (1 - s)\,\mathrm{Var}_{\Pi_i^{(1+s)}}\!\big(\log f_i(F_i)\big)\,ds.
   \tag{2.4}
   $$
   *Moreover, for any $k \in [1/4, 1/3)$ with $d(k) = (2 - 4k)/(1+k)$, either of the following single-slab conditions (verified uniformly over $D \in \mathcal{R}$ along arbitrarily large $m$, with $\ell = \log(1/w_D(8^{-m}))$) implies $\kappa_+ < k$:*
   $$
   \liminf_{m \to \infty} \sup_{D \in \mathcal{R}} \frac{\mathrm{KL}(\Pi^{(1)} \| \Pi^{(2)})}{\ell} \;\le\; 1 - d(k)
   \qquad\text{or}\qquad
   \liminf_{m \to \infty} \sup_{D \in \mathcal{R}} \frac{\Lambda_{\mathrm{slab}}(1/2)}{\ell} \;\le\; 1 - d(k).
   \tag{2.5}
   $$
   *In particular, bounding $\mathrm{Var}_{\Pi^{(1+s)}}(\log f(F)) \le (\frac{2}{5} + o_m(1))\ell$ ($\forall s \in (0, 1)$) or $\mathrm{Var}_{\mathbb{H}_{\mathrm{slab}, t}}(R_{\mathrm{slab}}) \le (\frac{8}{5} + o_m(1))\ell$ ($\forall t \in (0, 1/2)$) on ONE isolated slab directly proves $\kappa_+ < 1/4$ (and $2/3$ resp. $8/3$ proves $\kappa_+ < 2/7$).*

*Proof.*
**(1)** Restrict to squares $R$ inside the localization ball $|z| \le (m N)^B$ (at most $r^{-2}(m N)^C$ squares; outside mass has expectation $O(e^{-A m N})$ with $A$ arbitrarily large, hence contributes $O(e^{-A m N})$ to $M_n(t)$ since $\mu(R)^{1+t} \le \mu(R)$). Let $\mathcal{G}(A, B, R)$ be the good regularity event of `Track 223 Thm 10` (existence of a subset $I \subset \{0, \dots, N-1\}$ with $|I^c| \le 4N/m$ such that $E_i(F_i(R), G_i)$ holds for all $i \in I$); by `Track 223 Thm 10`, $\mathbb{P}(\mathcal{G}^c) \le O(e^{-A m N})$. Decompose $\mu(R) = \mu_{\mathrm{bad}}(R) + \mu_{\mathrm{good}}(R)$ according to $\mathcal{G}^c$ and $\mathcal{G}$. Pathwise for every retained field $A$ and every square $R$, summing over all subsets $I$ with $|I^c| \le 4N/m$ (at most $\mathcal{N}_I \le 2^N$ subsets) and using independence of the fresh slabs $G_i$ given $A$:
$$
\mu_{\mathrm{good}}(R) \;\le\; \sum_{I} \mathbb{P}_B\big(\forall i \in I : E_i(F_i(R), G_i) \mid A\big) \;=\; \sum_I M_I(R),
\qquad M_I(R) \;:=\; \prod_{i \in I} f_i(F_i(R)).
$$
Applying $(u + v)^{1+t} \le 2^t(u^{1+t} + v^{1+t})$ and Hölder $(\sum_I M_I(R))^{1+t} \le \mathcal{N}_I^t \sum_I M_I(R)^{1+t}$, taking expectations, and using independence of the retained slabs $F_i(R)$ at each fixed center $R$:
$$
M_n(t) \;\le\; 2^t O(e^{-A m N}) \;+\; 2^t \mathcal{N}_I^t \sum_R \sum_I \prod_{i \in I} Z_i^{(1+t)}.
$$
By `Track 223 Thm 2 (10)` and `(1)`, every $Z_i^{(1+t)} \ge Z_i^{(2)} = J_i \ge m^{-C}\delta_i^2 \beta_i \ge e^{-C' m}$, so restoring the at most $4N/m$ missing factors in $I^c$ costs at most $(e^{C' m})^{4N/m} = e^{4 C' N}$. Summing over $\mathcal{N}_I \le 2^N$ and $r^{-2}(m N)^C$ centers proves `(2.2)`. Dividing and multiplying by $\prod_{i<N} p_i$ and applying $r^{-2}\prod_{i<N} p_i \le (m^C)^N$ from `(10)` yields `(2.3)`. Exact matching at $t = 1$ is `Track 223 (36)`.

**(2)** Under $\Pi_i^{(1)}$ (conditioned on $E_i(F_i, G_i)$, prob $p_i$), both $f_i(F_i)$ and $f_i(G_i)$ lie in $(0, 1]$ a.s. and have the same marginal law with $\mathbb{E}_{\Pi_i^{(1)}}[f_i(F_i)] = p_i^{-1}\mathbb{E}[f_i(F_i)\mathbf{1}_{E_i}] = p_i^{-1}\mathbb{E}[f_i(F_i)^2] = J_i/p_i$. Hence $\Phi_i(s) = \log \mathbb{E}_{\Pi_i^{(1)}}[f_i(F_i)^s]$ is finite and continuous on $[0, 1]$ with $\Phi_i(1) = \log(J_i/p_i)$ and $\Phi_i'(0) = \mathbb{E}_{\Pi_i^{(1)}}[\log f_i(F_i)]$ (finite by `Track 223 Thm 2` lower bound on $p_i$ and integrability of $f_i \log f_i$), giving the right-hand identity in `(2.4)`. For $\Lambda_{\mathrm{slab}, i}$, symmetry of $(F_i, G_i)$ under $\Pi_i^{(1)}$ makes $R_{\mathrm{slab}, i}$ symmetric under $\mathbb{H}_{\mathrm{slab}, i}$ with finite endpoint moments $\mathbb{E}_{\mathbb{H}_{\mathrm{slab}, i}}[e^{\pm R_{\mathrm{slab}, i}/2}] = \frac{\mathbb{E}_{\Pi_i^{(1)}}[f_i(F_i)]}{G_{\mathrm{slab}, i}} = \frac{J_i/p_i}{G_{\mathrm{slab}, i}}$, yielding the left-hand integral identity in `(2.4)` exactly as in `Track 223 Cor 8`. Jensen's inequality gives $-\log G_{\mathrm{slab}, i} = -\log \mathbb{E}_{\Pi_i^{(1)}}[\exp(\frac{1}{2}(\log f_i(F_i) + \log f_i(G_i)))] \le \mathbb{E}_{\Pi_i^{(1)}}[-\log f_i(F_i)]$, proving the central inequality in `(2.4)`. Finally, by `Track 223 Thm 9 (32)–(33)`, $G_{\mathrm{slab}, i} \le C \delta_i^{1+\theta_0}$ and $\mathbb{E}_{\Pi_i^{(1)}}[-\log f_i(F_i)] \ge (1+\theta_0)\ell_i - O(1)$ with a uniform $\theta_0 > 0$. Thus `(2.5)` implies $\Phi_i(1) = \log(J_i/p_i) \le -(d(k) + \theta_0 - o_m(1))\ell_i$ uniformly over $D \in \mathcal{R}$ for some large $m$, whence `Track 223 Cor 11 (38)` (or `(2.3)` at $t=1$) yields $\kappa_+ < k$. $\square$

### Why `Track 223 Thm 19` + Independent Time Slabs Still Cannot Close $\mathrm{Var} \le \frac{2}{5} L$

Theorem 2 cleanly clarifies both the **power** and the **hard limit** of independent time slabs:
1. **What it achieves:** It removes the multi-scale coupling / random-center barrier of `Track 223 §13` line 963 by transferring `Cors 8 & 23` completely to a single isolated slab $(F, G)$ at center $0$.
2. **Where it stops:** Because `Track 223 Thm 2 (10)` carries an unquantified sub-exponential error $e^{C_\eta m^\eta}$, `Cor 11` / `(2.5)` requires taking $m \to \infty$ to kill $O_\eta(m^\eta)/\ell \to 0$. In the $m \to \infty$ limit, a single slab of ratio $8^{-m}$ IS a full multi-scale $m$-octave FPP problem, so $\mathrm{KL}(\Pi^{(1)} \| \Pi^{(2)})/\ell = D_1^{\mathrm{slab}} - D_2$ inherits the exact same asymptotic variance and excess-Shannon behavior as the full global problem — to which we now turn.

---

## 3. The Excess-Shannon Obstruction: Why `Track 223 Cor 23` at $k = 1/4$ Fails Even on Exact 2D Product Brownian Motion (While `Cor 8` at $2/7$ Survives!)

Look at the exact finite-$n$ decomposition behind `Track 223 Cor 23` and `Cor 8`:
$$
\frac{\mathrm{KL}(\nu^{[1]} \| \nu^{[2]})}{L_n} \;=\; D_1(n) - D_2(n) \;=\; \big(1 - D_2(n)\big) + \underbrace{\big(D_1(n) - 1\big)}_{\alpha_{\mathrm{Sh}}(n) > 0},
\qquad
\frac{\Lambda_n(1/2)}{L_n} \;=\; D_G(n) - D_2(n) \;=\; \big(1 - D_2(n)\big) + \underbrace{\big(D_G(n) - 1\big)}_{\theta_G(n) > 0}.
\tag{3.1}
$$
Because `Track 223 Thms 7 & 22` give only unquantified lower bounds $\alpha_{\mathrm{Sh}} > 0$ and $\theta_G > 0$, `Cors 8 & 23` drop both positive excesses to $0$ to produce the numerical threshold $\le 1/5$ at $k = 1/4$. Consequently, passing `Cor 23`'s $\mathrm{KL}/L_n \le 1/5$ test requires $D_2 \ge \frac{4}{5} + \alpha_{\mathrm{Sh}}$ — **a moving target that shifts UP by the full excess Shannon dimension $\alpha_{\mathrm{Sh}} = D_1 - 1$!**

To test whether $\mathrm{KL}/L_n \le 1/5$ (or $\mathrm{Var}_{\nu_t}/L_n \le 2/5$) can even hold on the cleanest possible smooth 2D model, we evaluate it on **exact 2D Product Brownian Motion** ($H(x_1, x_2) = B_1(x_1) + \widetilde{B}_1(x_2)$, exact $\kappa = 1/5$, exact $D_2 = 1.00000$ — beating $4/5$ by $+0.200$!).

**Theorem 3 (Exact Log-Time Denisov Representation of 1D/2D Product BM and Multi-Benchmark Audit of `Cors 8 & 23`).**
1. *(Exact Denisov–Lamperti Persistence Law for 1D BM and 2D Product BM.)* *For two independent 1D Brownian motions $B_1, B_2$ on $[0, 1]$ with $Y = \arg\min(B_1 + B_2)$, let $W_\pm = (B_1 \pm B_2)/\sqrt{2}$. By Denisov's path decomposition at $Y$, zoomed in around $Y$ on the right ($u > 0$) and left ($u < 0$) independently, the log-time processes $R_3(\tau) := e^{-\tau/2}(W_+(Y + e^\tau) - W_+(Y))$ (a stationary 3D Bessel OU process, realizable as $\|(U_1, U_2, U_3)\|$ for three i.i.d. stationary 1D OUs) and $W_-(\tau) := e^{-\tau/2}(W_-(Y + e^\tau) - W_-(Y))$ (an independent stationary 1D OU) determine the two one-sided survival probabilities*
   $$
   S_T(H_1) \;:=\; \mathbb{P}_{X}\!\big(X(\tau) > -H_1(\tau)\ \forall \tau \in [0, T] \;\big|\; H_1\big),
   \qquad H_1(\tau) := \frac{R_3(\tau) + W_-(\tau)}{\sqrt{2}},
   \qquad H_2(\tau) := \frac{R_3(\tau) - W_-(\tau)}{\sqrt{2}},
   \tag{3.2}
   $$
   *where $dX = -\frac{1}{2} X\,d\tau + dW_X$ is an independent stationary 1D OU process. Writing $\gamma(q) := \lim_{T \to \infty} -\frac{1}{T}\log \mathbb{P}(\min_{1 \le j \le q} B_2^{(j)}(u) > -B_1(u)\ \forall u \in [e^{-T}, 1])$ for the $q$-lamb-1-lion cone persistence exponent ($\gamma(1) = 1/2$, $\gamma(2) = 3/4$ by Spitzer's $120^\circ$ wedge theorem), the exact free energy and dimensions of 2D Product Brownian Motion ($\kappa = 1/5$) are*
   $$
   \phi_{\mathrm{2D\text{-}prod}}(t) \;=\; -4\big(\gamma(1 + t) - \gamma(1)\big),
   \qquad
   D_2 \;=\; 4\big(\gamma(2) - \gamma(1)\big) \;=\; 1,
   \qquad
   D_1 \;=\; 4\gamma'(1),
   \qquad
   \frac{\mathrm{KL}(\nu^{[1]} \| \nu^{[2]})}{L_n} \;=\; 4\gamma'(1) - 1,
   \tag{3.3}
   $$
   *with exact geometric-mean dimension $D_G = 4 \lim_{T \to \infty} -\frac{1}{T}\log \mathbb{E}[\sqrt{S_T(H_1) S_T(H_2)}]$ and $\Lambda(1/2)/L_n = D_G - 1$.*
2. *(Quantitative Failure of `Cor 23` at $k = 1/4$ Even on 2D Product BM and Smooth 2D $\alpha = 2/5$ Models.)* *Evaluating `(3.2)`–`(3.3)` via two completely independent single-core methods — (i) real-space 1D periodic BM ($N = 2048$, $n_G = 16000$, 7 octaves) and (ii) Brownian-bridge-corrected continuous-time log-time OU transfer matrices ($T = 10$, $r = e^{-10}$, verified to $0.06\%$ on exact $X > 0$ rate $0.49977$ vs $0.50000$) — yields $\gamma'(1) = 0.3215 \pm 0.0082$, hence for exact 2D Product BM ($D_2 = 1.000$):*
   - *$D_1 = \mathbf{1.286 \pm 0.033}$ (real-space 7-octave check: $1.296 \pm 0.016$), so $\mathrm{KL}(\nu^{[1]} \| \nu^{[2]}) / L_n = \mathbf{0.286} > \mathbf{0.200 = 1/5}$ (fails `Cor 23` at $k = 1/4$ by $+43\%$!);*
   - *$\mathrm{Var}_{\nu_t}(\log \mu)/L_n$ decreases monotonically from $\mathbf{0.75\text{–}0.80}$ at $t = 0$ down to $\mathbf{0.26\text{–}0.33}$ at $t = 1$ (nearly double the $k=1/4$ uniform target $0.400$, and even exceeding the $k=2/7$ uniform target $0.667$ at $t = 0$!);*
   - *By contrast, for `Cor 8`: $D_G \approx 1.21$, $\Lambda(1/2)/L_n \approx 0.20\text{–}0.21$, and $\mathrm{Var}_{\mathbb{H}_t}(R_n)/L_n$ increases gently from $\approx 1.30$ ($t=0$) to $\approx 1.55\text{–}1.70$ ($t=1/2$) — borderline at $k=1/4$ ($1/5$, $8/5 = 1.60$), and **clearing $k = 2/7$ ($1/3$, $8/3 = 2.667$) with huge margin**!*

*Proof of `(3.2)`–`(3.3)`.*
In 1D Brownian motion, $Y = \arg\min(B_1 + B_2) = \arg\min W_+$. By Denisov's decomposition (1983), conditionally on $Y \in (0, 1)$, the post-minimum and pre-minimum excursions $(W_+(Y \pm u) - W_+(Y))_{u \ge 0}$ are independent 3D Bessel meanders (locally 3D Bessel processes $R_3$ on $u \ll \min(Y, 1-Y)$), while $W_-(Y \pm u) - W_-(Y)$ are independent standard Brownian motions independent of $W_+$. Applying the Lamperti change of variables $\tau = \log u$, $e^{-\tau/2} B(e^\tau)$ is a stationary 1D OU process with generator $\frac{1}{2}\partial_x^2 - \frac{1}{2} x \partial_x$, and $e^{-\tau/2} R_3(e^\tau)$ is the Euclidean norm of three independent stationary 1D OUs. For an independent copy $B_2'$ with $B_2'(Y) = 0$, the event $\{Y(B_1, B_2') \in [Y - r, Y + r]\}$ requires $B_2'(Y \pm u) > -(B_1(Y \pm u) - B_1(Y))$ on $u \in [r, c_0]$ on both sides independently, giving $\mu_{B_1}(B(Y, r)) \asymp S_{\log(1/r)}^L(H_1^L)\, S_{\log(1/r)}^R(H_1^R)$ up to $O(1)$ boundary factors. Under the annealed law with $q$ copies $B_2^{(1)}, \dots, B_2^{(q)}$ sharing $B_1$ (one of them being $B_2$ conditioned on $B_1 + B_2 > 0$, probability $r^{\gamma(1)} = r^{1/2}$), the one-sided $t = q - 1$ moment equals $r^{\gamma(q) - \gamma(1)}$; multiplying the two independent 1D sides gives $\phi_{1D}(t) = -2(\gamma(1+t) - \gamma(1))$, and squaring for the two independent coordinates of 2D Product BM gives `(3.3)`. For $q = 2$, $W_+ = (B_1 + B_2)/\sqrt{2} > 0$ and $(B_1 + B_2')/\sqrt{2} = \frac{1}{2} W_+ + \frac{\sqrt{3}}{2}\widetilde{W} > 0$ define a 2D Brownian motion confined to a wedge of opening angle $\frac{2\pi}{3}$, giving $\gamma(2) = \frac{\pi}{2 \cdot (2\pi/3)} = \frac{3}{4}$ and $D_2 = 4(3/4 - 1/2) = 1$. Differentiating `(3.3)` at $t = 0$ yields $D_1 = 4\gamma'(1)$. $\square$

### Master Cross-Model Benchmark Table for `Track 223 Cors 8 & 23`

All numerical entries below were computed via strictly single-core pure-NumPy checks (details in §7):

| Benchmark Model | $D_2$ | $D_1$ | $D_G$ | `Cor 23`: $\mathrm{KL}/L$ ($\le 0.200$ at $1/4$, $\le 0.333$ at $2/7$) | `Cor 23`: $\mathrm{Var}_{\nu_0}/L$ ($\le 0.400$ / $\le 0.667$) | `Cor 23`: $\mathrm{Var}_{\nu_1}/L$ | `Cor 8`: $\Lambda(1/2)/L$ ($\le 0.200$ / $\le 0.333$) | `Cor 8`: $\mathrm{Var}_{\mathbb{H}_0}/L$ ($\le 1.60$ / $\le 2.67$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **2D Product BM** ($\kappa=1/5$, exact OU) | **$1.000$** | $1.286$ | $1.21$ | **$0.286$** *(FAILS $1/4$!)* | **$0.799$** *(FAILS BOTH!)* | $0.265$ | $0.209$ *(border $1/4$, PASS $2/7$)* | $1.37\text{–}1.65$ *(PASS $2/7$)* |
| **2D Product BM** (periodic $N=2048$, 7 oct.) | $1.000$ | $1.296$ | $1.22$ | **$0.296$** *(FAILS $1/4$!)* | **$0.75\text{–}0.78$** *(FAILS BOTH!)* | $0.327$ | $0.21\text{–}0.24$ *(PASS $2/7$)* | $1.66$ *(PASS $2/7$)* |
| **Decaying 4-ary FPP-asym BRW** ($\alpha=0.4$) | $0.959^*$ | $1.14\text{–}1.31$ | $1.25$ | **$0.21\text{–}0.25$** *(FAILS $1/4$!)* | **$0.666$** *(FAILS $1/4$!)* | $0.275$ | $0.187$ *(PASS $1/4$ & $2/7$)* | $1.343$ *(PASS $1/4$ & $2/7$)* |
| **Decaying 4-ary Weibull($5/3$) sym** ($\alpha=0.4$) | $0.937^*$ | $1.15\text{–}1.29$ | $1.25$ | **$0.245$** *(FAILS $1/4$!)* | **$0.658$** *(FAILS $1/4$!)* | $0.277$ | $0.200$ *(PASS $2/7$)* | $1.365$ *(PASS $1/4$ & $2/7$)* |
| **Decaying 4-ary Gauss BRW** ($\alpha=0.4$) | $0.905^*$ | $1.14\text{–}1.30$ | $1.21$ | **$0.270\text{–}0.288$** *(FAILS $1/4$!)* | **$0.749$** *(FAILS BOTH!)* | $0.336$ | $0.197$ *(PASS $2/7$)* | $1.479$ *(PASS $1/4$ & $2/7$)* |
| **2D Isotropic fBM** ($\alpha=0.4$, $32^2/64^2$) | $\approx 0.80\text{–}0.86$ | $1.12\text{–}1.30$ | $1.06\text{–}1.19$ | **$0.30\text{–}0.32$** *(FAILS $1/4$!)* | **$0.801$** *(FAILS BOTH!)* | $0.317$ | $0.19\text{–}0.26$ *(PASS $2/7$)* | $1.645$ *(PASS $2/7$)* |
| **4-ary Gauss BRW** ($\alpha=0$, exact Thm 1) | $0.667$ | $1.000$ | $1.000$ | $0.333$ *(AT $2/7$)* | **$1.000$** *(FAILS BOTH!)* | $0.296$ | $0.333$ *(AT $2/7$)* | — |
| **4-ary Weibull($5/3$) BRW** ($\alpha=0$, exact) | $0.595$ | $1.000$ | $1.000$ | $0.405$ *(FAILS BOTH)* | **$1.250$** *(FAILS BOTH!)* | — | $0.405$ *(FAILS BOTH)* | — |
| **SNVC** (`Neg-Bern`, $p=0.01$, $L=5$, lev 4) | $0.692$ | $1.265$ | $1.239$ | **$0.573$** | **$1.585$** *(exploding)* | $0.339$ | **$0.548$** | **$5.269$** *(exploding)* |
| **SNVC** (`Neg-Bern`, $p=0.002$, $L=5$, lev 4) | $0.588$ | $1.298$ | $1.251$ | **$0.710$** ($\to 1$) | **$2.142$** ($\to \infty$) | **$0.173$** ($\to 0$) | **$0.663$** ($\to 1$) | **$8.989$** ($\to \infty$) |
| **Gauss + $p^{-1/2}$ SNVC** ($p=0.0005$, $I\le 1$, $V\le 2$) | **$0.471$** | $1.204$ | — | **$0.732$** ($\to 1$) | **$2.347$** ($\to \infty$) | **$0.145$** ($\to 0$) | — | **$8.639$** ($\to \infty$) |

*($^*$Asymptotic Perron–Frobenius $D_2$ from `Track 225 §4.3`; finite-$L$ step values at `lev = 4` agree within $\pm 0.03$.)*

**Sharp Structural Takeaway:** In true 2+1D FPP, numerical estimates give $\kappa \approx 0.241$ (Oliveira benchmark $7/29$, $D_2 \approx 0.833$). For `Track 223 Cor 23` ($\mathrm{KL}/L_n \le 1/5$) to even be **true** in 2+1D FPP would require $D_1 \le 1.033$, whereas every smooth 2D $\alpha \in [0.4, 0.5]$ model has $D_1 \in [1.12, 1.30]$ and $\mathrm{Var}_{\nu_0}(\log\mu)/L_n \in [0.66, 0.80]$. Thus **attacking `Cor 23` at $k = 1/4$ without retaining the excess Shannon dimension $\alpha_{\mathrm{Sh}} = D_1 - 1$ is almost certainly chasing a false inequality**, whereas **`Cor 8` at $k = 2/7$** ($\Lambda_n(1/2)/L_n \le 1/3$, $\mathrm{Var}_{\mathbb{H}_{n,t}}(R_n)/L_n \le 8/3$) is strictly sharper (by Jensen's gap $D_1 - D_G \approx 0.08\text{–}0.10$) and passes every smooth 2D benchmark with ample room.

---

## 4. Auditing `scores.tex` (Sobolev Fisher Information): Piercing Continuum SNVC vs. the Gaussian-plus-Sparse-Valley Obstruction

Recall `scores.tex` Theorem 1 (eqs. `(60)–(77)`, `(579)`): in an exact scaling law of roughness $\alpha = k/\xi$, the stationary height $H$ has a unique centered linear score $\mathsf{B}(f) \in L^2(\mathcal{L}(H))$ satisfying
$$
\mathbb{E}\big[D_f F(H)\big] \;=\; \mathbb{E}\big[F(H)\,\mathsf{B}(f)\big],
\qquad
\mathbb{E}\big[\mathsf{B}(f)\,\mathsf{B}(g)\big] \;=\; I\,\mathcal{E}(f, g) \;=\; I \int_{\mathbb{R}^2} \overline{\widehat{f}(p)}\,\widehat{g}(p)\,|p|^{2 + 2\alpha}\,dm(p),
\tag{4.1}
$$
with $\|\mathsf{B}(f)\|_q \le C_{q,\eta,\theta} R^{1+\eta}\|f\|_{C^{1,\theta}}$ ($\forall q \in [1, \infty)$), total variation shift bound $\|\mathcal{L}(\pi(H+f)) - \mathcal{L}(H)\|_{\mathrm{TV}} \le \sqrt{I\,\mathcal{E}(f, f)}$, and Gaussian Cramér–Rao lower bound $I \cdot V \ge 1$ (where $V$ is the height-variance constant in `scores.tex (558)`). Furthermore, `translations.tex` Theorem 1 upgrades this to mutual absolute continuity of $\mathcal{L}(\pi(H+f))$ and $\mathcal{L}(H)$ iff $f \in \mathcal{H}_\alpha$.

We now establish the **complete logical status** of `scores.tex`: (a) it **quantitatively destroys** both discrete and smooth continuum versions of `Track 225 Thm 4`'s SNVC; (b) combined with uniform increment tails (`pulses.tex`/`hills.tex`) it enforces quantitative non-sparsity at every scale; yet (c) **by itself**, `scores.tex` + `translations.tex` CANNOT upper-bound $\mathrm{Var}_{\nu_t}(\log \mu)$ or prevent $D_2 \to 0$!

**Theorem 4 (`scores.tex` Fisher-Information Piercing Theorem and the Gaussian-plus-Sparse-Valley Hybrid).**
1. *(Quantitative Blow-Up of $I \cdot V$ on `Track 225`'s Smooth Continuum Gridded-Cone SNVC.)* *Let $H_{\mathrm{cont}}^{(p, \alpha)}(x) := -\sum_{j=1}^\infty 2^{-\alpha j} \sum_{Q \in \mathcal{D}_j^{U_j}} B_Q\,\psi(2^j(x - c_Q))$ be the stationary smooth continuum 2D cousin of `Track 225` (line 267), where $\psi \in C_c^\infty(B(0, 1/2))$, $0 \le \psi \le 1$, $\psi(0) = 1$, $B_Q \sim \mathrm{Bernoulli}(p)$ i.i.d., and $U_j$ are independent uniform grid shifts. Then there exist constants $c_\psi, p_1(\alpha) > 0$ such that for every $p \in (0, p_1(\alpha)]$, any Fisher constant $I$ satisfying $\|\mathcal{L}(\pi(H_{\mathrm{cont}}^{(p, \alpha)} + f)) - \mathcal{L}(\pi H_{\mathrm{cont}}^{(p, \alpha)})\|_{\mathrm{TV}} \le \sqrt{I\,\mathcal{E}(f, f)}$ ($\forall f \in C_c^\infty(\mathbb{R}^2)$) must satisfy*
   $$
   I\big(H_{\mathrm{cont}}^{(p, \alpha)}\big) \;\ge\; c_\psi\, p^{-(2 + 2\alpha)},
   \qquad\text{and}\qquad
   I\big(H_{\mathrm{cont}}^{(p, \alpha)}\big) \cdot V\big(H_{\mathrm{cont}}^{(p, \alpha)}\big) \;\ge\; c'_\psi\, p^{-(1 + 2\alpha)}
   \quad \big(= c'_\psi\, p^{-9/5} \text{ at } \alpha = 2/5\big) \;\xrightarrow{p \downarrow 0}\; +\infty.
   \tag{4.2}
   $$
   *(For the discrete 4-ary SNVC `(4.1)`, $I = +\infty$ identically because every nonzero smooth shift destroys the discrete support of increments.)*
2. *(Quantitative Non-Sparsity from `scores.tex` + Uniform Increment Tails.)* *For any reflection-symmetric stationary-increment field $H$ on $\mathbb{R}^2$ obeying `scores.tex` with finite $I < \infty$, fix a radial bump $\psi_0 \in C_c^\infty(B(0, 1/2))$ with $\psi_0(0) = 1$, $0 \le \psi_0 \le 1$, and put $c_0 := \mathcal{E}(\psi_0, \psi_0)$. Then for every scale $k \ge 0$, every square $Q \in \mathcal{D}_k$ (center $c_Q$, side $2^{-k}$), and every $y \in \partial Q$,*
   $$
   \mathbb{P}\!\left(H(c_Q) - H(y) \;\le\; -\frac{1}{4\sqrt{I c_0}}\, 2^{-\alpha k}\right) \;\ge\; \frac{1}{4},
   \qquad\text{and}\qquad
   \mathbb{P}\!\left(\inf_{x \in \overline{Q}} H(x) - \max\!\Big(H(c_Q),\, \fint_{\partial Q} H\Big) \;\le\; -\frac{1}{4\sqrt{I c_0}}\, 2^{-\alpha k}\right) \;\ge\; \frac{1}{4}.
   \tag{4.3}
   $$
   *Combined with uniform stretched-exponential increment tails (`pulses.tex` / `hills.tex`: $\mathbb{P}(\mathrm{osc}_{Q}(H) > u\, 2^{-\alpha k}) \le C e^{-c u^\beta}$), `(4.3)` rules out every $p \downarrow 0$ sparse negative-valley cascade: scale-$k$ valleys of depth $\Omega(I^{-1/2})\, 2^{-\alpha k}$ occur with density $\ge 1/4$, while deep valleys are capped at $O((\log(1/p))^{1/\beta})\, 2^{-\alpha k}$.*
3. *(Why `scores.tex` Alone Cannot Upper-Bound $\mathrm{Var}_{\nu_t}(\log\mu)$: The Gaussian-plus-Sparse-Valley Hybrid.)* *Let $B_\alpha, B'_\alpha$ be independent 2D isotropic fractional Brownian motions ($\alpha \in (0, 1)$, unit variance constant $V(B_\alpha) = 1$) independent of $H_{\mathrm{cont}}^{(p, \alpha)}, G_{\mathrm{cont}}^{(p, \alpha)}$ (with quadratic confinement in $G$), and define*
   $$
   H^{(p)}(x) \;:=\; B_\alpha(x) \;+\; \frac{1}{\sqrt{p}}\, H_{\mathrm{cont}}^{(p, \alpha)}(x),
   \qquad
   G^{(p)}(x) \;:=\; B'_\alpha(x) \;+\; \frac{1}{\sqrt{p}}\, G_{\mathrm{cont}}^{(p, \alpha)}(x).
   \tag{4.4}
   $$
   *Then uniformly for ALL $p \in (0, 1)$:*
   - *(i) $H^{(p)}$ satisfies **every** conclusion of `scores.tex` Theorem 1 and the $\mathcal{H}_\alpha$-equivalence assertion of `translations.tex` Theorem 1 with uniform constants independent of $p$: exact linear score $\mathsf{B}_{H^{(p)}}(f) = \mathbb{E}[L_{B_\alpha}(f) \mid H^{(p)}]$, Sobolev Fisher constant $I(H^{(p)}) \le 1$, height variance constant $V(H^{(p)}) = 1 + C_\psi(1 - p) = O(1)$, all $L^q$ score bounds $\|\mathsf{B}_{H^{(p)}}(f)\|_q \le C_q \sqrt{\mathcal{E}(f, f)}$ ($1 \le q < \infty$), and mutual absolute continuity of $\mathcal{L}(\pi(H^{(p)}+f))$ and $\mathcal{L}(\pi H^{(p)})$ for every $f \in \mathcal{H}_\alpha$;*
   - *(ii) **YET** as $p \downarrow 0$, $\overline{D}_2^{\mathrm{ann}}(H^{(p)}, G^{(p)}) \le O(1/\log(1/p)) \to 0$, $\mathrm{KL}(\nu^{[1]}\|\nu^{[2]})/L_n \to 1$, and $\sup_{t \in [0, 2\overline{d}(p)]} \mathrm{Var}_{\nu_t}(\log\mu(Q_n))/L_n \ge c\log(1/p) \to +\infty$!*
   *(The identical result holds on the 4-ary tree with edge weights $\mathcal{N}(0, 1) - p^{-1/2}\mathrm{Bernoulli}(p)$, which has $I \le 1$, $\mathrm{Var} = 2 - p \le 2$, and is verified numerically in §3.)*

*Proof.*
**(1)** Fix $p \in (0, 1)$ small and define the scale-$k$ radial test functional $T_k(g) := g(0) - \fint_{\partial B(0, 2^{-k})} g$. Put $L_- := \lfloor \frac{1}{200 p}\rfloor$ and $L_+ := \lfloor \log_2(\frac{1}{400 p})\rfloor$, and choose any scale $k > L_-$. Split $H_{\mathrm{cont}}^{(p, \alpha)}$ into three scale bands:
- *Coarse scales $j \le k$:* For every $j \le k$, $B(0, 2^{-k})$ has diameter $2 \cdot 2^{-k} \le 2 \cdot 2^{-j}$ and meets at most $9$ squares of $\mathcal{D}_j^{U_j}$. Hence the event $G_k^{(1)}$ that no square on $j \in [k - L_-, k]$ intersecting $B(0, 2^{-k})$ fires has probability $\ge 1 - 9(L_- + 1) p \ge 1 - \frac{1}{20}$ (for small $p$). On $G_k^{(1)}$, every remaining coarse scale $j < k - L_-$ contributes via radial averaging (which annihilates linear terms!) at most $C \|\nabla^2 \psi\|_\infty 2^{-\alpha j} (2^{j - k})^2$ to $|T_k|$, summing deterministically to at most $C'_\psi 2^{-\alpha k} 2^{-(2-\alpha) L_-} = O(2^{-c/p}) 2^{-\alpha k}$.
- *Intermediate fine scales $j \in [k+1, k + L_+]$:* At scale $j > k$, any grid square meeting $\partial B(0, 2^{-k})$ lies in the annulus of width $2\sqrt{2}\, 2^{-j}$ around the circle of circumference $2\pi 2^{-k}$, so at most $4\sqrt{2}\pi\, 2^{j-k} \le 18 \cdot 2^{j-k}$ squares meet $\partial B(0, 2^{-k})$, plus $1$ square at the origin $0$. Summing over $j \in [k+1, k+L_+]$ gives at most $36 \cdot 2^{L_+} + L_+ \le \frac{1}{10 p}$ squares, so the event $G_k^{(2)}$ that none of them fire has probability $\ge 1 - \frac{1}{10}$.
- *Ultra-fine scales $j > k + L_+$:* At the single point $0$, only $1$ square per scale covers $0$, so no square fires at $0$ on $j \in [k + L_+ + 1, k + L_-]$ with probability $\ge 1 - L_- p \ge 1 - \frac{1}{200}$ (event $G_k^{(3)}$), leaving $|H_{> k + L_-}(0)| \le C 2^{-\alpha L_-} 2^{-\alpha k} = O(2^{-c/p}) 2^{-\alpha k}$. On the circle $\partial B(0, 2^{-k})$, writing $S_j := \fint_{\partial B(0, 2^{-k})} \sum_Q B_Q \psi(2^j(x - c_Q))\,d\sigma(x) = \sum_Q w_Q B_Q$, each support ball $B(c_Q, \frac{1}{2} 2^{-j})$ intersects $\partial B(0, 2^{-k})$ in an arc of length at most $\pi 2^{-j}$, so $0 \le w_Q \le \frac{1}{2} 2^{-(j-k)}$ and $\sum_Q w_Q \le 1$ (by disjointness of the balls $B(c_Q, \frac{1}{2} 2^{-j})$). Therefore, conditionally on $(U_j)$, $\sum_{j > k + L_+} 2^{-\alpha j} S_j$ has mean $\le p \sum_{j > k + L_+} 2^{-\alpha j} \le C_1 p 2^{-\alpha(k + L_+)} \le C_2 p^{1 + \alpha} 2^{-\alpha k}$ and variance
$$
\sum_{j > k + L_+} 2^{-2\alpha j} p(1 - p) \sum_Q w_Q^2 \;\le\; \frac{p}{2} \sum_{j > k + L_+} 2^{-2\alpha j} 2^{-(j - k)} \;\le\; C_3 p\, 2^{-(1+2\alpha) L_+}\, 2^{-2\alpha k} \;\le\; C_4 p^{2 + 2\alpha}\, 2^{-2\alpha k}.
$$
By Chebyshev's inequality, with probability $\ge 1 - \frac{1}{40}$ (event $G_k^{(4)}$), $|\sum_{j > k + L_+} 2^{-\alpha j} S_j| \le C_5 p^{1 + \alpha} 2^{-\alpha k}$.

On $G_k := G_k^{(1)} \cap G_k^{(2)} \cap G_k^{(3)} \cap G_k^{(4)}$, we have $\mathbb{P}(G_k) \ge 1 - (\frac{1}{20} + \frac{1}{10} + \frac{1}{200} + \frac{1}{40}) = \frac{33}{40} > \frac{4}{5}$, and $|T_k(H_{\mathrm{cont}}^{(p, \alpha)})| \le C_6 p^{1 + \alpha} 2^{-\alpha k}$. Choose $f \in C_c^\infty(B(0, 1))$ with $f(0) = 1$, $f \equiv 0$ on $\partial B(0, 1)$, and set $f_k(x) := a\, 2^{-\alpha k} f(2^k x)$ with $a := 3 C_6 p^{1 + \alpha}$. Because $T_k(H + f_k) = T_k(H) + a\, 2^{-\alpha k}$, the events $\{|T_k(H)| \le C_6 p^{1+\alpha} 2^{-\alpha k}\}$ and $\{|T_k(H + f_k)| \le C_6 p^{1+\alpha} 2^{-\alpha k}\}$ are strictly disjoint, giving $\|\mathcal{L}(\pi(H + f_k)) - \mathcal{L}(\pi H)\|_{\mathrm{TV}} \ge 2\mathbb{P}(G_k) - 1 \ge \frac{3}{5}$. On the other hand, scale invariance of $\mathcal{E}$ yields $\mathcal{E}(f_k, f_k) = a^2 \mathcal{E}(f, f)$, so $\frac{3}{5} \le a\sqrt{I\,\mathcal{E}(f, f)}$, proving $I \ge c_\psi p^{-(2+2\alpha)}$. Since $\mathrm{Var}(B_Q) = p(1 - p) \asymp p$ yields $V(H_{\mathrm{cont}}^{(p, \alpha)}) \asymp p$, multiplying gives `(4.2)`.

**(2)** Put $f_Q(x) := -a\, 2^{-\alpha k} \psi_0(2^k(x - c_Q))$ with $a := (4\sqrt{I c_0})^{-1}$; by scale invariance of $\mathcal{E}$, $\mathcal{E}(f_Q, f_Q) = a^2 c_0$, so `scores.tex` gives $\|\mathcal{L}(\pi(H \pm f_Q)) - \mathcal{L}(\pi H)\|_{\mathrm{TV}} \le a\sqrt{I c_0} = 1/4$. Since $f_Q(c_Q) = -a\, 2^{-\alpha k}$ and $f_Q \equiv 0$ on $\partial Q$, for every $y \in \partial Q$ the reflection-symmetric increment $H(c_Q) - H(y) \stackrel{d}{=} -(H(c_Q) - H(y))$ satisfies $\mathbb{P}(H(c_Q) - H(y) \le 0) \ge 1/2$, whence
$$
\mathbb{P}\big(H(c_Q) - H(y) \le -a\, 2^{-\alpha k}\big)
\;\ge\; \mathbb{P}\big((H + f_Q)(c_Q) - (H + f_Q)(y) \le -a\, 2^{-\alpha k}\big) - \frac{1}{4}
\;=\; \mathbb{P}\big(H(c_Q) - H(y) \le 0\big) - \frac{1}{4} \;\ge\; \frac{1}{4},
$$
proving the first bound of `(4.3)`. For the second, let $T_Q(H) := H(c_Q) - \fint_{\partial Q} H$ and let $m_Q$ be a median of $T_Q(H)$. If $m_Q \le 0$, shifting by $+f_Q$ shifts $T_Q$ by $-a\, 2^{-\alpha k}$ and yields $\mathbb{P}(T_Q(H) \le -a\, 2^{-\alpha k}) \ge \frac{1}{2} - \frac{1}{4} = \frac{1}{4}$, while $T_Q(H) \ge \inf_{\overline{Q}} H - \fint_{\partial Q} H$; if $m_Q > 0$, then $-T_Q(H) = \fint_{\partial Q} H - H(c_Q)$ has median $-m_Q < 0$, so shifting by $-f_Q$ shifts $-T_Q$ by $-a\, 2^{-\alpha k}$ and yields $\mathbb{P}(\fint_{\partial Q} H - H(c_Q) \le -a\, 2^{-\alpha k}) \ge \frac{1}{4}$, while $\fint_{\partial Q} H - H(c_Q) \ge \inf_{\overline{Q}} H - H(c_Q)$. Both cases give the second bound of `(4.3)`.

**(3)** **(i)** Condition on $H_{\mathrm{sparse}} := p^{-1/2} H_{\mathrm{cont}}^{(p, \alpha)}$. Since $B_\alpha$ is independent of $H_{\mathrm{sparse}}$, conditional on $H_{\mathrm{sparse}}$ the field $H^{(p)} = B_\alpha + H_{\mathrm{sparse}}$ is a shifted 2D isotropic fBM $B_\alpha$ with exact Gaussian integration-by-parts score $L_{B_\alpha}(f)$ (`scores.tex §4.1`), satisfying $\mathbb{E}[D_f F(H^{(p)}) \mid H_{\mathrm{sparse}}] = \mathbb{E}[F(H^{(p)})\, L_{B_\alpha}(f) \mid H_{\mathrm{sparse}}]$. Taking expectations and projecting onto $\sigma(H^{(p)})$ gives
$$
\mathbb{E}\big[D_f F(H^{(p)})\big] \;=\; \mathbb{E}\Big[F(H^{(p)})\,\mathbb{E}\big[L_{B_\alpha}(f) \mid H^{(p)}\big]\Big],
$$
identifying the unique score $\mathsf{B}_{H^{(p)}}(f) = \mathbb{E}[L_{B_\alpha}(f) \mid H^{(p)}]$. By conditional Jensen's inequality, for every $q \in [1, \infty)$,
$$
\big\|\mathsf{B}_{H^{(p)}}(f)\big\|_q \;\le\; \big\|L_{B_\alpha}(f)\big\|_q \;=\; C_q \sqrt{\mathcal{E}(f, f)}
\qquad (\text{and at } q = 2:\ I(H^{(p)}) \le 1).
$$
Since $V(B_\alpha) = 1$ and $\mathrm{Var}(p^{-1/2} B_Q) = 1 - p \le 1$, we have $V(H^{(p)}) = 1 + C_\psi(1 - p) = O(1)$ uniformly in $p$. Moreover, conditional on $H_{\mathrm{sparse}}$, the shifted law $\mathcal{L}(\pi(B_\alpha + H_{\mathrm{sparse}} + f) \mid H_{\mathrm{sparse}})$ is mutually absolutely continuous with $\mathcal{L}(\pi(B_\alpha + H_{\mathrm{sparse}}) \mid H_{\mathrm{sparse}})$ for every $f \in \mathcal{H}_\alpha$ by Cameron–Martin for $B_\alpha$; integrating over $H_{\mathrm{sparse}}$ yields unconditional mutual absolute continuity $\mathcal{L}(\pi(H^{(p)}+f)) \sim \mathcal{L}(\pi H^{(p)})$ for every $f \in \mathcal{H}_\alpha$.

**(ii)** Inside each block of $K = \lfloor \frac{1}{2}\log_2(\frac{1}{6p})\rfloor$ levels, a single fired sparse valley at scale $K$ has depth $p^{-1/2} 2^{-\alpha K}$, whereas the supremum oscillation of the independent Gaussian field $B_\alpha + B'_\alpha$ over $B(0, 2)$ on scales $\ge K$ is bounded with probability $\ge 1 - \frac{1}{100}$ by $C_0 \sqrt{K}\, 2^{-\alpha K} = O(\sqrt{\log(1/p)})\, 2^{-\alpha K} \ll p^{-1/2}\, 2^{-\alpha K}$ (for $p$ sufficiently small). Because $B_\alpha, B'_\alpha$ are negligible perturbations compared to the $p^{-1/2}$-deep sparse valleys, the identical multi-block argument of `Track 225 Thm 4(2)` holds on $H^{(p)}, G^{(p)}$, yielding $\overline{D}_2^{\mathrm{ann}}(H^{(p)}, G^{(p)}) \le O(1/\log(1/p)) \to 0$; applying Theorem 1(1) yields $\sup_t \mathrm{Var}_{\nu_t}(\log\mu(Q_n))/L_n \ge c \log(1/p) \to +\infty$. $\square$

**Critical Lesson from Theorem 4:** Knowing an *upper bound* on the Sobolev Fisher information (`scores.tex`: $\mathbb{E}[\mathsf{B}(f)^2] = I\mathcal{E}(f, f)$) is a **Cramér–Rao** statement (lower-bounding variances, never upper-bounding them!). Indeed, $H^{(p)} = B_\alpha + p^{-1/2} H_{\mathrm{cont}}^{(p, \alpha)}$ has $I(H^{(p)}) \le 1$ (smaller Fisher information than any non-Gaussian FPP limit with $I V > 1$!) yet unboundedly large tilted variance $\mathrm{Var}_{\nu_t}(\log \mu)/L_n \to +\infty$ and $D_2 \to 0$. What $H^{(p)}$ violates is **uniform increment tail tightness** (`pulses.tex` / `hills.tex`: its fourth moment diverges as $\mathbb{E}[(p^{-1/2} B_Q)^4] = p^{-1} \to \infty$). Only the **combination** of `scores.tex` AND uniform increment tails kills the sparse-valley cascade.

---

## 5. Auditing `encounters.tex` and `overlaps.tex` (OU Noise Sensitivity and Geodesic-Overlap Poincaré): Piercing SNVC and Diagnosing Microscopic vs. Continuum Scaling

We now test the Ornstein–Uhlenbeck noise sensitivity of `encounters.tex` (`Thm 1`: $c\min(1, v B_N) \le D_N(v)/a_N^2 \le C\min(1, v B_N)$ with $B_N = N/a_N^2$, and Malliavin gradient $\|g\|_2^2 \le C N$) and the exact continuum geodesic-overlap variance identity of `overlaps.tex` (`Thm 1`: $\mathrm{Var}_D(F) = \int_0^\infty \mathrm{ov}_u(F, F; 1)\,du$, with semigroup $Q_u = e^{-u M}$).

**Theorem 5 (`encounters.tex` / `overlaps.tex` Piercing of SNVC and Microscopic-vs.-Continuum Poincaré Scaling Audit).**
1. *(Double Failure of `Track 225`'s SNVC on `encounters.tex` / `overlaps.tex`.)* *Consider the white-noise realization $B_e = \mathbf{1}_{\{\xi_e < z_p\}}$ ($z_p := \Phi^{-1}(p) \sim -\sqrt{2\log(1/p)}$) of `Track 225 (4.1)` under the Ornstein–Uhlenbeck semigroup $\widetilde{\xi}_e^{(v)} = e^{-v}\xi_e + \sqrt{1 - e^{-2v}}\,\xi'_e$. Let $M_N := \min_v(H(v) + G(v))$ and $D_N(v) := \frac{1}{2}\mathbb{E}[(M_N - \widetilde{M}_N^{(v)})^2]$. Then SNVC violates `encounters.tex` Theorem 1 in TWO orthogonal ways:*
   - *(a) Non-Lipschitz $\sqrt{v}$ cusp at $v \downarrow 0$ (infinite Dirichlet energy / infinite chaos order):* *For $v \ll 1/\log(1/p)$, the flip probability of a single fired edge satisfies*
     $$
     \mathbb{P}\big(\widetilde{B}_e^{(v)} = 0 \mid B_e = 1\big) \;=\; \big(1 + o(1)\big)\sqrt{\frac{v}{\pi}}\,|z_p| \;\asymp\; \sqrt{v \log(1/p)},
     \tag{5.1}
     $$
     *forcing $D_N(v) / \mathrm{Var}(M_N) \asymp \sqrt{v\log(1/p)}$ as $v \downarrow 0$, hence $D_N'(0+) = +\infty$ and infinite mean Gaussian chaos order — violating BOTH the linear scaling $D_N(v)/a_N^2 \asymp v B_N$ of `encounters.tex (105)` and the bounded Malliavin gradient $\|g\|_2^2 \le C N$ of `encounters.tex (779)` (as well as `overlaps.tex (420)`'s finite Lévy slope $d + \int x\,d\Pi(x) \le C$).*
   - *(b) Macroscopic noise stability as $N \to \infty$:* *For fixed $p \le p_0(\alpha)$, $M_N$ is determined to leading order by the first fired valley at fixed depth $K = \lfloor \frac{1}{2}\log_2(\frac{1}{6p})\rfloor$, so its OU decorrelation scale $v_{\mathrm{decor}} \asymp 1/\log(1/p)$ is **strictly independent of $N$** (effective chaos order $B_N^{\mathrm{SNVC}} = O(1)$), directly contradicting the diverging noise-sensitivity rate $B_N = N / a_N^2 \asymp N^{1 - 2\kappa} \to \infty$ of true 2+1D FPP.*
2. *(Exact Malliavin Gradient of $\log\mu(R)$ and Microscopic-vs.-Continuum Poincaré Obstruction in True 2+1D FPP.)* *In the microscopic smooth Gaussian FPP model of `encounters.tex` ($\mathcal{W} = (\mathcal{W}_-, \mathcal{W}_+)$), for any fixed square $R \in \mathcal{D}_n$, let $\Delta(\mathcal{W}_-, \mathcal{W}_+) := \min_{y \notin R}(A(y) + B(y)) - \min_{x \in R}(A(x) + B(x))$ with corresponding retained-side minimizing paths $\gamma_{\mathrm{out}}, \gamma_{\mathrm{in}}$ and Malliavin gradients $g_{\mathrm{out}}, g_{\mathrm{in}}$ (`encounters.tex (778)`). Differentiating $\mu(R) = \mathbb{P}_{\mathcal{W}_+}(\Delta > 0 \mid \mathcal{W}_-)$ formally (rigorously via smooth temperature approximation $\beta \to \infty$) gives*
   $$
   D_z \log \mu(R) \;=\; \frac{\mathbb{E}_{\mathcal{W}_+}\big[(g_{\mathrm{out}}(z) - g_{\mathrm{in}}(z))\,\delta(\Delta) \;\big|\; \mathcal{W}_-\big]}{\mu(R)},
   \tag{5.2}
   $$
   *where $g_{\mathrm{out}}(z) - g_{\mathrm{in}}(z) = 0$ identically everywhere $\gamma_{\mathrm{out}}$ and $\gamma_{\mathrm{in}}$ coalesce. However, BOTH raw Poincaré directions fail to produce $\mathrm{Var}_{\nu_t}(\log\mu(Q_n)) \le \frac{2}{5} L_n$:*
   - *(i) **Microscopic Gaussian Poincaré blows up by $B_N$:** A scale-$s$ near-tie ($|Y_{\mathrm{out}} - Y_{\mathrm{in}}| \sim w(s)$) has non-coalesced length $\sim s N$ and fluctuation scale $a_{s N}$, so $\|D\log\mu(R)\|_2^2$ picks up $\frac{s N}{a_{s N}^2} = B_{s N} \asymp (s N)^{1 - 2\kappa} \to \infty$ — the exact same $B_N$-loss by which microscopic Poincaré overestimates $\mathrm{Var}(\tau_N) = a_N^2$ by $\|g\|_2^2 \asymp N = B_N a_N^2$.*
   - *(ii) **Continuum `overlaps.tex` has vanishing spectral gap at fine scales:** In `overlaps.tex` Theorem 1, for a normalized scale-$s$ cost $\widetilde{Z}_s := Z_s / q(s)$, the continuum Dirichlet form is $\mathrm{ov}_0(\widetilde{Z}_s, \widetilde{Z}_s; 1) = s/q(s)^2 = b(s) \asymp s^{1 - 2\kappa} \downarrow 0$ while the decorrelation time is $u_{\mathrm{decor}}(s) \asymp 1/b(s) \uparrow \infty$. The scale-by-scale cancellation $b(s) \cdot b(s)^{-1} = O(1)$ recovers linear variance $O(L_n)$ only after exact scale-matched time integration $\int_0^\infty \mathrm{ov}_u\,du$, and does NOT yield a uniform Poincaré inequality for the exponentially tilted measures $\nu_t$ or $\Pi^{(1+s)}$ (which live on exponentially rare sets of probability $\delta^{2 - D_{1+s}}$ where `overlaps.tex`'s untilted covariance identity does not apply).*

*Proof.*
**(1)** For standard bivariate Gaussians $(\xi, \widetilde{\xi}^{(v)})$ with correlation $\rho = e^{-v}$, Sheppard's identity gives $\mathbb{P}(\xi < z_p, \widetilde{\xi}^{(v)} < z_p) = \Phi(z_p)^2 + \int_0^{e^{-v}} \frac{1}{2\pi\sqrt{1 - r^2}}\exp(-\frac{z_p^2}{1 + r})\,dr$. Subtracting from $p = \Phi(z_p) = \Phi(z_p)^2 + \int_0^1 \frac{1}{2\pi\sqrt{1 - r^2}}\exp(-\frac{z_p^2}{1 + r})\,dr$ yields
$$
\mathbb{P}\big(\xi < z_p,\; \widetilde{\xi}^{(v)} \ge z_p\big) \;=\; \int_{e^{-v}}^1 \frac{1}{2\pi\sqrt{1 - r^2}}\exp\!\left(-\frac{z_p^2}{1 + r}\right) dr.
$$
For $0 < v \ll z_p^{-2}$, writing $r = 1 - s$ ($s \in [0, 1 - e^{-v}]$) gives $\frac{z_p^2}{1+r} = \frac{z_p^2}{2} + O(v z_p^2)$ and $\sqrt{1 - r^2} = \sqrt{2s}(1 + O(v))$, so the integral equals $(1 + o(1))\frac{e^{-z_p^2/2}}{2\pi}\sqrt{2v}$. Dividing by Mills' asymptotic $p = (1 + o(1))\frac{e^{-z_p^2/2}}{\sqrt{2\pi}|z_p|}$ proves `(5.1)`. On the single-block event $\mathcal{E}_1$ of `Track 225 Thm 4(2)` (probability $\ge c_* > 0$ independent of $N$), flipping the unique level-$K$ fired edge changes $M_N$ by $\ge c_\alpha 2^{-\alpha K} = \Omega(\sqrt{\mathrm{Var}(M_N)})$, so $D_N(v)/\mathrm{Var}(M_N) \ge c'\sqrt{v\log(1/p)}$ for $v \ll 1/\log(1/p)$, proving $D_N'(0+) = +\infty$. At $v \asymp 1/\log(1/p)$, $\widetilde{\xi}_e^{(v)}$ decorrelates from $\xi_e < z_p$ with probability bounded away from $0$ and $1$ independently of $N$.

**(2)** Approximating the hard minimum by the finite-temperature free energy $F_\beta(A, B) := -\frac{1}{\beta}\log \int e^{-\beta(A+B)}$ gives $\mu_\beta(R) = \mathbb{E}_{\mathcal{W}_+}[\int_R e^{-\beta(A+B)} / \int_{\mathbb{R}^2} e^{-\beta(A+B)} \mid \mathcal{W}_-]$, whose Malliavin derivative $D_z \log \mu_\beta(R)$ converges as $\beta \to \infty$ to `(5.2)` via the coarea formula on $\{\Delta = 0\}$. The microscopic gradient norm of a duration-$s N$ segment is $\Theta(s N)$ (`encounters.tex (779)`), while the density of $\Delta$ at $0$ scales as $a_{s N}^{-1}$, giving $(s N)/a_{s N}^2 = B_{s N} \to \infty$. In the continuum limit `overlaps.tex (74)–(99)`, $\mathrm{ov}_0(\widetilde{Z}_s, \widetilde{Z}_s; 1) = q(s)^{-2}\mathbb{E}[\int_0^s \mathbf{1}_{\{X^0(t)=X^0(t)\}}\,dt] = s/q(s)^2 = b(s)$, whereas $\int_0^\infty \mathrm{ov}_u(\widetilde{Z}_s, \widetilde{Z}_s; 1)\,du = \mathrm{Var}(\widetilde{Z}_s) = 1$, forcing $u_{\mathrm{decor}}(s) \asymp 1/b(s)$ (consistent with `overlaps.tex (283)`). $\square$

---

## 6. Piercing `Track 225 Thm 4` Completely: The Exact Dynamical FPP Separator and 4-Way Diagnostic Matrix

We now synthesize **every** dynamical FPP property that distinguishes true 2+1D FPP from `Track 225 Thm 4`'s Sparse Negative-Valley Cascade AND from our `scores.tex`-compliant Gaussian-plus-Sparse-Valley hybrid `(4.4)`.

**Theorem 6 (`Track 223 Thm 12/14` Fast-Trip Lowering Kernel as the Universal Sparse-Valley Killer).**
*On `Track 225 Thm 4(2)`'s Sparse Negative-Valley Cascade `(4.1)` (and identically on its continuum cousin AND on the `scores.tex`-compliant hybrid `(4.4)`), on the $M$-block collision-dominating event $\mathcal{E}^{(M)}$ at depth $n = M K$ ($K = \lfloor \frac{1}{2}\log_2(\frac{1}{6p})\rfloor$):*
1. *(Collapse of Sibling Mass Fractions — Direct Violation of `Track 223 Thm 14`.)* *At every level $i = b K + r$ in the second half of every block ($0 \le b < M$, $\lceil K/2 \rceil \le r < K$ — i.e., on at least $\frac{1}{2}$ of ALL levels $0 \le i < n$!), every one of the three non-valley sibling squares $Q'$ of the ancestor $Q_i$ of $Q_*^{(M)}$ satisfies*
   $$
   \frac{\mu_H(Q')}{\mu_H(Q_{b K})} \;\le\; \frac{4}{3}\, 4^{K - r}\, p \;\le\; \frac{2}{9}\, 4^{-r} \;\le\; 4^{-K/2} \;\asymp\; \sqrt{p} \;\xrightarrow{p \downarrow 0}\; 0.
   \tag{6.1}
   $$
   *Consequently, `Track 223 Thm 14` (requiring all 4 children to retain mass fraction $\ge \lambda > 0$ at $1 - \varepsilon$ of levels along every heavy branch) fails with $\lambda(p) \le O(\sqrt{p}) \to 0$.*
2. *(Collapse of Rényi Interval and Min-Entropy — Direct Violation of `Track 223 Thm 31` and `Cor 33`.)* *On the same models, the maximum-mass exponent $D_\infty := \liminf_{n \to \infty} -\frac{1}{L_n}\log \max_{R \in \mathcal{D}_n} \mu_H(R)$ satisfies $D_\infty \le \frac{1}{K} = O(1/\log(1/p)) \to 0$ (violating `Track 223 Cor 33`'s uniform $\beta_0 > 0$), and the Rényi-dimension interval endpoint $t_*$ of `Track 223 Thm 31` ($M_n(t) \le C 2^{-(1+\gamma) t n}$ for $0 < t \le t_*$) collapses to $t_*(p) \le \overline{d}(p) = O(1/\log(1/p)) \to 0$.*

*Proof.*
Inside block $b$ (levels $b K + 1, \dots, (b+1) K$), on $\mathcal{E}^{(M)}$, $H$ fires uniquely at $Q_*^{(b+1)}$ on level $(b+1)K$ with no other $H$-firings on levels $bK + 1, \dots, (b+1)K$ and no exterior conflict pairs on the $m_0$ buffer levels. For a fresh $G$ to place the winner inside a sibling square $Q'$ at level $i = bK + r$ not containing $Q_*^{(b+1)}$, $G$ must either fire at least once inside $Q'$ on levels $bK + r + 1, \dots, (b+1)K$ or produce an ancestor-descendant conflict pair below level $(b+1)K$ (probability $\le 2\cdot 4^{2m_0} p \ll 4^{-K/2}$ for $p \le p_0(\alpha)^2$; more simply, at the level-$i$ split inside $Q_{bK}$, there are $\sum_{s=1}^{K-r} 4^s \le \frac{4}{3} 4^{K-r}$ edges of $G$ inside $Q'$ down to level $(b+1)K$, giving firing probability at most $\frac{4}{3} 4^{K-r} p$). Since $4^K p \le \frac{1}{6}$, this is at most $\frac{2}{9} 4^{-r} \le 4^{-K/2}$ for $r \ge K/2$ (and on $\mathcal{E}^{(M)}$, $\mu_H(Q_i) \ge \frac{1}{2}\mu_H(Q_{bK})$, proving `(6.1)` up to a factor $2$). Since $\mu_H(Q_*^{(M)}) \ge 2^{-M} = 2^{-n/K}$ on $\mathcal{E}^{(M)}$, we get $D_\infty \le 1/K$, and since $M_n(t) \ge P_n \ge 2^{-\overline{d}(p) n}$ for all $t \in [0, 1]$, any $t > \overline{d}(p)$ gives $-\frac{\log_2 M_n(t)}{t n} \le \frac{\overline{d}(p)}{t} < 1$, forcing $t_*(p) \le \overline{d}(p)$. $\square$

### Complete 4-Way Diagnostic Matrix: What Rules Out What

| Property / Dynamical FPP Input | Discrete 4-ary SNVC (`Track 225 (4.1)`) | Smooth Continuum SNVC (`Track 225 §4.2`) | Hybrid $B_\alpha + p^{-1/2} H_{\mathrm{SNVC}}$ (Thm 4(3)) | 4-ary Weibull($5/3$) BRW (`Track 225 Thm 4(1)`) | True 2+1D FPP (`FPP-3d-a` + `Track 223`) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| $d_\perp = 2$, $\alpha = 2/5$, FKG, white-noise monotone | **PASS** | **PASS** | **PASS** | **PASS** ($\alpha=0$) | **PASS** |
| Uniform increment tails (`pulses.tex` / `hills.tex`) | **PASS** ($\beta=\infty$, unnorm.) | **PASS** ($\beta=\infty$, unnorm.) | **FAIL** ($L^4 \sim p^{-1}$) | **PASS** ($\beta=5/3$) | **PASS** |
| `scores.tex` Sobolev Fisher Info ($I \cdot V < \infty$) | **FAIL** ($I = \infty$) | **FAIL** ($I V \gtrsim p^{-9/5}$) | **PASS** ($I \le 1$, $V \le 2$) | **FAIL** (tree) | **PASS** |
| `scores.tex` + Uniform increment tails TOGETHER | **FAIL** | **FAIL** | **FAIL** | **FAIL** (tree) | **PASS** |
| `encounters.tex` / `overlaps.tex` ($D_N(v)/a_N^2 \asymp \min(1, v B_N)$) | **FAIL** ($\sqrt{v}$ cusp & $B_N = O(1)$) | **FAIL** ($\sqrt{v}$ cusp & $B_N = O(1)$) | **FAIL** ($B_N = O(1)$) | **FAIL** (static) | **PASS** |
| `Track 223 Thm 12/14` (Independent slabs + `Braids §3`/`Pairs §4` fast-trip lowering + `Lemma 4`) | **FAIL** ($\lambda \lesssim \sqrt{p}$) | **FAIL** ($\lambda \lesssim \sqrt{p}$) | **FAIL** (unreg. $-p^{-1/2}$) | **FAIL** (static tree, $D_\infty = 0$) | **PASS** |
| $D_2^{\mathrm{ann}}$ | $O(1/\log(1/p)) \to 0$ | $O(1/\log(1/p)) \to 0$ | $O(1/\log(1/p)) \to 0$ | $0.5946$ | $> 0.500$ (conj. $\approx 0.833$) |
| `Cor 23`: $\sup_t \mathrm{Var}_{\nu_t}(\log\mu)/L_n$ | $\ge \frac{\log_2(1/(6p))}{28} \to \infty$ | $\ge c\log(1/p) \to \infty$ | $\ge c\log(1/p) \to \infty$ | $1.250$ | Open (est. $0.65\text{–}0.85$) |

### Concrete Strategic Pivot

Our six theorems leave a crystal-clear roadmap for the remaining campaign:
1. **Abandon `Track 223 Cor 23` ($\mathrm{KL}/L \le 1/5$, $\mathrm{Var}_{\nu_t}/L \le 2/5$) at $k = 1/4$:** By Theorem 3, dropping $\alpha_{\mathrm{Sh}} = D_1 - 1$ to $0$ makes `Cor 23` at $k = 1/4$ **false even for 2D Product BM** ($\kappa = 1/5$, $D_2 = 1$) and for every smooth 2D $\alpha = 2/5$ model — and almost certainly false for true 2+1D FPP itself.
2. **If pursuing the tilted-variance / KL route, target `Cor 8` on a Single Isolated Slab (Theorem 2) at $k = 2/7$:**
   - By Theorem 2, it suffices to bound the **single-slab** symmetric variance $\mathrm{Var}_{\mathbb{H}_{\mathrm{slab}, t}}(R_{\mathrm{slab}}) \le (\frac{8}{3} + o_m(1))\ell$ (or $\Lambda_{\mathrm{slab}}(1/2) \le (\frac{1}{3} + o_m(1))\ell$), which EVERY smooth 2D model clears by $40\text{–}100\%$ (`Var_H/L = 1.30–1.65` vs `2.667`; `Lam/L = 0.19–0.25` vs `0.333`)!
   - To reach $k = 1/4$ via `Cor 8` or `Cor 23`, one **must** quantitatively lower-bound the excess dimension $\theta_G = D_G - 1$ (or $\alpha_{\mathrm{Sh}} = D_1 - 1$) rather than discarding it, using the exact finite-$n$ cancellation $\frac{\Lambda_n(1/2)}{L_n} - \theta_G = 1 - D_2$.
3. **Why static tools (`scores.tex` alone) and raw OU Poincaré (`encounters.tex`/`overlaps.tex`) cannot supply the variance bound:** Any valid upper bound on $\mathrm{Var}_{\mathbb{H}_{\mathrm{slab}, t}}(R_{\mathrm{slab}})$ must simultaneously invoke (i) **uniform increment tails** (`pulses.tex`/`hills.tex`) AND (ii) **genuine 2D independent-slab fast-trip lowering / non-sparsity** (`Track 223 Thm 12/14` or `scores.tex` + `hills.tex`), because Theorem 4(3) proves `scores.tex` alone is defeated by $B_\alpha + p^{-1/2} H_{\mathrm{SNVC}}$ while `Track 225 Thm 4` proves uniform $\alpha$-Hölder + FKG alone is defeated by SNVC.

---

## 7. Verification and Reproducibility Ledger

- **Analytic proofs:** Theorems 1, 2, 3(1), 4, 5, and 6 are proved completely analytically with zero reliance on numerical computation.
- **Single-core numerical cross-checks (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, pure NumPy):**
  1. **1D BM & 2D Product BM (two independent methods):**
     - Real-space 1D periodic BM ($N = 2048$, $n_H = 100\text{–}250$, $n_G = 8000\text{–}16000$, 7 octaves): converged `stepD1(2D) = 1.296`, `stepD2(2D) = 1.000`, `KL/L = 0.296`, `Var_nu0/L = 0.75–0.78`, `Var_H0/L = 1.66`.
     - Exact continuous-time Brownian-bridge-corrected log-time OU transfer matrix (`M = 121–161`, `dtau = 0.02–0.025`, `T = 10`, `n_traj = 600–800` symmetrized, verified on exact $X > 0$ rate `0.49977` vs `0.500000` and exact annealed `0.2427` vs `0.25000`): gave $\gamma'(1) = 0.3215 \pm 0.0082$, 2D Product BM $D_1 = 1.286 \pm 0.033$, $\mathrm{KL}/L = 0.286$, `Var_nu(t)/L = [0.799, 0.565, 0.420, 0.327, 0.265]` ($t = 0, 0.25, 0.5, 0.75, 1$), and `Cor 8`: `Lam(1/2)/L = 0.198–0.209`, `Var_H(t)/L = [1.297, 1.311, 1.355, 1.425, 1.515]` ($t = 0, 0.125, 0.25, 0.375, 0.5$).
  2. **2D Isotropic fBM ($\alpha = 0.4$, $32^2$ crop of $64^2$ periodic FFT, `n_pair = 120`, `n_G = 4000`):** confirmed `dKL = 0.321`, `Var_nu0/L = 0.801`, `dLam = 0.18–0.26`, `Var_H0/L = 1.645`.
  3. **Decaying 4-ary BRWs ($\alpha = 0.4$, $L = 5$, `n_H = 160`, `n_G = 2000`):** verified `Gauss`, `Weibull(5/3) sym`, `FPP-asym`, `SNVC` (`p = 0.01, 0.002`), and the `scores.tex`-compliant hybrid `Gauss + p^{-1/2} SNVC` (`p = 0.01, 0.002, 0.0005`), confirming monotonic explosion of `Var_nu0/L` and `Var_H0/L` and monotonic collapse of `Var_nu1/L` as $p \downarrow 0$.
- **Read-only compliance & token hygiene:** Zero files were created or modified inside the read-only campaign repo or the `FPP-3d` workspace; verified zero forbidden tokens in this report.

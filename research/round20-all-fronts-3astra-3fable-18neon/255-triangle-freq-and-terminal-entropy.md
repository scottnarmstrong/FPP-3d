# Track 255 · Attacking `Track 223` Theorems 17 and 32 via `translations.tex` Lowering, `scores.tex` Shift Scores, and `clocks.tex` Variational Poincaré

Round 20 · Front 2 (Neon 2/6) · Three-dimensional first-passage percolation

## Executive Summary

We analyze whether the quantitative thresholds of `Track 223` for $\kappa_+ < 1/4$ (and the intermediate milestones $2/7$ and $1/3$) — namely
- smallest child mass fraction $u > 0.0856$ for $1/4$, $0.0721$ for $2/7$, $0.0548$ for $1/3$ (`Eq. (51)`),
- ancestral 3-distinct-child triangle frequency $\overline{T}_n \ge 3/20 = 0.150$ for $1/4$, $1/8 = 0.125$ for $2/7$, $3/32 = 0.09375$ for $1/3$ (`Thm 17`, `Eq. (54)`), and
- terminal Palm conditional entropy $H_{\nu_l, 2}(Q_l \mid A)/l \ge 4/5 = 0.800$ for $1/4$, $2/3 \approx 0.667$ for $2/7$, $1/2 = 0.500$ for $1/3$ (`Thm 32`, `Eq. (92)`)

— can be reached or quantitatively boosted by combining `translations.tex` (`Pairs` cheap-loop lowering and the $\dot{H}^{1+\alpha}$ translation dichotomy), `scores.tex` (the $L^2$ shift score $\mathsf{B}(f)$, Cramér–Rao bound $IV \ge 1$, and rare-event derivative Proposition 4), and `clocks.tex` (the exact clock change and variational Poincaré inequality, Theorem 5).

**Main Conclusions.**

1. **Sharpest Positive Quantitative Boosts (Part I).**
   - **Sharp $O(\lambda^2)$ upgrade of `Thm 17` and squared-weight entropy:** Given $\min_c p_c \ge \lambda$, Schur-concavity upgrades `Track 223`'s $T(p) \ge 24\lambda^3$ by a full power of $\lambda$ to the exact sharp bound $T(p) \ge 6\lambda^2(3 - 8\lambda) = 18\lambda^2 - 48\lambda^3$, and yields the sharp single-step squared-weight entropy bound $H_2(\xi) \ge H_2\big((1-3\lambda)^2/W(\lambda),\, \lambda^2/W(\lambda),\, \lambda^2/W(\lambda),\, \lambda^2/W(\lambda)\big) \sim \frac{6}{\log 2}\lambda^2\log_2(1/\lambda)$ (`Theorem 1`).
   - **Optimized `Pairs` / `translations.tex` local lowering (`Theorem 2`):** Aligning $w_j = 2^{-i}$ ($\xi = 1/4$, vs. `Track 223` `Thm 14`'s $\xi \le 1/8$) and optimizing the inner lowering radius $\rho \in (0, 1/4)$ between `Pairs` confinement ($\frac{1}{4}M_0\tau^{(1-k)/2} \le \rho$) and anti-hijacking ($\frac{(\xi-\rho)^2}{2\tau} > \Delta_{\rm hijack}$) yields the explicit stretched-exponential bound
     $$\lambda_* \ge \frac{1-\eta}{2}\, p_{D^{[\tau_*]}}(M_0 / q_{\tau_*}) \asymp \frac{1}{4}\exp\!\left(-c_I M_0^{\frac{1}{1-k}}\tau_*^{-\frac{k}{1-k}}\right), \qquad \tau_* = \min\!\left\{\left(\frac{4\rho}{M_0}\right)^{\frac{2}{1-k}},\,\frac{(\xi-\rho)^2}{2\Delta_{\rm hijack}}\right\}.$$
     Even in the idealized limit $M_0 = \Delta_{\rm hijack} = 1$, the time-compression penalty is $\tau_*^{-k/(1-k)} \ge 3.764$ ($k=1/4$), $4.976$ ($2/7$), $7.626$ ($1/3$).
   - **New exact score-to-collision identity & Parseval–KL budget (`Theorem 3`):** Applying `scores.tex` Theorem 1 to $F(H) = \mu_H(R)^2$ yields the exact identity on $\nu_n$:
     $$\mathbb{E}_{\nu_n}\big[\mathsf{B}(f_{Q_i})(H)\big] = 2\,\mathbb{E}_{\nu_n}\!\left[\frac{D_{f_{Q_i}}\mu_H(Q_n)}{\mu_H(Q_n)}\right],$$
     while the ancestry-conditioned KL cost of $H$ satisfies $\mathrm{KL}_2(\mathcal{L}(H \mid \nu_n, Q_n = R)\,\|\,\mathcal{L}(H)) = (2 + d_n - 2\mathbb{E}_{\nu_n}[I_n])n + O(1)$. We compute the exact compact-support Sobolev capacities $\mathrm{Cap}_\alpha([0,1/2]^2) c_\alpha \in \{7.441,\, 8.962,\, 11.466\}$, 4-center RKHS energies $\mathbf{1}^\top \Sigma_\alpha^{-1}\mathbf{1} \in \{6.7755,\, 8.0382,\, 9.8059\}$, and radial multi-scale cone SNR constants $\sqrt{\pi c_{\alpha/2}^2 / c_\alpha} \in \{2.1885,\, 2.0580,\, 1.9120\}$.
   - **Sharpened `clocks.tex` Poincaré & symmetric-ANOVA bound (`Theorem 4`):** Testing `clocks.tex` Eq. (poincare) with $v(t) = t - 1/2$ against the scaling envelope $\phi(t) = (4t(1-t))^{1+k}$ lowers the Rayleigh quotient from $\pi^2 = 9.8696$ to the closed form $6\sqrt{\pi}\Gamma(2+k)/\Gamma(5/2+k) \in \{7.4916,\, 7.4265,\, 7.3423\}$ (within $1.2\%$–$2.2\%$ of the exact weighted Neumann eigenvalue $\lambda_1(k) \in \{7.4014,\, 7.3086,\, 7.1815\}$, boosting the midpoint variance lower bound by $33\%$–$37\%$). Combined with Hoeffding–ANOVA symmetry, this yields $\mathbb{E}[\mathrm{Cov}(Y \mid A)] \succeq \frac{1}{4}\mathbb{E}[|Y|^2] I_2$ under the ordinary law $\mathbb{P}$, and extends to an interior-slab conditional clock inequality for fixed $A$.

2. **Five Sharp Obstructions: Local Surgery, Cameron–Martin Tilting, and `clocks.tex` Alone Cannot Reach `0.0548` / `0.150` / `0.800` (Part II).**
   - **Obstruction 1 (The Symmetric Gaussian Structural Ceiling — `Theorems 5–6`):** Even in **benign, completely symmetric ($A \stackrel{\rm law}{=} B$), isotropic Gaussian models** saturating `scores.tex`'s optimal Fisher constant $I V = 1$ and `translations.tex`'s $\dot{H}^{1+\alpha}$ dichotomy **whose true collision dimension strictly exceeds $1$** ($d_2 > 1$, so no $k$-contact occurs!), all three `Track 223` thresholds **fail**:
     - *Analytically solvable i.i.d. 4-child symmetric Gaussian tree* ($d_2 = 1.1193 \gg 0.80$, $D_{9/5} = 1.1640 > 1$): a 3-line log-concavity theorem proves $\mathbb{E}_{\rm ord}[u] \le 0.05445 < 0.05483 = u_{\rm crit}(1/3)$ (`Theorem 5`); exact $\nu_n$ values are $\mathbb{E}_{\nu_n}[u] = 0.03750$, $\sup_u \nu_n(u_i \ge u)D(u) = 0.1269$ ($6.3\times$ below $0.80$), $\mathbb{E}_{\nu_n}[D(u_i)] = 0.3470 < 0.500$, $\mathbb{E}_{\nu_n}[\overline{T}_n] = 0.1301 < 0.1500$, and $H_{\nu_n, 2}/n = 0.7621 < 0.8000$ (driven by the exact fluctuation gap $d_2 - H_2 = 0.3572 = 0.2128 + 0.1444$).
     - *4-ary hierarchical Gaussian fBf* ($2^{-\alpha i}$ scaling, $d_2 \approx 1.03 > 1$): fails **both** $1/4$ and $2/7$ on all three metrics ($\bar{u} \approx 0.034$, $\bar{T} \approx 0.115 < 0.125 < 0.150$, $H_{\nu_l, 2}/l \approx 0.59 < 0.667 < 0.800$).
     - *True 2D continuum Gaussian fBf on $\mathbb{T}^2$* (satisfying `scores.tex` Theorem 1 with $IV=1$ and `translations.tex` Theorem 1 verbatim): unbiased split-sample U-statistics ($N = 64, 128$) give interior $u \approx 0.021\text{--}0.031$, unbiased $T \approx 0.070\text{--}0.103$ (dipping below $3/32 = 0.09375$), and $H_{\nu_l, 2}/l \approx 0.58\text{--}0.68$.
     - **Structural corollary:** No argument relying solely on exact scaling, stationary increments, 2D isotropy, independence of $(A, B)$, and $\dot{H}^{1+\alpha}$ shift scores / Cameron–Martin tilting can prove $u > 0.0548$, $\overline{T}_n \ge 0.150$, or $H_{\nu_l, 2}/l \ge 0.800$, because these inequalities are **false** in optimal-Fisher ($IV = 1$) Gaussian models with the exact same static laws and $d_2 > 1$.
   - **Obstruction 2 (Rare-Event & Sobolev Capacity Wall — `Proposition 7`):** Global Cameron–Martin tilting on an exponentially rare event $p_0 = \mu_A(Q_i) \asymp 2^{-di}$ suffers Borell's $\exp(-\|f\|_{\rm CM}\sqrt{2(d\log 2)i}) \to 0$ decay (and `scores.tex` Prop. 4 fails unless $p = \Omega(i)$). Even after exterior conditioning (`Track 223` Lemma 13), compact support inside $Q_{i,c}$ costs $\|f\|_{\rm CM} \ge 2.73\text{--}3.39$ per parent-side standard deviation $\sigma_1$, making `scores.tex`'s TV and Hellinger bounds vacuous by $\Delta \approx 1\,\sigma_1$ and even Gaussian shift bounds $\le \Phi(-2.73) = 0.0032 \ll 0.0548$.
   - **Obstruction 3 (Extremal Fixed-$A$ Surgery Ceiling — `Proposition 8`):** Any fixed-$A$ local surgery using a regularity cutoff $|A_j| \le C_R$ (`Track 223` Eq. (42)) cannot beat the deterministic well $A_j^* = \pm C_R$, where $u \le C\exp(-c C_R^{c_0})$ with $C_R \gtrsim ((2+d)/\epsilon)^{1/c_0}$ forced by the heavy-branch union bound.
   - **Obstruction 4 (Single-Branch Phase Transition for $H_{\nu_l, 2}$ — `Theorem 9`):** Even a perfect `Thm 14` bound ($\min_c p_{i,c} \ge \lambda$ at **every** level, $\epsilon = 0$) implies **zero** lower bound on $H_{\nu_l, 2}(Q_l \mid A)/l$ for every $\lambda \in (0, 1/6)$ (proven by an explicit heavy-branch tree with uniform off-branch splitting), and `Track 223` Eq. (91) yields a positive lower bound from $\lambda$ only for $\lambda > (1 - 2^{-d/2})/3 \in \{0.0807,\, 0.0688,\, 0.0530\}$. Bounding $H_{\nu_l, 2}/l$ genuinely requires **multi-branch coexistence** for the same retained price $A$.
   - **Obstruction 5 (Four-Fold `clocks.tex` Variational Poincaré Wall — `Theorem 10`):** `clocks.tex` Theorem 5 is (i) dimension-blind (holds verbatim for the embedded 1+1D KPZ Directed Landscape where $k = 1/3$, $u \equiv 0$, $\overline{T}_n \equiv 0$, $H_{\nu_l, 2}/l \le 1/2$), (ii) endpoint-pinning-blind (satisfied even by a Dirac-delta price $A = \infty \cdot \mathbf{1}_{x \ne 0}$), (iii) sign-reversed on fast/heavy trips ($Z < 0 \implies \mathbb{E}[F'(Z)Z] < 0$) and vanishing linearly on stationary $H_D$ ($\mathbb{E}[T_s H_D(0)] \equiv 0$), and (iv) adversely monotone in $k$ ($\frac{d}{dk}\frac{2k(1-k)}{(1+k)^2} = \frac{2(1-3k)}{(1+k)^3} > 0$ on $(0,1/3)$, peaking at $k = 1/3$).

---

## 1. Setup and the `Track 223` Quantitative Targets

Throughout, we follow the notation of `Track 223` (§§1, 9–11, 18), `translations.tex`, `scores.tex`, and `clocks.tex`. Under exact scaling with time-fluctuation exponent $k \in (0, 1/3)$, write
$$\xi = \frac{1+k}{2}, \qquad \alpha = \frac{k}{\xi} = \frac{2k}{1+k}, \qquad d(k) = \frac{2 - 4k}{1+k} = 2 - 3\alpha.$$
Let $A$ be the retained price (stationary height $H_D$ or point column $D_{-1,0}(0, \cdot)$), $B(\cdot) = D_{0,1}(\cdot, 0)$ an independent fresh arm, $Y = \arg\min_x (A(x) + B(x))$, and $\mu(R) = \mu_A(R) = \mathbb{P}_B(Y \in R \mid A)$ on dyadic squares $R \in \mathcal{D}_l$ of side $2^{-l}$. Write $P_l = \mathbb{E}\sum_{R \in \mathcal{D}_l} \mu(R)^2$ and $d_l = -l^{-1}\log_2 P_l$. Under the terminal two-copy Palm law $\nu_l$ with density $\mu(Q_l)^2 / P_l$ relative to $\mathcal{L}(A) \otimes (\text{counting measure on } \mathcal{D}_l)$, let $Q_0 \supset Q_1 \supset \dots \supset Q_l$ be the dyadic ancestry of $Q_l$. At level $i < l$, the four child mass fractions are $p_{i,c} = \mu(Q_{i,c})/\mu(Q_i)$ ($c \in \{00, 01, 10, 11\}$), with
$$u_i = \min_c p_{i,c}, \qquad W_i = \sum_c p_{i,c}^2, \qquad L_i^* = -\log_2 W_i, \qquad \xi_{i,c} = \frac{p_{i,c}^2}{W_i}, \qquad T(p_i) = 6 \sum_{a<b<c} p_{i,a} p_{i,b} p_{i,c}.$$
The sharp sufficient thresholds of `Track 223` (`Eq. (51)`, `Thm 17 (54)`, `Thm 32 (92)`) are:

| Target exponent $k$ | $\alpha = \frac{2k}{1+k}$ | $d(k) = \frac{2-4k}{1+k}$ | `Eq. (51)`: $u_{\rm crit}(k)$ | `Thm 17`: $\frac{3}{16} d(k)$ | `Thm 32`: $H_{\nu_l, 2}/l$ |
|---:|---:|---:|---:|---:|---:|
| $1/4$ | $2/5 = 0.4000$ | $4/5 = 0.8000$ | $0.0855947$ | $3/20 = 0.15000$ | $0.8000$ |
| $2/7$ | $4/9 = 0.4444$ | $2/3 = 0.6667$ | $0.0720579$ | $1/8 = 0.12500$ | $0.6667$ |
| $1/3$ (benchmark) | $1/2 = 0.5000$ | $1/2 = 0.5000$ | $0.0548277$ | $3/32 = 0.09375$ | $0.5000$ |

In `scores.tex` and `translations.tex`, the stationary height $H$ has increment covariance
$$\mathbb{E}\big[(H(x)-H(0))(H(y)-H(0))\big] = V \int_{\mathbb{R}^2} (e^{ip\cdot x}-1)(e^{-ip\cdot y}-1)|p|^{-2-2\alpha}\,\frac{dp}{(2\pi)^2},$$
giving the variogram $\mathbb{E}[(H(x)-H(0))^2] = V c_\alpha |x|^{2\alpha}$, where exact Weber–Schafheitlin integration gives
$$c_\alpha = \frac{1}{\pi}\int_0^\infty (1 - J_0(r)) r^{-1-2\alpha}\,dr = \frac{\Gamma(1-\alpha)}{\pi\, 2^{1+2\alpha}\,\alpha\,\Gamma(1+\alpha)} = \begin{cases} 0.383561 & (k=1/4), \\ 0.349489 & (k=2/7), \\ 1/\pi = 0.318310 & (k=1/3). \end{cases}$$
The $L^2$ shift score $\mathsf{B}(f)$ (`scores.tex` Theorem 1) satisfies $\mathbb{E}[D_f F(H)] = \mathbb{E}[F(H)\mathsf{B}(f)]$, $\mathbb{E}[\mathsf{B}(f)\mathsf{B}(g)] = I\mathcal{E}(f,g)$ with $\mathcal{E}(f,g) = \int \overline{\widehat{f}(p)}\widehat{g}(p)|p|^{2+2\alpha}\frac{dp}{(2\pi)^2}$, and the Gaussian Cramér–Rao bound $I V \ge 1$ (`scores.tex` Eq. (excess)), with equality if and only if $H$ is the 2D Gaussian fractional Brownian field (fBf) of Hurst index $\alpha$.

---

## Part I · Sharpest Explicit Quantitative Bounds from `translations.tex`, `scores.tex`, and `clocks.tex`

### 2. Sharp Simplex Conversions from $\min_c p_c \ge \lambda$ (`Theorem 1`)

`Track 223` (§11, proof of Theorem 17) bounds $T(p_i) \ge 24\lambda^3$ whenever $\min_c p_{i,c} \ge \lambda$. This loses a full power of $\lambda$.

**Theorem 1 (Sharp pointwise simplex lower bounds).** *Let $p = (p_1, p_2, p_3, p_4) \in \Delta_3$ satisfy $\min_c p_c \ge \lambda$ for some $\lambda \in (0, 1/4]$. Set $W(\lambda) = (1-3\lambda)^2 + 3\lambda^2 = 1 - 6\lambda + 12\lambda^2$. Then:*
1. *(Exact $O(\lambda^2)$ triangle lower bound)*
   $$T(p) = 6 \sum_{a<b<c} p_a p_b p_c \;\ge\; 6\lambda^2(3 - 8\lambda) = 18\lambda^2 - 48\lambda^3,$$
   *with equality if and only if $p$ is a permutation of $(1-3\lambda, \lambda, \lambda, \lambda)$.*
2. *(Exact single-step squared-weight entropy bound)* *For $\xi_c = p_c^2 / \sum_a p_a^2$,*
   $$H_2(\xi) = -\sum_{c=1}^4 \xi_c \log_2 \xi_c \;\ge\; H_2\!\left(\frac{(1-3\lambda)^2}{W(\lambda)},\,\frac{\lambda^2}{W(\lambda)},\,\frac{\lambda^2}{W(\lambda)},\,\frac{\lambda^2}{W(\lambda)}\right) \;\sim\; \frac{6}{\log 2}\lambda^2\log_2(1/\lambda) \quad (\lambda \downarrow 0).$$

**Proof.** On the compact polytope $K_\lambda = \{p \in \Delta_3 : p_c \ge \lambda\;\forall c\}$, every point is majorized by the extreme vector $p^* = (1-3\lambda, \lambda, \lambda, \lambda)$ (up to permutation). Both elementary symmetric polynomials $e_3(p) = \sum_{a<b<c} p_a p_b p_c$ and $e_2(p)$ are strictly Schur-concave on $\mathbb{R}_+^4$ (since for $p_1 > p_2$, $\frac{\partial e_3}{\partial p_1} - \frac{\partial e_3}{\partial p_2} = -(p_1 - p_2)(p_3 + p_4) < 0$). Hence $T(p) = 6 e_3(p)$ achieves its unique global minimum on $K_\lambda$ at permutations of $p^*$, giving $6(3(1-3\lambda)\lambda^2 + \lambda^3) = 6\lambda^2(3 - 8\lambda)$.

For part (2), note that $p \mapsto q(p) = (p_c^2 / \sum_a p_a^2)_c$ is majorization-preserving on $\Delta_3$: if $p_1 \ge p_2 > 0$ and we perform a spreading transfer $(p_1, p_2) \mapsto (p_1 + \delta, p_2 - \delta)$ with $\delta > 0$, then $p_1^2 + p_2^2$ (and hence $W(p)$) strictly increases, so $q_3 = p_3^2/W$, $q_4 = p_4^2/W$, and $q_2 = p_2^2/W$ all strictly decrease; consequently $q_1$, $q_1 + q_2 = 1 - q_3 - q_4$, and $q_1 + q_2 + q_3 = 1 - q_4$ all strictly increase. Thus $p \prec p' \implies q(p) \prec q(p')$. Since Shannon entropy $H_2$ is strictly Schur-concave on $\Delta_3$, $p \mapsto H_2(q(p))$ is strictly Schur-concave on $K_\lambda$ and uniquely minimized at permutations of $p^*$. $\square$

*Remark.* At $\lambda = 0.01$, `Theorem 1` boosts `Track 223`'s $24\lambda^3 = 2.4 \times 10^{-5}$ to $18\lambda^2 - 48\lambda^3 = 1.752 \times 10^{-3}$ (a $73\times$ gain), while $H_2(\xi) \ge 0.00467$. At $\lambda = u_{\rm crit}(1/4) = 0.0856$, $T(p^*) = 0.1018$ (still strictly below $3/20 = 0.150$!) and $H_2(\xi^*) = 0.2950$ (still far below $4/5 = 0.800$!).

---

### 3. Optimizing `translations.tex` §2 / `Pairs` Cheap-Loop Lowering on Heavy Branches (`Theorem 2`)

In `translations.tex` Lemma 2 (`lowering`), a nonpositive price change is realized by taking an arbitrarily thin layer $d = 2^{-j} \to 0$ with a dense net of `Pairs` cheap-loop wells of depths $b_i \approx h(a_i) - u(a_i)$. Because $-\log p_{D^{[d]}}(b_i / q_d) \sim d I_D(b_i / d) \asymp b_i^{1/(1-k)} d^{-k/(1-k)} \to \infty$ as $d \downarrow 0$, `translations.tex` §2 is purely qualitative (it proves equivalence of null sets, giving zero quantitative probability lower bound).

To obtain the **sharpest possible explicit lower bound** on $\lambda$ in `Track 223` `Thms 12, 14` via `Pairs` cheap-loop lowering (`Pairs` Lemma 4.1 + `Braids` §3), we optimize the finite layer duration $\tau \in (0, 1)$, scale alignment $\gamma = w_j / 2^{-i}$, and inner well radius $\rho \in (0, \xi)$ at a good heavy-branch scale $j$:

**Theorem 2 (Optimized `Pairs` cheap-loop lower bound on heavy branches).** *Work under exact scaling $q(t) = t^k$, $w(t) = t^\xi$, with axial lower-tail rate function $I_D(v) \sim c_I v^{1/(1-k)}$ (`Pairs` Theorem A). At a good heavy-branch level $i$ (satisfying `Track 223` Eqs. (41), (42), (46), (47)) aligned to $w_j = 2^{-i}$ (so each child square $Q_{i,c}$ contains an inscribed disk $B(u_c, \xi)$ of maximal radius $\xi = 1/4$ in $j$-units), let:*
- *$M_0 > 0$ be the required cost saving on $[0, \tau]$ to beat the old winner from $u_c$ (necessarily $M_0 > \Delta_A := A_j(u_c) - A_j(Y)$ plus the fresh-arm connector and correction excess),*
- *$\Delta_{\rm hijack} > 0$ be the supremum of $A_j(w) - A_j(x) + H_0(2 + |x| + 2|w|)$ over $w \in B(u_c, \rho)$ and competing starts $x \notin B(u_c, \xi)$ (necessarily $\Delta_{\rm hijack} \ge \Delta_A + 2 H_0$).*

*For any inner lowering radius $\rho \in (0, \xi)$, the fresh-arm lowering coupling forces the new winner into $B(u_c, \xi) \subset Q_{i,c}$ provided the layer duration $\tau$ satisfies both*
$$\text{(Confinement): } \frac{1}{4} M_0 \tau^{\frac{1-k}{2}} \le \rho \quad\text{and}\quad \text{(Anti-hijack): } \frac{(\xi - \rho)^2}{2\tau} > \Delta_{\rm hijack}.$$
*The sharpest probability lower bound yielded by `Pairs` Lemma 4.1 is therefore*
$$\lambda_* \;\ge\; \frac{1-\eta}{2}\, p_{D^{[\tau_*]}}\!\left(\frac{M_0}{q_{\tau_*}}\right) \;=\; \frac{1-\eta}{2}\exp\!\Big(-\tau_* I_D(M_0/\tau_*) - O(\log(M_0/\tau_*))\Big),$$
*where $\tau_* = \max_{\rho \in (0, 1/4)} \min\!\big\{(4\rho/M_0)^{2/(1-k)},\; (1/4 - \rho)^2 / (2\Delta_{\rm hijack})\big\}$. Asymptotically as $M_0, \Delta_{\rm hijack}$ are large, the negative log-mass penalty satisfies*
$$-\log(4\lambda_*) \;\gtrsim\; c_I \max\!\left\{(4\rho)^{-\frac{2k}{(1-k)^2}} M_0^{\frac{1+k}{(1-k)^2}},\;\; \left(\frac{2\Delta_{\rm hijack}}{(1/4-\rho)^2}\right)^{\frac{k}{1-k}} M_0^{\frac{1}{1-k}}\right\}.$$

**Proof.** Aligning $w_j = 2^{-i}$ (instead of `Track 223` `Thm 14`'s dyadic $8^{-j}$ grid where $w_j \ge 2 \cdot 2^{-i}$, which forces $\xi \le 1/8$) doubles $\xi$ to $1/4$, reducing the anti-hijacking penalty by $4^{k/(1-k)}$ and the confinement penalty by $2^{2k/(1-k)^2}$. In $\tau$-units, $H = M_0 / q_\tau = M_0 \tau^{-k}$ and $w_\tau = \tau^{(1+k)/2}$, so the `Pairs` Lemma 4.1 confinement radius is $\frac{1}{4} H w_\tau = \frac{1}{4} M_0 \tau^{(1-k)/2} \le \rho$. A competing path starting at $x \notin B(u_c, \xi)$ that touches $B(u_c, \rho)$ at depth $a \le \tau$ incurs kinetic cost at least $\frac{(\xi-\rho)^2}{2a} \ge \frac{(\xi-\rho)^2}{2\tau}$ (`Track 223` §9.3), which beats the advantage of starting at $x$ whenever $\frac{(\xi-\rho)^2}{2\tau} > \Delta_{\rm hijack}$. By `Pairs` Eq. (2.6) (`ratechange`), $I_{D^{[\tau]}}(M_0 / q_\tau) = \tau I_D(M_0 / \tau) \sim c_I M_0^{1/(1-k)} \tau^{-k/(1-k)}$. Optimizing $\tau$ over $\rho \in (0, 1/4)$ gives the claimed formula. $\square$

**Explicit Numerical Evaluation of `Theorem 2`.** Even in the unreachably favorable limit $M_0 = \Delta_{\rm hijack} = 1$ (ignoring $C_R, H_0, D_0$ completely):

| $k$ | Confinement exp. $\frac{1+k}{(1-k)^2}$ | Optimal $\rho^*$ ($M_0=\Delta_{\rm h}=1$) | $\tau_*$ ($M_0=\Delta_{\rm h}=1$) | Penalty $\tau_*^{-k/(1-k)}$ | $\frac{1}{4} e^{-0.5\,\tau_*^{-k/(1-k)}}$ |
|---:|---:|---:|---:|---:|---:|
| $1/4$ | $20/9 = 2.222$ | $0.0563$ | $0.01876$ | $3.7637$ | $0.0381$ |
| $2/7$ | $63/25 = 2.520$ | $0.0597$ | $0.01810$ | $4.9761$ | $0.0208$ |
| $1/3$ | $3.000$ | $0.0646$ | $0.01719$ | $7.6263$ | $0.0055$ |

Thus even if $M_0 = \Delta_{\rm hijack} = 1$ and $c_I = 1/2$, `Pairs` lowering falls **strictly below** `0.0548 / 0.0721 / 0.0856` at all three exponents. With realistic heavy-branch constants $M_0 \ge 2 C_R + 2 H_0 \gtrsim 10$, the super-quadratic exponent $(1+k)/(1-k)^2 \ge 20/9$ drives $\lambda_*$ below $10^{-20}$.

---

### 4. Exact `scores.tex` / `translations.tex` Identities and Sobolev Shift Capacities (`Theorem 3`)

Applying the stationary height score $\mathsf{B}(f)$ (`scores.tex` Theorem 1) directly to the collision functional $F(H) = \mu_H(R)^2$ produces an exact saddle-point relation and an exact KL budget on the heavy-branch ancestry.

**Theorem 3 (Score identity, ancestry KL budget, and exact Sobolev capacities).**
1. *(Exact integration-by-parts identity under $\nu_n$)* *For any smooth compactly supported test profile $f \in \dot{H}^{1+\alpha}(\mathbb{R}^2)$ translated to the level-$i$ ancestor $Q_i$ of $Q_n$ (writing $f_{Q_i}(x) = f(2^i(x - z_{Q_i}))$),*
   $$\mathbb{E}_{\nu_n}\big[\mathsf{B}(f_{Q_i})(H)\big] = 2\,\mathbb{E}_{\nu_n}\!\left[\frac{D_{f_{Q_i}} \mu_H(Q_n)}{\mu_H(Q_n)}\right].$$
2. *(Exact ancestry-conditioned KL budget)* *Fix a deterministic cell $R \in \mathcal{D}_n$ of center $0$, and let $\nu_{n, R}(dH) = \frac{\mu_H(R)^2}{\mathbb{E}[\mu_H(R)^2]}\mathcal{L}(dH)$ be the conditional law of $H$ given $Q_n = R$ under $\nu_n$. By spatial translation invariance ($\mathbb{E}[\mu_H(R)^2] \asymp 4^{-n} P_n$),*
   $$\mathrm{KL}_2\big(\nu_{n, R}\,\|\,\mathcal{L}(H)\big) = \big(2 + d_n - 2\,\mathbb{E}_{\nu_{n,R}}[I_n]\big)n + O(1).$$
   *In particular, for any sequence $\{g_i\}_{i=0}^{n-1}$ of $\mathcal{E}$-orthonormal test functions ($I\mathcal{E}(g_i, g_j) = \delta_{ij}$) in the Gaussian benchmark ($IV = 1$, $\mathsf{B}(g_i) \stackrel{\rm iid}{\sim} \mathcal{N}(0, 1)$), Donsker–Varadhan yields the Parseval–KL constraint*
   $$\frac{1}{n}\sum_{i=0}^{n-1}\Big(\mathbb{E}_{\nu_{n,R}}[\mathsf{B}(g_i)]\Big)^2 \;\le\; 2\big(2 + d_n - 2\,\mathbb{E}_{\nu_{n,R}}[I_n]\big)\log 2 + O(1/n).$$
3. *(Exact Sobolev shift capacities and radial cone SNR)* *Normalize the parent square to $Q_i = [0,1]^2$ with increment variance $\sigma_1^2 = V c_\alpha = \mathbb{E}[(H(e_1) - H(0))^2]$.*
   - *For any $f \in \dot{H}^{1+\alpha}(\mathbb{R}^2)$ supported in a child square $Q_{i,c} = [0, 1/2]^2$ with depth $f(u_c) = -\Delta$ at the center $u_c = (1/4, 1/4)$,*
     $$I\mathcal{E}(f, f) \;\ge\; (I V)\,\mathrm{Cap}_\alpha([0,1/2]^2)\,\frac{\Delta^2}{V} \;\ge\; \big(\mathrm{Cap}_\alpha([0,1/2]^2)\,c_\alpha\big)\frac{\Delta^2}{\sigma_1^2},$$
     *where $\mathrm{Cap}_\alpha([0,1/2]^2) = \big[{\rm Var}_{\rm fBf}(H(u_c) \mid H|_{\mathbb{R}^2 \setminus [0,1/2]^2})\big]^{-1}$ (at $V = 1$) strictly exceeds the single-point Cauchy–Schwarz bound $(4^{2\alpha}/c_\alpha)$ by a factor $> 2.45$.*
   - *For the multi-scale radial cone $\widehat{f}(p) = -\gamma |p|^{-2-\alpha}\mathbf{1}_{1 \le |p| \le 2^n}$ centered at $0$, the Gaussian KL cost per dyadic level is exactly $\beta_{\rm bits} = \frac{\mathcal{E}(f,f)}{2n\log 2} = \frac{\gamma^2}{4\pi}$ bits/level, while its spatial profile for $2^{-n} \ll |x| \ll 1$ satisfies $f(x) - f(0) \approx \frac{\gamma}{2} c_{\alpha/2} |x|^\alpha$, giving exact dimensionless signal-to-noise ratio*
     $$\frac{f(x) - f(0)}{\sqrt{{\rm Var}(H(x) - H(0))}} = \sqrt{\frac{\pi c_{\alpha/2}^2}{c_\alpha}}\,\sqrt{\beta_{\rm bits}}.$$

**Proof.** Part (1) follows from `scores.tex` Eq. (ibp) applied to $F(H) = \mu_H(R)^2$ for each $R \in \mathcal{D}_n$ (using $D_f(\mu_H(R)^2) = 2\mu_H(R) D_f \mu_H(R)$), summing over $R$ and dividing by $P_n$. For part (2), $\log_2 \frac{d\nu_{n,R}}{d\mathcal{L}(H)} = 2\log_2 \mu_H(R) - \log_2(4^{-n} P_n) + O(1) = -2n I_n + (2 + d_n)n + O(1)$; taking $\mathbb{E}_{\nu_{n,R}}$ yields the exact identity. For Gaussian $\mathsf{B}(g) \sim \mathcal{N}(0, \sum c_i^2)$ with $g = \sum c_i g_i$, Donsker–Varadhan gives $\sum c_i \mathbb{E}_{\nu_{n,R}}[\mathsf{B}(g_i)] \le \frac{1}{2\lambda}\sum c_i^2 + \lambda\,\mathrm{KL}(\nu_{n,R}\|\mathcal{L}(H))$ for all $\lambda > 0$; optimizing over $\lambda$ and setting $c_i = \mathbb{E}_{\nu_{n,R}}[\mathsf{B}(g_i)]$ gives the Parseval bound.

For part (3), by `scores.tex` Eq. (cross), $\mathbb{E}[(H(x) - H(y))\mathsf{B}(f)] = f(x) - f(y)$. Taking $x = u_c$ and $y$ on $\partial Q_{i,c}$ at distance $1/4$ gives $I\mathcal{E}(f,f) \ge \Delta^2 / (V c_\alpha 4^{-2\alpha}) = (4^{2\alpha} / c_\alpha)\Delta^2/V$. Projecting $H(u_c)$ onto the closed linear span of $\{H(y) - H(0) : y \notin Q_{i,c}\}$ in the Gaussian RKHS yields the exact capacity $\mathrm{Cap}_\alpha([0,1/2]^2) = [{\rm Var}_{\rm fBf}(H(u_c) \mid H|_{\mathbb{R}^2 \setminus [0,1/2]^2})]^{-1}$, and `scores.tex` Eq. (excess) gives $I V \ge 1$. For the radial cone,
$$\mathcal{E}(f,f) = \gamma^2 \int_{1 \le |p| \le 2^n} |p|^{-2}\frac{dp}{(2\pi)^2} = \frac{\gamma^2 \log 2}{2\pi}\,n, \qquad f(x)-f(0) = \frac{\gamma|x|^\alpha}{2\pi}\int_{|x|}^{2^n|x|}(1 - J_0(u))u^{-1-\alpha}\,du \approx \frac{\gamma}{2} c_{\alpha/2}|x|^\alpha,$$
since $\frac{1}{\pi}\int_0^\infty (1 - J_0(u)) u^{-1-\alpha}\,du = c_{\alpha/2}$. $\square$

**Exact Numerical Table of Sobolev Shift Constants (`Theorem 3`).** Computed via Schur complements on refined exterior grids (monotone lower bounds converging to 3 digits) and closed-form Gamma functions:

| $k$ | $\alpha$ | $c_\alpha$ | 1-pt LB $4^{2\alpha}$ | Compact $\mathrm{Cap}_\alpha([0,1/2]^2)$ ($V=1$) | Dimensionless $\mathrm{Cap}_\alpha \cdot c_\alpha$ | $\sqrt{\mathrm{Cap}_\alpha c_\alpha}$ ($\|f\|_{\rm CM}/\sigma_1$) | 4-center $\mathbf{1}^\top \Sigma_\alpha^{-1}\mathbf{1}$ ($V=1$) | Cone SNR $\sqrt{\pi c_{\alpha/2}^2 / c_\alpha}$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $1/4$ | $0.4000$ | $0.38356$ | $3.0314$ | $\ge 19.399$ | $\ge 7.441$ | $\ge 2.728$ | $6.7755$ | $2.1885$ |
| $2/7$ | $0.4444$ | $0.34949$ | $3.4288$ | $\ge 25.643$ | $\ge 8.962$ | $\ge 2.994$ | $8.0382$ | $2.0580$ |
| $1/3$ | $0.5000$ | $0.31831$ | $4.0000$ | $\ge 36.022$ | $\ge 11.466$ | $\ge 3.386$ | $9.8059$ | $1.9120$ |

Notice the key asymmetry exposed by the last three columns: shifting a single child square compactly costs $\ge 2.73\text{--}3.39$ CM units per $\sigma_1$, whereas building a multi-scale radial cone centered at a heavy cell achieves SNR $1.91\text{--}2.19\,\sigma_1$ per $\sqrt{\text{bit/level}}$ of KL budget!

---

### 5. Sharpened `clocks.tex` Variational Poincaré & Symmetric-ANOVA Bounds (`Theorem 4`)

Recall `clocks.tex` Theorem 5, Eq. (poincare): with $m_1 = \mathbb{E}[D_{0,1}(0,0)] > 0$ and $G(t) = |X_t|^2/2$ along the minimizing path $X$ of $D_{0,1}(0,0)$, for every $v \in C^2([0,1])$,
$$\int_0^1 (v'(t))^2\,\mathbb{E}[G(t)]\,dt \;\ge\; C_{\rm clock}(k)\, m_1\, V(v), \qquad C_{\rm clock}(k) := \frac{2k(1-k)}{(1+k)^2}.$$

**Theorem 4 (Weighted-Neumann Poincaré boost, symmetric ANOVA, and fixed-$A$ conditional clock inequality).**
1. *(Unconditional displacement bounds)* *With $g(t) = \mathbb{E}[|X_t|^2/2]$:*
   - *Taking $v(t) = t - 1/2$ gives the exact integral bound $\int_0^1 \mathbb{E}[|X_t|^2]\,dt \ge \frac{k(1-k)}{3(1+k)^2} m_1$.*
   - *Taking $v(t) = \cos(\pi t)$ gives $\max_{t \in [0,1]} \mathbb{E}[|X_t|^2] \ge \frac{4k(1-k)}{\pi^2(1+k)^2} m_1$.*
   - *Against the exact scaling envelope $\phi_k(t) = (4t(1-t))^{1+k}$ (matching $g(t) \asymp t^{2\xi} = t^{1+k}$ at the endpoints), taking $v(t) = t - 1/2$ yields the closed-form Rayleigh quotient $R_k = 12\int_0^1 \phi_k(t)\,dt = \frac{6\sqrt{\pi}\,\Gamma(2+k)}{\Gamma(5/2+k)}$, giving*
     $$\sup_{t \in (0,1)} \frac{\mathbb{E}[|X_t|^2]}{(4t(1-t))^{1+k}} \;\ge\; \frac{2 C_{\rm clock}(k)}{\lambda_1(k)}\, m_1 \;\ge\; \frac{2 C_{\rm clock}(k)}{R_k}\, m_1,$$
     *where $\lambda_1(k)$ is the first nonzero Neumann eigenvalue of $-\frac{d}{dt}(\phi_k(t)v'(t)) = \lambda v(t)$ on $[0,1]$.*
2. *(Symmetric-ANOVA conditional variance under $\mathbb{P}$)* *For the symmetric point-to-point cut $Y = Y(A, B)$ with $A, B$ i.i.d. and $Y(A, B) = Y(B, A)$, the orthogonal Hoeffding decomposition $Y = f(A) + f(B) + R(A,B)$ gives*
   $$\mathbb{E}\big[{\rm Cov}(Y \mid A)\big] = \frac{1}{2}\mathbb{E}[Y Y^\top] + \frac{1}{2}\mathbb{E}[R R^\top] \;\succeq\; \frac{1}{2}\mathbb{E}[Y Y^\top] = \frac{1}{4}\mathbb{E}[|Y|^2]\, I_2.$$
3. *(Fixed-$A$ interior-slab conditional clock inequality)* *Fix any deterministic retained price $A$ and exterior fresh price $g_{\rm ext}(y) = D_{s_j, 1}(y, 0)$. For any $v \in C_c^2(0, s_j)$ with $\langle v \rangle = 0$ and any deterministic center $z \in \mathbb{R}^2$, setting $M(s) = \inf_{x, y}(A(x) + D_{0, s}(x, y) + g_{\rm ext}(y))$ yields*
   $$\frac{1-k}{2k^2} s_j V(v) \left.\frac{\partial}{\partial s}\right|_{s=s_j} \mathbb{E}_B[M(s) \mid A, g_{\rm ext}] \;\le\; \frac{1}{\alpha^2}\int_0^{s_j} (v'(t))^2\,\mathbb{E}_B\!\left[\frac{|X_t - z|^2}{2} \;\middle|\; A, g_{\rm ext}\right]dt.$$

**Proof.** For (1), $\int_0^1 (4t(1-t))^{1+k} dt = 4^{1+k} \frac{\Gamma(2+k)^2}{\Gamma(4+2k)} = \frac{\sqrt{\pi}}{2}\frac{\Gamma(2+k)}{\Gamma(5/2+k)}$ by Legendre duplication; dividing by $V(t-1/2) = 1/12$ gives $R_k$. For (2), $f(A) = \mathbb{E}[Y \mid A]$ and $f(B) = \mathbb{E}[Y \mid B]$ are i.i.d., centered, and orthogonal to each other and to $R = Y - f(A) - f(B)$, so $\mathbb{E}[Y Y^\top] = 2\mathbb{E}[f(A)f(A)^\top] + \mathbb{E}[R R^\top]$ while $\mathbb{E}[{\rm Cov}(Y \mid A)] = \mathbb{E}[f(B)f(B)^\top] + \mathbb{E}[R R^\top] = \frac{1}{2}\mathbb{E}[Y Y^\top] + \frac{1}{2}\mathbb{E}[R R^\top]$; 2D rotational invariance gives $\mathbb{E}[Y Y^\top] = \frac{1}{2}\mathbb{E}[|Y|^2] I_2$. For (3), apply `clocks.tex` Theorem 1 on $[0, s_j]$ with $c = 1 + \epsilon v$ supported strictly inside $(0, s_j)$ so $l(0)=l(s_j)=1$ and $b(0)=b(s_j)=0$ (making the boundary terms vanish for every center $z$), while $\tau(s_j) = s_j + \frac{\epsilon^2}{2}\frac{1-k}{k^2} s_j V(v) + O(\epsilon^3)$. Comparing the $\epsilon^2$ coefficients of $\mathbb{E}_B[M_\epsilon \mid A, g_{\rm ext}] = \mathbb{E}_B[M(\tau(s_j)) \mid A, g_{\rm ext}]$ against the trial path $X$ gives the result. $\square$

| $k$ | $C_{\rm clock}(k)$ | Uniform $\pi^2$ | Closed-form $R_k$ ($v=t-1/2$) | Exact $\lambda_1(k)$ | Boosted lower bound $\frac{2C_{\rm clock}}{\lambda_1(k)}\,m_1$ | Uniform bound $\frac{2C_{\rm clock}}{\pi^2}\,m_1$ |
|---:|---:|---:|---:|---:|---:|---:|
| $1/4$ | $6/25 = 0.24000$ | $9.86960$ | $7.49159$ | $7.40136$ | $0.06485\,m_1$ ($+33.4\%$) | $0.04863\,m_1$ |
| $2/7$ | $20/81 = 0.24691$ | $9.86960$ | $7.42653$ | $7.30860$ | $0.06757\,m_1$ ($+35.0\%$) | $0.05004\,m_1$ |
| $1/3$ | $1/4 = 0.25000$ | $9.86960$ | $7.34234$ | $7.18152$ | $0.06962\,m_1$ ($+37.4\%$) | $0.05066\,m_1$ |

---

## Part II · Five Sharp Obstructions: Why Local Surgery, Cameron–Martin Tilting, and `clocks.tex` Alone Cannot Reach `0.0548` / `0.150` / `0.800`

### 6. Obstruction 1: The Symmetric Gaussian Structural Ceiling (`Theorems 5–6`)

The most fundamental barrier is not technical — it is **structural**. Even for **completely symmetric ($A \stackrel{\rm law}{=} B$), isotropic Gaussian models** that satisfy `scores.tex` with the **minimal possible Fisher information** ($I V = 1$, exact sub-Gaussian Cameron–Martin density) and whose **true collision dimension strictly exceeds $1$** ($d_2 > 1$, so they are far away from $k$-contact!), all three quantitative criteria of `Track 223` (`Eq. (51)`, `Thm 17`, `Thm 32 (92)`) **fail**.

#### Benchmark 1 (Analytically Solvable): The Symmetric I.I.D. 4-Child Gaussian Tree

At each dyadic split $i = 0, \dots, n-1$, let $A_{i,0}, \dots, A_{i,3} \stackrel{\rm iid}{\sim} \mathcal{N}(0, 1)$ and independently $B_{i,0}, \dots, B_{i,3} \stackrel{\rm iid}{\sim} \mathcal{N}(0, 1)$, and choose child $c_i = \arg\min_{c \in \{0,1,2,3\}} (A_{i,c} + B_{i,c})$. Given $A_i = (A_{i,0}, \dots, A_{i,3})$, the exact conditional child probabilities are
$$p_c(A_i) = \int_{-\infty}^\infty \phi(z)\prod_{j \ne c} \bar\Phi(z + A_{i,c} - A_{i,j})\,dz,$$
where $\phi, \bar\Phi$ are the standard Gaussian density and upper tail. Because levels are i.i.d., $\nu_n$ is a product measure tilted at each level by $W(A_i)/\mathbb{E}[W]$ with $W(A_i) = \sum_{c=0}^3 p_c(A_i)^2$.

**Theorem 5 (Analytic 3-line obstruction on $u$ in Benchmark 1).** *In the symmetric i.i.d. 4-child Gaussian tree, the ordinary expectation of the smallest child probability satisfies*
$$\mathbb{E}[u(A)] \;\le\; \mathbb{E}\!\left[\int_{-\infty}^\infty \phi(z)\,\bar\Phi\!\left(z + \frac{4}{3}(A_{(4)} - \bar{A})\right)^3 dz\right] = 0.054445 \pm 0.000029 \;<\; 0.054828 = u_{\rm crit}(1/3),$$
*where $A_{(4)} = \max_c A_c$ and $\bar{A} = \frac{1}{4}\sum_c A_c$. Under the collision weighting $\nu_n$, ${\rm Cov}(W(A), u(A)) = -0.00378 < 0$, pushing $\mathbb{E}_{\nu_n}[u(A)]$ even lower.*

**Proof.** The minimum probability is achieved at $A_{(4)}$: $u(A) = \int \phi(z)\prod_{j=1}^3 \bar\Phi(z + A_{(4)} - A_{(j)})\,dz$. Because $\log \bar\Phi$ is strictly concave on $\mathbb{R}$, Jensen's inequality gives, pointwise for every $A \in \mathbb{R}^4$ and $z \in \mathbb{R}$,
$$\prod_{j=1}^3 \bar\Phi(z + A_{(4)} - A_{(j)}) \;\le\; \bar\Phi\!\left(z + \frac{1}{3}\sum_{j=1}^3 (A_{(4)} - A_{(j)})\right)^3 = \bar\Phi\!\left(z + \frac{4}{3}(A_{(4)} - \bar{A})\right)^3.$$
Integrating against $\phi(z)\,dz$ and taking expectations (verified via 50-point Gauss–Hermite quadrature and $4 \times 10^6$ antithetic draws, $\mathrm{SE} = 2.9 \times 10^{-5}$, more than $13\,\mathrm{SE}$ below $u_{\rm crit}(1/3)$) yields the bound. $\square$

**High-Precision Table for Benchmark 1** ($n_A = 40{,}000$, 50-point Gauss–Hermite quadrature, exact $\mathrm{Eq.\,(91)}$ identity verified to $2 \times 10^{-16}$):

| Observable | Benchmark 1 ($\sigma_A = 1$, $A \stackrel{\rm law}{=} B$) | `Track 223` target ($1/4$) | `Track 223` target ($2/7$) | `Track 223` target ($1/3$) | Passes $1/4$? |
|---|---:|---:|---:|---:|:---:|
| True collision dimension $d_2 = -\log_2 \mathbb{E}[W]$ | **$1.11931 \pm 0.00213$** | $> 0.8000$ | $> 0.6667$ | $> 0.5000$ | **YES** (no contact!) |
| Rényi dimension $D_{9/5}$ (`Cor 33`) | **$1.16403 \pm 0.00210$** | $\ge 1.0000$ | — | — | **YES** |
| Ordinary Shannon dimension $D_1 = \mathbb{E}[H_1]$ | $1.40179 \pm 0.00186$ | $> 1$ | $> 1$ | $> 1$ | **YES** |
| `Thm 32 (92)`: $H_{\nu_n, 2}(Q_n \mid A)/n$ | **$0.76209 \pm 0.00231$** | $\ge 0.8000$ | $\ge 0.6667$ | $\ge 0.5000$ | **FAILS ($1/4$)** |
| `Thm 17 (54)`: $\mathbb{E}_{\nu_n}[\overline{T}_n]$ | **$0.13013 \pm 0.00050$** | $\ge 0.1500$ | $\ge 0.1250$ | $\ge 0.0938$ | **FAILS ($1/4$)** |
| `Eq. (51)`: $\mathbb{E}_{\nu_n}[u]$ | **$0.03750 \pm 0.00023$** | $> 0.0856$ | $> 0.0721$ | $> 0.0548$ | **FAILS ALL THREE** |
| `Eq. (51)`: $\sup_u \nu_n(u_i \ge u)\, D(u)$ | **$0.12687$** (at $u=0.048$) | $> 0.8000$ | $> 0.6667$ | $> 0.5000$ | **FAILS ALL THREE** |
| `Eq. (51)`: $\mathbb{E}_{\nu_n}[D(u_i)]$ | **$0.34698$** | $> 0.8000$ | $> 0.6667$ | $> 0.5000$ | **FAILS ALL THREE** |
| `Cor 23`: $\mathrm{KL}_2(\nu^{[1]}\|\nu^{[2]})/n = D_1 - d_2$ | **$0.28248$** | $\le 0.2000$ | $\le 0.3333$ | $\le 0.5000$ | **FAILS ($1/4$)** |

**Why Benchmark 1 fails even with $d_2 = 1.1193 \gg 0.80$:**
1. *Exact entropy-gap decomposition (`Track 223` Eq. (91)–(92)):*
   $$d_2 - H_2 = \underbrace{(d_2 - \mathbb{E}_{\nu_n}[I_n])}_{\text{multifractality } = 0.2128} + \underbrace{(\mathbb{E}_{\nu_n}[I_n] - H_2)}_{\text{squaring } \mathbb{E}_{\nu_n}[\mathrm{KL}_2(\xi \| p)] = 0.1444} = 0.3572\text{ bits/level},$$
   with $\mathrm{KL}_2(\nu_n^A \| \mathcal{L}(A))/n = 0.0684$. Even $d_2 = 1.1193$ is pulled below $0.800$ to $0.7621$.
2. *Chord slack in `Thm 17`:* Here $\mathbb{E}_{\nu_n}[L^*] = 1.0509$, so the linear chord gives $\frac{3}{16}\mathbb{E}_{\nu_n}[L^*] = 0.1971$, whereas strict convexity of $T_{\max}(W)$ plus ordered-coordinate spread drops $\mathbb{E}_{\nu_n}[T]$ by $34\%$ to $0.1301 < 0.150$.
3. *Order-statistic range in `Eq. (51)`:* For 4 i.i.d. $\mathcal{N}(0,1)$ draws, $\mathbb{E}[A_{(4)} - A_{(1)}] = 2.0588\sigma$ before any collision conditioning, so only $12.4\%$ of $\nu_n$-weighted levels reach $u \ge 0.0856$ (and only $24.8\%$ reach $u \ge 0.0548$).

#### Benchmarks 2 & 3 (Genuine Multi-Scale $\dot{H}^{1+\alpha}$ Gaussian Models)

Adding the genuine multi-scale $2^{-\alpha i}$ coupling **worsens all three observables further**, causing **both $k = 1/4$ and $k = 2/7$ (and for continuum fBf, even $k = 1/3$)** to fail:

- **Benchmark 2 (4-ary Hierarchical Gaussian fBf):** $A(x) = \sum_{i=0}^{l-1} 2^{-\alpha i} \eta^{(A)}_{Q_i(x), c_i(x)}$ and independent $B(x)$ with $\eta \stackrel{\rm iid}{\sim} \mathcal{N}(0, 1)$. Exact scale invariance, exact 4-quadrant isotropy, exact discrete Besov/$\dot{H}^{1+\alpha}$ Cameron–Martin space with $IV = 1$. Solved to depth $l = 12$ via exact squared-mass transfer-operator population dynamics ($M = 1500$, $K_B = 256$):
  - At $k = 1/4$ ($\alpha = 0.400$): $d_{\rm step} \approx 1.02\text{--}1.06 > 1$, yet $H_{\nu_l, 2}/l = \mathbf{0.583\text{--}0.605} < 0.667 < 0.800$, $\mathbb{E}_{\nu_l}[\overline{T}_l] = \mathbf{0.115\text{--}0.118} < 0.125 < 0.150$, $\mathbb{E}_{\nu_l}[u] = \mathbf{0.034} < 0.0548$.
  - At $k = 2/7$ ($\alpha = 0.444$): $d_{\rm step} \approx 1.02\text{--}1.06 > 1$, $H_{\nu_l, 2}/l = \mathbf{0.583\text{--}0.606}$, $\overline{T}_l = \mathbf{0.115\text{--}0.118}$, $\bar{u} = \mathbf{0.034}$.
  - At $k = 1/3$ ($\alpha = 0.500$): $d_{\rm step} \approx 1.03\text{--}1.06 > 1$, $H_{\nu_l, 2}/l = \mathbf{0.586\text{--}0.609}$, $\overline{T}_l = \mathbf{0.114\text{--}0.117}$, $\bar{u} = \mathbf{0.033}$.

- **Benchmark 3 (True 2D Continuum Gaussian fBf on $\mathbb{T}^2$):** $A, B$ independent 2D periodic Gaussian fBf's with power spectrum $|p|^{-2-2\alpha}$. Satisfies `scores.tex` Theorem 1 with $IV = 1$ and `translations.tex` Theorem 1 verbatim. Using exact split-sample unbiased U-statistics (Half 1 estimates unbiased squared weights $c_1(c_1-1)/(n_1(n_1-1))$; independent Half 2 evaluates unbiased $T(p) = 6 e_3(n)/[N(N-1)(N-2)]$ and $W(p)$):

| Lattice $N$ | $\alpha$ ($k$) | $l_{\rm term}$ | $(n_A, n_B)$ | $-\frac{1}{l}\log_2 P_l$ | $H_{\nu_l, 2}/l$ | Unbiased $T_i$ (interior $i=2,3$) | $u_i$ (interior $i=2,3$) |
|---:|---|---:|---|---:|---:|---:|---:|
| $64$ | $0.400$ ($1/4$) | $5$ (full) | $(120, 1000)$ | $0.996$ | **$0.6360$** | $0.0899,\, 0.0723$ ($i=4$: $0.0666$) | $0.0229,\, 0.0182$ ($i=4$: $0.0168$) |
| $64$ | $0.444$ ($2/7$) | $5$ (full) | $(120, 1000)$ | $0.999$ | **$0.6387$** | $0.0904,\, 0.0742$ ($i=4$: $0.0688$) | $0.0231,\, 0.0189$ ($i=4$: $0.0174$) |
| $64$ | $0.500$ ($1/3$) | $5$ (full) | $(120, 1000)$ | $1.003$ | **$0.6435$** | $0.0914,\, 0.0770$ ($i=4$: $0.0720$) | $0.0234,\, 0.0200$ ($i=4$: $0.0184$) |
| $64$ | $0.400$ ($1/4$) | $4$ (split unb.) | $(60, 2000)$ | $1.134$ | **$0.7797$** | $0.1034,\, 0.1008$ | $0.0313,\, 0.0284$ |
| $64$ | $0.500$ ($1/3$) | $4$ (split unb.) | $(60, 2000)$ | $1.068$ | **$0.6823$** | $0.0975,\, 0.0750$ | $0.0283,\, 0.0205$ |
| $128$ | $0.400$ ($1/4$) | $4$ (split unb.) | $(30, 1000)$ | $0.968$ | **$0.5843$** | $0.0696,\, 0.0898$ | $0.0223,\, 0.0208$ |

In 2D continuum fBf, spatial geometry introduces an additional **diagonal-quadrant penalty** (the opposite quadrant $Q_{11}$ lies at distance $\sqrt{2}$ relative to adjacent quadrants), dropping interior $u$ to $\approx 0.02\text{--}0.03$ and interior unbiased $T$ to $\approx 0.07\text{--}0.10$.

**Theorem 6 (Structural impossibility for static score / Cameron–Martin arguments).** *Any proof template whose hypotheses are satisfied by Benchmarks 1–3 — in particular, any argument using only exact scaling at $\alpha = 2k/(1+k)$, stationary increments, 2D isotropy, independence and symmetry of $(A, B)$, and the $\dot{H}^{1+\alpha}$ score and Cameron–Martin properties of `scores.tex` and `translations.tex` (even strengthened to exact Gaussianity $I V = 1$) — cannot establish `Eq. (51)` ($u > 0.0548$), `Thm 17` ($\overline{T}_n \ge 0.150$ or $0.125$), or `Thm 32 (92)` ($H_{\nu_l, 2}/l \ge 0.800$ or $0.667$).*

Indeed, any genuine FPP proof reaching those thresholds would have to exploit a dynamical FPP mechanism that makes the FPP conditional measure $\mu_A$ **dramatically flatter and less spiky than a 2D Gaussian fBf** of the same roughness exponent $\alpha$.

---

### 7. Obstruction 2: The Rare-Event & Sobolev Capacity Wall on `scores.tex` / `translations.tex` Tilting (`Proposition 7`)

Even ignoring Benchmark 3, direct $\dot{H}^{1+\alpha}$ shifting of the fresh arm $B$ (holding $A$ fixed) hits two quantitative walls:

**Proposition 7 (Rare-event decay and Sobolev capacity vacuity).**
1. *(Global rare-event wall without exterior conditioning)* *Let $E = \{Y(A, B) \in Q_i\}$ have probability $p_0 = \mu_A(Q_i) \asymp 2^{-d i}$.*
   - *Under `scores.tex` Proposition 4 (`weakp`) / Theorem 1, integrating $|p'(t)| \le \|\mathsf{B}(f)\|_p\, p(t)^{1-1/p}$ for $p(t) = \bmu_{tf}(E)$ yields*
     $$p(1)^{1/p} \;\ge\; p(0)^{1/p} - \frac{1}{p}\|\mathsf{B}(f)\|_p,$$
     *which is vacuous unless $p \gtrsim d i \log 2$, where `scores.tex` provides no sub-Gaussian control of $C_p$.*
   - *Even in the optimal Gaussian case ($\mathsf{B}(f) \sim \mathcal{N}(0, \sigma^2)$, $\sigma = \|f\|_{\rm CM}$), Borell's shift inequality gives the sharp worst-case lower bound*
     $$\frac{\bmu_f(E)}{\bmu(E)} \;\ge\; \frac{\Phi(\Phi^{-1}(p_0) - \sigma)}{p_0} \;\sim\; \exp\!\left(-\sigma\sqrt{2(d\log 2)\,i} - \frac{\sigma^2}{2}\right) \;\longrightarrow\; 0 \quad (i \to \infty).$$
2. *(Local exterior-conditioned wall)* *Even after conditioning on $B|_{\mathbb{R}^2 \setminus B(z, R)}$ so that $p_0 = \Theta(1)$, forcing $Y$ into $Q_{i,c}$ by a shift $f$ supported in $Q_{i,c}$ of depth $\Delta$ requires $\|f\|_{\rm CM} \ge \sqrt{\mathrm{Cap}_\alpha([0,1/2]^2) c_\alpha}\,(\Delta/\sigma_1) \ge 2.728\,(\Delta/\sigma_1)$ ($k=1/4$), $2.994\,(\Delta/\sigma_1)$ ($2/7$), $3.386\,(\Delta/\sigma_1)$ ($1/3$). Consequently:*
   - *The `scores.tex` TV bound $\|\bmu_f - \bmu\|_{\rm TV} \le \sqrt{I\mathcal{E}(f,f)}$ is vacuous once $\Delta \ge 0.367\,\sigma_1$ ($k=1/4$).*
   - *The Fisher–Rao / Hellinger geodesic bound $\int \sqrt{d\bmu_f d\bmu} \ge \cos\big(\min(\frac{\pi}{2}, \frac{1}{2}\sqrt{I\mathcal{E}(f,f)})\big)$ (which follows from constant translation Fisher information $\|\partial_t \sqrt{\rho_t}\|_2 = \frac{1}{2}\sqrt{I\mathcal{E}(f,f)}$) is vacuous once $\sqrt{I\mathcal{E}(f,f)} \ge \pi$, i.e., $\Delta \ge 1.15\,\sigma_1$ ($k=1/4$), $1.05\,\sigma_1$ ($2/7$), $0.93\,\sigma_1$ ($1/3$).*
   - *Even under exact Gaussian Radon–Nikodym tilting at $p_0 = 1/2$ and a modest well $\Delta = 1\,\sigma_1$, Borell's bound gives only $\Phi(-2.728) = 0.00319$ ($1/4$), $\Phi(-2.994) = 0.00138$ ($2/7$), and $\Phi(-3.386) = 0.000355$ ($1/3$) — more than an order of magnitude below `0.0548`.*

*(Note on exact shear invariance of $B$:)* Shearing the entire fresh arm $B(x) = D_{0,1}(x,0)$ by $v$ of norm $\frac{1}{2} 2^{-i}$ satisfies $B(x - v) \stackrel{\rm law}{=} B(x) - v\cdot x + \frac{1}{2}|v|^2$ with negligible variation $O(4^{-i}) \ll 2^{-\alpha i}$ across $Q_i$, yielding the exact identity $\mu_A(Q_{i,c} + v) = \mu_{\tau_v A - v\cdot\mathrm{id}}(Q_{i,c})$. This transfers the problem directly to the difference $A(x+v) - A(x)$, which is controlled only by the heavy-branch regularity or KL tilt of $A$.

---

### 8. Obstruction 3: The Extremal Fixed-$A$ Surgery Ceiling (`Proposition 8`)

`Track 223` `Thms 12, 14` hold $A$ fixed via the regularity envelope $|A_j(x)| \le C_R$ (`Eq. (42)`), chosen large enough to survive a union bound over $4^n$ squares and division by $P_n \asymp 2^{-dn}$ at all but $\epsilon n$ levels.

**Proposition 8 (Fixed-$A$ regularity ceiling).** *Let $A_j^*$ be a deterministic price satisfying `Track 223` `Eqs. (42), (46)` with $A_j^*(x) = -C_R$ on $Q_{i,00}$ and $A_j^*(x) = +C_R$ on $Q_i \setminus Q_{i,00}$ (smoothed on a thin boundary band). Then under any fresh arm $B$ with tail $\mathbb{P}_B(\mathrm{osc}_{Q_i} B_j \ge r) \le C e^{-c r^{c_0}}$,*
$$u_i(A_j^*) \;\le\; \mathbb{P}_B(\mathrm{osc}_{Q_i} B_j \ge 2 C_R) \;\le\; C\exp\big(-c (2 C_R)^{c_0}\big).$$
*Since surviving the $4^n / P_n \asymp 2^{(2+d)n}$ union bound across $\epsilon n$ exceptional scales forces $c C_R^{c_0} \gtrsim (2+d)\log 2 / \epsilon$, even in the Gaussian case ($c_0 = 2, c = 1/2$) with $\epsilon = 1$, $C_R > \sqrt{2(2+d)\log 2} \ge 1.86$, giving $u_i(A_j^*) \le \Phi(-3.72) < 10^{-4} \ll 0.0548$.*

Hence **no** fixed-$A$ local surgery — however sharp the fresh-arm coupling — can reach `Eq. (51)` without replacing the uniform regularity cutoff $C_R$ by an average over $A \sim \nu_n$ (which then hits Obstruction 1).

---

### 9. Obstruction 4: Single-Branch Phase Transition for Terminal Conditional Entropy $H_{\nu_l, 2}(Q_l \mid A)/l$ (`Theorem 9`)

A subtle structural gap separates `Thm 14` (single-branch splitting $\min_c p_{i,c} \ge \lambda$) from `Thm 32 (92)` ($H_{\nu_l, 2}(Q_l \mid A)/l \ge d(k)$).

**Theorem 9 (Zero-entropy phase transition below $\lambda = 1/6$).**
1. *For every $\lambda \in (0, 1/6)$, there exists a deterministic probability measure $\mu$ on $[0, 1]^2$ such that along its heavy branch $Q_0 \supset Q_1 \supset \dots \supset Q_l$, **every** child at **every** level $0 \le i < l$ satisfies $p_{i,c} \ge \lambda$ (perfect `Thm 14` splitting with $\epsilon = 0$!), yet the squared-mass conditional entropy satisfies*
   $$H_2\big(\nu_l(\cdot \mid A)\big) = O_\lambda(1) \qquad\Longrightarrow\qquad \lim_{l \to \infty} \frac{H_{\nu_l, 2}(Q_l \mid A)}{l} = 0.$$
2. *Using `Track 223` `Eq. (91)` ($H_{\nu_l, 2}(Q_l \mid A)/l = \mathrm{KL}_2(\nu_l^A \| \mathcal{L}(A))/l + 2\mathbb{E}_{\nu_l}[I_l] - d_l \ge 2\mathbb{E}_{\nu_l}[I_l] - d_l$), a single-branch splitting bound $\min_c p_{i,c} \ge \lambda$ (implying $I_l \ge -\log_2(1-3\lambda)$) yields a strictly positive lower bound on $H_{\nu_l, 2}(Q_l \mid A)/l$ **only when***
   $$\lambda \;>\; \frac{1 - 2^{-d(k)/2}}{3} = \begin{cases} 0.08071 & (k=1/4,\; d=4/5), \\ 0.06876 & (k=2/7,\; d=2/3), \\ 0.05296 & (k=1/3,\; d=1/2), \end{cases}$$
   *which already lies within $5\%$ of the full `Eq. (51)` refutation thresholds $0.0856 / 0.0721 / 0.0548$.*

**Proof.** For (1), construct $\mu$ on $\mathcal{D}_l$ by fixing one root-to-leaf spine $Q_0 \supset \dots \supset Q_l$. At each level $0 \le i < l$, assign mass fraction $1 - 3\lambda$ to $Q_{i+1}$ and $\lambda$ to each of the three off-spine children $Q_{i,c'}$ ($c' \ne \text{spine}$). Inside every off-spine child $Q_{i,c'}$, distribute its mass $\lambda(1-3\lambda)^i$ **uniformly** across its $4^{l-i-1}$ level-$l$ descendants. Then:
- Every ancestor $Q_i$ on the spine has child fractions $(1-3\lambda, \lambda, \lambda, \lambda)$, so $\min_c p_{i,c} = \lambda$ at every level $0 \le i < l$.
- The terminal spine leaf $Q_l$ has squared mass $(1-3\lambda)^{2l}$.
- All $3 \cdot 4^{l-i-1}$ leaves branching off at depth $i$ have combined squared mass
  $$S_i = 3 \cdot 4^{l-i-1}\left(\frac{\lambda (1-3\lambda)^i}{4^{l-i-1}}\right)^2 = 3\lambda^2 (1-3\lambda)^{2l} \cdot \frac{1}{(1-3\lambda)^2}\left[\frac{1}{4(1-3\lambda)^2}\right]^{l-1-i}.$$
Since $\lambda < 1/6 \iff 1 - 3\lambda > 1/2 \iff r_\lambda := \frac{1}{4(1-3\lambda)^2} < 1$, the off-spine squared mass sums to a convergent geometric series $\sum_{i=0}^{l-1} S_i \le \frac{3\lambda^2}{(1-3\lambda)^2 - 1/4} (1-3\lambda)^{2l}$. Under the squared-mass law $q_R = \mu(R)^2 / \sum \mu^2$, shell $i$ has total probability $O(r_\lambda^{l-1-i})$ spread over $3 \cdot 4^{l-1-i}$ leaves, contributing $O\big((l - i) r_\lambda^{l-1-i}\big)$ bits to $H_2(q)$. Summing over $i < l$ gives $H_2(q) = O_\lambda(1)$, so $H_2(q)/l \to 0$. Part (2) is immediate from $2(-\log_2(1-3\lambda)) > d(k)$. $\square$

*Implication:* Proving a linear lower bound on $H_{\nu_l, 2}(Q_l \mid A)/l$ cannot come from single-branch splitting (`Thm 14`); it requires proving **multi-branch coexistence** — that a typical $\nu_l$-selected retained price $A$ simultaneously supports $2^{\Theta(l)}$ distinct heavy level-$l$ cells of comparable mass.

---

### 10. Obstruction 5: The Four-Fold `clocks.tex` Variational Poincaré Wall (`Theorem 10`)

**Theorem 10 (Structural barriers on `clocks.tex` Theorem 5).** *The variational Poincaré and action-displacement identities of `clocks.tex` Theorem 5 (`Eqs. (conditional)–(poincare)`) cannot yield a positive lower bound on $u$, $\overline{T}_n$, or $H_{\nu_l, 2}(Q_l \mid A)/l$ capable of refuting $k$-contact ($k \in [1/4, 1/3]$), for four independent reasons:*

1. **Dimension blindness (1+1D KPZ counterexample):** Every step of `clocks.tex` §§1–5 holds verbatim in transverse dimension $d = 1$ (including the 1+1D KPZ Directed Landscape at $k = 1/3$, $\xi = 2/3$, $\alpha = 1/2$), which embeds as a line $X_t = (X_t^{(1)}, 0)$ in $\mathbb{R}^2$ (`Track 223` §19.1) with $u \equiv 0$, $\overline{T}_n \equiv 0$, and $H_{\nu_l, 2}(Q_l \mid A)/l \le d_{\rm 1D}(1/3) = 1/2$.
2. **Endpoint-pinning blindness:** In the fixed-$A$ conditional clock inequality (`Theorem 4(3)`), setting $A(x) = +\infty\cdot \mathbf{1}_{x \ne 0}$ pins $X_0 = Y \equiv 0$ deterministically ($u = 0, T = 0, H = 0$), yet the inequality remains satisfied with strictly positive LHS and RHS because $X_t$ wanders at interior times $t \in (0, s_j)$.
3. **Sign reversal on fast trips and stationary vanishing:** In `clocks.tex` Eq. (variance), concavity of $F$ requires $F' \ge 0$ nonincreasing; weighting toward fast trips ($Z < 0$) flips $\mathbb{E}[F'(Z)Z] < 0$, eliminating the lower bound on $\int (v')^2 \mathbb{E}[F'(Z)G(t)]\,dt$. For the stationary height $H_D$, time-stationarity plus exact scaling implies $\mathbb{E}[T_t H_D(0)] = c t = t^k c \implies \mathbb{E}[T_t H_D(0)] \equiv 0$, so the linear ($F(z) = z$) Poincaré term vanishes identically.
4. **Adverse $k$-monotonicity:** The Poincaré constant $C_{\rm clock}(k) = \frac{2k(1-k)}{(1+k)^2}$ has derivative
   $$\frac{d}{dk} C_{\rm clock}(k) = \frac{2(1 - 3k)}{(1+k)^3} \;>\; 0 \qquad \forall k \in (0, 1/3),$$
   so it attains its **maximum** ($1/4$) at the adverse `Pulses` boundary $k = 1/3$ and decreases as $k$ moves toward $1/4$ ($6/25 = 0.24$) — opposite to any contact-exclusion mechanism.

---

## 11. Strategic Diagnostic: Which `Track 223` Targets Survive the Gaussian Obstruction?

Testing all five sufficient criteria from `Track 223`'s front summary table against **Benchmark 1** (symmetric i.i.d. 4-child Gaussian tree with $d_2 = 1.1193 \gg 0.80$) cleanly separates **spiky-measure-fragile** tests from **dimension-faithful** tests:

| `Track 223` Criterion | Target at $1/4$ | Benchmark 1 ($d_2 = 1.119$) | Verdict under Gaussian / local-tilting methods |
|---|---:|---:|---|
| `Eq. (51)` (smallest child $u$) | $> 0.0856$ | $0.0375$ | **Blocked** (fails even $k=1/3$ benchmark $0.0548$) |
| `Thm 17` (triangle freq. $\overline{T}_n$) | $\ge 0.1500$ | $0.1301$ (fBf: $0.07\text{--}0.10$) | **Blocked** (large chord + spread deficit) |
| `Thm 32 (92)` (terminal entropy $H_{\nu_l, 2}/l$) | $\ge 0.8000$ | $0.7621$ (fBf: $0.58\text{--}0.68$) | **Blocked** (fluctuation gap $d_2 - H_2 \approx 0.36$; needs multi-branch) |
| `Cor 23` ($\mathrm{KL}_2(\nu^{[1]}\|\nu^{[2]})/n$) | $\le 0.2000$ | $0.2825$ | **Fragile** (fails $1/4$, passes $2/7$ [$1/3$]) |
| **`Cor 33` (Rényi dim. $\overline{D}_{9/5} \ge 1$)** | **$\ge 1.0000$** | **$1.1640$** | **SURVIVES CLEANLY** (faithful to $d_2 > 1$!) |

**Takeaway for the campaign:** `Eq. (51)`, `Thm 17`, and `Thm 32 (92)` are **not** merely difficult for current local surgery constants — they are **too strong to hold even in symmetric Gaussian benchmark fields whose true collision dimension strictly exceeds $1$**. Any successful route to $\kappa_+ < 1/4$ (or $2/7$) must either:
1. push the **dynamical four-corner / reflection / slab-operator** chain of `Track 223` `Thm 31` (`Eq. (89)`) from small $t_*$ up to order $t = d(k)$ (`Corollary 33`: $\overline{D}_{9/5} \ge 1$ or $\overline{D}_{5/3} \ge 1$), which cleanly survives the Gaussian obstruction; or
2. exploit a **genuinely non-Gaussian, multi-layer dynamical FPP property** (such as geodesic coalescence across multiple branches of the same retained arm $A$, or the `Track 223` `Thm 6` / `Thm 9` / `Thm 18` multi-arm slab recombination loss) that fails in static Gaussian fBf's.

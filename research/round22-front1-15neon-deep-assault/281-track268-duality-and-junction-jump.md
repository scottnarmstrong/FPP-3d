# Track 281: Time-Reversal Duality, the $2\times 2$ Junction Matrix, Variance Conservation, and Structural Barriers to `Track 268` Eq. (4)

**Verdict.** I do **not** prove $\kappa_- = \kappa_+$ or `Track 268` Eq. (4). Instead, attacking the time-reversal duality between $J_h(S, R)$ and $J_h(R, S)$ head-on yields:

1. **Theorem 1 (Complete $2\times 2$ Junction Matrix).** Under the exact inputs of `Track 268`, time reversal does **not** merely swap the thin layer $L_S \leftrightarrow L_R$ inside $Z(P_S, L, G_R)$: it simultaneously swaps which side is conditioned on ($P_S$ vs. $G_R$). Separating the two swaps gives all four boundary variance increments of $Z_S = Z(P_S, L_S, G_R)$ and $Z_R = Z(P_S, L_R, G_R)$:
   $$\begin{aligned}
   \mathcal{J}_{\to}^-(h) &= J_h(S, R) \asymp h q_S(h)^3, &
   c\, h q_R(h)^3 &\le \mathcal{J}_{\to}^+(h) \le C_\epsilon\, h q_R(h)^3 w_R(h)^{-\epsilon},\\
   \mathcal{J}_{\leftarrow}^-(h) &\asymp q_S(h)^2, &
   c\, q_R(h)^2 &\le \mathcal{J}_{\leftarrow}^+(h) = J_h(R, S) \le C_\epsilon\, q_R(h)^2 w_R(h)^{-\epsilon},
   \end{aligned}$$
   for every $\epsilon > 0$. Thus swapping $L_S \leftrightarrow L_R$ at a *fixed* filtration produces **no** jump across $O(h)$: the forward martingale curve $v_{\to}(t)$ has zero derivative on *both* sides of the $S$–$R$ junction, while the backward curve $v_{\leftarrow}(t)$ has infinite derivative on *both* sides.
2. **Proposition 2 (Complete 16-Term ANOVA Decomposition and Realizability Barrier).** For the 4-layer bridge $Z_{SR} = \min(P_S + L_S + L_R + G_R)$, every conditional variance, Efron–Stein, Cauchy–Schwarz, and martingale-filtration bound is a linear inequality on the 15 nonnegative Hoeffding/ANOVA atoms. We determine the scaling of all 15 atoms and exhibit an elementary probability model that realizes all of them simultaneously, proving that no variance-lattice manipulation on a fixed pair $(S, R)$ can derive a contradiction from `Track 268` Eq. (2).
3. **Proposition 3 (Exact Variance-Conservation Identities, Hyperuniform Pumping, and Lindeberg Sign Checks).** The integrated $s$- and $u$-differences of the total variance $V(s, u) = \mathbb{V}(\min(S_{0,s}+R_{0,u}))$ are both $O(h)$, not $J_h(S, R)$ and $J_h(R, S)$. On the $R$-side, the $+q_R(h)^2$ jump in $J_h(R, S)$ is cancelled in $g(s, u+h) - g(s, u) = O(h)$ by a negative subdiffusive mean-reversion covariance $2\,\mathrm{Cov}(g_0(G_R), \bar\delta_R(G_R)) \le -c q_R(h)^2$. On the $S$-side, the $+\Theta(h)$ growth of $h_{S, R}(s, u)$ despite $J_h(S, R) = o(h)$ is carried by deterministic/averaged inf-convolution stretching and nonlinear pumping—a phenomenon we show already occurs both for pure deterministic kinetic transport ($L_S = K_h$) and for a *single* homogeneous 3D FPP law averaged against a smooth test function $\phi$. We also test the Lindeberg bridge $Z^{(k)} = \min(S_{0,kh} + R_{kh,1})$ and resolve two subtle sign traps (Fekete subadditivity makes $\mathbb{E}[\min_x R_{0,h}(x,0)] = +c_{\mathrm{p2l}} q_R(h) > 0$, and the $O(q_S(h)^2)$ switching gain cancels the mean-reversion bias to $O(h)$).
4. **Theorem 4 (Sharp Riesz Comparison and Static Wavelet Barrier).** Via a 5-line Cameron–Martin shift, we prove unconditionally that for $S = \mathrm{Riesz}(\gamma_S)$ ($1/2 < \gamma_S < \gamma_c(2)$) and *any* tight continuation $E$ (including $E = \mathrm{Riesz}(\gamma_R)$ with $\gamma_R > \gamma_S$),
   $$J_h(\mathrm{Riesz}(\gamma_S), E) \ge c\, h \gg h q_S(h)^3,$$
   with matching Gaussian Poincaré upper bound $O(h)$ for $E = \mathrm{Riesz}(\gamma_R)$, whereas $J_h(D, D) \asymp h$ and $J_h(\mathrm{Riesz}(\gamma_R), \mathrm{Riesz}(\gamma_S)) \ge c q_R(h)^2$ (conditional on the finite contact set for the rougher Riesz profile). Consequently, `Track 268`'s middle bound $J_h(S, R) \asymp h q_S(h)^3$ *already excludes Riesz* via separated-region spatial independence, while any proof relying only on $J_h(D, D) \asymp h$ and $J_h(R, S) \gg h$ *must fail* on Riesz. To expose the deeper barrier that remains *with* spatial independence, we analyze compactly supported multiscale wavelet profiles $B_{H_j} \to B_H$ (and 1D fBm $B_{1/2-1/j} \to B_{1/2}$) satisfying *all* of `Track 268` Eq. (2)–(3) with crossover scale $h_j \downarrow 0$ and diverging constants $C_j \asymp q_D(h_j)^{-3}$, $c_j \asymp h_j / q_D(h_j)^2$ matching continuously at $J_{h_j} \asymp h_j$.
5. **Proposition 5 (Quenched Exit-Measure Trichotomy and Exact Missing Input).** By `Track 268` Eq. (13), Eq. (4) reduces to proving that for all $E$ near a recurrent $D$, the quenched exit measure $\mu_{P_D, E}(dy) = \mathbb{P}_{G_E}(Y(P_D, G_E) \in dy \mid P_D)$ does not have a uniformly $L^2$-bounded planar density. Every scaling in `Track 268` Eq. (2) already occurs for a *single* law $D$ under three boundary conditions (smooth average $\phi$, matched bulk $D$, pinned point $\delta_0$). Closing Eq. (4) therefore genuinely requires multi-scale dynamical rigidity of the min-plus semigroup or a same-model microscopic coupling preventing $h_j \downarrow 0$.

---

## 1. Exact Time-Reversal Duality and the $2\times 2$ Junction Matrix

Let $S, R$ be two directed limit laws satisfying the inputs of `Track 268` and the exponent separation condition `Track 268` Eq. (1):
$$\limsup_{t \downarrow 0} \frac{\log q_R(t)}{\log t} < \liminf_{t \downarrow 0} \frac{\log q_S(t)}{\log t}, \qquad 0 < b_0 < \beta < b_1 < 1, \qquad Q_R(r) \ge c r^{b_0}, \qquad Q_S(r) \le C r^{b_1}.$$
Here $w_D(t)^2 = t q_D(t)$ and $Q_D(w_D(t)) = q_D(t)$. Fix $I = [a, 2]$ with $a > 0$ small. For $(s, u) \in I^2$ and small $h > 0$, take four independent layers:
$$P_S(x) = S_{0, s}(0, x), \qquad L_S(x, y) = S_{s, s+h}(x, y), \qquad L_R(x, y) = R_{0, h}(x, y), \qquad G_R(y) = R_{0, u}(y, 0).$$
Put
$$Z_0 = \min_y\big(P_S(y) + G_R(y)\big), \qquad Z_S = \min_{x, y}\big(P_S(x) + L_S(x, y) + G_R(y)\big), \qquad Z_R = \min_{x, y}\big(P_S(x) + L_R(x, y) + G_R(y)\big).$$

### What time reversal actually swaps

In `Track 268`, $J_h(R, S)$ is defined with incoming $P_R(x) = R_{0, s}(0, x)$, thin layer $\tilde L_R(x, y) = R_{s, s+h}(x, y)$, and outgoing $G_S(y) = S_{0, u}(y, 0)$ by
$$J_h(R, S) = \int_{I^2} \mathbb{E}_{P_R}\Big[\mathbb{V}_{\tilde L_R}\big(\mathbb{E}_{G_S}[Z(P_R, \tilde L_R, G_S)]\big)\Big]\, ds\, du.$$
Under time reversal $(t, x) \mapsto (s+h+u-t, x)$ (using time-reversal symmetry of the directed metric, or replacing $L_R(x,y)$ by $L_R(y,x)$ which obeys the exact same inputs) and swapping the dummy variables $s \leftrightarrow u$ over the symmetric square $I^2$:
- $G_S(y) = S_{0, u}(y, 0)$ becomes $P_S(y) = S_{0, u}(0, y)$,
- $\tilde L_R(x, y)$ becomes $L_R(y, x)$,
- $P_R(x) = R_{0, s}(0, x)$ becomes $G_R(x) = R_{0, s}(x, 0)$,
- and **crucially**, the roles of conditioned variable and averaged variable swap:
$$J_h(R, S) = \int_{I^2} \mathbb{E}_{G_R}\Big[\mathbb{V}_{L_R}\big(\mathbb{E}_{P_S}[Z(P_S, L_R, G_R)]\big)\Big]\, ds\, du.$$

Compare this with
$$J_h(S, R) = \int_{I^2} \mathbb{E}_{P_S}\Big[\mathbb{V}_{L_S}\big(\mathbb{E}_{G_R}[Z(P_S, L_S, G_R)]\big)\Big]\, ds\, du.$$
Passing from $J_h(S, R)$ to $J_h(R, S)$ performs **two distinct operations at once**:
1. **Layer swap:** changing the thin middle layer from $L_S$ to $L_R$ ($Z_S \leftrightarrow Z_R$).
2. **Filtration swap:** changing from the forward filtration (condition on $P_S$, average over $G_R$) to the backward filtration (condition on $G_R$, average over $P_S$).

Accordingly, define the complete $2\times 2$ matrix of junction variance increments:
$$\begin{aligned}
\mathcal{J}_{\to}^-(h) &:= \int_{I^2} \mathbb{E}_{P_S}\Big[\mathbb{V}_{L_S}\big(\mathbb{E}_{G_R}[Z_S]\big)\Big]\, ds\, du = J_h(S, R),\\
\mathcal{J}_{\to}^+(h) &:= \int_{I^2} \mathbb{E}_{P_S}\Big[\mathbb{V}_{L_R}\big(\mathbb{E}_{G_R}[Z_R]\big)\Big]\, ds\, du,\\
\mathcal{J}_{\leftarrow}^-(h) &:= \int_{I^2} \mathbb{E}_{G_R}\Big[\mathbb{V}_{L_S}\big(\mathbb{E}_{P_S}[Z_S]\big)\Big]\, ds\, du,\\
\mathcal{J}_{\leftarrow}^+(h) &:= \int_{I^2} \mathbb{E}_{G_R}\Big[\mathbb{V}_{L_R}\big(\mathbb{E}_{P_S}[Z_R]\big)\Big]\, ds\, du = J_h(R, S).
\end{aligned}$$
On the single composite system $\omega|_{[0, s]} \sim S_{0, s}$, $\omega|_{[s, T]} \sim R_{s, T}$ ($T = s+u$), writing $v_{\to}(t) = \mathbb{V}(\mathbb{E}[Z \mid \omega_{[0, t]}])$ and $v_{\leftarrow}(t) = \mathbb{V}(\mathbb{E}[Z \mid \omega_{[t, T]}])$, the four integrands are literally the left and right $h$-increments of $v_{\to}$ and $v_{\leftarrow}$ at the junction $t = s$:
$$\Delta_{\to}^-(h) = v_{\to}(s) - v_{\to}(s-h), \qquad \Delta_{\to}^+(h) = v_{\to}(s+h) - v_{\to}(s),$$
$$\Delta_{\leftarrow}^-(h) = v_{\leftarrow}(s-h) - v_{\leftarrow}(s), \qquad \Delta_{\leftarrow}^+(h) = v_{\leftarrow}(s) - v_{\leftarrow}(s+h).$$

**Theorem 1 (Complete $2\times 2$ Junction Matrix).** *Under the directed limit inputs of `Track 268` and Eq. (1), for every $\epsilon > 0$ and all sufficiently small $h > 0$ (with constants depending on $S, R, a$, and $\epsilon$ where indicated):*
$$\begin{aligned}
\mathcal{J}_{\to}^-(h) &\asymp h q_S(h)^3, &
c\, h q_R(h)^3 &\le \mathcal{J}_{\to}^+(h) \le C_\epsilon\, h q_R(h)^3 w_R(h)^{-\epsilon},\\
\mathcal{J}_{\leftarrow}^-(h) &\asymp q_S(h)^2, &
c\, q_R(h)^2 &\le \mathcal{J}_{\leftarrow}^+(h) \le C_\epsilon\, q_R(h)^2 w_R(h)^{-\epsilon}.
\end{aligned} \tag{1}$$
*In particular, taking $\epsilon$ small enough relative to $\sigma$, **both** forward boundary slopes vanish ($\mathcal{J}_{\to}^\pm(h)/h \to 0$) while **both** backward boundary slopes diverge ($\mathcal{J}_{\leftarrow}^\pm(h)/h \to +\infty$).*

### Proof of Theorem 1

The bounds $\mathcal{J}_{\to}^-(h) \asymp h q_S(h)^3$ and $\mathcal{J}_{\leftarrow}^+(h) \ge c q_R(h)^2$ are `Track 268` Eq. (2). We prove the remaining five estimates.

**1. Upper bound on $\mathcal{J}_{\leftarrow}^+(h)$.** By Jensen's inequality,
$$\mathbb{E}_{G_R}\big[\mathbb{V}_{L_R}(\mathbb{E}_{P_S}[Z_R])\big] \le \mathbb{E}_{P_S, G_R}\big[\mathbb{V}_{L_R}(Z_R)\big] \le \mathbb{E}\big[(Z_R - Z_0)^2\big].$$
Let $Y_0$ minimize $P_S + G_R$ and $(X^*, Y^*)$ minimize $P_S + L_R + G_R$. Standard linear-growth vs. positive-curvature aperture bounds give $\mathbb{P}(|X^*| > M \text{ or } |Y_0| > M) \le C_N M^{-N}$ for every $N$. On the event $\{|X^*| \le M,\, |Y_0| \le M\}$,
$$|Z_R - Z_0| \le \sup_{|x| \le M} \big|(L_R \odot G_R)(x) - G_R(x)\big|.$$
Applying `Track 268` Eq. (7) to the $R$-profile $L_R \odot G_R$ on $B_M(0)$ with terminal layer duration $h = t_{w_R(h)}$ yields
$$\sup_{|x| \le M} \big|(L_R \odot G_R)(x) - G_R(x)\big| \le U_{\epsilon/4}\big(q_R(h) + h M^2\big)\big(1 + M / w_R(h)\big)^{\epsilon/4}.$$
Since $h = w_R(h)^2 / q_R(h) \ll q_R(h)$ and $|Z_R - Z_0|$ has uniformly bounded $L^4$ norm, truncating at $M = w_R(h)^{-\epsilon/100}$ and applying Cauchy–Schwarz on the tail gives $\mathbb{E}[(Z_R - Z_0)^2] \le C_\epsilon q_R(h)^2 w_R(h)^{-\epsilon}$.

**2. Two-sided bound $\mathcal{J}_{\leftarrow}^-(h) \asymp q_S(h)^2$ (with zero $\epsilon$-loss).**
- *Upper bound:* Put $H = Z_S - Z_0$. By `Track 268` Eq. (11), the dyadic truncation differences $U_n = H_n - H_{n/2}$ satisfy
  $$\|U_n\|_{L^2(P_S, L_S)} \le C_A q_S(h) n^{-A}\big(1 + W(B_{G_R})^{C_A}\big)\big(1 + \# C_n(B_{G_R})\big)$$
  for every $A > 0$. By Cauchy–Schwarz over $G_R$, the uniform moment bounds on $W(B_{G_R})$, and the Lemma of `Track 268` ($\|1 + \# C_n\|_{L^4} \le C(1+n)^{C_4}$ with $C_4$ independent of $A$), choosing $A > C_4 + 1$ and summing over dyadic $n \ge 1$ gives $\|H\|_{L^2(P_S, L_S, G_R)} \le C q_S(h)$. Since $\mathbb{V}_{L_S}(\mathbb{E}_{P_S}[Z_S]) = \mathbb{V}_{L_S}(\mathbb{E}_{P_S}[H]) \le \mathbb{E}_{P_S, L_S}[H^2]$, integrating over $G_R$ and $I^2$ yields $\mathcal{J}_{\leftarrow}^-(h) \le C q_S(h)^2$.
- *Lower bound:* Follow `Track 268` lines 220–241 verbatim with $G_R$ held fixed instead of $P_R$. Let $Y$ minimize $P_S + G_R$ and $b = Z_0 - \mathbb{E}_{L_S}[Z_S]$. The trial $x = y = Y$ gives $b \ge -C q_S(h)$, and $\int_{I^2} \mathbb{E}[b]\, ds\, du = \int_{I^2}(m(s, u) - m(s+h, u))\, ds\, du = O(h)$ (where $m(s, u) = \mathbb{E}[Z_0]$ is bounded on compact time ranges). Hence $\int_{I^2}\mathbb{E}[b_+]\, ds\, du \le C q_S(h)$, so a positive fraction of $(s, u, P_S, G_R)$ lies in the good event
  $$\mathcal{G} = \big\{b \le M q_S(h)/2,\; |Y| \le M,\; Y \in C_{N_0}(B_{G_R}),\; \# C_{N_0}(B_{G_R}) \le N_1\big\}$$
  for fixed large $M, N_0, N_1$ (using the $C^\beta$ bound on $P_S$ and the moment lemma for $C_{N_0}(B_{G_R})$). Tile $\mathbb{R}^2$ by squares of side $w_S(h)$ and define $A_i = \{L_S(y, y) \le -M q_S(h) \text{ on square } i\}$ and $V_i = \mathbb{P}(A_i) - \mathbf{1}_{A_i}$. By FKG, $\mathbb{E}_{L_S}[Z_S V_i] \ge 0$ always, and $\ge p_M M q_S(h)/2$ on $\mathcal{G} \cap \{Y \in \text{square } i\}$. Let $p_i(G_R) = \mathbb{P}_{P_S}(\mathcal{G} \cap \{Y \in \text{square } i\} \mid G_R)$. Pairing $\mathbb{E}_{P_S}[Z_S]$ with $\sum_i p_i(G_R) V_i$ and applying `Track 268` Eq. (12) gives
  $$\mathbb{V}_{L_S}\big(\mathbb{E}_{P_S}[Z_S]\big) \ge c q_S(h)^2 \sum_i p_i(G_R)^2.$$
  Crucially, $C_{N_0}(B_{G_R})$ depends *only* on $G_R$, so at most $N_1$ squares $i$ have $p_i(G_R) > 0$. Cauchy–Schwarz over those $\le N_1$ squares and integration over $(s, u, G_R)$ gives $\mathcal{J}_{\leftarrow}^-(h) \ge c q_S(h)^2$.

**3. Lower bound on $\mathcal{J}_{\to}^+(h)$.** Repeat the same favorable-crossing argument for $Z_R$ with $P_S$ conditioned on and $G_R$ averaged out. With $b = Z_0 - \mathbb{E}_{L_R}[Z_R]$, the trial $x = y = Y$ gives $b \ge -C q_R(h)$ (by the uniform moment bound $|L_R(0,0)| \le U q_R(h)$), while $\int_{I^2} \mathbb{E}[b]\, ds\, du = \int_{I^2}(m(s, u) - m(s, u+h))\, ds\, du = O(h)$. Thus a positive fraction of $(s, u, P_S, G_R)$ satisfies $b \le M q_R(h)/2$ and $|Y| \le M$. Using $w_R(h)$-squares and $p_i(P_S) = \mathbb{P}_{G_R}(\text{good and } Y \in \text{square } i \mid P_S)$, there are at most $C_M w_R(h)^{-2}$ labels in $B_M(0)$. Applying `Track 268` Eq. (12) and Cauchy–Schwarz over labels and $(s, u, P_S)$ gives
$$\mathcal{J}_{\to}^+(h) \ge c\, q_R(h)^2 w_R(h)^2 = c\, h q_R(h)^3.$$

**4. Upper bound $\mathcal{J}_{\to}^+(h) \le C_\epsilon h q_R(h)^3 w_R(h)^{-\epsilon}$.** Put $l = w_R(h)$ and $q = q_R(h) = Q_R(l)$. Given $\epsilon > 0$, choose small positive parameters $d, \delta, \eta, \epsilon_0$ (in a way specified at the end) with $(1+4d)b_0 < \beta < b_1$, and define the slightly coarser spatial scale
$$r := l^{1/(1+4d)} = w_R(h)^{1/(1+4d)}, \qquad n := \lfloor r^{-\epsilon_0} \rfloor.$$
Let $B$ be the stationary correction of $G_R$ and $B^+$ the stationary correction of $L_R \odot G_R$. Notice that $B$ is obtained from $B^+$ by deleting the terminal layer $L_R$ of spatial scale $l = r^{1+4d}$. Define the enlarged contact set determined by $B$ alone:
$$A_r^{-, m}(B) := \big\{y \in \overline B_m(0) : B(y) \le B(z) + m|y - z|^\beta + 2 q r^{-\eta} \text{ whenever } |y - z| \le 1\big\}.$$
Tile $\mathbb{R}^2$ by deterministic grid squares of side $r/1000$, let $\mathcal{S}_{r, m}(B)$ be the union of grid squares intersecting $A_r^{-, m}(B)$, and let $N_{r, m}(B)$ be the number of such squares. By `Track 268` Eq. (8), for any $P < \infty$ there exist $C_0$ (independent of $P, \delta$) and $C_{P, \delta}$ such that
$$\mathbb{P}\big(N_{r, m}(B) > M_m\big) \le C_{P, \delta}\, r^P, \qquad M_m := C_{P, \delta}(1 + m)^{C_0} r^{-\delta}, \qquad m \in \{n, n+2\}.$$
Set $\widetilde{\mathcal{S}}(B) := \mathcal{S}_{r, n}(B)$ if $N_{r, n}(B) \le M_n$, and $\emptyset$ otherwise. Note that $\widetilde{\mathcal{S}}(B)$ depends **only** on $B$ and contains at most $M_n$ grid squares deterministically.

Put $H = Z_R - Z_0$, and define the localized truncation $H_r(P_S, L_R, B)$ by restricting $x$ in $Z_R$ and $y$ in $Z_0$ to $\widetilde{\mathcal{S}}(B)$, restricting the entire $L_R$-path in $Z_R$ to the closed $r/100$-neighborhood of $\widetilde{\mathcal{S}}(B)$, and clipping the resulting difference to $[-q r^{-2\eta}, q r^{-2\eta}]$ (with $H_r = 0$ if $\widetilde{\mathcal{S}}(B) = \emptyset$). Outside an event of probability $O_P(r^P) + O_N(r^{\epsilon_0 N})$:
- both minimizers $X^*$ of $Z_R$ and $Y_0$ of $Z_0$ lie in $B_{c_* n}(0)$ and the full incoming price $P_S$ (parabola plus $B_S$) has $C^\beta$ seminorm at most $n$ on $B_{n+1}(0)$;
- by `Track 268` Eq. (7) applied to deleting $L_R$ from $L_R \odot G_R$ on $B_{n+3}(0)$ (using $h(n+3)^2 = l^2(n+3)^2 / q \ll q$ for small $\epsilon_0$), $\sup_{B_{n+3}}|B^+ - B| \le q r^{-\eta}$ and every final piece of $L_R \odot G_R$ stays within $l r^{-\eta} < r/100$ of its terminal point;
- $N_{r, n}(B) \le M_n$.

On the intersection of these events, $X^*, Y_0 \in A_r^{-, n}(B) \subset \widetilde{\mathcal{S}}(B)$, the minimizing $L_R$-path stays inside the $r/100$-neighborhood of $\widetilde{\mathcal{S}}(B)$, and $|H| \le \sup_{B_{n+3}}|B^+ - B| \le q r^{-\eta} < q r^{-2\eta}$, so $H_r = H$. Taking $P, N$ large enough that $P, \epsilon_0 N > 10$ and applying Cauchy–Schwarz against the $O(1)$ uniform $L^4$-bound on $H$ gives
$$\|H - H_r\|_{L^2(P_S, L_R, B)} \le C r^4 \ll q_R(h) w_R(h).$$

Now take two independent copies $B, B'$ of the $G_R$ correction:
$$\mathbb{E}_{P_S}\big[\mathbb{V}_{L_R}(\mathbb{E}_B[H_r])\big] = \mathbb{E}_{B, B', P_S}\big[\mathrm{Cov}_{L_R}(H_r(P_S, L_R, B),\, H_r(P_S, L_R, B'))\big].$$
By separated-region spatial independence of $L_R$, the conditional covariance vanishes unless $\mathrm{dist}(\widetilde{\mathcal{S}}(B), \widetilde{\mathcal{S}}(B')) \le r/20$. To bound this proximity probability, fix any deterministic grid square $Q_0$. For any $u \in B_1(0)$, shifting $B$ to $\tau_u B(\cdot) = B(\cdot + u)$ sends $A_r^{-, n}(B) - u$ into $A_r^{-, n+2}(\tau_u B)$. By stationarity of $B$,
$$\mathbb{P}_B\big(Q_0 \cap A_r^{-, n}(B) \ne \emptyset\big) = \frac{1}{|B_1|} \mathbb{E}_B \int_{B_1(0)} \mathbf{1}_{\{(Q_0 - u) \cap A_r^{-, n+2}(B) \ne \emptyset\}}\, du \le C r^2\, \mathbb{E}_B\big[N_{r, n+2}(B)\big].$$
Since $N_{r, n+2}(B) \le M_{n+2}$ outside probability $C r^P$ and deterministically $N_{r, n+2}(B) \le C(n+3)^2 r^{-2}$, choosing $P > 4$ gives $\mathbb{E}_B[N_{r, n+2}(B)] \le 2 M_{n+2}$, hence $\mathbb{P}_B(Q_0 \cap A_r^{-, n}(B) \ne \emptyset) \le C r^2 M_{n+2}$. Conditioning on $B'$ (which has at most $M_n$ grid squares in $\widetilde{\mathcal{S}}(B')$, each having $O(1)$ grid squares within distance $r/20$) and summing yields
$$\mathbb{P}_{B, B'}\big(\mathrm{dist}(\widetilde{\mathcal{S}}(B), \widetilde{\mathcal{S}}(B')) \le r/20\big) \le C r^2 M_n M_{n+2} \le C\, r^{2 - 2\delta - 2 C_0 \epsilon_0}.$$
Using the deterministic clipping bound $|H_r| \le q r^{-2\eta}$ on the proximity event gives
$$\mathbb{E}_{P_S}\big[\mathbb{V}_{L_R}(\mathbb{E}_B[H_r])\big] \le C q^2 r^{2 - 4\eta - 2\delta - 2 C_0 \epsilon_0} = C q_R(h)^2 w_R(h)^{\frac{2 - 4\eta - 2\delta - 2 C_0 \epsilon_0}{1 + 4d}}.$$
Choosing $d, \delta, \eta, \epsilon_0$ sufficiently small yields $\mathcal{J}_{\to}^+(h) \le C_\epsilon q_R(h)^2 w_R(h)^{2 - \epsilon} = C_\epsilon h q_R(h)^3 w_R(h)^{-\epsilon}$. $\square$

### Structural consequence of Theorem 1

| Filtration | Left thin layer $L_S$ ($Z_S$) | Right thin layer $L_R$ ($Z_R$) | Mechanism |
|---|---|---|---|
| **Forward** (condition on $P_S$, average $G_R$) | $\mathcal{J}_{\to}^-(h) \asymp h q_S(h)^3 \ll h$ | $\mathcal{J}_{\to}^+(h) \in [c h q_R^3, C_\epsilon h q_R^3 w_R^{-\epsilon}] \ll h$ | $G_R$ spreads crossing site uniformly over space ($w^2$ collision) |
| **Backward** (condition on $G_R$, average $P_S$) | $\mathcal{J}_{\leftarrow}^-(h) \asymp q_S(h)^2 \gg h$ | $\mathcal{J}_{\leftarrow}^+(h) \in [c q_R^2, C_\epsilon q_R^2 w_R^{-\epsilon}] \gg h$ | $G_R$ pins crossing site to finite set $C(B_{G_R})$ ($O(1)$ collision) |

The violent jump from $\ll h$ to $\gg h$ occurs **purely vertically** (changing filtration direction on the *exact same* random variable $Z_S$ or $Z_R$), and **never horizontally** (swapping $L_S \leftrightarrow L_R$ at a fixed filtration)! Coupling or interpolating $L_S \leftrightarrow L_R$ inside $Z(P_S, L_t, G_R)$ moves smoothly from $h q_S(h)^3$ to $h q_R(h)^{3-o(1)}$ in the forward filtration (both $o(h)$) and from $q_S(h)^2$ to $q_R(h)^{2-o(1)}$ in the backward filtration (both $\gg h$).

---

## 2. The 4-Layer Bridge $Z_{SR}$, 16-Term ANOVA, and the Martingale-Lattice Barrier

Consider now the 4-layer bridge with independent layers $P = P_S$, $1 = L_S$, $2 = L_R$, $G = G_R$:
$$Z_{SR} := \min_{x, y, z}\big(P_S(x) + L_S(x, y) + L_R(y, z) + G_R(z)\big).$$
Since $(P, 1, 2, G)$ are independent, $Z_{SR}$ admits the orthogonal Hoeffding/ANOVA decomposition
$$Z_{SR} - \mathbb{E}[Z_{SR}] = \sum_{\emptyset \ne A \subseteq \{P, 1, 2, G\}} Z_A, \qquad \mathbb{V}(Z_{SR}) = \sum_{\emptyset \ne A} V_A, \qquad V_A := \mathbb{V}(Z_A) \ge 0.$$
Every variance obtained by conditioning on any subset $U \subseteq \{P, 1, 2, G\}$, averaging over any subset $W$, or taking conditional variances over $1$ or $2$ (including all Efron–Stein bounds, martingale increments, and Cauchy–Schwarz variance comparisons) is a linear combination of the 15 nonnegative numbers $\{V_A\}$:
$$\mathbb{V}\big(\mathbb{E}[Z_{SR} \mid U]\big) = \sum_{\emptyset \ne A \subseteq U} V_A, \qquad \mathbb{E}_U\Big[\mathbb{V}_V\big(\mathbb{E}_W[Z_{SR}]\big)\Big] = \sum_{\substack{A \subseteq U \cup V \\ A \cap V \ne \emptyset}} V_A$$
for any partition $U \sqcup V \sqcup W = \{P, 1, 2, G\}$.

**Proposition 2 (ANOVA Realizability Barrier).**
*(a) For the 4-layer bridge $Z_{SR}$, Theorem 1 identifies the exact subset-sum constraints:*
$$\begin{aligned}
V_{\{1\}} + V_{\{P, 1\}} &= \Delta_{\to}^-(h)\big|_{(s, u+h)} \asymp h q_S(h)^3,\\
V_{\{2\}} + V_{\{P, 2\}} + V_{\{1, 2\}} + V_{\{P, 1, 2\}} &= \Delta_{\to}^+(h)\big|_{(s+h, u)} \in \big[c h q_R(h)^3,\, C_\epsilon h q_R(h)^3 w_R(h)^{-\epsilon}\big],\\
V_{\{1\}} + V_{\{1, G\}} + V_{\{1, 2\}} + V_{\{1, 2, G\}} &= \Delta_{\leftarrow}^-(h)\big|_{(s, u+h)} \asymp q_S(h)^2,\\
V_{\{2\}} + V_{\{2, G\}} &= \Delta_{\leftarrow}^+(h)\big|_{(s+h, u)} \in \big[c q_R(h)^2,\, C_\epsilon q_R(h)^2 w_R(h)^{-\epsilon}\big],
\end{aligned}$$
*together with total Efron–Stein variances $\sum_{A \ni 1} V_A \asymp q_S(h)^2$ and $\sum_{A \ni 2} V_A \in [c q_R(h)^2, C_\epsilon q_R(h)^2 w_R(h)^{-\epsilon}]$.*

*(b) There is an elementary exact probability model of four independent random objects $(P, 1, 2, G)$ whose function $Z(P, 1, 2, G)$ realizes **all** four $2\times 2$ entries of Theorem 1 and **all** 15 ANOVA atom scalings simultaneously without contradiction.*

### Explicit Proof of (b) (Exact Toy Model)

Partition the unit square $[0,1]^2$ into $N_R = w_R(h)^{-2}$ coarse squares $Q_\alpha$ of side $w_R(h)$, and partition each $Q_\alpha$ into $K = (w_R(h)/w_S(h))^2 = q_R(h)/q_S(h)$ fine squares $Q_{\alpha, \beta}$ of side $w_S(h)$, so there are $N_S = N_R K = w_S(h)^{-2}$ fine squares in total. Take four independent random objects:
- $G = (G_0, I^*)$ where $G_0 \sim \mathcal{N}(0, 1)$ and $I^* \sim \mathrm{Unif}\{1, \dots, N_R\}$ (the rough future pins the coarse cell $I^*$);
- $L_R = \{(L_R(\alpha), J_\alpha)\}_{\alpha=1}^{N_R}$ i.i.d. across $\alpha$, with $L_R(\alpha) \sim \mathcal{N}(0, q_R(h)^2)$ and $J_\alpha \sim \mathrm{Unif}\{1, \dots, K\}$ independent (the rough thin layer adds cost $q_R(h)$ and shifts the site within $Q_\alpha$ to a fine cell $J_\alpha$);
- $L_S = \{L_S(\alpha, \beta)\}$ i.i.d. $\mathcal{N}(0, q_S(h)^2)$ across all $N_S$ fine cells;
- $P_S = (P_0, \{P_1(\alpha)\}_{\alpha=1}^{N_R})$ where $P_0 \sim \mathcal{N}(0, 1)$ is a macroscopic mode and $P_1(\alpha)$ is a centered field with zero spatial mean ($\sum_\alpha P_1(\alpha) = 0$) and variance $1$.

Define
$$Z_{SR} := P_0 + P_1(I^*) + L_S(I^*, J_{I^*}) + L_R(I^*) + G_0.$$
Direct computation gives every single one of the 15 ANOVA atoms in closed form:
- $V_{\{P\}} = 1$, $V_{\{G\}} = 1$, $V_{\{P, G\}} = 1$;
- $V_{\{1\}} = \mathbb{V}(\frac{1}{N_S}\sum_{\alpha, \beta} L_S(\alpha, \beta)) = \frac{q_S(h)^2}{N_S} = q_S(h)^2 w_S(h)^2 = h q_S(h)^3$, and $V_{\{P, 1\}} = 0$;
- $V_{\{2\}} = \mathbb{V}(\frac{1}{N_R}\sum_\alpha L_R(\alpha)) = \frac{q_R(h)^2}{N_R} = q_R(h)^2 w_R(h)^2 = h q_R(h)^3$, and $V_{\{P, 2\}} = V_{\{1, 2\}} = V_{\{P, 1, 2\}} = 0$;
- $V_{\{1, G\}} = \mathbb{E}_G[\mathbb{V}_1(\frac{1}{K}\sum_\beta L_S(I^*, \beta))] - V_{\{1\}} = \frac{q_S(h)^2}{K} - \frac{q_S(h)^2}{N_S} \asymp \frac{q_S(h)^3}{q_R(h)}$;
- $V_{\{1, 2, G\}} = q_S(h)^2 - \frac{q_S(h)^2}{K} \asymp q_S(h)^2$;
- $V_{\{2, G\}} = q_R(h)^2 - \frac{q_R(h)^2}{N_R} \asymp q_R(h)^2$;
- $V_{\{P, 1, G\}} = V_{\{P, 2, G\}} = V_{\{P, 1, 2, G\}} = 0$.

Every inequality of Theorem 1 holds with exact equality up to constants:
$$\Delta_{\to}^- = h q_S(h)^3, \qquad \Delta_{\to}^+ = h q_R(h)^3, \qquad \Delta_{\leftarrow}^- = q_S(h)^2, \qquad \Delta_{\leftarrow}^+ = q_R(h)^2.$$
Notice why no Boolean-lattice / conditional-variance contradiction exists: in $2^{\{P, 1, 2, G\}}$, the two sets whose variances behave oppositely—$\{P, 1\}$ (forward $L_S$, $\asymp h q_S^3$) and $\{2, G\}$ (backward $L_R$, $\asymp q_R^2$)—are **disjoint**, while $\{P, 1\}$ and $\{1, 2, G\}$ intersect only at $\{1\}$ (the smaller scale $h q_S^3$), and $\{P, 1, 2\}$ and $\{2, G\}$ intersect only at $\{2\}$ (the smaller scale $h q_R^3$). $\square$

---

## 3. Total Variance, Exact Cancellation Identities, Hyperuniform Pumping, and Lindeberg Bridges

We next analyze Item 2 and Item 3 of the mission: whether the global symmetry of the total variance $V(s, u) := \mathbb{V}(\min_x(S_{0, s}(0, x) + R_{0, u}(x, 0)))$, the martingale curves $v_{\to}(t), v_{\leftarrow}(t)$ on $[0, T]$, or a multi-layer Lindeberg interpolation from $R_{0, 1}$ to $S_{0, 1}$ forces a contradiction.

### 3.1. Why $V(s, u)$ does NOT have derivatives $J_h(S, R)/h$ and $J_h(R, S)/h$

Define the three ANOVA pieces of $Z_0 = \min_x(S_{0, s}(0, x) + R_{0, u}(x, 0))$:
$$V(s, u) := \mathbb{V}(Z_0), \qquad h_{S, R}(s, u) := \mathbb{V}\big(\mathbb{E}_{G_R}[Z_0]\big), \qquad g_{S, R}(s, u) := \mathbb{V}\big(\mathbb{E}_{P_S}[Z_0]\big),$$
with past-future interaction variance $I(s, u) = V(s, u) - h_{S, R}(s, u) - g_{S, R}(s, u) \ge 0$. All four functions are uniformly bounded on $I^2 = [a, 2]^2$ (and on $[a, 2+h]^2$). Therefore, simply by telescoping the integral in one variable,
$$\int_{I^2} \big(V(s+h, u) - V(s, u)\big)\, ds\, du = O(h), \qquad \int_{I^2} \big(V(s, u+h) - V(s, u)\big)\, ds\, du = O(h),$$
and the exact same $O(h)$ bound holds for the $s$- and $u$-differences of $h_{S, R}(s, u)$ and $g_{S, R}(s, u)$.

Why does this not contradict $J_h(R, S) \ge c q_R(h)^2 \gg h$ or $J_h(S, R) \asymp h q_S(h)^3 \ll h$? Because adding $L_S$ or $L_R$ changes **both** the conditional variance term *and* the conditioned expectation term!

**Proposition 3 (Exact Variance-Conservation Identities).** *Put $f_0(P_S) = \mathbb{E}_{G_R}[Z_0]$, $g_0(G_R) = \mathbb{E}_{P_S}[Z_0]$, and define the layer-averaged drift fields*
$$\bar\delta_S(P_S) := \mathbb{E}_{L_S, G_R}[Z_S - Z_0], \qquad \bar\delta_R(G_R) := \mathbb{E}_{L_R, P_S}[Z_R - Z_0].$$
*Then identically for every $(s, u) \in I^2$:*
$$\begin{aligned}
g_{S, R}(s, u+h) - g_{S, R}(s, u) &= \Delta_{\leftarrow}^+(h) + \mathbb{V}\big(\bar\delta_R(G_R)\big) + 2\,\mathrm{Cov}\big(g_0(G_R),\, \bar\delta_R(G_R)\big), \tag{2}\\
h_{S, R}(s+h, u) - h_{S, R}(s, u) &= \Delta_{\to}^-(h) + \mathbb{V}\big(\bar\delta_S(P_S)\big) + 2\,\mathrm{Cov}\big(f_0(P_S),\, \bar\delta_S(P_S)\big). \tag{3}
\end{aligned}$$
*Consequently:*
1. *(Exact subdiffusive mean reversion on the $R$-side):* Integrating (2) over $I^2$ yields
   $$2\int_{I^2} \mathrm{Cov}\big(g_0(G_R),\, \bar\delta_R(G_R)\big)\, ds\, du \le -J_h(R, S) + O(h) \le -c\, q_R(h)^2,$$
   and hence by Cauchy–Schwarz (since $\mathbb{V}(g_0) \le C$), $\int_{I^2} \mathbb{V}(\bar\delta_R(G_R))\, ds\, du \ge c'\, q_R(h)^4$.
2. *(Exact fixed-total-time identity on the $S$-side):* At fixed total time $T = 1$, for $a > 0$ small and $h \ll a$, putting $P_S = S_{0, s}$, $G_R^- = R_{s+h, 1}$, $\Phi_S(P_S) = \mathbb{E}_{L_S, G_R^-}[Z(P_S, L_S, G_R^-)]$, and $\Phi_R(P_S) = \mathbb{E}_{L_R, G_R^-}[Z(P_S, L_R, G_R^-)]$:
   $$\int_a^{1-a-h} \Big(\mathbb{V}_{P_S}\big(\Phi_S(P_S)\big) - \mathbb{V}_{P_S}\big(\Phi_R(P_S)\big)\Big)\, ds = \big(h_{S, R}(1-a, a) - h_{S, R}(a, 1-a)\big) h - O\big(h q_S(h)^3\big) \ge c_0 h. \tag{4}$$

*Proof.* Write $\mathbb{E}_{P_S}[Z_R] = g_0(G_R) + \bar\delta_R(G_R) + (\mathbb{E}_{P_S}[Z_R] - \mathbb{E}_{L_R, P_S}[Z_R])$. The last term has conditional mean zero given $G_R$ and is therefore orthogonal in $L^2$ to all functions of $G_R$; taking variances gives (2) since $\mathbb{V}(\mathbb{E}_{P_S}[Z_R]) = g_{S, R}(s, u+h)$. The same orthogonality given $P_S$ gives (3). For (4), note that $h_{S, R}(s+h, 1-s-h) = \mathbb{V}(\mathbb{E}_{G_R^-}[Z_S]) = \mathbb{V}(\Phi_S(P_S)) + \mathbb{E}_{P_S}[\mathbb{V}_{L_S}(\mathbb{E}_{G_R^-}[Z_S])]$, while $h_{S, R}(s, 1-s) = \mathbb{V}(\Phi_R(P_S))$ since $R_{s, 1} = L_R \odot G_R^-$. Integrating over $s \in [a, 1-a-h]$ telescopes to $\int_{1-a-h}^{1-a} h_{S,R}(s, 1-s)\, ds - \int_a^{a+h} h_{S,R}(s, 1-s)\, ds$, which is $\ge c_0 h$ for small $a$ because $h_{S,R}(s, 1-s) \to 0$ as $s \downarrow 0$ and $h_{S,R}(s, 1-s) \to q_S(1)^2 = 1$ as $s \uparrow 1$ (by `Track 268` Eq. (7)). $\square$

### 3.2. Why neither (2) nor (4) produces a contradiction

Both cancellations in Proposition 3 are completely benign and occur in elementary single-law systems:

1. **Why (2) is normal (already present in 1D fBm and pinned endpoints):** For a subdiffusive process $X(u)$ with $\mathbb{V}(X(u)) = u^{2\kappa}$ ($\kappa < 1/2$) and $\mathbb{V}(X(u+h) - X(u)) = h^{2\kappa}$, the identity $\mathbb{V}(X(u+h)) - \mathbb{V}(X(u)) = O(h)$ forces $\mathrm{Cov}(X(u), X(u+h)-X(u)) = -\frac{1}{2} h^{2\kappa} + O(h)$, so the conditional mean drift is $\bar\delta = \mathbb{E}[X(u+h)-X(u) \mid X(u)] \approx -\frac{h^{2\kappa}}{2 u^{2\kappa}} X(u)$, giving $\mathbb{V}(\bar\delta) \asymp h^{4\kappa} = q(h)^4$ and $2\,\mathrm{Cov}(X, \bar\delta) = -q(h)^2$ (matching Cauchy–Schwarz in Proposition 3.1 tightly!). The exact same cancellation occurs in a *single* homogeneous 3D FPP law $D$ near its pinned endpoint $t = 0$, where $v_{\to}(h) \asymp q_D(h)^2 \gg h$ while $q_D(u+h)^2 - q_D(u)^2 = O(h)$.
2. **Why (3) and (4) are normal (hyperuniform variance growth via inf-convolution stretching and nonlinear pumping):** Integrating (3) over $s \in [a, 2]$ at fixed $u$ gives
   $$\int_a^2 \Big(\mathbb{V}\big(\mathbb{E}_{L_S}[f_u(S_{0, s} \odot L_S)]\big) - \mathbb{V}\big(f_u(S_{0, s})\big)\Big)\, ds \ge c_1 h > 0,$$
   even though $\mathbb{E}[\mathbb{V}_{L_S}(f_u(S_{0, s} \odot L_S))] = O(h q_S(h)^3) = o(h)$. A Markov operator $f \mapsto T_h f$ cannot increase variance at a *stationary* measure, but $S_{0, s}$ is **non-stationary** in $s$:
   - *Pure deterministic kinetic stretching ($L_S = K_h$, zero noise, $J_h \equiv 0$):* Let $P_s(x) = \frac{|x|^2}{2s} + B(x/s)$ where $B$ is a smooth stationary Gaussian field on $\mathbb{R}^2$ with covariance $C(x-y) = e^{-|x-y|^2}$, and let $Y \sim \mathcal{N}(0, u I_2)$ be independent of $B$. Under deterministic Hopf–Lax inf-convolution $P_s \odot K_h$, the parabola flattens from $\frac{|x|^2}{2s}$ to $\frac{|y|^2}{2(s+h)}$ and stretches the profile $B(x/s) \mapsto B(y/(s+h))$. Hence $h(s, u) = \mathbb{V}(\mathbb{E}_Y[B(Y/s)]) = \frac{s^2}{s^2 + 2u}$ has $\partial_s h = \frac{4su}{(s^2+2u)^2} > 0$ and $-\partial_u h = \frac{2s^2}{(s^2+2u)^2} > 0$, satisfying (3) and (4) identically with **zero** noise in $L_S$.
   - *Single homogeneous 3D FPP law with smooth averaging (hyperuniformity):* Take a *single* law $D$ with $\kappa < 1/3$ and replace $G_R$ by a deterministic smooth test function $\phi \in C_c^\infty(\mathbb{R}^2)$ with $\int \phi = 1$: set $A_s := \int D_{0, s}(0, y)\phi(y)\, dy$. For large $s = M$, $D_{0, M}(0, \cdot)$ has correlation length $w_D(M) \gg 1$, so $\mathbb{V}(A_M) = q_D(M)^2 - O(1)$ grows at rate $\partial_M \mathbb{V}(A_M) \asymp M^{2\kappa - 1} > 0$. Yet by separated-region spatial independence of $L_D = D_{M, M+h}$, the local increments $(D_{0, M} \odot L_D)(y) - D_{0, M}(y)$ of size $O(q_D(h))$ are independent at separation $\gg w_D(h)$, so
     $$\mathbb{E}_{D_{0, M}}\big[\mathbb{V}_{L_D}(A_{M+h})\big] \asymp q_D(h)^2 w_D(h)^2 = h q_D(h)^3 \ll M^{2\kappa - 1} h.$$
     Thus $\mathbb{V}(\mathbb{E}_{L_D}[A_{M+h}]) - \mathbb{V}(A_M) \asymp +M^{2\kappa - 1} h$ occurs already inside a *single* law $D$: the inf-convolution stretches existing fluctuations and nonlinearly pumps small-scale spatial gradients of $D_{0, M}$ into the macroscopic mode $A_{M+h}$, while the fresh layer adds only the hyperuniform area floor $h q_D(h)^3$.

### 3.3. Global martingale curves $v_{\to}(t)$, $v_{\leftarrow}(t)$, and the interaction $I(t)$

For the fixed composite system $Z = \min(S_{0, s} + R_{s, T})$, the ANOVA identity at cut time $t \in [0, T]$ reads $v_{\to}(t) + v_{\leftarrow}(t) + I(t) = V$. Combining Theorem 1 with rescaling at distance $\tau$ from the junction $s$ yields the complete local profile:
- Forward slope: $v_{\to}'(s - \tau) \asymp q_S(\tau)^3$ and $v_{\to}'(s + \tau) \asymp q_R(\tau)^3$ (a horizontal inflection point at $t = s$; the integral over $[s-h, s]$ gives $h q_S(h)^3$, and over $[s, s+h]$ gives $h q_R(h)^3$).
- Backward slope: $|v_{\leftarrow}'(s - \tau)| \asymp q_S(\tau)^2/\tau$ and $|v_{\leftarrow}'(s + \tau)| \asymp q_R(\tau)^2/\tau$ (an integrable power-law cliff on both sides of $s$, matching the endpoint singularity $v_{\to}(\tau) \asymp q_D(\tau)^2$ of a single homogeneous point-to-point trip $D_{0, 1}(0, 0)$).
- Interaction variance: $I(s) - I(s - \tau) = +\Theta(q_S(\tau)^2)$ and $I(s + \tau) - I(s) = +\Theta(q_R(\tau)^2)$, so $I(t)$ merely increases steeply through $s$ inside $(0, V)$, violating no monotonicity, integrability, or boundedness constraint.

### 3.4. Testing the Lindeberg bridge $Z^{(k)} = \min(S_{0, kh} + R_{kh, 1})$: two instructive sign traps

Splitting $[0, 1]$ into $N = 1/h$ slices and setting $Z^{(k)} = \min_x(S_{0, kh}(0, x) + R_{kh, 1}(x, 0))$ connects $Z^{(0)} = R_{0, 1}(0, 0)$ to $Z^{(N)} = S_{0, 1}(0, 0)$ via $N$ steps that literally swap $L_R \mapsto L_S$ between $P_S = S_{0, kh}$ and $G_R^- = R_{(k+1)h, 1}$. Two tempting mean-telescoping contradictions arise here, and both fail cleanly for exact physical reasons:

1. **Trap 1 (Point-to-line trial on $Z_R - Z_0$).** With $Y_0 = \arg\min(P_S + G_R)$, setting $y = Y_0$ and minimizing over $x$ gives
   $$Z_R - Z_0 \le \min_x\big(P_S(x) - P_S(Y_0) + L_R(x, Y_0)\big).$$
   Because $P_S$ has uniform $C^\beta$ seminorm with $\beta > b_0$, on $|x - Y_0| \le K w_R(h)$ we have $|P_S(x) - P_S(Y_0)| = O(w_R(h)^\beta) = o(q_R(h))$ even for the adversarial minimizer $Y_0$. Thus $\mathbb{E}[Z_R - Z_0] \le \mathbb{E}[\min_x R_{0, h}(x, 0)] + o(q_R(h))$. If the point-to-line mean $\mathbb{E}[\min_x R_{0, h}(x, 0)]$ were $-c_0 q_R(h) < 0$, integrating $m(s, u+h) - m(s, u) = O(h)$ would immediately contradict $\kappa_R < \kappa_S$! **Why it fails:** in minimization (FPP), the point-to-line cost $L(n) = \min_x T((0, 0), (n, x))$ is *subadditive* ($L(m+n) \le L(m) + L'(n)$ by restarting at the minimizer of $L(m)$). By Fekete's lemma, $\mathbb{E}[L(n)] - \mu n \ge 0$, so in the scaling limit $\mathbb{E}[\min_x R_{0, h}(x, 0)] = +c_{\mathrm{p2l}} q_R(h) > 0$ (as in $1+1$D FPP, where $-\mathbb{E}[\mathrm{TW}_1] 2^{-2/3} \approx +0.760 > 0$). The upper bound is $+c_{\mathrm{p2l}} q_R(h) > 0$, completely consistent with $O(h)$. (Notice that the exact same trap would also have hit Riesz($\gamma_1$) vs. Riesz($\gamma_2$) had the sign been negative!)
2. **Trap 2 (Finite-contact-set switching gain on $Z_S - Z_0$).** Conditioning on $G_R$ and restricting to the finite contact set $C_n(B_{G_R}) = \{y_1, \dots, y_K\}$ gives $Z_0 = \min_k A_k$ and $Z_S = \min_k(A_k + \Delta_k)$ with $A_k = P_S(y_k) + G_R(y_k)$ and $\Delta_k = (P_S \odot L_S)(y_k) - P_S(y_k)$. Letting $k_0 = \arg\min_k A_k$,
   $$Z_S - Z_0 = \Delta_{k_0} - W, \qquad W := \max_{k \ne k_0}\big((\Delta_{k_0} - \Delta_k) - (A_k - A_{k_0})\big)_+ \ge 0.$$
   When $K \ge 2$, two points $y_1, y_2$ at distance $O(1)$ have $|A_1 - A_2| \le q_S(h)$ with probability $\asymp q_S(h)$, and on that event $\Delta_1, \Delta_2$ are independent of scale $q_S(h)$, giving $\mathbb{E}[W] \asymp q_S(h)^2 \gg h$. **Why this does not contradict $\mathbb{E}[Z_S - Z_0] = O(h)$:** because $\mathbb{V}(P_S(y_k) + \Delta_k) - \mathbb{V}(P_S(y_k)) = O(h)$ while $\mathbb{V}(\Delta_k) \asymp q_S(h)^2$, each $\Delta_k$ is negatively correlated with $P_S(y_k)$ via $\mathrm{Cov}(P_S(y_k), \Delta_k) = -\frac{1}{2}\mathbb{V}(\Delta_k) + O(h)$. Since $k_0$ selects a site where $P_S(y_{k_0})$ is smaller than $P_S(y_k)$, $\mathbb{E}[\Delta_{k_0}]$ acquires a positive mean-reversion bias $+\mathbb{E}[W] + O(h) \asymp +q_S(h)^2$ that cancels $-W$ to order $O(h)$ (an exact cancellation already visible for two independent 1D fBm's $B_1^H(s), B_2^H(s)$ via $\min(x_1, x_2) = \frac{1}{2}(x_1 + x_2 - |x_1 - x_2|)$).

---

## 4. Sharp Test on $\mathrm{Riesz}(\gamma_1)$ vs. $\mathrm{Riesz}(\gamma_2)$ and the Deeper Wavelet Barrier

We now address Item 4 sharply: what happens when $S = \mathrm{Riesz}(\gamma_S)$ and $R = \mathrm{Riesz}(\gamma_R)$ are two independent white-in-time, spatially Riesz-correlated continuum Gaussian directed polymer metrics in $d_\perp = 2$,
$$\mathbb{E}\big[V_\gamma(t, x) V_\gamma(s, y)\big] = c_\gamma\, \delta(t - s)\, |x - y|^{-\gamma}, \qquad \frac{1}{2} < \gamma_S < \gamma_R < \gamma_c(2) < 2,$$
normalized so $q_\gamma(1) = 1$? Here the Flory scaling relation $w^2 / t = q = t^{1/2} w^{-\gamma/2}$ yields exact scaling exponents
$$\kappa(\gamma) = \frac{2 - \gamma}{4 + \gamma} \in (\kappa_{\mathrm{SR}},\, 1/3), \qquad \kappa_R = \kappa(\gamma_R) < \kappa(\gamma_S) = \kappa_S, \qquad q_\gamma(h)^2 = c'_\gamma\, h\, w_\gamma(h)^{-\gamma}.$$
Crucially, $\mathrm{Riesz}(\gamma_S)$ and $\mathrm{Riesz}(\gamma_R)$ satisfy exact $q=2$ shear, Euclidean geometry, all moments, FKG, independent time layers, time reversal, min-plus composition, and form an *actual continuous curve* $E_j = \mathrm{Riesz}(\gamma_j) \to \mathrm{Riesz}(\gamma_S) = D$ with $\kappa(E_j) < \kappa(D)$. They violate **only** separated-region spatial independence.

**Theorem 4 (Exact Riesz Behavior of $J_h$).** *For $S = \mathrm{Riesz}(\gamma_S)$ with $\gamma_S \in (1/2, \gamma_c(2))$ (understood via any UV-regularized Gaussian kernel $(|x-y|^2 + \epsilon^2)^{-\gamma_S/2}$ as $\epsilon \downarrow 0$):*
1. *(Unconditional failure of `Track 268` Eq. (2) middle line):* For **every** independent continuation law $E$ whose minimizer path $\pi([s, s+h])$ in $Z(P_S, L_S, G_E)$ is tight on $B_M(0)$ (in particular $E = \mathrm{Riesz}(\gamma_R)$ for any $\gamma_R > \gamma_S$),
   $$J_h\big(\mathrm{Riesz}(\gamma_S),\, E\big) \ge c\, h \gg h q_S(h)^3. \tag{5}$$
   In particular, `Track 268` Eq. (4) **holds** for the Riesz continuum, while `Track 268` Eq. (2)'s upper bound $J_h(S, R) \asymp h q_S(h)^3$ **fails**.
2. *(Matching upper bound for $E = \mathrm{Riesz}(\gamma_R)$):* Whenever the independent minimizer trajectories $\pi, \pi'$ of $Z(P_S, L_S, G_R)$ and $Z(P_S, L_S, G'_R)$ have uniformly bounded planar joint density near the diagonal, the Gaussian Poincaré inequality yields $J_h(\mathrm{Riesz}(\gamma_S), \mathrm{Riesz}(\gamma_R)) \asymp h$.
3. *(Persistence of the diagonal and rough-past bounds):* $J_h(D, D) \asymp h$ holds identically (its martingale-telescoping proof in `Track 268` uses no spatial independence). Moreover, conditional on the finite-contact-set property of the rougher Riesz profile $B_R$ against $C^\beta$ prices ($\beta > \alpha_R$), a localized Cameron–Martin shift yields $J_h(\mathrm{Riesz}(\gamma_R), \mathrm{Riesz}(\gamma_S)) \ge c\, q_R(h)^2 \gg h$.

### Proof of Theorem 4

**1. Proof of (5) (5-line Cameron–Martin shift).** Fix a nonnegative bump $\phi \in C_c^\infty(\mathbb{R}^2)$ with $\int \phi = 1$, and define the Gaussian linear functional on the thin layer $[s, s+h]$:
$$W_\phi := \int_s^{s+h} \int_{\mathbb{R}^2} V_{\gamma_S}(t, z)\, \phi(z)\, dz\, dt.$$
Since $\gamma_S < 2 = d_\perp$, its variance is finite and UV-cutoff-independent:
$$\mathbb{V}(W_\phi) = c_{\gamma_S} h \iint_{\mathbb{R}^2 \times \mathbb{R}^2} \phi(z)\phi(z')|z - z'|^{-\gamma_S}\, dz\, dz' = C_{\phi, \gamma_S}\, h.$$
Its Cameron–Martin shift direction is the smooth strictly positive potential $\psi(x) := c_{\gamma_S}\int_{\mathbb{R}^2} |x - z|^{-\gamma_S}\phi(z)\, dz$, which satisfies $\psi \ge 0$ everywhere and $\psi(x) \ge c_M > 0$ for all $x \in B_M(0)$. Under the deterministic shift $V_{\gamma_S}(t, x) \mapsto V_{\gamma_S}(t, x) - \lambda \psi(x)$ on $[s, s+h]$ ($\lambda > 0$), no path cost increases, while on the event $\mathcal{E}_M = \{\pi([s, s+h]) \subset B_M(0)\}$ the minimizing path cost drops by at least $\lambda c_M h$:
$$Z(V) - Z(V - \lambda \psi) \ge \lambda c_M h\, \mathbf{1}_{\mathcal{E}_M}.$$
Taking $\mathbb{E}_{G_E}$ and $\mathbb{E}_{L_S}$ and applying the Cameron–Martin density $e^{-\lambda W_\phi - \frac{\lambda^2}{2}\mathbb{V}(W_\phi)}$ gives
$$\mathbb{E}_{L_S}\Big[F(P_S, L_S)\big(1 - e^{-\lambda W_\phi - \frac{\lambda^2}{2}\mathbb{V}(W_\phi)}\big)\Big] \ge \lambda c_M h\, \mathbb{P}_{L_S, G_E}(\mathcal{E}_M \mid P_S).$$
Dividing by $\lambda > 0$ and letting $\lambda \downarrow 0$ yields $\mathrm{Cov}_{L_S}(F(P_S, L_S), W_\phi) \ge c_M h\, \mathbb{P}(\mathcal{E}_M \mid P_S)$. By Cauchy–Schwarz,
$$\mathbb{V}_{L_S}\big(F(P_S, L_S)\big) \ge \frac{\mathrm{Cov}_{L_S}(F, W_\phi)^2}{\mathbb{V}(W_\phi)} \ge \frac{c_M^2}{C_{\phi, \gamma_S}}\, h\, \mathbb{P}(\mathcal{E}_M \mid P_S)^2.$$
Taking $\mathbb{E}_{P_S}$ and integrating over $I^2$ (with $M$ large enough that $\mathbb{P}(\mathcal{E}_M) \ge 1/2$) proves (5).

**2. Upper bound via Gaussian Poincaré.** For $F(V) = \mathbb{E}_{G_R}[Z(P_S, V, G_R)]$, the Fréchet derivative with respect to $V$ is the quenched occupation measure $\rho(t, dx) = \mathbb{E}_{G_R}[\delta_{\pi(t)}(dx)]$. The Gaussian Poincaré inequality for white-in-time Gaussian noise with spatial covariance $c_{\gamma_S}|x-y|^{-\gamma_S}$ gives
$$\mathbb{V}_{L_S}(F) \le c_{\gamma_S} \int_s^{s+h} \mathbb{E}_{L_S, G_R, G'_R}\big[|\pi(t) - \pi'(t)|^{-\gamma_S}\big]\, dt = O(h),$$
since $|x - y|^{-\gamma_S}$ is locally integrable on $\mathbb{R}^2$ ($\gamma_S < 2$).

**3. Localized Cameron–Martin bound for $J_h(\mathrm{Riesz}(\gamma_R), \mathrm{Riesz}(\gamma_S))$.** Given $P_R$ with finite contact set $C_{N_0}(B_{P_R})$ of size $\le N_1$, select a site $y_*(P_R) \in C_{N_0}(B_{P_R})$ that captures probability $\ge c/N_1$ of the geodesic staying in $B_{K w_R(h)}(y_*)$ during $[s, s+h]$. Apply the same Cameron–Martin shift with $\phi_*(z) = w_R(h)^{-2}\phi((z - y_*)/w_R(h))$. Then $\mathbb{V}(W_{\phi_*}) = C h w_R(h)^{-\gamma_R} \asymp q_R(h)^2$ and $\psi_*(x) \ge c_K w_R(h)^{-\gamma_R}$ on $B_{K w_R(h)}(y_*)$, so $\mathrm{Cov}_{L_R}(F, W_{\phi_*}) \ge c' h w_R(h)^{-\gamma_R}/N_1 \asymp q_R(h)^2 / N_1$. Cauchy–Schwarz gives $\mathbb{V}_{L_R}(F) \ge c'' q_R(h)^2 / N_1^2$. $\square$

### What Riesz rules out—and the sharper barrier *with* spatial independence

Theorem 4 delivers a razor-sharp diagnostic:
- **Any putative contradiction that uses only $J_h(D, D) \asymp h$ and the backward cliff $J_h(R, S) \ge c q_R(h)^2 \gg h$ (ignoring the vanishing forward slope $J_h(S, R) \asymp h q_S(h)^3 \ll h$) MUST fail on $\mathrm{Riesz}(\gamma_1)$ vs. $\mathrm{Riesz}(\gamma_2)$.**
- **Conversely, `Track 268` Eq. (2)'s vanishing forward slope $J_h(S, R) \asymp h q_S(h)^3$ already injects separated-region spatial independence of $S$ and therefore already escapes Riesz.**

Why, then, does `Track 268` Eq. (2)–(3) *still* not yield a contradiction even with $J_h(S, R) \asymp h q_S(h)^3$ in hand? Because there is a **second, sharper counterexample class** that *does* satisfy separated-region spatial independence of thin layers and *all* of `Track 268` Eq. (2)–(3):

- **Benchmark 2 (Compactly supported multiscale wavelet profiles $B_H$ + spatially independent thin layers).** On $\mathbb{R}^2$, consider the Gaussian random field
  $$B_H(x) := \sum_{k=0}^\infty 2^{-k H} \sum_{j \in \mathbb{Z}^2} \xi_{k, j}\, \psi(2^k x - j), \qquad \xi_{k, j} \text{ i.i.d. } \mathcal{N}(0, 1),\quad \psi \in C_c^\infty(B_1(0)),$$
  with Hölder roughness $H \in (0, 1/2)$. Take $D = B_{H_S}$ and a sequence $E_j = B_{H_j}$ with $H_j \uparrow H_S$ ($H_j < H_S$), coupled with thin layers $L_S, L_R$ that are strictly independent at separation $\gg w(h)$ and have fluctuation scale $q(h) = w(h)^H$. (In $1$D, the exact same phenomenon occurs for standard Brownian motion $X = B_{1/2}$ vs. fBm $Z_j = B_{1/2 - 1/j} \to B_{1/2}$.) Then:
  1. $E_j \to D$ in $C(K)$ with all moments on every compact $K$.
  2. At $E = D$ (matched roughness $H_S$), two copies $P + G$ and $P + G'$ have scale-invariant correlation $\rho = 1/2$ at every scale $r$, so their argmin collision probability is fractal, $\mathbb{P}(|Y - Y'| \le r) \asymp r^{d_2(H_S)}$ with $d_2(H_S) < d_\perp$ (in 1D Brownian motion, the cone-angle exponent for $\rho = 1/2$ is $\frac{\pi}{2(2\pi/3)} = \frac{3}{4}$ on each side, giving $\frac{1}{r}(r^{3/4})^2 = r^{1/2}$ and $q(h)^2 w(h)^{1/2} = h^{2/3} h^{1/3} = h$!).
  3. For every finite $j$ ($H_j < H_S$), at scales $r \ll r_j \sim e^{-C/(H_S - H_j)}$ the rougher field $E_j$ dominates $D$: $C_n(B_{H_j})$ is finite with all moments, $\mathbb{P}(|Y(P_D, G_{E_j}) - Y'(P_D, G'_{E_j})| \le w_D(h)) \asymp r_j^{d_2 - 2} w_D(h)^2$, and $\mathbb{P}(|Y(P_{E_j}, G_D) - Y'(P_{E_j}, G'_D)| \le w_{E_j}(h)) \asymp r_j^{d_2}$.

### Exact crossover scaling for $E_j \to D$ in $\mathcal{R}$

Applying the exact same two-scale cascade to `Track 268` Eq. (3) when $E_j \to D$ in $\mathcal{R}$ with orbit-separation scale $h_j \downarrow 0$ (so $q_{E_j}(h_j) \approx q_D(h_j)$ and $r_j := w_D(h_j)$):
- Above scale $h_j$ ($h \ge h_j$): $E_j \approx D$, so $J_h(D, E_j) \asymp h$ and $J_h(E_j, D) \asymp h$.
- Below scale $h_j$ ($h \le h_j$): down to spatial scale $r_j$, $P$ and $G$ behave like matched $D \odot D$ (collision probability $\approx h_j / q_D(h_j)^2$); below $r_j$, the rough/smooth asymmetry splits the conditional collision factor into $(w_D(h)/r_j)^2$ vs. $1$, giving:
  $$J_h(D, E_j) \;\approx\; \underbrace{\frac{1}{q_D(h_j)^3}}_{C_j \to \infty}\, h q_D(h)^3 \;=\; h_j \left(\frac{h}{h_j}\right)\left(\frac{q_D(h)}{q_D(h_j)}\right)^3, \qquad J_h(E_j, D) \;\approx\; \underbrace{\frac{h_j}{q_D(h_j)^2}}_{c_j \to 0}\, q_{E_j}(h)^2 \;=\; h_j \left(\frac{q_{E_j}(h)}{q_D(h_j)}\right)^2.$$
At $h = h_j$, **both** curves match $J_{h_j}(D, D) \asymp h_j$ continuously without any jump, and $J_h(E_j, D) \le h_j \ll 1$ remains strictly bounded by the total variance for all $h \le h_j$. Continuity of $J_h(\cdot, \cdot)$ at fixed $h$ places no obstruction whatsoever on $h_j \downarrow 0$.

---

## 5. Quenched Exit-Measure Reformulation of Eq. (4) and the Exact Missing Input

Dividing `Track 268` Eq. (13) by $h q_D(h)^3 = q_D(h)^2 w_D(h)^2$ exposes the exact geometric meaning of `Track 268` Eq. (4):

**Proposition 5 (Quenched Exit-Measure Criterion).** *For any pair $(D, E)$ and $h > 0$, let $\{Q_i\}$ be a tiling of $\mathbb{R}^2$ by squares of side $r = w_D(h)$, and let $p_i(P_D; E) = \mathbb{P}_{G_E}(\mathcal{G}_{s,u} \cap \{Y(P_D, G_E) \in Q_i\} \mid P_D)$ be the good quenched exit weights of `Track 268` Eq. (13). Then*
$$\frac{J_h(D, E)}{h q_D(h)^3} \ge c \int_{I^2} \frac{1}{w_D(h)^2}\, \mathbb{E}_{P_D}\Big[\sum_i p_i(P_D; E)^2\Big]\, ds\, du. \tag{6}$$
*In particular, `Track 268` Eq. (4) holds for $(D, E)$ whenever the quenched good exit measure $\mu_{P_D, E}^{\mathrm{good}}(dy) = \mathbb{P}_{G_E}(\mathcal{G} \cap \{Y \in dy\} \mid P_D)$ fails to have finite expected squared $L^2(dy)$ density, i.e., whenever $\limsup_{r \downarrow 0} r^{-2} \mathbb{E}_{P_D}[\sum_{|Q_i|=r^2} \mu_{P_D, E}^{\mathrm{good}}(Q_i)^2] = \infty$ (for instance, if $\mu_{P_D, E}$ has a nontrivial singular component relative to planar Lebesgue measure).*

This unifies all three lines of `Track 268` Eq. (2) into a single trichotomy—and exposes why fixed-cut duality cannot close Eq. (4):

| Pair $(D, E)$ | Quenched exit measure $\mu_{P_D, E}$ | Correlation dim. $d_2$ | Collision prob. at $w_D(h)$ | $J_h(D, E)$ | Single-law analogue for $D$ |
|---|---|---|---|---|---|
| $D = S, E = R$ | Bounded planar density $O(1)$ | $d_2 = 2$ | $\asymp w_S(h)^2$ | $\asymp h q_S(h)^3$ | Smooth average $\int P(y)\phi(y)\, dy$ |
| $D = E$ | Fractal/singular measure | $d_2 \approx 2 - 3\alpha_D < 2$ | $\lesssim h / q_D(h)^2$ | $\asymp h$ | Matched continuation $D_{s+h, T}$ |
| $D = R, E = S$ | Purely atomic on $C(B_{P_R})$ | $d_2 = 0$ | $\asymp 1$ | $\asymp q_R(h)^2$ | Pinned point $\delta_0$ |

**What genuinely must enter to prove `Track 268` Eq. (4).**
1. **Separated-region spatial independence is necessary** (Theorem 4: without it, $\mathrm{Riesz}(\gamma_1)$ vs. $\mathrm{Riesz}(\gamma_2)$ is a continuum of genuine directed metrics with distinct exponents and $J_h(S, R) \asymp h$).
2. **Fixed-junction duality, ANOVA/Efron–Stein/Cauchy–Schwarz, total-variance conservation, and static profile continuity $E_j \to D$ are provably insufficient** (Theorem 1, Proposition 2, Proposition 3, Benchmark 2: all of `Track 268` Eq. (2)–(3) and the full $2\times 2$ junction matrix are realized without contradiction by static spatially-independent multiscale profiles with crossover scales $h_j \downarrow 0$).
3. Therefore, any proof of `Track 268` Eq. (4) (or $\kappa_- = \kappa_+$) must inject an input **absent from Benchmark 2**: either
   - **(a) Multi-scale min-plus semigroup rigidity** showing that two genuine time-homogeneous $2+1$D directed metrics with separated-region spatial independence, exact $q=2$ shear, and all moments cannot have distinct exponents (or cannot accumulate at a recurrent law $D$ with arbitrarily small separation scale $h_j \downarrow 0$, i.e. ruling out a non-hyperbolic / zero-Lyapunov-exponent bifurcation of the renormalization flow $X^{-m}$ at $D$), **or**
   - **(b) Same-model microscopic coupling** directly exploiting that $D$ and $E_j$ arise as rescalings of the *same* underlying microscopic 3D FPP edge-weight law (something `Track 268` used only to extract chain transitivity and $E_j \to D$, after which the same-model link was forgotten).

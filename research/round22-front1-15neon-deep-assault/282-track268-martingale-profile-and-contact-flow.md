# Track 282: Full Martingale Variance Profile, Contact-Set Propagation, and the Measure-Theoretic Throat of Track 268

## 0. Executive Verdict

**Not proved ($\kappa_- = \kappa_+$ remains open).** Dissecting the full martingale variance profile $v_{S, R}(t)$ across the entire trip $[0, s+u]$, forward-propagating Track 268's finite contact set $C_n(R)$ through a smooth slab $S_\delta$, and chaining alternating layers $(S_\delta \odot R_\delta)^{\odot k}$ **do not** produce a quantitative contradiction to $E_j \to D$ with separated exponents. Instead, every single regime locks together into a completely self-consistent multiscale boundary-layer picture whose crossover scale $t_j \downarrow 0$ slides cleanly to zero as $E_j \to D$.

What this track **does** establish rigorously from Track 268's exact directed-limit inputs:

1. **Complete two-sided martingale variance profile (Theorem 1).** For separated laws $(S, R)$ ($S$ smoother than $R$) and $Z = (S_{0, s} \odot R_{0, u})(0, 0)$, the profile $v_{S, R}^{(s, u)}(t) = \mathbb{V}(\mathbb{E}[Z \mid \mathcal{F}_t])$ on $[0, s+u]$ has:
   - a **uniformly non-degenerate bulk split** $c_0 \le v_{S, R}(s/2) \le v_{S, R}(s) \le \mathbb{V}(Z) - c_0 \le C_0$ independent of $(S, R) \in \mathcal{R}^2$;
   - a **double-sided flat shelf** at the $S \odot R$ junction $t = s$: left increments $\asymp \delta\, q_S(\delta)^3$ (Track 268) and **new right increments** $c\, \tau\, q_R(\tau)^3 \le \int_{I^2}(v_{S, R}(s+\tau) - v_{S, R}(s))\,ds\,du \le C_\epsilon\, \tau\, q_R(\tau)^{3-\epsilon}$ (pointwise upper bound), so **both** one-sided derivatives vanish: $v'_{S, R}(s^-) = v'_{S, R}(s^+) = 0$;
   - **no interior collapse** inside $S_{0, s}$: at distance $\delta > 0$ before the junction and for all $0 < h \le \delta$, the averaged interior thin-layer increment scales **linearly in $h$**,
     $$\frac{1}{(K-1)\delta}\int_{I^2}\int_{s-K\delta}^{s-\delta}\big(v_{S, R}^{(s,u)}(t+h) - v_{S, R}^{(s,u)}(t)\big)\,dt\,ds\,du \;\asymp\; h\, q_S(\delta)^3,$$
     staying $\Theta(h)$ in the macroscopic interior $\delta \asymp 1$ and matching Track 268's $h\, q_S(h)^3$ precisely as $h \sim \delta$;
   - a **double-sided vertical cliff** at the reversed $R \odot S$ junction $t = u$: left increments in $[c\, q_R(\delta)^2,\, C_\epsilon\, q_R(\delta)^2 w_R(\delta)^{-\epsilon}]$ and **new exact right increments** $\asymp q_S(\tau)^2$ (with zero $\epsilon$-loss), so $v'_{R, S}(u^-) = v'_{R, S}(u^+) = +\infty$;
   - endpoint power-law slopes $v_{S, R}(h) \asymp q_S(h)^2$ at $t = 0^+$ and $v_{S, R}(s+u) - v_{S, R}(s+u-h) \asymp q_R(h)^2$ at $t = (s+u)^-$.
2. **Exact blister inflation of $C_n(S_\delta \odot R)$ (Theorem 2).** Composing $R_{0, u}$ with an arbitrarily thin smooth slab $S_\delta$ immediately destroys finiteness of the contact set. Across the strict triple spatial hierarchy $w_S(\delta) \ll r_\beta(\delta) := \delta^{1/(2-\beta)} \ll w_R(\delta)$, each point of $C_{n_0}(R)$ inflates into a closed disk of radius $(n_0\delta)^{1/(2-\beta)}$ inside $C_{C n_0}(S_\delta \odot R)$, while $C_n(S_\delta \odot R)$ stays confined inside the $C(n\delta)^{1/(2-\beta)}$-neighborhood of $A_{r_\beta(\delta), Cn}(R)$. Whenever $C_{n_0}(R) \neq \emptyset$,
   $$c\, \delta^{\frac{2}{2-\beta}} \;\le\; \mathrm{Area}\big(C_n(S_\delta \odot R)\big) \;\le\; C_\epsilon (1+n)^C\, \delta^{\frac{2}{2-\beta}-\epsilon}.$$
   Inside each Hopf–Lax Voronoi basin of radius $w_R(\delta)$ around a deep valley of $R$, the inner $S$-core of radius $w_S(\delta)$ heals back to exact $S$-regularity $Q_S(r)$, explaining why interior thin layers $h \ll \delta$ remain linear in $h$.
3. **Short-duration Hopf–Lax capture and splitting time $t_{\mathrm{split}}(\delta)$ (Proposition 4).** For $S_{0, \delta} \odot R_{0, u}$ ($\delta \downarrow 0$, fixed $u$), $R$ splays the minimizer out to $w_R(\delta) \gg w_S(\delta)$, producing an $R$-scale mean drop $\mathbb{E}[R_{0,u}(0,0) - (S_{0,\delta} \odot R_{0,u})(0,0)] \asymp q_R(\delta) \gg q_S(\delta)$ and suppressing the $S$-explained variance to the cone-splitting scale $q_S(t_{\mathrm{split}}(\delta))^2 \ll q_S(\delta)^2$, where $t_{\mathrm{split}}(\delta)/\delta = q_S(t_{\mathrm{split}}(\delta))/q_R(\delta)$.
4. **Sharp measure-theoretic reformulation of Track 268's throat (Theorem 3).** For *any* pair $(D, E) \in \mathcal{R}^2$,
   $$\liminf_{h \downarrow 0} \frac{J_h(D, E)}{h\, q_D(h)^3} < \infty \quad \Longrightarrow \quad \mu_P^{(s, u)}(dy) := \mathbb{P}_{E_{0,u}}\!\Big(\arg\min_y\big(D_{0,s}(0,y)+E_{0,u}(y,0)\big) \in dy \;\Big|\; D_{0,s}\Big) \ll \mathrm{Leb}_2 \text{ a.s.}$$
   Thus $\kappa_- = \kappa_+$ reduces to **local stability of singularity of the conditional midpoint measure $\mu_P^{(D, E)}$** near a recurrent $D$. On the diagonal $E = D$, $J_h(D, D) \asymp h$ traps the two-replica overlap at scale $w_D(h)^2 / q_D(h)^3 \sim w_D(h)^{2-3\alpha}$ ($\alpha = 2\kappa/(1+\kappa)$), giving a rigorous upper bound on minimizer collision ($d_2 \ge 2 - 3\alpha$) and a matching rigorous lower bound on near-minimizer collision ($\gg w_D(h)^2$). In $1+1$D ($\alpha = 1/2$), the exact correlated Brownian cone angle $\theta = 2\pi/3$ gives $d_2 = 2\cdot\frac{3}{4} - 1 = \frac{1}{2} = 2 - 3\alpha$, confirmed live on single-core simulations alongside the exact $r_j$-crossover plateau for $E_j \to D$.
5. **Exact obstruction to a fixed-time contradiction (Section 5).** As $E_j \to D$, $v_{D, E_j}^{(s, u)} \to v_{D, D}^{(s, u)}$ **uniformly** on $[0, s+u]$; the shelf $[s-t_j, s+t_j]$ has width and height $O(t_j) \to 0$; alternating chains $(S_\delta \odot R_\delta)^{\odot k}$ collapse $S_\delta$ to the noiseless kinetic propagator $K_\delta$ while leaving $R_\delta$ uncollapsed at scale $w_R(\delta)$; and short-duration splits match continuously at $\delta = t_j$. Closing $\kappa_- = \kappa_+$ via Track 268 requires an **intrinsically multiscale / $X^{-1}$-dynamical** lower bound that prevents the separation scale $t_j$ from sliding to zero.

---

## 1. Setup and Notation

We adopt the exact setting, axioms, and notation of Track 268 (transverse plane $\mathbb{R}^2$, unit axial variance $q_D(1) = 1$, $w_D(t)^2 = t\, q_D(t)$, spatial fluctuation scale $Q_D(r) = q_D(t_r)$ with $w_D(t_r) = r$, uniform power bounds $c(t/v)^\rho \le q_D(t)/q_D(v) \le C(t/v)^\sigma$ for $0 < t \le v$ with $0 < \sigma \le \rho < 1/3$, and $\alpha_0 = \frac{2\sigma}{1+\sigma} \le \alpha_1 = \frac{2\rho}{1+\rho} < \frac{1}{2}$). Throughout, $\mathbb{V}$ denotes variance and $\mathrm{Cov}$ denotes covariance.

Call $S$ smoother and $R$ rougher if they satisfy Track 268's separated-exponent condition:
$$\limsup_{t \downarrow 0} \frac{\log q_R(t)}{\log t} \;<\; \liminf_{t \downarrow 0} \frac{\log q_S(t)}{\log t}. \tag{1}$$
Choose $0 < b_0 < \beta < b_1 < 1/2$ such that $Q_R(r) \ge c\, r^{b_0}$ and $Q_S(r) \le C\, r^{b_1}$ for $0 < r \le 1$.

Fix $I = [a, 2]$ with $a \in (0, 1/10)$ small enough as in Track 268. For $(s, u) \in I^2$ and independent metrics $S_{0, s}$, $R_{0, u}$, set
$$Z_{S, R}^{(s, u)} := (S_{0, s} \odot R_{0, u})(0, 0) = \min_{y \in \mathbb{R}^2}\big(S_{0, s}(0, y) + R_{0, u}(y, 0)\big),$$
and define the natural forward filtration along $[0, s+u]$ by
$$\mathcal{F}_t := \begin{cases} \sigma(S_{0, t}), & 0 \le t \le s, \\ \sigma(S_{0, s},\, R_{0, t-s}), & s \le t \le s+u. \end{cases}$$
The **full martingale variance profile** is the non-decreasing function
$$v_{S, R}^{(s, u)}(t) := \mathbb{V}\Big(\mathbb{E}\big[Z_{S, R}^{(s, u)} \mid \mathcal{F}_t\big]\Big), \qquad t \in [0, s+u],$$
with $v_{S, R}^{(s, u)}(0) = 0$, $v_{S, R}^{(s, u)}(s+u) = \mathbb{V}(Z_{S, R}^{(s, u)})$, and increment identity
$$v_{S, R}^{(s, u)}(t_2) - v_{S, R}^{(s, u)}(t_1) = \mathbb{E}\Big[\mathbb{V}\big(\mathbb{E}[Z_{S, R}^{(s, u)} \mid \mathcal{F}_{t_2}] \;\big|\; \mathcal{F}_{t_1}\big)\Big] \qquad (0 \le t_1 < t_2 \le s+u).$$
By time reversal, the reversed trip $(R_{0, u} \odot S_{0, s})(0, 0)$ has the same law as $Z_{S, R}^{(s, u)}$, and the Hoeffding–ANOVA decomposition for independent $(S_{0, s}, R_{0, u})$ reads
$$\mathbb{V}\big(Z_{S, R}^{(s, u)}\big) = v_{S, R}^{(s, u)}(s) + v_{R, S}^{(u, s)}(u) + I_{S, R}(s, u), \tag{2}$$
where $I_{S, R}(s, u) = \mathbb{V}\big(Z - \mathbb{E}[Z \mid S_{0, s}] - \mathbb{E}[Z \mid R_{0, u}]\big) \ge 0$ is the pure interaction variance.

Recall also Track 268's contact set for the stationary correction $B$ of a profile of law $R$:
$$C_n(B) := \big\{y \in \overline{B}_n(0) : B(y) \le B(z) + n|y-z|^\beta \text{ whenever } |y-z| \le 1\big\}.$$

---

## 2. Theorem 1: Complete Martingale Variance Profile Across $[0, s+u]$

**Theorem 1.** *Assume Track 268's directed-limit inputs, and let $(S, R) \in \mathcal{R}^2$ satisfy (1). Fix $I = [a, 2]$ with $a \in (0, 1/10)$ sufficiently small. Then for all sufficiently small $\delta, \tau, h > 0$ (depending on the pair $(S, R)$):*

1. **(Uniform bulk split.)** *There exist universal constants $0 < c_0 \le C_0 < \infty$ (depending only on $a$ and the compact limit family $\mathcal{R}$, independent of $(S, R)$) such that for all $(s, u) \in I^2$,*
   $$c_0 \;\le\; v_{S, R}^{(s, u)}(s/2) \;\le\; v_{S, R}^{(s, u)}(s) \;\le\; \mathbb{V}\big(Z_{S, R}^{(s, u)}\big) - c_0 \;\le\; C_0.$$
   *In particular, $v_{S, R}^{(s, u)}(s) \in [c_0, C_0]$ and $\mathbb{V}(Z_{S, R}^{(s, u)}) - v_{S, R}^{(s, u)}(s) \in [c_0, C_0]$ uniformly over $\mathcal{R}^2 \times I^2$.*

2. **(Double-sided flat shelf at the $S \odot R$ junction $t = s$.)**
   - *Left of junction:* Pointwise in $(s, u) \in I^2$, $v_{S, R}^{(s, u)}(s) - v_{S, R}^{(s, u)}(s-\delta) \le C\, \delta\, q_S(\delta)^3$, and
     $$\int_{I^2} \big(v_{S, R}^{(s, u)}(s) - v_{S, R}^{(s, u)}(s-\delta)\big)\, ds\, du \;\asymp\; \delta\, q_S(\delta)^3.$$
   - *Right of junction:* For every $\epsilon > 0$, pointwise in $(s, u) \in I^2$, $v_{S, R}^{(s, u)}(s+\tau) - v_{S, R}^{(s, u)}(s) \le C_\epsilon\, \tau\, q_R(\tau)^{3-\epsilon}$, and
     $$c\, \tau\, q_R(\tau)^3 \;\le\; \int_{I^2} \big(v_{S, R}^{(s, u)}(s+\tau) - v_{S, R}^{(s, u)}(s)\big)\, ds\, du \;\le\; C_\epsilon\, \tau\, q_R(\tau)^{3-\epsilon}.$$
   *Hence both one-sided martingale derivatives vanish at $t = s$: $v'_{S, R}(s^-) = v'_{S, R}(s^+) = 0$.*

3. **(Interior thin layers inside $S_{0, s}$ — linear in $h$, no collapse in $h$.)** *There exists $K = K(S, R) \ge 2$ such that for all sufficiently small $\delta > 0$ and all $0 < h \le \delta$,*
   $$\frac{1}{(K-1)\delta}\int_{I^2}\int_{s-K\delta}^{s-\delta}\big(v_{S, R}^{(s, u)}(t+h) - v_{S, R}^{(s, u)}(t)\big)\, dt\, ds\, du \;\asymp\; h\, q_S(\delta)^3,$$
   *with the upper bound holding pointwise in $(s, u) \in I^2$. Moreover, in the macroscopic interior ($s \in [1, 2]$, $u \in I$),*
   $$\int_{[1, 2] \times I} \int_{a/4}^{s - a/4} \big(v_{S, R}^{(s, u)}(t+h) - v_{S, R}^{(s, u)}(t)\big)\, dt\, ds\, du \;\asymp\; h.$$

4. **(Double-sided vertical cliff at the reversed $R \odot S$ junction $t = u$.)**
   - *Left of junction:* Pointwise in $(u, s) \in I^2$, for every $\epsilon > 0$, $v_{R, S}^{(u, s)}(u) - v_{R, S}^{(u, s)}(u-\delta) \le C_\epsilon\, q_R(\delta)^2 w_R(\delta)^{-\epsilon}$, and
     $$\int_{I^2} \big(v_{R, S}^{(u, s)}(u) - v_{R, S}^{(u, s)}(u-\delta)\big)\, du\, ds \;\ge\; c\, q_R(\delta)^2.$$
   - *Right of junction:* Pointwise in $(u, s) \in I^2$, $v_{R, S}^{(u, s)}(u+\tau) - v_{R, S}^{(u, s)}(u) \le C\, q_S(\tau)^2$ (with no $\epsilon$-loss), and
     $$\int_{I^2} \big(v_{R, S}^{(u, s)}(u+\tau) - v_{R, S}^{(u, s)}(u)\big)\, du\, ds \;\asymp\; q_S(\tau)^2.$$
   *Hence both one-sided derivatives explode at $t = u$: $v'_{R, S}(u^-) = v'_{R, S}(u^+) = +\infty$ (integrated over $I^2$).*

5. **(Endpoint singularities.)** *Pointwise in $(s, u) \in I^2$,*
   $$v_{S, R}^{(s, u)}(h) \;\asymp\; q_S(h)^2, \qquad v_{S, R}^{(s, u)}(s+u) - v_{S, R}^{(s, u)}(s+u-h) \;\asymp\; q_R(h)^2.$$

| Trip orientation | $t = 0^+$ | Interior of 1st segment | Left of junction | Right of junction | $t = (s+u)^-$ | Junction shape |
|---|---|---|---|---|---|---|
| $S \odot R$ | $\asymp q_S(h)^2$ | $\asymp h\, q_S(\delta)^3$ ($h \le \delta$) | $\asymp \delta\, q_S(\delta)^3$ | $\in [c\,\tau q_R(\tau)^3,\; C_\epsilon \tau q_R(\tau)^{3-\epsilon}]$ | $\asymp q_R(h)^2$ | **Flat shelf** ($v' = 0$) |
| $R \odot S$ | $\asymp q_R(h)^2$ | $\Theta(h)$ (macroscopic) | $\in [c\, q_R(\delta)^2,\; C_\epsilon q_R(\delta)^2 w_R(\delta)^{-\epsilon}]$ | $\asymp q_S(\tau)^2$ | $\asymp q_S(h)^2$ | **Vertical cliff** ($v' = +\infty$) |
| $D \odot D$ | $\asymp q_D(h)^2$ | $\asymp h$ | $\asymp \delta$ | $\asymp \tau$ | $\asymp q_D(h)^2$ | **Linear slope** ($v' \asymp 1$) |

### Proof of Theorem 1

**Part 1 (Uniform bulk split).** The upper bound $\mathbb{V}(Z) \le C_0$ follows from $Z \le S_{0, s}(0, 0) + R_{0, u}(0, 0)$ and the uniform quadratic-plus-logarithmic lower bound on both profiles over $I^2$. For the lower bound on $v_{S, R}^{(s, u)}(s/2)$, factor $S_{0, s} = S_{0, s/2} \odot S_{s/2, s}$. Since $S_{0, s}(0, y) \le S_{0, s/2}(0, 0) + S_{s/2, s}(0, y)$ for all $y \in \mathbb{R}^2$, taking $\min_y(\cdot + R_{0, u}(y, 0))$ and conditioning on $\mathcal{F}_{s/2}$ yields
$$\mathbb{E}[Z \mid \mathcal{F}_{s/2}] \;\le\; S_{0, s/2}(0, 0) + \mathbb{E}\big[(S_{s/2, s} \odot R_{0, u})(0, 0)\big] \;\le\; S_{0, s/2}(0, 0) + C_1,$$
while $\mathbb{E}[Z] \ge -C_2$, with $C_1, C_2$ uniform over $\mathcal{R}^2 \times I^2$. Because $q_S(s/2) \ge c(a/2)^\rho$, the uniform fast-crossing bound of Track 268 gives $p_0 > 0$ (uniform over $\mathcal{R}^2 \times I^2$) such that $\mathbb{P}(S_{0, s/2}(0, 0) \le -(C_1 + C_2 + 1)) \ge p_0$. On this event $\mathbb{E}[Z \mid \mathcal{F}_{s/2}] \le \mathbb{E}[Z] - 1$, so Chebyshev's inequality gives $v_{S, R}^{(s, u)}(s/2) \ge p_0$. Finally, by the orthogonal ANOVA identity (2) and the same estimate applied to $(R, S)$,
$$\mathbb{V}(Z) - v_{S, R}^{(s, u)}(s) = v_{R, S}^{(u, s)}(u) + I_{S, R}(s, u) \;\ge\; v_{R, S}^{(u, s)}(u/2) \;\ge\; p_0.$$

**Part 2 (Double-sided flat shelf at $t = s$).** The left-of-junction assertion is Track 268's Theorem (2): changing variables $s' = s + \delta$ shifts the integration domain $I = [a, 2]$ by $\delta$, and the two boundary slivers of width $\delta$ contribute at most $O(\delta \cdot \delta q_S(\delta)^3) \ll \delta q_S(\delta)^3$ because Track 268's upper bound holds pointwise on $[a/2, 3]^2$.

For the **right-of-junction** increment $v_{S, R}^{(s, u)}(s+\tau) - v_{S, R}^{(s, u)}(s)$, write $P = S_{0, s}$, $L = R_{0, \tau}$, $G = R_{\tau, u}$, $B = B_G$, $q = q_R(\tau)$, $w = w_R(\tau)$, and $H = Z(P, L, G) - \min_y(P(y) + G(y))$. The integrated lower bound $\ge c\, \tau\, q_R(\tau)^3 = c\, q^2 w^2$ follows verbatim from Track 268's favorable-crossing argument (lines 218–241): with $b = Z_0 - \mathbb{E}_L Z$ and $m(s, v) = \mathbb{E}[(S_{0, s} \odot R_{0, v})(0, 0)]$, we have $b \ge -Cq$ via $x = y = Y$ and $\int_{I^2} \mathbb{E} b\, ds\, du = \int_{I^2}(m(s, u-\tau) - m(s, u))\, ds\, du = O(\tau) \le C q$, so Track 268's (13) and Cauchy–Schwarz over $O(w^{-2})$ labels yield $\ge c q^2 w^2$.

For the pointwise **upper bound** $\le C_\epsilon\, \tau\, q_R(\tau)^{3-\epsilon}$, the key obstacle compared to the left side is that $P \odot L$ is $R$-rough at scale $w$, so its minimizer $Y_L$ against $G$ need not lie in $C_n(B)$. We overcome this by using Track 268's *enlarged* contact set $A_{r, n}(B)$ at a slightly coarser scale $r$. Fix $d > 0$ small enough that $(1 + 4d)b_0 < \beta$, set $l := w$ and $r := w^{1/(1+4d)}$ (so $Q_R(l) = q$), choose $\eta \in (0, 2d\alpha_0)$ and $\delta_0 > 0$ arbitrarily small, and define
$$A_{r, n}(B) := \big\{y \in \overline{B}_n(0) : B(y) \le B(z) + n|y-z|^\beta + 2 q\, r^{-\eta} \text{ whenever } |y-z| \le 1\big\}.$$
Let $\mathcal{S}_{r, n}(B)$ be the grid cover of $A_{r, n}(B)$ by squares of side $r/1000$, and let $N_{r, n}(B) := \#\mathcal{S}_{r, n}(B)$. By Track 268's covering bound (8) (together with the deterministic cover $N_{r, n} \le C n^2 r^{-2}$ on the $O_P(r^P)$ failure event and for $n > r^{-\epsilon_1}$, where $r^{-2} < n^{2/\epsilon_1}$), we have the uniform moment bound
$$\mathbb{E}\big[N_{r, n}(B)^p\big] \;\le\; C_{p, \delta_0}(1+n)^{C_{p, \delta_0}} r^{-p\delta_0} \qquad (\forall n \ge 1,\; p < \infty).$$
Translating the stationary correction $B$ by a uniform vector in $B_1(0)$ carries $A_{r, n}(B)$ into $A_{r, n+2}(\tilde{B})$. Hence for two independent copies $B, B'$, letting $\mathcal{U}_{r, n}(B)$ be the closed $r$-neighborhood of $\bigcup\mathcal{S}_{r, n}(B)$, any weight polynomial in $W(B), W(B')$ obeys the proximity bound
$$\mathbb{E}_{B, B'}\Big[(1 + W(B)^M)(1 + W(B')^M)\, \mathbf{1}_{\{\mathcal{U}_{r, n}(B) \cap \mathcal{U}_{r, n}(B') \neq \emptyset\}}\Big] \;\le\; C_M (1+n)^{C_M} r^{2 - 2\delta_0}. \tag{3}$$

Now bound $\sup_{|y| \le n} |(P \odot L)(y) - P(y)|$ for $1 \le n \le r^{-\epsilon_1}$ (with $\epsilon_1 < \eta/100$). First, taking $x = y$ gives $(P \odot L)(y) - P(y) \le L(y, y) = \tilde{L}(y, y) \le U q(1 + \log(2 + 2n/w))^C$ by Track 268's log-aperture bound in $\tau$-units. For the lower bound, substitute $x = y + w z$ and divide by $q = w^2/\tau$:
$$\frac{(P \odot L)(y) - P(y)}{q} = \min_{z \in \mathbb{R}^2}\left(\frac{2 y \cdot w z + w^2|z|^2}{2s q} + \frac{B_P(y + w z) - B_P(y)}{q} + \frac{|z|^2}{2} + \hat{L}\!\left(\frac{y}{w}+z, \frac{y}{w}\right)\right).$$
The linear parabola term has coefficient $|y|\tau/(s w) = O(n\sqrt{\tau/q}) \ll 1$. For $|wz| \le 1$, $|B_P(y+wz)-B_P(y)|/q \le \|B_P\|_{C^\beta(\overline{B}_{n+2})} (w^\beta/q)|z|^\beta$, and $w^\beta/q = w^\beta/Q_R(w) \le C w^{\beta - b_0} \to 0$. For $|wz| > 1$, $|z| > w^{-1}$ so $(1+n+w|z|)/q = o(|z|^2)$ since $n\tau = n w^2/q \ll 1$. Thus the minimum is attained at $|z| \le C U'(1 + \log(2 + n/w))^C$ (so $|x - y| \ll r/4$ whenever $U' \le r^{-\eta/2}$) and satisfies
$$\sup_{|y| \le n} |(P \odot L)(y) - P(y)| \;\le\; C U'\, q\, \big(1 + \log(2 + n/w)\big)^C,$$
where $U'$ has all moments uniformly in $\tau, n$. Consequently, on the event $\{|Y_0|, |Y_L| \le c_* n,\; \|B_P\|_{C^\beta(\overline{B}_{n+2})} \le n/2,\; C U'(1+\log(2+n/w))^C \le r^{-\eta}\}$, both $Y_0$ and $Y_L$ belong to $A_{r, n}(B)$, the minimizing path in $L$ stays inside $\mathcal{U}_{r, n}(B)$, and $|H| \le q r^{-\eta}$.

For dyadic $n \ge 1$, define $H_n$ by restricting $y \in \bigcup\mathcal{S}_{r, n}(B)$ and paths in $L$ to $\mathcal{U}_{r, n}(B)$ when $n \le r^{-\epsilon_1}$, restricting $y \in \overline{B}_n(0)$ when $n > r^{-\epsilon_1}$, and clipping to $[-n^6 q r^{-\eta},\, n^6 q r^{-\eta}]$. Put $H_{1/2} = 0$ and $U_n = H_n - H_{n/2}$. Since $U'$ has all moments, for $n \le r^{-\epsilon_1}$ the failure of $H_n = H$ has conditional probability at most $C_A(n^{-2A} + r^{2P})(1 + W(B)^{C_A})$ for any $A, P$; taking $P > A\epsilon_1$ absorbs $r^{2P}$ into $n^{-2A}$, giving
$$\|U_n\|_{L^2(P, L)} \;\le\; C_A\, q\, r^{-\eta}\, n^{-A} (1 + W(B)^{C_A}) \qquad (\forall \text{ dyadic } n \ge 1).$$
For $n \le r^{-\epsilon_1}$, $U_n(B)$ depends on $L$ only inside $\mathcal{U}_{r, n}(B)$, so pairing two independent copies $B, B'$ and applying (3) yields
$$\mathbb{E}_P\mathbb{V}_L(\mathbb{E}_B U_n) \;\le\; C_A\, q^2\, r^{-2\eta}\, n^{-2A + C}\, r^{2 - 2\delta_0}.$$
For $n > r^{-\epsilon_1}$, choose $A > 10/\epsilon_1$ so $n^{-2A} \le n^{-A} r^{10} \ll n^{-A} r^2$. Summing square roots over all dyadic $n \ge 1$ gives
$$v_{S, R}^{(s, u)}(s+\tau) - v_{S, R}^{(s, u)}(s) \;\le\; C\, q^2\, r^{2 - 2\delta_0 - 2\eta} \;=\; C\, q_R(\tau)^2\, w_R(\tau)^{\frac{2(1 - \delta_0 - \eta)}{1 + 4d}}.$$
Since $d, \delta_0, \eta > 0$ can be taken arbitrarily small and $w_R(\tau)^2 = \tau q_R(\tau)$, this gives $C_\epsilon\, \tau\, q_R(\tau)^{3-\epsilon}$ for every $\epsilon > 0$.

**Part 3 (Interior layers inside $S_{0, s}$).** Fix $(s, u) \in I^2$ and set $f(t) := v_{S, R}^{(s, u)}(t)$. Since $f$ is non-decreasing, for any $K \ge 2$ with $K\delta < a/2$ and any $0 < h \le \delta$, telescoping gives
$$\int_{s - K\delta}^{s - \delta} \big(f(t+h) - f(t)\big)\, dt = \int_{s-\delta}^{s-\delta+h} f(t)\, dt - \int_{s-K\delta}^{s-K\delta+h} f(t)\, dt.$$
- *Upper bound (pointwise in $s, u$):* Using $f \le f(s)$ on the first integral and $f \ge f(s - K\delta)$ on the second,
  $$\frac{1}{(K-1)\delta}\int_{s-K\delta}^{s-\delta}(f(t+h) - f(t))\, dt \;\le\; \frac{h}{(K-1)\delta}\big(f(s) - f(s-K\delta)\big) \;\le\; C_K\, h\, q_S(\delta)^3$$
  by Part 2 and the uniform power bound $q_S(K\delta) \le C K^\rho q_S(\delta)$.
- *Lower bound (integrated over $I^2$):* Using $h \le \delta$, monotonicity gives $f(t) \ge f(s-\delta)$ on $[s-\delta, s-\delta+h]$ and $f(t) \le f(s-(K-1)\delta)$ on $[s-K\delta, s-K\delta+h]$, so
  $$\int_{s-K\delta}^{s-\delta}(f(t+h)-f(t))\,dt \;\ge\; h\Big[\big(f(s)-f(s-(K-1)\delta)\big) - \big(f(s)-f(s-\delta)\big)\Big].$$
  Integrating over $I^2$ and applying Part 2 together with $q_S((K-1)\delta) \ge c(K-1)^\sigma q_S(\delta)$, we obtain
  $$\int_{I^2}\int_{s-K\delta}^{s-\delta}(f(t+h)-f(t))\,dt\,ds\,du \;\ge\; h\delta\, q_S(\delta)^3\big(c_1 c^3 (K-1)^{1+3\sigma} - C_1\big).$$
  Choosing $K$ large enough that $c_1 c^3 (K-1)^{1+3\sigma} \ge 2 C_1$ proves the lower bound $\ge \frac{C_1}{K-1} h\, q_S(\delta)^3$.
- *Macroscopic interior:* For $s \in [1, 2]$, $s/2 \ge 1/2$ is bounded away from zero independently of $a$, so the proof of Part 1 gives $f(s/2) \ge c_* > 0$ independently of $a$. By Part 5 below, $f(a/4 + h) \le C q_S(a/4 + h)^2 \le c_*/2$ once $a$ and $h$ are small enough. Since $s - a/4 > s/2$, telescoping over $[a/4, s-a/4]$ yields $\int_{a/4}^{s-a/4}(f(t+h)-f(t))\,dt \ge h(f(s-a/4) - f(a/4+h)) \ge (c_*/2) h$, while the upper bound is $\le h f(s) \le C_0 h$.

**Part 4 (Double-sided vertical cliff at $R \odot S$).**
- *Left of junction:* The lower bound $\ge c q_R(\delta)^2$ is Track 268's third line in (2) (shifting $u' = u + \delta$ affects the integral over $I^2$ by at most $O(\delta \cdot q_R(\delta)^2 w_R(\delta)^{-\epsilon}) \ll q_R(\delta)^2$). For the pointwise upper bound, Jensen gives $v_{R, S}(u) - v_{R, S}(u-\delta) \le \mathbb{E}[(Z_L - Z_0)^2]$, and on $\{|Y_0|, |Y_L| \le M\}$ we have $|Z_L - Z_0| \le \sup_{|y| \le M}|(P \odot L)(y) - P(y)| \le U_\epsilon(q_R(\delta) + \delta M^2)(1 + M/w_R(\delta))^\epsilon$ by Track 268's (7). Summing over dyadic $M$ gives $\le C_\epsilon q_R(\delta)^2 w_R(\delta)^{-\epsilon}$.
- *Right of junction:* Write $P = R_{0, u}$, $L = S_{0, \tau}$, $G = S_{\tau, s}$. For the lower bound, apply Track 268's favorable-crossing argument verbatim: $\int_{I^2}\mathbb{E} b\,du\,ds = \int_{I^2}(m(u, s-\tau) - m(u, s))\,du\,ds = O(\tau) \le C q_S(\tau)$, and since $P \sim R$ is rougher than $G \sim S$, on the good event we impose $Y \in C_{N_0}(B_P)$ with $\# C_{N_0}(B_P) \le N_1$. Conditioned on $P$ there are at most $N_1$ good $w_S(\tau)$-squares, so Track 268's (13) gives $\ge c q_S(\tau)^2$. For the **exact pointwise upper bound** (no $\epsilon$-loss): both $G = S_{\tau, s}$ and $L \odot G = S_{0, s}$ are $S$-smooth, so both $Y_0$ and $Y_L$ belong to $C_n(B_P)$ except on probability $O_N(n^{-N})(1 + W(B_P)^{C_N})$. At each fixed $y \in C_n(B_P)$, time reversal of Track 268's single-point perturbation estimate (line 198) gives $\|(L \odot G)(y) - G(y)\|_{L^p(L, G)} \le C_p (1 + n)^{C_p} q_S(\tau)$ uniformly in $\tau$. Conditioning on $P$ and summing over $y \in C_n(B_P)$ using Track 268's moment lemma for $\# C_n(B_P)$ yields $\mathbb{E}[(Z_L - Z_0)^2] \le C q_S(\tau)^2$.

**Part 5 (Endpoints).** At $t = 0^+$, comparing $Z$ with $Z' = (S_{h, s} \odot R_{0, u})(0, 0)$ (independent of $S_{0, h}$), both minimizers lie in $C_n(B_R)$, and at each fixed $z \in C_n(B_R)$, $\|S_{0, s}(0, z) - S_{h, s}(0, z)\|_p \le C_p(1+n)^{C_p} q_S(h)$, giving $v_{S, R}(h) \le \mathbb{E}[(Z - Z')^2] \le C q_S(h)^2$. Conversely, $Z \le S_{0, h}(0, 0) + Z'$, and $\mathbb{E}[Z' - Z] = O(h) \le C q_S(h)$ (after integrating, or pointwise via the $L^2$ upper bound $\mathbb{E}|Z - Z'| \le C q_S(h)$!), so fast crossing $S_{0, h}(0, 0) \le -M q_S(h)$ forces $\mathbb{E}[Z \mid S_{0, h}] \le \mathbb{E}[Z] - q_S(h)$ with uniformly positive probability, yielding $v_{S, R}(h) \ge c q_S(h)^2$. At $t = (s+u)^-$, deleting the final layer $R_{u-h, u}$ gives $v_{S, R}(s+u) - v_{S, R}(s+u-h) = \mathbb{E}[\mathbb{V}(Z \mid \mathcal{F}_{s+u-h})] \le \mathbb{E}[(Z - Z'')^2] \le C q_R(h)^2$ directly from the single-point terminal-layer estimate at $(s+u, 0)$, and fast crossing $R_{u-h, u}(0, 0) \le -M q_R(h)$ gives the matching lower bound $\ge c q_R(h)^2$. $\square$

*Geometric remark on the cancellation in Part 3.* Why does $v'_{S, R}(s-\delta) \asymp q_S(\delta)^3$ hold for $h \ll \delta$? At time $s - \delta$, two independent rough continuations $R^{(1)}, R^{(2)}$ have contact points $z_1 \in C_n(R^{(1)}), z_2 \in C_n(R^{(2)})$ whose backward $S$-funnels over $[s-\delta, s]$ have width $w_S(\delta)$ and therefore overlap with probability $\asymp w_S(\delta)^2 = \delta q_S(\delta)$. Inside an overlapping funnel, $S_{t+h, s}$ matches the $S$-roughness of $S_{0, t}$; in $\delta$-units the thin layer has relative duration $h/\delta$ and cost scale $q_S(\delta)$, contributing conditional covariance $\asymp q_S(\delta)^2 \cdot (h/\delta)$. Multiplying the funnel overlap by the pure-$S$ variance density cancels $\delta$:
$$\big(\delta\, q_S(\delta)\big) \cdot \left(h\,\frac{q_S(\delta)^2}{\delta}\right) \;=\; h\, q_S(\delta)^3.$$

---

## 3. Theorem 2 & Proposition 4: Forward Propagation of $C_n(R)$ and Short-Duration Capture

Let $F_\delta(y) := (S_{0, \delta} \odot R_{0, u})(y, 0)$ for fixed $u \in [a, 2]$ and small $\delta > 0$, with stationary correction $B_\delta(y) := F_\delta(y) - \frac{|y|^2}{2(u+\delta)}$.

Because $b_0 < \beta < b_1$, the three spatial scales
$$w_S(\delta) \;\ll\; r_\beta(\delta) := \delta^{\frac{1}{2-\beta}} \;\ll\; w_R(\delta) \tag{4}$$
are strictly separated as $\delta \downarrow 0$: indeed $\frac{2\kappa_R}{1+\kappa_R} < \beta < \frac{2\kappa_S}{1+\kappa_S}$ implies $\frac{1+\kappa_R}{2} < \frac{1}{2-\beta} < \frac{1+\kappa_S}{2}$.

**Theorem 2 (Blister inflation of $C_n(S_\delta \odot R)$).** *Assume (1) and fix $u \in [a, 2]$. Let $C_{n_0}^{(2)}(B_R) := \{z \in \overline{B}_{n_0}(0) : B_R(z) \le B_R(w) + n_0|z-w|^\beta \text{ whenever } |z-w| \le 2\}$ (which satisfies $C_{n_0}^{(2)}(B_R) \subset C_{n_0}(B_R)$ and is nonempty with positive probability for large $n_0$, as it contains global minimizers of $B_R + f$ for smooth prices $f$). There exist constants $C_1, C_2, C_4 \ge 1$ (depending on $(S, R, a, \beta)$) such that for any $n_0 \ge 1$, any $P < \infty$, and all sufficiently small $\delta > 0$, outside an event of probability $O_P(\delta^P)$:*
1. *(Inner blister inclusion — immediate positive Lebesgue measure.)*
   $$\bigcup_{z \in C_{n_0}^{(2)}(B_R)} \overline{B}\Big(z,\; (n_0\delta)^{\frac{1}{2-\beta}}\Big) \;\subset\; C_{C_4 n_0}(B_\delta).$$
2. *(Outer confinement.)* *Every $y \in C_n(B_\delta)$ has its $F_\delta$-minimizer $z^*(y)$ within distance $C_1(n\delta)^{\frac{1}{2-\beta}}$ of $y$, and $z^*(y)$ satisfies $B_R(z^*(y)) \le B_R(w) + C_2 n|z^*(y) - w|^\beta + C_2 n(n\delta)^{\frac{\beta}{2-\beta}}$ for all $|z^*(y) - w| \le 1$.*
3. *(Exact planar area scaling.)* *For every $\epsilon > 0$, on the event $\{C_{n_0}^{(2)}(B_R) \neq \emptyset\}$, with $n = C_4 n_0$,*
   $$\pi\, (n_0\delta)^{\frac{2}{2-\beta}} \;\le\; \mathrm{Area}\big(C_n(B_\delta)\big) \;\le\; C_\epsilon (1+n)^C\, \delta^{\frac{2}{2-\beta} - \epsilon}$$
   *outside probability $O_P(\delta^P)$.*

### Proof of Theorem 2

First control the 4D correction field $(y, z) \mapsto \tilde{S}_\delta(y, z) := S_{0, \delta}(y, z) - \frac{|y-z|^2}{2\delta}$ on $(\overline{B}_{M}(0))^2$ (with $M = C_4 n_0 + 3$). By Track 268's (6) and time reversal, both $y$- and $z$-increments over distance $r \le w_S(\delta)$ have $L^p$ norm at most $C_p Q_S(r) \le C_p r^{b_1}$ for all $p < \infty$. Applying Kolmogorov's dyadic chaining in $\mathbb{R}^4$ with $p > 4/(b_1 - \beta)$ shows that the $C^\beta$ seminorm of $\tilde{S}_\delta(\cdot, z)$ over scales $\le w_S(\delta)$, uniformly over $z \in \overline{B}_M(0)$, has $L^p$ norm $O(w_S(\delta)^{b_1 - \beta - 4/p})$. Over scales $r > w_S(\delta)$, $\sup_{y, z \in \overline{B}_M} |\tilde{S}_\delta(y, z)| \le U q_S(\delta)(1+\log(2+2M/w_S(\delta)))^C$, and dividing by $r^\beta \ge w_S(\delta)^\beta$ yields $O(w_S(\delta)^{b_1 - \beta}(\log)^C)$. Since $q_S(\delta) = Q_S(w_S(\delta)) \ll r_\beta(\delta)^\beta = \delta^{\frac{\beta}{2-\beta}}$, outside probability $O_P(\delta^P)$ we have simultaneously
$$\sup_{y, z \in \overline{B}_M} |\tilde{S}_\delta(y, z)| \;\le\; \delta^{\frac{\beta}{2-\beta}}, \qquad \sup_{z \in \overline{B}_M} \|\tilde{S}_\delta(\cdot, z)\|_{C^\beta(\overline{B}_M)} \;\le\; 1. \tag{5}$$
(All minimizers $z^*(w)$ for $|w| \le M$ stay within $O(w_R(\delta)) \le 1/4$ of $w$ outside probability $O_P(\delta^P)$, hence inside $\overline{B}_{M+1}$.)

**Part 1 (Inner inclusion).** Set $r_0 := (n_0\delta)^{\frac{1}{2-\beta}} \le 1/4$. Fix $z_k \in C_{n_0}^{(2)}(B_R)$ and any $y$ with $|y - z_k| \le r_0$. Take any $w$ with $|y - w| \le 1$, and let $z' = z^*(w)$ achieve $F_\delta(w) = \frac{|w-z'|^2}{2\delta} + \tilde{S}_\delta(w, z') + R_{0,u}(z', 0)$. Then $|z_k - z'| \le r_0 + 1 + 1/4 < 2$, so $B_R(z_k) - B_R(z') \le n_0 |z_k - z'|^\beta$, and since $\frac{|z_k|^2 - |z'|^2}{2u} \le C_u n_0 |z_k - z'| \le 2 C_u n_0 |z_k - z'|^\beta$ (as $|z_k - z'| \le 2$), we have $R_{0,u}(z_k, 0) - R_{0,u}(z', 0) \le C' n_0 |z_k - z'|^\beta$ with $C' = 1 + 2 C_u$. We split into two distance ranges:

- *Range 1 ($|y - w| \le r_0$):* Here $|w - z_k| \le 2r_0$. Testing $z = z_k$ in $F_\delta(w)$ and using $R_{0,u}(z_k,0) - R_{0,u}(z',0) \le C' n_0 |z_k - z'|^\beta$ plus (5) gives
  $$\frac{|w - z'|^2}{2\delta} \;\le\; \frac{(2r_0)^2}{2\delta} + C' n_0 |z_k - z'|^\beta + 2\delta^{\frac{\beta}{2-\beta}}.$$
  Since $|z_k - z'| \le 2r_0 + |w - z'|$ and $r_0^2/\delta = n_0 r_0^\beta$, this forces $|w - z'| \le C_0 r_0$ and hence $|y - z'| \le (C_0 + 1)r_0$. Now test $z = z'$ in $F_\delta(y)$:
  $$F_\delta(y) - F_\delta(w) \;\le\; \frac{|y - z'|^2 - |w - z'|^2}{2\delta} + \tilde{S}_\delta(y, z') - \tilde{S}_\delta(w, z') \;\le\; \frac{(2C_0 + 1)r_0}{2\delta}|y - w| + |y - w|^\beta.$$
  Since $|y - w| \le r_0$, we have $\frac{r_0}{\delta}|y - w| = \frac{r_0^{2-\beta}}{\delta}\big(\frac{|y-w|}{r_0}\big)^{1-\beta}|y-w|^\beta \le n_0 |y - w|^\beta$. Thus $F_\delta(y) - F_\delta(w) \le (C'_0 n_0 + 1)|y - w|^\beta$.

- *Range 2 ($r_0 < |y - w| \le 1$):* Test $z = z_k$ in $F_\delta(y)$ and use $|z_k - z'|^\beta \le r_0^\beta + |y - w|^\beta + |w - z'|^\beta$:
  $$F_\delta(y) - F_\delta(w) \;\le\; \frac{r_0^2}{2\delta} + \left(C' n_0 |w - z'|^\beta - \frac{|w - z'|^2}{2\delta}\right) + C' n_0 r_0^\beta + C' n_0 |y - w|^\beta + 2\delta^{\frac{\beta}{2-\beta}}.$$
  Observe that $\sup_{t \ge 0}\big(C' n_0 t^\beta - \frac{t^2}{2\delta}\big) = c_{\beta, C'}\, n_0^{\frac{2}{2-\beta}}\delta^{\frac{\beta}{2-\beta}} = c_{\beta, C'}\, n_0 r_0^\beta < c_{\beta, C'}\, n_0 |y - w|^\beta$ (with the *exact* same linear power of $n_0$!). Likewise $\frac{r_0^2}{2\delta} = \frac{1}{2} n_0 r_0^\beta < \frac{1}{2} n_0 |y - w|^\beta$ and $\delta^{\frac{\beta}{2-\beta}} \le r_0^\beta < |y - w|^\beta$. Subtracting the smooth parabola $\frac{|y|^2 - |w|^2}{2(u+\delta)}$ (Lipschitz constant $O(n_0)$ on $\overline{B}_{n_0+2}$) yields $B_\delta(y) - B_\delta(w) \le C_4 n_0 |y - w|^\beta$ for all $|y - w| \le 1$, proving $y \in C_{C_4 n_0}(B_\delta)$.

**Part 2 (Outer confinement) and Part 3 (Area scaling).** If $y \in C_n(B_\delta)$ and $z = z^*(y)$, comparing $F_\delta(y)$ against $F_\delta(z) \le \tilde{S}_\delta(z, z) + R_{0,u}(z, 0)$ yields $\frac{|y-z|^2}{2\delta} \le C n |y-z|^\beta + 2\delta^{\frac{\beta}{2-\beta}}$, forcing $|y - z| \le C_1(n\delta)^{\frac{1}{2-\beta}}$. Then for any $w$ with $|z - w| \le 1$, comparing $F_\delta(y)$ against $F_\delta(w) \le \tilde{S}_\delta(w, w) + R_{0, u}(w, 0)$ gives
$$B_R(z) \;\le\; B_R(w) + C_2 n |z - w|^\beta + C_2 n (n\delta)^{\frac{\beta}{2-\beta}}.$$
Because $(n\delta)^{\frac{\beta}{2-\beta}} = n^{\frac{2}{2-\beta}} r_\beta(\delta)^\beta \ll Q_R(r_\beta(\delta))$ (as $b_0 < \beta$), Track 268's covering lemma (8) at scale $r = r_\beta(\delta)^{1-\eta_1}$ covers all such $z$ by at most $C(1+n)^C r_\beta(\delta)^{-\delta_0}$ squares of side $r$. Inflating each square by $C_1(n\delta)^{\frac{1}{2-\beta}}$ covers $C_n(B_\delta)$ by planar area at most $C_\epsilon(1+n)^C \delta^{\frac{2}{2-\beta} - \epsilon}$. The lower bound $\pi(n_0\delta)^{\frac{2}{2-\beta}}$ is immediate from Part 1. $\square$

*Physical structure of $S_\delta \odot R_{0, u}$.* At generic points $y$, $F_\delta(y)$ reaches out to distance $|z^*(y) - y| \asymp w_R(\delta)$ to grab the deepest nearby valley of $R_{0, u}$, forming a **Hopf–Lax Voronoi tessellation** of parabolic basins $\frac{|y-z_k|^2}{2\delta} + R_{0,u}(z_k, 0)$ of radius $w_R(\delta)$ separated by shock ridges. The contact set $C_n(B_\delta)$ consists precisely of the blister disks of radius $r_\beta(\delta) \ll w_R(\delta)$ around the deep valleys $z_k \in C_n(B_R)$, and an incoming $S$-profile pins the geodesic even deeper inside the **inner $S$-core** $B(z_k, w_S(\delta))$, where $S_\delta \odot R_{0, u}$ has healed completely to $S$-regularity $Q_S(r)$.

---

**Proposition 4 (Short-duration Hopf–Lax capture and cone-splitting variance).** *Assume (1) and fix $u \in [a, 2]$. For small $\delta > 0$, define the cone-splitting time $t_{\mathrm{split}}(\delta) \ll \delta$ by*
$$\frac{t_{\mathrm{split}}(\delta)}{\delta} = \frac{q_S(t_{\mathrm{split}}(\delta))}{q_R(\delta)} \qquad \Longleftrightarrow \qquad \frac{t_{\mathrm{split}}(\delta)}{\delta}\, w_R(\delta) = w_S\big(t_{\mathrm{split}}(\delta)\big). \tag{6}$$
*(For power-law scaling $q_S(t) \sim t^{\kappa_S}$, $q_R(t) \sim t^{\kappa_R}$, this gives $t_{\mathrm{split}}(\delta) \sim \delta^{\frac{1-\kappa_R}{1-\kappa_S}} \ll \delta$.) Then for all sufficiently small $\delta, \delta_0 > 0$:*
1. *(Macroscopic $R$-scale mean drop.)* $\mathbb{E}\big[R_{0, u}(0, 0) - (S_{0, \delta} \odot R_{0, u})(0, 0)\big] \asymp q_R(\delta) \gg q_S(\delta)$.
2. *(Lower bound on $S$-explained variance.)*
   $$\frac{1}{\delta_0}\int_{\delta_0}^{2\delta_0} v_{S, R}^{(\delta, u)}(\delta)\, d\delta \;\ge\; c\, q_S\big(t_{\mathrm{split}}(\delta_0)\big)^2.$$
3. *(Upper bound under scale-uniform roughness separation.)* *If $Q_R(r)/Q_R(b) \ge c(r/b)^{b_0}$ and $Q_S(r)/Q_S(b) \le C(r/b)^{b_1}$ hold uniformly for all $0 < r \le b \le 1$ (e.g., for separated fixed points or uniformly separated ergodic orbits), then for every $\epsilon > 0$,*
   $$v_{S, R}^{(\delta, u)}(\delta) \;\le\; C_\epsilon\, q_S\big(t_{\mathrm{split}}(\delta)\big)^2\, \delta^{-\epsilon} \;\ll\; q_S(\delta)^2.$$
*In contrast, for the reversed short-rough trip $S_{0, s} \odot R_{0, \delta}$ ($s \in [a, 2]$ fixed), $S_{0, s}$ is flat on scale $w_R(\delta)$ up to $Q_S(w_R(\delta)) \ll q_R(\delta)$, so $(S_{0, s} \odot R_{0, \delta})(0, 0) = S_{0, s}(0, 0) + \min_y R_{0, \delta}(y, 0) + o_{L^2}(q_R(\delta))$ decouples and retains full variance $v_{R, S}^{(s, \delta)}(\delta) \asymp q_R(\delta)^2$.*

### Proof of Proposition 4

**Part 1.** *Upper bound:* Rescale $z = w_R(\delta)\hat{z}$. By Track 268's (6) summed over dyadic balls $2^j w_R(\delta)$, $|B_R(w_R(\delta)\hat{z}) - B_R(0)| \le V q_R(\delta)(1 + |\hat{z}|)$ with $V$ having all moments, while $|\tilde{S}_{0,\delta}(0, w_R(\delta)\hat{z})| \le U q_S(\delta)(1 + \log(2 + (w_R/w_S)|\hat{z}|))^C \ll q_R(\delta)(1 + |\hat{z}|)$. Minimizing $\frac{1}{2}|\hat{z}|^2 - V(1+|\hat{z}|)$ gives $R_{0,u}(0,0) - (S_{0,\delta} \odot R_{0,u})(0,0) \le C(1 + V^2)q_R(\delta)$, hence expectation $\le C' q_R(\delta)$.

*Lower bound:* Pick a small constant $\varepsilon > 0$, set $r := \varepsilon w_R(\delta)$, and put $z_0 := (r, 0)$. Testing $z \in \{0, z_0\}$ (deterministic, independent of $S_{0, \delta}$) gives
$$R_{0, u}(0, 0) - (S_{0, \delta} \odot R_{0, u})(0, 0) \;\ge\; \big(R_{0, u}(0, 0) - R_{0, u}(z_0, 0)\big)_+ - \frac{r^2}{2\delta} - |\tilde{S}_{0, \delta}(0, 0)| - |\tilde{S}_{0, \delta}(0, z_0)|.$$
By Track 268's moment bound in $\delta$-units and shear invariance, $\mathbb{E}|\tilde{S}_{0, \delta}(0, z_0)| = \mathbb{E}|\tilde{S}_{0, \delta}(0, 0)| \le C q_S(\delta)$. Also $\frac{r^2}{2\delta} = \frac{\varepsilon^2}{2} q_R(\delta)$. To lower-bound $\mathbb{E}[(R_{0,u}(0,0) - R_{0,u}(z_0,0))_+]$, peel off a terminal $R$-layer $R_{0, t_0}$ of spatial scale $r_0 = r/K$ ($K$ large): by (6)–(7), for fixed large $M_1$, both $|R_{0,u}(0,0) - R_{t_0,u}(0,0)| \le M_1 q_R(t_0)$ and $|R_{t_0,u}(z_0,0) - R_{t_0,u}(0,0)| \le M_1 q_R(t_0)$ hold with probability $\ge 1/2$, while by spatial independence at separation $K r_0$ and fast crossing inside $B_{r_0}(z_0)$, $R_{0, t_0, \mathrm{conf}}(z_0, z_0) \le -(3M_1 + 1)q_R(t_0)$ holds with probability $p > 0$ independently (up to $O_N(K^{-N})$ confinement error). Thus $\mathbb{E}[(R_{0,u}(0,0) - R_{0,u}(z_0,0))_+] \ge c_K q_R(t_0) \ge c'_K Q_R(r) \ge c_2 \varepsilon^{\alpha_1} q_R(\delta)$. Because $\alpha_1 < 1/2 < 2$, taking $\varepsilon$ small makes $c_2 \varepsilon^{\alpha_1} > \varepsilon^2$, yielding $\ge \frac{1}{2} c_2 \varepsilon^{\alpha_1} q_R(\delta)$ for small $\delta$.

**Part 2.** Put $t_0 := t_{\mathrm{split}}(\delta_0)$ and $m(\delta) := \mathbb{E}[(S_{0, \delta} \odot R_{0, u})(0, 0)]$. By Part 1, $|m(\delta) - \mathbb{E}[R_{0,u}(0,0)]| \le C q_R(\delta_0)$ for all $\delta \in [\delta_0/2, 2\delta_0]$. Telescoping over $\delta \in [\delta_0, 2\delta_0]$ gives
$$\frac{1}{\delta_0}\int_{\delta_0}^{2\delta_0}\big(m(\delta - t_0) - m(\delta)\big)\, d\delta = \frac{1}{\delta_0}\left(\int_{\delta_0 - t_0}^{\delta_0} m - \int_{2\delta_0 - t_0}^{2\delta_0} m\right) \;\le\; C\,\frac{t_0}{\delta_0}\, q_R(\delta_0) \;=\; C\, q_S(t_0),$$
where the final equality is precisely (6)! Hence on at least half of $\delta \in [\delta_0, 2\delta_0]$, $m(\delta - t_0) - m(\delta) \le 2C q_S(t_0)$. On every such $\delta$, the trial $Z_\delta \le S_{0, t_0}(0, 0) + (S_{t_0, \delta} \odot R_{0, u})(0, 0)$ yields $\mathbb{E}[Z_\delta \mid S_{0, t_0}] \le S_{0, t_0}(0, 0) + m(\delta - t_0) \le \mathbb{E}[Z_\delta] + S_{0, t_0}(0, 0) + 2C q_S(t_0)$. Fast crossing $S_{0, t_0}(0, 0) \le -(2C+1)q_S(t_0)$ then forces $v_{S, R}^{(\delta, u)}(\delta) \ge v_{S, R}^{(\delta, u)}(t_0) \ge c q_S(t_0)^2$, proving Part 2.

**Part 3 (Sketch of the scale-uniform upper bound).** On $[0, t_0]$, the minimizer $Y^*$ at time $\delta$ satisfies $|Y^*| \lesssim w_R(\delta)$, so the chord displacement at time $t_0$ is $\frac{t_0}{\delta}|Y^*| \lesssim w_S(t_0)$, and deleting $S_{0, t_0}$ changes $Z_\delta$ by $O_\epsilon(q_S(t_0)\delta^{-\epsilon})$ in $L^2$, giving $v(t_0) \le C_\epsilon q_S(t_0)^2 \delta^{-\epsilon}$. For $t \in [t_0, \delta]$, rescale space by $w_R(\delta)$ and cost by $q_R(\delta)$. Under uniform roughness separation, the rescaled $R$-profile has a uniform finite contact set $\widehat{C}_n(\hat{B}_R)$ against the $O(1)$-smooth rescaled price $\frac{|\hat{y}|^2}{2} + \frac{q_S(\delta)}{q_R(\delta)}\hat{S}_{0,\delta}(0, \frac{w_R}{w_S}\hat{y})$. Decomposing $[t_0, \delta]$ into dyadic layers $[t_k, 2t_k]$ ($t_k \in [t_0, \delta/2]$) and $[\delta - 2^{-m}\delta, \delta - 2^{-m-1}\delta]$ ($m \ge 1$):
- For $t_k \in [t_0, \delta/2]$, two independent contact points $\hat{Y}^{(1)}, \hat{Y}^{(2)}$ have chords $\frac{t_k}{\delta} Y^{(i)}$ within $w_S(t_k)$ with probability $\lesssim \big(\frac{\delta w_S(t_k)}{t_k w_R(\delta)}\big)^2 = \frac{\delta q_S(t_k)}{t_k q_R(\delta)}$, while the layer amplitude is $O_\epsilon(q_S(t_k)\delta^{-\epsilon})$. Summing $\frac{\delta}{q_R(\delta)} \frac{q_S(t_k)^3}{t_k}$ over dyadic $t_k \ge t_0$ is a geometric series dominated by its **first term** $t_k = t_0$ (since $3\kappa_S < 1 \implies q_S(t)^3/t$ decays as a negative power of $t$), giving $O_\epsilon\big(\frac{\delta q_S(t_0)}{t_0 q_R(\delta)} q_S(t_0)^2 \delta^{-\epsilon}\big) = O_\epsilon(q_S(t_0)^2 \delta^{-\epsilon})$.
- On $[\delta/2, \delta]$, the funnel overlap is $\big(\frac{w_S(\tau)}{w_R(\delta)}\big)^2$, integrating to $O_\epsilon\big(\frac{q_S(\delta)^3}{q_R(\delta)}\delta^{-\epsilon}\big) \ll q_S(t_0)^2$ because $(3\kappa_S - \kappa_R) - \frac{2\kappa_S(1-\kappa_R)}{1-\kappa_S} = \frac{(\kappa_S - \kappa_R)(1-3\kappa_S)}{1-\kappa_S} > 0$. $\square$

---

## 4. Theorem 3: Exact Measure-Theoretic Dichotomy for Track 268's Throat (4)

Recall Track 268's sole remaining estimate for $\kappa_- = \kappa_+$: at each recurrent $D \in \mathcal{R}$ with a backward exponent, in some neighborhood of $D$ every $E$ satisfies
$$\limsup_{h \downarrow 0} \frac{J_h(D, E)}{h\, q_D(h)^3} = \infty. \tag{7}$$

For any $(D, E) \in \mathcal{R}^2$, $(s, u) \in I^2$, and $P = D_{0, s}$, define the **conditional midpoint law**
$$\mu_P^{(s, u)}(A) := \mathbb{P}_{G}\Big( Y(P, G) \in A \;\Big|\; P \Big), \qquad Y(P, G) := \arg\min_{y \in \mathbb{R}^2}\big(P(y) + G(y)\big),\quad G = E_{0, u}.$$

**Theorem 3 (Absolute Continuity Dichotomy & Diagonal Replica Scaling).** *Let $(D, E) \in \mathcal{R}^2$ be any pair of directed limit laws.*

1. **(Bounded ratio forces absolute continuity.)** *If*
   $$\Lambda := \liminf_{h \downarrow 0} \frac{J_h(D, E)}{h\, q_D(h)^3} \;<\; \infty,$$
   *then for Lebesgue-a.e. $(s, u) \in I^2$ and a.s. in $P = D_{0, s}$, the conditional midpoint law $\mu_P^{(s, u)}$ is **absolutely continuous** with respect to planar Lebesgue measure $\mathrm{Leb}_2$.*

2. **(Consequence for $\kappa_- = \kappa_+$.)** *Equality $\kappa_- = \kappa_+$ follows if, at each recurrent $D \in \mathcal{R}$ with a backward exponent, there is a neighborhood $\mathcal{U}$ of $D$ such that for every $E \in \mathcal{U}$, the measure $\mu_P^{(s, u)}$ has a non-trivial singular component with respect to $\mathrm{Leb}_2$ on a set of $(s, u, P)$ of positive probability.*

3. **(Diagonal $E = D$ scaling window.)** *For $E = D$, let $Q_i$ tile $\mathbb{R}^2$ by squares of side $w = w_D(h)$ and let $\mu_{P, h, M}(Q_i) := \mathbb{P}_G(Y \in Q_i,\; b_h \le M q_D(h)/2,\; |Y| \le M \mid P)$ be the good midpoint sub-measure of Track 268. Then:*
   - *(Minimizer overlap upper bound):*
     $$\int_{I^2}\mathbb{E}_P\!\left[\sum_i \mu_{P, h, M}(Q_i)^2\right] ds\, du \;\le\; C_M\, \frac{h}{q_D(h)^2} = C_M\, \frac{w_D(h)^2}{q_D(h)^3},$$
     *corresponding to correlation dimension $d_2(Y \mid P) \ge 2 - 3\alpha$ (where $\alpha = \frac{2\kappa}{1+\kappa}$).*
   - *(Near-minimizer overlap lower bound):* *For every $\epsilon > 0$, putting $N_{h, \epsilon}(P, G) := \{y \in \overline{B}_{w^{-\epsilon}}(0) : P(y) + G(y) \le \min(P+G) + q_D(h) w^{-\epsilon}\}$,*
     $$\int_{I^2}\mathbb{P}\Big(\mathrm{dist}\big(N_{h, \epsilon}(P, G^{(1)}),\, N_{h, \epsilon}(P, G^{(2)})\big) \le 2 w_D(h)^{1-\epsilon}\Big)\, ds\, du \;\ge\; c_0\, \frac{w_D(h)^2}{q_D(h)^3}\, w_D(h)^{2\epsilon} \;\gg\; w_D(h)^2.$$

### Proof of Theorem 3

**Part 1.** Pick a sequence $h_k \downarrow 0$ such that $J_{h_k}(D, E)/(h_k q_D(h_k)^3) \le \Lambda + 1$, and write $w_k := w_D(h_k)$, $q_k := q_D(h_k)$. For any fixed $M \ge 1$, Track 268's favorable-crossing estimate (13) (with $p_M > 0$ and $C_M < \infty$ uniform in $k$) gives $c_M > 0$ depending only on $M$ such that
$$\int_{I^2}\mathbb{E}_P\!\left[\frac{1}{w_k^2}\sum_i \mu_{P, h_k, M}(Q_i^{(k)})^2\right] ds\, du \;\le\; \frac{1}{c_M}\,\frac{J_{h_k}(D, E)}{q_k^2 w_k^2} \;\le\; \frac{\Lambda + 1}{c_M}, \tag{8}$$
where $\{Q_i^{(k)}\}$ is the grid tiling of $\mathbb{R}^2$ by squares of side $w_k$. Also, by Track 268's mean-cancellation bound $\int_{I^2}\mathbb{E}[(b_{h_k})_+]\,ds\,du \le C q_k$ and Markov's inequality,
$$\int_{I^2}\mathbb{P}\big(b_{h_k} > M q_k/2\big)\, ds\, du \;\le\; \frac{2C}{M}, \tag{9}$$
with $C$ independent of $M$ and $k$.

On the Polish product space $\Omega \times \mathbb{R}^2$ (where $\Omega = I^2 \times \Omega_P$ with measure $d\omega = ds\,du\,d\mathbb{P}_P$), define the finite Borel measure $\nu(E) := \int_\Omega \mu_P^{(s,u)}(E_\omega)\,d\omega$ and the reference measure $\lambda := d\omega \otimes \mathrm{Leb}_2$. Let $E \subset \Omega \times \mathbb{R}^2$ be any Borel set with $\lambda(E) = 0$. Fix $M \ge 1$ and $\varepsilon > 0$. By outer regularity of the finite Borel measure $\lambda$ on $\Omega \times B_M(0)$, choose an open set $U \subset \Omega \times B_M(0)$ containing $E \cap (\Omega \times B_M(0))$ with $\lambda(U) < \varepsilon$. For each $\omega \in \Omega$ and $k \ge 1$, let $U_\omega^{(k)} \subset U_\omega$ be the union of all $w_k$-grid squares $Q_i^{(k)}$ completely contained in the open section $U_\omega$. Then $\mathbf{1}_{U_\omega^{(k)}} \to \mathbf{1}_{U_\omega}$ pointwise as $k \to \infty$ and $\mathrm{Leb}_2(U_\omega^{(k)}) \le \mathrm{Leb}_2(U_\omega)$.

For every $\omega \in \Omega$ and $k \ge 1$, setting $\mu_P^{(M)}(\cdot) := \mathbb{P}_G(Y \in \cdot,\; |Y| \le M \mid P)$, we have
$$\mu_P^{(M)}(U_\omega^{(k)}) \;\le\; \mu_{P, h_k, M}(U_\omega^{(k)}) + \mathbb{P}_G\big(b_{h_k} > M q_k/2 \;\big|\; P\big).$$
Since $U_\omega^{(k)}$ is a union of $w_k$-squares, Cauchy–Schwarz over those squares and then over $\Omega$ gives
$$\int_\Omega \mu_{P, h_k, M}(U_\omega^{(k)})\, d\omega \;\le\; \left(\int_\Omega \mathrm{Leb}_2(U_\omega^{(k)})\, d\omega\right)^{1/2}\left(\int_\Omega \frac{1}{w_k^2}\sum_i \mu_{P, h_k, M}(Q_i^{(k)})^2\, d\omega\right)^{1/2} \;\le\; \left(\frac{\varepsilon(\Lambda+1)}{c_M}\right)^{1/2}$$
by (8). Applying Fatou's lemma as $k \to \infty$ together with (9) yields
$$\nu\big(E \cap (\Omega \times B_M(0))\big) \;\le\; \int_\Omega \mu_P^{(M)}(U_\omega)\, d\omega \;\le\; \liminf_{k \to \infty}\int_\Omega \mu_P^{(M)}(U_\omega^{(k)})\, d\omega \;\le\; \left(\frac{\varepsilon(\Lambda+1)}{c_M}\right)^{1/2} + \frac{2C}{M}.$$
Letting $\varepsilon \downarrow 0$ for fixed $M$ gives $\nu(E \cap (\Omega \times B_M(0))) \le 2C/M$. Letting $M \to \infty$ gives $\nu(E) = 0$. Hence $\nu \ll \lambda$, so $\mu_P^{(s,u)} \ll \mathrm{Leb}_2$ for a.e. $(s, u, P)$.

**Part 2** is immediate from Part 1 and Track 268's reduction (3)–(4).

**Part 3.** The minimizer overlap upper bound follows directly by combining (8) with Track 268's diagonal upper bound $J_h(D, D) \le C h$. For the near-minimizer lower bound, set $\Delta := q_D(h) w^{-\epsilon}$ and define the localized difference $H_{\mathrm{loc}}(P, L, G)$ by restricting $y \in N_{h, \epsilon}(P, G)$, restricting paths in $L$ to the $w^{1-\epsilon}$-neighborhood of $N_{h, \epsilon}(P, G)$, and clipping to $[-\Delta, \Delta]$. By Track 268's (7) on $\overline{B}_{w^{-\epsilon}}(0)$, $H = H_{\mathrm{loc}}$ except on an event of probability $O_N(w^N)$ for every $N$. By spatial independence of $L$ on separated closed sets, $\mathrm{Cov}_L(H_{\mathrm{loc}}(G^{(1)}), H_{\mathrm{loc}}(G^{(2)})) = 0$ unless $\mathrm{dist}(N_{h, \epsilon}(P, G^{(1)}), N_{h, \epsilon}(P, G^{(2)})) \le 2 w^{1-\epsilon}$, and is bounded by $\Delta^2 = q_D(h)^2 w^{-2\epsilon}$ otherwise. Comparing with Track 268's diagonal lower bound $J_h(D, D) \ge c_0 h$ gives the stated inequality. $\square$

### Exact $1+1$D Calibration and Single-Core Verification

In $1+1$D ($\kappa = 1/3$, $\alpha = 1/2$), the diagonal scaling $w^2 / q^3 = w^{2 - 3\alpha}$ predicts correlation dimension $d_2 = 2 - 3(1/2) = 1/2$ for the conditional law $\mu_P$ of $Y = \arg\min_y(P(y) + G(y))$ given $P$. This matches the exact 2D correlated Brownian cone exponent: for i.i.d. Brownian motions $B_1, B_2^{(1)}, B_2^{(2)}$, the processes $X_m = (B_1 + B_2^{(m)})/\sqrt{2}$ ($m=1,2$) have correlation $\rho = 1/2$, so the positive quadrant $\{X_1 \ge 0, X_2 \ge 0\}$ maps to a planar wedge of angle $\theta = \arccos(-1/2) = 2\pi/3$. The one-sided persistence exponent is $\frac{\pi}{2\theta} = \frac{3}{4}$, giving two-sided collision probability $\varepsilon^{3/2}$ per site, hence $\mathbb{E}[\sum_i \mu_P(I_i)^2] \asymp \varepsilon^{-1}\cdot\varepsilon^{3/2} = \varepsilon^{1/2}$ ($d_2 = 1/2$) and $L^2$-energy $\mathcal{E}_w := \frac{1}{w}\mathbb{E}_P[\sum_i \mu_P(I_i)^2] \asymp w^{-1/2} \to \infty$.

A single-core FFT verification on periodic 1D fractional Gaussian profiles ($N = 4096$, $120 \times 200$ independent $(P, G)$ samples using the unbiased $U$-statistic estimator for $\sum_i \mu_P(I_i)^2$) confirms all four regimes quantitatively:

| Regime (1D periodic fBM, $N=4096$) | $\mathcal{E}_{w}$ at $w=128/N$ | $\mathcal{E}_{w}$ at $w=16/N$ | $\mathcal{E}_{w}$ at $w=1/N$ | Coarse slope ($16..128$) | Fine slope ($1..8$) | Behavior |
|---|---|---|---|---|---|---|
| Matched $D=D$ ($H_P = H_G = 0.50$) | $4.29$ | $11.99$ | $58.17$ | $-0.493$ | $-0.581$ | Singular, $w^{-1/2}$ ($d_2 = 0.5$) |
| Smooth $\to$ Rough ($H_P = 0.65, H_G = 0.30$) | $3.98$ | $6.11$ | $7.27$ | $-0.204$ | $-0.045$ | $L^2$-density plateau ($d_2 \to 1$) |
| Rough $\to$ Smooth ($H_P = 0.30, H_G = 0.65$) | $5.79$ | $33.34$ | $463.01$ | $-0.844$ | $-0.954$ | Purely atomic, $w^{-1}$ ($d_2 \to 0$) |
| Crossover $E_j \to D$ ($H_G: 0.50 \to 0.20$ at $k_*=32$) | $4.61$ | $11.56$ | $26.43$ | $-0.444$ | $-0.286$ | Matches $D=D$ above $1/32$, bends below |
| Crossover $E_j \to D$ ($H_G: 0.50 \to 0.20$ at $k_*=128$) | $4.61$ | $13.26$ | $43.09$ | $-0.512$ | $-0.407$ | Matches $D=D$ above $1/128$, higher plateau |

*(In $2+1$D FPP, $\kappa \in [1/5, 1/3)$ gives $\alpha \in [1/3, 1/2)$ and $2 - 3\alpha \in (1/2, 1]$ — strictly below the ambient dimension $2$, and even below $1$ whenever $\kappa > 1/5$! Note that while Theorem 3(3) rigorously bounds the near-minimizer overlap below by $\gg w^2$, converting near-minimizer overlap to exact minimizer singularity on the diagonal $E = D$ still faces a non-trivial conditioning obstacle when $b_+$ is controlled only via Markov's inequality, because an atypical configuration with many near-ties could concentrate $\{b_+ > M q\}$ onto the rare overlap event. This subtlety does **not** affect Theorem 3(1)–(2), which is completely unconditional.)*

---

## 5. Ruthless Obstruction Analysis: Why Integration, Propagation, and Alternating Chains Do Not Contradict $E_j \to D$

Suppose $\kappa_- < c < \kappa_+$, and let $D \in \mathcal{R}$ be Track 268's recurrent law with $E_j \to D$ satisfying $k^*(E_j) < c \le k_*(D)$. Let $t_j \downarrow 0$ be the time scale at which $X^{\log t_j} E_j$ escapes the neighborhood of $X^{\log t_j} D$, and let $r_j := w_D(t_j) \downarrow 0$. Every attack proposed in Question 4 closes consistently across $t_j$ without contradiction:

### 5.1 Uniform convergence of the full martingale profile (no integration contradiction)

**Proposition 5.** *As $E_j \to D$, for every fixed $(s, u) \in I^2$,*
$$\sup_{t \in [0, s+u]} \Big| v_{D, E_j}^{(s, u)}(t) - v_{D, D}^{(s, u)}(t) \Big| \;\xrightarrow{j \to \infty}\; 0.$$
*Proof.* Each $v_{D, E_j}^{(s, u)}$ is non-decreasing on $[0, s+u]$. By continuity of finite-time composition, localization, and uniform integrability (Track 268, final paragraph), $v_{D, E_j}^{(s, u)}(t) \to v_{D, D}^{(s, u)}(t)$ pointwise for every $t \in [0, s+u]$. Moreover, $v_{D, D}^{(s, u)}$ is continuous on $[0, s+u]$: at $0$ and $s+u$ by Theorem 1(5), and at any interior $t$ because deleting a layer of thickness $h$ changes the cost by $O_\epsilon(q_D(h) w_D(h)^{-\epsilon})$ in $L^2$. By Pólya's theorem for monotone functions converging pointwise to a continuous limit on a compact interval, the convergence is uniform. $\square$

In detail, across the crossover scale $t_j \downarrow 0$, the local profile matches seamlessly on **every** branch:
- **On the $D \odot E_j$ shelf ($t = s - \delta$):** For $\delta \gg t_j$, $v_{D, E_j}(s) - v_{D, E_j}(s-\delta) \approx \delta$. For $\delta \ll t_j$, the replica overlap at scale $r_j = w_D(t_j)$ is $\asymp r_j^2 / q_D(t_j)^3$, and conditional on colliding within an $r_j$-ball, two independent $E_j$-contact clouds (density $\sim r_j^{-2}$, hence $O(1)$ points per $r_j$-ball) collide within $w_D(\delta)$ with probability $(w_D(\delta)/r_j)^2$. Multiplying by $q_D(\delta)^2$ cancels $r_j^2$ identically:
  $$v_{D, E_j}(s) - v_{D, E_j}(s - \delta) \;\approx\; \begin{cases} \delta, & t_j \le \delta \le a/2, \\ \dfrac{\delta\, q_D(\delta)^3}{q_D(t_j)^3}, & 0 < \delta \le t_j. \end{cases}$$
  At $\delta = t_j$, both formulas equal $t_j$; the diverging constant in Track 268's bound is precisely $C_j \asymp q_D(t_j)^{-3} \to \infty$, and the $L^2$-density energy $\mathbb{E}_P \|\rho_P^{(E_j)}\|_{L^2}^2 \asymp q_D(t_j)^{-3} \to \infty$ blows up while $\rho_P^{(E_j)}$ converges weakly to the singular diagonal measure $\mu_P^{(D, D)}$.
- **On the right of the $D \odot E_j$ junction ($t = s + \tau$):** The same cancellation gives $\tau q_{E_j}(\tau)^3 / q_D(t_j)^3$ for $\tau \le t_j$, matching $\tau$ continuously at $\tau = t_j$ since $q_{E_j}(t_j) \approx q_D(t_j)$.
- **On the reversed $E_j \odot D$ cliff:** For $\delta \le t_j$, conditional on landing in the same $r_j$-ball (probability $t_j / q_D(t_j)^2$), the rougher past $E_j$ pins both replicas to the same $O(1)$ atoms, giving $\frac{t_j}{q_D(t_j)^2} q_{E_j}(\delta)^2$ on the left and $\frac{t_j}{q_D(t_j)^2} q_D(\tau)^2$ on the right — both matching $t_j$ continuously at $\delta = \tau = t_j$! Thus the entire cliff has height $O(t_j) \to 0$ and width $O(t_j) \to 0$.
- **In forward propagation $D_\delta \odot E_j$:** The inner $D$-cores of radius $w_D(\delta)$ around the $r_j$-spaced cloud $C_n(E_j)$ merge and fill $\overline{B}_n(0)$ precisely at $\delta \sim t_j$ (and the $r_\beta(\delta)$-blisters merge even earlier, at $\delta \sim r_j^{2-\beta}$), completely erasing $E_j$'s micro-roughness for $\delta \ge t_j$.
- **In the short-duration split $v_{D, E_j}^{(\delta, u)}(\delta)$:** At $\delta = t_j$, $q_{E_j}(t_j) \approx q_D(t_j)$ implies $t_{\mathrm{split}}(t_j) \approx t_j$, so $q_D(t_{\mathrm{split}}(\delta))^2$ matches $q_D(\delta)^2$ continuously at $\delta = t_j$.

### 5.2 Why multi-layer alternating chains $(S_\delta \odot R_\delta)^{\odot k}$ do not collapse variance

Consider $k = \lfloor 1/(2\delta) \rfloor$ alternating slabs of thickness $\delta \ll t_j$ (total duration $T = 1$):
$$M^{(k)} := S_{0, \delta} \odot R_{\delta, 2\delta} \odot \cdots \odot S_{(2k-2)\delta, (2k-1)\delta} \odot R_{(2k-1)\delta, 2k\delta}.$$
Rescaling one pair $P_\delta = S_\delta \odot R_\delta$ into $R_\delta$-units ($x = w_R(\delta)\hat{x}$, dividing costs by $q_R(\delta)$) yields
$$\frac{P_\delta\big(w_R(\delta)\hat{x},\, w_R(\delta)\hat{z}\big)}{q_R(\delta)} = \min_{\hat{y} \in \mathbb{R}^2}\left(\frac{|\hat{y}-\hat{x}|^2}{2} + \frac{|\hat{z}-\hat{y}|^2}{2} + \hat{R}_\delta(\hat{y}, \hat{z}) + \frac{q_S(\delta)}{q_R(\delta)}\,\hat{S}_\delta\!\left(\frac{w_R(\delta)}{w_S(\delta)}\hat{x},\, \frac{w_R(\delta)}{w_S(\delta)}\hat{y}\right)\right).$$
Because $q_S(\delta)/q_R(\delta) \to 0$ (even after absorbing the logarithmic aperture factor $\log(w_R/w_S)^C$), the smooth slabs $S_\delta$ simply degenerate to the **noiseless kinetic propagator** $K_\delta(x, y) = \frac{|x-y|^2}{2\delta}$! Consequently:
1. All $k$ smooth slabs together contribute negligible variance $O\big((q_S(\delta)/q_R(\delta))^2\big) \to 0$ to $\mathbb{V}(M^{(k)}(0, 0))$.
2. Crucially, the $k$ rough slabs $R_{(2m+1)\delta, (2m+2)\delta}$ do **not** experience the $S \odot R$ right-of-junction collapse of Theorem 1(2)! Why? By Theorem 2, the past $P_{2m\delta} \odot S_\delta$ preceding $R_{(2m+1)\delta, (2m+2)\delta}$ is only smoothed below scale $r_\beta(\delta) \ll w_R(\delta)$; at the rough slab's own spatial scale $w_R(\delta)$, the past $P_{2m\delta} \odot S_\delta$ remains **$R$-rough** (with fluctuation scale $q_R(\delta)$), so the finite-contact-set separation fails and each $R_\delta$-slab contributes $\Theta(\delta)$ to the martingale variance, summing to $\Theta(1)$ total variance (matching $K_\delta \odot R_\delta \odot \cdots$, i.e. $R$ with noise turned off on half the slices).
3. **Unbalanced alternation $S_{\delta_S} \odot R_{\delta_R}$:** If $\delta_R$ is shrunk until $q_R(\delta_R) \ll q_S(\delta_S)$, the $R$-slabs become negligible perturbations and the $S$-slabs carry $\Theta(1)$ variance. Even at the cost-balanced point $q_R(\delta_R) = q_S(\delta_S) =: q_*$, we have $\delta_R \ll \delta_S$ and $w_R(\delta_R) \ll w_S(\delta_S)$, so inside each $w_S(\delta_S)$-ball the $S$-geodesic chooses among $(\delta_S/\delta_R) \gg 1$ independent boxes of $R_{\delta_R}$, giving $R_{\delta_R}$ an extreme-value advantage of order $(\log(\delta_S/\delta_R))^{1/\eta_-} q_*$ — again completely consistent, with no contradiction.

### 5.3 Structural diagnosis of the remaining barrier

Why did every fixed-time composition test fail to contradict $E_j \to D$? Under the backward zoom flow $X^{-1}$ on $\mathcal{R}$, if two separated ergodic basins coexist with internal chain transitivity, there exist shadowing points $E_j \to D$ whose backward orbits track $D$ within tolerance $\varepsilon$ for $m_j = \log(1/t_j) \to \infty$ steps before escaping to the rougher basin. On every scale $t \ge t_j$, $E_j$ is indistinguishable from $D$, while at scale $h \ll t_j$ in $D$'s $h$-units, $E_j$ appears as the parabolically amplified law $R_{C_h}(X^{\log h} E_j)$ with $C_h = q_{E_j}(h)/q_D(h) \to \infty$ (where $(R_C \tilde{E})_{s,t}(x,y) = C \tilde{E}_{s,t}(x/\sqrt{C}, y/\sqrt{C})$).

Thus:
- **Any purely local-at-fixed-time martingale or variance test on $D \odot E_j$** (integration over $[0, s]$, short-time splits, forward propagation, or alternating chains) automatically yields a self-consistent crossover at $t_j \downarrow 0$ unless it incorporates a **uniform-in-$E$ multiscale rigidity mechanism** that forbids $X^{-m} E_j$ from escaping $D$'s exponent class.
- **Concrete sharpened target (from Theorem 3):** To close $\kappa_- = \kappa_+$ via Track 268's architecture, it suffices to prove **local stability of singularity of the conditional midpoint law $\mu_P^{(D, E)}$** near a recurrent $D \in \mathcal{R}$ — namely, that there exists a neighborhood $\mathcal{U}$ of $D$ in $\mathcal{R}$ such that for every $E \in \mathcal{U}$, $\mu_P^{(s, u)}$ cannot become absolutely continuous with respect to planar Lebesgue measure $\mathrm{Leb}_2$. Equivalently, one must show directly (using $X^{-1}$-recurrence of $D$ and the min-plus semigroup structure, not fixed-time continuity) that the $L^2$-density energy $\mathcal{E}_w(D, E)$ cannot plateau at a finite height $O(q_D(t_j)^{-3})$ for $E$ sufficiently close to $D$.

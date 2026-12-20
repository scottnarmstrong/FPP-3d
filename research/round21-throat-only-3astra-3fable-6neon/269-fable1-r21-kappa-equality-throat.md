# Track 269 (Fable #1, round 21) — the $\kappa_- = \kappa_+$ throat

## 0. Verdict

**Not proved.** After this track, $\kappa_- = \kappa_+$ for isotropic 3D FPP is still open.

What the track does contain, each with a complete proof:

1. **Answer to the prime question (§1).** In $1+1$D the exponent is not produced by a contraction. It is produced by a *conserved amplitude of known scaling dimension* (Proposition 0). The same proposition gives the Riesz line $\frac{2-\gamma}{4+\gamma}$, and shows that this mechanism cannot lift: a CLT-type conserved amplitude in $d_\perp = 2$ would force $\kappa = 1$. The short-range $2+1$D exponent is of the second kind (a nonlinear eigenvalue), so a different mechanism is needed.
2. **A mechanism that does produce second-kind exponents in min-plus dynamics (§2, Theorem A).** Order preservation, an amplitude group commuting with the doubling map, and a self-normalised a priori domination by one fixed law (an *order unit*) give sub/super-multiplicativity of the fluctuation scale. No contraction, no fixed point and no two-copy coupling are used.
3. **The mechanism closes completely on the Migdal–Kadanoff (diamond) lattices (§3, Theorems 1–3).** For every diamond lattice ($b$ bonds in series, $k$ in parallel) and every log-concave edge-weight law, the fluctuation exponent exists, is the same for all log-concave laws, and the growth is regular uniformly over starting scales, with polylogarithmic error. The exponent is a nonlinear Perron–Frobenius eigenvalue with monotone two-sided Collatz–Wielandt brackets. To my knowledge this is the first unconditional proof that a non-integrable min-plus renormalisation has a unique exponent; two quick literature searches found no published proof, but I did not do a full literature review.
4. **The wall (§4).** Of the inputs of the diamond proof, exactly one is missing in $\mathbb{R}\times\mathbb{R}^2$: monotonicity of one doubling step in a shift-free order. I show where it breaks (non-exchangeable competitors under the parabola; coalescence atoms) and state the single scalar inequality (OU) that it would deliver.

Nothing in §3 is a proof about 3D FPP. It is a proof that the mechanism of §2 is not empty.

---

## 1. Why $1+1$D closes without integrability, and why that does not lift

Notation. For $D \in \mathcal{R}$ let $q_D(t)$ be the standard deviation of $D_{0,t}(0,0)$, normalised by $q_D(1) = 1$, and $w_D(t) = (t\,q_D(t))^{1/2}$. The zoom flow is $(\Phi_u D)_{s,t}(x,y) = q_D(e^u)^{-1} D_{e^u s, e^u t}(w_D(e^u)x, w_D(e^u)y)$; it preserves $K$, maps $\mathcal{R}$ into itself, and $q_D(e^{u+v}) = q_D(e^u)\,q_{\Phi_u D}(e^v)$.

**Proposition 0 (conserved amplitude).** Let $\mathcal{A} : \mathcal{R} \to [c, C] \subset (0,\infty)$ and $\alpha \in \mathbb{R}$, $\beta \neq 0$ satisfy
$$\mathcal{A}(\Phi_u D) = e^{\alpha u}\, q_D(e^u)^{-\beta}\, \mathcal{A}(D) \qquad (D \in \mathcal{R},\ u \ge 0).$$
Then $(c/C)^{1/|\beta|} e^{(\alpha/\beta)u} \le q_D(e^u) \le (C/c)^{1/|\beta|} e^{(\alpha/\beta) u}$ for all $D$ and $u$. In particular both uniform growth indices equal $\alpha/\beta$.

*Proof.* $q_D(e^u)^{\beta} = e^{\alpha u} \mathcal{A}(D)/\mathcal{A}(\Phi_u D) \in [e^{\alpha u} c/C,\ e^{\alpha u} C/c]$. $\square$

Three readings of this one line.

- **$d_\perp = 1$.** Take $\mathcal{A}(D)$ to be the short-distance diffusivity of the profile, $\lim_{r \to 0} r^{-1}\,\mathbb{E}\,(D_{0,1}(0,r) - D_{0,1}(0,0) - \text{mean})^2$. Under $\Phi_u$ lengths are multiplied by $w$ and heights divided by $q$, so $\mathcal{A}(\Phi_u D) = w\,q^{-2}\mathcal{A}(D) = e^{u/2} q^{-3/2}\mathcal{A}(D)$: $\alpha = \frac12$, $\beta = \frac32$, exponent $\frac13$. The whole content of a non-integrable $1+1$D proof is that this amplitude is finite, nonzero and the same at every time on the limit set. That is exactly what the squeeze $\frac{4-d}{8+d} \le \kappa \le \frac13$ says at $d = 1$ (roughness $2H = d_\perp$). No uniqueness of a fixed point is involved, and none is proved by it.
- **Riesz noise.** The coefficient $\mathcal{A}$ of the $|x|^{-\gamma}$ tail of the layer covariance is not renormalised. It transforms by $e^{u} w^{-\gamma} q^{-2} = e^{(1-\gamma/2)u} q^{-(2+\gamma/2)}$, so $\alpha/\beta = \frac{2-\gamma}{4+\gamma}$. The "line of fixed points" is Proposition 0 again.
- **$d_\perp = 2$, short range: no lift.** A finite nonzero amplitude of CLT type (a variance per unit transversal area, constant in time) would transform by $w^{2} q^{-2} = e^{u} q^{-1}$, giving $\alpha = \beta = 1$ and $q_D(e^u) \asymp e^{u}$. That contradicts $\kappa_+ < \frac13$. So on $\mathcal{R}$ every such amplitude is $0$ or $\infty$ (hyperuniformity), and the squeeze window $[\frac15, \frac13)$ stays open.

So the $1+1$D mechanism is a conservation law with a dimension count, and the dimension count fails in $d_\perp = 2$. An exponent that no conserved amplitude fixes is a self-similarity exponent of the second kind in Barenblatt's sense: a nonlinear eigenvalue of the doubling map. Where such exponents are proved to exist (for instance Kamin–Peletier–Vázquez for Barenblatt's filtration equation, and nonlinear Perron–Frobenius theory in general), the proof is always the same: a comparison principle together with a scaling group that commutes with the dynamics. The next two sections put min-plus doubling into that form and show that it works.

---

## 2. The order-unit principle

**Theorem A.** Let $\mathcal{K}$ be a set, $\mathcal{T} : \mathcal{K} \to \mathcal{K}$ a map, $(\mathcal{P}_\lambda)_{\lambda > 0}$ a group action on $\mathcal{K}$ with $\mathcal{T}\mathcal{P}_\lambda = \mathcal{P}_\lambda \mathcal{T}$, and $q : \mathcal{K} \to (0,\infty)$ with $q(\mathcal{P}_\lambda \nu) = \lambda q(\nu)$. Let $\preceq$ be a preorder on $\mathcal{K}$ such that for all $\mu \preceq \nu$:

- (M) $\mathcal{T}\mu \preceq \mathcal{T}\nu$;
- (E) $\mathcal{P}_\lambda\mu \preceq \mathcal{P}_\lambda \nu$ for all $\lambda > 0$;
- (N) $q(\mu) \le q(\nu)$.

Write $q_n(\nu) = q(\mathcal{T}^n \nu)$.

1. (*Upper unit.*) If $\omega \in \mathcal{K}$, $q(\omega) = 1$, and $\mathcal{T}^m \omega \preceq \mathcal{P}_{c\, q_m(\omega)}\,\omega$ for all $m \ge 0$, then $q_{m+n}(\omega) \le c\, q_m(\omega)\, q_n(\omega)$, and $\lim_n \frac1n \log q_n(\omega) = \inf_n \frac1n \log (c\,q_n(\omega))$ exists.
2. (*Lower unit.*) If instead $\mathcal{P}_{q_m(\omega)/c}\,\omega \preceq \mathcal{T}^m\omega$ for all $m$, then $q_{m+n}(\omega) \ge c^{-1} q_m(\omega) q_n(\omega)$ and $\lim_n \frac1n \log q_n(\omega) = \sup_n \frac1n\log(q_n(\omega)/c)$ exists.
3. (*Sandwich.*) If $\omega_\pm \in \mathcal{K}$ with $q(\omega_\pm) = 1$ satisfy $\mathcal{P}_{q(\nu)/c}\,\omega_- \preceq \nu \preceq \mathcal{P}_{c\,q(\nu)}\,\omega_+$ for every $\nu \in \mathcal{K}$, then for all $\nu \in \mathcal{K}$ and $m, n \ge 0$
$$c^{-1} q_n(\omega_-) \ \le\ \frac{q_{m+n}(\nu)}{q_m(\nu)} \ \le\ c\, q_n(\omega_+).$$
4. (*Collatz–Wielandt.*) If $\mathcal{T}\nu \preceq \mathcal{P}_\lambda \nu$ then $\mathcal{T}^{n+1}\nu \preceq \mathcal{P}_\lambda \mathcal{T}^n \nu$ and $q_{n+1}(\nu) \le \lambda q_n(\nu)$ for all $n$. Dually for $\mathcal{P}_\lambda\nu \preceq \mathcal{T}\nu$.

*Proof.* (1) Apply $\mathcal{T}^n$ to $\mathcal{T}^m\omega \preceq \mathcal{P}_{c q_m}\omega$ using (M) and commutation: $\mathcal{T}^{m+n}\omega \preceq \mathcal{P}_{c q_m}\mathcal{T}^n\omega$. By (N) and homogeneity, $q_{m+n} \le c\,q_m q_n$. Fekete's lemma applied to $\log(c\,q_n)$ gives the limit. (2) is the same with the inequalities reversed. (3) Apply the hypothesis to $\mathcal{T}^m \nu$, then $\mathcal{T}^n$, then (N). (4) $\mathcal{T}^{n+1}\nu = \mathcal{T}^n(\mathcal{T}\nu) \preceq \mathcal{T}^n \mathcal{P}_\lambda \nu = \mathcal{P}_\lambda \mathcal{T}^n\nu$, then (N). $\square$

Two comments. First, (1) needs only a one-sided comparison of an orbit with its own starting point. Second, the scalar consequence (one-sided quasi-multiplicativity gives a pointwise exponent) is already in the corpus; Theorem A is about where such an inequality can come from, namely a self-normalised domination, and item 3 says that full uniqueness reduces to *universality between the two order units*.

---

## 3. A complete instance: Migdal–Kadanoff (diamond) renormalisation with log-concave weights

### 3.1 Setting

Fix integers $b \ge 2$, $k \ge 1$. For a law $\nu$ on $\mathbb{R}$ let $\mathcal{T}\nu$ be the law of $\min_{1 \le i \le k} (X_{i,1} + \dots + X_{i,b})$ with $X_{i,l}$ i.i.d. $\nu$. Then $\mathcal{T}^n\nu$ is the law of the first-passage time across the level-$n$ diamond graph ($b^n$ edges per path, $(bk)^n$ edges) with i.i.d. $\nu$ weights. The pair $(b,k) = (2, 2^{d_\perp})$ is the Migdal–Kadanoff approximation of directed FPP with $d_\perp$ transversal dimensions. Write $c\nu + d$ for the law of $cX + d$; then $\mathcal{T}(c\nu + d) = c\,\mathcal{T}\nu + bd$ for $c > 0$. Let $\sigma_n(\nu)$ be the standard deviation of $\mathcal{T}^n\nu$.

$\mathrm{LC}$ is the set of non-degenerate laws with a log-concave density. For $\nu \in \mathrm{LC}$ with density $f$, quantile function $Q$, put $I_\nu(u) = f(Q(u))$ on $(0,1)$ (the isoperimetric profile), so $Q' = 1/I_\nu$. Note $I_{c\nu + d} = I_\nu / c$.

Dispersive order: $\mu \le_{\mathrm{disp}} \nu$ iff $Q_\nu - Q_\mu$ is nondecreasing on $(0,1)$; for laws in $\mathrm{LC}$ this is $I_\mu \ge I_\nu$ on $(0,1)$. It is invariant under shifts, compatible with scaling, and implies $\mathrm{sd}(\mu) \le \mathrm{sd}(\nu)$ (because $\nu$ is the image of $\mu$ under a map $\phi$ with $\phi(x) - \phi(x') \ge x - x'$ for $x > x'$, and the variance is $\frac12\mathbb{E}(X - X')^2$).

Facts used.

- (F1) $\mathrm{LC}$ is closed under convolution (Prékopa), under the minimum of i.i.d. copies (the density of the minimum is $k f \bar F^{k-1}$ and $\bar F$ is log-concave), under affine maps and under conditioning on an interval. Hence $\mathcal{T}(\mathrm{LC}) \subset \mathrm{LC}$.
- (F2) (Lewis–Thompson 1981; Shaked–Shanthikumar, *Stochastic Orders*, §3.B.) If $\mu \le_{\mathrm{disp}} \nu$ and $\rho \in \mathrm{LC}$, then $\mu \ast \rho \le_{\mathrm{disp}} \nu \ast \rho$.
- (F3) If $\mu \le_{\mathrm{disp}} \nu$ then the minimum of $k$ i.i.d. copies preserves the order, because $Q_{\min}(u) = Q(1 - (1-u)^{1/k})$ is the same reparametrisation of $u$ for both laws.
- **(M)** If $\mu, \nu \in \mathrm{LC}$ and $\mu \le_{\mathrm{disp}} \nu$, then $\mathcal{T}\mu \le_{\mathrm{disp}} \mathcal{T}\nu$. Proof: replace the $b$ convolution factors one at a time, $\mu^{\ast b} \le_{\mathrm{disp}} \mu^{\ast(b-1)} \ast \nu \le_{\mathrm{disp}} \dots \le_{\mathrm{disp}} \nu^{\ast b}$, each step being (F2) with the log-concave law $\rho = \mu^{\ast i} \ast \nu^{\ast (b-1-i)}$; then apply (F3).

So Theorem A applies with $\mathcal{K} = \mathrm{LC}$, $\mathcal{P}_\lambda$ = multiplication by $\lambda$, $q$ = standard deviation, $\preceq\ =\ \le_{\mathrm{disp}}$. What remains is to find order units.

Reference laws, both with unit variance: $\hat U$ uniform on $[-\sqrt3, \sqrt3]$, with $I_{\hat U} \equiv \frac{1}{2\sqrt3}$; and $\hat L$ with density $\frac{1}{\sqrt2}e^{-\sqrt2|x|}$, with $I_{\hat L}(u) = \sqrt2 \min(u, 1-u)$. Put
$$u_n = \sigma_n(\hat U), \qquad \ell_n = \sigma_n(\hat L), \qquad c_0 = \sqrt{24}.$$

### 3.2 Self-normalised isoperimetry: the order units

**Lemma B.** For every $\nu \in \mathrm{LC}$ with standard deviation $\sigma$,
$$\frac{\sigma}{c_0}\, \hat U \ \le_{\mathrm{disp}}\ \nu \ \le_{\mathrm{disp}}\ c_0\,\sigma\, \hat L .$$

*Proof.* Write $f = e^{-V}$ on the open support interval, $V$ convex. There $Q$ is locally absolutely continuous with $Q' = 1/I_\nu$, and $\frac{d}{du} I_\nu(u) = -V'(Q(u))$ almost everywhere, which is nonincreasing in $u$. So $I_\nu$ is concave and positive on $(0,1)$ (Bobkov's observation). Let $M = \sup I_\nu$.

For any $u_0$, concavity and positivity give $I_\nu(u) \ge I_\nu(u_0)\min\!\big(\frac{u}{u_0}, \frac{1-u}{1-u_0}\big) \ge I_\nu(u_0)\min(u, 1-u)$; taking the supremum over $u_0$, $I_\nu(u) \ge M \min(u, 1-u)$, which is the profile of $\frac{\sqrt2}{M}\hat L$. Hence $\nu \le_{\mathrm{disp}} \frac{\sqrt2}{M}\hat L$ and $\sigma \le \sqrt2/M$.

Also $I_\nu \le M$, which is the profile of $\frac{1}{2\sqrt3 M}\hat U$. Hence $\frac{1}{2\sqrt3 M}\hat U \le_{\mathrm{disp}} \nu$ and $\sigma \ge \frac{1}{2\sqrt3 M}$.

So $\frac{1}{2\sqrt3\,\sigma} \le M \le \frac{\sqrt2}{\sigma}$, and therefore $\nu \le_{\mathrm{disp}} \frac{\sqrt2}{M}\hat L \le_{\mathrm{disp}} 2\sqrt6\,\sigma \hat L$ and $\nu \ge_{\mathrm{disp}} \frac{1}{2\sqrt3 M}\hat U \ge_{\mathrm{disp}} \frac{\sigma}{2\sqrt6}\hat U$. $\square$

The point of the lemma is that the constant does not depend on $\nu$ and the comparison is at the scale of the law's *own* standard deviation. This is what a Lipschitz or Poincaré bound never gives for passage times (superconcentration); log-concavity gives it for free.

**Theorem 1 (extremal exponents and sandwich).** For every $\nu \in \mathrm{LC}$ and all $m, n \ge 0$,
$$\frac{u_n}{c_0} \ \le\ \frac{\sigma_{m+n}(\nu)}{\sigma_m(\nu)} \ \le\ c_0\, \ell_n. \tag{3.1}$$
Consequently $c_0\ell_n$ is submultiplicative, $u_n/c_0$ is supermultiplicative, and the limits
$$\kappa_L = \lim_n \tfrac1n \log_b \ell_n = \inf_n \tfrac1n\log_b(c_0\ell_n), \qquad \kappa_U = \lim_n \tfrac1n\log_b u_n = \sup_n \tfrac1n \log_b(u_n/c_0)$$
exist, with $\kappa_U \le \kappa_L$; every log-concave orbit has both uniform growth indices in $[\kappa_U, \kappa_L]$.

*Proof.* $\mathcal{T}^m\nu \in \mathrm{LC}$ by (F1). Lemma B and Theorem A(3) give (3.1). Taking $\nu = \hat L$ and $\nu = \hat U$ in (3.1) gives the sub- and super-multiplicativity, and Fekete's lemma gives the limits. $\kappa_U \le \kappa_L$ follows from (3.1) with $m = 0$. $\square$

### 3.3 The two order units have the same exponent

The Laplace and uniform laws are at infinite dispersive distance from each other (their profiles differ by an unbounded factor near $u = 0, 1$), so no comparison in the order can identify $\kappa_U$ and $\kappa_L$ directly. The identification comes from two facts: tails beyond quantile level $e^{-cj}$ are invisible for $j$ steps, and the dynamics rebuilds Laplace-like tails down to that level within $O(\log j)$ steps.

Let $U$ be the uniform law on $[0,1]$ and $T_m \sim \mathcal{T}^m U$, supported on $[0, N]$ with $N = b^m$; let $F_m, f_m, Q_m, I_m$ be its distribution function, density, quantile function and profile.

**Lemma T (tail regeneration).** Let $0 < \epsilon \le \frac14$ and $b^m \ge \log(1/\epsilon)$. Then for all $u \in (0,1)$,
$$I_m(u) \ \le\ A \max\!\big(\epsilon,\ \min(u, 1-u)\big), \qquad A = \tfrac43 e^2 (kb)^m .$$

*Proof.* Let $\rho_n = f_n/F_n$ and $h_n = f_n/(1 - F_n)$ on $(0, b^n)$. Since $T_n$ is log-concave, $\rho_n$ is nonincreasing and $h_n$ is nondecreasing.

*Step 1: recursions.* Let $F, f, \rho, h$ refer to $T_{n-1}$, let $S$ be the sum of $b$ independent copies and $S'$ the sum of $b-1$ of them. If $y_1 + \dots + y_b = x$ then some $y_i \ge x/b$. By exchangeability,
$$f_S(x) \le b\,\mathbb{E}\big[f(x - S')\,\mathbf{1}\lbrace x - S' \ge x/b \rbrace\big] \le b\,\rho(x/b)\,\mathbb{E}\,F(x - S') = b\,\rho(x/b)\,F_S(x),$$
using $f(y) = \rho(y)F(y) \le \rho(x/b)F(y)$ for $y \ge x/b$. For the minimum of $k$ copies, $F_{\min} = 1 - (1-F_S)^k \ge k F_S (1-F_S)^{k-1}$, so $f_{\min}/F_{\min} \le f_S/F_S$. Hence $\rho_n(x) \le b\,\rho_{n-1}(x/b)$. In the same way some $y_i \le x/b$, so $f_S(x) \le b\, h(x/b)\,(1 - F_S(x))$; and the hazard rate of the minimum is exactly $k$ times that of $S$. Hence $h_n(x) \le kb\, h_{n-1}(x/b)$. Iterating down to the uniform law, where $\rho_0(y) = 1/y$ and $h_0(y) = 1/(1-y)$,
$$\rho_m(x) \le \frac{N^2}{x}, \qquad h_m(x) \le \frac{(kb)^m}{1 - x/N} \qquad (0 < x < N).$$

*Step 2: quantile locations.* The level-$m$ graph has at most $k^{N}$ paths, each with $N$ edges, and $\mathbb{P}(U_1 + \dots + U_N \le x) \le x^N/N! \le (ex/N)^N$. So $F_m(x) \le (ekx/N)^N$. If $F_m(x) = \epsilon$ then $ekx/N \ge \epsilon^{1/N} \ge e^{-1}$, that is $Q_m(\epsilon) \ge N/(e^2 k)$. Along one fixed path, $1 - F_m(x) \le \mathbb{P}(\sum_i (1 - U_i) < N - x) \le (e(1 - x/N))^N$, so $1 - Q_m(1-\epsilon)/N \ge e^{-2}$.

*Step 3.* For $u \in [\epsilon, \frac12]$: $I_m(u) = u\,\rho_m(Q_m(u)) \le u\,\rho_m(Q_m(\epsilon)) \le u\,e^2 k N$. For $u \in [\frac12, 1-\epsilon]$: $I_m(u) = (1-u)\,h_m(Q_m(u)) \le (1-u)\,e^2 (kb)^m$. For $u < \epsilon$: $I_m$ is concave, so either it is nondecreasing on $(0,\epsilon]$ and $I_m(u) \le I_m(\epsilon)$, or its maximum $M$ is attained at some $u^\ast < \epsilon$ and then $I_m(\epsilon) \ge M\frac{1-\epsilon}{1-u^\ast} \ge (1-\epsilon) M$; in both cases $I_m(u) \le I_m(\epsilon)/(1-\epsilon) \le \frac43 e^2 kN\epsilon$. Symmetrically for $u > 1-\epsilon$. Since $kN \le (kb)^m$, the claim follows. $\square$

**Theorem 2 (existence and universality of the exponent).** There are $\kappa = \kappa(b,k) \in \mathbb{R}$, $C_1 < \infty$ and $p \ge 0$, depending only on $(b,k)$, such that
$$\ell_n \ \le\ C_1\, n^{p}\, u_n \qquad (n \ge 1). \tag{3.2}$$
Consequently $\kappa_U = \kappa_L = \kappa$, and for every $\nu \in \mathrm{LC}$ and all $m \ge 0$, $n \ge 1$,
$$\frac{b^{\kappa n}}{c_0^2 C_1 n^p} \ \le\ \frac{\sigma_{m+n}(\nu)}{\sigma_m(\nu)} \ \le\ c_0^2 C_1\, n^p\, b^{\kappa n}. \tag{3.3}$$
In particular $\lim_n \frac1n \log_b \sigma_n(\nu) = \kappa$ for every log-concave edge-weight law, and the uniform lower and upper growth indices coincide.

*Proof.* Let $L$ be the standard Laplace law (density $\frac12 e^{-|x|}$), so $\sigma_n(L) = \sqrt2\,\ell_n$ and $\sigma_n(U) = u_n/\sqrt{12}$. Fix $j$ and put $\epsilon = e^{-c_1 j}$ with $c_1 = 4\log\!\big(b\sqrt{bk}\,c_0/u_1\big) + 4$, and let $m$ be the least integer with $b^m \ge \log(1/\epsilon) = c_1 j$. Take $j \ge j_0$ so that $\epsilon \le \frac14$, $m \ge 1$ and the estimate at the end of Step 2 holds.

*Step 1: a truncated Laplace law below the uniform orbit.* Let $x_\epsilon = \log\frac{1}{2\epsilon}$ and let $L_\epsilon$ be $L$ conditioned on $[-x_\epsilon, x_\epsilon]$; it is log-concave. With $v = \epsilon + (1-2\epsilon)u$ one has $I_{L_\epsilon}(u) = \frac{\min(v, 1-v)}{1-2\epsilon} \ge \max\!\big(\epsilon, \tfrac12\min(u,1-u)\big)$. By Lemma T, $I_m \le 2A\, I_{L_\epsilon}$ on $(0,1)$, that is $L_\epsilon \le_{\mathrm{disp}} 2A\,\mathcal{T}^m U$. Both laws are log-concave, so by (M) applied $j$ times, $\mathcal{T}^j L_\epsilon \le_{\mathrm{disp}} 2A\,\mathcal{T}^{m+j}U$, and
$$\sigma_j(L_\epsilon) \le 2A\,\sigma_{m+j}(U).$$

*Step 2: truncation is invisible for $j$ steps.* Let $(X_e)$ be i.i.d. $L$ on the $(bk)^j$ edges of the level-$j$ graph. Put $\tilde X_e = X_e$ if $|X_e| \le x_\epsilon$ and otherwise $\tilde X_e = X'_e$, an independent sample of $L_\epsilon$; then $(\tilde X_e)$ are i.i.d. $L_\epsilon$. Let $T, \tilde T$ be the two passage times and $G$ the event that $X_e = \tilde X_e$ for all $e$, so $\mathbb{P}(G^c) \le 2\epsilon (bk)^j$ and $T = \tilde T$ on $G$. Every path has $b^j$ edges, so $|T| \le b^j \max_e |X_e|$ and $|\tilde T| \le b^j x_\epsilon$; and $\mathbb{E}\max_e |X_e|^4 \le 24 (bk)^j$. By Hölder,
$$|\sigma_j(L) - \sigma_j(L_\epsilon)| \le \|T - \tilde T\|_2 \le \big(2\epsilon (bk)^j\big)^{1/4}\, b^j\,\big((24 (bk)^j)^{1/4} + x_\epsilon\big) \le (u_1/c_0)^j e^{-j}\, 2^{1/4}\big(24^{1/4} + c_1 j\big),$$
by the choice of $c_1$. On the other hand, by (3.1) and supermultiplicativity of $u_n/c_0$, $\sigma_j(L) = \sqrt2\,\ell_j \ge \sqrt2\, u_j/c_0 \ge \sqrt2\,(u_1/c_0)^j$. So for $j \ge j_0$ the error is at most $\frac12 \sigma_j(L)$, and $\sigma_j(L) \le 2\sigma_j(L_\epsilon)$.

*Step 3.* Combining, and using (3.1) in the form $u_{m+j} \le c_0\,\ell_m\,u_j$,
$$\sqrt2\,\ell_j = \sigma_j(L) \le 4A\,\sigma_{m+j}(U) = \frac{4A}{\sqrt{12}}\,u_{m+j} \le \frac{4A\,c_0}{\sqrt{12}}\,\ell_m\, u_j, \qquad\text{so}\qquad \ell_j \le 4A\,\ell_m\,u_j .$$
Now $A = \frac43 e^2 (kb)^m$, $c_0\ell_m \le (c_0\ell_1)^m$ by submultiplicativity, and $m \le 1 + \log_b(c_1 j)$. Hence $A\,\ell_m \le C\,(c_1 j)^{p}$ with $p = \max\!\big(0, \log_b(kb\,c_0\ell_1)\big)$, which is (3.2) for $j \ge j_0$; smaller $j$ are absorbed in $C_1$.

*Step 4.* By Fekete, $\ell_n \ge b^{\kappa_L n}/c_0$ and $u_n \le c_0\, b^{\kappa_U n}$. With (3.2), $b^{\kappa_L n} \le c_0^2 C_1 n^p\, b^{\kappa_U n}$ for all $n$, so $\kappa_L \le \kappa_U$; with Theorem 1, $\kappa_L = \kappa_U =: \kappa$. Then $b^{\kappa n}/(c_0 C_1 n^p) \le u_n \le c_0 b^{\kappa n}$ and $b^{\kappa n}/c_0 \le \ell_n \le c_0 C_1 n^p b^{\kappa n}$, and (3.1) gives (3.3). $\square$

**Theorem 3 (the exponent as a nonlinear Perron–Frobenius eigenvalue).** For $\nu \in \mathrm{LC}$ let
$$\Lambda^+(\nu) = \sup_{u \in (0,1)} \frac{I_\nu(u)}{I_{\mathcal{T}\nu}(u)}, \qquad \Lambda^-(\nu) = \inf_{u\in(0,1)} \frac{I_\nu(u)}{I_{\mathcal{T}\nu}(u)},$$
the best constants in $\Lambda^-\nu \le_{\mathrm{disp}} \mathcal{T}\nu \le_{\mathrm{disp}} \Lambda^+\nu$. Then $n \mapsto \Lambda^+(\mathcal{T}^n\nu)$ is nonincreasing, $n \mapsto \Lambda^-(\mathcal{T}^n \nu)$ is nondecreasing, and
$$\Lambda^-(\nu) \ \le\ b^{\kappa} \ \le\ \Lambda^+(\nu) .$$
Moreover $\Lambda^+(\hat L) \le c_0 \ell_1 < \infty$ and $\Lambda^-(\hat U) \ge u_1/c_0 > 0$, so the brackets $\Lambda^-(\mathcal{T}^n\hat U) \le b^\kappa \le \Lambda^+(\mathcal{T}^n \hat L)$ are nontrivial and monotone in $n$.

*Proof.* Monotonicity and $\sigma_n(\nu) \le \Lambda^+(\nu)^n \sigma_0(\nu)$ are Theorem A(4). By (3.3) with $m = 0$, $\sigma_n(\nu) \ge \sigma_0(\nu)\, b^{\kappa n}/(c_0^2C_1 n^p)$, so $b^\kappa \le \Lambda^+(\nu)$; the lower bound is dual. The last two bounds are Lemma B applied to $\mathcal{T}\hat L$ and $\mathcal{T}\hat U$. $\square$

Every log-concave trial law therefore gives a rigorous two-sided bound on $\kappa$ from a single renormalisation step.

### 3.4 What is and is not proved here, and what is used

- Not proved: existence of a fixed point, convergence of normalised laws, a contraction rate, or that the brackets of Theorem 3 close. None of these is needed for Theorem 2.
- Used: (a) the *same* map $\mathcal{T}$ at every level, (b) log-concavity, (c) i.i.d. branches. If the branching number varies with the level along a non-uniquely-ergodic sequence, (M) and Lemma B still hold at each step but Theorem A does not apply, because the map after level $m$ is not the map before it; that is how the level-dependent diamond decoys keep $\kappa_- < \kappa_+$. Heavy-tailed (non-log-concave) weights leave the cone. So the argument is not blind to the known counterexample classes.
- The theorem holds verbatim for any recursion that applies independent sums and minima of i.i.d. copies in a fixed pattern.

### 3.5 Deterministic check (single core)

Script `track269/diamond_order_unit.py`, log `track269/run40.log`. No Monte Carlo: direct convolution on a grid of 8961 points, 40 levels, three starting laws (uniform, Laplace, Gaussian), three lattices. Run with `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`; total time 6 seconds.

| $(b,k)$ | local exponent at levels 30–40 (all three orbits agree) | $\ell_{40}/u_{40}$ | $\max_{m,n} \frac{\ell_{m+n}}{\ell_m\ell_n}$ (theorem: $\le 4.90$) | $\min_{m,n}\frac{u_{m+n}}{u_m u_n}$ (theorem: $\ge 0.204$) | brackets $[\log_b\Lambda^-(\mathcal{T}^{39}\hat U),\ \log_b \Lambda^+(\mathcal{T}^{39}\hat L)]$ |
|---|---|---|---|---|---|
| $(2,2)$ | 0.29877 | 1.5703 | 1.0847 | 0.9843 | [0.29862, 0.29877] |
| $(2,4)$ | 0.20518 | 3.1284 | 1.1257 | 0.9698 | [0.20499, 0.20519] |
| $(3,2)$ | 0.35543 | 1.1977 | 1.0528 | 1.0001 | [0.35532, 0.35543] |

Further checks in the log: the ratio $\ell_n/u_n$ converges (so (3.2) holds with room: no polynomial growth is visible); Lemma B holds on every iterate ($\sup I = 0.7071 \le \sqrt2$, $\inf I/\min(u,1-u) = 0.5787 \ge 12^{-1/2}$); the brackets are monotone at every level on all three lattices (every increment of $\Lambda^+$ along the Laplace orbit is negative, every increment of $\Lambda^-$ along the uniform orbit is positive); and the relation $N(0,1) \le_{\mathrm{disp}} \sqrt\pi\,\hat L$ persists for 40 levels with minimal quantile-density ratio $1.00001 \ge 1$.

Caveats. The brackets are evaluated on $u \in [10^{-9}, 1-10^{-9}]$ in floating point, so they are illustrations, not certificates; the residual gap of about $10^{-4}$ between the two ends is grid and tail resolution. The numbers confirm the theorems; they are not part of any proof.

---

## 4. The Euclidean wall

### 4.1 What transfers and what does not

Theorem A is abstract and applies verbatim to Euclidean doubling: in parabolic coordinates the block field $E(x,y)$ evolves by $(\mathcal{T}E)(x,z) = \min_y \big(E(\sqrt2 x, y) + E'(y, \sqrt2 z)\big)$ with an independent copy $E'$, the amplitude group $(\mathcal{P}_\lambda E)(x,y) = \lambda E(x/\sqrt\lambda, y/\sqrt\lambda)$ commutes with $\mathcal{T}$ and fixes the kinetic term, and $q$ is the standard deviation at the origin.

| ingredient of §3 | diamond | $\mathbb{R}\times\mathbb{R}^2$ |
|---|---|---|
| same doubling map at every scale, commuting amplitude group | yes | yes |
| shift-free preorder with (M), (E), (N) | $\le_{\mathrm{disp}}$ on one-point laws | **missing** |
| self-normalised order units (Lemma B) | from log-concavity | would come with the cone |
| tail regeneration (Lemma T) | elementary | plausible given the stretched-exponential tails of the base; not checked |

Exactly one line is open. The diamond proof of (M) has two halves: sums (Lewis–Thompson, a total-positivity statement on the value axis) and minima (reparametrisation of the quantile level). The second half is where it breaks.

**Remark 4.1 (the minimum step needs exchangeable competitors).** Let $X_1, X_2$ be i.i.d. uniform on $[0,1]$ and $Y_i = 1.2\,X_i$, so $X_i \le_{\mathrm{disp}} Y_i$. Compare $Z_X = \min(X_1, X_2 + 0.6)$ with $Z_Y = \min(Y_1, Y_2 + 0.6) = 1.2\,\min(X_1, X_2 + 0.5)$. For $u \in (0.5, 0.6)$ the quantile density of $Z_X$ is $1$, while that of $Z_Y$ is $1.2/(2.5 - 2t)$ with $t = Q(u) \in (0.5, 0.57)$, which lies in $(0.80, 0.89)$. So $Z_X \not\le_{\mathrm{disp}} Z_Y$: with a deterministic offset between competitors, even a pure rescaling of the noise is not dispersively monotone through one minimum. In the Euclidean step the offsets are the parabola $|y|^2$, so no order defined on one-point marginals can satisfy (M); the only maps that are trivially compatible are the coherent ones $\mathcal{P}_\lambda$, which form a group, not a cone.

**Remark 4.2 (joint log-concavity is destroyed by coalescence).** If $X_1, X_2, X_3$ are i.i.d. with a density, the law of $(\min(X_1,X_2), \min(X_1,X_3))$ puts mass $\frac13$ on the diagonal and mass $\frac23$ off it. A log-concave measure is absolutely continuous on the affine hull of its support, so this law is not log-concave. Hence the cone of §3 has no field-level analogue of the form "all finite-dimensional marginals log-concave": geodesic coalescence produces exactly these atoms. Any Euclidean cone must be defined modulo coalescence, and any Euclidean order must see the parabola.

These two remarks are the precise content of "the hierarchical proof does not lift". They are not a claim that no order exists.

### 4.2 The single missing inequality

In its weakest, scalar form the output of the missing step (M) is the following.

> **(OU)** There are $C < \infty$ and $n_0$ such that for all real $n \ge n_0$ and $M \ge 1$
> $$\frac{a(nM)}{a(n)} \ \le\ C\,\frac{a(n_0 M)}{a(n_0)} .$$

In words: coarse-graining never increases the future growth of fluctuations by more than a constant factor; the microscopic metric is an upper order unit along its own renormalisation orbit. The dual statement (OU$'$) has $\ge c > 0$ in place of $\le C$. (The model is a continuum metric, so $a(t)$ is defined for real $t$; by the regularity of $a$ in the base, integer arguments would do as well.)

**Proposition 4.3.** (OU) or (OU$'$) implies that $\lim_{t\to\infty} \log a(t)/\log t$ exists, which is $\kappa_- = \kappa_+$ as defined in the brief. (OU) and (OU$'$) together imply $C^{-1} M^{\kappa} \le a(n_0M)/a(n_0) \le c^{-1} M^{\kappa}$ and hence $a(nM)/a(n) \asymp M^\kappa$ uniformly in $n \ge n_0$, which is equality of the uniform growth indices.

*Proof.* Put $\alpha(M) = a(n_0M)/a(n_0)$ for real $M \ge 1$. Taking $n = n_0M_1$ in (OU) gives $\alpha(M_1M_2) \le C\alpha(M_1)\alpha(M_2)$, so $v(s) = \log(C\alpha(e^s))$ is subadditive on $[0,\infty)$; it is locally bounded because $a$ is bounded above and below on compact sets. By Fekete's lemma $\lim_s v(s)/s = \inf_s v(s)/s =: \kappa$ exists, which is the first claim, and $v(s) \ge \kappa s$, that is $\alpha(M) \ge C^{-1}M^\kappa$. Under (OU$'$), $v'(s) = \log(c\,\alpha(e^s))$ is superadditive, the limit exists and equals $\sup_s v'(s)/s$, and $\alpha(M) \le c^{-1}M^{\kappa}$. With both, the two bounds on $\alpha$ hold with the same $\kappa$, and (OU), (OU$'$) transfer them to $a(nM)/a(n)$. $\square$

On the limit set, (OU) says $\sup_{D \in \mathcal{R}} q_D(M) \le C\alpha(M)$. The functions $Q^+(M) = \sup_{\mathcal{R}} q_D(M)$ and $Q^-(M) = \inf_{\mathcal{R}} q_D(M)$ are exactly sub- and super-multiplicative by the cocycle identity, so they are the Euclidean counterparts of $\ell_n$ and $u_n$, and the uniform statement $\kappa_- = \kappa_+$ is the Euclidean counterpart of (3.2): $Q^+(M) \le M^{o(1)} Q^-(M)$. What §3 adds to this familiar picture is that on diamonds the extremal elements are *explicit* (Laplace and uniform), *universal* (they bound every law in the cone at its own scale), and differ only in their tails, which the dynamics erases in $O(\log j)$ steps. That is why the gap between them could be closed there.

(OU) is false for scale-drifting long-range noise, so any proof must use short-range independence at the step where the microscopic law is shown to be an order unit. In §3 that step is Lemma B, and independence enters through closure of the cone under minima of independent branches.

### 4.3 What a proof of (OU) has to contain

Stated as a target, not as a result:

> Find a class of laws of shear-invariant directed-metric increments containing all block laws, and a preorder on it that is (i) invariant under adding $c\,(t-s)$, (ii) preserved by $\mathcal{P}_\lambda$, (iii) preserved by one min-plus composition of independent increments, (iv) monotone for the standard deviation at a point, and for which (v) every block law is dominated, at its own scale, by the block law at one fixed scale $n_0$.

By the argument of Theorem A(1), applied to compositions of arbitrary durations, (i)–(v) give (OU). Remarks 4.1 and 4.2 say that (iii) cannot be achieved by an order on marginals and that the class cannot be a cone of jointly log-concave laws. Item (v) is the analogue of Lemma B, a self-normalised isoperimetric inequality for block passage times; it is the statement that superconcentration is uniform across scales, and I do not know how to prove it without (iii).

Other routes examined in this track gave only trivial bounds, for the same reason each time (the linear drift term dominates every convexity inequality): pathwise concavity of the passage time in the noise amplitude under the exact scale-to-coupling covariance of the white-in-time model; Gaussian comparison applied to the mean excess; large-deviation and virial identities. I do not list them further.

---

## 5. Reproducibility

- `track269/diamond_order_unit.py` — the deterministic check of §3.5.
- `track269/run40.log` — its output for 40 levels on $(2,2)$, $(2,4)$, $(3,2)$.
- Command: `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19 python3 diamond_order_unit.py 40`.

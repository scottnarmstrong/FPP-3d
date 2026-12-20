# Track 224 (Round 19, Squad A) · Closing the Standalone Gaussian Benchmark $D_2^{\mathrm{ann}}(B_{2/5}, d=2) > 4/5$: Planar-Cone Reformulation, Three Ceiling Theorems, the True 1D-BM Mechanism, and the Exact Remaining Lemma

## 0. Executive Summary and Verdict

**Verdict.** I did **not** prove $D_2^{\mathrm{ann}}(B_{2/5}, 2) > 4/5$, and the benchmark is still **open**. I found no argument that closes it, and every candidate mechanism in Angles 1–3 either fails a hard test or hits a ceiling I prove below. What this track adds is a sharper map of the problem:

1. **Exact planar-cone reformulation (Theorem 1).** The $\rho$-correlated two-copy positivity event equals the event that a planar field with two i.i.d. components, $Z = (X^{(1)}, X^{(2)})$, stays inside a planar cone $W_\Theta$ of opening $\Theta = \pi - \arccos\rho$. That is $\Theta = 2\pi/3$ at $\rho = 1/2$. Write $\theta(\Theta)$ for the Lamperti cone-persistence exponent and $R(\Theta) := \theta(\Theta)/\theta(\pi)$ for the **cone ratio**, where $\theta(\pi) = d$. Then $D_2^{\mathrm{ann}} \ge d\,(R(2\pi/3) - 1)$, so the benchmark needs **$R(2\pi/3) > 7/5$**. Calibration: $R = 4/3$ in the rough limit (Nelson-sharp); $R = 3/2$ for 1D Brownian motion and for 2D product Brownian motion; Track 221's measurement implies $R \approx 1.46$–$1.475$ for 2D $B_{2/5}$. The two exactly known anchors are $\theta(\pi/2) = 2\theta(\pi)$, which holds for every Gaussian field, and $\theta(\pi) = d$. Both are **already Nelson-sharp**, so they carry no extra information.
2. **Three ceiling theorems (Theorem 2).** These rule out three families of methods.
   - **(a) Structure-free bounds.** No structure-free inequality can beat $2/3$: Gaussian Brascamp–Lieb with any number of extra rotated copies, Borell noise stability, and Nelson all stop there. The optimal Brascamp–Lieb exponent is exactly $2/(1+\rho)$, and spreading the copies uniformly over the arc gives only $1.0947$.
   - **(b) Cone structure.** By Baernstein–Taylor spherical rearrangement, *circular cones maximise two-copy noise stability among all cones of the same Gaussian measure*. In infinite dimension, however, circular cones of fixed measure become half-spaces. So scale invariance of the positivity event **alone gives nothing** past $2/3$.
   - **(c) Barycenter data.** Any bound that depends only on $\gamma(A)$, the barycenter norm $|b_A|^2 = 2 r^* T$, convexity, and invariance under a group with a one-dimensional fixed space is capped at $\Psi(r^*) = (b-1)d - (b-a)r^*$, where $a = 4/3$ and $b = 8/5$. For 1D Brownian motion this is $\Psi = 0.430235$, against an exact value of $0.5$. For $B_{2/5}$ at $r^* \approx 1.513$ it is $\Psi = 0.796533 < 0.8$. This ceiling reaches $4/5$ **iff $r^* < 3/2$**, which generalises Track 211 Theorem 3 from one particular bound to a whole class of methods. I also show that Track 211's sufficient condition "$b_* > 1.74$" does not follow from its own envelopes. Its lower (kink) envelope is **independent of $b$** and equals $0.7190$. What is actually missing is a quantitative lower bound on the tail of $J(m)$ over the window $m \in [2.69, 3.18]$.
3. **The true mechanism in 1D Brownian motion (Theorem 3).** In 1D BM the two-copy conditioned ensemble is the Dirichlet ground state of a 2D Ornstein–Uhlenbeck process in a $2\pi/3$ wedge, which I solve exactly. The extra exponent $1/4$ per side is a **bulk angular-confinement cost**. It is *not* the near-zero pinching of $S$ proposed in Track 211 §3(ii). Under the two-copy law, $S$ moves *away* from zero: $\mathbb{P}(S < \varepsilon) \sim \varepsilon^{5}$, against $\varepsilon^3$ for one copy. Also $\mathbb{E}[S]$ rises from $1.5958$ to $1.9795$ and $\mathbb{E}[A^2]$ falls from $1$ to $0.6393$. As a consequence, **Angle 2 in the form posed**, a memoryless conditional bound on $\mathbb{P}_A(|A| < \sqrt3 S \mid S)$ via Anderson, Khatri–Šidák or Gaussian-correlation sampling, is **capped at $D_2 \le 0.0831$ for 1D BM**. That is worse than Track 211's $0.396$, against an exact $0.5$. A successful Angle 2 must keep the memory of $A$.
4. **Angle 3 dead ends and supporting numerics (§4).**
   - Lamperti-time Slepian shifts give only an $O(1)$ gain; this is exact for the Ornstein–Uhlenbeck case.
   - Restricting to Chentsov/Radon line slices gives only $D_2 \ge 0$.
   - A Borell block-decoupling heuristic predicts $R \ge 1.4$ whenever the effective correlation blocks have single-copy probability above about $10^{-5}$. This is consistent with the data but not provable with current decoupling tools.
   - New single-core 1D fBM cone-ratio measurements (§4.3) give $R(\alpha) = 1.48$–$1.51$ for $\alpha \in \{0.2, 0.3, 0.4, 0.5\}$. The Brownian-motion control gives $1.50$–$1.53$ against an exact $1.5$, so in the accessible window $T \le 4$ the 1D ratio is flat at the Markov value.
   - Back-solving from exact or measured values gives an *effective* zero-mean two-copy exponent of $b_{\mathrm{eff}} \approx 1.79$ in 1D BM, close to the 1D strip constant $1.8197$, and $b_{\mathrm{eff}} \approx 1.87$–$1.92$ in 2D $B_{2/5}$. Both are comfortably above the Track 211 requirement of about $1.61$.

**The exact remaining lemma (§5)** reduces to one statement about a single field and the two-copy exponent of its zero-mean $\ell_\infty$ cone. Let $u(m) := m^2/(2 S_{0,2}(2/5))$ and let $b(m)$ be the two-copy exponent of the $G$-invariant zero-mean positivity cone $K_T(m)$. The benchmark follows if
$$\inf_{0 < m < 3.18}\Big(\tfrac43\, u(m) + b(m)\, J_{2,2/5}(m)\Big) > 2.8 .$$
A **necessary** single-copy precondition, valid for every $b \le 2$, is $J_{2,2/5}(m) > 1.4 - \tfrac{2}{3}u(m)$ on $(0, 3.18)$. This holds at $m = m^*$ with margin $0.096$, and at $m = 3$ it requires $J > 0.147$, compared with the proven floor $0.121$.

### Status Table

| # | Result | Status | Impact on the $4/5$ benchmark |
| :-: | :--- | :-: | :--- |
| 1 | **Thm 1**: planar-cone reformulation; $D_2 \ge d(R-1)$; exact anchors $\theta(\pi/2) = 2\theta(\pi)$, $\theta(\pi) = d$; Nelson envelope $R \ge 1/\sin^2(\Theta/2)$ | **Proved** | Restates the benchmark as $R(2\pi/3) > 7/5$; both anchors are Nelson-sharp |
| 2a | **Thm 2(a)**: structure-free ceiling (Brascamp–Lieb with any number of copies, Borell) is exactly $2/(1+\rho)$ | **Proved** | Any proof must use $\alpha > 0$ spatial structure |
| 2b | **Thm 2(b)**: cone Borell theorem (circular cones are extremal) and its infinite-dimensional collapse to half-spaces | **Proved** | Scale invariance alone gives nothing |
| 2c | **Thm 2(c)**: $(p, b_A, G)$-ceiling $\Psi(r^*) = (b-1)d - (b-a) r^*$; audit of "$b_* > 1.74$" | **Proved** | Reaches $4/5$ iff $r^* < 3/2$; the real gap is the tail of $J(m)$ |
| 3 | **Thm 3**: exact two-copy ensemble for 1D BM; angular (not pinching) mechanism; Angle 2 memoryless cap $0.0831$ | **Proved** (cap evaluated by numerical quadrature) | Corrects Track 211 §3(ii); rules out Angle 2 as posed |
| 4 | Angle 3 dead ends, Borell-block heuristic, 1D fBM $R(\alpha)$ data, $b_{\mathrm{eff}}$ diagnostics | Proved / numerical | Points to $b(m) \ge 1.61$ together with the $J$ tail as the true obstruction |
| 5 | Lemma A$^\star$ (sharpened A1) and Lemma C$^\star$ (angular persistence) | **Open** | The exact remaining input |

---

## 1. Planar-Cone Reformulation and Exact Anchors

Let $\mathcal T$ be any index set and $X$ a centered Gaussian field on $\mathcal T$ with covariance $C$. Let $X^{(1)}, X^{(2)}$ be i.i.d. copies and set $Z := (X^{(1)}, X^{(2)}) : \mathcal T \to \mathbb R^2$. For $n \in S^1$ put $X_n := n \cdot Z$, which is again a copy of $X$. For $\Theta \in (0, \pi]$ let $W_\Theta := \{z \in \mathbb R^2 : |\arg z| < \Theta/2\}$ be the open planar cone of opening $\Theta$ bisected by $e_1$.

**Theorem 1 (Planar-cone reformulation).**
1. *(Exact identity.)* Let $(U, V)$ be any $\rho$-correlated pair of copies of $X$, meaning $\mathrm{Cov}(U(x), V(y)) = \rho\, C(x, y)$ with $\rho \in (-1, 1)$. Then, for every $\mathcal T' \subset \mathcal T$,
$$\mathbb P\big(U > 0,\ V > 0 \text{ on } \mathcal T'\big) \;=\; \mathbb P\big(Z(x) \in W_\Theta\ \ \forall x \in \mathcal T'\big), \qquad \Theta := \pi - \arccos\rho .$$
Equivalently, with $S := X^{(1)}$ and $A := X^{(2)}$ i.i.d., this equals $\mathbb P(|A| < \tan(\Theta/2)\, S \text{ on } \mathcal T')$. At $\rho = 1/2$ we get $\Theta = 2\pi/3$ and $\tan(\Theta/2) = \sqrt3$, which is exactly Track 211 (3.4).
2. *(Exact anchors and Nelson envelope.)* Write $p_\Theta := \mathbb P(Z \in W_\Theta \text{ on } \mathcal T')$. Then $p_{\pi/2} = p_\pi^2$ exactly, for every Gaussian field. Moreover, for $\Theta \in [\pi/2, \pi]$,
$$p_\pi^2 \;\le\; p_\Theta \;\le\; p_\pi^{1/\sin^2(\Theta/2)} .$$
At $\Theta = 2\pi/3$ the upper bound is $p_\pi^{4/3}$.
3. *(Lamperti exponents and the benchmark.)* Take $X = \widehat B_\alpha$, the pinned Lamperti field of Track 211 (2.4)–(2.5) on $[0,T] \times S^{d-1}$, and set $\theta(\Theta) := \liminf_T -\frac1T \log p_\Theta(T)$ and $R(\Theta) := \theta(\Theta)/d$. Then $\theta(\pi) = d$, $\theta(\pi/2) = 2d$, $R(\Theta) \ge 1/\sin^2(\Theta/2)$, and
$$\underline D_2^{\mathrm{ann}}(B_\alpha, d;\, \rho) \;\ge\; d\,\big(R(\pi - \arccos\rho) - 1\big).$$
In particular, **$D_2^{\mathrm{ann}}(B_{2/5}, 2) > 4/5 \Longleftarrow R(2\pi/3) > 7/5$**.

*Proof.*

(1) Pick unit vectors $n_1, n_2$ with $n_1 \cdot n_2 = \rho$. The pair $(X_{n_1}, X_{n_2})$ is jointly Gaussian with $\mathrm{Cov}(X_{n_i}(x), X_{n_j}(y)) = (n_i \cdot n_j)\, C(x, y)$, so it has the law of $(U, V)$. Now $\{X_{n_1} > 0,\ X_{n_2} > 0\} = \{Z \in H_{n_1} \cap H_{n_2}\}$, where $H_n := \{z : z \cdot n > 0\}$. The angle between the two normals is $\psi = \arccos\rho$, so $H_{n_1} \cap H_{n_2}$ is a cone of opening $\pi - \psi$. Rotating so that its bisector is $e_1$ gives $W_\Theta$, and the law of $Z$ is invariant under rotations of the target plane because the components are i.i.d. In the bisector frame we have $z \in W_\Theta \iff |z_2| < \tan(\Theta/2)\, z_1$.

(2) The quadrant $W_{\pi/2}$ is the image under a rotation of $\{z_1 > 0, z_2 > 0\}$, whose probability is $\mathbb P(X^{(1)} > 0)\,\mathbb P(X^{(2)} > 0) = p_\pi^2$ by independence.

For the upper bound, use the correlation $\rho = -\cos\Theta \ge 0$. Then $1 + \rho = 2\sin^2(\Theta/2)$, and Nelson's inequality $\langle \mathbf 1_K, P_\rho \mathbf 1_K\rangle \le \gamma(K)^{2/(1+\rho)}$ gives the claim.

For the lower bound, $\Theta \ge \pi/2$ means $\rho \ge 0$, so $W_\Theta \supset W_{\pi/2}$ after rotation.

(3) Track 211 (2.10) together with its matching lower bound gives $\theta(\pi) = d$. Track 211 (2.11) and (2.18) give $\mathbb P(|Y - Y'| \le \delta) \le \delta^{-d + o(1)}\, \mathbb P(\widehat U > -\eta_\delta,\ \widehat V > -\eta_\delta)$. To remove the slack, shift $Z$ by the Cameron–Martin vector field $h(t,\theta)\, e'$ with $e' := (n_1 + n_2)/(1+\rho)$, so that $e' \cdot n_i = 1$, and $h$ as in (2.18). This removes the slack at cost $1 + o(1)$, exactly as in the single-copy case. $\square$

**Calibration of $R(2\pi/3)$ (exact, or from Track 221 data).**

| Model | $d$ | $\theta(\pi)$ | $\theta(2\pi/3)$ | $R(2\pi/3)$ | $D_2 = d(R-1)$ |
| :--- | :-: | :-: | :-: | :-: | :-: |
| Rough limit $\alpha \downarrow 0$ (Weibull $\beta = 2$) | 2 | 2 | $8/3$ | $4/3$ (= Nelson) | $2/3$ |
| 1D BM (two independent OU sides, wedge eigenvalue $\pi/(2\Theta)$ per side) | 1 | 1 | $3/2$ | $3/2$ | $1/2$ |
| 2D product BM $B_1(x_1) + B_2(x_2)$ | 2 | 2 | $3$ | $3/2$ | $1$ |
| 2D isotropic $B_{2/5}$ (Track 221 Exp 1, $D_2 \approx 0.92$–$0.95$) | 2 | 2 | $\approx 2.92$–$2.95$ | $\approx 1.46$–$1.475$ | $\approx 0.92$–$0.95$ |
| **Benchmark threshold** | 2 | 2 | $2.8$ | **$7/5$** | **$4/5$** |

For $\Theta \in [\pi/2, \pi]$ the Nelson envelope $1/\sin^2(\Theta/2)$ and the Markov value $\pi/\Theta$ **coincide at both anchors**, $\Theta = \pi/2$ (value $2$) and $\Theta = \pi$ (value $1$). So the anchors carry no information beyond Nelson. The data suggest the general sandwich $1/\sin^2(\Theta/2) \le R(\Theta) \le \pi/\Theta$, with the Markov or product case extremal on top; I record this as **Conjecture 1.1**. Only its lower half is proved, and that half is Nelson.

---

## 2. Three Ceiling Theorems: What Cannot Close the Gap

Let $a := 2/(1+\rho)$ and $b := 2/(1+\rho^2)$, so that at $\rho = 1/2$ we have $a = 4/3$ and $b = 8/5$. Write $\Lambda_\rho(q) := \mathbb P(\xi > t, \xi' > t)$, where $\xi, \xi'$ are standard Gaussians with correlation $\rho$ and $\Phi(-t) = q$.

**Theorem 2 (Ceilings).**

**(a) Structure-free ceiling.** Let $n_1, \dots, n_k \in S^1$ lie in an arc of length $\psi = \arccos\rho \in [0, \pi/2]$ that contains its endpoints. Let $c_j \ge 0$ satisfy the Gaussian Brascamp–Lieb condition $\sum_j c_j\, n_j n_j^{\top} \le I_2$. Then $\sum_j c_j \le 2/(1+\rho) = a$, with equality for the extreme pair $c = (a/2, a/2)$. Spreading the copies uniformly over the arc gives only $\sum_j c_j = 2/(1 + \sin\psi/\psi) = 1.094695$ at $\psi = \pi/3$.

Consequently no inequality of the form $\mathbb E\big[\prod_j F_j(X_{n_j})\big] \le \prod_j \|F_j\|_{1/c_j}$ can give $R(\Theta) > 1/\sin^2(\Theta/2)$. Inserting intermediate copies does not even change the event, because $\bigcap_j H_{n_j}$ depends only on the extreme normals. By Borell's noise-stability theorem, half-spaces attain $\Lambda_\rho(p) = p^{a + o(1)}$, so the structure-free optimum is exactly Nelson's $D_2 = 2/3$.

*Proof.* Let $u$ be the unit bisector of the arc and write $n_j = \cos\beta_j\, u + \sin\beta_j\, u^\perp$ with $|\beta_j| \le \psi/2$. Then
$$1 \;\ge\; u^\top\Big(\sum_j c_j n_j n_j^\top\Big)u \;=\; \sum_j c_j \cos^2\beta_j \;\ge\; \cos^2(\psi/2)\sum_j c_j ,$$
so $\sum_j c_j \le 1/\cos^2(\psi/2) = 2/(1 + \cos\psi)$.

For the uniform spread, $M = c_{\mathrm{tot}}\fint n n^\top$ has eigenvalues $\frac{c_{\mathrm{tot}}}{2}\big(1 \pm \frac{\sin\psi}{\psi}\big)$, and $\lambda_{\max} \le 1$ gives the stated value.

The Brascamp–Lieb inequality applies verbatim on the infinite-dimensional space $E \oplus E$ with the maps $z \mapsto n_j \cdot z$, because the condition is $\sum_j c_j (n_j n_j^\top \otimes I) \le I$. Borell's theorem gives the half-space extremality. $\square$

**(b) Cone Borell theorem and its infinite-dimensional collapse.** Let $C \subset \mathbb R^N$ be any cone (closed under positive dilations, not necessarily convex), and let $C^*$ be the circular cone $\{y > \kappa |x'|\}$ with $\gamma_N(C^*) = \gamma_N(C)$. Then for every $\rho \in [0, 1)$,
$$\mathbb P(X \in C,\ X' \in C) \;\le\; \mathbb P(X \in C^*,\ X' \in C^*) .$$
However, if $\gamma_N(C) = p$ is held fixed while $N \to \infty$, then $\mathbb P(X \in C^*, X' \in C^*) \to \Lambda_\rho(p)$, which is the half-space value. Applied to finite-dimensional sections of the Lamperti positivity cone, where $N \gg T$, this yields exactly Nelson's $R = 4/3$ and nothing more.

*Proof.* For a cone, membership of $X$ depends only on the direction $\omega = X/|X|$. So $\mathbb P(X \in C, X' \in C) = \iint_{\Sigma \times \Sigma} K_\rho(\omega \cdot \omega')\, d\sigma\, d\sigma$, where $\Sigma = C \cap S^{N-1}$ and $K_\rho$ is the density of the pair of directions $(\omega, \omega')$ with respect to $\sigma \otimes \sigma$.

$K_\rho$ is nondecreasing in $\omega \cdot \omega'$. To see this, condition on $X = r\omega$. Then $X' \sim \mathcal N(\rho r\omega, (1-\rho^2)I)$, and the density of the direction of $X'$ is
$$\propto \int_0^\infty s^{N-1}\exp\!\Big(-\frac{s^2 - 2\rho r s\, \omega\cdot\omega'}{2(1-\rho^2)}\Big)\,ds ,$$
which is nondecreasing in $\omega \cdot \omega'$. Averaging over $r$ preserves this monotonicity.

The Baernstein–Taylor spherical rearrangement inequality (Duke Math. J. 1976) states that $\iint_{\Sigma\times\Sigma} K(\omega\cdot\omega')$ is maximised over sets of fixed measure by caps. Caps correspond to circular cones.

For the collapse: as $N \to \infty$, $|x'| = \sqrt N\,(1 + O_{\mathbb P}(N^{-1/2}))$, so with $\kappa\sqrt N \to \Phi^{-1}(1-p)$ the cone $C^*$ converges in $\gamma$-symmetric difference to a half-space, and the two-copy probability converges to $\Lambda_\rho(p)$. $\square$

**(c) The $(p, b_A, G)$-ceiling (generalising Track 211 Thm 3).** Fix $d$, $\rho$, and $r \in (0, d)$. For every $\varepsilon > 0$ and every large $T$ there is a convex set $A_T = \{y > t\} \times K_N(c)$ in $\mathbb R^{1+N}$ with the following properties:
- it is invariant under $G = \{1\} \times O(N)$, whose fixed space is the $y$-axis, mirroring the mean mode of Track 211's split;
- $\gamma(A_T) = e^{-dT + o(T)}$;
- the barycenter of $\gamma|_{A_T}$ has $|b_A|^2 = 2rT(1 + o(1))$;
- $\mathbb P(X, X' \in A_T) \ge e^{-[a r + (b + \varepsilon)(d - r)]T}$.

Hence any upper bound on two-copy probabilities that depends only on $(\gamma(A), |b_A|)$ and holds for every $G$-invariant convex set (with $\dim \mathrm{Fix}(G) = 1$ and $\mathrm{Fix}(G)^\perp$ fixed-point-free) gives at most
$$D_2 \;\le\; \Psi(r^*) := (b-1)d - (b-a)\, r^* .$$
At $d = 1$, $\rho = 1/2$, $r^* = 2/\pi$ (1D BM), $\Psi = \frac35 - \frac{8}{15\pi} = 0.430235$, which sits between Track 211's $0.396283$ and the exact value $0.5$. At $d = 2$ with $r^* \approx 1.513$ (Track 211 §3.1), $\Psi = \frac65 - \frac{4}{15}r^* \approx 0.796533 < 0.8$, and $\Psi > 4/5 \iff r^* < 3/2$.

*Proof.* Take $t^2 = 2rT$, so that $\Phi(-t) = e^{-rT + o(T)}$ and $|b_A| = \mathbb E[y \mid y > t] = t(1 + o(1))$, since the ball factor has barycenter $0$. Take $K_N(c)$ to be the centered ball of Track 211 Thm 1(3), with $c \uparrow 1$ and $N = N(T, c)$ chosen so that $\gamma_N(K_N(c)) = e^{-(d - r)T + o(T)}$. This is possible because $N I_1(c)$ can match any linear rate. By that sharpness statement, the two-copy probability of the ball factor is at least $\gamma_N(K_N)^{b + \varepsilon}$ once $c$ is close enough to $1$. The two-copy probability of the half-space factor is $\Lambda_\rho(\Phi(-t)) = e^{-a r T + o(T)}$, and the factors are independent. Subtracting $d$ gives $\Psi$. $\square$

**Audit of Track 211's "$b_* > 1.74$" claim.** Replace $8/5$ by a general $b$ in Track 211 (2.14) and use only the convex-tangent minorant of $J$. Once $r^* \ge d/(2b/a - 1)$ (which holds for every $b \ge 1.33$ at $r^* = 1.513$), the infimum is attained at the kink $m_0 = m^*(d + r^*)/(2r^*)$, where the value is
$$a\,\frac{(d + r^*)^2}{4 r^*} - d \;=\; 0.718918\ \ (d = 2,\ r^* = 1.513).$$
This value is **independent of $b$**. Raising $b$ to $1.74$, or even to $2$, therefore cannot clear $4/5$ unless one also has quantitative lower bounds on $J(m)$ **beyond** the tangent minorant. Those bounds are needed on the window $m \in [m^*, m_1]$, where $m_1 := \sqrt{2.1\cdot 2 S_{0,2}(2/5)} = 3.1715$ is the point with $\tfrac43 u(m_1) = 2.8$. The upper envelope crosses $4/5$ at $b = (2.8 - \frac43 r^*)/(2 - r^*) = 1.6071$. The correct statement of A1 is therefore the coupled condition in Lemma A$^\star$ (§5), not a bound on $b$ alone.

---

## 3. The True Two-Copy Mechanism in 1D Brownian Motion, and the Cap on Angle 2 as Posed

Take $d = 1$ and $\alpha = 1/2$. In Lamperti time each side $\varepsilon \in \{\pm1\}$ carries an independent stationary Ornstein–Uhlenbeck process $X_\varepsilon(t) = e^{-t/2}B(\varepsilon e^t)$ with covariance $e^{-|\tau|/2}$ and generator $\mathcal L = \frac12\partial_x^2 - \frac12 x\,\partial_x$. Two i.i.d. copies form a planar OU process $Z_\varepsilon = (S_\varepsilon, A_\varepsilon)$ with generator $\frac12\Delta - \frac12 z\cdot\nabla$.

**Theorem 3 (1D Brownian motion: exact two-copy ensemble, angular mechanism, Angle 2 cap).**
1. *(Exact cone exponents.)* For $\Theta \in (0, \pi]$, set $s := \pi/\Theta$ and $h_\Theta(r, \phi) := r^s\cos(s\phi)$. Then $h_\Theta > 0$ on $W_\Theta$, $h_\Theta = 0$ on $\partial W_\Theta$, and $(\frac12\Delta - \frac12 z\cdot\nabla)h_\Theta = -\frac s2\, h_\Theta$. Hence $\theta(\Theta) = 2\cdot\frac s2 = \pi/\Theta$ over the two sides. In particular $\theta(\pi) = 1 = d$, $\theta(2\pi/3) = 3/2$, $R(2\pi/3) = 3/2$, and $D_2 = 1/2$.
2. *(Exact two-copy conditioned law.)* In the bulk, the law of $Z_\varepsilon(t)$ conditioned on $\{Z_\varepsilon \in W_\Theta \text{ on } [0, T]\}$ converges as $T \to \infty$ to the Doob-transformed stationary law
$$\nu_s(dr\,d\phi) \;\propto\; r^{2s+1}\cos^2(s\phi)\, e^{-r^2/2}\,dr\,d\phi, \qquad |\phi| < \tfrac{\pi}{2s}.$$
This gives the following, with $S = r\cos\phi$ and $A = r\sin\phi$:

| Ensemble | $\mathbb E[S]$ | $\mathbb E[S^2]$ | $\mathbb E[A^2]$ | $\mathbb E[r^2] = 2(s+1)$ | $\mathbb P(S < \varepsilon)$ as $\varepsilon \downarrow 0$ |
| :--- | :-: | :-: | :-: | :-: | :-: |
| One copy ($s = 1$; $A$ unconstrained) | $2\sqrt{2/\pi} = 1.5958$ | $3$ | $1$ | $4$ | $\asymp \varepsilon^{3}$ |
| Two copies ($s = 3/2$, $\Theta = 2\pi/3$) | $\frac{\sqrt2\,\Gamma(3)}{\Gamma(5/2)}\cdot\frac{27\sqrt3}{16\pi} = 1.9795$ | $4.3607$ | $0.6393$ | $5$ | $\asymp \varepsilon^{5}$ |

3. *(The mechanism is angular, not near-zero pinching.)* In polar coordinates $h = f(r)\,g(\phi)$ separates with $g'' = -s^2 g$ on the arc and $f = r^s$. The whole excess exponent $\theta(2\pi/3) - \theta(\pi) = 1/2$, that is $1/4$ per side, comes from the angular Dirichlet eigenvalue $s^2 = (\pi/\Theta)^2$, uniformly over all radii. Under the two-copy law, $S$ is pushed **away** from $0$: on $W_{2\pi/3}$ we have $S \ge r/2$, and the radial density is $\propto r^{4}$ near $0$, so $\mathbb P(S < \varepsilon) \asymp \varepsilon^5$. This contradicts Track 211 §3(ii), which says the penalty "comes from near-zero local minima of $S$ … precisely matching the 3D Bessel excursion pinching in 1D BM". In 1D BM the cost is a **bulk** confinement of the planar angle together with a radial push ($\mathbb E[r^2]$: $4 \to 5$). It is not paid at the zeros of $S$.
4. *(Cap on Angle 2 as posed.)* Fix $\Delta > 0$ and sample times $t_j = j\Delta$. Bound the conditional tube probability by Anderson's inequality on the successive conditional laws $A(t_j) \mid \mathcal F_{j-1} \sim \mathcal N(e^{-\Delta/2}A(t_{j-1}),\ \sigma_\Delta^2)$, with $\sigma_\Delta^2 = 1 - e^{-\Delta}$. This gives
$$\mathbb P_A\big(|A(t_j)| < \sqrt3\, S(t_j)\ \forall j \mid S\big) \;\le\; \prod_j \psi_\Delta(S(t_j)), \qquad \psi_\Delta(x) := 2\Phi\big(\sqrt3\, x/\sigma_\Delta\big) - 1 .$$
This is the sharpest *memoryless* product bound: Khatri–Šidák and the Gaussian correlation inequality give lower bounds only, and Anderson's inequality is attained when the conditional mean vanishes. Whatever $\Delta$ is chosen, the resulting two-copy exponent is at most $1 + 2g^*$, where
$$g^* := \sup_{\Delta > 0}\frac{1}{\Delta}\int_0^\infty -\log\psi_\Delta(x)\;\sqrt{\tfrac{2}{\pi}}\,x^2 e^{-x^2/2}\,dx \;=\; 0.04155 \quad (\text{attained near } \Delta \approx 0.6).$$
So Angle 2 in this form proves at most **$D_2^{\mathrm{ann}}(B_{1/2}, 1) \ge 0.0831$**. That is far below Track 211's $0.3963$ and the exact $0.5$.

*Proof.*

(1) $r^s\cos(s\phi) = \mathrm{Re}(z^s)$ is harmonic on the cone, and $z\cdot\nabla h = s\,h$ by homogeneity. The Dirichlet problem for the OU generator on $W_\Theta$ has discrete spectrum, because the OU operator has compact resolvent on $L^2(\gamma_2)$. Its positive eigenfunction is $h_\Theta$, which lies in $L^2(\gamma_2)$, so the persistence probability is $\asymp e^{-sT/2}$ per side. The two sides are independent because Brownian motion has independent increments on $\pm$ half-lines.

(2) This is the Doob $h$-transform: the conditioned process is the $h_\Theta$-transform, whose invariant law is $h_\Theta^2\,\gamma_2$, and convergence follows from its spectral gap. The moments in the table are exact one-dimensional integrals:
- $\mathbb E[r] = \sqrt2\,\Gamma(s+3/2)/\Gamma(s+1)$;
- the angular mean of $\cos\phi$ is $\int\cos\phi\cos^2(\tfrac32\phi)\,d\phi\big/\int\cos^2(\tfrac32\phi)\,d\phi = \frac{9\sqrt3/16}{\pi/3}$ over $|\phi| < \pi/3$;
- $\mathbb E[r^2] = 2(s+1)$.

All entries were rechecked by 2D quadrature (§6).

(3) is (1) in polar form; the $\varepsilon^5$ law follows from $S \ge r/2$ together with $\nu_s(r < \rho) \asymp \rho^{2s+2}$, and the matching lower bound comes from the sector $|\phi| < \pi/6$.

(4) By Jensen's inequality,
$$\mathbb E\Big[\mathbf 1_{\{S > 0\}}\prod_j\psi_\Delta\Big] \;\ge\; \mathbb P(S > 0)\,\exp\Big(-\mathbb E\Big[\sum_j -\log\psi_\Delta(S(t_j)) \,\Big|\, S > 0\Big]\Big).$$
In the bulk, the conditioned law of $S(t_j)$ is the single-copy ground-state law $\nu_1$ on $\{x > 0\}$, which has density $\sqrt{2/\pi}\,x^2e^{-x^2/2}$ (spectral gap again). So the exponent per side is at most $\frac12 + g(\Delta)$. The supremum over $\Delta$ was evaluated by quadrature on a $4\times 10^5$-point grid. $\square$

**Lesson for 2D.** Any Angle 2 argument must keep the *memory* of $A$: the tube constraint $|A| < \sqrt3\, S$ has to be paid as a continuous-time angular confinement of the joint field $(S, A)$, not as a product of independent sampled pinches. For non-Markov $B_{2/5}$ on the Lamperti cylinder this is exactly the open "angular persistence" problem (Lemma C$^\star$, §5).

---

## 4. Angle 3 Dead Ends, a Borell Block Heuristic, and New 1D fBM Data

### 4.1 Slepian comparison by Lamperti shifts gains only $O(1)$

Let the covariance be the OU kernel $e^{-\lambda|\tau|}$ and set $L := \lambda^{-1}\log(1/\rho)$. Then $\rho\, e^{-\lambda|\tau|} \le e^{-\lambda|\tau + L|}$ for every $\tau$:
- for $\tau \ge 0$ it is an equality;
- for $-L \le \tau < 0$ we have $\rho\, e^{-\lambda\tau} \ge \rho\, e^{\lambda\tau}$;
- for $\tau < -L$ we have $e^{\lambda(\tau + L)} = \rho^{-1}e^{\lambda\tau} \ge \rho\, e^{\lambda\tau}$.

So by Slepian's lemma, placing copy 2 at Lamperti shift $L$ gives
$$\mathbb P(U > 0,\ V > 0 \text{ on } [0,T]) \;\le\; \mathbb P(X > 0 \text{ on } [0, T+L]) .$$
This gains only the constant $e^{-\lambda L} = \rho$, and **no exponent**. In general, any same-field Slepian comparison must dominate the diagonal cross-covariance $\rho$ by $R(L)$, which forces $L = O(1)$. In 2D the Lamperti cylinder is already completely filled in angle.

The angular identity $R_\alpha(0, \pi/3) = 1 - \frac12(2 - 2\cos\frac\pi3)^\alpha = \frac12$, valid for **every** $\alpha$, makes "rotate copy 2 by $60^\circ$" match the $\rho = 1/2$ cross-correlation at equal radii. But rotation maps the circle onto itself, so this leaves no new room either. Slepian across $\alpha$ fails as well (Track 195 §3.1).

### 4.2 Chentsov/Radon slicing gives only $D_2 \ge 0$

The restriction of $B_\alpha$ to a line $\ell$ through $0$ is a 1D fBM of index $\alpha$, with $\theta_1^{\ell} = 1$. Since $R_\alpha \ge 0$ for $\alpha \le 1/2$, Pitt's FKG inequality gives $\theta_2^{\ell} \le 2\theta_1^{\ell} = 2$. Therefore $\theta_2^{2\mathrm D} \ge \theta_2^{\ell}$ yields at best $D_2 \ge \theta_2^\ell - 2 \le 0$.

The Radon representation $B_\alpha(x) = \int_{S^1} W_\theta(x\cdot\theta)\,M(d\theta)$, with $W_\theta$ white in $\theta$, does not help: positivity of the integral does not factor over $\theta$, and different rays remain correlated at every Lamperti time. The only exactly solvable slicing is the two-direction product field. That field is **anisotropic**; its $R = 3/2$ ($D_2 = 1$) shows what a decoupled structure achieves, but it is not comparable to $B_{2/5}$ by Slepian.

### 4.3 Borell block heuristic: why the truth sits near $R \approx 1.45$–$1.5$

**Proposition 4.1 (rigorous for finite-range fields).** Suppose the Lamperti field is exactly $L$-dependent in $t$. Use blocks of length $\Delta$ separated by gaps of length $L$, and let $q_\Delta$ be the single-copy positivity probability of one block. Dropping the constraints in the gaps, then applying independence and Borell's noise-stability theorem block by block, gives
$$\theta_2 \;\ge\; \frac{-\log\Lambda_\rho(q_\Delta)}{\Delta + L} .$$
The block ratio $r(q) := \log\Lambda_{1/2}(q)/\log q$ is **strictly larger than $4/3$ for every $q > 0$**:

| $q$ | $0.5$ | $0.2$ | $0.1$ | $10^{-2}$ | $10^{-3}$ | $10^{-4}$ | $10^{-6}$ | $10^{-10}$ | $\to 0$ |
| :-- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| $r(q)$ | $1.5850$ | $1.5161$ | $1.4894$ | $1.4440$ | $1.4218$ | $1.4081$ | $1.3915$ | $1.3749$ | $4/3$ |

The ratio crosses $1.5$ at $q = 0.136$, $1.45$ at $q = 0.0155$, and **$7/5$ at $q = 1.48\times10^{-5}$**. At $q = 1/2$ the value $\log 3/\log 2 = 1.585$ is the orthant ratio.

Heuristically, then, $R(2\pi/3) > 7/5$ holds as soon as the positivity event behaves like a chain of weakly dependent "correlation blocks", each of single-copy probability at least $1.5\times10^{-5}$. This is a very weak requirement. For $d = 2$ it means blocks of Lamperti length up to about $5.5$, compared with a correlation time $1/\alpha = 2.5$.

The heuristic is **not provable** for $B_\alpha$ with current tools, for two reasons. First, the Lamperti covariance decays only like $e^{-\alpha\tau}$, and the gaps cost a factor $\Delta/(\Delta + L)$. Second, and decisively, the zero-frequency (mean) mode couples all the blocks. That mode is exactly the $r^*$ component, and it has the Nelson ratio $a = 4/3$ (Theorem 2(c)). Moreover, the only rigorous single-copy block bound, Track 211 (2.10), carries a constant ($q_\Delta \le 50\,e^{-2\Delta}$) that destroys the moderate-$q$ regime.

### 4.4 New single-core data: the 1D fBM cone ratio $R(\alpha)$

Setup: exact Cholesky of the two-sided 1D fBM Lamperti field on $\{\pm e^t : t \in [0, 4]\}$ with grid step $h$; $3\times10^6$ samples per row; i.i.d. components $Z_1, Z_2$; the event $|Z_2| < \sqrt3 Z_1$ on both sides. The exponent is a weighted least-squares slope of $\log p$ over $T \in \{1, 2, 3, 4\}$. Quoted errors are statistical only; the systematic error is about $\pm0.03$ (finite $T$ and grid), as the Brownian-motion control shows.

| $\alpha$ | $h$ | $\theta(\pi)$ (exact $1$) | $\theta(2\pi/3)$ | $R(2\pi/3)$ |
| :-: | :-: | :-: | :-: | :-: |
| $0.5$ (BM control, exact $R = 1.5$) | $0.05$ / $0.025$ | $0.956(2)$ / $0.986(2)$ | $1.436(7)$ / $1.507(8)$ | $1.502(8)$ / $1.528(9)$ |
| $0.4$ | $0.05$ / $0.025$ | $0.934(2)$ / $0.982(3)$ | $1.406(7)$ / $1.481(9)$ | $1.506(9)$ / $1.507(10)$ |
| $0.3$ | $0.05$ / $0.025$ | $0.895(2)$ / $0.946(3)$ | $1.350(8)$ / $1.428(9)$ | $1.507(9)$ / $1.509(11)$ |
| $0.2$ | $0.05$ / $0.025$ | $0.831(3)$ / $0.895(3)$ | $1.231(8)$ / $1.353(11)$ | $1.482(10)$ / $1.512(13)$ |

In 1D the cone ratio is **flat at the Markov value $3/2$** across $\alpha \in [0.2, 0.5]$ in the window $T \le 4$. The rough-limit value $4/3$ must still appear as $\alpha \downarrow 0$, presumably only at Lamperti times $T \gg 1/\alpha$. Together with Track 221's 2D isotropic value $R \approx 1.46$–$1.475$, this places $B_{2/5}$ about $0.06$–$0.075$ above the threshold $7/5$ in cone-ratio units: roughly 75–85% of the way from Nelson ($4/3$) to Markov ($3/2$).

### 4.5 Effective zero-mean exponent $b_{\mathrm{eff}}$

Write $\theta_2 \approx a\,r^* + b_{\mathrm{eff}}\,(d - r^*)$, which is Track 211's split with the mean mode kept at its single-copy level. Back-solving gives:
- 1D BM: $b_{\mathrm{eff}} = (1.5 - \frac43\cdot\frac2\pi)/(1 - \frac2\pi) = 1.7920$, close to the 1D symmetric-strip constant $1.8197$;
- 2D $B_{2/5}$: $b_{\mathrm{eff}} = 1.8515$ using $D_2 = 0.919$, and $1.9172$ using $D_2 = 0.951$.

This is only a diagnostic, because the two-copy ensemble also raises the mean: in 1D BM, $\mathbb E[U]$ goes from $1.5958$ to $\frac{\sqrt3}{2}\cdot 1.9795 = 1.7143$. Still, it indicates that the zero-mean $\ell_\infty$ cone of $B_{2/5}$ behaves like $b \approx 1.85$–$1.92$. That is far above the $\ell_2$-ball value $8/5$ and above the upper-envelope requirement $1.6071$.

---

## 5. The Exact Remaining Lemmas

Notation: $u(m) := m^2/(2S_{0,2}(2/5))$ with $S_{0,2}(2/5) = 2.3948$; $g_T(m) = \mathbb P(W_T > -m)$ and $J := J_{2,2/5}$ as in Track 211 (2.9); $K_T(m) = \{w \in \mathcal H_0 : w > -m\}$.

**Lemma A$^\star$ (sharpened A1, coupled $J$–$b$ form; open).** There is $b \in (8/5, 2]$ such that both of the following hold.
- For all $m_1, m_2 \ge 0$ and all large $T$:
$$\mathbb P\big(W_T \in K_T(m_1),\ W'_T \in K_T(m_2)\big) \;\le\; g_T(m_1)^{b/2}\, g_T(m_2)^{b/2} .$$
Here $W, W'$ are $\frac12$-correlated copies of the zero-mean torus field.
- The coupled condition
$$\inf_{0 < m < 3.1715}\Big(\tfrac43\,u(m) + b\,J(m)\Big) \;>\; 2.8 .$$

Then Track 211 (2.20), with $1/(1+\rho^2)$ replaced by $b/2$ and followed by Nelson on the scalar pair $(\overline U_T, \overline V_T)$, gives $D_2^{\mathrm{ann}}(B_{2/5}, 2) > 4/5$.

- *Necessary single-copy precondition, valid for every $b \le 2$:* $J(m) > 1.4 - \frac23 u(m)$ on $(0, 3.1715)$.
  - At $m^* = 2.692$ this holds with margin $0.4870 - 0.3913 = 0.0957$.
  - At $m = 3$ it requires $J(3) > 0.1473$, whereas the proven floor from (2.13) is $J(3) \ge 2 - u(3) = 0.1209$.
- *Why the second condition is unavoidable:* by the audit in §2, with only the tangent minorant of $J$ the scheme is stuck at $0.718918$ for every $b$.

**Lemma C$^\star$ (angular persistence; open, cleanest form).** For the planar field $Z = (X^{(1)}, X^{(2)})$ of two i.i.d. pinned Lamperti copies of $B_{2/5}$ on $[0, T]\times S^1$,
$$\liminf_{T\to\infty} -\frac1T\log\mathbb P\big(\arg Z(t,\theta) \in (-\tfrac\pi3, \tfrac\pi3)\ \ \forall (t,\theta)\big) \;>\; 2.8 \;=\; \tfrac75\,\theta(\pi).$$
By Theorem 1, Lemma C$^\star$ is *equivalent* (up to $o(1)$ slack) to the benchmark lower bound obtained through (2.11). By Theorem 2, no structure-free, cone-only, or $(p, b_A)$-only argument proves it. By Theorem 3, the mechanism to capture is continuous angular confinement with memory: in the Markov case this is the angular Dirichlet eigenvalue $(\pi/\Theta)^2$.

Two concrete approaches remain, and neither is carried out here:
- an **angular spectral comparison** for non-Markov fields, for instance a Gaussian-process analogue of the separation $h = r^s\cos(s\phi)$ obtained by bounding the Feynman–Kac functional of $\arg Z$;
- a **decoupling theorem with mean-mode removal**: Proposition 4.1 applied to $W_T = \widetilde U_T^* - \overline U_T$, with the mean mode handled by Nelson as in Track 211. This needs a quantitative mixing statement for the zero-mean field conditioned on the event, which is not available.

---

## 6. Verification Ledger and Hygiene

**Constants checked twice** (closed form and numerically, single-core Python with `OMP_NUM_THREADS=1 nice -n 19`):
- Nelson envelope at $2\pi/3$: $1/\sin^2(\pi/3) = 4/3$. Anchor $\theta(\pi/2) = 2\theta(\pi)$ by independence.
- Brascamp–Lieb: extreme pair $2/(1+\rho) = 4/3$; uniform spread $1.094695$.
- Ceilings: $\Psi_{1\mathrm D} = 3/5 - 8/(15\pi) = 0.430235$; $\Psi_{2\mathrm D}(1.513) = 0.796533$; $\Psi = 4/5 \iff r^* = 3/2$.
- Kink value $0.718918$ (independent of $b$); upper-envelope crossing $b = 1.607118$; $m^* = \sqrt{2S_0 r^*} = 2.69196$; $m_1 = 3.17146$.
- Wedge ensemble: $\mathbb E[S] = 1.979536$ in closed form, matching the 2D quadrature value $1.9795$; $\mathbb E[r^2] = 4, 5$ exactly; tail exponents $\varepsilon^{2.99}$ and $\varepsilon^{4.98}$ from quadrature (exact $3$ and $5$).
- Angle 2 memoryless cap: $g^* = 0.04155$ near $\Delta = 0.6$, so $D_2 \le 0.0831$.
- Borell ratios $r(q)$ (table in §4.3); $\Lambda_{1/2}(1/2) = 1/3$ checked against the exact value $1/4 + \arcsin(1/2)/(2\pi)$.
- Back-checks against known answers: 1D BM gives $D_2 = d(R - 1) = 1/2$; the 2D i.i.d. rough limit gives $2(4/3 - 1) = 2/3$; 2D product BM gives $2(3/2 - 1) = 1$.
- 1D fBM cone-ratio table: about 4.7 minutes single-core in total, with the BM control within $1\sigma_{\mathrm{sys}}$ of exact.

**Honesty notes.**
- The benchmark is **not** proved.
- Theorems 1, 2 and 3(1)–(3) are rigorous. Theorem 3(4)'s numerical value comes from a 1D quadrature, which is rigorous up to quadrature error; the bound itself is an exact consequence of Jensen's inequality.
- Section 4.3 is a heuristic, except Proposition 4.1, which applies only to finite-range fields.
- Section 4.5 is a diagnostic only.
- $r^* \approx 1.513$ is Track 211's numerical estimate, so $\Psi_{2\mathrm D}$ inherits its uncertainty. Theorem 2(c) holds for every $r^*$ and crosses $4/5$ exactly at $r^* = 3/2$.

**Hygiene.** No file inside `FPP-3d/` was created or modified. Scripts and logs are in `scratch/round19/track224/code/` (`n1.py`, `n2b.py`, `n3.py`, `n2b_out.txt`). All runs were single-core.

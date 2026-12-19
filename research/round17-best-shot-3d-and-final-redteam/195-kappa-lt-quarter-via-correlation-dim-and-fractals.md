# Track 195 · Attacking $\kappa_+ < 1/4$ via Correlation Dimension $D_2(\mu_{H_D}) > 4/5$, Marstrand Projections, and Fractal 2+1D Competition Interfaces

## 0. Executive Summary and Ruthlessly Honest Verdict

**Bottom-Line Verdict:** **NO** unconditional proof of $\kappa_+ < 1/4$ follows from combining Track 177 Corollary 17.2 (85) with Track 181 Theorem 1 (strictly fractal 2+1D competition interfaces $\underline{\dim}_{\mathrm B}(\mathcal C_1) \ge 1 + \eta > 1$) or with Marstrand/Frostman correlation-dimension arguments on the conditional winner measure $\mu_{H_D}$.

However, this track proves **four brand-new, rigorous theorems** that completely map the geometric, Fourier, and adversarial landscape of the $\kappa_+ < 1/4 \iff D_2^{\mathrm{ann}}(\mu_{H_D}) > 4/5$ equivalence — uncovering **one major positive structural breakthrough** (the $D_2^{\mathrm{ann}} > 4/5$ portal **neutralizes three of Track 189 §4's five adversarial filters**!) and **two sharp negative obstructions** (an exact closed-form rough-limit barrier $D_2^{\mathrm{iid}}(4/3; 2) \approx 0.4228 \ll 4/5$, and a directional anti-leverage theorem proving that Track 181's fractal interfaces push 3-star probabilities and sign cancellation in *Stars* / *Triangles* **up**, not down!).

### Master Status Table

| # | New Result in Track 195 | Self-Similarity Needed? | Status | Exact Mathematical & Strategic Impact |
|---|---|---|---|---|
| 1 | **Theorem 1** (§1): Exact 1D Fourier–Collision, Radial Crofton, Bessel–Marstrand, and 8-Way Zero-Margin Equivalence for $\kappa_+ < 1/4$ | No | **Proved** | Corrects tentative integral guess to $I_D(N) \asymp N P_{1\mathrm D,D}(1/N) \asymp 1 + \int_1^N P_{2\mathrm D,D}(1/u)\,du$; proves $\kappa_+ < 1/4 \iff \forall D,\; \mathbb E[|Y - Y'|^{-4/5}] < \infty \iff \liminf P_{2\mathrm D,D}(\delta)/\delta^{4/5} = 0 \iff \liminf P_{2\mathrm D,D}(\delta)/a_D(\delta)^2 = 0$ |
| 2 | **Theorem 2** (§2): Marstrand Projection Dichotomy, $2 - 3\alpha = 2\alpha$ Coincidence with *Stars*, and Multifractal Separation | No (1+1D check exact) | **Proved** | Shows $D_2 = 1$ ($\kappa = 1/5$) is the exact Marstrand $L^2$-density threshold while $D_2 = 4/5 < 1$ ($\kappa = 1/4$) has zero projection collapse ($c_{4/5} \approx 3.606$); identifies $D_2 = 4/5$ as $2 - 3\alpha = 2\alpha$ (*Stars* Cor. 5.1); proves strict multifractality $D_\infty^{\mathrm{ann}} = 0 < D_2^{\mathrm{ann}} = 1/2 < \dim_{\mathrm H}(\mathrm{supp}\,\mu) = 1$ in 1+1D BM |
| 3 | **Theorem 3** (§3): Asymmetric Filter Breakthrough (3 of 5 Track 189 Filters Neutralized by *Delta*) & Exact Rough-Limit Obstruction $D_2^{\mathrm{iid}}(\beta; d_\perp)$ | No | **Proved** | Shows *Delta* (`Track 177 Thm 10.1`) already eliminates Filters 2 (Riesz), 3 (`Pareto-Drift`), and 5 (static $B_\alpha$ at $\alpha \ge 2/5$), while proving exact rough-limit ($\alpha \downarrow 0$) obstruction $D_2^{\mathrm{iid}}(\beta; 2) = 2(2^\beta/(1+2^{1/(\beta-1)})^{\beta-1} - 1)$: $2/3$ (Gaussian/2D GFF), $0.4228$ (3D FPP lower tail $\beta = 4/3$), $0$ ($\psi_1$ exponential $\beta = 1$) |
| 4 | **Theorem 4** (§4): Exact Sperner Multiplicity / Sign-Cancellation Identity, Unconditional Opposite-Sign 3-Stars via Kinetic-Tuned KKM Construction, and Directional Anti-Leverage of Track 181 | No | **Proved** (Part 3 conditional on 3-star Palm tightness) | Proves $\mathbb E[|J_1|+|J_2|]/\mathbb E[J_1-J_2] = \overline M_r^\infty$ and $\mathbb P(M_r(b) \ge 2K-1) \ge p_K > 0$ unconditionally for every $K \ge 1$ (strictly nonzero opposite-sign cancellation in *Stars* / *Triangles*); proves under 3-star Palm shell tightness that $\limsup_{r\downarrow 0} (a_D(r)^2/r^2) p_3^{\mathrm{vert}}(r) = +\infty$; proves Track 181's fractality pushes $Q_{\mathrm{vol}}$ and 3-star probability **up** (anti-leverage against $j_0 > 3$) |
| — | **Target:** Unconditional $\kappa_+ < 1/4$ ($P_{2\mathrm D,D}(\delta) = o(\delta^{4/5})$ for contact laws with $a_D(\delta) \le C\delta^{2/5}$) | No | **Open** | Requires a genuinely quantitative 2D smooth-regime ($\alpha \ge 2/5$) two-copy persistence bound controlling cross-scale conditioning bias (open even for static isotropic Gaussian 2D fBM $B_{2/5}$!) |

---

## 1. Exact Fourier–Collision, Radial Crofton, Bessel–Marstrand, and Eight-Way Zero-Margin Equivalences

We work in the exact non-self-similar framework of Track 177 §§1, 10, 17: $\mathcal R$ is the compact family of directed continuum limit laws $D$ of the fixed smooth isotropic 3D Gaussian FPP metric normalized by $q_D(1) = 1$, with $q_D(t) = ({\rm Var}(D_{0,t}(0,0)))^{1/2}$, $w_D(t) = \sqrt{t q_D(t)}$, $a_D(r) = q_D(h)$ at a width hit $w_D(h) = r$ (so $r^2/a_D(r)^3 = h/q_D(h)^2$), and uniform growth bounds $c(t/s)^\sigma \le q_D(t)/q_D(s) \le K(t/s)^\rho$ ($0 < \sigma \le \rho < 1/3$, *Pulses* + *Braids*). For $D \in \mathcal R$, let $H_D$ be the zero-slope stationary profile anchored at $0$, and let $G_D(x) = D_{0,1}(x, 0)$ and $G_D'(x) = D'_{0,1}(x, 0)$ be two independent future columns independent of $H_D$. Put
$$
Y := \mathrm{argmin}_{x \in \mathbb R^2}\big\{H_D(x) + G_D(x)\big\}, \qquad
Y' := \mathrm{argmin}_{x \in \mathbb R^2}\big\{H_D(x) + G_D'(x)\big\},
$$
let $\mu_{H_D}(\cdot) := \mathbb P(Y \in \cdot \mid H_D)$ be the conditional winner distribution given $H_D$, and for a fixed deterministic unit vector $e \in S^1$, let $\pi_e \# \mu_{H_D}$ be its 1D projection onto $\mathbb R e$ with characteristic function $\phi_D(u) := \mathbb E[e^{i u e\cdot Y} \mid H_D]$. Define
$$
I_D(N) := \int_0^N \mathbb E|\phi_D(u)|^2\,du, \qquad
P_{1\mathrm D, D}(\delta) := \mathbb P\big(|e\cdot(Y - Y')| \le \delta\big), \qquad
P_{2\mathrm D, D}(\delta) := \mathbb P\big(|Y - Y'| \le \delta\big),
$$
and for $s > 0$ define the Riesz $s$-energy $\mathcal I_s(\nu) := \iint |x - y|^{-s}\,\nu(dx)\,\nu(dy)$ (so $\mathbb E[\mathcal I_s(\mu_{H_D})] = \mathbb E[|Y - Y'|^{-s}]$ and $\mathbb E[\mathcal I_s(\pi_e \# \mu_{H_D})] = \mathbb E[|e\cdot(Y - Y')|^{-s}]$).

**Theorem 1 (Exact 1D Fourier–Collision, Radial Crofton, Bessel–Marstrand, and Eight-Way Equivalence for $\kappa_+ < 1/4$).**
*Relative solely to the companion inputs of Track 177 (no self-similarity assumed), the following hold for every $D \in \mathcal R$:*

1. *(Universal 1D Fourier–Collision Identity; no isotropy required.)* *With universal constants $c_0 := 2\sin^2(1/2) \approx 0.4597$ and $C_0 := \sqrt{\frac{\pi e}{2}}\sum_{k=0}^\infty (2k+3)e^{-k^2/2} \approx 15.10$, for every $N > 0$,*
   $$
   c_0\,N\,P_{1\mathrm D, D}(1/N) \;\le\; I_D(N) \;\le\; C_0\,N\,P_{1\mathrm D, D}(1/N).
   \tag{1.1}
   $$

2. *(Exact Radial Crofton / 1D-to-2D Projection Identity.)* *For every $\delta > 0$,*
   $$
   \frac{2}{\pi}\,\delta\int_\delta^\infty \frac{P_{2\mathrm D, D}(r)}{r^2}\,dr
   \;\le\; P_{1\mathrm D, D}(\delta)
   \;\le\; \delta\int_\delta^\infty \frac{P_{2\mathrm D, D}(r)}{r^2}\,dr.
   \tag{1.2}
   $$
   *In particular, combining (1.1), (1.2), and Track 177 Theorem 10.1 (34) ($P_{2\mathrm D, D}(r) \asymp r^2 a_D(r)^{-3}$ for $0 < r \le 1$) gives for all $N \ge 2$ and $\delta = 1/N \in (0, 1/2]$:*
   $$
   I_D(N) \;\asymp\; N\,P_{1\mathrm D, D}(1/N) \;\asymp\; 1 + \int_{1/N}^1 \frac{P_{2\mathrm D, D}(r)}{r^2}\,dr \;=\; 1 + \int_1^N P_{2\mathrm D, D}(1/u)\,du \;\asymp\; 1 + \int_{1/N}^1 \frac{dr}{a_D(r)^3}.
   \tag{1.3}
   $$
   *(This corrects the tentative expression $\int_1^N r^{-1} P_{1\mathrm D, D}(1/r)\,dr$, which converges to $O(1)$ at $\kappa = 1/4$ rather than growing as $N^{1/5}$, and supplies a 4-line geometric reproof of Track 177 eq. (84).)*

3. *(Exact Bessel–Marstrand Identities.)* *For every $N > 0$ and every $s \in (0, 1)$,*
   $$
   I_D(N) \;=\; \mathbb E\!\left[\frac{1}{|Y - Y'|}\int_0^{N|Y - Y'|} J_0(t)\,dt\right], \qquad
   I_D(\infty) \;=\; \mathbb E\big[\mathcal I_1(\mu_{H_D})\big] \;=\; \mathbb E\big[|Y - Y'|^{-1}\big],
   \tag{1.4}
   $$
   $$
   \mathbb E\big[\mathcal I_s(\pi_e \# \mu_{H_D})\big] \;=\; c_s\,\mathbb E\big[\mathcal I_s(\mu_{H_D})\big], \qquad
   c_s := \frac{1}{2\pi}\int_0^{2\pi} |\cos\theta|^{-s}\,d\theta \;=\; \frac{\Gamma\big(\frac{1-s}{2}\big)}{\sqrt{\pi}\,\Gamma\big(1 - \frac{s}{2}\big)} \in (1, \infty).
   \tag{1.5}
   $$

4. *(Eight-Way Unconditional Zero-Margin Equivalence for $\kappa_+ < 1/4$.)* *The following eight assertions are unconditionally equivalent:*
   - **(E1)** $\kappa_+ < 1/4$.
   - **(E2)** $\forall D \in \mathcal R$, $\liminf_{N \to \infty} N^{-1/5} I_D(N) = 0$ (Track 177 Corollary 17.2 (85)).
   - **(E3)** $\forall D \in \mathcal R$, $\liminf_{\delta \downarrow 0} \delta^{-4/5} P_{1\mathrm D, D}(\delta) = 0$.
   - **(E4)** $\forall D \in \mathcal R$, $\liminf_{\delta \downarrow 0} \delta^{-4/5} P_{2\mathrm D, D}(\delta) = 0$.
   - **(E5)** $\forall D \in \mathcal R$, $\mathbb E[\mathcal I_{4/5}(\mu_{H_D})] = \mathbb E[|Y - Y'|^{-4/5}] < \infty$ (equivalently $\mathbb E[|e\cdot(Y - Y')|^{-4/5}] < \infty$).
   - **(E6)** $\forall D \in \mathcal R$, $\overline D_2^{\mathrm{ann}}(\mu_{H_D}) := \limsup_{\delta \downarrow 0} \frac{\log P_{2\mathrm D, D}(\delta)}{\log \delta} > 4/5$ (and automatically $\underline D_2^{\mathrm{ann}}(\mu_{H_D}) > 4/5$ uniformly over $D \in \mathcal R$).
   - **(E7)** $\forall D \in \mathcal R$, $\liminf_{h \downarrow 0} h^{-1/2} P_{2\mathrm D, D}(w_D(h)) = 0$.
   - **(E8)** $\forall D \in \mathcal R$, $\liminf_{\delta \downarrow 0} a_D(\delta)^{-2} P_{2\mathrm D, D}(\delta) = 0$ (equivalently $\liminf_{h \downarrow 0} q_D(h)^{-2} P_{2\mathrm D, D}(w_D(h)) = 0$).

5. *(Complete Mixed-Power Exponent Map and Dual $\kappa_- > 1/5$ Test.)* *For any extremal law $D^* \in \{D^+, D^-\}$ (with $q_{D^*}(h) = h^{\kappa_* + o(1)}$, $\alpha_* = 2\kappa_*/(1+\kappa_*)$):*
   - *An upper bound $P_{2\mathrm D, D^*}(w_{D^*}(h)) \le h^{a + o(1)} q_{D^*}(h)^b$ (equivalently $P_{2\mathrm D, D^*}(\delta) \le \delta^{A + o(1)} a_{D^*}(\delta)^B$ with $A = 2a$, $B = b - a$) along one sequence $h \downarrow 0$ yields:*
     $$
     \kappa_+ \;\le\; \frac{1 - a}{b + 2} \;=\; \frac{2 - A}{2B + 4 + A} \qquad (a < 1,\; b > -2),
     \tag{1.6}
     $$
     *recovering $\kappa_+ \le 1/4$ at $(a, b) = (2/5, 2/5)$ ($\delta^{4/5}$), $(a, b) = (1/2, 0)$ ($h^{1/2}$), and $(a, b) = (0, 2)$ ($q_D(h)^2 = a_D(\delta)^2$).*
   - *Conversely, $\kappa_- > 1/5 \iff \forall D \in \mathcal R,\; \limsup_{\delta \downarrow 0} \delta^{-1} P_{2\mathrm D, D}(\delta) = +\infty \iff \forall D \in \mathcal R,\; \limsup_{N \to \infty} (\log N)^{-1} I_D(N) = +\infty$. Unlike (E5) at $4/5$, divergence $\mathbb E[|Y - Y'|^{-1}] = +\infty$ is NOT strict for $\kappa_- > 1/5$ (it already diverges logarithmically at $\kappa_- = 1/5$).*

*Proof.*
**(1)** Write $Z_e := e\cdot(Y - Y')$. By conditional independence of $Y, Y'$ given $H_D$, $\mathbb E[e^{i u Z_e}] = \mathbb E|\phi_D(u)|^2 \ge 0$ is real, even, and nonnegative. For the lower bound, weighting $[-N, N]$ by the Fejér triangle $(1 - |u|/N)_+ \in [0, 1]$ gives
$$
2 I_D(N) \;=\; \int_{-N}^N \mathbb E[e^{i u Z_e}]\,du
\;\ge\; \int_{-N}^N \Big(1 - \frac{|u|}{N}\Big)\mathbb E[e^{i u Z_e}]\,du
\;=\; N\,\mathbb E\!\left[\left(\frac{\sin(N Z_e / 2)}{N Z_e / 2}\right)^2\right].
$$
On $\{|Z_e| \le 1/N\}$, $|N Z_e/2| \le 1/2$, so $(\sin(t)/t)^2 \ge 4\sin^2(1/2)$, giving $I_D(N) \ge 2\sin^2(1/2)\,N\,P_{1\mathrm D, D}(1/N)$.

For the upper bound, since $\mathbf 1_{[-N, N]}(u) \le \sqrt{e}\,e^{-u^2/(2N^2)}$ and $\mathbb E|\phi_D(u)|^2 \ge 0$,
$$
2 I_D(N) \;\le\; \sqrt{e}\int_{-\infty}^\infty e^{-u^2/(2N^2)}\mathbb E[e^{i u Z_e}]\,du \;=\; \sqrt{2\pi e}\,N\,\mathbb E\big[e^{-\frac{1}{2}N^2 Z_e^2}\big].
$$
To relate the Gaussian tail to $P_{1\mathrm D, D}(1/N)$, partition $\mathbb R$ into $I_m := [m\delta, (m+1)\delta)$ ($\delta = 1/N$) and set $p_m := (\pi_e \# \mu_{H_D})(I_m)$. For any integer $k \ge 1$, if $x \in I_m$, $x' \in I_{m'}$, and $|x - x'| \le k\delta$, then $|m - m'|\delta - \delta < |x - x'| \le k\delta$, hence $|m - m'| \le k$. By $2 p_m p_{m+j} \le p_m^2 + p_{m+j}^2$,
$$
\mathbb P(|Z_e| \le k\delta \mid H_D) \;\le\; \sum_{m \in \mathbb Z}\sum_{|j| \le k} p_m p_{m+j} \;\le\; (2k+1)\sum_{m \in \mathbb Z} p_m^2 \;\le\; (2k+1)\,\mathbb P(|Z_e| \le \delta \mid H_D),
$$
where the last step holds because $X, X' \in I_m \implies |X - X'| < \delta$. Taking expectations gives $P_{1\mathrm D, D}(k\delta) \le (2k+1)P_{1\mathrm D, D}(\delta)$ for all integers $k \ge 1$. Splitting $[0, \infty)$ into $[k/N, (k+1)/N]$ gives
$$
\mathbb E\big[e^{-\frac{1}{2}N^2 Z_e^2}\big] \;\le\; \sum_{k=0}^\infty e^{-k^2/2}\,P_{1\mathrm D, D}\Big(\frac{k+1}{N}\Big) \;\le\; \left(\sum_{k=0}^\infty (2k+3)e^{-k^2/2}\right) P_{1\mathrm D, D}(1/N),
$$
proving (1.1).

**(2)** By $SO(2)$ rotation invariance of $D$, $X := Y - Y' \in \mathbb R^2$ has radially symmetric law, with $F(r) := \mathbb P(|X| \le r) = P_{2\mathrm D, D}(r)$ and $F(0) = 0$ (by Track 177 Theorem 4.2, $\mu_{H_D}$ is diffuse). Conditioning on $|X| = r$:
$$
P_{1\mathrm D, D}(\delta) \;=\; F(\delta) + \frac{2}{\pi}\int_{(\delta, \infty)} \arcsin\!\Big(\frac{\delta}{r}\Big)\,dF(r).
$$
By Tonelli's theorem, $\int_{(\delta, \infty)} r^{-1}\,dF(r) = \int_{(\delta, \infty)}\int_r^\infty u^{-2}\,du\,dF(r) = \int_\delta^\infty \frac{F(u) - F(\delta)}{u^2}\,du = \int_\delta^\infty \frac{F(u)}{u^2}\,du - \frac{F(\delta)}{\delta}$. Applying $\frac{2}{\pi} t \le \frac{2}{\pi}\arcsin(t) \le t$ on $[0, 1]$:
- Upper bound: $P_{1\mathrm D, D}(\delta) \le F(\delta) + \delta(\int_\delta^\infty F(u)u^{-2}\,du - F(\delta)/\delta) = \delta\int_\delta^\infty F(u)u^{-2}\,du$.
- Lower bound: $P_{1\mathrm D, D}(\delta) \ge F(\delta) + \frac{2}{\pi}\delta(\int_\delta^\infty F(u)u^{-2}\,du - F(\delta)/\delta) = \frac{2}{\pi}\delta\int_\delta^\infty F(u)u^{-2}\,du + (1 - \frac{2}{\pi})F(\delta) \ge \frac{2}{\pi}\delta\int_\delta^\infty F(u)u^{-2}\,du$.

This proves (1.2). For (1.3), $\int_1^\infty F(r)r^{-2}\,dr \in [P_{2\mathrm D, D}(1), 1] \asymp 1$ uniformly over $D \in \mathcal R$ (by uniform localization tails of $Y$), and substituting Track 177 Theorem 10.1 (34) ($P_{2\mathrm D, D}(r) \asymp r^2 a_D(r)^{-3}$ for $0 < r \le 1$) and $u = 1/r$ proves (1.3).

**(3)** Writing $X = |X|(\cos\Theta, \sin\Theta)$ with $\Theta \sim \mathrm{Unif}[0, 2\pi)$ independent of $|X|$ by $SO(2)$-isotropy gives $\mathbb E[e^{i u e\cdot X} \mid |X| = r] = \frac{1}{2\pi}\int_0^{2\pi} e^{i u r\cos\theta}\,d\theta = J_0(ur)$. Integrating over $u \in [0, N]$ by Fubini (valid since $|J_0| \le 1$) gives the first identity in (1.4). Letting $N \to \infty$ (via monotone convergence on $I_D(N)$ and $\lim_{A\to\infty}\int_0^A J_0(t)\,dt = 1$, using $\sup_{A \ge 0} |\int_0^A J_0(t)\,dt| < \infty$ and dominated convergence when $\mathbb E[|X|^{-1}] < \infty$, and Fatou/Tauberian equivalence (1.3) when $\mathbb E[|X|^{-1}] = \infty$) yields $I_D(\infty) = \mathbb E[|X|^{-1}]$. Independence of $\Theta$ and $|X|$ immediately gives (1.5) for all $s \in (0, 1)$, since $\mathbb E[|\cos\Theta|^{-s}] = c_s < \infty$.

**(4)** Assume **(E1)** ($\kappa_+ < 1/4$). By the definition of $\kappa_+$, there exists $c' > 0$ such that uniformly in $D \in \mathcal R$, $q_D(h) \ge c h^{1/4 - c'}$ for $0 < h \le 1$, hence $a_D(\delta) \ge c_1 \delta^{2/5 - c_2}$ for $0 < \delta \le 1$ ($c_2 > 0$). By Track 177 Theorem 10.1 (34), $P_{2\mathrm D, D}(\delta) \asymp \delta^2 a_D(\delta)^{-3} \le C \delta^{4/5 + 3 c_2}$, $P_{2\mathrm D, D}(w_D(h)) \asymp h/q_D(h)^2 \le C h^{1/2 + 2c'}$ and $\le C q_D(h)^{2 + c_3}$, and (1.3) gives $I_D(N) \asymp N P_{1\mathrm D, D}(1/N) \le C N^{1/5 - 3c_2}$. Moreover, $\mathbb E[|Y - Y'|^{-4/5}] = \frac{4}{5}\int_0^\infty r^{-9/5} P_{2\mathrm D, D}(r)\,dr \le C \int_0^1 r^{-1 + 3c_2}\,dr + 1 < \infty$. Thus **(E1)** implies ALL of **(E2)–(E8)** (with $\underline D_2^{\mathrm{ann}}(\mu_{H_D}) \ge 4/5 + 3c_2$ uniformly).

Conversely, assume $\kappa_+ \ge 1/4$. By the compactness argument in Track 177 Corollary 17.2 (lines 1272), there exists a contact law $D \in \mathcal R$ with $2^{n/4} q_D(2^{-n}) \le 1$ for every $n \ge 1$, hence $q_D(h) \le C h^{1/4}$ for all $h \in (0, 1]$ and $a_D(\delta) \le C' \delta^{2/5}$ for all $\delta \in (0, 1]$. By Track 177 Theorem 10.1 (34), for THIS law $D$ and ALL sufficiently small $\delta, h > 0$:
$$
P_{2\mathrm D, D}(\delta) \;\asymp\; \frac{\delta^2}{a_D(\delta)^3} \;\ge\; c\,\delta^{4/5}, \qquad
P_{1\mathrm D, D}(\delta) \;\ge\; P_{2\mathrm D, D}(\delta) \;\ge\; c\,\delta^{4/5}, \qquad
I_D(N) \;\ge\; c\,N^{1/5},
$$
$$
P_{2\mathrm D, D}(w_D(h)) \;\asymp\; \frac{h}{q_D(h)^2} \;\ge\; c\,h^{1/2} \;\text{ and }\; \ge\; c\,q_D(h)^2 \;=\; c\,a_D(w_D(h))^2,
$$
and $\mathbb E[|Y - Y'|^{-4/5}] = \frac{4}{5}\int_0^\infty r^{-9/5} P_{2\mathrm D, D}(r)\,dr \ge \frac{4}{5} c \int_0^{r_0} r^{-1}\,dr = +\infty$. Hence EVERY ONE of **(E2)–(E8)** fails for this contact law $D$, proving full equivalence of **(E1)–(E8)**.

**(5)** Comparing $P_{2\mathrm D, D^*}(w_{D^*}(h)) \asymp h/q_{D^*}(h)^2$ with $h^{a + o(1)} q_{D^*}(h)^b$ gives $h^{1 - a + o(1)} \le h^{(b + 2)\kappa_*}$, yielding (1.6) when $a < 1, b > -2$. For $\kappa_- > 1/5$, the identical compactness argument produces, whenever $\kappa_- \le 1/5$, a contact law $D \in \mathcal R$ with $a_D(\delta) \ge c \delta^{1/3}$ for all $\delta \in (0, 1]$, whence $P_{2\mathrm D, D}(\delta) \le C\delta$ and $I_D(N) \le C \log N$ (yet $\int_0^1 r^{-2} P_{2\mathrm D, D}(r)\,dr = \infty$ if $P_{2\mathrm D, D}(r) \asymp r$). $\square$

---

## 2. Conditional Marstrand Projection, the $2 - 3\alpha = 2\alpha$ Coincidence with *Stars*, and Multifractal Separation

Why did the correlation dimension $D_2^{\mathrm{ann}}(\mu_{H_D}) = 4/5$ appear at $\kappa = 1/4$, and can Marstrand's projection theorem or Frostman's lemma force $D_2^{\mathrm{ann}}(\mu_{H_D}) > 4/5$? We resolve all three geometric questions rigorously.

**Theorem 2 (Marstrand Threshold Dichotomy, *Stars* Coincidence, and Multifractal Obstruction).**
1. *(Marstrand Projection Dichotomy at $\kappa = 1/5$ vs. $\kappa = 1/4$.)* *For every $D \in \mathcal R$:*
   - *If $\kappa_+ < 1/5$ ($D_2^{\mathrm{ann}} > 1$), then $\mathbb E[\mathcal I_1(\mu_{H_D})] = I_D(\infty) < \infty$, so almost surely $\pi_e \# \mu_{H_D}$ is absolutely continuous with an $L^2(\mathbb R)$ density $p_e$ satisfying $\pi\,\mathbb E\int_{\mathbb R} |p_e(x)|^2\,dx = \mathbb E[\mathcal I_1(\mu_{H_D})] < \infty$.*
   - *If $\kappa_- > 1/5$ ($D_2^{\mathrm{ann}} < 1$), then $I_D(\infty) = \infty$, so $\mathbb E\int_{\mathbb R}|p_e(x)|^2\,dx = \infty$.*
   - *At the $\kappa = 1/4$ threshold ($D_2^{\mathrm{ann}} = 4/5 < 1$), the exponent $s = 4/5$ sits **strictly below** the Marstrand absolute-continuity threshold $s = 1$: by (1.5), $\mathbb E[\mathcal I_{4/5}(\pi_e \# \mu_{H_D})] = c_{4/5}\,\mathbb E[\mathcal I_{4/5}(\mu_{H_D})]$ with finite constant $c_{4/5} = \frac{\Gamma(1/10)}{\sqrt{\pi}\Gamma(3/5)} \approx 3.606$. Consequently, orthogonal projection onto $\mathbb R e$ produces **zero dimension collapse** and zero geometric obstruction at $D_2 = 4/5$.*

2. *(Exact Coincidence $2 - 3\alpha = 2\alpha$ with Backward 3-Stars, and Tilt-Area Breakdown.)* *In terms of $\alpha = 2\kappa/(1+\kappa)$, the $\kappa_+ < 1/4$ threshold $D_2^{\mathrm{ann}}(\mu_{H_D}) > 4/5$ is algebraically identical to*
   $$
   D_2^{\mathrm{ann}}(\mu_{H_D}) \;=\; 2 - 3\alpha \;>\; 2\alpha \;\Longleftrightarrow\; \alpha < \frac{2}{5} \;\Longleftrightarrow\; \kappa < \frac{1}{4},
   \tag{2.1}
   $$
   *where $2\alpha$ is the unconditional lower bound on the fixed-time backward 3-star dimension $\dim_{\mathrm H}(\mathcal T_3 \cap \{t = 0\}) \ge 2\alpha$ of Stars Corollary 5.1 (and equivalently $P_{2\mathrm D, D}(\delta) = o(a_D(\delta)^2)$ in Theorem 1 (E8)). While the stationary 3-star measure $\mu_{\mathcal R_3}$ of Stars Lemma 6.1 satisfies the deterministic Frostman-$2\alpha$ bound $\mu_{\mathcal R_3}(Q_\delta) \le C(\mathrm{osc}_{Q_\delta}\Psi)^2 \lesssim a_D(\delta)^2$ (hence $D_2^{\mathrm{ann}}(\mu_{\mathcal R_3}) \ge 2\alpha$), the analogous 2D linear-tilt subdifferential area $S(Q_\delta) := \{v \in \mathbb R^2 : \mathrm{argmin}_x(H_D(x) + G_D(x) + v\cdot x) \in Q_\delta\}$ only admits the deterministic upper bound*
   $$
   |S(Q_\delta)| \;\le\; \left(\frac{2\,\mathrm{osc}_{3 Q_\delta}(H_D + G_D)}{\delta}\right)^2 \;\asymp\; \delta^{2\alpha - 2} \;\gg\; 1,
   \tag{2.2}
   $$
   *which diverges as $\delta \downarrow 0$ for every $\alpha < 1$ and cannot yield a Frostman bound on $\mu_{H_D}$.*

3. *(Strict Multifractal Non-Monofractality and Quenched-vs-Annealed Gap.)*
   - *For every $D \in \mathcal R$, almost surely $\mathrm{supp}(\mu_{H_D}) = \mathbb R^2$ (dimension $2$), and by Fatou/Jensen, $D_2^{\mathrm{ann}}(\mu_{H_D}) \le D_2^{\mathrm q}(\mu_{H_D}) \le D_1(\mu_{H_D}) \le \dim_{\mathrm H}(\mu_{H_D}) \le \dim_{\mathrm H}(\mathrm{supp}\,\mu_{H_D}) = 2$.*
   - *Even in the exact 1+1D Brownian benchmark ($H = B_0$, $G = B_1$, $G' = B_2$ independent standard 1D Brownian motions on $[-1, 1]$), the annealed $q$-copy collision exponent $\tau_q$ ($\mathbb E[\sum_j \mu_H(I_j)^q] = \delta^{\tau_q + o(1)}$) satisfies $\tau_1 = 0$, exact planar-wedge value $\tau_2 = 2\cdot\frac{\pi}{2(2\pi/3)} - 1 = 1/2$, and logarithmic growth $\tau_q \le C \log q$ as $q \to \infty$, proving strict non-monofractality:*
     $$
     D_\infty^{\mathrm{ann}}(\mu_H) \;:=\; \lim_{q \to \infty}\frac{\tau_q}{q - 1} \;=\; 0 \;<\; D_2^{\mathrm{ann}}(\mu_H) \;=\; \frac{1}{2} \;<\; \dim_{\mathrm H}(\mathrm{supp}\,\mu_H) \;=\; 1.
     \tag{2.3}
     $$
   *Consequently, establishing $\dim_{\mathrm H}(\mu_{H_D}) > 4/5$ (or quenched Frostman bounds without annealed $L^2$ integrability) does **not** imply $\kappa_+ < 1/4$.*

*Proof.*
**(1)** Immediate from (1.4)–(1.5) and Plancherel's identity $I_D(\infty) = \frac{1}{2}\int_{-\infty}^\infty \mathbb E|\phi_D(u)|^2\,du = \pi\,\mathbb E\int_{\mathbb R}|p_e(x)|^2\,dx$ whenever $I_D(\infty) < \infty$.

**(2)** Equation (2.1) is direct algebra from $2 - 3\alpha > 2\alpha \iff \alpha < 2/5$. For (2.2), if $v \in S(Q_\delta)$, there exists $x_0 \in Q_\delta$ with $F(x_0) + v\cdot x_0 \le F(x) + v\cdot x$ for all $x \in \mathbb R^2$ ($F = H_D + G_D$). Testing $x = x_0 \pm \delta e_i \in 3 Q_\delta$ gives $|v_i|\delta \le \mathrm{osc}_{3 Q_\delta}(F)$ ($i = 1, 2$), yielding (2.2). (Although $\mathbb E[|S(Q_\delta)|] = \delta^2$ by shear invariance $Y_v \stackrel{\mathrm{law}}{=} Y_0 - v$, the pointwise supremum scales as $\delta^{2\alpha - 2}$ because rough functions have $\delta^{\alpha - 1}$-steep local valleys.)

**(3)** For $\mathrm{supp}(\mu_{H_D}) = \mathbb R^2$: fix any rational ball $B(x_0, \varepsilon) \subset \mathbb R^2$. Given $H_D$, the profile $H_D$ is bounded above on $B(x_0, \varepsilon)$ and grows sublinearly at infinity (*Rays* §5). By the prescribed fast-trip lower bound (*Pairs* §4 / *Midpoints* §2.2), with strictly positive conditional probability given $H_D$, $G_D$ has a confined fast pin into $B(x_0, \varepsilon)$ beating all exterior points, so $\mu_{H_D}(B(x_0, \varepsilon)) > 0$; taking a countable intersection over rational balls proves $\mathrm{supp}(\mu_{H_D}) = \mathbb R^2$ a.s.

For the exact 1+1D Brownian calculation: put $U = \frac{1}{\sqrt 2}(B_0 + B_1)$ and $V = \frac{1}{\sqrt 2}(B_0 + B_2)$, a pair of standard 1D Brownian motions with correlation $\rho = 1/2$. Writing $U = W_1$ and $V = \frac{1}{2} W_1 + \frac{\sqrt 3}{2} W_2$ with independent standard 1D Brownian motions $(W_1, W_2)$, the positive quadrant $\{U > 0,\, V > 0\}$ is the planar wedge $\{W_1 > 0,\, \frac{1}{2}W_1 + \frac{\sqrt 3}{2}W_2 > 0\}$ bounded by rays at angles $-\pi/6$ and $+\pi/2$, of opening angle $\phi = 2\pi/3$. The survival probability of 2D Brownian motion in a wedge of angle $\phi$ from radius $\sqrt\delta$ to radius $1$ scales as $(\sqrt\delta)^{\pi/\phi} = \delta^{\pi/(2\phi)} = \delta^{3/4}$. By independence of increments to the left and right of a site $x_0$, the probability that both $U$ and $V$ attain their minimum on $[-1, 1]$ inside a given $\delta$-interval $I_j$ scales as $\delta^{3/4}\cdot \delta^{3/4} = \delta^{3/2}$; summing over $\delta^{-1}$ intervals yields $\tau_2 = 3/2 - 1 = 1/2$.

For large integer $q \ge 2$, fix $M := 2\sqrt{\log(8q)} \ge 4$ (independent of $\delta$), and for any interior $\delta$-interval $I_j$ centered at $x_j \in [-1/2, 1/2]$ consider the event $E_M(x_j) := \{\forall |t| \in [\delta, 2],\; B_0(x_j + t) - B_0(x_j) \ge M\sqrt{|t|}\}$. Under the Lamperti transform $B_0(x_j + e^s) - B_0(x_j) = e^{s/2} U(s)$ ($s \in [-\log(1/\delta), \log 2]$), $U(s)$ is a stationary 1D Ornstein–Uhlenbeck process with generator $-\frac{1}{2}\partial_u^2 + \frac{1}{2} u \partial_u$, whose principal Dirichlet eigenvalue on $(M, \infty)$ obeys the variational upper bound $\lambda_{\mathrm{OU}}(M) \le C_1 M^2$ (via the test function $(u - M)e^{-\frac{1}{2}M(u - M)}$). By independence of left and right increments, $\mathbb P(E_M(x_j)) \ge c_M \delta^{2\lambda_{\mathrm{OU}}(M)} \ge c_M \delta^{2 C_1 M^2}$.

Conditional on $E_M(x_j)$, each independent copy $B_k$ ($1 \le k \le q$) achieves $\mathrm{argmin}_{[-1,1]}(B_0 + B_k) \in I_j$ whenever $B_k(x_j + t) - B_k(x_j) \ge -M\sqrt{|t|}$ for all $|t| \in [\delta, 2]$. On the right side $t > 0$, decompose $[\delta, 2]$ into dyadic shells $[2^{-n-1}, 2^{-n}]$ ($-1 \le n \le \lfloor\log_2(1/\delta)\rfloor$) and put $A_n := \{\inf_{t \in [2^{-n-1}, 2^{-n}]}(B_k(x_j + t) - B_k(x_j)) \ge -M 2^{-(n+1)/2}\}$. Because $\mathrm{Cov}(B_k(x_j + s) - B_k(x_j),\, B_k(x_j + t) - B_k(x_j)) = \min(s, t) \ge 0$ for all $s, t > 0$, Pitt's Gaussian positive-association theorem applies to the increasing events $A_n$, while Brownian scaling and the reflection principle give $\mathbb P(A_n) = \mathbb P(\inf_{u \in [1/2, 1]} B(u) \ge -M/\sqrt 2) \ge 1 - 2 e^{-M^2/4}$. Hence
$$
\mathbb P\big(\forall t \in [\delta, 2],\; B_k(x_j + t) - B_k(x_j) \ge -M\sqrt t\big)
\;\ge\; \prod_{n=-1}^{\lfloor\log_2(1/\delta)\rfloor} \big(1 - 2 e^{-M^2/4}\big)
\;\ge\; \frac{1}{4}\,\delta^{4 e^{-M^2/4}}.
$$
Squaring for the independent left side and raising to the $q$-th power for the $q$ conditionally independent copies $B_1, \dots, B_q$ gives conditional probability at least $4^{-2q} \delta^{8 q e^{-M^2/4}} = 4^{-2q}\delta^1$ by the choice $M = 2\sqrt{\log(8q)}$. Summing over $\asymp \delta^{-1}$ interior intervals $I_j \subset [-1/2, 1/2]$ yields
$$
\mathbb E\Big[\sum_j \mu_{B_0}(I_j)^q\Big]
\;\ge\; c_q\,\delta^{-1} \cdot \delta^{2 C_1 M^2} \cdot \delta^1
\;=\; c_q\,\delta^{8 C_1 \log(8q)},
$$
proving $\tau_q \le 8 C_1 \log(8q)$ and hence $D_\infty^{\mathrm{ann}}(\mu_{B_0}) = \lim_{q\to\infty}\tau_q/(q-1) = 0 < 1/2 = D_2^{\mathrm{ann}}(\mu_{B_0})$, establishing (2.3). (Single-core 1+1D Brownian motion sampling on $N = 2048$ corroborates strict concavity already at $q = 2, 3, 4$: $\tau_2 \approx 0.50$, $\tau_3 \approx 0.75 < 1.00$, $\tau_4 \approx 0.94 < 1.50$.) $\square$

---

## 3. Asymmetric Filter Breakthrough on the $D_2^{\mathrm{ann}} > 4/5$ Portal and Exact Stretched-Exponential Rough-Limit Obstruction

Track 189 §4 established that every previously studied $\kappa_+ < 1/4$ portal (*Triangles* wide Eq. (3.11), Track 167 stationary rays $j > 5$, *Response* `Cor 2` $K/A$, Track 166 $r(D)$) is walled off simultaneously by **five** adversarial filters:
1. $1+1\mathrm D$ Directed Landscape ($\kappa = 1/3$);
2. $2+1\mathrm D$ Time-White Spatially-Riesz Gaussian FPP ($\gamma_R \in (1/2, 4/5)$, $\kappa = \frac{2-\gamma_R}{4+\gamma_R} \in (1/4, 1/3)$);
3. $2+1\mathrm D$ Heavy-Tailed `Pareto-Drift` ($\alpha_P \in (7, 9)$, $\kappa = \frac{2}{\alpha_P - 1} \in (1/4, 1/3)$);
4. Hierarchical diamond lattice $\mathcal G(2, 2)$ ($\chi_*(2) \approx 0.299$);
5. Static fractional Gaussian surfaces $B_\nu$ ($\nu \ge 2/5$).

We now prove a **major structural surprise**: inside Track 177 Corollary 17.2 (85), **`Delta` (Track 177 Theorem 10.1) has ALREADY consumed `(A1)+(A2)+(A3)+(A6)`** to force the collision lower bound $P_{2\mathrm D, D}(\delta) \ge c \delta^2 a_D(\delta)^{-3}$ — which **neutralizes Filters 2, 3, and 5** for the remaining upper-bound half $P_{2\mathrm D, D}(\delta) = o(\delta^{4/5})$, while exposing a brand-new, razor-sharp **rough-limit ($\alpha \downarrow 0$) stretched-exponential obstruction**!

**Theorem 3 (Asymmetric Filter Audit of $D_2^{\mathrm{ann}} > 4/5$ and Exact Rough-Limit Obstruction).**
1. *(Neutralization of Filters 2, 3, and 5 inside Track 177 Cor. 17.2.)*
   - *Filter 2 ($2+1\mathrm D$ Time-White Spatially-Riesz Gaussian FPP with spatial covariance $K(x - y) = |x - y|^{-\gamma_R}$, $\gamma_R \in (0, 2)$):* By the exact Clark–Ocone / Itô martingale isometry for time-white Gaussian noise, the prediction-variance rate $F'(t) = \frac{d}{dt}{\rm Var}(\mathbb E[Z \mid \mathcal F_t])$ satisfies
     $$
     F'(t) \;=\; \mathbb E\big[|Y_t - Y_t'|^{-\gamma_R}\big] \;=\; \mathbb E\big[\mathcal I_{\gamma_R}(\mu_t)\big] \;<\; \infty,
     \tag{3.1}
     $$
     *breaking Delta's spatial Efron–Stein lower bound $P_{2\mathrm D}(w(h)) \ge c h/q(h)^2$ (which requires `(A3)` spatial independence). In particular, (3.1) enforces $D_2^{\mathrm{ann}}(\mu_t) \ge \gamma_R$, and in the smooth-noise limit $\gamma_R \downarrow 0$ ($\kappa \uparrow 1/2$, $\alpha \uparrow 2/3$), $D_2^{\mathrm{ann}}(\mu_t) \to 2 \gg 4/5$.*
   - *Filter 3 ($2+1\mathrm D$ Heavy-Tailed `Pareto-Drift`, $\alpha_P \in (7, 9)$, $\kappa = \frac{2}{\alpha_P - 1} \in (1/4, 1/3)$):* A single giant reward of size $\Theta(1)$ inside the depth-$h$ slab $[1/2 - h, 1/2] \times B(0, 1)$ occurs with probability $\Theta(h) = \Theta(\delta^z)$ ($z = \frac{2}{1+\kappa} \in (3/2, 8/5) \gg 4/5$) and contributes $\Theta(h \cdot 1^2) = \Theta(h)$ directly to $F(1/2) - F(1/2 - h)$, blowing up Track 177 eq. (35)'s $W_f^*$ (which requires `(A6)` light tails) and breaking Delta's lower bound $P_{2\mathrm D}(\delta) \ge c \delta^{2 - 3\alpha}$.
   - *Filter 5 (Static 2D Gaussian surfaces at $\alpha \ge 2/5$):* Static $B_\alpha$ breaks Delta's min-plus dynamics, while at $\alpha = 1/2$ the exact 2D product Brownian sheet $H(x_1, x_2) = B_1(x_1) + B_2(x_2)$ satisfies $P_{2\mathrm D}(\delta) = P_{1\mathrm D}^{\mathrm{BM}}(\delta)^2 \asymp \delta^{1/2} \cdot \delta^{1/2} = \delta^1 \ll \delta^{4/5}$ ($D_2^{\mathrm{ann}} = 1 > 4/5$).

2. *(Exact Stretched-Exponential Rough-Limit ($\alpha \downarrow 0$) Obstruction.)* *Let $N = \delta^{-d_\perp} \ge 2$ and let $E_1, \dots, E_N, F_1, \dots, F_N, F'_1, \dots, F'_N$ be i.i.d. nonnegative random variables with stretched-exponential upper tail $\mathbb P(E_1 > u) = \exp(-u^\beta)$ ($\beta \ge 1$). Put $I := \mathrm{argmax}_{1 \le j \le N}(E_j + F_j)$ and $I' := \mathrm{argmax}_{1 \le j \le N}(E_j + F'_j)$ (equivalently minimizing $H + G$ and $H + G'$ with $H(j) = -E_j$, $G(j) = -F_j$, $G'(j) = -F'_j$).*
   - *For every $\beta > 1$,*
     $$
     \lim_{N \to \infty} \frac{-\log \mathbb P(I = I')}{\log N} \;=\; \theta_{\mathrm{iid}}(\beta) \;:=\; \frac{2^\beta}{\big(1 + 2^{1/(\beta - 1)}\big)^{\beta - 1}} - 1 \;\in\; (0, 1),
     \tag{3.2}
     $$
     *yielding exact $d_\perp$-dimensional collision dimension $D_2^{\mathrm{iid}}(\beta; d_\perp) = d_\perp\,\theta_{\mathrm{iid}}(\beta)$:*
     - *$\beta = 2$ (Gaussian / 2D GFF limit, $d_\perp = 2$): $D_2^{\mathrm{iid}}(2; 2) = \mathbf{2/3} \approx 0.6667 < 4/5$;*
     - *$\beta = 4/3$ (exact 3D FPP lower-tail exponent $\frac{1}{1-\kappa}$ at $\kappa = 1/4$, $d_\perp = 2$): $D_2^{\mathrm{iid}}(4/3; 2) = 2\big((16/9)^{1/3} - 1\big) \approx \mathbf{0.4228} \ll 4/5$;*
     - *$\beta = 29/22$ (Oliveira $\kappa = 7/29$, $d_\perp = 2$): $D_2^{\mathrm{iid}}(29/22; 2) \approx \mathbf{0.4108} \ll 4/5$.*
   - *For $\beta = 1$ (exponential $\psi_1$ tail $\mathbb P(E_1 > u) = e^{-u}$), there is a constant $c > 0$ such that for all $N \ge 3$,*
     $$
     \mathbb P(I = I') \;\ge\; \frac{c}{\log N} \qquad \big(\text{so } D_2^{\mathrm{iid}}(1; d_\perp) = \mathbf{0}\big).
     \tag{3.3}
     $$

3. *(Exact Single-Level $m$-Site Super-Heavy Limit vs. Cross-Scale Conditioning Bias.)* *For $m \ge 2$ sites with i.i.d. continuous variables $(X_j, Y_j, Y'_j)_{j=1}^m$ of common law $\mathcal L$:*
   - *At $m = 2$, $\mathbb P(\mathrm{argmin}_{j \le 2}(X_j + Y_j) = \mathrm{argmin}_{j \le 2}(X_j + Y'_j)) = \mathbf{2/3}$ identically for EVERY continuous law $\mathcal L$.*
   - *In the max-stable super-heavy negative-tail limit where $\min_j(X_j + Y_j)$ is realized at $\arg\min\{\min_j X_j, \min_j Y_j\}$, $\mathbb P(I = I') = \frac{1}{3} + \frac{2}{3m}$ (giving $1/2 = 2^{-1}$, i.e., single-level $D_2 = 1 > 4/5$, at $m = 4$).*

*Proof.*
**(1)** For time-white Gaussian noise $\xi(t, x)$ with spatial covariance $K(x - y)$ (first regularized at UV scale $\varepsilon > 0$ and then passed to the limit), the minimal passage time $Z = \inf_\gamma \int_0^1 (\frac{1}{2}|\dot\gamma(t)|^2 + \xi(t, \gamma(t)))\,dt$ has a.s. unique geodesic $Y_t$ and Malliavin derivative $D_{t, x} Z = \delta(x - Y_t)$. By the Clark–Ocone formula, $M_t = \mathbb E[Z \mid \mathcal F_t]$ satisfies $dM_t = \int_{\mathbb R^2} \mu_t(dx)\,\xi(dt, dx)$, whose quadratic variation is $\frac{d}{dt}\langle M \rangle_t = \iint K(x - y)\,\mu_t(dx)\,\mu_t(dy)$. Taking expectations yields (3.1). The `Pareto-Drift` scaling and 2D product Brownian motion identities follow immediately from Theorem 2(3) and the giant-reward calculation: in `Pareto-Drift` ($\kappa = 2/(\alpha_P - 1)$, $w(h) = h^{(1+\kappa)/2}$), $\mathbb P(\max_{[1/2-h, 1/2] \times B(0,1)} \omega > 1) \asymp h = w(h)^z$ with $z = 2/(1+\kappa) \in (3/2, 8/5)$ for $\kappa \in (1/4, 1/3)$.

**(2)** Let $\beta > 1$. Put $f_1(m) := \inf_{x \in [0, m]}(x^\beta + (m - x)^\beta) = 2^{1-\beta} m^\beta$ (attained at $x = m/2$) and $f_2(m) := \inf_{x \in [0, m]}(x^\beta + 2(m - x)^\beta)$. Setting $\frac{d}{dt}[t^\beta + 2(1 - t)^\beta] = 0$ gives $t_*/(1 - t_*) = 2^{1/(\beta - 1)} =: r$, hence $t_* = r/(1+r)$, $1 - t_* = 1/(1+r)$, and $r^\beta = 2r$, so
$$
f_2(m) \;=\; c_2(\beta)\,m^\beta, \qquad
c_2(\beta) \;:=\; \frac{r^\beta + 2}{(1 + r)^\beta} \;=\; \frac{2}{(1 + r)^{\beta - 1}}, \qquad
\frac{c_2(\beta)}{2^{1 - \beta}} \;=\; 1 + \theta_{\mathrm{iid}}(\beta).
$$
Since $1 < r < 1 + r < 2r$, we have $2 < (1 + r)^{\beta - 1} < 2^\beta$ and $1 + r > 2$, whence $\theta_{\mathrm{iid}}(\beta) \in (0, 1)$ for all $\beta > 1$ (and $c_2(\beta) < 1$ since $(1 + r)^{\beta - 1} > 2$). Using the density $\beta x^{\beta - 1} e^{-x^\beta}$ of $E_1$:
$$
e^{-2^{1-\beta} m^\beta} \;=\; \mathbb P(E_1 > m/2)\mathbb P(F_1 > m/2) \;\le\; \mathbb P(E_1 + F_1 > m) \;=\; e^{-m^\beta} + \int_0^m \beta x^{\beta - 1} e^{-x^\beta - (m - x)^\beta}\,dx \;\le\; (1 + m^\beta)e^{-2^{1-\beta} m^\beta},
$$
and similarly,
$$
e^{-c_2(\beta) m^\beta} \;=\; \mathbb P(E_1 > t_* m)\mathbb P(F_1 > (1 - t_*)m)^2 \;\le\; \mathbb P(E_1 + F_1 > m,\, E_1 + F'_1 > m) \;\le\; (1 + m^\beta)e^{-c_2(\beta) m^\beta}.
$$
Fix $\varepsilon \in (0, 1/4)$ and put $m_\pm := ((1 \pm \varepsilon)2^{\beta - 1}\log N)^{1/\beta}$, $M := \max_{j \le N}(E_j + F_j)$, $M' := \max_{j \le N}(E_j + F'_j)$. Then $\mathbb P(M \le m_-) \le (1 - N^{-(1-\varepsilon)})^N \le \exp(-N^\varepsilon)$ and $\mathbb P(M > m_+) \le N(1 + m_+^\beta)N^{-(1+\varepsilon)} = O(N^{-\varepsilon}\log N)$. Therefore:
- *Upper bound:* $\mathbb P(I = I') \le 2\mathbb P(M \le m_-) + N\,\mathbb P(E_1 + F_1 > m_-,\, E_1 + F'_1 > m_-) \le 2 e^{-N^\varepsilon} + (1 + m_-^\beta) N^{1 - (1-\varepsilon)(1+\theta_{\mathrm{iid}}(\beta))}$.
- *Lower bound:* Setting $M_{\setminus 1} := \max_{2 \le j \le N}(E_j + F_j)$ and $M'_{\setminus 1} := \max_{2 \le j \le N}(E_j + F'_j)$ (independent of $(E_1, F_1, F'_1)$), for all sufficiently large $N$ we have $\mathbb P(M_{\setminus 1} \le m_+,\, M'_{\setminus 1} \le m_+) \ge 1 - 2\mathbb P(M > m_+) \ge 1/2$, whence
  $$
  \mathbb P(I = I') \;=\; N\,\mathbb P(I = I' = 1) \;\ge\; \frac{1}{2} N\,\mathbb P(E_1 + F_1 > m_+,\, E_1 + F'_1 > m_+) \;\ge\; \frac{1}{2} N^{1 - (1+\varepsilon)(1+\theta_{\mathrm{iid}}(\beta))}.
  $$
Sending $N \to \infty$ and then $\varepsilon \downarrow 0$ proves (3.2).

For $\beta = 1$, $\mathbb P(E_1 + F_1 > m) = (1 + m)e^{-m}$ is exact. Put $m_+ := \log N + \log\log N + 3$. For all $N \ge 3$, $N(1 + m_+)e^{-m_+} = \frac{1 + \log N + \log\log N + 3}{e^3 \log N} \le \frac{1}{4}$ (increasing the constant $3$ if needed for small $N$), so $\mathbb P(M_{\setminus 1} \le m_+,\, M'_{\setminus 1} \le m_+) \ge 1/2$. Meanwhile $\mathbb P(E_1 + F_1 > m_+,\, E_1 + F'_1 > m_+) \ge \mathbb P(E_1 > m_+) = e^{-m_+} = \frac{e^{-3}}{N\log N}$. Multiplying by $N/2$ yields (3.3).

**(3)** For $m = 2$, put $A = X_1 - X_2$, $B = Y_1 - Y_2$, $B' = Y'_1 - Y'_2$ (three i.i.d. symmetric continuous random variables). By symmetry, each of $|A|, |B|, |B'|$ is the largest with probability $1/3$. If $|A|$ is largest, $\mathrm{sgn}(A+B) = \mathrm{sgn}(A) = \mathrm{sgn}(A+B')$ gives $I = I'$ with probability $1$. If $|B|$ is largest, $\mathrm{sgn}(A + B) = \mathrm{sgn}(B)$ is an independent fair sign given $(|A|, |B|, |B'|, A, B')$, so $I = I'$ has conditional probability $1/2$; symmetrically if $|B'|$ is largest. Total: $\frac{1}{3}(1) + \frac{1}{3}(\frac{1}{2}) + \frac{1}{3}(\frac{1}{2}) = 2/3$. For the max-stable super-heavy negative-tail limit on $m$ sites, let $j_X = \mathrm{argmin}_j X_j$ ($M_X = \min_j X_j$), and similarly $(j_Y, M_Y)$, $(j_{Y'}, M_{Y'})$; by independence of locations and magnitudes, $M_X < \min(M_Y, M_{Y'})$ (prob $1/3$) forces $I = I' = j_X$, while either of the other two orderings (prob $2/3$) makes $I$ and $I'$ independent uniform sites (collision prob $1/m$), totaling $\frac{1}{3} + \frac{2}{3m}$. $\square$

### 3.1. Exact Surviving Wall for Direct Proofs of $D_2^{\mathrm{ann}}(\mu_{H_D}) > 4/5$

Theorem 3 exposes with surgical precision **what any direct proof of $\kappa_+ < 1/4$ via Track 177 Corollary 17.2 (85) MUST use** — and why all naive direct attacks fail:

1. **Must use BOTH $d_\perp = 2$ AND the contact-law smoothness $a_D(\delta) \le C \delta^{2/5}$:**
   - Dropping $d_\perp = 2$ is blocked by 1+1D Brownian motion / Directed Landscape ($D_2^{\mathrm{ann}} = 1/2 < 4/5$).
   - Dropping $a_D(\delta) \le C \delta^{2/5}$ (allowing $\alpha \downarrow 0$) is blocked by Theorem 3(2) even in $d_\perp = 2$: 2D GFF ($\beta = 2$) has $D_2 = 2/3 < 4/5$, a 2D log-correlated field with 3D FPP's exact lower tail ($\beta = 4/3$) has $D_2 \approx 0.4228 \ll 4/5$, and a $\psi_1$ field ($\beta = 1$) has $D_2 = 0$!
2. **Why multi-scale wave-ball / separated-cone expulsion around $Y$ fails to beat $\delta^{4/5}$:**
   Conditioning on $(H_D, G_D)$ fixes $Y$, and Track 177 Theorem 5.1 (10) guarantees $\sup_{|z - Y| \le 2 r_k}(H_D(z) - H_D(Y)) \le V_k a_D(r_k)$ with stretched-exponential $V_k$ at every dyadic scale $r_k = 2^k \delta$. However:
   - Inside the annulus $A_k = \{r_k \le |z - Y| \le 2 r_k\}$, there are only $O(1)$ disjoint balls of scale $r_k$ (placing $M$ smaller balls of radius $\rho = r_k/(4 D_0 M)$ gives pins of scale $a_D(\rho) \ll a_D(r_k)$, requiring saving $M^\alpha$ in $\rho$-units of super-exponentially small probability $\exp(-c M^{\alpha/(1-\kappa)})$). Thus across $K = \log_2(1/\delta)$ dyadic scales, multi-scale expulsion yields only $P_{2\mathrm D, D}(\delta) \le C \delta^{c_0}$ for an unquantified tiny $c_0 \ll 1/2 < 4/5$.
   - Testing $m \to \infty$ separated angular cones $W_1, \dots, W_m$ in $A_k$ fails because all $m$ cones share the **same** base value $G_D'(Y)$: a single confined fast pin of $G_D'$ along its central tube from $(0, Y)$ at scale $r_k$ (saving $M_0 a_D(r_k)$, where $M_0$ is independent of $m$ since $\inf_{A_k}(G_D' - G_D'(Y)) \ge -U_k a_D(r_k)$ uniformly on the continuum annulus!) simultaneously defeats all $\infty$ cones with fixed positive probability $p_{\mathrm{pin}}(M_0) > 0$.
3. **Why cross-scale conditioning bias blocks even static Gaussian 2D fBM $B_{2/5}$ today:**
   By Theorem 3(3), on a **single** 2D dyadic refinement step ($m = 4$ quadrants), even the worst heavy-tailed distribution has $D_2 = 1 > 4/5$ (and single-core diagnostic checks across 12 distributions confirm $P(I = I') \in [0.440, 0.499] < 0.500$). What depresses $D_2$ below $1$ (to $5/6 \approx 0.8333$ conjecturally in 3D FPP, and below $4/5$ as $\alpha \downarrow 0$) is **cross-scale conditioning bias**: conditioning $Y$ and $Y'$ to pick the same quadrant at scale $r_k$ selects a deep negative well of $H_D$ from finer scales $< r_k$, boosting the collision probability at scale $r_{k+1}$. Controlling this multi-scale persistence exponent past $4/5$ is currently **open even for isotropic Gaussian 2D fBM $B_{2/5}$** (where Slepian's inequality fails to compare $B_{2/5}$ against $B_{1/2}$ because the normalized increment correlation $\rho_\alpha(x, y)$ increases with $\alpha$ at small angles yet decreases with $\alpha$ at $\theta = \pi$, crossing inside the domain).

---

## 4. Testing Track 181 Theorem 1 Against *Stars* and *Triangles* Wide Eq. (3.11) / Track 189 Theorem 2.1

We now test the second half of the attack plan: can Track 181 Theorem 1's strictly fractal 2+1D competition interfaces ($\underline{\dim}_{\mathrm B}(\mathcal C_1) \ge 1 + \eta > 1$) and its separated-ball wave construction yield a strict improvement $j_0 > 3$ in *Triangles* wide Eq. (3.11) / Track 189 Theorem 2.1, or *Stars* Table Row 1?

**Answer: NO — in fact, Track 181's fractal mechanism pushes *Stars* and *Triangles* in the EXACT OPPOSITE DIRECTION (increasing 3-star multiplicity and sign cancellation, pushing $\mathbb E[Q_{\mathrm{vol}}]$ UP rather than DOWN)!**

Fix any $D \in \mathcal R$ (no self-similarity) and three non-collinear directions $v_0 = (0, 0)$, $v_1 = (1, 0)$, $v_2 = (0, 1)$ (so $|\det L| = 1$). Let $\Psi(y) := (H^{v_0}(0, y) - H^{v_1}(0, y),\; H^{v_0}(0, y) - H^{v_2}(0, y))$. For a price shift $b = (b_1, b_2) \in \mathbb R^2$, put $\widetilde H_0 = H^{v_0}$, $\widetilde H_1 = H^{v_1} + b_1$, $\widetilde H_2 = H^{v_2} + b_2$, and define the three open territories $U_i(b) := \{y \in \mathbb R^2 : \widetilde H_i(y) < \min_{j \ne i}\widetilde H_j(y)\}$ ($i = 0, 1, 2$). Triangulate $\mathbb R^2$ by dividing each grid square $Q = q + [0, r]^2$ ($q \in r\mathbb Z^2$) into the two triangles $T_1(Q) = (q, q + re_1, q + re_1 + re_2)$ and $T_2(Q) = (q, q + re_2, q + re_1 + re_2)$ as in *Stars* §1 & §7.3, with signed price areas $J_1(Q), J_2(Q)$ (*Stars* eq. (1.1)) and successful price hexagons $P(T_1(Q)), P(T_2(Q)) \subset \mathbb R^2$. For any box $Q_{R_0} = [-R_0, R_0]^2$ ($R_0 \in r\mathbb N$), let $M_r^{Q_{R_0}}(b)$ be the number of **Sperner triangles** $T$ in $Q_{R_0}$ whose three vertices lie in the three distinct territories $U_0(b), U_1(b), U_2(b)$ (equivalently $b \in P(T)$). Let $p_3^{\mathrm{vert}}(r) := \mathbb P(P(T_1(Q_r)) \ne \varnothing)$ (the prescribed-terminal 3-disjoint-ray probability of *Stars* §7.2).

**Theorem 4 (Exact Sperner Multiplicity Identity, Unconditional Opposite-Sign 3-Stars via Kinetic-Tuned KKM Construction, and Directional Anti-Leverage).**
1. *(Exact Sign-Cancellation / Sperner Multiplicity Identity.)* *For every $r = w_D(h) \in (0, 1/4]$ and every $L_0 \in r\mathbb N$:*
   $$
   \frac{4 L_0^2}{r^2}\,\mathbb E\big[|J_1(Q_r)| + |J_2(Q_r)|\big]
   \;=\; \int_{\mathbb R^2} \mathbb E\big[M_r^{[-L_0, L_0]^2}(b)\big]\,db,
   \tag{4.1}
   $$
   *and taking $L_0 \to \infty$ yields the exact unsigned-to-signed ratio*
   $$
   \overline M_r^\infty \;:=\; \lim_{L_0 \to \infty} \frac{1}{4 L_0^2}\int_{[-L_0, L_0]^2} \mathbb E\big[M_r^{[-L_0, L_0]^2}(b)\big]\,db
   \;=\; \frac{\mathbb E\big[|J_1(Q_r)| + |J_2(Q_r)|\big]}{\mathbb E\big[J_1(Q_r) - J_2(Q_r)\big]} \;\ge\; 1.
   \tag{4.2}
   $$
   *Moreover, for the symmetrized Triangles Eq. (3.11) volume observable $Q_{\mathrm{vol}}^{\mathrm{sym}}$ on $T_1(Q_r)$ (or on three separated finite sources $y_0, y_1, y_2$ at time $0$ evolved to time $1$), with $L = 1 + |\log h|$,*
   $$
   \mathbb E\big[Q_{\mathrm{vol}}^{\mathrm{sym}}\big] \;\ge\; \frac{c}{L^C}\,\frac{h}{q_D(h)}\,\overline M_r^\infty.
   \tag{4.3}
   $$
   *In particular, if $\overline M_r^\infty \ge c r^{-\eta_3}$ for an exponent $\eta_3 > 0$, then at Oliveira's $\kappa = 7/29$ ($\alpha = 7/18$, $h/q_D(h) = q_D(h)^{22/7}$), any $\eta_3 \ge 1/18 \approx 0.0556$ forces $\mathbb E[Q_{\mathrm{vol}}^{\mathrm{sym}}] \ge c L^{-C} q_D(h)^{22/7 - \eta_3/\alpha} \gg q_D(h)^3$, strictly falsifying both Stars Table Row 1 ($j = 3$) and unsigned Triangles wide Eq. (3.11) ($j_0 = 3$).*

2. *(Unconditional Arbitrarily Large Opposite-Sign Multiplicity via Kinetic-Tuned KKM Construction.)* *For every integer $K \ge 1$, there exist constants $L_0 \ge 2$, $p_K > 0$, and $r_K > 0$ (uniform in $D \in \mathcal R$) such that for every $0 < r \le r_K$ and every $b \in [-1, 1]^2$,*
   $$
   \mathbb P\Big(M_r^{[-L_0, L_0]^2}(b) \;\ge\; 2K - 1\Big) \;\ge\; p_K \;>\; 0,
   \tag{4.4}
   $$
   *and the same holds for the number of pairwise disjoint backward 3-stars in $\Psi^{-1}(b) \cap [-L_0, L_0]^2$ at separation $\ge 4 r_K$. In particular, $\inf_{0 < r \le r_1} \overline M_r^\infty \ge 1 + c_* > 1$ strictly (proving nonzero opposite-sign cancellation in Stars eq. (1.3) unconditionally) and $\mathrm{ess\,sup}\,|\Psi^{-1}(b)| = +\infty$.*

3. *(Conditional Super-Criticality via Convex-Polygon Thin-Margin Bound and Laminar Pair-Splitting.)* *Assume 3-star Palm shell tightness: there exists an absolute $A_0 < \infty$ such that for all small $\rho > 0$ (at time $t_\rho = -(\delta_0 + \delta_1 + \delta_2)\rho^z$), both the lexicographically first $\rho$-grid Sperner triangle $T_\rho^{\mathrm{lex}}(b)$ in $[-L_0, L_0]^2$ (averaged over $b \in [-1, 1]^2$) and the unsigned price-area measure $|J_1(Q_\rho)| + |J_2(Q_\rho)|$ obey coarse shell goodness $\mathcal G_{\mathrm{coarse}}(\cdot, \rho)$ with Palm weight at least $3/4$:*
   $$
   \frac{1}{4}\int_{[-1, 1]^2} \mathbb P\big(T_\rho^{\mathrm{lex}}(b) \in \mathcal T_\rho^{\mathrm{good}}\big)\,db \;\ge\; \frac{3}{4},
   \qquad
   \mathbb E\big[(|J_1(Q_\rho)| + |J_2(Q_\rho)|)\,\mathbf 1_{\mathcal G_{\mathrm{coarse}}(Q_\rho, \rho)}\big] \;\ge\; \frac{3}{4}\,\mathbb E\big[|J_1(Q_\rho)| + |J_2(Q_\rho)|\big].
   $$
   *Then the prescribed-terminal 3-disjoint-ray probability $p_3^{\mathrm{vert}}(r)$ of Stars §7.2 strictly beats the Stars Proposition 7.1 lower bound $r^2 / a_D(r)^2 = h / q_D(h)$:*
   $$
   \limsup_{r \downarrow 0} \frac{a_D(r)^2}{r^2}\,p_3^{\mathrm{vert}}(r) \;=\; +\infty
   \qquad \Big(\text{i.e., either } \limsup_{r \downarrow 0}\overline M_r^\infty = +\infty \text{ or } P(T) \text{ degenerates into thin slivers with } \mathbb E[|J_1| + |J_2|] = o\big(a_D(r)^2 p_3^{\mathrm{vert}}(r)\big)\Big).
   \tag{4.5}
   $$

*Proof.*
**(1)** For every realization and every triangle $T$ in $[-L_0, L_0]^2$, $|J(T)| = \int_{\mathbb R^2} \mathbf 1_{b \in P(T)}\,db$ by *Stars* eq. (1.1). Summing over all $2(2L_0/r)^2$ triangles in $[-L_0, L_0]^2$, applying Tonelli, and taking expectations using spatial stationarity of increments of $\Psi$ gives (4.1). By *Stars* Lemma 6.1 (eq. (6.2)), $\sup_{|y| \le L_0} |\Psi(y) - L y| = o(L_0)$ a.s. and in $L^2$, so as $L_0 \to \infty$ the boundary strips where $P(T)$ crosses $\partial([-L_0, L_0]^2)$ contribute $o(L_0^2)$ to (4.1), while $\mathbb E[J_1(Q_r) - J_2(Q_r)] = r^2 |\det L| = r^2$ by *Stars* Theorem A, yielding (4.2). For (4.3), on the high-probability oscillation event $E_{\mathrm{osc}}^*$ ($\mathrm{osc}_{Q_r}\Psi \le L^C q_D(h)$, failure $O(h^{10})$), *Triangles* §4.3 (and Track 189 eq. (2.6)) gives $|J_1(Q_r)| + |J_2(Q_r)| \le C L^{2C} q_D(h)^2 Q_{\mathrm{vol}}^{\mathrm{sym}}$; taking expectations and dividing by $q_D(h)^2$ gives (4.3) since $r^2/q_D(h)^2 = h/q_D(h)$.

**(2)** Fix $K \ge 1$. Choose $L_0$ large so that on an event $\Omega_{\mathrm{bdry}}$ of probability $\ge 3/4$, at time $-1$, the three boundary arcs of $\partial[-L_0, L_0]^2$ carry colors $0, 1, 2$ in cyclic order (winding degree $+1$ around $b$) for all $b \in [-1, 1]^2$, and moreover three deterministic balls $B(v_i, 1/4) \subset [-L_0/2, L_0/2]^2$ ($i = 0, 1, 2$) are strictly monochromatic of colors $0, 1, 2$ at time $-1$, with all incoming heights $\widetilde H_i(-1, \cdot)$ bounded in oscillation by $C_0$ on $[-L_0, L_0]^2$ (*Rays* Lemma `profiles`).

Place $K$ pairwise disjoint equilateral triangles $\Delta_1, \dots, \Delta_K \subset B(0, 1)$ of side $c_2 = (100 K)^{-1}$ at mutual separation $\ge 4 c_2$. We run an **acyclic kinetic-tuned KKM construction** on the independent time slab $[t_{\mathrm{start}}, 0]$, where $t_{\mathrm{start}} := -(\delta_0 + \delta_1 + \delta_2)$ (at which $\Omega_{\mathrm{bdry}}$ holds with the identical constants by time stationarity of $(H^{v_0}, H^{v_1}, H^{v_2})$), split into three disjoint subintervals: $I_{\mathrm{pin}} := [t_{\mathrm{start}}, t_{\mathrm{start}} + \delta_0]$ (duration $\delta_0$), $I_{\mathrm{exp}} := [t_{\mathrm{start}} + \delta_0, -\delta_2]$ (duration $\delta_1$), and $[-\delta_2, 0]$ (duration $\delta_2$).
- *Strict acyclic parameter order:* $C_0 \longrightarrow c_1 \longrightarrow c_2 \longrightarrow \delta_0(C_0, c_1) \longrightarrow \delta_1(C_0, c_2, \delta_0) \longrightarrow H_{\mathrm{pin}}(C_0, c_2, \delta_0, \delta_1) \longrightarrow \delta_2(c_2, \delta_1, H_{\mathrm{pin}})$.
  1. **Exact deterministic kinetic tuning:** Condition on $\mathcal F_{(-\infty, t_{\mathrm{start}}]}$ on $\Omega_{\mathrm{bdry}}$. Inside each monochromatic ball $B(v_i, c_1)$ ($c_1 = 1/4$), moving a starting point $w_i^{(m)}$ radially relative to vertex $a_i^{(m)}$ of $\Delta_m$ changes the kinetic cost $|a_i^{(m)} - w_i^{(m)}|^2/(2\delta_0)$ continuously across a range $\ge c_1/(2\delta_0)$. Choosing $\delta_0$ small enough that $c_1/(2\delta_0) \ge 20 C_0$, the Intermediate Value Theorem supplies $3K$ starting points $w_i^{(m)} \in B(v_i, c_1/2)$ ($1 \le m \le K$, $0 \le i \le 2$) such that:
     - the $3K$ straight space-time line segments $L_i^{(m)}$ from $(t_{\mathrm{start}}, w_i^{(m)})$ to $(t_{\mathrm{start}} + \delta_0, a_i^{(m)})$ in $\mathbb R^2 \times [t_{\mathrm{start}}, t_{\mathrm{start}} + \delta_0]$ are pairwise disjoint at positive clearance $\ge c_3(K) > 0$ (possible because $d_\perp = 2$ gives $2 + 1 = 3$ space-time dimensions, where generic line segments avoid one another; any accidental intersection is eliminated by an arbitrarily small lateral perturbation of $\Delta_m$ within its $c_2/100$-neighborhood); and
     - for every $m \in \{1, \dots, K\}$, the three kinetic-adjusted initial levels are **identically equal**:
       $$
       \widetilde H_i(t_{\mathrm{start}}, w_i^{(m)}) + \frac{|a_i^{(m)} - w_i^{(m)}|^2}{2\delta_0} \;=\; \Lambda_m \qquad (i = 0, 1, 2).
       \tag{4.6}
       $$
  2. **Separated confined pins on $I_{\mathrm{pin}}$ (*Midpoints* Lemma 4.1 + *Braids* Lemma `space`):** Put $H_{\mathrm{pin}} := \frac{100}{q_D(\delta_0)}(\frac{C'}{\delta_0} + \frac{c_2^2}{\delta_1})$. Inside $3K$ pairwise separated tubes of radius $r_{\mathrm{tube}} \ll c_3(K)$ around the segments $L_i^{(m)}$, require confined pins of size $H_{\mathrm{pin}}$ (*Rays* §3, *Midpoints* Lemma 4.1), so every tube $L_i^{(m)}$ has cost $\le \frac{|a_i^{(m)} - w_i^{(m)}|^2}{2\delta_0} - H_{\mathrm{pin}} q_D(\delta_0)$ and correction everywhere bounded below by $-H_{\mathrm{pin}} q_D(\delta_0) - C (\log H_{\mathrm{pin}})^p q_D(\delta_0)$, while requiring regular bounded exterior corrections outside the tubes. By *Braids* Lemma `space`, this joint event has uniformly positive probability $p_{\mathrm{pin}}(K, \delta_0, \delta_1) > 0$.
  3. **Euclidean Voronoi KKM barrier on $I_{\mathrm{exp}}$ (duration $\delta_1$):** Require the global correction constant on $I_{\mathrm{exp}}$ to be $\le K_0$ (probability $\ge 3/4$, independent of $\delta_1$). By choice of $H_{\mathrm{pin}}$, at every $y \in \Delta_m$ at time $-\delta_2$, every minimizing path for all three profiles $\widetilde H_0, \widetilde H_1, \widetilde H_2$ enters through one of the three pins $a_0^{(m)}, a_1^{(m)}, a_2^{(m)}$ (since competing exterior paths or pins of other triangles $\Delta_{m'}$ at distance $\ge 4 c_2$ pay kinetic penalty $\ge (4 c_2)^2/(2\delta_1) \gg c_2^2/(2\delta_1)$), and using pin $a_i^{(m)}$ inherits color $i$ from the monochromatic ball $B(v_i, c_1)$. Along the edge $a_0^{(m)} a_1^{(m)}$ of the equilateral triangle $\Delta_m$ of side $c_2$, every $y$ satisfies $|y - a_2^{(m)}|^2 - \min(|y - a_0^{(m)}|^2, |y - a_1^{(m)}|^2) \ge \frac{1}{2} c_2^2$, giving a deterministic kinetic penalty $\ge \frac{c_2^2}{4\delta_1}$ against color $2$. Meanwhile, the total uncertainty across the three pins and wave expansion is at most $C(\log H_{\mathrm{pin}})^p q_D(\delta_0) + K_0 q_D(\delta_1)$. Because $H_{\mathrm{pin}}$ grows only polynomially in $\delta_1^{-1}$, $(\log H_{\mathrm{pin}})^p$ grows **logarithmically** in $\delta_1^{-1}$ while $\frac{c_2^2}{4\delta_1}$ grows **polynomially** as $\delta_1^{-1}$! Choosing $\delta_1$ small enough (after $C_0, c_2, \delta_0$) forces $\frac{c_2^2}{4\delta_1} \ge 100(C(\log H_{\mathrm{pin}})^p q_D(\delta_0) + K_0 q_D(\delta_1) + C_0)$ with zero circularity. Hence at time $-\delta_2$, on EVERY edge $a_i^{(m)} a_j^{(m)}$ of every $\Delta_m$ (and in a $(c_2/10)$-neighborhood thereof), the opposite color $k \notin \{i, j\}$ loses strictly with margin $\ge \frac{c_2^2}{8\delta_1}$, while each vertex $a_i^{(m)}$ has color $i$ with the same margin.
  4. **Survival through $[-\delta_2, 0]$:** Choose $\delta_2 \ll \delta_1$ small so that on a high-probability regular event on $[-\delta_2, 0]$ (probability $\ge 3/4$), every geodesic ending in $[-L_0, L_0]^2$ moves transversely by at most $c_2/1000$ and incurs cost oscillation at most $\frac{c_2^2}{100\delta_1}$, preserving all boundary colors on $\partial\Delta_m$ (for all $1 \le m \le K$) and on $\partial[-L_0, L_0]^2$ all the way to time $0$.
  5. **KKM / Sperner topological count:** For every $r \le r_K := c_2 / 50$, on the $r$-triangulation of $[-L_0, L_0]^2$ at time $0$: each of the $K$ pairwise disjoint triangles $\Delta_1, \dots, \Delta_K$ obeys the exact Sperner boundary labeling with winding degree $+1$, so by Sperner's lemma each $\Delta_m$ contains at least one degree-$+1$ Sperner triangle (and at least one true triple point of $\Psi^{-1}(b)$ in its interior!). Since the outer boundary $\partial[-L_0, L_0]^2$ has total degree $+1$, the sum of signed degrees over all Sperner triangles in $[-L_0, L_0]^2 \setminus \bigcup_{m=1}^K \Delta_m$ equals $1 - K$, forcing at least $K - 1$ distinct degree-$-1$ Sperner triangles outside $\bigcup_{m=1}^K \Delta_m$. Hence $M_r^{[-L_0, L_0]^2}(b) \ge K + (K - 1) = 2K - 1$. This proves (4.4).

**(3)** Suppose for contradiction that $\sup_{r \in (0, 1]} \frac{a_D(r)^2}{r^2} p_3^{\mathrm{vert}}(r) \le K_1 < \infty$. Fix a large integer $N$ and a large ratio $R$, and put $\rho_k := R^{-k}$, $t_k := -(\delta_0 + \delta_1 + \delta_2)\rho_k^z$ for $k = 1, \dots, N - 1$ ($r_N := R^{-N}$).
- *Convex-polygon thin-margin bound:* At scale $\rho_k$ and time $t_k$, let $\mathcal T_k^{\mathrm{good}}$ be the set of $\rho_k$-triangles $T \subset [-L_0, L_0]^2$ satisfying $\mathcal G_{\mathrm{coarse}}(T, \rho_k)$ with the Palm shell-tightness constant $A_0$. For each $T \in \mathcal T_k^{\mathrm{good}}$, $\mathrm{osc}_T\Psi \le C_1(A_0) a_D(\rho_k)$, so the successful price set $P(T) \subset \mathbb R^2$ is a convex polygon (intersection of 6 half-planes) contained in a square of side $C_1(A_0) a_D(\rho_k)$, hence of perimeter at most $4 C_1(A_0) a_D(\rho_k)$. The thin-margin strip $P_\varepsilon(T) := \{b \in P(T) : \min_{0\le i\le 2} \Delta_i(b) < \varepsilon a_D(\rho_k)\}$ therefore has deterministic 2D area $|P_\varepsilon(T)| \le 4 C_1(A_0)\varepsilon a_D(\rho_k)^2 \mathbf 1_{P(T) \ne \varnothing}$. Summing over all $T \in \mathcal T_k^{\mathrm{good}}$ and taking expectations gives
  $$
  \mathbb E\!\left[\sum_{T \in \mathcal T_k^{\mathrm{good}}} |P_\varepsilon(T)|\right]
  \;\le\; 16 L_0^2 C_1(A_0)\,\varepsilon\,\frac{a_D(\rho_k)^2}{\rho_k^2}\,p_3^{\mathrm{vert}}(\rho_k)
  \;\le\; 16 L_0^2 C_1(A_0) K_1\,\varepsilon.
  $$
  Choosing $\varepsilon := (100 L_0^2 C_1(A_0) K_1)^{-1} > 0$ (strictly independent of $k$ and $N$!), together with the first 3-star Palm shell-tightness inequality, ensures that at EVERY scale $k \in \{1, \dots, N - 1\}$, on an event of $(\omega, b)$-measure at least $1/2 \times 4 = 2$ in $\Omega \times [-1, 1]^2$, the $\mathcal F_{(-\infty, t_k]}$-measurable $\rho_k$-Sperner triangle $T_k(b) := T_{\rho_k}^{\mathrm{lex}}(b)$ belongs to $\mathcal T_k^{\mathrm{good}}$ and has all three vertex margins $\Delta_i(b) \ge \varepsilon a_D(\rho_k)$. By Hölder oscillation on $\mathcal G_{\mathrm{coarse}}(T_k(b), \rho_k)$, the three balls $B(v_i, c_1 \rho_k)$ ($c_1 = c_1(\varepsilon, A_0) > 0$) are deterministically monochromatic of colors $0, 1, 2$ at time $t_k$, with all three heights within $2 C_1(A_0) a_D(\rho_k)$.
- *Laminar Pair-Splitting:* Rescaling the $K = 2$ construction of Part (2) to units of $\rho_k$ inside $B(T_k(b), 2\rho_k)$ on the independent slab $[t_k, 0]$ (choosing $R$ large after $c_2$ so $2\rho_{k+1} \ll c_2 \rho_k / 100$) yields, with uniform conditional probability $\ge p_0(\varepsilon, A_0) > 0$ (independent of $k$!), a pair of disjoint degree-$+1$ triangles $(\Delta_k^{(1)}, \Delta_k^{(2)})$ of side $c_2 \rho_k$ (event $X_k(b) = 1$) whose $(c_2 \rho_k / 10)$-boundary collars strictly eliminate the opposite color throughout $[-\delta_2 \rho_k^z, 0]$ — and in particular at all later times $t_{k'}$ ($k' > k$) and at time $0$! Because no later Sperner triangle $T_{k'}(b)$ can intersect the boundary collar of any earlier $\Delta_k^{(m)}$, the collection of pairs $\{(\Delta_k^{(1)}, \Delta_k^{(2)}) : X_k(b) = 1\}$ is **laminar**: every finer pair $B(T_{k'}(b), 2\rho_{k'})$ ($k' > k$) is either strictly inside $\Delta_k^{(1)}$, strictly inside $\Delta_k^{(2)}$, or completely disjoint from both. By elementary induction on the number of active scales $m = \sum_{k=1}^{N-1} X_k(b)$, a laminar family of $m$ disjoint pairs has at least $m + 1$ inclusion-minimal (hence pairwise disjoint!) elements, each containing a distinct degree-$+1$ Sperner triangle at resolution $r_N$ at time $0$. Hence $M_{r_N}^{[-L_0, L_0]^2}(b) \ge 1 + \sum_{k=1}^{N-1} X_k(b)$. Integrating over $b \in [-1, 1]^2$ and taking expectations gives
  $$
  4 + 2 p_0(\varepsilon, A_0)(N - 1) \;\le\; \int_{[-1, 1]^2} \mathbb E\big[M_{r_N}^{[-L_0, L_0]^2}(b)\big]\,db
  \;\le\; \frac{4 L_0^2}{r_N^2}\,\mathbb E\big[|J_1(Q_{r_N})| + |J_2(Q_{r_N})|\big].
  $$
  By the second Palm shell-tightness bound, on $\mathcal G_{\mathrm{coarse}}(Q_{r_N}, r_N)$ we have $|J_1(Q_{r_N})| + |J_2(Q_{r_N})| \le C(A_0) a_D(r_N)^2 \mathbf 1_{P(T_1) \cup P(T_2) \ne \varnothing}$, so
  $$
  \frac{3}{4}\,\mathbb E\big[|J_1(Q_{r_N})| + |J_2(Q_{r_N})|\big]
  \;\le\; \mathbb E\big[(|J_1(Q_{r_N})| + |J_2(Q_{r_N})|)\,\mathbf 1_{\mathcal G_{\mathrm{coarse}}(Q_{r_N}, r_N)}\big]
  \;\le\; C'(A_0)\,a_D(r_N)^2\,p_3^{\mathrm{vert}}(r_N)
  \;\le\; C'(A_0)\,K_1\,r_N^2.
  $$
  Hence the right-hand side above is bounded uniformly by $C''(A_0) L_0^2 K_1$, contradicting $4 + 2 p_0(\varepsilon, A_0)(N - 1) \to +\infty$ as $N \to \infty$! This proves $\limsup_{r \downarrow 0} \frac{a_D(r)^2}{r^2} p_3^{\mathrm{vert}}(r) = +\infty$ (and by (4.2), whenever $\limsup \overline M_r^\infty < \infty$, the ratio $\mathbb E[|J_1| + |J_2|]/(a_D(r)^2 p_3^{\mathrm{vert}}(r)) \to 0$ along that subsequence, forcing thin price-polygon slivers). $\square$

### 4.1. Synthesis: Why Track 181 Cannot Improve *Triangles* Wide Eq. (3.11) ($j_0 > 3$) — And Exact Consistency with Round 5B

Theorem 4 resolves the second half of the prompt's attack plan completely and exposes a remarkably clean unity across Tracks 181, 189, and Round 5B:
- **Anti-leverage of Track 181 on *Stars* / *Triangles*:** Track 181 Theorem 1 proved that 2-source competition interfaces have fractal excess $\eta_{\mathrm{sh}} := \dim_{\mathrm B}(\Gamma_1) - 1 \ge \eta > 0$ (pushing the 2-disjointness exponent *down* to $A = \gamma - \eta_{\mathrm{sh}} < \gamma$, matching Round 5B's $j_1 \approx 1.22 \implies \eta_{\mathrm{sh}} \approx 0.14$). Transversely intersecting two fractal interfaces of dimension $1 + \eta_{\mathrm{sh}}$ in $\mathbb R^2$ produces a fixed-level 3-star set $\Gamma_{01} \cap \Gamma_{02}$ of dimension $\eta_3 \approx 2\eta_{\mathrm{sh}} \approx 0.28 > 0$. Plugging $\eta_3 \approx 0.28$ into Theorem 4 (4.3) at Oliveira's $\kappa = 7/29$ gives $j_0 = \frac{22}{7} - \frac{0.28}{7/18} \approx 3.143 - 0.720 = \mathbf{2.423}$ — matching Round 5B's numerical value $j_{\mathrm{3disj}} \approx 2.42$ (Track 189 §2.2) to two decimal places!
- **Lightweight sanity check:** A single-core 2+1D directed exponential LPP check ($T \in \{30, 60, 120\}$, 3 sources at rescaled separation $d \approx 0.9\,T^{0.62}$) confirms exact signed degree $= 1.00$ alongside growing unsigned Sperner multiplicity $\mathbb E[M_r(0)] = 1.20 \to 1.30 \to 1.50$ (already $25\%$ of samples exhibiting $\ge 3$ opposite-sign triple junctions by $T = 120$).
- **Exact Palm Gap Identified:** Notice why Theorem 4(3) is stated conditionally on 3-star Palm shell tightness: unlike Track 181 (which tested $M$ separated balls along a 1D strip to get failure $R^{-100}$ and union-bound over all $R^{2N}$ grid points), a 0D triple junction yields only $1$ local KKM trial per scale ($1 - p_0$), so upgrading Theorem 4(3) to an unconditional proof requires proving the 3-star analogue of Track 177 Theorem 5.1 (uniform $O(1)$ oscillation tightness under the *Stars* Lemma 6.1 Palm measure $\mu_k$, without a $\log(1/r)$ factor). Note also that naive auxiliary-filling localization fails here because $q_D(H) \gg w_D(H)$ for $H \ll 1$, so $\{y : |\Psi(y) - b| \le q_D(H)\}$ spans $(q_D(H)/w_D(H))^2 = H^{\kappa - 1} \gg 1$ tiles of side $w_D(H)$.

---

## 5. Exact Remaining Open Gaps and Highest-Leverage Next Paths

1. **Retired Dead Ends from Track 195:**
   - **Marstrand projection at $D_2 = 4/5$:** Permanently dead — $4/5 < 1$ lies strictly below the Marstrand absolute-continuity threshold $s = 1$, so 1D projection loses zero correlation dimension ($c_{4/5} \approx 3.606 < \infty$).
   - **Quenched Hausdorff / Frostman dimension bounds $\dim_{\mathrm H}(\mu_{H_D}) > 4/5$:** Insufficient on their own due to the general inequality $D_2^{\mathrm{ann}}(\mu_{H_D}) \le D_2^{\mathrm q}(\mu_{H_D}) \le \dim_{\mathrm H}(\mu_{H_D})$ and strict non-monofractality ($D_\infty^{\mathrm{ann}} = 0 < D_2^{\mathrm{ann}} = 1/2 < \dim_{\mathrm H}(\mathrm{supp}\,\mu) = 1$, Theorem 2(3)).
   - **Using Track 181's fractal interfaces to improve *Triangles* wide Eq. (3.11) ($j_0 > 3$) or *Stars* Table Row 1 ($j > 3$):** Permanently reversed — Track 181's fractality pushes 3-star multiplicity and unsigned $Q_{\mathrm{vol}}$ **up** (creating opposite-sign cancellation, Theorem 4), and any $\eta_3 \ge 1/18$ falsifies $j_0 = 3$ outright.
   - **Multi-scale wave-ball / separated-cone expulsion around $Y$:** Capped at an unquantified tiny $c_0 \ll 1/2 < 4/5$ because a 0D winner $B(Y, \delta)$ offers only $O(1)$ scale-$r$ balls per annulus and a single central pin in $G_D'$ beats all angular cones simultaneously.

2. **The Sharpest Surviving Open Problem for $\kappa_+ < 1/4$ (Enabled by Theorem 3's Filter Breakthrough!):**
   Because Track 177 Theorem 10.1 (*Delta*) has **already** neutralized Filters 2 (Riesz), 3 (`Pareto-Drift`), and 5 (Static $B_\alpha$ at $\alpha \ge 2/5$), proving $\kappa_+ < 1/4$ reduces via Theorem 1 (E4) & (E8) to a **purely 2D smooth-regime two-copy persistence problem** with a **$4.17\%$ relative margin** ($D_2 = 5/6 \approx 0.8333$ vs $4/5 = 0.8000$):
   > **Target Problem (2D Smooth-Regime Two-Copy Persistence):** Let $D \in \mathcal R$ be a contact law satisfying $a_D(\delta) \le C \delta^{2/5}$ for all $\delta \in (0, 1]$. Prove that $\liminf_{\delta \downarrow 0} \delta^{-4/5}\mathbb P(|Y - Y'| \le \delta) = 0$ (equivalently $\liminf_{\delta \downarrow 0} a_D(\delta)^{-2}\mathbb P(|Y - Y'| \le \delta) = 0$).

   - **Clean Standalone Benchmark (Must Be Solved First!):** Prove $D_2^{\mathrm{ann}}(B_{2/5}, d = 2) > 4/5$ for **static isotropic Gaussian 2D fBM $B_{2/5}$** (where single-core diagnostics on $N = 256$ grids and 4-ary $\alpha = 2/5$ trees suggest $D_2 \approx 0.88\text{–}0.95 > 0.80$, yet no proof exists even in the Gaussian case because Slepian fails across $\alpha$ and cross-scale conditioning bias pulls $D_2$ below the single-step bound $1$). Any proof of $D_2^{\mathrm{ann}} > 4/5$ MUST quantitatively combine $d_\perp = 2$ with $\alpha \ge 2/5$ (to clear Theorem 3(2)'s exact $\alpha \downarrow 0$ barriers $2/3$ and $0.4228$) AND control cross-scale conditioning bias.
   - **Comparative Margin Assessment (vs. Track 189 Theorem 3.3):** The $D_2^{\mathrm{ann}} > 4/5$ portal enjoys a **$4.17\%$ margin** ($5/6$ vs $4/5$) — larger than $K/A$ ($2.1\%$), $r(D)$ ($0.69\%$), and $P_{\mathrm{3ray}}$ ($2.8\%$), and uniquely freed from Riesz and Pareto obstructions — while Track 189 Theorem 3.3's ray-velocity anisotropy ratio $\mathcal Q_{\mathrm{vel}} = -C_\parallel/C_\perp > 1/5$ retains the widest margin ($11.1\%$: $2/9$ vs $1/5$) among all known non-self-similar $\kappa_+ < 1/4$ portals.

3. **Secondary Open Problem (Completing Theorem 4(3) Unconditionally):**
   Prove **3-star Palm shell tightness** (the exact *Stars* Lemma 6.1 analogue of Track 177 Theorem 5.1) — or even stronger, upgrade Theorem 4(3) to a power-law lower bound $\overline M_r^\infty \ge c r^{-\eta_3}$ ($\eta_3 > 0$), which would strictly improve *Stars* Corollary 5.1 to $\dim_{\mathrm B}(\mathcal R_3) \ge 2\alpha + \eta_3 > 2\alpha$ and test whether unsigned *Triangles* wide Eq. (3.11) fails via $\eta_3 \ge 1/18$.

---

## 6. Hygiene and Reproducibility

- **Inputs used (read-only):** Track 177 §§1, 4–5, 8–11, 17 (`Thm 4.2`, `Thm 5.1`, `Thm 10.1`, `Thm 17.1`, `Cor 17.2 (85)`); Track 181 §§1–3 (`Thm 1`, `Thm 2`, `Thm 3`); Track 189 §§1–4 (`Prop 1.1`, `Thm 2.1`, `Prop 2.2`, `Thm 3.3`, §4 obstruction audit); *Triangles* (§§1, 4, 6); *Stars* (§§1, 4–7); *Delta* (§§1–3); *Rays* (§§2–3, 5–7); *Midpoints* (§§2–5); *Pairs* (§§1–4, 7).
- **Verification:** All four theorems (Theorems 1–4) are proved analytically. Lightweight single-core Python diagnostics (2D fBM FFT tests, 4-ary hierarchical tree collision dimensions across four tail distributions, single-level $m = 4$ tests across 12 distributions, and small-$T$ 2+1D directed exponential LPP Sperner counts) were used solely as adversarial sanity checks and are not relied upon in any proof.
